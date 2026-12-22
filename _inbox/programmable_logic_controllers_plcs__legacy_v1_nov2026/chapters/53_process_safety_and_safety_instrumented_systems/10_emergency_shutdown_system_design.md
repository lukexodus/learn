## Emergency Shutdown System Design


### Purpose and Scope

An **Emergency Shutdown (ESD) system** is a dedicated safety system that detects abnormal or hazardous process conditions and automatically brings a facility, unit, or equipment item to a predefined safe state (typically by isolating inventories, stopping energy input, and depressurizing or venting where required). ESD systems are implemented as **Safety Instrumented Systems (SIS)**: a combination of sensors, a **logic solver** (typically a safety-rated PLC), and **final elements** (shutdown valves, blowdown valves, motor starters, trips) executing one or more **Safety Instrumented Functions (SIF)**, each with a target **Safety Integrity Level (SIL)**.

ESD systems are used widely in oil and gas production and processing, refining, petrochemicals, chemical plants, power generation, LNG, pipelines, and offshore platforms. This content covers the design lifecycle, shutdown philosophy and hierarchy, architecture, sensor and final element design, logic solver and PLC programming practices, cause and effect documentation, human-machine interface (HMI) and alarm design, bypass and override management, power and fail-safe design, verification and validation, and operational considerations. Specific requirements, numerical values, and behavior depend on the applicable standards edition, the safety PLC platform, jurisdiction, and the facility's functional safety management plan. Always verify against manufacturer safety manuals and site procedures.

### Governing Standards and References

| Standard / Document | Relevance to ESD Design |
| --- | --- |
| IEC 61508 | Generic functional safety standard; hardware and software lifecycle, SIL, systematic capability |
| IEC 61511 / ANSI/ISA-84 | Process-sector SIS lifecycle: hazard analysis, safety requirements specification (SRS), design, verification, operation |
| ISA-TR84.00.04 | Guidelines for application of ANSI/ISA-84.00.01 |
| API RP 14C | Analysis, design, installation, and testing of safety systems for offshore production platforms |
| API RP 14J | Design and hazards analysis for offshore production facilities |
| NFPA 72 / NFPA 86 / NFPA 85 | Fire alarm, furnace, and boiler combustion safeguards (where applicable) |
| ISA-18.2 / IEC 62682 | Alarm management lifecycle |
| ISA-101 | HMI design |
| IEC 61131-3 | PLC programming languages |
| IEC 62443 | Industrial cybersecurity (SIS cybersecurity requirements) |
| NORSOK S-001 / IEC 61892 | Offshore safety and electrical practices (region dependent) |
| OSHA 29 CFR 1910.119 (PSM) | US process safety management requirements |

**Key Points**

- ESD design is governed by a **safety lifecycle**, not only by hardware selection.
- Prescriptive industry practices (for example API RP 14C) and performance-based standards (IEC 61511) are often applied together; the stricter requirement generally governs.
- Regulatory and company standards may impose additional requirements beyond the standards listed.

### Safety Lifecycle Overview

```mermaid
flowchart TD
    A[Hazard and Risk Analysis - HAZOP, LOPA] --> B[Allocation of Safety Functions to Protection Layers]
    B --> C[Safety Requirements Specification - SRS]
    C --> D[Conceptual SIS Design and Architecture]
    D --> E[Detailed Design - Hardware and Application Software]
    E --> F[SIL Verification - PFDavg, Architectural Constraints]
    F --> G{Targets Met?}
    G -- No --> D
    G -- Yes --> H[FAT - Factory Acceptance Test]
    H --> I[Installation and SAT - Site Acceptance Test]
    I --> J[Commissioning and Validation]
    J --> K[Operation, Maintenance, Proof Testing]
    K --> L[Modification via Management of Change]
    L --> E
    K --> M[Decommissioning]
```

### Shutdown Philosophy and Hierarchy

#### Purpose of a Shutdown Hierarchy

A **shutdown hierarchy** (or **ESD levels**) structures the extent of shutdown so that the response is proportionate to the hazard. A small, local upset should not shut down an entire facility unnecessarily, while a major hazard such as a fire or toxic release must escalate quickly to a full isolation.

#### Typical Shutdown Levels

Level naming and numbering vary by company and region. A commonly used scheme is illustrated below (names are examples, not a universal standard).

| Level | Typical Name | Typical Initiators | Typical Actions |
| --- | --- | --- | --- |
| Level 0 / PSD | Process Shutdown | Process deviations (high/low pressure, level, temperature) | Shut down affected process unit or equipment; isolate feeds; keep utilities running |
| Level 1 / ESD-1 | Unit or Area Emergency Shutdown | Confirmed gas detection, unit-level fire, major process trip | Isolate unit inventories, stop rotating equipment in area, close ESD valves |
| Level 2 / ESD-2 | Facility Emergency Shutdown | Confirmed fire in critical area, manual facility ESD | Shutdown all process, isolate pipelines/risers, trip non-essential electrical loads |
| Level 3 / ESD-3 | Total Shutdown / Abandon-Platform | Major escalating incident, manual call | Full shutdown, blowdown, emergency power isolation, platform abandonment sequences |

**Key Points**

- The hierarchy must be explicitly defined in the **shutdown philosophy** document and reflected in the cause and effect matrix.
- Higher-level shutdowns generally **cascade** down: a higher-level event triggers all lower-level actions.
- Cascade design must avoid unintended disabling of required equipment (for example, fire pumps, emergency lighting, and communication must remain powered).

```mermaid
flowchart TD
    A[Total Shutdown Level 3] --> B[Facility ESD Level 2]
    B --> C[Unit ESD Level 1]
    C --> D[Process Shutdown PSD]
    D --> E[Equipment Shutdown]
```

#### Separation of ESD and Process Control

Functional safety practice calls for the SIS to be **independent** of the **Basic Process Control System (BPCS)**: separate sensors where practical, separate logic solver, and separate final element drive path (the final elements may be shared with the BPCS only with a documented risk assessment). Independence reduces common cause failure and prevents a BPCS failure from defeating the safety function.

### Safe State Definition

For every SIF the **safe state** must be unambiguously defined in the Safety Requirements Specification. Examples:

| Function | Safe State |
| --- | --- |
| Inlet isolation on high-high separator level | Inlet shutdown valve closed |
| Furnace burner management trip | Fuel valves closed, purge sequence required before relight |
| Compressor trip | Driver stopped, suction and discharge isolated, recycle/blowdown per design |
| Fire and gas response | Area isolation, ventilation mode change, ignition source isolation |
| Blowdown on confirmed fire | Blowdown valves opened to flare; sequence limited to avoid flare overload |

Consider also **transitional hazards** (for example, depressurization causing low temperature embrittlement, flare capacity limits, or water hammer on fast valve closure).

### Safety Requirements Specification (SRS)

The SRS is the foundation of ESD design. For each SIF it should document:

- SIF identification and description of the hazardous event it protects against
- Initiating condition(s) and trip setpoint(s), with engineering units and basis
- Required SIL and the mode of operation (low demand, high demand, continuous)
- Safe state and the required final element actions
- **Process safety time** (the time between the initiating event and a hazardous event) and the required **SIF response time**
- Reset requirements (manual reset only, conditions for reset, authority)
- Allowable spurious trip rate and the consequences of a spurious trip
- Bypass and override rules
- Proof test interval and test requirements
- Operating modes (startup, normal, shutdown, maintenance) and mode-specific behavior
- Environmental conditions, power supply, and interfaces
- Requirements on diagnostics, fault response (de-energize to trip versus energize to trip), and degraded-mode operation

The response time constraint is:

$$T_{SIF} = T_{sensor} + T_{logic} + T_{final} \leq T_{PSTime}$$

Where $T_{sensor}$ includes the sensor and transmitter response, $T_{logic}$ includes input filtering, scan, and processing time, $T_{final}$ includes solenoid venting, actuator stroke, and valve closure time, and $T_{PSTime}$ is the process safety time. A margin (commonly 50% of the process safety time is used as an allocation guideline by many companies) is typically applied. [Unverified: the margin is a company practice, not a universal requirement.]

### System Architecture

#### Typical ESD Architecture

```mermaid
flowchart LR
    subgraph Field_Inputs[Field Inputs]
        T1[Pressure Transmitters]
        T2[Level Transmitters]
        T3[Gas and Flame Detectors]
        T4[Manual ESD Pushbuttons]
    end
    subgraph Logic[Safety Logic Solver]
        IO1[Safety Input Modules]
        CPU[Redundant Safety CPUs]
        IO2[Safety Output Modules]
    end
    subgraph Final[Final Elements]
        V1[ESD Valves with Solenoids]
        V2[Blowdown Valves]
        M1[Motor Starters and Trips]
    end
    T1 --> IO1
    T2 --> IO1
    T3 --> IO1
    T4 --> IO1
    IO1 --> CPU --> IO2
    IO2 --> V1
    IO2 --> V2
    IO2 --> M1
    CPU <--> HMI[Operator Station and Alarm Server]
    CPU <--> BPCS[BPCS and F&G Interface]
```

#### Logic Solver Selection

Considerations:

- **SIL certification** (for example, certification to IEC 61508 up to SIL 3 for the hardware and its firmware) and the system's **safety manual** with all application constraints
- **Redundancy**: dual, triple modular redundant (TMR), or quad voting architectures depending on availability and SIL needs
- **Diagnostic coverage** and fault response times
- **Scan time and determinism**
- **I/O capacity and I/O types** (digital, analog with HART, line-monitored I/O, relay outputs)
- **Communications** (safety protocols such as PROFIsafe or CIP Safety, or non-safety links gateway-isolated for monitoring)
- **Environmental ratings** and power requirements
- **Programming environment** and certified function block library (for example, IEC 61131-3 restricted subsets)
- **Lifecycle support** and obsolescence plan

#### Redundancy and Voting Architectures

| Architecture | Dangerous Failure Behavior | Spurious Trip Behavior | Typical Use |
| --- | --- | --- | --- |
| 1oo1 | No fault tolerance | Single failure trips | Low SIL, low criticality |
| 1oo2 | Tolerates one dangerous failure | Higher spurious trip rate | High safety, availability less critical |
| 2oo2 | No dangerous fault tolerance | Tolerates one safe failure | Availability priority |
| 2oo3 | Tolerates one dangerous and one safe failure | Lower spurious trip rate | Balanced safety and availability |
| 1oo2D | Uses diagnostics to alter voting on detected faults | Balanced | Common in dual-CPU safety PLCs |

For a function using sensors $M$ out of $N$ (MooN), **Hardware Fault Tolerance (HFT)** is $N - M$ for the dangerous direction. Required HFT depends on the SIL, the **Safe Failure Fraction (SFF)**, and the IEC 61511 route (1H or 2H) or IEC 61508 Route 1H/2H, as applicable. Architectural constraints and PFD calculation are covered in separate verification activities; the design must satisfy both.

#### Typical Average PFD (Low Demand) for Simple Architectures

With dangerous undetected failure rate $\lambda_{DU}$ per channel and proof test interval $T_I$ (perfect proof test, no common cause):

$$PFD_{avg}^{1oo1} \approx \frac{\lambda_{DU} T_I}{2}$$



$$PFD_{avg}^{1oo2} \approx \frac{(\lambda_{DU} T_I)^2}{3}$$



$$PFD_{avg}^{2oo3} \approx (\lambda_{DU} T_I)^2$$

The SIF value is approximately the sum of the sensor, logic solver, and final element contributions:

$$PFD_{SIF} \approx PFD_{S} + PFD_{LS} + PFD_{FE}$$

Common cause failure (beta factor) typically dominates redundant subsystems and must be included in formal verification. [Inference: exact results vary with model and data source.]

### De-Energize to Trip versus Energize to Trip

| Design Approach | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| **De-energize to trip (DTT)** | Outputs are normally energized; loss of power, signal, or wiring faults results in a trip | Fail-safe against power loss and wire breaks; default for most ESD | More spurious trips on power or wiring faults; needs robust power supply |
| **Energize to trip (ETT)** | Outputs are energized only to trip | Avoids spurious trips from power loss | Failure of power or wiring prevents the trip; needs line monitoring and secured power |

ETT is used selectively, for example for fire suppression releases or certain deluge and extinguishing systems, where a spurious activation is itself hazardous, and is normally accompanied by **line monitoring** of the output circuit and robust power supply supervision. DTT is the default for ESD shutdown valves and rotating equipment trips.

### Sensor Design

#### Selection and Installation

- Use **independent sensors** dedicated to the SIS where practical; avoid sharing with the BPCS unless justified by risk assessment.
- Select devices with **SIL-capable safety manuals** or demonstrated **proven in use** status, where required.
- Use **4–20 mA with HART** for diagnostics; apply fault detection thresholds aligned with NAMUR NE43 (for example, out-of-range current below about 3.6 mA or above about 21 mA indicating a fault) and configure the logic solver to treat these as trip or fault conditions per the SRS.
- Provide **separate impulse lines and process taps** for redundant sensors to reduce common cause failures (plugging, freezing, mechanical damage).
- Consider **sensor diversity** (different measurement principles or manufacturers) to reduce systematic common cause.
- Locate sensors to measure the actual hazardous condition, avoiding dead legs and excessive lag.
- Specify materials and seals suitable for the service and environment.

#### Sensor Voting and Discrepancy Handling

For 2oo3 analog voting, the logic compares each channel against the trip setpoint and applies voting. Additional logic supports **deviation alarms** when channels disagree beyond a threshold, which reveals drift or failure before it affects the trip.

#### Fire and Gas Detection Interface

Fire and gas (F&G) detection is often implemented in a dedicated F&G system, which may be integrated with or separate from the ESD logic. Key design points:

- Voting philosophy by detector type (for example, 2oo3 for flammable gas detectors in an area, 1oo2 for flame detectors) per the fire and gas mapping study
- Alert (low) and trip (high) gas concentration thresholds defined by the hazard study
- Inhibit and maintenance override handling with alarms
- Interface to ESD: confirmed detection typically initiates the corresponding ESD level

### Final Element Design

Final elements typically contribute the largest part of the PFD and require the most careful design.

#### Shutdown Valves (ESDVs)

Design considerations:

- **Fail-safe action**: spring-return actuators that move to the safe position (typically closed) on loss of air, power, or signal. The failure position is selected based on the safe state analysis.
- **Valve type**: ball, gate, and plug valves are commonly used for isolation. Selection depends on service, leakage requirements, and closure time.
- **Seat leakage class**: specify per ANSI/FCI 70-2 / IEC 60534-4 as required by the SRS (tight shutoff may be part of the safety function).
- **Closure time**: stroke time must satisfy the SIF response time budget while avoiding **surge (water hammer)** from excessively fast closure. Where both constraints conflict, analyze surge effects and consider staged or damped closure.
- **Fire safety**: fire-tested valves and actuators per applicable standards (for example, API 607 / API 6FA / ISO 10497), with fire protection for actuators and tubing where required.
- **Solenoid valves**: low-power, high-reliability solenoids with adequate venting capacity, preferably with diagnostics and appropriate voting (for example, 1oo2 solenoid arrangements when needed for SIL or availability).
- **Position feedback**: limit switches or position transmitters for status and for testing.
- **Partial stroke testing** and proof test provisions; bypass arrangements for online maintenance where justified.

#### Blowdown (Depressurization) Valves

- Typically **fail open** (or open on trip) to depressurize equipment to flare or vent.
- Sizing governed by the depressurization study (for example, target pressure reduction within a specified time and with allowable minimum metal temperature).
- **Sequential blowdown** may be used to limit peak flare load.
- Consider **restriction orifices** and low-temperature material effects.

#### Motor Trips and Electrical Isolation

- Trip via a dedicated safety relay or the motor starter trip circuit, with feedback to the logic solver
- Consider **shunt trip** versus **undervoltage release** designs, depending on fail-safe requirements
- Maintain power to emergency services (fire water pumps, emergency lighting, communications) as defined in the shutdown philosophy

#### Final Element Architecture Examples

| Application | Typical Arrangement |
| --- | --- |
| Single isolation | One ESDV with spring-return actuator and 1oo1 solenoid |
| Higher integrity isolation | Two valves in series (1oo2) with separate solenoids |
| High availability isolation | 1oo2 solenoids per valve with voting to limit spurious closure |
| Double block and bleed | Two isolation valves plus a bleed valve between them |

### Logic Solver Application Design

#### Cause and Effect Matrix

The **Cause and Effect (C&E) matrix** is the primary specification document for ESD logic. Rows list causes (initiators), columns list effects (actions), and marks show which causes trigger which effects.

| Cause (Initiator) | Voting | Setpoint | ESDV-101 Close | Pump P-201 Trip | Blowdown BDV-301 Open | Alarm |
| --- | --- | --- | --- | --- | --- | --- |
| LSHH-101 High-High Level | 2oo3 | 85 percent | X | X |  | X |
| PSHH-210 High-High Pressure | 2oo3 | 12 barg | X | X |  | X |
| Confirmed gas detection area A | 2oo3 | 40 percent LEL | X | X |  | X |
| Confirmed fire area A | 1oo2 | n/a | X | X | X | X |
| Manual ESD pushbutton | 1oo1 | n/a | X | X | X | X |

**Key Points**

- The C&E matrix must be reviewed and approved with operations, process, safety, and instrumentation disciplines.
- It is a primary input to FAT and proof test procedures.
- Each effect should reference the final element tag, the safe state action, and any timing (delays, sequencing).

#### Logic Design Principles

- **Simplicity**: use simple, readable logic; avoid unnecessary complexity that increases systematic failure risk.
- **Determinism**: avoid dependency on non-deterministic communications or complex data handling.
- **Standard templates**: use certified, tested function blocks for voting, trip latching, and bypass handling.
- **Latching trips**: a trip must **latch** and require a deliberate **manual reset** after the initiating condition clears and permissives are satisfied.
- **First-out indication**: capture which initiator caused the trip first to aid diagnosis.
- **No dependency on the BPCS** for trip actions.
- **Fault handling**: treat sensor faults (bad quality, out-of-range, communication loss) per the SRS: typically either trip (fail-safe) or apply a time-limited degraded vote.
- **Restricted programming constructs**: follow the safety PLC vendor's safety manual (for example, restricted language subsets, limitations on loops, indirect addressing, and floating-point use) and applicable guidance such as IEC 61508-3 software requirements.

#### Voting Logic Example (2oo3 Analog Trip with Fault Handling)

The following illustrative IEC 61131-3 Structured Text shows 2oo3 analog voting with fault-degraded voting, trip latching, and manual reset. In a certified safety PLC, the equivalent function should use the vendor's certified function blocks and observe the safety manual restrictions.

```iecst
(* Illustrative 2oo3 high-high trip with fault degradation and latching *)
FUNCTION_BLOCK FB_2oo3_HighTrip
VAR_INPUT
    rPV1, rPV2, rPV3   : REAL;   (* Process values from three transmitters *)
    bBad1, bBad2, bBad3: BOOL;   (* Channel fault flags (out-of-range, loop fault, quality bad) *)
    rTripSP            : REAL;   (* Trip setpoint *)
    rDeadband          : REAL;   (* Hysteresis for reset permissive *)
    bBypass            : BOOL;   (* Authorized maintenance bypass for whole function *)
    bResetCmd          : BOOL;   (* Operator reset command *)
END_VAR
VAR_OUTPUT
    bTrip              : BOOL;   (* TRUE = trip demanded; output logic is de-energize to trip *)
    bTripLatched       : BOOL;
    bDegraded          : BOOL;
    bDeviationAlarm    : BOOL;
END_VAR
VAR
    bVote1, bVote2, bVote3 : BOOL;
    iGoodCount         : INT;
    iVotes             : INT;
    bAllBelowReset     : BOOL;
    rMax, rMin         : REAL;
    rDevLimit          : REAL := 5.0;   (* Deviation alarm limit, engineering units *)
    fbReset            : R_TRIG;
END_VAR

(* A bad channel is voted as tripped (fail-safe) *)
bVote1 := bBad1 OR (rPV1 >= rTripSP);
bVote2 := bBad2 OR (rPV2 >= rTripSP);
bVote3 := bBad3 OR (rPV3 >= rTripSP);

iVotes := BOOL_TO_INT(bVote1) + BOOL_TO_INT(bVote2) + BOOL_TO_INT(bVote3);
iGoodCount := 3 - (BOOL_TO_INT(bBad1) + BOOL_TO_INT(bBad2) + BOOL_TO_INT(bBad3));

bDegraded := iGoodCount < 3;

(* Trip when two or more channels vote to trip *)
bTrip := (iVotes >= 2);

(* Deviation alarm between healthy channels *)
rMax := MAX(rPV1, MAX(rPV2, rPV3));
rMin := MIN(rPV1, MIN(rPV2, rPV3));
bDeviationAlarm := (rMax - rMin) > rDevLimit;

(* Latch trip; manual reset only when condition cleared with hysteresis *)
bAllBelowReset := (rPV1 < (rTripSP - rDeadband)) AND
                  (rPV2 < (rTripSP - rDeadband)) AND
                  (rPV3 < (rTripSP - rDeadband)) AND
                  NOT bBad1 AND NOT bBad2 AND NOT bBad3;

fbReset(CLK := bResetCmd);

IF bTrip AND NOT bBypass THEN
    bTripLatched := TRUE;
ELSIF fbReset.Q AND bAllBelowReset THEN
    bTripLatched := FALSE;
END_IF
END_FUNCTION_BLOCK
```

**Key Points**

- A bad-quality channel is treated as a trip vote (fail-safe), which converts 2oo3 into effectively 1oo2 for the remaining healthy channels under a single fault.
- Many designs apply a **time-limited degraded vote** (for example, a faulted channel may be bypassed for a defined repair time under compensating measures), documented in the SRS.
- Bypass logic must include annunciation, authorization, and timeouts (see the bypass section).
- Reset acts only on a rising edge and only when the process has recovered with hysteresis, preventing unintended re-start.
- This code is illustrative; behavior depends on the platform, scan timing, and certified library constraints.

#### Final Element Output Logic

```iecst
(* Illustrative ESDV output with latched trip, DTT output, and open permissive *)
FUNCTION_BLOCK FB_ESDV_Output
VAR_INPUT
    bTripLatched_Any : BOOL;   (* OR of all latched causes mapped to this valve in the C&E *)
    bOpenCmd         : BOOL;   (* Operator open request *)
    bPermissivesOK   : BOOL;   (* Startup permissives satisfied *)
    bOpenLS          : BOOL;   (* Open limit switch *)
    bClosedLS        : BOOL;   (* Closed limit switch *)
END_VAR
VAR_OUTPUT
    bSolenoid        : BOOL;   (* TRUE = energized = valve held open (de-energize to trip) *)
    bFailToClose     : BOOL;   (* Valve not closed after trip + allowed time *)
    bFailToOpen      : BOOL;
END_VAR
VAR
    tonClose         : TON;
    tonOpen          : TON;
    tCloseTime       : TIME := T#15s;
    tOpenTime        : TIME := T#30s;
    bOpenSeal        : BOOL;
END_VAR

(* De-energize to trip: any latched trip drops the solenoid immediately *)
IF bTripLatched_Any THEN
    bOpenSeal := FALSE;
ELSIF bOpenCmd AND bPermissivesOK THEN
    bOpenSeal := TRUE;
END_IF

bSolenoid := bOpenSeal AND NOT bTripLatched_Any;

(* Position discrepancy monitoring *)
tonClose(IN := NOT bSolenoid AND NOT bClosedLS, PT := tCloseTime);
tonOpen (IN := bSolenoid AND NOT bOpenLS,       PT := tOpenTime);

bFailToClose := tonClose.Q;
bFailToOpen  := tonOpen.Q;
END_FUNCTION_BLOCK
```

**Key Points**

- Trip priority is absolute: the trip term appears in the output equation, not only in a seal-in condition.
- Fail-to-close alarms reveal a stuck valve after a trip; the alarm informs operators but does not replace the safety function.
- Open permissives prevent re-opening until conditions are safe.

### Bypass, Override, and Inhibit Management

Bypasses reduce protection and are among the most common contributors to incidents involving safety systems. A disciplined design includes:

- **Types**: maintenance bypass (device or channel), operating override (for example, startup permissive), inhibit (for example, detector inhibit), and force (software force).
- **Authorization**: key switches, password-protected engineering access, and a **permit-to-work** link; bypasses are authorized by designated personnel only.
- **Annunciation**: persistent operator alarm and HMI indication while any bypass is active; a bypass summary display.
- **Time limits**: automatic expiry or a periodic reminder alarm; maximum durations defined in procedures.
- **Compensating measures**: additional surveillance, restricted operation, or temporary protection while bypassed.
- **Interlocking restrictions**: limits such as no more than one bypass active per SIF, or no bypass of both the sensors and the final elements in the same SIF.
- **Logging**: automatic event logging with timestamp, user, and reason.
- **Hardware versus software bypass**: hardware key-switch bypasses can be less susceptible to software errors, but also require physical access controls and checks that the bypass is not left active.

```mermaid
flowchart TD
    A[Maintenance Requires Bypass] --> B[Risk Assessment and Compensating Measures]
    B --> C[Permit and Authorization]
    C --> D[Activate Bypass - Key or Engineering Access]
    D --> E[Operator Alarm and Bypass Log Entry]
    E --> F[Perform Work and Test]
    F --> G[Remove Bypass]
    G --> H[Verify Function Restored and Alarm Cleared]
    H --> I[Close Permit and Update Records]
    E --> J{Time Limit Reached?}
    J -- Yes --> K[Escalate or Auto-Restore Protection]
```

### Manual Initiation and Reset

- **Manual ESD pushbuttons**: hard-wired where possible to the logic solver or directly to final elements, mushroom-head, protected against accidental operation, distributed at control room, exits, muster points, and process areas. They must function independently of the HMI.
- **Reset philosophy**: resets are **manual**, performed at defined locations, and only after the initiating condition has cleared. Reset should not automatically restart equipment.
- **Reset sequencing**: first reset the logic trip (system reset), then valve reset (re-open), then equipment restart, each with permissives.
- **Safeguard against repeated resets**: reset commands require a rising edge and may have a lockout or confirmation to avoid reset against persistent faults.

### Power, Utilities, and Fail-Safe Design

- **Redundant power supplies** for the logic solver, sensors, and outputs, preferably from independent sources (for example, dual feeds, uninterruptible power supply (UPS) with batteries).
- **Power supply monitoring** with alarms.
- **Instrument air or hydraulic supply** quality and capacity for actuators: accumulators or volume tanks sized to allow valve operation after loss of supply, with defined number of strokes.
- **Segregation** of safety cabling from control and power cabling; use of dedicated cable routes and fire-resistant cabling for critical circuits where required.
- **Grounding and surge protection** according to the vendor's guidance.
- **Hazardous area compliance**: intrinsically safe barriers, flameproof enclosures, or other protection methods suitable to the area classification.
- **Fire protection of critical elements**: fire-rated cabling and enclosures so shutdown functions remain available during a fire for the time required.

### Operator Interface and Alarm Design

#### HMI Principles

- Separate **ESD operator station** (or clearly segregated ESD displays) with safe access control.
- Display of **ESD status overview**: trip status by level, first-out cause, bypass summary, valve positions, and permissives for reset.
- Use **consistent color and symbol standards** (for example, per ISA-101 guidance).
- Make **safety-critical commands** (reset, bypass, override) require confirmation and appropriate authorization.
- Do **not** allow the HMI to be the only means of initiating the ESD.

#### Alarm Management

Apply the ISA-18.2 / IEC 62682 lifecycle:

- Prioritize ESD-related alarms; limit alarm floods during a shutdown with **alarm suppression** logic for consequential alarms where justified.
- Provide a **sequence of events (SOE)** recorder with millisecond-level time stamping for post-incident analysis.
- Clearly distinguish **diagnostic alarms** (for example, channel fault, bypass active, power supply fault) from **process trip alarms**.

### Communications and Cybersecurity

- Use **safety-certified communication protocols** for safety data between safety controllers (for example, PROFIsafe, CIP Safety, or vendor black channel protocols) where safety signals cross networks.
- Non-safety data to the BPCS or DCS (for example, via OPC or Modbus) should be **read-only** from the safety system's perspective; avoid writes that can influence safety logic.
- Apply **IEC 62443** principles: network segmentation, firewalls and data diodes, restricted engineering workstation access, patch and malware management, logging, and secure remote access.
- Use **physical key-switch protection** for the safety controller's program mode (for example, RUN versus PROGRAM position), where supported.
- Protect the **engineering workstation** and the safety application with version control and change tracking.
- **Safety and security risk assessment** should be integrated: a cyber compromise of the SIS can defeat the safety function.

### Verification and Validation

#### SIL Verification

Perform and document calculations covering:

- PFD$_{avg}$ per SIF using appropriate failure data, proof test intervals, test coverage, mission time, and common cause factors
- Architectural constraints (HFT, SFF or Route 1H/2H assessment)
- Systematic capability of devices and software
- Spurious trip rate and availability implications
- Sensitivity analysis on key assumptions

#### Factory Acceptance Test (FAT)

- Verify hardware configuration, I/O mapping, and power and redundancy behavior
- Test **every cause and effect path**, including voting and fault degradation behavior
- Verify timing and response time of logic
- Test failure injection: loss of power, loss of communication, module failure, channel faults
- Verify HMI displays, alarms, bypass behavior, and SOE
- Document deviations and corrective actions

#### Site Acceptance Test (SAT) and Commissioning

- **Loop checks** from field device to logic solver and back to final element
- **End-to-end functional tests** with real or simulated process conditions
- **Stroke time and leakage tests** on ESDVs and blowdown valves
- **Response time verification** against the SRS
- Verify fail-safe behavior on loss of air, power, and signal
- Verify bypass, reset, and interlock behavior

#### Validation Matrix

| Verification Item | Method | Evidence |
| --- | --- | --- |
| Voting and trip logic | FAT with simulated inputs | Signed test records |
| Response time | Timed end-to-end test | Recorded times vs. limits |
| Fail-safe behavior | Fault injection (power, signal, air) | Test report |
| Valve closure time and leakage | SAT with instrumentation | Stroke time and leak rate records |
| Bypass management | Procedure walkthrough and functional test | Permit and log records |
| Cybersecurity controls | Security test and review | Assessment report |

### Operation and Maintenance

- **Proof testing** at the intervals assumed in the SIL verification, covering sensors, logic, and final elements, with as-found and as-left data; partial stroke testing may supplement but not replace full proof tests.
- **Management of Change (MOC)**: any change to setpoints, logic, I/O, or hardware requires review, impact analysis on the SRS and SIL verification, testing, and updating documentation.
- **Competency and training** of operators, maintenance, and engineers.
- **Demand and failure tracking**: record trips (real and spurious) and failures to validate design assumptions.
- **Periodic functional safety assessment and audit** per IEC 61511.
- **Spares and obsolescence management** for safety hardware.
- **Documentation control**: C&E, logic listings, loop diagrams, test procedures, and as-built records are kept current.

### Worked Design Example

**Scenario**: A three-phase separator receives well fluid from an inlet header. A high-high level SIF must close the inlet shutdown valve and trip the downstream transfer pump to prevent liquid carryover into the gas compressor suction. The hazard study assigns **SIL 2** (target $PFD_{avg} < 10^{-2}$) and a process safety time of 60 seconds.

**Step 1: Define the SIF**

| Item | Specification |
| --- | --- |
| Initiator | LSHH-101 high-high level, 2oo3 voting, trip at 85 percent |
| Final elements | ESDV-101 inlet valve (close), P-201 transfer pump (trip) |
| Safe state | Inlet closed, pump stopped |
| Reset | Manual, after level below 80 percent and operator confirmation |
| Required response time | Less than or equal to 30 seconds (50 percent margin on 60 seconds) |

**Step 2: Response time budget**

| Element | Allocated Time |
| --- | --- |
| Level transmitter and filtering | 2 s |
| Logic solver (scan, voting) | 0.5 s |
| Solenoid venting and valve stroke | 15 s |
| Pump trip contactor | 1 s |
| **Total (valve path)** | 17.5 s |

$$T_{SIF} = 2 + 0.5 + 15 = 17.5\ \text{s} \leq 30\ \text{s}$$

**Output**: The response time requirement is met with margin. [Inference: values are illustrative; measured times at SAT must confirm the allocation.]

**Step 3: Architecture**

- Three independent guided-wave radar level transmitters with HART, separate process nozzles and separate power feeds
- Redundant safety PLC (dual-CPU, certified for SIL 2/3 use per its safety manual)
- ESDV-101 with spring-return pneumatic actuator, two solenoids in a 1oo2 arrangement for the trip direction, position feedback limit switches
- Pump trip via a safety-rated relay in the motor control circuit, with feedback contact monitored

**Step 4: Illustrative PFD estimate (sensor subsystem, 2oo3, $\beta = 0.05$)**

Assume $\lambda_{DU} = 1.5\times10^{-7}$ per hour per transmitter, $T_I = 8760$ h.

$$\lambda_{DU} T_I = 1.5\times10^{-7}\times 8760 = 1.314\times10^{-3}$$



$$PFD_S \approx \left((1-\beta)\lambda_{DU} T_I\right)^2 + \frac{\beta\,\lambda_{DU} T_I}{2} = (1.248\times10^{-3})^2 + 3.285\times10^{-5} \approx 3.44\times10^{-5}$$

Assume the logic solver contribution $PFD_{LS} \approx 8.8\times10^{-5}$ and the final element subsystem (1oo1 valve with 1oo2 solenoids, imperfect proof test coverage) $PFD_{FE} \approx 2.5\times10^{-3}$.

$$PFD_{SIF} \approx 3.44\times10^{-5} + 8.8\times10^{-5} + 2.5\times10^{-3} \approx 2.62\times10^{-3}$$

**Output**: $PFD_{SIF} \approx 2.6\times10^{-3}$, within the SIL 2 PFD band ($10^{-3}$ to $<10^{-2}$). The valve subsystem dominates, so partial stroke testing and improved proof test coverage are the most effective levers for margin. [Inference: numbers are illustrative; formal verification must use traceable data and the chosen calculation method.]

**Step 5: Documentation and test**

- Add LSHH-101 to the C&E matrix with its effects (ESDV-101 close, P-201 trip, alarms)
- FAT: test all 2oo3 combinations, single-channel fault degradation, latching, and reset
- SAT: apply level simulation at the transmitters (or real level excursion where feasible) and verify stroke time and pump trip

**Conclusion**

The design satisfies the SIL 2 target and response time budget on paper. Realization of the safety function in service depends on correct proof testing, bypass control, and management of change.

### Common Design Pitfalls

- **Treating ESD as a feature of the BPCS** and sharing sensors, logic, or final elements without risk assessment.
- **Missing or unclear safe state definitions**, leading to conflicting logic.
- **Over-reliance on software bypasses** with no annunciation or time limit.
- **Ignoring response time** of valves and solenoids (for example, slow closing valves, long tubing runs, undersized solenoid vent paths).
- **Excessively fast valve closure** causing surge damage.
- **Common cause oversights**: shared impulse lines, shared power, shared cable trays, and identical devices from one batch.
- **No line monitoring** on energize-to-trip circuits.
- **Automatic reset or restart** after a trip.
- **Insufficient fire protection** of cables, actuators, and tubing needed during a fire.
- **Poor C&E documentation** that does not match the logic actually implemented.
- **Inadequate cybersecurity** of the engineering workstation and network paths to the SIS.
- **Neglecting proof test provisions** (no test connections, no bypass arrangement, inaccessible valves).
- **Nuisance trips from poor setpoint choices**, leading to operators bypassing the system.
- **Skipping management of change** for "small" logic edits.

### Design Checklist

- Hazard and risk assessment completed; SIFs and target SILs allocated
- Shutdown philosophy and hierarchy documented
- SRS complete for each SIF, including safe states, response times, reset, and bypass rules
- SIS independent of BPCS (sensors, logic, final elements) or deviations justified
- Architecture selected with HFT, SFF, and PFD$_{avg}$ verified
- Sensors with diverse and independent taps where required; fault thresholds defined
- Final elements specified with fail-safe action, closure time, leakage class, and fire rating
- C&E matrix approved and traceable to logic and test procedures
- Latching trips, manual reset, first-out indication implemented
- Bypass and override management defined, annunciated, time limited, and logged
- Redundant, monitored power and utilities; air/hydraulic capacity verified
- HMI, alarms, and SOE designed per ISA-101 and ISA-18.2
- Cybersecurity measures per IEC 62443 applied
- FAT, SAT, and validation completed with documented evidence
- Proof test procedures, intervals, and MOC process established

### Related Topics

- Proof Testing and Partial Stroke Testing
- Probability of Failure on Demand
- Safety Integrity Level Determination and Layer of Protection Analysis
- Safety Requirements Specification Development
- Cause and Effect Matrix Development
- Fire and Gas System Design
- Burner Management System Design
- High Integrity Pressure Protection System Design
- Bypass and Override Management
- SIS Cybersecurity and Network Segmentation
- Functional Safety Management and Assessment
- Alarm Management and Operator Interface Design for Safety Systems
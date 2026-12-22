## Semiconductor and Electronics Manufacturing


### Overview

Semiconductor manufacturing turns silicon wafers into integrated circuits through hundreds of repeated process steps in an ultra-clean environment (a wafer fab). Electronics manufacturing assembles components onto printed circuit boards (PCBs) and finished products, most often with Surface Mount Technology (SMT). Both are high-value, high-precision, highly traceable industries, and both rely heavily on Programmable Logic Controllers (PLCs) and related controllers.

Typical PLC roles fall into three groups:

- **Process tool subsystems:** load locks, gas panels, heaters, chillers, valve manifolds, wafer handlers, and robots. Many tools use embedded industrial PCs, PLCs, or motion controllers internally, and expose a standardized host interface (SECS/GEM) to the factory.
- **Facility and utility systems:** cleanroom air handling, ultrapure water, chemical and gas distribution, exhaust and abatement, vacuum and cooling water, and power conditioning. Facility systems are the domain where general-purpose PLCs, redundant PLCs, and safety PLCs are most common.
- **Electronics assembly lines:** conveyors, printers, reflow and wave soldering ovens, test fixtures, material storage, and line-level traceability.

What distinguishes this industry from general discrete manufacturing:

- **Contamination control:** particles, airborne molecular contamination, and static discharge can scrap product.
- **Very high work-in-process (WIP) value:** a single wafer lot is worth far more than the equipment cycle that processes it, so protective interlocks and graceful fault handling carry high priority.
- **Standardized interfaces:** SEMI standards define equipment communications, carrier handoff, and data models. Electronics assembly uses IPC and SMEMA conventions.
- **Hazardous production materials:** toxic, pyrophoric, corrosive, and flammable gases and chemicals require layered safety design.
- **Full traceability:** every wafer, lot, board, and process parameter is recorded.
- **Statistical process control:** process results are managed with statistics, not only with alarms.

**Key Points**

- PLC logic in this domain covers sequencing (recipes, load locks, handshakes), regulation (pressure, temperature, flow), interlocks, data reporting, and host integration.
- Safety-critical functions (emergency off, toxic gas shutoff, fire) must not depend solely on general-purpose program logic. Use hardwired circuits and safety-rated controllers.
- Host integration normally follows the SEMI SECS/GEM family for semiconductor equipment, and SMEMA, IPC-HERMES-9852, and IPC-CFX for SMT lines.
- Code samples in this document are illustrative. Behavior varies by PLC platform, scan configuration, and tool design, and every sequence must be validated in simulation, factory acceptance testing (FAT), and site acceptance testing (SAT).
- Numeric values (setpoints, timeouts, limits) are representative starting points. Equipment manufacturers, process engineers, materials suppliers, and the applicable standards define the actual values.

---

### Manufacturing Process Overview

#### Semiconductor Front-End and Back-End

The front-end builds circuits on the wafer by repeating a pattern of film formation, patterning, and material removal or modification, layer by layer. The back-end separates, packages, and tests the dies.

```mermaid
flowchart TD
    A["Incoming wafer"] --> B["Initial clean"]
    B --> C["Film formation: oxidation or deposition"]
    C --> D["Photolithography: coat, expose, develop"]
    D --> E["Etch or ion implant"]
    E --> F["Resist strip and clean"]
    F --> G["CMP and metrology"]
    G --> H{"More layers?"}
    H -- Yes --> C
    H -- No --> I["Wafer sort and probe test"]
    I --> J["Dicing and die attach"]
    J --> K["Wire bond or flip chip"]
    K --> L["Molding and marking"]
    L --> M["Final test and burn-in"]
    M --> N["Ship"]
```

| Process Step | Purpose | Key Controlled Variables | PLC-Relevant Functions |
| --- | --- | --- | --- |
| Wet clean / wet bench | Remove particles, organics, metals, and native oxide | Bath temperature, concentration, flow, time, level | Heater control, dosing, tank level, exhaust interlocks, recipe sequencing |
| Oxidation / diffusion furnace | Grow oxide, drive in dopants | Multi-zone temperature (hundreds to about 1,100 °C), gas flow, pressure | Zone PID, gas sequencing, boat load/unload, safety shutdown |
| Photolithography track | Coat, bake, and develop resist | Plate temperature, spin speed, dispense volume, humidity | Hot/cold plate control, robot sequencing, chemical dispense |
| Plasma etch | Remove material in patterns | Gas flow, pressure, RF power, temperature, endpoint | Gas sequencing, pressure control, RF enable interlocks, recipe executor |
| Chemical vapor deposition (CVD) / physical vapor deposition (PVD) / atomic layer deposition (ALD) | Deposit films | Gas flow, pressure, temperature, power, pulse timing | Valve sequencing, MFC setpoints, vacuum interlocks |
| Ion implantation | Introduce dopants | Beam current, energy, dose, vacuum | Vacuum, source gas, interlocks, high-voltage safety |
| Chemical mechanical planarization (CMP) | Planarize surfaces | Head pressure, platen speed, slurry flow, time | Slurry delivery, motor control, run-to-run time adjustment |
| Metrology / inspection | Measure thickness, critical dimensions, defects | Stage position, environment | Material handling, data collection |
| Assembly and test | Dice, bond, mold, test | Bond force/temperature, mold temperature, test results | Handlers, sorting logic, temperature chambers |

#### SMT Electronics Assembly

```mermaid
flowchart LR
    A["Board loader"] --> B["Solder paste printer"]
    B --> C["Solder paste inspection"]
    C --> D["Pick and place"]
    D --> E["Pre-reflow AOI"]
    E --> F["Reflow oven"]
    F --> G["Post-reflow AOI or AXI"]
    G --> H["In-circuit or functional test"]
    H --> I["Conformal coat, depanel, unloader"]
```

---

### Automation Architecture and SEMI Standards

Semiconductor factories separate production automation (what is made) from facility automation (the environment and utilities that make production possible). Each equipment controller exposes a standard host interface so that factory software can manage tools from multiple vendors.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 520" width="860" height="520" role="img" aria-labelledby="fab-title">
<title id="fab-title">Fab Automation Architecture (svg_diagram)</title>
<rect x="0" y="0" width="860" height="520" fill="#ffffff" stroke="#cccccc" />
<text x="430" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#111111">Fab Automation Architecture (svg_diagram)</text>
<rect x="20" y="45" width="380" height="450" rx="8" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="35" y="66" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Production Automation</text>
<rect x="40" y="80" width="340" height="50" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="210" y="110" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">ERP / Planning / Scheduling</text>
<rect x="40" y="150" width="340" height="50" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="210" y="180" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">MES: lots, WIP, recipes, SPC</text>
<rect x="40" y="220" width="340" height="50" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="210" y="250" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">EAP / Equipment Host (SECS/GEM, EDA)</text>
<rect x="40" y="290" width="340" height="50" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="210" y="320" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Equipment Controller (GEM over HSMS)</text>
<rect x="40" y="360" width="340" height="50" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="210" y="390" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Module PLCs, motion, robots, I/O</text>
<rect x="40" y="430" width="340" height="50" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="210" y="460" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Chambers, MFCs, pumps, load ports</text>
<line x1="210" y1="130" x2="210" y2="150" stroke="#333333" stroke-width="2" marker-start="url(#arrFab)" marker-end="url(#arrFab)" />
<line x1="210" y1="200" x2="210" y2="220" stroke="#333333" stroke-width="2" marker-start="url(#arrFab)" marker-end="url(#arrFab)" />
<line x1="210" y1="270" x2="210" y2="290" stroke="#333333" stroke-width="2" marker-start="url(#arrFab)" marker-end="url(#arrFab)" />
<line x1="210" y1="340" x2="210" y2="360" stroke="#333333" stroke-width="2" marker-start="url(#arrFab)" marker-end="url(#arrFab)" />
<line x1="210" y1="410" x2="210" y2="430" stroke="#333333" stroke-width="2" marker-start="url(#arrFab)" marker-end="url(#arrFab)" />
<rect x="460" y="45" width="380" height="450" rx="8" fill="#e6f4ea" stroke="#3c8d5a" />
<text x="475" y="66" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Facility Automation</text>
<rect x="480" y="80" width="340" height="50" rx="5" fill="#ffffff" stroke="#3c8d5a" />
<text x="650" y="110" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Facility Monitoring and Control (SCADA)</text>
<rect x="480" y="150" width="340" height="50" rx="5" fill="#ffffff" stroke="#3c8d5a" />
<text x="650" y="180" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Utility PLCs: UPW, CDS, gas, exhaust, HVAC</text>
<rect x="480" y="220" width="340" height="50" rx="5" fill="#ffffff" stroke="#3c8d5a" />
<text x="650" y="250" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Safety PLC and hardwired interlocks</text>
<rect x="480" y="290" width="340" height="50" rx="5" fill="#ffffff" stroke="#3c8d5a" />
<text x="650" y="320" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Field instruments and actuators</text>
<rect x="480" y="360" width="340" height="50" rx="5" fill="#ffffff" stroke="#3c8d5a" />
<text x="650" y="390" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Subfab: pumps, abatement, chillers</text>
<rect x="480" y="430" width="340" height="50" rx="5" fill="#ffffff" stroke="#3c8d5a" />
<text x="650" y="460" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Cleanroom: FFU, pressure, T/RH, particles</text>
<line x1="650" y1="130" x2="650" y2="150" stroke="#333333" stroke-width="2" marker-start="url(#arrFab)" marker-end="url(#arrFab)" />
<line x1="650" y1="200" x2="650" y2="220" stroke="#333333" stroke-width="2" marker-start="url(#arrFab)" marker-end="url(#arrFab)" />
<line x1="650" y1="270" x2="650" y2="290" stroke="#333333" stroke-width="2" marker-start="url(#arrFab)" marker-end="url(#arrFab)" />
<line x1="650" y1="340" x2="650" y2="360" stroke="#333333" stroke-width="2" marker-start="url(#arrFab)" marker-end="url(#arrFab)" />
<line x1="650" y1="410" x2="650" y2="430" stroke="#333333" stroke-width="2" marker-start="url(#arrFab)" marker-end="url(#arrFab)" />
<line x1="380" y1="175" x2="480" y2="175" stroke="#333333" stroke-width="2" marker-start="url(#arrFab)" marker-end="url(#arrFab)" />
<text x="430" y="165" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">utility status</text>
<line x1="380" y1="315" x2="480" y2="315" stroke="#333333" stroke-width="2" marker-start="url(#arrFab)" marker-end="url(#arrFab)" />
<text x="430" y="305" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">gas, vacuum, PCW</text>
</svg>

#### Key SEMI Standards for Equipment Control

SEMI publishes the standards used for equipment integration. Editions and revisions change, so confirm the edition required by the customer or purchase specification.

| Standard | Name / Function |
| --- | --- |
| SEMI E4 / E5 | SECS-I (serial transport) and SECS-II (message content) |
| SEMI E37 | High-Speed SECS Message Services (HSMS), TCP/IP transport for SECS-II |
| SEMI E30 | Generic Equipment Model (GEM), the baseline host-equipment behavior |
| SEMI E39 | Object Services, a common way to model equipment objects |
| SEMI E40 | Process Job management |
| SEMI E94 | Control Job management |
| SEMI E87 | Carrier Management (carrier ID, slot map, access status) |
| SEMI E90 | Substrate Tracking (substrate locations and processing states) |
| SEMI E116 | Equipment Performance Tracking (module state and busy/idle tracking) |
| SEMI E10 | Definition and measurement of equipment reliability, availability, maintainability (six states) |
| SEMI E15 / E47.1 / E57 | Load port, front-opening unified pod (FOUP), and kinematic coupling mechanical interfaces |
| SEMI E84 | Enhanced carrier handoff parallel I/O interface (AMHS to tool) |
| SEMI E120 / E125 / E132 / E134 | Equipment Data Acquisition (EDA / Interface A): common equipment model, self-description, authentication, data collection |
| SEMI E148 | Time synchronization |
| SEMI S2 | Environmental, health, and safety guideline for semiconductor manufacturing equipment |
| SEMI S10 | Risk assessment and evaluation |
| SEMI S14 | Fire risk assessment and mitigation for equipment |
| SEMI S22 | Electrical design of equipment |
| SEMI F47 | Voltage sag immunity |
| SEMI E187 / E188 | Fab equipment cybersecurity and malware-free equipment integration |

#### PLC Platform Considerations

- **Determinism:** Tool-level control often needs scan or cyclic task times of a few milliseconds, with a real-time fieldbus such as EtherCAT, PROFINET, or EtherNet/IP.
- **Time synchronization:** Alarm and event timestamps must align across the tool, host, and metrology. IEEE 1588 PTP or NTP is typical, depending on the accuracy required.
- **Retentive data:** Recipes, equipment constants, carrier and substrate tracking, and counters must survive a power loss.
- **Clean-compatible hardware:** Controllers are typically mounted outside the cleanroom or in sealed enclosures, because fans, cabling, and outgassing can create contamination.
- **Redundancy:** Facility utilities commonly use hot-standby PLCs and redundant networks.
- **Power ride-through:** Required by SEMI F47 (see the Power Quality section).

---

### Cleanroom Environmental Control

#### Cleanliness Classification

ISO 14644-1 defines the maximum concentration of particles at or above a size $D$ (in µm) for ISO class $N$:

$$C_n = 10^N \times \left(\frac{0.1}{D}\right)^{2.08}$$

where $C_n$ is particles per cubic metre.

**Example**

For ISO Class 5 at $D = 0.5$ µm:

$$C_n = 10^5 \times 0.2^{2.08} \approx 3{,}520\ \text{particles/m}^3$$

| ISO Class | Max particles at 0.5 µm per m³ | Approx. legacy US Federal Standard 209E class |
| --- | --- | --- |
| 3 | 35 | 1 |
| 4 | 352 | 10 |
| 5 | 3,520 | 100 |
| 6 | 35,200 | 1,000 |
| 7 | 352,000 | 10,000 |
| 8 | 3,520,000 | 100,000 |

Advanced wafer fab process bays are typically ISO 3 to ISO 5 (often with unidirectional laminar flow). Support areas and electronics assembly areas range from ISO 7 to ISO 8, and many electronics lines run in non-classified but controlled areas.

#### Controlled Variables

| Variable | Typical Approach | Notes |
| --- | --- | --- |
| Particles | HEPA/ULPA filtration through fan filter units (FFUs), laminar flow, gowning | PLCs commonly monitor FFU status and particle counter alarms |
| Temperature | Recirculation air handlers with cooling coils and reheat | Lithography areas have the tightest tolerances (fractions of a degree Celsius) |
| Relative humidity | Makeup air unit (MAU) humidification and dehumidification | Affects resist chemistry, static charge, and corrosion |
| Differential pressure (DP) | Cascaded pressure between classified zones, with higher pressure in cleaner areas | Commonly cited values are in the range of 5 to 25 Pa per step [Inference: site standards vary] |
| Airborne molecular contamination (AMC) | Chemical filters, monitoring | Local alarm and MAU control actions |
| Air velocity | FFU speed control | Unidirectional flow typically around 0.3 to 0.5 m/s [Inference: design-dependent] |
| Vibration / EMI | Structural design, monitoring | Mainly for lithography and metrology |

#### Airflow and Pressurization Relations

Air changes per hour (ACH) for a volume $V$ (m³) and supply flow $Q$ (m³/s):

$$ACH = \frac{3600\,Q}{V}$$

For a well-mixed room, an initial particle concentration decays approximately as:

$$C(t) = C_0\,e^{-n t}$$

where $n$ is the air change rate per unit time. Real rooms with unidirectional flow behave differently, so treat this as a first estimate.

Leakage through gaps at a pressure difference $\Delta P$ is approximately:

$$Q = C_d\,A\,\sqrt{\frac{2\,\Delta P}{\rho}}$$

**Example**

A gap area of 0.01 m² at $\Delta P = 15$ Pa, with $C_d = 0.65$ and $\rho = 1.2$ kg/m³:

$$v = \sqrt{\frac{2 \times 15}{1.2}} = 5\ \text{m/s}, \qquad Q = 0.65 \times 0.01 \times 5 = 0.0325\ \text{m}^3/\text{s}$$

This is the minimum makeup air the room must supply, in addition to any exhaust, to hold the pressure.

#### PLC Logic: PI Loop Building Block

This reusable PI function block is used by later examples in this document. A *reverse-acting* loop raises its output when the process variable falls (typical for heaters and pressure build-up). A *direct-acting* loop raises its output as the process variable rises.

```pascal
FUNCTION_BLOCK FB_PI
VAR_INPUT
    bEnable   : BOOL;
    rPV       : REAL;
    rSP       : REAL;
    rKp       : REAL := 1.0;
    rTiSec    : REAL := 30.0;     // integral time, s (0 disables integral)
    rCycleSec : REAL := 0.1;      // fixed task period, s
    rOutMin   : REAL := 0.0;
    rOutMax   : REAL := 100.0;
    rTrack    : REAL := 0.0;      // output used while disabled
    bReverse  : BOOL := FALSE;    // TRUE: output rises as PV falls
END_VAR
VAR_OUTPUT
    rOut : REAL;
    bSat : BOOL;
END_VAR
VAR
    rI, rErr, rIncr, rUnsat : REAL;
END_VAR

IF (NOT bEnable) OR (rCycleSec <= 0.0) THEN
    rI   := rTrack;
    rOut := LIMIT(rOutMin, rTrack, rOutMax);
    bSat := FALSE;
    RETURN;
END_IF

IF bReverse THEN
    rErr := rSP - rPV;
ELSE
    rErr := rPV - rSP;
END_IF

IF rTiSec > 0.0 THEN
    rIncr := rKp * rErr * rCycleSec / rTiSec;
ELSE
    rIncr := 0.0;
END_IF

// Conditional integration: do not integrate further into saturation
rUnsat := rKp * rErr + rI + rIncr;
IF NOT ((rUnsat > rOutMax AND rIncr > 0.0) OR (rUnsat < rOutMin AND rIncr < 0.0)) THEN
    rI := rI + rIncr;
END_IF

rUnsat := rKp * rErr + rI;
rOut   := LIMIT(rOutMin, rUnsat, rOutMax);
bSat   := (rUnsat > rOutMax) OR (rUnsat < rOutMin);
END_FUNCTION_BLOCK
```

#### PLC Logic: Cleanroom Pressure Control with Door Feedforward

A makeup air damper (or equivalent) raises room pressure when the DP is below setpoint. An open door causes a pressure disturbance, so the logic adds a feedforward boost and suppresses alarms for a grace time after the door closes.

```pascal
FUNCTION_BLOCK FB_CleanroomPressure
VAR_INPUT
    bEnable     : BOOL;
    rDP         : REAL;               // Pa, room relative to its reference space
    rDPsp       : REAL := 15.0;
    bDoorOpen   : BOOL;
    rDoorBoost  : REAL := 10.0;       // % added to damper while a door is open
    rCycleSec   : REAL := 0.5;
    rLowAlarm   : REAL := 8.0;
    rHighAlarm  : REAL := 25.0;
    tAlarmDelay : TIME := T#30S;
    tDoorGrace  : TIME := T#60S;
END_VAR
VAR_OUTPUT
    rDamperPct : REAL;
    bLowAlarm  : BOOL;
    bHighAlarm : BOOL;
END_VAR
VAR
    pi       : FB_PI;
    tofGrace : TOF;
    tonLow   : TON;
    tonHigh  : TON;
    rFF      : REAL;
END_VAR

pi(bEnable := bEnable, rPV := rDP, rSP := rDPsp,
   rKp := 2.0, rTiSec := 20.0, rCycleSec := rCycleSec,
   rOutMin := 10.0, rOutMax := 100.0, rTrack := 40.0, bReverse := TRUE);

IF bDoorOpen THEN
    rFF := rDoorBoost;
ELSE
    rFF := 0.0;
END_IF
rDamperPct := LIMIT(0.0, pi.rOut + rFF, 100.0);

// TOF.Q stays TRUE while the door is open and for tDoorGrace after it closes
tofGrace(IN := bDoorOpen, PT := tDoorGrace);

tonLow(IN := bEnable AND NOT tofGrace.Q AND (rDP < rLowAlarm), PT := tAlarmDelay);
tonHigh(IN := bEnable AND NOT tofGrace.Q AND (rDP > rHighAlarm), PT := tAlarmDelay);
bLowAlarm  := tonLow.Q;
bHighAlarm := tonHigh.Q;
END_FUNCTION_BLOCK
```

#### PLC Logic: Airlock Door Interlock

An airlock (gowning room, pass-through) prevents both doors from opening at once so that the pressure cascade and cleanliness are preserved. Life-safety egress takes priority: electromagnetic locks must release on fire alarm through the building's life-safety circuit, independent of the PLC.

```pascal
FUNCTION_BLOCK FB_AirlockInterlock
VAR_INPUT
    bDoorAClosed     : BOOL;   // TRUE = closed (reed switch)
    bDoorBClosed     : BOOL;
    bReqA            : BOOL;   // request to open door A (card read or button)
    bReqB            : BOOL;
    bFireAlarm       : BOOL;
    bEmergencyRelease: BOOL;
    tMinClosed       : TIME := T#2S;    // both doors closed this long before granting
    tGrantTimeout    : TIME := T#15S;
    tBothOpenAlarm   : TIME := T#10S;
END_VAR
VAR_OUTPUT
    bUnlockA     : BOOL;
    bUnlockB     : BOOL;
    bBothOpenAlm : BOOL;
END_VAR
VAR
    tonClosed   : TON;
    tonGrant    : TON;
    tonBothOpen : TON;
    bGrantA, bGrantB, bOpenedSeen, bEmerg : BOOL;
END_VAR

tonClosed(IN := bDoorAClosed AND bDoorBClosed, PT := tMinClosed);
tonGrant(IN := bGrantA OR bGrantB, PT := tGrantTimeout);
bEmerg := bFireAlarm OR bEmergencyRelease;

IF NOT bGrantA AND NOT bGrantB THEN
    IF bReqA AND bDoorBClosed AND tonClosed.Q THEN
        bGrantA := TRUE;  bOpenedSeen := FALSE;
    ELSIF bReqB AND bDoorAClosed AND tonClosed.Q THEN
        bGrantB := TRUE;  bOpenedSeen := FALSE;
    END_IF
ELSE
    IF (bGrantA AND NOT bDoorAClosed) OR (bGrantB AND NOT bDoorBClosed) THEN
        bOpenedSeen := TRUE;
    END_IF
    // End the grant after the door cycled open and closed, or on timeout
    IF tonGrant.Q OR (bOpenedSeen AND bDoorAClosed AND bDoorBClosed) THEN
        bGrantA := FALSE;  bGrantB := FALSE;  bOpenedSeen := FALSE;
    END_IF
END_IF

bUnlockA := bEmerg OR bGrantA;
bUnlockB := bEmerg OR bGrantB;

tonBothOpen(IN := NOT bDoorAClosed AND NOT bDoorBClosed, PT := tBothOpenAlarm);
bBothOpenAlm := tonBothOpen.Q;
END_FUNCTION_BLOCK
```

---

### Process Utilities

#### Ultrapure Water (UPW)

UPW rinses wafers throughout the process. Key quality attributes are resistivity (theoretical maximum about 18.18 MΩ·cm at 25 °C, commonly reported as 18.2), total organic carbon (TOC, in ppb), dissolved oxygen, silica, particles, and bacteria.

PLC and control functions:

- **Distribution loop:** Variable-speed pumps hold loop pressure or flow, a back-pressure control valve holds return pressure, and a minimum flow velocity is maintained to limit biofilm formation.
- **Polishing train:** The PLC monitors mixed-bed ion exchange, UV oxidation lamps, degassing membranes, and ultrafiltration, and sequences regeneration or replacement alarms.
- **Quality monitoring:** Inline analyzers feed alarms and divert valves. Analyzers usually output temperature-compensated resistivity, so the PLC should not apply a second compensation.
- **Sanitization:** Scheduled hot-water or chemical sanitization sequences require valve lineups and interlocks.
- **Off-spec response:** A common pattern is to divert off-spec water at the polisher outlet to recirculation or drain with on-delay and off-delay timers and a hysteresis band, so that noise does not cause valve chatter. Whether and how consumers are notified is a site decision.

#### Process Gases and Chemicals

| System | Typical PLC Functions | Typical Hazards |
| --- | --- | --- |
| Bulk gases (N₂, Ar, O₂, H₂, He) | Pressure/flow control, purity monitoring, changeover | Asphyxiation (inert), oxygen enrichment, fire (H₂) |
| Specialty gases (e.g., silane, phosphine, arsine, chlorine, NF₃) | Cylinder cabinet sequencing, purge cycles, leak and exhaust interlocks | Toxic, pyrophoric, corrosive |
| Bulk chemical delivery (acids, bases, solvents) | Pump control, level, filter DP, valve manifold boxes (VMBs), leak detection | Corrosive, flammable, reactive |
| Slurry delivery (CMP) | Blending, recirculation, flow control | Particle sensitivity, settling |

Specialty gas cabinets typically include automatic cylinder changeover, cycle purge (alternating vacuum and inert-gas pressurization), excess flow switches, restrictive flow orifices, pressure transducers, exhaust flow switches, flame detection for pyrophoric gases, and connection to a toxic gas monitoring (TGM) system with staged alarm levels. Cycle purge recipes come from the gas supplier and the facility safety procedures.

The following permissive block shows the fail-safe pattern. All safeties are normally-closed (TRUE = healthy), and the solenoid that holds the pneumatic cylinder valve open is de-energized on any trip. It illustrates the logic only. Real toxic gas systems use listed, safety-rated devices and manufacturer controllers.

```pascal
FUNCTION_BLOCK FB_GasCabinetPermissive
VAR_INPUT
    bExhaustFlowOK : BOOL;     // TRUE = healthy
    bToxicGasOK    : BOOL;     // TRUE = below alarm level
    bEmoOK         : BOOL;
    bFireOK        : BOOL;
    bSeismicOK     : BOOL;
    bPurgeN2OK     : BOOL;
    bReset         : BOOL;
    tExhaustDelay  : TIME := T#3S;
END_VAR
VAR_OUTPUT
    bValveEnable : BOOL;       // energize-to-open, spring-close
    iTripCause   : INT;        // 1 exhaust, 2 toxic gas, 3 EMO, 4 fire, 5 seismic, 6 purge
END_VAR
VAR
    tonExhaust : TON;
    bTripped   : BOOL;
    rtReset    : R_TRIG;
    bAllOK     : BOOL;
END_VAR

tonExhaust(IN := NOT bExhaustFlowOK, PT := tExhaustDelay);
rtReset(CLK := bReset);

bAllOK := bExhaustFlowOK AND bToxicGasOK AND bEmoOK AND bFireOK AND bSeismicOK AND bPurgeN2OK;

IF NOT bEmoOK THEN
    bTripped := TRUE;  iTripCause := 3;
ELSIF NOT bFireOK THEN
    bTripped := TRUE;  iTripCause := 4;
ELSIF NOT bToxicGasOK THEN
    bTripped := TRUE;  iTripCause := 2;
ELSIF NOT bSeismicOK THEN
    bTripped := TRUE;  iTripCause := 5;
ELSIF tonExhaust.Q THEN
    bTripped := TRUE;  iTripCause := 1;
ELSIF NOT bPurgeN2OK THEN
    bTripped := TRUE;  iTripCause := 6;
END_IF

// Latched trip: reset only by deliberate action once every condition is healthy
IF rtReset.Q AND bAllOK THEN
    bTripped := FALSE;  iTripCause := 0;
END_IF

bValveEnable := NOT bTripped AND bAllOK;
END_FUNCTION_BLOCK
```

#### Exhaust and Abatement

- **Exhaust types:** Acid, solvent, general, and toxic exhaust streams are separated. Fan and duct pressure or flow is monitored, and redundant fans are common.
- **Interlocks:** Chemical pumps, heaters, and gas flows are normally permitted only when the associated exhaust flow is proven.
- **Abatement:** Burn-wet, thermal, plasma, or point-of-use scrubbers treat process effluents, particularly perfluorocompounds (PFCs) and toxic gases. The PLC monitors fuel and oxidant flow, temperature, water level, and pH, and reports to the tool.
- **Destruction removal efficiency (DRE):**

$$DRE = \left(1 - \frac{\dot{m}_{out}}{\dot{m}_{in}}\right) \times 100\%$$

where $\dot{m}$ is the mass flow rate of the target gas. Measurements must account for dilution flow, and the method is defined by the applicable protocol.

#### Cooling Water, Compressed Air, and Power Quality

- **Process cooling water (PCW):** Closed loops with temperature control, flow, conductivity, and DP alarms.
- **Clean dry air (CDA):** Dew point, pressure, and oil/particle monitoring.
- **Voltage sag immunity (SEMI F47):** Equipment must tolerate short sags without a process interruption. Representative requirements are:

| Remaining Voltage | Duration |
| --- | --- |
| 50 % of nominal | 50 ms to 200 ms |
| 70 % of nominal | 200 ms to 500 ms |
| 80 % of nominal | 500 ms to 10 s |

Verify the exact curve in the current edition. Typical PLC AC power supplies hold up for only a few cycles, so tool designers use DC buffer modules or UPS units, fast-recovery contactors and VFD ride-through settings, and clearly defined startup behavior after a power dip.

---

### Vacuum and Gas Flow Control

#### Vacuum Fundamentals

The mean free path of a gas molecule (the average distance between collisions) is:

$$\lambda = \frac{k_B T}{\sqrt{2}\,\pi d^2 P}$$

For air near room temperature, $\lambda \approx 6.7 \times 10^{-3}\ \text{Pa·m} / P$ (about 6.7 mm at 1 Pa). The Knudsen number $Kn = \lambda / L$, where $L$ is a characteristic dimension, identifies the flow regime: viscous for $Kn < 0.01$, transitional for $0.01 < Kn < 0.5$, and molecular for $Kn > 0.5$.

In the viscous regime, with constant effective pumping speed $S_{eff}$ and negligible outgassing, the pumpdown time from $P_1$ to $P_2$ in a chamber of volume $V$ is approximately:

$$t = \frac{V}{S_{eff}}\,\ln\frac{P_1}{P_2}$$

Real pumpdowns are slower at low pressure because of outgassing, conductance limits, and pump speed variation.

#### Vacuum Hardware and Measurement

| Device | Role | Notes |
| --- | --- | --- |
| Dry roughing pump | Rough vacuum, foreline backing | Monitor current, temperature, and purge gas |
| Turbomolecular pump | High vacuum | Needs foreline pressure below its limit before start or gate valve opening |
| Cryopump | High vacuum, high pumping of water | Requires regeneration sequences |
| Capacitance manometer | Absolute, gas-independent pressure | Standard reference for process pressure control |
| Pirani gauge | Medium to rough vacuum | Reading depends on gas species |
| Cold cathode / hot ion gauge | High vacuum | Enable only below the manufacturer's maximum start pressure |
| Throttle or butterfly valve | Process pressure regulation | Usually closed-loop against a capacitance manometer |

#### Mass Flow Controllers (MFCs)

An MFC measures mass flow (often thermally) and positions a valve to hold a setpoint, expressed in standard cubic centimeters per minute (sccm). The reference temperature and pressure for "standard" vary by manufacturer and region (0 °C and 101.325 kPa is common), so confirm the definition. At 0 °C and 101.325 kPa:

$$1\ \text{sccm} \approx 4.46 \times 10^{-5}\ \text{mol/min}$$

An MFC calibrated for one gas and used for another needs a gas correction factor, so $Q_{actual} \approx Q_{indicated} \times GCF$. The residence time of gas in a chamber of volume $V$ (cm³) at pressure $P$ (Torr) with flow $Q$ (sccm) is:

$$\tau = \frac{V\,P}{Q\,P_0}, \qquad P_0 = 760\ \text{Torr}$$

**Example**

A 20 L chamber (20,000 cm³) at 0.1 Torr (100 mTorr) with 100 sccm of flow:

$$\tau = \frac{20000 \times 0.1}{100 \times 760} \approx 0.0263\ \text{min} \approx 1.6\ \text{s}$$

Residence time affects how quickly gas-composition changes take effect and how long stabilization steps should be.

#### Typical Tool I/O

| Signal | Interface | Notes |
| --- | --- | --- |
| MFC setpoint/readback | Analog 0-5 V or 0-10 V, or digital (EtherCAT, EtherNet/IP, DeviceNet, RS-485) | Digital interfaces simplify wiring and add diagnostics |
| Pressure transmitters | 0-10 V, 4-20 mA, or digital | Range chosen for the process pressure |
| Pneumatic valve manifolds | Digital outputs via I/O terminals | Valves fail closed on loss of power or air |
| Heaters | Solid-state relays with PID | Independent over-temperature protection |
| RF generators | Analog or digital interface | Enable commands must be interlocked to pressure, gas, and door conditions |
| Motors / robots | Servo drives, EtherCAT | Interlocked with chamber valves and door sensors |

#### PLC Logic: Load-Lock Sequence

A load lock transfers wafers between atmosphere and a vacuum transfer module. Core interlocks are:

- The atmospheric door and the slit valve to the transfer module must never be open together.
- The slit valve is permitted only when the load lock pressure matches the transfer module pressure.
- Pump down starts slowly (soft pump) to avoid turbulence that lifts particles, and then switches to the fast roughing path.
- Venting is allowed only when the slit valve is confirmed closed.

```pascal
FUNCTION_BLOCK FB_LoadLock
VAR_INPUT
    bReqPump       : BOOL;     // pump down and make available to the transfer module
    bReqVent       : BOOL;     // vent to atmosphere
    bAtmDoorClosed : BOOL;
    bSlitClosed    : BOOL;
    rPLL           : REAL;     // load-lock pressure, Torr
    rPTM           : REAL;     // transfer-module pressure, Torr
    rSlowToFast    : REAL := 100.0;
    rBase          : REAL := 0.05;
    rEqualize      : REAL := 0.02;
    rVentDone      : REAL := 750.0;
    tSlowTimeout   : TIME := T#120S;
    tFastTimeout   : TIME := T#180S;
    tVentTimeout   : TIME := T#120S;
    bReset         : BOOL;
END_VAR
VAR_OUTPUT
    bSoftValve      : BOOL;
    bRoughValve     : BOOL;
    bVentValve      : BOOL;
    bAtmDoorRelease : BOOL;
    bSlitPermit     : BOOL;
    iState          : INT;     // 0 vented, 2 slow rough, 3 fast rough, 4 vacuum ready, 5 venting, 6 fault
    iFault          : INT;     // 1 door open under vacuum, 2/3/5 timeouts, 4 pressure excursion
END_VAR
VAR
    tonSlow, tonFast, tonVent : TON;
END_VAR

tonSlow(IN := (iState = 2), PT := tSlowTimeout);
tonFast(IN := (iState = 3), PT := tFastTimeout);
tonVent(IN := (iState = 5), PT := tVentTimeout);

CASE iState OF
    0:  // vented idle
        IF bReqPump AND bAtmDoorClosed THEN
            iFault := 0;  iState := 2;
        END_IF

    2:  // soft pump
        IF NOT bAtmDoorClosed THEN
            iFault := 1;  iState := 6;
        ELSIF tonSlow.Q THEN
            iFault := 2;  iState := 6;
        ELSIF rPLL <= rSlowToFast THEN
            iState := 3;
        END_IF

    3:  // fast rough
        IF NOT bAtmDoorClosed THEN
            iFault := 1;  iState := 6;
        ELSIF tonFast.Q THEN
            iFault := 3;  iState := 6;
        ELSIF rPLL <= rBase THEN
            iState := 4;
        END_IF

    4:  // vacuum ready
        IF NOT bAtmDoorClosed THEN
            iFault := 1;  iState := 6;
        ELSIF bReqVent AND bSlitClosed THEN
            iState := 5;
        ELSIF rPLL > (rBase * 10.0) THEN
            iFault := 4;  iState := 6;     // pressure excursion
        END_IF

    5:  // venting (inert gas, restricted flow)
        IF tonVent.Q THEN
            iFault := 5;  iState := 6;
        ELSIF rPLL >= rVentDone THEN
            iState := 0;
        END_IF

    6:  // fault: all valves closed, reset is deliberate
        IF bReset AND bSlitClosed THEN
            IF rPLL < rVentDone THEN
                iState := 5;               // return to atmosphere through the vent path
            ELSE
                iState := 0;
            END_IF
        END_IF
END_CASE

bSoftValve      := (iState = 2);
bRoughValve     := (iState = 3);
bVentValve      := (iState = 5);
bAtmDoorRelease := (iState = 0) AND (rPLL >= rVentDone);
bSlitPermit     := (iState = 4) AND bAtmDoorClosed AND (ABS(rPLL - rPTM) <= rEqualize);
END_FUNCTION_BLOCK
```

Mechanical and hardwired interlocks on the door and slit valve should back up this logic. Whether the roughing valve stays open at base pressure is tool-specific.

#### Leak Checking

A rate-of-rise test isolates the chamber and measures the pressure rise:

$$Q_{leak} = V\,\frac{\Delta P}{\Delta t}$$

**Example**

A 50 L chamber rising 2 mTorr (0.002 Torr) over 60 s:

$$Q_{leak} = 50 \times \frac{0.002}{60} \approx 1.67 \times 10^{-3}\ \text{Torr·L/s}$$

This figure includes outgassing, so it is an upper bound on the true leak. Helium leak detection is used for finer leak localization and quantification.

---

### Process Tool Control Patterns

#### Recipe-Based Control

A recipe is an ordered list of steps with setpoints (gas flows, pressure, RF power, temperature, time) and conditions. The PLC executes the recipe, so recipe data should be structured, validated, and versioned. The data types and executor below show a pattern. In real tools the recipe often comes from the host or an internal database, and the host downloads or selects it (the SECS/GEM process program management capability).

```pascal
TYPE ST_RecipeStep :
STRUCT
    rDurationSec : REAL;
    arrMfcSP     : ARRAY[1..8] OF REAL;   // sccm
    rPressureSP  : REAL;                  // mTorr
    rRfPowerSP   : REAL;                  // W
    rTempSP      : REAL;                  // degC
    bEndpointEn  : BOOL;
END_STRUCT
END_TYPE

TYPE ST_Recipe :
STRUCT
    sName      : STRING[32];
    iStepCount : INT;
    aStep      : ARRAY[1..20] OF ST_RecipeStep;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_RecipeExecutor
VAR_INPUT
    bStart       : BOOL;
    bHold        : BOOL;
    bAbort       : BOOL;
    bReset       : BOOL;
    stRecipe     : ST_Recipe;
    rPressure    : REAL;                  // mTorr
    rPressTol    : REAL := 5.0;           // mTorr
    rCycleSec    : REAL := 0.1;
    tStabHold    : TIME := T#2S;
    tStabTimeout : TIME := T#30S;
END_VAR
VAR_OUTPUT
    iState : INT;           // 0 idle, 1 stabilize, 2 run, 3 done, 4 hold, 5 fault/abort
    iStep  : INT;
    stSP   : ST_RecipeStep; // active step setpoints
    iFault : INT;           // 10 operator abort, 11 stabilization timeout, 12 invalid recipe
END_VAR
VAR
    rtStart   : R_TRIG;
    tonStab   : TON;
    tonStabTO : TON;
    rElapsed  : REAL;
END_VAR

rtStart(CLK := bStart);
tonStab(IN := (iState = 1) AND (ABS(rPressure - stSP.rPressureSP) <= rPressTol), PT := tStabHold);
tonStabTO(IN := (iState = 1), PT := tStabTimeout);

IF bAbort AND (iState <> 0) AND (iState <> 5) THEN
    iFault := 10;  iState := 5;
END_IF

CASE iState OF
    0:  // idle
        IF rtStart.Q THEN
            IF (stRecipe.iStepCount >= 1) AND (stRecipe.iStepCount <= 20) THEN
                iStep := 1;  stSP := stRecipe.aStep[1];
                rElapsed := 0.0;  iFault := 0;  iState := 1;
            ELSE
                iFault := 12;  iState := 5;
            END_IF
        END_IF

    1:  // stabilize: wait for pressure in band for tStabHold
        IF tonStab.Q THEN
            rElapsed := 0.0;  iState := 2;
        ELSIF tonStabTO.Q THEN
            iFault := 11;  iState := 5;
        END_IF

    2:  // run: step time accumulates only while not held
        IF bHold THEN
            iState := 4;
        ELSE
            rElapsed := rElapsed + rCycleSec;
            IF rElapsed >= stSP.rDurationSec THEN
                IF iStep < stRecipe.iStepCount THEN
                    iStep := iStep + 1;
                    stSP  := stRecipe.aStep[iStep];
                    iState := 1;
                ELSE
                    iState := 3;
                END_IF
            END_IF
        END_IF

    3:  // done
        IF NOT bStart THEN
            iState := 0;
        END_IF

    4:  // hold
        IF NOT bHold THEN
            iState := 2;
        END_IF

    5:  // fault or abort: surrounding logic applies the process-specific safe state
        IF bReset THEN
            iState := 0;
        END_IF
END_CASE
END_FUNCTION_BLOCK
```

The surrounding program uses `iState = 5` to drive the safe state: RF off, process gases closed, inert purge, and the throttle valve to a defined position. The correct order is process-specific, so follow the tool manufacturer's design. Endpoint detection (optical emission, interferometry) normally ends a step early and is handled by dedicated hardware or the tool controller, with the PLC consuming an endpoint flag.

#### Wafer Handling and Material Tracking

Wafers move in FOUPs (typically 25 wafers for 300 mm). A load port opens the FOUP, a front-end module robot maps and transfers wafers, an aligner orients the notch, and transfer-module robots serve process chambers.

SEMI E87 and E90 define how carriers and substrates are tracked:

| Model | States / Information |
| --- | --- |
| Carrier (E87) | ID verification, slot map verification, access status |
| Substrate location (E90) | At source, at work, at destination |
| Substrate processing (E90) | Needs processing, in process, processed, aborted, stopped, rejected, lost, skipped |

PLC-level responsibilities include wafer presence sensing (vacuum, edge grip, mapping sensors), robot-to-chamber interlocks, and consistent tracking so that no state advances without sensor confirmation. A lost or mismatched wafer should raise an alarm and stop motion, because a wafer collision can scrap multiple wafers and damage the tool.

---

### Host Integration: SECS/GEM and Data Collection

#### Layers and Concepts

- **SECS-II messages** are named by stream and function (for example S1F13). An odd function is a primary message, and the next even function is its reply.
- **HSMS (E37)** carries SECS-II over TCP/IP. The host and equipment connect as active and passive entities and exchange select, data, and link-test messages.
- **GEM (E30)** defines the minimal behavior a tool must support so that a host can use it consistently.
- **GEM300** adds the 300 mm automation standards: carrier management, process and control jobs, and substrate tracking.
- **EDA (Interface A)** is the separate data-acquisition interface, designed for high-volume equipment data collection.

Core identifiers:

| Identifier | Meaning |
| --- | --- |
| SVID | Status variable ID (current values such as pressure, temperature) |
| ECID | Equipment constant ID (host-adjustable parameters) |
| CEID | Collection event ID (something happened) |
| RPTID | Report ID (a collection of variable values the host defines) |
| ALID | Alarm ID |
| RCMD | Remote command (START, STOP, PAUSE, RESUME, and so on) |

#### Common Messages

| Message | Purpose |
| --- | --- |
| S1F1 / S1F2 | Are You There / On-Line Data |
| S1F13 / S1F14 | Establish Communications |
| S1F3 / S1F4 | Selected Equipment Status |
| S1F15 / S1F16, S1F17 / S1F18 | Request OFF-LINE, Request ON-LINE |
| S2F13 / S2F14, S2F15 / S2F16 | Equipment Constant Request, Equipment Constant Send |
| S2F17 / S2F18, S2F31 / S2F32 | Date and Time Request, Date and Time Set |
| S2F23 | Trace Initialize Send |
| S2F33, S2F35, S2F37 | Define Report, Link Event Report, Enable/Disable Event Report |
| S2F41 / S2F42 | Host Command Send and Acknowledge |
| S5F1 / S5F2 | Alarm Report Send |
| S6F1 | Trace Data Send |
| S6F11 / S6F12 | Event Report Send |
| S7 messages | Process program management |

The equipment answers a remote command with an acknowledge code (HCACK): 0 acknowledged, 1 command does not exist, 2 cannot perform now, 3 invalid parameter, 4 acknowledged with completion signaled later by an event, 5 rejected because already in the desired condition, and 6 no such object.

#### GEM Control State Model

The control state model governs whether the host can control the tool. This diagram follows the common E30 structure. Consult the standard for the normative details.

```mermaid
stateDiagram-v2
    [*] --> EquipOffLine
    EquipOffLine --> AttemptOnLine : operator requests ON-LINE
    AttemptOnLine --> OnLine : host answers S1F1 with S1F2
    AttemptOnLine --> HostOffLine : no reply or S1F0
    HostOffLine --> OnLine : host sends S1F17 and equipment accepts
    OnLine --> HostOffLine : host sends S1F15
    OnLine --> EquipOffLine : operator requests OFF-LINE
    HostOffLine --> EquipOffLine : operator requests OFF-LINE
    state OnLine {
        [*] --> OnLineLocal
        OnLineLocal --> OnLineRemote : operator selects REMOTE
        OnLineRemote --> OnLineLocal : operator selects LOCAL
    }
```

In LOCAL the operator controls the tool and the host can only observe. In REMOTE the host may issue commands such as START.

#### PLC-Side Architecture

A common architecture keeps equipment behavior in the PLC and places the SECS/GEM stack in a gateway, an industrial PC, or a PLC library. The PLC then provides:

- **Status variables:** a structured, documented set of current values.
- **Event queue:** a time-stamped list of CEIDs with associated data. A gateway acknowledges each event before it is removed.
- **Alarm table:** ALID, text, set/clear state, and severity.
- **Equipment constants:** parameters with minimum, maximum, default, and persistence.
- **Command interface:** RCMDs with parameter validation and an HCACK response.
- **Time:** a synchronized clock so event times are comparable across the factory.

An event queue should not lose events silently. The following block holds events in a ring buffer until the gateway acknowledges them:

```pascal
TYPE ST_Event :
STRUCT
    iCEID    : DINT;
    ulTimeMs : ULINT;                    // timestamp supplied by the caller
    rData    : ARRAY[1..4] OF REAL;      // snapshot of associated variable values
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_EventQueue
VAR_INPUT
    bPush   : BOOL;
    stNew   : ST_Event;
    bPopAck : BOOL;       // gateway has taken the head event
END_VAR
VAR_OUTPUT
    stHead    : ST_Event;
    bAvail    : BOOL;
    bOverflow : BOOL;     // latched; cleared by a restart or a dedicated reset
    iCount    : INT;
END_VAR
VAR
    aBuf         : ARRAY[0..63] OF ST_Event;
    iHead, iTail : INT;
    rtPush       : R_TRIG;
    rtPop        : R_TRIG;
END_VAR

rtPush(CLK := bPush);
rtPop(CLK := bPopAck);

IF rtPush.Q THEN
    IF iCount < 64 THEN
        aBuf[iTail] := stNew;
        iTail  := (iTail + 1) MOD 64;
        iCount := iCount + 1;
    ELSE
        bOverflow := TRUE;      // policy here: drop the newest event
    END_IF
END_IF

IF rtPop.Q AND (iCount > 0) THEN
    iHead  := (iHead + 1) MOD 64;
    iCount := iCount - 1;
END_IF

bAvail := (iCount > 0);
IF bAvail THEN
    stHead := aBuf[iHead];
END_IF
END_FUNCTION_BLOCK
```

#### Equipment States and Productivity

SEMI E10 classifies tool time into six states: productive, standby, engineering, scheduled downtime, unscheduled downtime, and non-scheduled time. A PLC should track state transitions with reason codes, because accurate state data underpins availability and Overall Equipment Effectiveness (OEE) figures:

$$OEE = A \times P \times Q$$

where $A$ is availability, $P$ is performance, and $Q$ is quality yield.

**Example**

With $A = 0.90$, $P = 0.85$, and $Q = 0.98$:

$$OEE = 0.90 \times 0.85 \times 0.98 \approx 0.750$$

Little's Law links fab throughput, cycle time, and work in process:

$$WIP = \text{Throughput} \times \text{Cycle Time}$$

At 1,000 wafer starts per day and a 60-day cycle time, WIP is about 60,000 wafers (illustrative figures). This is why every unplanned stop and every wafer-handling fault carries a large cost.

---

### Material Handoff with the Automated Material Handling System (E84)

Overhead hoist transports (OHTs) and other automated material handling systems (AMHS) deliver FOUPs to load ports. SEMI E84 defines a parallel I/O handshake in which the AMHS is the active party and the load port is the passive party.

| Direction | Signals |
| --- | --- |
| AMHS (active) to equipment | VALID, CS_0 (and CS_1), TR_REQ, BUSY, COMPT, CONT |
| Equipment (passive) to AMHS | L_REQ, U_REQ, READY, HO_AVBL, ES, VA (and VS_0, VS_1) |

L_REQ is a load request and U_REQ is an unload request. READY indicates the equipment is ready for the transfer, HO_AVBL indicates handoff is available, and ES reports equipment emergency stop health.

```mermaid
sequenceDiagram
    participant A as AMHS active
    participant P as Load port passive
    A->>P: CS_0 ON and VALID ON
    P->>A: L_REQ ON
    A->>P: TR_REQ ON
    P->>A: READY ON
    A->>P: BUSY ON
    Note over A,P: Carrier is placed on the load port
    P->>A: L_REQ OFF after placement is confirmed
    A->>P: BUSY OFF then TR_REQ OFF
    A->>P: COMPT ON
    P->>A: READY OFF
    A->>P: VALID OFF and COMPT OFF and CS_0 OFF
```

Each handshake step has a timeout (the standard's TP1 through TP6 timers, commonly a few seconds for signal responses and tens of seconds for the physical transfer). Use the values from the edition and the customer specification. The following load-only passive handshake is a simplified sketch:

```pascal
FUNCTION_BLOCK FB_E84Passive_Load
VAR_INPUT
    bValid, bCS0, bTrReq, bBusy, bCompt : BOOL;   // from AMHS
    bPortReadyToLoad : BOOL;   // port empty, door closed, no alarm
    bCarrierPresent  : BOOL;
    bCarrierPlaced   : BOOL;   // all placement sensors seated
    bEquipESok       : BOOL := TRUE;
    tWaitTrReq       : TIME := T#2S;
    tWaitBusy        : TIME := T#2S;
    tWaitPlace       : TIME := T#60S;
    tWaitCompt       : TIME := T#2S;
    bReset           : BOOL;
END_VAR
VAR_OUTPUT
    bLReq   : BOOL;
    bUReq   : BOOL;     // always FALSE in this load-only sketch
    bReady  : BOOL;
    bHoAvbl : BOOL;
    bES     : BOOL;
    iState  : INT;      // 0 idle, 2 wait TR_REQ, 3 wait BUSY, 4 wait placement, 5 wait COMPT, 6 finish, 7 fault
    iFault  : INT;
END_VAR
VAR
    tonTr, tonBusy, tonPlace, tonCompt : TON;
END_VAR

tonTr(IN := (iState = 2), PT := tWaitTrReq);
tonBusy(IN := (iState = 3), PT := tWaitBusy);
tonPlace(IN := (iState = 4), PT := tWaitPlace);
tonCompt(IN := (iState = 5), PT := tWaitCompt);

// Handshake abort: AMHS drops VALID or CS_0 before completion, or equipment E-stop
IF (iState >= 2) AND (iState <= 5) AND (NOT bValid OR NOT bCS0 OR NOT bEquipESok) THEN
    iFault := 9;  iState := 7;
END_IF

CASE iState OF
    0:  IF bValid AND bCS0 AND bPortReadyToLoad AND bEquipESok THEN
            iFault := 0;  iState := 2;
        END_IF
    2:  IF bTrReq THEN
            iState := 3;
        ELSIF tonTr.Q THEN
            iFault := 1;  iState := 7;
        END_IF
    3:  IF bBusy THEN
            iState := 4;
        ELSIF tonBusy.Q THEN
            iFault := 2;  iState := 7;
        END_IF
    4:  IF bCarrierPresent AND bCarrierPlaced THEN
            iState := 5;
        ELSIF tonPlace.Q THEN
            iFault := 3;  iState := 7;
        END_IF
    5:  IF (NOT bBusy) AND (NOT bTrReq) AND bCompt THEN
            iState := 6;
        ELSIF tonCompt.Q THEN
            iFault := 4;  iState := 7;
        END_IF
    6:  IF (NOT bValid) AND (NOT bCompt) THEN
            iState := 0;
        END_IF
    7:  IF bReset AND (NOT bValid) THEN
            iState := 0;
        END_IF
END_CASE

bES     := bEquipESok;
bUReq   := FALSE;
bLReq   := (iState >= 2) AND (iState <= 4);
bReady  := (iState >= 3) AND (iState <= 5);
bHoAvbl := bEquipESok AND (iState <> 7);
END_FUNCTION_BLOCK
```

Map `tWaitTrReq`, `tWaitBusy`, `tWaitPlace`, and `tWaitCompt` to the applicable E84 timeout parameters. Unload handshakes use U_REQ and a mirrored sequence, and a light curtain on the port is commonly part of the integration.

---

### Electronics Manufacturing Details

#### Line Integration: SMEMA, IPC-HERMES-9852, and IPC-CFX

- **SMEMA** (Surface Mount Equipment Manufacturers Association) is a long-standing hardwired handshake between adjacent machines: *Board Available* (upstream output) and *Machine Ready* (downstream output).
- **IPC-HERMES-9852** (The Hermes Standard) is an Ethernet-based machine-to-machine board handover protocol that carries board and product data and replaces the hardwired signals.
- **IPC-CFX** (Connected Factory Exchange, IPC-2591) is a message-based standard for publishing machine events and data to a message broker.
- **IPC-1782** describes traceability requirements at different levels of rigor.

The following conveyor block implements the SMEMA pattern with a jam timer:

```pascal
FUNCTION_BLOCK FB_SmemaConveyor
VAR_INPUT
    bUpBoardAvail : BOOL;     // upstream: board available
    bDnReady      : BOOL;     // downstream: machine ready
    bEntrySensor  : BOOL;     // TRUE = board present at entry
    bExitSensor   : BOOL;     // TRUE = board present at exit stop
    bRun          : BOOL;     // line enabled, no E-stop
    tJam          : TIME := T#20S;
    bReset        : BOOL;
END_VAR
VAR_OUTPUT
    bReadyOut : BOOL;         // to upstream: ready to receive
    bAvailOut : BOOL;         // to downstream: board available
    bMotor    : BOOL;
    iState    : INT;          // 0 wait board, 1 receiving, 2 hold, 3 transfer out
    bJam      : BOOL;
END_VAR
VAR
    tonJam : TON;
END_VAR

CASE iState OF
    0:  IF bRun AND bEntrySensor THEN iState := 1; END_IF
    1:  IF bExitSensor THEN iState := 2; END_IF
    2:  IF bDnReady AND bRun THEN iState := 3; END_IF
    3:  IF NOT bExitSensor THEN iState := 0; END_IF
END_CASE

tonJam(IN := ((iState = 1) OR (iState = 3)) AND bRun, PT := tJam);
IF tonJam.Q THEN
    bJam := TRUE;
END_IF
IF bReset THEN
    bJam := FALSE;  iState := 0;     // operator clears the board first
END_IF

bReadyOut := bRun AND NOT bJam AND (iState = 0);
bAvailOut := (iState = 2) OR (iState = 3);
bMotor    := bRun AND NOT bJam AND (((iState = 0) AND bUpBoardAvail) OR (iState = 1) OR (iState = 3));
END_FUNCTION_BLOCK
```

#### Solder Paste Printing, Placement, and Inspection

- **Printers:** The PLC or machine controller coordinates board transport, stencil alignment, squeegee speed and pressure, and underside cleaning intervals. Solder paste inspection (SPI) measures volume and height and feeds corrections back.
- **Pick and place:** Machine controllers manage high-speed motion, vision, and feeders. Line-level PLCs handle buffers, routing, and material tracking.
- **Inspection:** Automated optical inspection (AOI) and automated X-ray inspection (AXI) pass or fail boards and route failures to repair.
- **Moisture-sensitive devices (MSDs):** Parts are classified by moisture sensitivity (J-STD-020) and controlled under J-STD-033, with a limited floor life after exposure. Dry cabinets (commonly maintained at about 5 % RH or lower) are monitored, and exposure time is tracked with the material tracking system.

#### Reflow Soldering

A reflow oven moves boards on a conveyor through heated zones. A typical lead-free profile for SAC305 solder (about 217 to 220 °C liquidus) has these stages, with representative values only:

| Stage | Typical Intent | Representative Values |
| --- | --- | --- |
| Preheat | Controlled ramp, limit thermal shock | Ramp about 1 to 3 °C/s to roughly 150 °C |
| Soak | Equalize temperature, activate flux | About 150 to 200 °C for 60 to 120 s |
| Reflow | Form solder joints | Time above liquidus about 30 to 90 s, peak about 235 to 250 °C |
| Cooling | Solidify joints | Ramp limited, often a few °C/s |

The solder paste datasheet and component maximum body temperature (J-STD-020 classification) govern the actual profile. The time spent in a zone of length $L$ at conveyor speed $v$ is:

$$t_{zone} = \frac{L}{v}$$

**Example**

With a conveyor at 0.8 m/min (0.0133 m/s) and zone length 0.4 m:

$$t_{zone} = \frac{0.4}{0.0133} = 30\ \text{s}$$

Changing conveyor speed therefore changes every zone's dwell time and the whole profile. The profile is verified with a thermocouple profiler board, not only by the oven's zone setpoints.

Oven control functions are multi-zone PID with time-proportional outputs to solid-state relays, conveyor speed regulation, cooling-fan control, optional nitrogen atmosphere with an oxygen concentration limit, exhaust flow monitoring, and an alarm on conveyor stop with boards inside (a board left in a hot zone is damaged). An independent hardwired over-temperature limit should protect each heater zone.

```pascal
FUNCTION_BLOCK FB_TimeProportional
VAR_INPUT
    rPct       : REAL;            // 0..100
    rWindowSec : REAL := 2.0;
    rCycleSec  : REAL := 0.1;
END_VAR
VAR_OUTPUT
    bOut : BOOL;
END_VAR
VAR
    rElapsed : REAL;
END_VAR

rElapsed := rElapsed + rCycleSec;
IF rElapsed >= rWindowSec THEN
    rElapsed := rElapsed - rWindowSec;
END_IF
bOut := rElapsed < (LIMIT(0.0, rPct, 100.0) / 100.0 * rWindowSec);
END_FUNCTION_BLOCK

FUNCTION_BLOCK FB_ReflowZone
VAR_INPUT
    bEnable      : BOOL;
    rPV          : REAL;              // thermocouple, degC
    rSP          : REAL;
    rKp          : REAL := 4.0;       // % per degC
    rTiSec       : REAL := 40.0;
    rMaxPct      : REAL := 100.0;
    rDevBand     : REAL := 3.0;       // degC
    rHighLimit   : REAL := 320.0;     // software over-temperature, degC
    bTcOK        : BOOL := TRUE;
    bAlarmArmed  : BOOL;              // set after the oven first reports ready
    tDevDelay    : TIME := T#60S;
    rCycleSec    : REAL := 0.1;
END_VAR
VAR_OUTPUT
    bHeater   : BOOL;
    rOutPct   : REAL;
    bInBand   : BOOL;
    bDevAlarm : BOOL;
    bOverTemp : BOOL;
END_VAR
VAR
    pi     : FB_PI;
    tpo    : FB_TimeProportional;
    tonDev : TON;
END_VAR

bOverTemp := (rPV > rHighLimit) OR (NOT bTcOK);

pi(bEnable := bEnable AND NOT bOverTemp, rPV := rPV, rSP := rSP,
   rKp := rKp, rTiSec := rTiSec, rCycleSec := rCycleSec,
   rOutMin := 0.0, rOutMax := rMaxPct, rTrack := 0.0, bReverse := TRUE);
rOutPct := pi.rOut;

tpo(rPct := rOutPct, rWindowSec := 2.0, rCycleSec := rCycleSec);
bHeater := tpo.bOut AND bEnable AND NOT bOverTemp;

bInBand := bEnable AND NOT bOverTemp AND (ABS(rPV - rSP) <= rDevBand);
tonDev(IN := bEnable AND bAlarmArmed AND NOT bInBand, PT := tDevDelay);
bDevAlarm := tonDev.Q;
END_FUNCTION_BLOCK
```

An oven-ready decision aggregates the zones:

```pascal
// In the oven program (10 zones assumed), with aZone : ARRAY[1..10] OF FB_ReflowZone
bAllInBand := TRUE;
FOR i := 1 TO 10 DO
    bAllInBand := bAllInBand AND aZone[i].bInBand;
END_FOR
tonReady(IN := bAllInBand, PT := T#120S);
bOvenReady := tonReady.Q;           // allows the conveyor to accept boards
bAlarmArmed := bAlarmArmed OR bOvenReady;
```

#### Wave Soldering and Selective Soldering

Through-hole and mixed assemblies use wave or selective soldering. The control functions are flux spray, preheat control, solder pot temperature (commonly about 250 to 260 °C for lead-free alloys [Inference: process dependent]), conveyor speed and angle, wave height, nitrogen inerting, and solder level monitoring.

#### Test and Traceability

- **Test:** In-circuit test, flying probe, functional test, and boundary scan. PLC-controlled fixtures manage pneumatic clamps, vacuum, relay matrices, light curtains, and pass or fail routing.
- **Traceability:** Boards are identified by 1D or 2D codes and linked to process data (paste lot, placement machine, reflow profile, inspection results, test results). Each machine reads the ID, retrieves instructions, and posts its results. If the ID cannot be read or verified, the board should be routed to a hold area and not processed silently.
- **Electrostatic discharge (ESD):** ANSI/ESD S20.20 and IEC 61340-5-1 define ESD control programs. PLC inputs from wrist-strap monitors, ionizer monitors, and humidity sensors can gate line operation. Assembly areas often control relative humidity (commonly in the neighborhood of 40 to 60 %, site specific) to limit static generation.

---

### Statistical and Advanced Process Control

#### Statistical Process Control (SPC)

For subgroup averages of size $n$ with mean $\bar{\bar{x}}$ and process standard deviation $\sigma$, the three-sigma control limits are:

$$UCL,\ LCL = \bar{\bar{x}} \pm \frac{3\sigma}{\sqrt{n}}$$

Process capability indices compare spread to specification limits:

$$C_p = \frac{USL - LSL}{6\sigma}, \qquad C_{pk} = \min\left(\frac{USL - \mu}{3\sigma},\ \frac{\mu - LSL}{3\sigma}\right)$$

**Example**

A reflow peak temperature with $USL = 250$ °C, $LSL = 235$ °C, $\mu = 242$ °C, and $\sigma = 2.0$ °C:

$$C_p = \frac{15}{12} = 1.25, \qquad C_{pk} = \min\left(\frac{8}{6},\ \frac{7}{6}\right) = 1.17$$

The mean sits below the centre of the window, so $C_{pk} < C_p$.

#### Run-to-Run (R2R) Control

R2R control adjusts a recipe parameter between runs from metrology results. An exponentially weighted moving average (EWMA) estimate of a CMP removal rate $RR$ is updated as:

$$\widehat{RR}_{k} = \lambda\,RR_{meas,k} + (1 - \lambda)\,\widehat{RR}_{k-1}$$

and the polish time for target removal $T$ is $t = T / \widehat{RR}$.

**Example**

With $T = 600$ nm, previous estimate 300 nm/min, measured 280 nm/min, and $\lambda = 0.3$:

$$\widehat{RR} = 0.3 \times 280 + 0.7 \times 300 = 294\ \text{nm/min}, \qquad t = \frac{600}{294} \approx 2.04\ \text{min} \approx 122\ \text{s}$$

R2R algorithms usually run in the APC or MES layer, and the PLC receives adjusted parameters. The guardrails (absolute limits, maximum step per run, invalid-data rejection) should be enforced at the equipment level, as in the block below.

```pascal
FUNCTION_BLOCK FB_R2R_EWMA
VAR_INPUT
    bUpdate     : BOOL;          // rising edge: new valid metrology result
    rMeasRate   : REAL;          // measured removal rate, nm/min
    rTarget     : REAL;          // target removal, nm
    rLambda     : REAL := 0.3;
    rRateInit   : REAL := 300.0;
    rTimeMin    : REAL := 60.0;  // s
    rTimeMax    : REAL := 180.0; // s
    rMaxStepPct : REAL := 10.0;  // maximum change per run, %
    bReset      : BOOL;
END_VAR
VAR_OUTPUT
    rRateEst : REAL;
    rTimeSec : REAL;
    bClamped : BOOL;
END_VAR
VAR
    rtUpd : R_TRIG;
    rRaw  : REAL;
    rPrev : REAL;
END_VAR

rtUpd(CLK := bUpdate);

IF bReset OR (rRateEst <= 0.0) THEN
    rRateEst := rRateInit;
    rPrev    := 0.0;
END_IF

IF rtUpd.Q AND (rMeasRate > 0.0) THEN
    rRateEst := rLambda * rMeasRate + (1.0 - rLambda) * rRateEst;
END_IF

rRaw     := rTarget / rRateEst * 60.0;      // seconds
bClamped := FALSE;

IF rPrev > 0.0 THEN
    IF rRaw > rPrev * (1.0 + rMaxStepPct / 100.0) THEN
        rRaw := rPrev * (1.0 + rMaxStepPct / 100.0);  bClamped := TRUE;
    ELSIF rRaw < rPrev * (1.0 - rMaxStepPct / 100.0) THEN
        rRaw := rPrev * (1.0 - rMaxStepPct / 100.0);  bClamped := TRUE;
    END_IF
END_IF

IF rRaw > rTimeMax THEN
    rRaw := rTimeMax;  bClamped := TRUE;
ELSIF rRaw < rTimeMin THEN
    rRaw := rTimeMin;  bClamped := TRUE;
END_IF

rTimeSec := rRaw;
IF rtUpd.Q THEN
    rPrev := rTimeSec;
END_IF
END_FUNCTION_BLOCK
```

#### Fault Detection, Yield, and Predictive Maintenance

- **Fault detection and classification (FDC):** Process signals (pressures, flows, RF power, temperatures, motor currents) are collected as traces and compared to reference behavior. The PLC must supply consistent sampling and step or recipe context. Sampling rates of 1 to 10 Hz are common for many signals, but they vary [Inference].
- **Predictive maintenance:** Dry pump current and temperature, turbo pump vibration, fan current, and filter DP are trended for early warning. A simple health index is a normalized, filtered deviation from a baseline.
- **Yield models:** For die area $A$ and defect density $D_0$, the Poisson model gives $Y = e^{-A D_0}$. The negative binomial model, which accounts for defect clustering, is:

$$Y = \left(1 + \frac{A D_0}{\alpha}\right)^{-\alpha}$$

**Example**

With $A = 1.0$ cm², $D_0 = 0.5$ cm⁻², and $\alpha = 3$:

$$Y_{Poisson} = e^{-0.5} \approx 0.607, \qquad Y_{NB} = \left(1 + \tfrac{0.5}{3}\right)^{-3} \approx 0.630$$



---

### Safety, Hazards, and Protective Systems

| Hazard | Typical Protection | PLC Role |
| --- | --- | --- |
| Toxic / pyrophoric / corrosive gases | Gas detection, exhaust, excess flow protection, fail-closed valves, emergency gas shutoff | Monitor, annunciate, latch and report; shutoff must also work without software |
| Flammable solvents and heated baths | Independent over-temperature limit, level switches, fire suppression, exhaust | Process control, status, interlocks. Protective limits are independent of the control loop |
| Chemical release | Secondary containment, leak sensors, valve shutoff | Leak alarms and isolation sequences |
| High voltage, RF, X-ray (implanter) | Interlocked enclosures, grounding, shielding | Interlock chain monitoring |
| Robots and moving parts | Guarding, light curtains, safe torque off | Safety-rated stop and permissive logic |
| Fire | Detection, suppression, power shutdown | Interface to building fire systems, tool shutdown |
| Power loss, voltage sag | UPS, ride-through, controlled shutdown | Defined power-fail states, retentive memory |
| Emergency off (EMO) | Hardwired EMO circuit that removes hazardous energy | Monitor EMO status. The EMO circuit does not depend on the program |

Design principles:

- Provide a hardwired, tool-level EMO and clear actions per SEMI S2. Define what each EMO and interlock removes (all power, selected hazardous energy, or gas supply).
- Use safety-rated controllers or relays (SIL under IEC 61508 and 61511, or Performance Level under ISO 13849-1) for functions where the risk assessment requires them. SEMI S10 provides a risk assessment process.
- Use normally-closed, fail-safe signals and latched trips with a deliberate reset.
- Address fire and facility codes such as NFPA 318 (protection of semiconductor fabrication facilities) and insurer guidance such as FM Global data sheets. Applicability depends on jurisdiction and facility.
- In seismically active regions, seismic sensors commonly trigger gas and chemical shutoffs.

**Wet bench interlock matrix (typical)**

| Condition | Typical Response |
| --- | --- |
| Exhaust flow low | Disable heaters and chemical pumps, alarm |
| Bath over-temperature (independent switch) | Remove heater power in hardware, alarm |
| Low or high tank level | Disable heater, stop transfer, alarm |
| Leak detected in containment | Close supply, stop pumps, alarm |
| Fire detected | Shutdown per fire plan, signal facility |
| EMO pressed | Remove hazardous energy per design |

---

### Cybersecurity and Data Integrity

Fab and assembly equipment is increasingly networked, and recipes and process data are valuable intellectual property.

- **Segmentation:** Separate the equipment network from the corporate network and the host network. Use firewalls and tightly scoped rules for SECS/GEM, EDA, and OPC UA ports.
- **Secure protocols:** Use authentication and encryption where supported (EDA authentication, OPC UA security, TLS). Plain HSMS has no built-in encryption, so protect it at the network level.
- **Hardening:** Remove default credentials, disable unused services, control USB use, and manage patches through the change control process. SEMI E187 and E188 address cybersecurity and malware-free equipment integration for fab tools.
- **Frameworks:** IEC 62443 provides a general industrial control system security framework.
- **Recipe integrity:** Use version control, checksums or signatures, role-based approval, and audit logs. A wrong recipe can scrap product without raising any alarm.
- **Vendor access:** Use controlled, logged, time-limited remote access.

---

### Commissioning, Qualification, and Maintenance

1. **Factory acceptance test (FAT):** Verify I/O, interlocks, sequences, and the host interface against a simulator before shipment.
2. **Site hook-up and checkout:** Verify utilities (gases, vacuum, cooling water, power, exhaust), sensor calibration, leak rates, and EMO behavior.
3. **SECS/GEM verification:** Test the communication, control, and processing state models, event and alarm reports, equipment constants, spooling, and remote commands against a host simulator.
4. **Process qualification:** Demonstrate repeatability and capability on monitor wafers or test lots.
5. **Cleanroom qualification:** Particle counts, pressure cascade, airflow, temperature, and humidity per ISO 14644.
6. **Change control:** Document every program, recipe, and parameter change, and test each in a non-production environment first.
7. **Maintenance:** Calibrate gauges, MFCs, and analyzers on schedule, trend consumables, and perform preventive maintenance based on counters and condition data.

Development practices:

- Use modular, tested function blocks with parameter structures, and keep simulation or dry-run modes (clearly indicated) for testing without wafers or product.
- Keep configuration (setpoints, limits, timeouts) separate from logic, and store it in retentive, versioned form.
- Back up controllers after commissioning and after every change.

---

### Standards and References

| Standard | Area |
| --- | --- |
| SEMI E4, E5, E30, E37, E39, E40, E87, E90, E94, E116, E148 | Equipment communication, GEM and GEM300, tracking, time |
| SEMI E84, E15, E47.1, E57 | Carrier handoff and mechanical interfaces |
| SEMI E10 | Equipment reliability and state definitions |
| SEMI E120, E125, E132, E134 | Equipment data acquisition (EDA) |
| SEMI S2, S10, S14, S22 | Equipment safety, risk assessment, fire risk, electrical design |
| SEMI F47 | Voltage sag immunity |
| SEMI E187, E188 | Fab equipment cybersecurity |
| ISO 14644 series | Cleanrooms and controlled environments |
| NFPA 318, FM Global data sheets | Fire protection in semiconductor facilities |
| IEC 61131-3 | PLC programming languages |
| IEC 61508, IEC 61511, ISO 13849-1 | Functional safety |
| IEC 62443 | Industrial cybersecurity |
| IPC-A-610, J-STD-001 | Electronic assembly acceptability and soldering |
| J-STD-020, J-STD-033 | Moisture and reflow sensitivity classification, handling |
| IPC-HERMES-9852, IPC-CFX (IPC-2591), IPC-1782 | Machine handover, data exchange, traceability |
| ANSI/ESD S20.20, IEC 61340-5-1 | Electrostatic discharge control |

Editions and local requirements vary. Confirm the applicable versions with the customer specification and the authority having jurisdiction.

---

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Load lock pump-down timeout | Door seal leak, valve failure, pump degradation, gauge fault | Rate-of-rise test, valve feedback, pump current, compare gauges |
| Pressure instability in a process step | Throttle valve tuning, MFC fault, gauge drift, leak | Trend pressure and valve position, check MFC zero and span, leak check |
| Recipe step stabilization timeout | Setpoint unreachable, slow valve, tolerance too tight, residence time long | Compare against residence time, check tolerances and timeouts |
| E84 handshake faults | Signal wiring, timing parameters, sensor placement, AMHS timing | Capture signal timing, compare to timeout values, check placement sensors |
| Host communication loss | Network issue, HSMS timeouts, IP or port configuration, stack crash | Link-test traffic, firewall rules, gateway logs, spooling configuration |
| Pressure cascade alarm | Door left open, filter loading, damper or fan fault, sensor drift | Trend DP and damper position, check door sensors, verify sensor zero |
| Reflow zones out of band | Heater or SSR failure, thermocouple drift, gain too high, exhaust imbalance | Check zone power, compare TCs, trend output and PV |
| Board jam at conveyor | Sensor fouling, handshake mismatch, belt tension | Check sensors, SMEMA signals, jam timer logs |
| Wafer mapping mismatch | Mapping sensor fault, FOUP seating, robot calibration | Verify sensor outputs, recalibrate, check placement |
| Nuisance alarms from analyzers | No delay or hysteresis, sensor fouling | Add on-delay and deadband, clean or calibrate sensors |

---

**Conclusion**

PLC-based control in semiconductor and electronics manufacturing combines classical sequencing and regulation with strict contamination control, hazardous materials safety, standardized host interfaces, and statistical process management. Reliable systems rest on a clear separation between production automation and facility automation, hardwired and safety-rated protection for hazardous functions, deterministic and well-tested sequences (recipes, load locks, handshakes), consistent data and timestamps for the host, and disciplined validation and change control.

**Related Topics**

- SECS/GEM message design and GEM compliance testing
- GEM300 carrier, process job, and control job management
- EDA (Interface A) data collection design
- Cleanroom HVAC control and FFU network design
- Ultrapure water system control and sanitization sequences
- Specialty gas cabinet design and toxic gas monitoring
- Vacuum system design and leak detection
- Plasma tool control: RF matching, endpoint detection, and pressure control
- Wafer handling robot calibration and substrate tracking
- Run-to-run control and virtual metrology
- Fault detection and classification (FDC) model design
- Reflow profile development and thermal profiling
- IPC-CFX and IPC-HERMES-9852 implementation
- ESD control program monitoring and MSD management
- Functional safety for semiconductor equipment (SEMI S2, S10, IEC 61508)
- Fab and equipment cybersecurity (SEMI E187, IEC 62443)
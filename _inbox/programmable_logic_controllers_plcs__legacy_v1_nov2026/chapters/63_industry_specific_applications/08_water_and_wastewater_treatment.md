## Water and Wastewater Treatment


### Introduction and Industry Context

Water and wastewater utilities are among the most geographically distributed and operationally continuous applications of Programmable Logic Controllers (PLCs). A single utility may operate a surface-water treatment plant, dozens of remote pump stations, elevated storage tanks, a wastewater treatment plant, and hundreds of kilometers of pipe. Control must be reliable around the clock, tolerate communication loss, and keep working during power disturbances, floods, and extreme weather.

The sector splits into two related domains:

- **Drinking water**: abstraction (surface or groundwater), coagulation, flocculation, sedimentation, filtration, disinfection, storage, and distribution. The objective is to deliver safe, palatable water at adequate pressure.
- **Wastewater**: collection, screening, grit removal, primary treatment, biological treatment, secondary clarification, disinfection, sludge handling, and discharge or reuse. The objective is to meet discharge permit limits and protect receiving waters.

Controllers in this sector are typically a mix of PLCs at treatment plants, **Remote Terminal Units (RTUs)** or PLC-based RTUs at remote sites, and a central **SCADA** (Supervisory Control and Data Acquisition) system. Treatment plant processes rely on **PLC-based local control**, while the SCADA provides supervision, trending, alarming, and reporting.

**Key Points**

- **Continuous, long-lived operation.** Plants run 24/7 for decades, so hardware longevity, spare parts, backward compatibility, and maintainability are major design criteria.
- **Public health and environmental compliance** drive the control objectives. Disinfection, turbidity, residual chlorine, effluent quality, and overflow events are regulated and reported.
- **Wide geographic distribution** requires robust telemetry (cellular, radio, fiber, satellite) with local autonomy when communications fail.
- **Process dynamics are slow and variable.** Retention times are measured in minutes to days, and influent flow and load vary by hour, season, and storm event.
- **Energy is a major cost.** Pumping and aeration are typically the largest energy consumers, so efficiency-oriented control (variable-speed drives, dissolved oxygen control, pump scheduling) yields direct savings.
- **Harsh environments** (humidity, corrosive gases such as hydrogen sulfide, lightning, outdoor exposure) affect enclosure, instrument, and surge-protection design.
- **Cybersecurity is a public-safety concern.** Utilities are designated critical infrastructure in many jurisdictions.

### Regulatory and Standards Framework

PLC engineers do not set regulatory limits, but they must provide the monitoring, alarming, and records that demonstrate compliance. Requirements vary by country, state or province, and individual permit, so the utility's compliance staff defines the specific obligations for each project. [Unverified] Regulations and guidance are revised periodically, so confirm current versions before relying on any reference below.

| Framework | Scope | Automation Relevance |
| --- | --- | --- |
| US Safe Drinking Water Act and EPA treatment rules (for example, Surface Water Treatment Rules, Disinfectants and Disinfection Byproducts Rules, Lead and Copper Rule) | Drinking water quality and treatment technique requirements | Continuous turbidity and disinfectant residual monitoring, CT calculation, record keeping, alarm on violation |
| US Clean Water Act and NPDES permits | Wastewater discharge limits | Effluent flow, BOD, TSS, ammonia, nutrients, pH, disinfection residual, and bypass or overflow reporting |
| EU Drinking Water Directive and Urban Wastewater Treatment Directive | Drinking water and wastewater requirements in the EU | Monitoring and reporting of quality parameters and treatment performance |
| WHO Guidelines for Drinking-water Quality and Water Safety Plans | Risk-based water supply management | Critical control point monitoring concepts similar to HACCP |
| NSF/ANSI 60 and 61 | Chemicals and materials in contact with drinking water | Selection of chemicals, wetted parts, and piping materials |
| AWWA standards | Water works practice | Design and operation guidance, including valves, tanks, and disinfection |
| Ten States Standards (Recommended Standards for Water Works and Wastewater Facilities) | Design guidance in many US states | Redundancy, standby power, alarm and control requirements |
| ISA-88 and ISA-95 | Batch control and enterprise integration | Batch processes such as sequencing batch reactors and filter backwash |
| ISA-18.2 and EEMUA 191 | Alarm management | Alarm rationalization and performance monitoring |
| IEC 62443 | Industrial cybersecurity | Zones and conduits, security levels |
| America's Water Infrastructure Act (AWIA) and similar laws, TSA/CISA guidance, NIS2 (EU) | Resilience and cyber risk assessment for water systems | Risk assessments, emergency response, and network security |
| NFPA 70 (NEC), NFPA 820, ATEX/IECEx | Electrical installation and hazardous areas | Classification of wet wells, digesters, and headworks areas for flammable gas |
| ISO 13849-1, IEC 62061, ISO 12100 | Machinery safety | Safety functions on machines such as screens, mixers, and conveyors |
| IEC 61511 and IEC 61508 | Functional safety for process industries | Safety instrumented systems for chlorine, ozone, and digester gas hazards |
| OSHA lockout/tagout and confined space rules (US) | Worker safety | Isolation points, gas monitoring, confined space entry interlocks |

### Treatment Process Overview

#### Drinking Water Treatment Train

```mermaid
flowchart LR
    A["Raw water intake and screening"] --> B["Raw water pumping"]
    B --> C["Coagulation and rapid mix"]
    C --> D["Flocculation"]
    D --> E["Sedimentation or DAF"]
    E --> F["Filtration"]
    F --> G["Disinfection"]
    G --> H["Clearwell storage"]
    H --> I["High service pumping"]
    I --> J["Distribution system and storage tanks"]
    K["Chemical feed: coagulant, pH adjust, fluoride, corrosion control"] -.-> C
    L["Filter backwash and residuals handling"] -.-> F
    M["Chlorine or chloramine dosing"] -.-> G
```

| Stage | Purpose | Dominant Control Concerns |
| --- | --- | --- |
| Intake and screening | Abstraction of raw water, removal of debris | Level, screen differential level, intake gate or pump control, raw water quality monitoring |
| Coagulation and rapid mix | Destabilize colloids using coagulant (for example, alum, ferric salts, polymers) | Chemical dosing proportional to flow, pH control, streaming current or jar test-based tuning |
| Flocculation | Gentle mixing to form settleable floc | Mixer speed control, velocity gradient |
| Sedimentation or dissolved air flotation | Remove floc by settling or flotation | Sludge blanket level, sludge removal sequencing, flotation air saturation |
| Filtration | Remove remaining particles (granular media, membranes) | Headloss, turbidity, filter run time, backwash sequence, filter-to-waste |
| Disinfection | Inactivate pathogens (chlorine, chloramine, UV, ozone, chlorine dioxide) | Residual and contact time, dose control, UV intensity and dose, ozone safety |
| Clearwell and storage | Provide contact time and balancing storage | Level control, baffling factor, minimum level for contact time |
| Distribution | Deliver water at pressure | Pump control, pressure zones, tank turnover, water age |

#### Wastewater Treatment Train

```mermaid
flowchart LR
    A["Collection system and lift stations"] --> B["Headworks: screening and grit removal"]
    B --> C["Primary clarification"]
    C --> D["Biological treatment: activated sludge, SBR, MBR or biofilm"]
    D --> E["Secondary clarification or membranes"]
    E --> F["Tertiary treatment: filtration, nutrient removal"]
    F --> G["Disinfection: UV or chlorine"]
    G --> H["Effluent discharge or reuse"]
    C --> S["Primary sludge"]
    E --> RAS["Return activated sludge to biological stage"]
    E --> WAS["Waste activated sludge"]
    S --> T["Thickening, digestion, dewatering"]
    WAS --> T
    T --> U["Biosolids disposal or reuse"]
```

| Stage | Purpose | Dominant Control Concerns |
| --- | --- | --- |
| Lift stations and collection | Convey sewage to the plant | Wet well level, pump alternation, overflow alarms, power failure response |
| Headworks | Remove rags, debris, and grit | Screen sequencing and differential level, grit pump and classifier control, odor and gas monitoring |
| Primary clarification | Settle solids | Sludge withdrawal timing, scum removal |
| Biological treatment | Microorganisms remove organics and nutrients | Dissolved oxygen, aeration, mixed liquor concentration, internal recycle, sludge age, nutrient removal zones |
| Secondary clarification | Separate biomass from treated water | Return and waste sludge flow, sludge blanket level |
| Tertiary treatment | Polish effluent (filtration, chemical phosphorus removal) | Chemical dosing, filter control |
| Disinfection | Reduce pathogens before discharge | UV intensity, chlorine dose, dechlorination |
| Sludge handling | Thicken, stabilize, dewater, dispose | Digester temperature and gas, polymer dosing, centrifuge or press control |

### Control System Architecture

#### Typical Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img">
<title>Water Utility Control Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="400" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Water Utility Control Architecture (svg_diagram)</text>
<rect x="260" y="40" width="280" height="50" rx="6" fill="#dbe9f6" stroke="#2f5d8a" />
<text x="400" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Central SCADA, Historian, Reporting</text>
<text x="400" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Control room, redundant servers</text>
<line x1="400" y1="90" x2="400" y2="120" stroke="#333333" stroke-width="2" />
<rect x="260" y="120" width="280" height="40" rx="6" fill="#fdf0d5" stroke="#b07a10" />
<text x="400" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Telemetry network (fiber, radio, cellular, VPN)</text>
<line x1="320" y1="160" x2="130" y2="200" stroke="#333333" stroke-width="2" />
<line x1="400" y1="160" x2="400" y2="200" stroke="#333333" stroke-width="2" />
<line x1="480" y1="160" x2="670" y2="200" stroke="#333333" stroke-width="2" />
<rect x="30" y="200" width="200" height="90" rx="6" fill="#e3f1df" stroke="#3f7a3a" />
<text x="130" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Treatment Plant</text>
<text x="130" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Redundant PLCs, remote I/O</text>
<text x="130" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Local HMI, VFDs, analyzers</text>
<text x="130" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ring Ethernet backbone</text>
<rect x="300" y="200" width="200" height="90" rx="6" fill="#f9dede" stroke="#a33a3a" />
<text x="400" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Pump Stations</text>
<text x="400" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC or RTU, level and pressure</text>
<text x="400" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Autonomous local control</text>
<text x="400" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Battery or generator backup</text>
<rect x="570" y="200" width="200" height="90" rx="6" fill="#ece3f5" stroke="#6a4a8c" />
<text x="670" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Tanks and Remote Sites</text>
<text x="670" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">RTU, solar or battery</text>
<text x="670" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Report by exception</text>
<text x="670" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Valves, level, pressure</text>
<text x="400" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Local autonomy: every site continues its basic control and protection when telemetry is lost</text>
<text x="400" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Data is buffered at the site and forwarded with original timestamps when the link returns</text>
</svg>

#### Controller Roles

- **Plant PLCs**: run treatment processes (filters, clarifiers, aeration, chemical feed). Redundant CPUs and redundant power are common on critical process areas.
- **Remote I/O and process islands**: vendor-packaged skids (membrane systems, UV reactors, dewatering units) bring their own PLCs and exchange data with the plant system through OPC UA, Modbus, EtherNet/IP, or PROFINET.
- **RTUs and PLC-based RTUs**: low-power controllers for remote pump stations, wells, reservoirs, and metering sites, designed for wide temperature ranges and low power consumption.
- **Safety systems**: dedicated safety PLCs or relays for chlorine room isolation, ozone destruct, digester gas, and machine guarding.
- **SCADA and HMI**: supervisory displays, trending, alarm management, and reporting, often with historian integration.

#### Common Platforms

[Inference] Siemens, Rockwell Automation, Schneider Electric, Mitsubishi Electric, ABB, Emerson, and Omron products appear widely in the sector, along with RTU-oriented vendors such as Schneider (SCADAPack), Emerson (ControlWave), and others. Utilities often standardize on a single platform for spares and training, so the existing standard usually decides the choice.

#### Industrial Networks and Telemetry

| Technology | Typical Use | Notes |
| --- | --- | --- |
| Ethernet ring (RSTP, MRP, HSR, PRP) | Plant backbone, redundant paths | Fast recovery after cable or switch failure |
| PROFINET, EtherNet/IP, Modbus TCP | I/O, drives, instruments | Protocol choice follows platform |
| PROFIBUS, HART, Foundation Fieldbus | Process instruments | Widely installed base in older plants |
| IO-Link | Smart sensors and valve terminals | Diagnostics and parameter backup |
| Modbus RTU, DNP3 | RTU and SCADA telemetry, meters, drives | DNP3 supports time-stamped events and report by exception |
| IEC 60870-5-104 | Telecontrol in some regions | Similar role to DNP3 |
| OPC UA | PLC to SCADA, historian, MES, cloud | Secure, structured, vendor-neutral |
| MQTT (often Sparkplug B) | Lightweight telemetry for remote sites | Efficient on constrained links, with report-by-exception behavior |
| Fiber, licensed and unlicensed radio, cellular (LTE, 5G), satellite, VPN | Wide-area links | Mix of media often used, with cybersecurity measures for each |

**Report by exception** and **store-and-forward** matter for remote sites. The RTU sends data when values change by more than a deadband, or when events occur, rather than polling continuously. Data is buffered locally and forwarded with source timestamps if the link drops.

### Instrumentation

| Measurement | Typical Technology | Notes |
| --- | --- | --- |
| Level | Ultrasonic, radar, hydrostatic (submersible) transmitters, float switches, bubblers | Ultrasonic suffers from foam, vapor, and obstructions in wet wells. Float switches often serve as independent backup |
| Flow (full pipe) | Electromagnetic, ultrasonic transit-time, Coriolis, vortex | Electromagnetic meters are common in water and sludge lines, and need full pipe and adequate straight runs |
| Flow (open channel) | Flume or weir with level sensor, area-velocity meter | Typical for influent and effluent channels |
| Pressure | Gauge, absolute, and differential transmitters | Used for pump discharge, filter headloss, and distribution pressure |
| Turbidity | Nephelometric analyzers | Regulated on filter effluent, individual filter monitoring is common |
| Chlorine residual (free, total) | Amperometric, colorimetric (DPD), or polarographic analyzers | Needs sample flow, calibration, and reagent management |
| pH and ORP | Electrode with temperature compensation | Fouling and drift require cleaning and calibration |
| Conductivity | Contacting or inductive cells | Used in membrane processes and process verification |
| Dissolved oxygen (DO) | Optical (luminescent) or electrochemical probes | Optical probes are common in aeration control |
| Ammonium, nitrate, phosphate | Ion-selective or UV-based analyzers | Support nutrient removal control |
| Total suspended solids and sludge blanket | Optical or ultrasonic probes | Used in clarifiers and thickening |
| Total organic carbon, UV transmittance (UVT) | Online analyzers | UVT affects UV disinfection dose |
| Gas detection | Chlorine, hydrogen sulfide, methane, oxygen, ozone | Safety interlocks and alarms |
| Power metering | Multi-function power meters | Energy monitoring and demand control |

**Signal handling basics.** Analog inputs are typically 4 to 20 mA, scaled to engineering units. A live-zero signal allows broken-wire detection (below roughly 3.6 mA or above roughly 21 mA is commonly treated as a fault, though thresholds depend on the instrument).

**Example**

```pascal
FUNCTION_BLOCK FB_AnalogIn
VAR_INPUT
    iRaw_mA     : REAL;    // Measured loop current
    iEngLow     : REAL;    // Engineering value at 4 mA
    iEngHigh    : REAL;    // Engineering value at 20 mA
    iFaultLow   : REAL;    // e.g. 3.6
    iFaultHigh  : REAL;    // e.g. 21.0
    iFilterTime : TIME;    // First-order filter time constant
    iCycleTime  : TIME;    // Task interval
END_VAR
VAR_OUTPUT
    oValue   : REAL;
    oBadPV   : BOOL;
END_VAR
VAR
    rScaled   : REAL;
    rFiltered : REAL;
    rAlpha    : REAL;
    bInit     : BOOL;
END_VAR

oBadPV := (iRaw_mA < iFaultLow) OR (iRaw_mA > iFaultHigh);

IF NOT oBadPV THEN
    rScaled := iEngLow + (iRaw_mA - 4.0) * (iEngHigh - iEngLow) / 16.0;

    IF TIME_TO_REAL(iFilterTime) > 0.0 THEN
        rAlpha := TIME_TO_REAL(iCycleTime) / (TIME_TO_REAL(iFilterTime) + TIME_TO_REAL(iCycleTime));
    ELSE
        rAlpha := 1.0;
    END_IF;

    IF NOT bInit THEN
        rFiltered := rScaled;
        bInit := TRUE;
    ELSE
        rFiltered := rFiltered + rAlpha * (rScaled - rFiltered);
    END_IF;
    oValue := rFiltered;
END_IF;
// On bad signal, oValue holds its last good value and oBadPV flags the fault
END_FUNCTION_BLOCK
```

The block holds the last good value on a bad signal, and downstream control logic decides the fallback (hold, manual mode, or safe state). `TIME_TO_REAL` conversion behavior and units vary by platform. This is a pattern, not a platform-specific call.

### Pumping and Lift Station Control

Pumping is a core application: raw water intake, high-service pumping, booster stations, wastewater lift stations, return and waste sludge pumping, and effluent pumping.

#### Wet Well Level Control with Alternation

A typical duplex or triplex lift station uses level setpoints: *lead pump on*, *lag pump on*, *high-level alarm*, *pumps off*, and *low-level alarm*. Pump alternation equalizes wear. If the lead pump fails, the lag pump takes over.

```mermaid
flowchart TD
    A["Wet well level rising"] --> B{"Level at or above lead ON?"}
    B -- No --> A
    B -- Yes --> C["Start lead pump"]
    C --> D{"Level at or above lag ON?"}
    D -- Yes --> E["Start lag pump"]
    D -- No --> F{"Level at or below OFF level?"}
    E --> F
    F -- Yes --> G["Stop pumps and rotate lead assignment"]
    F -- No --> D
    G --> A
    H["Level at or above high alarm"] --> I["Raise alarm, start all available pumps, notify operator"]
    J["Level at or below low alarm"] --> K["Inhibit pump start, protect against dry running"]
```

**Example**

```pascal
FUNCTION_BLOCK FB_LiftStation3
VAR_INPUT
    iLevel_m      : REAL;
    iLevelValid   : BOOL;
    iFloatHigh    : BOOL;    // Independent high-level float (TRUE = high)
    iFloatLow     : BOOL;    // Independent low-level float (TRUE = level is low)
    iLeadOn_m     : REAL;
    iLagOn_m      : REAL;
    iTrailOn_m    : REAL;
    iOff_m        : REAL;
    iHighAlarm_m  : REAL;
    iAvail        : ARRAY[1..3] OF BOOL;   // Pump available (auto, no fault, no lockout)
    iRunning      : ARRAY[1..3] OF BOOL;   // Pump running feedback
END_VAR
VAR_OUTPUT
    oRun          : ARRAY[1..3] OF BOOL;
    oHighAlarm    : BOOL;
    oLowLockout   : BOOL;
    oLevelFault   : BOOL;
END_VAR
VAR
    iLead         : INT := 1;         // Retained lead pump index
    nDemand       : INT;              // Number of pumps demanded (0 to 3)
    rtStopAll     : R_TRIG;
    bAllOff       : BOOL;
    i, k, idx, cnt: INT;
    bLevelEff     : REAL;
    bFloatOnly    : BOOL;
END_VAR

oLevelFault := NOT iLevelValid;
bFloatOnly  := oLevelFault;

// Effective demand
IF NOT bFloatOnly THEN
    oHighAlarm := (iLevel_m >= iHighAlarm_m) OR iFloatHigh;
    IF iLevel_m >= iTrailOn_m THEN nDemand := 3;
    ELSIF iLevel_m >= iLagOn_m THEN nDemand := MAX(nDemand, 2);
    ELSIF iLevel_m >= iLeadOn_m THEN nDemand := MAX(nDemand, 1);
    END_IF;
    IF iLevel_m <= iOff_m THEN nDemand := 0; END_IF;
ELSE
    // Transmitter failed: fall back to the independent floats
    oHighAlarm := iFloatHigh;
    IF iFloatHigh THEN nDemand := 2; END_IF;
    IF iFloatLow  THEN nDemand := 0; END_IF;
END_IF;

oLowLockout := iFloatLow;      // Dry-run protection from an independent device

// Rotate lead when all pumps have stopped after running
bAllOff := NOT (iRunning[1] OR iRunning[2] OR iRunning[3]);
rtStopAll(CLK := bAllOff AND (nDemand = 0));
IF rtStopAll.Q THEN
    iLead := iLead MOD 3 + 1;
END_IF;

// Assign demanded pumps in order starting at the lead, skipping unavailable pumps
oRun[1] := FALSE; oRun[2] := FALSE; oRun[3] := FALSE;
cnt := 0;
FOR k := 0 TO 2 DO
    idx := ((iLead - 1 + k) MOD 3) + 1;
    IF iAvail[idx] AND (cnt < nDemand) AND (NOT oLowLockout) THEN
        oRun[idx] := TRUE;
        cnt := cnt + 1;
    END_IF;
END_FOR;
END_FUNCTION_BLOCK
```

Starts are staggered in practice (a delay of seconds between motor starts) to limit inrush, and minimum run and off times protect motors from excessive starts per hour. Real stations add wet well cleaning (pump-down) sequences, backup float logic, and generator transfer behavior. Note that `iLead` should be declared as a retained variable so the alternation state survives a restart, and declaration syntax is platform-specific.

#### Variable Frequency Drive Pump Control

Variable Frequency Drives (VFDs) adjust speed to meet flow or pressure targets. The pump affinity laws describe how flow $Q$, head $H$, and power $P$ scale with speed $N$:

$$\frac{Q_2}{Q_1} = \frac{N_2}{N_1}, \qquad \frac{H_2}{H_1} = \left(\frac{N_2}{N_1}\right)^{2}, \qquad \frac{P_2}{P_1} = \left(\frac{N_2}{N_1}\right)^{3}$$

**Example**

Reducing pump speed from 100 percent to 80 percent reduces flow to 80 percent, head to 64 percent, and ideal power to $0.8^{3} = 0.512$, a reduction of about 49 percent. Actual savings are smaller because of efficiency changes, static head in the system, and drive losses. The affinity laws are most accurate for systems dominated by friction head, and less so where static lift is large.

**Output**

For a 75 kW pump, the idealized shaft power at 80 percent speed is about 38.4 kW. The real value depends on the pump curve and the system curve.

#### Pump Power and Efficiency

Hydraulic power and wire-to-water efficiency are:

$$P_{hyd} = \rho\, g\, Q\, H, \qquad \eta_{w2w} = \frac{P_{hyd}}{P_{electrical}}$$

**Example**

For $Q = 0.05$ m³/s, $H = 40$ m, $\rho = 1000$ kg/m³, $g = 9.81$ m/s²:

$$P_{hyd} = 1000 \times 9.81 \times 0.05 \times 40 = 19620 \text{ W} \approx 19.6 \text{ kW}$$

If the measured electrical input is 28 kW, $\eta_{w2w} \approx 0.70$. Tracking this value over time helps detect wear and fouling, and it supports energy-optimized pump scheduling.

#### Pump Protection and Sequencing

- **Dry-run protection**: low-level lockout and motor current or power monitoring.
- **Minimum flow** and recirculation valve control, so pumps are not run against closed discharge.
- **Surge and water hammer control**: soft starters or VFD ramps, slow-closing valves, surge tanks, and controlled pump stop sequences. Valve and pump ramps are coordinated so a pump trip does not cause damaging pressure transients. A transient analysis by a hydraulic engineer defines the limits.
- **Check valve and discharge valve sequencing**: open the discharge valve as the pump comes up, and close it before the pump stops, according to design.
- **Starts per hour limits** and motor winding temperature protection.
- **Power failure and restart**: staggered restarts after power restoration prevent demand spikes and surge conditions.

### Chemical Feed and Dosing Control

Chemical dosing includes coagulants, pH adjustment (caustic, lime, acid, CO2), disinfectants (sodium hypochlorite, chlorine gas, chlorine dioxide), fluoride, corrosion inhibitors, polymers, and in wastewater, carbon sources, phosphorus precipitants, and dechlorination agents.

#### Dosing Strategies

| Strategy | Description | Typical Use |
| --- | --- | --- |
| Flow-paced (feedforward) | Chemical feed proportional to process flow | Coagulant, fluoride, base dose |
| Residual or feedback trim | Feedback from a downstream analyzer adjusts the dose | Chlorine residual, pH |
| Compound loop | Flow-paced feedforward plus feedback trim | Disinfection, pH control, coagulation |
| Ratio control | Dose set as a ratio between two flows | Polymer to sludge flow |
| Batch or timed dosing | Fixed quantities by sequence | Small systems, cleaning chemicals |

The dose and the pump output are related as:

$$Q_{chem} = \frac{D \cdot Q_{water}}{C_{chem}}$$

where $D$ is the target dose (mg/L), $Q_{water}$ is process flow, and $C_{chem}$ is the chemical concentration (mg/L, as supplied).

**Example**

Sodium hypochlorite at roughly 12.5 percent available chlorine is about $125{,}000$ mg/L (approximate; real strength changes as the product ages). For a dose of 2.0 mg/L at a flow of $Q_{water} = 100$ L/s:

$$Q_{chem} = \frac{2.0 \times 100}{125000} = 0.0016 \text{ L/s} = 5.76 \text{ L/h}$$

**Output**

The metering pump must deliver about 5.8 L/h. If the process flow doubles, the pump demand doubles under flow pacing. The commanded value is checked against the pump's turndown range, and the supply tank level is monitored for chemical inventory.

**Example**

```pascal
FUNCTION_BLOCK FB_ChemFeed
VAR_INPUT
    iFlow_Ls       : REAL;     // Process flow in L/s
    iFlowValid     : BOOL;
    iDose_mgL      : REAL;     // Target dose (setpoint plus trim)
    iConc_mgL      : REAL;     // Chemical strength, mg/L as supplied
    iPumpMax_Lh    : REAL;     // Maximum pump capacity
    iPumpMin_Lh    : REAL;     // Minimum controllable output
    iEnable        : BOOL;
    iTankLow       : BOOL;
    iTrim_pct      : REAL;     // Feedback trim as percent of flow-paced demand (-20 to +20)
END_VAR
VAR_OUTPUT
    oDemand_Lh     : REAL;
    oPumpSpeed_pct : REAL;
    oRun           : BOOL;
    oLimited       : BOOL;     // Demand was clamped to pump range
    oFault         : BOOL;
END_VAR
VAR
    rBase : REAL;
END_VAR

oFault := (NOT iFlowValid) OR (iConc_mgL <= 0.0) OR (iPumpMax_Lh <= 0.0);
oRun := FALSE;
oDemand_Lh := 0.0;
oPumpSpeed_pct := 0.0;
oLimited := FALSE;

IF iEnable AND (NOT oFault) AND (NOT iTankLow) THEN
    rBase := iDose_mgL * iFlow_Ls / iConc_mgL * 3600.0;        // L/h
    oDemand_Lh := rBase * (1.0 + LIMIT(-20.0, iTrim_pct, 20.0) / 100.0);

    IF oDemand_Lh > iPumpMax_Lh THEN
        oDemand_Lh := iPumpMax_Lh; oLimited := TRUE;
    END_IF;
    IF oDemand_Lh >= iPumpMin_Lh THEN
        oRun := TRUE;
        oPumpSpeed_pct := oDemand_Lh / iPumpMax_Lh * 100.0;
    ELSE
        oLimited := TRUE;       // Below turndown; stroke-pulse strategy may apply
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Dose rate limits, a loss-of-flow-signal fallback, and a pump failure alarm (flow or pressure verification) are added in real designs. For critical disinfection, a low-residual alarm and a backup dosing pump typically complement this logic.

#### Chlorine and Hazardous Chemical Safety

Chlorine gas, ozone, sulfur dioxide, anhydrous ammonia, and strong acids and bases are hazardous. Typical protective measures include:

- **Gas detection** with alarms at low and high levels, and automatic isolation (for example, closing cylinder or ton container valves) on high-high alarm.
- **Ventilation interlocks** and scrubbers that start on a leak signal.
- **Containment** and chemical segregation to avoid mixing incompatible chemicals (for example, hypochlorite with acid).
- **Emergency shutdown** functions implemented in safety-rated logic where the risk assessment requires it (IEC 61511 or IEC 62061 approaches).
- **Eyewash and shower** status monitoring and alarm.

### Disinfection and Residual Control

#### CT Concept

The disinfection credit for a treatment plant is commonly expressed as the **CT value**, the product of residual disinfectant concentration and effective contact time:

$$CT = C \times T_{10}$$

where $C$ is the residual concentration (mg/L) at the end of the contact basin and $T_{10}$ is the time (minutes) at which 10 percent of the water has passed through the basin. $T_{10}$ is estimated using the theoretical detention time and a **baffling factor**:

$$T_{10} = BF \times \frac{V}{Q}$$

**Example**

A clearwell holds an operating volume of $V = 1200$ m³, flow $Q = 0.20$ m³/s (200 L/s), and the baffling factor $BF = 0.5$ (a moderately baffled basin):

$$T_{theoretical} = \frac{1200}{0.20} = 6000 \text{ s} = 100 \text{ min}$$



$$T_{10} = 0.5 \times 100 = 50 \text{ min}$$

With a free chlorine residual of $C = 1.2$ mg/L:

$$CT = 1.2 \times 50 = 60 \text{ mg·min/L}$$

**Output**

The achieved CT is 60 mg·min/L. The required CT depends on target organism, log inactivation, temperature, pH, and disinfectant type, and it is found in regulatory tables (for example, US EPA tables). The comparison is made continuously with live values. If the CT ratio falls below 1.0 (or the utility's internal safety margin), the system alarms and may reduce production, increase dose, or divert water.

**Example**

```pascal
FUNCTION_BLOCK FB_CTCalc
VAR_INPUT
    iResidual_mgL   : REAL;
    iResidualValid  : BOOL;
    iVolume_m3      : REAL;     // Current clearwell operating volume (from level)
    iFlow_m3s       : REAL;
    iFlowValid      : BOOL;
    iBaffling       : REAL;     // 0.1 to 1.0
    iCTRequired     : REAL;     // From regulatory table for current temperature, pH, and target log
    iMinFlow_m3s    : REAL;     // Avoid division by tiny numbers
END_VAR
VAR_OUTPUT
    oT10_min        : REAL;
    oCT_Achieved    : REAL;
    oCT_Ratio       : REAL;     // Achieved divided by required
    oAlarm          : BOOL;
    oCalcValid      : BOOL;
END_VAR

oCalcValid := iResidualValid AND iFlowValid AND (iFlow_m3s >= iMinFlow_m3s)
              AND (iBaffling > 0.0) AND (iCTRequired > 0.0);

IF oCalcValid THEN
    oT10_min     := iBaffling * (iVolume_m3 / iFlow_m3s) / 60.0;
    oCT_Achieved := iResidual_mgL * oT10_min;
    oCT_Ratio    := oCT_Achieved / iCTRequired;
    oAlarm       := (oCT_Ratio < 1.0);
ELSE
    oT10_min := 0.0; oCT_Achieved := 0.0; oCT_Ratio := 0.0;
    oAlarm := TRUE;           // Invalid inputs are treated as a compliance alarm
END_IF;
END_FUNCTION_BLOCK
```

Regulatory CT accounting often uses the lowest flow-weighted or peak-hour values and specific sampling points, so the compliance logic follows the utility's approved monitoring plan.

#### Chlorine Residual Compound-Loop Control

A common compound loop adds a flow-paced base dose and a PI trim from a downstream chlorine analyzer. Because analyzer sample lines add **transport delay** (often one to several minutes), the PI controller uses conservative gains and sometimes a Smith predictor or dead-time compensation. [Inference] Excessive gain with long delays is a typical cause of residual oscillation.

#### UV Disinfection

UV reactors deliver a dose determined by intensity and exposure time:

$$D_{UV} = I \times t \qquad (\text{mJ/cm}^2)$$

where $I$ is average intensity (mW/cm²) and $t$ is exposure time in seconds. Practical systems use validated reactors with dose-monitoring algorithms based on UV intensity sensor readings, UV transmittance (UVT), and flow, and lamp power is adjusted automatically (dose pacing). Lamp hours, lamp failure, quartz sleeve fouling (wiper control), and low-UVT alarms are PLC functions. Validated dose requirements vary by regulation and application.

#### Ozone and Advanced Oxidation

Ozone systems control generator power, oxygen or air feed, contact basin residual, and off-gas destruction. Gas monitoring, ozone destruct unit interlocks, and shutdown logic are safety-critical.

### Filtration and Backwash Control

Granular media filters run in cycles and are cleaned by backwashing when **headloss**, **turbidity**, or **run time** reaches a limit.

#### Filter Cycle

```mermaid
stateDiagram-v2
    [*] --> InService
    InService --> BackwashRequest: Headloss high, turbidity high, or run time exceeded
    BackwashRequest --> Queued: Another filter backwashing or resources unavailable
    Queued --> Draindown: Resources free
    BackwashRequest --> Draindown: Resources free
    Draindown --> AirScour: Level at target
    AirScour --> AirWaterWash: Air scour complete
    AirWaterWash --> HighRateWash: Combined wash complete
    HighRateWash --> Settle: Wash complete
    Settle --> FilterToWaste: Settle time complete
    FilterToWaste --> InService: Effluent turbidity within limit for required time
    InService --> Fault: Valve or instrument fault
    Fault --> InService: Cleared
```

Typical details:

- **Backwash queueing**: only one or a limited number of filters is backwashed at once, to protect the backwash supply and the wash water recovery system.
- **Rate-of-flow control**: effluent valves or influent splitters maintain even loading across filters, so that one filter's backwash does not cause a flow surge to the others (rate-of-change limits on flow).
- **Filter-to-waste or ripening** sends initial filtrate to waste until turbidity falls under the limit.
- **Individual filter turbidity monitoring** with alarms and automatic filter shutdown on high turbidity (regulatory limits depend on the rule).
- **Valve sequences** are timed to prevent hydraulic shock and media loss.

#### Headloss

Headloss across a filter is the difference between upstream and downstream pressure (or level), and it increases as particles accumulate:

$$h_L = \frac{P_{in} - P_{out}}{\rho g}$$

**Example**

```pascal
FUNCTION_BLOCK FB_FilterBackwashTrigger
VAR_INPUT
    iHeadloss_m     : REAL;
    iHeadlossValid  : BOOL;
    iTurbidity_NTU  : REAL;
    iTurbValid      : BOOL;
    iRunTime        : TIME;     // Time since last backwash
    iHLLimit_m      : REAL;
    iTurbLimit_NTU  : REAL;
    iMaxRunTime     : TIME;
    iTurbDelay      : TIME;
END_VAR
VAR_OUTPUT
    oRequest        : BOOL;
    oReason         : INT;      // 1 headloss, 2 turbidity, 3 run time, 4 invalid signal
END_VAR
VAR
    tTurb : TON;
END_VAR

tTurb(IN := iTurbValid AND (iTurbidity_NTU >= iTurbLimit_NTU), PT := iTurbDelay);

oRequest := FALSE;
oReason  := 0;

IF iHeadlossValid AND (iHeadloss_m >= iHLLimit_m) THEN
    oRequest := TRUE; oReason := 1;
ELSIF tTurb.Q THEN
    oRequest := TRUE; oReason := 2;
ELSIF iRunTime >= iMaxRunTime THEN
    oRequest := TRUE; oReason := 3;
ELSIF (NOT iHeadlossValid) OR (NOT iTurbValid) THEN
    oReason := 4;               // Signal fault is alarmed; run time remains the backup trigger
END_IF;
END_FUNCTION_BLOCK
```

#### Membrane Filtration

Microfiltration, ultrafiltration, nanofiltration, and reverse osmosis systems monitor **transmembrane pressure (TMP)**, flux, recovery, and permeate quality. Typical controls include:

- **Flux** and **recovery** setpoints, with automatic backpulse or cleaning-in-place (CIP) cycles triggered by TMP rise or time.
- **Pressure decay tests** (membrane integrity tests) before or during operation, as a gating condition for production.
- **Chemically enhanced backwash** (CEB) and CIP sequencing with chemical dosing and neutralization.
- **Scaling and fouling** control through antiscalant dosing, pH adjustment, and flush sequences.

Flux and recovery are defined as:

$$J = \frac{Q_p}{A_m}, \qquad Rec = \frac{Q_p}{Q_f}$$

where $Q_p$ is permeate flow, $A_m$ is membrane area, and $Q_f$ is feed flow.

**Example**

A UF skid produces $Q_p = 120$ m³/h from $A_m = 1500$ m² with a feed of $Q_f = 130$ m³/h:

$$J = \frac{120}{1500} = 0.08 \text{ m/h} = 80 \text{ L/(m}^2\text{·h)}$$



$$Rec = \frac{120}{130} \approx 0.923$$

The skid is running at 80 LMH and 92.3 percent recovery. Typical operating ranges depend on the membrane type and source water, so values are set by the supplier and pilot data.

### Wastewater Biological Treatment Control

#### Activated Sludge Fundamentals

In the activated sludge process, microorganisms in an aerated basin consume organic matter and nutrients. The key operating parameters are:

| Parameter | Symbol or Name | Control Relevance |
| --- | --- | --- |
| Dissolved oxygen | DO | Aeration control setpoint |
| Mixed liquor suspended solids | MLSS | Biomass inventory |
| Food-to-microorganism ratio | F/M | Loading balance |
| Solids retention time (sludge age) | SRT | Controls nitrification and sludge production |
| Return activated sludge | RAS | Biomass return to aeration |
| Waste activated sludge | WAS | Sludge age control |
| Sludge volume index | SVI | Settleability indicator |
| Internal recycle | IR or MLR | Nitrate return to anoxic zone |

Solids retention time is approximated by:

$$SRT = \frac{V_{aer} \cdot X}{Q_w X_w + Q_e X_e}$$

where $V_{aer}$ is aeration basin volume, $X$ is MLSS concentration, $Q_w$ and $X_w$ are waste flow and waste solids concentration, and $Q_e$ and $X_e$ are effluent flow and effluent solids concentration.

**Example**

For $V_{aer} = 8000$ m³, $X = 3000$ g/m³ (mg/L), $Q_w = 200$ m³/d, $X_w = 8000$ g/m³, $Q_e = 20{,}000$ m³/d, $X_e = 10$ g/m³:

$$SRT = \frac{8000 \times 3000}{200 \times 8000 + 20000 \times 10} = \frac{24{,}000{,}000}{1{,}800{,}000} \approx 13.3 \text{ days}$$

**Output**

The plant operates at about 13 days SRT. The control system can compute SRT and adjust WAS pumping to hold a target. In practice, SRT control works on a daily or longer timescale, and it uses averaged laboratory or online solids data.

#### Dissolved Oxygen and Aeration Control

Aeration is typically the largest energy consumer in a wastewater plant, so DO control has high payoff. Typical strategies:

- **DO setpoint control**: a PI loop adjusts blower output, air valve position, or diffuser airflow to hold DO near a setpoint (commonly in the range of 1 to 3 mg/L, depending on the process).
- **Most-open-valve (MOV) logic**: in multi-zone basins with a common header, the blower pressure setpoint is reduced until at least one air valve is nearly fully open. This minimizes throttling losses.
- **Ammonia-based aeration control (ABAC)**: feedforward or feedback from ammonium and nitrate analyzers sets the DO setpoint or aeration time to match nitrification demand.
- **Intermittent aeration** and **simultaneous nitrification-denitrification** strategies for nutrient removal.
- **Blower sequencing**: staging multiple blowers to keep each in an efficient operating range and avoid surge. Blower surge control is often handled by the blower's own control panel.

**Example**

```pascal
FUNCTION_BLOCK FB_DOControl
VAR_INPUT
    iDO_mgL       : REAL;
    iDOValid      : BOOL;
    iSetpoint     : REAL;
    iKp           : REAL;       // Proportional gain, % output per mg/L
    iTi_s         : REAL;       // Integral time in seconds (0 disables integral)
    iDt_s         : REAL;       // Fixed task interval
    iOutMin_pct   : REAL;       // Minimum air valve or blower output
    iOutMax_pct   : REAL;
    iAuto         : BOOL;
    iManualOut    : REAL;
END_VAR
VAR_OUTPUT
    oOut_pct      : REAL;
    oSaturated    : BOOL;
END_VAR
VAR
    rErr   : REAL;
    rInteg : REAL;
    rUnlim : REAL;
END_VAR

IF NOT iAuto OR (NOT iDOValid) THEN
    // Bumpless transfer: track the output so the integral term matches
    IF iAuto = FALSE THEN
        oOut_pct := LIMIT(iOutMin_pct, iManualOut, iOutMax_pct);
    END_IF;                    // With a bad signal in auto, the output is held
    rInteg := oOut_pct;        // Integral state initialized to the held output
ELSE
    rErr := iSetpoint - iDO_mgL;        // Reverse acting: low DO calls for more air
    IF iTi_s > 0.0 THEN
        rInteg := rInteg + iKp * rErr * iDt_s / iTi_s;
    END_IF;
    rUnlim := iKp * rErr + rInteg;
    oOut_pct := LIMIT(iOutMin_pct, rUnlim, iOutMax_pct);
    oSaturated := (rUnlim <> oOut_pct);
    // Anti-windup: hold the integral at the clamped value when saturated
    IF oSaturated THEN
        rInteg := oOut_pct - iKp * rErr;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

The block shows PI with clamping anti-windup and tracking in manual mode. Most platforms provide tested PID function blocks, and the standard block would normally be used with the same ideas. Loop tuning depends on the process dynamics, which are slow for DO (the time constant can be minutes).

#### Oxygen Transfer

The oxygen transfer rate in aeration basins is described by the same relationship used in bioprocessing:

$$OTR = k_L a \,(C_s - C)$$

where $C_s$ is the saturation concentration and $C$ is the actual DO concentration. Higher DO setpoints raise energy use with diminishing returns, because the driving force $(C_s - C)$ shrinks as $C$ rises, which is one reason lowering unnecessarily high DO setpoints saves energy.

#### Nutrient Removal

- **Nitrification** converts ammonia to nitrate in aerobic zones.
- **Denitrification** converts nitrate to nitrogen gas in anoxic zones, using internal recycle and a carbon source.
- **Biological phosphorus removal** uses anaerobic and aerobic zones to enrich phosphorus-accumulating organisms, and **chemical phosphorus removal** uses metal salts dosed according to flow and phosphate analyzer feedback.
- **Controls** include internal recycle pump control based on nitrate, external carbon dosing, and pH and alkalinity monitoring (nitrification consumes alkalinity).

#### Sequencing Batch Reactors

Sequencing Batch Reactors (SBRs) perform fill, react, settle, decant, and idle phases in one tank, so they are naturally sequence (batch) controlled. The PLC manages cycle timing, aerator and mixer operation, decanter movement, sludge wasting, and cycle adaptation to flow. Decanter safety (stopping at the minimum level, preventing floating sludge pickup) is a key interlock.

#### Membrane Bioreactors

Membrane Bioreactors (MBRs) combine biological treatment with membrane separation. Controls include scouring air, permeate and relax or backpulse cycles, TMP monitoring, chemical cleaning, and membrane tank level control.

### Clarifier and Sludge Handling Control

- **Return Activated Sludge (RAS) control**: RAS flow is commonly paced as a ratio of influent flow (for example, 50 to 100 percent), with trim from the sludge blanket level. Excessively high RAS can overload the clarifier hydraulically, and too low can cause sludge to build and rise.
- **Waste Activated Sludge (WAS) control**: set by SRT target, MLSS target, or F/M, usually on daily totals.
- **Clarifier mechanism protection**: torque monitoring on rake drives with alarm and trip limits, and sludge blanket level monitoring.
- **Primary sludge pumping**: timed or density-based withdrawal.
- **Thickening and dewatering**: polymer dosing proportional to sludge flow and solids concentration, centrifuge torque and differential speed control, belt press speed, and screw press control.
- **Anaerobic digesters**: temperature control (mesophilic around 35 degrees Celsius is common), mixing, feed scheduling, gas production and composition monitoring, pressure relief, flare control, and hazardous area interlocks for biogas.
- **Biogas utilization**: gas conditioning, engine or boiler control, and flare logic.

#### Polymer Dosing Example

Polymer dose is often expressed as kilograms of active polymer per dry tonne of solids:

$$Q_{poly} = \frac{D_{poly} \cdot Q_s \cdot X_s}{C_{poly}}$$

**Example**

For a polymer dose $D_{poly} = 8$ kg/dry tonne, sludge flow $Q_s = 20$ m³/h at 2.5 percent solids (25 kg dry solids per m³), and a polymer solution concentration of $C_{poly} = 2.5$ kg active per m³:

Dry solids rate: $20 \times 25 = 500$ kg/h = 0.5 tonne/h.

$$Q_{poly} = \frac{8 \times 0.5}{2.5} = 1.6 \text{ m}^3\text{/h}$$

**Output**

The polymer solution pump must deliver about 1.6 m³/h. Feedback trim based on cake solids or centrate quality adjusts the dose, and the polymer preparation system maintains the solution strength.

### Distribution System, Storage, and Pressure Management

- **Elevated and ground storage tanks**: level control balances demand, maintains fire reserve, and manages **water age** (turnover) to control disinfectant decay and byproduct formation. Typical control strategies fill tanks during low-demand periods and draw them down during peak periods.
- **Booster stations**: pressure setpoint control, usually with VFDs, and flow-based or tank-level-based staging.
- **Pressure-reducing and pressure-sustaining valves**: remote pressure management to reduce leakage and main breaks, with SCADA-adjustable setpoints.
- **Valve exercising and control**: automated valves open and close slowly to prevent pressure transients.
- **District metered areas (DMAs)**: flow and pressure monitoring for leak detection, with night-flow analysis.
- **Booster chlorination**: residual maintenance in remote parts of the system.
- **Pump scheduling for energy cost**: operate pumps and fill tanks in off-peak tariff periods, subject to minimum tank levels and pressure constraints.

#### Tank Level Control with Time-of-Use Energy Awareness

**Example**

```pascal
FUNCTION_BLOCK FB_TankFill
VAR_INPUT
    iLevel_pct       : REAL;
    iLevelValid      : BOOL;
    iOffPeak         : BOOL;     // Tariff signal from schedule or SCADA
    iLowStart_pct    : REAL;     // Always fill below this level
    iOffPeakStart_pct: REAL;     // Start fill if off-peak and below this
    iStop_pct        : REAL;     // Stop fill at this level
    iEmergency_pct   : REAL;     // Fire reserve limit
END_VAR
VAR_OUTPUT
    oFillCall        : BOOL;
    oLowAlarm        : BOOL;
    oFault           : BOOL;
END_VAR

oFault := NOT iLevelValid;

IF oFault THEN
    oFillCall := TRUE;                       // Safe default: keep the tank supplied
ELSE
    IF iLevel_pct <= iLowStart_pct THEN
        oFillCall := TRUE;
    ELSIF iOffPeak AND (iLevel_pct <= iOffPeakStart_pct) THEN
        oFillCall := TRUE;
    ELSIF iLevel_pct >= iStop_pct THEN
        oFillCall := FALSE;
    END_IF;                                  // Between limits: hold the previous state
END_IF;

oLowAlarm := iLevelValid AND (iLevel_pct <= iEmergency_pct);
END_FUNCTION_BLOCK
```

A real design also limits fill rate, avoids pump short cycling, honors pressure zone constraints, and prevents overflow with independent high-level devices. Behavior on loss of the level signal is a design decision: filling on fault risks overflow if the tank is full, so an independent high-level switch normally stops the fill.

### Stormwater, Combined Sewers, and Overflow Management

- **Combined sewer overflow (CSO) and sanitary sewer overflow (SSO)**: level, flow, and gate position monitoring, with event recording of start time, duration, and estimated volume for regulatory reporting.
- **Real-time control (RTC)**: gates, pumps, and storage basins are coordinated across the network using rainfall radar, level data, and predictive models to use available storage before discharging.
- **Wet-weather plant operation**: step-feed, flow splitting, storm tanks, and high-rate treatment modes with defined control changes when influent flow exceeds thresholds.
- **Flood protection**: stormwater pump stations with high-reliability control, redundant level sensing, and backup power.

**Example**

Overflow event timing logic that accumulates duration and estimated volume from a weir level:

```pascal
FUNCTION_BLOCK FB_OverflowEvent
VAR_INPUT
    iOverflowActive : BOOL;     // From level above weir crest or from a gate or switch
    iFlow_m3s       : REAL;     // Estimated overflow flow
    iDt_s           : REAL;     // Fixed task interval
    iReset          : BOOL;     // Authorized reset after the record is archived
END_VAR
VAR_OUTPUT
    oEventActive    : BOOL;
    oDuration_s     : REAL;
    oVolume_m3      : REAL;
    oEventCount     : UDINT;
    oLogEvent       : BOOL;     // Pulse at the end of an event for the permanent record
END_VAR
VAR
    rtStart : R_TRIG;
    ftEnd   : F_TRIG;
END_VAR

rtStart(CLK := iOverflowActive);
ftEnd(CLK := iOverflowActive);
oLogEvent := ftEnd.Q;

IF rtStart.Q THEN
    oEventCount := oEventCount + 1;
    oDuration_s := 0.0;
    oVolume_m3  := 0.0;
END_IF;

oEventActive := iOverflowActive;

IF iOverflowActive THEN
    oDuration_s := oDuration_s + iDt_s;
    oVolume_m3  := oVolume_m3 + MAX(0.0, iFlow_m3s) * iDt_s;
END_IF;

IF iReset THEN
    oDuration_s := 0.0;
    oVolume_m3  := 0.0;
END_IF;
END_FUNCTION_BLOCK
```

Event counters and totals must be retentive, and the event record should be sent to SCADA or a historian at event end, so a PLC restart cannot lose compliance data.

### Totalizers, Flow Pacing, and Compliance Records

Flow totalization supports billing, regulatory reporting, and process control.

- Totalizers integrate flow over time and must survive restarts (retentive storage, with periodic synchronization to the historian).
- A **loss-of-signal** policy defines whether the totalizer holds, uses a substitute value, or flags the period as estimated.
- Daily, monthly, and annual totals reset on defined boundaries, with correct handling of time changes.
- Meter pulses should be counted by hardware counters or high-speed inputs when pulse rates can exceed the scan rate.

**Example**

```pascal
FUNCTION_BLOCK FB_Totalizer
VAR_INPUT
    iFlow_m3h   : REAL;
    iValid      : BOOL;
    iDt_s       : REAL;
    iDayRollover: BOOL;      // One-scan pulse at the reporting day boundary
END_VAR
VAR_OUTPUT
    oTotal_m3     : LREAL;    // Lifetime total
    oToday_m3     : LREAL;
    oYesterday_m3 : LREAL;
    oEstimated    : BOOL;     // Today's value includes invalid-signal periods
END_VAR

IF iValid AND (iFlow_m3h >= 0.0) THEN
    oTotal_m3 := oTotal_m3 + REAL_TO_LREAL(iFlow_m3h) * REAL_TO_LREAL(iDt_s) / 3600.0;
    oToday_m3 := oToday_m3 + REAL_TO_LREAL(iFlow_m3h) * REAL_TO_LREAL(iDt_s) / 3600.0;
ELSE
    oEstimated := TRUE;
END_IF;

IF iDayRollover THEN
    oYesterday_m3 := oToday_m3;
    oToday_m3     := 0.0;
    oEstimated    := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

An `LREAL` (64-bit) accumulator is used because a 32-bit `REAL` loses precision once the total becomes large, and small increments stop registering. This is a common pitfall in long-running totalizers.

### Remote Sites, Communications, and Power Resilience

- **Local autonomy**: pump stations and tanks execute their control logic locally. SCADA provides setpoints and supervision but is not required for basic operation.
- **Fail-safe setpoints**: if SCADA setpoint commands are lost, the RTU reverts to safe default setpoints after a timeout (a **watchdog** or heartbeat).
- **Low-power design**: solar, battery, and sleep modes for remote RTUs, with scheduled wake-up and reporting.
- **Backup power**: generators with automatic transfer switches, UPS for control equipment, and logic for staggered restart after outages.
- **Communication supervision**: communication failure alarms, store-and-forward buffering, and time synchronization with GPS, NTP, or SCADA time distribution.
- **Surge and lightning protection**: surge suppression on power, signal, and antenna lines, plus proper grounding.
- **Environmental protection**: enclosures with heaters and dehumidification, corrosion-resistant materials, and conformal coating where hydrogen sulfide is present.

**Example**

```pascal
FUNCTION_BLOCK FB_SetpointWatchdog
VAR_INPUT
    iHeartbeat      : BOOL;     // Toggled by SCADA; loss means no communication
    iScadaSetpoint  : REAL;
    iFallbackSP     : REAL;     // Local safe setpoint
    iTimeout        : TIME;
END_VAR
VAR_OUTPUT
    oSetpoint       : REAL;
    oCommLost       : BOOL;
END_VAR
VAR
    tWatch    : TON;
    rtBeat    : R_TRIG;
    ftBeat    : F_TRIG;
    bBeatSeen : BOOL;
END_VAR

rtBeat(CLK := iHeartbeat);
ftBeat(CLK := iHeartbeat);
bBeatSeen := rtBeat.Q OR ftBeat.Q;

// The timer runs while no heartbeat edge arrives; any edge resets it
tWatch(IN := NOT bBeatSeen, PT := iTimeout);
IF bBeatSeen THEN
    tWatch(IN := FALSE, PT := iTimeout);
END_IF;

oCommLost := tWatch.Q;
IF oCommLost THEN
    oSetpoint := iFallbackSP;
ELSE
    oSetpoint := iScadaSetpoint;
END_IF;
END_FUNCTION_BLOCK
```

Heartbeat detection detail is platform-dependent. A more common implementation uses a counter that SCADA increments, and the PLC compares it to the previous value each interval, since toggling pulses can be missed at slow update rates.

### Alarm Management and Operator Interface

- **Rationalization**: each alarm has a documented cause, consequence, operator action, and priority (ISA-18.2). Nuisance alarms (chattering, standing, or duplicate) are removed or fixed, since utilities often have small operator teams that watch many sites at once.
- **Priority and escalation**: critical alarms (chlorine leak, effluent violation, tank overflow, pump station flooding) trigger call-out via telephone, SMS, or paging with acknowledgment and escalation.
- **Alarm deadband and delay**: avoid chatter around setpoints, and apply on-delay for noisy signals.
- **State-based alarming**: alarms are suppressed or modified based on equipment state (for example, low-flow alarms are disabled when a pump is deliberately off).
- **Event records**: operator actions, setpoint changes, and mode changes are logged for investigation and compliance.
- **HMI design**: consistent graphics, restrained color use, trends for key loops, and clear indication of manual, auto, and bypass states (high-performance HMI principles).

### Functional Safety and Process Hazards

| Hazard | Typical Controls |
| --- | --- |
| Chlorine, ozone, sulfur dioxide, ammonia release | Gas detectors, automatic isolation, scrubbers, ventilation interlocks, emergency shutdown according to risk assessment (IEC 61511 or IEC 62061) |
| Hydrogen sulfide and methane in wet wells, headworks, and digesters | Continuous gas monitoring, forced ventilation interlocks, hazardous area classification and equipment selection (NFPA 820, ATEX) |
| Confined space entry | Entry permit procedures, lockout and tagout, gas testing, ventilation, and (where used) interlocked entry stations |
| Machinery (screens, mixers, conveyors, centrifuges, presses) | Guarding, emergency stops, safe torque off, and pull-cord stops according to ISO 13849-1 |
| Pressure vessels and pipelines | Relief valves, pressure switches independent of the PLC, and surge protection |
| Digester gas and flares | Flame arrestors, pressure relief, flare interlocks, gas detection |
| Electrical hazards and arc flash | Arc-flash analysis, lockout and tagout, and safe maintenance procedures |
| Drowning and fall hazards | Physical barriers, signage, and procedures (not automation functions) |

Standard PLC logic must not substitute for certified safety functions. Risk assessment, validation, and sign-off by qualified personnel are required, and requirements vary by jurisdiction.

### Cybersecurity and Resilience

Water systems are critical infrastructure and have been targets of attacks, including unauthorized remote access and attempts to alter chemical dosing. Good practice includes:

- **Segmentation** into zones and conduits (IEC 62443), with industrial firewalls and a DMZ between the control network and the business network.
- **Secure remote access** using multi-factor authentication, jump hosts, session logging, and time-limited vendor access. Direct internet exposure of PLCs or HMIs must be avoided.
- **Role-based access control**, unique accounts, and removal of default credentials on PLCs, HMIs, switches, and RTUs.
- **Protocol hardening**: use secure variants (for example, OPC UA with encryption, DNP3 Secure Authentication, VPN tunnels) where supported, since legacy protocols such as Modbus lack authentication.
- **Process-level protections**: hard limits and rate-of-change limits on critical setpoints such as chemical dose, so that malicious or erroneous commands outside safe bounds are rejected in the PLC, and independent hardwired protections (for example, overpressure or high-level switches).
- **Backups and recovery**: offline, versioned backups of PLC, HMI, and SCADA configurations, tested restoration procedures, and manual operation procedures for a loss of the control system.
- **Patch and change management**: scheduled maintenance windows, testing in an offline environment, and change records.
- **Monitoring**: network monitoring and intrusion detection that understands industrial protocols.

**Example**

```pascal
FUNCTION_BLOCK FB_DoseSetpointGuard
VAR_INPUT
    iRequested_mgL : REAL;      // Dose setpoint requested by SCADA or an operator
    iCurrent_mgL   : REAL;      // Currently active setpoint
    iAbsMin_mgL    : REAL;      // Hard engineering limits held in the PLC
    iAbsMax_mgL    : REAL;
    iMaxStep_mgL   : REAL;      // Largest change permitted per request
END_VAR
VAR_OUTPUT
    oActive_mgL    : REAL;
    oRejected      : BOOL;
END_VAR

oRejected := (iRequested_mgL < iAbsMin_mgL) OR (iRequested_mgL > iAbsMax_mgL)
             OR (ABS(iRequested_mgL - iCurrent_mgL) > iMaxStep_mgL);

IF oRejected THEN
    oActive_mgL := iCurrent_mgL;       // Keep the last accepted value
ELSE
    oActive_mgL := iRequested_mgL;
END_IF;
END_FUNCTION_BLOCK
```

The limit values are stored in the PLC and are changeable only through controlled engineering access, so a compromised SCADA workstation cannot push the process outside its safe envelope. Behavior and protection mechanisms depend on the platform.

### Energy Management and Optimization

- **Metering and baselining**: submetering of pumps, blowers, and process units, with specific energy indicators (for example, kWh per m³ treated).
- **Demand management**: load shedding and staggered starts keep peak demand under tariff thresholds.
- **Efficiency-based pump and blower staging**: select the combination of units that minimizes energy at the current duty point, using measured performance curves.
- **Renewable and biogas integration**: combined heat and power engines and solar generation, with grid synchronization and export handled by dedicated controllers.
- **Advanced process control**: model predictive control, ammonia-based aeration control, and optimization layers typically run above the PLC level (in SCADA or a dedicated server) and write setpoints to the PLCs through limited, guarded interfaces.

Specific energy is:

$$SEC = \frac{E_{kWh}}{V_{m^3}}$$

**Example**

A plant using 21,000 kWh/day to treat 30,000 m³/day has $SEC = 0.70$ kWh/m³. Tracking this value by process unit identifies where savings are available.

### Commissioning, Operations, and Maintenance

- **Factory and site acceptance testing**: logic, interlocks, alarms, and failure modes are tested using simulation before installation, and then with water and then with process load on site.
- **Loop checks and instrument calibration**: each instrument is verified end to end, and calibration intervals are scheduled (analyzers need frequent attention, such as reagent changes and cleaning).
- **Manual and degraded modes**: every automated function has a defined manual fallback, a documented operating procedure, and a clear way to return to automatic.
- **Operator training and simulators**: process simulation supports training on rare events (storms, power failure, chemical upsets).
- **Asset management**: run hours, starts, vibration, motor current, and valve cycles feed condition-based maintenance.
- **Configuration management**: controlled archives with version history, and a stored "known good" copy for restoration.
- **Documentation**: P&IDs, control narratives, I/O lists, loop sheets, and as-built logic that match the running system.

### Typical Troubleshooting Scenarios

| Symptom | Possible Causes | Diagnostic Approach |
| --- | --- | --- |
| Lift station pumps short cycle | Narrow level band, failing level transmitter, check valve leakage, sticking float | Review level trend and pump start counts, widen the on and off band, check for backflow |
| Level transmitter reads erratic values | Foam, condensation, obstruction in the ultrasonic cone, grease buildup | Compare to the backup float, inspect sensor face and mounting, review signal quality |
| Chlorine residual oscillates | Long sample transport delay, aggressive PI gain, analyzer fouling, unstable chemical pump output | Trend dose, flow, and residual together, retune with realistic dead time, inspect analyzer and sample line |
| Filter will not complete backwash | Valve feedback missing, air scour blower unavailable, queue held by another filter, interlock on backwash supply level | Check the step in the sequence, valve limit switches, and permissives |
| Filter effluent turbidity spikes after backwash | Filter-to-waste too short, flow surge on return to service, media disturbance | Review ripening time and ramped return-to-service logic |
| Pump runs but no flow | Closed or failed discharge valve, air lock, broken coupling, lost prime | Compare motor current to the normal range, check flow and pressure, verify valve positions |
| DO never reaches setpoint | Blower at capacity, fouled diffusers, valve stuck, DO probe fouled, excessive load | Check air flow versus DO, valve positions, and probe against a handheld meter |
| DO control hunts | Aggressive tuning, valve stiction, interaction between zones, sensor noise | Trend output and valve position, add deadband, improve filtering, retune |
| Sludge blanket rises in clarifier | RAS flow too low, high SVI (bulking), hydraulic overload, mechanism fault | Review RAS ratio, blanket level trend, settleability tests, and torque |
| Remote site shows communication loss | Radio or cellular fault, power failure, antenna damage, firewall change | Check site power and signal strength, review the last known good values, and verify local control is running |
| SCADA values do not match PLC | Scaling mismatch, wrong data type or byte order, stale data | Compare raw values at the PLC and SCADA, verify register maps and scaling |
| Totalizer drifts or stops incrementing | 32-bit precision loss, flow signal clamp at low cutoff, missing retentive data | Check data type, low-flow cutoff, and restart behavior |
| Nuisance alarms during storms | Level surges, power dips, signal noise, communication drops | Review alarm priorities, add state-based suppression and delays, and apply filtering |

[Inference] The causes above are common patterns, and the actual root cause depends on the specific equipment, installation, and process.

### Design Best Practices

- **Design for continuity**: redundant controllers, redundant power supplies, ring networks, and defined behavior on power and communication loss.
- **Prefer local autonomy**: every site must operate safely and keep basic control without SCADA.
- **Use independent protection** for the highest-consequence events (overflow, dry run, overpressure, chemical overfeed) with hardwired devices that do not depend on PLC logic.
- **Standardize** function blocks, naming, HMI faceplates, and alarm philosophy across all sites, so operators and maintenance staff recognize behavior immediately.
- **Handle bad signals deliberately**: every analog input has validity flags, and every control loop has a defined fallback (hold, switch to backup sensor, manual, or safe state).
- **Protect compliance data**: use retentive variables for totals and events, buffer data during outages, and synchronize time.
- **Apply limits and rate-of-change constraints** to commands from SCADA or remote operators.
- **Sequence valves and pumps** to avoid surge, with soft starts, ramps, and defined stop procedures.
- **Design for wet weather and extremes**: storm modes, flood-level instrumentation placement, and power resilience.
- **Plan for maintainability**: accessible diagnostics, clear fault messages, and as-built documentation.
- **Secure by design**: segmentation, minimal exposure, strong authentication, and tested recovery.
- **Test abnormal conditions**: loss of power, signal, network, and air, plus simulated storm and equipment failure cases.
- **Follow the utility's standards and permit conditions**, and document any deviations in writing.

**Key Points**

- Water and wastewater automation emphasizes **continuous reliability, public health protection, and regulatory compliance** over high-speed performance.
- Typical architectures combine **plant PLCs, RTUs at remote sites, and a central SCADA**, with local autonomy and store-and-forward telemetry as core design principles.
- Core control functions include **pump and lift station control, chemical dosing, disinfection (CT, UV), filtration and backwash sequencing, aeration and DO control, nutrient removal, clarifier and sludge control, and distribution management**.
- Pump affinity laws, dose and CT calculations, SRT, membrane flux, and totalization are standard calculations, and many compliance values depend on correct handling of invalid signals and retentive data.
- Energy savings are significant in pumping and aeration, supported by VFDs, MOV aeration control, and off-peak scheduling.
- Hazardous gases and chemicals require safety-rated protection, separate from standard control logic.
- Cybersecurity, resilience, and manual fallback procedures are essential because these systems are critical infrastructure.
- Many specifics (regulatory limits, CT tables, permit conditions, reporting formats) vary by jurisdiction and facility, and must be confirmed with the utility's compliance and engineering staff.

**Conclusion**

PLCs in water and wastewater treatment keep essential public services running safely and continuously across scattered, harsh, and often unattended sites. Strong designs combine robust sequencing and regulatory control (disinfection, filtration, aeration, dosing) with careful handling of bad data, communication loss, and power events. Engineers who understand both the process fundamentals (hydraulics, chemistry, and biology) and the operational realities (remote operation, compliance records, and cybersecurity) can deliver systems that protect public health and the environment, use energy efficiently, and remain maintainable for decades.

**Related Topics**

- SCADA system design, historian configuration, and regulatory reporting
- RTU programming, DNP3, and report-by-exception telemetry
- Variable frequency drive control and pump system optimization
- Disinfection control, CT compliance, and UV dose monitoring
- Membrane filtration (MF, UF, NF, RO) control and CIP sequencing
- Activated sludge, SBR, and MBR process control
- Biological nutrient removal control and ammonia-based aeration control
- Anaerobic digestion and biogas system control
- Real-time control of combined sewer networks
- Water distribution pressure management and leak detection
- Alarm management (ISA-18.2) for utility operations
- Functional safety for chlorine, ozone, and digester gas systems
- IEC 62443 cybersecurity for critical water infrastructure
- Hazardous area classification for wastewater facilities
- Energy optimization and advanced process control in treatment plants
- Digital twins and operator training simulators for water systems
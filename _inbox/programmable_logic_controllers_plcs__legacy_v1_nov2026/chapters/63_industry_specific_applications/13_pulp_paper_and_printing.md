## Pulp, Paper, and Printing


### Scope and Purpose

The pulp, paper, and printing industries convert wood fiber or recovered paper into pulp, form that pulp into paper, board, or tissue on high-speed machines, convert the finished web into products, and apply images and text through printing processes. A Programmable Logic Controller (PLC) is a ruggedized, deterministic industrial computer that cyclically scans inputs, executes logic, and updates outputs. In this sector, PLCs control wood handling, digesters, washing and bleaching sections, chemical recovery auxiliaries, stock preparation, paper machine drives and sections, winders, converting lines, and printing presses. They work alongside Distributed Control Systems (DCS), Quality Control Systems (QCS), drive systems, and Manufacturing Execution Systems (MES).

This reference covers:

- Process flow from fiber supply through printing, and the controller roles in each area
- Control architecture, standards, hazardous-area and safety requirements
- Pulping, bleaching, chemical recovery, stock preparation, and paper machine control
- Web handling: tension control, draw control, sectional drives, and registration
- Winders, converting, and printing press control
- Reusable IEC 61131-3 patterns, communications, cybersecurity, and lifecycle practices

**Key Points**

- Paper machines are continuous, high-speed, multi-section processes. Speed coordination between sections (draws) and tension control are central to both product quality and web-break avoidance.
- Pulp mills combine batch (digesters), continuous (washing, bleaching), and hazardous chemical operations (recovery boiler, lime kiln, chlorine dioxide), so safety systems and burner/boiler management are critical.
- Quality is controlled through cross-direction (CD) and machine-direction (MD) profiles, typically managed by a dedicated QCS that sends set points to the DCS or PLC.
- Ratings, set points, gains, and timings in this reference are illustrative. Real designs derive from equipment manufacturer documentation, mill process engineering, and applicable safety codes.

---

### Process Fundamentals Used in Control

**Consistency (stock concentration)**

$$C = \frac{m_{fiber}}{m_{fiber} + m_{water}} \times 100\%$$

where $C$ is consistency in percent by mass of dry fiber in the suspension. Consistency is controlled by dilution water addition and measured by rotating or shear-force sensors, optical sensors, or microwave sensors.

**Basis weight (grammage)**

$$BW = \frac{m}{A}$$

where $m$ is the mass of a sheet sample and $A$ is its area, commonly expressed in $\text{g/m}^2$. Basis weight on the machine is determined by stock flow, consistency, machine speed, and sheet width:

$$BW = \frac{Q_{stock} \cdot C \cdot \eta_{ret}}{v \cdot W}$$

where $Q_{stock}$ is the volumetric stock flow, $C$ is consistency as a mass concentration of fiber per unit volume, $\eta_{ret}$ is the first-pass retention (fraction of fiber retained in the sheet), $v$ is machine speed, and $W$ is the trimmed sheet width. This relationship underlies the basis weight feed-forward from machine speed to stock flow.

**Moisture and dryness**

$$\text{Dryness} = \frac{m_{dry}}{m_{wet}}, \qquad \text{Moisture} = 1 - \text{Dryness}$$

Dryer section steam usage, press section dewatering, and sheet moisture profile are linked through these quantities.

**Web speed and draw**

$$\text{Draw}\ (\%) = \frac{v_{downstream} - v_{upstream}}{v_{upstream}} \times 100$$

A positive draw stretches the web between sections and sets web tension. Draw is held within a narrow band because excessive draw causes breaks and too little causes slack and wrinkles.

**Roll diameter and winding speed relationship**

$$\omega = \frac{v}{r}, \qquad \text{so as the roll builds, } \omega \text{ must fall for constant surface speed } v$$

where $\omega$ is rotational speed and $r$ is the instantaneous roll radius. Winders and unwinders must continuously update the radius estimate to maintain tension.

**Web tension and torque (center winding)**

$$T_{motor} = F \cdot r + T_{loss} + J \dfrac{d\omega}{dt}$$

where $F$ is web tension force, $r$ is roll radius, $T_{loss}$ is friction and windage torque, and $J$ is total inertia (which varies with roll build). Torque references include the inertia compensation term during acceleration.

**Kappa number and bleaching demand (concept)**

The kappa number measures residual lignin in pulp. Bleaching chemical demand scales approximately with kappa:

$$D_{chem} \approx k \cdot \kappa \cdot \dot{m}_{pulp}$$

where $D_{chem}$ is chemical charge, $k$ is a mill-specific factor, $\kappa$ is the kappa number, and $\dot{m}_{pulp}$ is the pulp mass flow. Real bleaching control uses multiple sensors and feed-forward from kappa analysis.

**Ink film and dot gain (printing)**

$$\text{Dot gain}\ (\%) = A_{measured} - A_{nominal}$$

where $A$ denotes halftone dot area in percent. Press control keeps dot gain within tolerance through ink key and dampening adjustments.

---

### Process Overview and Controller Roles

| Area | Typical Operations | Typical Controller / PLC Role |
| --- | --- | --- |
| Wood yard | Log unloading, debarking, chipping, chip screening | PLC: conveyors, drum debarkers, chippers, chip piles and reclaimers |
| Pulping (kraft, sulfite, mechanical, recycled) | Digesters, refiners, pulpers, deinking | DCS or PLC: batch sequences, cooking control, refiner load control |
| Washing and screening | Brown stock washers, screens, cleaners | DCS/PLC: level, consistency, flow, and sequencing |
| Bleaching | Chlorine dioxide, oxygen, peroxide, ozone stages | DCS with safety PLC: dosing, pH, temperature, gas detection |
| Chemical recovery | Evaporators, recovery boiler, causticizing, lime kiln | DCS plus Burner Management System (BMS); PLCs for packages and material handling |
| Stock preparation | Blending, refining, cleaning, dosing | DCS/PLC: consistency, refiner power, additive ratios |
| Paper machine wet end | Headbox, forming, white water | DCS/PLC: stock flow, headbox pressure, retention aids |
| Press and dryer | Presses, dryer cylinders, steam and condensate | DCS/PLC: steam pressure, differential pressure, moisture |
| Calender and coating | Calenders, size press, coaters | PLC/drive controls: nip load, coating weight, profile |
| Reel and winder | Reel spool, winder, roll handling | PLC with drive controls: tension, taper, roll tracking |
| Converting | Slitting, sheeting, folding, laminating, corrugating | PLC / motion controller: registration, cut length, glue |
| Printing | Offset, flexographic, gravure, digital, packaging presses | Press controller plus PLC/motion: register, ink, drying, web guide |
| Utilities | Steam, power, water, effluent treatment | DCS/PLC: boilers, turbines, treatment sequences |

**Controller Roles**

- **PLC:** Discrete sequencing, material handling, packaged equipment, machine auxiliaries, and converting or printing machine logic.
- **DCS:** Continuous process areas in pulp mills and the wet end and dryer sections of large paper machines.
- **Drive system controller:** Sectional drive coordination, speed references, torque and tension control, usually with high-speed drive-to-drive communication.
- **Quality Control System (QCS):** Scanner-based measurement of basis weight, moisture, caliper, ash, and color, with CD and MD profile actuators.
- **Motion controller:** Multi-axis synchronization and registration for converting and printing machines.
- **Burner Management System (BMS) / Safety PLC:** Combustion safeguards for recovery boilers, power boilers, lime kilns, and dryers, in accordance with applicable standards.
- **Web inspection system:** Camera-based defect detection that provides data and reject signals.

---

### System Architecture

(svg_diagram) in the title below marks the raw SVG illustration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 380" width="960" height="380" font-family="sans-serif" font-size="12">
<title>Paper Machine Sections and Control Zones (svg_diagram)</title>
<text x="480" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Paper Machine Sections and Control Zones (svg_diagram)</text>
<rect x="20" y="150" width="105" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="72" y="178" text-anchor="middle" fill="currentColor">Stock Prep</text>
<text x="72" y="196" text-anchor="middle" fill="currentColor">Approach Flow</text>
<text x="72" y="212" text-anchor="middle" fill="currentColor">DCS / PLC</text>
<rect x="145" y="150" width="105" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="197" y="178" text-anchor="middle" fill="currentColor">Headbox</text>
<text x="197" y="196" text-anchor="middle" fill="currentColor">Forming</text>
<text x="197" y="212" text-anchor="middle" fill="currentColor">DCS / PLC</text>
<rect x="270" y="150" width="105" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="322" y="178" text-anchor="middle" fill="currentColor">Press</text>
<text x="322" y="196" text-anchor="middle" fill="currentColor">Section</text>
<text x="322" y="212" text-anchor="middle" fill="currentColor">Drives / PLC</text>
<rect x="395" y="150" width="105" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="447" y="178" text-anchor="middle" fill="currentColor">Dryer</text>
<text x="447" y="196" text-anchor="middle" fill="currentColor">Section</text>
<text x="447" y="212" text-anchor="middle" fill="currentColor">Steam / Drives</text>
<rect x="520" y="150" width="105" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="572" y="178" text-anchor="middle" fill="currentColor">Calender</text>
<text x="572" y="196" text-anchor="middle" fill="currentColor">Coater</text>
<text x="572" y="212" text-anchor="middle" fill="currentColor">Drives / PLC</text>
<rect x="645" y="150" width="105" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="697" y="178" text-anchor="middle" fill="currentColor">Reel</text>
<text x="697" y="196" text-anchor="middle" fill="currentColor">Winder</text>
<text x="697" y="212" text-anchor="middle" fill="currentColor">Tension / PLC</text>
<rect x="770" y="150" width="170" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="855" y="178" text-anchor="middle" fill="currentColor">Converting / Printing</text>
<text x="855" y="196" text-anchor="middle" fill="currentColor">Registration / Cut</text>
<text x="855" y="212" text-anchor="middle" fill="currentColor">PLC / Motion</text>
<line x1="125" y1="185" x2="145" y2="185" stroke="currentColor" stroke-width="3" />
<line x1="250" y1="185" x2="270" y2="185" stroke="currentColor" stroke-width="3" />
<line x1="375" y1="185" x2="395" y2="185" stroke="currentColor" stroke-width="3" />
<line x1="500" y1="185" x2="520" y2="185" stroke="currentColor" stroke-width="3" />
<line x1="625" y1="185" x2="645" y2="185" stroke="currentColor" stroke-width="3" />
<line x1="750" y1="185" x2="770" y2="185" stroke="currentColor" stroke-width="3" />
<rect x="250" y="50" width="220" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="360" y="74" text-anchor="middle" fill="currentColor">DCS / SCADA / Historian</text>
<text x="360" y="92" text-anchor="middle" fill="currentColor">Alarm Management</text>
<rect x="500" y="50" width="220" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="610" y="74" text-anchor="middle" fill="currentColor">Quality Control System</text>
<text x="610" y="92" text-anchor="middle" fill="currentColor">Scanner / CD-MD Profiles</text>
<line x1="72" y1="150" x2="72" y2="125" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="197" y1="150" x2="197" y2="125" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="322" y1="150" x2="322" y2="125" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="447" y1="150" x2="447" y2="125" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="572" y1="150" x2="572" y2="125" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="697" y1="150" x2="697" y2="125" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="855" y1="150" x2="855" y2="125" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="72" y1="125" x2="855" y2="125" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="360" y1="106" x2="360" y2="125" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="610" y1="106" x2="610" y2="125" stroke="currentColor" stroke-dasharray="5,4" />
<rect x="250" y="270" width="470" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="485" y="292" text-anchor="middle" fill="currentColor">Sectional Drive System: Speed Reference, Draw, Torque, Tension</text>
<text x="485" y="310" text-anchor="middle" fill="currentColor">High-speed drive-to-drive link, common time base</text>

<text x="480" y="352" text-anchor="middle" fill="currentColor">Solid = paper web flow Dashed = control and data network</text>

</svg>

#### Layered Control Architecture

```mermaid
flowchart TD
    subgraph ENT["Enterprise Level"]
        ERP["ERP / MES / Production Scheduling"]
    end
    subgraph DMZ["Industrial DMZ"]
        FW["Firewalls / Jump Hosts / Historian Mirror"]
    end
    subgraph OPS["Operations Level"]
        SCADA["DCS / SCADA / HMI"]
        HIST["Historian"]
        QCS["Quality Control System"]
        WIS["Web Inspection System"]
        ALM["Alarm Management"]
    end
    subgraph CTRL["Control Level"]
        DCS["DCS Controllers (Pulp Mill, Wet End)"]
        PLC["Machine and Area PLCs"]
        SAFE["Safety PLCs / BMS"]
        MOT["Motion Controllers"]
    end
    subgraph DRV["Drive and Field Level"]
        DRIVES["Sectional Drives / VFDs"]
        RIO["Remote I/O"]
        INST["Instruments: Consistency, Flow, pH, Moisture, Tension"]
        ACT["Valves, Cylinders, Profiling Actuators"]
    end
    ERP --> FW
    FW --> SCADA
    SCADA --> HIST
    SCADA --> ALM
    QCS -->|"Profile / MD set points"| DCS
    WIS --> SCADA
    SCADA <-->|"OPC UA / EtherNet/IP / PROFINET"| DCS
    SCADA <--> PLC
    PLC <-->|"Drive-to-drive link, motion bus"| MOT
    MOT --> DRIVES
    PLC <--> SAFE
    PLC <--> RIO
    DCS <--> RIO
    RIO --> ACT
    INST --> RIO
    DRIVES --> ACT
```

**Key Points**

- Sectional drive speed references and tension control often run on dedicated high-speed networks with deterministic cycle times, separate from supervisory communications.
- The QCS provides slow-loop profile and MD set points, while fast regulatory loops (headbox pressure, steam pressure, draw) run in the DCS, PLC, or drive controller.

---

### Standards and Regulatory Framework

This list is representative. Applicability depends on jurisdiction, equipment type, and mill policy.

| Domain | Standard / Regulation | Relevance |
| --- | --- | --- |
| Machinery safety | ISO 12100, ISO 13849-1, IEC 62061 | Risk assessment, Performance Level, and SIL for machine safety functions |
| Paper and printing machine safety | EN 1034 series (safety of machinery for paper making and finishing), ANSI B65.1 (printing press safety), ANSI B11 series, ISO 12643 series (graphic technology safety) | Machine-specific safety requirements [Inference: exact applicability varies by region and machine type] |
| Functional safety | IEC 61508, IEC 61511 | Safety lifecycle for process safety systems |
| Boiler and furnace safety | NFPA 85 (boiler and combustion systems), NFPA 86 (ovens and furnaces), BLRBAC guidelines (black liquor recovery boilers) | Burner management and recovery boiler safeguards |
| Combustible dust | NFPA 652, NFPA 654, NFPA 664 (wood processing) | Dust hazard analysis in wood yards, sanding, and converting |
| Hazardous areas | IEC 60079 series, ATEX, NEC Articles 500-506 | Equipment for flammable gas, vapor, and dust atmospheres |
| Solvent-based printing | NFPA 36 (solvent extraction), local solvent emission rules, ATEX for solvent ink and coating areas | Flammable solvent vapors in gravure, flexo, and coating |
| Alarm management | ISA-18.2, EEMUA 191 | Alarm philosophy and performance |
| HMI design | ISA-101 | Operator interface practices |
| Lockout and energy control | OSHA 29 CFR 1910.147 (US), local equivalents | Isolation of hazardous energy in large web machinery |
| Communications | IEC 61158, IEC 61784, OPC UA (IEC 62541), IEC 61131-9 (IO-Link) | Industrial networks and device interfaces |
| Cybersecurity | IEC 62443, NIST SP 800-82 | OT security |
| Color and print quality | ISO 12647 series, ISO 13655 | Process control for printing, color measurement |
| PLC programming | IEC 61131-3 and PLCopen Motion Control | LD, FBD, ST, SFC, and motion function blocks |

---

### Hazards and Environmental Conditions

- **Wet, humid, and corrosive atmospheres:** Wet-end and bleach plant areas have high humidity, steam, and chemical vapors. Use sealed enclosures, conformal coating, stainless or coated cabinets, and positive-pressure purged control rooms where required.
- **Heat:** Dryer hoods and recovery areas have elevated ambient temperatures. Verify controller temperature ratings and use enclosure cooling.
- **Dust and fiber:** Wood dust, lint, and paper dust are combustible and affect equipment cooling. Dust hazard analysis defines classification and housekeeping.
- **Flammable solvents and vapors:** Solvent-based inks, coatings, adhesives, and cleaning fluids create hazardous areas in printing and converting.
- **Toxic and reactive gases:** Chlorine dioxide, chlorine, hydrogen sulfide and total reduced sulfur (TRS) compounds, sulfur dioxide, and oxygen enrichment appear in pulp mills. Gas detection and ventilation interlocks are fundamental.
- **Black liquor and smelt:** A recovery boiler smelt-water contact can cause a violent explosion, so recovery boiler safeguards are strict and follow industry guidelines.
- **Vibration and shock:** High-speed rolls and refiners need vibration-resistant mounting and appropriate connectors.
- **Electrostatic charge:** Moving webs generate static electricity, which can ignite solvent vapors and damage electronics. Use static eliminators and proper grounding and bonding.

---

### Wood Yard and Fiber Preparation

#### Functions

- Log handling: conveyors, infeeds, and unloading stations.
- Debarking: drum or ring debarker speed, load monitoring, and water or spray control.
- Chipping and screening: chipper motor protection, screen vibration monitoring, and oversize chip recirculation.
- Chip storage and reclaim: pile reclaim machine position and speed, and feed to digesters.
- Recycled fiber: bale handling, pulpers, contaminant removal, and screening.

Most of these are conveyor- and motor-based sequences with interlocks. Start from the discharge end, stop upstream first, include pull cord and zero-speed protection, and use the same patterns as other bulk material handling. Dust collection and fire detection are interlocked with equipment operation, and wood dust areas apply explosion prevention and isolation measures.

---

### Pulping Processes

#### Kraft (Sulfate) Pulping

Wood chips are cooked in white liquor (sodium hydroxide and sodium sulfide) at elevated temperature and pressure to dissolve lignin. Digesters are either batch or continuous.

**Batch Digester Cooking Sequence**

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> CHIP_FILL : Digester empty and ready
    CHIP_FILL --> LIQUOR_FILL : Chips packed, lid closed and locked
    LIQUOR_FILL --> HEATING : Liquor charge complete
    HEATING --> COOKING : Target temperature reached
    COOKING --> PRE_BLOW_RELIEF : Target H-factor reached
    PRE_BLOW_RELIEF --> BLOW : Pressure reduced to blow level
    BLOW --> DIGESTER_EMPTY : Blow complete, level low
    DIGESTER_EMPTY --> IDLE : Ready for next cook
    CHIP_FILL --> FAULT : Lid or position fault
    HEATING --> FAULT : Overpressure or overtemperature
    COOKING --> FAULT : Overpressure, circulation failure
    BLOW --> FAULT : Blow valve or line fault
    FAULT --> IDLE : Reset after conditions clear
```

Cooking progress is commonly tracked with the **H-factor**, which integrates the relative reaction rate over time and temperature:

$$H = \int_{0}^{t} \exp\!\left(43.2 - \frac{16115}{T}\right) dt$$

where $T$ is the absolute temperature in kelvin and $t$ is time in hours. The cook ends when the target H-factor is reached, which compensates for differences in heat-up profiles between cooks. The constants shown are the classical Vroom constants and mills may use calibrated variants.

**Example: H-Factor Accumulator**

```pascal
FUNCTION_BLOCK FB_HFactor
VAR_INPUT
    Temp_C         : REAL;     // Digester temperature, degrees Celsius
    TempValid      : BOOL;
    Enable         : BOOL;     // TRUE during heating and cooking
    Reset          : BOOL;     // Reset at start of each cook
    CycleTime_s    : REAL;     // Task cycle time, seconds
    Target_H       : REAL;     // Target H-factor
END_VAR
VAR_OUTPUT
    H_Factor       : REAL;
    TargetReached  : BOOL;
    DataFault      : BOOL;
END_VAR
VAR
    T_K            : REAL;
    Rate           : REAL;     // Relative rate per hour
END_VAR

IF Reset THEN
    H_Factor := 0.0;
    TargetReached := FALSE;
    DataFault := FALSE;
ELSIF Enable THEN
    IF NOT TempValid THEN
        DataFault := TRUE;       // Hold accumulation, raise fault; do not guess
    ELSE
        DataFault := FALSE;
        T_K := Temp_C + 273.15;
        Rate := EXP(43.2 - 16115.0 / T_K);
        H_Factor := H_Factor + Rate * (CycleTime_s / 3600.0);
        IF H_Factor >= Target_H THEN
            TargetReached := TRUE;
        END_IF;
    END_IF;
END_IF;
```

**Notes**

- Production H-factor blocks run in a fixed-interval task so `CycleTime_s` is accurate, and the value is retained through short power interruptions where the process allows.
- A bad temperature signal should raise an alarm and trigger the mill's defined response (hold, switch to a redundant sensor, or abort the cook), not be silently ignored. Behavior varies by mill procedure.
- Cooking end-point decisions also account for liquor charge, wood species and moisture, and kappa number targets.

**Digester Safety**

- Pressure vessel protection (pressure relief devices and independent pressure trips).
- Lid or closure interlocks that prevent opening under pressure.
- Blow valve and relief line sequencing.
- Steam supply isolation on trip.
- Gas detection for TRS and hydrogen sulfide in the area.

#### Mechanical and Thermomechanical Pulping (TMP)

Refiners grind wood chips between rotating discs.

- **Refiner motor load control:** Plate gap is adjusted by a hydraulic actuator to hold motor power at a target.
- **Dilution water control:** Maintains consistency at the refiner inlet and outlet.
- **Protection:** Vibration, plate gap, bearing temperature, and motor protections, with rapid gap retraction on trip.
- **Energy:** Refiners are large energy consumers, so power demand management and heat recovery integrate with the mill energy system.

#### Recycled Fiber and Deinking

- **Pulpers:** Batch or continuous, with level, consistency, and chemical addition control.
- **Contaminant removal:** Screens, cleaners, flotation deinking cells, and washing stages, controlled with level, flow, pressure differential, and reject rate loops.
- **Stickies and dirt count:** Monitored by sampling or online analysis, informing process adjustments.

---

### Washing, Screening, and Bleaching

#### Washing and Screening

Brown stock washers remove spent cooking liquor from pulp. Typical controls:

- Vat or drum level control
- Wash water ratio control to pulp flow
- Filtrate tank levels and cascades
- Screen differential pressure monitoring and reject flow control

Controllers coordinate multiple interacting tank levels, so cascade and feed-forward strategies are common to avoid overflow and starvation.

#### Bleaching

Bleaching increases pulp brightness by removing residual lignin. Modern mills use elemental chlorine-free (ECF) sequences with chlorine dioxide, or totally chlorine-free (TCF) sequences with oxygen, peroxide, and ozone.

Typical control elements:

| Variable | Typical Control |
| --- | --- |
| Chemical charge | Ratio to pulp flow with kappa or brightness feed-forward and feedback trim |
| pH | Acid or caustic dosing with pH loop |
| Temperature | Steam injection or heat exchanger control |
| Retention time and tower level | Level control and flow coordination |
| Residual chemical | Online residual analyzers for feedback trim |
| Gas safety | Detection, ventilation, and interlocks |

**Safety in Bleaching**

Chlorine dioxide is toxic, unstable at higher concentration and temperature, and can decompose explosively. Generation and storage areas require gas detection, ventilation, temperature and concentration limits, and independent trips. Oxygen-rich stages require materials and cleanliness practices that prevent ignition of organic material. Safety Instrumented Functions are specified from the risk assessment following IEC 61511.

**Example: Bleach Chemical Ratio with Feed-Forward and Trim**

```pascal
FUNCTION_BLOCK FB_BleachDose
VAR_INPUT
    PulpFlow_tpd       : REAL;     // Pulp mass flow, oven-dry tonnes per day
    Kappa              : REAL;     // Kappa number measurement or lab entry
    KappaValid         : BOOL;
    KappaDefault       : REAL;     // Fallback kappa when analyzer is invalid
    FactorK            : REAL;     // Mill-specific kg active chemical per tonne per kappa unit
    TrimPct            : REAL;     // Feedback trim from residual or brightness controller, -20..+20
    TrimLimit          : REAL := 20.0;
    ChemConc_kgpL      : REAL;     // Active chemical per litre of solution
    PulpRunning        : BOOL;
    Enable             : BOOL;
    MaxFlow_Lph        : REAL;
END_VAR
VAR_OUTPUT
    ChemFlow_Lph       : REAL;
    AtMax              : BOOL;
END_VAR
VAR
    KappaUsed          : REAL;
    ChargeKgPerT       : REAL;
    ActiveKgPerHr      : REAL;
    TrimClamped        : REAL;
END_VAR

AtMax := FALSE;

IF Enable AND PulpRunning AND (ChemConc_kgpL > 0.0) THEN
    IF KappaValid THEN KappaUsed := Kappa; ELSE KappaUsed := KappaDefault; END_IF;

    TrimClamped := MAX(-TrimLimit, MIN(TrimLimit, TrimPct));

    ChargeKgPerT  := FactorK * KappaUsed * (1.0 + TrimClamped / 100.0);   // kg per tonne
    ActiveKgPerHr := ChargeKgPerT * (PulpFlow_tpd / 24.0);                // tonnes per hour

    ChemFlow_Lph := ActiveKgPerHr / ChemConc_kgpL;

    IF ChemFlow_Lph > MaxFlow_Lph THEN
        ChemFlow_Lph := MaxFlow_Lph;
        AtMax := TRUE;
    END_IF;
ELSE
    ChemFlow_Lph := 0.0;
END_IF;
```

**Notes**

- The block is a feed-forward ratio with a clamped feedback trim. Chemical dosing is also gated by safety interlocks (gas detection, tower level, pulp flow proven) outside this block.
- Fallback kappa on analyzer loss keeps the process stable but should alarm and be time-limited, because a stale assumption causes quality drift.

---

### Chemical Recovery and Utilities

The kraft recovery cycle recovers cooking chemicals and produces energy from black liquor.

| Area | Function | Control Highlights |
| --- | --- | --- |
| Evaporators | Concentrate weak black liquor | Steam pressure and temperature, effluent flow, level, and boil-out sequences |
| Recovery boiler | Burn black liquor, generate steam, produce smelt | Dedicated BMS, black liquor firing safeguards, drum level, emergency shutdown (ESP) and water-in-smelt protection |
| Causticizing | Convert green liquor to white liquor | Lime dosing, slaker temperature, level, and clarifier controls |
| Lime kiln | Calcine lime mud to quicklime | Burner management, temperature profile, rotation speed, and draft |
| Power boilers and turbines | Steam and power generation | Boiler control, combustion safeguards, and generator interface |

**Recovery Boiler Safety**

Recovery boilers have specific hazards, including smelt-water explosions and combustion of black liquor under reduced conditions. Industry guidelines (such as BLRBAC in North America) and manufacturer procedures define the emergency shutdown, firing, and purge requirements. These functions are implemented in dedicated, certified safety systems and hardwired circuits, and they are not modified without formal safety review.

**Key Points**

- Recovery boiler, lime kiln, and power boiler combustion safeguards are handled by a dedicated BMS or safety PLC, separate from regulatory control, in line with NFPA 85, NFPA 86, and industry guidelines.
- Plant PLCs and DCS read status and provide permissives, but do not bypass safeguard logic.

---

### Stock Preparation and Approach Flow

Stock preparation conditions the fiber for the paper machine.

- **Blending:** Ratios of hardwood, softwood, and recycled fiber are controlled by flow and consistency.
- **Refining:** Specific refining energy (kWh per tonne) is controlled by refiner power and flow, and plate gap is adjusted with hydraulic actuation.
- **Additives:** Starch, fillers (calcium carbonate, clay), sizing, retention aids, and dyes are dosed in ratio to stock flow, often with feed-forward from machine speed and basis weight.
- **Consistency control:** Measured by a consistency transmitter and controlled by a dilution valve, a classic fast-loop PID.
- **Machine chest and blend chest level control:** Level loops that maintain stable stock supply.

**Specific Refining Energy**

$$SRE = \frac{P_{net}}{\dot{m}_{fiber}}$$

where $P_{net}$ is net refiner power (total power minus no-load power) and $\dot{m}_{fiber}$ is the dry fiber mass flow. Controlling SRE maintains pulp strength development despite flow changes.

#### Consistency Control Loop

```mermaid
flowchart LR
    SP["Consistency Set point"] --> SUM["Error"]
    CT["Consistency Transmitter"] --> SUM
    SUM --> PID["PI Controller"]
    PID --> DV["Dilution Valve"]
    DV --> PROC["Stock Line"]
    PROC --> CT
    FF["Stock Flow Feed-forward"] --> PID
```

Dilution water mixing and transport delay between the dilution point and the sensor limit loop tuning. Use a conservative gain and proper sensor placement.

---

### Paper Machine Control

#### Wet End and Headbox

The headbox spreads dilute stock uniformly across the forming wire. Key controlled variables:

- **Headbox total pressure** (sets jet velocity) and flow to the slice.
- **Jet-to-wire speed ratio** (rush/drag), which affects fiber orientation.
- **White water and wire pit levels.**
- **Retention aid dosing** and first-pass retention.
- **Dilution profiling headboxes** that adjust local consistency for CD basis weight profile control.

**Jet Velocity**

$$v_{jet} = C_d \sqrt{\frac{2 \, \Delta P}{\rho}}$$

where $C_d$ is a discharge coefficient, $\Delta P$ is headbox pressure, and $\rho$ is stock density. Headbox pressure is adjusted to maintain the desired jet-to-wire ratio $v_{jet}/v_{wire}$ as machine speed changes.

#### Basis Weight Control

Basis weight (MD) is controlled primarily by adjusting stock flow, with feed-forward from machine speed and consistency:

- **Feed-forward:** Stock flow set point scales with machine speed and sheet width to keep basis weight constant during speed changes.
- **Feedback:** The QCS measures basis weight at the reel scanner and trims the stock flow ratio.

Dead time between the stock valve and the reel scanner is long (tens of seconds to minutes), so feedback is slow and model-based (for example, Dahlin or model predictive controllers) to avoid oscillation.

**Example: Basis Weight Feed-Forward Stock Flow Calculator**

```pascal
FUNCTION_BLOCK FB_BasisWeightFF
VAR_INPUT
    TargetBW_gm2       : REAL;     // Target basis weight, g/m2
    Speed_mpm          : REAL;     // Machine speed, metres per minute
    TrimWidth_m        : REAL;     // Trimmed sheet width, metres
    Consistency_pct    : REAL;     // Stock consistency, percent (mass of fiber per 100 mass stock)
    StockDensity_kgm3  : REAL := 1000.0;   // Approximate stock density
    Retention_pct      : REAL;     // First-pass retention, percent
    QCS_Trim_pct       : REAL;     // QCS feedback trim, percent (+/-)
    TrimLimit_pct      : REAL := 10.0;
    DataValid          : BOOL;
    Enable             : BOOL;
    MaxFlow_m3min      : REAL;
END_VAR
VAR_OUTPUT
    StockFlow_m3min    : REAL;
    AtMax              : BOOL;
END_VAR
VAR
    FiberRequired_kgmin : REAL;   // Dry fiber mass rate required in the sheet
    FiberPerM3_kg       : REAL;   // Fiber mass per cubic metre of stock
    Ret                 : REAL;
    Trim                : REAL;
END_VAR

AtMax := FALSE;

IF Enable AND DataValid AND (Consistency_pct > 0.0) AND (Retention_pct > 0.0) THEN
    Trim := MAX(-TrimLimit_pct, MIN(TrimLimit_pct, QCS_Trim_pct));

    // Dry sheet production, kg/min = BW(g/m2)/1000 * speed(m/min) * width(m)
    FiberRequired_kgmin := TargetBW_gm2 / 1000.0 * Speed_mpm * TrimWidth_m * (1.0 + Trim / 100.0);

    // Fiber available per m3 of stock = density * consistency fraction
    FiberPerM3_kg := StockDensity_kgm3 * Consistency_pct / 100.0;
    Ret := Retention_pct / 100.0;

    StockFlow_m3min := FiberRequired_kgmin / (FiberPerM3_kg * Ret);

    IF StockFlow_m3min > MaxFlow_m3min THEN
        StockFlow_m3min := MaxFlow_m3min;
        AtMax := TRUE;
    END_IF;
ELSE
    StockFlow_m3min := 0.0;
END_IF;
```

**Notes**

- This form shows the structure of basis weight feed-forward. Production systems also compensate for ash (filler) content and moisture, so basis weight on a bone-dry basis differs from the measured value.
- Invalid inputs drive the flow to zero here for illustration. In a running machine, an invalid input normally switches to the last good value with an alarm, because a sudden stock flow cut would break the sheet. Choose the fallback with process engineering input.
- The QCS trim is rate-limited and clamped to protect stability.

#### Press and Dryer Sections

- **Press section:** Nip load (hydraulic or pneumatic cylinders), felt conditioning, vacuum levels, and speed draw between presses.
- **Dryer section:** Steam-heated cylinders in groups, with differential pressure control to move condensate, and cascaded steam pressure control by group. The moisture profile and final moisture feedback adjust steam pressures.
- **Hood and ventilation:** Supply and exhaust air temperature and humidity control for evaporation efficiency and heat recovery.
- **Sheet break handling:** On a break, the machine switches to a break sequence (threading mode) with reduced steam, reduced presses loading, and pulper handling of broke.

**Dryer Steam Group Control Concept**

Each dryer group has a steam header pressure controller. A higher-level moisture controller sets the group pressure set points, constrained to keep condensate removal stable. Drying capacity relates to steam condensing temperature, so set points are limited to avoid cylinder overpressure and to maintain acceptable temperature gradients.

#### Calender, Size Press, and Coating

- **Calender:** Nip load, temperature (for heated rolls), and profile adjustment (induction heating, cross-direction air showers, zoned nip control).
- **Size press and coater:** Coat weight controlled by metering rod pressure or blade angle, coating color solids and viscosity, and web speed.
- **Coating dryers:** Infrared, hot air, or steam, with strict combustion and solvent vapor safeguards where applicable.

---

### Quality Control System and Profiling

A QCS uses scanning sensors moving across the sheet (typically at the reel and sometimes after the dryer or coater) to measure:

- Basis weight
- Moisture
- Caliper (thickness)
- Ash (filler content)
- Color and gloss
- Coat weight

Measurements are separated into MD (variation over time) and CD (variation across the sheet) components. CD actuators include:

| Actuator | Controlled Property |
| --- | --- |
| Dilution headbox valves | Basis weight CD profile |
| Slice lip actuators | Basis weight CD profile |
| Steam box or remoistening sprays | Moisture CD profile |
| Induction or air-shower calender zones | Caliper CD profile |
| Coater blade zone actuators | Coat weight CD profile |

CD control is a multivariable problem with spatial interactions, typically solved by a dedicated QCS using model-based control. The QCS exchanges set points and actuator positions with the DCS or PLC.

**Mean and Variability Metrics**

$$\sigma_{2} = \sqrt{\frac{1}{N-1}\sum_{i=1}^{N}\left(x_i - \bar{x}\right)^2}$$

where $\sigma_{2}$ is the sample standard deviation of the profile or time series. The 2-sigma value is a commonly reported variability indicator, and reduction of variability is the central objective of profile control.

---

### Sectional Drives, Draws, and Web Tension

#### Sectional Drive Concept

Large paper machines use many individually driven sections (rolls, felts, dryer groups) coordinated by a speed reference chain with draws between sections. A **master speed** or line speed reference is distributed, and each section receives its set point as the master speed times a draw ratio.

$$\omega_{i} = \frac{v_{master} \cdot (1 + d_i)}{r_i}$$

where $d_i$ is the draw fraction for section $i$ relative to the master, and $r_i$ is the effective roll radius. The sectional drive controller coordinates acceleration ramps so all sections accelerate together without introducing tension changes.

**Key requirements**

- Common ramp generation so draws remain constant during acceleration and deceleration.
- Inertia compensation per drive for the roll and felt loads.
- Load sharing for multi-motor dryer groups.
- Tight communications timing between drive controllers, commonly on a deterministic fieldbus or fiber-optic drive link.
- Controlled stop sequences, including emergency stop ramps (category 1 stops) to avoid breaks and equipment damage where safe, and immediate torque removal (category 0 stops) where required.

#### Draw Controller Concept

A draw controller trims the downstream section speed to maintain a target web tension or draw, using a tension signal from a load cell roll or a motor torque estimate.

**Example: Draw Ratio Speed Reference Generator**

```pascal
FUNCTION_BLOCK FB_SectionSpeed
VAR_INPUT
    MasterSpeed_mpm   : REAL;      // Line speed reference, m/min
    DrawSetpoint_pct  : REAL;      // Nominal draw versus master, percent
    DrawTrim_pct      : REAL;      // Trim from tension controller, percent
    TrimLimit_pct     : REAL := 1.0;
    RollRadius_m      : REAL;      // Effective roll radius, metres
    GearRatio         : REAL := 1.0;   // Motor speed to roll speed ratio
    TensionValid      : BOOL;
    Enable            : BOOL;
END_VAR
VAR_OUTPUT
    MotorSpeed_rpm    : REAL;
    DrawActual_pct    : REAL;
END_VAR
VAR
    TrimUsed          : REAL;
    SurfaceSpeed_mpm  : REAL;
    PI_Const          : REAL := 3.14159265;
END_VAR

IF Enable AND (RollRadius_m > 0.0) THEN
    // Hold trim at zero if tension data is bad; use nominal draw only
    IF TensionValid THEN
        TrimUsed := MAX(-TrimLimit_pct, MIN(TrimLimit_pct, DrawTrim_pct));
    ELSE
        TrimUsed := 0.0;
    END_IF;

    DrawActual_pct := DrawSetpoint_pct + TrimUsed;
    SurfaceSpeed_mpm := MasterSpeed_mpm * (1.0 + DrawActual_pct / 100.0);

    // Roll surface speed -> roll rpm -> motor rpm
    // rpm = v / (2*pi*r)
    MotorSpeed_rpm := SurfaceSpeed_mpm / (2.0 * PI_Const * RollRadius_m) * GearRatio;
ELSE
    MotorSpeed_rpm := 0.0;
    DrawActual_pct := 0.0;
END_IF;
```

**Notes**

- Real systems separate the speed reference from the drive's ramp generator. The common master ramp keeps draws constant, so the block above operates on the already-ramped master speed.
- Trim limits keep a faulty tension signal from creating large speed errors and breaks.
- Detailed implementations run in the drive controller or a fast task rather than a slow PLC scan, because draw loops require short, deterministic cycle times [Inference: required cycle times vary by machine speed and drive system, commonly in the low milliseconds].

#### Break Detection and Response

Web breaks stop production and create safety exposure. Detection uses tension loss, loss of sheet signal at a sensor (optical or contact), and sudden changes in drive torque. Response includes:

1. Trip the sheet-dependent controllers (draw trims, profile actuators) into a safe hold.
2. Reduce steam and nip loads in the press and dryer sections per the break sequence.
3. Redirect the web to the pulper (broke handling).
4. Alarm and capture a first-out snapshot for cause analysis.

---

### Reel, Winder, and Roll Handling

#### Reel and Winder Functions

- **Reel:** Winds the continuous sheet into a jumbo (parent) roll. The reel spool change (flying changeover) occurs without stopping the machine.
- **Winder:** Slits and rewinds the jumbo roll into finished rolls (reels) of specified width and diameter.
- **Roll handling:** Conveyors, transfer cars, lifts, wrapping, labeling, and storage systems.

#### Winding Tension Control

Common methods:

| Method | Description |
| --- | --- |
| Center winding with torque control | Motor torque is set from tension times roll radius, with inertia compensation |
| Surface winding (drum winding) | Roll is driven by contact with a drum, with nip load and torque control |
| Combination | Center drive plus drum contact for high-density rolls |
| Taper tension | Tension decreases as the roll builds to prevent crushing the inner layers |

**Taper Tension Profile**

$$F(D) = F_0 \left[1 - \frac{k_t}{100}\left(\frac{D - D_0}{D_{max} - D_0}\right)\right]$$

where $F_0$ is the initial tension, $D$ is the current roll diameter, $D_0$ is the core diameter, $D_{max}$ is the final roll diameter, and $k_t$ is the taper percentage. The taper profile is a recipe parameter set by product and customer requirements.

**Example: Center Winder Torque Reference with Taper and Inertia Compensation**

```pascal
FUNCTION_BLOCK FB_WinderTorque
VAR_INPUT
    Tension_N           : REAL;      // Tension setpoint at core diameter, N
    TaperPct            : REAL;      // Taper at full diameter, percent
    Diameter_m          : REAL;      // Current roll diameter, m
    CoreDiameter_m      : REAL;
    MaxDiameter_m       : REAL;
    LossTorque_Nm       : REAL;      // Friction/windage estimate at motor shaft equivalent
    Inertia_kgm2        : REAL;      // Total inertia reflected to the roll shaft
    AngAccel_radps2     : REAL;      // Angular acceleration from the speed reference
    GearRatio           : REAL := 1.0;   // Motor speed / roll speed
    MaxTorque_Nm        : REAL;      // Motor torque limit at motor shaft
    DiameterValid       : BOOL;
    Enable              : BOOL;
END_VAR
VAR_OUTPUT
    TorqueRef_Nm        : REAL;      // Motor-shaft torque reference
    TensionRef_N        : REAL;
    AtLimit             : BOOL;
END_VAR
VAR
    DiaFrac             : REAL;
    RollTorque          : REAL;
END_VAR

AtLimit := FALSE;

IF Enable AND DiameterValid AND (MaxDiameter_m > CoreDiameter_m) AND (GearRatio > 0.0) THEN
    DiaFrac := (Diameter_m - CoreDiameter_m) / (MaxDiameter_m - CoreDiameter_m);
    DiaFrac := MAX(0.0, MIN(1.0, DiaFrac));

    TensionRef_N := Tension_N * (1.0 - TaperPct / 100.0 * DiaFrac);

    // Torque at the roll shaft: web tension * radius + losses + inertia term
    RollTorque := TensionRef_N * (Diameter_m / 2.0)
                  + LossTorque_Nm
                  + Inertia_kgm2 * AngAccel_radps2;

    // Reflect to the motor shaft through the gear ratio
    TorqueRef_Nm := RollTorque / GearRatio;

    IF TorqueRef_Nm > MaxTorque_Nm THEN
        TorqueRef_Nm := MaxTorque_Nm;
        AtLimit := TRUE;
    ELSIF TorqueRef_Nm < 0.0 THEN
        TorqueRef_Nm := 0.0;
    END_IF;
ELSE
    TorqueRef_Nm := 0.0;
    TensionRef_N := 0.0;
END_IF;
```

**Notes**

- Diameter is computed from the ratio of line speed to roll angular speed, or by a ratio of measured length to revolutions, and it is filtered. A diameter signal loss should hold the last valid value and alarm, because sudden torque changes can break the web or damage the roll. In this example, invalid data removes torque to show the structure, so adapt the fallback per machine design.
- The loss torque and inertia values are estimated or identified at commissioning.
- Winders are dangerous. Nip points, rotating shafts, and heavy rolls require guarding, interlocks, safety light curtains, and verified safe stops.

---

### Converting and Printing Machines

#### Converting Processes

| Process | Typical Control Functions |
| --- | --- |
| Slitting and rewinding | Knife position, web tension, roll diameter tracking, speed ramps |
| Sheeting | Cut length control, knife timing, stacker sequencing |
| Folding and gluing (cartons, bags) | Servo synchronization, glue timing, registration |
| Corrugating | Multi-section temperature, speed, and glue control, wet-end splice and cut-off |
| Laminating and coating | Tension, temperature, nip pressure, coating weight, oven air control |
| Die cutting and embossing | Registration, rotary die synchronization |
| Tissue converting | Log saw, perforation, embossing, and packaging sequences |

#### Printing Processes and Control Functions

| Process | Typical Characteristics |
| --- | --- |
| Offset lithography | Ink-water balance, ink key control, blanket and plate cylinders, dampening, register |
| Flexography | Anilox rolls, doctor blades, photopolymer plates, solvent, water, or UV inks, common in packaging |
| Gravure | Engraved cylinders, solvent ink, high-speed, dryer and solvent recovery |
| Digital (inkjet, toner) | Print head control, data path, drying, and registration with web transport |
| Screen printing | Squeegee and registration control for specialty products |

**Common press control functions**

- **Web or sheet tension control** per unit
- **Register control** (circumferential and lateral) using register marks and optical sensors
- **Ink key presets and color control** from prepress data, with closed-loop color measurement
- **Dampening or solvent control** (offset and gravure)
- **Dryer temperature and air flow control** with solvent concentration monitoring
- **Web guiding** (steering) for lateral position
- **Splicers and automatic reel stands** for non-stop operation
- **Folder and cutoff control**
- **Job change automation:** Plate change, wash-up sequences, and recipe download

#### Electronic Line Shaft and Registration

Modern presses use independently driven cylinders synchronized by an **electronic line shaft**, where a virtual master axis generates a position reference that all axes follow through electronic gearing and phase offsets. PLCopen Motion Control function blocks (for example, gear-in, cam-in, and phasing) implement these behaviors.

Print register error is the difference between the expected and measured position of a register mark:

$$e_{reg} = x_{measured} - x_{expected}$$

A register controller applies a phase correction to the downstream unit to drive $e_{reg}$ toward zero. Corrections are filtered and limited to avoid reacting to measurement noise or a single bad mark.

**Example: Register Error Correction with Deadband and Rate Limit**

```pascal
FUNCTION_BLOCK FB_RegisterCorrection
VAR_INPUT
    RegError_mm      : REAL;     // Measured register error, mm (positive = late)
    MarkValid        : BOOL;     // Mark detected and plausible
    Enable           : BOOL;
    Deadband_mm      : REAL := 0.05;
    Gain             : REAL := 0.3;      // Fraction of the error corrected per update
    MaxStep_mm       : REAL := 0.10;     // Largest correction per update
    MaxTotal_mm      : REAL := 5.0;      // Total allowed accumulated correction
    Reset            : BOOL;             // Reset accumulated correction
END_VAR
VAR_OUTPUT
    PhaseOffset_mm   : REAL;             // Accumulated correction applied to the axis
    AtLimit          : BOOL;
END_VAR
VAR
    Step             : REAL;
    rtMark           : R_TRIG;
END_VAR

AtLimit := FALSE;

IF Reset THEN
    PhaseOffset_mm := 0.0;
END_IF;

// One correction per new mark, not one per scan
rtMark(CLK := MarkValid);

IF Enable AND rtMark.Q THEN
    IF ABS(RegError_mm) > Deadband_mm THEN
        Step := -Gain * RegError_mm;                      // Move opposite to the error
        Step := MAX(-MaxStep_mm, MIN(MaxStep_mm, Step));
        PhaseOffset_mm := PhaseOffset_mm + Step;
    END_IF;
END_IF;

IF PhaseOffset_mm > MaxTotal_mm THEN
    PhaseOffset_mm := MaxTotal_mm;
    AtLimit := TRUE;
ELSIF PhaseOffset_mm < -MaxTotal_mm THEN
    PhaseOffset_mm := -MaxTotal_mm;
    AtLimit := TRUE;
END_IF;
```

**Notes**

- The rising-edge trigger on `MarkValid` assumes the mark-valid signal pulses once per detected mark. If the sensor holds the signal, use a mark counter or sample-ready flag from the registration sensor instead.
- Sign conventions (late versus early, direction of phase correction) depend on the sensor and axis arrangement. Verify during commissioning.
- Production register control includes mark qualification, averaging, and compensation for web stretch, and it is often provided by the press OEM.

#### Press Safety

Printing and converting machines have nip points, rotating cylinders, and moving knives, so machine safety standards apply.

- **Safe operating modes:** Inch (jog), slow-speed threading, and production, with a separate selector and speed limits for each. Jog and inch modes use hold-to-run controls and limited speed.
- **Guarding and interlocks:** Interlocked guards, with safe stop on opening. Light curtains protect operator access areas.
- **Warning before start:** Horn and beacon, with a start-up delay.
- **Safe stops:** Controlled stop (category 1 or 2 per IEC 60204-1) where web or equipment damage must be avoided, and category 0 when immediate power removal is needed.
- **Lockout:** Energy isolation points and zero-energy verification for repair and cleaning.
- **Solvent-based processes:** Dryer exhaust concentration is monitored against the lower explosive limit (LEL), with limits and interlocks according to applicable standards (for example, NFPA 86 for ovens and dryers in the US).

**Key Points**

- Use certified safety PLCs, safety relays, and drive safe torque off (STO) or safe stop functions. Do not implement safety functions in standard PLC logic.
- Define a performance level (PL) or SIL for each safety function from risk assessment, and verify and validate the implementation.

---

### Utilities, Effluent, and Environmental Systems

- **Steam and condensate:** Header pressure control, boiler load sharing, and deaerator control.
- **Power distribution:** MCCs, medium-voltage drives, and power monitoring. Large refiners and fans require staged starting.
- **Water and effluent treatment:** Primary clarifiers, activated sludge aeration, nutrient dosing, and sludge dewatering sequences. Effluent monitoring (pH, flow, COD, color) supports regulatory compliance.
- **Air emissions control:** Scrubbers, electrostatic precipitators (ESP) on recovery boilers, and non-condensable gas (NCG) collection and incineration. Continuous emissions monitoring systems (CEMS) provide data for reporting.
- **Solvent recovery (printing):** Activated carbon or thermal oxidizers, with temperature, flow, and LEL monitoring.
- **Compressed air and vacuum:** Large vacuum pumps serve the paper machine, so lead/lag staging and energy optimization are valuable.

---

### Alarm Management and Operator Interface

Following ISA-18.2, ISA-101, and EEMUA 191 practices:

- Rationalize alarms. Every alarm requires an operator action and a documented response.
- Use state-based suppression. For example, suppress dryer steam alarms when the machine is stopped, and suppress profile alarms during a sheet break.
- Provide **first-out indication** for machine trips and web breaks, so the initiating cause is visible among many consequential alarms.
- Offer a **break analysis** display that captures a snapshot of key signals before and after a break (a pre-trigger buffer in the PLC or historian).
- Show operating mode clearly (production, threading, inch, maintenance, simulation, bypass).
- Track alarm KPIs including alarms per operator per hour and standing alarms.

**Interlock Bypass Management**

Bypass for commissioning or sensor failure requires authorization, time limits, visible indication, and logging. Safety-related interlocks are not bypassed through software, and many are not software-bypassable at all.

---

### PLC Programming Patterns

#### Example: Roll Diameter Tracking from Line Speed and Roll Speed

```pascal
FUNCTION_BLOCK FB_RollDiameter
VAR_INPUT
    LineSpeed_mps     : REAL;     // Web surface speed, m/s
    RollSpeed_radps   : REAL;     // Roll angular speed, rad/s
    MinSpeed_mps      : REAL := 0.5;      // Below this, hold diameter
    CoreDiameter_m    : REAL;
    MaxDiameter_m     : REAL;
    FilterTime_s      : REAL := 2.0;
    CycleTime_s       : REAL;
    PresetDiameter_m  : REAL;     // Load at roll change
    Preset            : BOOL;
    SpeedsValid       : BOOL;
END_VAR
VAR_OUTPUT
    Diameter_m        : REAL;
    DiameterValid     : BOOL;
END_VAR
VAR
    Raw               : REAL;
    Alpha             : REAL;
END_VAR

IF Preset THEN
    Diameter_m := PresetDiameter_m;
    DiameterValid := TRUE;
ELSIF SpeedsValid AND (LineSpeed_mps >= MinSpeed_mps) AND (RollSpeed_radps > 0.0) THEN
    // D = 2 * v / omega
    Raw := 2.0 * LineSpeed_mps / RollSpeed_radps;
    Raw := MAX(CoreDiameter_m, MIN(MaxDiameter_m, Raw));

    // First-order filter
    IF FilterTime_s > 0.0 THEN
        Alpha := CycleTime_s / (FilterTime_s + CycleTime_s);
    ELSE
        Alpha := 1.0;
    END_IF;
    Diameter_m := Diameter_m + Alpha * (Raw - Diameter_m);
    DiameterValid := TRUE;
ELSE
    // Hold the last diameter at low speed or when data is bad
    DiameterValid := SpeedsValid;
END_IF;
```

**Notes**

- Holding the last value at low speed avoids dividing noisy values near standstill. Some designs also integrate web thickness per revolution as a cross-check.
- Diameter drift during long stops is reset by preset at roll change or by a measurement from an encoder or sensor.

#### Other Useful Patterns

- **Recipe and grade change management:** A grade table (basis weight, speed, steam, additives, tension, taper) loaded through a controlled sequence with validation, ramped changes, and operator confirmation.
- **First-out and event capture:** A pre-trigger ring buffer that freezes at trip or break and uploads to the historian.
- **Standard UDTs:** Motors, valves, analog inputs (value, quality, alarm limits, simulation), PID loops, and drive objects.
- **Quality propagation:** Carry signal quality through calculations and define explicit fallback behavior (hold, estimate, or trip).
- **Bumpless transfer:** Manual-to-auto transfers with tracking so set point and output do not jump.
- **Time-stamped data:** Use synchronized time so drive events, breaks, and QCS data can be correlated.
- **Fast-task isolation:** Place draw, tension, and registration functions in a short, fixed-interval task or in the drive or motion controller, and keep slower sequences and communications in lower-priority tasks.

---

### Communications and Data Integration

| Protocol / Network | Typical Use |
| --- | --- |
| EtherNet/IP, PROFINET (IRT), EtherCAT, SERCOS III, POWERLINK | Drive and motion control with deterministic cycle times |
| Drive-to-drive fiber links (vendor-specific) | Sectional drive coordination on large paper machines |
| PROFIBUS, DeviceNet (legacy) | Older plant devices |
| Modbus TCP/RTU | Instruments, meters, simple devices |
| HART, FOUNDATION Fieldbus, PROFIBUS PA, IO-Link | Smart instruments and sensors |
| OPC UA | SCADA, historian, QCS, MES, and enterprise integration |
| MQTT (with Sparkplug B) | IIoT telemetry and analytics |
| Industrial Ethernet ring (RSTP, PRP/HSR) | Redundant backbone |

**Communication Design Practices**

- **Separate deterministic motion and drive networks** from supervisory and information traffic. Use VLANs and quality of service where networks share infrastructure.
- **Common time base:** Distribute precise time (PTP or the motion network's synchronization) to drives, scanners, and cameras so tension, speed, and quality measurements can be correlated.
- **QCS integration:** Define write-back limits, rate limits, and fallback to local set points when the QCS fails or is switched off.
- **Historian design:** Use data compression, deadbands, and consistent tag naming. Capture high-resolution data around breaks.
- **Web inspection and vision systems:** Reject and alarm signals travel over fast digital I/O or fieldbus, and image data uses a separate network.

---

### Cybersecurity

Pulp, paper, and printing plants combine large OT estates, vendor remote support, and an increasing connection to enterprise systems, so they are exposed to ransomware and operational disruption.

**Controls Aligned with IEC 62443 and NIST SP 800-82**

- **Segmentation:** Industrial DMZ between corporate IT and OT. Separate zones for pulp mill, paper machine, utilities, converting, and safety systems, with firewalls and allow-listed flows.
- **Access control:** Role-based access, unique accounts, multi-factor authentication for remote access, and jump hosts with session recording.
- **Vendor and OEM remote access:** Machine OEMs, drive suppliers, and QCS vendors often have remote support. Use time-limited, approved, monitored sessions.
- **Controller and drive hardening:** Keyswitch in RUN, disable unused ports and services, change defaults, and restrict engineering software connections. Protect drive parameter changes and motion configuration.
- **Change management:** Version control for PLC, DCS, drive, and HMI projects, baseline comparison, and logged downloads.
- **Patching:** Schedule within shutdown windows, test first, and apply compensating controls where patching is not possible.
- **Monitoring:** Passive OT network monitoring and centralized logs.
- **Backup and recovery:** Offline backups of PLC programs, drive parameters, QCS databases, and SCADA, with tested restoration and a documented recovery order.
- **Physical security:** Locked panels and control rooms, with controlled use of removable media.

Compliance obligations vary by jurisdiction and operator. Verify with the compliance organization.

---

### Reliability and Maintenance

- **Condition monitoring:** Vibration, temperature, oil analysis, and motor current analysis on refiners, vacuum pumps, fans, gearboxes, dryer drives, and winder drives.
- **Felt and wire monitoring:** Tracking of age, tension, guiding position, and conditioning.
- **Roll and bearing management:** Run-hour and revolution counters, bearing temperature and vibration trending, and grinding or replacement scheduling for press and calender rolls.
- **Break statistics:** Count and classify breaks (position, cause, duration), and use them for improvement projects.
- **Spare parts and standardization:** Common drive families, I/O modules, and panel designs reduce downtime.
- **Redundancy:** Redundant controllers, power supplies, and networks for critical areas such as the recovery boiler, main drives, and the paper machine DCS. Evaluate cost against downtime consequences, which are high on continuous machines.
- **Power quality and UPS:** Provide UPS and battery backup for control and safety systems, with defined ride-through and shutdown behavior for long outages. Machine drives require controlled response to brief voltage dips.

---

### Lifecycle, Testing, and Documentation

#### Lifecycle Phases

1. **Study and design basis:** Process flow diagrams, mass and energy balances, equipment lists, and control philosophy.
2. **Detailed design:** P&IDs, I/O lists, motor lists, drive lists, interlock narratives, cause-and-effect matrices, network design, and hazardous area drawings.
3. **Software development:** Standard libraries, naming conventions, code reviews, and simulation or machine emulation.
4. **Factory Acceptance Test (FAT):** Logic, HMI, drive coordination, and sequences tested against simulated I/O and drive models.
5. **Site Acceptance Test (SAT) and commissioning:** Loop checks, motor rotation checks, drive tuning, uncoupled and coupled runs, interlock and safety circuit tests, and water runs before stock.
6. **Start-up and ramp-up:** Threading, first sheet, speed increases, grade development, and QCS tuning.
7. **Operation and maintenance:** Calibration, safety function proof testing, and backups.
8. **Management of Change (MOC):** Formal review, approval, testing, and documentation of changes.

#### Commissioning Practices

- Perform loop checks and verify scaling, units, alarms, and failure behavior for each instrument.
- Test each interlock, trip, and permissive individually, including bad data and communications loss.
- Verify emergency stop behavior at several speeds, including web handling and stopping distances.
- Tune draw, tension, and register loops at low speed first, then verify at production speed.
- Test break detection and break sequences in a controlled way, and verify pulper handling.
- Verify power-loss and ride-through behavior and restart permissives.

#### Documentation Set

- Process description and control philosophy
- P&IDs, single-line diagrams, and loop diagrams
- Interlock and cause-and-effect matrices
- Motor list, drive list, and I/O list
- Drive parameter backups and motion configuration
- Alarm philosophy and rationalization records
- Safety requirement specifications and verification records
- Network and communications architecture, including time synchronization
- Cybersecurity architecture and asset inventory
- Test procedures, results, and as-built records
- Software version and backup records

---

### Common Pitfalls and Best Practices

| Pitfall | Better Practice |
| --- | --- |
| Drawing different sections on separate ramps | Use a common master ramp so draws remain constant during acceleration |
| Slow scan for tension and register loops | Execute in drive, motion controller, or a fast fixed-interval task |
| Feedback basis weight control without dead-time compensation | Use feed-forward from speed and consistency with a model-based feedback trim |
| QCS writes set points without limits | Enforce range and rate limits, and fall back to local control if QCS fails |
| Abrupt control changes when a sensor fails | Hold last good value with alarm, switch to redundant sensor, and define time-limited fallback |
| Diameter estimate loss on a winder | Hold last value, alarm, and use preset at roll change |
| Implementing safety functions in standard logic | Use certified safety PLCs, safety relays, and drive safety functions |
| Ignoring combustible dust and solvent vapors | Perform hazard analyses, classify areas, and interlock detection with ventilation and shutdown |
| Modifying recovery boiler or BMS logic without formal review | Dedicated certified systems with strict MOC and industry guideline compliance |
| Alarm floods during a web break | First-out logic and state-based suppression |
| Registration corrections on every scan | Correct once per valid mark with deadband, gain, and total limits |
| Unfiltered noisy consistency or tension signals driving control | Filter appropriately and validate with plausibility checks |
| Uncontrolled OEM or vendor remote access | MFA, jump hosts, time-limited and monitored sessions |
| Insufficient break data | Pre-trigger snapshot buffers and synchronized timestamps |

**Conclusion**

PLCs and related control systems in pulp, paper, and printing coordinate material handling, batch and continuous pulping operations, stock preparation, paper machine sections, winding, converting, and press automation. Success depends on tight speed, draw, and tension coordination, model-based quality control with sound feed-forward, strict separation of safety and combustion safeguards from regulatory control, fail-safe handling of sensor and communications failures, and disciplined commissioning, documentation, and change management. Hazardous chemicals, combustible dust, solvent vapors, high-energy rotating equipment, and recovery boiler risks require compliance with the applicable codes and industry guidelines. All thresholds, gains, timings, constants, and structures above are illustrative, and real projects must be derived from process engineering, equipment manufacturer documentation, and applicable regulations.

**Next Steps**

- Study sectional drive systems, electronic line shaft concepts, and PLCopen Motion Control function blocks.
- Practice building winder tension and diameter calculation libraries with inertia compensation and taper tension.
- Explore QCS fundamentals, including MD and CD separation, dead-time compensation, and model predictive control.
- Review burner management and recovery boiler safety requirements (NFPA 85 and industry guidelines).
- Examine machine safety design with ISO 13849-1, IEC 62061, and IEC 60204-1, including safe stop categories.
- Investigate press register control, color management, and job-change automation.

**Related Topics**

- Motion Control and Electronic Gearing (PLCopen)
- Variable Frequency Drives and Sectional Drive Systems
- Machine Safety and Safety PLCs
- Burner Management Systems and Combustion Safety
- Advanced Process Control and Model Predictive Control
- Quality Control Systems and Web Inspection
- Batch Control (ISA-88) for Digester Cooking
- Hazardous Area Classification and Combustible Dust Safety
- Alarm Management (ISA-18.2) and HMI Design (ISA-101)
- Industrial Cybersecurity (IEC 62443)
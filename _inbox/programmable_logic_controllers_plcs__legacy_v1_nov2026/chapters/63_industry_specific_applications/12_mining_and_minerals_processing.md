## Mining and Minerals Processing


### Scope and Purpose

Mining and minerals processing covers the extraction of ore (surface and underground mining), the physical and chemical separation of valuable minerals (comminution, classification, concentration, hydrometallurgy, pyrometallurgy), and the handling of products, water, tailings, and waste. A Programmable Logic Controller (PLC) is a ruggedized, deterministic industrial computer that cyclically scans inputs, executes logic, and updates outputs. In mining, PLCs control conveyors, crushers, mills, pumps, thickeners, flotation circuits, ventilation systems, hoists, dewatering, and material handling, and they integrate with Distributed Control Systems (DCS), Supervisory Control and Data Acquisition (SCADA), and advanced process control (APC) layers.

This reference covers:

- Mine and plant unit operations and the role of PLCs in each
- Control architecture, hazardous-area, and regulatory considerations
- Conveyor, crusher, mill, pump, thickener, flotation, and leaching control strategies
- Underground mine systems: ventilation on demand, hoisting, dewatering, and gas monitoring
- Mobile equipment, fleet management, and autonomy interfaces
- Tailings and water management
- Reusable IEC 61131-3 patterns, communications, cybersecurity, and lifecycle practices

**Key Points**

- Mining environments are harsh: dust, vibration, moisture, corrosion, wide temperature ranges, and remote locations. Equipment selection, enclosure design, and maintainability are central design concerns.
- Material handling systems (conveyors, crushers, feeders) are dominated by sequential interlocking logic, where start order, stop order, and fault propagation are the core design pattern.
- Safety-critical functions (emergency stops, pull cords, ventilation, hoisting, gas monitoring) are subject to strict regulations that differ by jurisdiction and by surface versus underground operation.
- Ratings, set points, and timings in this reference are illustrative. Real designs derive from equipment manufacturer documentation, mine safety regulations, and site-specific risk assessments.

---

### Process Fundamentals Used in Control

**Comminution energy (Bond's third theory)**

$$W = 10\, W_i \left( \frac{1}{\sqrt{P_{80}}} - \frac{1}{\sqrt{F_{80}}} \right)$$

where $W$ is specific energy (kWh per short ton), $W_i$ is the Bond work index of the ore, $F_{80}$ and $P_{80}$ are the feed and product sizes (in micrometers) at which 80% of the material passes. Mill power draw and throughput are managed against this energy relationship.

**Mass balance across a separation (two-product formula)**

$$\text{Recovery} \; R = \frac{c\,(f - t)}{f\,(c - t)} \times 100\%$$

where $f$, $c$, and $t$ are the grades (assays) of the feed, concentrate, and tailings. This is used for metallurgical accounting and flotation performance assessment.

**Conveyor power (simplified)**

$$P = \frac{(F_{total}) \, v}{\eta}, \qquad \text{with } \dot{m} = \rho \, A \, v$$

where $F_{total}$ is the total belt resistive force, $v$ is belt speed, $\eta$ is drive efficiency, $\dot{m}$ is mass throughput, $\rho$ is bulk density, and $A$ is the material cross-sectional area on the belt. Belt scale and speed signals let the PLC compute throughput as tons per hour.

**Pulp density and solids concentration**

$$\%S_{w} = \frac{\rho_s (\rho_p - \rho_w)}{\rho_p (\rho_s - \rho_w)} \times 100$$

where $\rho_s$ is solids specific gravity, $\rho_w$ is water density, and $\rho_p$ is pulp density. Density gauges measure $\rho_p$, and the PLC or DCS computes percent solids for mill and cyclone control.

**Pump head and affinity laws (for VFD-driven pumps)**

$$\frac{Q_2}{Q_1} = \frac{N_2}{N_1}, \qquad \frac{H_2}{H_1} = \left(\frac{N_2}{N_1}\right)^2, \qquad \frac{P_2}{P_1} = \left(\frac{N_2}{N_1}\right)^3$$

These relations (valid for centrifugal pumps; slurry pumps deviate at high solids concentration) explain energy savings from speed control.

**Ventilation airflow requirement**

$$Q = A \, v$$

where $Q$ is airflow in cubic meters per second, $A$ is the airway cross-sectional area, and $v$ is average air velocity. Ventilation on Demand (VoD) systems vary fan speed and regulator position based on occupancy and gas or temperature conditions.

---

### Mining and Processing Operations

| Area | Typical Operations | Typical PLC / Control Role |
| --- | --- | --- |
| Open-pit mining | Drilling, blasting, loading, hauling | Fleet management, autonomy interface, dewatering pumps, wash bays, fuel stations |
| Underground mining | Development, stoping, haulage, hoisting | Ventilation on demand, hoist control, dewatering, gas monitoring, refuge chambers, underground conveyors |
| Crushing and screening | Primary, secondary, tertiary crushers; screens | Feeder control, crusher protection, conveyor interlocks, dust suppression |
| Stockpile and reclaim | Stackers, reclaimers, ore blending | Position control, blending recipes, belt weighing, collision avoidance |
| Grinding (comminution) | SAG, ball, rod, HPGR mills; cyclones | Mill feed control, mill speed, power and load control, cyclone pressure and density |
| Concentration | Flotation, gravity, magnetic separation | Reagent dosing, level control, air flow, froth cameras (APC) |
| Thickening and filtration | Thickeners, filter presses, belt filters | Rake torque, underflow density, flocculant dosing, filter cycle sequences |
| Hydrometallurgy | Leaching, solvent extraction, electrowinning | Tank levels, pH, temperature, dosing, rectifier control |
| Pyrometallurgy | Smelters, roasters, converters | Typically DCS with PLCs for packages and material handling |
| Tailings and water | Tailings pipelines, dams, reclaim water | Pump and valve sequences, dam instrumentation, water balance |
| Product handling | Load-out, rail loading, port terminals | Train loading, ship loaders, weighing, sampling |
| Utilities | Power distribution, compressed air, water | Motor control centers, power monitoring, load management |

**Controller Roles**

- **PLC:** Sequential logic, motor control, material handling, packaged equipment, and local regulatory control.
- **DCS:** Large continuous processing plants (concentrators, hydrometallurgical plants, smelters) with extensive PID and APC integration.
- **Remote I/O and Motor Control Center (MCC) intelligent starters:** Distributed I/O over industrial Ethernet, with smart motor controllers, soft starters, and VFDs.
- **Machine control systems (OEM):** Crushers, mills, hoists, shovels, and haul trucks typically carry OEM controllers that the plant control system interfaces with.
- **Safety PLC / safety relay:** Emergency stops, pull cords, guard interlocks, and safety functions with defined Performance Level or Safety Integrity Level.
- **Advanced Process Control (APC) and optimization:** Model predictive control and expert systems for mills and flotation, usually running on a supervisory server that sends set points to the PLC or DCS.

---

### System Architecture

(svg_diagram) in the title below marks the raw SVG illustration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 360" width="960" height="360" font-family="sans-serif" font-size="12">
<title>Concentrator Flow and Control Zones (svg_diagram)</title>
<text x="480" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Concentrator Flow and Control Zones (svg_diagram)</text>
<rect x="20" y="130" width="110" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="75" y="158" text-anchor="middle" fill="currentColor">Crushing</text>
<text x="75" y="176" text-anchor="middle" fill="currentColor">Feeders / Screens</text>
<text x="75" y="192" text-anchor="middle" fill="currentColor">PLC</text>
<rect x="165" y="130" width="110" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="220" y="158" text-anchor="middle" fill="currentColor">Stockpile</text>
<text x="220" y="176" text-anchor="middle" fill="currentColor">Reclaim Feeders</text>
<text x="220" y="192" text-anchor="middle" fill="currentColor">PLC</text>
<rect x="310" y="130" width="120" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="370" y="158" text-anchor="middle" fill="currentColor">Grinding</text>
<text x="370" y="176" text-anchor="middle" fill="currentColor">Mills / Cyclones</text>
<text x="370" y="192" text-anchor="middle" fill="currentColor">PLC / DCS</text>
<rect x="465" y="130" width="120" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="525" y="158" text-anchor="middle" fill="currentColor">Flotation</text>
<text x="525" y="176" text-anchor="middle" fill="currentColor">Reagents / Levels</text>
<text x="525" y="192" text-anchor="middle" fill="currentColor">PLC / DCS</text>
<rect x="620" y="130" width="120" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="680" y="158" text-anchor="middle" fill="currentColor">Thickening</text>
<text x="680" y="176" text-anchor="middle" fill="currentColor">Filtration</text>
<text x="680" y="192" text-anchor="middle" fill="currentColor">PLC</text>
<rect x="775" y="130" width="165" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="857" y="158" text-anchor="middle" fill="currentColor">Product Load-out</text>
<text x="857" y="176" text-anchor="middle" fill="currentColor">Tailings Pumping</text>
<text x="857" y="192" text-anchor="middle" fill="currentColor">PLC</text>
<line x1="130" y1="165" x2="165" y2="165" stroke="currentColor" stroke-width="3" />
<line x1="275" y1="165" x2="310" y2="165" stroke="currentColor" stroke-width="3" />
<line x1="430" y1="165" x2="465" y2="165" stroke="currentColor" stroke-width="3" />
<line x1="585" y1="165" x2="620" y2="165" stroke="currentColor" stroke-width="3" />
<line x1="740" y1="165" x2="775" y2="165" stroke="currentColor" stroke-width="3" />
<rect x="280" y="45" width="400" height="55" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="480" y="68" text-anchor="middle" fill="currentColor">Central Control Room: SCADA / DCS / Historian</text>
<text x="480" y="86" text-anchor="middle" fill="currentColor">APC Optimization / Alarm Management / Reporting</text>
<line x1="75" y1="130" x2="75" y2="112" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="220" y1="130" x2="220" y2="112" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="370" y1="130" x2="370" y2="112" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="525" y1="130" x2="525" y2="112" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="680" y1="130" x2="680" y2="112" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="857" y1="130" x2="857" y2="112" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="75" y1="112" x2="857" y2="112" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="480" y1="100" x2="480" y2="112" stroke="currentColor" stroke-dasharray="5,4" />
<rect x="280" y="250" width="400" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="480" y="272" text-anchor="middle" fill="currentColor">Utilities: Power, Water, Compressed Air, Reagent Supply</text>
<text x="480" y="290" text-anchor="middle" fill="currentColor">Motor Control Centers / Power Monitoring</text>

<text x="480" y="335" text-anchor="middle" fill="currentColor">Solid = ore / slurry flow Dashed = control and data network (industrial Ethernet, fiber backbone)</text>

</svg>

#### Layered Control Architecture

```mermaid
flowchart TD
    subgraph ENT["Enterprise Level"]
        ERP["ERP / Mine Planning / Production Reporting"]
    end
    subgraph DMZ["Industrial DMZ"]
        FW["Firewalls / Jump Hosts / Data Historian Mirror"]
    end
    subgraph OPS["Operations Level"]
        SCADA["SCADA / DCS Servers"]
        HIST["Historian"]
        APC["APC / Optimization"]
        ALM["Alarm Management"]
        FMS["Fleet Management System"]
    end
    subgraph CTRL["Control Level"]
        PLC1["Area PLCs (Crushing, Conveying)"]
        PLC2["Process PLCs / DCS Controllers"]
        SPLC["Safety PLCs"]
        OEM["OEM Machine Controllers (Mills, Crushers, Hoists)"]
    end
    subgraph FLD["Field Level"]
        RIO["Remote I/O / MCC Smart Starters"]
        VFD["VFDs / Soft Starters"]
        INST["Instruments (Belt Scales, Density, Level, Flow, pH)"]
    end
    ERP --> FW
    FW --> SCADA
    SCADA --> HIST
    SCADA --> APC
    SCADA --> ALM
    FMS --> SCADA
    SCADA <-->|"OPC UA / EtherNet/IP / PROFINET / Modbus TCP"| PLC1
    SCADA <--> PLC2
    APC -->|"Set points"| PLC2
    PLC1 <--> OEM
    PLC1 <--> SPLC
    PLC1 <--> RIO
    PLC2 <--> RIO
    RIO --> VFD
    INST --> RIO
```

**Key Points**

- Safety PLCs and hardwired emergency stop circuits are separate from normal control, with limited, well-defined data exchange.
- APC systems write set points only within validated ranges and fall back to regulatory control if they lose communications or are disabled.

---

### Standards and Regulatory Framework

This list is representative. Mining regulations are strongly jurisdiction-specific and differ between surface and underground operations.

| Domain | Standard / Regulation | Relevance |
| --- | --- | --- |
| Machinery safety | ISO 13849-1, IEC 62061, ISO 12100 | Performance Level (PL) and Safety Integrity Level (SIL) for machine safety functions |
| Functional safety | IEC 61508, IEC 61511 | Safety lifecycle for electrical, electronic, and process safety systems |
| Conveyors | ISO 5048, ISO 14890, AS 1755 (Australia), CEMA guidance, MSHA requirements (US) | Conveyor design, safety, emergency stops |
| Emergency stops and guarding | ISO 13850, ISO 14119 | E-stop function and interlock devices |
| Mine safety regulators (examples) | MSHA (United States, 30 CFR), state mining authorities (Australia), provincial regulators (Canada), South African DMRE regulations | Legal requirements for electrical equipment, ventilation, hoisting, and monitoring |
| Hazardous areas | IEC 60079 series, ATEX, NEC Article 500-506, IECEx | Equipment for explosive gas or dust atmospheres (for example, coal mines, firedamp) |
| Mining electrical equipment | IEC 60079-0, IEC 60079-1, IEC 60079-11 | Protection methods for underground and gassy mines (Group I equipment) |
| Hoisting | National hoisting regulations, ISO 12482 (cranes), manufacturer standards | Brake, overspeed, and position safety for shafts |
| Tailings management | Global Industry Standard on Tailings Management (GISTM) | Governance, monitoring, and emergency preparedness for tailings facilities |
| Alarm management | ISA-18.2, EEMUA 191 | Alarm philosophy and performance |
| HMI | ISA-101 | HMI design practices |
| Cybersecurity | IEC 62443, NIST SP 800-82 | OT security |
| Communications | IEC 61158, IEC 61784, OPC UA (IEC 62541), IEEE 802.11, LTE/5G private networks | Industrial networks |
| PLC programming | IEC 61131-3 | LD, FBD, ST, SFC |
| Mining automation interoperability | Mining Industry Interoperability initiatives (for example, Open-Pit Mine Automation interoperability standards) | Vendor-neutral fleet and equipment integration [Unverified: adoption and specifics vary by vendor and region] |

---

### Hazardous Areas and Environmental Conditions

#### Underground Coal and Gassy Mines

Underground coal mines may contain methane (firedamp) and combustible dust. Electrical equipment is selected for Group I (mining) classification. Common protection methods include:

- **Flameproof (Ex d):** Enclosure withstands an internal explosion without igniting the surrounding atmosphere.
- **Intrinsic safety (Ex i):** Limits energy to prevent ignition; common for sensors, gas monitors, and communications.
- **Increased safety (Ex e), encapsulation (Ex m), and pressurization (Ex p):** Used for specific equipment types.

PLCs are normally installed in safe areas, in purged or flameproof enclosures, or as certified mining equipment. Field signals in classified zones use intrinsically safe barriers or isolators.

#### Dust, Vibration, and Climate

- **Ingress protection:** High IP ratings (for example, IP65 or higher) and positive-pressure, filtered, or air-conditioned cabinets in dusty areas.
- **Vibration and shock:** Use vibration-isolated mounting for controllers near crushers and screens, and rated connectors and cables.
- **Temperature extremes:** Heated enclosures in arctic sites and cooling in hot climates. Verify controller operating range from the manufacturer.
- **Corrosion:** Conformal coating, stainless or coated enclosures, and sealed glands in acidic or high-chloride processes (hydrometallurgy, coastal sites).
- **Lightning and surge:** Remote conveyors and long cable runs are exposed, so apply surge protection and equipotential bonding.

---

### Conveyor Systems

Conveyors are the backbone of ore transport and one of the most common PLC applications in mining.

#### Core Functions

- Start/stop sequencing for conveyor lines
- Safety circuits: emergency pull cords, belt-sway (misalignment) switches, zero-speed switches, rip detection, blocked-chute detection, fire detection
- Belt weighing and throughput control
- Takeup (tensioning) control for long overland conveyors
- Drive load sharing in multi-drive systems
- Dust suppression and spray control
- Metal detection and tramp metal removal (magnets)

#### Start and Stop Sequence Principle

Start from the discharge end and move upstream, so material never feeds onto a stopped belt. Stop in the opposite order (upstream first) after the feed ceases, allowing each belt to clear. If any conveyor trips, all upstream conveyors and feeders stop immediately, while downstream belts may continue to clear their load.

```mermaid
stateDiagram-v2
    [*] --> STOPPED
    STOPPED --> PRESTART_CHECK : Start request
    PRESTART_CHECK --> WARNING_HORN : Permissives OK
    PRESTART_CHECK --> STOPPED : Permissive not OK (alarm)
    WARNING_HORN --> STARTING_DISCHARGE_FIRST : Horn time complete
    STARTING_DISCHARGE_FIRST --> RUNNING : All conveyors at speed
    STARTING_DISCHARGE_FIRST --> TRIPPED : Failure to reach speed
    RUNNING --> STOPPING_UPSTREAM_FIRST : Normal stop request
    RUNNING --> TRIPPED : Fault or emergency stop
    STOPPING_UPSTREAM_FIRST --> STOPPED : Belts cleared
    TRIPPED --> STOPPED : Reset after conditions clear
```

#### Typical Conveyor Permissives and Trips

| Item | Type | Typical Action |
| --- | --- | --- |
| Emergency pull cord | Safety (hardwired or safety PLC) | Stop belt and upstream equipment, require local reset |
| Zero-speed (belt slip) | Trip | Stop belt and upstream equipment after start-up bypass time |
| Belt misalignment (sway) | Alarm then trip | Alarm at first level, trip at second level |
| Blocked chute | Trip | Stop feeding equipment and conveyor |
| Motor overload / VFD fault | Trip | Stop belt and upstream equipment |
| Takeup position limit | Alarm / trip | Stop drive on over- or under-travel |
| Rip detection / belt damage | Trip | Stop immediately (loop or sensor-based) |
| Fire detection | Trip / alarm | Stop and trigger suppression where fitted |
| Start-up warning horn and beacon | Permissive | Sound for a defined time before starting |
| Local/remote selector | Permissive | Allow control only from the selected location |

Emergency pull cords and E-stops are life-safety devices. They are implemented in hardwired safety circuits or certified safety PLCs, and they are never overridden by standard logic.

**Example: Conveyor Drive Function Block with Zero-Speed Supervision**

```pascal
FUNCTION_BLOCK FB_ConveyorDrive
VAR_INPUT
    StartReq        : BOOL;      // Sequence request to run
    Permissives     : BOOL;      // All start permissives satisfied
    EStopOK         : BOOL;      // TRUE when safety circuit healthy (from safety system)
    DownstreamRun   : BOOL;      // Next conveyor downstream running (or end of line)
    SpeedSwitch     : BOOL;      // TRUE when belt moving (zero-speed switch healthy)
    OverloadTrip    : BOOL;      // Motor or VFD fault
    HornTime        : TIME := T#10s;
    SpeedProveTime  : TIME := T#20s;   // Illustrative; time to reach speed
    ResetCmd        : BOOL;
END_VAR
VAR_OUTPUT
    RunCmd          : BOOL;
    HornCmd         : BOOL;
    RunningStatus   : BOOL;
    Fault           : BOOL;
    FaultCode       : INT;       // 0=None, 1=EStop, 2=Overload, 3=ZeroSpeed, 4=Downstream lost
END_VAR
VAR
    tHorn           : TON;
    tProve          : TON;
    HornDone        : BOOL;
END_VAR

// Latch faults
IF NOT EStopOK THEN
    Fault := TRUE; FaultCode := 1;
ELSIF OverloadTrip THEN
    Fault := TRUE; FaultCode := 2;
END_IF;

// Loss of downstream running while this belt is running trips it (prevents spillage)
IF RunCmd AND NOT DownstreamRun THEN
    Fault := TRUE; FaultCode := 4;
END_IF;

// Zero-speed check after speed prove time
tProve(IN := RunCmd AND NOT SpeedSwitch, PT := SpeedProveTime);
IF tProve.Q THEN
    Fault := TRUE; FaultCode := 3;
END_IF;

// Reset only if the safety circuit is healthy and the request is removed
IF ResetCmd AND EStopOK AND NOT OverloadTrip AND NOT StartReq THEN
    Fault := FALSE; FaultCode := 0;
END_IF;

// Warning horn before start
tHorn(IN := StartReq AND Permissives AND NOT Fault AND NOT HornDone, PT := HornTime);
HornCmd := StartReq AND Permissives AND NOT Fault AND NOT HornDone;
IF tHorn.Q THEN
    HornDone := TRUE;
END_IF;
IF NOT StartReq THEN
    HornDone := FALSE;
END_IF;

// Run command
RunCmd := StartReq AND Permissives AND HornDone AND DownstreamRun AND NOT Fault AND EStopOK;
RunningStatus := RunCmd AND SpeedSwitch;
```

**Notes**

- The `EStopOK` signal is a status feedback from the safety system. It does not replace the hardwired safety circuit that physically removes drive enable or contactor power.
- Some designs trip on zero speed only after a start bypass, and use a separate belt-slip comparison between drive speed and tail pulley speed. Behavior and timing vary by installation.
- Fault propagation to upstream equipment is typically implemented in the sequence logic, where each conveyor's "running OK" status feeds the permissive of the conveyor upstream of it.

#### Belt Scale Throughput Totalization

A belt scale provides weight per unit length $w$ (kg/m) and the belt speed $v$ (m/s). Instantaneous throughput is

$$\dot{m} = w \cdot v \quad \text{(kg/s)}$$

and the total mass is the time integral of $\dot{m}$. In a PLC, totalization is done by accumulating $\dot{m}\,\Delta t$ every scan with data quality checks. Certified or trade-approved weighing requires specialized integrators.

---

### Crushing and Screening

#### Primary and Secondary Crushers

Typical crusher types include jaw, gyratory, cone, and impact crushers. Control and protection functions include:

- **Feeder control:** Apron, vibrating, or belt feeders adjust feed rate to maintain crusher power draw or cavity level at a set point.
- **Crusher protection:** Monitoring of lubrication oil pressure, flow and temperature, bearing temperature, motor current, vibration, and (for cone crushers) hydraulic setting and clamping pressure.
- **Tramp relief and clearing:** Hydraulic systems release the crusher setting when uncrushable material enters, then the controller restores the setting.
- **Choke feed control:** For cone crushers, maintaining a choked cavity improves product size and reduces wear.
- **Dust suppression and collection:** Sprays or baghouses are interlocked with crusher and conveyor operation.

#### Feeder-to-Crusher Control Concept

A simple controller adjusts feeder speed to hold crusher motor power at a target. If power rises above a high limit, the feeder slows or stops, and if cavity level or power falls below a lower limit, the feeder speeds up.

**Example: Feeder Speed Controller on Crusher Power**

```pascal
FUNCTION_BLOCK FB_FeederPowerControl
VAR_INPUT
    CrusherPower_kW   : REAL;    // Measured motor power
    PowerSP_kW        : REAL;    // Target power
    PowerHigh_kW      : REAL;    // High limit: reduce feed aggressively
    PowerTrip_kW      : REAL;    // Stop feed above this
    Kp                : REAL := 0.5;     // Illustrative %speed per kW
    Ki                : REAL := 0.02;    // Illustrative %speed per kW per second
    CycleTime_s       : REAL;
    SpeedMin_Pct      : REAL := 10.0;
    SpeedMax_Pct      : REAL := 100.0;
    CrusherRunning    : BOOL;
    Auto              : BOOL;
    ManualSpeed_Pct   : REAL;
    DataValid         : BOOL;
END_VAR
VAR_OUTPUT
    FeederSpeed_Pct   : REAL;
    FeederRun         : BOOL;
    PowerHighAlarm    : BOOL;
END_VAR
VAR
    Err               : REAL;
    Integral          : REAL;
    Unlimited         : REAL;
END_VAR

PowerHighAlarm := DataValid AND (CrusherPower_kW > PowerHigh_kW);

IF NOT CrusherRunning OR NOT DataValid OR (CrusherPower_kW >= PowerTrip_kW) THEN
    FeederRun := FALSE;
    FeederSpeed_Pct := 0.0;
    Integral := ManualSpeed_Pct;      // Preload for bumpless restart
ELSIF NOT Auto THEN
    FeederRun := TRUE;
    FeederSpeed_Pct := MAX(SpeedMin_Pct, MIN(SpeedMax_Pct, ManualSpeed_Pct));
    Integral := FeederSpeed_Pct;      // Track manual for bumpless transfer
ELSE
    FeederRun := TRUE;
    Err := PowerSP_kW - CrusherPower_kW;       // Low power -> increase feed
    Unlimited := Kp * Err + Integral;

    IF Unlimited > SpeedMax_Pct THEN
        FeederSpeed_Pct := SpeedMax_Pct;
        IF Err < 0.0 THEN Integral := Integral + Ki * Err * CycleTime_s; END_IF;
    ELSIF Unlimited < SpeedMin_Pct THEN
        FeederSpeed_Pct := SpeedMin_Pct;
        IF Err > 0.0 THEN Integral := Integral + Ki * Err * CycleTime_s; END_IF;
    ELSE
        FeederSpeed_Pct := Unlimited;
        Integral := Integral + Ki * Err * CycleTime_s;
    END_IF;

    // Aggressive reduction when above the high limit
    IF PowerHighAlarm THEN
        FeederSpeed_Pct := SpeedMin_Pct;
    END_IF;
END_IF;
```

**Notes**

- In practice, the integral term tracks the output as above to give bumpless transfer between manual and automatic.
- Gains are illustrative. Crusher and feeder dynamics, bin level, and conveyor transport delay affect tuning.

#### Screening

Vibrating screens are monitored for motor current, vibration, and bearing temperature. Wet screening integrates spray water control. Screen and crusher circuits are interlocked so that the screen does not stop while the crusher is feeding it.

---

### Stockpile, Blending, and Reclaim

- **Stackers and reclaimers:** Position and travel control, boom luffing, slewing, and collision avoidance. Many are supplied with an OEM control system.
- **Ore blending:** A blending recipe defines the ratio of reclaim feeders from different stockpiles or bins to hold feed grade or hardness within limits. Controllers adjust feeder speeds, with belt scale feedback.
- **Bin and stockpile level monitoring:** Radar or ultrasonic level for bins, and 3D laser scanning for stockpile volume.

**Blending Ratio Control Concept**

Target feed rate $\dot{m}_{target}$ is split across $N$ feeders with ratio fractions $r_i$ (where $\sum r_i = 1$):

$$\dot{m}_{set,i} = r_i \cdot \dot{m}_{target}$$

Each feeder runs a ratio controller with belt scale feedback. If a feeder reaches a limit, the controller either reduces total throughput to maintain the blend or flags a blend deviation, according to the plant's priorities.

---

### Grinding and Classification

#### Mills

Semi-Autogenous (SAG), ball, rod, and High-Pressure Grinding Roll (HPGR) circuits reduce ore to the size required for liberation. Typical controlled and monitored variables:

| Variable | Purpose |
| --- | --- |
| Mill feed rate | Throughput control |
| Mill power / torque | Indicates charge level and grinding state |
| Mill weight or bearing pressure | Indirect charge level indication |
| Mill speed (VFD or fixed) | Adjusts grinding regime |
| Mill sound / acoustic signature | Charge and liner condition indication (specialized sensors) |
| Water addition | Controls pulp density |
| Mill discharge sump level and pump speed | Maintains circuit stability |
| Cyclone feed pressure and density | Classification efficiency |
| Bearing lubrication and temperature | Mechanical protection |
| Gearbox or ring-motor monitoring | Drive protection |

**Mill Protection and Interlocks**

- Lubrication system must be proven (pressure and flow) before the mill motor can start.
- Inching or barring drive permissives for maintenance and liner changes.
- Motor protection: winding and bearing temperature, vibration, cooling water flow.
- Mill motor starting uses a VFD, liquid resistance starter, or other specialized starter, and sequencing includes a controlled ramp.
- Mill charge overload protection reduces or stops feed on high power or high bearing pressure patterns.

#### Cyclone Classification

Hydrocyclone overflow size depends on feed density, pressure, and the number of cyclones in service. Control strategies:

- **Feed density control** using sump water addition.
- **Feed pressure control** by varying the cyclone feed pump speed or the number of cyclones online (with isolation valve sequencing).
- **Sump level control** with pump speed, often interacting with the density loop, so loop decoupling or APC is common.

**Example: Cyclone Pack Staging by Feed Pressure**

```pascal
FUNCTION_BLOCK FB_CycloneStaging
VAR_INPUT
    FeedPressure_kPa  : REAL;
    DataValid         : BOOL;
    PressHigh_kPa     : REAL;          // Add a cyclone above this
    PressLow_kPa      : REAL;          // Remove a cyclone below this
    ConfirmTime       : TIME := T#60s;
    CyclonesAvail     : ARRAY[1..6] OF BOOL;
    MinOnline         : INT := 2;
    MaxOnline         : INT := 6;
END_VAR
VAR_OUTPUT
    OpenValve         : ARRAY[1..6] OF BOOL;
    NumOnline         : INT;
END_VAR
VAR
    tAdd              : TON;
    tRem              : TON;
    i                 : INT;
    Count             : INT;
    Target            : INT := 3;
END_VAR

tAdd(IN := DataValid AND (FeedPressure_kPa > PressHigh_kPa), PT := ConfirmTime);
tRem(IN := DataValid AND (FeedPressure_kPa < PressLow_kPa),  PT := ConfirmTime);

// Adjust target once per confirmed event (timers reset when condition clears)
IF tAdd.Q AND (Target < MaxOnline) THEN
    Target := Target + 1;
END_IF;
IF tRem.Q AND (Target > MinOnline) THEN
    Target := Target - 1;
END_IF;

// Assign valves to available cyclones in order until the target is reached
Count := 0;
FOR i := 1 TO 6 DO
    OpenValve[i] := FALSE;
    IF CyclonesAvail[i] AND (Count < Target) THEN
        OpenValve[i] := TRUE;
        Count := Count + 1;
    END_IF;
END_FOR;
NumOnline := Count;
```

**Notes**

- Because the TON output remains TRUE while the condition holds, the block above would increment `Target` on every scan in that state. A production implementation uses edge detection (`R_TRIG`) on the timer outputs, or resets the confirm timer after each change, to produce exactly one step per event. Verify against your runtime.
- Valve sequencing should open a valve before closing another, preserving flow path and avoiding pump deadheading.
- Pressure thresholds and confirm times are illustrative and set from circuit commissioning data.

---

### Concentration: Flotation and Other Separation

#### Flotation Control

Froth flotation separates valuable minerals using reagents and air bubbles. Principal control variables:

| Variable | Typical Control |
| --- | --- |
| Cell level (pulp level) | Level controller on tailings valve (dart or pinch valve), often with cascade to valve position |
| Air flow | Flow control to blowers or valves per cell |
| Reagent dosing (collector, frother, depressant, activator) | Ratio to feed tonnage or assay, dosing pump speed |
| pH | pH control with lime or acid dosing |
| Froth depth and velocity | Measured by camera or sensors, used by APC |
| Feed density and flow | Upstream control, with feed-forward |

Flotation banks have interacting levels, so cascades and decoupling or APC (including froth image analysis) are common. PLCs and DCS controllers execute the base regulatory control while the APC layer provides level and air flow set points.

#### Reagent Dosing Ratio

Dosing rate set point $D_{set}$ is calculated per tonne of solids processed:

$$D_{set} = d \cdot \dot{m}_{solids}$$

where $d$ is the dosage in grams per tonne and $\dot{m}_{solids}$ is the dry solids feed rate in tonnes per hour. The dosing pump speed is scaled from $D_{set}$ using its calibration curve, with flow feedback from a metering pump or flowmeter.

**Example: Reagent Dosage Calculator**

```pascal
FUNCTION_BLOCK FB_ReagentDose
VAR_INPUT
    SolidsRate_tph    : REAL;     // Dry solids feed, tonnes per hour
    Dosage_gpt        : REAL;     // Target dosage, grams per tonne
    ReagentDensity    : REAL;     // kg per litre of reagent solution (as supplied/diluted)
    Concentration     : REAL := 1.0;   // Mass fraction of active reagent in solution, 0..1
    PumpMax_Lph       : REAL;     // Pump maximum flow, litres per hour
    FeedRunning       : BOOL;
    DataValid         : BOOL;
    Enable            : BOOL;
END_VAR
VAR_OUTPUT
    Flow_Lph          : REAL;     // Required flow set point
    PumpSpeed_Pct     : REAL;     // Scaled pump speed command
    AtMaxLimit        : BOOL;
END_VAR
VAR
    ActiveKgPerHr     : REAL;
    DenomKgPerL       : REAL;
END_VAR

AtMaxLimit := FALSE;

IF Enable AND DataValid AND FeedRunning
   AND (ReagentDensity > 0.0) AND (Concentration > 0.0) AND (PumpMax_Lph > 0.0) THEN

    // g/t * t/h = g/h ; divide by 1000 for kg/h of active reagent
    ActiveKgPerHr := Dosage_gpt * SolidsRate_tph / 1000.0;

    // Active kg per litre of solution
    DenomKgPerL := ReagentDensity * Concentration;

    Flow_Lph := ActiveKgPerHr / DenomKgPerL;

    PumpSpeed_Pct := Flow_Lph / PumpMax_Lph * 100.0;
    IF PumpSpeed_Pct > 100.0 THEN
        PumpSpeed_Pct := 100.0;
        AtMaxLimit := TRUE;
    END_IF;
ELSE
    Flow_Lph := 0.0;
    PumpSpeed_Pct := 0.0;
END_IF;
```

**Notes**

- A linear pump speed-to-flow relationship is assumed. Real dosing pumps use a calibration table or flow feedback.
- Reagent dosing stops when feed stops, and many sites also inhibit dosing during a low-level or tank-empty condition.
- Reagent handling involves hazardous chemicals, so tank level, bunding, ventilation, and spill detection are part of the design.

#### Gravity, Magnetic, and Other Separations

- **Gravity (jigs, spirals, shaking tables, dense media):** Dense media separation control maintains medium density through water or magnetite addition, with density and level instruments.
- **Magnetic separators:** Magnet field strength (for electromagnets), belt speed, and wash water control.
- **Sorting (ore sorters):** Sensor-based sorters have OEM controllers and communicate reject and accept statistics to the plant control system.

---

### Thickening, Filtration, and Dewatering

#### Thickeners

Thickeners increase solids concentration by settling. Typical control:

- **Flocculant dosing** ratio to feed solids, with feed-forward on feed rate and density.
- **Underflow density control** by underflow pump speed, with bed level or bed pressure cascading.
- **Rake torque protection:** High torque triggers rake lift or feed reduction. Very high torque triggers a trip. Rake lift may be a mechanical or hydraulic function with its own limit switches.
- **Interface and bed level measurement:** Ultrasonic or pressure sensing.

**Rake Torque Protection Pattern**

| Torque Level | Typical Response |
| --- | --- |
| Normal | Operate |
| High (alarm) | Alert operator, reduce flocculant or increase underflow within limits |
| High-high | Raise rake (if equipped), reduce or stop feed |
| Trip | Stop drive and require investigation |

Thresholds are specified by the thickener manufacturer as percentages of design torque.

#### Filter Presses and Belt Filters

Filter presses run batch sequences: close, feed, squeeze, blow, wash, open, discharge cake, and repeat. A PLC state machine sequences hydraulic closure, feed pump, membrane squeeze, air blow, and cake discharge. Interlocks protect against opening under pressure.

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> CLOSING : Start cycle, plates ready
    CLOSING --> FEEDING : Press closed and locked
    FEEDING --> SQUEEZE : Feed pressure or volume target reached
    SQUEEZE --> AIR_BLOW : Squeeze complete
    AIR_BLOW --> OPENING : Blow time complete, pressure vented
    OPENING --> DISCHARGE : Press open
    DISCHARGE --> IDLE : Cake discharged, cycle complete
    CLOSING --> FAULT : Timeout or position fault
    FEEDING --> FAULT : Overpressure or timeout
    SQUEEZE --> FAULT : Overpressure
    OPENING --> FAULT : Pressure not vented
    FAULT --> IDLE : Reset after conditions clear
```

Safety considerations include light curtains or guards around plate shifting areas, hydraulic pressure limits, and pressure-relief verification before opening.

---

### Hydrometallurgy and Chemical Circuits

#### Leaching and Tank Circuits

Leach tanks (for example, gold cyanidation, copper heap or tank leaching, pressure oxidation) require:

- Tank level and flow control with cascading overflow.
- pH, redox potential, dissolved oxygen, and temperature control.
- Reagent dosing (lime, cyanide, acid, oxygen) with safety interlocks.
- Hazardous gas detection, such as hydrogen cyanide (HCN) in cyanide circuits, and H₂S or SO₂ in other circuits.
- Agitator monitoring (motor current and vibration), and sequences for restart after a stop (a settled slurry load can overload the agitator on restart).

#### Solvent Extraction and Electrowinning

- **Solvent extraction (SX):** Mixer-settler level, phase continuity, and flow ratio control, with fire protection and hazardous area considerations for organic solvents.
- **Electrowinning (EW):** Rectifier current control, cell voltage monitoring, electrolyte temperature, and flow. Cathode harvesting uses overhead cranes with sequencing and interlocks.

**Faraday's law for electrowinning mass deposition:**

$$m = \frac{I \, t \, M}{z \, F} \, \eta_I$$

where $m$ is deposited mass, $I$ is current, $t$ is time, $M$ is molar mass, $z$ is electrons transferred per ion, $F$ is Faraday's constant (about 96485 C/mol), and $\eta_I$ is current efficiency. The plant computes expected production from rectifier current for performance monitoring.

#### Safety in Chemical Circuits

- Acid, caustic, cyanide, and organic solvent storage require bunding, ventilation, and leak detection.
- Hazardous area classification applies to flammable solvents and some process gases.
- Safety instrumented functions (for example, trips on high tank level, high temperature, or loss of cooling) follow IEC 61511 where the risk assessment demands.

---

### Underground Mine Systems

#### Ventilation on Demand (VoD)

Ventilation is a major energy consumer in underground mines. VoD systems adjust airflow based on actual needs, using personnel and vehicle location (tag tracking), gas sensors, and temperature, rather than running fans at full capacity continuously.

**Typical elements**

- Main fans with VFDs, and auxiliary fans for development headings.
- Automated regulators and doors.
- Airflow, differential pressure, and gas sensors (CO, CO₂, NO₂, methane where applicable, diesel particulate monitors).
- Underground tracking (RFID or wireless) to detect occupancy and vehicles.
- Emergency modes that drive fans and regulators to predefined configurations (for example, fire mode that reverses or isolates airflow).

**Airflow Demand Calculation (Concept)**

For a zone with diesel equipment, the required airflow $Q_{req}$ can be computed from the sum of equipment ventilation rates:

$$Q_{req} = \sum_{j} q_j \cdot n_j$$

where $q_j$ is the regulatory or manufacturer ventilation rate per unit of equipment type $j$ (for example, cubic meters per second per kilowatt of engine power) and $n_j$ is the quantity or power of that equipment in the zone. Actual requirements are defined by the applicable regulator and the mine's ventilation plan.

**Example: Zone Fan Speed from Demand**

```pascal
FUNCTION_BLOCK FB_VoDZone
VAR_INPUT
    Q_Required_m3s   : REAL;     // Calculated demand for the zone
    Q_Measured_m3s   : REAL;     // Measured airflow
    Q_Min_m3s        : REAL;     // Minimum airflow (regulatory or design)
    Q_MaxFan_m3s     : REAL;     // Maximum achievable
    GasAlarm         : BOOL;     // Gas level alarm in zone
    EmergencyMode    : BOOL;     // Override: full ventilation or special mode
    Kp               : REAL := 5.0;     // Illustrative % speed per m3/s
    Ki               : REAL := 0.2;     // Illustrative % speed per m3/s per second
    CycleTime_s      : REAL;
    DataValid        : BOOL;
END_VAR
VAR_OUTPUT
    FanSpeed_Pct     : REAL;
    Q_Target_m3s     : REAL;
END_VAR
VAR
    Err              : REAL;
    Integral         : REAL;
    Unlimited        : REAL;
END_VAR

// Target is at least the minimum; raise to full on gas alarm or loss of data (fail-safe)
Q_Target_m3s := MAX(Q_Required_m3s, Q_Min_m3s);
IF GasAlarm OR NOT DataValid THEN
    Q_Target_m3s := Q_MaxFan_m3s;
END_IF;
Q_Target_m3s := MIN(Q_Target_m3s, Q_MaxFan_m3s);

IF EmergencyMode THEN
    FanSpeed_Pct := 100.0;
    Integral := 100.0;
ELSIF NOT DataValid THEN
    FanSpeed_Pct := 100.0;           // Fail-safe: no reduction when airflow data is bad
    Integral := 100.0;
ELSE
    Err := Q_Target_m3s - Q_Measured_m3s;
    Unlimited := Kp * Err + Integral;
    IF Unlimited > 100.0 THEN
        FanSpeed_Pct := 100.0;
        IF Err < 0.0 THEN Integral := Integral + Ki * Err * CycleTime_s; END_IF;
    ELSIF Unlimited < 20.0 THEN      // Illustrative minimum speed
        FanSpeed_Pct := 20.0;
        IF Err > 0.0 THEN Integral := Integral + Ki * Err * CycleTime_s; END_IF;
    ELSE
        FanSpeed_Pct := Unlimited;
        Integral := Integral + Ki * Err * CycleTime_s;
    END_IF;
END_IF;
```

**Notes**

- Ventilation is a safety-critical system. Regulators set minimum airflows, and VoD design requires regulator approval and robust fail-safe behavior (for example, return to full ventilation on communications loss, sensor fault, or fan trip).
- Main fan control and emergency ventilation changes are normally implemented in highly reliable systems with redundancy and hardwired backup.

#### Mine Hoisting

Shaft hoists (drum and friction/Koepe) are among the most safety-critical systems in a mine. They are normally supplied as an integrated system with a dedicated hoist controller and an independent safety system (overspeed, overwind, brake, and position supervision). Plant PLCs interface for loading and unloading sequencing, shaft signaling, skip or cage position permissives, and data.

Key concepts:

- **Dual-channel safety circuits:** Overwind, overspeed, and slack rope protection act on the brakes independently of the speed controller.
- **Position supervision:** Redundant encoders with cross-checks.
- **Shaft signaling:** Interlocks between conveyance position, loading stations, and signals.
- **Brake systems:** Fail-safe (spring applied, hydraulically or pneumatically released).
- **Regulatory certification:** National regulations often mandate approvals and periodic testing.

Modifications to hoist control and safety logic require formal change management and regulator-aligned verification.

#### Dewatering

Underground mines continuously pump groundwater from sumps through staged pumping stations to the surface.

- **Sump level control:** Lead/lag/standby pump selection with run-time equalization and level thresholds.
- **High-level protection:** Alarm and start of additional pumps. Extreme high level may trigger notifications and emergency actions.
- **Pump protection:** Motor temperature, vibration, dry-run, and discharge pressure monitoring.
- **Valve sequencing:** Check and isolation valves to prevent water hammer, with slow-closing or controlled valve sequencing.
- **Power management:** Avoid starting multiple large pumps simultaneously, and shift pumping to off-peak periods where storage allows and safety permits.

**Example: Sump Pump Lead/Lag Staging by Level**

```pascal
FUNCTION_BLOCK FB_SumpStaging
VAR_INPUT
    Level_m          : REAL;
    LevelValid       : BOOL;
    StartLead_m      : REAL;     // Start lead pump
    StartLag_m       : REAL;     // Start second pump
    StartStandby_m   : REAL;     // Start third pump (high level)
    StopAll_m        : REAL;     // Stop pumps below this level
    PumpAvail        : ARRAY[1..3] OF BOOL;
    PumpRunHrs       : ARRAY[1..3] OF REAL;
    MinStartInterval : TIME := T#120s;
END_VAR
VAR_OUTPUT
    RunCmd           : ARRAY[1..3] OF BOOL;
    HighLevelAlarm   : BOOL;
END_VAR
VAR
    i                : INT;
    NumRequired      : INT;
    NumAssigned      : INT;
    LeadIdx          : INT;
    StepTimer        : TON;
    NumRunning       : INT;
    Order            : ARRAY[1..3] OF INT;
    Used             : ARRAY[1..3] OF BOOL;
    Pick             : INT;
    MinHrs           : REAL;
    k                : INT;
END_VAR

HighLevelAlarm := LevelValid AND (Level_m >= StartStandby_m);

// Required pump count by level; with bad level data, run all available pumps (fail-safe)
IF NOT LevelValid THEN
    NumRequired := 3;
ELSIF Level_m >= StartStandby_m THEN
    NumRequired := 3;
ELSIF Level_m >= StartLag_m THEN
    NumRequired := MAX(NumRequired, 2);
ELSIF Level_m >= StartLead_m THEN
    NumRequired := MAX(NumRequired, 1);
ELSIF Level_m <= StopAll_m THEN
    NumRequired := 0;
END_IF;

// Build a preference order: available pumps sorted by lowest run hours
FOR i := 1 TO 3 DO Used[i] := FALSE; Order[i] := 0; END_FOR;
FOR k := 1 TO 3 DO
    Pick := 0;
    MinHrs := 1.0E30;
    FOR i := 1 TO 3 DO
        IF PumpAvail[i] AND NOT Used[i] AND (PumpRunHrs[i] < MinHrs) THEN
            MinHrs := PumpRunHrs[i];
            Pick := i;
        END_IF;
    END_FOR;
    IF Pick > 0 THEN
        Order[k] := Pick;
        Used[Pick] := TRUE;
    END_IF;
END_FOR;

// Assign run commands to the first NumRequired preferred pumps
FOR i := 1 TO 3 DO RunCmd[i] := FALSE; END_FOR;
NumAssigned := 0;
FOR k := 1 TO 3 DO
    IF (Order[k] > 0) AND (NumAssigned < NumRequired) THEN
        RunCmd[Order[k]] := TRUE;
        NumAssigned := NumAssigned + 1;
    END_IF;
END_FOR;
```

**Notes**

- `NumRequired` is a retained variable that holds its value between scans so the hysteresis between the start levels and the stop level works as intended. Declare it as retentive (or initialize it explicitly) in the target runtime.
- The `MinStartInterval` and `StepTimer` items are declared to show where a start-stagger delay would be added, since simultaneous starts increase inrush and power peaks. A complete implementation applies the interval to each additional pump start.
- Redundant level sensors and independent high-level switches are common for critical sumps, since sump flooding is a major hazard.

#### Gas Monitoring and Environmental Safety

- Fixed gas detectors (CO, methane, NO₂, O₂) and atmospheric monitoring systems connect to a dedicated monitoring system or safety PLC.
- Alarm levels trigger notifications, ventilation changes, and power isolation to defined zones as specified by regulation.
- Intrinsically safe field wiring and certified equipment apply in classified areas.
- Refuge chambers have air supply, gas scrubbing, and communication systems monitored by PLCs.

#### Underground Communications and Tracking

Leaky feeder radio, wireless mesh (Wi-Fi), private LTE, fiber backbones, and RFID or UWB tracking systems support voice, data, and tracking. Network design emphasizes redundancy, because tunnels are vulnerable to damage and rockfall. Emergency communications and "through-the-earth" systems provide fallback.

---

### Mobile Equipment, Fleet Management, and Autonomy

- **Fleet Management Systems (FMS):** Dispatching, tracking, and production reporting for haul trucks, loaders, and drills.
- **Autonomous haulage and drilling:** OEM and third-party systems control vehicles. Plant control integrates at defined interfaces (for example, crusher dump permissives, gates, and exclusion zone interlocks).
- **Machine interface examples:** A crusher dump pocket controller sends a "ready to receive" signal to the haulage system, and the autonomous trucks proceed only when the signal is active.
- **Exclusion zones and geofencing:** Access gates, area lockouts, and personnel detection integrate with autonomous operation. These safety functions have strict verification requirements.
- **Charging and refueling infrastructure:** Battery-electric equipment introduces charging infrastructure control and load management, and electrification affects mine power system design.

**Key Points**

- Autonomy safety cases are defined by the system supplier, the mine operator, and regulators. Interfaces between plant PLCs and autonomous systems must be formally specified and tested, including fail-safe behavior on communications loss.

---

### Tailings and Water Management

#### Tailings Facilities

Tailings storage facilities (TSFs) store processed waste. Failure consequences are severe, so monitoring and governance are strictly managed.

- **Instrumentation:** Piezometers (pore pressure), inclinometers, survey prisms, radar deformation monitoring, seepage flow, and pond level.
- **Alarm triggers:** Defined thresholds (alert, alarm, action) linked to emergency response plans.
- **Pumping and pipeline control:** Tailings pipelines require valve sequencing, flushing, leak detection, and surge protection. Pump stations include interlocks on pressure, flow, and valve positions.
- **Spigot and discharge management:** Controlled deposition to maintain beach profile and pond location.
- **Water reclaim:** Return water pumping and pond level control.

#### Water Balance

A site water balance tracks inflows, outflows, and storage:

$$\frac{dV}{dt} = Q_{in} - Q_{out} + Q_{rain} - Q_{evap} - Q_{seep}$$

where $V$ is stored volume, and the terms are inflow, outflow, rainfall, evaporation, and seepage. Automated monitoring supports compliance reporting and discharge management.

**Tailings Pipeline Leak Check (Concept)**

Compare inlet and outlet flow with a persistence timer. Slurry density and transients (pump starts, valve movements) complicate detection, so the check is suppressed during known transients and uses filtered values. [Inference: Thresholds and persistence times must be derived from site data.]

---

### Power Distribution, Energy, and Utilities

- **Motor Control Centers (MCCs):** Intelligent motor protection relays, soft starters, and VFDs communicating over industrial Ethernet provide diagnostics and status.
- **Large motors:** Mills, crushers, and conveyors use medium-voltage drives or starters. Starting sequences consider network voltage dip limits.
- **Load management and demand control:** Avoid simultaneous starts of large loads and shed or defer non-critical loads during peak demand.
- **Power monitoring:** Power meters and protection relays supply energy, power quality, and event data to SCADA.
- **Compressed air and water systems:** Lead/lag compressor control, pressure bands, and leakage monitoring.
- **Energy efficiency:** VFDs on pumps and fans, optimized mill operation, and VoD reduce energy intensity.

**Starting Inrush Considerations**

The voltage dip at the bus during a motor start depends on the source impedance and the motor starting current. For an approximate screening calculation with a source short-circuit capacity $S_{sc}$ and a motor starting apparent power $S_{start}$:

$$\Delta V \approx \frac{S_{start}}{S_{sc} + S_{start}}$$

Detailed motor starting studies are required for large drives. PLC sequencing staggers starts to limit simultaneous dips.

---

### Alarm Management and Operator Interface

Following ISA-18.2, ISA-101, and EEMUA 191 practices:

- Rationalize alarms. Each alarm requires an operator action and has a documented response.
- Use state-based suppression (for example, suppress low-flow alarms when a pump is stopped, or conveyor belt alarms when the line is not running).
- Prevent alarm floods during line trips by suppressing consequential alarms. Operators need to see the first-out cause of a conveyor line trip.
- Provide **first-out indication** for shutdown sequences, so the initiating cause is distinguishable from consequential trips.
- Use consistent color and symbol conventions, and show equipment state with clear indication of local control, maintenance, bypass, and simulation modes.
- Track alarm KPIs: alarms per operator per hour, standing alarms, and top bad actors.

**Interlock Bypass Management**

Bypasses (for commissioning, maintenance, or sensor failure) need authorization, time limits, visible indication, and logging. Safety-related interlocks are never bypassed through software without a controlled procedure, and many are not software-bypassable at all.

---

### PLC Programming Patterns

#### Standard Motor Function Block

Mining plants contain hundreds or thousands of motors, so a standardized, tested motor block is a core asset.

**Example: Standard Motor Block with Local/Remote and Start Interlock Reporting**

```pascal
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    AutoStartReq    : BOOL;      // Request from sequence
    ManStartCmd     : BOOL;      // Operator manual start (HMI)
    ManStopCmd      : BOOL;      // Operator manual stop (HMI)
    AutoMode        : BOOL;      // TRUE = Auto, FALSE = Manual
    LocalSelected   : BOOL;      // Local selector at motor
    Permissives     : BOOL;      // All start permissives satisfied
    SafetyOK        : BOOL;      // Safety system status (e.g., E-stop healthy)
    ProtTrip        : BOOL;      // Protection trip: overload, VFD fault, etc.
    RunFeedback     : BOOL;      // Contactor/VFD running feedback
    StartTimeOut    : TIME := T#10s;
    ResetCmd        : BOOL;
END_VAR
VAR_OUTPUT
    RunCmd          : BOOL;
    Running         : BOOL;
    Fault           : BOOL;
    FaultCode       : INT;       // 0=None, 1=Safety, 2=Protection trip, 3=No feedback, 4=Unexpected stop
    BlockedByInterlock : BOOL;   // Start requested but blocked
END_VAR
VAR
    tFb             : TON;
    StartRequest    : BOOL;
    RunLatch        : BOOL;
END_VAR

// Select start request by mode (remote only; local operation is handled by the local station)
IF LocalSelected THEN
    StartRequest := FALSE;
ELSIF AutoMode THEN
    StartRequest := AutoStartReq;
ELSE
    // Manual: start latches until stop
    IF ManStartCmd THEN RunLatch := TRUE; END_IF;
    IF ManStopCmd  THEN RunLatch := FALSE; END_IF;
    StartRequest := RunLatch;
END_IF;
IF AutoMode THEN RunLatch := FALSE; END_IF;

// Fault detection
IF NOT SafetyOK THEN
    Fault := TRUE; FaultCode := 1;
ELSIF ProtTrip THEN
    Fault := TRUE; FaultCode := 2;
END_IF;

tFb(IN := RunCmd AND NOT RunFeedback, PT := StartTimeOut);
IF tFb.Q THEN
    Fault := TRUE; FaultCode := 3;
END_IF;

// Feedback lost while commanded to run (after having run)
IF Running AND NOT RunFeedback AND RunCmd THEN
    Fault := TRUE; FaultCode := 4;
END_IF;

// Reset
IF ResetCmd AND SafetyOK AND NOT ProtTrip AND NOT StartRequest THEN
    Fault := FALSE; FaultCode := 0;
    RunLatch := FALSE;
END_IF;

BlockedByInterlock := StartRequest AND NOT Permissives;

// Output
RunCmd  := StartRequest AND Permissives AND SafetyOK AND NOT Fault AND NOT LocalSelected;
Running := RunCmd AND RunFeedback;
```

**Notes**

- Motor control outputs in mining typically pass through hardwired safety and protection circuits (E-stop, pull cord, overload, local isolator) in addition to this block.
- Start request removal on fault and the requirement to remove the start request before reset prevent automatic restart after a fault clears, which is a common safety requirement (no unexpected restart).
- Local/remote handling, maintenance isolation status, and interlock bypass flags are standard in production libraries.

#### Other Useful Patterns

- **Derived User-Defined Types (UDTs):** Standard structures for motors, valves, analog inputs (with value, quality, alarm limits, deadband, simulation), and PID loops.
- **First-out logic:** Capture the first trip in a group and lock out later consequential trips for display.
- **Quality propagation:** Carry signal quality through calculations (for example, belt scale or density gauge faults), and define fail-safe or hold-last-value behavior.
- **Instrument validation:** Range checks, rate-of-change checks, and cross-checks (for example, flow versus pump speed) for density gauges, level instruments, and belt scales.
- **Sequence frameworks:** State machine templates with step timeouts, abort handling, and operator step-through for commissioning.
- **Auto-restart after power failure:** Controlled staggered restart sequencing after a power dip or outage, with permissives to prevent unsafe restarts (for example, mills with settled charge, thickeners with high bed density, agitators).

---

### Communications and Data Integration

| Protocol / Network | Typical Use |
| --- | --- |
| EtherNet/IP, PROFINET | PLC-to-I/O, VFD, and smart starter networks |
| Modbus TCP/RTU | Instruments, power meters, simple devices |
| PROFIBUS, DeviceNet (legacy) | Older plants and field devices |
| OPC UA | SCADA, historian, APC, and enterprise integration |
| IEC 61850 | Power distribution and substation equipment |
| HART, FOUNDATION Fieldbus, PROFIBUS PA, IO-Link | Smart instruments |
| MQTT (with Sparkplug B) | IIoT telemetry, cloud and edge integration |
| Wi-Fi, LTE/5G private networks, leaky feeder | Mobile equipment and underground communications |
| Fiber ring backbone | Plant and underground backbone with redundancy |
| Satellite and microwave | Remote sites |

**Communication Design Practices**

- **Redundant fiber rings** (for example, using RSTP or PRP/HSR where appropriate) between process areas and the control room.
- **Network segmentation** by area and function (control, safety, mobile, video, corporate).
- **Time synchronization** (NTP or PTP) for event correlation and sequence-of-events analysis.
- **Data historian integration:** Tag naming conventions, compression and deadband settings, and data quality retention.
- **Wireless in mining:** Coverage, mobility, and latency requirements for mobile equipment. Safety-critical functions should not depend solely on wireless links unless designed and validated for that purpose.

---

### Cybersecurity

Mining operators are targets for ransomware and operational disruption, and remote sites often rely on vendor remote access.

**Controls Aligned with IEC 62443 and NIST SP 800-82**

- **Segmentation:** Industrial DMZ between corporate IT and OT, with firewalls and allow-listed flows. Separate networks for safety systems and autonomous equipment.
- **Access control:** Role-based access, unique accounts, multi-factor authentication for remote access, and jump hosts with session recording.
- **Remote and vendor access:** Time-limited, approved, monitored sessions. OEM remote monitoring of crushers, mills, or hoists is controlled and logged.
- **PLC hardening:** Keyswitch in RUN during operation, disable unused ports and services, change defaults, and use controller access protection.
- **Change management:** Version control for PLC and SCADA projects, baseline comparison, and logged downloads.
- **Patching:** Test and schedule within maintenance windows, with compensating controls for systems that cannot be patched.
- **Monitoring:** Passive OT network monitoring and centralized log collection.
- **Backup and recovery:** Offline backups of PLC programs, drive parameters, SCADA, and historian configurations, with tested restoration procedures.
- **Physical security:** Locked panels and rooms, and control of removable media.

Compliance obligations vary by jurisdiction and operator. Verify with the compliance organization.

---

### Safety Systems and Functional Safety

#### Machine Safety Functions

| Function | Typical Implementation |
| --- | --- |
| Emergency stop | Hardwired safety relay or safety PLC acting on contactors or drive safe torque off (STO) |
| Pull cord | Dual-channel switches along conveyors, latching, local reset |
| Guard interlocks | Safety interlock switches and safety relays on screens, crushers, feeders |
| Lockout isolators | Lockable isolators with auxiliary contacts for status |
| Light curtains and area scanners | Filter press, loading areas, robotic sampling |
| Safe torque off (STO), safe limited speed | Drive-integrated safety functions |
| Zero-energy verification | Verification of stored energy dissipation before access (hydraulic, pneumatic, gravity) |

Performance Level (ISO 13849-1) or SIL (IEC 62061, IEC 61508) is determined from risk assessment. Use certified safety components and follow the manufacturer's safety manuals.

**Notes**

- Keep safety logic in a dedicated safety PLC or hardwired circuit, separate from standard control, with a limited and verified interface.
- Restart after an emergency stop must be a deliberate reset action, and resetting the safety circuit alone must not start equipment.

#### Process Safety

- Overpressure, overtemperature, and overflow protection on process vessels and tanks.
- Gas detection and ventilation in chemical circuits.
- Fire detection and suppression for conveyors, crushers, transformer rooms, and underground workings.
- Dam and tailings safety monitoring with defined trigger action response plans.

---

### Reliability, Maintenance, and Condition Monitoring

- **Condition monitoring:** Vibration, temperature, oil analysis, motor current signature analysis, and thermography on crushers, mills, gearboxes, conveyors, and pumps.
- **Predictive maintenance analytics:** Trend deviations from baseline, and combine with operating context (load, speed) to reduce false alarms.
- **Wear tracking:** Liner wear in mills and crushers, belt wear, and pump impeller wear tracked against throughput and hours.
- **Running hours and starts counters:** For maintenance scheduling and motor start limits.
- **Redundancy:** Redundant CPUs, power supplies, and networks for critical areas (for example, main ventilation fans, hoists, key pumping stations). Evaluate cost versus downtime consequence.
- **Spare parts and standardization:** Standard panels, I/O libraries, and controller families reduce downtime.
- **Power quality and UPS:** UPS and battery systems for control and critical safety systems, with defined shutdown and restart behavior on extended outages.

---

### Lifecycle, Testing, and Documentation

#### Lifecycle Phases

1. **Study and design basis:** Process flow diagrams, mass balances, equipment lists, and control philosophy.
2. **Detailed design:** P&IDs, I/O lists, motor lists, interlock narratives, cause-and-effect matrices, network design, and hazardous area drawings.
3. **Software development:** Standard libraries, naming conventions, code reviews, and simulation or emulation.
4. **Factory Acceptance Test (FAT):** Logic, HMI, alarms, and sequences tested against simulated I/O.
5. **Site Acceptance Test (SAT) and commissioning:** Loop checks, motor rotation and run tests (uncoupled where required), interlock and safety circuit tests, sequence tests with water and then ore.
6. **Ramp-up:** Controlled increases in throughput, tuning of control loops, and adjustment of alarm limits.
7. **Operation and maintenance:** Calibration, proof testing of safety functions, and backups.
8. **Management of Change (MOC):** Formal review, approval, testing, and documentation for any logic, set point, or hardware change.

#### Commissioning Practices

- Perform loop checks for each instrument and verify scaling, units, alarms, and failure behavior.
- Test each interlock, trip, and permissive individually, including bad-data and communications-loss conditions.
- Test emergency stop and pull cord circuits end to end, including the reset requirement.
- Run conveyors empty, then with load, and verify zero-speed, misalignment, and takeup responses.
- Verify power-failure and auto-restart behavior with the process in realistic conditions.

#### Documentation Set

- Process description and control philosophy
- P&IDs, single-line diagrams, and loop diagrams
- Interlock and cause-and-effect matrices
- Motor list and I/O list
- Alarm philosophy and rationalization records
- Safety requirement specifications and verification records
- Network and communications architecture
- Cybersecurity architecture and asset inventory
- Test procedures, results, and as-built records
- Software version and backup records

---

### Common Pitfalls and Best Practices

| Pitfall | Better Practice |
| --- | --- |
| Starting conveyors from the feed end first | Start from the discharge end and stop upstream first |
| Soft-wiring emergency stops and pull cords through standard I/O only | Use hardwired safety circuits or certified safety PLCs |
| Automatic restart after a fault or safety reset | Require deliberate operator restart with start request removal before reset |
| Alarm floods when a line trips | Use first-out logic and consequential alarm suppression |
| Tuning PID loops without considering transport delay | Account for conveyor and pipeline delay, and use feed-forward where valuable |
| Trusting a single density gauge or level sensor for critical control | Validate, cross-check, and define fail-safe behavior |
| APC writing set points without limits | Enforce range and rate limits, and fall back to regulatory control on loss of APC |
| Neglecting dust and moisture in cabinet design | Select proper IP rating, filtering, and thermal management |
| Starting multiple large motors simultaneously | Stagger starts and verify voltage dip limits |
| No behavior defined for communications loss to remote areas | Define and test local fail-safe behavior |
| Ventilation changes without regulatory review | Use approved designs with fail-safe return to full ventilation |
| Unmanaged software changes at remote or underground sites | Strict MOC, version control, and logged downloads |
| Poor handling of settled slurry on restart | Include restart permissives and ramped sequences for mills, agitators, and thickeners |
| Ignoring sensor wear and drift in abrasive environments | Schedule calibration, and apply drift and plausibility checks |

**Conclusion**

PLCs in mining and minerals processing provide the sequential logic, material handling control, protection interlocks, and data integration that keep ore moving from the pit or shaft to the product stockpile and tailings facility. Success depends on standardized, well-tested logic libraries, strict separation of safety functions from normal control, rugged and maintainable hardware, fail-safe handling of instrument and communications failures, and disciplined commissioning and change management. Underground environments add hazardous area, ventilation, hoisting, and communications constraints governed by strict, jurisdiction-specific regulation. All thresholds, gains, timings, and structures above are illustrative, and real projects must be derived from site-specific risk assessments, equipment manufacturer documentation, applicable mining regulations, and standards.

**Next Steps**

- Study conveyor system safety design (ISO 5048 and ISO 14890 concepts) and develop reusable conveyor and motor function block libraries.
- Practice implementing first-out logic, state-based alarm suppression, and standardized sequence templates.
- Explore advanced process control concepts for SAG mill and flotation circuits, including inferential measurements and MPC.
- Review machine safety design with ISO 13849-1 and IEC 62061, including safety PLC programming.
- Examine ventilation on demand design, gas monitoring, and regulator requirements for underground operations.
- Investigate tailings facility monitoring, GISTM requirements, and integration of instrumentation with SCADA.

**Related Topics**

- Machine Safety and Safety PLCs
- Conveyor Systems and Material Handling Control
- Motor Control Centers, VFDs, and Soft Starters
- Advanced Process Control and Optimization
- SCADA, DCS, and Historian Design
- Hazardous Area Classification and Intrinsically Safe Equipment
- Industrial Wireless and Private LTE Networks
- Condition Monitoring and Predictive Maintenance
- Alarm Management (ISA-18.2) and HMI Design (ISA-101)
- Industrial Cybersecurity (IEC 62443)
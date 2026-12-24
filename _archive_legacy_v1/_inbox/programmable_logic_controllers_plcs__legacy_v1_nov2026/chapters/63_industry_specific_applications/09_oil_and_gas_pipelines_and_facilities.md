## Oil and Gas Pipelines and Facilities


### Scope and Purpose

Oil and gas operations span the upstream sector (wells, gathering, separation), the midstream sector (compression, pipelines, storage, terminals), and the downstream sector (refining, gas processing, LNG, distribution). A Programmable Logic Controller (PLC) is a ruggedized, deterministic industrial computer that cyclically scans inputs, executes logic, and updates outputs. In this industry, PLCs control and protect equipment ranging from a single remote wellhead to a multi-train compressor station.

This reference covers:

- Facility types and their control requirements
- Control architecture (PLC, RTU, DCS, SCADA, SIS)
- Hazardous-area and regulatory constraints
- Application-specific control strategies
- Reusable IEC 61131-3 code patterns
- Communications, cybersecurity, and lifecycle practices

**Key Points**

- Oil and gas control systems are safety-critical, geographically distributed, and often unattended.
- Basic process control and safety functions are normally implemented on separate, independent layers.
- Remote sites must be designed for communications loss and autonomous safe behavior.
- Regulatory compliance (pipeline safety, custody transfer measurement, alarm management, cybersecurity) shapes PLC design as much as process requirements do.

---

### Facility Types and Typical Control Hardware

| Facility | Typical Function | Typical Controller | Key Control Concerns |
| --- | --- | --- | --- |
| Wellhead / wellpad | Production control, shutdown valves, artificial lift | Low-power PLC or RTU | Low power, ESD, remote comms, plunger lift cycles |
| Gathering / separation facility | Phase separation, treating, local storage | PLC (compact or modular) | Level/pressure control, shutdown logic, hazardous area |
| Gas compressor station | Pressurize gas for transport | Unit control panel (PLC) plus station PLC | Anti-surge, start/stop sequencing, vibration, fire and gas (F&G) |
| Pump station (liquids) | Move crude or products | PLC (redundant for critical lines) | Pressure control, surge relief, valve lineup |
| Meter station / LACT | Custody transfer measurement | Flow computer plus PLC | Measurement accuracy, audit trail, proving |
| Tank farm / terminal | Storage and transfer | PLC plus SCADA | Overfill protection, valve lineups, loading rack control |
| Pipeline mainline block valve (MLBV) | Isolate pipeline segments | RTU or PLC | Rate-of-pressure-drop closure, comms loss |
| Pig launcher/receiver | Cleaning and inspection tool launch/receipt | PLC | Interlocked door and valve sequence |
| Processing plant / refinery unit | Gas processing, distillation, treating | DCS primary; PLC for packages | Package unit integration, SIS interface |

**Controller roles**

- **PLC:** Discrete and sequential logic, packaged equipment, and facility control.
- **RTU (Remote Terminal Unit):** Low-power, communications-oriented controller with time-stamped event buffering, often using DNP3 or Modbus, for remote sites. Modern PLCs and RTUs overlap substantially.
- **DCS (Distributed Control System):** Large continuous-process plants such as refineries and gas plants. PLCs usually serve as package controllers beneath or alongside the DCS.
- **Flow computer:** Certified or audit-capable device for hydrocarbon flow calculation, kept separate from general-purpose PLCs for custody transfer.
- **SIS logic solver:** Safety-rated PLC (certified to IEC 61508) running safety instrumented functions.

---

### System Architecture

(svg_diagram) in the title below marks the raw SVG illustration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 330" width="960" height="330" font-family="sans-serif" font-size="12">
<title>Oil and Gas Value Chain Control Points (svg_diagram)</title>
<text x="480" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Oil and Gas Value Chain Control Points (svg_diagram)</text>
<rect x="20" y="130" width="110" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="75" y="158" text-anchor="middle" fill="currentColor">Wellhead</text>
<text x="75" y="176" text-anchor="middle" fill="currentColor">SSV / Choke</text>
<text x="75" y="192" text-anchor="middle" fill="currentColor">RTU / PLC</text>
<rect x="170" y="130" width="120" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="230" y="158" text-anchor="middle" fill="currentColor">Separation</text>
<text x="230" y="176" text-anchor="middle" fill="currentColor">Level / Pressure</text>
<text x="230" y="192" text-anchor="middle" fill="currentColor">PLC + ESD</text>
<rect x="330" y="130" width="120" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="390" y="158" text-anchor="middle" fill="currentColor">Compressor Stn</text>
<text x="390" y="176" text-anchor="middle" fill="currentColor">Anti-surge / F&amp;G</text>
<text x="390" y="192" text-anchor="middle" fill="currentColor">UCP + Station PLC</text>
<rect x="490" y="130" width="110" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="545" y="158" text-anchor="middle" fill="currentColor">Meter Station</text>
<text x="545" y="176" text-anchor="middle" fill="currentColor">Flow Computer</text>
<text x="545" y="192" text-anchor="middle" fill="currentColor">Custody Transfer</text>
<rect x="640" y="130" width="120" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="700" y="158" text-anchor="middle" fill="currentColor">Mainline Valve</text>
<text x="700" y="176" text-anchor="middle" fill="currentColor">Rate-of-drop</text>
<text x="700" y="192" text-anchor="middle" fill="currentColor">RTU / PLC</text>
<rect x="800" y="130" width="140" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="870" y="158" text-anchor="middle" fill="currentColor">Terminal / Tanks</text>
<text x="870" y="176" text-anchor="middle" fill="currentColor">Overfill / Loading</text>
<text x="870" y="192" text-anchor="middle" fill="currentColor">PLC + SIS</text>
<line x1="130" y1="165" x2="170" y2="165" stroke="currentColor" stroke-width="3" />
<line x1="290" y1="165" x2="330" y2="165" stroke="currentColor" stroke-width="3" />
<line x1="450" y1="165" x2="490" y2="165" stroke="currentColor" stroke-width="3" />
<line x1="600" y1="165" x2="640" y2="165" stroke="currentColor" stroke-width="3" />
<line x1="760" y1="165" x2="800" y2="165" stroke="currentColor" stroke-width="3" />
<rect x="340" y="40" width="280" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="480" y="62" text-anchor="middle" fill="currentColor">Control Center SCADA</text>
<text x="480" y="80" text-anchor="middle" fill="currentColor">Historian / Leak Detection / Alarms</text>
<line x1="75" y1="130" x2="75" y2="110" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="75" y1="110" x2="480" y2="110" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="480" y1="110" x2="480" y2="90" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="230" y1="130" x2="230" y2="110" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="390" y1="130" x2="390" y2="110" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="545" y1="130" x2="545" y2="110" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="700" y1="130" x2="700" y2="110" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="700" y1="110" x2="480" y2="110" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="870" y1="130" x2="870" y2="110" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="870" y1="110" x2="700" y2="110" stroke="currentColor" stroke-dasharray="5,4" />

<text x="480" y="250" text-anchor="middle" fill="currentColor">Solid line = hydrocarbon flow Dashed line = telemetry (radio, cellular, satellite, fiber, leased line)</text>

<text x="480" y="272" text-anchor="middle" fill="currentColor">Each site retains local autonomy and a safe state if telemetry is lost</text>

</svg>

#### Layered Control and Safety Architecture

Oil and gas facilities commonly follow the Purdue-style hierarchy (ISA-95 functional levels) and a layers-of-protection approach. The Basic Process Control System (BPCS) performs normal control. The Safety Instrumented System (SIS) is an independent layer that takes the process to a safe state when predefined limits are exceeded.

```mermaid
flowchart TD
    subgraph L4["Enterprise / Business"]
        ERP["ERP / Scheduling / Nominations"]
    end
    subgraph L3["Operations / Control Center"]
        SCADA["SCADA Master"]
        HIST["Historian"]
        CPM["Leak Detection (CPM)"]
        ALM["Alarm Management"]
    end
    subgraph DMZ["Industrial DMZ"]
        FW["Firewalls / Data Diode / Jump Host"]
    end
    subgraph L2["Site Supervision"]
        HMI["Local HMI / Engineering Station"]
    end
    subgraph L1["Control Layer"]
        PLC["BPCS PLC / RTU"]
        UCP["Compressor Unit Control Panel"]
        FC["Flow Computer"]
        SIS["Safety PLC (SIS / ESD / F&G)"]
    end
    subgraph L0["Field Layer"]
        SENS["Transmitters / Switches"]
        FINAL["Valves / Drives / Solenoids"]
    end
    ERP --> FW
    FW --> SCADA
    SCADA --> HIST
    SCADA --> CPM
    SCADA --> ALM
    SCADA <-->|"DNP3 / Modbus / IEC 60870-5-104 / OPC UA"| PLC
    HMI <--> PLC
    PLC <--> UCP
    PLC <--> FC
    PLC <-->|"Read-only status (typical)"| SIS
    SENS --> PLC
    SENS --> SIS
    PLC --> FINAL
    SIS --> FINAL
```

**Key Points**

- The SIS should have its own sensors, logic solver, and final elements where the required Safety Integrity Level (SIL) demands it, so a BPCS fault cannot defeat a safety function. This follows IEC 61511 / ISA-84 principles.
- Communication from the BPCS to the SIS is typically limited to non-safety status. Write access into the SIS is minimized and controlled through Management of Change (MOC).

---

### Hazardous Area and Equipment Requirements

Hydrocarbon facilities contain flammable gases and vapors. Equipment selection depends on the area classification:

| System | Classification | Examples |
| --- | --- | --- |
| North America (NEC / CEC) | Class I, Division 1 / Division 2; Class I, Zone 0 / 1 / 2 | NEC Articles 500-506 |
| IEC / ATEX | Zone 0, 1, 2 (gas) | IEC 60079 series, ATEX 2014/34/EU |

Common protection methods include:

- **Intrinsic safety (Ex i):** Limits energy; typical for field instrumentation using barriers or isolators.
- **Flameproof / explosion-proof (Ex d):** Enclosure contains an internal explosion.
- **Increased safety (Ex e):** Prevents sparks and hot surfaces.
- **Purged/pressurized (Ex p):** Protective gas prevents ingress of flammable atmosphere.
- **Non-incendive (Division 2):** Equipment incapable of igniting under normal operation.

Most PLC panels are located in safe areas (control buildings or analyzer shelters) or Division 2 / Zone 2 locations with suitable enclosures. Field signals enter via intrinsically safe barriers, galvanic isolators, or remote I/O rated for the location.

**Design Notes**

- Verify the controller's certification for the installed location. Do not assume a general-purpose PLC is rated for Division 2 / Zone 2 without checking the manufacturer's documentation.
- Consider environmental rating (temperature range, vibration, corrosion, ingress protection), surge and lightning protection, and grounding for long cable runs.

---

### Standards and Regulatory Framework

This list is representative. Jurisdiction, facility type, and company policy determine applicability.

| Domain | Standard / Regulation | Relevance |
| --- | --- | --- |
| Functional safety | IEC 61508, IEC 61511 / ISA-84 | SIL determination and SIS lifecycle |
| Surface safety | API RP 14C (also ISO 10418) | Safety analysis for production process equipment |
| Pipeline control rooms | 49 CFR 195.446 (liquids), 49 CFR 192.631 (gas), API RP 1168 | Control room management |
| Pipeline SCADA displays | API RP 1165 | HMI practices for pipeline SCADA |
| Alarm management | ISA-18.2, API RP 1167 | Alarm philosophy and performance |
| Leak detection | API RP 1130 (computational pipeline monitoring for liquids), API RP 1175 (leak detection program management) | CPM design and performance |
| SCADA security | API Standard 1164, IEC 62443, NIST SP 800-82 | Cybersecurity of control systems |
| Pipeline regulations (US) | 49 CFR 192 (gas), 49 CFR 195 (hazardous liquids) | Design, operation, integrity, and safety requirements |
| Tank overfill | API 2350 | Overfill protection for petroleum storage tanks |
| Measurement | API MPMS (Manual of Petroleum Measurement Standards), AGA Reports 3, 7, 8, 9, 11 | Custody transfer flow measurement |
| Machinery protection | API 670 | Vibration and temperature protection of rotating machinery |
| PLC programming | IEC 61131-3 | Languages: LD, FBD, ST, IL (deprecated in the latest edition), SFC |
| HMI | ISA-101 | HMI design lifecycle |

---

### Upstream: Wellhead and Wellpad Control

#### Functions

- Monitor tubing and casing pressure, temperature, and flow.
- Control the wellhead choke (manual, or positioned by actuator).
- Actuate the surface safety valve (SSV) and, where installed, the subsurface safety valve (SSSV) through a hydraulic or pneumatic wellhead control panel.
- Execute shutdown on high-high or low-low pressure, fire detection, or remote command.
- Manage artificial lift systems.

#### Artificial Lift Control

| Method | PLC/RTU Role |
| --- | --- |
| Plunger lift | Time-based or pressure-based cycle (shut-in, plunger rise, afterflow); arrival sensor logic; adaptive cycle tuning |
| Rod pump (beam pump) | Pump-off controller using dynamometer card or motor-current analysis; VFD speed control |
| Electric submersible pump (ESP) | VFD control, motor current/temperature/vibration protection, underload and overload logic |
| Gas lift | Injection rate control, choke/valve positioning, flow stabilization |

**Plunger lift cycle (typical)**

1. Shut-in the well to build casing pressure.
2. Open the sales valve when casing pressure reaches the set point or the timer expires.
3. Plunger rises with the liquid slug; the arrival sensor detects it.
4. Afterflow period produces gas.
5. Close the valve and repeat.

Cycle times and pressure set points are well-specific and are normally tuned from field data. Many controllers offer built-in optimization algorithms.

#### Design Considerations

- **Power:** Solar plus battery systems are common at remote wells. Select low-power controllers and use sleep modes where supported.
- **Fail-safe:** SSVs are normally spring-return, closing on loss of pneumatic or hydraulic pressure or electrical power (fail-closed).
- **Communications:** Cellular, licensed or unlicensed radio, or satellite. Use report-by-exception and deadbands to reduce traffic and cost.
- **Well testing:** Sequenced routing of individual wells through a test separator, with timed stabilization and measurement periods.

---

### Separation and Treating Facilities

#### Three-Phase Separator Control

A three-phase separator splits the inlet stream into gas, oil, and water. Typical controlled variables:

- Vessel pressure (gas outlet pressure control valve)
- Oil level (oil outlet level control valve)
- Water/oil interface level (water dump valve)

Typical safety instrumentation (per API RP 14C practice):

| Tag | Function | Typical Action |
| --- | --- | --- |
| PSHH | High-high pressure | Close inlet shutdown valve (SDV) |
| PSLL | Low-low pressure | Close gas outlet (loss of containment indication) |
| LSHH | High-high level | Close inlet SDV; prevent liquid carryover |
| LSLL | Low-low level | Close liquid outlets; prevent gas blowby |

**Example: Cause-and-Effect Matrix (Separator)**

| Cause \ Effect | Inlet SDV Close | Gas Outlet SDV Close | Oil Outlet SDV Close | Alarm Horn | Notify SCADA |
| --- | --- | --- | --- | --- | --- |
| PSHH-101 | X |  |  | X | X |
| PSLL-101 |  | X |  | X | X |
| LSHH-102 | X |  |  | X | X |
| LSLL-102 |  |  | X | X | X |
| Fire detected | X | X | X | X | X |
| Manual ESD | X | X | X | X | X |

Independent safety shutdown devices and logic should be separate from the BPCS level and pressure control loops.

#### Other Treating Processes

- **Heater treaters:** Temperature control, burner management, flame detection. Burner management systems should follow applicable standards (for example, NFPA 86 or API 556 depending on equipment).
- **Glycol dehydration:** Reboiler temperature control, glycol circulation pump control, flash tank level control.
- **Amine sweetening:** Absorber and regenerator levels, amine circulation rate, reboiler duty.
- **Stabilization and vapor recovery:** Pressure control with compressor or ejector integration.

---

### Gas Compression Stations

#### Control Hierarchy

1. **Unit Control Panel (UCP):** Controls and protects each compressor package (driver, compressor, auxiliaries). Often supplied by the packager.
2. **Station PLC:** Coordinates units, station valves, suction/discharge pressure control, and the SCADA interface.
3. **Safety systems:** ESD and fire and gas detection, normally independent of unit control.

#### Start Sequence State Machine

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> PRE_START_CHECKS : Start command
    PRE_START_CHECKS --> PURGE : All permissives OK
    PRE_START_CHECKS --> STOPPED_FAULT : Permissive fails
    PURGE --> START_AUX : Purge time complete
    START_AUX --> CRANK_START : Lube pressure OK
    START_AUX --> STOPPED_FAULT : Timeout
    CRANK_START --> WARMUP_UNLOADED : Driver at idle speed
    CRANK_START --> STOPPED_FAULT : Start failure
    WARMUP_UNLOADED --> LOADING : Warmup complete
    LOADING --> RUNNING : Loaded, anti-surge in auto
    RUNNING --> UNLOADING : Stop command
    UNLOADING --> COOLDOWN : Unloaded
    COOLDOWN --> IDLE : Cooldown complete
    RUNNING --> STOPPED_FAULT : Trip condition
    LOADING --> STOPPED_FAULT : Trip condition
    STOPPED_FAULT --> IDLE : Reset after conditions clear
```

**Typical permissives (vary by unit type and OEM)**

- No active ESD or fire/gas alarm
- Suction and discharge valves in proper position (or ready to open)
- Lube oil pressure and temperature within limits
- Seal gas or seal oil system healthy
- Cooling system available
- Vibration and bearing temperature within limits
- Starting gas or electrical supply available
- No latched trip

#### Anti-Surge Control

Surge is a flow reversal instability in a dynamic compressor that can damage the machine. Anti-surge control opens a recycle valve to keep the operating point away from the surge limit.

A simplified distance-to-surge measure uses a control line placed at a margin to the surge line:

$$S = \frac{Q_{surge}(H)}{Q_{actual}}$$

Here $Q_{actual}$ is the measured flow and $Q_{surge}(H)$ is the flow at the surge limit for the current head or pressure ratio. A controller opens the recycle valve as $S$ approaches the configured control-line value.

**Implementation notes**

- Anti-surge loops require fast response, and many installations use a dedicated anti-surge controller. When a PLC is used, a dedicated fast task is common. Typical task times are tens of milliseconds [Inference: exact requirements depend on compressor dynamics, valve stroke time, and OEM guidance].
- Provide a fast-open recycle valve with a defined stroke time, and a hot gas bypass where needed.
- Include a "trip to open" behavior on shutdown so the recycle valve opens when the unit trips.

#### Capacity Control

- **Speed control:** Driver speed varied via VFD, turbine governor, or engine governor.
- **Suction pressure control:** Station pressure controller sends speed set point to units.
- **Load sharing:** Distributes demand across running units according to capacity or equal-percent-of-capacity logic.

#### Machine Protection

Monitor and trip on:

- Radial vibration and axial position (API 670-style systems)
- Bearing and winding temperatures
- Overspeed (usually via an independent overspeed trip device)
- Lube oil low pressure
- High discharge temperature or pressure
- Low suction pressure

---

### Pipeline Operations

#### Pipeline Control Elements

- **Pump or compressor stations:** Provide pressure to move product.
- **Pressure control valves and relief:** Maintain pressure within Maximum Operating Pressure (MOP) limits.
- **Mainline block valves (MLBV):** Isolate segments after a rupture or for maintenance.
- **Delivery and receipt points:** Custody transfer meters, regulators, and valves.
- **Pig launchers and receivers:** Facilities to insert and retrieve cleaning or inspection pigs.

#### Hydraulic Basics: Pressure Surge (Water Hammer)

A rapid valve closure or pump trip in a liquid pipeline creates a pressure wave. The Joukowsky relation gives the maximum pressure rise for an instantaneous velocity change:

$$\Delta P = \rho \, a \, \Delta v$$

Where $\rho$ is liquid density, $a$ is the pressure wave speed in the pipe, and $\Delta v$ is the velocity change. Real systems use finite valve closing times, surge relief, and pump control sequencing to limit surge. Detailed transient analysis uses dedicated hydraulic simulation software.

**PLC Implications**

- Valve stroke times and closure profiles are part of the design basis. Do not shorten valve times or change ramp rates without a surge analysis review.
- Pump start/stop sequences enforce ramp times, minimum run times, and interlocks.
- Pressure controllers include rate limiting, and surge relief logic is tested in commissioning.

#### Pump Station Control Sequence (Typical)

1. Verify suction pressure above minimum (NPSH protection).
2. Open suction valve, then verify position.
3. Prime or fill pump casing if required.
4. Start the pump (VFD ramp or soft starter).
5. Open the discharge valve (or use a controlled start against a partially open valve) according to the design.
6. Transfer to pressure or flow control.
7. Monitor vibration, bearing temperatures, seal leakage, motor current.
8. Stop sequence reverses with a controlled ramp-down.

#### Block Valve Automatic Closure

Mainline valves sometimes close automatically upon detection of a rapid pressure drop. Typical logic:

- Compute the rate of pressure change $\frac{dP}{dt}$ with filtering.
- If the rate exceeds a threshold for a confirmation time, command valve closure.
- Provide manual override and prevent false trips during normal transients (for example, pump trips or valve operations).

Threshold values are system-specific and normally set by pipeline operators using hydraulic analysis and field testing.

#### Batching and Scheduling (Product Pipelines)

Multi-product pipelines move batches of different products in sequence. Control systems track batch interfaces ("batch tracking"), switch delivery valves, and manage interface cuts at terminals using density or interface detection. Tracking usually runs at the SCADA or application level, with PLC logic handling valve sequencing and local interlocks.

#### Pigging Sequence (Launcher Example)

1. Confirm launcher isolated, depressurized, and drained.
2. Open the door (interlocked: door cannot open unless the vessel is depressurized, verified by pressure transmitter and a vent-valve position).
3. Load pig and close the door; verify door-closed interlock.
4. Purge or fill, then pressurize equalizing line.
5. Open the kicker line and launch valve; close the main line bypass valve partially to divert flow.
6. Confirm pig passage on the launch signal (pig signaler).
7. Restore valve alignment and isolate/depressurize the launcher.

Door interlocks and trapped-pressure protection are life-safety items. Many sites use mechanical key interlocks in addition to PLC logic.

---

### Leak Detection

Computational Pipeline Monitoring (CPM) uses field measurements and mathematical models to detect abnormal conditions indicating a possible leak. For liquid pipelines, API RP 1130 describes CPM design and API RP 1175 covers leak detection program management. Common methods:

| Method | Principle | Typical Platform |
| --- | --- | --- |
| Mass (volume) balance | Compares inlet and outlet flow corrected for line pack | SCADA/CPM server |
| Real-time transient model (RTTM) | Hydraulic model compared with measurements | CPM server |
| Statistical methods | Analyzes patterns in flow/pressure residuals | CPM server |
| Pressure point analysis | Detects statistically significant pressure changes | SCADA or local RTU |
| Negative pressure wave | Detects sudden pressure drop wave at multiple sensors | Dedicated hardware with accurate time sync |

#### Mass Balance Relationship

$$\Delta m = \dot{m}_{in} - \dot{m}_{out} - \frac{dM_{linepack}}{dt}$$

A persistent positive imbalance $\Delta m$ may indicate product loss. Line pack ($M_{linepack}$) changes with pressure, temperature, and fluid properties, so it must be estimated.

#### Negative Pressure Wave Location

For a leak at distance $x$ from an upstream sensor on a pipe of length $L$, with wave speed $a$ and arrival time difference $\Delta t = t_{up} - t_{down}$:

$$x = \frac{L + a\,\Delta t}{2}$$

This requires accurate time synchronization (for example GPS-based timestamps) between sensor sites and a reliable wave speed estimate.

#### Example: Simple Local Mass-Balance Check in a PLC

A full CPM is typically a server-based application. A PLC may still implement a simple supervisory check for a short segment or a station.

**Example**

```pascal
FUNCTION_BLOCK FB_MassBalanceLeakCheck
VAR_INPUT
    Enable            : BOOL;             // Enable the check
    InputsValid       : BOOL;             // All flow and pressure inputs good quality
    FlowIn_m3h        : REAL;             // Upstream meter flow, m3/h
    FlowOut_m3h       : REAL;             // Downstream meter flow, m3/h
    LinePackRate_m3h  : REAL;             // Estimated dV/dt of line pack, m3/h
    Threshold_m3h     : REAL := 5.0;      // Imbalance alarm threshold
    PersistTime       : TIME := T#5m;     // Condition must persist this long
    Reset             : BOOL;
END_VAR
VAR_OUTPUT
    Imbalance_m3h     : REAL;
    LeakSuspect       : BOOL;
END_VAR
VAR
    tPersist          : TON;
    Latched           : BOOL;
END_VAR

Imbalance_m3h := FlowIn_m3h - FlowOut_m3h - LinePackRate_m3h;

tPersist(IN := Enable AND InputsValid AND (Imbalance_m3h > Threshold_m3h),
         PT := PersistTime);

IF tPersist.Q THEN
    Latched := TRUE;            // Latch the suspected leak alarm
END_IF;

IF Reset AND NOT tPersist.IN THEN
    Latched := FALSE;
END_IF;

LeakSuspect := Latched;
```

**Output**

- `Imbalance_m3h` shows the instantaneous corrected imbalance.
- `LeakSuspect` latches TRUE when the imbalance exceeds the threshold continuously for the persistence time. It remains set until reset when the condition clears.

Threshold and persistence values are site-specific. They are tuned against meter uncertainty, line pack estimation error, and operating transients. Behavior varies by implementation, so validate with test data before relying on it.

---

### Custody Transfer and Measurement

Custody transfer measurement determines the quantity and quality of hydrocarbons that change ownership, so accuracy and auditability are commercially and legally important.

#### Gas Measurement

- **Orifice meters (AGA Report No. 3 / API MPMS 14.3):** Differential pressure, static pressure, and temperature inputs.
- **Ultrasonic meters (AGA Report No. 9):** Transit-time measurement, diagnostics.
- **Turbine and Coriolis meters:** Used in specific applications.
- **Compressibility (AGA Report No. 8):** Density calculation from composition and conditions.

A simplified mass flow relationship for a differential-pressure meter, in the form used by ISO 5167, is:

$$q_m = \frac{C}{\sqrt{1-\beta^4}} \, \varepsilon \, \frac{\pi}{4} d^2 \sqrt{2 \, \Delta P \, \rho_1}$$

Where $C$ is the discharge coefficient, $\beta$ is the diameter ratio, $\varepsilon$ is the expansibility factor, $d$ is the orifice bore diameter, $\Delta P$ is differential pressure, and $\rho_1$ is upstream fluid density. Production flow computers implement the full standard equations, including iterative solutions.

#### Liquid Measurement (LACT Units)

A Lease Automatic Custody Transfer (LACT) unit typically includes:

- Strainer and air eliminator
- Sampler (flow-proportional)
- BS&W (basic sediment and water) monitor with a divert valve
- Positive displacement or Coriolis meter
- Prover connections
- Back-pressure valve and flow control

The PLC sequences the divert valve on high BS&W, controls the sampler, and records totals. The flow computer performs volume or mass calculation and correction.

#### PLC versus Flow Computer

| Aspect | Flow Computer | General PLC |
| --- | --- | --- |
| Measurement calculations | Standard-compliant, often certified or audited | Possible, but harder to certify |
| Audit trail / event log | Built-in, tamper-evident | Must be designed |
| Configuration security | Typically protected with a sealed or logged configuration | Application-dependent |
| Use | Custody transfer calculations | Process control, sequencing, interlocks |

Practice is to let the flow computer own the measurement and use the PLC for control. Exchange data through a defined protocol such as Modbus, and keep a clear boundary of responsibility for calculated values.

---

### Tank Farms and Terminals

#### Functions

- Level and temperature measurement (radar, servo gauge, or multi-spot temperature)
- Tank-to-tank and tank-to-pipeline transfers with valve lineup logic
- Overfill protection
- Loading rack control (truck, rail, marine) with preset and batch control
- Vapor recovery or combustion units
- Fire protection system integration

#### Overfill Protection

API 2350 describes overfill prevention for atmospheric storage tanks in petroleum facilities. A typical arrangement uses:

- Normal high alarm from the tank gauging system
- High-high alarm as an operator warning
- Independent high-high level switch or sensor connected to an independent logic solver that closes the inlet valve or stops the pump

The independent overfill protection layer should not depend on the same instrument or logic as normal tank gauging. Applicability and the required reliability depend on tank category and facility risk assessment.

#### Valve Lineup Logic

Before a transfer starts, logic verifies:

1. Source tank valve open and destination tank valve open.
2. No conflicting routes active (mutually exclusive lineup check).
3. Destination tank has sufficient ullage (remaining capacity).
4. Pump permissives satisfied.

During the transfer, the PLC monitors flow, level changes, and valve positions. It stops automatically on a trip.

#### Loading Rack Control

- Preset quantity entry with a batch controller
- Grounding and bonding verification permissive (and overfill probe permissive) before starting
- Two-stage valve closure (slow flow at start and end to reduce surge)
- Additive injection control where applicable
- Emergency stop, deadman, and spill containment interlocks

---

### Safety Instrumented Systems, ESD, and Fire and Gas

#### Concepts

- **Safety Instrumented Function (SIF):** A specific protective function with a defined SIL. It includes sensor(s), logic solver, and final element(s).
- **Safety Integrity Level (SIL):** A discrete level (1-4) indicating the required risk reduction.
- **Probability of Failure on Demand (PFD):** The measure for low-demand mode SIFs.

| SIL | $PFD_{avg}$ range (low demand) |
| --- | --- |
| 1 | $10^{-2}$ to $10^{-1}$ |
| 2 | $10^{-3}$ to $10^{-2}$ |
| 3 | $10^{-4}$ to $10^{-3}$ |
| 4 | $10^{-5}$ to $10^{-4}$ |

A simplified approximation for a single channel (1oo1) with dangerous undetected failure rate $\lambda_{DU}$ and proof test interval $T_I$:

$$PFD_{avg} \approx \frac{\lambda_{DU} \, T_I}{2}$$

For a 1oo2 architecture, a simplified approximation (ignoring common cause) is:

$$PFD_{avg} \approx \frac{(\lambda_{DU} \, T_I)^2}{3}$$

Actual SIL verification must account for common cause failure, diagnostic coverage, proof test coverage, repair time, and architecture. Use the methodology in IEC 61511 and manufacturer safety manuals.

#### ESD Hierarchy

Many facilities define tiered shutdown levels. Names and numbering vary by company:

| Level | Typical Meaning |
| --- | --- |
| ESD 0 / Abandon | Platform or site abandonment (mostly offshore) |
| ESD 1 / Total Shutdown | Full facility shutdown and blowdown |
| ESD 2 / Process Shutdown | Shutdown of process areas, isolation of inventories |
| ESD 3 / Unit Shutdown | Single unit or equipment shutdown |

#### Fire and Gas System

- Detectors: flame (UV/IR), heat, smoke, combustible gas (catalytic, infrared), toxic gas (H₂S)
- Voting logic (for example 2oo3 or 2oo2) to balance spurious trips against availability
- Outputs: ESD initiation, alarms, deluge or suppression release, ventilation shutdown
- Bypass/inhibit management with controlled authorization and clear indication

**Key Points**

- Use certified safety PLCs for SIL-rated functions, following the safety manual.
- Keep SIS software changes under strict MOC, with verification and validation before returning to service.
- Execute proof tests at the interval assumed in the SIL calculation and record results.
- Treat bypasses as temporary, tracked, and time-limited.

---

### Alarm Management and Operator Interface

Following ISA-18.2 and API RP 1167 practices:

- Each alarm must be meaningful, require an operator action, and have a documented response.
- Use alarm priorities, deadbands, on/off delays, and suppression by state (for example, suppress low-flow alarms when a pump is stopped).
- Monitor Key Performance Indicators such as average alarms per operator per hour, peak rate, stale alarms, and top-bad-actors.
- Use consistent display design per API RP 1165 and ISA-101, including reserved color usage and clear indication of abnormal conditions.

**Alarm Shelving and Suppression**

Implement state-based suppression in the PLC or SCADA. For example, a "pump discharge pressure low" alarm is only active when the pump status is Running and the start delay has elapsed.

---

### PLC Programming Patterns

#### Example: Motor-Operated Valve Function Block

```pascal
FUNCTION_BLOCK FB_MotorOperatedValve
VAR_INPUT
    CmdOpen       : BOOL;          // Maintained open request
    CmdClose      : BOOL;          // Maintained close request
    ESD_Close     : BOOL;          // TRUE = shutdown demand, overrides all commands
    ZSO           : BOOL;          // Open limit switch
    ZSC           : BOOL;          // Closed limit switch
    Reset         : BOOL;          // Fault reset
    TravelTimeOut : TIME := T#60s; // Maximum allowed stroke time
END_VAR
VAR_OUTPUT
    DO_Open       : BOOL;
    DO_Close      : BOOL;
    Fault         : BOOL;
    State         : INT;           // 0=Intermediate/Unknown, 1=Closed, 2=Open,
                                   // 3=Opening, 4=Closing, 5=Fault
END_VAR
VAR
    tTravel       : TON;
END_VAR

// Fault reset (faults re-latch below if the cause persists)
IF Reset THEN
    Fault := FALSE;
END_IF;

// Command arbitration: ESD > Fault > Close > Open
IF ESD_Close THEN
    DO_Open  := FALSE;
    DO_Close := NOT ZSC;
ELSIF Fault THEN
    DO_Open  := FALSE;
    DO_Close := FALSE;
ELSIF CmdClose THEN
    DO_Open  := FALSE;
    DO_Close := NOT ZSC;
ELSIF CmdOpen THEN
    DO_Close := FALSE;
    DO_Open  := NOT ZSO;
ELSE
    DO_Open  := FALSE;
    DO_Close := FALSE;
END_IF;

// Travel timeout supervision
tTravel(IN := (DO_Open AND NOT ZSO) OR (DO_Close AND NOT ZSC),
        PT := TravelTimeOut);
IF tTravel.Q THEN
    Fault := TRUE;
END_IF;

// Both limit switches active at once is a wiring or switch failure
IF ZSO AND ZSC THEN
    Fault := TRUE;
END_IF;

// Status calculation
IF Fault THEN
    State := 5;
ELSIF ZSC AND NOT ZSO THEN
    State := 1;
ELSIF ZSO AND NOT ZSC THEN
    State := 2;
ELSIF DO_Open THEN
    State := 3;
ELSIF DO_Close THEN
    State := 4;
ELSE
    State := 0;
END_IF;
```

**Notes**

- For SIL-rated isolation, the safety function should act through the SIS and final element design, not only through this BPCS block.
- Actual motor starter circuits include thermal protection, torque limits, and hard-wired interlocks. Adapt to the specific actuator.

#### Example: Compressor Start Sequencer (State Machine)

```pascal
TYPE E_CompState :
(
    IDLE             := 0,
    PRE_START_CHECKS := 10,
    PURGE            := 20,
    START_AUX        := 30,
    CRANK_START      := 40,
    WARMUP_UNLOADED  := 50,
    LOADING          := 60,
    RUNNING          := 70,
    UNLOADING        := 80,
    COOLDOWN         := 90,
    STOPPED_FAULT    := 99
);
END_TYPE

FUNCTION_BLOCK FB_CompressorSequencer
VAR_INPUT
    StartCmd         : BOOL;
    StopCmd          : BOOL;
    ResetCmd         : BOOL;
    ESD_Active       : BOOL;
    PermissivesOK    : BOOL;   // Aggregated start permissives
    TripActive       : BOOL;   // Aggregated trip conditions
    LubePressOK      : BOOL;
    DriverAtIdle     : BOOL;
    LoadComplete     : BOOL;
    UnloadComplete   : BOOL;
    PurgeTime        : TIME := T#2m;
    CrankTimeOut     : TIME := T#90s;
    WarmupTime       : TIME := T#5m;
    CooldownTime     : TIME := T#10m;
END_VAR
VAR_OUTPUT
    State            : E_CompState := E_CompState.IDLE;
    PurgeActive      : BOOL;
    AuxStart         : BOOL;
    CrankCmd         : BOOL;
    LoadCmd          : BOOL;
    RecycleOpenCmd   : BOOL;   // Hold recycle valve open when not loaded
    FaultActive      : BOOL;
END_VAR
VAR
    tStep            : TON;
    StepIN           : BOOL;
    StepPT           : TIME;
END_VAR

// Global safety response: any ESD or trip drives the fault state
IF (ESD_Active OR TripActive) AND State <> E_CompState.STOPPED_FAULT THEN
    State := E_CompState.STOPPED_FAULT;
END_IF;

CASE State OF

    E_CompState.IDLE:
        PurgeActive := FALSE; AuxStart := FALSE; CrankCmd := FALSE; LoadCmd := FALSE;
        RecycleOpenCmd := TRUE;
        StepIN := FALSE;
        IF StartCmd AND NOT StopCmd THEN
            State := E_CompState.PRE_START_CHECKS;
        END_IF;

    E_CompState.PRE_START_CHECKS:
        IF PermissivesOK THEN
            State := E_CompState.PURGE;
        ELSE
            State := E_CompState.STOPPED_FAULT;
        END_IF;

    E_CompState.PURGE:
        PurgeActive := TRUE;
        StepIN := TRUE; StepPT := PurgeTime;
        IF tStep.Q THEN
            PurgeActive := FALSE; StepIN := FALSE;
            State := E_CompState.START_AUX;
        END_IF;

    E_CompState.START_AUX:
        AuxStart := TRUE;
        StepIN := TRUE; StepPT := T#60s;
        IF LubePressOK THEN
            StepIN := FALSE;
            State := E_CompState.CRANK_START;
        ELSIF tStep.Q THEN
            StepIN := FALSE;
            State := E_CompState.STOPPED_FAULT;
        END_IF;

    E_CompState.CRANK_START:
        CrankCmd := TRUE;
        StepIN := TRUE; StepPT := CrankTimeOut;
        IF DriverAtIdle THEN
            CrankCmd := FALSE; StepIN := FALSE;
            State := E_CompState.WARMUP_UNLOADED;
        ELSIF tStep.Q THEN
            CrankCmd := FALSE; StepIN := FALSE;
            State := E_CompState.STOPPED_FAULT;
        END_IF;

    E_CompState.WARMUP_UNLOADED:
        StepIN := TRUE; StepPT := WarmupTime;
        IF tStep.Q THEN
            StepIN := FALSE;
            State := E_CompState.LOADING;
        END_IF;

    E_CompState.LOADING:
        LoadCmd := TRUE;
        IF LoadComplete THEN
            RecycleOpenCmd := FALSE;   // Hand recycle control to the anti-surge controller
            State := E_CompState.RUNNING;
        END_IF;

    E_CompState.RUNNING:
        IF StopCmd THEN
            State := E_CompState.UNLOADING;
        END_IF;

    E_CompState.UNLOADING:
        RecycleOpenCmd := TRUE;
        LoadCmd := FALSE;
        IF UnloadComplete THEN
            State := E_CompState.COOLDOWN;
        END_IF;

    E_CompState.COOLDOWN:
        StepIN := TRUE; StepPT := CooldownTime;
        IF tStep.Q THEN
            StepIN := FALSE; AuxStart := FALSE;
            State := E_CompState.IDLE;
        END_IF;

    E_CompState.STOPPED_FAULT:
        PurgeActive := FALSE; AuxStart := FALSE; CrankCmd := FALSE; LoadCmd := FALSE;
        RecycleOpenCmd := TRUE;
        FaultActive := TRUE;
        StepIN := FALSE;
        IF ResetCmd AND NOT ESD_Active AND NOT TripActive THEN
            FaultActive := FALSE;
            State := E_CompState.IDLE;
        END_IF;

END_CASE;

// Step timer is called every scan with its current enable and preset
tStep(IN := StepIN, PT := StepPT);
```

**Notes**

- A real unit uses the OEM's start sequence, with more permissives, instrumented checks, and hard-wired shutdown paths. Treat this as a structural pattern.
- Timer handling in a shared step timer works because every state sets `StepIN` and `StepPT` before the end-of-scan call. Some teams prefer a dedicated timer per step for clearer diagnostics. Verify timer behavior against your target PLC runtime.
- The ESD and trip override at the top ensures the sequence never continues running after a shutdown condition.

#### Other Useful Patterns

- **Derived UDTs (User-Defined Types):** Standard structures for analog inputs (value, quality, alarm limits, deadband, simulation), valves, motors, and PID loops.
- **Quality propagation:** Pass signal quality (Good/Bad/Uncertain, out-of-range, communications fault) with the value into alarm and control logic.
- **Bad-input handling:** Define fail-safe fallback on a bad transmitter (hold last value, switch to manual, or trip), documented in the cause-and-effect matrix.
- **Simulation and forcing:** Provide clear indication, and restrict or log use in safety-related logic.
- **Scan-time management:** Separate fast tasks (anti-surge, high-speed counters) from slower tasks (sequences, communications) when the PLC supports multiple tasks.

---

### Communications and Remote Telemetry

#### Common Protocols

| Protocol | Typical Use | Notes |
| --- | --- | --- |
| Modbus RTU/TCP | Instruments, flow computers, VFDs, simple SCADA | Simple, widely supported, limited native security and no time-stamped events |
| DNP3 | Pipeline and utility SCADA | Supports unsolicited responses, time-stamped events, report-by-exception |
| IEC 60870-5-104 | SCADA (more common outside North America) | Event-oriented telecontrol |
| OPC UA | Integration between systems | Information model, security features, subscriptions |
| EtherNet/IP, PROFINET | Plant-level control networks | Real-time I/O and device integration |
| HART, FOUNDATION Fieldbus, PROFIBUS PA | Field instruments | Diagnostics and configuration |
| MQTT (with Sparkplug B) | IIoT telemetry | Publish/subscribe; used in newer architectures |

#### DNP3 Object Groups (Representative)

| Data Type | Group (static) | Group (event) |
| --- | --- | --- |
| Binary input | 1 | 2 |
| Binary output status | 10 | 11 |
| Control relay output block (CROB) | 12 | n/a |
| Counter | 20 | 22 |
| Analog input | 30 | 32 |

#### Communications Media

- Licensed UHF/VHF radio and private microwave
- Cellular (LTE/5G) with private APN or VPN
- Satellite (VSAT, LEO) for very remote sites
- Fiber and leased lines for stations and terminals

#### Remote Site Design Practices

- **Report by exception with deadbands** to reduce bandwidth while keeping time-stamped events.
- **Store and forward:** Buffer events locally during comms loss and send when restored.
- **Local autonomy:** The site continues to run and protect itself without SCADA. Define behavior on loss of comms (continue, hold, or go to a safe state).
- **Watchdog:** The PLC monitors a heartbeat from the SCADA master and acts on loss. The SCADA monitors a heartbeat from the PLC and raises a comms alarm.
- **Time synchronization:** Use GPS, NTP/PTP, or master-supplied time so event sequences across sites can be correlated (essential for sequence-of-events analysis and negative pressure wave detection).

---

### Cybersecurity

Pipelines and oil and gas facilities are critical infrastructure. In 2021, the Colonial Pipeline ransomware incident led the operator to proactively halt pipeline operations when its business IT systems were affected, which prompted new U.S. Transportation Security Administration security directives for pipeline owners and operators.

**Controls Aligned with IEC 62443, API 1164, and NIST SP 800-82**

- **Segmentation:** Define zones and conduits, separate IT and OT with an industrial DMZ, and restrict traffic with firewalls and allow-lists.
- **Access control:** Role-based access, unique accounts, multi-factor authentication for remote access, jump hosts, and session logging.
- **PLC hardening:** Hardware mode key in RUN, disable unused services and ports, set controller passwords or access protection, enable secure communication options where available, and change defaults.
- **Change management:** Use version control for project files, compare running logic with the approved baseline, and log downloads.
- **Patching and vulnerability management:** Test patches before deployment and use compensating controls where patching is not feasible.
- **Monitoring:** Passive OT network monitoring, centralized logs, and anomaly detection.
- **Backup and recovery:** Offline backups of PLC programs, configurations, and SCADA, with tested restoration procedures.
- **Remote and vendor access:** Time-limited, approved, monitored sessions.
- **Safety and security interplay:** Treat SIS networks with extra protection and avoid direct connections from corporate or internet-facing networks.

---

### Power, Environment, and Reliability

- **Power:** UPS or battery backup for control and communications. Solar systems at remote sites are sized for worst-case winter and cloud conditions.
- **Redundancy:** Redundant CPUs, power supplies, and networks (ring topologies, PRP/HSR, or manufacturer-specific redundancy) for critical stations. Evaluate the cost versus the consequence of downtime.
- **Environmental:** Wide temperature range, conformal coating for corrosive atmospheres (for example, H₂S environments), and enclosures sized for heat dissipation.
- **Lightning and surge protection:** Surge protective devices on power, communications, and field loops. Maintain proper grounding and bonding.
- **Pneumatic and hydraulic supply:** Instrument air or gas quality, bottled backup supply for fail-safe actuators, and monitoring of supply pressure.

---

### Lifecycle, Testing, and Documentation

#### Lifecycle Phases

1. **Front-End Engineering Design (FEED):** Define the control philosophy, safety philosophy, and architecture.
2. **Detailed design:** I/O lists, P&IDs, cause-and-effect matrices, functional specifications, panel drawings, and network design.
3. **Software development:** Standardized libraries, naming conventions, code reviews, and simulation.
4. **Factory Acceptance Test (FAT):** Test logic with simulated I/O, verify HMI, alarms, and sequences.
5. **Site Acceptance Test (SAT) and commissioning:** Loop checks, valve stroke tests, interlock tests, and performance tests.
6. **Operation and maintenance:** Proof testing, calibration, and software backups.
7. **Management of Change (MOC):** Any logic, set point, or hardware change goes through a review, approval, and documentation process.

#### Loop Check Basics

For each instrument loop:

- Verify tag, range, and engineering units.
- Inject or simulate 0%, 25%, 50%, 75%, and 100% of the range and verify the PLC reading, scaling, and HMI.
- Verify alarm and trip set points and their actions.
- Verify the control valve stroke, direction of action, fail position, and feedback.

#### Documentation Set

- Control narrative / functional design specification
- P&IDs and loop diagrams
- Cause-and-effect matrices
- Alarm philosophy and alarm rationalization records
- I/O list and communications/address map
- SIL verification calculations and safety requirements specification
- Test procedures and records
- Backup copies and software version records

---

### Common Pitfalls and Best Practices

| Pitfall | Better Practice |
| --- | --- |
| Putting safety shutdown only in the BPCS | Use an independent SIS where the risk assessment requires it |
| No defined behavior on comms loss | Define and test local fail-safe behavior for each site |
| Excessive alarms from poor design | Rationalize alarms and use state-based suppression |
| Unfiltered pressure signals causing false trips | Use filtering, confirmation timers, and voting where appropriate |
| Using a general PLC for custody transfer without audit controls | Use certified flow computers or a documented, approved measurement design |
| Hard-coded set points scattered through logic | Centralize parameters and protect them with access control |
| No time synchronization | Synchronize all controllers and SCADA to a common time source |
| Bypasses left in place | Track bypasses with an authorization process, a time limit, and operator visibility |
| Remote access without controls | Use MFA, jump hosts, and logging |
| Inadequate testing of rare events | Include ESD, comms-loss, and power-loss tests in FAT and SAT |

**Conclusion**

PLCs in oil and gas pipelines and facilities must combine reliable sequential and regulatory control with strict safety, measurement integrity, and cybersecurity. Successful designs separate basic control from safety functions, plan for unattended operation and communications failure, follow the applicable standards, and use structured, tested, and documented logic. All thresholds, timings, and architectures above are illustrative, and real projects must be derived from site-specific process safety analysis, applicable regulations, and manufacturer documentation.

**Next Steps**

- Study IEC 61511 SIL determination (LOPA, risk graphs) and SIL verification calculations.
- Practice building reusable IEC 61131-3 libraries for valves, motors, and analog inputs.
- Explore DNP3 point mapping and unsolicited response configuration for remote sites.
- Review ISA-18.2 alarm rationalization techniques with example data.

**Related Topics**

- Safety Instrumented Systems and Functional Safety (IEC 61508 / IEC 61511)
- Burner Management Systems and NFPA 85/86
- SCADA System Design and Historian Configuration
- Flow Computers and Custody Transfer Measurement (AGA, API MPMS)
- Compressor Anti-Surge and Performance Control
- Pipeline Leak Detection and CPM Systems (API 1130 / 1175)
- Industrial Cybersecurity (IEC 62443, API 1164)
- Alarm Management (ISA-18.2) and HMI Design (ISA-101)
- Hazardous Area Classification and Intrinsically Safe Design
- Remote Telemetry, RTUs, and Low-Power Control Design
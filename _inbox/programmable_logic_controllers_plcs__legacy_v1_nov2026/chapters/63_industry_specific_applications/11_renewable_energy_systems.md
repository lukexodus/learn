## Renewable Energy Systems


### Scope and Purpose

Renewable energy systems convert naturally replenished energy sources (solar radiation, wind, flowing water, geothermal heat, biomass) into electricity or heat, and increasingly pair that generation with energy storage. A Programmable Logic Controller (PLC) is a ruggedized, deterministic industrial computer that cyclically scans inputs, executes logic, and updates outputs. In renewable systems, PLCs automate plant-level coordination, balance-of-plant equipment, tracker and pitch/yaw mechanisms, storage dispatch, hydrogen and thermal subsystems, and communications to utility control centers.

This reference covers:

- Renewable technologies and the roles of PLCs, embedded controllers, and inverter controls
- Control architecture: device level, plant level, and utility interface
- Solar PV, wind, hydro, biomass, geothermal, battery storage, and hydrogen applications
- Power Plant Controller (PPC) functions: active power, reactive power, voltage, ramp rate, and frequency response
- Grid code, interconnection, and ride-through concepts
- Reusable IEC 61131-3 patterns for trackers, wind yaw, MPPT supervision, curtailment, storage dispatch, and fault handling
- Communications, cybersecurity, forecasting, and lifecycle practices

**Key Points**

- Fast power-electronic control (current control, phase-locked loops, MPPT, ride-through) resides inside inverters and converters. PLCs supervise and coordinate; they do not replace this inner control.
- Plant-level controllers must meet grid code requirements measured at the Point of Interconnection (POI), so measurement quality, latency, and communications reliability are design drivers.
- Renewable plants are often remote, unattended, weather-exposed, and widely distributed, so ruggedization, remote diagnostics, and autonomous safe behavior matter.
- Ratings, set points, and timings in this reference are illustrative. Real designs derive from the equipment manufacturer's documentation, interconnection agreements, and local grid codes.

---

### Renewable Energy Fundamentals Used in Control

**Solar irradiance and PV power (simplified)**

$$P_{DC} \approx A \cdot G \cdot \eta \cdot \left[1 + \gamma\,(T_{cell} - 25)\right]$$

Here $A$ is the array area, $G$ is plane-of-array irradiance in $\text{W/m}^2$, $\eta$ is module efficiency at standard test conditions, $\gamma$ is the power temperature coefficient (typically negative, in $\%/^\circ\text{C}$), and $T_{cell}$ is cell temperature in degrees Celsius.

**Wind power available in the wind**

$$P_{wind} = \tfrac{1}{2}\,\rho\,A\,v^3, \qquad P_{turbine} = C_p(\lambda,\beta)\,P_{wind}$$

where $\rho$ is air density, $A$ is rotor swept area, $v$ is wind speed, $C_p$ is the power coefficient (theoretical maximum is the Betz limit, $16/27 \approx 0.593$), $\lambda$ is tip-speed ratio, and $\beta$ is blade pitch angle.

**Tip-speed ratio**

$$\lambda = \frac{\omega R}{v}$$

with rotor angular speed $\omega$ and rotor radius $R$.

**Hydropower**

$$P = \eta\,\rho\,g\,Q\,H$$

where $\eta$ is overall efficiency, $\rho$ is water density, $g$ is gravitational acceleration, $Q$ is volumetric flow rate, and $H$ is net head.

**Capacity factor**

$$CF = \frac{E_{actual}}{P_{rated} \cdot T}$$

where $E_{actual}$ is energy produced over period $T$ and $P_{rated}$ is rated capacity.

**Battery state of charge (coulomb counting, simplified)**

$$SoC(t) = SoC(t_0) - \frac{1}{C_{nom}} \int_{t_0}^{t} \eta_{c/d}\, I(\tau)\, d\tau$$

with nominal capacity $C_{nom}$, current $I$ (positive on discharge), and charge/discharge efficiency $\eta_{c/d}$. Production battery management systems use more sophisticated estimators.

**Levelized Cost of Energy (LCOE)**

$$LCOE = \frac{\sum_{t=1}^{N} \dfrac{I_t + M_t + F_t}{(1+r)^t}}{\sum_{t=1}^{N} \dfrac{E_t}{(1+r)^t}}$$

where $I_t$, $M_t$, $F_t$ are investment, operations and maintenance, and fuel costs in year $t$, $E_t$ is energy produced, and $r$ is the discount rate.

---

### Technologies and PLC Roles

| Technology | Primary Function | Typical PLC / Controller Role |
| --- | --- | --- |
| Utility-scale solar PV | Inverter-based generation | PPC, tracker control, weather station integration, SCADA gateway, auxiliary systems |
| Rooftop / commercial solar | Distributed generation | Inverter-internal control; site controller for export limiting and monitoring |
| Concentrated solar power (CSP) | Solar thermal with steam or other cycle | Heliostat/trough field control, heat transfer fluid loops, thermal storage, turbine auxiliaries |
| Onshore / offshore wind | Variable-speed turbines | Turbine controller (pitch, yaw, converter, safety chain) and wind farm controller |
| Hydroelectric / pumped storage | Water-driven turbine-generator | Unit sequencing, gate control, governor interface, auxiliaries |
| Biomass / biogas | Combustion or digestion with engine/turbine | Feedstock handling, digester temperature and gas management, engine/genset paralleling |
| Geothermal | Steam/brine to turbine or binary cycle | Wellhead control, separator and heat exchanger loops, turbine auxiliaries |
| Battery energy storage (BESS) | Grid support and energy shifting | Site controller, dispatch, thermal management, fire/gas integration |
| Green hydrogen (electrolysis) | Convert surplus power to hydrogen | Electrolyzer skid control, gas purity and pressure management, safety systems |
| Microgrids and hybrid plants | Combined generation, storage, and loads | Microgrid controller, islanding and resynchronization, energy management |

**Controller Roles**

- **Inverter / converter controller:** Fast current and voltage control, synchronization to the grid, MPPT, anti-islanding, and ride-through. Supplied and type-tested by the inverter manufacturer.
- **Turbine controller:** Pitch, yaw, torque, converter coordination, and the safety chain. Supplied by the turbine OEM.
- **Battery Management System (BMS):** Cell and module monitoring, balancing, protection, and SoC/SoH estimation.
- **Power Plant Controller (PPC) / Site controller:** Plant-level control of active power, reactive power, and voltage at the POI.
- **PLC:** Balance-of-plant, trackers, auxiliary systems, protection supervision, and data integration.
- **Protective relay (IED):** Fast electrical protection at the POI, collector feeders, and transformers.
- **SCADA / EMS interface:** Communications to utility control centers and operator monitoring.

---

### System Architecture

(svg_diagram) in the title below marks the raw SVG illustration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 380" width="960" height="380" font-family="sans-serif" font-size="12">
<title>Hybrid Renewable Plant Control Overview (svg_diagram)</title>
<text x="480" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Hybrid Renewable Plant Control Overview (svg_diagram)</text>
<rect x="20" y="60" width="150" height="64" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="95" y="86" text-anchor="middle" fill="currentColor">PV Arrays</text>
<text x="95" y="104" text-anchor="middle" fill="currentColor">Trackers / Inverters</text>
<rect x="20" y="150" width="150" height="64" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="95" y="176" text-anchor="middle" fill="currentColor">Wind Turbines</text>
<text x="95" y="194" text-anchor="middle" fill="currentColor">Turbine Controllers</text>
<rect x="20" y="240" width="150" height="64" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="95" y="266" text-anchor="middle" fill="currentColor">Battery Storage</text>
<text x="95" y="284" text-anchor="middle" fill="currentColor">BMS / PCS</text>
<line x1="170" y1="92" x2="260" y2="92" stroke="currentColor" stroke-width="3" />
<line x1="170" y1="182" x2="260" y2="182" stroke="currentColor" stroke-width="3" />
<line x1="170" y1="272" x2="260" y2="272" stroke="currentColor" stroke-width="3" />
<line x1="260" y1="80" x2="260" y2="290" stroke="currentColor" stroke-width="6" />
<text x="260" y="70" text-anchor="middle" fill="currentColor">MV Collector Bus</text>
<line x1="260" y1="182" x2="360" y2="182" stroke="currentColor" stroke-width="3" />
<circle cx="385" cy="174" r="16" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="401" cy="190" r="16" fill="none" stroke="currentColor" stroke-width="2" />
<text x="392" y="226" text-anchor="middle" fill="currentColor">Main Transformer</text>
<line x1="417" y1="182" x2="520" y2="182" stroke="currentColor" stroke-width="3" />
<rect x="470" y="168" width="14" height="28" fill="none" stroke="currentColor" stroke-width="2" />
<text x="477" y="214" text-anchor="middle" fill="currentColor">POI Breaker</text>
<line x1="520" y1="182" x2="600" y2="182" stroke="currentColor" stroke-width="3" />
<text x="640" y="186" text-anchor="middle" fill="currentColor">Grid / POI</text>
<rect x="320" y="50" width="240" height="64" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="440" y="76" text-anchor="middle" fill="currentColor">Power Plant Controller (PPC)</text>
<text x="440" y="96" text-anchor="middle" fill="currentColor">P / Q / V / Ramp / Frequency Response</text>
<rect x="720" y="50" width="220" height="64" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="830" y="76" text-anchor="middle" fill="currentColor">Utility Control Center</text>
<text x="830" y="96" text-anchor="middle" fill="currentColor">DNP3 / IEC 60870-5-104</text>
<rect x="720" y="250" width="220" height="64" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="830" y="276" text-anchor="middle" fill="currentColor">Plant SCADA / Historian</text>
<text x="830" y="296" text-anchor="middle" fill="currentColor">Forecast / Weather Data</text>
<line x1="560" y1="82" x2="720" y2="82" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="320" y1="82" x2="95" y2="82" stroke="currentColor" stroke-dasharray="5,4" opacity="0" />
<line x1="440" y1="114" x2="440" y2="150" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="440" y1="150" x2="95" y2="150" stroke="currentColor" stroke-dasharray="5,4" opacity="0" />
<line x1="440" y1="114" x2="440" y2="130" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="600" y1="282" x2="720" y2="282" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="440" y1="130" x2="600" y2="130" stroke="currentColor" stroke-dasharray="5,4" />
<line x1="600" y1="130" x2="600" y2="282" stroke="currentColor" stroke-dasharray="5,4" />

<text x="480" y="350" text-anchor="middle" fill="currentColor">Solid = power path Dashed = control / data network (PPC measures at POI and sends set points to inverters, turbines, BESS)</text>

</svg>

#### Layered Control Architecture

```mermaid
flowchart TD
    subgraph UTIL["Utility / Grid Operator"]
        EMS["EMS / SCADA / Dispatch"]
    end
    subgraph SEC["Security Perimeter"]
        FW["Firewall / VPN / Access Gateway"]
    end
    subgraph PLANT["Plant Level"]
        PPC["Power Plant Controller"]
        SCADA["Plant SCADA / HMI / Historian"]
        FCST["Forecast and Weather Interface"]
        RELAY["POI Protection Relays"]
        METER["Revenue and Control Meters"]
    end
    subgraph AREA["Area / Block Level"]
        DAQ["Data Loggers / Gateways"]
        PLC["Balance-of-Plant PLCs"]
        TRK["Tracker Controllers"]
    end
    subgraph DEV["Device Level"]
        INV["PV Inverters"]
        WTG["Wind Turbine Controllers"]
        BESS["BMS / PCS"]
    end
    EMS <-->|"DNP3 / IEC 60870-5-104"| FW
    FW <--> PPC
    FW <--> SCADA
    FCST --> PPC
    METER -->|"POI P, Q, V, f"| PPC
    RELAY --> PPC
    PPC -->|"P, Q, PF, V set points (Modbus / SunSpec / IEC 61850 / vendor API)"| DAQ
    DAQ <--> INV
    DAQ <--> WTG
    DAQ <--> BESS
    PLC <--> TRK
    PLC <--> DAQ
    SCADA <--> PPC
```

**Key Points**

- The PPC closes a feedback loop on POI measurements and distributes set points to many devices, so communication latency and update rates directly affect compliance with grid code response times.
- Plant-level protection (POI relays, collector feeder relays, transformer protection) is separate from the PPC.
- Utility-facing communications and set point authority are tightly controlled, usually with defined local/remote control hierarchy and fallback behavior.

---

### Grid Interconnection and Standards

This list is representative. Applicability depends on jurisdiction, voltage level, and the interconnection agreement.

| Domain | Standard / Code | Relevance |
| --- | --- | --- |
| Inverter-based resources (bulk power system) | IEEE 2800 | Interconnection and interoperability performance requirements |
| Distributed resources | IEEE 1547 / IEEE 1547.1, UL 1741 | Interconnection, ride-through, anti-islanding, and testing for distributed resources |
| Grid codes (examples) | Utility-specific, NERC Reliability Standards, ENTSO-E network codes, national codes | Voltage and frequency ride-through, reactive capability, ramp limits |
| Wind turbines | IEC 61400 series | Design, safety, power performance, communications (IEC 61400-25) |
| PV systems | IEC 62109 (inverter safety), IEC 61727, IEC 61724 (monitoring) | Safety, interface, and performance monitoring |
| Solar power plant installation | NFPA 70 (NEC) Articles 690 and 705, IEC 60364-7-712 | Installation requirements |
| Battery energy storage | NFPA 855, UL 9540, UL 9540A, IEC 62933 | Installation safety, fire testing, system requirements |
| Hydrogen systems | ISO 22734, NFPA 2, IEC 62282 | Electrolyzers and hydrogen technologies |
| Communications | IEEE 1815 (DNP3), IEC 60870-5-104, IEC 61850, SunSpec Modbus, IEEE 2030.5 | Utility and device integration |
| Cybersecurity | IEC 62443, NERC CIP, NIST SP 800-82, IEC 62351 | OT security and secure protocols |
| Functional safety | IEC 61508, IEC 61511, IEC 62061, ISO 13849 | Safety functions in turbines, electrolyzers, and machinery |
| Time synchronization | IEEE 1588, IEC 60870-5 time services, NTP | Event correlation and measurement |
| PLC programming | IEC 61131-3 | LD, FBD, ST, SFC |

---

### Solar PV Plant Control

#### Plant Structure

A utility-scale PV plant comprises PV modules in strings, combiner boxes (or string inverters), inverters, medium-voltage transformers, a collector system, a main substation transformer, and the POI. Single-axis trackers are common in utility-scale plants.

#### Maximum Power Point Tracking (MPPT)

The inverter or DC optimizer performs MPPT to maximize power. A common algorithm is Perturb and Observe (P&O): the voltage reference is perturbed, and if power increases, the perturbation continues in the same direction. PLCs normally monitor MPPT performance (for example, comparing actual to expected power) rather than perform it.

**Performance Ratio**

$$PR = \frac{E_{AC} / P_{STC}}{H_{POA} / G_{STC}}$$

where $E_{AC}$ is delivered AC energy, $P_{STC}$ is nameplate DC capacity at standard test conditions, $H_{POA}$ is plane-of-array insolation, and $G_{STC} = 1000\ \text{W/m}^2$. Monitoring PR over time helps detect soiling, shading, and equipment faults.

#### Single-Axis Tracker Control

Trackers rotate modules to follow the sun. Common control modes:

| Mode | Description |
| --- | --- |
| Astronomical tracking | Rotation angle computed from time, date, and site coordinates |
| Backtracking | Reduces tracker angle at low sun to avoid row-to-row shading |
| Stow (wind) | Moves to a safe angle (often flat or a manufacturer-defined position) at high wind speed |
| Stow (snow, hail) | Tilt to shed snow or protect modules from hail, per site strategy |
| Maintenance / cleaning | Manual or sequenced positioning |

Wind stow commonly uses an anemometer average and gust values with hysteresis, so trackers do not oscillate between stow and track. Thresholds come from the tracker manufacturer.

**Example: Tracker Wind Stow Supervisor**

```pascal
FUNCTION_BLOCK FB_TrackerStow
VAR_INPUT
    WindAvg_mps      : REAL;   // 10-minute average wind speed
    WindGust_mps     : REAL;   // Gust value (for example 3 s)
    SensorValid      : BOOL;   // Anemometer data good quality
    StowAvgLimit     : REAL := 15.0;    // Illustrative; per manufacturer
    StowGustLimit    : REAL := 20.0;    // Illustrative; per manufacturer
    ResumeAvgLimit   : REAL := 11.0;    // Hysteresis threshold to resume
    ResumeHoldTime   : TIME := T#10m;   // Wind must stay low this long
    ManualStow       : BOOL;
    ResetCmd         : BOOL;
END_VAR
VAR_OUTPUT
    StowCmd          : BOOL;
    AlarmWindStow    : BOOL;
END_VAR
VAR
    tResume          : TON;
    StowLatched      : BOOL;
END_VAR

// Stow triggers: high average, high gust, manual command, or loss of wind data (fail-safe)
IF ManualStow
   OR (SensorValid AND (WindAvg_mps >= StowAvgLimit OR WindGust_mps >= StowGustLimit))
   OR NOT SensorValid THEN
    StowLatched := TRUE;
END_IF;

// Resume only after wind stays below the lower threshold for the hold time
tResume(IN := StowLatched AND SensorValid AND NOT ManualStow
              AND (WindAvg_mps <= ResumeAvgLimit)
              AND (WindGust_mps < StowGustLimit),
        PT := ResumeHoldTime);

IF tResume.Q THEN
    StowLatched := FALSE;
END_IF;

StowCmd := StowLatched;
AlarmWindStow := StowLatched;
```

**Notes**

- The block treats invalid wind data as a stow condition. Whether to stow on sensor loss, or fall back to redundant sensors, depends on the site's design basis. Use multiple anemometers with voting where the risk justifies it.
- `ResetCmd` is declared to show where an operator reset could be added if the project requires manual reset after stow. Behavior varies by project specification.

#### Inverter Supervision and Curtailment

PLC or PPC logic commonly handles:

- Aggregated inverter availability and alarms
- Curtailment commands from the utility or market
- Export limiting for behind-the-meter systems
- Daily start and stop based on irradiance or inverter status
- Night-time reactive power capability (STATCOM mode) where supported by inverters and permitted by the interconnection agreement

---

### Wind Plant Control

#### Turbine Control Concepts

Modern variable-speed wind turbines use:

- **Pitch control:** Adjusts blade angle to regulate power above rated wind speed and for aerodynamic braking.
- **Torque control:** Controls generator torque via the converter to track optimal tip-speed ratio below rated wind speed.
- **Yaw control:** Aligns the nacelle with the wind direction.
- **Converter control:** Handles grid-side and machine-side power conversion with fault ride-through.
- **Safety chain:** A hardwired safety circuit (overspeed, emergency stop, vibration, and other conditions) that can trigger blade feathering and braking independently of normal control.

#### Operating Regions

| Region | Wind Speed | Control Objective |
| --- | --- | --- |
| Below cut-in | Low | Idle or stopped |
| Region 2 (partial load) | Cut-in to rated | Maximize power capture (optimal $\lambda$, pitch at optimal) |
| Region 3 (full load) | Rated to cut-out | Hold rated power by pitching blades |
| Above cut-out | High | Shutdown (feather and brake) |

Typical turbine speeds and thresholds vary by model, so the OEM's parameters apply.

#### Yaw Control Logic

Yaw alignment uses a wind vane signal averaged over time, with a dead band to avoid constant motion. A typical structure:

1. Filter the wind direction and compute the yaw error $\Delta\psi$.
2. If $|\Delta\psi|$ exceeds a threshold for a confirmation time, start yaw in the direction that reduces error.
3. Stop yawing when the error is within a tighter threshold.
4. Track accumulated cable twist and perform untwisting when limits are reached.

**Example: Yaw Error Hysteresis Controller**

```pascal
FUNCTION_BLOCK FB_YawControl
VAR_INPUT
    YawError_deg   : REAL;     // Filtered wind direction minus nacelle heading, wrapped to -180..180
    Enable         : BOOL;
    DataValid      : BOOL;
    StartThreshold : REAL := 8.0;       // Illustrative; deg
    StopThreshold  : REAL := 2.0;       // Illustrative; deg
    StartDelay     : TIME := T#30s;
    TwistCount_deg : REAL;     // Accumulated nacelle rotation since neutral
    TwistLimit_deg : REAL := 720.0;     // Illustrative
END_VAR
VAR_OUTPUT
    YawCW          : BOOL;
    YawCCW         : BOOL;
    UntwistRequest : BOOL;
END_VAR
VAR
    tStart         : TON;
    Yawing         : BOOL;
END_VAR

tStart(IN := Enable AND DataValid AND (ABS(YawError_deg) > StartThreshold),
       PT := StartDelay);

IF NOT Enable OR NOT DataValid THEN
    Yawing := FALSE;
ELSIF tStart.Q THEN
    Yawing := TRUE;
ELSIF ABS(YawError_deg) <= StopThreshold THEN
    Yawing := FALSE;
END_IF;

YawCW  := Yawing AND (YawError_deg > 0.0);
YawCCW := Yawing AND (YawError_deg < 0.0);

UntwistRequest := ABS(TwistCount_deg) >= TwistLimit_deg;
```

**Notes**

- Real yaw systems add yaw brake sequencing, motor current monitoring, and constraints during high wind or turbine shutdown.
- The turbine OEM's control software normally owns yaw logic. This pattern illustrates the structure for custom or retrofit systems.

#### Wind Farm Controller

Wind farm controllers perform:

- **Active power control:** Curtailment and ramp-rate limiting at the POI by sending power limits to turbines.
- **Reactive power / voltage control:** Q or PF set points, or voltage regulation at the POI.
- **Frequency response:** Reduced active power in response to over-frequency, and where permitted, increased power in response to under-frequency (requires headroom).
- **Wake and noise management:** Sector management and curtailment for noise, shadow flicker, or bird/bat protection programs.
- **Ice and temperature management:** Ice detection shutdown and blade heating coordination.

---

### Hydroelectric and Pumped Storage

Hydroelectric plants follow the generation patterns of unit sequencing, governor interface, and synchronization, with renewable-specific considerations:

- **Run-of-river:** Output follows river flow with limited storage. Controllers enforce minimum environmental flow releases and rate-of-change limits on downstream water level.
- **Reservoir and storage plants:** Dispatch is coordinated with reservoir level, inflow forecasts, and market or grid requirements.
- **Pumped storage:** Units operate as generators or pumps. PLC sequences handle mode changes (generating, pumping, synchronous condenser), starting methods for pump-turbines (for example, static frequency converters), and valve and gate sequencing.

**Typical Hydro Water Level Control (Forebay)**

Maintain a forebay level set point by adjusting unit flow or spillway gates. A PID or cascaded loop uses level error, with feed-forward on upstream inflow where measured. Gate rate-of-change limits protect downstream environments and structures.

---

### Biomass, Biogas, and Geothermal

#### Biomass and Biogas

- **Anaerobic digester control:** Temperature (mesophilic or thermophilic range), feed scheduling, mixing, pH and gas production monitoring, and gas holder pressure management.
- **Biogas conditioning:** H₂S removal, moisture removal, compression, and flow metering.
- **Gas engine / CHP:** Genset controller handles engine start, synchronization, and protection, while a PLC coordinates gas supply, heat recovery loops, flare control, and plant interlocks.
- **Combustion units:** Burner and boiler management follow applicable combustion safety standards (for example, NFPA 85 for boilers). Flame safeguard and fuel trip functions are implemented with certified safety devices.

**Biogas Hazards:** Biogas is flammable and contains toxic H₂S, so hazardous area classification and gas detection are fundamental.

#### Geothermal

- Wellhead pressure and flow control with separators and steam or brine handling.
- Binary cycle plants: organic working fluid loops, air-cooled condensers, and turbine controls.
- Scaling and corrosion monitoring.
- H₂S monitoring and abatement systems.

---

### Battery Energy Storage System Control

#### Architecture

A BESS consists of battery racks (cells, modules), a BMS, a Power Conversion System (PCS), thermal management, fire detection and suppression, and a site controller that interfaces with the PPC or EMS.

#### Dispatch Modes

| Mode | Purpose |
| --- | --- |
| Peak shaving | Discharge during peak demand to reduce demand charges |
| Energy arbitrage | Charge at low prices, discharge at high prices |
| Frequency regulation | Respond to frequency deviations or regulation signals |
| Renewable smoothing / ramp control | Reduce rapid PV or wind output changes |
| Capacity firming | Hold committed output despite renewable variability |
| Backup / islanding | Support critical loads during outages |
| Voltage support | Reactive power injection or absorption |

#### State Machine

```mermaid
stateDiagram-v2
    [*] --> OFF
    OFF --> PRECHARGE : Start command, BMS ready, no faults
    PRECHARGE --> STANDBY : DC bus precharge complete, contactors closed
    STANDBY --> CHARGING : Charge request, SoC below max
    STANDBY --> DISCHARGING : Discharge request, SoC above min
    CHARGING --> STANDBY : Request removed or SoC high limit
    DISCHARGING --> STANDBY : Request removed or SoC low limit
    STANDBY --> OFF : Stop command
    PRECHARGE --> FAULT : Timeout or BMS fault
    STANDBY --> FAULT : Protection event
    CHARGING --> FAULT : Protection event
    DISCHARGING --> FAULT : Protection event
    FAULT --> OFF : Reset after conditions clear
```

#### Power Limit Derating

The BMS provides charge and discharge power limits that vary with temperature, SoC, and cell conditions. The site controller applies the most restrictive limit from all sources.

**Example: Storage Setpoint Limiter**

```pascal
FUNCTION_BLOCK FB_BESSSetpointLimiter
VAR_INPUT
    P_Request_kW        : REAL;   // Positive = discharge, negative = charge
    BMS_MaxDischarge_kW : REAL;   // BMS-provided limit (>= 0)
    BMS_MaxCharge_kW    : REAL;   // BMS-provided limit (>= 0, magnitude)
    PCS_Rated_kW        : REAL;   // PCS rating
    SoC_Pct             : REAL;
    SoC_Min_Pct         : REAL := 10.0;   // Illustrative operating window
    SoC_Max_Pct         : REAL := 95.0;
    DataValid           : BOOL;
    Enable              : BOOL;
END_VAR
VAR_OUTPUT
    P_Set_kW            : REAL;
    LimitedBySoC        : BOOL;
    LimitedByBMS        : BOOL;
END_VAR
VAR
    MaxDis              : REAL;
    MaxChg              : REAL;
END_VAR

LimitedBySoC := FALSE;
LimitedByBMS := FALSE;

IF NOT (Enable AND DataValid) THEN
    P_Set_kW := 0.0;                        // Fail-safe: no power command on bad data
ELSE
    MaxDis := MIN(BMS_MaxDischarge_kW, PCS_Rated_kW);
    MaxChg := MIN(BMS_MaxCharge_kW, PCS_Rated_kW);

    // SoC window overrides
    IF SoC_Pct <= SoC_Min_Pct THEN
        MaxDis := 0.0;
        LimitedBySoC := TRUE;
    END_IF;
    IF SoC_Pct >= SoC_Max_Pct THEN
        MaxChg := 0.0;
        LimitedBySoC := TRUE;
    END_IF;

    P_Set_kW := P_Request_kW;
    IF P_Set_kW > MaxDis THEN
        P_Set_kW := MaxDis;
        LimitedByBMS := TRUE;
    END_IF;
    IF P_Set_kW < -MaxChg THEN
        P_Set_kW := -MaxChg;
        LimitedByBMS := TRUE;
    END_IF;
END_IF;
```

**Notes**

- The BMS is the authority for cell protection. The site controller must never command beyond BMS limits, and it must respond to BMS fault and warning states.
- Lithium-ion systems require integration with fire detection, ventilation, and suppression according to NFPA 855, UL 9540A test data, and the local authority having jurisdiction. Thermal runaway risk drives conservative interlock design, with shutdown and isolation upon off-gas or temperature alarms.
- SoC limits above are illustrative. Operating windows are set from manufacturer warranty and life-cycle considerations.

---

### Power Plant Controller Functions

#### Active Power Control

- **Curtailment:** Limit plant output to a command from the grid operator.
- **Ramp-rate limiting:** Restrict the rate of change of output to a specified MW/min.
- **Frequency response:** Reduce or increase power as a function of frequency deviation.

A common over-frequency droop characteristic reduces power when frequency exceeds a deadband:

$$\Delta P = -\frac{1}{R}\,\frac{(f - f_{db})}{f_{nom}}\,P_{rated} \quad \text{for } f > f_{db}$$

where $R$ is the droop (per-unit, for example 0.05 for 5%), $f_{db}$ is the upper edge of the deadband, and $f_{nom}$ is nominal frequency. Specific droop and deadband values are set by the grid code and the interconnection agreement.

#### Reactive Power and Voltage Control

Three typical modes:

| Mode | Description |
| --- | --- |
| Fixed Q | Constant reactive power set point |
| Fixed power factor | Q tracks P to maintain a set PF |
| Voltage control with droop | Q varies with POI voltage error, as a slope in Q per voltage deviation |

Voltage droop control commonly takes the form

$$Q_{ref} = Q_0 + K_V\,(V_{ref} - V_{meas})$$

limited to the plant's reactive capability curve at the present active power.

#### Control Loop Structure

```mermaid
flowchart LR
    REF["P / Q / V Reference (grid operator or local)"] --> SUM["Error Calculation"]
    MEAS["POI Measurements (meter or relay)"] --> SUM
    SUM --> PI["PI Controller with Anti-windup and Limits"]
    PI --> DIST["Set point Distribution"]
    DIST --> INV["Inverters"]
    DIST --> WT["Turbines"]
    DIST --> BE["Storage"]
    INV --> POI["Plant Output at POI"]
    WT --> POI
    BE --> POI
    POI --> MEAS
```

**Design Considerations**

- **Loop timing:** Total response includes measurement update, PPC scan, network latency, device processing, and device ramp time. Verify the end-to-end response against grid code requirements through commissioning tests.
- **Anti-windup:** Inverters clip at availability limits, so the PI integrator must stop accumulating when set points saturate.
- **Distribution:** Proportional to available capacity, with consideration for inverters that are offline, derated, or in fault.
- **Fallback behavior:** Define behavior on loss of POI measurement, loss of communications to devices, or loss of the utility command signal (for example, hold last, ramp to a safe default, or default to unity power factor).
- **Mode transitions:** Use bumpless transfer between modes (for example, from fixed Q to voltage control).

**Example: Ramp-Rate Limiter**

```pascal
FUNCTION_BLOCK FB_RampLimiter
VAR_INPUT
    Target_kW      : REAL;
    RampUp_kWps    : REAL;      // Maximum increase rate, kW per second
    RampDown_kWps  : REAL;      // Maximum decrease rate, kW per second (can be large for fast reductions)
    CycleTime_s    : REAL;      // Task cycle time in seconds
    Init           : BOOL;      // Initialize output to a measured value
    InitValue_kW   : REAL;
    Enable         : BOOL;
END_VAR
VAR_OUTPUT
    Out_kW         : REAL;
END_VAR
VAR
    Step           : REAL;
    Diff           : REAL;
END_VAR

IF Init THEN
    Out_kW := InitValue_kW;
ELSIF NOT Enable THEN
    Out_kW := Target_kW;               // Pass-through when disabled
ELSE
    Diff := Target_kW - Out_kW;
    IF Diff > 0.0 THEN
        Step := RampUp_kWps * CycleTime_s;
        Out_kW := Out_kW + MIN(Diff, Step);
    ELSE
        Step := RampDown_kWps * CycleTime_s;
        Out_kW := Out_kW - MIN(-Diff, Step);
    END_IF;
END_IF;
```

**Notes**

- Ramp-rate requirements often limit only upward ramps (or both directions) and may be defined over a time window (for example, MW per minute). The ramp limiter must not delay safety or grid-code-mandated reductions, so grid-support reductions (such as over-frequency response or emergency curtailment) normally bypass the up-ramp limit and use the faster down rate.
- Initialize the output to the measured plant output at enable to avoid a step on activation.

**Example: Plant Reactive Power PI with Anti-Windup**

```pascal
FUNCTION_BLOCK FB_PlantQControl
VAR_INPUT
    V_Ref_pu     : REAL;
    V_Meas_pu    : REAL;
    Kp           : REAL := 2.0;      // Illustrative gain, Mvar per pu
    Ki           : REAL := 0.5;      // Illustrative gain, Mvar per pu per second
    Q_Min_Mvar   : REAL;             // From capability curve
    Q_Max_Mvar   : REAL;
    CycleTime_s  : REAL;
    Enable       : BOOL;
    DataValid    : BOOL;
    Q_Hold_Mvar  : REAL;             // Value used when disabled or data invalid
END_VAR
VAR_OUTPUT
    Q_Ref_Mvar   : REAL;
    Saturated    : BOOL;
END_VAR
VAR
    Err          : REAL;
    Integral     : REAL;
    Unlimited    : REAL;
END_VAR

IF NOT (Enable AND DataValid) THEN
    Integral    := Q_Hold_Mvar;      // Track hold value for bumpless re-enable
    Q_Ref_Mvar  := Q_Hold_Mvar;
    Saturated   := FALSE;
ELSE
    Err := V_Ref_pu - V_Meas_pu;
    Unlimited := Kp * Err + Integral;

    IF Unlimited > Q_Max_Mvar THEN
        Q_Ref_Mvar := Q_Max_Mvar;
        Saturated  := TRUE;
        IF Err < 0.0 THEN                          // Integrate only if it unwinds saturation
            Integral := Integral + Ki * Err * CycleTime_s;
        END_IF;
    ELSIF Unlimited < Q_Min_Mvar THEN
        Q_Ref_Mvar := Q_Min_Mvar;
        Saturated  := TRUE;
        IF Err > 0.0 THEN
            Integral := Integral + Ki * Err * CycleTime_s;
        END_IF;
    ELSE
        Q_Ref_Mvar := Unlimited;
        Saturated  := FALSE;
        Integral   := Integral + Ki * Err * CycleTime_s;
    END_IF;
END_IF;
```

**Notes**

- The gains above are illustrative. Real tuning accounts for network strength (short-circuit ratio), inverter response, and communication delay, and it is verified with grid code compliance studies and commissioning tests.
- Integral clamping (conditional integration) is one common anti-windup technique. Back-calculation is another.

---

### Hydrogen and Power-to-X Systems

Electrolyzers use surplus renewable electricity to split water into hydrogen and oxygen. Common technologies include alkaline, Proton Exchange Membrane (PEM), and solid oxide.

**Overall Water Electrolysis Reaction**

$$2\,H_2O \rightarrow 2\,H_2 + O_2$$

**Specific energy** is on the order of 50 to 55 kWh per kg of hydrogen for commercial electrolyzers at system level [Inference: varies widely by technology, load, and system boundary].

#### PLC Roles

- Skid sequencing: start-up, ramp, hot standby, and shutdown.
- Water treatment and supply (deionized water quality).
- Gas separation, purification, drying, and compression control.
- Pressure and temperature control of stacks.
- Purity monitoring, especially hydrogen-in-oxygen and oxygen-in-hydrogen, with trips at low thresholds below the lower flammability limit.
- Integration with a renewable plant: following available power, ramp limits, and curtailment signals.

#### Safety

Hydrogen has a wide flammability range, very low ignition energy, and is a small, leak-prone molecule. Design considerations include:

- Hazardous area classification and equipment certified for the area.
- Hydrogen gas detection, ventilation, and flame detection.
- Safety Instrumented Functions with independent logic where the risk assessment requires, per IEC 61511 and equipment-specific standards.
- Purge sequences with inert gas before and after operation.
- Pressure relief and vent design.

Electrolyzer packages are typically supplied with an integrated control and safety system, and a plant-level PLC coordinates with it through defined interfaces.

---

### Hybrid Plants and Microgrids

#### Hybrid Plants

Co-located PV, wind, and storage share a POI. The PPC allocates the plant-level targets among resources, with objectives such as:

- Smoothing renewable variability using storage.
- Meeting a committed schedule (firming).
- Limiting total export to the interconnection capacity.
- Prioritizing charging from renewable output (for example, to meet tax or incentive conditions where applicable).

#### Microgrid Controller Functions

| Function | Description |
| --- | --- |
| Islanding detection and transition | Disconnect from the main grid and maintain local supply |
| Grid-forming and grid-following coordination | At least one resource forms voltage and frequency in island mode; others follow |
| Load management | Priority-based load shedding and restoration |
| Resynchronization | Match voltage, frequency, and phase before reconnecting |
| Energy management | Dispatch generation and storage to minimize cost or maximize resilience |

**Notes**

- Islanded operation with high inverter penetration requires grid-forming inverters or synchronous machines for voltage and frequency reference. Inverter-based resources have limited short-circuit current, which affects protection design.
- Protection settings and coordination change between grid-connected and islanded modes, so scheme design must address both.

---

### Forecasting and Energy Management

- **Resource forecasts:** Irradiance, wind speed, and temperature forecasts support scheduling and storage dispatch. Short-term (minutes) forecasting uses sky imagers or lidar for ramp prediction, and day-ahead forecasts use weather models.
- **Availability reporting:** Aggregated plant availability signals are sent to the grid operator.
- **Performance monitoring:** Compare measured to expected production using irradiance or wind data and a power curve model.
- **Curtailment tracking:** Record energy lost to curtailment for compliance and revenue reconciliation.
- **Predictive maintenance:** Analyze inverter, tracker, gearbox, and battery data for early fault detection.

**Wind Power Curve Check (Example Concept)**

Compare the measured turbine power to the manufacturer's power curve $P_{curve}(v)$ at the measured wind speed. A persistent deviation beyond a tolerance band flags underperformance:

$$\epsilon = \frac{P_{measured} - P_{curve}(v)}{P_{rated}}$$

Data must be filtered for curtailment, icing, and sensor faults to avoid false alarms.

---

### Communications and Data Integration

| Protocol / Interface | Typical Use |
| --- | --- |
| Modbus TCP / RTU | Inverters, meters, trackers, weather stations, simple devices |
| SunSpec Modbus | Standardized inverter, storage, and meter models |
| IEEE 2030.5 (SEP 2.0) | Distributed energy resource communication with utilities and aggregators |
| IEC 61850 (including 61850-7-420 for DER) | Substation and DER object models |
| IEC 61400-25 | Wind turbine information model |
| DNP3 / IEC 60870-5-104 | Utility SCADA communications |
| OPC UA | Integration with SCADA, historians, and analytics |
| MQTT (with Sparkplug B) | Lightweight telemetry, cloud and IIoT integration |
| EtherNet/IP, PROFINET | Plant-level control and I/O networks |

**Communication Design Practices**

- **Polling and update rates:** PPC loops often need measurement and set point updates at about one second or faster, and device capabilities vary. Review inverter and turbine communication specifications.
- **Heartbeat and watchdog:** Devices and PPC exchange a heartbeat. On loss, devices revert to a defined local mode (for example, last set point for a limited time, then a safe default).
- **Quality and timestamp handling:** Carry data quality flags and timestamps from devices through to SCADA and the historian.
- **Network architecture:** Fiber-optic collector networks with ring redundancy (RSTP, PRP, or HSR as appropriate), time-synchronized devices, and segmented VLANs for control, monitoring, and engineering traffic.
- **Time synchronization:** GPS-based NTP or PTP for event correlation and grid code reporting.

---

### Protection and Safety

#### Electrical Protection

- POI protection: overcurrent, differential, voltage, frequency, and sync-check functions in dedicated relays.
- Anti-islanding: inverter-based per IEEE 1547 and UL 1741 for distributed resources, with additional utility-required protection or transfer trip where specified.
- DC arc-fault and ground-fault protection in PV systems per applicable codes.
- Rapid shutdown requirements for PV on buildings (for example, NEC 690.12 in North America).

#### Machine and Mechanical Safety

- Wind turbines: independent safety chain, overspeed protection, vibration limits, fire detection, and personnel-safety systems for tower and nacelle work.
- Trackers: wind stow, emergency stop, and lockout points for maintenance.
- Hydro: mechanical overspeed protection, gate emergency closure, and brakes.

#### Process Safety

- Hydrogen and biogas: gas detection, ventilation, hazardous area compliance, and independent shutdown logic.
- BESS: thermal runaway detection, off-gas monitoring, and fire suppression integrated with the design basis.

**Key Points**

- Keep protection and personnel-safety functions independent of the PPC and supervisory PLC logic.
- Safety functions with defined Safety Integrity Level requirements should use certified safety devices and follow IEC 61508 and IEC 61511 lifecycle practices where applicable.

---

### Cybersecurity

Renewable plants are increasingly recognized as critical infrastructure, and in many jurisdictions regulators apply cybersecurity requirements to inverter-based resources and aggregations of distributed assets. Remote vendor access, cloud monitoring, and internet-connected inverters expand the attack surface.

**Controls Aligned with IEC 62443, NERC CIP (where applicable), and NIST SP 800-82**

- **Segmentation:** Separate plant OT networks from corporate IT, vendor connections, and the internet with firewalls and a DMZ. Segment inverter, turbine, and storage networks from one another where practical.
- **Access control:** Role-based access, unique accounts, multi-factor authentication for remote access, and jump hosts.
- **Vendor and cloud connections:** Prefer outbound-initiated, authenticated, encrypted connections. Restrict by source, destination, and time, and log sessions.
- **Device hardening:** Change default credentials, disable unused services, update firmware under change control, and use PLC protection modes.
- **Secure protocols:** Enable TLS or equivalent protections where devices support them, use DNP3 Secure Authentication and IEC 62351 mechanisms for utility links, and use VPN tunnels for WAN links.
- **Monitoring:** Passive OT network monitoring, centralized logs, and alerting on unusual set point changes.
- **Backup and recovery:** Offline backups of PLC, PPC, inverter, and SCADA configurations, with tested restoration.
- **Set point integrity:** Validate range and rate of set points received from remote sources before applying them (see example below).
- **Supply chain:** Verify firmware provenance and manage software bills of materials where available.

**Example: Remote Set point Validation**

```pascal
FUNCTION_BLOCK FB_SetpointValidator
VAR_INPUT
    P_Remote_kW      : REAL;
    P_Min_kW         : REAL := 0.0;
    P_Max_kW         : REAL;           // Plant rated limit
    MaxStep_kW       : REAL;           // Largest allowed jump per update
    LastApplied_kW   : REAL;
    CommHealthy      : BOOL;           // Heartbeat OK
    RemoteEnable     : BOOL;           // Remote control permitted
END_VAR
VAR_OUTPUT
    P_Accepted_kW    : REAL;
    Rejected         : BOOL;
END_VAR

Rejected := FALSE;
P_Accepted_kW := LastApplied_kW;       // Default: hold last applied value

IF CommHealthy AND RemoteEnable THEN
    IF (P_Remote_kW >= P_Min_kW) AND (P_Remote_kW <= P_Max_kW)
       AND (ABS(P_Remote_kW - LastApplied_kW) <= MaxStep_kW) THEN
        P_Accepted_kW := P_Remote_kW;
    ELSE
        Rejected := TRUE;              // Alarm and log out-of-range or excessive step
    END_IF;
END_IF;
```

**Notes**

- Reductions that are required by grid code or safety (for example, emergency curtailment) may need a larger permitted step. Define separate handling for those commands.
- Compliance obligations vary by jurisdiction and plant size. Verify with the compliance organization.

---

### Environmental and Reliability Design

- **Environmental ratings:** Wide temperature ranges, UV exposure, dust, salt fog (offshore and coastal), humidity, and condensation. Select IP and NEMA ratings and conformal coating where needed.
- **Lightning and surge protection:** Wind turbines and open PV fields are lightning-exposed, so apply external and internal lightning protection, surge protective devices on power, signal, and communications lines, and equipotential bonding per IEC 62305 and related standards.
- **Power supply:** Controllers in remote plants need UPS or DC battery backup. Define ride-through for brief outages and a controlled shutdown for long ones.
- **Redundancy:** Redundant PPC, redundant networks, and redundant time sources for plants with strict availability or grid code obligations. Test failover.
- **Maintainability:** Remote diagnostics, firmware management, and spare strategies. Standardized panels and I/O libraries reduce commissioning and repair time.
- **Offshore wind:** Added requirements for marine environment, access limitations, subsea cables, and long communication links.

---

### Lifecycle, Testing, and Documentation

#### Lifecycle Phases

1. **Interconnection studies and requirements:** Short-circuit, power flow, stability, and grid code compliance requirements.
2. **Design:** Single-line diagrams, control philosophy, communications architecture, I/O and point lists, and cybersecurity design.
3. **Engineering:** PLC and PPC logic, HMI and SCADA databases, device configurations, and relay settings.
4. **Factory Acceptance Test (FAT):** Test logic with simulated devices and a plant model.
5. **Site Acceptance Test (SAT) and commissioning:** Device communications checks, set point and response tests, ride-through verification where required, and POI measurement validation.
6. **Compliance testing:** Utility-witnessed tests of active power control, reactive power capability, voltage control, frequency response, and ramp limiting.
7. **Operations and maintenance:** Performance monitoring, firmware and software updates under change control, and periodic testing.
8. **Management of Change (MOC):** Formal approval and re-testing, especially for logic that affects grid code behavior.

#### Test Scenarios

- Step changes in P and Q set points, measuring response time and overshoot at the POI.
- Voltage step and droop response tests.
- Frequency injection (using a simulator or controlled test) to verify frequency response logic.
- Loss of communications to devices and loss of the utility signal.
- Loss of POI measurement.
- Individual inverter, turbine, and battery trip scenarios, verifying redistribution.
- Ramp-rate limiting during cloud transients or wind gusts.
- Cybersecurity tests: unauthorized command attempts, out-of-range set points, and failover.

#### Documentation Set

- Control narrative and functional design specification
- Grid code compliance matrix and test plan
- Single-line diagram and protection coordination study
- I/O list, communications map, and SCADA point list
- Network and time-synchronization architecture
- Alarm philosophy and cause-and-effect tables
- Cybersecurity architecture, asset inventory, and procedures
- Test procedures, results, and as-built records

---

### Common Pitfalls and Best Practices

| Pitfall | Better Practice |
| --- | --- |
| Putting fast inverter control in the PLC | Leave current control, PLL, and ride-through in the inverter; use the PLC for supervision and set points |
| Ignoring communication latency in PPC loops | Measure end-to-end latency and tune the loop for it |
| Integrator windup when inverters saturate | Use anti-windup and feed back actual device availability |
| No defined behavior on loss of communications | Define and test fallback states for every link |
| Invalid sensor data driving control | Carry quality flags and apply fail-safe handling |
| Tracker stow logic without hysteresis | Use averaged and gust thresholds with hold-time hysteresis |
| Trusting a single wind sensor for stow | Use redundant sensors and voting where risk warrants |
| Exceeding BMS limits from the site controller | Always apply the most restrictive of BMS, PCS, and grid limits |
| Treating BESS fire safety as an afterthought | Integrate detection, ventilation, and suppression into the design basis early |
| Unvalidated remote set points | Range, rate, and authority checks with logging |
| Uncontrolled vendor remote access | MFA, jump hosts, time-limited and monitored sessions |
| Setting changes without compliance review | Route changes through MOC and re-run grid code tests |
| Poor time synchronization | Use GPS-based time and monitor time quality |
| Ignoring curtailment and availability reporting needs | Design data capture for reporting from the start |

**Conclusion**

PLCs in renewable energy systems provide plant-level coordination, balance-of-plant automation, tracker and auxiliary control, storage dispatch, hydrogen and biogas process control, and secure data integration, while inverters, turbine controllers, battery management systems, and protective relays retain the fast and safety-critical functions. Successful designs respect this division of responsibilities, measure and control at the point of interconnection with attention to latency and saturation, define safe behavior for every failure mode, and follow grid code, safety, and cybersecurity requirements throughout the lifecycle. All thresholds, gains, timings, and structures above are illustrative, and real projects must be derived from interconnection studies, equipment manufacturer documentation, applicable codes, and utility requirements.

**Next Steps**

- Study grid code requirements (for example, IEEE 2800, IEEE 1547, and regional codes) for ride-through, reactive capability, and frequency response.
- Practice building IEC 61131-3 libraries for PPC functions, ramp limiters, anti-windup PI controllers, and set point validators.
- Explore SunSpec Modbus, IEEE 2030.5, and IEC 61850-7-420 device integration.
- Review NFPA 855 and UL 9540A fundamentals for battery storage safety design.
- Analyze hybrid plant dispatch strategies and microgrid islanding scenarios.

**Related Topics**

- Power Generation and Substations
- Inverter-Based Resource Grid Integration and Ride-Through
- Battery Energy Storage System Controls and Safety
- Wind Turbine Control Systems
- Solar Tracker and Plant Monitoring Systems
- Microgrid Controllers and Energy Management
- Green Hydrogen and Electrolyzer Controls
- SCADA, Historians, and Forecasting Integration
- Industrial Cybersecurity (IEC 62443, NERC CIP)
- Hazardous Area Classification for Biogas and Hydrogen Systems
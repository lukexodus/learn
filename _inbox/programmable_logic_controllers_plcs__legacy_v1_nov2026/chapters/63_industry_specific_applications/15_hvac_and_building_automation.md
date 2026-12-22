## HVAC and Building Automation


### Overview

HVAC (Heating, Ventilation, and Air Conditioning) systems condition indoor air for comfort, process requirements, and safety. Building automation (a Building Automation System, or BAS) coordinates HVAC with lighting, metering, access, and life-safety interfaces. In this domain, a PLC (Programmable Logic Controller) acts as the automation-level controller. It reads temperature, pressure, flow, and status signals, executes control loops and sequences, drives actuators, and exchanges data with supervisory systems.

HVAC control differs from discrete manufacturing control:

- **Slow, thermally lagged processes.** Time constants range from seconds (duct pressure) to hours (building mass).
- **Modulating (analog) control dominates.** PID loops, reset schedules, and staging logic matter more than interlocks.
- **Safety is layered.** Freeze, smoke, and high-pressure protections are typically hardwired and independent of software.
- **Energy and comfort are the main performance metrics**, alongside uptime.
- **Open building protocols** (BACnet, Modbus, KNX, LonWorks) are standard for integration.

**Key Points**

- A PLC-based HVAC system consists of field devices (sensors, actuators, drives), an I/O layer, control logic (loops and sequences), and a supervisory/communications layer.
- The core control tasks are start/stop sequencing, modulating loops (temperature, pressure, flow, humidity), equipment staging, reset strategies, scheduling, alarming, and trending.
- Safeties (freezestat, smoke, high-limit) should be hardwired or independently certified. The PLC monitors them but does not replace them.
- The code in this document is illustrative. Behavior varies by PLC platform, compiler, scan-cycle configuration, and site conditions, and it must be validated in simulation and commissioning.

---

### Role of PLCs in Building Automation

Dedicated BAS controllers (often called DDC, Direct Digital Control, controllers) and PLCs overlap. Each has typical strengths.

| Aspect | PLC | Dedicated BAS/DDC Controller |
| --- | --- | --- |
| Programming | IEC 61131-3 (LD, FBD, ST, SFC, IL) | Vendor graphical/block tools, sometimes IEC 61131-3 |
| Native HVAC libraries | Optional/vendor add-ons | Built-in (schedules, trends, alarms, BACnet objects) |
| Native BACnet | Often via add-on library or gateway; varies by vendor | Typically native, listed by BACnet Testing Laboratories (BTL) |
| I/O flexibility | Very high (analog, RTD, thermocouple, high-speed, safety) | Optimized for HVAC point types (thermistor, 0–10 V, triac) |
| Typical use | Central plants, industrial/process HVAC, cleanrooms, data centers, integration with production | Commercial AHUs, VAVs, fan coils, zone control |
| Robustness | Industrial-grade, redundancy options | Varies by product line |
| Cost per point | Higher for small zones | Lower for large numbers of simple zones |

PLCs are a strong choice when HVAC is tied to process or production (pharmaceutical, semiconductor, food, manufacturing), when large industrial/central plants need deterministic logic and redundancy, or when one platform must unify HVAC with other plant control.

---

### HVAC Fundamentals for Control Engineers

#### Psychrometric Basics

Air conditions are described by dry-bulb temperature ($T_{db}$), wet-bulb temperature ($T_{wb}$), relative humidity (RH), humidity ratio ($W$), and enthalpy ($h$). In IP units, the enthalpy of moist air is approximately:

$$h = 0.240\,T + W\,(1061 + 0.444\,T)$$

where $T$ is in °F, $W$ is lb water per lb dry air, and $h$ is in BTU/lb of dry air.

Control-relevant processes include sensible heating/cooling (temperature changes, $W$ constant), cooling with dehumidification (coil surface below dew point), humidification (steam or adiabatic), and mixing of return and outdoor air.

#### Heat Transfer Equations

Sensible heat transfer in air (IP, standard air):

$$Q_s = 1.08 \times CFM \times \Delta T$$

where $Q_s$ is in BTU/h, airflow in CFM, and $\Delta T$ in °F. In SI:

$$Q = \rho\,\dot{V}\,c_p\,\Delta T$$

with $\rho \approx 1.2$ kg/m³ and $c_p \approx 1.006$ kJ/(kg·K).

Water-side heat transfer (IP):

$$Q = 500 \times GPM \times \Delta T$$

Cooling capacity in tons ($1\ \text{ton} = 12{,}000\ \text{BTU/h} \approx 3.517\ \text{kW}$):

$$\text{Tons} = \frac{GPM \times \Delta T}{24}$$

Mixed-air temperature for outdoor-air fraction $f_{oa}$ (ideal mixing):

$$T_{ma} = f_{oa}\,T_{oa} + (1 - f_{oa})\,T_{ra}$$

Rearranged, this gives an estimate of the outdoor-air fraction from three temperatures:

$$f_{oa} = \frac{T_{ra} - T_{ma}}{T_{ra} - T_{oa}}$$

This estimate becomes unreliable when $T_{ra} \approx T_{oa}$ and when mixing is stratified.

**Example**

An AHU supplies 10,000 CFM at 55 °F to a room at 75 °F:

$$Q_s = 1.08 \times 10000 \times 20 = 216{,}000\ \text{BTU/h} = 18\ \text{tons}$$

With a 12 °F chilled-water $\Delta T$, the required flow is $GPM = \frac{18 \times 24}{12} = 36$ GPM.

#### Fan and Pump Affinity Laws

For a fixed system, flow, pressure, and power scale with speed $N$:

$$\frac{Q_2}{Q_1} = \frac{N_2}{N_1}, \qquad \frac{P_2}{P_1} = \left(\frac{N_2}{N_1}\right)^2, \qquad \frac{W_2}{W_1} = \left(\frac{N_2}{N_1}\right)^3$$

Reducing fan speed to 80% ideally cuts power to $0.8^3 = 0.512$, or about 51%. Real savings are lower where static-pressure setpoints, minimum speeds, and system effects intervene. This is why variable-frequency drives (VFDs) are central to HVAC energy savings.

#### Airflow Measurement

For a pitot or averaging flow station, velocity from velocity pressure $VP$ (in. w.g.) in standard air is:

$$V = 4005\sqrt{VP}\ \ \text{(fpm)}$$

and $CFM = V \times A$. VAV (Variable Air Volume) box controllers use a K-factor to convert a differential pressure to flow: $Q = K\sqrt{\Delta P}$.

#### Ventilation and Indoor Air Quality

The ASHRAE 62.1 ventilation rate procedure computes the breathing-zone outdoor airflow:

$$V_{bz} = R_p P_z + R_a A_z$$

where $R_p$ is the per-person rate, $P_z$ the zone population, $R_a$ the per-area rate, and $A_z$ the zone floor area. Zone air distribution effectiveness $E_z$ gives $V_{oz} = V_{bz}/E_z$.

For CO₂-based demand-controlled ventilation, the steady-state indoor concentration is approximately:

$$C_{ss} = C_o + \frac{N \times 10^{6}}{V_o}$$

where $N$ is the per-person CO₂ generation rate (about 0.0052 L/s for sedentary adults) and $V_o$ is the outdoor airflow per person in L/s. At 10 L/s per person, the rise is about 520 ppm over outdoor. Typical design practice treats a rise of roughly 700 ppm over outdoor as a rule-of-thumb proxy for acceptable ventilation, but the applicable code or project specification governs.

---

### Equipment and Control Objectives

| Equipment | Primary Controlled Variables | Typical Actuators |
| --- | --- | --- |
| Air Handling Unit (AHU) | Supply air temperature, duct static pressure, mixed air, outdoor air, humidity | Heating/cooling valves, OA/RA/EA dampers, supply/return fan VFDs |
| Rooftop Unit (RTU) | Supply/space temperature, ventilation | Compressor stages, gas/electric heat stages, economizer, fan |
| VAV Terminal Box | Zone temperature, airflow | Airflow damper, reheat valve or electric heat |
| Fan Coil Unit (FCU) | Zone temperature | Valves, fan speed, electric heat |
| Chiller Plant | Chilled-water supply temp, flow, differential pressure | Chillers, pumps, bypass valve, tower fans |
| Boiler/Hot-Water Plant | Hot-water supply temperature, return temperature | Burner firing rate, pumps, mixing valves |
| Cooling Tower | Condenser-water supply temperature | Fan VFD/stages, bypass valve, basin heater |
| Heat Pump/VRF | Zone temperature, refrigerant conditions | Compressor, reversing valve, EEV (typically internal controls) |
| Energy/Heat Recovery Ventilator | Exhaust/supply temperature, frost protection | Wheel speed, bypass dampers |
| Humidifier/Dehumidifier | Relative humidity | Steam valve, dehumidification coil/reheat |

---

### Building Automation Architecture

BAS architectures are commonly organized in three tiers (management, automation, field), plus the controlled equipment.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 500" width="820" height="500" role="img" aria-labelledby="bas-title">
<title id="bas-title">Three-Tier BAS Architecture (svg_diagram)</title>
<rect x="0" y="0" width="820" height="500" fill="#ffffff" stroke="#cccccc" />
<text x="410" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#111111">Three-Tier BAS Architecture (svg_diagram)</text>
<rect x="30" y="45" width="760" height="95" rx="8" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="45" y="66" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Management Level</text>
<rect x="50" y="85" width="210" height="42" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="155" y="111" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Operator Workstation / Web UI</text>
<rect x="300" y="85" width="210" height="42" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="405" y="111" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">BMS / SCADA Server</text>
<rect x="550" y="85" width="220" height="42" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="660" y="111" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Historian / Analytics / FDD</text>
<line x1="410" y1="140" x2="410" y2="180" stroke="#333333" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="422" y="165" font-family="sans-serif" font-size="12" fill="#111111">BACnet/IP, OPC UA, MQTT, Modbus TCP</text>
<rect x="30" y="180" width="760" height="95" rx="8" fill="#e6f4ea" stroke="#3c8d5a" />
<text x="45" y="201" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Automation Level</text>
<rect x="50" y="220" width="150" height="42" rx="5" fill="#ffffff" stroke="#3c8d5a" />
<text x="125" y="246" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">AHU PLC</text>
<rect x="225" y="220" width="170" height="42" rx="5" fill="#ffffff" stroke="#3c8d5a" />
<text x="310" y="246" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Central Plant PLC</text>
<rect x="420" y="220" width="170" height="42" rx="5" fill="#ffffff" stroke="#3c8d5a" />
<text x="505" y="246" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Zone / VAV Controllers</text>
<rect x="615" y="220" width="155" height="42" rx="5" fill="#ffffff" stroke="#3c8d5a" />
<text x="692" y="246" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Protocol Gateway</text>
<line x1="410" y1="275" x2="410" y2="315" stroke="#333333" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="422" y="300" font-family="sans-serif" font-size="12" fill="#111111">Hardwired I/O, MS/TP, Modbus RTU, IO-Link</text>
<rect x="30" y="315" width="760" height="95" rx="8" fill="#fff4e5" stroke="#c77700" />
<text x="45" y="336" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Field Level</text>
<rect x="50" y="355" width="190" height="42" rx="5" fill="#ffffff" stroke="#c77700" />
<text x="145" y="381" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Sensors (T, RH, CO2, dP)</text>
<rect x="260" y="355" width="200" height="42" rx="5" fill="#ffffff" stroke="#c77700" />
<text x="360" y="381" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Actuators (valves, dampers)</text>
<rect x="480" y="355" width="150" height="42" rx="5" fill="#ffffff" stroke="#c77700" />
<text x="555" y="381" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">VFDs / Starters</text>
<rect x="650" y="355" width="120" height="42" rx="5" fill="#ffffff" stroke="#c77700" />
<text x="710" y="381" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Energy Meters</text>
<line x1="410" y1="410" x2="410" y2="430" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="30" y="430" width="760" height="55" rx="8" fill="#f3e8ff" stroke="#7a4fa3" />
<text x="45" y="447" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Controlled Equipment</text>
<text x="410" y="471" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">AHUs / RTUs | Chillers / Boilers | Pumps / Fans / Towers | VAV Zones</text>
</svg>

Architecture notes:

- **Management level:** Human interface, long-term trending, reporting, remote access, and analytics. It is typically on an IT-managed Ethernet network.
- **Automation level:** Real-time control logic that must keep running if the management level is lost. Controllers should hold safe, autonomous operation on loss of communications.
- **Field level:** Analog/digital signals and fieldbuses. Hardwired signals dominate for critical points. Fieldbuses reduce wiring but add dependencies.
- **Network segmentation:** Building control networks are usually separated from corporate IT networks by firewalls or VLANs.

---

### Field Devices, Signals, and I/O Design

#### Signal Types

| Point Type | Common Signals | Notes |
| --- | --- | --- |
| Analog Input (AI) | 4–20 mA, 0–10 V, 2–10 V, RTD (Pt100/Pt1000), thermistor (10 kΩ Type 2/3) | 4–20 mA and 2–10 V have a "live zero" for broken-wire detection; 0–10 V cannot distinguish a broken wire from 0 |
| Analog Output (AO) | 0–10 V, 4–20 mA | Used for valves, dampers, VFD speed references |
| Digital Input (DI) | Dry contact, 24 V | Fan proof, filter status, freezestat, smoke detector, flow switch |
| Digital Output (DO) | Relay, triac, 24 VAC/VDC | Fan start/stop, pump start/stop, floating (tri-state) actuator open/close |
| Pulse input | Pulse train | Energy and water meters |
| Serial/Ethernet | Modbus RTU/TCP, BACnet MS/TP or IP | VFDs, meters, VAV controllers, chillers |

#### Sensor Reference

- **Temperature:** RTDs (stable, near-linear) and NTC thermistors (high sensitivity, nonlinear). A thermistor can be approximated with the Beta equation:

$$\frac{1}{T} = \frac{1}{T_0} + \frac{1}{B}\ln\!\left(\frac{R}{R_0}\right)$$

with $T$ in kelvin. Production systems should use the manufacturer's resistance-temperature table or the Steinhart–Hart coefficients.

- **Humidity:** Capacitive RH sensors drift over time and need periodic calibration.
- **CO₂:** Non-dispersive infrared (NDIR) sensors; confirm the auto-calibration behavior of the specific model.
- **Static/differential pressure:** Transmitters on ducts, filters, and water loops. Pitot arrays provide airflow.
- **Averaging sensors:** Averaging elements for mixed-air and coil face temperatures reduce stratification errors.

#### Analog Scaling

Linear scaling of a raw signal to engineering units (EU):

$$EU = EU_{min} + \frac{raw - raw_{min}}{raw_{max} - raw_{min}}\,(EU_{max} - EU_{min})$$

**Example**

A 0–500 Pa duct static pressure transmitter outputs 4–20 mA. At 12 mA:

$$EU = 0 + \frac{12 - 4}{20 - 4}\,(500 - 0) = 250\ \text{Pa}$$

With a 250 Ω shunt, 4–20 mA corresponds to 1–5 V at the input.

```pascal
FUNCTION Scale_Linear : REAL
VAR_INPUT
    rRaw    : REAL;
    rRawMin : REAL;
    rRawMax : REAL;
    rEuMin  : REAL;
    rEuMax  : REAL;
END_VAR
VAR
    rSpan : REAL;
END_VAR

rSpan := rRawMax - rRawMin;
IF ABS(rSpan) < 0.000001 THEN
    Scale_Linear := rEuMin;    // guard against divide-by-zero
ELSE
    Scale_Linear := rEuMin + (rRaw - rRawMin) / rSpan * (rEuMax - rEuMin);
END_IF
END_FUNCTION
```

#### Sensor Fault Detection

For 4–20 mA signals, a common convention (NAMUR NE43) treats currents below about 3.6 mA or above about 21 mA as sensor/wiring faults, with the valid measuring range at roughly 3.8–20.5 mA. On fault, the logic should flag a sensor alarm, freeze or substitute a safe value, and prevent control loops from acting on garbage data.

#### Actuators

| Actuator | Control Signal | Fail Position | Notes |
| --- | --- | --- | --- |
| Modulating valve/damper actuator | 0–10 V / 4–20 mA | Spring-return or stay-in-place | Check stroke time against loop timing |
| Floating (tri-state) actuator | Two DOs (open/close pulses) | Stay-in-place | Needs pulse-width logic; no position feedback unless added |
| Two-position actuator | One DO | Spring-return | Isolation dampers, on/off valves |
| VFD | Analog speed reference or fieldbus | Drive dependent | Use bypass or fail-safe speed per design |

Fail-safe positions must be chosen deliberately. For example, a heating coil valve in a freezing climate usually fails open, and a cooling valve usually fails closed. Outdoor-air dampers typically fail closed.

#### Valve Sizing and Authority

Valve flow coefficient (liquid), with $Q$ in GPM and $\Delta P$ in psi:

$$C_v = Q\sqrt{\frac{SG}{\Delta P}}$$

Valve authority describes how much of the circuit pressure drop the valve controls:

$$\beta = \frac{\Delta P_{valve}}{\Delta P_{valve} + \Delta P_{circuit}}$$

Low authority distorts the installed characteristic, leaving most control action in a small part of the stroke and causing hunting. Commonly cited guidance is a minimum of roughly 0.25–0.5; consult valve manufacturer data for the specific application.

#### I/O Design Practices

- Use shielded, twisted-pair cable for analog signals. Ground the shield at one end only, as is typical.
- Provide Hand-Off-Auto (HOA) switches or software overrides on key outputs with status feedback to the PLC.
- Use interposing relays for 24 VAC loads where PLC outputs are DC-only, and add surge suppression for inductive loads.
- Reserve spare I/O (10–20% is a common rule of thumb).
- Document the point list, with tag, description, signal, range, engineering units, alarm limits, and normal/fail state for every point.

---

### Control Strategies

#### On/Off Control with Hysteresis

Used for stage-based equipment and simple heating/cooling. The deadband prevents short-cycling.

```pascal
FUNCTION_BLOCK FB_Hysteresis
VAR_INPUT
    rPV       : REAL;
    rOnLevel  : REAL;   // output turns ON at or above this level
    rOffLevel : REAL;   // output turns OFF at or below this level (rOffLevel < rOnLevel)
END_VAR
VAR_OUTPUT
    bOut : BOOL;
END_VAR

IF rPV >= rOnLevel THEN
    bOut := TRUE;
ELSIF rPV <= rOffLevel THEN
    bOut := FALSE;
END_IF
END_FUNCTION_BLOCK
```

For heating, swap the logic (on at low temperature, off at high).

#### Minimum On/Off Timers (Short-Cycle Protection)

Compressors and burners need minimum run and off times. Safety trips must bypass this block and force an immediate stop.

```pascal
FUNCTION_BLOCK FB_ShortCycleGuard
VAR_INPUT
    bRequest : BOOL;
    tMinOn   : TIME := T#3M;
    tMinOff  : TIME := T#5M;
END_VAR
VAR_OUTPUT
    bCmd : BOOL;
END_VAR
VAR
    tonMinOn  : TON;
    tonMinOff : TON;
END_VAR

tonMinOn(IN := bCmd, PT := tMinOn);
tonMinOff(IN := NOT bCmd, PT := tMinOff);

IF bRequest AND NOT bCmd AND tonMinOff.Q THEN
    bCmd := TRUE;
ELSIF NOT bRequest AND bCmd AND tonMinOn.Q THEN
    bCmd := FALSE;
END_IF
END_FUNCTION_BLOCK
```

#### PID Control

The continuous PID law is:

$$u(t) = K_p\,e(t) + \frac{K_p}{T_i}\int_0^t e(\tau)\,d\tau + K_p T_d\,\frac{de(t)}{dt}$$

HVAC loops are usually PI (derivative is rarely used because sensor noise and slow processes make it unhelpful). Implementation points:

- **Direct vs. reverse acting:** A direct-acting loop increases output as the process variable (PV) rises (cooling valve). A reverse-acting loop increases output as PV falls (heating valve).
- **Anti-windup:** Stop integrating when the output saturates.
- **Bumpless start:** Initialize the integral term to a sensible starting output.
- **Constant execution period:** Run loops in a fixed cyclic task.
- **Derivative on measurement:** Avoids setpoint kicks.

```pascal
FUNCTION_BLOCK FB_PID_HVAC
VAR_INPUT
    bEnable    : BOOL;
    rPV        : REAL;
    rSP        : REAL;
    rKp        : REAL := 1.0;      // proportional gain (output % per EU of error)
    rTiSec     : REAL := 60.0;     // integral time, seconds (0 disables integral)
    rTdSec     : REAL := 0.0;      // derivative time, seconds
    rCycleSec  : REAL := 1.0;      // fixed task period, seconds
    rOutMin    : REAL := 0.0;
    rOutMax    : REAL := 100.0;
    rInitOut   : REAL := 0.0;      // output assumed while disabled / at start
    bReverse   : BOOL := FALSE;    // TRUE = reverse acting (heating)
END_VAR
VAR_OUTPUT
    rOut : REAL;
    bSat : BOOL;
END_VAR
VAR
    rI, rP, rD, rIncr, rUnsat, rErr, rSign, rPrevPV : REAL;
END_VAR

IF (NOT bEnable) OR (rCycleSec <= 0.0) THEN
    rI      := rInitOut;
    rOut    := LIMIT(rOutMin, rInitOut, rOutMax);
    rPrevPV := rPV;
    bSat    := FALSE;
    RETURN;
END_IF

rSign := 1.0;
IF bReverse THEN
    rSign := -1.0;
END_IF

rErr := rSign * (rPV - rSP);
rP   := rKp * rErr;

IF rTdSec > 0.0 THEN
    rD := rSign * rKp * rTdSec * (rPV - rPrevPV) / rCycleSec;  // derivative on measurement
ELSE
    rD := 0.0;
END_IF
rPrevPV := rPV;

IF rTiSec > 0.0 THEN
    rIncr := rKp * rErr * rCycleSec / rTiSec;
ELSE
    rIncr := 0.0;
END_IF

// Conditional-integration anti-windup: do not integrate further into saturation
rUnsat := rP + rI + rIncr + rD;
IF NOT ((rUnsat > rOutMax AND rIncr > 0.0) OR (rUnsat < rOutMin AND rIncr < 0.0)) THEN
    rI := rI + rIncr;
END_IF

rUnsat := rP + rI + rD;
rOut   := LIMIT(rOutMin, rUnsat, rOutMax);
bSat   := (rUnsat > rOutMax) OR (rUnsat < rOutMin);
END_FUNCTION_BLOCK
```

#### Tuning Guidance

A practical approach is an open-loop step test on the actuator (with the loop in manual) to estimate process gain $K$, time constant $T$, and dead time $L$. For a first-order-plus-dead-time (FOPDT) process, lambda (IMC-style) PI tuning gives:

$$K_p = \frac{T}{K\,(\lambda + L)}, \qquad T_i = T$$

where $\lambda$ is the desired closed-loop time constant (a larger $\lambda$ is more conservative).

| Loop | Process Speed | Notes on Starting Point |
| --- | --- | --- |
| Duct static pressure → fan VFD | Fast (seconds) | Low gain, moderate-to-slow integral to avoid hunting |
| Supply air temperature → valve/damper | Fast to moderate (tens of seconds) | PI; match loop update to actuator speed |
| Zone temperature → airflow or reheat | Slow (minutes) | Long integral time; often a cascade source |
| Chilled/hot-water supply temperature | Moderate | Protect against rapid load changes |
| Humidity | Slow | Wide deadband between humidify/dehumidify |

[Inference] Starting ranges (for example, static pressure loops with integral times from tens of seconds, zone loops with several minutes) are rules of thumb. Real values depend on the actuator speed, sensor location, and equipment, so tune on site.

#### Cascade, Split-Range, and Reset

- **Cascade control:** An outer loop (zone temperature) generates the setpoint of an inner loop (airflow, discharge temperature). The inner loop must be much faster than the outer.
- **Split-range control:** One controller output drives multiple actuators over sub-ranges (for example, heating valve, economizer, cooling valve).
- **Setpoint reset:** The setpoint shifts based on demand or ambient conditions to save energy (supply air temperature reset, static pressure reset, chilled-water temperature reset, boiler outdoor reset).
- **Feedforward:** Outdoor temperature or flow measurements pre-position outputs and improve disturbance rejection.
- **Staging and sequencing:** Add/remove stages or equipment with delays and deadbands.

Outdoor-air reset for hot-water supply temperature (linear, clamped):

$$T_{sup} = T_{sup,min} + (T_{sup,max} - T_{sup,min})\,\frac{T_{oa,max} - T_{oa}}{T_{oa,max} - T_{oa,min}}$$

with $T_{oa}$ clamped between $T_{oa,min}$ and $T_{oa,max}$.

---

### Typical Sequences of Operation

#### Variable-Air-Volume AHU with Economizer

A representative sequence for a single-duct VAV AHU:

1. **Enable:** The schedule or optimal start command requests operation and no safety trip is active.
2. **Start sequence:** Open the outdoor-air (OA) damper to its minimum position and prove it open. Then start the supply fan at minimum speed and prove fan status.
3. **Duct static pressure control:** The fan speed PID holds the duct static pressure setpoint (with optional reset).
4. **Supply air temperature control:** A single loop output is split-ranged across heating, economizer, and mechanical cooling.
5. **Minimum outdoor air:** The OA damper holds a minimum position (or airflow setpoint) when occupied.
6. **Economizer enable/disable:** Based on dry-bulb, differential dry-bulb, or enthalpy comparison, with hysteresis.
7. **Shutdown:** Stop the fan, close the OA damper, and (in cold climates) hold the heating valve open for coil freeze protection.

```mermaid
stateDiagram-v2
    [*] --> Off
    Off --> OpenDampers : Schedule ON and no safety trips
    OpenDampers --> StartFan : Damper end switch proven
    OpenDampers --> Fault : Safety trip
    StartFan --> Run : Fan proof stable
    StartFan --> Fault : Fan proof timeout or safety trip
    Run --> StopFan : Schedule OFF
    Run --> Fault : Freezestat, smoke, high static, or fan failure
    StopFan --> Off : Stop delay elapsed
    Fault --> Off : Condition cleared and operator reset
```

**Example**

The following PLC program implements this sequence. The safety inputs are wired normally closed, so `TRUE` means healthy.

```pascal
TYPE E_AhuState :
(
    eOff         := 0,
    eOpenDampers := 1,
    eStartFan    := 2,
    eRun         := 3,
    eStopFan     := 4,
    eFault       := 5
);
END_TYPE

PROGRAM PRG_AHU01
VAR_INPUT
    bScheduleOn    : BOOL;
    bFreezeOK      : BOOL;   // TRUE = healthy
    bSmokeOK       : BOOL;
    bHighStaticOK  : BOOL;
    bFanProof      : BOOL;
    bDamperOpen    : BOOL;
    bFaultReset    : BOOL;
    rSAT           : REAL;   // supply air temperature, degC
    rRAT           : REAL;   // return air temperature, degC
    rOAT           : REAL;   // outdoor air temperature, degC
    rDuctSP        : REAL;   // duct static pressure, Pa
    rSATsp         : REAL := 14.0;
    rDuctSPsp      : REAL := 250.0;
    rMinOA         : REAL := 20.0;    // minimum OA damper position, %
    rEconHighLimit : REAL := 21.0;    // degC
END_VAR
VAR_OUTPUT
    bFanCmd    : BOOL;
    rFanSpeed  : REAL;    // %
    rOADamper  : REAL;    // %
    rHeatVlv   : REAL;    // %
    rCoolVlv   : REAL;    // %
    iFaultCode : INT;     // 1 freeze, 2 smoke, 3 high static, 4 fan failure
END_VAR
VAR
    eState      : E_AhuState := eOff;
    bSafetyTrip : BOOL;
    iTripCode   : INT;
    bEconOK     : BOOL;
    bLoops      : BOOL;
    rLoop       : REAL;
    tonDamper   : TON;
    tonProof    : TON;
    tonNoProof  : TON;
    tonStop     : TON;
    rtReset     : R_TRIG;
    pidDuct     : FB_PID_HVAC;
    pidSAT      : FB_PID_HVAC;
END_VAR

// ---------- Safety evaluation (every scan, independent of state) ----------
iTripCode := 0;
IF NOT bFreezeOK THEN
    iTripCode := 1;
ELSIF NOT bSmokeOK THEN
    iTripCode := 2;
ELSIF NOT bHighStaticOK THEN
    iTripCode := 3;
END_IF
bSafetyTrip := (iTripCode <> 0);

// ---------- Timers ----------
tonDamper(IN := (eState = eOpenDampers) AND bDamperOpen, PT := T#5S);
tonProof(IN := (eState = eStartFan) AND bFanProof, PT := T#5S);
tonNoProof(IN := ((eState = eStartFan) OR (eState = eRun)) AND NOT bFanProof, PT := T#30S);
tonStop(IN := (eState = eStopFan), PT := T#30S);
rtReset(CLK := bFaultReset);

// ---------- Economizer enable with hysteresis ----------
IF (rOAT < (rEconHighLimit - 1.0)) AND (rOAT < (rRAT - 1.0)) THEN
    bEconOK := TRUE;
ELSIF (rOAT > rEconHighLimit) OR (rOAT > rRAT) THEN
    bEconOK := FALSE;
END_IF

// ---------- State machine ----------
CASE eState OF
    eOff:
        IF bScheduleOn AND NOT bSafetyTrip THEN
            eState := eOpenDampers;
        END_IF

    eOpenDampers:
        IF bSafetyTrip THEN
            iFaultCode := iTripCode;  eState := eFault;
        ELSIF NOT bScheduleOn THEN
            eState := eOff;
        ELSIF tonDamper.Q THEN
            eState := eStartFan;
        END_IF

    eStartFan:
        IF bSafetyTrip THEN
            iFaultCode := iTripCode;  eState := eFault;
        ELSIF tonNoProof.Q THEN
            iFaultCode := 4;          eState := eFault;
        ELSIF NOT bScheduleOn THEN
            eState := eStopFan;
        ELSIF tonProof.Q THEN
            eState := eRun;
        END_IF

    eRun:
        IF bSafetyTrip THEN
            iFaultCode := iTripCode;  eState := eFault;
        ELSIF tonNoProof.Q THEN
            iFaultCode := 4;          eState := eFault;
        ELSIF NOT bScheduleOn THEN
            eState := eStopFan;
        END_IF

    eStopFan:
        IF bSafetyTrip THEN
            iFaultCode := iTripCode;  eState := eFault;
        ELSIF tonStop.Q THEN
            eState := eOff;
        END_IF

    eFault:
        IF rtReset.Q AND NOT bSafetyTrip THEN
            iFaultCode := 0;
            eState := eOff;
        END_IF
END_CASE

// ---------- Fan command and loops ----------
bFanCmd := (eState = eStartFan) OR (eState = eRun);
bLoops  := (eState = eRun);

// Duct static pressure: reverse acting (pressure high -> slow fan)
pidDuct(bEnable := bFanCmd, rPV := rDuctSP, rSP := rDuctSPsp,
        rKp := 0.2, rTiSec := 30.0, rCycleSec := 1.0,
        rOutMin := 30.0, rOutMax := 100.0, rInitOut := 30.0, bReverse := TRUE);
rFanSpeed := pidDuct.rOut;
IF NOT bFanCmd THEN
    rFanSpeed := 0.0;
END_IF

// Supply air temperature: direct acting (SAT high -> more cooling)
// Loop output u: 0-33.3 heating, 33.3-66.7 economizer, 66.7-100 mechanical cooling
pidSAT(bEnable := bLoops, rPV := rSAT, rSP := rSATsp,
       rKp := 5.0, rTiSec := 60.0, rCycleSec := 1.0,
       rOutMin := 0.0, rOutMax := 100.0, rInitOut := 33.3, bReverse := FALSE);
rLoop := pidSAT.rOut;

IF bLoops THEN
    rHeatVlv := LIMIT(0.0, (33.3 - rLoop) / 33.3 * 100.0, 100.0);
    IF bEconOK THEN
        rOADamper := rMinOA + LIMIT(0.0, (rLoop - 33.3) / 33.3, 1.0) * (100.0 - rMinOA);
        rCoolVlv  := LIMIT(0.0, (rLoop - 66.7) / 33.3 * 100.0, 100.0);
    ELSE
        rOADamper := rMinOA;
        rCoolVlv  := LIMIT(0.0, (rLoop - 33.3) / 66.7 * 100.0, 100.0);
    END_IF
ELSE
    rHeatVlv := 0.0;
    rCoolVlv := 0.0;
    IF (eState = eOpenDampers) OR (eState = eStartFan) THEN
        rOADamper := rMinOA;
    ELSE
        rOADamper := 0.0;
    END_IF
    IF rOAT < 3.0 THEN
        rHeatVlv := 20.0;    // cold-weather coil protection (project-specific)
    END_IF
END_IF

// Freeze-trip response: heating valve full open, OA damper closed
IF (eState = eFault) AND (iFaultCode = 1) THEN
    rHeatVlv  := 100.0;
    rOADamper := 0.0;
END_IF
```

**Output**

Split-range mapping from the supply-air-temperature loop output $u$ (with $r_{minOA} = 20\%$):

| Loop output $u$ | Economizer enabled | Heating valve | OA damper | Cooling valve |
| --- | --- | --- | --- | --- |
| 20 | Yes | 39.9% | 20% | 0% |
| 50 | Yes | 0% | 60.1% | 0% |
| 80 | Yes | 0% | 100% | 39.9% |
| 20 | No | 39.9% | 20% | 0% |
| 50 | No | 0% | 20% | 25.0% |
| 80 | No | 0% | 20% | 70.0% |

The split-range breakpoints (33.3/66.7) are an illustrative choice. Many designs add a deadband around the heating/cooling transition to prevent simultaneous heating and cooling.

#### Static Pressure Reset (Trim and Respond)

Static pressure reset lowers fan energy by reducing the duct static pressure setpoint until zones start requesting more air. In a trim-and-respond scheme, the setpoint trims down periodically and responds upward when the count of zone requests ($R$) exceeds an ignore count ($I$).

```pascal
FUNCTION_BLOCK FB_TrimRespond
VAR_INPUT
    bEnable     : BOOL;
    iRequests   : INT;
    rSPinit     : REAL := 250.0;
    rSPmin      : REAL := 100.0;
    rSPmax      : REAL := 400.0;
    rTrim       : REAL := -12.0;    // Pa per period (typical example values)
    rRespond    : REAL := 15.0;     // Pa per excess request
    rRespondMax : REAL := 32.0;     // Pa cap per period
    iIgnore     : INT  := 2;
    tInitDelay  : TIME := T#10M;
    tPeriod     : TIME := T#2M;
END_VAR
VAR_OUTPUT
    rSP : REAL;
END_VAR
VAR
    tonDelay  : TON;
    tonPeriod : TON;
    rStep     : REAL;
END_VAR

tonDelay(IN := bEnable, PT := tInitDelay);
tonPeriod(IN := tonDelay.Q AND NOT tonPeriod.Q, PT := tPeriod);   // one-scan pulse each period

IF NOT bEnable THEN
    rSP := rSPinit;
ELSIF tonPeriod.Q THEN
    IF iRequests > iIgnore THEN
        rStep := MIN(rRespond * INT_TO_REAL(iRequests - iIgnore), rRespondMax);
    ELSE
        rStep := rTrim;
    END_IF
    rSP := LIMIT(rSPmin, rSP + rStep, rSPmax);
END_IF
END_FUNCTION_BLOCK
```

**Output**

Starting from 250 Pa with $I = 2$:

| Period | Requests ($R$) | Step Computed | New Setpoint |
| --- | --- | --- | --- |
| 1 | 0 | −12 Pa (trim) | 238 Pa |
| 2 | 1 | −12 Pa (trim) | 226 Pa |
| 3 | 5 | $\min(15 \times 3,\ 32) = +32$ Pa | 258 Pa |
| 4 | 2 | −12 Pa (trim) | 246 Pa |

The trim, respond, and limit values are tunable parameters from the project specification. ASHRAE Guideline 36 publishes example parameters and the full request-generation rules for VAV zones.

#### VAV Zone Control (Cascade, Dual-Maximum Style)

A zone temperature loop yields a demand that is split into cooling and heating, which then sets airflow and reheat. A faster airflow loop positions the damper. All airflow values are in percent of the box's design maximum.

```pascal
PROGRAM PRG_VAV_Zone
VAR_INPUT
    bOccupied  : BOOL;
    rZoneT     : REAL;
    rZoneSP    : REAL := 22.0;
    rAirflow   : REAL;                  // measured airflow, % of max
    rVminC     : REAL := 30.0;          // cooling minimum, %
    rVmaxC     : REAL := 100.0;         // cooling maximum, %
    rVminH     : REAL := 30.0;          // heating minimum, %
    rVmaxH     : REAL := 60.0;          // heating maximum, %
END_VAR
VAR_OUTPUT
    rDamper : REAL;
    rReheat : REAL;
END_VAR
VAR
    pidZone, pidFlow : FB_PID_HVAC;
    rCoolDem, rHeatDem, rFlowSP : REAL;
END_VAR

// Zone loop: u = 50 is neutral; >50 cooling demand, <50 heating demand
pidZone(bEnable := bOccupied, rPV := rZoneT, rSP := rZoneSP,
        rKp := 12.0, rTiSec := 300.0, rCycleSec := 1.0,
        rInitOut := 50.0, bReverse := FALSE);

rCoolDem := LIMIT(0.0, (pidZone.rOut - 50.0) * 2.0, 100.0);
rHeatDem := LIMIT(0.0, (50.0 - pidZone.rOut) * 2.0, 100.0);

IF rHeatDem <= 0.0 THEN
    rFlowSP := rVminC + rCoolDem / 100.0 * (rVmaxC - rVminC);
    rReheat := 0.0;
ELSE
    // First half of heating demand: reheat 0-100 %. Second half: raise airflow.
    rReheat := LIMIT(0.0, rHeatDem * 2.0, 100.0);
    rFlowSP := rVminH + LIMIT(0.0, (rHeatDem - 50.0) * 2.0, 100.0) / 100.0 * (rVmaxH - rVminH);
END_IF

// Flow loop: airflow above setpoint -> close damper (reverse acting)
pidFlow(bEnable := bOccupied, rPV := rAirflow, rSP := rFlowSP,
        rKp := 1.0, rTiSec := 20.0, rCycleSec := 1.0,
        rInitOut := 50.0, bReverse := TRUE);
rDamper := pidFlow.rOut;
```

A real VAV also generates cooling-request and static-pressure-request signals (for example, damper beyond 95% open) that feed the AHU trim-and-respond logic.

#### Chilled-Water Plant Sequencing

Typical plant functions:

- **Enable/lockout:** Enable the plant on cooling demand and outdoor conditions above a lockout temperature.
- **Equipment start order:** Start the pumps, open the isolation valves, prove flow, then enable the chiller (with condenser-water proof for water-cooled machines).
- **Staging:** Stage chillers based on load (plant tonnage, chiller current/load percentage, or flow), with time delays and deadbands to prevent cycling.
- **Pump control:** Variable-speed pumps hold a differential pressure setpoint at a remote sensor (often with reset). Maintain minimum flow through the chillers via a bypass valve if required.
- **Temperature reset:** Raise the chilled-water supply temperature at low load, or reset it based on valve positions.
- **Cooling tower control:** Hold condenser-water supply temperature near a target related to wet-bulb temperature. The tower fans stage or modulate, with minimum condenser-water temperature limits per the chiller manufacturer.
- **Rotation and failover:** Lead/lag rotation by runtime, with automatic standby on equipment failure.

Useful relationships are the cooling tower approach $T_{CWS} - T_{wb}$, the range $T_{CWR} - T_{CWS}$, and chiller efficiency:

$$\text{COP} = \frac{Q_{evap}}{W_{input}}, \qquad \text{kW/ton} = \frac{3.517}{\text{COP}}$$

```mermaid
flowchart TD
    A[Plant enable request] --> B{Outdoor temp above lockout?}
    B -- No --> Z[Plant remains off]
    B -- Yes --> C[Start lead chiller, chilled-water pump, condenser pump, tower]
    C --> D{Load above stage-up threshold for delay time?}
    D -- Yes --> E[Start next chiller and pumps]
    D -- No --> F{Load below stage-down threshold for delay time?}
    E --> F
    F -- Yes --> G[Stop last-started chiller]
    F -- No --> D
    G --> D
```

**Lead/Lag Pump Pair with Runtime Equalization and Failover**

```pascal
FUNCTION_BLOCK FB_LeadLag2
VAR_INPUT
    bEnable      : BOOL;
    bAvail1      : BOOL;     // pump 1 available (not in HOA-off, no VFD fault)
    bAvail2      : BOOL;
    bProof1      : BOOL;     // flow/current proof
    bProof2      : BOOL;
    bLagRequest  : BOOL;     // e.g., lead speed > 90 % for a delay
    bReset       : BOOL;
    rRuntime1    : REAL;     // hours
    rRuntime2    : REAL;
    tProofDelay  : TIME := T#20S;
END_VAR
VAR_OUTPUT
    bCmd1 : BOOL;
    bCmd2 : BOOL;
END_VAR
VAR
    iLead     : INT := 1;
    rtEnable  : R_TRIG;
    tonProof1 : TON;
    tonProof2 : TON;
    bFail1    : BOOL;
    bFail2    : BOOL;
    bAv1      : BOOL;
    bAv2      : BOOL;
END_VAR

rtEnable(CLK := bEnable);
IF rtEnable.Q THEN    // choose the lead on each start: lowest runtime among available pumps
    IF bAvail1 AND ((NOT bAvail2) OR (rRuntime1 <= rRuntime2)) THEN
        iLead := 1;
    ELSE
        iLead := 2;
    END_IF
END_IF

tonProof1(IN := bCmd1 AND NOT bProof1, PT := tProofDelay);
tonProof2(IN := bCmd2 AND NOT bProof2, PT := tProofDelay);

IF bReset THEN
    bFail1 := FALSE;
    bFail2 := FALSE;
END_IF
IF tonProof1.Q THEN bFail1 := TRUE; END_IF
IF tonProof2.Q THEN bFail2 := TRUE; END_IF

bAv1 := bAvail1 AND NOT bFail1;
bAv2 := bAvail2 AND NOT bFail2;

IF iLead = 1 THEN
    bCmd1 := bEnable AND bAv1;
    bCmd2 := bEnable AND bAv2 AND (bLagRequest OR NOT bAv1);
ELSE
    bCmd2 := bEnable AND bAv2;
    bCmd1 := bEnable AND bAv1 AND (bLagRequest OR NOT bAv2);
END_IF
END_FUNCTION_BLOCK
```

#### Boiler and Hot-Water Plant

- Use lead/lag and firing-rate (modulating) control, with hot-water supply temperature set by outdoor-air reset.
- Observe the manufacturer's minimum return-water temperature (to avoid flue-gas condensation in non-condensing boilers) and flow requirements.
- Maintain primary loop flow and use bypass or mixing valves per design.
- **Burner management and flame safeguard:** These functions are normally handled by a dedicated, listed burner management system (see NFPA 85 and ASME CSD-1, depending on size and jurisdiction). The PLC usually sends the enable and firing-rate commands and monitors status, but does not replace the safeguard unless a certified safety controller and approved architecture are used.

#### Humidity Control

- Humidification (steam, evaporative) and dehumidification (cooling coil plus reheat or desiccant) use separate loops with a deadband between them to avoid fighting.
- Include a high-limit duct humidistat to prevent over-humidification and condensation, as is common practice.
- Interlock the humidifier with airflow proof and fan status.

---

### Safety, Interlocks, and Life-Safety Interfaces

| Protection | Typical Implementation | Action |
| --- | --- | --- |
| Freezestat (coil low limit) | Hardwired low-temperature switch, usually manual reset | Stop the supply fan, close the OA damper, open the heating valve, alarm |
| Duct smoke detector | Wired to the fire alarm panel (FACP) and to the unit shutdown circuit | Stop the fans, close the dampers per the fire code |
| High static pressure limit | Hardwired pressure switch | Stop the supply fan |
| Fan/pump status (proof) | Differential pressure switch or current sensor | Fault if the command does not match status |
| Filter differential pressure | DP switch or transmitter | Maintenance alarm |
| Flow switches | Evaporator/condenser water | Chiller enable permissive |
| High/low refrigerant, burner safeties | Equipment-integral controls | Equipment shutdown |
| Emergency stop / manual override | Hardwired | Stop equipment regardless of software |

Design principles:

- **Hardwire critical safeties** in series with the starter or VFD run/enable circuit, so protection works even if the PLC is off or faulted.
- **Use fail-safe wiring:** Normally-closed contacts for safeties, so wire breaks are detected as trips.
- **Fire/life-safety priority:** Smoke control and fire-alarm interlocks override normal HVAC logic. Smoke-control systems for smoke management are typically governed by NFPA 92 and use listed equipment (for example, UL 864 UUKL in the US). Do not rely on a general-purpose PLC as the only smoke-control controller unless it is listed and approved for that purpose.
- **Latching and reset:** Safety trips should latch and require a deliberate, local or authorized reset.
- **Command priority:** Life-safety and equipment-protection commands should take precedence over scheduled and operator commands.
- **Communication failure behavior:** Define what each device does on loss of network or controller (hold last value, go to safe position, or revert to a local default).
- **Startup staggering:** Delay motor starts to limit inrush current after a power restoration.

---

### Energy Optimization

| Strategy | Mechanism |
| --- | --- |
| Occupancy scheduling | Run equipment only when needed, with holiday and exception calendars |
| Optimal start/stop | Learn the building thermal response and start just early enough to reach setpoint at occupancy |
| Night setback/setup | Widen the setpoints when unoccupied |
| Economizer control | Use cool outdoor air for free cooling (dry-bulb, differential, or enthalpy control) |
| Demand-controlled ventilation | Modulate outdoor air with CO₂ or occupancy |
| Supply air temperature reset | Raise the supply temperature at low cooling load (watch dehumidification and fan energy) |
| Static pressure reset | Trim-and-respond or valve/damper position-based reset |
| Chilled-water and condenser-water reset | Raise chilled-water supply temperature; optimize the tower and chiller combination |
| Hot-water reset | Outdoor-air reset improves boiler efficiency |
| Demand limiting/load shedding | Reduce or stage loads to cap peak electrical demand |
| Heat recovery | Wheels, plates, or run-around loops, with frost protection |
| Variable-speed drives | Fans and pumps follow actual demand (cube-law savings) |

The BAS should also detect and avoid simultaneous heating and cooling, and verify that economizers actually work through trending (stuck dampers are a common failure).

Monitoring approaches include fault detection and diagnostics (FDD) with rule-based methods such as AHU Performance Assessment Rules (APAR), and data modeling with semantic tagging standards (Project Haystack, Brick Schema) to make point data machine-readable.

---

### Communication Protocols and Integration

#### Protocol Comparison

| Protocol | Medium | Typical Use | Notes |
| --- | --- | --- | --- |
| BACnet/IP | Ethernet (UDP, default port 47808 / 0xBAC0) | Controller-to-supervisory and controller-to-controller | Standardized as ASHRAE 135 and ISO 16484-5 |
| BACnet MS/TP | RS-485 | Field-level controllers (VAV, FCU) | Token passing; typical speeds 9.6–76.8 kbps (higher on some devices); 127 master addresses, with RS-485 loading typically limiting ~32 nodes per segment without repeaters |
| BACnet/SC | Secure WebSocket over TLS | Secure BACnet over IT networks | Defined in addendum bj, incorporated into ASHRAE 135-2020 |
| Modbus RTU/TCP | RS-485 / Ethernet | VFDs, meters, boilers, chillers | Simple register model; register maps and word order vary by vendor |
| LonWorks | Twisted pair/IP | Legacy installations | Declining new use |
| KNX | Twisted pair/IP | European commercial/residential rooms | Lighting, blinds, HVAC |
| OPC UA | Ethernet | IT/OT integration, SCADA | Rich information model, security |
| MQTT | Ethernet (TCP) | Cloud/IoT data publishing | Lightweight publish/subscribe |
| EtherNet/IP, PROFINET | Ethernet | PLC-to-drive/I-O in industrial HVAC | Common with industrial PLCs |

#### BACnet Concepts for PLC Engineers

- **Objects:** Each point is an object with properties. Common types are Analog Input/Output/Value (AI/AO/AV), Binary Input/Output/Value (BI/BO/BV), Multi-state Input/Output/Value (MSI/MSO/MSV), Schedule, Calendar, Trend Log, Notification Class, and Loop.
- **Present_Value and Out_Of_Service:** `Present_Value` holds the current value. Setting `Out_Of_Service` lets a tool or operator override the point for testing.
- **Priority array:** Commandable objects (outputs, some values) use 16 priority levels. Level 1 is manual life-safety and level 8 is manual operator, with lower-priority levels typical for automatic application logic. A write at a higher priority overrides lower ones until relinquished.
- **Services:** ReadProperty/WriteProperty, ReadPropertyMultiple, Who-Is/I-Am for discovery, and Change-Of-Value (COV) subscriptions to reduce polling.
- **Routing and BBMD:** BACnet/IP broadcasts do not cross IP subnets. A BACnet Broadcast Management Device (BBMD) forwards them.
- **Device profiles and BTL listing:** Profiles (such as B-BC, B-AAC, B-ASC) define the minimum capability, and BTL listing indicates tested conformance.
- **PICS and EDE files:** The Protocol Implementation Conformance Statement documents supported features. An Engineering Data Exchange (EDE) file lists points for integrators.

#### Modbus Integration Notes

- Typical operations: Function 3 (read holding registers), 4 (read input registers), 6/16 (write single/multiple registers).
- A 32-bit float spans two 16-bit registers, and byte/word order varies by manufacturer. Verify with a known test value.
- Poll at a sensible rate, group registers into block reads, and handle timeouts with a "communications failure" status and a defined fallback.

**Example**

Reading a VFD's frequency over Modbus TCP (conceptual, with vendor function blocks varying):

```pascal
// Conceptual pseudo-structure; actual library blocks differ per vendor
rFreqHz := UINT_TO_REAL(wHoldingReg[100]) / 10.0;   // register scaled by 0.1 Hz
bVfdCommOK := NOT tonCommTimeout.Q;                // timeout if no valid response
```

#### Integration Practices

- Prefer native BACnet or standards-based drivers over proprietary gateways, and test gateway throughput and point limits.
- Maintain a single, authoritative time source (NTP) for schedules and trends.
- Agree on naming conventions, units, and point-tagging before integration.
- Keep a clear division of control authority. Avoid two systems writing the same setpoint.

---

### Scheduling, Alarming, and Trending

#### Scheduling

- Weekly schedules with exceptions (holidays, special events) and calendar objects.
- Coordinate with optimal start/stop and with after-hours override requests (for example, a timed override from a zone sensor button).
- Store schedules in retentive memory or non-volatile storage, and protect them with access control.

#### Alarm Management

Design alarms so that they are actionable. Useful features:

- **Priority and classification:** Life-safety, equipment-protection, comfort, and maintenance (ISA-18.2 provides alarm management practices).
- **On-delay and deadband:** Prevent nuisance alarms from noise and transient events.
- **Acknowledgement and latching:** Distinguish "active" from "unacknowledged."
- **Suppression:** Avoid alarm floods when equipment is off or in shutdown.

```pascal
FUNCTION_BLOCK FB_AnalogAlarm
VAR_INPUT
    bEnable   : BOOL;
    rPV       : REAL;
    rLimit    : REAL;
    rDeadband : REAL;
    bHighAlm  : BOOL := TRUE;     // TRUE = high-limit alarm, FALSE = low-limit alarm
    tDelay    : TIME := T#60S;
    bAck      : BOOL;
END_VAR
VAR_OUTPUT
    bActive  : BOOL;
    bUnacked : BOOL;
END_VAR
VAR
    bCond    : BOOL;
    tonDelay : TON;
END_VAR

IF bHighAlm THEN
    IF rPV > rLimit THEN
        bCond := TRUE;
    ELSIF rPV < (rLimit - rDeadband) THEN
        bCond := FALSE;
    END_IF
ELSE
    IF rPV < rLimit THEN
        bCond := TRUE;
    ELSIF rPV > (rLimit + rDeadband) THEN
        bCond := FALSE;
    END_IF
END_IF

tonDelay(IN := bEnable AND bCond, PT := tDelay);

IF tonDelay.Q AND NOT bActive THEN
    bUnacked := TRUE;
END_IF
bActive := tonDelay.Q;

IF bAck THEN
    bUnacked := FALSE;
END_IF
END_FUNCTION_BLOCK
```

#### Trending

Log key points at defined intervals or by change-of-value: temperatures, setpoints, valve/damper positions, fan speeds, pressures, energy, and alarm events. Trends are essential for commissioning, tuning, FDD, and energy verification. Align the trend interval with process speed (seconds for pressure loops, minutes for zone temperature).

---

### Specialized Environments

| Environment | Control Emphasis |
| --- | --- |
| Cleanrooms (ISO 14644) | Tight pressure cascade between rooms, air change rate, temperature/humidity tolerances, filter integrity monitoring, alarm and data integrity requirements |
| Pharmaceutical/GMP | Validated systems, audit trails, electronic records, change control |
| Data centers | Redundant cooling (N+1 or better), supply air/cold-aisle temperature control, chilled-water continuity, fast ride-through logic |
| Hospitals/healthcare | Pressure relationships (isolation rooms), high air change rates, redundancy |
| Laboratories | Fume hood exhaust, face-velocity control, variable-volume with fast-acting controls and safety interlocks |
| Industrial/process spaces | Process-linked ventilation, exhaust, combustible/toxic gas interlocks |
| Greenhouses/agriculture | Humidity, CO₂, shading, ventilation, and irrigation integration |

Differential pressure control in critical spaces is typically fast and tightly tuned, with alarms on loss of pressure relationship. Many regulated environments require validated software lifecycles. Requirements depend on the jurisdiction and industry.

---

### Commissioning, Testing, and Maintenance

1. **Point-to-point checkout:** Verify each sensor, actuator, and status signal from field device to controller to graphics, including range, units, and fail-safe action.
2. **Calibration:** Verify temperature, humidity, CO₂, and pressure sensors against reference instruments.
3. **Actuator verification:** Check stroke direction, end positions, spring-return action, and stroke time.
4. **Loop tuning:** Perform step tests, tune, and document the final parameters.
5. **Functional performance testing:** Exercise sequences under simulated and actual conditions (startup, shutdown, economizer, freeze, smoke shutdown, power-fail restart, staging, failover).
6. **Test, adjust, and balance (TAB):** Airflow and hydronic balancing are done before final control tuning.
7. **Documentation:** As-built I/O list, sequence of operations, network diagram, program backups, parameter lists, and alarm lists.
8. **Ongoing:** Periodic sensor calibration, filter and valve maintenance, trend reviews, and retro-commissioning.

Development practices:

- Use a modular library: one function block per equipment type with parameter structures.
- Provide simulation mode and forcing capability (with clear indication) to test logic without the plant.
- Keep tuning parameters and schedules retentive, and separate configuration from logic.
- Use a version control system for project files, and back up controllers after commissioning.
- Choose languages by task: LD for interlocks, FBD for loops, ST for algorithms and calculations, SFC for step sequences.

---

### Cybersecurity

Building controls are increasingly networked and are targets for attack.

- **Network segmentation:** Separate the BAS from corporate IT, use firewalls, and restrict remote access (VPN with multifactor authentication).
- **Secure protocols:** Prefer BACnet/SC, OPC UA with security enabled, and TLS-protected interfaces where devices support them.
- **Hardening:** Change default credentials, disable unused services and ports, and apply firmware updates under change control.
- **Least privilege:** Role-based operator access and audit logging.
- **Standards:** IEC 62443 provides an industrial control system security framework that applies to BAS/OT environments.
- **Resilience:** Keep local control authority at the automation level so a compromised or disconnected supervisory layer does not take down critical loops, and maintain offline backups.

---

### Standards and Codes

| Standard | Area |
| --- | --- |
| ASHRAE 135 / ISO 16484-5 | BACnet communications protocol |
| ISO 16484 series | Building automation and control systems |
| ASHRAE Guideline 36 | High-performance sequences of operation for HVAC systems |
| ASHRAE Guideline 13 | Specifying direct digital control (DDC) systems |
| ASHRAE 90.1 | Energy standard for buildings (controls requirements) |
| ASHRAE 62.1 | Ventilation for acceptable indoor air quality |
| ASHRAE 55 | Thermal environmental conditions for human occupancy |
| ISO 52120-1 (formerly EN 15232) | Impact of BACS on building energy performance (classes A–D) |
| NFPA 90A / NFPA 92 | HVAC installation and smoke control |
| NFPA 85 / ASME CSD-1 | Boiler and burner safety |
| IEC 61131-3 | PLC programming languages |
| IEC 62443 | Industrial control system security |
| ISO 14644 | Cleanroom classification and operation |

Editions and local code adoption vary by region and project, so verify the applicable versions and authority having jurisdiction (AHJ) requirements.

---

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Loop hunting/oscillation | Gain too high, integral too fast, poor valve authority, oversized actuator, slow or sticky actuator | Open-loop step test, reduce gain, increase integral time, check actuator stroke and linkage |
| Cannot reach setpoint | Saturated output, undersized coil, insufficient water/air flow, failed actuator | Check the output at 100%, the coil ΔT, and the actuator position feedback |
| Simultaneous heating and cooling | Overlapping split-range, drifted sensors, leaking valves, conflicting setpoints | Trend valve positions and the mixed-air temperature, and review the deadbands |
| Economizer not working | Stuck damper, bad outdoor-air or mixed-air sensor, wrong enable logic | Compare the mixed-air estimate against dampers, and verify the actuator direction |
| Short-cycling | Narrow hysteresis, oversized equipment, missing minimum timers | Review the trends of on/off and timer settings |
| Sensor reads wrong | Wiring, wrong range/scaling, drift, bad thermistor curve | Compare with a handheld reference, and check the raw mA or resistance |
| Intermittent comms | Bus termination/biasing, address conflicts, duplicate MAC (MS/TP), network storms | Check polarity, cable length, terminators, and device counts |
| Nuisance alarms | No delay or deadband, noisy signals | Add on-delay, filtering, and hysteresis |
| Fan fault at startup | Proof delay too short, switch set wrongly, VFD ramp too slow | Compare the start timers with the VFD ramp time |

---

**Conclusion**

PLC-based HVAC and building automation combines thermal/airflow fundamentals, robust I/O design, well-tuned control loops, and carefully structured sequences. Reliable systems come from hardwired safeties, fail-safe design, modular and documented code, standards-based communications, and disciplined commissioning. Energy performance is realized through scheduling, resets, economizers, and variable-speed equipment, supported by trending and diagnostics. Keep the control authority local and secure, and validate every sequence under real operating conditions.

**Related Topics**

- BACnet object modeling and PICS/EDE configuration
- Modbus register mapping and gateway integration
- VFD parameterization and fieldbus control
- ASHRAE Guideline 36 sequences in detail
- PID tuning methods and auto-tuning for thermal processes
- Variable-primary chilled-water plant optimization
- Cleanroom pressure cascade control
- Burner management systems and combustion safety
- Fault detection and diagnostics (FDD) rule design
- Demand response and grid-interactive building controls
- IEC 62443 for building automation networks
- Digital twins and model predictive control for HVAC
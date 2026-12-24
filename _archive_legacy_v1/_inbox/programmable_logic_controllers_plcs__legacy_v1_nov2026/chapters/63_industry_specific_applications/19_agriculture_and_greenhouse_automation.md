## Agriculture and Greenhouse Automation


### Overview

Agriculture and greenhouse automation applies Programmable Logic Controllers (PLCs) to grow, irrigate, feed, climatize, and process crops and livestock. A PLC reads sensors (temperature, humidity, light, soil moisture, flow, pressure, level, electrical conductivity), executes control loops and sequences, drives actuators (vents, screens, valves, pumps, heaters, fans, lights, conveyors), and reports data to supervisory systems.

Agricultural control differs from factory automation in several ways:

- **Living, variable process.** Plant and animal responses depend on weather, genetics, growth stage, and history. The process model is only approximate, so control must tolerate uncertainty.
- **Weather is the dominant disturbance.** Outdoor temperature, solar radiation, wind, and rain drive most control actions, so feedforward from a weather station is common.
- **Slow dynamics with occasional fast events.** Greenhouse air temperature moves over minutes, soil moisture over hours, crop development over weeks. A hail, wind-gust, or rain event requires a fast protective response.
- **Harsh environment.** Humidity, condensation, dust, corrosive fertilizer and ammonia, UV, wide temperature swings, and washdown demand suitable enclosures, conformal coatings, and corrosion-resistant materials.
- **Remote and distributed sites.** Fields, wells, and pivots may lack grid power and wired networks, so solar power, cellular, LoRaWAN, or radio links are common.
- **Economic and regulatory constraints.** Water use, nutrient discharge, energy cost, food safety, and animal welfare rules shape the design.

**Key Points**

- Typical PLC functions are climate control, irrigation and fertigation, lighting, CO₂ enrichment, livestock environment and feeding, grain and produce handling, and monitoring with alarms.
- Failure of a greenhouse control system can destroy a crop within hours (heat, frost, or overwatering), so independent safeties and defined fail-safe behavior are essential.
- Soil, plant, and weather data are noisy. Filtering, sensor validation, and redundancy improve reliability.
- Code samples are illustrative. Behavior varies by PLC platform, scan configuration, sensors, and crop, and every sequence must be validated in commissioning. Numeric values (setpoints, gains, limits) are representative starting points, not recommendations for a specific crop. Agronomists and equipment manufacturers define the actual values.

---

### Application Domains

| Domain | Typical PLC Functions | Typical Controlled Variables |
| --- | --- | --- |
| Greenhouse climate | Ventilation, heating, cooling, screens, humidity, CO₂ | Air temperature, relative humidity, vapour pressure deficit (VPD), CO₂ ppm |
| Irrigation | Valve sequencing, pump and VFD control, soil-moisture or ET-based scheduling | Flow, pressure, soil moisture, volume |
| Fertigation | Dosing of nutrient stock solutions and acid | Electrical conductivity (EC), pH, flow ratio |
| Supplemental lighting | Light staging, dimming, photoperiod, blackout curtains | Photosynthetic photon flux density (PPFD), daily light integral (DLI) |
| Hydroponics / vertical farming | Nutrient loop, tank level, chilling, lighting, HVAC | EC, pH, solution temperature, dissolved oxygen, humidity |
| Livestock housing | Ventilation, heating, feeding, watering, egg or milk handling | Temperature, ammonia, humidity, airflow |
| Post-harvest and storage | Cold rooms, controlled-atmosphere storage, ripening, drying | Temperature, humidity, O₂/CO₂/ethylene |
| Grain handling | Conveyors, bucket elevators, dryers, aeration, silo monitoring | Moisture, temperature, flow, dust |
| Food and produce processing | Washing, sorting, packing, pasteurizing | Flow, temperature, dwell time, pathogen-control parameters |
| Farm infrastructure | Pumps, wells, biogas, solar, backup power | Level, pressure, power, run time |

---

### System Architecture

A typical installation has field devices, local PLCs per zone or process, a supervisory layer, and optional cloud or farm-management integration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 500" width="840" height="500" role="img" aria-labelledby="agri-title">
<title id="agri-title">Greenhouse Automation Architecture (svg_diagram)</title>
<rect x="0" y="0" width="840" height="500" fill="#ffffff" stroke="#cccccc" />
<text x="420" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#111111">Greenhouse Automation Architecture (svg_diagram)</text>
<rect x="30" y="45" width="780" height="100" rx="8" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="45" y="66" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Supervisory and Cloud</text>
<rect x="50" y="85" width="220" height="45" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="160" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">HMI / SCADA / Mobile app</text>
<rect x="300" y="85" width="220" height="45" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="410" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Historian / Farm management</text>
<rect x="550" y="85" width="240" height="45" rx="5" fill="#ffffff" stroke="#4a6fa5" />
<text x="670" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Weather service / Analytics</text>
<line x1="420" y1="145" x2="420" y2="185" stroke="#333333" stroke-width="2" marker-start="url(#arrAg)" marker-end="url(#arrAg)" />
<text x="432" y="170" font-family="sans-serif" font-size="12" fill="#111111">Ethernet, OPC UA, MQTT, Modbus TCP, cellular</text>
<rect x="30" y="185" width="780" height="100" rx="8" fill="#e6f4ea" stroke="#3c8d5a" />
<text x="45" y="206" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Control Level</text>
<rect x="50" y="225" width="170" height="45" rx="5" fill="#ffffff" stroke="#3c8d5a" />
<text x="135" y="252" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Climate PLC</text>
<rect x="240" y="225" width="170" height="45" rx="5" fill="#ffffff" stroke="#3c8d5a" />
<text x="325" y="252" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Irrigation / Fertigation PLC</text>
<rect x="430" y="225" width="170" height="45" rx="5" fill="#ffffff" stroke="#3c8d5a" />
<text x="515" y="252" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Lighting / CO2 PLC</text>
<rect x="620" y="225" width="170" height="45" rx="5" fill="#ffffff" stroke="#3c8d5a" />
<text x="705" y="252" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Remote I/O / Gateways</text>
<line x1="420" y1="285" x2="420" y2="325" stroke="#333333" stroke-width="2" marker-start="url(#arrAg)" marker-end="url(#arrAg)" />
<text x="432" y="310" font-family="sans-serif" font-size="12" fill="#111111">4-20 mA, 0-10 V, RS-485, SDI-12, LoRaWAN</text>
<rect x="30" y="325" width="780" height="100" rx="8" fill="#fff4e5" stroke="#c77700" />
<text x="45" y="346" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Field Level</text>
<rect x="50" y="365" width="230" height="45" rx="5" fill="#ffffff" stroke="#c77700" />
<text x="165" y="392" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Sensors: T, RH, PAR, CO2, EC, pH, soil</text>
<rect x="300" y="365" width="230" height="45" rx="5" fill="#ffffff" stroke="#c77700" />
<text x="415" y="392" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Weather station: wind, rain, radiation</text>
<rect x="550" y="365" width="240" height="45" rx="5" fill="#ffffff" stroke="#c77700" />
<text x="670" y="392" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Actuators: vents, valves, pumps, VFDs</text>
<line x1="420" y1="425" x2="420" y2="445" stroke="#333333" stroke-width="2" marker-end="url(#arrAg)" />
<rect x="30" y="445" width="780" height="40" rx="8" fill="#f3e8ff" stroke="#7a4fa3" />
<text x="420" y="470" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Crop / Livestock / Soil / Water / Energy</text>
</svg>

Architecture notes:

- **Autonomy:** Each PLC should continue local control with its last-valid setpoints if the supervisory link or cloud connection is lost.
- **Network choice:** Use wired Ethernet or RS-485 within buildings, and fiber between buildings where lightning exposure is high. Wireless (LoRaWAN, cellular, Zigbee, proprietary radio) suits distributed soil sensors and remote pumps.
- **Power:** Remote sites often use solar panels, batteries, and low-power controllers with sleep modes.
- **Lightning and surge protection:** Open fields and long cable runs make surge protective devices, proper grounding, and isolation of analog signals important.

---

### Sensors and Field Devices

| Measurement | Common Sensor | Notes |
| --- | --- | --- |
| Air temperature | RTD (Pt100/Pt1000), thermistor, digital | Use aspirated, shielded sensors to avoid solar radiation error |
| Relative humidity | Capacitive sensor | Drifts over time and condenses easily, so calibrate periodically |
| Solar radiation / PAR | Pyranometer, quantum sensor | Indoor and outdoor sensors drive lighting and screen logic |
| CO₂ | NDIR sensor | Check auto-calibration behavior and the effect of humidity |
| Soil moisture | Capacitance (FDR), TDR, tensiometer | Readings depend on soil type and sensor installation, so calibrate per site |
| Soil/substrate EC | Embedded EC probe | Temperature-compensate |
| Water EC | Conductivity cell | Inline dosing control and drain monitoring |
| pH | Glass electrode or ISFET | Regular cleaning and calibration needed, since fouling is common |
| Flow | Magnetic, turbine, paddlewheel | Magnetic meters tolerate fertilizer solutions well |
| Pressure | 4-20 mA transmitter | Pump protection and irrigation uniformity |
| Level | Ultrasonic, hydrostatic, float switches | Tanks and reservoirs |
| Wind speed/direction | Cup/vane or ultrasonic | Drives vent windward/leeward logic and wind protection |
| Rain | Tipping bucket, optical rain sensor | Closes vents, controls fogging |
| Animal environment | Temperature, humidity, NH₃, CO₂ | Ammonia sensors drift and need frequent verification |

#### Analog Scaling and Sensor Validation

Engineering value from a 4–20 mA signal:

$$EU = EU_{min} + \frac{I - 4}{16}\,(EU_{max} - EU_{min})$$

**Example**

A 0–14 pH transmitter reading 12 mA:

$$pH = 0 + \frac{12 - 4}{16} \times 14 = 7.0$$

A reading below roughly 3.6 mA or above roughly 21 mA commonly indicates a wire break or sensor fault (NAMUR NE43 convention). Control logic should flag the fault and avoid acting on invalid data.

```pascal
FUNCTION_BLOCK FB_Analog4_20
VAR_INPUT
    rMilliAmp : REAL;
    rEuMin    : REAL;
    rEuMax    : REAL;
    rFilterS  : REAL := 5.0;     // first-order filter time constant, s
    rCycleS   : REAL := 0.5;
    rSubst    : REAL := 0.0;     // value held on fault if no previous valid value
END_VAR
VAR_OUTPUT
    rValue : REAL;
    bFault : BOOL;
END_VAR
VAR
    rRaw, rAlpha : REAL;
    bInit        : BOOL;
END_VAR

bFault := (rMilliAmp < 3.6) OR (rMilliAmp > 21.0);

IF NOT bFault THEN
    rRaw := rEuMin + (LIMIT(4.0, rMilliAmp, 20.0) - 4.0) / 16.0 * (rEuMax - rEuMin);
    IF NOT bInit THEN
        rValue := rRaw;  bInit := TRUE;
    ELSE
        rAlpha := rCycleS / (rFilterS + rCycleS);
        rValue := rValue + rAlpha * (rRaw - rValue);
    END_IF
ELSIF NOT bInit THEN
    rValue := rSubst;           // hold last valid value otherwise
END_IF
END_FUNCTION_BLOCK
```

#### Averaging and Redundancy

A greenhouse compartment commonly uses several temperature and humidity sensors, since gradients exist between height levels and between sun-exposed and shaded zones. Combine them with a median or a trimmed mean, and reject any sensor that deviates from the group beyond a threshold, so one failed sensor does not drive the climate.

```pascal
FUNCTION_BLOCK FB_Median3
VAR_INPUT
    rA, rB, rC : REAL;
    bOkA, bOkB, bOkC : BOOL;
END_VAR
VAR_OUTPUT
    rOut  : REAL;
    iGood : INT;
    bOk   : BOOL;
END_VAR
VAR
    rMin, rMax : REAL;
END_VAR

iGood := BOOL_TO_INT(bOkA) + BOOL_TO_INT(bOkB) + BOOL_TO_INT(bOkC);
bOk   := TRUE;

IF iGood = 3 THEN
    rMin := MIN(rA, MIN(rB, rC));
    rMax := MAX(rA, MAX(rB, rC));
    rOut := rA + rB + rC - rMin - rMax;           // median of three
ELSIF iGood = 2 THEN
    IF bOkA AND bOkB THEN rOut := (rA + rB) / 2.0;
    ELSIF bOkA AND bOkC THEN rOut := (rA + rC) / 2.0;
    ELSE rOut := (rB + rC) / 2.0;
    END_IF
ELSIF iGood = 1 THEN
    IF bOkA THEN rOut := rA; ELSIF bOkB THEN rOut := rB; ELSE rOut := rC; END_IF
ELSE
    bOk := FALSE;                                 // hold the last output; alarm
END_IF
END_FUNCTION_BLOCK
```

#### Actuators

| Actuator | Typical Control | Considerations |
| --- | --- | --- |
| Roof/side vents | Rack-and-pinion motors with open/close contactors, or modulating drives | Position feedback via potentiometer or limit switches, with travel timeouts |
| Energy/shade screens | Motors with position control | Stepped positions avoid light/temperature shocks |
| Heating valves/boilers | 0–10 V or 4–20 mA, or boiler modulation | Mixing valve for water temperature |
| Fans/circulation fans | Contactors or VFDs | Staging reduces power and noise |
| Fogging/cooling pads | Pump and solenoid valves | Interlock with wind and humidity limits |
| Irrigation valves | 24 VAC or latching solenoids | Staggered operation to limit inrush and pressure surges |
| Dosing pumps | Pulse, 4–20 mA, or fieldbus | Proportional to flow and monitored for failure |
| Grow lights (LED/HPS) | Relay, 0–10 V dimming, DALI, or fieldbus | Heat and electrical load staging |

Where motors move vents or screens, use two-direction interlocks (open and close contactors must never be energized together), limit switches in hardware, and motor protection.

---

### Greenhouse Climate Control

#### Heat and Moisture Balance

The greenhouse air temperature follows an energy balance of heating, solar gain, ventilation, cover conduction, and evapotranspiration. A simplified lumped model for air temperature $T_i$ is:

$$C\,\frac{dT_i}{dt} = Q_{heat} + Q_{solar} - U A\,(T_i - T_o) - \rho c_p \dot{V}\,(T_i - T_o) - \lambda E$$

where $C$ is thermal capacity (J/K), $UA$ is the cover heat loss coefficient (W/K), $\dot{V}$ is the ventilation flow (m³/s), $\rho c_p \approx 1200$ J/(m³·K) for air, $\lambda$ is the latent heat of vaporization, and $E$ is the evapotranspiration rate. This model is a guide to the direction and size of effects, not a calibrated design tool.

Ventilation heat removal rate for a flow $\dot{V}$ and temperature difference $\Delta T$:

$$Q_{vent} = \rho c_p\,\dot{V}\,\Delta T$$

**Example**

A greenhouse with a ventilation flow of 5 m³/s and an indoor-outdoor difference of 4 K removes:

$$Q_{vent} = 1200 \times 5 \times 4 = 24{,}000\ \text{W} = 24\ \text{kW}$$

Air exchange rate for a volume $V$:

$$ACH = \frac{3600\,\dot{V}}{V}$$

#### Vapour Pressure Deficit

VPD is the difference between the saturation vapour pressure at the air temperature and the actual vapour pressure. It is a more direct driver of plant transpiration than relative humidity alone. The saturation vapour pressure over water (Tetens approximation, $T$ in °C, result in kPa) is:

$$e_s(T) = 0.6108\,\exp\!\left(\frac{17.27\,T}{T + 237.3}\right)$$

and:

$$VPD = e_s(T)\,\left(1 - \frac{RH}{100}\right)$$

**Example**

At 24 °C and 70 % RH:

$$e_s = 0.6108\,\exp\!\left(\frac{17.27 \times 24}{261.3}\right) \approx 2.98\ \text{kPa}, \qquad VPD = 2.98 \times 0.30 \approx 0.89\ \text{kPa}$$

Many crops are managed within a band of roughly 0.5 to 1.2 kPa, but the ideal band depends on the species and growth stage [Inference: crop-specific guidance varies]. Leaf temperature differs from air temperature, so some systems compute leaf-to-air VPD.

```pascal
FUNCTION Vpd_kPa : REAL
VAR_INPUT
    rTempC : REAL;
    rRH    : REAL;     // percent, 0..100
END_VAR
VAR
    rEs : REAL;
END_VAR

rEs := 0.6108 * EXP(17.27 * rTempC / (rTempC + 237.3));
Vpd_kPa := rEs * (1.0 - LIMIT(0.0, rRH, 100.0) / 100.0);
END_FUNCTION
```

#### Climate Control Strategy

Greenhouse controllers coordinate several actuators against several goals (temperature, humidity, CO₂, light) with limited actuators. A typical priority arrangement is:

1. **Protection first:** Wind and rain protection of vents, frost protection, and over-temperature response.
2. **Temperature:** Heat when below the heating setpoint, ventilate or cool when above the cooling setpoint, and keep a deadband between them so heating and ventilation do not fight.
3. **Humidity:** Dehumidify by combining mild heating with ventilation (the "heat and vent" method) when RH is high, and humidify (fog or mist) when VPD is too high.
4. **CO₂:** Enrich when vents are nearly closed and light is sufficient. Reduce the target as ventilation increases.
5. **Energy savings:** Use screens at night to reduce heat loss, and shade screens or whitewash to reduce midday load.

Setpoints commonly vary by time of day, solar radiation, and crop growth stage. A day/night schedule with a ramp at sunrise and sunset avoids sudden transitions. Increasing the heating setpoint with solar radiation, or lowering the night setpoint modestly, saves energy. Whether such strategies suit a specific crop is an agronomic decision.

```mermaid
flowchart TD
    A["Read sensors and weather"] --> B{"Protection condition?<br/>wind, rain, frost, sensor fault"}
    B -- Yes --> C["Apply protective action:<br/>close vents, apply safe heat, alarm"]
    B -- No --> D["Select active setpoints<br/>day/night, radiation, crop stage"]
    D --> E{"Temperature vs setpoints"}
    E -- Below heating SP --> F["Heating PI and pipe temperature"]
    E -- Between SPs --> G["Hold vent at minimum, check humidity"]
    E -- Above cooling SP --> H["Vent PI, then screens, fogging, fans"]
    F --> I{"Humidity too high?"}
    G --> I
    H --> I
    I -- Yes --> J["Minimum pipe heat plus minimum vent opening"]
    I -- No --> K{"VPD too high?"}
    J --> L["CO2 enrichment decision"]
    K -- Yes --> M["Fogging or misting within limits"]
    K -- No --> L
    M --> L
    L --> N["Write outputs and log data"]
```

#### Heating Control

Heating power from a hot-water pipe system is roughly proportional to the temperature difference between the pipe and the air raised to a power near 1.25 [Inference: depends on pipe geometry and installation]. Controllers typically set a flow temperature from a PI loop with limits (minimum pipe temperature for humidity control, maximum for plant safety).

The next block is an air-temperature loop that drives the heating flow temperature setpoint, with a limit on the pipe temperature range. It uses a PI block with a defined sign convention (the output increases when the air is below the setpoint).

```pascal
FUNCTION_BLOCK FB_PI
VAR_INPUT
    bEnable   : BOOL;
    rPV       : REAL;
    rSP       : REAL;
    rKp       : REAL := 1.0;
    rTiSec    : REAL := 60.0;     // 0 disables integral
    rCycleSec : REAL := 1.0;
    rOutMin   : REAL := 0.0;
    rOutMax   : REAL := 100.0;
    rTrack    : REAL := 0.0;      // output used while disabled
    bReverse  : BOOL := FALSE;    // TRUE: output rises as PV falls (heating)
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

rUnsat := rKp * rErr + rI + rIncr;
IF NOT ((rUnsat > rOutMax AND rIncr > 0.0) OR (rUnsat < rOutMin AND rIncr < 0.0)) THEN
    rI := rI + rIncr;
END_IF

rUnsat := rKp * rErr + rI;
rOut   := LIMIT(rOutMin, rUnsat, rOutMax);
bSat   := (rUnsat > rOutMax) OR (rUnsat < rOutMin);
END_FUNCTION_BLOCK

FUNCTION_BLOCK FB_GhHeating
VAR_INPUT
    bEnable     : BOOL;
    rAirTemp    : REAL;
    rHeatSP     : REAL;               // heating setpoint, degC
    rPipeMinC   : REAL := 25.0;       // minimum pipe temperature (humidity control)
    rPipeMaxC   : REAL := 75.0;       // maximum pipe temperature (plant/pipe limit)
    bHumidityBoost : BOOL;            // high humidity: force minimum pipe temperature
    rCycleSec   : REAL := 2.0;
END_VAR
VAR_OUTPUT
    rPipeSP : REAL;                   // flow temperature setpoint for the mixing valve loop
END_VAR
VAR
    pi : FB_PI;
END_VAR

pi(bEnable := bEnable, rPV := rAirTemp, rSP := rHeatSP,
   rKp := 6.0, rTiSec := 300.0, rCycleSec := rCycleSec,
   rOutMin := rPipeMinC, rOutMax := rPipeMaxC, rTrack := rPipeMinC, bReverse := TRUE);

rPipeSP := pi.rOut;
IF bHumidityBoost THEN
    rPipeSP := MAX(rPipeSP, rPipeMinC + 5.0);
END_IF
rPipeSP := LIMIT(rPipeMinC, rPipeSP, rPipeMaxC);
END_FUNCTION_BLOCK
```

#### Ventilation Control

Vent opening is usually modulated by a PI loop on air temperature, with these corrections:

- **Wind and rain limits:** Limit the maximum opening as wind speed rises and close the windward side first. Close the vents on rain according to the crop and vent type.
- **Minimum opening:** A small minimum opening for humidity and CO₂ exchange.
- **Rate limits:** A maximum movement per cycle avoids rapid vent travel and stress on the actuator.
- **Outdoor-based interlocks:** Keep vents closed at low outdoor temperature unless humidity control requires an opening.
- **Position feedback and travel timeout:** Raise an alarm if the actuator does not reach the commanded position in time.

The wind limit below reduces the permitted vent opening linearly between a start and an end wind speed:

$$Vent_{max} = 100 - (100 - Vent_{floor})\cdot\frac{\mathrm{clamp}(w - w_1,\ 0,\ w_2 - w_1)}{w_2 - w_1}$$

where $w$ is the measured wind speed, $w_1$ is the wind speed at which limiting starts, $w_2$ is the speed at which the opening is limited to $Vent_{floor}$, and $\mathrm{clamp}(x, a, b)$ limits $x$ to $[a, b]$.

```pascal
FUNCTION_BLOCK FB_GhVentilation
VAR_INPUT
    bEnable      : BOOL;
    rAirTemp     : REAL;
    rCoolSP      : REAL;
    rWind        : REAL;            // m/s (windward side)
    bRain        : BOOL;
    rRainVentMax : REAL := 10.0;    // % opening allowed when raining
    rMinVent     : REAL := 2.0;     // % minimum opening
    rW1          : REAL := 8.0;     // m/s, start limiting
    rW2          : REAL := 18.0;    // m/s, maximum limiting
    rVentFloor   : REAL := 0.0;     // % at w2
    bHumidityVent: BOOL;            // request a minimum opening for dehumidification
    rHumVentPct  : REAL := 10.0;
    rMaxStepPct  : REAL := 2.0;     // maximum change per cycle
    rCycleSec    : REAL := 5.0;
END_VAR
VAR_OUTPUT
    rVentCmd : REAL;                // % opening command
END_VAR
VAR
    pi      : FB_PI;
    rLimit  : REAL;
    rTarget : REAL;
    rFrac   : REAL;
END_VAR

pi(bEnable := bEnable, rPV := rAirTemp, rSP := rCoolSP,
   rKp := 15.0, rTiSec := 240.0, rCycleSec := rCycleSec,
   rOutMin := 0.0, rOutMax := 100.0, rTrack := rMinVent, bReverse := FALSE);

rTarget := pi.rOut;
IF bHumidityVent THEN
    rTarget := MAX(rTarget, rHumVentPct);
END_IF
rTarget := MAX(rTarget, rMinVent);

// Wind limit
IF rW2 > rW1 THEN
    rFrac  := LIMIT(0.0, (rWind - rW1) / (rW2 - rW1), 1.0);
ELSE
    rFrac  := 0.0;
END_IF
rLimit := 100.0 - (100.0 - rVentFloor) * rFrac;
rTarget := MIN(rTarget, rLimit);

// Rain limit
IF bRain THEN
    rTarget := MIN(rTarget, rRainVentMax);
END_IF

// Rate limit toward the target
IF rTarget > rVentCmd + rMaxStepPct THEN
    rVentCmd := rVentCmd + rMaxStepPct;
ELSIF rTarget < rVentCmd - rMaxStepPct THEN
    rVentCmd := rVentCmd - rMaxStepPct;
ELSE
    rVentCmd := rTarget;
END_IF
rVentCmd := LIMIT(0.0, rVentCmd, 100.0);
END_FUNCTION_BLOCK
```

A wind or storm closure should have priority and should be fast. Where wind-driven damage is a real risk, add an independent anemometer-triggered hardware relay or a manual override.

#### Energy and Shade Screens

Screens are typically driven by outdoor temperature and radiation:

- **Energy screen (night):** Close below an outdoor temperature threshold or at sunset. Open at sunrise or when radiation rises above a threshold. A small gap (a "humidity gap") prevents moisture build-up beneath the screen.
- **Shade screen (day):** Close when radiation exceeds a threshold, and open when it drops, with hysteresis and minimum-position hold times to prevent cycling.

```pascal
FUNCTION_BLOCK FB_ShadeScreen
VAR_INPUT
    rRadiation : REAL;               // W/m2 outdoors
    rCloseAbove : REAL := 700.0;
    rOpenBelow  : REAL := 500.0;
    tConfirm    : TIME := T#3M;      // condition must persist
    tMinHold    : TIME := T#10M;     // minimum time between movements
    bLockOpen   : BOOL;              // wind, fault, or manual lockout
END_VAR
VAR_OUTPUT
    bCloseCmd : BOOL;                // TRUE = shade screen closed
END_VAR
VAR
    tonClose : TON;
    tonOpen  : TON;
    tonHold  : TON;
    bMoving  : BOOL;
END_VAR

tonClose(IN := rRadiation > rCloseAbove, PT := tConfirm);
tonOpen(IN := rRadiation < rOpenBelow, PT := tConfirm);
tonHold(IN := bMoving, PT := tMinHold);

IF bLockOpen THEN
    bCloseCmd := FALSE;
    bMoving   := FALSE;
ELSIF NOT bMoving THEN
    IF tonClose.Q AND NOT bCloseCmd THEN
        bCloseCmd := TRUE;  bMoving := TRUE;
    ELSIF tonOpen.Q AND bCloseCmd THEN
        bCloseCmd := FALSE; bMoving := TRUE;
    END_IF
ELSIF tonHold.Q THEN
    bMoving := FALSE;
END_IF
END_FUNCTION_BLOCK
```

#### CO₂ Enrichment

CO₂ raises photosynthesis rates in closed greenhouses when light is sufficient. The supply may come from bottled liquid CO₂, flue gas from boilers (with cleaning), or dedicated burners.

- **Enable conditions:** Vents mostly closed, light above a threshold, and a day schedule.
- **Setpoint reduction with ventilation:** As vents open, enrichment loses efficiency. Lower the target (for example toward the outdoor concentration of around 420 ppm) when vents are open more than a limit.
- **Safety:** Occupant safety matters, because CO₂ above a few thousand ppm is hazardous. Use separate CO₂ detectors with alarms and interlocks that stop enrichment and (if configured) trigger ventilation on a high reading.
- **Dosing approximation:** The CO₂ mass flow required to raise the concentration of a volume $V$ by $\Delta C$ (ppm by volume) is $m \approx \rho_{CO_2} V \Delta C \times 10^{-6}$ at the gas density of CO₂, about 1.8 kg/m³ at typical room conditions, before accounting for leakage and plant uptake.

```pascal
FUNCTION_BLOCK FB_Co2Enrich
VAR_INPUT
    bEnable      : BOOL;
    rCo2ppm      : REAL;
    rSPppm       : REAL := 800.0;
    rOutdoorPpm  : REAL := 420.0;
    rVentPct     : REAL;
    rVentCutoff  : REAL := 20.0;     // above this opening, enrichment is limited
    rLightWm2    : REAL;
    rLightMin    : REAL := 100.0;
    rSafetyMax   : REAL := 1500.0;   // independent high limit, ppm
    rHyst        : REAL := 50.0;
    bSensorOK    : BOOL;
END_VAR
VAR_OUTPUT
    bValve   : BOOL;
    bHighAlm : BOOL;
END_VAR
VAR
    rTarget : REAL;
END_VAR

IF rVentPct <= rVentCutoff THEN
    rTarget := rSPppm;
ELSE
    // Interpolate down toward the outdoor level as vents open to 100 %
    rTarget := rSPppm - (rSPppm - rOutdoorPpm) * LIMIT(0.0, (rVentPct - rVentCutoff) / (100.0 - rVentCutoff), 1.0);
END_IF

bHighAlm := (rCo2ppm > rSafetyMax) OR (NOT bSensorOK);

IF NOT bEnable OR bHighAlm OR (rLightWm2 < rLightMin) THEN
    bValve := FALSE;
ELSIF rCo2ppm < (rTarget - rHyst) THEN
    bValve := TRUE;
ELSIF rCo2ppm > rTarget THEN
    bValve := FALSE;
END_IF
END_FUNCTION_BLOCK
```

A fail-safe design closes the CO₂ supply valve on power loss (spring-return, energize-to-open).

#### Humidity Management

High humidity promotes disease. Typical measures are:

- **Heat and vent:** A modest pipe temperature rise plus a small vent opening to remove moisture.
- **Dehumidification units:** Condensing or desiccant dehumidifiers in closed greenhouses.
- **Circulation fans:** Reduce microclimate pockets and leaf wetness.
- **Humidification:** High-pressure fog, mist, or pad-and-fan evaporative cooling when VPD is too high, interlocked with rain, wind, and vent state.

---

### Irrigation Control

#### Water Requirement Concepts

Reference evapotranspiration $ET_0$ estimates the water demand of a standard reference crop. The FAO Penman–Monteith equation is:

$$ET_0 = \frac{0.408\,\Delta\,(R_n - G) + \gamma\,\frac{900}{T + 273}\,u_2\,(e_s - e_a)}{\Delta + \gamma\,(1 + 0.34\,u_2)}$$

where $\Delta$ is the slope of the saturation vapour pressure curve, $R_n$ is net radiation, $G$ is soil heat flux, $\gamma$ is the psychrometric constant, $T$ is mean air temperature, $u_2$ is the wind speed at 2 m, and $(e_s - e_a)$ is the vapour pressure deficit. $ET_0$ is in mm/day for daily inputs. The crop water use is:

$$ET_c = K_c \times ET_0$$

where $K_c$ is the crop coefficient, which changes with growth stage.

**Example**

With $ET_0 = 5.0$ mm/day and $K_c = 0.9$:

$$ET_c = 0.9 \times 5.0 = 4.5\ \text{mm/day}$$

One millimetre of water over one square metre equals 1 L, so 4.5 mm/day over a 1,000 m² bay is 4,500 L/day before efficiency losses. With an irrigation efficiency $E_a$, the gross requirement is $ET_c / E_a$.

In a greenhouse, a simple radiation-based approach is common. Irrigation is triggered after a set integrated solar radiation (for example, a quantity in J/cm² per interval), because transpiration tracks radiation closely. The trigger value depends on the crop and substrate.

#### Scheduling Methods

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Time-based | Fixed start times and durations | Simple, robust | Ignores weather and crop state |
| Radiation- or ET-based | Irrigate after accumulated radiation or ET | Tracks plant demand | Needs a weather sensor and calibration |
| Soil/substrate moisture | Start when moisture drops below a threshold, stop at a target | Responds to the root zone | Sensor placement and calibration issues |
| Tensiometer (soil water potential) | Trigger at a tension threshold | Direct measure of availability | Maintenance of instruments |
| Drain-based (substrate) | Adjust irrigation to maintain a target drain percentage | Feedback from crop uptake | Requires drain measurement |
| Combined | Radiation start with moisture override | Robust, adaptive | More tuning |

The leaching fraction (portion of applied water that drains) controls salt build-up:

$$LF = \frac{V_{drain}}{V_{applied}}$$

#### Valve Sequencing and Hydraulics

Irrigation zones share a pump and pipe network, so the sequence must keep the flow within the pump and pipe capacity. Typical rules:

- Start the pump only after at least one valve is confirmed open (or use a pressure relief or bypass), and open the next valve before closing the previous one to avoid dead-head pressure surges.
- Limit the number of simultaneously open valves to the available flow.
- Use a VFD with a pressure setpoint when the flow demand varies.
- Protect the pump with dry-run protection (low level, low suction pressure, or low motor current), over-pressure protection, and overload protection.
- Check the flow against the expected flow per zone to detect leaks (high flow) and blockages (low flow).

Hydraulic power for a pump with flow $Q$ (m³/s), head $H$ (m), and total efficiency $\eta$:

$$P = \frac{\rho\,g\,Q\,H}{\eta}$$

**Example**

For $Q = 0.01$ m³/s (10 L/s), $H = 40$ m, and $\eta = 0.6$:

$$P = \frac{1000 \times 9.81 \times 0.01 \times 40}{0.6} \approx 6{,}540\ \text{W}$$

#### PLC Logic: Zone Irrigation Scheduler

This block irrigates a set of zones in sequence. It allows each zone a duration, checks the flow, provides overlap between valves, and supports an abort.

```pascal
TYPE ST_IrrZone :
STRUCT
    bEnabled     : BOOL;
    tDuration    : TIME;
    rMinFlowLpm  : REAL;       // expected minimum flow, L/min
    rMaxFlowLpm  : REAL;       // expected maximum flow, L/min
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_IrrigationSequencer
VAR_INPUT
    bStart      : BOOL;
    bAbort      : BOOL;
    aZone       : ARRAY[1..8] OF ST_IrrZone;
    iZoneCount  : INT := 8;
    rFlowLpm    : REAL;
    bPressureOK : BOOL;                 // supply pressure within limits
    bLevelOK    : BOOL;                 // source tank level adequate
    tOverlap    : TIME := T#3S;
    tFlowSettle : TIME := T#20S;        // ignore flow checks while the zone fills
    tFlowFault  : TIME := T#15S;
    bReset      : BOOL;
END_VAR
VAR_OUTPUT
    aValve   : ARRAY[1..8] OF BOOL;
    bPump    : BOOL;
    iState   : INT;                     // 0 idle, 1 opening, 2 running, 3 overlap, 4 complete, 5 fault
    iZone    : INT;
    iFault   : INT;                     // 1 low flow, 2 high flow, 3 pressure/level, 4 abort
    rApplied : REAL;                    // litres applied in the current zone
END_VAR
VAR
    rtStart  : R_TRIG;
    tonRun   : TON;
    tonOvl   : TON;
    tonSet   : TON;
    tonLow, tonHigh : TON;
    i        : INT;
    bFlowOK  : BOOL;
END_VAR

rtStart(CLK := bStart);

// find the next enabled zone helper is inline below
tonRun(IN := (iState = 2), PT := aZone[MAX(iZone,1)].tDuration);
tonOvl(IN := (iState = 3), PT := tOverlap);
tonSet(IN := (iState = 2), PT := tFlowSettle);

tonLow(IN := (iState = 2) AND tonSet.Q AND (rFlowLpm < aZone[MAX(iZone,1)].rMinFlowLpm), PT := tFlowFault);
tonHigh(IN := (iState = 2) AND tonSet.Q AND (rFlowLpm > aZone[MAX(iZone,1)].rMaxFlowLpm), PT := tFlowFault);

IF (iState = 2) THEN
    rApplied := rApplied + rFlowLpm / 60.0 * 0.5;    // assumes a 0.5 s task period
END_IF

IF bAbort AND (iState >= 1) AND (iState <= 3) THEN
    iFault := 4;  iState := 5;
END_IF
IF (iState >= 1) AND (iState <= 3) AND NOT (bPressureOK AND bLevelOK) THEN
    iFault := 3;  iState := 5;
END_IF

CASE iState OF
    0:  IF rtStart.Q AND bPressureOK AND bLevelOK THEN
            iZone := 0;  iFault := 0;
            // locate the first enabled zone
            FOR i := 1 TO iZoneCount DO
                IF iZone = 0 AND aZone[i].bEnabled THEN iZone := i; END_IF
            END_FOR
            IF iZone > 0 THEN rApplied := 0.0;  iState := 1; ELSE iState := 4; END_IF
        END_IF

    1:  iState := 2;                      // valve opens on the next scan (see outputs)

    2:  IF tonLow.Q THEN
            iFault := 1;  iState := 5;
        ELSIF tonHigh.Q THEN
            iFault := 2;  iState := 5;
        ELSIF tonRun.Q THEN
            iState := 3;
        END_IF

    3:  IF tonOvl.Q THEN
            // advance to the next enabled zone
            i := iZone + 1;
            WHILE (i <= iZoneCount) AND NOT aZone[i].bEnabled DO
                i := i + 1;
            END_WHILE
            IF i <= iZoneCount THEN
                iZone := i;  rApplied := 0.0;  iState := 2;
            ELSE
                iState := 4;
            END_IF
        END_IF

    4:  IF NOT bStart THEN iState := 0; END_IF

    5:  IF bReset THEN iState := 0; END_IF
END_CASE

// Valve and pump outputs (valves stay de-energized in idle, complete, and fault)
FOR i := 1 TO 8 DO
    aValve[i] := FALSE;
END_FOR
IF (iState >= 1) AND (iState <= 2) AND (iZone >= 1) THEN
    aValve[iZone] := TRUE;
ELSIF (iState = 3) THEN
    aValve[iZone] := TRUE;                 // overlap: current valve stays open
    IF iZone < iZoneCount THEN
        // open the next enabled zone while the pump continues
        FOR i := iZone + 1 TO iZoneCount DO
            IF aZone[i].bEnabled THEN aValve[i] := TRUE; EXIT; END_IF
        END_FOR
    END_IF
END_IF
bPump := (iState >= 1) AND (iState <= 3) AND bPressureOK AND bLevelOK;
END_FUNCTION_BLOCK
```

The listing demonstrates the sequencing pattern. It assumes a 0.5 s task period for volume accumulation and omits item details such as valve-position feedback. Production code should use the actual cycle time and confirm the valve positions where feedback exists.

#### Pump and VFD Control

A pressure PI loop drives a VFD speed reference to hold a constant line pressure. Pumps follow the affinity laws, so flow scales with speed and power with the cube of speed:

$$\frac{Q_2}{Q_1} = \frac{N_2}{N_1}, \qquad \frac{H_2}{H_1} = \left(\frac{N_2}{N_1}\right)^2, \qquad \frac{P_2}{P_1} = \left(\frac{N_2}{N_1}\right)^3$$

Include a minimum speed (for motor cooling and pump seal lubrication), a ramp, a sleep (stop) function when demand is zero, and protection against pump deadhead and dry running.

#### Soil Moisture Control with Hysteresis

```pascal
FUNCTION_BLOCK FB_SoilMoistureTrigger
VAR_INPUT
    rVWC_pct      : REAL;           // volumetric water content, %
    bSensorOK     : BOOL;
    rStartBelow   : REAL := 22.0;
    rStopAbove    : REAL := 30.0;
    bAllowed      : BOOL;           // time window, rain, tank level, etc.
    tMaxRun       : TIME := T#30M;
    tMinInterval  : TIME := T#2H;
    tFailsafeRun  : TIME := T#5M;   // used if the sensor fails (time-based fallback)
END_VAR
VAR_OUTPUT
    bIrrigate : BOOL;
    bAlarm    : BOOL;
END_VAR
VAR
    tonMax  : TON;
    tonGap  : TON;
    tonFail : TON;
    bWasOn  : BOOL;
END_VAR

tonMax(IN := bIrrigate, PT := tMaxRun);
tonGap(IN := NOT bIrrigate, PT := tMinInterval);

IF NOT bAllowed THEN
    bIrrigate := FALSE;
ELSIF bSensorOK THEN
    IF NOT bIrrigate AND tonGap.Q AND (rVWC_pct < rStartBelow) THEN
        bIrrigate := TRUE;
    ELSIF bIrrigate AND ((rVWC_pct >= rStopAbove) OR tonMax.Q) THEN
        bIrrigate := FALSE;
    END_IF
ELSE
    // Sensor failed: short time-based run on interval and raise an alarm
    IF NOT bIrrigate AND tonGap.Q THEN
        bIrrigate := TRUE;
    ELSIF bIrrigate AND tonFail.Q THEN
        bIrrigate := FALSE;
    END_IF
END_IF
tonFail(IN := bIrrigate AND NOT bSensorOK, PT := tFailsafeRun);

bAlarm := NOT bSensorOK OR tonMax.Q;
END_FUNCTION_BLOCK
```

Soil moisture values depend on soil texture, so thresholds must be derived from site calibration (field capacity and wilting point). Overwatering is as damaging as underwatering, so the maximum-run timer is an important protective feature.

---

### Fertigation and Nutrient Control

#### EC and pH Basics

Electrical conductivity (EC) is a proxy for the total dissolved ion concentration, and pH measures acidity. Nutrient solutions are commonly managed to a target EC (in mS/cm or dS/m) and a target pH (often in the mildly acidic range for hydroponic crops, with crop-specific bands) [Inference: crop-specific]. EC reading depends on temperature, so compensate to 25 °C:

$$EC_{25} = \frac{EC_T}{1 + \alpha\,(T - 25)}$$

with $\alpha \approx 0.02$ per °C as a typical temperature coefficient for nutrient solutions (check the analyzer's setting).

#### Dosing Methods

- **Proportional (ratio) injection:** Inject stock solution in proportion to the irrigation flow (for example, 1:100). This is robust and simple.
- **Feedback EC/pH control:** A PI loop adjusts dosing to hit EC and pH at a mixing tank or inline sensor.
- **Batch mixing:** Fill a tank to a volume, dose, mix, and verify before release.
- **Multi-channel dosing:** Separate channels for fertilizer A, B, and acid or base, so incompatible stock solutions never mix in concentrated form.

The dilution and ratio relations are:

$$C_{final} = \frac{C_{stock}\,V_{stock}}{V_{stock} + V_{water}}$$

**Example**

To add 2 mS/cm of stock EC contribution at a final irrigation flow of 1,000 L/h using a stock with an EC contribution of 200 mS/cm at 1 part in 100:

$$\text{Dose rate} = \frac{1000\ \text{L/h}}{100} = 10\ \text{L/h of stock}$$

which raises the EC by 200/100 = 2 mS/cm.

#### PLC Logic: Proportional Injection and EC Trim

```pascal
FUNCTION_BLOCK FB_FertigationDosing
VAR_INPUT
    bEnable       : BOOL;
    rMainFlowLph  : REAL;           // water flow, L/h
    rRatioPct     : REAL := 1.0;    // base injection ratio, % of main flow
    rECmeas       : REAL;           // mS/cm (temperature-compensated)
    rECsp         : REAL := 2.0;
    rECtrimMax    : REAL := 30.0;   // maximum trim, +/- % of the base dose
    rEcHighLimit  : REAL := 3.5;    // hard stop for dosing
    bECSensorOK   : BOOL;
    bPumpProof    : BOOL;           // dosing pump stroke/flow proof
    rCycleSec     : REAL := 1.0;
    tProofDelay   : TIME := T#10S;
END_VAR
VAR_OUTPUT
    rDoseLph   : REAL;              // commanded stock dose, L/h
    bStopped   : BOOL;
    iFault     : INT;               // 1 EC high, 2 EC sensor, 3 dosing proof
END_VAR
VAR
    piTrim  : FB_PI;
    tonProof : TON;
    rBase   : REAL;
    rTrimPct : REAL;
END_VAR

rBase := rMainFlowLph * rRatioPct / 100.0;

piTrim(bEnable := bEnable AND bECSensorOK AND (rMainFlowLph > 0.0),
       rPV := rECmeas, rSP := rECsp,
       rKp := 20.0, rTiSec := 120.0, rCycleSec := rCycleSec,
       rOutMin := -rECtrimMax, rOutMax := rECtrimMax, rTrack := 0.0, bReverse := TRUE);
rTrimPct := piTrim.rOut;

tonProof(IN := (rDoseLph > 0.0) AND NOT bPumpProof, PT := tProofDelay);

IF NOT bEnable THEN
    bStopped := FALSE;  iFault := 0;
ELSIF bECSensorOK AND (rECmeas > rEcHighLimit) THEN
    bStopped := TRUE;  iFault := 1;
ELSIF NOT bECSensorOK THEN
    bStopped := FALSE;  iFault := 2;       // continue on the base ratio with an alarm
ELSIF tonProof.Q THEN
    bStopped := TRUE;  iFault := 3;
ELSE
    bStopped := FALSE;  iFault := 0;
END_IF

IF NOT bEnable OR bStopped OR (rMainFlowLph <= 0.0) THEN
    rDoseLph := 0.0;
ELSIF bECSensorOK THEN
    rDoseLph := rBase * (1.0 + rTrimPct / 100.0);
ELSE
    rDoseLph := rBase;
END_IF
END_FUNCTION_BLOCK
```

Safety notes for fertigation: use backflow prevention between the chemical system and the water supply, check valves on injection points, secondary containment for stock tanks, and interlocks so that dosing stops whenever the irrigation flow stops. Acid and base chemicals need appropriate handling and ventilation.

---

### Lighting Control

#### Light Metrics

- **PPFD:** Photosynthetic photon flux density, in µmol/m²/s (400–700 nm).
- **Daily light integral (DLI):** Total photons received per day:

$$DLI = \frac{PPFD_{avg} \times t \times 3600}{10^6}\ \ \text{mol/m}^2/\text{day}$$

where $PPFD_{avg}$ is the average PPFD in µmol/m²/s over $t$ hours.

**Example**

A constant 200 µmol/m²/s for 16 h:

$$DLI = \frac{200 \times 16 \times 3600}{10^6} = 11.52\ \text{mol/m}^2/\text{day}$$

Crops have different DLI targets, so this value must come from crop guidance. In a greenhouse, sunlight provides part of the DLI, and supplemental lighting supplies the shortfall.

#### Lighting Strategies

- **Photoperiod control:** Long-day and short-day plants respond to the length of the dark period. Control uses a clock with a sunrise/sunset offset, and blackout curtains for short-day crops.
- **Threshold control:** Turn on supplemental light when the natural light drops below a threshold and off when it rises above a higher threshold (hysteresis).
- **DLI-based control:** Accumulate the sunlight and supply the remainder to reach a target, adjusting the lamp duration or the dimming level.
- **Staging:** Switch lamp groups with a time delay between stages to limit the inrush current and avoid power peaks.
- **Dimming:** 0–10 V, DALI, or fieldbus protocols let the PLC dim LED fixtures. Combine with demand limiting on peak electrical power.
- **Heat management:** Lamps add heat, so the climate logic should receive the lighting status as a feedforward input.

```pascal
FUNCTION_BLOCK FB_DliSupplement
VAR_INPUT
    bNewDay        : BOOL;           // pulse at the start of the lighting day
    rParUmol       : REAL;           // natural PAR measured, umol/m2/s
    rLampUmol      : REAL;           // PPFD delivered by lamps at 100 % output
    rDliTarget     : REAL := 14.0;   // mol/m2/day
    rHoursLeft     : REAL;           // hours remaining in the photoperiod window
    rCycleSec      : REAL := 1.0;
    bAllowed       : BOOL;           // electricity price/peak limit permits lights
END_VAR
VAR_OUTPUT
    rLampPct : REAL;
    rDliSoFar : REAL;                // mol/m2 accumulated (natural + lamp)
END_VAR
VAR
    rNeed, rLampAvg : REAL;
END_VAR

IF bNewDay THEN
    rDliSoFar := 0.0;
END_IF

rDliSoFar := rDliSoFar + (rParUmol + rLampUmol * rLampPct / 100.0) * rCycleSec / 1000000.0;

IF bAllowed AND (rHoursLeft > 0.0) AND (rLampUmol > 0.0) THEN
    // The average lamp PPFD needed over the remaining time to reach the target
    rNeed := (rDliTarget - rDliSoFar) * 1000000.0 / (rHoursLeft * 3600.0);   // umol/m2/s
    rLampAvg := rNeed - rParUmol;
    rLampPct := LIMIT(0.0, rLampAvg / rLampUmol * 100.0, 100.0);
ELSE
    rLampPct := 0.0;
END_IF
END_FUNCTION_BLOCK
```

The block assumes the natural PAR and the lamp output stay steady across the remaining hours. A real controller reevaluates continuously, which this block does each scan.

---

### Hydroponics and Vertical Farming

Hydroponic and vertical farms grow crops in nutrient solution without soil, often indoors in stacked layers.

| Subsystem | Control Elements |
| --- | --- |
| Nutrient reservoir | Level, EC, pH, temperature, dissolved oxygen, top-up and dosing |
| Recirculation loop | Pumps, flow, filtration, UV or other sanitization |
| Solution temperature | Chiller or heater, since warm solution lowers dissolved oxygen and promotes pathogens |
| Lighting | Spectral and intensity control, photoperiod, heat extraction |
| Air handling | Temperature, humidity, CO₂, airflow across canopies, dehumidification (high latent load) |
| Irrigation pattern | Ebb-and-flow, nutrient film technique (NFT), deep water culture, drip |

Because the environment is sealed and every parameter is controlled, vertical farms depend heavily on data logging, alarms, and redundancy. Plant growth responds quickly to failures in light, temperature, or nutrient delivery, and a pump failure in NFT (where roots have little buffer) can cause crop damage in a short time, so flow-proof alarms and backup pumps are valuable.

Dissolved oxygen falls as temperature rises. A common planning check is to hold solution temperature within a crop-appropriate band and trigger an alarm on deviation.

```pascal
FUNCTION_BLOCK FB_ReservoirTopUp
VAR_INPUT
    rLevelPct   : REAL;
    bLevelOK    : BOOL;
    rLowOn      : REAL := 60.0;
    rHighOff    : REAL := 80.0;
    bWaterOK    : BOOL;            // supply available
    bLowLowSwitch : BOOL;          // independent float switch, TRUE = below minimum
    tMaxFill    : TIME := T#15M;
    bReset      : BOOL;
END_VAR
VAR_OUTPUT
    bFillValve : BOOL;
    bPumpInhibit : BOOL;           // stop circulation pumps when the level is too low
    bFillTimeout : BOOL;
END_VAR
VAR
    tonFill : TON;
END_VAR

tonFill(IN := bFillValve, PT := tMaxFill);
IF tonFill.Q THEN bFillTimeout := TRUE; END_IF
IF bReset THEN bFillTimeout := FALSE; END_IF

IF NOT bLevelOK OR NOT bWaterOK OR bFillTimeout THEN
    bFillValve := FALSE;
ELSIF rLevelPct < rLowOn THEN
    bFillValve := TRUE;
ELSIF rLevelPct > rHighOff THEN
    bFillValve := FALSE;
END_IF

bPumpInhibit := bLowLowSwitch;
END_FUNCTION_BLOCK
```

---

### Livestock and Animal Housing

PLCs control the environment, feeding, watering, and product handling in poultry houses, pig barns, dairies, and similar facilities.

#### Ventilation Control

Ventilation removes heat, moisture, and gases (ammonia, CO₂). Minimum ventilation provides air quality in cold weather, and tunnel or cooling ventilation handles heat in warm weather. Fans stage on as the temperature rises above the setpoint, and variable-speed fans cover the continuous range.

The required ventilation rate for removing sensible heat $Q_s$ at an acceptable temperature rise $\Delta T$:

$$\dot{V} = \frac{Q_s}{\rho c_p\,\Delta T}$$

**Example**

A house produces 60 kW of sensible heat, and the allowed rise over outdoor temperature is 3 K:

$$\dot{V} = \frac{60{,}000}{1200 \times 3} \approx 16.7\ \text{m}^3/\text{s}$$

Animal heat output and the target temperature depend on species, age, and weight, so design values come from the production guidelines.

Staged fan logic needs hysteresis and rotation:

```pascal
FUNCTION_BLOCK FB_FanStaging
VAR_INPUT
    rTemp        : REAL;
    rSP          : REAL;
    rStageStep   : REAL := 1.0;        // degC between stage thresholds
    rHyst        : REAL := 0.5;
    iNumStages   : INT := 4;
    tMinStage    : TIME := T#60S;      // minimum time between stage changes
    bFanFail1, bFanFail2, bFanFail3, bFanFail4 : BOOL;
END_VAR
VAR_OUTPUT
    aFan  : ARRAY[1..4] OF BOOL;
    iStage : INT;
END_VAR
VAR
    tonStep : TON;
    i, iWanted : INT;
    bFail   : ARRAY[1..4] OF BOOL;
END_VAR

bFail[1] := bFanFail1;  bFail[2] := bFanFail2;
bFail[3] := bFanFail3;  bFail[4] := bFanFail4;

iWanted := iStage;
IF (iStage < iNumStages) AND (rTemp > rSP + rStageStep * INT_TO_REAL(iStage)) THEN
    iWanted := iStage + 1;
ELSIF (iStage > 0) AND (rTemp < rSP + rStageStep * INT_TO_REAL(iStage - 1) - rHyst) THEN
    iWanted := iStage - 1;
END_IF

tonStep(IN := iWanted <> iStage, PT := tMinStage);
IF tonStep.Q THEN
    iStage := iWanted;
END_IF

// Stage n runs fan n unless failed; a failed fan is skipped and the next spare runs
FOR i := 1 TO 4 DO
    aFan[i] := (i <= iStage) AND NOT bFail[i];
END_FOR
END_FUNCTION_BLOCK
```

#### Alarm Priority

For animal housing, a high-temperature alarm, power-failure alarm, and ventilation failure alarm are the highest priority, because mass mortality can occur within an hour or two in a heat event in a closed, tightly stocked building. A reliable alarm path (a local siren, a redundant notification route, and a battery-backed alarm panel) is a design requirement. Backup power with automatic transfer is common, and a way to open emergency curtains or inlets on power failure (a fail-open design) is a standard protective measure.

#### Feeding and Watering

- **Feed lines and augers:** Sequenced motors with interlocks (downstream first on start, upstream first on stop), run timers, and jam detection through current monitoring.
- **Weighing:** Load-cell scales for bins and batch mixers, with a PLC totalizer for rations.
- **Water lines:** Flow meters detect abnormal consumption, which is an early indicator of disease or leaks. Medication or additive dosing uses the proportional injection pattern from the fertigation section.
- **Egg or milk handling:** Conveyors, counters, chilling of milk through plate coolers and bulk tanks with temperature alarms, and cleaning-in-place (CIP) sequences.

Conveyor start order prevents material from piling up on a stopped downstream belt. A common sequence starts the discharge-end conveyor first and then each upstream conveyor with a delay, and stops them in the reverse order.

```pascal
FUNCTION_BLOCK FB_FeedLineSequence
VAR_INPUT
    bRun        : BOOL;
    bEstopOK    : BOOL;
    bProof1, bProof2, bProof3 : BOOL;    // motor proofs (1 = discharge end)
    tStartGap   : TIME := T#5S;
    tProofWait  : TIME := T#6S;
    bReset      : BOOL;
END_VAR
VAR_OUTPUT
    bM1, bM2, bM3 : BOOL;
    bFault : BOOL;
END_VAR
VAR
    tonG2, tonG3 : TON;
    tonP1, tonP2, tonP3 : TON;
END_VAR

tonG2(IN := bM1 AND bProof1, PT := tStartGap);
tonG3(IN := bM2 AND bProof2, PT := tStartGap);
tonP1(IN := bM1 AND NOT bProof1, PT := tProofWait);
tonP2(IN := bM2 AND NOT bProof2, PT := tProofWait);
tonP3(IN := bM3 AND NOT bProof3, PT := tProofWait);

IF tonP1.Q OR tonP2.Q OR tonP3.Q THEN bFault := TRUE; END_IF
IF bReset AND NOT bRun THEN bFault := FALSE; END_IF

IF bRun AND bEstopOK AND NOT bFault THEN
    bM1 := TRUE;
    IF tonG2.Q THEN bM2 := TRUE; END_IF
    IF tonG3.Q THEN bM3 := TRUE; END_IF
ELSE
    // Stop upstream first, then downstream
    bM3 := FALSE;
    IF NOT bM3 THEN bM2 := FALSE; END_IF
    IF NOT bM2 THEN bM1 := FALSE; END_IF
END_IF
END_FUNCTION_BLOCK
```

On a fault or emergency stop, all conveyors should stop together by hardware, and the logic above applies to the normal run-down only.

---

### Post-Harvest, Storage, and Grain Handling

#### Cold Storage and Controlled Atmosphere

Stored produce respires, so the temperature, humidity, and gas composition control the shelf life. A controlled-atmosphere (CA) room holds reduced O₂ and increased CO₂ (and monitors ethylene) according to the commodity recommendations. The PLC logic covers refrigeration staging, defrost cycles, evaporator fan control, humidity control, gas analyzers, nitrogen generators, scrubbers, and the room sealing test.

The CO₂ balance in a sealed room is:

$$V\,\frac{dC}{dt} = R_{CO_2} - Q_{scrub}\,C_{scrub} + Q_{leak}\,(C_{out} - C)$$

where $R_{CO_2}$ is the respiration CO₂ production rate. Treat this as a conceptual balance for sizing logic. Real CA control depends on the commodity, storage regime, and equipment. Rooms with low O₂ are a confined-space and asphyxiation hazard, so entry interlocks, oxygen monitors, and warning lights are required.

#### Grain Drying and Aeration

Grain safe-storage moisture depends on the crop and temperature. Dryers use burner and fan control with discharge-moisture feedback, and aeration systems run fans according to the grain temperature and the ambient temperature and humidity (to cool or dry without re-wetting). Temperature cables in bins detect hot spots from spoilage or insects.

An aeration controller commonly runs the fans only when the ambient air is cooler than the grain by a set margin and the ambient humidity is within a window, with the equilibrium moisture content as the reference. A simplified rule block is:

```pascal
FUNCTION_BLOCK FB_AerationControl
VAR_INPUT
    rGrainTemp : REAL;               // degC, average
    rAmbTemp   : REAL;
    rAmbRH     : REAL;
    rCoolDelta : REAL := 5.0;        // run when ambient is this much cooler than grain
    rRhMin     : REAL := 40.0;
    rRhMax     : REAL := 75.0;       // limits that avoid wetting or over-drying the grain
    bHighTempAlarm : BOOL;
    tConfirm   : TIME := T#10M;
END_VAR
VAR_OUTPUT
    bFan : BOOL;
END_VAR
VAR
    tonOn  : TON;
    tonOff : TON;
    bCond  : BOOL;
END_VAR

bCond := (rAmbTemp <= rGrainTemp - rCoolDelta) AND (rAmbRH >= rRhMin) AND (rAmbRH <= rRhMax);

tonOn(IN := bCond, PT := tConfirm);
tonOff(IN := NOT bCond, PT := tConfirm);

IF tonOn.Q THEN
    bFan := TRUE;
ELSIF tonOff.Q THEN
    bFan := FALSE;
END_IF
END_FUNCTION_BLOCK
```

Grain handling facilities have a combustible dust explosion hazard. Applicable practice includes dust control, explosion-rated equipment, bearing and belt temperature monitoring, belt misalignment and speed (zero-speed) switches on bucket elevators, and interlocks that stop the feed when a downstream machine fails. NFPA 61 addresses fire and dust explosion prevention in agricultural and food processing facilities. Electrical classification of hazardous areas (for example, under NEC Article 502 or the equivalent in other regions) governs the choice of devices.

---

### Open-Field Agriculture and Remote Sites

#### Center-Pivot and Linear-Move Irrigation

Pivot controllers manage the speed of the end tower (percent timer sets the application depth), the direction, the end gun, the water pump, and safeties. Application depth for a pivot is inversely proportional to the travel speed. Variable-rate irrigation (VRI) adjusts the application by zone or nozzle using GPS position and prescription maps.

Application depth relates the flow to the area irrigated per unit time:

$$d = \frac{Q\,t}{A}$$

**Example**

A flow of 50 L/s (0.05 m³/s) over 10 hours (36,000 s) on a 20 ha (200,000 m²) field gives:

$$d = \frac{0.05 \times 36000}{200000} = 0.009\ \text{m} = 9\ \text{mm}$$

before accounting for system efficiency.

Safety functions include a pressure switch (loss of pressure stops the pivot), a tilt or misalignment safety, an end-of-travel stop, and an overspeed or panel-stop condition. Pivots work with hazardous high-voltage motors, so lockout and tagout are essential for service.

#### Remote Pumping and Wells

Typical logic starts and stops pumps by tank level or pressure, with dry-run protection, a minimum off time (for submersible pump motors), motor protection, flow totalization, and alarms over cellular or radio telemetry. A solar-powered pumping system adapts the pump speed to the available power (maximum power point tracking in the drive), and the PLC adds tank-level and flow logic.

```pascal
FUNCTION_BLOCK FB_TankPump
VAR_INPUT
    rLevelPct    : REAL;
    bLevelOK     : BOOL;
    rStartBelow  : REAL := 40.0;
    rStopAbove   : REAL := 90.0;
    bWellLowLevel : BOOL;               // well dry-run switch, TRUE = low
    rMotorAmps   : REAL;
    rDryAmps     : REAL := 3.0;         // below this current with the pump running means dry run
    tMinOff      : TIME := T#5M;
    tDryDelay    : TIME := T#10S;
    bRemoteInhibit : BOOL;
    bReset       : BOOL;
END_VAR
VAR_OUTPUT
    bPump  : BOOL;
    bDryTrip : BOOL;
END_VAR
VAR
    tonOff : TON;
    tonDry : TON;
END_VAR

tonOff(IN := NOT bPump, PT := tMinOff);
tonDry(IN := bPump AND (rMotorAmps < rDryAmps), PT := tDryDelay);

IF tonDry.Q THEN bDryTrip := TRUE; END_IF
IF bReset THEN bDryTrip := FALSE; END_IF

IF NOT bLevelOK OR bWellLowLevel OR bDryTrip OR bRemoteInhibit THEN
    bPump := FALSE;
ELSIF NOT bPump AND tonOff.Q AND (rLevelPct < rStartBelow) THEN
    bPump := TRUE;
ELSIF bPump AND (rLevelPct >= rStopAbove) THEN
    bPump := FALSE;
END_IF
END_FUNCTION_BLOCK
```

#### Precision Agriculture Integration

Precision agriculture adds positioning (GNSS), sensors, and data-driven decisions. PLCs participate through:

- **Implement control:** Sprayer boom sections, seed metering, and spreader rate. These commonly use ISOBUS (ISO 11783), which is a CAN-based standard for tractor-implement communication, and rate control based on the ground speed.
- **Variable-rate application:** A prescription map defines a rate per location, and the controller adjusts the actuator while compensating for latency.
- **Telemetry:** Equipment and field-sensor data is sent to cloud platforms using MQTT, cellular, or LoRaWAN.

Sprayer application rate relates the flow to the speed and the swath width:

$$\text{Rate}\ [\text{L/ha}] = \frac{600 \times Q\ [\text{L/min}]}{v\ [\text{km/h}] \times w\ [\text{m}]}$$

**Example**

A flow of 4 L/min at 8 km/h with a 3 m boom section gives:

$$\text{Rate} = \frac{600 \times 4}{8 \times 3} = 100\ \text{L/ha}$$

Controllers adjust the flow (through a control valve or pump speed) in proportion to the speed so that the rate stays at the target.

---

### Monitoring, Alarming, and Data

#### Alarm Categories

| Priority | Example | Typical Response |
| --- | --- | --- |
| Critical | High temperature in livestock house, frost risk, ventilation or power failure, high CO₂, toxic gas | Immediate notification, local siren, automatic protective action |
| High | Irrigation pump trip, EC out of range, vent actuator timeout | Operator action within hours |
| Medium | Sensor drift, communications loss to a remote node | Next-day action |
| Low / Info | Filter service, maintenance interval, battery low | Planned maintenance |

Alarm design features are on-delay timers, hysteresis, acknowledgement tracking, and shelving during maintenance. ISA-18.2 describes alarm management practices. Notification through SMS, email, or push messages should have an escalation path and a periodic "heartbeat" test of the notification channel, since an alarm that cannot reach anyone has no value.

#### Data Logging and Analytics

Log the climate (temperature, RH, CO₂, light), the actuator positions, the water and nutrient quantities, the energy use, and the alarms, with consistent timestamps. Uses include:

- Verifying setpoint compliance and identifying microclimate problems.
- Computing indicators such as degree-days, DLI, and water-use efficiency.
- Supporting traceability for food safety audits.
- Training models for yield prediction or energy optimization. Model-based or predictive control is a topic of ongoing research and commercial development, and its benefits depend on the data quality and the crop [Inference].

Growing degree days accumulate heat for development tracking:

$$GDD = \sum \max\left(\frac{T_{max} + T_{min}}{2} - T_{base},\ 0\right)$$

with $T_{base}$ a crop-specific base temperature.

---

### Power, Energy, and Resilience

- **Backup power:** A generator with an automatic transfer switch, and UPS units for PLCs and networking. Define the priority loads (ventilation, alarms, key pumps).
- **Fail-safe positions:** Specify what each actuator does on power or air loss (for example, a livestock house opens emergency inlets, a CO₂ valve closes, a heating valve opens in frost-prone greenhouses).
- **Demand limiting:** Stage large loads (lights, heaters, pumps, dryers) to cap peak demand, and shift loads to low-price periods where the crop allows.
- **Energy metering:** Metering by load group supports cost allocation and efficiency tracking.
- **Renewable integration:** Solar PV, biogas, and combined heat and power (CHP) units integrate through the PLC with grid-protection interlocks and heat-storage logic.
- **Lightning and grounding:** Surge protection on power, data, and sensor lines, and proper bonding, reduce damage in exposed sites.

A simple peak-limiting rule sheds the lowest-priority load when the measured demand exceeds a limit and restores loads after a delay when the demand falls:

```pascal
FUNCTION_BLOCK FB_DemandLimit
VAR_INPUT
    rKw        : REAL;
    rLimitKw   : REAL := 80.0;
    rRestoreKw : REAL := 70.0;         // restore only when below this level
    tShedDelay : TIME := T#10S;
    tRestore   : TIME := T#2M;
END_VAR
VAR_OUTPUT
    aAllow : ARRAY[1..4] OF BOOL;      // 1 = lowest priority load shed first
    iShed  : INT;
END_VAR
VAR
    tonShed : TON;
    tonRest : TON;
    i : INT;
END_VAR

tonShed(IN := rKw > rLimitKw, PT := tShedDelay);
tonRest(IN := rKw < rRestoreKw, PT := tRestore);

IF tonShed.Q AND (iShed < 4) THEN
    iShed := iShed + 1;
    tonShed(IN := FALSE, PT := tShedDelay);      // restart the timer for the next step
ELSIF tonRest.Q AND (iShed > 0) THEN
    iShed := iShed - 1;
    tonRest(IN := FALSE, PT := tRestore);
END_IF

FOR i := 1 TO 4 DO
    aAllow[i] := (i > iShed);
END_FOR
END_FUNCTION_BLOCK
```

---

### Safety, Regulation, and Food Safety

| Area | Typical Considerations |
| --- | --- |
| Electrical | Wet and corrosive environments call for suitable ingress protection (IP65 or higher, stainless or polycarbonate enclosures), residual-current protection, and proper bonding |
| Machinery | Guarding of augers, conveyors, PTO-connected equipment, and moving screens or vents. Lockout/tagout for service |
| Chemicals | Fertilizer, acid, pesticide, and sanitizer storage, containment, ventilation, personal protective equipment, and backflow prevention |
| Confined spaces / gases | CO₂ and nitrogen in enriched rooms or CA stores, ammonia in livestock buildings, manure gas (hydrogen sulfide) in pits |
| Fire and explosion | Grain dust, heating equipment, boilers, battery and lighting systems. Follow local codes and NFPA 61 or equivalents |
| Boilers and burners | Dedicated burner management and flame safeguards per local regulation, with the PLC supplying enable and setpoints |
| Water and environment | Nutrient runoff limits, backflow prevention, well and abstraction permits, and records |
| Food safety | Hazard analysis and critical control points (HACCP), the FDA Food Safety Modernization Act (FSMA) in the US, and certification schemes such as GlobalG.A.P. require records of critical parameters |
| Animal welfare | Minimum ventilation, temperature ranges, and alarm requirements vary by jurisdiction and species |

Where a PLC performs a safety function (emergency stop, gas shutoff, overspeed), use safety-rated components and a risk assessment (IEC 61508, ISO 13849-1, or sector standards such as ISO 4254 for agricultural machinery). Machine standards and electrical codes depend on the region, so verify the applicable edition with the local authority.

---

### Communication Protocols and Integration

| Protocol | Medium | Typical Use |
| --- | --- | --- |
| Modbus RTU/TCP | RS-485 / Ethernet | Sensors, VFDs, meters, dosing units, climate computers |
| SDI-12 | Single-wire serial | Soil and environmental sensors with data loggers |
| CAN / CANopen / J1939 | CAN bus | Engines, vehicles, implements |
| ISOBUS (ISO 11783) | CAN bus | Tractor-implement communication and task control |
| LoRaWAN | Sub-GHz radio | Low-power field sensor networks |
| Cellular (LTE-M, NB-IoT, 4G/5G) | Wireless | Remote sites and telemetry |
| MQTT | TCP/IP | Publishing data to cloud and farm management systems |
| OPC UA | Ethernet | SCADA and enterprise integration |
| BACnet | Ethernet / RS-485 | Where HVAC-grade equipment is used in controlled-environment buildings |
| DALI / 0–10 V | Wired | Lighting control |

Integration practices:

- Keep local control independent of the cloud. Treat cloud features (analytics, remote setpoints) as supervisory, with limits and a rate-of-change check on any remote setpoint write.
- Standardize units, tag names, and timestamps so that data from different sensors and systems can be compared.
- Validate remote writes (range limits, authorization) before applying them to a setpoint.
- Use compressed, batched uploads and local buffering (store and forward) on unreliable links.

The following snippet shows a simple store-and-forward buffer idea. The communications library calls are vendor specific and appear as placeholders.

```pascal
FUNCTION_BLOCK FB_RemoteSetpoint
VAR_INPUT
    bNewValue    : BOOL;            // rising edge: a value arrived from the remote system
    rRequested   : REAL;
    rMin, rMax   : REAL;
    rMaxStep     : REAL;            // largest change accepted per write
    bAuthorized  : BOOL;
END_VAR
VAR_OUTPUT
    rActive    : REAL;
    bRejected  : BOOL;
END_VAR
VAR
    rtNew : R_TRIG;
END_VAR

rtNew(CLK := bNewValue);
bRejected := FALSE;

IF rtNew.Q THEN
    IF bAuthorized
       AND (rRequested >= rMin) AND (rRequested <= rMax)
       AND (ABS(rRequested - rActive) <= rMaxStep) THEN
        rActive := rRequested;
    ELSE
        bRejected := TRUE;
    END_IF
END_IF
END_FUNCTION_BLOCK
```

---

### Cybersecurity

Farm and greenhouse systems are increasingly connected, and an attack could alter climate or irrigation, damage crops, or expose production data.

- Separate the control network from the office and guest networks, and restrict remote access to a VPN with multifactor authentication.
- Change default passwords on PLCs, gateways, and cameras, and disable unused services.
- Keep firmware and software updated under a change process, and keep offline backups of PLC programs and parameters.
- Apply least privilege to operator and vendor accounts, and log changes.
- Use secure protocols where available (OPC UA security, MQTT over TLS).
- Rate-limit and range-check any remote setpoint (see the setpoint block above), so that a compromised account cannot drive the climate to a damaging state.
- IEC 62443 provides a general framework for industrial control system security.

---

### Commissioning, Testing, and Maintenance

1. **Point-to-point checkout:** Verify each sensor, valve, and motor, including the direction of travel and the scaling.
2. **Sensor calibration:** Calibrate temperature, humidity, CO₂, EC, pH, and flow against references. Check soil moisture sensors in the actual substrate.
3. **Actuator travel calibration:** Learn the end positions and travel times of vents and screens, and confirm that limit switches stop the motor.
4. **Loop tuning:** Run step tests on slow loops. Greenhouse loops are slow, so tune over several periods and use conservative gains. Document the final parameters.
5. **Fail-safe tests:** Simulate power loss, sensor failure, communication loss, high wind, and a high-temperature event, and verify that the response matches the design.
6. **Hydraulic tests:** Measure the flow and pressure per zone and the distribution uniformity of the irrigation.
7. **Alarm tests:** Verify that alarm messages reach the intended people.
8. **Seasonal review:** Revisit the setpoints, schedules, and calibrations each season and each crop cycle.

Maintenance includes cleaning and replacing pH and EC electrodes, replacing the humidity and CO₂ sensors on schedule, checking the vent racks and screen drives, flushing the irrigation lines, checking the dosing pump tubing, inspecting the enclosures for moisture and corrosion, and testing the backup power and alarm path.

Development practices:

- Build the logic from reusable function blocks (one per zone type), and keep the tunable parameters and the crop recipes in structured, retentive data.
- Provide manual override with HOA switches and a clear auto/manual status on each actuator.
- Keep a simulation mode that is clearly marked so that new logic can be tested without moving actuators.
- Use version control for the programs and the parameters.

---

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Temperature oscillates around the setpoint | Gain too high, integral too fast, vent travel too slow, sensor in a poor location | Trend temperature and vent position, review the tuning, relocate the sensor, apply rate limits |
| Humidity stays high | Vents closed by rain or wind limits, heating minimum too low, poor air circulation, condensation under screens | Check the protection limits, the minimum pipe temperature, fans, and the humidity gap |
| Vents hunt or move constantly | Noisy sensor, no deadband or step limit, wind gusts | Filter the input, add a minimum move step and a hold time |
| Irrigation zone low flow | Clogged emitters or filters, partly closed valve, low supply pressure, pump wear | Compare against the baseline flow, check the filter differential pressure, inspect the valve |
| Irrigation zone high flow | Pipe break, emitter missing, stuck-open valve | Check the zone, isolate with the valve, compare the flow with the expected flow |
| EC drifts from the target | Dosing pump failure, empty stock tank, EC sensor fouling or drift, temperature compensation off | Verify the dosing proof, the stock levels, the sensor calibration, and the compensation setting |
| pH unstable | Electrode aging, low buffering, acid dosing too fast or too much, mixing too short | Calibrate the electrode, increase the mixing time, smooth the dosing |
| CO₂ never reaches the setpoint | Vents open, supply empty, leaks, sensor drift | Check the vent position, the supply, the sensor, and the enrichment conditions |
| Nuisance alarms | No delay or hysteresis, noisy signals | Add on-delay timers, deadbands, and filtering |
| Lost remote data | Cellular or radio coverage, power loss at the node, firewall change | Check the signal level and the power, review the logs, and confirm the store-and-forward buffering |
| Soil moisture readings unrealistic | Poor sensor-soil contact, wrong calibration, air gap, salinity | Re-install the sensor, perform a gravimetric check, apply the site calibration |

---

**Conclusion**

PLC-based agriculture and greenhouse automation combines process control (climate, irrigation, nutrient delivery, lighting, ventilation, storage) with the realities of weather, living organisms, harsh environments, and remote sites. Robust systems rely on validated sensors with redundancy, conservative PI-based loops with rate limits, protection logic with priority over comfort and energy goals, hardwired and independent safeties for critical hazards, reliable alarms, standards-based communications, and disciplined commissioning and maintenance. Control authority should stay local, secure, and fail-safe, with data and analytics as a supervisory layer that improves yield, resource use, and traceability.

**Related Topics**

- Greenhouse energy modelling and model predictive control
- Evapotranspiration estimation and irrigation scheduling algorithms
- Fertigation recipe design and EC/pH control tuning
- Hydroponic and vertical farm environmental control
- LED lighting control strategies (spectrum, DLI, photoperiod)
- Livestock ventilation design and alarm systems
- Controlled-atmosphere storage and ripening room control
- Grain drying, aeration, and combustible dust safety
- Center-pivot and variable-rate irrigation control
- ISOBUS (ISO 11783) and implement control
- LoRaWAN and cellular telemetry for field sensor networks
- Solar-powered pumping and microgrid integration
- Food safety traceability (HACCP, FSMA, GlobalG.A.P.)
- Agricultural machinery functional safety (ISO 13849, ISO 4254)
- Cybersecurity for agricultural control systems (IEC 62443)
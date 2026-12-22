## Process Variables, Setpoints, and Manipulated Variables

### Overview

Every automatic control loop in a PLC is built from three fundamental quantities:

- **Process Variable (PV):** the measured condition of the process that must be monitored and controlled, such as temperature, pressure, flow, or level.
- **Setpoint (SP):** the desired value of the PV, defined by an operator, recipe, schedule, or higher-level controller.
- **Manipulated Variable (MV):** the quantity the controller adjusts to push the PV toward the SP, such as valve position, pump speed, or heater power.

The controller compares PV to SP, computes the **error**, and moves the MV to reduce that error. Understanding how each quantity is measured, scaled, limited, and written is the foundation for every loop a PLC executes.

**Key Points**

- PV is *measured*, SP is *commanded*, and MV is *calculated and written to an actuator*.
- All three must be expressed in consistent, well-defined units, either engineering units (EU) or percent of span.
- The relationship between MV and PV (process gain, dead time, and time constants) determines how the loop behaves.
- Terminology varies by vendor, so map each vendor's parameter names onto these concepts.

### Core Terminology

| Term | Symbol | Meaning | Typical PLC Representation |
| --- | --- | --- | --- |
| Process Variable | $PV$ | Measured value of the controlled quantity | `REAL` in engineering units (e.g., °C, bar, L/min) |
| Setpoint | $SP$ | Target value for the PV | `REAL` in the same units as PV |
| Error | $e$ | Difference between SP and PV | `REAL`, $e = SP - PV$ (or $PV - SP$ for direct-acting loops) |
| Manipulated Variable | $MV$ | Physical quantity changed by the final control element | Valve position (%), speed (Hz/%), power (%) |
| Controller Output | $CO$ | Controller's calculated command, usually 0–100% | `REAL` in %, scaled to an analog output |
| Disturbance Variable | $DV$ | Uncontrolled input that pushes the PV away from SP | Measured or unmeasured (e.g., ambient temperature, feed rate) |
| Final Control Element | FCE | Device that applies the MV to the process | Control valve, VFD, SSR, damper |

**Vendor terminology note:** Rockwell Logix PID instructions use `PV`, `SP`, and `CV` (where *CV* means the control output, not a "controlled variable"). Siemens `PID_Compact` uses `Input`, `Setpoint`, and `Output`. In process-control literature, "controlled variable" often means the PV, while "control variable" or "manipulated variable" means the output. Always confirm what a vendor's abbreviation refers to.

### Closed-Loop Signal Flow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img" aria-label="Closed-loop control signal flow (svg_diagram)">
<rect width="780" height="330" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Closed-Loop Control Signal Flow (svg_diagram)</text>

<text x="20" y="135" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="`#111111`">SP</text>

<line x1="45" y1="130" x2="82" y2="130" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<circle cx="100" cy="130" r="18" fill="`#ffffff`" stroke="`#333333`" stroke-width="2" />

<text x="72" y="122" font-family="Arial, sans-serif" font-size="13" fill="`#111111`">+</text>

<text x="108" y="166" font-family="Arial, sans-serif" font-size="14" fill="`#111111`">−</text>

<line x1="118" y1="130" x2="190" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="154" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">e = SP − PV</text>
<rect x="190" y="100" width="130" height="60" fill="#e8f0fe" stroke="#333333" stroke-width="2" />
<text x="255" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">PLC Controller</text>
<text x="255" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(PID / logic)</text>
<line x1="320" y1="130" x2="380" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="350" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CO (%)</text>
<rect x="380" y="100" width="140" height="60" fill="#fff4e0" stroke="#333333" stroke-width="2" />
<text x="450" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Final Control</text>
<text x="450" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Element</text>
<line x1="520" y1="130" x2="580" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="550" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MV</text>
<rect x="580" y="100" width="130" height="60" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="645" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Process</text>
<text x="645" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(tank, loop, drive)</text>
<line x1="710" y1="130" x2="755" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="732" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">PV</text>
<circle cx="735" cy="130" r="3" fill="#333333" />
<line x1="645" y1="55" x2="645" y2="98" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="645" y="46" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Disturbance (DV)</text>
<polyline points="735,130 735,255 520,255" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="380" y="225" width="140" height="60" fill="#fde8e8" stroke="#333333" stroke-width="2" />
<text x="450" y="251" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Sensor /</text>
<text x="450" y="269" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Transmitter</text>
<polyline points="380,255 100,255 100,148" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="240" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Measured PV (e.g., 4–20 mA)</text>

<text x="390" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">SP = setpoint · PV = process variable · CO = controller output · MV = manipulated variable</text>

</svg>

### Process Variables

#### Definition and Classification

A process variable is any measurable physical or chemical quantity that describes the state of the process. In a control context, the PV is the specific quantity the loop is designed to hold at the SP.

| Category | Examples | Common Sensors |
| --- | --- | --- |
| Thermal | Temperature | RTD (Pt100), thermocouple, thermistor |
| Hydraulic/Pneumatic | Pressure, differential pressure | Pressure transmitters, DP cells |
| Fluid movement | Volumetric or mass flow | Magnetic, Coriolis, vortex, orifice plate with DP |
| Inventory | Level, weight | Radar, ultrasonic, hydrostatic, load cells |
| Analytical | pH, conductivity, dissolved oxygen | Analyzers, probes with transmitters |
| Mechanical | Speed, position, torque | Encoders, resolvers, LVDTs |

A PV may be **directly measured** (a level transmitter reading) or **inferred or calculated** (mass flow derived from differential pressure with temperature and pressure compensation). Inferred PVs inherit the uncertainty of every input used in the calculation.

#### Signal Path from Sensor to Engineering Units

A typical analog PV passes through these stages:

1. **Sensing element:** converts the physical quantity to an electrical or mechanical effect.
2. **Transmitter:** conditions the signal to a standard form, commonly 4–20 mA (with optional HART digital overlay) or 0–10 V.
3. **Analog input module:** digitizes the signal into raw counts.
4. **PLC scaling logic:** converts raw counts to engineering units.
5. **Conditioning:** filtering, validity checks, and alarm evaluation.

For a 4–20 mA transmitter, the signal is linearly related to the measured range:

$$PV = PV_{min} + \frac{I - 4}{16}\left(PV_{max} - PV_{min}\right)$$

where $I$ is the loop current in mA. For raw counts from an analog input module, the general linear scaling relation is:

$$EU = EU_{min} + \frac{raw - raw_{min}}{raw_{max} - raw_{min}}\left(EU_{max} - EU_{min}\right)$$

**Example**

A temperature transmitter is ranged 0–150 °C for 4–20 mA.

| Loop Current | % of Span | Temperature |
| --- | --- | --- |
| 4 mA | 0% | 0.0 °C |
| 8 mA | 25% | 37.5 °C |
| 12 mA | 50% | 75.0 °C |
| 16 mA | 75% | 112.5 °C |
| 20 mA | 100% | 150.0 °C |

For a module that maps 4–20 mA to 0–27648 counts, a reading of 20736 counts corresponds to $\frac{20736}{27648} = 0.75$, or 112.5 °C. Count ranges, underrange and overrange behavior, and normalization conventions are module-specific and vary by vendor, module family, and configuration, so always check the module documentation.

#### Signal Validity and Fault Detection

A control loop must not act on a measurement it cannot trust. Common practices:

- **Out-of-range detection:** NAMUR NE43 defines a valid measurement range of roughly 3.8–20.5 mA, with failure signaling typically below 3.6 mA or above 21 mA. A wire break typically produces a reading near 0 mA.
- **Module diagnostics:** wire-break, short-circuit, and overrange flags provided by the analog input module.
- **Rate-of-change checks:** reject physically impossible jumps.
- **Quality bits:** carry a `Good` / `Bad` flag alongside the value so downstream logic can react.
- **Redundancy or voting:** for critical measurements, use 2oo3 or similar schemes. Safety-related measurements belong in a safety-rated system and not in standard control logic.

#### PV Filtering

Noise on a PV is amplified by derivative action and can cause excessive actuator movement. A first-order low-pass (exponential) filter is the most common remedy:

$$y_k = y_{k-1} + \alpha\left(x_k - y_{k-1}\right), \qquad \alpha = \frac{T_s}{T_f + T_s}$$

where $T_s$ is the sample time, $T_f$ is the filter time constant, $x_k$ is the raw sample, and $y_k$ is the filtered value. A larger $T_f$ gives smoother signals but adds lag, which can degrade loop stability. Choose $T_f$ well below the process's dominant time constant.

### Setpoints

#### Definition and Sources

The setpoint is the desired PV value. It is expressed in the same units as the PV, so a comparison is meaningful.

| SP Type | Source | Typical Use |
| --- | --- | --- |
| Local SP | Operator entry at HMI or faceplate | Manual operation, commissioning |
| Remote SP | Another system, supervisory layer, or recipe | Batch processing, plant-wide optimization |
| Cascade SP | Output of an outer (primary) controller | Cascade control (e.g., temperature controller driving a flow controller's SP) |
| Ratio SP | Product of a ratio and another measured flow | Blending, combustion air-to-fuel control |
| Scheduled SP | Time- or step-based profile | Furnace ramp/soak profiles |

#### Setpoint Conditioning

Raw setpoint requests should not reach the controller unfiltered. Typical conditioning steps:

1. **Limit clamping:** restrict the SP to a safe range, $SP_{min} \le SP \le SP_{max}$.
2. **Rate limiting (ramping):** restrict how fast the working SP may change, avoiding sudden steps that cause aggressive MV movement.
3. **Tracking:** when the loop is in manual or initializing, the working SP follows the PV so the transition to auto is *bumpless*.
4. **Validation:** reject non-numeric or out-of-range entries from HMIs and networks.

The maximum SP change per scan from a ramp rate $r$ (EU/s) is:

$$\Delta SP_{max} = r \cdot T_s$$

**Example**

An operator changes the SP from 60 °C to 80 °C with a ramp rate of 0.5 °C/s on a 0.1 s task. Each scan moves the working SP by at most $0.5 \times 0.1 = 0.05$ °C, so the ramp takes $\frac{20}{0.5} = 40$ s.

**Important distinction:** SP limits are a process-control convenience and an operational guard. They do not replace independent protection such as high-high trips or safety instrumented functions.

#### Setpoint and Alarms

Deviation alarms compare PV against SP, for example $|PV - SP| > 5$ °C for 30 s. Absolute alarms (high, high-high, low) are typically configured against the PV independently of the SP.

### Manipulated Variables

#### Definition

The manipulated variable is the quantity adjusted by the control system to influence the PV. The controller computes a **controller output** (usually 0–100%), which the final control element converts into a physical MV change.

| Process Goal | MV | Final Control Element | Signal Type |
| --- | --- | --- | --- |
| Control flow | Valve position | Control valve with positioner | 4–20 mA analog |
| Control tank temperature | Heater power | SCR/SSR power controller or contactor | Analog or time-proportioned digital |
| Control pump flow or pressure | Motor speed | Variable frequency drive (VFD) | 4–20 mA, 0–10 V, or fieldbus |
| Control airflow | Damper angle | Damper actuator | Analog |
| Control concentration | Reagent dosing rate | Metering pump | Analog or pulse |

#### Controller Output versus Physical MV

The controller output is a *signal* (percent). The MV is the *physical effect*. The mapping between them includes actuator and process-specific nonlinearities:

- **Valve inherent characteristic:** linear, equal-percentage, or quick-opening, which changes how flow varies with stem position.
- **Deadband and hysteresis:** mechanical backlash and stiction cause the actuator not to respond to small commands.
- **Travel time or slew rate:** valves and dampers respond with finite speed.
- **Saturation:** an actuator cannot exceed 0% or 100%, and the controller must handle this condition (see anti-windup in dedicated PID topics).
- **Fail position:** air-to-open (fail closed) or air-to-close (fail open), selected for safety.

#### Direct and Reverse Action

The direction of the controller response must match the process gain's sign.

| Action | Behavior | Example |
| --- | --- | --- |
| Reverse acting | PV increases → CO decreases | Heating: as temperature rises above SP, heater output drops |
| Direct acting | PV increases → CO increases | Level control with outlet valve: as level rises, valve opens further |

Misconfigured action causes the loop to drive the PV *away* from the SP, resulting in runaway to the actuator limit.

#### Time-Proportioning and Split-Range

- **Time-proportioning:** for on/off actuators (contactors, SSRs), the CO sets the duty cycle over a fixed window $T_{win}$:

$$t_{on} = \frac{CO}{100}\,T_{win}$$

- **Split-range:** a single CO drives two actuators in sequence, such as 0–50% mapped to a cooling valve (reverse) and 50–100% to a heating valve.

#### MV Constraints

Real systems restrict the MV for process or equipment reasons:

- Minimum and maximum output (e.g., pump minimum speed for cooling, minimum valve opening for flow)
- Output rate limits to protect equipment (e.g., VFD acceleration limits, avoiding water hammer)
- Minimum on/off times for heaters and motors
- Output tracking during manual mode or when a downstream controller is in control

### Process Behavior: How the MV Moves the PV

#### Process Gain

The steady-state **process gain** describes how much the PV changes per unit change in the MV:

$$K_{proc} = \frac{\Delta PV}{\Delta MV}$$

A positive gain means increasing the MV raises the PV (heater power → temperature), and a negative gain means it lowers the PV (cooling water flow → temperature). This sign dictates whether the controller must be direct or reverse acting.

#### First-Order Plus Dead Time Model

Many industrial processes are approximated by a first-order-plus-dead-time (FOPDT) model:

$$\tau \frac{dPV(t)}{dt} + PV(t) = K_{proc}\,MV(t - \theta)$$

where $\tau$ is the time constant (how fast the process responds) and $\theta$ is the dead time (transport delay before any response). The ratio $\theta/\tau$ strongly influences how difficult a loop is to control. This is the standard foundation for tuning methods.

### Typical Variable Pairings

| Process | PV | SP | MV | Final Control Element | Common Disturbance |
| --- | --- | --- | --- | --- | --- |
| Heat exchanger outlet | Temperature (°C) | Desired outlet temp | Steam valve position | Control valve | Inlet flow, inlet temperature |
| Tank inventory | Level (%) | Target level | Outlet valve position | Control valve | Inflow variation |
| Pipeline flow | Flow (m³/h) | Required flow | Valve position or pump speed | Valve / VFD | Upstream pressure |
| Boiler drum | Pressure (bar) | Operating pressure | Fuel valve position | Fuel valve | Steam demand |
| Neutralization | pH | pH target | Reagent pump speed | Metering pump | Influent acidity |
| Conveyor | Speed (m/min) | Required speed | Drive frequency | VFD | Load changes |
| HVAC duct | Static pressure (Pa) | Duct pressure target | Fan speed | VFD | Damper positions |

#### ISA-5.1 Tag Convention

Loop elements are commonly identified using ISA-5.1 tag letters. The first letter denotes the measured variable (T = temperature, F = flow, P = pressure, L = level), and subsequent letters denote function.

| Tag | Meaning |
| --- | --- |
| `TT-101` | Temperature transmitter, loop 101 (supplies the PV) |
| `TIC-101` | Temperature indicating controller (holds the SP, computes CO) |
| `TV-101` | Temperature control valve (final control element, carries the MV) |

### Implementation in a PLC

#### Execution Flow

```mermaid
flowchart LR
    A[Read analog input<br/>raw counts] --> B[Scale to<br/>engineering units]
    B --> C[Validate and<br/>filter PV]
    C --> D[Condition SP<br/>limit and ramp]
    D --> E[Control algorithm<br/>error to CO]
    E --> F[Clamp and<br/>rate-limit CO]
    F --> G[Scale CO to<br/>analog output counts]
    G --> H[Write analog output<br/>to actuator]
    H -.next scan.-> A
```

Control loops should execute in a **periodic (cyclic) task** with a fixed interval so that the sample time $T_s$ used in filter, ramp, and integral/derivative calculations equals the real execution interval. Free-running scan times that vary with program load introduce jitter. Task types, naming, and timing behavior vary by platform (for example, cyclic interrupt OBs, periodic tasks, or timed tasks).

#### Loop Data Structure

Grouping a loop's PV, SP, and MV data into a single user-defined type keeps tag naming consistent and simplifies HMI binding.

```pascal
TYPE ST_LoopData :
STRUCT
    // Process variable
    PV_Raw       : INT;
    PV_EU        : REAL;
    PV_Filtered  : REAL;
    PV_Fault     : BOOL;

    // Setpoint
    SP_Request   : REAL;
    SP_Working   : REAL;
    SP_Min       : REAL := 0.0;
    SP_Max       : REAL := 150.0;
    SP_RampRate  : REAL := 0.0;     // EU per second, 0 = no ramp

    // Manipulated variable / controller output
    CO_Percent   : REAL;
    CO_Min       : REAL := 0.0;
    CO_Max       : REAL := 100.0;
    CO_Manual    : REAL;
    AO_Raw       : INT;

    // Mode
    Mode_Auto    : BOOL;
END_STRUCT
END_TYPE
```

#### Analog Input Scaling Block

```pascal
FUNCTION_BLOCK FB_ScaleAnalogIn
VAR_INPUT
    RawValue     : INT;
    RawMin       : INT  := 0;        // counts at 4 mA (module dependent)
    RawMax       : INT  := 27648;    // counts at 20 mA (module dependent)
    FaultLowRaw  : INT  := -691;     // approx. 3.6 mA
    FaultHighRaw : INT  := 29376;    // approx. 21 mA
    EUMin        : REAL := 0.0;
    EUMax        : REAL := 100.0;
END_VAR
VAR_OUTPUT
    EngValue : REAL;
    Fault    : BOOL;
END_VAR
VAR
    Span     : INT;
    LastGood : REAL := 0.0;
END_VAR

Span  := RawMax - RawMin;
Fault := (Span = 0) OR (RawValue < FaultLowRaw) OR (RawValue > FaultHighRaw);

IF NOT Fault THEN
    EngValue := EUMin + (INT_TO_REAL(RawValue - RawMin) / INT_TO_REAL(Span)) * (EUMax - EUMin);
    LastGood := EngValue;
ELSE
    EngValue := LastGood;   // hold last good value; consuming logic must react to Fault
END_IF;
END_FUNCTION_BLOCK
```

#### Setpoint Conditioning Block

```pascal
FUNCTION_BLOCK FB_SetpointConditioner
VAR_INPUT
    SP_Request : REAL;
    SP_Min     : REAL;
    SP_Max     : REAL;
    RampRate   : REAL;      // EU per second; 0 disables ramping
    CycleTime  : REAL;      // task interval in seconds
    Init       : BOOL;      // TRUE on first scan or when tracking
    PV_Track   : REAL;      // value the SP follows during Init
END_VAR
VAR_OUTPUT
    SP_Working : REAL;
END_VAR
VAR
    Clamped : REAL;
    MaxStep : REAL;
    Diff    : REAL;
END_VAR

Clamped := LIMIT(SP_Min, SP_Request, SP_Max);

IF Init THEN
    SP_Working := PV_Track;                 // bumpless start
ELSIF RampRate <= 0.0 THEN
    SP_Working := Clamped;
ELSE
    MaxStep := RampRate * CycleTime;
    Diff    := Clamped - SP_Working;
    IF Diff > MaxStep THEN
        SP_Working := SP_Working + MaxStep;
    ELSIF Diff < -MaxStep THEN
        SP_Working := SP_Working - MaxStep;
    ELSE
        SP_Working := Clamped;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

#### Complete Loop Example

This program implements a heater temperature loop with a proportional-only calculation for clarity. It is reverse acting, with the heater output fed to a 4–20 mA power controller.

```pascal
PROGRAM PRG_TempLoop
VAR
    Loop          : ST_LoopData;
    fbScaleIn     : FB_ScaleAnalogIn;
    fbSP          : FB_SetpointConditioner;

    AI_Temp_Raw   : INT;            // mapped to analog input channel
    AO_Heater_Raw : INT;            // mapped to analog output channel

    Kp            : REAL := 5.0;    // % output per degree C of error
    Ts_s          : REAL := 0.1;    // cyclic task interval (s)
    Tf_s          : REAL := 1.0;    // PV filter time constant (s)
    Alpha         : REAL;
    Error         : REAL;
    CO_Calc       : REAL;
    Init          : BOOL := TRUE;
END_VAR

// 1. PV acquisition and scaling
fbScaleIn(RawValue := AI_Temp_Raw, EUMin := 0.0, EUMax := 150.0);
Loop.PV_Raw   := AI_Temp_Raw;
Loop.PV_EU    := fbScaleIn.EngValue;
Loop.PV_Fault := fbScaleIn.Fault;

// 2. PV filtering
Alpha := Ts_s / (Tf_s + Ts_s);
IF Init THEN
    Loop.PV_Filtered := Loop.PV_EU;
ELSE
    Loop.PV_Filtered := Loop.PV_Filtered + Alpha * (Loop.PV_EU - Loop.PV_Filtered);
END_IF;

// 3. Setpoint conditioning
fbSP(SP_Request := Loop.SP_Request,
     SP_Min     := Loop.SP_Min,
     SP_Max     := Loop.SP_Max,
     RampRate   := Loop.SP_RampRate,
     CycleTime  := Ts_s,
     Init       := Init OR NOT Loop.Mode_Auto,
     PV_Track   := Loop.PV_Filtered);
Loop.SP_Working := fbSP.SP_Working;

// 4. Control calculation (reverse acting: heating)
IF Loop.PV_Fault THEN
    CO_Calc := 0.0;                                   // fail-safe output: heater off
ELSIF Loop.Mode_Auto THEN
    Error   := Loop.SP_Working - Loop.PV_Filtered;
    CO_Calc := Kp * Error;
ELSE
    CO_Calc := Loop.CO_Manual;
END_IF;

// 5. Clamp the manipulated variable
Loop.CO_Percent := LIMIT(Loop.CO_Min, CO_Calc, Loop.CO_Max);

// 6. Scale CO (%) to analog output counts and write
Loop.AO_Raw   := REAL_TO_INT(Loop.CO_Percent / 100.0 * 27648.0);
AO_Heater_Raw := Loop.AO_Raw;

Init := FALSE;
END_PROGRAM
```

**Output**

| Condition | SP | PV | Error | $K_p \cdot e$ | CO after clamp | Analog output | Raw count |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Below setpoint | 80 °C | 72 °C | +8 °C | 40% | 40% | 10.4 mA | 11059 |
| Above setpoint | 80 °C | 85 °C | −5 °C | −25% | 0% (clamped) | 4.0 mA | 0 |
| Sensor wire break | 80 °C | Fault | n/a | n/a | 0% (fail-safe) | 4.0 mA | 0 |

The CO-to-counts conversion assumes the same 4–20 mA = 0–27648 mapping as the input example. With only proportional action, a nonzero steady-state error (offset) remains, because holding the temperature requires a nonzero heater output. Integral action in a full PID algorithm removes this offset. Behavior of this example may vary depending on the target PLC platform, task timing, and module configuration.

### Best Practices and Common Pitfalls

**Key Points**

- **Match units and ranges:** the transmitter range configured in the field device must match the scaling range in the PLC. A mismatch yields wrong PV values with no alarm.
- **Use one unit system per loop:** PV, SP, and deviation limits must all be in the same engineering units (or all in percent of span).
- **Verify action direction:** confirm direct versus reverse action during commissioning with a small, safe manual step test.
- **Always define a fail-safe MV:** decide what the output does on sensor fault, communication loss, or controller stop (hold, drive to safe position, or shut down).
- **Respect actuator limits:** clamp the CO and rate-limit when needed. Do not command beyond 0–100% scaled ranges.
- **Make transitions bumpless:** SP should track PV and CO should track the actual output when switching between manual and auto.
- **Keep the sample time fixed:** run loops in cyclic tasks and use the same $T_s$ value in all time-based calculations. As a general heuristic, sample times are chosen at a small fraction of the dominant process time constant, with fast loops such as flow or pressure often running in the 0.05–1 s range and slow thermal loops in the 0.5–5 s range [Inference: application dependent, not a standard].
- **Separate control limits from safety:** SP limits and output clamps are operational conveniences. Protective trips belong in independent safety systems.
- **Log and alarm abnormal states:** deviation, saturation (CO at 0% or 100% for extended periods), and PV quality alarms reveal tuning, sizing, or equipment problems.
- **Document naming:** use consistent ISA-style tags and a clear mapping from field tags to PLC variables.

**Conclusion**

Process variables, setpoints, and manipulated variables form the vocabulary and data model of every control loop. The PV carries the measured truth about the process, the SP expresses the operating intent, and the MV is the lever the PLC uses to reconcile the two. Robust implementations combine accurate scaling, validated and filtered measurements, conditioned setpoints, and constrained, fail-safe outputs. These foundations apply equally to simple on/off logic and to advanced PID, cascade, and model-based strategies.

**Related Topics**

- Open-loop versus closed-loop control
- Feedback and feedforward control strategies
- On/off (bang-bang) control with hysteresis
- PID control: proportional, integral, and derivative actions
- Controller tuning methods (Ziegler–Nichols, Cohen–Coon, lambda tuning)
- Anti-windup and bumpless transfer
- Cascade, ratio, and split-range control
- Analog signal scaling and the NORM/SCALE instruction family
- Final control elements: control valves, VFDs, and power controllers
- Valve characteristics, sizing, and positioners
- Process dynamics: FOPDT modeling and step-response identification
- Alarm management and deviation alarms
- Sensor diagnostics, NAMUR NE43, and fault handling
- Multivariable interaction and loop pairing (relative gain array)
- HMI faceplate design for PV, SP, and CO display
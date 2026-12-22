## Final Control Element Characteristics


### Overview

A **final control element (FCE)** is the device that physically changes the **manipulated variable (MV)** in response to the controller output. In a PLC-based loop, the PLC computes a controller output (CV, usually 0–100%) and sends it through an output interface (for example, a 4–20 mA analog output or a fieldbus command) to the FCE. The FCE converts that command into a physical action: a change in fluid flow, motor speed, electrical power, or air flow.

The final control element is frequently the **least linear, slowest, and most failure-prone** component in a loop. Its characteristics (gain, range, speed, resolution, hysteresis, failure position) set hard limits on what the controller can achieve, and tuning cannot compensate for an incorrectly selected or poorly maintained FCE.

**Key Points**

- The FCE determines the **range** of the manipulated variable, its **gain** (change in MV per change in CV), its **speed** of response, and its **fail-safe behavior**.
- Common FCEs are **control valves**, **variable frequency drives (VFDs)**, **dampers**, **power controllers (SSR, SCR)**, and **metering pumps**.
- The **installed characteristic** (what the loop actually sees) differs from the **inherent characteristic** (what the manufacturer publishes), because line and equipment pressure drops change with flow.
- **Stiction, backlash, deadband, and slow stroking** cause limit cycles and poor regulation, and these are mechanical problems that retuning does not resolve.
- The **failure position** is a process safety decision, and it must be documented in the instrument index, datasheet, and loop diagram.
- Numeric values in this document are typical or illustrative. Actual values come from manufacturer datasheets and project standards.

---

### Position of the FCE in the Loop

```mermaid
flowchart LR
    PID["PLC PID block: CV 0-100 percent"] --> AO["AO module: DAC, 4-20 mA"]
    AO --> POS["Positioner or drive input"]
    POS --> ACT["Actuator or power stage"]
    ACT --> ELEM["Valve trim, motor, damper, heater"]
    ELEM --> MV["Manipulated variable: flow, speed, power"]
    MV --> PROC["Process"]
    PROC --> SENS["Sensor and transmitter"]
    SENS --> AI["AI module"]
    AI --> PID
```

The signal passes through several conversions. Each adds gain, lag, or nonlinearity:

| Stage | Conversion | Typical dynamic contribution |
| --- | --- | --- |
| AO module | Digital value to 4–20 mA | Negligible lag, finite resolution |
| Positioner or drive input | Current to position or speed command | Small lag, may include input filtering |
| Actuator | Command to force, torque, or electrical output | Stroking time, rate limits |
| Valve trim, motor, or heater | Mechanical or electrical output to MV | Nonlinear flow or power relationship |
| Process | MV to PV | The process dynamics the controller must handle |

---

### Types of Final Control Elements

| Element | Manipulated variable | Typical PLC interface | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Control valve (globe, ball, butterfly, rotary plug, diaphragm) | Fluid flow | AO 4–20 mA (with HART optionally), fieldbus | Wide application range, mature technology | Nonlinear, subject to stiction and wear, slower than electronic devices |
| Variable frequency drive (VFD) | Motor speed, hence pump or fan flow | AO 4–20 mA, 0–10 V, or fieldbus (PROFINET, EtherNet/IP, Modbus) | Energy efficient, fast, good resolution | Minimum speed limits, motor cooling at low speed, harmonics |
| Damper or louver | Air or gas flow | AO 4–20 mA | Low cost, simple | Slow, strongly nonlinear, leakage |
| SSR or SCR power controller | Electrical power to heaters | DO (time-proportioned) or AO (phase angle, burst fire) | Fast, no moving parts | Heat dissipation, harmonic and power-factor effects (phase angle control) |
| Metering (dosing) pump | Dosing rate | AO, pulse output, or stroke setting | Precise small flows | Pulsating flow, pump-specific limits |
| Variable-speed or positioned feeder, gate, or screw | Solids feed rate | AO via drive | Direct bulk material control | Material variability |
| Motorized (electric) actuator | Position of a valve or damper | AO 4–20 mA or open/close/stop DOs | No air supply needed | Slower, duty-cycle limits |

---

### Control Valves

A control valve is an assembly of three main parts, plus accessories.

| Part | Function |
| --- | --- |
| Body and trim | Creates a variable restriction. The trim shape sets the flow characteristic. |
| Actuator (pneumatic diaphragm, pneumatic piston, electric, electro-hydraulic) | Provides the force or torque to move the stem or shaft |
| Positioner | Compares the commanded position to the actual position and adjusts air to the actuator until they agree. Reduces the effect of friction and supply pressure variation. |
| Accessories | Limit switches, solenoid valves, volume boosters, position transmitters, handwheels, air filter regulators |

#### Valve Types and Typical Uses

| Type | Characteristics | Typical use |
| --- | --- | --- |
| Globe (single or double seated, cage-guided) | Good throttling, tight shutoff available, wide trim choices | General flow, pressure, level, and temperature control |
| Rotary plug or eccentric | Good rangeability, compact | Slurries, higher capacity needs |
| Ball (segmented or V-notch) | High capacity, good for fibrous or viscous fluids | Pulp, slurry, large flow |
| Butterfly | Low cost, large sizes, low pressure drop | Large lines, low-pressure services, often with limited throttling range |
| Diaphragm | Chemically inert linings | Corrosive or sanitary service |

---

### Valve Gain and the Flow Equation

For liquids in non-choked flow, flow through a valve is:

$$Q = C_v\sqrt{\frac{\Delta P}{SG}}$$

where $Q$ is flow in US gpm, $C_v$ is the flow coefficient at the current opening, $\Delta P$ is pressure drop across the valve in psi, and $SG$ is specific gravity. Solving for the required $C_v$:

$$C_v = Q\sqrt{\frac{SG}{\Delta P}}$$

The **valve gain** is the change in flow per change in stem position:

$$K_v = \frac{\partial Q}{\partial x}$$

The effective process gain seen by the controller is the product of the valve gain and the downstream process gain. If the valve gain changes with operating point, the loop's stability margin changes with it.

---

### Inherent Flow Characteristics

The **inherent characteristic** relates valve opening $x$ (fraction of travel, 0 to 1) to flow capacity $C_v$ at a *constant* pressure drop across the valve.

| Characteristic | Relationship | Behavior |
| --- | --- | --- |
| Linear | $\dfrac{C_v}{C_{v,max}} = x$ | Equal change in flow for equal change in opening |
| Equal percentage | $\dfrac{C_v}{C_{v,max}} = R^{(x-1)}$ | Equal *percentage* change in flow per unit opening, with $R$ the rangeability |
| Quick opening | Large flow for small opening, then flattens | On/off or relief-type service |
| Modified parabolic | Between linear and equal percentage | Special trims |

**Valve gain for each characteristic (constant $\Delta P$):**

For linear trim:

$$\frac{dC_v}{dx} = C_{v,max} \quad \text{(constant)}$$

For equal percentage trim:

$$\frac{dC_v}{dx} = C_{v,max}\,\ln(R)\,R^{(x-1)} \quad \text{(rises with opening)}$$

**Worked Example (equal percentage, $R = 50$)**

$$\frac{C_v}{C_{v,max}} = 50^{(x-1)}$$

| Opening $x$ | $C_v / C_{v,max}$ | Percent of max capacity |
| --- | --- | --- |
| 0.1 | $50^{-0.9} \approx 0.030$ | 3.0% |
| 0.25 | $50^{-0.75} \approx 0.053$ | 5.3% |
| 0.50 | $50^{-0.5} \approx 0.141$ | 14.1% |
| 0.75 | $50^{-0.25} \approx 0.376$ | 37.6% |
| 1.00 | $50^{0} = 1.000$ | 100% |

The gain $\ln(50)\,R^{(x-1)} \approx 3.91 \times (C_v/C_{v,max})$ shows that the gain at 90% opening is far higher than the gain at 10% opening. The low-opening region is gentle, and the high-opening region is steep.

**Output of a quick check (gain relative to value at full open, $x = 1$)**

| Opening | Relative gain |
| --- | --- |
| 0.25 | 5.3% of full-open gain |
| 0.50 | 14.1% of full-open gain |
| 0.75 | 37.6% of full-open gain |
| 1.00 | 100% |

---

### Installed Flow Characteristics

In a real system, the valve is in series with piping, heat exchangers, and other equipment. As flow rises, the pressure drop across the piping and equipment rises, which leaves less pressure drop for the valve. The **installed characteristic** is the flow-versus-opening relationship under these conditions.

A common metric is the **valve pressure-drop ratio**:

$$\alpha = \frac{\Delta P_{valve,\,min\ flow}}{\Delta P_{valve,\,max\ flow}}$$

or, in a related form, the share of the total system pressure drop taken by the valve at full flow. A **small share** (the valve takes a small fraction of the system drop) distorts the installed characteristic significantly.

**Effect of the pressure-drop share on installed behavior** (qualitative, for constant total supply pressure):

| Inherent trim | Valve takes a large share of system drop | Valve takes a small share of system drop |
| --- | --- | --- |
| Linear | Installed behavior stays close to linear | Installed behavior drifts toward quick-opening (high gain at low opening, flat near full open) |
| Equal percentage | Installed behavior is between equal percentage and linear | Installed behavior drifts toward linear |

**Design guidance (rules of thumb, not universal):**

- Where the valve takes a **large share** of the system pressure drop, a **linear** trim often gives roughly linear installed behavior.
- Where the valve takes a **small share** of the system pressure drop (common in long pipelines and systems with large friction losses), an **equal percentage** trim often produces a more linear installed behavior.
- Many references suggest a valve pressure drop of roughly 25–50% of total system drop at design flow for good control authority. [Inference] The recommended fraction depends on the standard, service, and economics.

The goal is a **roughly constant installed gain** across the operating range. A constant gain allows a single set of tuning values to work at all loads.

---

### Rangeability and Turndown

**Rangeability** is the ratio of the maximum to minimum controllable flow, based on the inherent characteristic:

$$R = \frac{Q_{max,\,controllable}}{Q_{min,\,controllable}}$$

Typical quoted values are about 50:1 for equal percentage globe valves, lower for linear globe valves, and lower again for butterfly valves in throttling service. [Unverified] Quoted values vary between manufacturers and reflect inherent characteristics, so **installed rangeability** is lower in practice.

**Turndown** is the ratio of the maximum *expected process flow* to the minimum *expected process flow* the valve must handle:

$$\text{turndown} = \frac{Q_{max,\,process}}{Q_{min,\,process}}$$

The valve must be selected so that turndown fits within its installed rangeability, with the minimum flow at a travel the valve can resolve and control.

---

### Valve Sizing

#### Liquid, Non-Choked Flow

$$C_v = Q\sqrt{\frac{SG}{\Delta P}}$$

**Worked Example**

Water ($SG = 1.0$) at a maximum flow of 100 gpm, with 25 psi available across the valve at maximum flow:

$$C_v = 100\sqrt{\frac{1.0}{25}} = 20$$

Select a valve whose rated $C_v$ gives a **margin** above the required value. A valve operating at roughly 10–20% to 80–90% of travel across the expected flow range is a common design goal, with the exact limits depending on valve type and project standard. If the rated $C_v$ of the selected valve is 30, then at maximum flow the required capacity fraction is:

$$\frac{20}{30} = 0.667$$

For an equal percentage trim with $R = 50$, solving $50^{(x-1)} = 0.667$ gives:

$$x = 1 + \frac{\ln(0.667)}{\ln(50)} = 1 - 0.1036 \approx 0.896$$

The valve would sit near 90% open at maximum flow, which is at the upper end of the preferred range and leaves little margin. A rated $C_v$ of 40 gives $20/40 = 0.5$ and $x \approx 0.82$, which leaves better margin for growth.

#### Gas and Steam

Gas and steam sizing uses expansion-factor and critical-flow relationships (as in ISA-75.01 / IEC 60534-2-1) because the fluid density changes across the valve. The ratio of pressure drop to inlet pressure determines whether flow is **choked** (critical), at which point further decrease of downstream pressure no longer raises flow. Use the manufacturer's sizing software and the applicable standard for gas, steam, two-phase, cavitating, and flashing service.

#### Common Sizing Issues

| Problem | Effect |
| --- | --- |
| **Oversized valve** | Operates near closed at normal flow, with high effective gain, poor resolution, and cycling. Also wears seat and plug. |
| **Undersized valve** | Reaches 100% travel before reaching the required flow, so the loop saturates at the output limit. |
| **Cavitation** | Vapor bubbles form and collapse downstream of the restriction, causing noise, vibration, and trim damage. |
| **Flashing** | Liquid flashes to vapor and remains vapor downstream, eroding the valve body. |
| **Choked flow** | Flow no longer responds to pressure drop increase, which limits capacity. |
| **Noise** | Aerodynamic or hydrodynamic, which may require special trim or silencers. |

---

### Actuator and Positioner Characteristics

#### Pneumatic Actuators

| Type | Description | Notes |
| --- | --- | --- |
| Spring-and-diaphragm | Air pressure on a diaphragm opposes a spring | Most common for globe valves. Spring gives fail-safe action. |
| Piston, spring-return | Air pressure on a piston opposes a spring | Higher force for large valves |
| Piston, double-acting | Air on both sides of a piston, no spring | Requires an accessory or defined action for loss of air |
| Rack-and-pinion or scotch-yoke | Linear-to-rotary conversion | Quarter-turn valves (ball, butterfly) |

Typical instrument air supply is on the order of 3–10 bar (about 40–150 psi) at the actuator regulator, with the actuator itself operating over a smaller signal range. [Unverified] Specific pressure ranges depend on the actuator model and spring range.

#### Positioner Function

A positioner is a feedback loop around the actuator. It reads the 4–20 mA command, compares it to the measured stem position, and adjusts air output until the error is zero.

Benefits:

- Overcomes friction (stiction) in packing and seals
- Reduces effects of supply pressure variation and process force
- Allows characterization (linear, equal percentage, custom) in software
- Provides split-range and diagnostics capability (smart positioners)

Cost: a positioner adds its own dynamics, and a poorly configured one can oscillate or hunt. On very fast loops (such as liquid flow), positioners are sometimes omitted or fitted with a booster, depending on the application. [Inference]

#### Failure Action

The actuator spring determines where the valve goes if instrument air or the signal is lost.

| Action | On loss of air or signal | Typical use |
| --- | --- | --- |
| Air-to-open, spring-closed ("fail closed") | Valve closes | Fuel gas, steam to a process where closure is safe, reactant feed |
| Air-to-close, spring-open ("fail open") | Valve opens | Cooling water, relief paths, where opening is safe |
| Fail in last position (lock-up) | Valve holds | Special cases only, with lock-up accessories |

**Key Points**

- The failure action is chosen from a **hazard analysis**, not convenience.
- The **controller action** (direct or reverse) must account for the whole chain: valve action, positioner action, and signal polarity.
- The failure position must be documented in the instrument index, datasheet, and loop diagram.

---

### Dynamic Characteristics

#### Stroking Time

The time required for the valve to travel through its range after a step command. Small valves with positioners may stroke in a couple of seconds, while large actuators may need tens of seconds. [Unverified] Typical values depend on actuator size, air supply capacity, and accessories. On fast loops (liquid flow, liquid pressure), the stroking time may dominate the loop dynamics.

A first approximation models the valve and actuator as a first-order lag with time constant $\tau_v$:

$$G_v(s) = \frac{1}{\tau_v s + 1}$$

#### Rate Limits

Positioners and drives often impose a maximum rate of travel or acceleration. If the controller output changes faster than the FCE can follow, the FCE lags the command, and the integral term may wind up. Use **output rate limits** and **anti-windup** to prevent this.

#### Delay Between Command and Response

A slight delay can occur between a command change and the first motion, due to PLC output update, positioner response, and actuator pressurization. For control design, treat this as part of the loop's dead time.

---

### Nonlinear Imperfections: Stiction, Backlash, Deadband, and Hysteresis

| Imperfection | Description | Effect on the loop |
| --- | --- | --- |
| **Stiction** (static friction) | The valve does not move until the actuator force exceeds the breakaway friction, then it jumps | Limit cycles (stick-slip), integral wind-up, oscillating PV |
| **Backlash** | Mechanical looseness (gears, linkages) means a direction reversal needs extra motion before the output moves | Deadband in the response, cycling with integral action |
| **Deadband** | Smallest change in the input signal that produces any change in output when the direction reverses | Poor resolution, hunting |
| **Hysteresis** | Different output for the same input depending on the direction of approach | Offset and cycling |
| **Resolution** | Smallest step change the FCE can reliably achieve | Limits achievable steady-state accuracy |
| **Dead zone from tight packing** | Excess packing friction after maintenance | Stiction and stick-slip |

**Mechanism of a stiction-induced limit cycle:**

1. The PV drifts away from the setpoint.
2. The integral term gradually raises the controller output.
3. The valve does not move until the accumulated force overcomes stiction.
4. The valve jumps past the needed position.
5. The PV overshoots, and the sequence repeats in the opposite direction.

The result is a sustained oscillation, often with a sawtooth PV and a square-wave-like valve position. [Inference] A **position-versus-command** plot (valve position on one axis, controller output on the other) showing a parallelogram or stair-step shape is a common indicator of stiction or backlash.

**Mitigation:**

- Use a **smart positioner** with correct tuning and diagnostics
- Maintain packing, lubricate, and replace worn components
- Avoid excessively tight packing
- Use a **VFD** instead of a valve where appropriate
- Avoid very small output changes with high integral action (a deadband or gap action in the controller can reduce hunting, but it reduces precision)
- Do not compensate for FCE faults by detuning the controller, because that hides the fault and degrades performance

---

### Variable Frequency Drives as Final Control Elements

A VFD adjusts motor speed by changing the frequency (and voltage) supplied to an AC induction motor. For centrifugal pumps and fans, the affinity laws relate speed $N$ to flow $Q$, head $H$, and power $P$:

$$\frac{Q_2}{Q_1} = \frac{N_2}{N_1}, \qquad \frac{H_2}{H_1} = \left(\frac{N_2}{N_1}\right)^2, \qquad \frac{P_2}{P_1} = \left(\frac{N_2}{N_1}\right)^3$$

**Worked Example**

A pump delivers 100 m³/h at 50 Hz. At 40 Hz ($N_2/N_1 = 0.8$):

$$Q_2 = 100 \times 0.8 = 80\ \text{m}^3\text{/h}$$



$$\frac{P_2}{P_1} = 0.8^3 = 0.512$$

The pump uses roughly 51% of the power. Real systems deviate from the affinity laws because of static head, system curve shape, and efficiency changes. [Inference] The laws are ideal approximations and strictly apply to centrifugal machines with a system curve passing through the origin.

#### VFD Characteristics

| Characteristic | Notes |
| --- | --- |
| Speed reference | 4–20 mA, 0–10 V, or fieldbus value. Scale and limits are configured in the drive. |
| Acceleration and deceleration ramps | Limit rate of change. They add lag, so match them to the loop speed. |
| Minimum speed | Needed for motor cooling and pump minimum flow. Below it, the loop has no authority. |
| Maximum speed | Mechanical and process limit |
| Fail-safe behavior | Programmable. The drive can stop, hold speed, or go to a preset speed on loss of the analog reference. |
| Resolution | Typically fine with digital (fieldbus) setpoints. Analog references are limited by the AO and drive input ADC resolution. |
| Speed range with usable gain | At low speeds, a centrifugal pump may produce no flow if the static head exceeds the pump head at that speed, which creates a dead zone |

The loop from PLC to VFD to pump is often faster than a valve loop because there is no stem friction, but ramps, minimum speed limits, and pump dynamics must be handled.

---

### Power Controllers for Electric Heating

| Method | Description | Characteristics |
| --- | --- | --- |
| On/off with hysteresis | Heater fully on or off around setpoint | Simple, cyclic PV |
| Time-proportioning (SSR or contactor) | Duty cycle over a fixed period | Contactors have limited switching life, so use a longer cycle. SSRs permit short cycles. |
| Burst firing (zero-crossing) | Whole AC cycles switched on or off | Low electrical noise, suited to resistive loads |
| Phase-angle control (SCR) | Conduction angle varied within each half-cycle | Smooth power control, generates harmonics and reactive power |

For time-proportioning with cycle time $T_{cycle}$ and PID output $CV$:

$$t_{on} = \frac{CV}{100}\,T_{cycle}$$

Choose $T_{cycle}$ short relative to the thermal time constant so the temperature ripple is small, and long enough to respect the switching limits of the device.

---

### Characterization and Linearization in the PLC

If the installed characteristic is strongly nonlinear, the PLC can apply a **characterization function** between the controller output and the FCE command so that the combined path is approximately linear.

For a valve with measured installed behavior, build a lookup table of the flow fraction $f$ against the opening $x$ and invert it. A piecewise-linear interpolation is common.

**Example**

```st
// Piecewise-linear characterizer: maps desired flow fraction (0..100 %) to valve command (0..100 %)
// Points derived from a measured installed characteristic (illustrative values)
VAR CONSTANT
    N : INT := 6;
END_VAR
VAR
    xIn  : ARRAY[0..5] OF REAL := [0.0, 10.0, 25.0, 50.0, 75.0, 100.0];  // Desired flow, %
    yOut : ARRAY[0..5] OF REAL := [0.0, 30.0, 52.0, 72.0, 88.0, 100.0];  // Valve command, %
    i    : INT;
    CV_In, CV_Out : REAL;
END_VAR

CV_In := LIMIT(0.0, CV_In, 100.0);
CV_Out := yOut[N-1];
FOR i := 0 TO N - 2 DO
    IF CV_In >= xIn[i] AND CV_In <= xIn[i+1] THEN
        CV_Out := yOut[i] + (yOut[i+1] - yOut[i])
                  * (CV_In - xIn[i]) / (xIn[i+1] - xIn[i]);
        EXIT;
    END_IF;
END_FOR;
```

**Output**

| Controller output (desired flow %) | Valve command (%) |
| --- | --- |
| 0 | 0.0 |
| 10 | 30.0 |
| 17.5 | 41.0 |
| 50 | 72.0 |
| 87.5 | 94.0 |
| 100 | 100.0 |

*The table values are illustrative. Real tables come from measured plant data or the valve vendor. Array initialization syntax and CONSTANT handling vary between PLC platforms.*

Many smart positioners include built-in characterization (linear, equal percentage, custom curves), so decide whether the characterization lives in the PLC or the positioner, and document it in one place only. Applying it twice distorts the response.

---

### Split-Range Operation

A single controller output can drive two FCEs over different portions of its range, for example heating and cooling, or vent and supply.

| Controller output | Heating valve | Cooling valve |
| --- | --- | --- |
| 0–45% | Closed | 100% down to 0% (cooling reduces as output rises) |
| 45–55% | Closed | Closed (deadband) |
| 55–100% | 0% up to 100% | Closed |

A **deadband** around the crossover prevents both elements from operating simultaneously and wasting energy.

**Example**

```st
// CV: 0..100 %, cooling for CV < 45, heating for CV > 55
IF CV <= 45.0 THEN
    CoolValve_Pct := (45.0 - CV) / 45.0 * 100.0;
    HeatValve_Pct := 0.0;
ELSIF CV >= 55.0 THEN
    HeatValve_Pct := (CV - 55.0) / 45.0 * 100.0;
    CoolValve_Pct := 0.0;
ELSE
    HeatValve_Pct := 0.0;
    CoolValve_Pct := 0.0;
END_IF;
```

**Output**

| CV (%) | CoolValve_Pct | HeatValve_Pct |
| --- | --- | --- |
| 0 | 100.0 | 0.0 |
| 22.5 | 50.0 | 0.0 |
| 50 | 0.0 | 0.0 |
| 77.5 | 0.0 | 50.0 |
| 100 | 0.0 | 100.0 |

The deadband creates a zone where the controller has no authority. Keep it only as wide as the interaction between elements requires.

---

### Signal Interface Details

| Item | Considerations |
| --- | --- |
| Output range | Confirm the AO is configured as 4–20 mA, not 0–20 mA or voltage |
| Compliance and load | The loop resistance (positioner or drive input plus cable) must be within the AO module's maximum load rating |
| Resolution | A 12-bit AO across 16 mA has about 3.9 µA per count, roughly 0.024% of span. Real resolution depends on the module. |
| Output on fault or program stop | The module can hold last value, go to a preset value, or go to zero. Choose a state consistent with the process safe state. |
| Wire-break detection | Some modules diagnose open output loops. Use the diagnostic if available. |
| HART | Smart positioners may use HART superimposed on 4–20 mA for configuration and diagnostics |
| Position feedback | A position transmitter or the positioner's feedback signal can be wired back to an AI to detect disagreement between command and actual position |

**Position deviation alarm:** compare commanded and actual positions. If the absolute difference exceeds a threshold for longer than a time delay, raise an alarm. This is an effective way to detect stuck valves and failed actuators.

**Example**

```st
// Command vs feedback deviation alarm with on-delay
VAR
    DevTimer   : TON;
    Deviation  : REAL;
    DevLimit   : REAL := 5.0;   // %
    DevAlarm   : BOOL;
    Cmd_Pct, Fb_Pct : REAL;
END_VAR

Deviation := ABS(Cmd_Pct - Fb_Pct);
DevTimer(IN := Deviation > DevLimit, PT := T#10s);
DevAlarm := DevTimer.Q;
```

---

### Selection Criteria

| Criterion | Questions to ask |
| --- | --- |
| Process requirement | Which variable is being manipulated, and over what range? |
| Speed | Is the process fast enough that stroking or ramp time matters? |
| Accuracy and resolution | What offset or ripple is acceptable? |
| Fail-safe | What is the safe state on loss of air, power, or signal? |
| Service conditions | Pressure, temperature, corrosion, erosion, viscosity, cavitation risk |
| Energy | Could a VFD reduce operating cost compared to throttling? |
| Maintenance | Packing, positioner calibration, accessibility, spares |
| Hazardous area | Required certification for the positioner, solenoid, and drive |
| Safety function | Is the element part of a safety instrumented function (a separate topic from basic control)? |

---

### Commissioning and Verification

1. Confirm the **failure position** and the **air-to-open or air-to-close** configuration against the datasheet and loop diagram.
2. With the controller in **manual**, step the output through 0, 25, 50, 75, and 100% and observe the actual position or speed.
3. Check **direction** and **scaling**: 4 mA must correspond to the documented 0% position, 20 mA to 100%.
4. Check **end positions** (fully closed and fully open) and calibrate the positioner or drive limits.
5. Perform a **slow ramp up and down** and plot position against command to reveal stiction, backlash, and hysteresis.
6. Perform **small step tests** (for example 1%, 2%, 5%) to find the resolution and the minimum step the FCE can reliably follow.
7. Measure **stroking time** with a large step.
8. Verify the **behavior on loss of signal and loss of air** according to the design.
9. Confirm the **controller action** (direct or reverse) matches the loop requirements.
10. Record the results and update the documentation.

---

### Troubleshooting

| Symptom | Possible cause |
| --- | --- |
| Sustained oscillation of PV and valve position | Stiction, backlash, tight packing, excessive gain, oversized valve |
| PV does not respond to CV changes | Valve stuck, positioner fault, no air supply, closed manual block valve, wrong action |
| Valve does not follow command | Positioner calibration drift, air leak, mechanical binding |
| Output saturated at 0% or 100% | Valve undersized or oversized for the duty, process change, wrong controller action |
| Loop stable at high load but oscillates at low load (or the reverse) | Valve gain varies with opening, so use characterization or equal percentage trim |
| Poor control at low flows | Valve oversized, so operating near the seat with high gain and poor resolution |
| Noisy valve movement | Derivative on a noisy PV, positioner too aggressive, noise on the 4–20 mA signal |
| VFD-controlled pump does not deliver flow at low reference | Static head exceeds pump head below a certain speed, so enforce a minimum speed |
| Erratic power control with SSR | Cycle time too long or too short, inadequate heat sinking, load issues |

---

### Common Mistakes

- Selecting a valve only for line size instead of calculating the required $C_v$.
- Choosing trim characteristics without considering the installed pressure-drop distribution.
- Ignoring stiction and backlash, then repeatedly retuning the controller.
- Omitting a positioner where the service requires one, or misconfiguring it.
- Applying characterization in both the PLC and the positioner.
- Leaving the AO fault state at "zero" when the process safe state requires "hold" or a preset value.
- Setting the wrong controller action after changing a valve or positioner.
- Failing to document the failure position, so maintenance or modifications create a hazard.
- Allowing the controller output to exceed the FCE's usable range without limits and anti-windup.
- Treating a control valve as a safety shutdown valve without proper design (a separate topic with its own standards).
- Using a VFD without minimum-speed limits for pump or motor protection.

---

**Conclusion**

The final control element sets the effective gain, speed, range, resolution, and fail-safe behavior of a control loop. Valves, VFDs, dampers, and power controllers each have characteristic strengths and imperfections. Selecting the right element and trim, sizing it correctly, understanding the difference between inherent and installed characteristics, accounting for actuator dynamics and nonlinear effects such as stiction and backlash, and verifying behavior during commissioning give the PLC controller a plant it can regulate well. Tuning refines performance, but it cannot overcome a final control element that is mis-sized, sticking, or incorrectly configured.

**Related Topics**

- Control valve sizing standards (ISA-75.01, IEC 60534)
- Valve trim design, cavitation, flashing, and noise control
- Smart positioners and HART diagnostics
- Valve stiction detection and loop performance monitoring
- Installed characteristic calculation and valve authority
- VFD configuration, ramps, and fieldbus control
- Pump and fan affinity laws and system curves
- Split-range, cascade, and override control
- Gain scheduling and characterization for nonlinear loops
- SSR and SCR power control for electric heating
- Anti-windup, rate limiting, and bumpless transfer
- Emergency shutdown valves and safety instrumented functions
- Instrument air systems and actuator selection
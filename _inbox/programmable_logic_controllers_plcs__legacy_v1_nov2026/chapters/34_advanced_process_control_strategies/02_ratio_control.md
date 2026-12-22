## Ratio Control

### Overview

Ratio control is a strategy that keeps one process stream in a fixed or adjustable proportion to another. One stream is the **wild (uncontrolled) flow**, whose rate is set by the process, an operator, or an upstream controller. The other is the **controlled (manipulated) flow**, which is adjusted so that its rate equals the wild flow multiplied by a desired ratio.

Basic terms used throughout:

- **Wild flow ($F_w$)**: the independent stream that is measured but not manipulated by the ratio loop.
- **Controlled flow ($F_c$)**: the dependent stream that the ratio loop manipulates.
- **Ratio ($R$)**: the desired quotient $F_c / F_w$.
- **Flow controller (FIC)**: a PID loop that measures a flow and adjusts a valve or drive to hold a setpoint.
- **Bumpless transfer**: changing modes without a sudden change in controller output.
- **Master controller**: an outer loop (for example a composition or temperature controller) whose output adjusts the ratio setpoint. This is sometimes called a trim.

**Key Points**

- Ratio control maintains a proportion between two flows, not a fixed value of either flow.
- It is a form of feedforward control: the controlled flow responds to a measured disturbance (the wild flow) without waiting for a quality error to appear.
- It is the standard solution for blending, combustion air/fuel control, chemical reactant feeding, dilution, and additive dosing.
- In a PLC, the important design issues are engineering-unit scaling, density or temperature compensation, mode transfers, scan timing, and limit logic for safe operation.

### When Ratio Control Is Used

| Application | Wild flow | Controlled flow | Typical ratio objective |
| --- | --- | --- | --- |
| Combustion (burner, boiler) | Fuel flow | Combustion air flow | Air/fuel ratio for complete combustion with controlled excess oxygen |
| Blending (gasoline, paints, beverages) | Main component | Additive or secondary component | Fixed product composition |
| Chemical reactor feed | Reactant A | Reactant B | Stoichiometric or target feed ratio |
| Water treatment | Raw water flow | Chemical dose (coagulant, chlorine) | Constant dose per unit water |
| Dilution | Concentrate flow | Diluent (water) flow | Target concentration |
| Fermentation and brewing | Wort or substrate flow | Nutrient or additive flow | Constant concentration |
| Conveying and feeding | Belt or line speed | Feeder rate | Constant material per unit length |
| Paper and textile lines | Line speed | Coating or chemical rate | Constant coat weight |

Ratio control is a good fit when:

1. Both streams can be measured, or the wild stream can be measured and the controlled stream has a measurable flow-like variable.
2. The product quality depends on the proportion, not on either absolute flow.
3. The wild flow varies with demand, and the controlled flow must track it quickly.
4. The controlled stream's dynamics are fast enough to follow the wild stream.

### Ratio Control Architectures

There are two classical configurations. They are equivalent in steady state but behave differently in dynamics, scaling, and operability.

#### Configuration 1: Ratio Station Multiplying the Wild Flow

The wild flow measurement is multiplied by the ratio. The product becomes the setpoint of the controlled-flow controller.

$$SP_c = R \cdot F_w$$

```mermaid
flowchart LR
    FT1["FT-1 Wild Flow Transmitter"] -->|"Fw"| MUL["Multiplier (Ratio Station)"]
    RS["Ratio Setpoint R"] --> MUL
    MUL -->|"SPc = R x Fw"| FIC2["FIC-2 Controlled Flow Controller"]
    FT2["FT-2 Controlled Flow Transmitter"] -->|"Fc (PV)"| FIC2
    FIC2 -->|"Output"| FV2["Control Valve or Drive on Controlled Stream"]
```

- **Advantage:** The ratio is applied directly to a measured quantity, so the ratio value has a clear physical meaning (for example 10.5 parts air per part fuel).
- **Disadvantage:** If $F_w$ is noisy, the noise is multiplied by $R$ and passed into the setpoint of FIC-2. At very low wild flow, $SP_c$ may be tiny and the measurement signal-to-noise may be poor.
- **Disadvantage:** The actual ratio $F_c/F_w$ is not directly displayed unless computed separately.

#### Configuration 2: Ratio Computed from Two Measurements

The two measured flows are divided to produce the actual ratio, and a PID controller compares that actual ratio to the desired ratio setpoint. The controller output drives the valve.

$$R_{act} = \frac{F_c}{F_w}$$

```mermaid
flowchart LR
    FT1["FT-1 Wild Flow"] -->|"Fw"| DIV["Divider"]
    FT2["FT-2 Controlled Flow"] -->|"Fc"| DIV
    DIV -->|"Ract = Fc / Fw"| RIC["RIC Ratio Controller"]
    RSP["Ratio Setpoint R"] --> RIC
    RIC -->|"Output"| FV2["Control Valve or Drive on Controlled Stream"]
```

- **Advantage:** The actual ratio is available directly for display, trending, and alarming.
- **Disadvantage:** The process gain of the ratio loop changes with $F_w$. Since $R_{act} = F_c/F_w$, the sensitivity of the PV to valve changes is proportional to $1/F_w$, so the loop is nonlinear. At low wild flow the gain is high and the loop can become unstable. Gain scheduling or an inverse nonlinearity may be needed.
- **Disadvantage:** Division by a small or zero value must be guarded in the PLC program.

#### Comparison

| Attribute | Configuration 1 (multiply) | Configuration 2 (divide) |
| --- | --- | --- |
| Loop linearity | Linear (the flow loop is unchanged) | Nonlinear with $F_w$ |
| Actual ratio visible | Needs a separate calculation | Directly available as the PV |
| Operator interface | Ratio setpoint multiplies the wild flow | Ratio setpoint is the loop setpoint |
| Behavior at low wild flow | Controlled-flow setpoint is small; noise issues | High gain, risk of instability, divide-by-zero risk |
| Typical preference | Preferred in most PLC and DCS designs | Used where the ratio must be the controlled variable |

Configuration 1 is generally preferred for new PLC designs because the inner flow loop remains linear and is tuned once.

### Mathematical Basis

#### Steady-State Relationship

For a desired ratio $R$ on a mass or standardized basis:

$$F_c = R \, F_w$$

If the flow transmitters are linear and span different ranges $F_{w,max}$ and $F_{c,max}$, the ratio in signal (percent of span) differs from the ratio in engineering units. The relationship between them is:

$$K = R \cdot \frac{F_{w,max}}{F_{c,max}}$$

where $K$ is the ratio setting applied to normalized (0 to 100 %) signals. Using $K$ directly on percent signals without this conversion is a very common configuration error.

#### Worked Scaling Example

**Example**

A natural gas burner needs 10 standard cubic meters of air per standard cubic meter of gas. The gas transmitter spans 0 to 200 Nm³/h and the air transmitter spans 0 to 2500 Nm³/h.

$$K = 10 \cdot \frac{200}{2500} = 0.8$$

At a gas flow of 100 Nm³/h (50 % of span):

$$SP_{air,\%} = K \cdot 50 \,\% = 40 \,\% \quad \Rightarrow \quad SP_{air} = 0.40 \times 2500 = 1000 \text{ Nm}^3/\text{h}$$

This agrees with $10 \times 100 = 1000$ Nm³/h.

**Output**

At 100 Nm³/h gas flow, FIC-air receives a setpoint of 1000 Nm³/h (40 % of its span). If the percent signals had been multiplied by 10 instead of 0.8, the air setpoint would have been 500 % of span and clamped, which would have left the burner starved of correct proportions.

#### Compensation for Flow Measurement Conditions

Many flow meters respond to volumetric flow, but the ratio objective is usually on a mass or molar basis. Corrections are needed when density changes.

For differential-pressure flow meters (orifice, venturi), the measured value is proportional to $\sqrt{\Delta P}$. If the transmitter does not extract the square root, the PLC must do so, and the ratio loop must use the linearized flow. Feeding $\Delta P$ directly into a multiplier makes the loop square-law nonlinear.

For gases, the corrected flow is approximately:

$$F_{corr} = F_{meas}\,\sqrt{\frac{P}{P_{ref}} \cdot \frac{T_{ref}}{T}}$$

for differential-pressure meters calibrated at reference conditions $P_{ref}$ and $T_{ref}$, where $P$ and $T$ are absolute pressure and absolute temperature. For linear volumetric meters (turbine, vortex), the density correction factor is the ratio itself without the square root:

$$F_{std} = F_{act}\cdot\frac{P}{P_{ref}}\cdot\frac{T_{ref}}{T}$$

The exact compensation depends on the meter type and calibration basis. Confirm the formula with the meter datasheet.

### Ratio Control with Trim (Cascade-Adjusted Ratio)

A fixed ratio cannot compensate for variations in fuel composition, feed concentration, or meter error. A **trim loop** (master controller) measures the product quality and adjusts the ratio.

$$SP_c = R_{eff} \cdot F_w, \qquad R_{eff} = R_0 \cdot (1 + u_{trim})$$

or in additive form:

$$R_{eff} = R_0 + u_{trim}$$

where $R_0$ is the nominal ratio and $u_{trim}$ is the trim controller output, limited to a small band (for example $\pm 10$ to 20 %).

```mermaid
flowchart LR
    FT1["FT-1 Wild Flow"] -->|"Fw"| MUL["Multiplier"]
    R0["Nominal Ratio R0"] --> SUM["Ratio Adjust"]
    AIC["AIC Quality Trim Controller (O2, composition, pH)"] -->|"trim"| SUM
    SUM -->|"Reff"| MUL
    MUL -->|"SPc"| FIC2["FIC-2 Controlled Flow Controller"]
    FT2["FT-2 Controlled Flow"] -->|"Fc"| FIC2
    FIC2 --> FV2["Valve or Drive"]
    AT["AT Quality Analyzer"] --> AIC
```

Design rules for trim:

1. **Limit the trim range.** Excessive authority over the ratio can drive the system outside a safe zone if the analyzer fails or drifts.
2. **Make the trim slow relative to the flow loops.** The flow loops should settle before the trim responds. Analyzer delay is often large, so the trim is slow.
3. **Provide analyzer validity checks.** If the analyzer signal is bad, freeze the trim or return it to zero.
4. **Use anti-windup on the trim.** When the trim output is at its clamp, its integral term must stop accumulating.
5. **Provide bumpless transfer** when the trim is switched on or off, so $R_{eff}$ does not jump.

### Combustion Air/Fuel Ratio Control

Combustion is the most important application, and it has safety implications.

For complete combustion, the stoichiometric air requirement depends on fuel composition. Real burners operate with excess air, usually expressed through the flue-gas oxygen content. Too little air leads to incomplete combustion, carbon monoxide, and explosive mixtures. Too much air wastes energy.

#### Cross-Limiting (Lead-Lag) Structure

Plain ratio control can briefly produce a fuel-rich mixture during load changes, because air flow (larger volume, larger duct) responds more slowly than fuel flow. The standard remedy is **cross-limiting**:

- **On load increase:** air must lead. Fuel is not allowed to rise until the measured air flow has risen.
- **On load decrease:** fuel must lead. Air is not allowed to fall until the measured fuel flow has fallen.

Implementation uses a high selector on the air setpoint and a low selector on the fuel setpoint:

$$SP_{air} = \max\left(R_{af}\cdot F_{fuel,meas},\; D\right), \qquad SP_{fuel} = \min\left(\frac{F_{air,meas}}{R_{af}},\; D\right)$$

where $D$ is the load demand signal expressed in compatible units for each stream, and $R_{af}$ is the air/fuel ratio.

```mermaid
flowchart LR
    DEM["Load Demand D (Master Pressure or Temperature Controller)"] --> HS["High Selector"]
    FFM["Fuel Flow Measurement x Ratio"] --> HS
    HS -->|"Air Setpoint"| FICA["FIC Air"]
    DEM --> LS["Low Selector"]
    AFM["Air Flow Measurement / Ratio"] --> LS
    LS -->|"Fuel Setpoint"| FICF["FIC Fuel"]
```

On an increase of $D$, the low selector holds the fuel setpoint at the level the measured air supports, while the high selector immediately raises the air setpoint to the demand. Air rises first, fuel follows. On a decrease of $D$, the high selector keeps the air setpoint at the measured fuel level until fuel falls. Fuel falls first, air follows.

**Key Points**

- Cross-limiting protects against fuel-rich transients under normal operation.
- It does not replace a burner management system (BMS) or safety instrumented system. Combustion safety functions such as flame supervision, purge, and trip logic must be implemented in a separately engineered safety system that follows the applicable standards (for example NFPA 85 or NFPA 86 in the United States, or EN 746-2 and EN 12952/12953 in Europe, as applicable to the equipment).
- Oxygen trim adjusts $R_{af}$ slowly based on flue-gas oxygen to compensate for fuel composition, air temperature, and measurement drift.

### Operating Modes and Transfers

A ratio station should support at least:

| Mode | Ratio source | Controlled-flow setpoint | Notes |
| --- | --- | --- | --- |
| Manual | Not used | Operator sets valve output directly | The ratio station tracks the actual ratio |
| Local ratio (auto) | Operator ratio entry | $R \cdot F_w$ | Normal operation |
| Remote ratio | Master controller or recipe | $R_{remote} \cdot F_w$ | Used with trim or batch recipes |
| Local setpoint (ratio bypassed) | Not used | Operator-entered flow setpoint | Used for startup or commissioning |

Mode transfer rules:

1. **Track the actual ratio in Manual and Local setpoint modes.** The ratio value is set to $F_c / F_w$ (with guards), so returning to ratio mode does not make the controlled flow jump.
2. **Ramp the ratio setpoint** during operator changes or recipe changes, to avoid steps in the controlled-flow setpoint.
3. **Restrict the ratio range** with low and high limits so that a typing error cannot demand an unsafe proportion.
4. **Hold or freeze behavior on wild-flow signal failure.** If the wild-flow measurement is bad, hold the last good setpoint, move to a safe value, or switch to manual, according to the process hazard analysis.

### Dynamics and Synchronization

The controlled flow follows the wild flow only as quickly as the inner flow loop allows. If the two streams have different transport delays or valve speeds, the ratio is temporarily wrong during transients even when the steady-state ratio is exact.

#### Dynamic Compensation

A lead-lag compensator on the wild-flow signal before the multiplier lets the controlled stream's setpoint lead or lag the wild flow:

$$G_{LL}(s) = \frac{T_{lead}\,s + 1}{T_{lag}\,s + 1}$$

- Choose $T_{lead} > T_{lag}$ if the controlled stream is slower than the wild stream (the setpoint is anticipated).
- Choose $T_{lag} > T_{lead}$ if the controlled stream is faster and must be delayed to match the wild stream's arrival at the mixing point.
- Add a dead-time block if the delay difference is mainly transport lag.

[Inference: the benefit of lead-lag compensation depends on how repeatable the stream dynamics are. If dynamics vary strongly with flow, a fixed compensator may help at one operating point and hurt at another.]

#### Noise Filtering

Filter the wild-flow measurement before the multiplier. A first-order filter with a time constant of a few seconds is typical, and the choice should remain well below the dominant time constant of the controlled loop. Excess filtering delays the controlled setpoint and increases transient ratio error.

### Tuning

#### Flow Loop Tuning (Configuration 1)

Flow loops are fast and nearly self-regulating, so they are typically tuned as follows:

- **PI control** with low to moderate proportional gain, and an integral time of a few seconds to tens of seconds depending on valve speed and measurement damping.
- **No derivative action.** Flow signals are noisy.
- Confirm the valve's installed characteristic. A control valve with a nonlinear characteristic makes the loop gain vary with flow.

For an FOPDT process with gain $k$, time constant $\tau$, dead time $\theta$, the SIMC rule gives:

$$K_c = \frac{1}{k}\,\frac{\tau}{\tau_c + \theta}, \qquad T_i = \min\left(\tau,\; 4(\tau_c + \theta)\right)$$

with $\tau_c$ chosen between $\theta$ (aggressive) and $3\theta$ (robust).

#### Ratio Loop Tuning (Configuration 2)

Because the loop gain varies with $1/F_w$, tune at the **lowest wild flow** where the loop must be stable. This produces a conservative loop at higher flows. An alternative is gain scheduling:

$$K_c(F_w) = K_{c,ref} \cdot \frac{F_w}{F_{w,ref}}$$

so that the loop gain remains approximately constant. Verify with a step test at several operating points.

#### Trim Loop Tuning

The trim sees the whole process including the analyzer delay. Identify an FOPDT model from a step in the ratio setpoint (with the flow loops closed) to the analyzer reading. Use a conservative tuning (large $\tau_c$) and verify across the operating range.

### PLC Implementation

#### Execution Order and Timing

- Execute in this order inside the same task: signal conditioning, ratio calculation, controlled-flow PID. Otherwise the controlled-flow loop works on a setpoint that is one cycle old.
- Run the flow loops in a cyclic task with a fixed period, typically 50 to 250 ms. The trim loop can run at 1 s or slower.
- Make sure the PID block's configured sample time equals the real task period.
- Guard division operations in Configuration 2 against zero or very small denominators.

#### Structured Text: Ratio Station

The following IEC 61131-3 function block implements a ratio station with ratio limits, a ramped ratio change, a trim input, wild-flow low cutoff, and tracking in manual mode. Adjust data types and instruction names (such as `LIMIT`) to your platform.

```iecst
FUNCTION_BLOCK FB_RatioStation
VAR_INPUT
    Fw_Pct       : REAL;              // Wild flow, percent of its span (0..100)
    Fc_Pct       : REAL;              // Controlled flow PV, percent of its span (0..100)
    Fw_Span      : REAL := 200.0;     // Wild flow transmitter span [eng. units]
    Fc_Span      : REAL := 2500.0;    // Controlled flow transmitter span [eng. units]
    R_Setpoint   : REAL := 10.0;      // Desired ratio Fc/Fw in engineering units
    R_Min        : REAL := 5.0;       // Lowest permitted ratio
    R_Max        : REAL := 15.0;      // Highest permitted ratio
    R_RampRate   : REAL := 1.0;       // Ratio ramp [ratio units per s]
    Trim         : REAL := 0.0;       // Trim signal, fraction (e.g. -0.1 .. +0.1)
    TrimEnable   : BOOL := FALSE;
    TrimLimit    : REAL := 0.10;      // Maximum trim authority, fraction
    Fw_MinValid  : REAL := 2.0;       // Wild flow below this % is treated as zero
    TrackMode    : BOOL := FALSE;     // TRUE: ratio follows measured ratio (Manual or Local SP)
    Ts           : REAL := 0.1;       // Execution period [s]
END_VAR
VAR_OUTPUT
    Fc_SP_Pct    : REAL;              // Setpoint for the controlled-flow PID [% of span]
    R_Used       : REAL;              // Effective ratio applied [eng. units]
    R_Actual     : REAL;              // Measured ratio [eng. units]
    WildLow      : BOOL;              // Wild flow below cutoff
END_VAR
VAR
    R_Ramped     : REAL := 10.0;
    K            : REAL;
    Step         : REAL;
    TrimClamped  : REAL;
    Fw_Eng, Fc_Eng : REAL;
END_VAR

IF Ts <= 0.0 OR Fc_Span <= 0.0 OR Fw_Span <= 0.0 THEN
    RETURN;
END_IF;

Fw_Eng := Fw_Pct * Fw_Span / 100.0;
Fc_Eng := Fc_Pct * Fc_Span / 100.0;
WildLow := Fw_Pct < Fw_MinValid;

// Measured ratio with divide-by-zero guard
IF NOT WildLow THEN
    R_Actual := Fc_Eng / Fw_Eng;
END_IF;

// Ratio ramp, or tracking of the measured ratio
IF TrackMode THEN
    IF NOT WildLow THEN
        R_Ramped := LIMIT(R_Min, R_Actual, R_Max);
    END_IF;
ELSE
    Step := R_RampRate * Ts;
    IF R_Ramped < LIMIT(R_Min, R_Setpoint, R_Max) THEN
        R_Ramped := MIN(R_Ramped + Step, LIMIT(R_Min, R_Setpoint, R_Max));
    ELSIF R_Ramped > LIMIT(R_Min, R_Setpoint, R_Max) THEN
        R_Ramped := MAX(R_Ramped - Step, LIMIT(R_Min, R_Setpoint, R_Max));
    END_IF;
END_IF;

// Trim, limited to a small authority band
IF TrimEnable THEN
    TrimClamped := LIMIT(-TrimLimit, Trim, TrimLimit);
ELSE
    TrimClamped := 0.0;
END_IF;
R_Used := LIMIT(R_Min, R_Ramped * (1.0 + TrimClamped), R_Max);

// Convert the engineering-unit ratio to a percent-signal ratio
K := R_Used * Fw_Span / Fc_Span;

// Controlled-flow setpoint in percent of span
IF WildLow THEN
    Fc_SP_Pct := 0.0;                 // Define the low-flow behavior per the control narrative
ELSE
    Fc_SP_Pct := LIMIT(0.0, K * Fw_Pct, 100.0);
END_IF;
END_FUNCTION_BLOCK
```

Notes on the block:

- The `WildLow` branch sets the controlled-flow setpoint to zero. Some processes require a minimum flow on the controlled stream (for example a pilot flame or a minimum dosing rate). Define the low-flow behavior in the control narrative.
- The ramp prevents steps in the controlled-flow setpoint when the operator changes the ratio. Remove or shorten the ramp if the process needs fast ratio changes.
- `TrackMode` keeps the ratio equal to the measured value during manual operation. The tracked ratio is clamped to the permitted range, so very abnormal ratios do not propagate.

#### Structured Text: Program Using the Ratio Station

```iecst
PROGRAM PRG_RatioControl               // Called from a 100 ms cyclic task
VAR
    FT_Gas_Pct     : REAL;             // Wild flow, % of 0..200 Nm3/h
    FT_Air_Pct     : REAL;             // Controlled flow PV, % of 0..2500 Nm3/h
    AirRatioSP     : REAL := 10.0;     // Operator ratio entry
    CmdAuto        : BOOL;             // TRUE: ratio mode, FALSE: manual
    Air_Manual     : REAL := 30.0;     // Manual valve output [%]
    O2_Trim_Out    : REAL;             // Output from the O2 trim controller (fraction)
    O2_Valid       : BOOL;             // Analyzer validity flag
    FT_Healthy     : BOOL := TRUE;     // Wild flow transmitter status
    AirValve_Cmd   : REAL;             // Air valve command [%]

    RatioStn       : FB_RatioStation;
    PID_Air        : FB_PID;           // PID with tracking (see below)
END_VAR

RatioStn(
    Fw_Pct      := FT_Gas_Pct,
    Fc_Pct      := FT_Air_Pct,
    Fw_Span     := 200.0,
    Fc_Span     := 2500.0,
    R_Setpoint  := AirRatioSP,
    R_Min       := 8.0,
    R_Max       := 12.0,
    R_RampRate  := 0.2,
    Trim        := O2_Trim_Out,
    TrimEnable  := CmdAuto AND O2_Valid,
    TrimLimit   := 0.10,
    Fw_MinValid := 2.0,
    TrackMode   := NOT CmdAuto OR NOT FT_Healthy,
    Ts          := 0.1);

PID_Air(
    PV             := FT_Air_Pct,
    SP             := RatioStn.Fc_SP_Pct,
    Kp             := 0.8,
    Ti             := 3.0,
    Td             := 0.0,
    Ts             := 0.1,
    OutMin         := 0.0,
    OutMax         := 100.0,
    ReverseActing  := TRUE,
    TrackEnable    := NOT CmdAuto OR NOT FT_Healthy,
    TrackValue     := Air_Manual,
    HoldIntegrator := FALSE);

AirValve_Cmd := PID_Air.Out;
END_PROGRAM
```

`FB_PID` is any PID block that provides output limits, a tracking input for bumpless transfer, and anti-windup. A suitable PID implementation is a standard IEC 61131-3 style block with these inputs. The Siemens, Rockwell, and CODESYS built-in blocks provide equivalents.

#### Platform-Specific Notes

Instruction names and parameters differ between vendors and firmware versions. Verify the details against the manual for your exact controller and version.

- **Rockwell Automation (Studio 5000 Logix):** The enhanced `PIDE` instruction supports a cascade or ratio mode in which the setpoint is derived from another loop. The `RatioPercent` style parameters and ratio limits are available through the ratio-related configuration. A ratio calculation can also be implemented with `MUL` and `DIV` instructions ahead of a `PIDE` in cascade or remote setpoint mode. Confirm names in your firmware.
- **Siemens (S7-1200/1500, TIA Portal):** Use `PID_Compact` in a cyclic interrupt OB for the flow loop. Compute the setpoint with `MUL` and `SCALE_X` or `NORM_X` blocks in the same OB, ahead of the PID call. The cycle time of the OB is the PID sampling time and must be constant.
- **CODESYS-based controllers:** Use the PID function blocks of the utility library, or a custom block, in a cyclic task, and place the ratio block before the PID in the same task.
- **Other platforms (Mitsubishi, Omron, Beckhoff, and others):** Implement the multiplier with the native floating-point arithmetic, and use the built-in PID with setpoint tracking and output limits.

### Ratio Control for Blending

In blending, several components must reach a target composition while the total product flow is set by demand.

For a blend of $n$ components with target fractions $x_i$ and total flow $F_T$:

$$F_i = x_i \, F_T, \qquad \sum_{i=1}^{n} x_i = 1$$

Two common strategies:

1. **One wild stream, others in ratio.** The main component is the wild flow and each additive has a ratio to it. This is simple but total flow depends on the main component.
2. **Total flow setpoint, all components in ratio.** The blend setpoint is distributed by ratio to all components. This allows direct control of the total flow, and is typical for batch and inline blenders.

In a recipe-driven system, the PLC reads the fractions from a recipe and enforces the constraint $\sum x_i = 1$ (or a tolerance band around it) before accepting a recipe.

**Key Points**

- Check that the recipe fractions add up to 100 %, and reject recipes that violate this.
- Provide a ratio deviation alarm for each component and a totalized-quantity check at the end of the blend.
- When a component cannot meet its setpoint (valve fully open, pump limit), reduce the total flow rather than letting the composition drift. This can be implemented with a low selector on the total-flow setpoint that considers the maximum achievable rate of each component divided by its fraction.

$$F_{T,max} = \min_i \frac{F_{i,max}}{x_i}$$

### Alarms, Interlocks, and Failure Handling

- **Ratio deviation alarm:** Alarm when $|R_{act} - R_{used}|$ exceeds a limit for a specified time. Use a deadband and an on-delay to avoid nuisance alarms during transients.
- **Flow transmitter diagnostics:** Range checks, rate-of-change checks, and a comparison against alternative indications (for example valve position, pump speed) detect failures.
- **Ratio limits:** Enforce minimum and maximum ratio values, in the program and, where relevant, in independent safety logic.
- **Low-flow cutoff handling:** Define behavior for the wild flow below the minimum reliable measurement. Options include holding the last ratio, forcing the controlled stream to a minimum flow, or shutting it off.
- **Trim limits and analyzer validity:** The trim authority is clamped and the trim is disabled on bad analyzer status.
- **Safety functions:** Flammable, toxic, or reactive mixtures require independent protective functions (such as a safety instrumented function that trips on loss of one stream or on a ratio outside the safe band). Do not rely on the basic process control ratio loop alone for hazard protection. Follow the applicable functional safety standards (for example IEC 61511 for the process industry) and the plant's process hazard analysis.
- **HMI faceplates:** Show the ratio setpoint, the actual ratio, the wild and controlled flows, the trim output, and the mode so that operators can see which element is driving the controlled stream.

### Commissioning and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Actual ratio is off by a fixed factor | Span mismatch between transmitters, or the percent-signal ratio was entered as an engineering-unit ratio | Recalculate $K = R\,F_{w,max}/F_{c,max}$; verify scaling |
| Ratio correct at one load, wrong at others | Square-root extraction missing, or density compensation missing | Linearize DP flow signals; add pressure and temperature compensation |
| Controlled flow oscillates | Flow loop too aggressive, noise through the multiplier, or valve stiction | Retune the flow loop; filter the wild flow; check the valve |
| Ratio loop unstable at low flow (Configuration 2) | Loop gain proportional to $1/F_w$ | Tune at the lowest flow, schedule the gain, or switch to Configuration 1 |
| Ratio error during load changes | Mismatched stream dynamics | Add lead-lag or dead-time compensation; use cross-limiting for combustion |
| Setpoint jumps when switching to ratio mode | No tracking of the measured ratio | Enable tracking in manual and local setpoint modes |
| Trim drifts to its limit and stays | Analyzer bias, ratio nominal wrong, or integral windup | Correct the nominal ratio; check the analyzer; verify anti-windup |
| Controlled flow does not respond to the ratio change | Wrong mode, ratio clamp, or ramp rate too slow | Check mode logic, limits, and ramp settings |
| Noisy controlled-flow setpoint | Unfiltered wild-flow measurement multiplied by a large ratio | Filter the wild flow before the multiplier |
| Ratio wrong after meter replacement | Span or compensation basis changed | Update spans, units, and compensation constants |

### Common Pitfalls

1. Applying an engineering-unit ratio to percent-of-span signals without correcting for different transmitter spans.
2. Ignoring the square-root relationship of differential-pressure flow meters.
3. Using volumetric flow when the proportion must hold on a mass or molar basis.
4. Using Configuration 2 without handling the changing loop gain and divide-by-zero.
5. Giving the trim controller too much authority or no clamp.
6. Omitting tracking, producing a jump on mode change.
7. Applying plain ratio control to combustion without cross-limiting and without a safety system.
8. Running flow loops in a task with a variable period while the PID sample time is fixed.
9. Allowing the ratio setpoint to be changed by a large step with no ramp or limit.
10. Not defining behavior when the wild-flow measurement is bad or below the low-flow cutoff.

**Conclusion**

Ratio control keeps two streams in a defined proportion by letting the measured wild flow set the controlled flow's setpoint through a ratio. Configuration 1 (multiplying the wild flow by a ratio to set the controlled-flow setpoint) keeps the inner loop linear and is generally preferred, while Configuration 2 (dividing the flows and controlling the ratio) gives direct ratio visibility at the cost of a flow-dependent loop gain. Accurate results depend on correct span scaling, linearized and compensated flow signals, a limited-authority trim for composition or oxygen, dynamic compensation for stream differences, and clear low-flow and failure handling. Applications involving combustion or hazardous mixtures also require independent safety functions. Behavior varies with the instruments, the controller platform, and the process, so test in simulation or in a controlled commissioning environment before applying changes to a live process.

**Related Topics**

- Cascade control and the use of trim loops
- Feedforward control and combined feedforward-feedback strategies
- Override (selector) control and cross-limiting
- Split-range control
- Flow measurement and compensation (DP, Coriolis, vortex, thermal mass)
- Burner management systems and combustion safety (NFPA 85, NFPA 86)
- Inline and batch blending systems and recipe handling
- Anti-windup methods and bumpless transfer
- PID tuning methods (Lambda, SIMC, relay autotuning)
- Gain scheduling for nonlinear loops
- Process safety and safety instrumented functions (IEC 61511)
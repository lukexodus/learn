## PID Instructions Across PLC Platforms


### Overview

Every major PLC vendor provides a built-in PID capability, but the instruction names, parameter conventions, algorithm forms, tuning aids, and execution models differ. A tuning set that works on one platform can behave very differently on another if the algorithm form or units are not translated correctly.

A **Proportional-Integral-Derivative (PID) controller** computes an output from the error $e(t) = SP - PV$, where $SP$ is the setpoint and $PV$ is the process variable. The **ISA (ideal/dependent) form** is:

$$u(t) = K_p\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\frac{de(t)}{dt}\right]$$

The **parallel (independent) form** is:

$$u(t) = K_p e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\frac{de(t)}{dt}$$

with $K_i = K_p/T_i$ and $K_d = K_p T_d$.

**Key Points**

- Vendor implementations differ in algorithm form, time units (seconds, minutes, or repeats per minute), derivative placement (on error or on measurement), and anti-windup handling.
- The details below reflect commonly documented behavior; exact parameter names, defaults, and features vary by firmware, software version, and hardware family. Verify against the vendor manual for the specific CPU and version in use.
- Always confirm the algorithm form before reusing tuning constants from another platform.

### Platform Landscape

| Vendor / Ecosystem | Typical Instruction / Block | Programming Model |
| --- | --- | --- |
| Rockwell Automation (Allen-Bradley) Logix | `PID` (legacy-style instruction), `PIDE` (Enhanced PID, Function Block) | Ladder, Structured Text, Function Block Diagram |
| Rockwell Automation SLC 500 / PLC-5 / MicroLogix | `PID` with a control block (PD file) | Ladder |
| Siemens S7-1200 / S7-1500 | `PID_Compact`, `PID_3Step`, `PID_Temp` | TIA Portal technology objects |
| Siemens S7-300 / S7-400 | `FB41 CONT_C`, `FB42 CONT_S`, `FB58 TCONT_CP` | STEP 7 (classic) |
| Mitsubishi Electric | `PID` (MELSEC), `S.PIDINIT` / `S.PIDRUN` (iQ-R/iQ-F, model dependent) | GX Works |
| Omron | `PID`, `PIDAT` (with autotuning) | CX-Programmer / Sysmac Studio |
| Schneider Electric | `PID_PI`, `PID`, `PIDFF` (Machine Expert / Control Expert) | IEC 61131-3 |
| CODESYS-based platforms | `PID` (Util library), `PID_FIXCYCLE` | IEC 61131-3 |
| Beckhoff TwinCAT | `FB_CTRL_PID` (Tc2_ControllerToolbox), `FB_CTRL_PI` | IEC 61131-3 |
| Generic IEC 61131-3 | User-defined or library function block | Structured Text, FBD |

### Common Concepts Across Platforms

**Process Variable and Setpoint Scaling**

Most platforms work with scaled engineering units or normalized percentages. Analog input modules deliver raw counts that must be scaled first.

$$PV_{eng} = PV_{min} + \frac{(raw - raw_{min})}{(raw_{max} - raw_{min})}\left(PV_{max} - PV_{min}\right)$$

**Execution Timing**

PID is a sampled algorithm, so a consistent sample time $T_s$ matters more than any single parameter. A common guideline is:

$$T_s \leq \frac{\tau}{10}$$

where $\tau$ is the process time constant. Platforms handle this differently:

| Approach | Description |
| --- | --- |
| Cyclic interrupt / periodic task | The block runs at a fixed interval independent of scan time (preferred) |
| Scan-based with internal timing | The block measures elapsed time (e.g., using a timestamp) and adjusts internally |
| User-configured loop update time | A parameter such as `Loop Update Time` or `Cycle` sets the assumed interval |

**Key Points**

- If the block assumes a fixed interval but is called at a varying scan rate, the effective $T_i$ and $T_d$ drift and the loop can become unstable.
- Place the PID call in a periodic task or timed interrupt, or use the platform's internal timing.

**Common Features**

| Feature | Purpose |
| --- | --- |
| Auto/Manual mode | Switch between controller-computed and operator-set output |
| Cascade and remote setpoint | Use an outer loop's output as this loop's setpoint |
| Feedforward input | Add a measured-disturbance contribution to the output |
| Output limits | Clamp the control variable (CV) to a safe range |
| Anti-windup | Prevent integral accumulation while the output is saturated |
| Bumpless transfer | Avoid output jumps on mode change or setpoint changes |
| Alarm limits | Flag PV or error deviation |
| Autotune | Automated identification and parameter calculation |

### Rockwell Automation (Allen-Bradley)

#### Logix (ControlLogix / CompactLogix): `PID` Instruction

The Logix `PID` instruction is available in Ladder Diagram and Structured Text and uses a `PID` data structure (tag) holding parameters and status bits.

**Commonly used members (names as documented; verify per software revision)**

| Member | Description |
| --- | --- |
| `SP` | Setpoint |
| `PV` | Process variable (input) |
| `CV` | Control variable (output) |
| `PVEUMax`, `PVEUMin` | Engineering-unit range for PV |
| `CVEUMax`, `CVEUMin` | Engineering-unit range for CV |
| `Kp` | Proportional gain |
| `Ki` | Integral gain (repeats per minute in the standard form) |
| `Kd` | Derivative time (minutes in the standard form) |
| `UpdateTime` | Loop update time (s) |
| `PVFault`, `CVFault` | Fault flags |

The instruction supports both **independent** and **dependent** gain forms, selected through a configuration bit (for example, `DependIndepend`). In the dependent form, $K_i$ and $K_d$ scale with $K_p$; in the independent form they act as separate gains.

**Structured Text Example**



```
// Tag: Loop1 of type PID
Loop1.SP := 50.0;
Loop1.PV := AI_Temp;
Loop1.UpdateTime := 0.1;   // 100 ms
PID(Loop1);
Heater_CV := Loop1.CV;
```

**Key Points**

- The `PID` instruction should be called from a periodic task, or its `UpdateTime` must match the actual execution rate, because the instruction includes time-related internal calculations.
- Units for the integral term are in **repeats per minute** in the standard configuration, which is the inverse of $T_i$ in minutes.

#### Logix: `PIDE` (Enhanced PID)

`PIDE` is a Function Block Diagram instruction with richer capabilities, including cascade, ratio, feedforward, gain scheduling, and an **autotune** capability used with a separate tuning workflow (behavior and availability depend on the controller and software version).

Typical features:

- Automatic and manual modes, with program and operator control
- Output limiting and rate-of-change limits
- Gain scheduling via multiple gain sets
- Control on error or on process variable for the derivative term
- Dedicated alarm outputs

#### SLC 500 / PLC-5 / MicroLogix: `PID` with a Control Block

In these families the `PID` instruction is configured through a control block in an integer file (a `PD` file) and uses parameters such as **Setpoint**, **Process Variable**, **Output**, **Proportional Gain (Kc)**, **Reset (Ti)**, and **Rate (Td)** in engineering-defined scaled units. These platforms also support autotuning in some models.

### Siemens

#### S7-1200 / S7-1500: `PID_Compact`

`PID_Compact` is a technology object that combines continuous PID control with automatic tuning. It is inserted as an instruction that references an instance data block, and configured through a **Configuration** editor and a **Commissioning** window in TIA Portal.

**Common inputs and outputs**

| Parameter | Direction | Description |
| --- | --- | --- |
| `Setpoint` | Input | Desired PV value |
| `Input` | Input | PV in engineering units |
| `Input_PER` | Input | PV as a peripheral (analog) input value |
| `Output` | Output | Manipulated value in engineering units |
| `Output_PER` | Output | Analog output value (peripheral) |
| `Output_PWM` | Output | Pulse-width-modulated output |
| `ManualEnable`, `ManualValue` | Input | Manual mode control |
| `Reset` | Input | Restart controller |
| `ModeActivate`, `Mode` | Input | Request a mode (e.g., inactive, pretuning, fine tuning, automatic, manual) |
| `State` | Output | Current operating state |
| `ErrorBits`, `Error` | Output | Error diagnostics |

**Tuning Modes**

| Mode | Description |
| --- | --- |
| Pretuning | Analyzes the process response to an output step, determines dead time and time constant, and derives initial parameters |
| Fine tuning | Uses an induced oscillation (relay-style limit cycle) around the operating point to refine parameters |
| Automatic | Normal closed-loop control |
| Manual | Fixed output set by the user |

**Algorithm form:** `PID_Compact` uses an ISA-style structure with a **derivative filter** (a first-order lag on the D term) and **setpoint weighting** (parameters commonly named `b` and `c` for proportional and derivative weighting). Integral time and derivative time are expressed in **seconds**.

**Key Points**

- `PID_Compact` must be called from a **cyclic interrupt OB** (e.g., OB30–OB38) for consistent sampling. The technology object's sampling time can be measured automatically.
- The `Input_PER` and `Output_PER` connections allow direct analog module use with built-in scaling.
- `PID_3Step` supports motor-driven valves with three-point (open/stop/close) outputs, and `PID_Temp` supports heating/cooling temperature loops.

#### S7-300 / S7-400: `FB41 CONT_C`, `FB42 CONT_S`

- `FB41 CONT_C`: continuous controller with an analog output.
- `FB42 CONT_S`: step controller for integrating actuators.
- `FB58 TCONT_CP`: temperature controller with pulse output.

These use explicit parameters such as `GAIN`, `TI`, `TD`, `CYCLE`, `LMN_HLM`, and `LMN_LLM`. The `CYCLE` parameter must match the calling OB interval.

### Mitsubishi Electric

The classical MELSEC `PID` instruction uses a **device area** (a block of data registers) for parameters. The parameter block includes items such as:

| Parameter | Description |
| --- | --- |
| Sampling cycle ($T_s$) | Interval between PID computations |
| Input filter constant | Smoothing of the PV |
| Proportional constant ($K_p$) | Gain |
| Integral constant ($T_i$) | Integral time |
| Derivative constant ($T_d$) | Derivative time |
| Output upper/lower limit | CV clamp |
| Action direction | Forward or reverse |

Newer platforms (e.g., iQ-R series) offer **`S.PIDINIT`** and **`S.PIDRUN`** instructions, with the option of autotuning (step-response or limit-cycle style, model dependent).

**Key Points**

- Sampling cycle is user-specified and must be consistent with when the instruction executes.
- Some models offer a **two-degrees-of-freedom (2DOF)** PID algorithm, separating setpoint response from disturbance response.

### Omron

Omron provides `PID` and `PIDAT` (PID with autotuning) instructions, and Sysmac Studio provides function blocks such as the `PIDAT` FB in the Sysmac library.

Typical parameters:

| Parameter | Description |
| --- | --- |
| Proportional band or gain | Proportional action |
| Integral time ($T_i$) | Integral action |
| Derivative time ($T_d$) | Derivative action |
| Sampling period | Execution interval |
| Control period | Output update interval |
| Output limits | CV range |

Omron temperature controllers and some PLC families use a **2-PID** structure (also called two-degrees-of-freedom) with an optional autotuning function (AT) that can operate in **limit-cycle** mode.

### Schneider Electric, CODESYS, and Beckhoff

These platforms follow IEC 61131-3 conventions and expose PID as **function blocks**.

**Typical Function Block Interface (conceptual)**

| Parameter | Description |
| --- | --- |
| `ACTUAL` / `PV` | Process variable |
| `SET_POINT` / `SP` | Setpoint |
| `KP` | Proportional gain |
| `TN` / `TI` | Integral (reset) time |
| `TV` / `TD` | Derivative (rate) time |
| `Y_MIN`, `Y_MAX` | Output limits |
| `MANUAL`, `Y_MANUAL` | Manual mode and value |
| `RESET` | Reset internal states |
| `Y` | Controller output |
| `LIMITS_ACTIVE` | Indicates output saturation |
| `OVERFLOW` | Indicates numeric overflow |

**Structured Text Example (CODESYS-style, conceptual)**



```
VAR
    fbPID    : PID;
    rSP      : REAL := 75.0;
    rPV      : REAL;
    rOut     : REAL;
END_VAR

fbPID(
    ACTUAL    := rPV,
    SET_POINT := rSP,
    KP        := 2.0,
    TN        := 30.0,     // integral time
    TV        := 5.0,      // derivative time
    Y_MANUAL  := 0.0,
    Y_OFFSET  := 0.0,
    Y_MIN     := 0.0,
    Y_MAX     := 100.0,
    MANUAL    := FALSE,
    RESET     := FALSE
);
rOut := fbPID.Y;
```

**Key Points**

- Parameter names and time units (seconds vs. milliseconds vs. `TIME` type) vary between libraries. In Beckhoff `FB_CTRL_PID`, time values use the `TIME` data type, whereas other libraries use `REAL` seconds.
- Fixed-cycle variants (e.g., `PID_FIXCYCLE`) assume a constant call interval, while variable-cycle variants measure elapsed time.

### Cross-Platform Comparison

| Aspect | Rockwell `PID` | Rockwell `PIDE` | Siemens `PID_Compact` | Mitsubishi `PID` | Omron `PIDAT` | CODESYS / Beckhoff |
| --- | --- | --- | --- | --- | --- | --- |
| Integral units | Repeats/min (standard) | Configurable | Seconds ($T_i$) | Time constant | Time constant | `TIME` or seconds |
| Derivative units | Minutes | Configurable | Seconds ($T_d$) | Time constant | Time constant | `TIME` or seconds |
| Autotune | Limited (version dependent) | Yes | Pretune + fine tune | Model dependent | Yes (AT) | Library dependent |
| Derivative filter | Version dependent | Yes | Yes | Input filter | Yes | Library dependent |
| Anti-windup | Yes | Yes | Yes | Yes | Yes | Library dependent |
| Setpoint weighting | Limited | Yes | Yes | 2DOF on some models | 2DOF | Rare |
| Timing model | Periodic task or `UpdateTime` | Periodic task | Cyclic interrupt OB | Sampling cycle | Sampling period | Fixed or variable cycle |

This table is a general orientation. Individual capabilities depend on the product line and software version.

### Converting Tuning Between Platforms

Tuning constants transfer only when the algorithm form and units are matched.

**Time-unit conversion**

$$T_i\,(\text{s}) = 60 \cdot T_i\,(\text{min})$$

**Repeats per minute to integral time**

$$T_i\,(\text{min}) = \frac{1}{K_i\,(\text{repeats/min})}$$

**Proportional band to gain**

$$K_p = \frac{100}{PB\,(\%)}$$

**Independent to dependent (ISA) form**

$$T_i = \frac{K_p}{K_i}, \qquad T_d = \frac{K_d}{K_p}$$

**Example**

A controller uses the independent form with $K_p = 2.0$, $K_i = 0.5\ \text{repeats/min}$, and $K_d = 1.0\ \text{min}$. Converting to ISA form with times in seconds:

$$T_i = \frac{1}{0.5}\ \text{min} = 2\ \text{min} = 120\ \text{s}$$



$$T_d = \frac{K_d}{K_p} = \frac{1.0}{2.0} = 0.5\ \text{min} = 30\ \text{s}$$

**Output**

$K_p = 2.0$, $T_i = 120\ \text{s}$, $T_d = 30\ \text{s}$ in ISA form. Note that this assumes $K_i$ in the independent form already includes the unit conversion described above, which some platforms do not; check the manual.

**Key Points**

- Serial (interacting) and parallel (non-interacting) forms produce different responses for the same numbers, especially when $T_d$ is large relative to $T_i$.
- Confirm whether the derivative acts on error or on PV, and whether the setpoint weighting differs.

### Architecture of a Typical PLC PID Loop

```mermaid
flowchart LR
    SP[Setpoint] --> SUM((Sum))
    PV[Scaled PV] --> SUM
    SUM -->|Error| PID[PID Instruction / FB]
    PID --> LIM[Output Limiter and Anti-Windup]
    LIM --> AO[Analog Output Scaling]
    AO --> ACT[Actuator: Valve / VFD / Heater]
    ACT --> PROC[Process]
    PROC --> SENS[Sensor / Transmitter]
    SENS --> AI[Analog Input Scaling]
    AI --> PV
    PID -. Mode, Tuning, Alarms .- HMI[HMI / SCADA]
```

### Implementation Checklist

1. **Select the instruction** appropriate to the actuator type (continuous, PWM, three-step motorized valve, heating/cooling split).
2. **Identify the algorithm form** and time units from the vendor manual.
3. **Scale inputs and outputs** to consistent engineering units or percent.
4. **Place the call in a periodic task** (or configure the sample time to match the call rate).
5. **Set output limits and anti-windup**, and configure fail-safe outputs on sensor faults.
6. **Configure mode handling**: manual, auto, cascade, and bumpless transfer.
7. **Tune**, using the platform's autotune function or a manual/model-based method, then validate with setpoint changes and load disturbances.
8. **Add alarms and diagnostics** for PV out of range, deviation, and controller saturation.
9. **Document** the algorithm form, units, and final parameters.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Wrong time units (min vs. s) | Loop 60x too fast or slow in integral or derivative action | Verify units; convert explicitly |
| Repeats-per-minute misread as time | Integral action inverted | Convert with $T_i = 1/K_i$ |
| PID called in a variable scan task | Inconsistent sample time and unstable loop | Use a periodic task or interrupt |
| No output clamp or anti-windup | Windup and large overshoot after saturation | Enable anti-windup and limits |
| Derivative on a noisy PV | Output chatter | Add derivative filter or lower $T_d$ |
| Reusing tuning across different forms | Unexpected response | Convert parameters between forms |
| Ignoring actuator dynamics | Limit cycles due to stiction or slow actuators | Add deadband; verify the positioner |

### Safety and Reliability Notes

- Autotune functions disturb the process; run them only with operations approval, with interlocks and alarms active.
- Define a safe output state for loss of the PV signal or controller fault.
- Behavior may vary between firmware releases; retest after CPU or software upgrades.

**Conclusion**

PID capability exists on every mainstream PLC platform, but the implementations are not interchangeable. Rockwell offers the legacy-style `PID` and the richer `PIDE`; Siemens provides `PID_Compact` with pretuning and fine tuning within a technology-object workflow; Mitsubishi and Omron use parameter-block-based instructions with autotuning options; and CODESYS, Schneider, and Beckhoff expose IEC 61131-3 function blocks. Successful use depends on understanding each platform's algorithm form, time units, timing model, and anti-windup behavior, and on translating tuning constants deliberately when moving between systems.

**Related Topics**

- PID tuning methods (Ziegler-Nichols, Lambda, SIMC, relay autotune)
- Anti-windup strategies and bumpless transfer
- Cascade, ratio, and feedforward control implementations
- Split-range and heating/cooling control
- Analog input/output scaling and signal conditioning
- Derivative filtering and setpoint weighting
- Building custom PID function blocks in IEC 61131-3 Structured Text
- HMI faceplates and loop tuning interfaces
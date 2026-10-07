## Analog Output Control of Actuators

<syllabot_broad_topic/>

### Overview

A PLC **analog output (AO) module** converts a number computed by the program into a continuous electrical signal, usually a **current (4–20 mA)** or a **voltage (0–10 V or ±10 V)**. That signal commands a final control element: a control valve positioner, a variable frequency drive (VFD) speed reference, a proportional hydraulic valve amplifier, a power controller for a heater, a damper actuator, or a dosing pump. Where an analog input tells the PLC what the process is doing, the analog output is how the PLC changes it.

Analog output control involves more than writing a value to a tag. A robust design covers:

1. **Signal generation:** the DAC, output driver, range, resolution, and electrical limits of the module.
2. **Command shaping in the program:** percent-to-raw scaling, limits, rate limiting, characterization, split-range, and manual/automatic handling.
3. **Actuator interface:** matching the signal type, range, direction, and fail action of the actuator.
4. **Safety and fail-state behavior:** what the output does on CPU stop, communication loss, wire break, or interlock.
5. **Verification:** feedback monitoring, commissioning tests, and calibration at the actuator end.

**Key Points**

- The PLC commands a **demand**; the actuator's real position or speed depends on its own dynamics, deadband, friction, and limits. Control quality is bounded by the final element, not only by the DAC.
- The **fail action** of the whole chain (module, wiring, positioner, actuator spring or air supply) must be designed deliberately, and must not depend solely on a standard analog output for safety-critical functions.
- Current outputs are preferred for long runs and noisy environments; voltage outputs are common for short, well-shielded connections to drives and HVAC devices.
- Every actuator has **its own configuration** (input range, action direction, characteristic, min/max limits) that must agree with the PLC-side scaling.

### Analog Output Module Fundamentals

#### Signal Types and Typical Uses

| Signal | Typical use | Notes |
| --- | --- | --- |
| 4–20 mA | Control valves (positioners, I/P converters), chart recorders, dosing pumps, power controllers | Live zero allows wire-break detection at the actuator; noise-immune; preferred for long cables |
| 0–20 mA | Some drives and legacy devices | No live zero; a broken loop looks like a 0 % command |
| 0–10 V | VFD speed references, SCR/phase-angle controllers, damper actuators | Simple; sensitive to noise and cable voltage drop |
| 2–10 V | HVAC actuators and dampers | Offset zero provides a live-zero-like signal |
| ±10 V | Proportional and servo hydraulic amplifiers, bipolar speed/torque references | Sign carries direction; requires a bipolar module |
| 0–5 V, 1–5 V | Legacy instruments | Less common on new designs |

#### Voltage Versus Current Outputs

| Property | Voltage output | Current output |
| --- | --- | --- |
| Load constraint | **Minimum** load resistance (driver must not be overloaded) | **Maximum** load resistance (compliance voltage limit) |
| Cable resistance effect | Causes a voltage-divider error with the receiver's input resistance | Negligible until compliance is exceeded |
| Noise susceptibility | Higher | Lower |
| Multiple receivers | Can be connected in parallel (within the minimum load) | Connected in series (all must share the loop current) |
| Wire-break behavior | Receiver input may float or read zero | Current drops to zero; visible below the 4 mA live zero |
| Typical diagnostics | Short-circuit protection | Open-wire detection |

#### Compliance and Load Limits

A current output can only drive the specified current if the voltage required does not exceed the module's **compliance voltage**:

$$R_{L,max} = \frac{V_{compliance}}{I_{max}}$$

The load is the sum of the actuator input resistance (or voltage drop), cable resistance, and any other series devices such as indicators or isolators.

**Example (illustrative values):** A module with 10 V compliance at 20 mA allows a total loop resistance of $\frac{10}{0.020} = 500\ \Omega$. If a positioner presents an equivalent of 300 Ω, and the cable and other devices add 60 Ω, the loop totals 360 Ω and is within the limit. Adding a HART communicator, an indicator, or a long cable can push the loop beyond compliance so that the output cannot reach 20 mA. Actual compliance and actuator input characteristics must be taken from the data sheets.

For voltage outputs, keep the load above the module's specified minimum resistance (commonly on the order of a kilohm; check the data sheet).

**HART on output loops:** Smart positioners commonly communicate using HART superimposed on the 4–20 mA signal. HART generally needs a minimum total loop resistance (commonly quoted as about 230 Ω) for reliable communication and an AO module that passes or is compatible with the HART signal. Confirm compatibility with the module and positioner documentation.

#### Active and Passive Outputs

Some AO modules **source** the loop current from an internal supply (active), while others require an **external loop supply** (passive). Wiring, polarity, and supply requirements differ, so confirm the type before connecting.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 350" width="800" height="350" font-family="Arial, sans-serif" font-size="12">
<title>Analog Output Wiring Topologies (svg_diagram)</title>
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold">Analog Output Wiring Topologies (svg_diagram)</text>

<text x="40" y="52" font-weight="bold">Current output (4-20 mA loop)</text>

<rect x="40" y="65" width="150" height="80" fill="`#d4edda`" stroke="#333" />

<text x="115" y="95" text-anchor="middle">AO module</text>

<text x="115" y="113" text-anchor="middle">Current source</text>

<text x="115" y="129" text-anchor="middle">(compliance limit)</text>

<rect x="520" y="65" width="200" height="80" fill="`#fff3cd`" stroke="#333" />

<text x="620" y="95" text-anchor="middle">Positioner / I/P input</text>

<text x="620" y="113" text-anchor="middle">Series load in the loop</text>

<text x="620" y="129" text-anchor="middle">(voltage drop at 20 mA)</text>

<polyline fill="none" stroke="`#1a5fb4`" stroke-width="2.5" points="190,85 520,85" />

<polyline fill="none" stroke="`#1a5fb4`" stroke-width="2.5" points="520,125 190,125" />

<text x="355" y="78" text-anchor="middle" fill="`#1a5fb4`">+ I (same current through every series device)</text>

<text x="355" y="142" text-anchor="middle" fill="`#1a5fb4`">return</text>

<text x="355" y="105" text-anchor="middle" fill="#555">Cable resistance adds to loop load</text>

<text x="40" y="192" font-weight="bold">Voltage output (0-10 V)</text>

<rect x="40" y="205" width="150" height="80" fill="`#d4edda`" stroke="#333" />

<text x="115" y="235" text-anchor="middle">AO module</text>

<text x="115" y="253" text-anchor="middle">Voltage source</text>

<text x="115" y="269" text-anchor="middle">(minimum load limit)</text>

<rect x="520" y="205" width="200" height="80" fill="`#fff3cd`" stroke="#333" />

<text x="620" y="235" text-anchor="middle">VFD analog input AI1</text>

<text x="620" y="253" text-anchor="middle">High input resistance</text>

<text x="620" y="269" text-anchor="middle">(voltage mode selected)</text>

<polyline fill="none" stroke="`#c01c28`" stroke-width="2.5" points="190,225 520,225" />

<polyline fill="none" stroke="`#c01c28`" stroke-width="2.5" points="190,265 520,265" />

<text x="355" y="218" text-anchor="middle" fill="`#c01c28`">+ V</text>

<text x="355" y="282" text-anchor="middle" fill="`#c01c28`">COM</text>

<text x="355" y="246" text-anchor="middle" fill="#555">Twisted shielded pair, shield grounded at one end</text>

<text x="400" y="325" text-anchor="middle" fill="#555">Both outputs: keep away from power and motor cabling</text>

</svg>

#### Resolution and Accuracy of Outputs

An $N$-bit DAC moves in steps of:

$$\text{Step} = \frac{\text{Span}}{2^N}$$

For a 12-bit converter driving 4–20 mA (span 16 mA), each step is about $\frac{16}{4096} \approx 3.9\ \mu\text{A}$, about 0.024 % of span. For a valve with 100 mm stroke that is roughly 0.024 mm of commanded resolution, usually far finer than the positioner and valve can resolve because of friction and deadband. Consequently the **actuator's own resolution and deadband** normally limit achievable positioning, not the DAC.

Output accuracy is specified like input accuracy: offset, gain, linearity, temperature drift, and **load regulation** (how much the output changes with load). Verify by measuring the real output at the actuator end with a calibrated meter.

**Key Points**

- **Monotonicity** (output never moves in the wrong direction when the code increases) is important for control loops and is a DAC specification.
- Output modules update on a defined cycle; the update time and the program task interval add to loop delay.
- Some modules offer **output readback or diagnostics** (open wire, short circuit, load out of range); enable and use them.

### Output Signal Chain

```mermaid
flowchart LR
    A[PID or sequence logic demand in percent] --> B[Mode selection: auto, manual, safe]
    B --> C[Limits, rate limiting, characterization]
    C --> D[Scale percent to raw counts]
    D --> E[Backplane and isolation]
    E --> F[DAC and output driver]
    F --> G[Field wiring: current loop or voltage]
    G --> H[Actuator: positioner, drive, amplifier]
    H --> I[Final element: valve, motor, heater, damper]
    I --> J[Process variable]
    J --> K[Sensor and analog input]
    K --> A
```

### Scaling Program Demand to Output Counts

Program logic normally works in **percent of demand** (0–100 %), and a final scaling stage converts to raw counts:

$$Raw = Raw_{min} + \frac{Pct}{100}\,(Raw_{max} - Raw_{min})$$

For a 4–20 mA output, the corresponding current is:

$$I = 4 + 16\,\frac{Pct}{100}\ \text{mA}$$

For a 0–10 V output:

$$V = 10\,\frac{Pct}{100}\ \text{V}$$

The raw range for the configured signal type is **module- and configuration-dependent** (for example a normalized 0 to 27648 range, or 0 to 4095 on a 12-bit right-justified format); always confirm it from the documentation.

**Example 1: Valve demand on a 4–20 mA output (normalized raw range 0–27648)**

Demand = 62.5 %:

$$Raw = 0 + 0.625 \times 27648 = 17280, \qquad I = 4 + 16 \times 0.625 = 14\ \text{mA}$$

**Example 2: VFD speed reference, 0–10 V mapped to 0–60 Hz in the drive**

Desired frequency = 35 Hz:

$$\text{Fraction} = \frac{35}{60} = 0.5833, \quad V = 5.83\ \text{V}, \quad Raw = 0.5833 \times 27648 = 16128$$

If the drive were configured for 4–20 mA over the same 0–60 Hz range, the current would be $4 + 16 \times 0.5833 = 13.33\ \text{mA}$.

**Example 3: Voltage-divider error from cable resistance**

A 50 Ω cable feeding a 10 kΩ drive input divides the signal, giving an error of about $\frac{50}{10000 + 50} \approx 0.5\ \%$ of the commanded value. Current signals avoid this error.

### Actuator Types and Interfaces

#### Pneumatic Control Valves

- A **positioner** (or an I/P converter) receives the 4–20 mA command and positions the valve stem by modulating air pressure to the actuator. Smart positioners add HART or fieldbus communication, diagnostics, and position feedback.
- **Fail action** is defined by the actuator spring and air supply: **fail-open (air-to-close)** or **fail-closed (air-to-open)**. Loss of the electrical signal or air causes the valve to move to its fail position depending on the positioner type and configuration.
- The positioner's configuration includes input range (4–20 mA), **direct or reverse action**, **characterization** (linear, equal percentage, custom), and **minimum/maximum travel limits and tight shut-off** settings.
- A **position feedback** signal (often 4–20 mA) can be wired to an analog input for monitoring.

#### Electric Modulating Actuators

- Accept a 4–20 mA or 0–10 V positioning command and drive a motor to the commanded position, usually with an internal position controller and limit/torque switches.
- Provide a feedback signal and status contacts (fault, local/remote).
- Parameters: input range, direction, speed/stroke time, deadband, and behavior on **loss of signal** (go to fail position, stay in place, or go to a preset value).

#### Variable Frequency Drives

- The analog output provides a **speed (frequency) reference**. The drive's input must be configured for the right signal type (voltage versus current, often by a jumper or parameter) and scaling (for example 0–10 V = 0–60 Hz, with **minimum and maximum frequency limits**).
- **Run/stop and enable** are normally separate **digital signals** (or fieldbus commands); the analog output alone should not be the only means of stopping a motor.
- With 4–20 mA references, many drives detect **loss of reference** below about 4 mA and apply a configured response (stop, hold speed, or run at a preset speed). A 0–10 V reference has no live zero, so a broken wire typically reads as zero speed.
- **Ramps:** acceleration and deceleration times can be set in the drive, in the PLC, or both. A slow ramp inside the drive adds lag within a closed control loop; avoid stacking a slow PLC ramp on top of a slow drive ramp without considering loop stability.
- **Noise:** VFD wiring is a strong noise source. Route analog references separately and shielded, and consider an isolator if a ground loop appears.
- Fieldbus communication (for example EtherNet/IP, PROFINET, Modbus) can replace the analog reference and provides exact digital values plus diagnostics.

#### Proportional and Servo Hydraulic Valves

- Driven through a **valve amplifier card** that accepts ±10 V (or 4–20 mA) commands and produces the solenoid current.
- Typical amplifier features: **enable input, ramps, deadband (overlap) compensation, and dither** to reduce stiction. The PLC should not attempt to duplicate features that the amplifier already provides unless designed intentionally.
- Bipolar commands use the sign for direction, so a bipolar AO module and correct polarity are required.
- Safe state is normally defined by **removing the enable** and returning the spool to a center or spring-biased position; confirm with the valve design.

#### Heaters and Power Controllers

- SCR (thyristor) and phase-angle controllers accept 4–20 mA or 0–10 V to set output power.
- Alternatively, a **digital output with time-proportioning** (slow PWM) drives a solid-state relay or contactor; this suits slower thermal loads and avoids analog wiring but wears contactors if cycled quickly.

#### Other Actuators

- **Damper actuators** (HVAC): commonly 0–10 V or 2–10 V, with specified spring-return behavior.
- **Dosing/metering pumps:** 4–20 mA stroke-rate or stroke-length command.
- **Analog panel meters and recorders:** driven as indicators; not process actuators but use the same scaling logic.

### Command Shaping in the Program

#### Limits and Clamping

Restrict the demand sent to the actuator to a valid range:

- **Absolute limits** (0–100 %) so the output never leaves the valid signal range.
- **Operational limits** (for example minimum valve position for a flow requirement, minimum VFD speed for motor cooling, maximum heater output).
- Apply operational limits to the **command**, not to the **safe demand** (a safe value such as 0 % should not be prevented by a minimum-position limit).

#### Rate-of-Change Limiting

Limit how fast the demand may change, in percent per second:

$$y_k = y_{k-1} + \text{clamp}\big(x_k - y_{k-1},\ -R_{dn}T_s,\ +R_{up}T_s\big)$$

Uses:

- Protect against **water hammer** or pressure surges from fast valve movement.
- Reduce mechanical wear and mechanical shock on gearboxes, dampers, and couplings.
- Limit inrush and thermal stress on heaters and power supplies.

The full-stroke time at a limit of $R$ %/s is $\frac{100}{R}$ seconds. Overly slow rate limits inside a control loop add lag and can destabilize it; choose limits from the actuator's physical capability and the process requirements.

#### Manual/Automatic Handling and Bumpless Transfer

- Provide a **manual mode** in which an operator sets the output percentage directly (within limits).
- On a manual-to-automatic transition, initialize the controller so its output starts from the current output (**bumpless transfer**) to avoid a sudden jump in the actuator position.
- **Output tracking** in the controller (following a manual value or a downstream limit) prevents integral windup.

#### Anti-Windup

When the output saturates at a limit, the controller's integral term should stop accumulating. Most PID blocks include anti-windup or output-limit-aware integration; enable it and set the PID output limits to match the actuator limits so the controller knows the output is saturated.

#### Split-Range Control

A single controller output drives two actuators sequentially, commonly a **cooling valve and a heating valve** (or two valves of different sizes). With a split point of 50 %:

For $PID < S$ (cooling region):

$$Cool = \frac{S - PID}{S} \times 100, \qquad Heat = 0$$

For $PID \ge S$ (heating region):

$$Heat = \frac{PID - S}{100 - S} \times 100, \qquad Cool = 0$$

**Example:** With $S = 50$: at $PID = 30$ %, $Cool = \frac{20}{50} \times 100 = 40$ %; at $PID = 75$ %, $Heat = \frac{25}{50} \times 100 = 50$ %.

```iecst
FUNCTION_BLOCK FB_SplitRange
VAR_INPUT
    PidOut     : REAL;              // controller output 0..100 %
    SplitPoint : REAL := 50.0;      // percent, between 1 and 99
END_VAR
VAR_OUTPUT
    CoolPct    : REAL;
    HeatPct    : REAL;
END_VAR
VAR
    S : REAL;
    P : REAL;
END_VAR

S := LIMIT(MN := 1.0, IN := SplitPoint, MX := 99.0);
P := LIMIT(MN := 0.0, IN := PidOut, MX := 100.0);

IF P < S THEN
    CoolPct := (S - P) / S * 100.0;
    HeatPct := 0.0;
ELSE
    CoolPct := 0.0;
    HeatPct := (P - S) / (100.0 - S) * 100.0;
END_IF;
END_FUNCTION_BLOCK
```

Split-range designs should add a small **deadband around the split point** or coordinate valve overlap where mixing heating and cooling simultaneously would waste energy; the appropriate approach depends on the process.

#### Valve Characterization

Control valves have an **inherent flow characteristic** (linear, equal percentage, quick opening) and an **installed characteristic** that also depends on the system pressure drop. To obtain a nearly linear overall response, a **characterization function** in the positioner or in the PLC can compensate.

For an ideal equal-percentage valve with rangeability $R$, the flow fraction at fractional travel $x$ is:

$$\frac{C_v}{C_{v,max}} = R^{\,x-1}$$

To make the valve deliver a flow fraction equal to the demand $d$, the inverse gives the required travel:

$$x = 1 + \frac{\ln d}{\ln R}, \qquad d \ge \frac{1}{R}$$

**Example:** With $R = 50$ and $d = 0.5$: $x = 1 + \frac{\ln 0.5}{\ln 50} = 1 - \frac{0.693}{3.912} \approx 0.823$, so a 50 % flow demand needs about 82 % travel on the *inherent* characteristic.

```iecst
FUNCTION_BLOCK FB_EqPctLinearize
VAR_INPUT
    DemandPct : REAL;               // desired flow fraction as 0..100 %
    R         : REAL := 50.0;       // valve rangeability, greater than 1
END_VAR
VAR_OUTPUT
    TravelPct : REAL;
END_VAR
VAR
    d, x : REAL;
END_VAR

d := LIMIT(MN := 0.0, IN := DemandPct / 100.0, MX := 1.0);
IF (R <= 1.0) OR (d <= 1.0 / R) THEN
    x := 0.0;                        // below rangeability limit: valve treated as closed
ELSE
    x := 1.0 + LN(d) / LN(R);
END_IF;
TravelPct := LIMIT(MN := 0.0, IN := x * 100.0, MX := 100.0);
END_FUNCTION_BLOCK
```

The formulas describe the *ideal inherent* characteristic. Real installed behavior differs, so practical linearization often uses a **measured lookup table with interpolation** or the positioner's built-in characterization. Do not apply characterization in both the PLC and the positioner without intent, because the corrections compound.

#### Deadband and Backlash

Valves and mechanical actuators exhibit **stiction, backlash, and deadband** that cause small demand changes to produce no motion followed by a sudden jump. Effects on control: limit cycling and hunting. Mitigations include using a good positioner with feedback, tuning the PID with a small deadband or reduced integral action, and avoiding excessive noise on the controller output (filter the process variable and use derivative filtering) so the actuator is not dithered by noise.

### Fail-Safe Behavior

Define the desired **safe state** for each actuator first, then implement it consistently through the PLC configuration, wiring, and actuator hardware.

| Actuator | Typical safe-state choices |
| --- | --- |
| Control valve | Fail open, fail closed, or hold last position, set by the actuator spring and air supply |
| VFD | Stop (via digital enable), ramp to minimum speed, or hold speed |
| Heater / power controller | Output to 0 % and contactor open |
| Damper | Spring-return to a defined position |
| Proportional hydraulic valve | Enable removed and spool to neutral |
| Dosing pump | Zero stroke or stop |

#### Module and CPU Behavior

Analog output modules typically provide configurable behavior when the CPU faults, enters STOP/PROGRAM mode, or communication is lost:

- **Hold last value**, or
- **Go to a defined safe value** (for example 0 mA, 4 mA, or a specific percentage), or
- **Minimum/zero output**.

Configure this in the hardware configuration; defaults vary by product. Remember that a 4–20 mA output at **0 mA** (for example on wire break or power loss to the module) is below the live zero, and a positioner or drive interprets that according to its own configuration, which may not match the intended fail state. Test the real fail behavior of the whole chain.

```mermaid
flowchart TD
    A[Each execution cycle] --> B{Process interlock or trip active?}
    B -- Yes --> S[Force safe demand]
    B -- No --> C{Input quality good and communications healthy?}
    C -- No --> S
    C -- Yes --> D{Mode}
    D -- Manual --> E[Operator demand within limits]
    D -- Auto --> F[Controller demand within limits]
    E --> G[Rate limit, characterize, scale]
    F --> G
    S --> H[Scale safe demand, bypass slow rate limits if required]
    G --> I[Write raw value to output module]
    H --> I
    I --> J{CPU stop or module fault?}
    J -- Yes --> K[Module fail-state setting: hold or safe value]
    J -- No --> L[Normal analog output]
```

#### Design Rules for Fail-Safe Outputs

- Implement interlocks and trips in a way that the safe action does not depend on a single standard analog output. Combine the analog command with **independent digital signals** (enable, run, trip) or **hardware interlocks**, according to the risk assessment.
- For safety functions, use **safety-rated hardware and logic** and applicable functional-safety design practices. Standard analog outputs must not be assumed to meet safety-integrity requirements.
- Decide the **first-scan and power-up behavior**: outputs should start at a defined safe demand rather than at an undefined or previous value, then transition under control.
- Take care with **forcing** outputs during testing; a forced output can override interlocks and remain forced after the test. Follow site procedures, isolate the process, and remove forces afterward.
- Separate **operator-adjustable limits** from **safety limits**: operators may alter setpoints and manual outputs but should not be able to bypass protective limits.

### Position Feedback and Actuator Monitoring

When the actuator provides **position or speed feedback**, wire it to an analog input and use it for supervision:

- **Command versus feedback deviation** detects stuck valves, failed positioners, lost air supply, and wiring faults.
- **Travel-time checks** confirm that the actuator responds within the expected stroke time.
- Feedback can also drive **cascade or position-loop control** when the actuator lacks its own positioner.

```iecst
FUNCTION_BLOCK FB_ActuatorMonitor
VAR_INPUT
    CmdPct        : REAL;                 // commanded position 0..100 %
    FbPct         : REAL;                 // measured position 0..100 %
    FbFault       : BOOL;                 // feedback signal invalid (wire break, out of range)
    DevLimitPct   : REAL := 5.0;          // allowed deviation
    DevTime       : TIME := T#10s;        // deviation must persist this long
    SettleTime    : TIME := T#5s;         // command must be quiet this long before comparing
END_VAR
VAR_OUTPUT
    DeviationAlarm : BOOL;
    FeedbackAlarm  : BOOL;
END_VAR
VAR
    PrevCmd   : REAL;
    CmdMoved  : BOOL;
    tSettle   : TON;
    tDev      : TON;
    Deviating : BOOL;
END_VAR

CmdMoved := ABS(CmdPct - PrevCmd) > 0.2;
PrevCmd  := CmdPct;

tSettle(IN := NOT CmdMoved, PT := SettleTime);
Deviating := tSettle.Q AND (NOT FbFault) AND (ABS(CmdPct - FbPct) > DevLimitPct);
tDev(IN := Deviating, PT := DevTime);

DeviationAlarm := tDev.Q;
FeedbackAlarm  := FbFault;
END_FUNCTION_BLOCK
```

The comparison only starts after the command has been steady for `SettleTime`, which accounts for the actuator's travel time. If the command is continuously changing faster than 0.2 % per execution, the monitor does not evaluate; adjust the logic if that occurs in the application.

### Reusable Output Block

The following block combines mode/fault handling, limits, rate limiting, optional reversal, and scaling to raw counts. Demand values are expressed in percent, and the safe demand is defined **before** any reversal.

```iecst
FUNCTION_BLOCK FB_AnalogOut
VAR_INPUT
    CmdPct         : REAL;                  // requested demand 0..100 %
    Enable         : BOOL;                  // FALSE forces the safe demand
    Fault          : BOOL;                  // TRUE forces the safe demand (interlock, bad quality, comm loss)
    SafePct        : REAL := 0.0;           // demand used when disabled or faulted
    MinPct         : REAL := 0.0;           // operational limits on the commanded demand
    MaxPct         : REAL := 100.0;
    RateUpPctPerS  : REAL := 10.0;          // <= 0 disables rate limiting in that direction
    RateDnPctPerS  : REAL := 10.0;
    SafeImmediate  : BOOL := TRUE;          // TRUE: go to the safe demand without rate limiting
    Reverse        : BOOL := FALSE;         // documented reverse action (use only where intended)
    Ts             : REAL := 0.1;           // execution interval in seconds
    RawMin         : REAL := 0.0;           // raw value at 0 % signal (module dependent)
    RawMax         : REAL := 27648.0;       // raw value at 100 % signal (module dependent)
END_VAR
VAR_OUTPUT
    OutPct         : REAL;                  // demand after limits and rate limiting
    RawOut         : INT;                   // value written to the output module
    Limited        : BOOL;                  // command was clipped by MinPct or MaxPct
    UsingSafe      : BOOL;
END_VAR
VAR
    Primed  : BOOL;
    Target  : REAL;
    Delta   : REAL;
    Eff     : REAL;
    RawR    : REAL;
END_VAR

UsingSafe := (NOT Enable) OR Fault;

IF UsingSafe THEN
    Target  := SafePct;
    Limited := FALSE;
ELSE
    Target  := LIMIT(MN := MinPct, IN := CmdPct, MX := MaxPct);
    Limited := (CmdPct < MinPct) OR (CmdPct > MaxPct);
END_IF;

IF NOT Primed THEN
    OutPct := SafePct;                       // start from the safe demand after power-up or first scan
    Primed := TRUE;
END_IF;

Delta := Target - OutPct;
IF UsingSafe AND SafeImmediate THEN
    OutPct := Target;
ELSIF (Delta > 0.0) AND (RateUpPctPerS > 0.0) THEN
    OutPct := OutPct + MIN(Delta, RateUpPctPerS * Ts);
ELSIF (Delta < 0.0) AND (RateDnPctPerS > 0.0) THEN
    OutPct := OutPct + MAX(Delta, -RateDnPctPerS * Ts);
ELSE
    OutPct := Target;
END_IF;

Eff := OutPct;
IF Reverse THEN
    Eff := 100.0 - OutPct;
END_IF;

RawR   := RawMin + (Eff / 100.0) * (RawMax - RawMin);
RawOut := REAL_TO_INT(LIMIT(MN := MIN(RawMin, RawMax), IN := RawR, MX := MAX(RawMin, RawMax)));
END_FUNCTION_BLOCK
```

**Example: Heating and cooling with one temperature controller**

```iecst
// Executed in a fixed 100 ms cyclic task
TempInput(RawIn := AI_Temp_Raw);                                  // scaled and filtered temperature
PID_Temp(PV := TempInput.TempC, SP := Setpoint, OUT => PidPct);   // controller output 0..100 %

Split(PidOut := PidPct, SplitPoint := 50.0);

HeatAO(CmdPct := Split.HeatPct, Enable := AutoRun, Fault := HeatInterlock OR TempInput.Fault,
       SafePct := 0.0, Ts := 0.1);
CoolAO(CmdPct := Split.CoolPct, Enable := AutoRun, Fault := CoolInterlock OR TempInput.Fault,
       SafePct := 0.0, Ts := 0.1);

AO_Heat_Raw := HeatAO.RawOut;
AO_Cool_Raw := CoolAO.RawOut;
```

`TempInput`, `PID_Temp`, `Split`, `HeatAO`, and `CoolAO` are instances of an input-handling block, a PID block, the split-range block, and the output block shown above. The safe demand for the cooling valve must match the process requirement (for example a fail-open cooling valve may need a different safe state than a fail-closed heating valve); the values here are illustrative.

### Grounding, Wiring, and Noise

- Use **twisted, shielded cable** for analog outputs, with the shield grounded at one point (commonly at the PLC/panel end) unless the manufacturer specifies otherwise.
- Keep analog output cables **away from power, motor, and VFD output cables**; cross at right angles where unavoidable.
- Prefer **current outputs** for longer runs and noisy environments.
- **Ground loops** between the PLC and a drive or field device commonly produce offsets or hum on voltage references. Use **isolated output modules** or **signal isolators** to break the loop.
- Ensure the **receiving device's input mode** matches the signal: a VFD input set to voltage but wired for current (or vice versa) produces wrong or damaged behavior.
- Respect **polarity** on current loops and ±10 V connections.
- Where HART is used, keep the loop resistance within the range needed for communication.
- Terminate unused outputs as described in the module manual.

### Commissioning and Verification

#### Pre-Checks

1. Confirm the **module output type and range** (current versus voltage, 0–20 mA versus 4–20 mA, 0–10 V versus ±10 V) in the hardware configuration and any hardware switches or jumpers.
2. Confirm the **actuator's input configuration**: signal range, direct or reverse action, characterization, minimum/maximum travel, and behavior on loss of signal.
3. Confirm **wiring**: polarity, shield termination, and loop power arrangement (active versus passive).
4. Verify the **fail-state settings** on the module, positioner, and drive.
5. Secure the process so that testing cannot cause hazardous movement, and follow permit and lockout procedures.

#### Stroke Test

Command known values and confirm the electrical signal and actuator response at each point. The following example uses a normalized raw range of 0–27648 and a 4–20 mA output (raw range is module dependent):

| Demand (%) | Raw count | Expected current (mA) | Expected valve stroke (%) |
| --- | --- | --- | --- |
| 0 | 0 | 4.00 | 0 |
| 25 | 6912 | 8.00 | 25 |
| 50 | 13824 | 12.00 | 50 |
| 75 | 20736 | 16.00 | 75 |
| 100 | 27648 | 20.00 | 100 |

Procedure:

1. Force or command each point using a controlled test mode.
2. Measure the current (or voltage) at the **actuator end** with a calibrated meter and record it.
3. Observe actual valve or drive response, and compare with feedback if available.
4. Repeat descending to detect **hysteresis and deadband**.
5. Verify direction (an increasing demand moves the actuator in the intended direction) and stroke limits.
6. Test **fail actions**: remove the signal, put the CPU in STOP, and (where safe) remove air or power, and confirm the actuator reaches the intended safe state.
7. Record as-found and as-left results and restore any forced values.

If the measured current deviates, follow the module's calibration procedure or use the software correction approach appropriate to the site (see the topics on calibration).

### Troubleshooting

| Symptom | Probable cause | Remedy |
| --- | --- | --- |
| Output cannot reach 20 mA | Loop resistance exceeds compliance, open loop, weak supply for passive output | Measure loop voltage and resistance; remove series devices or reduce cable length |
| No output current at all | Open wire, wrong polarity, passive module without external supply, module output disabled | Check wiring, module type, supply, and diagnostics |
| Actuator at wrong position for a given demand | Range mismatch between PLC scaling and actuator configuration, wrong raw range, reverse action mismatch | Compare demand, raw, mA, and actuator input range; correct scaling or actuator setup |
| Actuator moves opposite to expectation | Direct/reverse action mismatch, air-to-open versus air-to-close misunderstood | Check positioner action and valve type; correct in one place only |
| Offset that appears as a fixed error | Output offset or drift, loop calibration required | Measure at actuator end; calibrate |
| VFD speed reference noisy or drifting | Ground loop, EMI, wrong input mode, shared common | Use isolation; improve shielding and routing; verify input configuration |
| VFD runs at wrong speed at maximum demand | Drive scaling or max frequency mismatch with PLC scaling | Align drive parameters with PLC frequency scaling |
| Valve hunts or cycles slowly | Stiction and deadband with integral action, excessive controller gain | Tune loop, reduce noise on PV, use a positioner with feedback |
| Fast, twitchy output | Noise on the process variable driving the controller output | Filter the PV; add derivative filtering; consider output rate limiting |
| Output jumps on mode change | No bumpless transfer or output tracking | Initialize the controller from the current output on mode change |
| Output goes to unexpected value at STOP or power-up | Module fail-state configuration or first-scan initialization | Configure fail state; initialize outputs to a defined safe demand |
| Deviation alarm between command and feedback | Stuck valve, lost air, mechanical failure, wrong feedback scaling | Inspect the actuator; verify feedback range and scaling |
| Output at 0 mA but actuator not at fail position | Positioner interprets loss of signal differently from expectation | Review positioner loss-of-signal settings and test the full fail behavior |
| HART communication fails on the loop | Loop resistance too low, module not HART-compatible, filter or isolator blocking HART | Check loop resistance and module/isolator compatibility |

### Design Best Practices

- **Define the safe state of each actuator first**, then configure the module, actuator, and program to achieve it, and test it.
- Match **signal type and range** between the module, wiring, and actuator, and document them together.
- Use **4–20 mA** for control valves and long or noisy runs; keep voltage outputs short and shielded.
- Keep **scaling in one place** (a reusable output block) and avoid duplicating it in the program, HMI, and actuator.
- Apply **absolute and operational limits, rate limiting, and anti-windup** with values based on the actuator and process.
- Prefer **position or speed feedback** and monitor command-versus-feedback deviation.
- Use **separate digital signals** for run, enable, and trip functions that must not depend on an analog level.
- Configure **module fail-state behavior** and initialize outputs at startup.
- Use **isolation** where ground loops are possible, and route analog cables away from power and VFD cabling.
- Avoid **double correction** (for example characterization or ramps in both the PLC and the actuator) unless intentional and documented.
- Verify with **stroke tests measured at the actuator end**, and record as-found and as-left data.
- Follow **functional-safety** design rules for any output that carries a safety function, using appropriately rated hardware.

### Common Pitfalls

- Treating the analog output value as the actuator position and ignoring deadband, stiction, and dynamics.
- Range mismatch between the PLC scaling and the actuator input configuration (for example 0–10 V versus 2–10 V, or 0–20 mA versus 4–20 mA).
- Confusing valve fail action with the analog signal level at loss of signal.
- Exceeding current-loop compliance by adding series devices or long cabling.
- Wiring an active output as if it were passive, or the reverse.
- VFD analog input left in the wrong mode (voltage versus current).
- Relying on the analog reference alone to stop a motor or shut a valve for a safety function.
- Leaving outputs forced after testing, or forcing outputs without securing the process.
- Stacking slow ramps in the PLC and the drive inside a control loop, causing sluggish or unstable response.
- Applying valve characterization in both the positioner and the PLC.
- Allowing the controller output limits to differ from the actuator limits, causing windup.
- Undefined output state on first scan, power-up, or CPU STOP.
- Noise on the process variable passing directly to the actuator and causing constant micro-movements.
- Calibrating or verifying at the module terminals only, without measuring at the actuator end.

### Conclusion

Analog output control turns a computed demand into a physical action. A dependable design pairs a correctly configured output module and wiring with command shaping (limits, rate limiting, characterization, split-range, bumpless transfer) that reflects how the actuator actually behaves, and with actuator settings that match the PLC-side scaling and direction. Fail-safe behavior must be designed and tested across the entire chain, using independent digital signals or hardware interlocks and safety-rated components where a safety function is involved. Feedback monitoring and stroke tests measured at the actuator end confirm that the commanded demand becomes the intended motion, and keep that true over the life of the plant.

**Related Topics**

- Control valve selection, positioners, and installed flow characteristics
- Variable frequency drive setup: references, ramps, and loss-of-reference handling
- PID control tuning, anti-windup, and bumpless transfer
- Split-range, override, and cascade control strategies
- Analog output module configuration, fail states, and diagnostics
- HART and fieldbus positioner communication and diagnostics
- Proportional and servo hydraulic control
- Time-proportioning and pulse-width-modulated digital outputs
- Grounding, shielding, and isolation for analog outputs
- Functional safety for final elements: emergency shutdown valves and partial stroke testing
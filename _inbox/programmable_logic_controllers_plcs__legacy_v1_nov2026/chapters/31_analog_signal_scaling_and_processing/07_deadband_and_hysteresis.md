## Deadband and Hysteresis


### Overview

**Deadband** and **hysteresis** are two related techniques that prevent a PLC from reacting to small, insignificant, or noisy changes in an analog value. Both introduce a deliberate region in which the output does not change in response to input changes, which stabilizes alarms, switching logic, control outputs, displays, and data logging.

The terms are used loosely and sometimes interchangeably in the field, and their exact meaning differs between vendors, instruments, and standards. In this reference the following working definitions are used.

- **Hysteresis (switching hysteresis):** a two-threshold behavior in which a binary state turns ON at one threshold and turns OFF at a different threshold. The output depends on the *history* of the input (its current state), not only on the current input value.
- **Deadband (neutral zone, dead zone):** a band of input values in which the output is held constant or set to a neutral value. It is used on analog outputs, controller errors, reporting thresholds, and valve or actuator commands.

**Key Points**

- Without hysteresis, a signal that hovers around a threshold causes the output to **chatter** (rapid on/off toggling), which wears contactors, relays, valves, and compressors and floods alarm and event logs.
- Hysteresis uses separate on and off thresholds. The difference between them is the **hysteresis width** (also called the differential or switching gap).
- Deadband is applied to an *error*, a *change*, or a *command*, and defines a region of no response around a reference value.
- Both techniques trade **resolution and responsiveness** for **stability**. A wider band gives more stability but a coarser and slower response.
- The band must be sized relative to the **noise amplitude**, the **measurement resolution**, and the **process dynamics**, and expressed in engineering units or percent of span.
- Deadband and hysteresis do not remove noise from the value. They only prevent noise from triggering actions. Filtering and these techniques are complementary.
- Terminology and behavior of built-in instructions, alarm blocks, and controller parameters differ between vendors and versions. Confirm them in the documentation for the specific platform.

### Terminology and Distinctions

| Term | Meaning | Typical application |
| --- | --- | --- |
| Hysteresis | Different thresholds for turning ON and OFF, giving state-dependent switching | Alarm limits, thermostat and pressure switch logic, pump start/stop on level |
| Deadband (control) | Region around the setpoint where the error is treated as zero | PID error deadband, gap control, valve positioner |
| Deadband (reporting) | Minimum change before a value is updated or logged | Historian and SCADA exception reporting, OPC and fieldbus change thresholds |
| Dead zone (actuator) | Input range over which the actuator does not move | Mechanical backlash, valve stiction, drive minimum speed |
| Backlash | Mechanical play causing different input-output paths for increasing and decreasing input | Gears, linkages, valve stems |
| Differential | Switching gap of a mechanical or electronic switch | Pressure switches, thermostats |
| Neutral zone | Band in which neither of two opposing outputs (heat and cool) is active | Heating and cooling split control |

**Important distinction:** hysteresis in a *process or instrument* (for example mechanical backlash, magnetic or sensor hysteresis) is an unwanted property that causes measurement error. Hysteresis in *PLC logic* is a deliberately designed feature. This reference focuses on the deliberate logic feature while also covering unwanted instrument deadband as a source of error.

### The Chatter Problem

Consider a high-level alarm that activates when level exceeds 80.0 percent. If the level signal contains noise of about $\pm 0.3$ percent and the true level sits at 80.0 percent, the comparison `Level > 80.0` repeatedly switches true and false.

```mermaid
flowchart TD
    A[Noisy signal near threshold] --> B[Single-threshold comparison]
    B --> C[Output toggles rapidly]
    C --> D[Relay and contactor wear]
    C --> E[Alarm flood and nuisance acknowledgments]
    C --> F[Process disturbance from rapid actuator switching]
    G[Add hysteresis or deadband] --> H[Separate ON and OFF thresholds]
    H --> I[Output changes only on significant movement]
```

Typical consequences of chatter:

| Consequence | Example |
| --- | --- |
| Mechanical wear | Contactor or relay cycles thousands of times per hour |
| Equipment damage | Compressor or motor short-cycling, which can overheat windings |
| Alarm flood | Operators receive repeated alarms for the same condition |
| Process upset | Valve hunting causes flow and pressure oscillation |
| Data volume | Historian stores large numbers of insignificant changes |

### Switching Hysteresis

#### Definition and Behavior

A hysteresis comparator has an **ON threshold** $T_{on}$ and an **OFF threshold** $T_{off}$. For a *high-limit* function (output turns ON when the input rises above a limit):

$$y_k = \begin{cases} 1 & x_k \ge T_{on} \\ 0 & x_k \le T_{off} \\ y_{k-1} & T_{off} < x_k < T_{on} \end{cases}, \qquad T_{off} < T_{on}$$

The hysteresis width is:

$$H = T_{on} - T_{off}$$

Within the band between $T_{off}$ and $T_{on}$, the output retains its previous state. This is the memory property that suppresses chatter.

For a *low-limit* function (output turns ON when the input falls below a limit), the relationship reverses:

$$y_k = \begin{cases} 1 & x_k \le T_{on} \\ 0 & x_k \ge T_{off} \\ y_{k-1} & T_{on} < x_k < T_{off} \end{cases}, \qquad T_{on} < T_{off}$$

```mermaid
stateDiagram-v2
    [*] --> OFF
    OFF --> ON: x rises to T_on or above
    ON --> OFF: x falls to T_off or below
    OFF --> OFF: x below T_on
    ON --> ON: x above T_off
```

#### Common Ways to Specify the Band

| Specification style | Parameters | Relationship |
| --- | --- | --- |
| Setpoint plus symmetric band | Setpoint $SP$, half-width $h$ | $T_{on} = SP + h$, $T_{off} = SP - h$ |
| Setpoint plus one-sided band | Setpoint $SP$, hysteresis $H$ | High limit: $T_{on} = SP$, $T_{off} = SP - H$ |
| Two explicit thresholds | $T_{on}$, $T_{off}$ | Direct entry |
| Percent of span | $H_{\%}$, span | $H = \dfrac{H_{\%}}{100} \times (EU_{max} - EU_{min})$ |

One-sided specification is common for alarms: the alarm limit is the activation point, and the hysteresis defines how far the value must return before the alarm clears.

#### Worked Example: High-Level Alarm

**Example**

High-level alarm limit 80.0 percent, hysteresis 2.0 percent. The alarm activates at 80.0 percent and clears at 78.0 percent.

| Time step | Level (%) | Alarm state | Reason |
| --- | --- | --- | --- |
| 1 | 79.5 | OFF | Below $T_{on}$ |
| 2 | 80.1 | ON | Reached $T_{on}$ |
| 3 | 79.7 | ON | Inside band, state retained |
| 4 | 80.2 | ON | Above $T_{on}$ |
| 5 | 78.6 | ON | Inside band, state retained |
| 6 | 77.9 | OFF | At or below $T_{off}$ |
| 7 | 78.8 | OFF | Inside band, state retained |

Without hysteresis, the alarm would have toggled at steps 2, 3, 4, 5, and 6.

#### Worked Example: Pump Control With Level (Two-Point Control)

**Example**

A sump pump starts when level reaches 70 percent and stops when level falls to 30 percent. The wide band (40 percent of span) is intentional: it limits the number of starts per hour by allowing the sump to fill and empty between cycles.

The approximate number of starts per hour relates to the band and flow rates. For inflow $Q_{in}$ and pump outflow $Q_{out}$, with a volume $V_H$ corresponding to the hysteresis band:

$$t_{fill} = \frac{V_H}{Q_{in}}, \qquad t_{empty} = \frac{V_H}{Q_{out} - Q_{in}}$$



$$t_{cycle} = t_{fill} + t_{empty}, \qquad \text{starts per hour} = \frac{3600\ \text{s}}{t_{cycle}}$$

**Example numbers:** $V_H = 2.0\ \text{m}^3$, $Q_{in} = 0.010\ \text{m}^3/\text{s}$, $Q_{out} = 0.050\ \text{m}^3/\text{s}$.

$$t_{fill} = \frac{2.0}{0.010} = 200\ \text{s}, \qquad t_{empty} = \frac{2.0}{0.050 - 0.010} = 50\ \text{s}$$



$$t_{cycle} = 250\ \text{s}, \qquad \text{starts per hour} = \frac{3600}{250} = 14.4$$

If the motor's maximum permitted starts per hour is lower than this, widen the band (increase $V_H$) or add a minimum off-time timer. [Unverified] The permitted number of starts per hour depends on the motor and manufacturer. Consult the motor data.

#### Sizing the Hysteresis Band

The band should exceed the peak noise amplitude on the signal (after any filtering) and the resolution of the measurement, while remaining small enough that the process is controlled within acceptable limits.

| Consideration | Guidance |
| --- | --- |
| Noise | Choose $H$ larger than the peak-to-peak noise amplitude of the filtered signal. A common starting point is two to three times the peak-to-peak noise. [Inference] Validate with recorded data. |
| Resolution | $H$ should be several times the count resolution in engineering units. |
| Process dynamics | For two-point control, $H$ sets the amplitude of the limit cycle and the switching frequency. |
| Equipment protection | Minimum on and off times, and start counts, may dictate a wider band. |
| Alarm management | Typical alarm deadbands are a small percentage of span (commonly in the range of 1 to 5 percent), chosen per signal. [Inference] The appropriate value depends on the variable, noise level, and the alarm philosophy of the site. |
| Safety-related limits | The effect of the clear threshold on re-start conditions must be analyzed and documented. |

The effect of $H$ on a two-point controller's limit cycle is approximately a cycle whose peak-to-peak amplitude is at least $H$, plus overshoot from process delay and lag. Longer dead time increases the amplitude beyond $H$. [Inference] Exact amplitude depends on the process model.

### Deadband on Control Signals

#### Error Deadband in Controllers

A **controller error deadband** treats small errors as zero so the output stops moving when the process is close enough to the setpoint. For error $e = SP - PV$ and deadband half-width $d$, two common forms exist.

**Zeroing form (discontinuous):**

$$e_{db} = \begin{cases} 0 & |e| \le d \\ e & |e| > d \end{cases}$$

**Offset form (continuous):**

$$e_{db} = \begin{cases} e - d & e > d \\ 0 & |e| \le d \\ e + d & e < -d \end{cases}$$

The offset form avoids a jump in controller output when the error crosses the band edge, so it is generally smoother for control. The zeroing form is simpler but produces a step in the effective error at $|e| = d$. [Inference] The best choice depends on the controller structure and actuator wear considerations.

```mermaid
flowchart LR
    A[Setpoint] --> B[Error e = SP minus PV]
    P[Process value PV] --> B
    B --> C[Deadband block<br/>zero or offset form]
    C --> D[PID or on-off logic]
    D --> E[Output to actuator]
    E --> F[Process]
    F --> P
```

#### Effects of Error Deadband

| Effect | Description |
| --- | --- |
| Reduced actuator movement | Output stops adjusting for small errors, reducing valve and drive wear |
| Steady-state error | The process value may rest anywhere within $\pm d$ of the setpoint |
| Integral behavior | In the zeroing form, the integral term stops accumulating inside the band, so the process may settle off-setpoint within the band. Some implementations continue integrating or freeze it. [Unverified] Behavior differs by platform. |
| Reduced limit cycling | Deadband can stop small limit cycles caused by valve stiction or backlash |
| Reduced sensitivity | Slow or small disturbances may be corrected late |

Deadband on error is frequently used for **valve positioners and actuators with stiction**, for **level control in surge vessels** (where precise level is unimportant and smooth outflow is desired), and for **gap control** schemes.

#### Heating and Cooling Neutral Zone

In a heat/cool split-range system, a deadband between heating and cooling prevents the two actions from fighting each other.

| Temperature relative to setpoint | Action |
| --- | --- |
| Below $SP - d$ | Heating active |
| Between $SP - d$ and $SP + d$ | Neither active (neutral zone) |
| Above $SP + d$ | Cooling active |

A wider neutral zone saves energy and reduces actuator cycling but allows the temperature to drift further from the setpoint.

#### Output (Command) Deadband

An **output deadband** (also called a minimum change or output hold) suppresses small changes in the controller output before it is written to the actuator:

$$u_k = \begin{cases} u^{*}_k & |u^{*}_k - u_{k-1}| \ge \delta_u \\ u_{k-1} & \text{otherwise} \end{cases}$$

where $u^{*}_k$ is the newly computed output and $\delta_u$ is the minimum step. This reduces positioner activity, but it makes the output stair-stepped and can degrade loop performance if $\delta_u$ is large relative to the process sensitivity.

#### Compensating for Actuator Dead Zone

Some actuators (for example drives with a minimum speed, or valves with a mechanical dead zone) do not respond to small commands. An **inverse deadband** (deadband compensation) adds a small offset to the command so the effective response begins immediately:

$$u_{cmd} = \begin{cases} u + u_{dz} & u > 0 \\ 0 & u = 0 \\ u - u_{dz} & u < 0 \end{cases}$$

where $u_{dz}$ is the measured dead zone half-width. Over-compensation causes limit cycling and noise sensitivity, so the offset should be determined by test and kept conservative. [Inference] Compensation is more reliable for bidirectional actuators with a stable, measured dead zone.

### Deadband for Reporting and Data Reduction

A **reporting deadband** (also called exception deadband, change-of-value threshold, or compression deadband) controls when a new value is published to an HMI, SCADA, historian, or fieldbus partner:

$$\text{publish if } |x_k - x_{last}| \ge \delta, \quad \text{then } x_{last} \leftarrow x_k$$

| Setting | Effect |
| --- | --- |
| Small $\delta$ | Many updates, more load and storage, finer detail |
| Large $\delta$ | Fewer updates, smaller data volume, coarser trends |
| Percent of span | Normalizes across variables with different ranges |

Often combined with a **maximum time interval** (heartbeat) that forces an update even if the value has not changed, so consumers can confirm the connection is alive. [Inference] Typical designs combine a change threshold with a heartbeat so stale data can be detected.

### Alarm Deadband, On-Delay, and Off-Delay

Hysteresis is one of several techniques used to reduce nuisance alarms. They are often combined.

| Technique | Mechanism | Strength | Limitation |
| --- | --- | --- | --- |
| Alarm deadband (hysteresis on clear) | Clear threshold differs from activate threshold | Stops chatter around the limit | Does not delay the initial alarm |
| On-delay | Condition must persist for a time before alarming | Rejects short spikes | Delays genuine alarms |
| Off-delay | Condition must be absent for a time before clearing | Prevents rapid re-trigger | Delays clearing |
| Rate-of-change alarm | Alarms on slope rather than level | Detects fast excursions early | Needs filtering to avoid noise |
| Filtering | Reduces noise before comparison | Cleaner signal for all consumers | Adds lag |

Guidance:

- Use **hysteresis** to stop chatter at a threshold.
- Use **on-delay** to reject brief spikes, with the delay shorter than the allowable alarm response time.
- Use **filtering** to reduce noise, with attention to lag.
- Keep the sum of delays and lag within the required alarm reaction time, especially for safety-related and critical alarms. [Inference] Document the combined timing in the alarm response analysis.

Alarm standards and practices (for example ISA-18.2 and EEMUA 191) discuss deadband, on-delay, and filtering as alarm-rationalization tools. [Unverified] Specific recommended values depend on the site philosophy. Consult the current edition of the relevant standard and the plant's alarm management policy.

### Hysteresis and Deadband in Instruments and Hardware

Not all hysteresis is under programmer control. Instruments and mechanical systems have their own behavior.

| Source | Description | Effect |
| --- | --- | --- |
| Pressure and temperature switches | Adjustable or fixed switching differential | Determines set-point and reset-point gap |
| Mechanical backlash | Play in gears and couplings | Position error that depends on direction of approach |
| Valve stiction | Static friction prevents small movements | Stick-slip motion and limit cycling |
| Sensor hysteresis | Output depends on whether input is increasing or decreasing | Measurement error with direction dependence |
| Analog module hysteresis or dead zone | Some modules apply a threshold on update | Delayed or coarse updates [Unverified] Module-specific |
| Transmitter damping and cutoff | Built-in low-flow cutoff or output deadband | Altered low-end response |

Instrument-related deadband should be **measured and documented** (for example by a bump test in which a small command change is applied in both directions) rather than assumed. Hysteresis of a field device sets a lower limit on achievable control precision regardless of PLC logic.

### Implementation in IEC 61131-3

#### Hysteresis Comparator Function Block (High Limit)

**Example**

```iecst
FUNCTION_BLOCK FB_HystHigh
VAR_INPUT
    xIn     : REAL;          // Input value (engineering units)
    limOn   : REAL;          // Activation threshold
    hyst    : REAL;          // Hysteresis width (>= 0), clear threshold = limOn - hyst
    valid   : BOOL := TRUE;  // Input validity
END_VAR
VAR_OUTPUT
    q       : BOOL;          // Output state
    cfgErr  : BOOL;          // Invalid configuration
END_VAR
VAR
    limOff  : REAL;
END_VAR

cfgErr := hyst < 0.0;

IF cfgErr THEN
    limOff := limOn;          // Fall back to no hysteresis
ELSE
    limOff := limOn - hyst;
END_IF;

IF valid THEN
    IF xIn >= limOn THEN
        q := TRUE;
    ELSIF xIn <= limOff THEN
        q := FALSE;
    END_IF;                   // Otherwise retain previous state
END_IF;
// If the input is invalid, the output retains its state; define the fault strategy separately
END_FUNCTION_BLOCK
```

Design notes:

- The output `q` is stored in the function block instance, so its value is retained between calls. This is what creates the memory effect.
- When `valid` is FALSE, this example retains the previous state. A different fault strategy (force alarm, force safe state) may be required by the functional specification.
- After a CPU restart the output initial value is FALSE unless the variable is declared retentive. Decide the correct start-up state for the application. [Inference] For safety-relevant alarms, evaluate the condition immediately on start-up instead of relying on a retained state.
- Provide the same block for **low-limit** behavior (mirror comparison) or add a mode input.

#### Bidirectional Hysteresis Function Block (High or Low)

**Example**

```iecst
FUNCTION_BLOCK FB_Hysteresis
VAR_INPUT
    xIn      : REAL;
    thrOn    : REAL;           // Threshold at which output turns ON
    thrOff   : REAL;           // Threshold at which output turns OFF
    valid    : BOOL := TRUE;
END_VAR
VAR_OUTPUT
    q        : BOOL;
    cfgErr   : BOOL;           // thrOn = thrOff
END_VAR
VAR
    highMode : BOOL;
END_VAR

cfgErr := ABS(thrOn - thrOff) < 1.0E-12;
highMode := thrOn > thrOff;    // ON threshold above OFF threshold = high-limit behavior

IF valid AND NOT cfgErr THEN
    IF highMode THEN
        IF xIn >= thrOn THEN
            q := TRUE;
        ELSIF xIn <= thrOff THEN
            q := FALSE;
        END_IF;
    ELSE
        IF xIn <= thrOn THEN
            q := TRUE;
        ELSIF xIn >= thrOff THEN
            q := FALSE;
        END_IF;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

This block infers high-limit or low-limit behavior from the order of the two thresholds. Document this convention clearly, because swapped parameters silently reverse the function.

#### Pump Start/Stop With Minimum Run and Off Times

**Example**

```iecst
FUNCTION_BLOCK FB_SumpPump
VAR_INPUT
    level      : REAL;               // Percent
    levelValid : BOOL;
    startAt    : REAL := 70.0;       // Start level
    stopAt     : REAL := 30.0;       // Stop level
    autoMode   : BOOL;
    tMinRun    : TIME := T#30s;
    tMinOff    : TIME := T#60s;
END_VAR
VAR_OUTPUT
    pumpCmd    : BOOL;
    cfgErr     : BOOL;
END_VAR
VAR
    hyst       : FB_Hysteresis;
    wantRun    : BOOL;
    tonRun     : TON;     // Minimum run time
    tonOff     : TON;     // Minimum off time
    runElapsed : BOOL;
    offElapsed : BOOL;
END_VAR

hyst(xIn := level, thrOn := startAt, thrOff := stopAt, valid := levelValid);
cfgErr  := hyst.cfgErr;
wantRun := hyst.q AND autoMode AND levelValid AND NOT cfgErr;

tonRun(IN := pumpCmd,     PT := tMinRun);
tonOff(IN := NOT pumpCmd, PT := tMinOff);
runElapsed := tonRun.Q;
offElapsed := tonOff.Q;

IF NOT pumpCmd THEN
    // Start only if wanted and minimum off time has elapsed
    IF wantRun AND offElapsed THEN
        pumpCmd := TRUE;
    END_IF;
ELSE
    // Stop only if no longer wanted and minimum run time has elapsed
    IF (NOT wantRun) AND runElapsed THEN
        pumpCmd := FALSE;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Design notes:

- Hysteresis limits the switching *frequency by level*, and timers protect the motor regardless of level movement.
- Any protective stop (for example a dry-run or overload trip) must be implemented outside this block and must not be delayed by the minimum run timer.
- The timer behavior on the first scan after start-up depends on platform and initialization. Confirm that the first start is permitted as intended.

#### Error Deadband Function (Zeroing and Offset Forms)

**Example**

```iecst
FUNCTION FC_ErrorDeadband : REAL
VAR_INPUT
    err       : REAL;
    halfBand  : REAL;          // d >= 0
    offsetForm: BOOL := TRUE;  // TRUE: continuous form, FALSE: zeroing form
END_VAR
VAR
    d : REAL;
END_VAR

d := ABS(halfBand);

IF ABS(err) <= d THEN
    FC_ErrorDeadband := 0.0;
ELSIF offsetForm THEN
    IF err > 0.0 THEN
        FC_ErrorDeadband := err - d;
    ELSE
        FC_ErrorDeadband := err + d;
    END_IF;
ELSE
    FC_ErrorDeadband := err;
END_IF;
END_FUNCTION
```

#### Reporting Deadband (Change-of-Value) Function Block

**Example**

```iecst
FUNCTION_BLOCK FB_ReportDeadband
VAR_INPUT
    xIn        : REAL;
    delta      : REAL;            // Minimum change to publish (engineering units)
    heartbeat  : TIME := T#60s;   // Force publish after this time (0 = disabled)
    valid      : BOOL := TRUE;
END_VAR
VAR_OUTPUT
    xOut       : REAL;            // Published value
    updated    : BOOL;            // One-scan pulse on publish
END_VAR
VAR
    first      : BOOL := TRUE;
    tonHb      : TON;
END_VAR

updated := FALSE;

IF valid THEN
    tonHb(IN := TRUE, PT := heartbeat);

    IF first OR (ABS(xIn - xOut) >= delta) OR
       ((heartbeat > T#0s) AND tonHb.Q) THEN
        xOut    := xIn;
        updated := TRUE;
        first   := FALSE;
        tonHb(IN := FALSE, PT := heartbeat);   // Restart heartbeat timer
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Design notes:

- Re-arming the timer by calling it with `IN := FALSE` and then `IN := TRUE` on the next scan is a common pattern. Timer reset behavior differs between platforms, so test it.
- A published-value consumer should treat a missing update beyond the heartbeat as stale data.

#### Percent-of-Span Conversion

**Example**

```iecst
// Convert a percent-of-span deadband to engineering units
bandEU := (bandPct / 100.0) * (euMax - euMin);
```

Define deadbands in percent of span in configuration data and convert at runtime so the band stays consistent if the instrument range changes.

#### Vendor-Provided Blocks

Many platforms offer built-in deadband, hysteresis, or alarm blocks. Examples of where such functionality is commonly found:

| Platform | Typical location of deadband or hysteresis (orientation only) |
| --- | --- |
| Siemens TIA Portal | Hysteresis and deadband parameters in controller and analog alarm blocks, library functions |
| Rockwell Studio 5000 | Deadband in `PIDE` and `ALM` instructions (alarm deadband), and similar in `ESEL`-style logic |
| CODESYS | Library blocks such as hysteresis and deadband function blocks in utility libraries |
| Omron, Mitsubishi | Comparison and control instructions with hysteresis parameters, series-dependent |

[Unverified] Instruction names, parameter meanings, and whether the band is symmetric or one-sided differ across vendors and versions. Confirm in the documentation, and test the behavior with a ramp signal.

### Combining Filtering, Deadband, and Hysteresis

A typical analog-to-action signal path stacks several stages, each with a distinct purpose.

```mermaid
flowchart LR
    A[Raw count] --> B[Validity check]
    B --> C[Scaling to engineering units]
    C --> D[Noise filter<br/>low pass or moving average]
    D --> E[Process value]
    E --> F[Hysteresis comparator<br/>alarm or switching logic]
    E --> G[Error deadband<br/>control]
    E --> H[Reporting deadband<br/>HMI and historian]
    F --> I[Alarm or interlock state]
    G --> J[Controller output]
    H --> K[Published value]
```

| Stage | Purpose | Affects |
| --- | --- | --- |
| Filter | Reduce noise amplitude | Value seen by all consumers, adds lag |
| Hysteresis | Stop chatter around a threshold | Binary states only |
| Control deadband | Reduce actuator movement | Controller error or output |
| Reporting deadband | Reduce data volume | Published data only |

Guidelines:

- Filter first, then apply hysteresis or deadband to the filtered value. The required band can then be smaller.
- Size the band relative to the **filtered** noise.
- Do not rely on hysteresis as a substitute for fixing wiring and grounding.
- Apply deadband and hysteresis **once** for each function. Duplicating them in the PLC, HMI, and field instrument produces additive and confusing behavior.

### Design Trade-Offs

| Parameter | Increase effect | Decrease effect |
| --- | --- | --- |
| Hysteresis width $H$ | Fewer switchings, larger limit-cycle amplitude, slower recovery from alarm | More chatter risk, tighter control |
| Control deadband $d$ | Less actuator wear, larger steady-state error band | More actuator motion, tighter control |
| Reporting deadband $\delta$ | Less data, coarser trends | More data, finer detail |
| On-delay | Fewer nuisance alarms | Later genuine alarms |

Quantifying the stability benefit: if noise on the filtered signal is approximately Gaussian with standard deviation $\sigma$, the probability that a single sample exceeds a threshold $k\sigma$ away from the true value is small for large $k$. A band of about $\pm 3\sigma$ generally prevents noise-only transitions for most samples. [Inference] Real noise is rarely perfectly Gaussian, and spikes and slow drift may exceed this, so verify with recorded data rather than relying on the rule alone.

### Special Considerations

#### Start-Up and Initial State

On start-up the hysteresis output has no history. Define the initial state deliberately.

- If the input is already above $T_{on}$, the output should be ON immediately.
- If the input is already below $T_{off}$, the output should be OFF.
- If the input starts **inside** the band, the output follows the initial value of the state variable (commonly FALSE). Decide whether this is acceptable. For a high alarm, FALSE is usually fine. For a low-level protection, an initial FALSE inside the band could allow a start that should be inhibited.
- Consider whether the state should be retentive. A retained state can be incorrect if the process changed while the PLC was off.

#### Invalid or Faulted Inputs

Hysteresis blocks should handle input quality.

| Condition | Options |
| --- | --- |
| Wire break or bad quality | Hold state and raise a fault, force alarm ON, or force to a safe state |
| Return to valid | Re-evaluate the condition immediately, possibly bypassing the band |
| Manual override or simulation | Document the effect on the stored state |

The choice depends on the functional specification and risk assessment.

#### Rate of Change and Band Interaction

If the signal changes faster than the scan or task period, the signal can jump across the entire band between samples. The logic still functions, because the thresholds are evaluated at each execution, but the apparent hysteresis is then not observable. [Inference] In very fast processes, the sampling interval limits the achievable resolution of the switching points.

#### Safety-Related Functions

For safety instrumented functions and interlocks, the reset (clear) behavior is part of the safety design.

- A trip function typically resets only after the process has returned past the reset threshold **and** a manual or defined reset action has occurred, according to the safety requirement specification.
- Hysteresis must not allow automatic re-start into a hazardous condition.
- Deadbands in safety-related loops should be documented in the response-time and accuracy analysis. [Unverified] The requirements depend on the applicable standard (for example IEC 61511 or ISO 13849) and the target integrity level.

#### Unit Consistency and Scaling

Specify bands in the same engineering unit as the signal, or in percent of span, and convert consistently. If the instrument range is changed, a band expressed in absolute engineering units may no longer be appropriate, while a band expressed in percent of span scales automatically. Both approaches are valid if documented.

### Measuring Deadband and Hysteresis in the Field

A **bump test** (also called a step or ramp test) quantifies deadband in an actuator or sensor.

1. Place the loop in manual and settle the process at a steady operating point.
2. Apply a small command step in one direction (for example +0.2 percent) and observe whether the measured response changes.
3. Increase the step size until a response is observed. The step needed to produce a response indicates the dead zone in that direction.
4. Reverse the direction and repeat. The total movement needed to reverse the response indicates backlash or deadband.
5. Record results with the direction of approach, step size, response, and process conditions.

For switching hysteresis in a sensor or switch, slowly ramp the input up and down, and record the values at which the output switches in each direction. The difference is the hysteresis.

**Example: Verification Record (Alarm With Hysteresis)**

Configured: high alarm at 80.0 percent, hysteresis 2.0 percent (clears at 78.0 percent).

| Test | Input sequence | Expected | Observed | Result |
| --- | --- | --- | --- | --- |
| Rising through threshold | Ramp 75 to 82 | Alarm ON at 80.0 | ON at 80.0 | Pass |
| Falling inside band | 80 down to 78.5 | Alarm stays ON | ON | Pass |
| Falling through clear point | 78.5 down to 77 | Alarm OFF at 78.0 | OFF at 78.0 | Pass |
| Noise at threshold | 80.0 with $\pm 0.3$ noise | No chatter | No chatter | Pass |
| Input fault | Wire break | Defined fault behavior | Fault raised, state per specification | Pass |
| Start-up above limit | Start with 85.0 | Alarm ON on first scan | ON | Pass |
| Start-up inside band | Start with 79.0 | Per specification (initial state) | OFF | Pass |

[Inference] The values are idealized for illustration. Acceptance criteria are defined by the project.

### Simulation and Automated Testing

In a simulator or on a test CPU, drive the input with a ramp up and down, a noisy signal around the threshold, and step changes, and record the output state with a trace tool.

| Test | Input | Expected output | Purpose |
| --- | --- | --- | --- |
| Up-ramp through $T_{on}$ | Slow ramp | Output ON at $T_{on}$ | ON threshold |
| Down-ramp through $T_{off}$ | Slow ramp | Output OFF at $T_{off}$ | OFF threshold |
| Hover inside band | Input oscillating between $T_{off}$ and $T_{on}$ | Output holds state | Memory behavior |
| Noise on threshold | $T_{on}$ with noise below $H/2$ | No toggling | Chatter suppression |
| Exact threshold values | $x = T_{on}$ and $x = T_{off}$ | ON and OFF respectively (inclusive comparison) | Boundary behavior |
| Zero hysteresis | $H = 0$ | Behaves as a single-threshold comparator | Degenerate case |
| Negative hysteresis | $H < 0$ | `cfgErr` TRUE | Configuration check |
| Invalid input | `valid = FALSE` | State held or fault action | Fault handling |
| Error deadband, inside band | $|e| \le d$ | 0 | Deadband function |
| Error deadband, outside band (offset form) | $e = d + 1$ | 1 | Continuity check |
| Reporting deadband | Small changes and a large change | Publishes only on large change and on heartbeat | Data reduction |
| Minimum run and off timers | Rapid level changes | Pump respects timers | Equipment protection |

Because simulator timing may differ from the real controller, repeat timing-dependent tests (timers, heartbeat) on the real controller. [Inference] The degree of difference depends on the simulator and host load.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Output still chatters near the threshold | Band narrower than the noise, or noise not filtered | Filter the signal and widen the band based on recorded noise |
| Alarm never clears | Clear threshold not reachable, or band too wide for normal operating range | Review thresholds against operating range |
| Alarm clears too slowly after return to normal | Hysteresis too wide | Reduce the band or add a rate-based clear condition |
| Function reversed (high behaves as low) | Swapped on and off thresholds | Verify parameter order and mode |
| Alarm delayed beyond requirement | Stacked filter lag, on-delay, and band | Total the delays and adjust each stage |
| Control output stair-steps | Output deadband too large | Reduce the output deadband or remove it |
| Process rests away from setpoint | Error deadband too wide, integral frozen in band | Reduce the band or review integral handling |
| Limit cycle in a loop with a valve | Valve stiction or backlash, integral action | Measure the dead zone, consider deadband and valve maintenance |
| Over-compensated dead zone causes oscillation | Inverse deadband offset too large | Reduce the compensation |
| Wrong state after restart | State not initialized or retained inappropriately | Define start-up evaluation and retentive behavior |
| Different alarm behavior on HMI and PLC | Hysteresis applied in both layers | Apply once and share the result |
| Historian data too sparse or too dense | Reporting deadband mis-sized | Adjust $\delta$ and heartbeat per variable |
| Hysteresis block does nothing | Block not called every scan, or output variable reinitialized each scan | Verify call frequency and that the state variable is in the instance memory |
| Pump short-cycles despite hysteresis | Band too narrow for inflow and pump capacity | Widen the band, add minimum run and off timers |
| Banded value jumps across the band between samples | Sampling interval long compared to signal change | Increase execution rate or accept the resolution limit |

### Best Practices Checklist

1. Fix wiring, shielding, and grounding problems first, then filter, then apply hysteresis or deadband.
2. Size every band from recorded noise data, resolution, and process dynamics, and express it in engineering units or percent of span.
3. Use hysteresis for binary decisions (alarms, interlocks, start/stop), and deadband for analog control and reporting.
4. Apply each band exactly once in the signal path, and document where it is applied.
5. Use separate ON and OFF thresholds with the OFF threshold on the process-normal side of the ON threshold, and document the convention.
6. Validate configuration (negative band, equal thresholds) and raise a configuration fault.
7. Define start-up, invalid-input, and recovery behavior explicitly, and make safety-related behavior conservative.
8. Add minimum run and minimum off times for motors and compressors, in addition to hysteresis.
9. Prefer the continuous (offset) form for control error deadband unless there is a reason for the zeroing form.
10. Measure actuator and sensor deadband by bump test, and avoid over-compensation.
11. Include deadband, on-delay, and filter lag in the total response time for alarms and safety-related functions.
12. Combine reporting deadband with a heartbeat so stale data can be detected.
13. Verify with up and down ramps, noise at the threshold, and fault tests, then record results and re-verify after changes to ranges, filters, or parameters.

### Conclusion

Deadband and hysteresis give PLC logic a region of deliberate indifference so that noise, small fluctuations, and mechanical imperfections do not trigger repeated actions. Hysteresis provides state-dependent switching with separate ON and OFF thresholds, which eliminates chatter on alarms and two-point controls. Deadband applied to control errors, commands, and reported values reduces actuator wear and data volume. Every band trades responsiveness and resolution for stability, so its size must be derived from the filtered noise level, the measurement resolution, the process dynamics, and equipment protection needs. Reliable implementations apply each band once, define start-up and fault behavior explicitly, combine bands with filtering and timers in a documented order, and verify the result with ramp, noise, and fault tests.

### Related Topics

**Related Topics**

- Moving average and low pass filtering
- Analog alarm design (limits, priorities, on-delay, and off-delay)
- Alarm management standards (ISA-18.2, EEMUA 191)
- Two-position (on-off) control and limit cycles
- PID control, anti-windup, and integral handling
- Valve stiction, backlash, and positioner dead zone
- Heating and cooling split-range control
- Motor protection and start-count limiting
- Exception reporting and historian compression
- Rate-of-change limiting and plausibility checks
- Safety instrumented function reset and re-start logic
- Analog input module configuration and diagnostics
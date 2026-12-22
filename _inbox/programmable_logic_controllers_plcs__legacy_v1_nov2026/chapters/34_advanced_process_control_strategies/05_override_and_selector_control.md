## Override and Selector Control

Override control (also called constraint control or auctioneering) is a strategy in which two or more controllers share a single final control element, and a **selector** decides which controller's output actually reaches that element. It lets a PLC keep a process inside safe or equipment-protecting limits while still pursuing the primary control objective, without tripping the process or switching modes manually.

Refresher on PID: a PID controller computes an output from the error $e = SP - PV$ using proportional, integral, and derivative action. Integral action accumulates error over time, so a controller that is not in command can **wind up** unless it is given a way to track the output that is actually applied.

**Key Points**

- A **low selector** (LS) passes the smaller of its inputs; a **high selector** (HS) passes the larger; a **median selector** passes the middle value.
- The controller whose output is not selected must be prevented from winding up, using **external reset feedback** (also called external feedback or output tracking) or back-calculation.
- Selectors can be placed on **controller outputs** (override control) or on **measurements** (input selection, for redundancy or hottest-point control).
- The selector direction must be chosen from the **fail-safe action** of the final control element and the **direction** of the constraint.
- Override control gives smooth, automatic transitions between objectives, but only one controller is in command at a time, so it is not a substitute for multivariable control when several variables must be controlled simultaneously.

### Concepts and Terminology

| Term | Definition |
| --- | --- |
| Primary (normal) controller | Controller that holds the main process objective during normal operation |
| Override (constraint) controller | Controller that takes over when a limit is approached |
| Selector | Function that chooses one signal from several (low, high, or median) |
| Auctioneering | Selecting the highest or lowest of several measurements or outputs |
| Override setpoint | Limit value that the constraint controller tries to hold, set with a margin from the true trip point |
| Reset feedback | Signal fed back to a controller's integral section so it follows the value actually applied |
| Windup | Integral accumulation in a controller whose output is not in use or is saturated |
| Fail-safe position | Position the final control element moves to on loss of signal or power |

### Architecture

(svg_diagram) The block diagram shows a basic low-selector override: a primary controller and a constraint controller feed a low selector, which drives one valve. Each controller receives the selected signal as external reset feedback.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" role="img" aria-label="Override control with low selector (svg_diagram)">
<title>Override Control with Low Selector (svg_diagram)</title>
<text x="390" y="18" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Override Control with Low Selector (svg_diagram)</text>
<text x="14" y="82" font-size="12" font-family="sans-serif" fill="currentColor">SP1</text>
<line x1="44" y1="78" x2="120" y2="78" stroke="currentColor" stroke-width="2" marker-end="url(#ovArrow)" />
<rect x="122" y="50" width="130" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="187" y="76" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Primary PID</text>
<text x="187" y="94" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(normal objective)</text>
<text x="14" y="212" font-size="12" font-family="sans-serif" fill="currentColor">SP2</text>
<line x1="44" y1="208" x2="120" y2="208" stroke="currentColor" stroke-width="2" marker-end="url(#ovArrow)" />
<rect x="122" y="180" width="130" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="187" y="206" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Override PID</text>
<text x="187" y="224" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(constraint limit)</text>
<line x1="252" y1="80" x2="338" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#ovArrow)" />
<text x="300" y="92" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">OP1</text>
<line x1="252" y1="210" x2="338" y2="160" stroke="currentColor" stroke-width="2" marker-end="url(#ovArrow)" />
<text x="300" y="206" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">OP2</text>
<rect x="340" y="115" width="100" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="390" y="141" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Low</text>
<text x="390" y="158" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Selector</text>
<line x1="440" y1="145" x2="520" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#ovArrow)" />
<text x="480" y="137" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">OP</text>
<rect x="522" y="115" width="110" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="577" y="141" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Final control</text>
<text x="577" y="158" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">element</text>
<line x1="632" y1="145" x2="700" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#ovArrow)" />
<text x="740" y="149" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Process</text>
<polyline points="700,145 700,30 187,30 187,48" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 4" marker-end="url(#ovArrow)" />
<text x="440" y="44" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">PV1 (normal variable)</text>
<polyline points="700,145 700,300 187,300 187,242" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 4" marker-end="url(#ovArrow)" />
<text x="440" y="294" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">PV2 (constraint variable)</text>
<polyline points="480,145 480,266 100,266 100,160 160,160 160,178" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="2 3" />
<text x="290" y="262" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">external reset feedback (OP to both controllers)</text>
</svg>

### Operating Principle

Under normal conditions the constraint variable stays away from its limit, the override controller sees a large error that pushes its output toward a value the selector rejects, and the primary controller is in command. When the constraint variable nears its limit, the override controller output moves into the selected range and the selector transfers control **smoothly**, because both controllers have been tracking the same applied output.

```mermaid
flowchart TD
    A["Primary PV and Constraint PV measured"] --> B["Primary PID computes OP1"]
    A --> C["Override PID computes OP2"]
    B --> D{"Selector: low, high, or median"}
    C --> D
    D --> E["Selected output OP"]
    E --> F["Final control element"]
    E --> G["External reset feedback to Primary PID"]
    E --> H["External reset feedback to Override PID"]
    F --> I["Process responds"]
    I --> A
```

### Selecting the Selector Type

The choice follows from how the constraint relates to the manipulated variable.

| Situation | Selector | Reasoning |
| --- | --- | --- |
| Limit is exceeded when the valve opens too far (for example a maximum flow, pressure, or temperature limit) | Low selector | The smaller output (less opening) must win when the limit is approached |
| Limit is exceeded when the valve closes too far (for example a minimum flow or minimum level) | High selector | The larger output (more opening) must win |
| Valve is air-to-close but the controller output is direct in terms of valve opening | Depends on signal convention | Choose by comparing **valve opening demand**, not raw signal value, and verify the fail position |
| Three redundant transmitters measure one variable | Median selector (middle-of-three) | Rejects a single failed high or failed low transmitter |
| Several measurements of the same variable at different points (for example reactor bed temperatures) | High selector on measurements (hottest point) | Controls the worst-case point |

**Procedure for choosing the selector**

1. Define what the final control element does to each variable (open increases or decreases it).
2. Write down, for the constraint, which direction of valve movement worsens it.
3. Select the selector so that the controller that wants to **move away from the worsening direction** wins.
4. Verify against the signal convention of the actuator (direct or reverse acting, fail-open or fail-closed).
5. Confirm by simulation or by forcing inputs before connecting to the real valve.

### Types of Selector Control

| Type | Selector location | Purpose |
| --- | --- | --- |
| Override (constraint) control | On controller outputs | Protect equipment or limit variables while running the main loop |
| Input (measurement) selection | On transmitter signals | Redundancy, hottest-point, lowest-level, or best-of-N control |
| Auctioneering | On several outputs or measurements | Pick the highest or lowest of many |
| Valve position control (VPC) with selector | On outputs of loops sharing multiple actuators | Optimize resource use |
| Split range with override | Selector plus split-range logic | Heating and cooling on one loop with a protective limit |

### Reset Feedback and Anti-Windup

The key implementation detail is that **every controller feeding a selector must know what value was actually sent to the actuator**. Without this, the controller not in command integrates its error and, when selection changes, produces a large output jump or delayed takeover.

Back-calculation anti-windup (a standard formulation) adds a term that drives the integrator toward the applied output $u_{applied}$:

$$\dot I = \frac{K_c}{T_i}\,e + \frac{1}{T_t}\left(u_{applied} - u_{controller}\right)$$

where $T_t$ is the tracking time constant, usually chosen on the order of $T_i$ (a common starting value is $T_t \approx T_i$, adjusted by testing).

For a discrete implementation at sample time $T_s$:

$$I_k = I_{k-1} + \frac{K_c}{T_i}\,e_k\,T_s + \frac{T_s}{T_t}\left(u_{applied,k} - u_{unsat,k}\right)$$

| Method | Description | Remarks |
| --- | --- | --- |
| External reset feedback | Controller's reset section tracks the selected output through a first-order lag in the feedback path | Preferred for selectors; preserves smooth switching |
| Back-calculation | Integrator corrected by the difference between applied and requested output | Works well with saturation and selection |
| Output tracking (force) | Non-selected controller output is forced equal to the selected output | Simple but removes the controller's own ability to "lead" the takeover |
| Conditional integration | Integration stops when the output is not selected | Simple, but takeover may be slow because the integral state is stale |
| Bias or offset tracking | Non-selected output is held a small amount **beyond** the selected value | Gives a faster, more decisive takeover |

[Inference] A small margin between the non-selected controller's tracked output and the applied output can speed up transfer, but the right margin depends on the process dynamics and should be determined by testing.

### Design Considerations

**Override setpoint margin**

The override setpoint should lie **inside** the true safety or trip limit, with a margin large enough to cover the override loop's overshoot and measurement noise. If the true trip limit is $L_{trip}$ and the loop's expected overshoot is $\Delta_{os}$:

$$SP_{override} \le L_{trip} - \Delta_{os} - \Delta_{noise}$$

**Override loop tuning**

The override controller is usually tuned faster than the primary controller, because it must act decisively near a limit. It is normally tuned with the same rule as other loops (for example lambda or SIMC) but with a smaller closed-loop time constant. The tuning of the primary controller is not changed by the presence of the selector.

**Scan order and execution rate**

All controllers and the selector should execute in the **same fixed-period task**, with the selector evaluated **after** the controllers in the same scan, so that the reset-feedback value is current rather than one scan old.

**Measurement integrity**

Because the selector acts on the controller outputs, a failed constraint transmitter can push the system into override permanently or defeat the protection entirely. Use validity checks, redundant transmitters with median selection, and defined fallbacks.

**Operator interface**

The faceplate should show:

- Which controller is currently selected (active indication)
- Both setpoints and process variables
- Both controller outputs and the selected output
- Mode for each controller (AUTO, MAN, CAS)
- An alarm or log entry on every override transfer

### Worked Example 1: Boiler Steam Pressure with Fuel Valve and Air Constraint

A boiler fuel valve is controlled by a steam pressure controller. A safety constraint requires that fuel never exceeds what the available combustion air can support (a "lead-lag" or cross-limit idea). A low selector on fuel demand implements this:

- **Primary controller:** steam pressure controller (PC) produces fuel demand $OP_1$.
- **Constraint:** maximum fuel allowed by air flow, $OP_2 = f(\text{air flow})$ (a calculated limit, not necessarily a PID).
- **Selector:** low selector, so fuel never exceeds the air-limited value.

```mermaid
flowchart LR
    PC["Steam pressure PID"] -->|"OP1 fuel demand"| LS{"Low selector"}
    AIR["Air flow x ratio limit"] -->|"OP2 air-limited fuel"| LS
    LS --> FV["Fuel valve or firing rate"]
    LS -. "tracking" .-> PC
```

A real boiler combustion system involves additional cross-limits (air must also not fall below fuel on load increases), flame safeguards, and burner-management-system interlocks. Override logic in the PLC is a process-optimization measure and does not replace a certified burner-management or safety instrumented system.

### Worked Example 2: Compressor Discharge Pressure with Motor Current Limit

A compressor speed or inlet-vane controller maintains discharge pressure, with an override that limits motor current.

| Item | Value (illustrative) |
| --- | --- |
| Primary PV | Discharge pressure, SP = 6.0 bar |
| Constraint PV | Motor current, override SP = 85 A (rated 95 A) |
| Final element | Speed reference |
| Selector | Low selector (higher speed raises both pressure and current) |

Behavior:

1. At low demand, current stays far below 85 A, the pressure controller computes the lower speed reference, and the low selector passes the pressure controller's output.
2. As demand rises, the pressure controller increases its speed reference.
3. If current reaches 85 A, the current controller's output falls below the pressure controller's output, and the low selector hands control to the current controller.
4. The pressure then falls below SP while current is held at 85 A, which is the desired protective behavior.
5. When demand drops, current falls below 85 A, the current controller's output rises, and control returns to the pressure controller.

### Structured Text Reference Implementation

Syntax differences exist between vendors and firmware versions, so treat this as a vendor-neutral reference.

**Example: PID block with external reset feedback and tracking**

```iecst
FUNCTION_BLOCK FB_PID_Track
VAR_INPUT
    SP       : REAL;
    PV       : REAL;
    Kc       : REAL;                 // controller gain
    Ti       : REAL;                 // integral time (s), <= 0 disables integral
    Tt       : REAL;                 // tracking time constant (s), > 0
    Ts       : REAL;                 // scan period (s), > 0
    Reverse  : BOOL := TRUE;         // TRUE = reverse acting (PV up -> OP down)
    OutMin   : REAL := 0.0;
    OutMax   : REAL := 100.0;
    Applied  : REAL;                 // value actually sent to the actuator (selector output)
    bAuto    : BOOL;
    ManOut   : REAL;
END_VAR
VAR_OUTPUT
    Out      : REAL;                 // controller's own output demand
END_VAR
VAR
    e        : REAL;
    P        : REAL;
    I        : REAL;
    uUnsat   : REAL;
END_VAR

// Error sign according to action
IF Reverse THEN
    e := SP - PV;
ELSE
    e := PV - SP;
END_IF

P := Kc * e;

IF bAuto THEN
    uUnsat := P + I;
    Out    := LIMIT(OutMin, uUnsat, OutMax);

    // Integrator: normal action plus back-calculation toward the applied output
    IF Ti > 0.0 THEN
        I := I + (Kc / Ti) * e * Ts;
    END_IF
    IF Tt > 0.0 THEN
        I := I + (Ts / Tt) * (Applied - uUnsat);
    END_IF
ELSE
    // Manual: follow the manual output and preload the integrator for bumpless transfer
    Out := LIMIT(OutMin, ManOut, OutMax);
    I   := Out - P;
END_IF
END_FUNCTION_BLOCK
```

**Example: selector function block with active indication and hysteresis**

```iecst
FUNCTION_BLOCK FB_Selector
VAR_INPUT
    In1      : REAL;                 // primary controller output
    In2      : REAL;                 // override controller output
    SelLow   : BOOL := TRUE;         // TRUE = low selector, FALSE = high selector
    Hyst     : REAL := 0.5;          // % margin to prevent rapid toggling of the indicator
END_VAR
VAR_OUTPUT
    Out      : REAL;
    Active   : INT;                  // 1 = primary selected, 2 = override selected
END_VAR
VAR
    prev     : INT := 1;
END_VAR

IF SelLow THEN
    IF (prev = 1) AND (In2 < In1 - Hyst) THEN
        prev := 2;
    ELSIF (prev = 2) AND (In1 < In2 - Hyst) THEN
        prev := 1;
    END_IF
ELSE
    IF (prev = 1) AND (In2 > In1 + Hyst) THEN
        prev := 2;
    ELSIF (prev = 2) AND (In1 > In2 + Hyst) THEN
        prev := 1;
    END_IF
END_IF

Active := prev;
IF prev = 1 THEN
    Out := In1;
ELSE
    Out := In2;
END_IF
END_FUNCTION_BLOCK
```

The hysteresis in this block affects only the **indication and the selection latch**, so a tiny difference between the two outputs does not cause rapid toggling of an alarm or of any logic that depends on the selection. Because the latch changes the actual output when it toggles, keep the hysteresis small so that the output never differs materially from a true low or high selection. For a pure mathematical selector, use `MIN(In1, In2)` or `MAX(In1, In2)`.

**Example: main program for the compressor override**

```iecst
PROGRAM PRG_CompressorOverride
VAR
    fbPressPID : FB_PID_Track;
    fbCurrPID  : FB_PID_Track;
    fbSel      : FB_Selector;

    PressPV    : REAL;   // bar
    PressSP    : REAL := 6.0;
    CurrPV     : REAL;   // A
    CurrSP     : REAL := 85.0;
    bAuto      : BOOL;
    ManSpeed   : REAL;
    SpeedRef   : REAL;   // % to the drive
    AppliedOut : REAL;   // selector output from the previous scan
END_VAR

// Fixed 100 ms cyclic task. Reset feedback uses the previous-scan selector output
// to avoid an algebraic loop within a scan.
fbPressPID(SP := PressSP, PV := PressPV, Kc := 4.0, Ti := 30.0, Tt := 30.0,
           Ts := 0.1, Reverse := FALSE, Applied := AppliedOut,
           bAuto := bAuto, ManOut := ManSpeed);

fbCurrPID(SP := CurrSP, PV := CurrPV, Kc := 1.5, Ti := 8.0, Tt := 8.0,
          Ts := 0.1, Reverse := FALSE, Applied := AppliedOut,
          bAuto := bAuto, ManOut := ManSpeed);

fbSel(In1 := fbPressPID.Out, In2 := fbCurrPID.Out, SelLow := TRUE, Hyst := 0.2);

AppliedOut := fbSel.Out;
SpeedRef   := AppliedOut;
END_PROGRAM
```

In this example both controllers are direct acting in terms of speed demand: a pressure below setpoint with `Reverse := FALSE` gives $e = PV - SP < 0$... so the sign convention matters. Here is the intended interpretation: `Reverse := FALSE` computes $e = PV - SP$, which is the **direct-acting** form used for the **current** constraint (current above limit must reduce output, so the controller output must fall as $PV$ rises, which requires $e = SP - PV$). Confirm the action for each loop before commissioning. In this example, set `Reverse := TRUE` for both the pressure loop (pressure below SP must raise speed, so $e = SP - PV$) and the current loop (current above SP must reduce speed, so $e = SP - PV$ gives a negative error and reduces output). Using `Reverse := FALSE` for either loop would invert the loop and cause positive feedback.

**Corrected call block**

```iecst
fbPressPID(SP := PressSP, PV := PressPV, Kc := 4.0, Ti := 30.0, Tt := 30.0,
           Ts := 0.1, Reverse := TRUE, Applied := AppliedOut,
           bAuto := bAuto, ManOut := ManSpeed);

fbCurrPID(SP := CurrSP, PV := CurrPV, Kc := 1.5, Ti := 8.0, Tt := 8.0,
          Ts := 0.1, Reverse := TRUE, Applied := AppliedOut,
          bAuto := bAuto, ManOut := ManSpeed);
```

**Output**

Illustrative behavior of the compressor example as demand rises (values for explanation only):

| Time step | Pressure (bar) | Current (A) | OP1 (%) | OP2 (%) | Selected | Speed ref (%) |
| --- | --- | --- | --- | --- | --- | --- |
| Normal load | 6.0 | 70 | 62 | 100 | Primary | 62 |
| Demand rising | 5.9 | 82 | 70 | 94 | Primary | 70 |
| Current at limit | 5.7 | 85 | 78 | 76 | Override | 76 |
| Held at limit | 5.5 | 85 | 85 | 76 | Override | 76 |
| Demand falls | 5.9 | 78 | 71 | 88 | Primary | 71 |

### Input (Measurement) Selection

Selectors on measurements are a different but related use.

**Median selector (middle-of-three)**

$$PV_{sel} = \text{median}(PV_a, PV_b, PV_c)$$

This rejects one failed transmitter, whether it fails high or low. A deviation alarm between each transmitter and the median identifies the faulty device.

```iecst
FUNCTION FC_Median3 : REAL
VAR_INPUT
    a : REAL;
    b : REAL;
    c : REAL;
END_VAR
FC_Median3 := MAX(MIN(a, b), MIN(MAX(a, b), c));
END_FUNCTION
```

**Hottest-point (high selector on measurements)**

For a reactor with several bed thermocouples, a high selector sends the highest temperature to the temperature controller so that the hottest point is the one controlled.

**Fault handling checklist for input selection**

1. Check each signal for out-of-range, bad quality, and rate-of-change violations before selection.
2. Exclude failed signals from the selector (reduce a median-of-three to an average of two, or to a single input, with an alarm).
3. Alarm on deviation between the selected value and each individual input.
4. Define a fail-safe output action if too few valid inputs remain.

### Override Control vs. Related Strategies

| Strategy | Mechanism | Strength | Limitation |
| --- | --- | --- | --- |
| Override (selector) control | Selector on outputs, one controller in command | Simple, robust, easy to audit | Only one constraint active per final element at a time |
| Cascade control | Master sets slave setpoint | Improves disturbance rejection | Does not by itself handle constraints |
| Split-range control | One controller drives several actuators in ranges | Coordinates multiple actuators | One controlled variable |
| Ratio control | Maintains proportion between flows | Direct, intuitive | Does not handle limits |
| Valve position control | Slow controller keeps a fast actuator near mid-range | Optimizes resource use | Needs a clear time-scale separation |
| Model predictive control | Optimization with explicit constraints | Handles many variables and constraints | Higher cost, modeling effort, and computing demand |
| Safety instrumented functions | Independent logic solver trips process | Provides certified protection | Not intended for normal continuous control |

### Commissioning and Validation Checklist

1. **Verify signal conventions:** controller action (direct or reverse), valve action, and fail position, before any connection to the field.
2. **Check selector direction:** force each controller output higher and lower and confirm the selected value matches the intended LS or HS behavior.
3. **Verify reset feedback:** confirm that the non-selected controller output tracks the applied output (view the integral state or the output on a trend).
4. **Test the transfer:** with the constraint variable simulated or temporarily approached, confirm smooth takeover and return.
5. **Test the override setpoint margin:** confirm that overshoot stays inside the true trip limit.
6. **Test mode changes:** switch each controller between MAN and AUTO during both selected and non-selected states.
7. **Test transmitter failure:** force a bad-quality or out-of-range constraint signal and confirm the fallback behavior and the alarm.
8. **Test saturation:** drive the selected output to the limits and confirm no windup in either controller.
9. **Check scan timing:** confirm all blocks run in the same fixed-period task and in the right order.
10. **Document:** record selector direction, setpoint margins, tuning, and fallback behavior in the control narrative.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Wrong selector type (LS instead of HS) | Constraint is never respected, or the process is driven open | Re-derive from valve action and constraint direction; test by forcing |
| No reset feedback on the non-selected controller | Windup, large output jump at handover | Use external reset feedback or back-calculation |
| Reset feedback uses a stale value | Slow or oscillatory transfer | Run the selector and controllers in the same task, in order |
| Override setpoint equal to the trip point | Trips occur on overshoot | Add a margin based on loop overshoot and noise |
| Override loop tuned too slowly | Limit is exceeded before takeover | Tune the override loop faster; verify with step disturbances |
| Single constraint transmitter | Failure defeats protection or causes a permanent override | Use validity checks, redundancy, median selection |
| Operator unaware of active controller | Confusion about why the setpoint is not reached | Show active-controller indication and log transfers |
| Using override control as a safety function | Insufficient integrity in a hazardous event | Use an independent safety instrumented system for trips |
| Mixed signal ranges at the selector (for example 0 to 100 vs. engineering units) | Incorrect selection | Normalize all selector inputs to the same scale |
| Hysteresis too large | Output deviates from true min or max | Keep hysteresis small and limit it to the indication |

**Conclusion**

Override and selector control lets one final control element serve several objectives by letting the most restrictive (or most demanding) controller win at any moment. The method depends on four things: the correct selector direction derived from the valve action and the constraint, external reset feedback or back-calculation so that idle controllers do not wind up, a safe margin between the override setpoint and the true limit, and robust handling of measurement failures. Implemented in a fixed-rate PLC task with clear operator indication, it provides smooth, automatic constraint handling that is easy to commission and maintain, while safety-critical trips stay with independent safety systems.

**Related Topics**

- Anti-windup techniques: back-calculation, conditional integration, and tracking
- Bumpless transfer and output tracking
- Split-range control
- Cascade control
- Ratio control and cross-limited combustion control
- Valve position control
- Feedforward control
- Gain scheduling
- Redundant transmitter voting and median selection
- Constraint control and multivariable decoupling
- Model predictive control basics
- Safety instrumented systems and the separation of control and safety
- Alarm management for override events
- Control narrative and functional specification documentation
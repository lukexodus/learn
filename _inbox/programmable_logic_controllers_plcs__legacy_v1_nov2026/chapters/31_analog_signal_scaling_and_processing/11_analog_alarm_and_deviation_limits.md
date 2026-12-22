## Analog Alarm and Deviation Limits

### Overview

An **analog alarm** compares a continuous process value (temperature, pressure, level, flow, and so on) against configured limits and raises an indication when the value crosses them. A **deviation alarm** compares a value against a reference, such as a setpoint, another measurement, or a calculated expectation, and raises an indication when the difference exceeds a configured amount. Together they form the core of operator notification, process protection, and early fault detection in PLC-based control.

Alarm limits serve several distinct purposes:

| Purpose | Example | Typical Response |
| --- | --- | --- |
| Early warning | Tank level approaching high | Operator action, no automatic trip |
| Process protection | Reactor temperature very high | Automatic control action or trip request |
| Control-quality monitoring | PV deviates from setpoint | Check loop tuning, valve, or load disturbance |
| Instrument health | Redundant transmitters disagree | Maintenance call, quality downgrade |
| Operational window supervision | Flow outside recipe tolerance | Batch hold or reject |
| Rate monitoring | Pressure rising too fast | Pre-emptive action before an absolute limit is reached |

Analog alarms in a basic process control system are **not** a substitute for a safety instrumented function. Safety-rated trips require certified hardware and logic, designed to standards such as IEC 61511.

### Alarm Limit Levels

Most systems define up to four absolute limits on a measurement, two on the high side and two on the low side.

| Limit | Common Abbreviation | Typical Meaning |
| --- | --- | --- |
| High-High | HH | Critical high; often tied to a trip request or interlock |
| High | H | High warning; operator attention required |
| Low | L | Low warning |
| Low-Low | LL | Critical low; often tied to a trip request or interlock |

The limits must be ordered correctly:

$$LL < L < H < HH$$

**Example:** A reactor temperature transmitter spans 0–300 °C. The normal operating range is 150–200 °C. A reasonable alarm configuration is:

| Limit | Value (°C) | Notes |
| --- | --- | --- |
| LL | 120 | Process too cold; reaction stalls |
| L | 140 | Early warning |
| H | 210 | Early warning |
| HH | 230 | Approaching the design limit |

The ordering and spacing of alarm limits should come from process knowledge, equipment design limits, and the alarm philosophy of the site. Limits belong outside the normal operating window but inside the equipment's physical limits, with enough margin between each level for the operator or automatic system to respond.

(svg_diagram) The figure below shows a process value trending through the four alarm bands.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" role="img" font-family="sans-serif">
<title>Analog Alarm Limit Bands (svg_diagram)</title>
<text x="350" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Analog Alarm Limit Bands (svg_diagram)</text>
<rect x="80" y="50" width="540" height="40" fill="#d9534f" fill-opacity="0.35" />
<rect x="80" y="90" width="540" height="50" fill="#f0ad4e" fill-opacity="0.35" />
<rect x="80" y="140" width="540" height="110" fill="#5cb85c" fill-opacity="0.25" />
<rect x="80" y="250" width="540" height="50" fill="#f0ad4e" fill-opacity="0.35" />
<rect x="80" y="300" width="540" height="40" fill="#d9534f" fill-opacity="0.35" />
<line x1="80" y1="90" x2="620" y2="90" stroke="currentColor" stroke-dasharray="6 4" />
<line x1="80" y1="140" x2="620" y2="140" stroke="currentColor" stroke-dasharray="6 4" />
<line x1="80" y1="250" x2="620" y2="250" stroke="currentColor" stroke-dasharray="6 4" />
<line x1="80" y1="300" x2="620" y2="300" stroke="currentColor" stroke-dasharray="6 4" />
<text x="74" y="94" text-anchor="end" font-size="12" fill="currentColor">HH</text>
<text x="74" y="144" text-anchor="end" font-size="12" fill="currentColor">H</text>
<text x="74" y="254" text-anchor="end" font-size="12" fill="currentColor">L</text>
<text x="74" y="304" text-anchor="end" font-size="12" fill="currentColor">LL</text>
<text x="600" y="74" text-anchor="end" font-size="12" fill="currentColor">Critical high zone</text>
<text x="600" y="120" text-anchor="end" font-size="12" fill="currentColor">High warning zone</text>
<text x="600" y="200" text-anchor="end" font-size="12" fill="currentColor">Normal operating zone</text>
<text x="600" y="280" text-anchor="end" font-size="12" fill="currentColor">Low warning zone</text>
<text x="600" y="324" text-anchor="end" font-size="12" fill="currentColor">Critical low zone</text>
<polyline points="100,200 180,190 260,170 340,125 420,105 500,150 580,210" fill="none" stroke="#2a6fb5" stroke-width="3" />
<circle cx="340" cy="125" r="5" fill="#2a6fb5" />
<circle cx="420" cy="105" r="5" fill="#2a6fb5" />
<text x="350" y="365" text-anchor="middle" font-size="12" fill="currentColor">Time (process value rises through H, stays below HH, then recovers)</text>
</svg>

### Deadband and Hysteresis

An alarm with a single threshold is prone to **chatter** when a noisy value hovers around the limit. The standard remedy is a **deadband** (also called hysteresis): the alarm sets at the limit but clears only after the value has moved back by a margin.

For a high alarm with limit $L_H$ and deadband $d$:

$$\text{Set: } x \ge L_H \qquad \text{Clear: } x < L_H - d$$

For a low alarm with limit $L_L$:

$$\text{Set: } x \le L_L \qquad \text{Clear: } x > L_L + d$$

The deadband is normally expressed either in engineering units or as a percentage of span:

$$d = \frac{p}{100} \cdot (x_{max} - x_{min})$$

**Example:** A 0–300 °C transmitter has a high limit of 210 °C and a deadband of 1% of span.

$$d = 0.01 \cdot 300 = 3\ \text{°C}$$

The alarm sets at 210 °C and clears at 207 °C.

Considerations when choosing a deadband:

- It should exceed the typical peak-to-peak noise on the signal after filtering. A deadband smaller than the noise does not stop chatter.
- Too large a deadband delays the alarm clearing and can hide a real, persisting condition.
- A common starting range is on the order of 0.5% to 2% of span, tuned to the process and instrument [Inference: typical practice varies by industry and site standard].
- Deadband and on-delay are complementary and are often used together.

### Time Delays

An **on-delay** requires the limit violation to persist for a time $t_{on}$ before the alarm is raised. An **off-delay** requires the value to remain back within limits for $t_{off}$ before the alarm clears.

| Delay | Effect | Typical Use |
| --- | --- | --- |
| On-delay | Filters momentary spikes | Noisy signals, short transients (pump starts) |
| Off-delay | Prevents rapid re-alarming | Oscillating processes |

Trade-off: a longer on-delay reduces nuisance alarms but delays the notification of a real excursion. The on-delay must be much shorter than the time the process needs to reach a hazardous state. For alarms associated with protective action, the allowable delay should be justified against the process safety time.

Delays can be configured per limit level. A common approach is a short or zero delay on HH/LL (fast response) and a longer delay on H/L (more nuisance rejection).

### Alarm Evaluation Sequence

```mermaid
flowchart TD
    A["Scaled analog value"] --> B{"Signal quality good?"}
    B -->|"No"| C["Raise instrument-fault alarm; suppress or hold process alarms"]
    B -->|"Yes"| D{"Alarm enabled and not suppressed or shelved?"}
    D -->|"No"| E["Evaluate silently; no annunciation"]
    D -->|"Yes"| F["Compare to HH, H, L, LL with deadband"]
    F --> G["Apply on-delay and off-delay timers"]
    G --> H{"Limit condition active?"}
    H -->|"Yes"| I["Set alarm bit and timestamp"]
    H -->|"No"| J["Clear alarm bit when return-to-normal conditions are met"]
    I --> K["Annunciate: HMI, horn, event log"]
    K --> L{"Operator acknowledged?"}
    L -->|"Yes"| M["Acknowledged state; silence horn"]
    L -->|"No"| K
```

### Alarm States and Acknowledgement

A well-defined alarm lifecycle avoids ambiguity about what the operator has seen. Common states:

| State | Condition | Annunciation |
| --- | --- | --- |
| Normal | Value within limits, no unacknowledged alarm | None |
| Active, unacknowledged | Limit violated, operator not yet aware | Flashing, audible |
| Active, acknowledged | Limit violated, operator acknowledged | Steady, silent |
| Returned to normal, unacknowledged | Value back in range, not yet acknowledged | Distinct indication so the event is not missed |
| Returned to normal, acknowledged | Cleared and acknowledged | None |

The ISA-18.2 and IEC 62682 standards describe alarm management lifecycle and state models in detail, including shelving, suppression by design, out-of-service, and latching. Consult them for the complete definitions.

**Latching** holds the alarm until reset even if the condition has cleared. Latching is commonly used for trips and first-out indication, where the operator must investigate the cause.

### Deviation Alarms

A deviation alarm monitors the difference between two quantities rather than the absolute value of one.

#### Setpoint Deviation

The deviation of a controlled process variable $PV$ from its setpoint $SP$:

$$e = PV - SP$$

Alarm conditions:

$$e > +D_H \Rightarrow \text{positive (high) deviation alarm}$$



$$e < -D_L \Rightarrow \text{negative (low) deviation alarm}$$

The deviation limits can be symmetric ($D_H = D_L$) or asymmetric. A deviation alarm follows the setpoint, so it remains meaningful when the operator changes the setpoint, which an absolute limit cannot do.

**Example:** A temperature loop has an SP of 80 °C and a deviation limit of ±5 °C. When the SP is 80 °C, the alarm triggers at 85 °C or 75 °C. When the operator changes the SP to 120 °C, the alarm window moves to 115–125 °C.

Setpoint-deviation alarms give useful information about loop health:

| Observation | Possible Cause |
| --- | --- |
| Persistent deviation with the output saturated | Insufficient actuator capacity, heater or valve limit reached |
| Persistent deviation with output not saturated | Tuning issue, integral action disabled, sensor offset |
| Deviation after a setpoint change | Normal transient; use an on-delay or suppress during the transition |
| Oscillating deviation | Limit cycle from valve stiction or aggressive tuning |

**Setpoint-change inhibit:** After a setpoint step, the PV needs time to move, so a deviation alarm should be inhibited or its on-delay lengthened for a configured settling period. Without this the alarm triggers on every legitimate setpoint change.

#### Redundant-Sensor Deviation

For two transmitters $A$ and $B$ measuring the same variable:

$$|x_A - x_B| > D_{max} \Rightarrow \text{channel deviation alarm}$$

This detects drift or failure of one transmitter even when both values are within their absolute limits. With three transmitters, the channel that differs from the median by more than $D_{max}$ can be identified.

The deviation limit should exceed the combined measurement uncertainty of the two instruments; otherwise normal accuracy tolerances cause false alarms. A common estimate combines independent accuracies by root-sum-square:

$$D_{max} > k\sqrt{u_A^2 + u_B^2}$$

where $u_A$ and $u_B$ are the individual uncertainties and $k$ is a coverage factor chosen by the engineer (for example, 2).

**Example:** Two transmitters each specified at ±0.5% of a 0–100 bar span ($u = 0.5$ bar). With $k = 2$:

$$D_{max} > 2\sqrt{0.5^2 + 0.5^2} \approx 1.41\ \text{bar}$$

A deviation limit of about 2 bar, with a short on-delay, would be a practical starting value.

#### Model-Based or Expected-Value Deviation

A measurement can also be compared to a calculated expectation, such as comparing a measured flow against the flow predicted from valve position and differential pressure, or a tank-level change against the integrated inflow and outflow. A persistent difference indicates an instrument fault, a leak, or a process change.

### Rate-of-Change Alarms

A rate-of-change (ROC) alarm triggers on how fast a value moves:

$$R_k = \frac{x_k - x_{k-1}}{\Delta t}$$

Alarm when $R_k > R_H$ (rising too quickly) or $R_k < -R_L$ (falling too quickly).

Applications include:

- Early warning of a runaway reaction, where the temperature slope is detected before the absolute limit.
- Detecting a rapid pressure drop from a leak or a ruptured line.
- Detecting a failing sensor or a wire fault, since physical processes cannot change arbitrarily fast.

Raw sample-to-sample differences amplify noise, particularly with a short $\Delta t$. Practical implementations compute the rate over a longer window or on a filtered signal:

$$R = \frac{x_k - x_{k-N}}{N\,\Delta t}$$

**Example:** With a 100 ms task and a window of $N = 50$ samples, the slope is computed over 5 seconds. A pressure change from 4.00 bar to 4.60 bar over that window gives:

$$R = \frac{4.60 - 4.00}{5} = 0.12\ \text{bar/s}$$

Compare against the configured limit. Combine with an on-delay to avoid reacting to single-sample glitches.

### Signal Conditioning Before Alarming

Alarm quality depends strongly on the quality of the signal it evaluates.

| Conditioning | Purpose | Caution |
| --- | --- | --- |
| First-order filter | Reduce noise to cut chatter | Adds lag; slows detection |
| Moving average | Smooth random variation | Adds a delay of roughly half the window |
| Signal-quality gating | Suppress process alarms on bad data | Requires a separate fault alarm |
| Rounding or quantization | Remove insignificant digits | Can reduce resolution near limits |

A first-order filter with time constant $\tau$ and sample time $T_s$ is commonly written as:

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \qquad \alpha = \frac{T_s}{\tau + T_s}$$

Filtering for the alarm path should be separate from filtering for the control path where possible, because the goals differ. An alarm path can tolerate more lag than a fast control loop, and a trip path generally should be filtered as little as the safety time allows.

### Alarm Limits as Engineering Units, Percentages, and Parameters

Limits can be stored in different forms:

| Form | Advantage | Disadvantage |
| --- | --- | --- |
| Engineering units (°C, bar) | Directly meaningful to operators | Must be revalidated if the range changes |
| Percent of span | Independent of range | Less intuitive; depends on a correct span |
| Raw counts | Fast comparison, no scaling | Opaque; breaks if module scaling changes |

Best practice is to store alarm limits in engineering units in a structured, named parameter set, with the range-checking logic ensuring consistency ($LL < L < H < HH$, deadband smaller than the gap between limits). Compare against the scaled engineering value after quality checks.

Limit changes should be controlled: restricted by access level, validated for ordering and range, logged with user and time, and within hard-coded engineering bounds so an operator cannot set a limit beyond the equipment rating.

### Implementation in Structured Text

**Example: Alarm data structure**

```iecst
TYPE ST_AnalogAlarmCfg :
STRUCT
    rHH          : REAL;    // High-high limit (EU)
    rH           : REAL;    // High limit (EU)
    rL           : REAL;    // Low limit (EU)
    rLL          : REAL;    // Low-low limit (EU)
    rDeadband    : REAL;    // Hysteresis (EU)
    tOnDelayHH   : TIME;
    tOnDelayH    : TIME;
    tOnDelayL    : TIME;
    tOnDelayLL   : TIME;
    tOffDelay    : TIME;
    bEnHH        : BOOL;
    bEnH         : BOOL;
    bEnL         : BOOL;
    bEnLL        : BOOL;
END_STRUCT
END_TYPE
```

**Example: Four-level analog alarm function block with deadband and delays**

```iecst
FUNCTION_BLOCK FB_AnalogAlarm
VAR_INPUT
    rPV          : REAL;
    bPVValid     : BOOL := TRUE;
    stCfg        : ST_AnalogAlarmCfg;
    bAck         : BOOL;       // Acknowledge command
    bSuppress    : BOOL;       // Suppression or shelving
END_VAR
VAR_OUTPUT
    bHH          : BOOL;
    bH           : BOOL;
    bL           : BOOL;
    bLL          : BOOL;
    bUnacked     : BOOL;       // Any alarm active and unacknowledged
    bCfgError    : BOOL;       // Invalid limit ordering
END_VAR
VAR
    bAckPrev     : BOOL;
    bRawHH       : BOOL;
    bRawH        : BOOL;
    bRawL        : BOOL;
    bRawLL       : BOOL;
    bHHPrev      : BOOL;
    bHPrev       : BOOL;
    bLPrev       : BOOL;
    bLLPrev      : BOOL;
    tonHH        : TON;
    tonH         : TON;
    tonL         : TON;
    tonLL        : TON;
    tofHH        : TOF;
    tofH         : TOF;
    tofL         : TOF;
    tofLL        : TOF;
END_VAR

// --- Validate configuration ordering and deadband ---
bCfgError := NOT ((stCfg.rLL < stCfg.rL) AND (stCfg.rL < stCfg.rH) AND (stCfg.rH < stCfg.rHH))
             OR (stCfg.rDeadband < 0.0)
             OR (stCfg.rDeadband >= (stCfg.rH - stCfg.rL));

// --- Raw comparisons with hysteresis (use previous output state) ---
IF bPVValid AND NOT bCfgError AND NOT bSuppress THEN

    // High-high
    IF rPV >= stCfg.rHH THEN
        bRawHH := stCfg.bEnHH;
    ELSIF rPV < (stCfg.rHH - stCfg.rDeadband) THEN
        bRawHH := FALSE;
    END_IF;

    // High
    IF rPV >= stCfg.rH THEN
        bRawH := stCfg.bEnH;
    ELSIF rPV < (stCfg.rH - stCfg.rDeadband) THEN
        bRawH := FALSE;
    END_IF;

    // Low
    IF rPV <= stCfg.rL THEN
        bRawL := stCfg.bEnL;
    ELSIF rPV > (stCfg.rL + stCfg.rDeadband) THEN
        bRawL := FALSE;
    END_IF;

    // Low-low
    IF rPV <= stCfg.rLL THEN
        bRawLL := stCfg.bEnLL;
    ELSIF rPV > (stCfg.rLL + stCfg.rDeadband) THEN
        bRawLL := FALSE;
    END_IF;

ELSE
    // Bad quality, bad configuration, or suppression: clear process alarms
    bRawHH := FALSE;  bRawH := FALSE;
    bRawL  := FALSE;  bRawLL := FALSE;
END_IF;

// --- On-delay qualification ---
tonHH(IN := bRawHH, PT := stCfg.tOnDelayHH);
tonH (IN := bRawH,  PT := stCfg.tOnDelayH);
tonL (IN := bRawL,  PT := stCfg.tOnDelayL);
tonLL(IN := bRawLL, PT := stCfg.tOnDelayLL);

// --- Off-delay (hold the alarm briefly after the condition clears) ---
tofHH(IN := tonHH.Q, PT := stCfg.tOffDelay);
tofH (IN := tonH.Q,  PT := stCfg.tOffDelay);
tofL (IN := tonL.Q,  PT := stCfg.tOffDelay);
tofLL(IN := tonLL.Q, PT := stCfg.tOffDelay);

bHH := tofHH.Q;
bH  := tofH.Q;
bL  := tofL.Q;
bLL := tofLL.Q;

// --- Mutual exclusion: report only the most severe level on each side ---
IF bHH THEN bH := FALSE; END_IF;
IF bLL THEN bL := FALSE; END_IF;

// --- Acknowledge handling (rising edge of any new alarm sets unacked) ---
IF (bHH AND NOT bHHPrev) OR (bH AND NOT bHPrev)
   OR (bL AND NOT bLPrev) OR (bLL AND NOT bLLPrev) THEN
    bUnacked := TRUE;
END_IF;
IF bAck AND NOT bAckPrev THEN
    bUnacked := FALSE;
END_IF;
bAckPrev := bAck;

bHHPrev := bHH;  bHPrev := bH;  bLPrev := bL;  bLLPrev := bLL;
```

Notes on this implementation:

- The raw-condition logic uses "retain previous state in the deadband" behavior, which relies on the raw-flag variables keeping their values between executions. In some platforms, variables inside a function block instance are retained between calls, as shown, but verify the retention behavior for your target.
- The `TON`/`TOF` instance calling convention and the evaluation of the hysteresis between `ELSIF` branches may differ in detail across platforms.
- When both an H and an HH condition are active, the block reports only the more severe level. Some alarm philosophies prefer to keep both bits for logging.
- The "acknowledge" is a minimal per-block implementation. A full ISA-18.2-style state machine also tracks return-to-normal acknowledgement, shelving, and latching.

**Example: Setpoint deviation alarm with setpoint-change inhibit**

```iecst
FUNCTION_BLOCK FB_DeviationAlarm
VAR_INPUT
    rPV          : REAL;
    rSP          : REAL;
    bPVValid     : BOOL := TRUE;
    bAuto        : BOOL;                 // Only evaluate in automatic mode
    rDevHigh     : REAL;                 // Positive deviation limit (EU)
    rDevLow      : REAL;                 // Negative deviation limit (EU, positive number)
    rDeadband    : REAL;
    tOnDelay     : TIME := T#30S;
    tSPInhibit   : TIME := T#60S;        // Inhibit period after SP change
    rSPChangeMin : REAL := 0.0;          // SP change considered significant
END_VAR
VAR_OUTPUT
    bDevHigh     : BOOL;
    bDevLow      : BOOL;
    rDeviation   : REAL;
END_VAR
VAR
    rSPPrev      : REAL;
    bInit        : BOOL;
    tonInhibit   : TON;
    bInhibit     : BOOL;
    bSPChanged   : BOOL;
    tonHi        : TON;
    tonLo        : TON;
    bRawHi       : BOOL;
    bRawLo       : BOOL;
END_VAR

rDeviation := rPV - rSP;

// --- Detect setpoint change ---
IF NOT bInit THEN
    rSPPrev := rSP;
    bInit := TRUE;
END_IF;
bSPChanged := ABS(rSP - rSPPrev) > rSPChangeMin;
rSPPrev := rSP;

// --- Inhibit window: restarts on each significant SP change ---
IF bSPChanged THEN
    bInhibit := TRUE;
    tonInhibit(IN := FALSE, PT := tSPInhibit);
END_IF;
tonInhibit(IN := bInhibit, PT := tSPInhibit);
IF tonInhibit.Q THEN
    bInhibit := FALSE;
    tonInhibit(IN := FALSE, PT := tSPInhibit);
END_IF;

// --- Hysteretic comparison ---
IF bPVValid AND bAuto AND NOT bInhibit THEN
    IF rDeviation > rDevHigh THEN
        bRawHi := TRUE;
    ELSIF rDeviation < (rDevHigh - rDeadband) THEN
        bRawHi := FALSE;
    END_IF;
    IF rDeviation < -rDevLow THEN
        bRawLo := TRUE;
    ELSIF rDeviation > (-rDevLow + rDeadband) THEN
        bRawLo := FALSE;
    END_IF;
ELSE
    bRawHi := FALSE;
    bRawLo := FALSE;
END_IF;

tonHi(IN := bRawHi, PT := tOnDelay);
tonLo(IN := bRawLo, PT := tOnDelay);
bDevHigh := tonHi.Q;
bDevLow  := tonLo.Q;
```

The inhibit-timer handling above restarts the timer on a setpoint change using a reset call followed by a normal call. On many platforms this works as written, but a cleaner method on some targets is to drive the timer's `IN` input with a single expression and use a separate edge detector to restart it. Verify the timer semantics on your runtime.

**Example: Redundant-transmitter deviation**

```iecst
rDiff := ABS(rPV_A - rPV_B);

IF bValidA AND bValidB THEN
    IF rDiff > rDevMax THEN
        bRawDev := TRUE;
    ELSIF rDiff < (rDevMax - rDevDeadband) THEN
        bRawDev := FALSE;
    END_IF;
ELSE
    bRawDev := FALSE;    // Quality faults are annunciated separately
END_IF;

tonDev(IN := bRawDev, PT := T#10S);
bChannelDeviation := tonDev.Q;
```

**Example: Rate-of-change over a window using a circular buffer**

```iecst
// aHist: ARRAY[0..N-1] OF REAL, iIdx: INT, bFilled: BOOL
rOldest := aHist[iIdx];          // Value written N executions ago
aHist[iIdx] := rPV;
iIdx := iIdx + 1;
IF iIdx >= N THEN
    iIdx := 0;
    bFilled := TRUE;
END_IF;

IF bFilled AND bPVValid THEN
    rRate := (rPV - rOldest) / (INT_TO_REAL(N) * rDt_s);
    bRateHigh := rRate > rRateLimitHigh;
    bRateLow  := rRate < -rRateLimitLow;
END_IF;
```

### Alarm Behavior During Operating Modes

Alarm relevance changes with the equipment state. A low-flow alarm is meaningless while a pump is stopped, and a low-temperature alarm is meaningless during warm-up.

| Technique | Description | Example |
| --- | --- | --- |
| State-based suppression | Disable alarms in states where they do not apply | Low-pressure alarm suppressed when the compressor is off |
| Startup inhibit | Ignore alarms for a defined time after start | Low-flow alarm inhibited for 30 s after pump start |
| Setpoint-based limits | Compute alarm limits relative to the active setpoint or recipe | Deviation window from recipe tolerance |
| Mode-dependent limit sets | Select a limit set based on mode (startup, production, cleaning) | Different high-temperature limits in CIP vs. production |

Dynamic or state-based suppression should be designed deliberately, documented in the alarm rationalization, and visible to the operator so that suppression does not hide a real problem.

### Interaction with Interlocks and Trips

- **Alarm versus trip:** An alarm informs the operator. A trip or interlock acts automatically. HH and LL limits often feed interlocks, but the logic must be designed for its purpose and may need separate, independent measurement and certified hardware.
- **Alarm before trip:** The H/L alarm should precede the HH/LL trip with enough margin and time for operator response. If the process can reach the trip point faster than an operator can react, the alarm gives no real protection and should not be counted as one.
- **Independence:** If a measurement is used both for control and for protection, a failure of that one instrument can defeat both functions. Safety standards require independence assessments for such cases.
- **Latched trips:** Trip outputs generally latch and require a deliberate reset after the condition has cleared.

### Alarm Management Principles

Excessive and poorly designed alarms are a well-known contributor to operator overload. Guidance from standards such as ISA-18.2, IEC 62682, and EEMUA 191 includes the following principles:

1. Every alarm should be **relevant**, **unique**, **timely**, **prioritized**, **understandable**, **diagnostic**, **advisory**, and **focused** on something that requires an operator response.
2. Define the expected operator action for each alarm. An alarm with no action is a candidate for removal or reclassification as an event.
3. Prioritize alarms by consequence severity and the time available to respond.
4. Use deadbands, delays, filtering, and state-based suppression to reduce chattering and nuisance alarms.
5. Suppress consequential alarms during upsets and raise an instrument-fault alarm when the root cause is a bad signal.
6. Monitor alarm performance (alarm rate per operator, standing alarms, most frequent alarms, and flood episodes) and review it periodically.
7. Control changes to alarm settings through a formal management-of-change process.

[Unverified] Numeric performance targets, such as acceptable alarm rates per operator per hour, appear in the guidance documents, but the values depend on the specific edition and the site. Consult the current standards and the site alarm philosophy rather than relying on remembered figures.

### Alarm Priority and Classification

| Priority | Typical Consequence | Typical Response Time | Typical Annunciation |
| --- | --- | --- | --- |
| Critical / High | Safety, environmental, or major equipment damage | Immediate | Distinct color, audible, requires acknowledgement |
| Medium | Production loss or equipment stress | Minutes | Standard alarm color, audible |
| Low | Minor quality or efficiency effect | Longer | Visual only or message |
| Event / Notification | Informational | None | Log only |

The numeric priorities and color conventions are set by the site alarm philosophy. Common practice uses a small number of priority levels, because too many levels make the distinctions hard for operators to apply.

### Alarm Event Logging and HMI

- Log each alarm event with a timestamp (activation, acknowledgement, return to normal), the tag, the limit, the value at activation, the priority, and the operator or user identifier for acknowledgement.
- Timestamp events as close to the source as possible. PLCs that support sequence-of-events (SOE) recording can timestamp at the I/O level, which gives accurate ordering of fast event sequences.
- Show the active limit, the current value, and the alarm state on the HMI. Show the alarm limits on the trend alongside the process variable.
- Let authorized users adjust limits within engineering bounds. Display clear indication when an alarm is shelved, suppressed, or out of service.
- Keep the history for post-incident review and alarm-system performance analysis.

### Testing and Commissioning

| Test | Method | Expected Result |
| --- | --- | --- |
| Limit ordering | Attempt to configure $L > H$, a negative deadband, or a deadband wider than the gap | Configuration rejected or flagged as invalid |
| Each limit | Simulate or inject a signal crossing each limit slowly | Alarm sets at the limit, clears at the limit minus deadband |
| Deadband | Inject a signal oscillating within the deadband | No chatter |
| On-delay | Apply a violation shorter, then longer, than the delay | Alarm only for the longer violation |
| Off-delay | Return to normal for less and more than the delay | Clear only after the delay |
| Deviation | Change SP; move PV beyond the deviation window | No alarm during the inhibit window; alarm after it |
| Redundant deviation | Offset one transmitter | Channel deviation alarm; correct channel identified where voting exists |
| Rate of change | Inject a ramp faster than the limit | Rate alarm sets; no alarm on a slow ramp |
| Bad-quality input | Force wire break | Process alarms suppressed; instrument-fault alarm raised |
| Acknowledge | Acknowledge active and returned alarms | State transitions as designed |
| Mode suppression | Change equipment state | Alarms suppressed or enabled per the design |
| Power cycle and restart | Cycle power and switch STOP/RUN | No spurious alarms from uninitialized values; retained limits intact |
| Limit editing | Edit limits at different access levels | Only authorized changes accepted, logged |

Use a loop calibrator or simulation to inject signals at each limit, and verify the thresholds against the documented alarm list. Record the results.

### Design Best Practices

1. Rationalize every alarm: define its purpose, consequence, priority, and operator action before configuring it.
2. Use the ordering $LL < L < H < HH$ and enforce it in logic and in the HMI edit routines.
3. Add a deadband sized above the filtered noise, and an on-delay sized against the process dynamics.
4. Evaluate alarms only on valid signals and raise a separate instrument-fault alarm for bad data.
5. Prefer setpoint-relative deviation alarms for control-loop monitoring, with a setpoint-change inhibit period.
6. Make the deviation limit larger than the combined measurement uncertainty when comparing two instruments.
7. Use rate-of-change alarms on filtered values or longer windows to avoid noise amplification.
8. Suppress alarms that are irrelevant in the current operating state, and show that suppression to the operator.
9. Store limits in engineering units in a structured parameter set with access control and change logging.
10. Keep alarm functions for safety purposes separate from basic alarms and implement them with certified equipment and logic.
11. Track alarm statistics and review nuisance and standing alarms regularly.
12. Test each limit, delay, deadband, and suppression path during commissioning.

### Common Pitfalls

| Pitfall | Consequence | Correction |
| --- | --- | --- |
| No deadband or on-delay | Chattering alarms and operator overload | Add hysteresis and qualification time |
| Deadband larger than the gap between limits | Alarm levels overlap, or never clear | Validate that the deadband is smaller than the limit spacing |
| Alarm limits in the wrong order | Alarms fire incorrectly or not at all | Check ordering in logic and during editing |
| Alarming on bad-quality data | False process alarms from a broken wire | Gate on signal quality and raise an instrument fault |
| Fixed absolute limits on a variable setpoint | Alarms trigger on legitimate operation | Use a deviation alarm relative to SP |
| No inhibit after a setpoint change | Alarm on every SP step | Add a setpoint-change inhibit window |
| Deviation limit tighter than the instrument accuracy | False deviation alarms | Base the limit on the combined uncertainty |
| Rate alarm on a raw noisy signal | Constant false alarms | Filter the signal or use a longer window |
| Alarm with no defined operator response | Alarm fatigue | Remove it or convert it to an event |
| Treating a basic alarm as a safety layer | Unprotected hazard | Use a properly designed and certified safety function |
| Alarm delay longer than the safety time | The alarm arrives too late to matter | Derive delays from the process dynamics |
| Uncontrolled limit changes | Limits drift or are set unsafely | Apply access control and change logging |
| Alarms left active in irrelevant equipment states | Nuisance and standing alarms | Use state-based suppression |
| Uninitialized timers or states after restart | Spurious alarms at startup | Initialize and inhibit briefly after start |

Behavior of timers, retained variables, alarm-state handling, and diagnostic features varies by platform, firmware version, and configuration. Verify details against the documentation for your controller and HMI/SCADA system.

**Key Points**

- Analog alarms compare a value to absolute limits (LL, L, H, HH), while deviation alarms compare a value to a reference such as a setpoint, a redundant measurement, or a model.
- The limits must satisfy $LL < L < H < HH$, and the deadband must be smaller than the spacing between adjacent limits.
- Deadband (hysteresis) and on/off delays are the main tools against chatter, and they must be sized against the signal noise and the process dynamics.
- Setpoint-deviation alarms follow the setpoint and need an inhibit period after setpoint changes. Redundant-sensor deviation limits must exceed the combined instrument uncertainty.
- Rate-of-change alarms give early warning but need filtering or windowed calculation to avoid noise amplification.
- Process alarms must be gated on signal quality, with a separate instrument-fault alarm for bad data.
- Alarm states (active, acknowledged, returned to normal), priorities, suppression, and shelving should follow a documented alarm philosophy such as ISA-18.2 and IEC 62682.
- Basic control-system alarms do not replace safety instrumented functions, which require certified design under standards such as IEC 61511.

**Conclusion**

Analog alarm and deviation limits turn raw measurements into actionable information. A well-engineered alarm configuration combines correctly ordered limits, appropriately sized deadbands and delays, quality gating, setpoint-aware deviation checks, and state-based suppression, so that each alarm that reaches the operator is meaningful and demands a defined response. Parameterizing limits in engineering units, controlling changes, logging events, and testing every threshold during commissioning produces an alarm system that is reliable, auditable, and maintainable. Where an excursion could cause serious harm, the alarm remains an operator aid, and the protection itself must be implemented as a properly rated safety function.

**Related Topics**

- Alarm management lifecycle and rationalization (ISA-18.2, IEC 62682, EEMUA 191)
- Alarm shelving, suppression by design, and out-of-service handling
- Signal quality and validity flags
- Analog filtering and noise rejection
- Linear scaling and engineering unit conversion
- PID control, setpoint ramping, and loop performance monitoring
- Redundant sensor voting and median selection
- Safety instrumented functions, trip setpoints, and proof testing
- First-out alarm and sequence-of-events recording
- Alarm historian, KPI reporting, and alarm flood analysis
- HMI alarm display design and operator acknowledgement workflows
## Input Plausibility and Sensor Validation


### Overview

**Input plausibility checking** is the practice of testing whether a value delivered to a PLC program is physically and logically credible before the control logic acts on it. **Sensor validation** is the broader discipline of combining hardware diagnostics, software checks, redundancy and process knowledge to decide whether an input is trustworthy, and of defining what the program does when it is not.

A PLC cannot see the real process. It only sees electrical signals (a current, a resistance, a contact state, a fieldbus telegram) and assumes they represent reality. A broken wire, a frozen transmitter or a welded contact can produce a perfectly "legal" number that is nonetheless wrong. Without validation, the control program may overfill a tank, overheat a furnace, or keep a machine running when a guard door is open.

Two terms are used throughout:

- **Validity**: the signal is electrically and technically acceptable (not wire-broken, not overflowed, communications alive).
- **Plausibility**: the signal is credible given process physics, history, other sensors and commanded actions.

A signal can be valid but implausible (a level that jumps 40% in one scan), or plausible but invalid (a stale value that looks reasonable).

**Key Points**

- Every input should carry a **quality** attribute (GOOD, UNCERTAIN, BAD) alongside its value.
- Validation should run on the **raw** signal, before filtering, so filters do not hide faults.
- Layer the defences: module diagnostics, range checks, rate checks, stuck-signal checks, redundancy comparison, cross-signal logic.
- Faults must be **qualified** (debounced), **latched**, **annunciated** and mapped to a defined **fail action**.
- Standard PLC plausibility logic does not replace a certified safety function. Safety-rated inputs require safety-rated hardware and logic.

---

### Sensor and Input Failure Modes

| Failure mode | Typical cause | Typical detection technique |
| --- | --- | --- |
| Open circuit (wire break) | Cable damage, loose terminal, blown fuse | Live-zero current, module wire-break diagnostic, raw overflow code |
| Short circuit | Crushed cable, water ingress in junction box | Current above the NE43 failure threshold, RTD resistance far below range |
| Loss of sensor supply | 24 V supply failure, tripped breaker | Current below live zero, module sensor-supply diagnostic |
| Stuck-at (frozen) value | Transmitter lock-up, plugged impulse line, jammed mechanism, stale fieldbus data | Stuck-signal detector, toggle/watchdog bits, redundancy comparison |
| Drift or offset | Ageing, fouling, calibration loss | Redundant-sensor deviation, analytical cross-check, periodic calibration |
| Spikes and noise | EMI, ground loops, loose terminals | Rate-of-change check, variance check, discrepancy with a second sensor |
| Saturation or clipping | Process outside transmitter span | Overrange and underrange flags, range check |
| Scaling or configuration error | Transmitter range differs from PLC scaling | Commissioning checks against known states, cross-checks |
| Stale data | Fieldbus or network loss | Station-failure diagnostics, provider status, heartbeat counters |
| Contact bounce (digital) | Mechanical contact settling | Debounce timer |
| Welded or stuck contact (digital) | Contact wear, overload | Dual-channel discrepancy, feedback monitoring, expected-sequence checks |
| Mechanical feedback failure | Limit switch misadjusted or broken | Travel-time monitoring, impossible-combination detection |

---

### Layered Validation Architecture

Validation is most robust when applied in layers, each catching faults the previous layer cannot.

```mermaid
flowchart TD
    A["Field sensor and wiring"] --> B["Module diagnostics: wire break, overflow, status bits"]
    B --> C["Scale raw counts to engineering units"]
    C --> D["Range check"]
    D --> E["Rate-of-change check"]
    E --> F["Stuck-signal and noise check"]
    F --> G["Redundancy and cross-signal comparison"]
    G --> H["Fault qualification: delay, hysteresis, latch"]
    H --> I{"Result"}
    I -->|Healthy| J["Quality GOOD: pass value"]
    I -->|Pending| K["Quality UNCERTAIN: hold last good value"]
    I -->|Latched fault| L["Quality BAD: substitute value, alarm, fail action"]
    J --> M["Filtering, control logic, interlocks, HMI"]
    K --> M
    L --> M
```

**Design principle:** Validate first, filter second, control third. A low-pass filter placed before validation smooths out the spikes and noise that diagnostics are meant to detect.

---

### Hardware-Level Diagnostics

#### 4–20 mA Live-Zero Signals

A 4–20 mA loop uses 4 mA as the "live zero" for 0% of span, so a dead loop (0 mA) is distinguishable from a valid 0% reading. The relationship between current $I$ (mA) and a normalized raw count $N$ (using a 0–27648 nominal range, common on several vendors' analog modules) is:

$$I = 4 + 16\cdot\frac{N}{27648}$$

Rearranged, one milliamp corresponds to $27648/16 = 1728$ counts.

**NAMUR NE43** defines signal levels for transmitters:

- Valid measurement range: 3.8 mA to 20.5 mA.
- Failure signalling: at or below 3.6 mA, or at or above 21 mA.
- The zones in between indicate out-of-range operation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 230" width="740" height="230" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="740" height="230" fill="#ffffff" stroke="#cccccc" />
<text x="20" y="26" font-size="15" font-weight="bold" fill="#111111">4–20 mA Signal Zones per NAMUR NE43 (svg_diagram)</text>
<rect x="30" y="60" width="120" height="60" fill="#f4a6a6" stroke="#333333" />
<rect x="150" y="60" width="80" height="60" fill="#f9cf9c" stroke="#333333" />
<rect x="230" y="60" width="280" height="60" fill="#a8dcae" stroke="#333333" />
<rect x="510" y="60" width="80" height="60" fill="#f9cf9c" stroke="#333333" />
<rect x="590" y="60" width="120" height="60" fill="#f4a6a6" stroke="#333333" />
<text x="90" y="88" font-size="11" text-anchor="middle" fill="#111111">Failure (low)</text>
<text x="90" y="106" font-size="11" text-anchor="middle" fill="#111111">≤ 3.6 mA</text>
<text x="190" y="88" font-size="11" text-anchor="middle" fill="#111111">Under-range</text>
<text x="190" y="106" font-size="11" text-anchor="middle" fill="#111111">3.6–3.8 mA</text>
<text x="370" y="88" font-size="12" text-anchor="middle" fill="#111111">Valid measurement range</text>
<text x="370" y="106" font-size="11" text-anchor="middle" fill="#111111">3.8–20.5 mA (4–20 mA = 0–100%)</text>
<text x="550" y="88" font-size="11" text-anchor="middle" fill="#111111">Over-range</text>
<text x="550" y="106" font-size="11" text-anchor="middle" fill="#111111">20.5–21 mA</text>
<text x="650" y="88" font-size="11" text-anchor="middle" fill="#111111">Failure (high)</text>
<text x="650" y="106" font-size="11" text-anchor="middle" fill="#111111">≥ 21 mA</text>
<line x1="233" y1="52" x2="233" y2="60" stroke="#111111" />
<line x1="502" y1="52" x2="502" y2="60" stroke="#111111" />
<text x="233" y="46" font-size="11" text-anchor="middle" fill="#111111">4 mA</text>
<text x="502" y="46" font-size="11" text-anchor="middle" fill="#111111">20 mA</text>
<line x1="150" y1="120" x2="150" y2="130" stroke="#111111" />
<line x1="230" y1="120" x2="230" y2="130" stroke="#111111" />
<line x1="510" y1="120" x2="510" y2="130" stroke="#111111" />
<line x1="590" y1="120" x2="590" y2="130" stroke="#111111" />
<text x="150" y="145" font-size="11" text-anchor="middle" fill="#111111">3.6</text>
<text x="230" y="145" font-size="11" text-anchor="middle" fill="#111111">3.8</text>
<text x="510" y="145" font-size="11" text-anchor="middle" fill="#111111">20.5</text>
<text x="590" y="145" font-size="11" text-anchor="middle" fill="#111111">21</text>
<text x="20" y="175" font-size="12" fill="#111111">Recommended mapping: ≤ 3.6 mA or ≥ 21 mA → quality BAD, diagnostic alarm, apply fail action.</text>
<text x="20" y="195" font-size="12" fill="#111111">3.6–3.8 mA and 20.5–21 mA → quality UNCERTAIN (out of specification).</text>
<text x="20" y="215" font-size="11" fill="#555555">Schematic only: segment widths are not to scale.</text>
</svg>

Converting NE43 thresholds to raw counts with the 0–27648 convention:

| Current | Raw count $N=(I-4)\cdot1728$ |
| --- | --- |
| 3.6 mA | -691 |
| 3.8 mA | -346 |
| 20.5 mA | 28512 |
| 21 mA | 29376 |

Raw-count conventions, overshoot headroom and wire-break behaviour differ between vendors and module families (some modules report a dedicated code such as 32767 for wire break). Consult the module manual and verify the behaviour by testing.

#### Temperature Inputs

- **RTD (e.g., Pt100):** The valid resistance span for a Pt100 is roughly 18.5 Ω (about -200 °C) to 390.5 Ω (about 850 °C). A reading far below the span suggests a short circuit, and an overflow suggests an open sensor or lead. Three- and four-wire connections improve lead-resistance compensation, but a plausibility check is still needed.
- **Thermocouple:** Many modules inject a small "burnout" current so an open thermocouple drives the reading to the top or bottom of the range. Verify the configured burnout direction, since it determines the fail-safe behaviour.

#### Digital Input Module Diagnostics

Some digital input modules provide channel diagnostics such as wire break (using end-of-line resistors), short circuit of sensor supply, and loss of load voltage. Where available, enable them and route the diagnostic into the program instead of leaving it only in the module's diagnostic buffer.

#### Fieldbus and Smart-Device Status

Smart instruments transmit status along with the measured value:

- **PROFIBUS PA:** The measured value is typically accompanied by a status byte carrying a quality indication (good, uncertain, bad).
- **PROFINET IO:** Provider and consumer status (IOPS/IOCS) and station-failure diagnostics indicate whether the data are valid.
- **IO-Link:** Port qualifier or process-data-valid information indicates whether process data can be trusted.
- **HART:** Device status bytes and a digital reading can be compared to the analog loop current, which exposes loop or configuration faults.
- **Heartbeat/toggle counters:** Where a device offers an incrementing or toggling bit, a watchdog that detects "no change" reveals stale data even when the value looks normal.

**NAMUR NE107** provides a vendor-neutral status vocabulary useful for diagnostics display:

| NE107 status | Meaning | Typical PLC mapping |
| --- | --- | --- |
| Failure | Output invalid due to malfunction | Quality BAD, fail action |
| Function check | Output temporarily invalid (maintenance, test) | Quality UNCERTAIN, hold or substitute |
| Out of specification | Device operating outside its limits | Quality UNCERTAIN, warning |
| Maintenance required | Output valid, but service is needed soon | Quality GOOD, maintenance alert |

---

### Software Plausibility Checks for Analog Signals

#### Range (Limit) Check

Compare the scaled value with two limits: the **instrument span** and a narrower **plausible process range**. The plausible range reflects what the process can physically do, for example a cooling water temperature that cannot realistically exceed 95 °C on a 0–150 °C transmitter.

$$x_{min,plaus} \le x_k \le x_{max,plaus}$$

Pick limits slightly beyond the real operating envelope so that legitimate upsets do not trigger faults, but fault-driven excursions (such as a shorted RTD reading -200 °C) do.

#### Rate-of-Change Check

Physical processes have inertia. A tank, a furnace or a pipe cannot change arbitrarily fast. Evaluate the change over a fixed sample interval $\Delta t$:

$$\left|\frac{x_k - x_{k-1}}{\Delta t}\right| > R_{max} \Rightarrow \text{rate violation}$$

Guidance:

- Choose $R_{max}$ as a multiple (commonly two to three times) of the highest legitimate rate observed or calculated [Inference: a rule of thumb, not a standardized value].
- Evaluate over a fixed interval (e.g., every 100 ms to 1 s) rather than every scan. Scan-to-scan differences on a short, variable cycle time amplify quantization noise and produce false alarms.
- Evaluate on a time basis independent of scan time variation.

#### Stuck-Signal (Frozen Value) Check

A healthy analog signal on a running process shows small fluctuations from noise and process dynamics. If the value stays within a tight band for too long while the process is active, the sensor, wiring or data link may be frozen.

$$\max(x) - \min(x) < \varepsilon \quad \text{over} \quad T_{stuck} \;\wedge\; \text{process active}$$

Guidance:

- Choose $\varepsilon$ above the quantization step (for a 0–100 EU span with 27648 counts, one count is about 0.0036 EU) and below the expected noise peak-to-peak.
- Qualify the check with a **process-active** condition. A fully steady, heavily damped signal (for instance a tank at rest) can be legitimately flat.
- Heavily filtered signals in the transmitter itself can look "stuck". Verify with real data before enabling the check.

#### Noise and Variance Check

Excessive noise indicates EMI, ground loops or loose terminals. An exponentially weighted running mean and variance avoid storing a window of samples:

$$\mu_k = \mu_{k-1} + \alpha\,(x_k - \mu_{k-1})$$



$$v_k = (1-\alpha)\left(v_{k-1} + \alpha\,(x_k - \mu_{k-1})^2\right)$$

If $\sqrt{v_k}$ exceeds a threshold, raise an UNCERTAIN quality or maintenance alert instead of an immediate trip.

#### Exponential Filter (After Validation)

A first-order low-pass filter for the validated value:

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \qquad \alpha = \frac{\Delta t}{T_f + \Delta t}$$

where $T_f$ is the filter time constant and $\Delta t$ the sample time.

#### Scaling Integrity

- Guard against division by zero when the span ($raw_{max} - raw_{min}$) is zero.
- Use REAL arithmetic for scaling to avoid integer overflow.
- Check REAL results for non-numeric values (NaN/infinity). Comparison behaviour with NaN is platform-dependent, so verify on the target controller.

---

### Redundancy and Cross-Validation

#### Redundant Sensor Architectures

| Architecture | Fault detection | Fault tolerance | Typical value selection |
| --- | --- | --- | --- |
| 1oo1 (single) | Plausibility checks only | None | The sensor value |
| 1oo2 (two sensors) | Detects deviation, cannot say which is wrong | Depends on policy | Conservative (min/max), or the sensor that passes checks |
| 2oo2 | Detects deviation | Low availability | Average, or require agreement |
| 2oo3 (three sensors) | Detects and isolates one faulty sensor | Tolerates one failure | Median |

The median of three sensors rejects a single outlier without needing to know which sensor failed. With two sensors, a deviation means "at least one is wrong"; a tie-breaker is needed, such as which sensor passes the other checks, the one closest to the last good value, a process model, or a conservative choice defined by the hazard (for example, take the higher temperature for over-temperature protection).

#### Setting the Deviation Tolerance

Deviation tolerance must exceed the combined sensor uncertainty plus any legitimate process gradient between the measuring points:

$$\Delta_{max} \;\ge\; k\sqrt{u_A^2 + u_B^2} + \Delta_{process}$$

where $u_A$ and $u_B$ are the sensor uncertainties, $k$ is a coverage factor (commonly 2–3, [Inference: engineering rule of thumb]) and $\Delta_{process}$ is an allowance for real differences. Add a deviation **time** delay so that transient lag differences do not cause nuisance faults.

**Example calculation:** Two level transmitters on a 0–100% span, each ±0.25% of span. With $k=3$: $3\sqrt{0.25^2+0.25^2}\approx 1.06$%. Adding 0.5% for process effects gives about 1.6%, so a setting of 2.0% with a 5 s delay is reasonable.

#### Common-Cause Considerations

Redundant sensors lose much of their benefit if they share a failure source. Typical common causes are the same analog module, same power supply, same cable or junction box, same impulse line, same calibration procedure, or same transmitter firmware. Where the hazard justifies it, separate these paths and consider diverse measurement principles.

#### Analytical (Model-Based) Redundancy

Process knowledge can validate a sensor without a second instrument:

| Cross-check | Logic | Fault indicated |
| --- | --- | --- |
| Pump running vs. flow | Pump at speed above a threshold, flow below minimum for a delay | Flow sensor fault, or process fault (closed valve, dry run) |
| Pump stopped vs. flow | Pump stopped, flow above noise floor for a delay | Offset or drift, back-flow, or stuck transmitter |
| Heater output vs. temperature | Heater at high power, temperature not rising over a time window | Temperature sensor detached or stuck, or heater failure |
| Level vs. totalized flow | Filling for a duration with no level change | Level sensor fault or leak |
| Valve command vs. flow | Valve commanded closed, flow still present | Valve leakage or flow sensor offset |
| Ambient or startup state | Tank known empty at startup, level reads high | Scaling or calibration error |

Note that many cross-checks are **ambiguous**: they indicate "something is wrong" but cannot always distinguish a sensor fault from a process fault. Classify these as diagnostic alarms that name the possible causes.

---

### Digital Input Plausibility

#### Debounce and Filtering

Mechanical contacts bounce for a few milliseconds. A debounce (on-delay and off-delay) timer removes spurious transitions. Keep the delay short relative to the process response so it does not mask real events.

#### Dual-Channel Discrepancy Monitoring

Critical contacts (e.g., guard doors, emergency stops) are often wired to two channels:

- **Equivalent:** both channels change to the same state together.
- **Antivalent (complementary):** one channel is NC and the other NO, so they always have opposite states. This detects shorts between channels and common stuck conditions that equivalent wiring would miss.

Rules:

1. A mismatch is allowed only for a short **discrepancy time** (contacts do not switch simultaneously).
2. If the mismatch persists beyond the discrepancy time, latch a fault.
3. The enabled/healthy state is valid only if **both** channels agree.
4. Reset requires both channels to return to the safe state and an explicit reset command.

These rules describe standard-PLC plausibility logic. A certified safety function (for example one required to meet a performance level or SIL) must use certified safety hardware and logic, and the discrepancy time and diagnostic coverage must follow the safety design.

#### Feedback and Sequence Plausibility

For actuators with position feedback, check:

- **Impossible combinations:** open and closed limit switches active simultaneously.
- **Travel timeout:** command issued, expected limit not reached within the travel time.
- **Uncommanded change:** feedback changes with no command.
- **Run feedback:** motor contactor commanded on, auxiliary contact not confirming within a delay (and the reverse).

---

### Fault Qualification, Latching and Reaction

#### Qualification and Hysteresis

A violated check is first a **suspect** condition. Only after it persists for a qualification time does it become a **fault**. Qualification time trades speed for robustness:

- **Hard faults** (wire break, overflow, impossible combinations) are usually qualified immediately or with a very short delay.
- **Soft faults** (rate, stuck, deviation) need a longer delay to avoid nuisance trips.

Apply hysteresis or a minimum healthy time before clearing flags to avoid chattering.

#### Latching and Reset

Latch qualified faults so that an intermittent fault (such as a loose connection) is not forgotten when it disappears. Clearing a latched fault should require:

1. A deliberate operator or maintenance reset (edge-triggered, not level).
2. All checks currently healthy.
3. For safety-relevant signals, a controlled restart sequence.

#### Signal Quality State Machine

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> Good: first valid sample after startup mask
    Good --> Suspect: any check violated
    Suspect --> Good: check clears before delay expires
    Suspect --> Faulted: violation persists for qualification delay or hard fault
    Faulted --> Good: reset command and all checks healthy
    Good --> Bypassed: authorized bypass
    Faulted --> Bypassed: authorized bypass
    Bypassed --> Suspect: bypass released or timed out
```

Quality mapping: Good → GOOD, Suspect → UNCERTAIN, Faulted → BAD, Bypassed → UNCERTAIN. This mirrors the Good/Uncertain/Bad convention used by OPC UA status codes, which simplifies passing quality to SCADA and historians.

#### Fail Actions

When a signal is BAD, the program must apply a defined reaction. Options:

| Fail action | Description | Typical use | Risk |
| --- | --- | --- | --- |
| Hold last good value | Freeze the last validated value | Short outages, non-critical control loops | Value goes stale, so limit the hold time |
| Substitute fixed value | Replace with a safe constant | Interlocks, permissives | May hide the fault if not annunciated |
| Switch to redundant sensor | Use the healthy sensor | Redundant measurements | Reduced fault tolerance, so alarm degraded state |
| Freeze controller output / manual mode | Put the loop in manual at a safe output | PID loops | Needs operator attention |
| Trip / safe state | Drive the process to its safe state | Hazard-relevant signals | Production loss |

Always set a **maximum hold time** after which the reaction escalates, so a held value does not pretend to be live indefinitely.

#### Timing Relationship

Fault detection and reaction must complete before the hazard develops:

$$T_{detect} + T_{react} \le T_{process\ safety}$$

where $T_{detect}$ includes the qualification delay and any scan-time or fieldbus latency, and $T_{react}$ includes the time for logic and actuators to reach the safe state. Long delay times for stuck or deviation checks are acceptable for diagnostics, but may be too slow for hazard-relevant protection.

#### Diagnostic Coverage Metrics

When validation supports a functional safety claim, its effectiveness is quantified. With dangerous detected failure rate $\lambda_{DD}$, dangerous undetected $\lambda_{DU}$ and safe $\lambda_S$:

$$DC = \frac{\lambda_{DD}}{\lambda_{DD}+\lambda_{DU}}, \qquad SFF = \frac{\lambda_S+\lambda_{DD}}{\lambda_S+\lambda_{DD}+\lambda_{DU}}$$

ISO 13849-1 groups DC into bands: none (below 60%), low (60% to below 90%), medium (90% to below 99%) and high (99% or more). IEC 61508 and IEC 61511 describe diagnostic techniques including input comparison/voting and plausibility-style checks; verify clause references against the edition in use. Claiming a specific DC for a software check requires analysis and validation, and is outside the scope of generic standard-PLC code.

---

### Reference Implementation in IEC 61131-3 Structured Text

The following code is a vendor-neutral sketch. Syntax details (enumeration access, `TIME` conversions, struct inputs, data types) differ between platforms such as CODESYS-based systems, TIA Portal SCL, and Studio 5000. Adapt it to the target dialect, and behaviour may vary with scan-time configuration and firmware.

#### Data Types

```iecst
TYPE E_SigQuality :
(
    GOOD      := 0,
    UNCERTAIN := 1,
    BAD       := 2
) INT;
END_TYPE

TYPE ST_AnalogCfg :
STRUCT
    // Scaling (raw counts to engineering units)
    iRawMin       : INT  := 0;
    iRawMax       : INT  := 27648;
    rEngLow       : REAL := 0.0;
    rEngHigh      : REAL := 100.0;
    // Hardware fault thresholds in raw counts (NE43 equivalents for 4-20 mA, 0..27648)
    iRawFaultLow  : INT  := -691;     // about 3.6 mA
    iRawFaultHigh : INT  := 29376;    // about 21 mA
    // Plausible process range (engineering units)
    rPlausLow     : REAL := -5.0;
    rPlausHigh    : REAL := 105.0;
    // Rate of change
    rRocMax       : REAL := 20.0;     // EU per second
    tRocSample    : TIME := T#100ms;
    rRocSampleSec : REAL := 0.1;      // keep equal to tRocSample, in seconds
    // Stuck-signal detection
    rStuckBand    : REAL := 0.02;     // EU
    tStuckTime    : TIME := T#120s;
    // Qualification and reaction
    tFaultDelay   : TIME := T#1s;
    xHoldLastGood : BOOL := TRUE;
    rSubstitute   : REAL := 0.0;
END_STRUCT
END_TYPE
```

#### Fault Code Bit Assignments

| Bit mask | Meaning |
| --- | --- |
| 16#0001 | Raw value below hardware fault threshold (wire break, underflow) |
| 16#0002 | Raw value above hardware fault threshold (short, overflow, wire break on some modules) |
| 16#0004 | Scaled value outside plausible range |
| 16#0008 | Rate of change exceeded |
| 16#0010 | Signal stuck |
| 16#0040 | Configuration error (zero scaling span) |

#### Analog Validator Function Block

```iecst
FUNCTION_BLOCK FB_AnalogValidator
VAR_INPUT
    iRaw           : INT;
    stCfg          : ST_AnalogCfg;
    xProcessActive : BOOL := TRUE;   // TRUE when the signal is expected to move
    xReset         : BOOL;
    xBypass        : BOOL;
    rBypassValue   : REAL;
END_VAR
VAR_OUTPUT
    rValue         : REAL;
    eQuality       : E_SigQuality := E_SigQuality.BAD;
    xFault         : BOOL;
    wFaultCode     : WORD;
END_VAR
VAR
    rScaled     : REAL;
    rLastGood   : REAL;
    rPrevSample : REAL;
    rStuckRef   : REAL;
    rRoc        : REAL;
    wInst       : WORD;
    xInitDone   : BOOL;
    xRocViol    : BOOL;
    xMoved      : BOOL;
    xHard       : BOOL;
    tonSample   : TON;
    tonStuck    : TON;
    tonFault    : TON;
    rtReset     : R_TRIG;
END_VAR

// ---- 1. Instantaneous fault word for this scan ----
wInst := 16#0000;

// ---- 2. Scaling with zero-span guard ----
IF INT_TO_REAL(stCfg.iRawMax) <> INT_TO_REAL(stCfg.iRawMin) THEN
    rScaled := stCfg.rEngLow
             + (INT_TO_REAL(iRaw) - INT_TO_REAL(stCfg.iRawMin))
             * (stCfg.rEngHigh - stCfg.rEngLow)
             / (INT_TO_REAL(stCfg.iRawMax) - INT_TO_REAL(stCfg.iRawMin));
ELSE
    wInst := wInst OR 16#0040;
END_IF

// ---- 3. Hardware-level raw checks ----
IF iRaw < stCfg.iRawFaultLow  THEN wInst := wInst OR 16#0001; END_IF
IF iRaw > stCfg.iRawFaultHigh THEN wInst := wInst OR 16#0002; END_IF

// ---- 4. Plausible range check ----
IF (rScaled < stCfg.rPlausLow) OR (rScaled > stCfg.rPlausHigh) THEN
    wInst := wInst OR 16#0004;
END_IF

// ---- 5. Rate-of-change check over a fixed sample interval ----
tonSample(IN := NOT tonSample.Q, PT := stCfg.tRocSample);
IF tonSample.Q THEN
    IF xInitDone AND (stCfg.rRocSampleSec > 0.0) THEN
        rRoc     := ABS(rScaled - rPrevSample) / stCfg.rRocSampleSec;
        xRocViol := (rRoc > stCfg.rRocMax);
    END_IF
    rPrevSample := rScaled;
    xInitDone   := TRUE;
END_IF
IF xRocViol THEN wInst := wInst OR 16#0008; END_IF

// ---- 6. Stuck-signal check ----
xMoved := (ABS(rScaled - rStuckRef) > stCfg.rStuckBand) OR (NOT xProcessActive);
IF xMoved THEN
    rStuckRef := rScaled;
END_IF
tonStuck(IN := NOT xMoved, PT := stCfg.tStuckTime);
IF tonStuck.Q THEN wInst := wInst OR 16#0010; END_IF

// ---- 7. Qualification, latching and reset ----
xHard := ((wInst AND 16#0043) <> 16#0000);       // hard faults bypass the delay
tonFault(IN := (wInst <> 16#0000), PT := stCfg.tFaultDelay);
rtReset(CLK := xReset);

IF tonFault.Q OR xHard THEN
    xFault     := TRUE;
    wFaultCode := wFaultCode OR wInst;
END_IF
IF rtReset.Q AND (wInst = 16#0000) THEN
    xFault     := FALSE;
    wFaultCode := 16#0000;
END_IF

// ---- 8. Last-good tracking (only while fully healthy) ----
IF (wInst = 16#0000) AND (NOT xFault) THEN
    rLastGood := rScaled;
END_IF

// ---- 9. Output selection and quality ----
IF xBypass THEN
    rValue   := rBypassValue;
    eQuality := E_SigQuality.UNCERTAIN;
ELSIF xFault THEN
    IF stCfg.xHoldLastGood THEN
        rValue := rLastGood;
    ELSE
        rValue := stCfg.rSubstitute;
    END_IF
    eQuality := E_SigQuality.BAD;
ELSIF wInst <> 16#0000 THEN
    rValue   := rLastGood;                        // suspect, not yet qualified
    eQuality := E_SigQuality.UNCERTAIN;
ELSE
    rValue   := rScaled;
    eQuality := E_SigQuality.GOOD;
END_IF
```

**Notes on the implementation**

- The bypass keeps the checks running, so the fault state remains visible while a bypass is active.
- A real project should add a bypass timeout, authorization and logging (see the bypass section below).
- The sampling timer pattern `IN := NOT Q` yields a period of one timer preset plus one or two scans, which is acceptable for a rate check, but its exact behaviour depends on how the controller executes timer instructions.

#### Dual-Sensor Comparison Function Block

```iecst
FUNCTION_BLOCK FB_DualSensorCompare
VAR_INPUT
    rA, rB      : REAL;
    eQualA      : E_SigQuality;
    eQualB      : E_SigQuality;
    rDevMax     : REAL := 2.0;      // engineering units
    tDevTime    : TIME := T#5s;
    xSelectHigh : BOOL;             // on deviation select the higher (TRUE) or lower (FALSE) value
    xReset      : BOOL;
    rSubstitute : REAL;
END_VAR
VAR_OUTPUT
    rValue      : REAL;
    eQuality    : E_SigQuality;
    xDeviation  : BOOL;
    xDegraded   : BOOL;
END_VAR
VAR
    tonDev  : TON;
    rtReset : R_TRIG;
    xGoodA  : BOOL;
    xGoodB  : BOOL;
END_VAR

xGoodA := (eQualA = E_SigQuality.GOOD);
xGoodB := (eQualB = E_SigQuality.GOOD);
rtReset(CLK := xReset);

tonDev(IN := xGoodA AND xGoodB AND (ABS(rA - rB) > rDevMax), PT := tDevTime);
IF tonDev.Q THEN
    xDeviation := TRUE;
END_IF
IF rtReset.Q AND (ABS(rA - rB) <= rDevMax) THEN
    xDeviation := FALSE;
END_IF

xDegraded := xGoodA XOR xGoodB;

IF xGoodA AND xGoodB THEN
    IF xDeviation THEN
        // Cannot know which sensor is right: choose the conservative direction
        IF xSelectHigh THEN
            rValue := MAX(rA, rB);
        ELSE
            rValue := MIN(rA, rB);
        END_IF
        eQuality := E_SigQuality.UNCERTAIN;
    ELSE
        rValue   := (rA + rB) / 2.0;
        eQuality := E_SigQuality.GOOD;
    END_IF
ELSIF xGoodA THEN
    rValue   := rA;
    eQuality := E_SigQuality.UNCERTAIN;          // degraded: single sensor
ELSIF xGoodB THEN
    rValue   := rB;
    eQuality := E_SigQuality.UNCERTAIN;
ELSE
    rValue   := rSubstitute;
    eQuality := E_SigQuality.BAD;
END_IF
```

#### Median Selection for Three Sensors

```iecst
FUNCTION F_Median3 : REAL
VAR_INPUT
    rA : REAL;
    rB : REAL;
    rC : REAL;
END_VAR

IF ((rA >= rB) AND (rA <= rC)) OR ((rA <= rB) AND (rA >= rC)) THEN
    F_Median3 := rA;
ELSIF ((rB >= rA) AND (rB <= rC)) OR ((rB <= rA) AND (rB >= rC)) THEN
    F_Median3 := rB;
ELSE
    F_Median3 := rC;
END_IF
```

To isolate the faulty sensor in a 2oo3 arrangement, compare each sensor with the median and flag any whose deviation exceeds the tolerance for a qualification time.

#### Dual-Channel Digital Input Monitor

```iecst
FUNCTION_BLOCK FB_DualChannelDI
VAR_INPUT
    xCh1         : BOOL;
    xCh2         : BOOL;
    xAntivalent  : BOOL;                 // TRUE if channel 2 is wired complementary
    tDiscrepancy : TIME := T#100ms;
    xReset       : BOOL;
END_VAR
VAR_OUTPUT
    xValue       : BOOL;                 // TRUE = both channels agree on the healthy state
    xFault       : BOOL;
END_VAR
VAR
    xCh2Norm     : BOOL;
    xMismatch    : BOOL;
    tonDisc      : TON;
    rtReset      : R_TRIG;
END_VAR

IF xAntivalent THEN
    xCh2Norm := NOT xCh2;
ELSE
    xCh2Norm := xCh2;
END_IF

xMismatch := (xCh1 <> xCh2Norm);
tonDisc(IN := xMismatch, PT := tDiscrepancy);
rtReset(CLK := xReset);

IF tonDisc.Q THEN
    xFault := TRUE;
END_IF
// Reset only when channels agree AND both are in the safe (FALSE) state
IF rtReset.Q AND (NOT xMismatch) AND (NOT xCh1) THEN
    xFault := FALSE;
END_IF

// Fail-safe output: TRUE only if both channels agree on TRUE and no fault is latched
xValue := xCh1 AND xCh2Norm AND (NOT xFault);
```

#### Valve Feedback Plausibility

```iecst
FUNCTION_BLOCK FB_ValveFeedbackCheck
VAR_INPUT
    xCmdOpen  : BOOL;
    xLsOpen   : BOOL;
    xLsClosed : BOOL;
    tTravel   : TIME := T#8s;
    xReset    : BOOL;
END_VAR
VAR_OUTPUT
    xFault    : BOOL;
    wCode     : WORD;
END_VAR
VAR
    tonOpen   : TON;
    tonClose  : TON;
    rtReset   : R_TRIG;
    wInst     : WORD;
END_VAR

wInst := 16#0000;

IF xLsOpen AND xLsClosed THEN
    wInst := wInst OR 16#0001;            // impossible combination
END_IF

tonOpen (IN := xCmdOpen AND (NOT xLsOpen),         PT := tTravel);
tonClose(IN := (NOT xCmdOpen) AND (NOT xLsClosed), PT := tTravel);

IF tonOpen.Q  THEN wInst := wInst OR 16#0002; END_IF   // failed to open
IF tonClose.Q THEN wInst := wInst OR 16#0004; END_IF   // failed to close

rtReset(CLK := xReset);
IF wInst <> 16#0000 THEN
    xFault := TRUE;
    wCode  := wCode OR wInst;
END_IF
IF rtReset.Q AND (wInst = 16#0000) THEN
    xFault := FALSE;
    wCode  := 16#0000;
END_IF
```

#### Analytical Cross-Check Snippet

```iecst
// Pump commanded on and speed feedback above threshold, but no flow for 10 s
tonNoFlow(IN := xPumpRunning AND (rFlow < rFlowMin), PT := T#10s);

// Pump stopped but flow above noise floor for 10 s (offset, drift, back-flow)
tonFalseFlow(IN := (NOT xPumpRunning) AND (rFlow > rFlowNoiseFloor), PT := T#10s);

xFlowPlausibilityAlarm := tonNoFlow.Q OR tonFalseFlow.Q;
```

Classify this alarm as "flow reading inconsistent with pump state (check sensor, valves, pump)" instead of declaring the transmitter faulty.

**Example**

A level measurement uses two transmitters with a validator on each, followed by a comparison block:

```iecst
PROGRAM PRG_TankLevel
VAR
    stCfgLT      : ST_AnalogCfg;
    fbLT101A     : FB_AnalogValidator;
    fbLT101B     : FB_AnalogValidator;
    fbLT101      : FB_DualSensorCompare;
    iLT101A_Raw  AT %IW0 : INT;
    iLT101B_Raw  AT %IW2 : INT;
    xFillOrDrain : BOOL;       // process-active qualifier
    xAlarmReset  : BOOL;
END_VAR

fbLT101A(iRaw := iLT101A_Raw, stCfg := stCfgLT,
         xProcessActive := xFillOrDrain, xReset := xAlarmReset);
fbLT101B(iRaw := iLT101B_Raw, stCfg := stCfgLT,
         xProcessActive := xFillOrDrain, xReset := xAlarmReset);

fbLT101(rA := fbLT101A.rValue, rB := fbLT101B.rValue,
        eQualA := fbLT101A.eQuality, eQualB := fbLT101B.eQuality,
        rDevMax := 2.0, tDevTime := T#5s,
        xSelectHigh := TRUE,        // overfill protection: assume the higher level
        xReset := xAlarmReset, rSubstitute := 100.0);

// Downstream logic uses fbLT101.rValue and checks fbLT101.eQuality before acting
```

**Output**

An illustrative sequence (values are example figures, not measured data) for the two-transmitter example:

| Time | LT101A raw | LT101B raw | A scaled (%) | B scaled (%) | A quality | A fault code | Combined value (%) | Combined quality |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 0 s | 13824 | 13900 | 50.00 | 50.27 | GOOD | 16#0000 | 50.14 | GOOD |
| 10 s (wire break on A) | 32767 | 13920 | 118.51 | 50.35 | BAD | 16#0006 | 50.35 (B only) | UNCERTAIN (degraded) |
| 40 s (reset pressed, wire still broken) | 32767 | 13915 | 118.51 | 50.33 | BAD | 16#0006 (latched) | 50.33 | UNCERTAIN (degraded) |
| 60 s (wire repaired, reset pressed) | 13950 | 13930 | 50.45 | 50.38 | GOOD | 16#0000 | 50.42 | GOOD |

Fault code 16#0006 combines the overflow flag (16#0002) and the out-of-plausible-range flag (16#0004). Exact behaviour depends on the module's wire-break encoding and the configured limits.

---

### HMI, Alarming and Diagnostic Exposure

- **Show quality on the HMI.** Operators should be able to see when a value is UNCERTAIN or BAD (for example a distinct colour or symbol), and the displayed value should not look healthy when it is a substitute.
- **Expose the fault code** as a structured word or bit set so maintenance can see the exact cause (wire break, range, rate, stuck, deviation).
- **Separate diagnostic alarms from process alarms.** An instrument fault is a different event from a high-level alarm, and a dedicated diagnostic category helps prioritization.
- **Suppress consequential alarms.** When an input is BAD, suppress or flag process alarms derived from it so the operator is not flooded with misleading alarms. Use first-out indication where several faults cascade.
- **Time-stamp and log** fault onset, reset, and bypass events for troubleshooting and audit.
- **Map to NE107-style categories** (Failure, Function check, Out of specification, Maintenance required) for consistent presentation across devices.

---

### Bypass, Override and Maintenance Handling

Bypassing a sensor (for calibration or after a failure) is necessary but dangerous. Good practice:

1. Require authorization (access level or key switch) to enable a bypass.
2. Make the bypass visible on the HMI with a persistent indicator.
3. Apply a **timeout** so the bypass cannot remain active indefinitely without re-authorization.
4. Keep diagnostics running during a bypass so that the underlying fault remains visible.
5. Log activation, operator and duration.
6. For safety-instrumented functions, handle bypasses under a documented management-of-change and compensating-measures procedure (see IEC 61511 for process-industry requirements).
7. Do not use forcing of I/O as a substitute for a controlled bypass, since a forced value silently defeats validation and may be forgotten.

---

### Commissioning and Testing

Validation logic must be proven by deliberately injecting faults. A loop calibrator or signal simulator allows safe fault injection.

| Test | Method | Expected result |
| --- | --- | --- |
| Wire break | Disconnect the signal wire | Hard fault immediately, quality BAD, alarm, fail action |
| Short circuit | Short the loop or simulate high current | Fault, quality BAD |
| Underrange / overrange | Inject 3.7 mA and 20.8 mA | Quality UNCERTAIN, warning |
| Failure level | Inject 3.5 mA and 21.5 mA | Quality BAD |
| Spike | Step the simulator rapidly | Rate violation after the sample interval, response per design |
| Stuck signal | Hold a constant value while the process is active | Stuck fault after the stuck time |
| Redundant deviation | Offset one transmitter by more than the tolerance | Deviation alarm after the delay, conservative selection |
| Single sensor loss | Fail one of two transmitters | Degraded state, other sensor used, alarm |
| Dual-channel mismatch | Open one channel only | Discrepancy fault after the discrepancy time |
| Reset behaviour | Press reset with the fault still present, then cleared | No reset while faulty, reset when healthy |
| Power-up | Cycle PLC and I/O power | No false trips from startup transients, correct initial quality |
| Communication loss | Remove a fieldbus device | Station failure detected, quality BAD |
| Bypass | Activate and let the timeout expire | Bypass visible, expires as configured |

Also document each setpoint (limits, delays, tolerances) together with its rationale, and re-test after any program, firmware or hardware change.

---

### Common Pitfalls and Best Practices

**Pitfalls**

- Filtering before validating, so noise and spikes never reach the checks.
- Using substitute values silently, so the process runs on invented data without anyone knowing.
- Holding the last value indefinitely, which turns a measurement into a stale constant.
- Setting rate or stuck limits without real process data, causing nuisance trips or missed faults.
- Placing redundant sensors on the same module, supply or cable, creating a common-cause failure.
- Ignoring startup behaviour. Modules and distributed I/O stations may deliver zero or invalid values at power-up until the first valid conversion, and some analyzers need warm-up time.
- Relying on a single raw threshold that ignores vendor-specific wire-break encoding.
- Auto-resetting latched faults, which hides intermittent problems.
- Treating ambiguous cross-checks as definitive sensor faults.
- Using standard PLC logic to claim safety integrity without certified hardware and analysis.

**Best practices**

- Design a common validated-signal interface (value, quality, fault code) and reuse it for every analog input.
- Keep thresholds, delays and fail actions in a configuration structure so they are visible and testable.
- Start with module diagnostics and NE43/NE107 conventions before adding custom logic.
- Choose fail actions based on the hazard analysis, not convenience.
- Tune thresholds using recorded plant data, and review them after process or equipment changes.
- Provide maintenance with enough diagnostic detail to find the cause quickly.
- Test every detection path with injected faults, and retest after changes.

---

### Vendor Implementation Notes

The following notes are general orientation. Verify exact names, bit positions and behaviour in the documentation for the specific module and firmware revision.

- **Siemens (S7-1200/1500, TIA Portal):** Analog modules offer parameters for wire-break and overflow/underflow diagnostics and deliver values in the 0–27648 nominal range with overshoot headroom. Diagnostic interrupts and distributed I/O status information (such as device and module states) can be evaluated in the program. Module value-status (quality information) can be enabled on supported modules.
- **Rockwell Automation (Logix, Studio 5000):** Analog input modules typically expose per-channel status such as underrange, overrange, rate alarm and fault bits in the module tag structure, and communication faults are reported through module fault data. Tag names and available features vary by module family.
- **CODESYS-based controllers:** Diagnostics depend on the fieldbus or I/O driver, and IEC 61131-3 library blocks for scaling and monitoring are common. Verify enumeration and `TIME` conversion behaviour for the specific runtime.
- **Beckhoff (TwinCAT, EtherCAT terminals):** Analog terminals typically provide process-data bits such as underrange, overrange, error and a process-data state indicator, plus a toggle bit on some terminals for updated-data detection.
- **Safety PLCs:** Safety-rated analog and digital input modules have built-in discrepancy and plausibility handling configured through the safety engineering tool. Use these instead of reimplementing the checks in standard logic.

---

### Conclusion

**Conclusion**

Input plausibility and sensor validation turn raw electrical signals into trustworthy process information. An effective design layers hardware diagnostics (live-zero and NE43 thresholds, wire-break and status bits), software checks (range, rate of change, stuck signal, noise), redundancy and analytical cross-checks, and well-defined fault qualification, latching, quality propagation and fail actions. The checks must be tuned with real process knowledge, exposed clearly to operators and maintenance, protected by controlled bypass procedures, and proven through fault-injection testing. Where a failure could cause serious harm, the validation must be implemented with certified safety components and analyzed against the relevant functional-safety standards.

**Related Topics**

- Analog signal scaling and engineering-unit conversion
- Alarm management and first-out annunciation
- Diagnostic buffers, module diagnostics and OB-style fault handlers
- Fail-safe design and safe-state definition
- Redundant PLC and I/O architectures
- Functional safety (IEC 61508, IEC 61511, ISO 13849-1) and safety-rated I/O
- Watchdog timers and communication loss handling
- PID loop behaviour on bad input quality (manual fallback, anti-windup)
- Sensor calibration, proof testing and drift monitoring
- Condition monitoring and predictive maintenance using diagnostic data
- Fieldbus and smart-instrument diagnostics (HART, PROFIBUS PA, IO-Link, PROFINET)
## Signal Quality and Validity Flags

### Overview

A **signal quality flag** (also called a validity flag, status bit, or quality code) is a piece of metadata that travels with an analog value and states how far that value can be trusted. An engineering-unit number such as `47.3` is meaningless to downstream logic unless the program also knows whether it comes from a healthy sensor, a broken wire, a saturated input, a stale communication link, or an operator override.

Without quality information, a PLC cannot distinguish between "the tank is empty" and "the level transmitter wire is broken," because both can produce the same raw value. Quality flags let control logic, alarm systems, interlocks, totalizers, and HMIs react appropriately to bad data rather than acting on it.

Typical consumers of quality information:

| Consumer | Behavior Driven by Quality |
| --- | --- |
| PID controller | Switch to manual, freeze the output, or hold the integral term |
| Totalizer | Stop accumulating, or flag the total as estimated |
| Interlock / permissive | Force a safe state or trip on bad input |
| Alarm system | Raise an instrument-fault alarm, suppress nuisance process alarms |
| HMI / SCADA | Show a bad-data color, a question mark, or a hash pattern |
| Historian | Store the quality with each sample so reports can exclude bad data |
| Voting logic (2oo3) | Exclude the invalid channel from the vote |

### Sources of Invalid Data

| Source | Typical Cause | Typical Detection Method |
| --- | --- | --- |
| Wire break (open circuit) | Loose terminal, cut cable, sensor disconnected | 4–20 mA loop below about 3.6 mA; module diagnostic |
| Short circuit | Damaged cable, water ingress | Current above the over-range limit; module diagnostic |
| Under-range / over-range | Process outside the measurement span, sensor failure | Raw count or scaled value beyond the limits |
| Module or channel fault | Failed ADC, missing field supply, disabled channel | Module diagnostic bits, diagnostic interrupts |
| Communication loss | Fieldbus, Modbus, or wireless link failure | Watchdog, timeout, heartbeat or sequence counter |
| Stale data | Value not refreshed though the link looks alive | Update counter that does not change; timestamp age |
| Frozen or stuck signal | Failed transmitter outputting a constant value | No-change detection over a time window |
| Noise or spikes | EMI, ground loops | Rate-of-change check, filtering, deviation check |
| Out-of-calibration or unplausible | Drift, wrong scaling, process condition | Cross-check against redundant or related measurement |
| Manual override or simulation | Operator substitution, forced input, maintenance | Override flag, simulation flag |
| Startup / initialization | Sensor warming up, not yet stable | Initialization timer, device status |

The exact diagnostic capability depends on the input module, transmitter type, and protocol. Many basic analog input modules offer only limited diagnostics, so verify what your hardware actually provides.

### Detecting Faults in Analog Signals

#### Live-Zero Principle

Using 4–20 mA instead of 0–20 mA is a **live-zero** scheme. The lowest valid measurement is 4 mA, so a current near 0 mA cannot be a legitimate process value and indicates an open circuit or a dead transmitter.

NAMUR NE43 is a widely referenced recommendation for transmitter failure signaling. It defines the usable measurement range as roughly 3.8 to 20.5 mA, and failure signals below 3.6 mA or above 21 mA. Many field devices can be configured to drive their output to one of these failure levels (fail-low or fail-high) when they detect an internal fault. Vendor implementations differ, so confirm the settings of the specific device.

The signal bands are shown below.

(svg_diagram) The figure shows the 4–20 mA loop current divided into failure, saturation, and measurement regions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" width="700" height="260" role="img" font-family="sans-serif">
<title>NAMUR NE43 Current Bands (svg_diagram)</title>
<text x="350" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">NAMUR NE43 Current Bands (svg_diagram)</text>
<rect x="40" y="80" width="90" height="60" fill="#d9534f" fill-opacity="0.35" stroke="#d9534f" />
<rect x="130" y="80" width="40" height="60" fill="#f0ad4e" fill-opacity="0.35" stroke="#f0ad4e" />
<rect x="170" y="80" width="390" height="60" fill="#5cb85c" fill-opacity="0.3" stroke="#5cb85c" />
<rect x="560" y="80" width="40" height="60" fill="#f0ad4e" fill-opacity="0.35" stroke="#f0ad4e" />
<rect x="600" y="80" width="60" height="60" fill="#d9534f" fill-opacity="0.35" stroke="#d9534f" />
<text x="85" y="115" text-anchor="middle" font-size="12" fill="currentColor">Fail-low</text>
<text x="150" y="115" text-anchor="middle" font-size="10" fill="currentColor">Sat.</text>
<text x="365" y="115" text-anchor="middle" font-size="14" fill="currentColor">Valid measurement range</text>
<text x="580" y="115" text-anchor="middle" font-size="10" fill="currentColor">Sat.</text>
<text x="630" y="115" text-anchor="middle" font-size="12" fill="currentColor">Fail-high</text>
<line x1="40" y1="150" x2="660" y2="150" stroke="currentColor" stroke-width="1" />
<line x1="130" y1="145" x2="130" y2="160" stroke="currentColor" />
<line x1="170" y1="145" x2="170" y2="160" stroke="currentColor" />
<line x1="560" y1="145" x2="560" y2="160" stroke="currentColor" />
<line x1="600" y1="145" x2="600" y2="160" stroke="currentColor" />
<text x="130" y="178" text-anchor="middle" font-size="11" fill="currentColor">3.6 mA</text>
<text x="170" y="196" text-anchor="middle" font-size="11" fill="currentColor">3.8 mA</text>
<text x="560" y="178" text-anchor="middle" font-size="11" fill="currentColor">20.5 mA</text>
<text x="600" y="196" text-anchor="middle" font-size="11" fill="currentColor">21 mA</text>
<text x="40" y="178" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<text x="350" y="236" text-anchor="middle" font-size="12" fill="currentColor">Loop current (4 mA = 0% span, 20 mA = 100% span)</text>
</svg>

#### Raw-Count Window Checking

For modules that return integer counts instead of current, the same thresholds are applied to the raw value. On many Siemens-style modules, 4–20 mA maps to 0–27648 counts, with underflow typically signaled below about −4864 and overflow above about 32511. Other manufacturers use different representations, such as 0–32767, 0–65535, or direct engineering units, so always take the limits from the module documentation.

**Example:** Raw-count thresholds for a 4–20 mA input on a module using 0–27648 counts for the nominal range:

| Condition | Raw Count Range (example) | Interpretation |
| --- | --- | --- |
| Wire break / severe under-range | Below −1000 (approx. 3.2 mA) | Invalid, hard fault |
| Soft under-range | −1000 to −1 | Questionable, possible sensor fault or out of range |
| Valid | 0 to 27648 | Good |
| Soft over-range | 27649 to 29000 | Questionable, saturated or above range |
| Hard over-range | Above 29000 | Invalid, hard fault |

The thresholds above are illustrative. Choose actual values from the transmitter specification (for example, NE43 limits) and the module's behavior.

#### Rate-of-Change Check

A physical process variable cannot change faster than its physics allows. A tank-temperature signal that jumps by 80 °C in one scan is more likely noise or a fault than reality.

$$\left|\frac{dx}{dt}\right| \approx \frac{|x_k - x_{k-1}|}{\Delta t} > R_{max} \Rightarrow \text{suspect}$$

The maximum credible rate $R_{max}$ comes from process knowledge. Setting it too low causes false rejections during legitimate transients, and setting it too high lets spikes through.

#### Frozen-Signal (Stuck) Detection

Real measurements carry a small amount of noise. A value that does not change at all over a long time window, even by one count, can indicate a failed transmitter or a stale data source. The detection compares the value over a defined time window and flags the signal if variation is below a minimal deadband.

Caution: a legitimately steady process (for example, a level in a full tank held by an overflow, or a digital-quantized instrument) can trigger a false positive, so set the window and deadband with process behavior in mind.

#### Redundancy and Deviation Checks

With two or more measurements of the same variable, compare them:

$$|x_A - x_B| > \Delta_{max} \Rightarrow \text{deviation alarm, quality = uncertain}$$

With three channels, a 2oo3 median selection tolerates one failure. Safety applications use certified function blocks and safety-rated I/O for this purpose, not general-purpose logic.

### Quality Representation Models

#### Simple Boolean Flag

The most basic model carries a single `Valid` bit per signal. It is easy to implement, but it cannot express nuance such as "the value is questionable but usable."

#### Multi-State Quality

Industrial systems commonly use three primary categories, which are described in the OPC UA StatusCode model and the earlier OPC DA quality model:

| Category | Meaning | Typical Handling |
| --- | --- | --- |
| **Good** | The value is reliable | Use normally |
| **Uncertain** | The value may be usable but its reliability is reduced | Use with caution; may trigger a warning |
| **Bad** | The value is not reliable | Do not use; apply fallback |

Sub-statuses refine each category, for example "Bad – sensor failure," "Bad – communication failure," "Uncertain – last usable value," "Uncertain – substituted value," or "Good – local override."

In OPC UA, quality is carried in the most significant bits of a 32-bit `StatusCode`, where the top two bits distinguish good, uncertain, and bad. Details of the full bit layout are defined in the OPC UA specification and should be checked there for exact sub-codes.

#### Bit-Field Status Word

A compact and widely used approach is a status word in which each bit has a defined meaning. This approach is easy to expose over fieldbus and simple to test in logic.

**Example:** A 16-bit quality word:

| Bit | Name | Meaning |
| --- | --- | --- |
| 0 | `Valid` | Overall value usable (derived) |
| 1 | `WireBreak` | Loop current below the fail-low threshold |
| 2 | `ShortCircuit` | Loop current above the fail-high threshold |
| 3 | `UnderRange` | Value below the engineering minimum |
| 4 | `OverRange` | Value above the engineering maximum |
| 5 | `ModuleFault` | Module or channel diagnostic active |
| 6 | `CommFault` | Communication or heartbeat timeout |
| 7 | `Stale` | Data not refreshed within the allowed age |
| 8 | `Frozen` | No variation within the stuck-detection window |
| 9 | `RateFault` | Rate-of-change limit exceeded |
| 10 | `Deviation` | Redundant channels disagree |
| 11 | `Substituted` | Value replaced by fallback |
| 12 | `Override` | Operator manual override active |
| 13 | `Simulated` | Value from simulation or forced input |
| 14 | `Initializing` | Warm-up or startup delay active |
| 15 | `Reserved` | Reserved |

#### Structured Data Type

A user-defined type (UDT, structure) bundles the value with its quality. Passing the whole structure between blocks keeps value and quality together so they cannot be separated by accident.

```mermaid
classDiagram
    class AnalogSignal {
        +REAL rValue
        +REAL rRaw
        +BOOL bValid
        +UINT uiQualityCode
        +WORD wStatusBits
        +TIME tAge
        +BOOL bSubstituted
    }
    class QualityLimits {
        +REAL rMinEng
        +REAL rMaxEng
        +REAL rMaxRate
        +TIME tMaxAge
        +TIME tFrozenWindow
        +REAL rFrozenDeadband
    }
    AnalogSignal --> QualityLimits : validated against
```

### Quality Derivation Pipeline

Quality evaluation sits between the raw input and every consumer of the value. The check order matters: communication and module diagnostics come first, because later numeric checks on a value that never arrived are meaningless.

```mermaid
flowchart TD
    A["Raw input / fieldbus value"] --> B["Module and channel diagnostics"]
    B --> C["Communication health: heartbeat, timeout, age"]
    C --> D["Raw range check: wire break, short, over-range"]
    D --> E["Scale to engineering units"]
    E --> F["Engineering range check"]
    F --> G["Rate-of-change check"]
    G --> H["Frozen-signal check"]
    H --> I["Redundancy / deviation check"]
    I --> J["Combine flags into quality code"]
    J --> K{"Quality"}
    K -->|"Good"| L["Pass value through"]
    K -->|"Uncertain"| M["Pass value with warning flag"]
    K -->|"Bad"| N["Apply fallback strategy"]
    L --> O["Controllers, totalizers, alarms, HMI"]
    M --> O
    N --> O
```

### Debounce and Latching of Quality Flags

A single bad scan caused by an electrical transient should not necessarily trip an interlock, and a flag that flickers between good and bad creates alarm chatter. Common conditioning techniques:

| Technique | Description | Use |
| --- | --- | --- |
| **On-delay (qualification time)** | A fault must persist for $t_{on}$ before the flag sets | Reject brief transients |
| **Off-delay (recovery time)** | The condition must be clear for $t_{off}$ before the flag clears | Avoid chatter during recovery |
| **Latching** | Flag stays set until an operator acknowledges or resets | Critical faults requiring investigation |
| **Hysteresis** | Different thresholds for setting and clearing | Prevent oscillation near a limit |
| **Counted faults** | Flag sets after $n$ bad scans in a window | Statistical filtering |

Trade-off: longer qualification times reduce nuisance faults but delay the reaction to real failures. For safety functions, the allowable detection time is derived from the process safety time, and it must not be extended by convenience filtering.

### Fallback (Failsafe) Strategies

When quality is Bad, the logic must choose a defined behavior. The right choice is **process-specific**, and the decision belongs in the design documentation and risk assessment.

| Strategy | Description | Typical Use | Risk |
| --- | --- | --- | --- |
| **Hold last good value (LGV)** | Freeze the output at the last valid sample | Short dropouts on slow processes | Value becomes stale; limit the hold time |
| **Substitute a safe default** | Use a configured constant | Non-critical inputs with a known safe value | May mask a real condition |
| **Substitute a calculated value** | Use a model or redundant sensor | High-availability loops | Model error |
| **Fail to safe state** | Trip or shut down the equipment | Safety interlocks | Process interruption |
| **Switch controller to manual** | Freeze PID output or use a preset output | Control loops | Operator must intervene |
| **Degrade gracefully** | Reduce functionality but keep running | Non-critical features | Complexity |
| **Alarm only** | Annunciate but take no automatic action | Monitoring points | Relies on operator response |

The three practical guidelines are:

1. Limit the duration for which a held or substituted value may be used, and escalate after a timeout.
2. Mark any substituted value with the `Substituted` flag so downstream logic and reports can see that it is not a real measurement.
3. Choose the failure direction (fail-open, fail-closed, fail-high, fail-low) according to the process hazard, for example, a low-level interlock should usually treat a bad level signal as "low," not "normal."

### Propagation Through Calculations

Quality must propagate. If a derived value uses several inputs, its quality is normally the **worst** of the input qualities:

$$Q_{out} = \min(Q_{in,1},\, Q_{in,2},\, \dots,\, Q_{in,n})$$

where the ordering is Good > Uncertain > Bad.

**Example:** A mass-flow calculation $\dot{m} = \rho \cdot Q_v$ uses a density input (Good) and a volumetric-flow input (Bad). The calculated mass flow has Bad quality.

Rules for propagation:

- A calculation block output inherits the worst input quality by default.
- Constants and configuration parameters count as Good.
- Where a calculation can tolerate a missing input (for example, using a default temperature for compensation), it should lower the quality to Uncertain rather than leaving it Good.
- Aggregations (averages over several sensors) can keep a Good output when enough valid inputs remain. The number of valid inputs required should be explicit.

### Implementation in Structured Text

**Example: Analog input validator with raw-range, rate, and frozen checks**

```iecst
FUNCTION_BLOCK FB_AnalogValidator
VAR_INPUT
    iRaw          : INT;       // Raw counts from the module
    bModuleFault  : BOOL;      // Module/channel diagnostic bit
    rEngMin       : REAL;      // Engineering value at 0% span
    rEngMax       : REAL;      // Engineering value at 100% span
    iRawMin       : INT := 0;       // Raw counts at 0% span
    iRawMax       : INT := 27648;   // Raw counts at 100% span
    iRawFailLow   : INT := -1000;   // Below = wire break
    iRawFailHigh  : INT := 29000;   // Above = hard over-range
    rMaxRate      : REAL := 100.0;  // Max credible rate, EU per second
    rDt_s         : REAL := 0.1;    // Task period in seconds
    tOnDelay      : TIME := T#500MS;
    tFrozenWindow : TIME := T#60S;
    rFrozenBand   : REAL := 0.001;  // Min variation in EU
    bResetLatch   : BOOL;
END_VAR
VAR_OUTPUT
    rValue        : REAL;      // Scaled value (last good if bad)
    bValid        : BOOL;
    wStatus       : WORD;
END_VAR
VAR
    rScaled       : REAL;
    rPrev         : REAL;
    rRef          : REAL;      // Reference for frozen window
    bPrimed       : BOOL;
    bWireBreak    : BOOL;
    bOverRange    : BOOL;
    bUnderRange   : BOOL;
    bRateFault    : BOOL;
    bFrozen       : BOOL;
    tonBreak      : TON;
    tonFrozen     : TON;
    rRate         : REAL;
    rLastGood     : REAL;
    bHardFault    : BOOL;
    bFaultLatched : BOOL;
END_VAR

// --- Raw-level faults ---
tonBreak(IN := (iRaw < iRawFailLow) OR (iRaw > iRawFailHigh), PT := tOnDelay);
bWireBreak := tonBreak.Q;

// --- Scale (guard against divide by zero in configuration) ---
IF iRawMax <> iRawMin THEN
    rScaled := rEngMin + (INT_TO_REAL(iRaw - iRawMin) / INT_TO_REAL(iRawMax - iRawMin))
                         * (rEngMax - rEngMin);
END_IF;

// --- Soft range checks (engineering units) ---
bUnderRange := rScaled < rEngMin;
bOverRange  := rScaled > rEngMax;

// --- Rate-of-change check (skipped on the first execution) ---
IF bPrimed AND (rDt_s > 0.0) THEN
    rRate := ABS(rScaled - rPrev) / rDt_s;
    bRateFault := rRate > rMaxRate;
ELSE
    bRateFault := FALSE;
END_IF;
rPrev := rScaled;
bPrimed := TRUE;

// --- Frozen-signal check: restart the timer whenever the value leaves the band ---
IF ABS(rScaled - rRef) > rFrozenBand THEN
    rRef := rScaled;
    tonFrozen(IN := FALSE, PT := tFrozenWindow);
END_IF;
tonFrozen(IN := TRUE, PT := tFrozenWindow);
bFrozen := tonFrozen.Q;

// --- Combine ---
bHardFault := bWireBreak OR bModuleFault;
IF bHardFault THEN
    bFaultLatched := TRUE;
END_IF;
IF bResetLatch AND NOT bHardFault THEN
    bFaultLatched := FALSE;
END_IF;

bValid := NOT (bHardFault OR bFaultLatched OR bRateFault);

// --- Output: pass good values, hold last good otherwise ---
IF bValid THEN
    rLastGood := rScaled;
END_IF;
rValue := rLastGood;

// --- Status word ---
wStatus := 0;
IF bValid        THEN wStatus := wStatus OR 16#0001; END_IF;
IF bWireBreak    THEN wStatus := wStatus OR 16#0002; END_IF;
IF bUnderRange   THEN wStatus := wStatus OR 16#0008; END_IF;
IF bOverRange    THEN wStatus := wStatus OR 16#0010; END_IF;
IF bModuleFault  THEN wStatus := wStatus OR 16#0020; END_IF;
IF bFrozen       THEN wStatus := wStatus OR 16#0100; END_IF;
IF bRateFault    THEN wStatus := wStatus OR 16#0200; END_IF;
```

Note: Timer-instance calling conventions (calling a `TON` once per scan versus twice) and bitwise operators on `WORD` vary slightly between platforms. Check the target's IEC 61131-3 implementation. In the frozen-detection logic above, the timer is re-armed through a reset call followed by a normal call; on some platforms, a cleaner approach is to drive `IN` with a single boolean expression.

**Example: Communication watchdog for a fieldbus or Modbus value**

```iecst
FUNCTION_BLOCK FB_CommWatchdog
VAR_INPUT
    udiHeartbeat : UDINT;     // Counter or sequence number incremented by the remote device
    tMaxAge      : TIME := T#2S;
END_VAR
VAR_OUTPUT
    bCommOk      : BOOL;
END_VAR
VAR
    udiPrev      : UDINT;
    tonAge       : TON;
    bChanged     : BOOL;
END_VAR

bChanged := (udiHeartbeat <> udiPrev);
udiPrev := udiHeartbeat;

// Timer runs while the heartbeat is NOT changing; any change resets it
tonAge(IN := NOT bChanged, PT := tMaxAge);
bCommOk := NOT tonAge.Q;
```

If the remote device does not provide a heartbeat, an alternative is to monitor the communication driver's connection status bit together with a timeout on the last successful transaction.

**Example: Controller reaction to quality**

```iecst
// Auto/manual switching based on PV quality
IF NOT stPV.bValid THEN
    bForceManual := TRUE;
    rOutputHold  := rLastOutput;    // Hold output, or use configured safe output
    bAlarmPVFail := TRUE;
ELSIF bOperatorAckPVOk AND stPV.bValid THEN
    bForceManual := FALSE;          // Return to auto only on operator acknowledgment
    bAlarmPVFail := FALSE;
END_IF;
```

Returning to automatic mode only after operator acknowledgment (and ideally through a bumpless transfer) avoids sudden output steps when the signal recovers.

**Example: Totalizer gated by quality**

```iecst
fbTot(
    bEnable     := bBatchRunning AND stFlow.bValid,
    bSignalGood := stFlow.bValid,
    rRate       := stFlow.rValue,
    ...
);
bTotalEstimated := bBatchRunning AND NOT stFlow.bValid;
```

**Example: 2oo3 median selection with quality exclusion**

```iecst
// Count valid channels
iValidCount := BOOL_TO_INT(bValidA) + BOOL_TO_INT(bValidB) + BOOL_TO_INT(bValidC);

CASE iValidCount OF
    3: // Median of three
        rSel := MAX(MIN(rA, rB), MIN(MAX(rA, rB), rC));
        eQuality := Good;
    2: // Average of the two valid channels
        IF bValidA AND bValidB THEN rSel := (rA + rB) / 2.0;
        ELSIF bValidA AND bValidC THEN rSel := (rA + rC) / 2.0;
        ELSE rSel := (rB + rC) / 2.0;
        END_IF;
        eQuality := Uncertain;     // Redundancy degraded
    1: // Single valid channel
        IF bValidA THEN rSel := rA;
        ELSIF bValidB THEN rSel := rB;
        ELSE rSel := rC;
        END_IF;
        eQuality := Uncertain;
    ELSE
        eQuality := Bad;           // No valid channels, apply failsafe
END_CASE;
```

This is a general-purpose illustration. A safety function requires a certified safety controller and function blocks, and the exact voting and degradation rules must come from the safety requirements specification.

### Platform Mechanisms

Quality-related features differ by platform. The table lists commonly encountered mechanisms. Verify specifics in the vendor documentation of your hardware and software version.

| Platform Area | Typical Mechanism | Notes |
| --- | --- | --- |
| Siemens S7 analog modules | Diagnostics (wire break, underflow, overflow) through module parameters and diagnostic interrupts; overflow/underflow values in the raw data | Wire-break detection often must be enabled in the channel parameters |
| Rockwell Logix analog modules | Per-channel fault, underrange, and overrange status bits in the module tag; alarm fields | Names and layout depend on the module family |
| IEC 61131-3 / CODESYS-based | Diagnostic function blocks and I/O configuration status; user-defined structures | Varies by runtime and hardware vendor |
| HART devices | Device status bytes and extended device status, plus field-device diagnostics | Requires HART-capable I/O or a HART multiplexer |
| PROFIBUS PA / PROFINET / FOUNDATION Fieldbus | Process value accompanied by a status byte, with quality (good, uncertain, bad) and sub-status | The status is delivered with the value in cyclic data |
| OPC UA | `StatusCode` with every `DataValue` | Good, Uncertain, Bad plus sub-codes and optional limit bits |
| Modbus | No built-in quality; must be built from timeouts, exception codes, and heartbeat registers | Define a convention for a status register |

**Example:** PROFIBUS PA and PROFINET PA profile devices transmit the measured value as a floating-point number followed by a one-byte status. The upper bits indicate the quality class (bad, uncertain, good), and the remaining bits give sub-status and limit information. Consult the device's profile documentation for the exact bit meanings.

### Alarming and Diagnostic Design

Quality faults should be separated from process alarms:

- **Instrument-fault alarm vs. process alarm:** A bad-quality signal should raise a single instrument-fault alarm and suppress the process alarms derived from that signal (such as high and low limits), because those limits are meaningless on bad data. Failing to do so causes alarm floods.
- **Alarm priority:** Faults on signals used for safety or critical control receive a higher priority than faults on monitoring points.
- **Message content:** The message should state the tag, the fault category (wire break, over-range, stale), and the time.
- **Shelving and maintenance mode:** Allow authorized personnel to place a signal in maintenance mode, which sets an `Override` or `Maintenance` flag and suppresses alarms with an audit trail, so repairs do not generate noise.
- **Diagnostic counters:** Counting the number of fault occurrences and the total time in a bad state supports reliability analysis.

### HMI and Historian Considerations

- Show quality visibly. Common conventions are a distinct color, a hatched or dashed value, a suffix symbol, or a text label such as "BAD" or "UNCERTAIN."
- Never show a stale number as if it were live. A frozen display value with no indication is a recognized cause of operator error.
- Store the quality code with each historian record, so trends and reports can filter or interpolate over bad intervals.
- For regulated environments, record when manual overrides, simulation, and substitutions were active.
- Time-stamp the data as close to the source as possible and include the age, so consumers can judge freshness.

### Validity Flags in Safety and High-Integrity Applications

Quality flags in a safety instrumented function (SIF) follow stricter rules than in basic process control:

- Diagnostics must meet the diagnostic coverage assumed in the safety integrity level (SIL) calculation, so the detection method, the detection time, and the reaction are specified and verified. Applicable standards include IEC 61508 and IEC 61511.
- Detection of loop faults (open circuit, short circuit, and out-of-range) is commonly used to drive the trip action, so the design must define whether a bad-quality input counts as a trip demand, a bypass condition, or an alarm only.
- Bypass and override of a bad-quality safety input should be controlled administratively, time-limited, logged, and annunciated.
- Use certified safety-rated I/O and function blocks. General-purpose analog logic and standard quality evaluation should not be used for safety functions unless the design has been assessed to allow it.

The requirements above are an overview. The applicable standards and the site's safety management procedures govern the actual design.

### Testing and Commissioning

| Test | Method | Expected Result |
| --- | --- | --- |
| Wire break | Disconnect the loop at the transmitter or terminal | Flag sets after the on-delay; alarm raised; fallback active |
| Short circuit / over-range | Inject a current above the high limit with a loop calibrator | Over-range flag; bad quality as designed |
| Under-range | Inject a current below the lower limit | Under-range flag |
| Valid span | Inject 4, 8, 12, 16, and 20 mA | Correct scaled values; Good quality |
| Fail-low and fail-high | Configure the transmitter failure mode and trigger the failure (or use a HART communicator) | Quality bad; direction matches the design |
| Communication loss | Unplug the network cable or stop the remote device | Comm fault flag after the timeout; fallback active |
| Stale data | Freeze the remote update counter | Stale flag after the maximum age |
| Rate-of-change | Inject a step greater than the limit | Rate fault; recovers after the off-delay |
| Frozen signal | Hold a constant input for the window | Frozen flag after the window |
| Recovery | Restore the signal | Flag clears per the design (automatic or on acknowledgment) |
| Mode change and power cycle | STOP/RUN transition and power cycle | Flags re-initialize safely; no spurious faults or lost latched faults, as designed |
| Override and simulation | Enable the override | Flag set; alarms suppressed per design; audit trail recorded |

Document each test with the date, the person, and the results. Loop calibrators and, for HART devices, a communicator are the usual tools.

### Design Best Practices

1. Define the quality model once (a single UDT or standard function block) and reuse it for every analog signal, so the behavior is consistent across the project.
2. Evaluate quality as close to the source as possible, then carry it with the value through every stage.
3. Check diagnostics before numeric values, and communication health before scaling.
4. Use on-delay and off-delay conditioning with documented times, and justify them against the process dynamics.
5. Specify the fallback for each signal explicitly, based on a hazard analysis, rather than defaulting to a generic behavior.
6. Mark substituted, held, simulated, and overridden values clearly, and never let them pass as real measurements.
7. Propagate the worst input quality through calculations.
8. Suppress dependent process alarms when the underlying signal is bad.
9. Require operator acknowledgment before returning controllers to automatic after a failure.
10. Test every fault path at commissioning with real injected faults, not just simulated values.
11. Display and archive quality along with values.
12. Document thresholds, such as NE43 limits, rate limits, and timeouts, in the design specification.

### Common Pitfalls

| Pitfall | Consequence | Correction |
| --- | --- | --- |
| Using the value without checking quality | Control decisions based on bad data | Make quality a mandatory part of the signal structure |
| Treating 0 as "no flow" or "empty" on a wire break | Incorrect reading looks plausible | Use 4–20 mA live zero and detect below 3.6 mA |
| Wire-break detection not enabled in module configuration | Fault is never reported | Check the channel parameters; test by disconnecting the wire |
| Setting the same limits for the soft range as the hard fault | No distinction between "questionable" and "failed" | Define distinct Uncertain and Bad bands |
| No qualification delay | Nuisance trips and alarm chatter | Add on-delay and hysteresis with documented times |
| Excessive delay on safety-related signals | Detection slower than the process safety time | Derive times from the safety requirements |
| Hold-last-value with no time limit | Silent staleness, loops running on old data | Limit the hold duration and escalate |
| Quality lost during calculations | Derived values appear Good when inputs are Bad | Propagate the worst quality |
| Process alarms still active on bad signals | Alarm floods and misleading messages | Suppress dependent alarms and raise one instrument fault |
| Automatic return to auto after signal recovery | Bump in the output or unexpected behavior | Require acknowledgment and use bumpless transfer |
| Overrides or simulation without a flag | Operators and reports cannot tell real from substituted data | Set `Override`/`Simulated` flags and log them |
| Frozen-signal limits too tight on steady processes | False faults | Tune the window and deadband to the process |
| Ignoring communication age | Stale values accepted as live | Monitor heartbeat or timestamp age |
| Not testing fail-safe direction | Unsafe action on real failure | Verify the direction by fault injection |

Behavior of diagnostics, raw-count representations, alarm limits, and function-block semantics varies by platform, module, firmware version, and configuration. Verify details against the documentation for your hardware.

**Key Points**

- A quality flag is metadata that states whether an analog value can be trusted, and it should accompany the value through every stage of processing.
- Fault detection relies on several complementary methods: the live-zero current (NAMUR NE43 limits), module diagnostics, raw and engineering range checks, rate-of-change checks, frozen-signal detection, communication watchdogs, and redundancy comparison.
- Quality can be represented as a boolean, as a Good/Uncertain/Bad state, as a bit-field status word, or as a structure bundling value and quality. The multi-state and bit-field models carry the most useful information.
- On-delay, off-delay, hysteresis, and latching condition flags so that transients do not cause chatter and real faults are not missed.
- Every signal needs a documented fallback (hold, substitute, fail-safe, manual) with a time limit, and substituted values must be flagged.
- Quality propagates through calculations, and the output takes the worst input quality by default.
- Instrument-fault alarms should suppress dependent process alarms, and the HMI and historian must display and store quality.
- Safety functions require certified hardware and logic and are governed by IEC 61508 and IEC 61511.

**Conclusion**

Signal quality and validity flags are what separate a PLC program that merely computes from one that is robust against real-world instrument and communication failures. By combining hardware diagnostics, plausibility checks, conditioned flags, explicit fallback behavior, and consistent propagation, the program can recognize when a measurement cannot be trusted and respond in a defined, safe, and visible way. A single standardized quality structure applied to every analog signal, together with fault-injection testing at commissioning, provides the foundation for reliable control, trustworthy alarms, accurate totals, and auditable records.

**Related Topics**

- 4–20 mA loop fundamentals and HART diagnostics
- Linear scaling and engineering unit conversion
- Analog filtering and noise rejection
- Alarm management, prioritization, and suppression (ISA-18.2)
- PID control, bumpless transfer, and manual/auto fallback
- Redundant sensor voting (2oo3) and median selection
- Safety instrumented functions, diagnostic coverage, and SIL verification
- OPC UA StatusCode and data quality models
- Fieldbus status bytes (PROFIBUS PA, FOUNDATION Fieldbus)
- Watchdog timers and communication health monitoring
- Historian configuration and data quality filtering
- Totalization and integration with quality gating
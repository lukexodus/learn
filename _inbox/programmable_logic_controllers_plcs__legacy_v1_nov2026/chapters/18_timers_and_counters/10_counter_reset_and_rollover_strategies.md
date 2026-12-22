## Counter Reset and Rollover Strategies

### Overview

A **counter** in a PLC stores a numeric **current value** (accumulator) that changes on each qualified count event. Two lifecycle questions determine whether the stored number remains meaningful: **how and when the value is returned to a known starting state (reset)**, and **what happens when the value reaches the limit of its data type (rollover, overflow, or underflow)**.

This topic covers the mechanisms, platform-specific behaviors, design patterns, and failure modes associated with clearing counters and handling their numeric limits. It applies to up counters (CTU), down counters (CTD), and up/down counters (CTUD), the standard IEC 61131-3 counter function blocks that increment, decrement, or do both on rising edges of their count inputs.

**Key Points**

- A **reset** forces the current value to a defined state (usually 0 for up counters, or the preset for down counters through a load).
- A **rollover** (wraparound) occurs when the value passes the maximum or minimum of its data type and wraps to the opposite end. Some platforms instead **saturate** (stop at the limit).
- Behavior at the limits, priority between reset and count inputs, and retentivity differ by vendor, model, and firmware. Always verify against the manual for the target platform.
- A well-designed counter has a **defined reset source**, a **defined overflow policy**, and **fault detection** for out-of-range values.

---

### Why Reset and Rollover Matter

| Concern | Consequence if Ignored |
| --- | --- |
| Counter never reset between batches | Next batch starts with a stale count, producing under- or over-filled lots |
| Reset occurs while the done bit is still needed | Downstream logic misses the completion event |
| Reset held TRUE | Counting is blocked and the counter appears "dead" |
| Counter silently wraps | A lifetime total drops to a large negative number, corrupting reports and maintenance schedules |
| Counter saturates unnoticed | Counts stop increasing while the process continues, hiding production |
| Count survives (or does not survive) a power cycle unexpectedly | Batch resumes with the wrong quantity or restarts from zero mid-job |

---

### Reset Fundamentals

#### What a Reset Does

A reset sets the current value to its initial state. Depending on platform, it may also clear status bits (done, overflow, underflow). In the IEC 61131-3 counters:

| Block | Reset/Load Input | Resulting Value |
| --- | --- | --- |
| `CTU` | `R` = TRUE | $CV = 0$ |
| `CTD` | `LD` = TRUE | $CV = PV$ |
| `CTUD` | `R` = TRUE | $CV = 0$ |
| `CTUD` | `LD` = TRUE | $CV = PV$ |

In the standard definition, reset (and load) are **level-sensitive** and **override counting**: while `R` is TRUE, count edges are ignored and `CV` is held at 0.

#### Reset Methods by Platform

| Platform | Reset Mechanism | Notes |
| --- | --- | --- |
| IEC 61131-3 / CODESYS | `R` input (CTU, CTUD); `LD` input (CTD, CTUD) | Level-sensitive and overriding |
| Allen-Bradley Logix5000 | `RES` instruction referencing the counter tag | Clears `.ACC` and status bits (`.DN`, `.OV`, `.UN`). Alternatively, `MOV` or `CLR` writes to `.ACC` |
| Allen-Bradley SLC 500 / MicroLogix | `RES` instruction referencing the counter address | The same `RES` address must not also be used by a conflicting instruction such as a timer with the same address |
| Siemens S7-1200/S7-1500 | `R` input (CTU, CTUD), `LD` input (CTD, CTUD) | IEC counter with instance data block |
| Siemens S7-300/400 (classic) | `R` input; `S` input loads `PV` | Range 0–999 |
| Mitsubishi FX series | `RST Cn` instruction | Counter contact and current value are cleared |

**Important:** On many Allen-Bradley platforms, the counter keeps its `.ACC` value when the count rung goes false, and only an explicit `RES` (or a write to `.ACC`) clears it. This differs from timers such as `TON`, which clear when the rung goes false. A counter that is never reset retains its count, including across a STOP-to-RUN transition if the memory is retentive.

---

### Reset Sources and Triggers

| Reset Trigger | Typical Use | Cautions |
| --- | --- | --- |
| Manual pushbutton | Operator clears a counter after a changeover | Add key switch, permission level, or confirmation if the count has production value |
| Process-complete event | A carton or pallet leaves the station, confirming the cycle | Preferred for batch counting because the done bit remains ON long enough for downstream logic |
| Self-reset on done bit | Counter resets itself when the preset is reached | The done bit may last less than one scan, so downstream logic can miss it |
| Shift or time-based reset | Production counter clears at the start of each shift | Capture the final value to a log register before clearing |
| Recipe or job change | New order loads a fresh count and preset | Validate that the new preset is in range before applying |
| Fault or mode transition | Clear after an e-stop recovery or mode change | Decide whether partial counts must be preserved for reconciliation |
| First-scan reset | Clear the counter at startup | Only appropriate when the count is not meant to survive a power cycle |
| Sensor-based resynchronization | A physical sensor confirms an empty or full state, then reset or load | Cancels accumulated counting drift |

---

### Reset Timing Patterns

#### Level-Sensitive vs. One-Shot Reset

If the reset input remains TRUE across many scans, the counter is held at its reset value and all count events are ignored. Use a **one-shot (rising-edge) pulse** for reset commands unless a continuously held reset is intentional.

```pascal
VAR
    fbResetEdge : R_TRIG;
    fbCtr       : CTU;
END_VAR

fbResetEdge(CLK := xResetPushbutton);

fbCtr(
    CU := xSensor,
    R  := fbResetEdge.Q,   // One-scan pulse
    PV := 100
);
```

#### Self-Reset Pitfall and the Latch-and-Acknowledge Pattern

If a counter's done bit resets the same counter in the same scan, the done bit exists for at most one scan on many platforms. Downstream logic evaluated earlier in the scan, or logic in another task, may never see it. The remedy is to capture the event first, then reset after an acknowledgement.

```pascal
VAR
    fbBatchCtr   : CTU;
    xBatchDone   : BOOL;     // Latched completion event
    xBatchAck    : BOOL;     // Downstream acknowledgement
END_VAR

fbBatchCtr(CU := xPartSensor, R := xBatchAck, PV := 24);

IF fbBatchCtr.Q THEN
    xBatchDone := TRUE;       // Latch for downstream consumers
END_IF

IF xBatchAck THEN
    xBatchDone := FALSE;      // Clear the latch with the acknowledgement
END_IF
```

```mermaid
sequenceDiagram
    participant S as Sensor
    participant C as Counter
    participant L as Latch
    participant D as Downstream Logic
    S->>C: Count edges
    C->>L: Q = TRUE at preset
    L->>D: Batch done (held)
    D->>D: Perform action
    D->>C: Acknowledge (reset pulse)
    D->>L: Clear latch
```

#### Reset Ordering Within a Scan

Within a single scan, the sequence of rungs or statements determines what logic sees. Consider this ordering for a Logix5000-style program:

| Order | Rung | Effect |
| --- | --- | --- |
| 1 | `CTU` counts the sensor | `.ACC` incremented, `.DN` updated |
| 2 | Downstream logic reads `.DN` | Sees the done event |
| 3 | `RES` clears the counter | `.ACC` and `.DN` cleared |

If the `RES` rung is placed before the downstream read, the done bit will have been cleared before it is used. Place the reset **after** all logic that consumes the counter outputs. [Inference] On platforms with multiple tasks, consumers in a different task may observe the value at an arbitrary point in the producer's scan, so the latch-and-acknowledge pattern is safer than relying on rung order.

#### Reset Priority

| Situation | Standard IEC Result |
| --- | --- |
| `R` TRUE and `CU` rising edge in the same scan | `CV = 0` (reset wins) |
| `R` and `LD` both TRUE on `CTUD` | `R` has priority, so `CV = 0` |
| `LD` TRUE and `CD` rising edge on `CTD` | `CV = PV` (load wins) |

On other platforms, priority may differ. For example, a counter instruction with no explicit reset input depends on the order of the `CTU` and `RES` instructions in the program. Verify in the vendor manual.

---

### Rollover, Overflow, and Underflow

#### Definitions

| Term | Meaning |
| --- | --- |
| **Overflow** | The value would exceed the data type's maximum |
| **Underflow** | The value would go below the data type's minimum |
| **Rollover (wraparound)** | The value wraps to the opposite end of the range after exceeding a limit |
| **Saturation** | The value stops at the limit and does not change further |

For a signed integer of $n$ bits, the range is:

$$-2^{n-1} \leq CV \leq 2^{n-1} - 1$$

For an unsigned integer of $n$ bits:

$$0 \leq CV \leq 2^{n} - 1$$

Under two's complement wraparound, the stored value after $k$ increments from $CV_0$ in an $n$-bit signed type is:

$$CV_k = \left( (CV_0 + k + 2^{n-1}) \bmod 2^{n} \right) - 2^{n-1}$$

#### Common Data Type Ranges

| Data Type | Bits | Range |
| --- | --- | --- |
| `SINT` | 8 | −128 to 127 |
| `USINT` | 8 | 0 to 255 |
| `INT` | 16 | −32,768 to 32,767 |
| `UINT` | 16 | 0 to 65,535 |
| `DINT` | 32 | −2,147,483,648 to 2,147,483,647 |
| `UDINT` | 32 | 0 to 4,294,967,295 |
| `LINT` | 64 | −9,223,372,036,854,775,808 to 9,223,372,036,854,775,807 |
| `ULINT` | 64 | 0 to 18,446,744,073,709,551,615 |

#### Behavior at the Limit by Platform

| Platform | Behavior at Upper Limit | Behavior at Lower Limit | Indicator |
| --- | --- | --- | --- |
| IEC 61131-3 CTU/CTD/CTUD | Stops (saturates) at the type's maximum | Stops at the type's minimum | None built in |
| Allen-Bradley Logix5000 | Wraps from 2,147,483,647 to −2,147,483,648 | Wraps from −2,147,483,648 to 2,147,483,647 | `.OV` (overflow), `.UN` (underflow) |
| Allen-Bradley SLC 500 / MicroLogix | Wraps in the 16-bit range (32,767 to −32,768) | Wraps from −32,768 to 32,767 | `.OV`, `.UN` |
| Siemens S7-1200/S7-1500 | Stops at the upper limit of the selected type | Stops at the lower limit | None built in |
| Siemens S7-300/400 (classic) | Stops at 999 | Stops at 0 | None built in |
| Mitsubishi FX series | Model-dependent: many 16-bit counters stop at their set value; 32-bit counters have their own limit behavior | Model-dependent | Verify the model's manual |

**Important:** Saturating (IEC) and wrapping (Allen-Bradley) platforms behave differently. Code ported between them can change from "count stops silently" to "count wraps with a status flag", or vice versa, and the done bit may toggle unexpectedly after a wrap.

#### Why Rollover Happens Rarely, and Why It Still Matters

The time to overflow is:

$$T_{overflow} = \frac{CV_{max} - CV_0}{f_{count}}$$

| Data Type | Count Rate | Time to Overflow (from 0) |
| --- | --- | --- |
| 16-bit signed (32,767) | 2 Hz | $32{,}767 / 2 \approx 16{,}384\ \text{s} \approx 4.55\ \text{h}$ |
| 16-bit signed (32,767) | 10 Hz | $\approx 3{,}277\ \text{s} \approx 54.6\ \text{min}$ |
| 32-bit signed (2,147,483,647) | 10 Hz | $\approx 2.15 \times 10^{8}\ \text{s} \approx 6.8\ \text{years}$ |
| 32-bit signed | 1 kHz (HSC) | $\approx 2.15 \times 10^{6}\ \text{s} \approx 24.9\ \text{days}$ |
| 32-bit signed | 100 kHz (HSC) | $\approx 2.15 \times 10^{4}\ \text{s} \approx 5.96\ \text{h}$ |

**Example**

A 16-bit counter on a packaging line counts 10 pulses per second and is never reset. It reaches 32,767 after about 54.6 minutes. On a saturating platform, production counting silently stops. On a wrapping platform, the value becomes −32,768, any comparison such as `CV >= PV` becomes FALSE, and the done bit may drop.

**Output**

The same code produces different failures on different platforms, and both are undetected unless the program monitors for them.

---

### Overflow Policy Strategies

```mermaid
flowchart TD
    A["Need a counter"] --> B{"Will the count ever approach<br/>the data type limit?"}
    B -- No --> C["Use a standard counter<br/>with periodic reset"]
    B -- Yes --> D{"Does the total need to be<br/>preserved exactly?"}
    D -- No --> E["Reset periodically<br/>and log the final value"]
    D -- Yes --> F{"Wider data type available?"}
    F -- Yes --> G["Use DINT, UDINT, or LINT"]
    F -- No --> H["Use a carry (rollover)<br/>counter pair"]
    C --> I["Add fault detection<br/>for out-of-range values"]
    E --> I
    G --> I
    H --> I
```

#### Strategy 1: Use a Wider Data Type

The simplest solution is a larger integer. Moving from 16-bit to 32-bit multiplies the range by $2^{16} = 65{,}536$. A 64-bit integer (`LINT`/`ULINT`) is effectively inexhaustible for event counting:

$$T_{overflow,64} \approx \frac{9.22 \times 10^{18}}{1000\ \text{Hz}} \approx 9.22 \times 10^{15}\ \text{s} \approx 2.9 \times 10^{8}\ \text{years}$$

**Caution:** Not all platforms support 64-bit data types, and not all counter instructions accept them. Check the instruction's allowed types. Larger types also need compatible HMI tags and communication mappings.

#### Strategy 2: Periodic Reset with Logging

Reset the counter at defined intervals (batch end, shift end, day end) after transferring the value to a log register.

```pascal
VAR
    fbShiftEdge   : R_TRIG;
    fbCtr         : CTU_DINT;
    diShiftTotal  : DINT;        // Logged total for the finished shift
    diGrandTotal  : LINT;        // Accumulated lifetime total
END_VAR

fbShiftEdge(CLK := xShiftChange);

IF fbShiftEdge.Q THEN
    diShiftTotal := fbCtr.CV;                  // Capture before reset
    diGrandTotal := diGrandTotal + TO_LINT(fbCtr.CV);
END_IF

fbCtr(
    CU := xProductSensor,
    R  := fbShiftEdge.Q,
    PV := 2147483647
);
```

**Key Points**

- Capture and transfer the value **before** the reset takes effect in the same scan.
- The lifetime total lives in a wider register that is updated only at reset events.
- Treat a reset that occurs at the same instant as a count edge carefully: under the standard definition, reset wins, so the simultaneous count is lost.

#### Strategy 3: Carry (Rollover) Counter Pair

When only narrow counters are available, chain two counters. The low counter counts events and rolls over at a defined modulus. Each rollover increments the high counter.

$$N_{total} = N_{high} \times M + N_{low}$$

where $M$ is the modulus (the low counter's preset) and $0 \leq N_{low} < M$.

```pascal
VAR
    fbLow     : CTU;
    fbHigh    : CTU;
    xCarry    : BOOL;
    diTotal   : DINT;
END_VAR

fbLow(CU := xSensor, R := xCarry, PV := 10000);   // Modulus M = 10,000
xCarry := fbLow.Q;

fbHigh(CU := xCarry, R := xTotalReset, PV := 32767);

diTotal := fbHigh.CV * 10000 + fbLow.CV;
```

**Caution:** The carry pulse `xCarry` resets the low counter in the same scan that it increments the high counter. Use a one-shot for the high counter's count input so it increments exactly once per carry. [Inference] Because the same-scan reset and the carry detection interact, confirm the exact sequencing on the target platform with a simulated test rather than assuming it.

#### Strategy 4: Manual Counter with Explicit Wrap Control

For full control over limit behavior, build the counter from arithmetic and an edge detector, and decide explicitly what happens at the limit.

```pascal
VAR
    fbEdge    : R_TRIG;
    diCount   : DINT;
    xWrapFlag : BOOL;
END_VAR

fbEdge(CLK := xSensor);

IF xReset THEN
    diCount   := 0;
    xWrapFlag := FALSE;
ELSIF fbEdge.Q THEN
    IF diCount = 2147483647 THEN
        diCount   := 0;          // Explicit wrap policy
        xWrapFlag := TRUE;       // Flag for the supervisory system
    ELSE
        diCount := diCount + 1;
    END_IF
END_IF
```

This pattern makes the policy visible in code (wrap to 0, saturate, or alarm) and provides a flag that other logic can use to detect the wrap.

#### Strategy 5: Modular Counter for Cyclic Quantities

Some quantities are inherently cyclic, such as stations on an indexing table or positions on a rotary carousel. A modular counter intentionally rolls over at a defined limit:

$$CV_{next} = (CV + 1) \bmod N$$

```pascal
IF fbEdge.Q THEN
    iStation := (iStation + 1) MOD 8;     // Stations 0..7
END_IF
```

Here the wrap is a designed feature. Use a type and range comfortably larger than $N$.

#### Strategy 6: Delta Calculation for Free-Running Counters

When a counter is free-running (for example, an encoder or a module counter that is never reset), compute differences between snapshots and let two's complement arithmetic handle the wrap. For an $n$-bit counter:

$$\Delta = (CV_{now} - CV_{prev}) \bmod 2^{n}$$

```pascal
VAR
    uiPrev   : UINT;
    uiNow    : UINT;
    uiDelta  : UINT;
END_VAR

uiNow   := uiHardwareCount;
uiDelta := uiNow - uiPrev;     // Correct across one wrap for unsigned arithmetic
uiPrev  := uiNow;
```

For unsigned types, subtraction wraps correctly across a **single** rollover between samples. Sample often enough that the count cannot wrap more than once between readings:

$$T_{sample} < \frac{2^{n}}{f_{count,max}}$$

**Caution:** [Inference] Behavior of unsigned subtraction across a wrap can depend on the compiler or controller's arithmetic handling (some platforms flag arithmetic overflow or fault on integer overflow). Test the exact data types on the target platform.

---

### Detecting and Reporting Limit Conditions

#### Allen-Bradley Status Bits

On Logix5000 and SLC/MicroLogix counters, `.OV` and `.UN` are set when the accumulator rolls over or under. They remain set until cleared (typically by `RES`), so they can be latched into alarms:

```text
Rung - Counter overflow alarm
|  Lot_Ctr.OV                         Counter_Overflow_Alarm
|----] [------------------------------------( )-----------|

Rung - Counter underflow alarm
|  Lot_Ctr.UN                         Counter_Underflow_Alarm
|----] [------------------------------------( )-----------|
```

#### Range Monitoring on IEC Platforms

IEC counters do not expose overflow flags, so compare against thresholds near the limit:

```pascal
xNearLimit  := (fbCtr.CV >= 2000000000);    // Warn before DINT limit
xAtLimit    := (fbCtr.CV = 2147483647);     // Saturated: counts are being lost
xNegative   := (fbCtr.CV < 0);              // Unexpected for an up counter
```

#### Fault Classification

| Condition | Likely Cause | Suggested Response |
| --- | --- | --- |
| Up counter negative | Wrapped past the maximum; reset logic wrote a bad value | Alarm; capture last known good value; re-initialize |
| Counter at type maximum | Saturated; counts are being lost | Alarm; roll the total into a wider register and reset |
| Down counter above preset | Missed load, or extra up events | Alarm; reload from a known state |
| Count inconsistent with physical state | Missed or double-counted events | Resynchronize at a known physical state |
| Counter value changes while reset is TRUE | Reset implemented in the wrong place (e.g., written after the counter) | Review scan order and priority |

---

### Retentive Counters and Power-Cycle Behavior

Reset strategy must account for what the counter does when power is lost or the controller changes mode.

| Retention Setting | Behavior After Power Cycle | Typical Use |
| --- | --- | --- |
| Retentive | Value is preserved | Lifetime totals, maintenance counters, interrupted batches that must resume |
| Non-retentive | Value clears (or returns to its initial value) | Per-cycle counts that are reloaded each cycle |
| Retentive with explicit startup logic | Value preserved, but logic validates it on startup | Safety-relevant or traceability-relevant counts |

Retentivity is configured differently on each platform: by data memory configuration, instance data block retain settings, or counter address ranges (latched vs. non-latched).

#### Startup Validation Pattern

```pascal
IF xFirstScan THEN
    IF (fbCtr.CV < 0) OR (fbCtr.CV > iMaxExpected) THEN
        xCountCorrupt := TRUE;      // Alarm and force operator resolution
    END_IF
END_IF
```

**Key Points**

- A retentive counter that is never reset may carry stale values across jobs.
- A non-retentive counter may lose a half-finished batch. Decide which risk is acceptable and document it.
- After a program download, counters may be re-initialized to their programmed initial values or preserved, depending on platform and download settings. [Inference] Do not assume either behavior without checking the controller's documentation.

---

### Preset Changes and Their Interaction with Reset

When the preset is changed at runtime (for example from an HMI recipe), the relationship between the current value and the new preset changes immediately:

| Scenario | Result on Platforms Where the Output Is a Live Comparison |
| --- | --- |
| New $PV \leq CV$ | Done bit turns ON on the next evaluation |
| New $PV > CV$ | Done bit turns OFF on the next evaluation |
| New $PV$ written while reset is TRUE | $CV$ remains 0; done bit reflects the comparison with the new preset |

Best practice: change the preset **together with** a reset (or load) pulse, so that the counter begins the new job from a known state, and validate the new preset against an allowable range before use.

```pascal
IF xNewJobPulse THEN
    IF (iRequestedPreset >= 1) AND (iRequestedPreset <= 5000) THEN
        iActivePreset := iRequestedPreset;
        xCtrReset     := TRUE;          // Same-scan one-shot reset
    ELSE
        xPresetRejected := TRUE;
    END_IF
END_IF
```

---

### Multi-Level and Cascaded Counter Resets

When counters are cascaded (for example, bottles → cartons → pallets), each level resets on its own trigger, and the reset of a lower level must not disturb a higher level's count.

| Level | Counts | Resets On |
| --- | --- | --- |
| Bottle counter | Bottle sensor edges | Carton released |
| Carton counter | Carton released pulses | Pallet released |
| Pallet counter | Pallet released pulses | Shift change or order complete |

```pascal
fbBottleCtr(CU := xBottleSensor,  R := xCartonReleasedPulse, PV := 12);
fbCartonCtr(CU := xCartonReleasedPulse, R := xPalletReleasedPulse, PV := 8);
fbPalletCtr(CU := xPalletReleasedPulse, R := xOrderReset,        PV := 50);
```

Use a one-shot pulse as the count input for each higher-level counter, so it increments exactly once per lower-level completion.

---

### Reset and Rollover in High-Speed Counters

High-speed counters (HSC) are hardware counters that run independently of the scan cycle. Their reset and rollover behavior is configured in hardware and differs from software counters.

| Feature | Description | Notes |
| --- | --- | --- |
| Hardware reset input | A physical input (such as an encoder index/Z pulse) clears the count | Used for position referencing |
| Software reset | A control bit or command from the program | Subject to scan or update latency |
| Preset/compare values | Hardware compares the count against stored values and triggers outputs or interrupts | Compare values may be changed on the fly on some models |
| Rollover action | Behavior at the counter range limit: wrap, stop, or interrupt | Platform- and mode-dependent |
| Index-based reset | The count is reloaded at each revolution | Keeps position bounded and drift-free |

[Inference] Because HSC counters can reach high counts quickly, a 32-bit hardware counter at 100 kHz can wrap within hours (see the time-to-overflow table), so a reset or delta-based strategy is typically required in continuous service. Verify the HSC's configuration options in the specific controller's manual.

---

### Design Checklist

| Item | Question |
| --- | --- |
| Purpose | Is the counter a batch counter, lifetime total, occupancy tracker, or cyclic position? |
| Reset source | What exact event resets the counter, and who or what can trigger it? |
| Reset form | Is the reset a one-shot pulse or a held level? |
| Consumers | Do all downstream consumers read the done bit before the reset? |
| Data type | Is the data type large enough for the maximum expected count? |
| Time to overflow | Has $T_{overflow}$ been calculated at the worst-case count rate? |
| Limit policy | Does the counter wrap, saturate, or alarm at its limit on this platform? |
| Retention | Should the counter survive power loss, STOP-to-RUN, and downloads? |
| Logging | Is the final value captured before each reset? |
| Fault detection | Are negative values, saturation, and overflow flags monitored? |
| HMI exposure | Can operators see the current value, preset, and fault state? |
| Access control | Is the manual reset protected against accidental use? |

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Counter never counts | Reset input held TRUE; reset rung always energized | Monitor the reset bit online; check for latched reset logic |
| Counter resets unexpectedly | Reset logic shared with another condition; multiple writers to `CV` or `.ACC` | Cross-reference all writes to the counter |
| Done bit seen by one routine but not another | Self-reset in the same scan; consumers in a different scan or task | Use latch-and-acknowledge |
| Count restarts after power cycle | Counter is non-retentive | Review retain/latched configuration |
| Old batch count appears after a power cycle or job change | Counter retentive and never reset at job start | Add a reset at the job-start event |
| Count turns negative on an up counter | Wrapped past the maximum | Check `.OV` or compare against thresholds; widen the data type |
| Counting stops with the process still running | Saturated at the limit (IEC platforms) | Compare `CV` to the type maximum; reset or widen |
| Done bit drops after reaching preset | Wrap at the limit, or preset changed upward | Check `.OV`, preset writes, and reset sources |
| Count lost at the exact moment of reset | Reset priority overrides a simultaneous count edge | Accept the lost event or delay reset until after the count is processed |
| Totals do not match after code migration | Different done-bit, reset, and overflow semantics across platforms | Re-verify platform behavior against vendor documentation |

---

### Best Practices

**Key Points**

- Define a **reset policy** for every counter: source, form (pulse vs. level), timing, and permissions.
- Define an **overflow policy**: wide enough type, periodic reset with logging, carry pair, or explicit wrap or saturate logic.
- Calculate the **time to overflow** at the worst-case count rate during design.
- Use **one-shot pulses** for resets and loads, unless a held level is intentional.
- Place reset logic **after** all logic that reads the counter outputs, or use latch-and-acknowledge for robust handoff.
- **Capture** the final value into a log register before clearing it.
- **Monitor** for negative values on up counters, saturation at the type limit, and `.OV` or `.UN` flags where available.
- Keep reset logic for each counter in **one place** to simplify auditing.
- Decide **retentivity** explicitly and validate the counter's value at startup when it matters.
- Change presets together with a reset or load, and range-check requested presets.
- Treat vendor-specific semantics (saturate vs. wrap, reset priority, status bits, download behavior) as documented platform behavior, and re-verify them when porting code.
- Test limit behavior in simulation by presetting the accumulator near its maximum and pulsing the input.

---

### Practice Exercises

1. **Overflow timing.** A 16-bit signed counter receives 25 pulses per second and is never reset. Calculate the time to reach 32,767. Then recalculate for a 32-bit signed counter.
2. **Latch-and-acknowledge.** Write Structured Text that counts 24 parts, latches a batch-complete flag, and resets the counter only after a downstream acknowledgement input is received.
3. **Carry counter.** Build a two-stage counter with a modulus of 1,000 in the low stage. Calculate the displayed total when the high stage reads 37 and the low stage reads 412.
4. **Wrap detection.** On an IEC platform with no overflow flag, write a condition that raises an alarm when an up counter is negative or within 1% of its maximum.
5. **Priority analysis.** `R` is TRUE and `CU` has a rising edge in the same scan on a standard CTU with $CV = 7$. State the resulting value and discuss whether the counted event is recoverable.
6. **Delta across a wrap.** A 16-bit unsigned free-running counter reads 65,500 at sample 1 and 40 at sample 2. Compute the number of counts between samples, assuming a single wrap.
7. **Shift logging.** Design a shift-change routine that stores the shift total, accumulates a lifetime total in a 64-bit register, and then resets the shift counter.

**Example (Exercise 6 Solution)**

$$\Delta = (40 - 65{,}500) \bmod 65{,}536 = (-65{,}460) \bmod 65{,}536 = 76$$

There were 76 counts between the two samples.

---

**Conclusion**

Counter reset and rollover strategies determine whether a counter's value remains trustworthy over time. A reliable design specifies who resets the counter and when, preserves completion events through latching or acknowledgement, chooses a data type and overflow policy appropriate to the worst-case count rate, and monitors for out-of-range conditions. Platform differences in reset mechanisms, priority, saturation versus wraparound, status flags, and retentivity must be verified against vendor documentation, and limit behavior should be tested in simulation before commissioning.

---

**Related Topics**

- Up Counters (CTU)
- Down Counters (CTD)
- Up/Down Counters (CTUD)
- Rising-Edge and Falling-Edge Detection (One-Shot Instructions)
- High-Speed Counters (HSC) and Encoder Index Reset
- Retentive Memory and Power-Loss Behavior
- Integer Data Types, Two's Complement, and Arithmetic Overflow
- Production Logging and Shift Totalization
- Latching and Unlatching Logic
- Batch and Recipe Management
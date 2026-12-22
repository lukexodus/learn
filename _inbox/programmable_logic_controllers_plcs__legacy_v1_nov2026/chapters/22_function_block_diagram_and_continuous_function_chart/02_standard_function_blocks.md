## Standard Function Blocks


### Introduction and Motivation

IEC 61131-3 defines a library of **standard function blocks** that every compliant PLC environment is expected to provide. They cover the most common needs of sequential and continuous control: latching, edge detection, counting, and timing. Because these blocks have standardized names, parameters, and behavior, programs that use them are portable in concept across vendors, readable by any PLC engineer, and less error-prone than hand-built equivalents.

**Refresher:** A **function block (FB)** is a Program Organization Unit (POU) with internal memory. Each use is an **instance** with its own stored state, so the same inputs can produce different outputs depending on history. A **function**, by contrast, has no memory and returns the same result for the same inputs.

In **Function Block Diagram (FBD)** and **Continuous Function Chart (CFC)**, a standard function block appears as a rectangle with input pins on the left, output pins on the right, and an instance name above. In **Structured Text (ST)** and Ladder, the same block is called by instance name with named parameters.

**Key Points**

- The standard function block library consists of four groups: **bistables** (`SR`, `RS`), **edge detectors** (`R_TRIG`, `F_TRIG`), **counters** (`CTU`, `CTD`, `CTUD`), and **timers** (`TP`, `TON`, `TOF`).
- Each instance holds its own state. **Declare one instance per use** and call it **once per scan**.
- Timers and counters only update when the instance is **called**. Skipping the call (through a jump, a disabled `EN`, or an unexecuted branch) freezes the instance.
- Parameter names are standardized, but data-type variants (`INT`, `DINT`, `UDINT`, `LINT`, `TIME`, `LTIME`), time-base implementation, and edge-case behavior vary by vendor and version. Verify against your target platform's documentation.
- Many platforms also supply vendor extensions (`PID`, `HYSTERESIS`, `BLINK`, `TONR`/retentive timers, and others) that are **not** part of the IEC standard function block set.

---

### Overview of the Standard Library

| Group | Blocks | Purpose |
| --- | --- | --- |
| **Bistable** | `SR`, `RS` | Set/reset memory element with defined dominance. |
| **Edge detection** | `R_TRIG`, `F_TRIG` | Convert a level change into a one-scan pulse. |
| **Counters** | `CTU`, `CTD`, `CTUD` | Count events up, down, or both. |
| **Timers** | `TP`, `TON`, `TOF` | Generate pulses and on/off delays. |

```mermaid
flowchart TD
    A[IEC 61131-3 standard function blocks] --> B[Bistables]
    A --> C[Edge detectors]
    A --> D[Counters]
    A --> E[Timers]
    B --> B1[SR set dominant]
    B --> B2[RS reset dominant]
    C --> C1[R_TRIG rising edge]
    C --> C2[F_TRIG falling edge]
    D --> D1[CTU count up]
    D --> D2[CTD count down]
    D --> D3[CTUD up and down]
    E --> E1[TP pulse]
    E --> E2[TON on-delay]
    E --> E3[TOF off-delay]
```

---

### Instances, Calling, and Memory

#### Declaring and Calling an Instance

An FB is a **type**. To use it, declare a variable of that type, which creates an instance with private memory.

```iecst
VAR
    tonStartDelay : TON;       // instance of the on-delay timer
    rtStartButton : R_TRIG;    // instance of the rising-edge detector
    ctuPartCount  : CTU;       // instance of the up counter
END_VAR

// Call each instance once per scan with named (formal) parameters
rtStartButton(CLK := bStartButton);
tonStartDelay(IN := rtStartButton.Q, PT := T#3S);
ctuPartCount(CU := bPartSensor, RESET := bResetCount, PV := 100);

// Read outputs through dot notation
bMotorRun := tonStartDelay.Q;
nParts    := ctuPartCount.CV;
```

In FBD, the same program is drawn as three connected blocks, with the instance name placed above each block and output pins wired to downstream elements.

#### Rules for Safe Use

| Rule | Reason |
| --- | --- |
| **One instance per purpose** | Two functions sharing one instance corrupt each other's timing and counting. |
| **Call once per scan** | Calling twice advances the state twice with possibly different inputs. |
| **Call every scan, unconditionally** | A call skipped inside an `IF` or `CASE` branch leaves the instance frozen, with stale `Q` or `ET`. |
| **Initialize via declaration** | Set initial values such as `PV` or `PT` at declaration or at the call. |
| **Read outputs after the call** | Reading `Q` before the call within a scan returns the previous scan's value. |
| **Never write to FB outputs from outside** | Outputs are owned by the block. Writing to them is vendor-dependent and is bad practice. |

> **Note on conditional calls:** Calling a timer only inside one branch of a `CASE` is a very common source of bugs. Once the branch stops executing, the timer is no longer updated, and its `Q` output may remain `TRUE`. Call timers outside the branch, and drive `IN` from the condition.

#### Arrays of Instances

For a set of identical, independent functions, declare an array of instances and service each element once per scan:

```iecst
VAR
    aTimers : ARRAY[1..8] OF TON;
    aInputs : ARRAY[1..8] OF BOOL;
    aDone   : ARRAY[1..8] OF BOOL;
    i       : INT;
END_VAR

FOR i := 1 TO 8 DO
    aTimers[i](IN := aInputs[i], PT := T#2S);   // distinct instance per element
    aDone[i]  := aTimers[i].Q;
END_FOR
```

---

### Bistable Function Blocks: SR and RS

A **bistable** is a one-bit memory with two control inputs. The two standard types differ only in which input wins when both are `TRUE` in the same scan.

#### SR: Set-Dominant Bistable

| Pin | Direction | Type | Meaning |
| --- | --- | --- | --- |
| `SET1` | Input | `BOOL` | Sets the output (dominant). |
| `RESET` | Input | `BOOL` | Resets the output. |
| `Q1` | Output | `BOOL` | Stored state. |

Logic:

$$Q1 = SET1 \lor (\lnot RESET \land Q1_{prev})$$

#### RS: Reset-Dominant Bistable

| Pin | Direction | Type | Meaning |
| --- | --- | --- | --- |
| `SET` | Input | `BOOL` | Sets the output. |
| `RESET1` | Input | `BOOL` | Resets the output (dominant). |
| `Q1` | Output | `BOOL` | Stored state. |

Logic:

$$Q1 = \lnot RESET1 \land (SET \lor Q1_{prev})$$

#### Truth Tables

| SET1 | RESET | Q1 (SR, next) |
| --- | --- | --- |
| 0 | 0 | Q1 (hold) |
| 0 | 1 | 0 |
| 1 | 0 | 1 |
| 1 | 1 | **1** (set wins) |

| SET | RESET1 | Q1 (RS, next) |
| --- | --- | --- |
| 0 | 0 | Q1 (hold) |
| 0 | 1 | 0 |
| 1 | 0 | 1 |
| 1 | 1 | **0** (reset wins) |

#### Example: Motor Latch

**Example**

```iecst
VAR
    rsMotor : RS;           // reset-dominant: stop wins over start
END_VAR

rsMotor(SET := bStart, RESET1 := bStop OR bOverload);
bMotorRun := rsMotor.Q1;
```

Use `RS` where a stop or fault must always win. Use `SR` where a set condition must not be defeated, such as latching an alarm that must be captured even if a reset is held.

**Equivalent ST without the block:**

```iecst
bMotor := NOT (bStop OR bOverload) AND (bStart OR bMotor);   // RS behavior
```

The explicit block is preferred because its dominance is named, visible in FBD, and independent of statement order.

**Key Points**

- Dominance is a design decision. Choose it deliberately and document it.
- A latched state persists across scans. Retention across power cycles depends on whether the instance is declared retentive, and vendor semantics differ.
- Latching safety functions must be implemented with certified safety logic. A standard `RS` block is for functional control.

---

### Edge Detection Function Blocks: R_TRIG and F_TRIG

Many events matter at the instant a signal changes, not while it is held. Edge detectors produce an output that is `TRUE` for **exactly one scan** when the input changes.

| Block | Pin | Direction | Type | Meaning |
| --- | --- | --- | --- | --- |
| `R_TRIG` | `CLK` | Input | `BOOL` | Signal to monitor. |
| `R_TRIG` | `Q` | Output | `BOOL` | `TRUE` for one scan on a `FALSE`→`TRUE` transition. |
| `F_TRIG` | `CLK` | Input | `BOOL` | Signal to monitor. |
| `F_TRIG` | `Q` | Output | `BOOL` | `TRUE` for one scan on a `TRUE`→`FALSE` transition. |

Internally the block stores the previous value of `CLK`:

$$Q_{R\_TRIG} = CLK \land \lnot CLK_{prev}, \qquad Q_{F\_TRIG} = \lnot CLK \land CLK_{prev}$$

```mermaid
sequenceDiagram
    participant S as Scan k-1
    participant T as Scan k
    participant U as Scan k+1
    Note over S: CLK = 0, Q = 0
    Note over T: CLK = 1, Q = 1 (rising edge detected)
    Note over U: CLK = 1, Q = 0 (edge consumed)
```

#### Example: One-Shot Counting

```iecst
VAR
    rtPartSensor : R_TRIG;
    nPartCount   : DINT;
END_VAR

rtPartSensor(CLK := bPartSensor);
IF rtPartSensor.Q THEN
    nPartCount := nPartCount + 1;      // increments once per part, not once per scan
END_IF
```

**Key Points**

- Without edge detection, `nPartCount := nPartCount + 1` inside `IF bPartSensor THEN` would increment on **every scan** while the sensor is `TRUE`.
- Each monitored signal needs its **own** edge-detector instance, because each instance stores one previous value.
- A pulse shorter than the scan time can be missed entirely, since the block only samples once per scan. Fast pulses require hardware interrupt inputs or high-speed counters.
- The first scan after start-up compares against the initial previous value (usually `FALSE`), so a signal that is already `TRUE` at start-up may generate a rising edge on the first scan. This behavior is implementation-dependent.

---

### Counter Function Blocks: CTU, CTD, CTUD

Counters count events detected as rising edges on count inputs. All standard counters have an internal rising-edge detector on `CU` and `CD`, so a held input counts once.

#### CTU: Count Up

| Pin | Direction | Type | Meaning |
| --- | --- | --- | --- |
| `CU` | Input | `BOOL` | Counts up on each rising edge. |
| `RESET` | Input | `BOOL` | Sets `CV` to `0`. |
| `PV` | Input | `INT` (or variants) | Preset value. |
| `Q` | Output | `BOOL` | `TRUE` when `CV >= PV`. |
| `CV` | Output | `INT` (or variants) | Current value. |

$$Q = (CV \ge PV)$$

Behavior: on each rising edge of `CU`, `CV` increases by 1 (up to the data type's limit). `RESET = TRUE` forces `CV := 0`.

#### CTD: Count Down

| Pin | Direction | Type | Meaning |
| --- | --- | --- | --- |
| `CD` | Input | `BOOL` | Counts down on each rising edge. |
| `LOAD` | Input | `BOOL` | Loads `PV` into `CV`. |
| `PV` | Input | `INT` (or variants) | Preset value. |
| `Q` | Output | `BOOL` | `TRUE` when `CV <= 0`. |
| `CV` | Output | `INT` (or variants) | Current value. |

$$Q = (CV \le 0)$$

#### CTUD: Count Up and Down

| Pin | Direction | Type | Meaning |
| --- | --- | --- | --- |
| `CU` | Input | `BOOL` | Rising edge counts up. |
| `CD` | Input | `BOOL` | Rising edge counts down. |
| `RESET` | Input | `BOOL` | Sets `CV := 0`. |
| `LOAD` | Input | `BOOL` | Loads `PV` into `CV`. |
| `PV` | Input | `INT` (or variants) | Preset value. |
| `QU` | Output | `BOOL` | `TRUE` when `CV >= PV`. |
| `QD` | Output | `BOOL` | `TRUE` when `CV <= 0`. |
| `CV` | Output | `INT` (or variants) | Current value. |

#### Example: Batch Counter

**Example**

```iecst
VAR
    ctuBatch   : CTU;
    rtBatchRst : R_TRIG;
END_VAR

ctuBatch(CU := bBottleDetected,
         RESET := bResetBatch,
         PV := 24);                         // 24 bottles per case

bCaseFull := ctuBatch.Q;
nBottles  := ctuBatch.CV;

// Typical pattern: pulse the reset when the case is released
bResetBatch := bCaseReleased;
```

#### Timing of Counter Behavior

| Situation | Behavior |
| --- | --- |
| `CU` held `TRUE` | Counts only once (on the rising edge). |
| `RESET` and `CU` edge in the same scan | Reset takes priority in typical implementations. |
| `CV` reaches the type's maximum | Saturation behavior is **platform-dependent**. Some stop counting, some wrap. Choose a type with ample range. |
| Counter called conditionally | Count edges that occur while the call is skipped are lost. |
| Power cycle | `CV` retention depends on whether the instance is retentive. |

**Key Points**

- Use `DINT` or `UDINT` variants (`CTU_DINT`, `CTU_UDINT`) for large totals to avoid overflow. Variant availability and names vary by platform.
- A counter does not limit itself at `PV`, and `CV` may continue to increase past `PV` unless the program resets it or the platform saturates it.
- Counting rate is bounded by the scan time, since one edge is detected per scan at most. Use hardware counters for high-frequency pulses.

---

### Timer Function Blocks: TP, TON, TOF

Timers measure elapsed time between a trigger and an output change. All three share the same interface.

| Pin | Direction | Type | Meaning |
| --- | --- | --- | --- |
| `IN` | Input | `BOOL` | Trigger input. |
| `PT` | Input | `TIME` | Preset time. |
| `Q` | Output | `BOOL` | Timer output. |
| `ET` | Output | `TIME` | Elapsed time. |

#### TON: On-Delay Timer

`Q` becomes `TRUE` after `IN` has been continuously `TRUE` for `PT`. If `IN` goes `FALSE` before `PT` elapses, the timer resets and `Q` stays `FALSE`.

$$Q = (IN \text{ continuously TRUE for } t \ge PT)$$

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Timing : IN rises
    Timing --> Idle : IN falls before PT
    Timing --> Done : ET reaches PT
    Done --> Idle : IN falls
```

| State | `Q` | `ET` |
| --- | --- | --- |
| Idle (`IN = FALSE`) | `FALSE` | `0` |
| Timing (`IN = TRUE`, `ET < PT`) | `FALSE` | Increasing |
| Done (`IN = TRUE`, `ET = PT`) | `TRUE` | Held at `PT` |

#### TOF: Off-Delay Timer

`Q` becomes `TRUE` immediately when `IN` rises. After `IN` falls, `Q` stays `TRUE` for `PT` and then becomes `FALSE`. If `IN` rises again before `PT` elapses, the timing restarts.

| State | `Q` | `ET` |
| --- | --- | --- |
| `IN = TRUE` | `TRUE` | `0` |
| `IN` fell, timing | `TRUE` | Increasing |
| `IN` fell, `ET = PT` | `FALSE` | Held at `PT` |
| `IN = FALSE`, idle | `FALSE` | `0` or `PT` |

(The exact `ET` value shown after timeout varies slightly between implementations.)

#### TP: Pulse Timer

A rising edge on `IN` starts a pulse. `Q` is `TRUE` for exactly `PT`, **regardless of further changes on `IN`** (it is non-retriggerable) during the pulse. After the pulse ends, `Q` returns to `FALSE`, and a new pulse needs `IN` to be `FALSE` and then rise again.

#### Timing Diagram

```mermaid
flowchart LR
    A[IN rises] --> B{Timer type}
    B -- TON --> C[Q rises after PT]
    B -- TOF --> D[Q rises at once, falls PT after IN falls]
    B -- TP --> E[Q high for exactly PT, ignores IN]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img">
<title>TON, TOF, and TP Timing Behavior (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">TON, TOF, and TP Timing Behavior (svg_diagram)</text>

<text x="20" y="75" font-family="sans-serif" font-size="12" fill="`#111111`">IN</text>

<polyline points="80,90 140,90 140,60 380,60 380,90 560,90 560,60 640,60 640,90 720,90" fill="none" stroke="`#1f5fbf`" stroke-width="2" />

<text x="20" y="145" font-family="sans-serif" font-size="12" fill="`#111111`">TON Q</text>

<polyline points="80,170 220,170 220,140 380,140 380,170 720,170" fill="none" stroke="`#2e8b2e`" stroke-width="2" />

<text x="20" y="215" font-family="sans-serif" font-size="12" fill="`#111111`">TOF Q</text>

<polyline points="80,240 140,240 140,210 460,210 460,240 560,240 560,210 720,210" fill="none" stroke="`#cc8800`" stroke-width="2" />

<text x="20" y="285" font-family="sans-serif" font-size="12" fill="`#111111`">TP Q</text>

<polyline points="80,310 140,310 140,280 220,280 220,310 560,310 560,280 640,280 640,310 720,310" fill="none" stroke="`#cc0000`" stroke-width="2" />

<line x1="140" y1="50" x2="140" y2="335" stroke="#999999" stroke-width="1" stroke-dasharray="4,4" />
<line x1="220" y1="50" x2="220" y2="335" stroke="#999999" stroke-width="1" stroke-dasharray="4,4" />
<line x1="380" y1="50" x2="380" y2="335" stroke="#999999" stroke-width="1" stroke-dasharray="4,4" />
<line x1="460" y1="50" x2="460" y2="335" stroke="#999999" stroke-width="1" stroke-dasharray="4,4" />

<text x="180" y="348" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">PT</text>

<text x="420" y="348" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">PT</text>

</svg>

The diagram is schematic. Example: IN is high from the first dashed line to the third. The second dashed line marks `PT` after the rise, and the fourth dashed line marks `PT` after the fall. In the later part of the trace, a shorter input pulse is shorter than `PT`, so `TON` never reaches `Q`, while `TOF` still holds and `TP` still produces a full pulse.

#### Timer Accuracy and Scan Effects

**Refresher:** The PLC executes the program once per **scan**, with scan time $T_{scan}$. Timer function blocks are updated when called.

Because timers update per call (or by comparing against a system clock at call time), the actual delay satisfies approximately:

$$PT \le t_{actual} \le PT + T_{scan}$$

The exact bound depends on how the runtime computes elapsed time (system clock difference versus per-scan accumulation). [Inference] Timers based on a system clock typically hold the elapsed value accurate to the clock resolution, but `Q` can only change at scan boundaries.

#### Timer Examples

**Example: motor start delay (TON) and run-on (TOF)**

```iecst
VAR
    tonStartDelay : TON;
    tofRunOn      : TOF;
END_VAR

tonStartDelay(IN := bStartRequest, PT := T#5S);
bMotorRun := tonStartDelay.Q;

tofRunOn(IN := bFanDemand, PT := T#30S);       // fan keeps running 30 s after demand ends
bFanRun := tofRunOn.Q;
```

**Example: fixed-width pulse (TP)**

```iecst
VAR
    tpHorn : TP;
END_VAR

tpHorn(IN := bAlarmEvent, PT := T#2S);
bHorn := tpHorn.Q;                              // horn sounds for exactly 2 s
```

**Example: flasher (two timers)**

```iecst
VAR
    tonOff  : TON;
    tonOn   : TON;
    bFlash  : BOOL;
END_VAR

tonOff(IN := NOT bFlash, PT := T#500MS);
tonOn (IN := bFlash,     PT := T#500MS);

IF tonOff.Q THEN
    bFlash := TRUE;
ELSIF tonOn.Q THEN
    bFlash := FALSE;
END_IF
```

The duty cycle and period depend on the preset times and scan jitter. Many platforms provide a dedicated `BLINK` block, which is a vendor extension.

#### Timer Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Timer called only inside a `CASE` branch | Stale `Q` and `ET` on re-entry, platform-dependent. | Call timers every scan, outside branches. |
| `PT` changed while timing | Behavior is implementation-dependent. Some use the new value immediately, some latch the old. | Change `PT` only while `IN` is `FALSE`, or verify behavior. |
| One timer instance shared by two functions | Interleaved resets and incorrect delays. | One instance per timing function. |
| Using `TON` for a pulse | `Q` stays `TRUE` while `IN` is `TRUE`. | Use `TP` or an edge-triggered one-shot. |
| Assuming exact millisecond accuracy | `Q` only changes on scan boundaries. | Account for scan time. Use hardware timers for precision. |
| `TOF` expected to start timing at power-up | No timing occurs until `IN` has been `TRUE` and then falls. | Initialize deliberately and test. |
| Timer elapsed time overflow on very long presets | Type limits (`TIME`, `LTIME`) vary by platform. | Check range, or use a counter for very long durations. |

---

### Retentive Timers and Vendor Extensions

The standard defines `TP`, `TON`, and `TOF`. Many platforms add related blocks. These are **not** part of the standard set, and their names, parameters, and behavior differ.

| Extension | Typical behavior | Caveat |
| --- | --- | --- |
| `TONR` / retentive on-delay | Accumulates time over multiple `IN` pulses and holds the value when `IN` falls, with a separate reset input. | Name and interface vary by vendor. |
| `BLINK` | Generates a periodic on/off signal. | Interface varies. |
| `HYSTERESIS`, `LIMIT_ALARM` | Compares an analog value with high/low limits using a deadband. | Not part of the base standard library in all environments. |
| `PID` and variants | Closed-loop controller. | Algorithm, tuning parameters, and anti-windup differ between vendors. |
| `RAMP`, `INTEGRAL`, `DERIVATIVE` | Continuous-function blocks. | Vendor-specific. |

Always read the vendor's block documentation rather than assuming equivalence with another platform's block of the same name.

---

### Data Type Variants and Typed Overloads

Counters and timers exist in several type variants, mainly to widen range.

| Variant | Count/time type | Notes |
| --- | --- | --- |
| `CTU`, `CTD`, `CTUD` | `INT` | Basic form. |
| `CTU_DINT`, `CTD_DINT`, `CTUD_DINT` | `DINT` | Larger range. |
| `CTU_LINT`, `CTD_LINT`, `CTUD_LINT` | `LINT` | Very large range. |
| `CTU_UDINT`, `CTU_ULINT` and similar | Unsigned | Forms vary. |
| `TP`, `TON`, `TOF` | `TIME` | Basic form. |
| `TP_LTIME`, `TON_LTIME`, `TOF_LTIME` | `LTIME` | Higher resolution and range in Edition 3 environments. |

Edition 3 of the standard defines these typed names. Whether an environment overloads the basic names automatically or requires the typed names explicitly is platform-dependent.

---

### Standard FBs in FBD and CFC

#### FBD Representation

```mermaid
flowchart LR
    BTN[bStartButton] --> RT["R_TRIG (rtStart)"]
    RT -->|Q| TON1["TON (tonDelay)"]
    PT[T#3S] --> TON1
    TON1 -->|Q| SR1["RS (rsMotor)"]
    SR1 -->|Q1| MOT[bMotorRun]
    STP[bStop] --> SR1
```

In this chain, the data dependency enforces the execution order: edge detection first, then the timer, then the latch.

#### CFC Considerations

**Refresher:** **Continuous Function Chart (CFC)** is a free-placement variant of FBD, in which elements can be positioned anywhere and the execution order is determined by an **explicit order number** (or by dependency) rather than by position alone.

With standard blocks in CFC:

- The order of stateful blocks matters when one block's output feeds another in the same scan. Confirm the order numbers so a downstream block reads the **current** scan's output rather than the previous one.
- Feedback connections around a counter or timer (for example, resetting a counter using its own `Q`) introduce a one-scan delay. Make the feedback explicit with a named variable.
- Use the tool's execution-order display to review the sequence.

#### Example: Self-Resetting Counter

```iecst
ctuCase(CU := bBottle, RESET := bResetCase, PV := 24);
bCaseFull   := ctuCase.Q;
bResetCase  := bCaseFull AND bCaseRemoved;       // reset after the case is taken away
```

In this pattern, `bResetCase` is computed from `Q` after the call and is used in the next scan's call, which adds a one-scan delay on purpose. Avoid resetting the counter using its own `Q` directly with no `bCaseRemoved` condition, since it can reset itself in the scan after reaching `PV`, which makes `Q` a one-scan pulse that downstream logic may or may not catch.

---

### Combining Standard Blocks: Common Patterns

#### Pattern 1: Debounced Input

```iecst
tonDebounce(IN := bRawSwitch, PT := T#50MS);
bCleanSwitch := tonDebounce.Q;
```

Only changes lasting at least 50 ms pass through the `TON`. The resulting signal rises 50 ms later than the raw signal. Falling edges pass immediately, because `TON` resets as soon as `IN` falls.

#### Pattern 2: Start/Stop with Fault Latch and Reset

```iecst
rtReset(CLK := bResetPB);
rsFault(SET := bOverload OR bFeedbackLoss, RESET1 := rtReset.Q AND NOT bOverload);
bFault := rsFault.Q1;
bRunPermit := bAutoMode AND NOT bFault;
```

The reset is edge-triggered, and it only clears the fault if the cause has disappeared, because `RS` is reset-dominant but `SET` would reassert immediately otherwise.

#### Pattern 3: Feedback Confirmation Timeout

```iecst
tonFbkWdg(IN := bMotorCmd AND NOT bMotorRunning, PT := T#5S);
bMotorFbkFault := tonFbkWdg.Q;
```

If a command is on but the confirmation signal does not arrive within 5 s, a fault is raised.

#### Pattern 4: Production Counter with Shift Reset

```iecst
rtShiftStart(CLK := bShiftStart);
ctuShift(CU := bProductDetected, RESET := rtShiftStart.Q, PV := 32767);
nShiftProduction := ctuShift.CV;
```

#### Pattern 5: Delayed Alarm with Latch

```iecst
tonAlmDelay(IN := fTankLevel > HIGH_LIMIT, PT := T#10S);
srAlarm(SET1 := tonAlmDelay.Q, RESET := bAlarmAck AND NOT tonAlmDelay.Q);
bHighLevelAlarm := srAlarm.Q1;
```

The delay filters brief level spikes, and the `SR` block holds the alarm until acknowledged after the condition clears.

#### Pattern 6: Cascade of Standard Blocks

```mermaid
flowchart LR
    RAW[Raw sensor] --> DB[TON debounce]
    DB --> EDGE[R_TRIG]
    EDGE --> CNT[CTU counter]
    CNT --> CMP["Q when CV >= PV"]
    CMP --> LATCH[SR alarm latch]
    LATCH --> OUT[Alarm output]
```

---

### Equivalent Behavior in Structured Text

Understanding the internal logic helps in debugging and in porting code. The following ST implementations illustrate the behavior. They are explanatory models, not vendor source.

```iecst
// R_TRIG model
FUNCTION_BLOCK R_TRIG_Model
VAR_INPUT  CLK : BOOL; END_VAR
VAR_OUTPUT Q   : BOOL; END_VAR
VAR        M   : BOOL; END_VAR
Q := CLK AND NOT M;
M := CLK;
END_FUNCTION_BLOCK
```

```iecst
// CTU model
FUNCTION_BLOCK CTU_Model
VAR_INPUT
    CU    : BOOL;
    RESET : BOOL;
    PV    : INT;
END_VAR
VAR_OUTPUT
    Q  : BOOL;
    CV : INT;
END_VAR
VAR
    CU_M : BOOL;
END_VAR

IF RESET THEN
    CV := 0;
ELSIF CU AND NOT CU_M AND (CV < 32767) THEN
    CV := CV + 1;
END_IF
CU_M := CU;
Q    := (CV >= PV);
END_FUNCTION_BLOCK
```

```iecst
// TON model (clock-difference style)
FUNCTION_BLOCK TON_Model
VAR_INPUT
    IN : BOOL;
    PT : TIME;
END_VAR
VAR_OUTPUT
    Q  : BOOL;
    ET : TIME;
END_VAR
VAR
    tStart  : TIME;
    bTiming : BOOL;
END_VAR

IF NOT IN THEN
    Q := FALSE;
    ET := T#0S;
    bTiming := FALSE;
ELSE
    IF NOT bTiming THEN
        tStart  := CurrentTime();       // placeholder for a system time function
        bTiming := TRUE;
    END_IF
    ET := CurrentTime() - tStart;
    IF ET >= PT THEN
        ET := PT;
        Q  := TRUE;
    END_IF
END_IF
END_FUNCTION_BLOCK
```

`CurrentTime()` is a placeholder name for a vendor-specific monotonic time source. Real implementations differ in time source, resolution, and handling of overflow.

---

### Behavior Under Special Conditions

| Condition | Typical behavior | Notes |
| --- | --- | --- |
| **Cold start** | Instances take initial values (`Q = FALSE`, `ET = 0`, `CV = 0`). | Declared initial values apply. |
| **Warm restart** | Retentive instances keep state, others reinitialize. | Semantics are vendor-specific. |
| **Online change (program download while running)** | Instances may keep or lose state. | Platform-specific. Test before relying on it. |
| **Switching to STOP and back** | Timers may keep elapsed time or reset. | Vendor-specific. |
| **Instance not called** | State frozen, outputs stale. | Never rely on stale outputs. |
| **Forcing an FB output** | Possible in some tools, but it can break assumptions. | Use with caution on live equipment. |
| **Very long presets** | `TIME` range is finite, and `LTIME` or counters may be needed. | Check type limits. |

> **Safety note:** Standard function blocks implement **functional** control. They are not certified safety functions. Emergency stop, guarding, and other safety functions must use certified safety hardware or safety-rated function blocks and development rules defined by the applicable safety standard and the vendor's safety system.

---

### Choosing the Right Block

| Need | Block | Reason |
| --- | --- | --- |
| Delay an action after a condition persists | `TON` | Filters short disturbances. |
| Keep an output on after a condition ends | `TOF` | Run-on. |
| Produce a fixed-length pulse | `TP` | Non-retriggerable and fixed width. |
| Act once per signal change | `R_TRIG` / `F_TRIG` | One-scan pulse. |
| Remember an event until cleared, set wins | `SR` | Set-dominant. |
| Remember an event until cleared, reset wins | `RS` | Stop or fault priority. |
| Count events to a target | `CTU` | Up counter with preset. |
| Count down remaining items | `CTD` | Load preset and decrement. |
| Track a level that goes up and down | `CTUD` | Inventory or position count. |
| Accumulate time across interruptions | Vendor retentive timer or an accumulator | Not a standard block. |

```mermaid
flowchart TD
    A[Need] --> B{Time-based?}
    B -- Yes --> C{Delay on rising or falling?}
    C -- Rising --> TON[Use TON]
    C -- Falling --> TOF[Use TOF]
    B -- Fixed pulse --> TP[Use TP]
    B -- No --> D{Event or count?}
    D -- Single event per change --> E[Use R_TRIG or F_TRIG]
    D -- Count events --> F[Use CTU, CTD, or CTUD]
    D -- Remember state --> G{Which input wins?}
    G -- Set --> SR[Use SR]
    G -- Reset --> RS[Use RS]
```

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Sharing an instance across functions | Corrupted state. | One instance per purpose. |
| Conditional call of a stateful FB | Frozen timers and counters. | Call unconditionally every scan. |
| Reading outputs before the call | One-scan-old values. | Call first, then read. |
| Using level signals for counting | Multiple counts per event. | Counters use `CU`/`CD` edges internally. For custom counting, use `R_TRIG`. |
| Wrong dominance (`SR` versus `RS`) | A stop or reset gets overridden. | Choose per the safety and operating intent, and document it. |
| `PT` changed during timing | Implementation-dependent behavior. | Change when `IN` is `FALSE`. |
| Assuming exact timing | Delay can be up to one scan longer. | Account for scan time. |
| Counter overflow | Wrap or saturation, platform-dependent. | Use `DINT` or larger variants. |
| Missed fast pulses | Pulse shorter than the scan is invisible. | Use hardware counters or interrupts. |
| Assuming vendor extensions are standard | Porting failures. | Check documentation and isolate extensions. |
| Skipping block calls through jumps | Stale state. | Reset or reinitialize explicitly after skipping. |
| Edge detector shared across two signals | Missed or false edges. | One `R_TRIG`/`F_TRIG` per signal. |

---

### Testing Standard Block Logic

| Test | Method |
| --- | --- |
| **Timer behavior** | Force `IN`, observe `ET` and `Q`. Verify `PT` boundary and early drop-out. |
| **Edge detection** | Toggle the input, and confirm `Q` lasts one scan. |
| **Counter limits** | Count to `PV`, past `PV`, and to the type maximum, and observe reset priority. |
| **Dominance** | Assert `SET` and `RESET` simultaneously, and verify the expected winner. |
| **Restart behavior** | Power cycle and warm restart in each state, and check retained values. |
| **Online change** | Modify the program while running, and confirm instance state behavior. |
| **Scan jitter** | Compare measured delays to $PT$ and $PT + T_{scan}$. |

---

### Practice Exercises

1. **Dominance:** Build the same motor latch with `SR` and with `RS`. Assert start and stop simultaneously, and record the output for each.
2. **Edge counting:** Count parts with and without `R_TRIG`. Explain why the second version overcounts.
3. **Timer comparison:** Draw timing diagrams for `TON`, `TOF`, and `TP` for an input that goes high for $0.5 \cdot PT$, low, then high for $2 \cdot PT$.
4. **Flasher design:** Build a 1 Hz flasher with two `TON` blocks, then replace it with a vendor `BLINK` block if one exists, and compare the results.
5. **Debounce:** Implement a 20 ms debounce with `TON`. Explain what happens to a 15 ms noise pulse, and what delay the clean signal carries.
6. **Batch counter:** Build a case packer using `CTU` with `PV := 12`, an automatic reset on case removal, and a "case full" indicator. Verify behavior when bottles keep arriving while the case is full.
7. **Conditional-call bug:** Find the bug in a `CASE` state machine that calls a `TON` only inside one state, and fix it.
8. **Model verification:** Implement the `CTU_Model` above, run it side by side with the platform's `CTU`, and compare outputs over a test sequence including reset and overflow.
9. **Fault logic:** Implement a fault latch with an edge-triggered reset that only clears when the cause is gone, using `RS` and `R_TRIG`.
10. **Array of timers:** Create a block that supervises 16 valve-travel timeouts using an array of `TON` instances, and a summary output.

---

### Best Practices

- **Prefer standard blocks** to hand-built latches, edge detectors, counters, and timers, since the intent is explicit and behavior is documented.
- **Declare one instance per function** and call it exactly once per scan, unconditionally.
- **Name instances with a type prefix** (`ton`, `tof`, `tp`, `rt`, `ft`, `ctu`, `rs`, `sr`) and a descriptive role.
- **Choose bistable dominance deliberately** and document it in a comment.
- **Use edge detection** for single-shot actions, and one detector per signal.
- **Select counter data types** with ample range (`DINT` or larger) for totals.
- **Treat timer delays as** $PT$ to $PT + T_{scan}$, and use hardware timers where precision is critical.
- **Change presets only while idle** unless the platform's behavior is verified.
- **Add timeouts** (`TON` watchdogs) to every step that waits on field feedback.
- **Keep vendor extensions isolated** and documented, to ease porting.
- **Test restart, online-change, and dominance cases** explicitly.
- **Keep safety functions in certified safety logic,** and use standard blocks for functional control only.
- **Confirm platform specifics** (type variants, retention, time base, reset priority, overflow behavior) in the target vendor's documentation.

---

**Conclusion**

The IEC 61131-3 standard function blocks (`SR`, `RS`, `R_TRIG`, `F_TRIG`, `CTU`, `CTD`, `CTUD`, `TP`, `TON`, `TOF`) form the common vocabulary of PLC programming. They provide memory, event detection, counting, and timing with standardized interfaces, and they appear identically in FBD, CFC, Ladder, and Structured Text. Their reliable use depends on a small set of disciplines: one instance per purpose, one unconditional call per scan, deliberate choice of dominance and data type, awareness of scan-time effects on timing and edge detection, and explicit handling of restart and online-change behavior. Vendor-specific extensions and implementation details vary, so confirm them in the target platform's documentation, and keep safety functions in certified safety logic.

**Related Topics**

- FBD networks, signal flow, and execution order
- Continuous Function Chart (CFC) execution-order numbering
- User-defined function blocks and reusable library design
- PID and process-control function blocks
- Analog scaling, hysteresis, and alarm limit blocks
- Retentive memory and restart behavior
- Scan cycle behavior and timer accuracy
- State machines in ST and timer use inside states
- High-speed counters and hardware interrupt inputs
- Testing and simulation of function block logic
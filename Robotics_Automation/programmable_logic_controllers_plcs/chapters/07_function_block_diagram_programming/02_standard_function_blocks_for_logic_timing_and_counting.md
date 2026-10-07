## Standard Function Blocks for Logic, Timing, and Counting


### Overview

IEC 61131-3 defines a library of **standard function blocks** that supply the stateful building blocks of most PLC programs: bistable (memory) elements, edge detectors, timers, and counters. A **function block (FB)** is a stateful **Program Organization Unit (POU)**, the standard's reusable code container with a declaration part and a body. Each FB is used through an **instance**, a variable of the FB type that owns its own copy of internal data. This is what allows a timer to remember how long it has been running, or a counter to remember its count, between scans.

A **scan** is one cycle of the PLC runtime: read inputs, evaluate logic, write outputs. Standard function blocks update their state only when they are **executed**, so they should be called every scan.

In **Function Block Diagram (FBD)**, the IEC 61131-3 graphical data-flow language, an FB instance is drawn as a rectangle with its instance name above it, input pins on the left, and output pins on the right. The same instance is called in Structured Text (ST) as `Inst(Input := value);` and its outputs are read as `Inst.Output`.

**Key Points**

- The standard defines four families: bistables (`SR`, `RS`), edge detectors (`R_TRIG`, `F_TRIG`), counters (`CTU`, `CTD`, `CTUD`), and timers (`TP`, `TON`, `TOF`).
- Every instance stores its own state, so each instance must be a separate variable used for one purpose.
- Pin names, data type variants, and edge cases are defined by the standard, but vendors may add variants, rename pins, or differ in details. Behavior and syntax may vary by product and version.

### Summary Table

| Family | Blocks | Purpose | State Held |
| --- | --- | --- | --- |
| Bistable | `SR`, `RS` | Set/reset memory with explicit dominance | Output `Q1` |
| Edge detection | `R_TRIG`, `F_TRIG` | One-execution pulse on a transition | Previous input value |
| Counters | `CTU`, `CTD`, `CTUD` | Count events up, down, or both | Current value `CV` |
| Timers | `TP`, `TON`, `TOF` | Pulse, on-delay, off-delay | Elapsed time `ET`, timing status |

### Instantiation and Use

An instance is declared like any variable and called with formal parameters.

```iecst
VAR
    MotorLatch  : RS;
    StartEdge   : R_TRIG;
    PartCounter : CTU;
    DelayTmr    : TON;
END_VAR

StartEdge(CLK := Start_PB);
MotorLatch(SET := StartEdge.Q, RESET1 := Stop_Req);
DelayTmr(IN := MotorLatch.Q1, PT := T#5s);
Motor_Run := DelayTmr.Q;
```

```mermaid
flowchart LR
    T[FB type: TON] --> I1[Instance: DelayTmr1]
    T --> I2[Instance: DelayTmr2]
    I1 --> S1[(Own state: ET, timing flag)]
    I2 --> S2[(Own state: ET, timing flag)]
```

**Key Points**

- Outputs are read through the instance name, for example `DelayTmr.Q` and `DelayTmr.ET`.
- Assigning one FB instance to another is generally not permitted by the base standard.
- In FBD, EN/ENO pins, when present, control whether the block executes. A skipped instance does not update its state.

### Bistable Function Blocks: `SR` and `RS`

A **bistable** is a memory element with a set input and a reset input. The two standard blocks differ only in which input wins when both are TRUE at once.

| Block | Inputs | Output | Dominance |
| --- | --- | --- | --- |
| `SR` | `SET1 : BOOL`, `RESET : BOOL` | `Q1 : BOOL` | Set dominant |
| `RS` | `SET : BOOL`, `RESET1 : BOOL` | `Q1 : BOOL` | Reset dominant |

The `1` in `SET1` and `RESET1` marks the dominant input.

$$Q1_{SR} = SET1 \lor (\lnot RESET \land Q1_{prev})$$



$$Q1_{RS} = \lnot RESET1 \land (SET \lor Q1_{prev})$$

```plaintext
 Start_Req --| SET    Q1 |--- Motor_Run
 Stop_Req  --| RESET1    |
             +-----------+
              MotorLatch (RS)
```

**Output (both inputs TRUE in the same scan)**

| Block | SET or SET1 | RESET or RESET1 | Q1 |
| --- | --- | --- | --- |
| `SR` | TRUE | TRUE | TRUE |
| `RS` | TRUE | TRUE | FALSE |

**Choosing Dominance**

| Application | Preferred Block | Reason |
| --- | --- | --- |
| Motor start/stop | `RS` | Stop must win over start |
| Alarm latch | `SR` | An active fault must not be cleared by an acknowledge |
| Valve open/close command | Depends on the safe state | Choose the state that is safe when both requests occur |

[Unverified: parameter names follow the standard in most tools but may differ in some.]

### Edge Detection Function Blocks: `R_TRIG` and `F_TRIG`

An **edge** is a change in a Boolean between two consecutive executions. `R_TRIG` detects a rising edge (FALSE to TRUE), and `F_TRIG` detects a falling edge (TRUE to FALSE). Each produces `Q` TRUE for exactly one execution.

| Block | Input | Output | Q is TRUE when |
| --- | --- | --- | --- |
| `R_TRIG` | `CLK : BOOL` | `Q : BOOL` | `CLK` changes FALSE to TRUE |
| `F_TRIG` | `CLK : BOOL` | `Q : BOOL` | `CLK` changes TRUE to FALSE |

With $M$ as the stored previous value:

$$Q_{R\_TRIG} = CLK \land \lnot M \qquad Q_{F\_TRIG} = \lnot CLK \land M$$

```iecst
FUNCTION_BLOCK R_TRIG
VAR_INPUT  CLK : BOOL; END_VAR
VAR_OUTPUT Q   : BOOL; END_VAR
VAR        M   : BOOL := FALSE; END_VAR

Q := CLK AND NOT M;
M := CLK;
END_FUNCTION_BLOCK
```

**Output (scan-by-scan)**

| Scan | CLK | R_TRIG.Q | F_TRIG.Q |
| --- | --- | --- | --- |
| 1 | FALSE | FALSE | FALSE |
| 2 | TRUE | TRUE | FALSE |
| 3 | TRUE | FALSE | FALSE |
| 4 | FALSE | FALSE | TRUE |
| 5 | FALSE | FALSE | FALSE |

**Key Points**

- An input that is already TRUE at startup can produce a rising edge on the first scan, depending on how the stored value is initialized. [Unverified: initial memory values differ among vendors.]
- Signals shorter than the scan time may never be sampled, so no edge is produced.
- Never share one instance between two signals, since the stored value would alternate between them.

### Timer Function Blocks: `TP`, `TON`, `TOF`

All three timers share one interface.

| Pin | Direction | Type | Meaning |
| --- | --- | --- | --- |
| `IN` | Input | BOOL | Starts or enables timing |
| `PT` | Input | TIME | Preset time |
| `Q` | Output | BOOL | Timer output |
| `ET` | Output | TIME | Elapsed time |

Timers are updated only when executed, so their accuracy is bounded by the task cycle time. The elapsed time is compared with the preset at each execution.

#### `TON` (On-Delay)

`Q` becomes TRUE after `IN` has been continuously TRUE for `PT`. `ET` counts from zero up to `PT`. When `IN` goes FALSE, `Q` goes FALSE and `ET` resets to zero.

$$Q_{TON} = IN \land (ET \ge PT)$$

```plaintext
 IN  : ___/‾‾‾‾‾‾‾‾‾‾‾‾‾\______
 Q   : ________/‾‾‾‾‾‾‾‾\______
|<-- PT -->|
```

#### `TOF` (Off-Delay)

`Q` becomes TRUE as soon as `IN` becomes TRUE. When `IN` goes FALSE, `Q` stays TRUE for `PT` and then goes FALSE. Timing starts on the falling edge of `IN`.

```plaintext
 IN  : ___/‾‾‾‾‾‾\______________
 Q   : ___/‾‾‾‾‾‾‾‾‾‾‾‾‾\______
|<-- PT -->|
```

#### `TP` (Pulse)

A rising edge on `IN` starts a pulse of length `PT` on `Q`. Further changes on `IN` during the pulse are ignored, so the pulse is not retriggerable.

```plaintext
 IN  : ___/‾\____/‾‾‾‾‾‾‾\______
 Q   : ___/‾‾‾‾‾\_/‾‾‾‾‾‾‾‾‾\___
|<-PT->| |<-- PT -->|
```

| Timer | Q Rises | Q Falls | ET Behavior |
| --- | --- | --- | --- |
| `TON` | `PT` after `IN` rises | When `IN` falls | Counts while `IN` is TRUE, resets when `IN` falls |
| `TOF` | When `IN` rises | `PT` after `IN` falls | Counts after `IN` falls, resets when `IN` rises |
| `TP` | When `IN` rises | `PT` after the pulse started | Counts during the pulse, holds until `IN` falls if still TRUE |

**Example: On-Delay Alarm**

```iecst
VAR
    HighLevelTmr : TON;
END_VAR

HighLevelTmr(IN := Level_High AND Sensor_Ok, PT := T#5s);
Alarm := HighLevelTmr.Q;
```

`Alarm` asserts only after `Level_High` has been TRUE for 5 seconds without interruption.

**Example: Off-Delay Fan**

```iecst
FanTmr(IN := Motor_Run, PT := T#30s);
Fan_Run := FanTmr.Q;   (* with TOF: the fan runs on for 30 s after the motor stops *)
```

Here `FanTmr` is declared as `TOF`.

**Timer Accuracy**

$$t_{error} \lesssim t_{scan}$$

An on-delay of 5 s in a 10 ms task can be late by up to roughly one task cycle. Timer resolution, maximum preset, and behavior for very short presets vary by platform. [Unverified: verify against the target controller's documentation.]

### Counter Function Blocks: `CTU`, `CTD`, `CTUD`

Counters hold an integer **current value** (`CV`) and compare it with a **preset value** (`PV`). The standard defines counters as detecting **rising edges** on their count inputs.

#### `CTU` (Count Up)

| Pin | Direction | Type | Meaning |
| --- | --- | --- | --- |
| `CU` | Input | BOOL | Count up on rising edge |
| `RESET` | Input | BOOL | Reset `CV` to 0 |
| `PV` | Input | INT | Preset value |
| `Q` | Output | BOOL | TRUE when `CV >= PV` |
| `CV` | Output | INT | Current value |

```iecst
Counter(CU := Part_Sensor, RESET := Reset_PB, PV := 100);
Batch_Full := Counter.Q;
Part_Count := Counter.CV;
```

$$Q_{CTU} = (CV \ge PV)$$

#### `CTD` (Count Down)

| Pin | Direction | Type | Meaning |
| --- | --- | --- | --- |
| `CD` | Input | BOOL | Count down on rising edge |
| `LOAD` | Input | BOOL | Load `CV` with `PV` |
| `PV` | Input | INT | Preset value |
| `Q` | Output | BOOL | TRUE when `CV <= 0` |
| `CV` | Output | INT | Current value |

$$Q_{CTD} = (CV \le 0)$$

#### `CTUD` (Count Up and Down)

| Pin | Direction | Type | Meaning |
| --- | --- | --- | --- |
| `CU` | Input | BOOL | Count up on rising edge |
| `CD` | Input | BOOL | Count down on rising edge |
| `RESET` | Input | BOOL | Reset `CV` to 0 |
| `LOAD` | Input | BOOL | Load `CV` with `PV` |
| `PV` | Input | INT | Preset value |
| `QU` | Output | BOOL | TRUE when `CV >= PV` |
| `QD` | Output | BOOL | TRUE when `CV <= 0` |
| `CV` | Output | INT | Current value |

**Example: Parking Lot Occupancy**

```iecst
VAR
    Occupancy : CTUD;
END_VAR

Occupancy(CU := Entry_Gate, CD := Exit_Gate, RESET := Clear_PB, LOAD := FALSE, PV := 50);
Lot_Full  := Occupancy.QU;
Lot_Empty := Occupancy.QD;
Cars      := Occupancy.CV;
```

**Output (scan-by-scan, `CTU` with `PV = 3`)**

| Scan | CU | RESET | CV | Q |
| --- | --- | --- | --- | --- |
| 1 | FALSE | FALSE | 0 | FALSE |
| 2 | TRUE | FALSE | 1 | FALSE |
| 3 | TRUE | FALSE | 1 | FALSE |
| 4 | FALSE | FALSE | 1 | FALSE |
| 5 | TRUE | FALSE | 2 | FALSE |
| 6 | FALSE | FALSE | 2 | FALSE |
| 7 | TRUE | FALSE | 3 | TRUE |
| 8 | TRUE | TRUE | 0 | FALSE |

Scan 3 shows why edge detection is inherent in the counter: a held input adds only one count.

**Key Points**

- The standard also defines typed variants (`CTU_DINT`, `CTU_LINT`, `CTU_UDINT`, and so on) for larger counts. Availability varies by vendor.
- `CV` does not stop at `PV` in the standard. It continues counting until it reaches its data type limit, and behavior at overflow is implementation dependent. [Unverified: check the target platform's overflow and saturation behavior.]
- Some platforms do not edge-detect `CU` and `CD` (level-sensitive counters). Add an `R_TRIG` in front of the count input on such platforms.

### Combined Example: Bottle Filling Station

```iecst
VAR
    BottleEdge   : R_TRIG;
    BottleCount  : CTU;
    FillTmr      : TON;
    BatchLatch   : RS;
    Fill_Cmd     : BOOL;
END_VAR

(* Latch the run state, stop dominant *)
BatchLatch(SET := Start_PB, RESET1 := NOT Stop_Ok OR BottleCount.Q);

(* Each detected bottle produces one count *)
BottleEdge(CLK := Bottle_Present);
BottleCount(CU := BottleEdge.Q, RESET := Batch_Reset, PV := 24);

(* Fill for a fixed time once a bottle is in position *)
FillTmr(IN := BatchLatch.Q1 AND Bottle_Present, PT := T#3s);
Fill_Cmd := BatchLatch.Q1 AND Bottle_Present AND NOT FillTmr.Q;
```

```mermaid
flowchart LR
    S[Start_PB] --> L[RS latch: Batch run]
    ST[Stop or batch complete] --> L
    B[Bottle_Present] --> E[R_TRIG]
    E --> C[CTU: count bottles, PV 24]
    C -->|Q| ST
    L --> AND1[AND]
    B --> AND1
    AND1 --> T[TON: 3 s fill time]
    AND1 --> F[AND NOT TON.Q]
    T --> F
    F --> V[Fill_Cmd]
```

The latch holds the batch state, the edge detector converts the sensor level into one event per bottle, the counter ends the batch at 24, and the timer limits each fill.

### Behavior Under Skipped Execution and Ordering

| Situation | Effect |
| --- | --- |
| Instance in a jumped-over region or with `EN` FALSE | State does not update. A timer's `ET` and an edge detector's stored value go stale |
| Instance called twice per scan with different inputs | The second call corrupts the state used by the first |
| Reader of an FB output placed above the FB call | Reader sees the previous scan's value, so the logic lags by one scan |
| Same instance used for unrelated logic | States interfere, producing false edges, wrong times, or wrong counts |
| Same output variable written from several networks | The last write in the scan wins |

Place each FB call after the logic that computes its inputs and before the logic that consumes its outputs. Call every stateful instance every scan.

### Startup, Retention, and Restart Behavior

- Instances take their declared initial values at cold start. Whether elapsed times, counts, and edge memory survive a warm restart depends on the runtime and on `RETAIN` and `PERSISTENT` declarations. [Unverified: retention semantics and download behavior vary by platform.]
- A retained counter suits totals and hour meters. A retained latch that starts motion can restart equipment unexpectedly, so avoid retaining hazardous run commands.
- Edge detectors may fire once on the first scan. Prime their memory or ignore the first scan with a first-scan flag.

```iecst
VAR RETAIN
    ProductionCount : CTU;   (* total that must survive restart *)
END_VAR
```

### Choosing Between the Blocks

| Need | Block |
| --- | --- |
| Hold a state until cleared, stop must win | `RS` |
| Hold a state, fault must not be cleared while active | `SR` |
| Act once when a signal appears | `R_TRIG` |
| Act once when a signal disappears | `F_TRIG` |
| Delay turn-on, ignore short glitches | `TON` |
| Keep an output on after the input drops | `TOF` |
| Fixed-length output from a trigger | `TP` |
| Count events to a target | `CTU` |
| Count remaining items | `CTD` |
| Track a level that rises and falls | `CTUD` |

### Implementation in Other Languages

| Language | Usage |
| --- | --- |
| Structured Text | `Inst(IN := x, PT := T#5s); y := Inst.Q;` |
| Ladder Diagram | FB box placed on a rung, driven by power flow and optional `EN`/`ENO` |
| Function Block Diagram | Block with instance name, pins wired directly |
| Instruction List | `CAL Inst(IN := x, PT := T#5s)` then `LD Inst.Q`. IL is deprecated in Edition 3 |

### Best Practices

- Declare one instance per purpose, and name it for that purpose (`HighLevelTmr`, `BottleCount`).
- Execute every timer, counter, bistable, and edge detector every scan, outside any skipped region.
- Choose `SR` or `RS` deliberately from the safe failure state, and do not depend on rung placement for dominance.
- Debounce noisy inputs with a filter or `TON` before edge detection or counting.
- Use presets from named constants or parameters instead of magic numbers.
- Provide a reset path for every counter and a defined clear condition for every latch.
- Read outputs after the block call in the same scan to avoid one-scan lag.
- Verify timer behavior against the task cycle time, and use hardware features such as high-speed counter inputs or interrupt tasks for signals faster than the scan.
- Do not use standard blocks alone for safety functions. Safety-related timing, latching, and reset functions should use certified safety components. [Unverified: required performance levels depend on the machine, region, and standards applied.]

### Common Pitfalls

- Sharing one timer, counter, or edge instance between unrelated signals.
- Skipping an instance with a jump or `EN` FALSE, leaving stale state.
- Using `TON` when `TOF` or `TP` semantics are needed, or the reverse.
- Feeding a level-sensitive counter without edge detection, causing one count per scan.
- Assuming a timer is accurate to better than the task cycle time.
- Forgetting the reset or load path on counters, so counts persist across batches.
- Leaving `SR`/`RS` dominance unexamined when both inputs can be TRUE together.
- Retaining a latch that commands motion.
- Expecting to detect input pulses shorter than the scan time.
- Ignoring first-scan edges at startup.
- Assuming pin names, typed variants, and overflow behavior are identical across vendors.

**Conclusion**

The standard function blocks give IEC 61131-3 its core stateful vocabulary: `SR` and `RS` for memory with explicit dominance, `R_TRIG` and `F_TRIG` for turning levels into one-scan events, `TON`, `TOF`, and `TP` for time-based behavior, and `CTU`, `CTD`, and `CTUD` for counting. Using them reliably means giving every instance a single purpose, calling it every scan, ordering calls so inputs are ready before and outputs are consumed after, choosing dominance and retention deliberately, and remembering that timing and edge detection are bounded by the scan cycle.

**Related Topics**

- Function block diagram fundamentals
- Function blocks versus functions and instantiation
- Data flow and execution order in FBD networks
- Timers and counters in ladder logic
- Rising-edge and falling-edge detection instructions
- Seal-in circuits versus `SR`/`RS` bistables
- Scan cycle, task configuration, and timing accuracy
- Retentive memory and restart behavior
- High-speed counters and interrupt-driven inputs
- Creating user-defined function blocks and libraries
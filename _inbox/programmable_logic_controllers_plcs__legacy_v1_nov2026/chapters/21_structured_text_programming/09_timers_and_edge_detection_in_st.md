## Timers and Edge Detection


Two kinds of function block handle events and time in IEC 61131-3 Structured Text (ST): **edge detectors** and **timers**.

- An **edge detector** (`R_TRIG`, `F_TRIG`) converts a signal's *change* into a pulse that lasts exactly one scan.
- A **timer** (`TON`, `TOF`, `TP`) measures elapsed real time against a preset and drives a Boolean output.

A PLC re-executes its program on every scan, so a program naturally sees *levels* (is the input TRUE now?). Most control logic needs *events* (did the input just become TRUE?) and *durations* (has it been TRUE for 2 seconds?). Edge detectors supply the first and timers supply the second.

### Purpose and Role

Typical uses include:

- **Push-button handling:** toggle, one-shot start, long-press versus short-press.
- **Counting and event logging:** one count per part, one log entry per alarm.
- **Signal conditioning:** debouncing noisy contacts, filtering short glitches, holding a signal briefly.
- **Delayed actions:** start delays, run-on delays for fans and pumps, soft-start sequencing.
- **Supervision:** start-confirmation timeouts, valve-travel timeouts, communication watchdogs.
- **Protection:** minimum on-time and minimum off-time for compressors and motors.
- **Timing generation:** blinkers, periodic triggers, fixed-width pulses.

### Scan-Cycle Foundations

A **scan cycle** is the repeating sequence of reading inputs, executing program logic, and writing outputs. The scan period is $T_{scan}$. The program sees each input at the same value for the whole scan, and a signal that changes between scans is observed only on the next scan.

#### Levels versus Edges

A statement guarded by a level condition executes on **every scan** in which the condition holds:

```iecst
IF xPartSensor THEN
    diCount := diCount + 1;      (* WRONG for counting parts: runs every scan while TRUE *)
END_IF;
```

**Output**

With $T_{scan} = 10\ ms$ and a part blocking the sensor for 200 ms, the statement runs about 20 times, so the count rises by about 20 for a single part. An edge-triggered statement runs once per transition:

```iecst
trigPart(CLK := xPartSensor);
IF trigPart.Q THEN
    diCount := diCount + 1;      (* once per part *)
END_IF;
```

#### Scan-Time Limits on Detection

Both phases of a pulse train (high and low) must span at least one scan to be seen as separate events. For a periodic signal, the highest detectable edge frequency is therefore bounded by:

$$f_{max} \le \frac{1}{2\,T_{scan}}$$

For example, with $T_{scan} = 10\ ms$ the bound is 50 Hz. Real limits are lower because of input filters and I/O refresh timing. Signals faster than this need hardware that works independently of the scan, such as high-speed counter inputs or interrupt inputs.

**Key Points**

- Program logic sees a signal's value once per scan. Changes shorter than a scan can be missed.
- Edge detectors compare the current scan's value with the previous call's value.
- Timers measure elapsed time from the controller's system clock, not by counting scans, but they only update when they are called.
- Behavior around input refresh and timer updates varies by platform and task configuration.

### Edge Detection

#### R_TRIG and F_TRIG

Both blocks share the same interface:

| Element | Direction | Type | Description |
| --- | --- | --- | --- |
| `CLK` | Input | `BOOL` | Signal being monitored |
| `Q` | Output | `BOOL` | TRUE for the duration of **one call** when the edge occurs |

| Block | `Q` is TRUE when |
| --- | --- |
| `R_TRIG` (rising edge) | `CLK` is TRUE now and was FALSE at the previous call |
| `F_TRIG` (falling edge) | `CLK` is FALSE now and was TRUE at the previous call |

For scan index $k$, with $CLK_{prev}$ the value of `CLK` at the previous call:

$$Q_R[k] = CLK[k] \land \lnot CLK[k-1] \qquad Q_F[k] = \lnot CLK[k] \land CLK[k-1]$$

Each instance stores the previous value of `CLK` in its own memory, so **every monitored signal needs its own instance**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="Arial, sans-serif" font-size="12">
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-weight="bold" font-size="14" fill="#111111">R_TRIG and F_TRIG Outputs per Scan (svg_diagram)</text>
<line x1="150" y1="40" x2="150" y2="255" stroke="#999999" stroke-dasharray="3,3" />
<line x1="220" y1="40" x2="220" y2="255" stroke="#999999" stroke-dasharray="3,3" />
<line x1="290" y1="40" x2="290" y2="255" stroke="#999999" stroke-dasharray="3,3" />
<line x1="360" y1="40" x2="360" y2="255" stroke="#999999" stroke-dasharray="3,3" />
<line x1="430" y1="40" x2="430" y2="255" stroke="#999999" stroke-dasharray="3,3" />
<line x1="500" y1="40" x2="500" y2="255" stroke="#999999" stroke-dasharray="3,3" />
<line x1="570" y1="40" x2="570" y2="255" stroke="#999999" stroke-dasharray="3,3" />
<line x1="640" y1="40" x2="640" y2="255" stroke="#999999" stroke-dasharray="3,3" />
<line x1="710" y1="40" x2="710" y2="255" stroke="#999999" stroke-dasharray="3,3" />
<text x="20" y="80" fill="#111111">CLK</text>
<text x="20" y="150" fill="#111111">R_TRIG.Q</text>
<text x="20" y="220" fill="#111111">F_TRIG.Q</text>
<path d="M150,90 L290,90 L290,60 L500,60 L500,90 L640,90 L640,60 L710,60" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<path d="M150,160 L290,160 L290,130 L360,130 L360,160 L640,160 L640,130 L710,130" fill="none" stroke="#15803d" stroke-width="2.5" />
<path d="M150,230 L500,230 L500,200 L570,200 L570,230 L710,230" fill="none" stroke="#b45309" stroke-width="2.5" />
<text x="185" y="272" text-anchor="middle" fill="#111111">1</text>
<text x="255" y="272" text-anchor="middle" fill="#111111">2</text>
<text x="325" y="272" text-anchor="middle" fill="#111111">3</text>
<text x="395" y="272" text-anchor="middle" fill="#111111">4</text>
<text x="465" y="272" text-anchor="middle" fill="#111111">5</text>
<text x="535" y="272" text-anchor="middle" fill="#111111">6</text>
<text x="605" y="272" text-anchor="middle" fill="#111111">7</text>
<text x="675" y="272" text-anchor="middle" fill="#111111">8</text>
<text x="430" y="292" text-anchor="middle" fill="#111111">Scan number (each pulse is exactly one scan wide)</text>
</svg>

**Example: scan-by-scan trace**

| Scan | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `CLK` | 0 | 0 | 1 | 1 | 1 | 0 | 0 | 1 |
| `R_TRIG.Q` | 0 | 0 | **1** | 0 | 0 | 0 | 0 | **1** |
| `F_TRIG.Q` | 0 | 0 | 0 | 0 | 0 | **1** | 0 | 0 |

#### Manual Implementation

An edge detector is a stored previous value and two Boolean expressions. A hand-written version is useful where you want direct control of the memory bit, or where a function block instance would be inconvenient:

```iecst
VAR
    xIn     : BOOL;
    xPrev   : BOOL;     (* previous scan's value of xIn *)
    xRise   : BOOL;
    xFall   : BOOL;
END_VAR

xRise := xIn AND NOT xPrev;
xFall := NOT xIn AND xPrev;
xPrev := xIn;           (* update memory LAST, after both edges are computed *)
```

The memory bit must be updated **after** the edge expressions and must be written in exactly one place. Updating it too early makes every edge disappear.

#### First-Scan Behavior

When the controller starts, the previous value of `CLK` is undefined in principle. The usual convention is that the memory starts as FALSE (in the sense of "`CLK` was FALSE before the first call"). Under that convention:

- If `CLK` is already TRUE at the first call, `R_TRIG.Q` can be TRUE on the first scan.
- `F_TRIG.Q` is not TRUE on the first scan when `CLK` starts FALSE.

[Inference] Implementations differ on this point, and retained memory can change the result after a warm restart. If a spurious startup edge would be harmful (for example, counting a part or sending a command), initialize the memory from the live signal on the first scan:

```iecst
VAR
    xInit : BOOL := TRUE;
END_VAR

IF xInit THEN
    xPrev := xIn;       (* adopt the current level; no edge on the first scan *)
    xInit := FALSE;
END_IF;
xRise := xIn AND NOT xPrev;
xPrev := xIn;
```

#### Example: Push-Button Toggle

**Example**

```iecst
PROGRAM PRG_Toggle
VAR
    xPB    : BOOL;       (* momentary push button *)
    xRun   : BOOL;       (* latched run state *)
    trigPB : R_TRIG;
END_VAR

trigPB(CLK := xPB);
IF trigPB.Q THEN
    xRun := NOT xRun;    (* one change per press, regardless of hold time *)
END_IF;
```

**Output**

| Event | `xPB` | `trigPB.Q` | `xRun` |
| --- | --- | --- | --- |
| Idle | FALSE | FALSE | FALSE |
| Button pressed | TRUE | TRUE (one scan) | TRUE |
| Held for 2 seconds | TRUE | FALSE | TRUE |
| Released | FALSE | FALSE | TRUE |
| Pressed again | TRUE | TRUE (one scan) | FALSE |

Without edge detection, `xRun` would flip on every scan while the button is held and the final state would depend on the press duration.

#### Example: Detecting Any Change and Threshold Crossings

**Example**

```iecst
VAR
    xSwitch     : BOOL;
    trigUp      : R_TRIG;
    trigDown    : F_TRIG;
    xSwitchEvt  : BOOL;

    rLevel      : REAL;
    rHighLimit  : REAL := 80.0;
    trigHigh    : R_TRIG;
    diHighCount : DINT;
END_VAR

(* Event on either transition *)
trigUp(CLK := xSwitch);
trigDown(CLK := xSwitch);
xSwitchEvt := trigUp.Q OR trigDown.Q;

(* The CLK input can be any Boolean expression, such as a comparison *)
trigHigh(CLK := (rLevel > rHighLimit));
IF trigHigh.Q THEN
    diHighCount := diHighCount + 1;      (* counts crossings, not scans above the limit *)
END_IF;
```

**Output**

If `rLevel` rises 78, 79, 81, 83, 82, 79, 81, the expression `rLevel > rHighLimit` is FALSE, FALSE, TRUE, TRUE, TRUE, FALSE, TRUE. `diHighCount` increases at the 3rd and 7th values, so two crossings are counted. For a noisy analog signal that hovers around a limit, add hysteresis (separate set and clear thresholds) or a filtering timer, otherwise every small fluctuation produces an edge.

**Key Points**

- `Q` is a one-call pulse. Use it in the same scan, or latch it if a later scan or another task needs it.
- Instances are independent. Do not share one `R_TRIG` between two signals or between two code paths.
- Call every edge detector **unconditionally on every scan**. If the call is skipped (inside an inactive `IF` or `CASE` branch), the stored previous value goes stale and transitions can be missed or produced late.
- `CLK` accepts expressions, so comparisons and combinations of signals can be edge-detected directly.

### Timers

#### The TIME Data Type and Literals

Timer presets and elapsed values use the `TIME` data type. A literal begins with `T#` (or `TIME#`) followed by units:

| Literal | Meaning |
| --- | --- |
| `T#500MS` | 500 milliseconds |
| `T#2S` | 2 seconds |
| `T#1M30S` | 1 minute 30 seconds |
| `T#2H15M` | 2 hours 15 minutes |
| `T#1D4H` | 1 day 4 hours |
| `T#2S500MS` | 2.5 seconds |

The resolution and range of `TIME` depend on the platform. [Inference] Typical values are millisecond resolution, with a 32-bit unsigned range up to about 49.7 days on CODESYS-based systems and a signed 32-bit range of about ±24.8 days on Siemens S7-1200/1500. Some platforms also offer `LTIME` (64-bit, nanosecond resolution) from IEC 61131-3 Edition 3. Rockwell Logix has no IEC `TIME` type for its timers and uses `DINT` presets in milliseconds. Verify the details for your target.

`TIME` values can be compared with the standard operators (`tonX.ET >= T#1S`) and converted to integers with functions such as `TIME_TO_DINT`, which returns milliseconds on common platforms.

#### Common Timer Interface

| Element | Direction | Type | Description |
| --- | --- | --- | --- |
| `IN` | Input | `BOOL` | Start condition (meaning depends on the timer type) |
| `PT` | Input | `TIME` | **Preset time**: the programmed duration |
| `Q` | Output | `BOOL` | Timer output |
| `ET` | Output | `TIME` | **Elapsed time**: the measured duration |

Like all function blocks, each timer is declared as an **instance**, and its internal state is kept between calls:

```iecst
VAR
    tonStartDelay : TON;
END_VAR

tonStartDelay(IN := xRunCmd, PT := T#3S);
xContactor := tonStartDelay.Q;
```

#### Timer Types at a Glance

```mermaid
flowchart TD
    A["Need time-based behavior"] --> B{"Delay a rising signal?"}
    B -- "Yes" --> C["TON: on-delay"]
    B -- "No" --> D{"Keep an output ON after the signal drops?"}
    D -- "Yes" --> E["TOF: off-delay"]
    D -- "No" --> F{"Fixed-width pulse from a trigger?"}
    F -- "Yes" --> G["TP: pulse timer"]
    F -- "No" --> H{"Accumulate time across interruptions?"}
    H -- "Yes" --> I["Retentive timer: TONR or RTO, vendor-specific"]
    H -- "No" --> J["Combine timers, or use a state machine"]
```

| Timer | `Q` rises | `Q` falls | `ET` behavior | Short `IN` activity |
| --- | --- | --- | --- | --- |
| `TON` (on-delay) | `PT` after `IN` becomes TRUE | Immediately when `IN` becomes FALSE | Counts up while `IN` is TRUE, stops at `PT`, resets to 0 when `IN` is FALSE | `IN` TRUE for less than `PT`: `Q` never goes TRUE |
| `TOF` (off-delay) | Immediately when `IN` becomes TRUE | `PT` after `IN` becomes FALSE | Counts up while `IN` is FALSE after a falling edge, stops at `PT`, resets to 0 when `IN` is TRUE | `IN` FALSE for less than `PT`: `Q` stays TRUE |
| `TP` (pulse) | Immediately on a rising edge of `IN` | `PT` after the rising edge, regardless of `IN` | Counts from 0 to `PT` during the pulse, then holds at `PT` while `IN` stays TRUE | Edges during the pulse are ignored |

#### Timing Diagram

The diagram applies one input waveform to all three timers with $PT = 2$ time units.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 390" width="780" height="390" font-family="Arial, sans-serif" font-size="12">
<rect x="0" y="0" width="780" height="390" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-weight="bold" font-size="14" fill="#111111">TON, TOF and TP Responses, PT = 2 Time Units (svg_diagram)</text>
<line x1="185" y1="45" x2="185" y2="335" stroke="#999999" stroke-dasharray="3,3" />
<line x1="295" y1="45" x2="295" y2="335" stroke="#999999" stroke-dasharray="3,3" />
<line x1="405" y1="45" x2="405" y2="335" stroke="#999999" stroke-dasharray="3,3" />
<line x1="460" y1="45" x2="460" y2="335" stroke="#999999" stroke-dasharray="3,3" />
<line x1="542" y1="45" x2="542" y2="335" stroke="#999999" stroke-dasharray="3,3" />
<line x1="570" y1="45" x2="570" y2="335" stroke="#999999" stroke-dasharray="3,3" />
<line x1="652" y1="45" x2="652" y2="335" stroke="#999999" stroke-dasharray="3,3" />
<text x="20" y="90" font-weight="bold" fill="#111111">IN</text>
<text x="20" y="160" font-weight="bold" fill="#111111">TON.Q</text>
<text x="20" y="230" font-weight="bold" fill="#111111">TOF.Q</text>
<text x="20" y="300" font-weight="bold" fill="#111111">TP.Q</text>
<path d="M130,100 L185,100 L185,70 L405,70 L405,100 L460,100 L460,70 L542,70 L542,100 L735,100" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<path d="M130,170 L295,170 L295,140 L405,140 L405,170 L735,170" fill="none" stroke="#15803d" stroke-width="2.5" />
<path d="M130,240 L185,240 L185,210 L652,210 L652,240 L735,240" fill="none" stroke="#b45309" stroke-width="2.5" />
<path d="M130,310 L185,310 L185,280 L295,280 L295,310 L460,310 L460,280 L570,280 L570,310 L735,310" fill="none" stroke="#7e22ce" stroke-width="2.5" />
<text x="470" y="132" font-size="11" fill="#111111">2nd IN pulse 1.5 less than PT: no Q</text>
<text x="335" y="202" font-size="11" fill="#111111">gap 1 less than PT: Q holds</text>
<text x="580" y="272" font-size="11" fill="#111111">IN falls at 7.5, pulse ends at 8</text>
<text x="130" y="355" fill="#111111">t = 0</text>
<text x="185" y="355" text-anchor="middle" fill="#111111">1</text>
<text x="295" y="355" text-anchor="middle" fill="#111111">3</text>
<text x="405" y="355" text-anchor="middle" fill="#111111">5</text>
<text x="460" y="355" text-anchor="middle" fill="#111111">6</text>
<text x="542" y="355" text-anchor="middle" fill="#111111">7.5</text>
<text x="570" y="355" text-anchor="middle" fill="#111111">8</text>
<text x="652" y="355" text-anchor="middle" fill="#111111">9.5</text>
<text x="440" y="378" text-anchor="middle" fill="#111111">Time (arbitrary units)</text>
</svg>

Reading the diagram:

- **TON:** `Q` rises at $t=3$ ($1+PT$), falls with `IN` at $t=5$, and ignores the second `IN` pulse, which lasts only 1.5.
- **TOF:** `Q` rises with `IN` at $t=1$. The gap from 5 to 6 is shorter than `PT`, so `Q` holds. After `IN` falls at 7.5, `Q` falls at $7.5+PT=9.5$.
- **TP:** each rising edge produces a full 2-unit pulse (1 to 3, then 6 to 8). The pulse from 6 to 8 continues after `IN` falls at 7.5.

#### TON State Behavior

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle : Q FALSE, ET 0
    Timing : Q FALSE, ET counting
    Done : Q TRUE, ET held at PT
    Idle --> Timing : IN becomes TRUE
    Timing --> Done : ET reaches PT
    Timing --> Idle : IN becomes FALSE
    Done --> Idle : IN becomes FALSE
```

A `TON` is reset only by a call with `IN` FALSE. If `IN` never goes FALSE between two uses, the timer does not restart.

#### Timer Accuracy and the Scan Cycle

A timer evaluates its elapsed time **at each call**. `Q` can therefore change only on a scan in which the block is executed. If $t_{call}$ is the time of the call that first saw `IN` TRUE, the output is set by the first call at which the elapsed time has reached the preset:

$$PT \le t_{Q} - t_{call} < PT + T_{scan}$$

The worst-case relative error caused by this quantization is:

$$\epsilon_{max} \approx \frac{T_{scan}}{PT}$$

For $T_{scan} = 10\ ms$ and $PT = 100\ ms$ the error can reach about 10%. For $PT = 5\ s$ it is about 0.2%. This relation is illustrative. [Inference] Exact behavior depends on how the runtime reads its clock, on task jitter, and on input filtering. The effective delay seen at a physical input also includes input hardware latency and the wait until the next scan.

**Key Points**

- Choose presets that are large compared with the scan period of the task that runs the timer.
- A timer in a 100 ms task cannot give a 20 ms delay.
- On many platforms the timer uses the system clock at each call, so a timer that was not called for a while may complete as soon as it is called again. Other platforms may behave differently. Never rely on skipped calls.

#### Example: Reading ET for an HMI Progress Bar

**Example**

```iecst
VAR
    tonCure   : TON;
    xCureOn   : BOOL;
    rProgress : REAL;        (* percent, 0..100 *)
END_VAR

tonCure(IN := xCureOn, PT := T#20S);

IF TIME_TO_DINT(tonCure.PT) > 0 THEN
    rProgress := LIMIT(0.0,
                       DINT_TO_REAL(TIME_TO_DINT(tonCure.ET)) * 100.0
                       / DINT_TO_REAL(TIME_TO_DINT(tonCure.PT)),
                       100.0);
ELSE
    rProgress := 100.0;      (* zero preset: already complete *)
END_IF;
```

**Output**

| `tonCure.ET` | `rProgress` |
| --- | --- |
| `T#0S` | 0.0 |
| `T#5S` | 25.0 |
| `T#10S` | 50.0 |
| `T#20S` | 100.0 |

When `xCureOn` goes FALSE, `ET` resets to zero and the progress returns to 0.0. Conversion function names (`TIME_TO_DINT`) and the returned unit can differ by platform.

#### Retentive Timers

A **retentive timer** keeps its accumulated time when `IN` goes FALSE and continues from that value when `IN` returns TRUE. A separate reset input or instruction clears it. IEC 61131-3 does not include one among its three standard timers. It is provided as `TONR` (Siemens and others) or `RTO` (Rockwell). Retaining the value across a **power cycle** is a different feature, controlled by the platform's retain or persistent variable mechanism.

### Combining Edge Detection and Timers

#### Example: Symmetric Input Debounce

A mechanical contact can chatter for tens of milliseconds. An on-delay filters the rising side, and a second on-delay watching the inverted signal filters the falling side.

**Example**

```iecst
PROGRAM PRG_Debounce
VAR
    xRaw      : BOOL;          (* raw input *)
    xClean    : BOOL;          (* debounced result *)
    tonRise   : TON;
    tonFall   : TON;
END_VAR

tonRise(IN := xRaw,     PT := T#50MS);
tonFall(IN := NOT xRaw, PT := T#50MS);

IF tonRise.Q THEN
    xClean := TRUE;            (* raw has been TRUE for 50 ms *)
ELSIF tonFall.Q THEN
    xClean := FALSE;           (* raw has been FALSE for 50 ms *)
END_IF;
```

**Output**

| Time (ms) | `xRaw` | `tonRise.Q` | `tonFall.Q` | `xClean` |
| --- | --- | --- | --- | --- |
| 0 | FALSE | FALSE | TRUE (settled) | FALSE |
| 100 | TRUE (bounce begins) | FALSE | FALSE | FALSE |
| 110 | FALSE (bounce) | FALSE | FALSE | FALSE |
| 120 | TRUE (stable) | FALSE | FALSE | FALSE |
| 170 | TRUE | TRUE | FALSE | **TRUE** |

The debounce time should be well above the contact bounce time and well above the task cycle time. Edge detectors placed on `xClean` then produce one clean event per actual operation.

#### Example: Delay-On and Run-On for a Cooling Fan

**Example**

```iecst
VAR
    xTempHigh   : BOOL;
    tonFanOn    : TON;
    tofFanOff   : TOF;
    xFan        : BOOL;
END_VAR

tonFanOn(IN := xTempHigh,   PT := T#10S);    (* ignore short temperature spikes *)
tofFanOff(IN := tonFanOn.Q, PT := T#30S);    (* keep running 30 s after cooling *)
xFan := tofFanOff.Q;
```

**Output**

`xTempHigh` is TRUE from $t=0$ to $t=15\ s$:

| Time (s) | `xTempHigh` | `tonFanOn.Q` | `xFan` |
| --- | --- | --- | --- |
| 0 to 10 | TRUE | FALSE | FALSE |
| 10 to 15 | TRUE | TRUE | TRUE |
| 15 to 45 | FALSE | FALSE | TRUE (run-on) |
| After 45 | FALSE | FALSE | FALSE |

A temperature spike shorter than 10 s never starts the fan.

#### Example: Fixed-Width Pulse and Retriggerable Pulse

`TP` produces a pulse of exactly `PT` after a trigger, even if the trigger is only one scan long. It ignores further triggers while the pulse runs.

**Example**

```iecst
VAR
    xTrigger     : BOOL;
    tpHorn       : TP;
    tofRetrig    : TOF;
    xHorn        : BOOL;
    xRetrigOut   : BOOL;
END_VAR

(* Fixed pulse: 3 s no matter how long or short the trigger is *)
tpHorn(IN := xTrigger, PT := T#3S);
xHorn := tpHorn.Q;

(* Retriggerable one-shot: each new trigger restarts the hold time *)
tofRetrig(IN := xTrigger, PT := T#3S);
xRetrigOut := tofRetrig.Q;
```

**Output**

If `xTrigger` is TRUE for one scan at $t=0$ and again at $t=2\ s$:

| Output | Result |
| --- | --- |
| `xHorn` | TRUE from 0 to 3 s. The second trigger at 2 s is ignored. |
| `xRetrigOut` | TRUE from 0 until about 5 s (3 s after the last trigger, plus about one scan) |

#### Example: Blinker

**Example**

```iecst
VAR
    xBlinkEnable : BOOL;
    xBlink       : BOOL;
    tonLow       : TON;
    tonHigh      : TON;
END_VAR

tonLow (IN := xBlinkEnable AND NOT xBlink, PT := T#500MS);
tonHigh(IN := xBlinkEnable AND xBlink,     PT := T#500MS);

IF NOT xBlinkEnable THEN
    xBlink := FALSE;
ELSIF tonLow.Q THEN
    xBlink := TRUE;
ELSIF tonHigh.Q THEN
    xBlink := FALSE;
END_IF;
```

**Output**

With `xBlinkEnable` TRUE, `xBlink` alternates between FALSE for about 500 ms and TRUE for about 500 ms. [Inference] Each half-period is `PT` plus up to roughly one or two scan times, so the actual period is slightly longer than 1 s. Libraries often provide a ready-made blink generator for exact periods. Use one if timing accuracy matters.

#### Example: Long Press versus Short Press

**Example**

```iecst
PROGRAM PRG_PressType
VAR
    xPB        : BOOL;
    tonHold    : TON;
    trigLong   : R_TRIG;     (* long-press threshold reached *)
    trigRel    : F_TRIG;     (* button released *)
    xLongSeen  : BOOL;
    xLongEvt   : BOOL;
    xShortEvt  : BOOL;
END_VAR

tonHold(IN := xPB, PT := T#1500MS);
trigLong(CLK := tonHold.Q);
trigRel(CLK := xPB);

xLongEvt  := trigLong.Q;                       (* fires while still holding *)
xShortEvt := trigRel.Q AND NOT xLongSeen;      (* release without a long press *)

IF trigRel.Q THEN
    xLongSeen := FALSE;                        (* re-arm for the next press *)
END_IF;
IF trigLong.Q THEN
    xLongSeen := TRUE;
END_IF;
```

**Output**

| Action | `xLongEvt` | `xShortEvt` |
| --- | --- | --- |
| Press and release after 300 ms | never | one scan, at release |
| Press and hold for 2 s | one scan, at 1.5 s | never (release is flagged as a long press) |

`xLongSeen` is consulted before it is cleared on the release scan, so the order of the last three statements matters.

#### Example: Anti-Short-Cycle Protection (Minimum On and Off Time)

A compressor should run at least 60 s once started and stay off at least 180 s once stopped. Edge detectors start `TP` timers that enforce each window.

**Example**

```iecst
PROGRAM PRG_Compressor
VAR
    xEnable     : BOOL;         (* permissive: faults, interlocks *)
    xDemand     : BOOL;         (* process request *)
    xCompRun    : BOOL;         (* output to the starter *)

    trigStart   : R_TRIG;
    trigStop    : F_TRIG;
    tpMinOn     : TP;
    tpMinOff    : TP;
END_VAR

(* Events from the output state as of the previous scan *)
trigStart(CLK := xCompRun);
trigStop(CLK  := xCompRun);

tpMinOn (IN := trigStart.Q, PT := T#60S);
tpMinOff(IN := trigStop.Q,  PT := T#180S);

xCompRun := (xDemand OR tpMinOn.Q) AND NOT tpMinOff.Q AND xEnable;
```

**Output**

| Time (s) | Event | `xCompRun` |
| --- | --- | --- |
| 0 | `xDemand` becomes TRUE | TRUE |
| 20 | `xDemand` becomes FALSE | TRUE (minimum-on window still active) |
| 60 | Minimum-on window ends | FALSE |
| 100 | `xDemand` TRUE again | FALSE (minimum-off window active) |
| 240 | Minimum-off window ends | TRUE (demand still present) |

The permissive `xEnable` overrides both windows, so a fault or interlock stops the compressor immediately. Protection that must not be bypassed by software, such as machine safety stops, belongs in safety-rated hardware or certified safety function blocks, not in these timers.

#### Example: Communication Watchdog

A partner device toggles a heartbeat bit. Each change resets a timeout timer, and the timer completes only when the heartbeat stops changing.

**Example**

```iecst
VAR
    xHeartbeat   : BOOL;        (* toggled by the remote device *)
    trigHbUp     : R_TRIG;
    trigHbDown   : F_TRIG;
    xHbChanged   : BOOL;
    tonHbLost    : TON;
    xCommFault   : BOOL;
END_VAR

trigHbUp(CLK := xHeartbeat);
trigHbDown(CLK := xHeartbeat);
xHbChanged := trigHbUp.Q OR trigHbDown.Q;

(* IN is FALSE for one scan at each heartbeat change, which resets the timer *)
tonHbLost(IN := NOT xHbChanged, PT := T#3S);
xCommFault := tonHbLost.Q;
```

**Output**

| Condition | `tonHbLost.Q` / `xCommFault` |
| --- | --- |
| Heartbeat toggles at least every 3 s | FALSE |
| Heartbeat stops changing for 3 s | TRUE |
| Heartbeat resumes | FALSE again on the first scan with a change |

The timer's reset relies on a call with `IN` FALSE. The one-scan pulse works because the timer is called every scan.

### Timers in State Machines

A **state machine** here means a program in which a state variable selects the active step, and a `CASE` statement (which runs exactly one branch, chosen by an integer or enumerated selector) dispatches on it. Timers that supervise or time each step must follow two rules:

1. Call the timer **outside** the `CASE`, every scan, with `IN` driven by the state condition.
2. Make sure `IN` goes FALSE for at least one scan when a step is entered, so that the timer restarts.

**Example**

```iecst
PROGRAM PRG_Sequence
VAR
    iStep      : INT := 0;
    iStepPrev  : INT := 0;
    xEntry     : BOOL;
    tonStep    : TON;
    tStepTime  : TIME := T#5S;
    xStart     : BOOL;
    xValveA    : BOOL;
    xValveB    : BOOL;
END_VAR

(* 1. Detect the first scan of a newly entered step *)
xEntry    := (iStep <> iStepPrev);
iStepPrev := iStep;

(* 2. One timer serves all timed steps; IN is FALSE on the entry scan, forcing a restart *)
tonStep(IN := (iStep <> 0) AND NOT xEntry, PT := tStepTime);

(* 3. Outputs default to OFF, steps turn on what they need *)
xValveA := FALSE;
xValveB := FALSE;

CASE iStep OF
    0:  IF xStart THEN
            tStepTime := T#5S;
            iStep     := 10;
        END_IF;

    10: xValveA := TRUE;
        IF tonStep.Q THEN
            tStepTime := T#8S;
            iStep     := 20;
        END_IF;

    20: xValveB := TRUE;
        IF tonStep.Q THEN
            iStep := 0;
        END_IF;
ELSE
    iStep := 0;                      (* invalid step: return to idle *)
END_CASE;
```

**Output**

| Time | Step | `xValveA` | `xValveB` |
| --- | --- | --- | --- |
| `xStart` pulse | 0 to 10 | FALSE | FALSE |
| 0 to 5 s in step 10 | 10 | TRUE | FALSE |
| 5 s | 10 to 20 | TRUE then FALSE | FALSE then TRUE |
| 5 to 13 s | 20 | FALSE | TRUE |
| 13 s | 20 to 0 | FALSE | FALSE |

The entry scan of each step has `IN` FALSE, so the timer is reset, and the previous step's `Q` cannot trigger the new step. Without the `NOT xEntry` term, a timer shared by consecutive steps would keep its old `Q` and the next step would end immediately.

### Arrays of Timers and Edge Detectors

Instances can be arrayed and serviced in a loop, which is practical for banks of identical channels:

**Example**

```iecst
VAR CONSTANT
    C_CH : INT := 8;
END_VAR
VAR
    arrIn     : ARRAY[1..C_CH] OF BOOL;
    arrFilt   : ARRAY[1..C_CH] OF BOOL;
    arrTon    : ARRAY[1..C_CH] OF TON;
    arrTrig   : ARRAY[1..C_CH] OF R_TRIG;
    arrEvt    : ARRAY[1..C_CH] OF BOOL;
    i         : INT;
END_VAR

FOR i := 1 TO C_CH DO
    arrTon[i](IN := arrIn[i], PT := T#100MS);
    arrFilt[i] := arrTon[i].Q;
    arrTrig[i](CLK := arrFilt[i]);
    arrEvt[i]  := arrTrig[i].Q;
END_FOR;
```

Every instance is called once per scan. Do not `EXIT` the loop before all channels have been serviced, because skipped instances stop updating.

### Timestamp-Based Timing

Instead of a timer instance, code can store a system timestamp and compare it later. This suits one-off elapsed-time measurements, logging, and cases with very many short-lived timers. The system time function and its type are platform-specific (for example a `TIME()` function in CODESYS-style runtimes).

```iecst
VAR
    udiNowMs   : UDINT;      (* free-running millisecond count; name varies by platform *)
    udiStartMs : UDINT;
    udiElapsed : UDINT;
    xRunning   : BOOL;
END_VAR

udiNowMs := TIME_TO_UDINT(TIME());         (* platform-dependent source *)

IF NOT xRunning THEN
    udiStartMs := udiNowMs;
    xRunning   := TRUE;
END_IF;

udiElapsed := udiNowMs - udiStartMs;       (* unsigned subtraction is wrap-around safe *)
IF udiElapsed >= 5000 THEN
    xRunning := FALSE;                     (* 5 s elapsed *)
END_IF;
```

**Key Points**

- Subtract the timestamps and compare the **difference**. Comparing absolute times (`udiNow >= udiStart + 5000`) breaks when the counter wraps around.
- A 32-bit millisecond counter wraps after about $2^{32}\ ms \approx 49.7$ days. The subtraction stays correct provided the measured interval itself is shorter than the wrap period.
- Use matching types on both sides. Mixing signed and unsigned values defeats the wrap-around safety.

### Platform Notes

| Platform / Environment | Notes (verify against your version's documentation) |
| --- | --- |
| CODESYS and CODESYS-based runtimes | `TON`, `TOF`, `TP`, `R_TRIG`, `F_TRIG` in the standard library. `TIME` is 32-bit milliseconds. Utility libraries typically add helpers such as a blink generator. A function that reads the system time is available. |
| Beckhoff TwinCAT 3 | CODESYS-compatible syntax. Standard timers and edge detectors in the `Tc2_Standard` library. Timing is bound to the PLC task cycle, and distributed-clock timestamps are available for high-resolution work. |
| Siemens TIA Portal (SCL) | IEC timers `TON`, `TOF`, `TP`, plus the retentive `TONR`, each needing an instance (own instance data block or a multi-instance inside a function block). `R_TRIG` and `F_TRIG` are called as blocks with their own instances. Ladder offers `P_TRIG`/`N_TRIG` with an external memory bit. Signed 32-bit `TIME`. Local variables use the `#` prefix. |
| Rockwell Studio 5000 (Logix) | Timers are `TIMER` structures with `PRE` (preset in ms), `ACC` (accumulated value), and status bits `EN`, `TT`, `DN`. Types are TON, TOF, and the retentive RTO. ST uses dedicated instruction forms (for example `TONR`, `TOFR`, `RTOR`), and the enable condition is passed through a structure member rather than an `IN` parameter. One-shot instructions (`ONS`, `OSRI`, `OSFI`) use a storage bit. Syntax and argument order differ from IEC function blocks, so consult the instruction reference. |
| Other vendors (Omron, Mitsubishi, Schneider, etc.) | Standard timers and edge detectors are usually present. Resolution, range, and the behavior of `ET` after completion vary. |

[Inference] The value of `ET` after a `TON` completes (held at `PT` or continuing to count) and the behavior when `PT` is changed while a timer is running differ between implementations. Do not write logic that depends on either.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Calling a timer or edge detector only inside an `IF` or `CASE` branch | Timer freezes with stale `Q` and `ET`, edges are missed or delayed | Call every instance unconditionally each scan and drive `IN` or `CLK` from the condition |
| Reading `Q` before the call in the same scan | Result is one scan old | Invoke the block first, then read its outputs |
| Sharing one instance between two signals or code paths | Interference through shared state, false or missed edges | One instance per use |
| Declaring a timer or edge detector inside a plain `FUNCTION` | Instance is re-initialized on each call, so the timer never reaches its preset and edges are never held | Use a function block, or pass an instance in from the caller |
| Feeding a one-scan pulse to a `TON` | `IN` drops before `PT`, so `Q` never becomes TRUE | Use `TP`, `TOF`, or a latch to hold `IN` for long enough |
| Expecting a `TON` to restart without `IN` going FALSE | Timer keeps its old `Q` and `ET` | Ensure `IN` is FALSE for at least one call, for example by gating on a state-entry flag |
| Preset too short for the task cycle | Delay is much longer than programmed (quantized to scan period) | Choose `PT` well above $T_{scan}$, or run the logic in a faster task |
| Spurious edge on the first scan or after a restart | Unintended count or command at startup | Initialize the memory from the live level on the first scan, and review retain settings |
| Edge detector on a noisy analog comparison | Many edges around the threshold | Add hysteresis or a debounce timer |
| Missing short pulses | Event not seen when the signal is shorter than one scan | Use hardware latching, interrupt inputs, or high-speed counter inputs |
| Edge pulse produced in one task and consumed in another with a different rate | Pulse missed, or seen more than once | Latch the event with an acknowledge handshake, or consume it in the producing task |
| Several writers to the same timer input | Unpredictable `Q` | One writer per timer input, combine conditions in a single expression |
| Changing `PT` while a timer is running | Behavior differs by platform | Change presets only when the timer is idle, or accept platform-specific behavior after testing |
| Mixing `TIME` and integer units | Wrong durations (seconds versus milliseconds) | Use `T#` literals, and convert explicitly |
| Comparing absolute timestamps that can wrap | Logic fails after the counter overflows | Compare differences using unsigned arithmetic |
| Using timers or edge logic in standard code for safety functions | No guaranteed safety integrity | Use safety-rated hardware or certified safety blocks |

### Best Practices

1. Call every timer and edge detector exactly once per scan, unconditionally, and in a deliberate order.
2. Give each function block instance one purpose and a descriptive prefix such as `ton`, `tof`, `tp`, `trig`.
3. Drive `IN` and `CLK` with Boolean expressions, and avoid placing the timer call itself under a condition.
4. Read outputs immediately after the call.
5. Use `T#` literals or named `TIME` constants for presets, and keep magic numbers out of the logic.
6. Choose preset times comfortably larger than the scan period of the task that runs them.
7. Debounce physical inputs before edge detection when contacts can chatter.
8. Use an edge detector instead of a level for any action that must happen once, such as counting, toggling, or sending a command.
9. Latch events that must survive beyond one scan, and clear them explicitly.
10. Initialize edge memory deliberately where a startup edge would be harmful.
11. Add supervision timers to every sequence step that depends on a field signal, so a stalled step becomes a fault.
12. Expose `PT` and `ET` of key timers to the HMI for diagnostics and commissioning.
13. Use timestamps with unsigned subtraction for long or numerous elapsed-time measurements.
14. Keep safety timing in safety-rated hardware or certified safety programs.

### Testing and Debugging

- **Online monitoring:** Watch `IN`, `PT`, `ET`, and `Q` of each timer in the IDE during operation, and trace `CLK` and `Q` of edge detectors where trending is available.
- **Boundary tests:** Test `IN` pulses just shorter and just longer than `PT`, a `PT` of zero, and `IN` toggling within one scan.
- **Edge tests:** Verify exactly one event per transition, including on the first scan after download, cold start, and warm start.
- **Restart behavior:** Check what happens to timers and edge memory after Stop/Run transitions, power cycles, and online changes, since behavior varies by platform and by retain configuration.
- **Timing accuracy:** Measure the actual delay with a trace or oscilloscope on a physical output, and compare it with the expected $PT$ plus quantization.
- **Scan-time checks:** Record the task's average and maximum cycle time, and confirm that the shortest preset in the task is large relative to them.
- **Simulation caveat:** Forcing inputs or single-stepping on a running controller can distort timer behavior and trigger watchdog faults. Use simulation or an offline test controller for such tests.

**Conclusion**

Edge detectors and timers turn the PLC's repetitive, level-based view of the world into events and durations. `R_TRIG` and `F_TRIG` give one-scan pulses at transitions, and `TON`, `TOF`, and `TP` implement on-delay, off-delay, and pulse behavior against the system clock. Reliable programs call every instance unconditionally on every scan, read outputs after the call, use one instance per signal, and choose presets that are large compared with the scan period. Combined, the two block families cover debouncing, press detection, run-on delays, anti-short-cycle protection, supervision timeouts, and communication watchdogs. Platform differences in startup behavior, timer resolution, and instruction syntax mean the final behavior should always be verified on the target.

**Related Topics**

- Counters (`CTU`, `CTD`, `CTUD`) driven by edge pulses
- Bistable blocks (`SR`, `RS`) and latching logic
- CASE statements and finite state machine design with per-step timers
- Calling functions and function blocks, including instance lifetime and call order
- Scan cycle, task configuration, priorities, and watchdog timers
- Input filtering, hardware interrupts, and high-speed counter inputs
- Retentive timers and retained or persistent variables
- Time and date types (`TIME`, `LTIME`, `DATE_AND_TIME`) and conversion functions
- Alarm handling: latching, acknowledge, shelving, and on-delay filtering
- PID control and sample-time management
- Motion and sequence supervision: start confirmation and travel-time faults
- Communication timeouts and heartbeat monitoring in industrial protocols
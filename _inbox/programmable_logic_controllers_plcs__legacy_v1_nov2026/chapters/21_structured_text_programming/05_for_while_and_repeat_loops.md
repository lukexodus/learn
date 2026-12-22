## FOR, WHILE, and REPEAT Loops


Structured Text (ST), defined in IEC 61131-3, provides three iteration statements: `FOR`, `WHILE`, and `REPEAT`. Each executes a block of statements several times within a single execution of the surrounding code. The control strategy differs for each one:

- `FOR` runs a **known number** of iterations driven by an integer counter.
- `WHILE` tests a Boolean condition **before** each iteration.
- `REPEAT` tests a Boolean condition **after** each iteration, so the body always runs at least once.

Two supporting statements, `EXIT` and `CONTINUE`, alter loop flow from inside the body.

Loops in a PLC behave differently from loops in general-purpose software. A PLC runs under a cyclic scan with a watchdog timer, so every loop must be bounded and finish quickly.

### Purpose and Role

Loops let a program process collections of data and repeat calculations without duplicating code. Typical PLC uses include:

- Summing, averaging, or finding the minimum or maximum of an array of analog readings.
- Shifting values through a buffer, such as a moving-average window or an event history.
- Searching an array for the first element that meets a condition (the first free slot, the first active alarm).
- Initializing or clearing arrays and data structures.
- Calling an array of function block instances, such as 16 motor controllers, from one block of code.
- Computing checksums (XOR/LRC, CRC) over a communication frame.
- Extracting digits or bits from an integer.

### Loops and the Scan Cycle

A PLC executes programs cyclically. This is the **scan cycle**: read inputs into a process image, execute program logic, write the process image to outputs, then perform housekeeping such as communications. The **watchdog timer** is a supervisory timer that triggers a controller fault if a scan (or task cycle) exceeds a configured time limit.

A loop runs to completion **inside one scan**. The controller does not update the input process image, write outputs, or service other tasks of equal or lower priority until the loop ends. Loop execution time therefore adds directly to scan time.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 270" width="700" height="270" font-family="Arial, sans-serif" font-size="12">
<rect x="0" y="0" width="700" height="270" fill="#ffffff" />
<text x="350" y="22" text-anchor="middle" font-weight="bold" font-size="14" fill="#111111">Loop Execution Inside One Scan (svg_diagram)</text>
<rect x="30" y="70" width="70" height="60" fill="#dbeafe" stroke="#1d4ed8" />
<text x="65" y="97" text-anchor="middle" fill="#111111">Read</text>
<text x="65" y="113" text-anchor="middle" fill="#111111">inputs</text>
<rect x="100" y="70" width="400" height="60" fill="#f3f4f6" stroke="#555555" />
<text x="300" y="87" text-anchor="middle" fill="#111111">Program logic</text>
<rect x="190" y="95" width="220" height="30" fill="#fde68a" stroke="#b45309" stroke-width="2" />
<text x="300" y="115" text-anchor="middle" fill="#111111">Loop: N iterations x t_body</text>
<rect x="500" y="70" width="70" height="60" fill="#dcfce7" stroke="#15803d" />
<text x="535" y="97" text-anchor="middle" fill="#111111">Write</text>
<text x="535" y="113" text-anchor="middle" fill="#111111">outputs</text>
<rect x="570" y="70" width="70" height="60" fill="#ede9fe" stroke="#6d28d9" />
<text x="605" y="94" text-anchor="middle" fill="#111111">Comms /</text>
<text x="605" y="110" text-anchor="middle" fill="#111111">housekeeping</text>
<line x1="30" y1="160" x2="640" y2="160" stroke="#333333" marker-end="url(#arrLoop)" />
<text x="335" y="180" text-anchor="middle" fill="#111111">T_scan (one complete scan)</text>
<line x1="660" y1="55" x2="660" y2="200" stroke="#b91c1c" stroke-width="2" stroke-dasharray="6,4" />
<text x="660" y="215" text-anchor="middle" fill="#b91c1c">Watchdog</text>
<text x="660" y="230" text-anchor="middle" fill="#b91c1c">limit</text>
<text x="300" y="250" text-anchor="middle" fill="#111111">Longer loops lengthen T_scan; exceeding the watchdog limit typically faults the controller</text>
</svg>

The logic portion of scan time scales with the iteration count $N$ and the per-iteration cost $t_{body}$:

$$T_{scan} = T_{in} + T_{logic} + T_{out} + T_{sys}, \qquad T_{logic} \ge N \cdot t_{body}$$

The scan must complete within the watchdog limit:

$$T_{scan} < T_{WDT}$$

For illustration only (not a benchmark), a loop of $N = 1000$ iterations at $t_{body} = 5\ \mu s$ adds about 5 ms to the scan. Actual per-iteration cost depends heavily on the CPU, the compiler, and the operations in the body.

**Key Points**

- A loop executes completely within one scan. It is not spread across scans automatically.
- Input values are typically read once per scan into a process image, so a loop sees the **same** input values on every iteration. Waiting inside a loop for a physical input to change usually never ends (see Common Pitfalls).
- Every loop must have a guaranteed upper bound on iterations.
- Loop execution time counts toward the scan time and the watchdog budget.
- Behavior around I/O refresh, watchdog handling, and task scheduling varies by platform and configuration.

### FOR Loop

#### Syntax

```iecst
FOR <control_variable> := <initial_value> TO <final_value> [BY <step>] DO
    <statements>;
END_FOR;
```

| Element | Description |
| --- | --- |
| Control variable | An integer variable (for example `INT`, `DINT`, `UINT`) that holds the current iteration value |
| Initial value | Expression assigned to the control variable at loop start |
| Final value | Expression that bounds the progression of the control variable (inclusive) |
| `BY <step>` | Optional integer increment per iteration. The default is `1`. A negative step counts down. A step of `0` is invalid |

#### Semantics

1. The control variable is set to the initial value.
2. The loop tests whether the control variable is still within the final value, using `<=` for a positive step and `>=` for a negative step. If it is outside, the loop ends. Because the test comes first, a `FOR` body may execute **zero** times.
3. The body executes.
4. The step is added to the control variable and the process returns to step 2.

The number of iterations for a positive step $k$ with initial value $s$ and final value $e$ is:

$$N = \left\lfloor \frac{e - s}{k} \right\rfloor + 1 \qquad (k > 0,\ e \ge s)$$

If $e < s$ with $k > 0$, then $N = 0$. For a negative step the roles reverse:

$$N = \left\lfloor \frac{s - e}{|k|} \right\rfloor + 1 \qquad (k < 0,\ s \ge e)$$

```mermaid
flowchart TD
    A(["Enter FOR"]) --> B["Set control variable := initial value"]
    B --> C{"Control variable within final value for sign of step?"}
    C -- "No" --> H(["Continue after END_FOR"])
    C -- "Yes" --> D["Execute body"]
    D --> E{"EXIT executed?"}
    E -- "Yes" --> H
    E -- "No" --> F["Control variable := control variable + step"]
    F --> C
```

**Key Points**

- The standard forbids modifying the control variable, and the initial value, final value, and step expressions, from inside the body. The behavior when this is attempted is implementation-specific, and some compilers reject it.
- After normal completion, the control variable's value is implementation-dependent (commonly the first value that failed the test). Do not rely on it. After an `EXIT`, it commonly retains the value at which the loop was exited, but verify this on your platform.
- Use a control variable type wide enough that `final value + step` cannot overflow (see Common Pitfalls).
- IEC 61131-3 defines integer control variables. Do not use `REAL` as a loop counter.

#### Example: Array Statistics

**Example**

```iecst
PROGRAM PRG_TempStats
VAR CONSTANT
    C_N : INT := 8;
END_VAR
VAR
    arrTemp : ARRAY[1..C_N] OF REAL :=
        [21.5, 22.0, 23.1, 22.8, 24.0, 23.5, 22.2, 21.9];
    i       : INT;
    rSum    : REAL;
    rMax    : REAL;
    rMin    : REAL;
    rAvg    : REAL;
END_VAR

rSum := 0.0;
rMax := arrTemp[1];
rMin := arrTemp[1];

FOR i := 1 TO C_N DO
    rSum := rSum + arrTemp[i];
    IF arrTemp[i] > rMax THEN
        rMax := arrTemp[i];
    END_IF;
    IF arrTemp[i] < rMin THEN
        rMin := arrTemp[i];
    END_IF;
END_FOR;

rAvg := rSum / INT_TO_REAL(C_N);
```

**Output**

| Variable | Value |
| --- | --- |
| `rSum` | 181.0 |
| `rMax` | 24.0 |
| `rMin` | 21.5 |
| `rAvg` | 22.625 |

The loop executes 8 times, consistent with $N = \lfloor (8 - 1)/1 \rfloor + 1 = 8$.

#### Example: Counting Down with a Negative Step

A shift buffer must move elements starting from the **end**. Shifting upward from the start would overwrite each element before it could be copied.

**Example**

```iecst
VAR CONSTANT
    C_N : INT := 8;
END_VAR
VAR
    arrHist : ARRAY[1..C_N] OF INT := [1, 2, 3, 4, 5, 6, 7, 8];
    i       : INT;
    iNew    : INT := 9;
END_VAR

(* Shift every element one position toward the end, discarding the last *)
FOR i := C_N TO 2 BY -1 DO
    arrHist[i] := arrHist[i - 1];
END_FOR;

arrHist[1] := iNew;     (* insert the newest sample at the front *)
```

**Output**

| Index | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Before | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| After | 9 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |

This pattern underlies moving-average filters, event history buffers, and FIFO-style data windows.

#### Example: Stepping by More Than One

**Example**

```iecst
VAR
    i        : INT;
    arrEven  : ARRAY[0..9] OF BOOL;
END_VAR

(* Set every second element, starting at index 0 *)
FOR i := 0 TO 9 BY 2 DO
    arrEven[i] := TRUE;
END_FOR;
```

**Output**

Elements 0, 2, 4, 6, and 8 become `TRUE`, and the loop runs 5 times ($N = \lfloor (9-0)/2 \rfloor + 1 = 5$).

### WHILE Loop

#### Syntax

```iecst
WHILE <boolean_expression> DO
    <statements>;
END_WHILE;
```

#### Semantics

1. The Boolean expression is evaluated.
2. If it is `TRUE`, the body executes and the process returns to step 1.
3. If it is `FALSE`, execution continues after `END_WHILE`.

Because the condition is tested first, the body executes **zero or more** times. The body must eventually make the condition `FALSE`. Otherwise the loop never terminates and the watchdog triggers.

```mermaid
flowchart TD
    A(["Enter WHILE"]) --> B{"Condition TRUE?"}
    B -- "No" --> E(["Continue after END_WHILE"])
    B -- "Yes" --> C["Execute body"]
    C --> D{"EXIT executed?"}
    D -- "Yes" --> E
    D -- "No" --> B
```

#### Example: Halving Until a Threshold

**Example**

```iecst
VAR
    diValue    : DINT := 1000;
    iHalvings  : INT  := 0;
END_VAR

WHILE diValue > 10 DO
    diValue   := diValue / 2;      (* integer division truncates *)
    iHalvings := iHalvings + 1;
END_WHILE;
```

**Output**

| Iteration | `diValue` after body | `iHalvings` |
| --- | --- | --- |
| 1 | 500 | 1 |
| 2 | 250 | 2 |
| 3 | 125 | 3 |
| 4 | 62 | 4 |
| 5 | 31 | 5 |
| 6 | 15 | 6 |
| 7 | 7 | 7 |

The loop ends when `diValue` is 7 because `7 > 10` is `FALSE`. If `diValue` were initially 5, the body would never execute.

#### Example: Draining a Queue with a Per-Scan Limit

A `WHILE` loop whose termination depends on external data should carry a **guard counter** that caps its iterations per scan.

**Example**

```iecst
VAR CONSTANT
    C_MAX_PER_SCAN : INT := 20;
END_VAR
VAR
    iQueueCount : INT;      (* number of pending items, maintained elsewhere *)
    iGuard      : INT;
END_VAR

iGuard := 0;
WHILE (iQueueCount > 0) AND (iGuard < C_MAX_PER_SCAN) DO
    (* ... process one item ... *)
    iQueueCount := iQueueCount - 1;
    iGuard      := iGuard + 1;
END_WHILE;
```

**Output**

If 50 items are pending, 20 are processed in this scan and 30 remain for later scans. Scan time stays bounded no matter how large the queue grows.

### REPEAT Loop

#### Syntax

```iecst
REPEAT
    <statements>;
UNTIL <boolean_expression>
END_REPEAT;
```

The expression after `UNTIL` takes **no semicolon**. The semicolon comes after `END_REPEAT`.

#### Semantics

1. The body executes.
2. The Boolean expression is evaluated.
3. If it is `FALSE`, the process returns to step 1.
4. If it is `TRUE`, the loop ends.

The loop continues while the condition is `FALSE` and stops when it becomes `TRUE`. This is the **opposite** polarity of `WHILE`. The body always executes **at least once**.

```mermaid
flowchart TD
    A(["Enter REPEAT"]) --> B["Execute body"]
    B --> C{"EXIT executed?"}
    C -- "Yes" --> F(["Continue after END_REPEAT"])
    C -- "No" --> D{"UNTIL condition TRUE?"}
    D -- "No" --> B
    D -- "Yes" --> F
```

#### Example: Counting Decimal Digits

A `REPEAT` loop suits this task because the value 0 still has one digit, so the body must run at least once.

**Example**

```iecst
VAR
    diInput   : DINT := 12345;
    diTemp    : DINT;
    iDigits   : INT;
END_VAR

diTemp  := ABS(diInput);    (* work on the magnitude *)
iDigits := 0;

REPEAT
    iDigits := iDigits + 1;
    diTemp  := diTemp / 10;
UNTIL diTemp = 0
END_REPEAT;
```

**Output**

| `diInput` | `iDigits` |
| --- | --- |
| 0 | 1 |
| 7 | 1 |
| 10 | 2 |
| 12345 | 5 |

Note that `ABS` of the most negative `DINT` value (-2147483648) overflows, because its magnitude exceeds the `DINT` range. Handle this edge case explicitly if the input can reach that value.

#### Example: Bounded Search for a Free Slot

**Example**

```iecst
VAR CONSTANT
    C_N : INT := 10;
END_VAR
VAR
    arrSlotUsed : ARRAY[1..C_N] OF BOOL;
    iIdx        : INT;
    xFound      : BOOL;
END_VAR

iIdx := 0;
REPEAT
    iIdx := iIdx + 1;
UNTIL (NOT arrSlotUsed[iIdx]) OR (iIdx >= C_N)
END_REPEAT;

xFound := NOT arrSlotUsed[iIdx];
```

**Output**

If slots 1 to 3 are used and slot 4 is free, the loop stops with `iIdx = 4` and `xFound = TRUE`. If all 10 slots are used, it stops with `iIdx = 10` and `xFound = FALSE`. The index never exceeds `C_N`, so the array is never accessed out of range.

### Choosing Between Loops

| Criterion | `FOR` | `WHILE` | `REPEAT` |
| --- | --- | --- | --- |
| Condition tested | Before each iteration (via counter) | Before each iteration | After each iteration |
| Minimum iterations | 0 | 0 | 1 |
| Iteration count known in advance | Yes | No | No |
| Loop continues while | Counter is within the final value | Condition is `TRUE` | Condition is `FALSE` |
| Built-in counter | Yes | No (manual) | No (manual) |
| Typical use | Array traversal, fixed repetitions | Data-dependent processing with a guard | Work that must run once, such as digit extraction |
| Risk of unbounded execution | Low (unless overflow or bound modified) | High without a guard | High without a guard |

**Equivalences**

A `REPEAT` loop can be rewritten as a `WHILE` loop with the condition inverted and the body executed once beforehand (or with a first-pass flag):

```iecst
(* REPEAT form *)
REPEAT
    <body>;
UNTIL <cond>
END_REPEAT;

(* Equivalent WHILE form *)
<body>;
WHILE NOT (<cond>) DO
    <body>;
END_WHILE;
```

A `FOR` loop can be rewritten as a `WHILE` loop with a manual counter:

```iecst
(* FOR form *)
FOR i := 1 TO 10 DO
    <body>;
END_FOR;

(* Approximate WHILE form *)
i := 1;
WHILE i <= 10 DO
    <body>;
    i := i + 1;
END_WHILE;
```

The `FOR` form is preferred because the counter handling is built in. The two forms can still differ in the control variable's value after the loop, and in overflow behavior near the data type's maximum.

### Loop Control: EXIT and CONTINUE

#### EXIT

`EXIT` terminates the **innermost** enclosing loop immediately. Execution resumes at the first statement after that loop's `END_FOR`, `END_WHILE`, or `END_REPEAT`.

**Example**

```iecst
VAR CONSTANT
    C_N : INT := 8;
END_VAR
VAR
    arrTemp : ARRAY[1..C_N] OF REAL :=
        [21.5, 22.0, 23.1, 22.8, 24.0, 23.5, 22.2, 21.9];
    rLimit  : REAL := 23.0;
    i       : INT;
    iFound  : INT;
END_VAR

iFound := 0;                       (* 0 means "not found" *)
FOR i := 1 TO C_N DO
    IF arrTemp[i] > rLimit THEN
        iFound := i;
        EXIT;                      (* stop at the first match *)
    END_IF;
END_FOR;
```

**Output**

| Result | Value |
| --- | --- |
| `iFound` | 3 |
| Iterations executed | 3 (elements 1 and 2 do not match) |
| Elements never examined | 4 to 8 |

#### CONTINUE

`CONTINUE` skips the remainder of the current iteration and proceeds to the next one. In a `FOR` loop the step is applied and the range test is made. In `WHILE` and `REPEAT` loops the condition is evaluated next. `CONTINUE` was introduced in IEC 61131-3 Edition 3, and support varies by platform and version.

**Example**

```iecst
VAR CONSTANT
    C_N : INT := 5;
END_VAR
VAR
    arrSensor : ARRAY[1..C_N] OF REAL :=
        [20.0, -999.0, 22.0, -999.0, 24.0];   (* -999.0 marks a failed sensor *)
    i         : INT;
    rSum      : REAL := 0.0;
    iValid    : INT  := 0;
    rAvg      : REAL;
END_VAR

FOR i := 1 TO C_N DO
    IF arrSensor[i] < -900.0 THEN
        CONTINUE;                  (* skip failed sensors *)
    END_IF;
    rSum   := rSum + arrSensor[i];
    iValid := iValid + 1;
END_FOR;

IF iValid > 0 THEN
    rAvg := rSum / INT_TO_REAL(iValid);
ELSE
    rAvg := 0.0;
END_IF;
```

**Output**

| Variable | Value |
| --- | --- |
| `iValid` | 3 |
| `rSum` | 66.0 |
| `rAvg` | 22.0 |

Where `CONTINUE` is unavailable, wrap the body in `IF <valid> THEN ... END_IF;` to get the same effect.

### Nested Loops

Loops can be nested, which is common for multi-dimensional arrays. `EXIT` affects only the **innermost** loop. To abandon an outer loop, set a flag and test it.

**Example**

```iecst
VAR CONSTANT
    C_ROWS : INT := 3;
    C_COLS : INT := 4;
END_VAR
VAR
    mTable   : ARRAY[1..C_ROWS, 1..C_COLS] OF INT;
    arrRowSum: ARRAY[1..C_ROWS] OF INT;
    r, c     : INT;
END_VAR

FOR r := 1 TO C_ROWS DO
    arrRowSum[r] := 0;
    FOR c := 1 TO C_COLS DO
        mTable[r, c] := r * c;
        arrRowSum[r] := arrRowSum[r] + mTable[r, c];
    END_FOR;
END_FOR;
```

**Output**

| Row `r` | `c`=1 | `c`=2 | `c`=3 | `c`=4 | `arrRowSum[r]` |
| --- | --- | --- | --- | --- | --- |
| 1 | 1 | 2 | 3 | 4 | 10 |
| 2 | 2 | 4 | 6 | 8 | 20 |
| 3 | 3 | 6 | 9 | 12 | 30 |

The inner body executes $3 \times 4 = 12$ times. For nested loops, total iterations multiply, so $N_{total} = N_{outer} \cdot N_{inner}$, which grows quickly.

**Example: leaving two loops with a flag**

```iecst
xDone := FALSE;
FOR r := 1 TO C_ROWS DO
    FOR c := 1 TO C_COLS DO
        IF mTable[r, c] = 9 THEN
            iRowHit := r;
            iColHit := c;
            xDone   := TRUE;
            EXIT;                  (* leaves the inner loop only *)
        END_IF;
    END_FOR;
    IF xDone THEN
        EXIT;                      (* leaves the outer loop *)
    END_IF;
END_FOR;
```

Keep nesting to two levels where possible. Deeper nesting hurts both readability and scan-time predictability.

### Bounding Loop Execution

#### Guard Counters

Any `WHILE` or `REPEAT` loop whose exit depends on data that the loop does not fully control needs an independent iteration cap, as in the queue-draining example above. When the cap is reached with work remaining, record a diagnostic or resume next scan.

#### Spreading Work Across Scans

When a task is too large for one scan, process a fixed chunk per scan and remember the position. In a `PROGRAM` or function block, ordinary `VAR` variables keep their values between scans. Local variables of a plain `FUNCTION` do not, so such a function cannot carry the position itself.

**Example**

```iecst
PROGRAM PRG_ChunkedProcessing
VAR CONSTANT
    C_N     : INT := 500;      (* total elements *)
    C_CHUNK : INT := 25;       (* elements processed per scan *)
END_VAR
VAR
    arrData : ARRAY[1..C_N] OF REAL;
    iIdx    : INT := 1;        (* persists between scans *)
    k       : INT;
END_VAR

FOR k := 1 TO C_CHUNK DO
    arrData[iIdx] := arrData[iIdx] * 0.5;     (* example per-element work *)
    iIdx := iIdx + 1;
    IF iIdx > C_N THEN
        iIdx := 1;             (* wrap and start a new pass *)
        EXIT;
    END_IF;
END_FOR;
```

**Output**

Each scan processes at most 25 elements, so one full pass takes $\lceil 500 / 25 \rceil = 20$ scans. Scan-time impact stays constant regardless of $C\_N$. This trades latency for predictability, and the data may be inconsistent between the start and end of a pass.

#### Avoiding Waits on Physical Events

**Example (anti-pattern)**

```iecst
(* WRONG: waits inside one scan for a sensor that is only refreshed between scans *)
WHILE NOT xSensorAtPosition DO
    ;
END_WHILE;
```

On most controllers `xSensorAtPosition` is read from the process image once per scan, so its value cannot change during the loop. The loop never ends and the watchdog fault occurs. Replace such waits with a state variable that is checked once per scan (for example a `CASE`-based state machine) or with a timer function block.

### Looping over Function Block Instances

An array of function block instances can be serviced in a loop. A **function block** is a program organization unit that stores its internal state in an instance, so each instance retains its own values between calls.

**Example**

```iecst
VAR CONSTANT
    C_MOTORS : INT := 4;
END_VAR
VAR
    arrDelay   : ARRAY[1..C_MOTORS] OF TON;
    arrCmd     : ARRAY[1..C_MOTORS] OF BOOL;
    arrRunning : ARRAY[1..C_MOTORS] OF BOOL;
    i          : INT;
END_VAR

FOR i := 1 TO C_MOTORS DO
    arrDelay[i](IN := arrCmd[i], PT := T#2S);
    arrRunning[i] := arrDelay[i].Q;
END_FOR;
```

**Output**

When `arrCmd[2]` has been `TRUE` for 2 seconds, `arrRunning[2]` becomes `TRUE` while the other entries are unaffected.

**Key Points**

- Every instance must be called once per scan for time-dependent blocks such as `TON` to update correctly. Do not place an `EXIT` before the last instance has been called unless skipping the remaining instances is intended.
- Array-of-instance syntax and how instances are invoked differ by platform (for example, Rockwell Logix timers are structured tags driven with instructions rather than IEC function block instances). Verify against your platform's documentation.

### Platform Notes

| Platform / Environment | Notes (verify against your version's documentation) |
| --- | --- |
| CODESYS and CODESYS-based runtimes | Supports `FOR ... BY`, `WHILE`, `REPEAT`, `EXIT`, and `CONTINUE`. Array bounds can be constants. Functions such as `LOWER_BOUND` and `UPPER_BOUND` are available for arrays. Runtime checks for array bounds may be provided by a library or option. |
| Beckhoff TwinCAT 3 | CODESYS-compatible loop syntax. `EXIT` and `CONTINUE` are supported. Out-of-range array access can be trapped with runtime check functions if enabled. |
| Siemens TIA Portal (SCL) | `FOR ... TO ... BY ... DO ... END_FOR;`, `WHILE ... DO ... END_WHILE;`, `REPEAT ... UNTIL ... END_REPEAT;`, plus `EXIT` and `CONTINUE`. Local variables are prefixed with `#`. Cycle-time monitoring faults occur if a loop runs too long. |
| Rockwell Studio 5000 (Logix ST) | `FOR`, `WHILE`, and `REPEAT` are supported, and `EXIT` is available. `CONTINUE` support varies by version, so verify before use. A task watchdog fault can occur when loops run too long. Controllers may fault on out-of-range array indexes. |
| Other vendors (Omron, Mitsubishi, Schneider, etc.) | Core loop syntax is usually supported. Support for `CONTINUE`, large loop counters, and bound-checking diagnostics varies. |

[Inference] The exact handling of a modified loop bound inside the body, and the control variable's value after the loop ends, differs between compilers. Treat both as undefined and avoid depending on them.

[Inference] Support for short-circuit evaluation of Boolean operators such as `AND` and `OR` varies by compiler. Do not write conditions that rely on it, for example `WHILE (i <= C_N) AND (arr[i] <> 0) DO`. If `i` exceeds `C_N`, the second operand may still be evaluated and cause an out-of-range access. Restructure such logic with nested `IF` statements, or use dedicated short-circuit operators (IEC 61131-3 Edition 3 defines `AND_THEN` and `OR_ELSE`) where your platform supports them.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| `WHILE` or `REPEAT` condition never changes | Infinite loop, watchdog fault, possible controller stop | Guarantee progress in the body and add a guard counter |
| Waiting inside a loop for an input or timer | Process-image values are fixed during a scan, so the loop never ends | Use a state machine or timer blocks that are evaluated once per scan |
| `FOR` counter type too small, such as `USINT` with final value 255 | The counter wraps after 255 and the loop never terminates | Use `INT` or `DINT` with headroom above the final value |
| Modifying the control variable or bound inside a `FOR` body | Non-portable, compiler-dependent behavior | Keep these values read-only inside the body, or use `WHILE` for custom stepping |
| `BY 0` or a step whose sign does not match the direction | Infinite loop or zero iterations | Validate the step. Use `BY -1` for descending ranges |
| Reversed `UNTIL` polarity | Loop exits immediately or never exits | Remember: `UNTIL` stops when the condition becomes `TRUE`, the opposite of `WHILE` |
| Off-by-one in array bounds | Out-of-range access, possible controller fault or memory corruption | Use named bound constants and bound-aware functions where available |
| `REAL` as loop counter | Not permitted by the standard, and accumulated rounding error makes the count unreliable | Use an integer counter and compute the real value: `rX := rStart + INT_TO_REAL(i) * rStep;` |
| Unbounded or very large iteration counts | Long scan times, jitter in other tasks | Bound counts, chunk work across scans, and move heavy loops to lower-priority tasks |
| `EXIT` skipping function block calls | Skipped instances stop updating (timers freeze, edges missed) | Call each instance exactly once per scan outside the exit path |
| Using the control variable after the loop | Value is platform-dependent | Copy the needed index to another variable before leaving the loop |
| Deep nesting | Multiplicative scan time and low readability | Limit nesting to two levels and extract inner loops into functions or function blocks |
| Missing semicolon after `END_FOR`, `END_WHILE`, or `END_REPEAT` | Compile error | Terminate each with a semicolon |
| Semicolon after the `UNTIL` condition | Compile error | Write `UNTIL <cond>` then `END_REPEAT;` |

### Best Practices

1. Prefer `FOR` when the iteration count is known. Use `WHILE` or `REPEAT` only when the count truly depends on data.
2. Give every `WHILE` and `REPEAT` loop an independent maximum-iteration guard.
3. Use named constants for array sizes and loop limits so that the declaration and the loop always match.
4. Keep loop bodies short. Move complex work into functions or function blocks.
5. Avoid I/O waits, blocking calls, and communication handling inside loops.
6. Estimate worst-case loop time against the watchdog budget during design, and re-check it after changes.
7. Use an `INT` or `DINT` control variable and confirm the final value cannot overflow it.
8. Use `EXIT` for early termination such as searches. Use `CONTINUE` only where it improves clarity, and where it is supported.
9. Validate array indexes computed from external data before using them.
10. Spread large jobs across scans with a persistent index and a fixed chunk size.
11. Use loops only for ordinary control logic. Safety functions (emergency stop, safe torque off) belong in safety-rated hardware or safety programs, not in standard ST loops.

### Testing and Debugging

- **Boundary tests:** Test arrays at their lowest and highest valid index, with zero iterations (for example `start > end`), and with exactly one iteration.
- **Termination tests:** For `WHILE` and `REPEAT`, force the exit condition to never occur in a simulation and confirm the guard stops the loop.
- **Scan-time monitoring:** Observe maximum and average scan time or task execution time in the IDE before and after enabling a loop. Keep margin below the watchdog limit.
- **Overflow tests:** For `FOR` loops with small integer types, test with the final value at the type's maximum.
- **Instrumentation:** Expose an iteration counter or "last processed index" variable to the HMI or trace for diagnosis.
- **Behavior caveat:** Breakpoints and single-stepping inside loops on a running controller can interfere with process timing and may trigger watchdog faults. Use them only offline or in simulation, as behavior varies by platform.

**Conclusion**

`FOR`, `WHILE`, and `REPEAT` give Structured Text three ways to repeat work: counted iteration, pre-tested conditional iteration, and post-tested conditional iteration. In a PLC they carry the additional constraint that each loop runs to completion within one scan and adds directly to scan time. Reliable use follows from a few habits: prefer `FOR` where the count is known, guard every conditional loop with an iteration cap, never wait on physical events inside a loop, use integer counters sized to avoid overflow, and move long jobs across scans.

**Related Topics**

- CASE statements and finite state machine design as alternatives to waiting inside loops
- IF/THEN/ELSIF/ELSE selection statements
- Arrays, multi-dimensional arrays, and bounds checking (`ARRAY[lo..hi]`, `LOWER_BOUND`, `UPPER_BOUND`)
- Structures (`STRUCT`) and arrays of structures for batch data processing
- Function blocks, instances, and arrays of function block instances
- Timers (TON, TOF, TP) and edge detection (R_TRIG, F_TRIG)
- Scan cycle, task configuration, priorities, and watchdog timers
- Pointers, references, and indirect addressing for generic buffer processing
- Sorting and searching algorithms in Structured Text
- Checksum and CRC calculation for communication frames
- Moving-average and FIFO buffer implementations
- Runtime error handling and diagnostics for out-of-range access
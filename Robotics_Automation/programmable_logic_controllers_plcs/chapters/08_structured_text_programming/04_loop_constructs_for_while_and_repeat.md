## Loop constructs: FOR, WHILE, and REPEAT


### Overview

Loop constructs repeat a group of statements. Structured Text (ST), the textual language defined in IEC 61131-3, provides three iteration statements:

| Statement | Test Position | Minimum Iterations | Typical Use |
| --- | --- | --- | --- |
| `FOR ... TO ... BY ... DO ... END_FOR;` | Before each iteration (counter-driven) | 0 | Known iteration count: array traversal, summation, initialization |
| `WHILE ... DO ... END_WHILE;` | Before each iteration | 0 | Repeat until a condition changes: searching, draining a buffer |
| `REPEAT ... UNTIL ... END_REPEAT;` | After each iteration | 1 | Body must run at least once, then repeat until a condition is met |

Two supporting statements alter loop flow: `EXIT;` (leave the innermost loop) and, on platforms and editions that support it, `CONTINUE;` (skip to the next iteration).

**The scan-cycle constraint.** Unlike a general-purpose program, a PLC program executes inside a cyclic scan. A loop runs to completion *within a single scan*, and nothing else, including I/O updates and other programs in the same task, executes while it runs. The scan time therefore grows with the loop's work:

$$T_{scan} = T_{input} + T_{logic} + T_{output} + T_{overhead}, \qquad T_{logic} \supseteq N_{iter} \cdot T_{body}$$

and the scan must remain below the watchdog limit:

$$T_{scan} < T_{watchdog}$$

An unbounded or excessively long loop exceeds the watchdog and typically causes a major controller fault and a stop of the CPU. Loop design in PLC code is therefore primarily about **bounding** iterations.

**Key Points**

- Loops execute entirely inside one scan, blocking everything else in the task until they finish.
- A loop must terminate. Prefer bounded forms (`FOR`) or add explicit iteration caps to `WHILE` and `REPEAT`.
- Do not use loops to wait for a physical event (a sensor, a timer, a communication reply). The inputs do not update during the loop, so the condition would never change. Use state machines or timers across scans instead.
- Behavior details (loop variable handling after exit, evaluation of `FOR` bounds, `CONTINUE` support, iteration limits) vary by vendor. Verify against the target platform's documentation.

### Foundational Concepts

#### The Scan Cycle and Blocking Behavior

A scan proceeds as: read inputs, execute programs, write outputs. Input values are captured at the start of the scan (the input image), and outputs are written at the end (the output image). A loop that tests an input variable in its condition therefore sees a frozen value for the entire loop.

```iecst
// WRONG: infinite loop; SensorDone is copied from the input image once per scan
WHILE NOT SensorDone DO
    ;   // waiting cannot work; SensorDone never changes during this scan
END_WHILE;
```

The correct approach is to evaluate the condition once per scan and let the scan repeat naturally:

```iecst
// RIGHT: the scan cycle itself provides the repetition
IF NOT SensorDone THEN
    WaitingLamp := TRUE;
ELSE
    WaitingLamp := FALSE;
END_IF;
```

#### Where Loops Belong

| Suitable | Unsuitable |
| --- | --- |
| Processing arrays and tables of known size | Waiting for I/O, timers, or communications |
| Computing sums, averages, min/max over a buffer | Unbounded searches over external data |
| String and character manipulation of bounded length | Polling loops |
| Initializing or copying data blocks | Operations with unpredictable iteration counts |
| Numerical algorithms with a guaranteed convergence cap | Anything whose runtime depends on field conditions |

### The FOR Loop

#### Syntax

```iecst
FOR counter := start TO end BY step DO
    statements;
END_FOR;
```

- `counter` must be a variable of an integer type (`SINT`, `INT`, `DINT`, etc.).
- `start`, `end`, and `step` are integer expressions. `BY step` is optional and defaults to `1`.
- The loop runs while `counter` has not passed `end`. With a positive step the condition is `counter <= end`; with a negative step it is `counter >= end`.
- If the initial condition is already false (for example `FOR i := 5 TO 1 DO` with default step), the body executes zero times.

#### Execution Flow

```mermaid
flowchart TD
    A[Assign counter := start] --> B{counter within end limit?}
    B -->|Yes| C[Execute loop body]
    C --> D[counter := counter + step]
    D --> B
    B -->|No| E[Leave loop, continue after END_FOR]
    C -->|EXIT statement| E
```

#### Basic Examples

```iecst
VAR
    i     : INT;
    Sum   : REAL;
    Data  : ARRAY[0..9] OF REAL;
END_VAR

// Sum an array
Sum := 0.0;
FOR i := 0 TO 9 DO
    Sum := Sum + Data[i];
END_FOR;

// Count down
FOR i := 9 TO 0 BY -1 DO
    Data[i] := 0.0;
END_FOR;

// Step of 2: even indices only
FOR i := 0 TO 8 BY 2 DO
    Data[i] := 1.0;
END_FOR;
```

Sum computation in mathematical notation:

$$S = \sum_{i=0}^{9} x_i$$

Number of iterations for a positive step:

$$N = \left\lfloor \frac{end - start}{step} \right\rfloor + 1 \quad \text{(if } end \ge start\text{)}$$

For `FOR i := 0 TO 8 BY 2`: $N = \lfloor 8/2 \rfloor + 1 = 5$ iterations (`i` = 0, 2, 4, 6, 8).

#### Rules and Hazards of the Loop Variable

1. **Do not modify the counter inside the body.** The standard forbids assigning to the control variable inside the loop, and compilers may reject it or behave unpredictably.
2. **Value after the loop.** After normal completion, the counter's value is implementation-dependent (commonly `end + step`, but not guaranteed). Do not rely on it after `END_FOR`. Copy the needed index into another variable inside the loop if it is required later.
3. **Overflow at the type limit.** If `end` equals the maximum value of the counter's type, the increment can wrap around and the loop never ends.

```iecst
VAR
    i : SINT;          // range -128..127
END_VAR

// DANGEROUS: i cannot exceed 127, so the loop condition i <= 127 is always true
FOR i := 0 TO 127 DO
    ;
END_FOR;
```

Use a wider counter type (for example `INT` or `DINT`) than the loop bound requires.

4. **Bounds evaluation.** The standard describes bounds and step being evaluated when the loop starts. Some platforms re-evaluate them each iteration. Do not modify variables that appear in the bounds from inside the body.

```iecst
// Avoid: body changes the bound variable
FOR i := 0 TO Count DO
    Count := Count + 1;     // behavior varies by platform; risk of runaway loop
END_FOR;
```

5. **Array bounds.** Make the loop range match the declared array range, or use bound-query functions where available (`LOWER_BOUND` / `UPPER_BOUND` in Edition 3 or vendor libraries).

#### Nested FOR Loops

```iecst
VAR
    Matrix : ARRAY[0..2, 0..3] OF INT;
    r, c   : INT;
    Total  : DINT;
END_VAR

Total := 0;
FOR r := 0 TO 2 DO
    FOR c := 0 TO 3 DO
        Total := Total + INT_TO_DINT(Matrix[r, c]);
    END_FOR;
END_FOR;
```

Nested loops multiply iteration counts:

$$N_{total} = N_{outer} \cdot N_{inner} = 3 \cdot 4 = 12$$

Keep nesting shallow and the products small to protect scan time.

#### Early Exit With EXIT

```iecst
VAR
    i     : INT;
    Found : BOOL;
    Index : INT := -1;
END_VAR

Found := FALSE;
FOR i := 0 TO 99 DO
    IF Table[i] = Target THEN
        Found := TRUE;
        Index := i;      // save the index; do not rely on i after the loop
        EXIT;
    END_IF;
END_FOR;
```

`EXIT` leaves only the innermost loop containing it.

#### Skipping With CONTINUE

```iecst
FOR i := 0 TO 99 DO
    IF Samples[i] < 0.0 THEN
        CONTINUE;         // skip invalid samples
    END_IF;
    ValidSum   := ValidSum + Samples[i];
    ValidCount := ValidCount + 1;
END_FOR;
```

`CONTINUE` was added in later editions and vendor implementations. If it is unavailable, invert the condition:

```iecst
FOR i := 0 TO 99 DO
    IF Samples[i] >= 0.0 THEN
        ValidSum   := ValidSum + Samples[i];
        ValidCount := ValidCount + 1;
    END_IF;
END_FOR;
```

[Unverified: `CONTINUE` availability differs across platforms and versions.]

### The WHILE Loop

#### Syntax

```iecst
WHILE condition DO
    statements;
END_WHILE;
```

- `condition` must be a `BOOL` expression.
- The condition is tested **before** each iteration. If it is `FALSE` at the start, the body never executes.
- The body must alter something the condition depends on, or use `EXIT`, or the loop never terminates.

#### Execution Flow

```mermaid
flowchart TD
    A[Enter WHILE] --> B{condition TRUE?}
    B -->|Yes| C[Execute body]
    C --> B
    B -->|No| D[Leave loop]
    C -->|EXIT statement| D
```

#### Basic Examples

```iecst
VAR
    Index : INT := 0;
    Found : BOOL := FALSE;
END_VAR

// Linear search with a bounded index
WHILE (Index <= 9) AND NOT Found DO
    IF Table[Index] = Target THEN
        Found := TRUE;
    ELSE
        Index := Index + 1;
    END_IF;
END_WHILE;
```

```iecst
// Halve a value until it drops below a limit (guaranteed termination for positive input)
VAR
    v : REAL := 1000.0;
    n : INT  := 0;
END_VAR

WHILE v >= 1.0 DO
    v := v / 2.0;
    n := n + 1;
END_WHILE;
// n = 10 for v = 1000.0
```

The iteration count above is

$$n = \lceil \log_2(1000) \rceil = 10$$

#### Guarded WHILE: Always Add an Iteration Cap

Loops whose termination depends on data (rather than a simple counter) should carry a safety counter.

```iecst
VAR
    Guard : INT := 0;
    CONSTANT_MAX : INT := 1000;
END_VAR

Guard := 0;
WHILE (ErrorEstimate > Tolerance) AND (Guard < 1000) DO
    // iterative refinement step
    Estimate      := Estimate - (Residual / Slope);
    ErrorEstimate := ABS(Residual);
    Guard         := Guard + 1;
END_WHILE;

IF Guard >= 1000 THEN
    ConvergenceFault := TRUE;
END_IF;
```

**Key Points**

- The cap turns a potential watchdog trip into a diagnosable fault flag.
- Choose the cap so that worst-case execution time stays well under the watchdog limit.

#### Condition Evaluation and Short-Circuiting

Do not rely on short-circuit evaluation in loop conditions. In `WHILE (Index <= 9) AND (Table[Index] <> 0) DO`, the second operand may be evaluated even when the first is false, which can read past the array end on some compilers. [Unverified: short-circuit behavior varies by compiler.]

```iecst
// Safer: test the bound in the condition, and the data inside the body
WHILE Index <= 9 DO
    IF Table[Index] = 0 THEN
        EXIT;
    END_IF;
    Index := Index + 1;
END_WHILE;
```

### The REPEAT Loop

#### Syntax

```iecst
REPEAT
    statements;
UNTIL condition
END_REPEAT;
```

- The body executes **at least once**.
- The condition is tested **after** each iteration, and the loop ends when it becomes `TRUE` (opposite polarity to `WHILE`).
- There is no semicolon after the `UNTIL` condition.

#### Execution Flow

```mermaid
flowchart TD
    A[Enter REPEAT] --> B[Execute body]
    B --> C{UNTIL condition TRUE?}
    C -->|No| B
    C -->|Yes| D[Leave loop]
    B -->|EXIT statement| D
```

#### Basic Examples

```iecst
VAR
    Count : INT := 0;
END_VAR

REPEAT
    Count := Count + 1;
UNTIL Count >= 10
END_REPEAT;
// Count = 10
```

```iecst
// Newton-Raphson square root with iteration cap
VAR
    x, a   : REAL;
    Iter   : INT;
END_VAR

a    := 2.0;
x    := a;           // initial guess
Iter := 0;

REPEAT
    x    := 0.5 * (x + a / x);
    Iter := Iter + 1;
UNTIL (ABS(x * x - a) < 0.000001) OR (Iter >= 50)
END_REPEAT;
```

The update rule implemented is:

$$x_{n+1} = \frac{1}{2}\left(x_n + \frac{a}{x_n}\right)$$

Convergence is quadratic near the root, so a handful of iterations typically suffice. The `Iter >= 50` clause is the safety cap. Note that `x` must never be zero, which holds here for `a > 0` and a positive initial guess.

#### When REPEAT Is the Right Choice

Use `REPEAT` when the first pass is unconditional, for example computing a first estimate before any test is meaningful, or processing one item before checking whether more remain. In many other cases `WHILE` is clearer because the guard is at the top.

#### WHILE vs REPEAT Equivalence

```iecst
// REPEAT form
REPEAT
    Body;
UNTIL Done
END_REPEAT;

// Equivalent WHILE form
Body;
WHILE NOT Done DO
    Body;
END_WHILE;
```

The `WHILE` equivalent requires duplicating the body (or a flag), which is the reason `REPEAT` exists.

### Choosing Among the Loops

| Criterion | FOR | WHILE | REPEAT |
| --- | --- | --- | --- |
| Iteration count known in advance | Best | Possible | Possible |
| Data-dependent termination | Use with `EXIT` | Best | Good |
| Body must run at least once | No | No | Yes |
| Risk of infinite loop | Low (bounded counter) | Higher | Higher |
| Loop variable managed automatically | Yes | No | No |
| Readability for array processing | Best | Fair | Fair |

```mermaid
flowchart TD
    Q1{Is the iteration count known before the loop starts?}
    Q1 -->|Yes| F[Use FOR]
    Q1 -->|No| Q2{Must the body run at least once?}
    Q2 -->|Yes| R[Use REPEAT with an iteration cap]
    Q2 -->|No| W[Use WHILE with an iteration cap]
    F --> Q3{Could the work exceed the scan-time budget?}
    R --> Q3
    W --> Q3
    Q3 -->|Yes| S[Split work across scans using an index]
    Q3 -->|No| OK[Implement directly]
```

### Managing Scan Time: Spreading Work Across Scans

When a data set is too large to process in a single scan, process a fixed-size slice per scan and carry the index in a retained variable.

```iecst
VAR
    Data       : ARRAY[0..999] OF REAL;
    Pos        : INT := 0;          // persists between scans
    Slice      : INT;
    LastIdx    : INT;
    RunningSum : REAL;
    Total      : REAL;
    Cycle      : BOOL;              // TRUE for one scan when a pass completes
END_VAR
VAR CONSTANT
    SLICE_SIZE : INT := 50;
END_VAR

Cycle   := FALSE;
LastIdx := MIN(Pos + SLICE_SIZE - 1, 999);

FOR Slice := Pos TO LastIdx DO
    RunningSum := RunningSum + Data[Slice];
END_FOR;

IF LastIdx >= 999 THEN
    Total      := RunningSum;
    RunningSum := 0.0;
    Pos        := 0;
    Cycle      := TRUE;
ELSE
    Pos := LastIdx + 1;
END_IF;
```

With a slice of $S$ elements per scan and $M$ total elements, a full pass completes in

$$N_{scans} = \left\lceil \frac{M}{S} \right\rceil = \left\lceil \frac{1000}{50} \right\rceil = 20 \text{ scans}$$

The trade-off is that the result (`Total`) is up to 20 scans old, and the array may change while it is being processed. Accept this only when the application tolerates it.

### Estimating Worst-Case Loop Time

Estimate the loop's contribution before deploying:

$$T_{loop,max} = N_{max} \cdot T_{body,max}$$

Example: 1000 iterations of a body taking about 2 µs gives roughly 2 ms. [Inference: per-instruction execution times vary greatly by CPU family and cannot be assumed; measure on the target hardware.] Compare the result with the task's cycle time and the watchdog setting, leaving generous margin.

| Check | Question |
| --- | --- |
| Iteration cap | What is the maximum count, and is it enforced in code? |
| Worst-case body | Which branch of the body is slowest? |
| Task period | Does the loop fit within the periodic task interval alongside other logic? |
| Watchdog | Is the total scan time well below the configured limit? |
| Jitter | Does variable loop time disturb time-critical loops (for example PID sampling)? |

### Worked Examples

#### Example 1: Moving Average Over a Circular Buffer

```iecst
FUNCTION_BLOCK FB_MovingAverage
VAR_INPUT
    rNewSample : REAL;
END_VAR
VAR_OUTPUT
    rAverage   : REAL;
END_VAR
VAR
    aBuf   : ARRAY[0..9] OF REAL;
    iHead  : INT := 0;
    iCount : INT := 0;
    i      : INT;
    rSum   : REAL;
END_VAR

aBuf[iHead] := rNewSample;
iHead := (iHead + 1) MOD 10;
IF iCount < 10 THEN
    iCount := iCount + 1;
END_IF;

rSum := 0.0;
FOR i := 0 TO iCount - 1 DO
    rSum := rSum + aBuf[i];
END_FOR;
rAverage := rSum / INT_TO_REAL(iCount);

END_FUNCTION_BLOCK
```

$$\bar{x} = \frac{1}{n}\sum_{i=0}^{n-1} x_i, \qquad n = \min(\text{samples received}, 10)$$

**Output (for inputs 10, 20, 30 on successive scans)**

| Scan | New Sample | iCount | rAverage |
| --- | --- | --- | --- |
| 1 | 10.0 | 1 | 10.0 |
| 2 | 20.0 | 2 | 15.0 |
| 3 | 30.0 | 3 | 20.0 |

#### Example 2: Find Maximum and Its Index

```iecst
VAR
    Values : ARRAY[0..19] OF REAL;
    i      : INT;
    MaxVal : REAL;
    MaxIdx : INT;
END_VAR

MaxVal := Values[0];
MaxIdx := 0;
FOR i := 1 TO 19 DO
    IF Values[i] > MaxVal THEN
        MaxVal := Values[i];
        MaxIdx := i;
    END_IF;
END_FOR;
```

#### Example 3: Bit Counting in a Status Word (WHILE)

```iecst
VAR
    wTemp  : WORD;
    iBits  : INT;
END_VAR

wTemp := wStatus;
iBits := 0;
WHILE wTemp <> 0 DO
    IF (wTemp AND 16#0001) <> 0 THEN
        iBits := iBits + 1;
    END_IF;
    wTemp := SHR(wTemp, 1);       // guaranteed to reach 0 within 16 iterations
END_WHILE;
```

The loop terminates within the word width $w = 16$ iterations because each shift moves a bit toward zero, so the bound is known even though the condition is data-dependent.

#### Example 4: Linear Interpolation Table Lookup

```iecst
VAR
    XTab  : ARRAY[0..6] OF REAL := [0.0, 10.0, 20.0, 40.0, 60.0, 80.0, 100.0];
    YTab  : ARRAY[0..6] OF REAL := [0.0, 5.0, 12.0, 30.0, 50.0, 75.0, 100.0];
    X     : REAL;
    Y     : REAL;
    i     : INT;
    Seg   : INT;
END_VAR

// Find the segment containing X
Seg := 0;
FOR i := 0 TO 5 DO
    IF X >= XTab[i] THEN
        Seg := i;
    END_IF;
END_FOR;

// Interpolate
Y := YTab[Seg] + (X - XTab[Seg]) * (YTab[Seg+1] - YTab[Seg]) / (XTab[Seg+1] - XTab[Seg]);
```

$$y = y_i + (x - x_i)\frac{y_{i+1} - y_i}{x_{i+1} - x_i}$$

For `X = 30.0`: segment `Seg = 2` (between 20 and 40), so $y = 12 + (30-20)\cdot\frac{30-12}{40-20} = 12 + 10 \cdot 0.9 = 21.0$. Add range clamping for `X` outside the table in production code.

#### Example 5: Checksum Over a Byte Array

```iecst
VAR
    Frame    : ARRAY[0..15] OF BYTE;
    i        : INT;
    Checksum : BYTE := 0;
END_VAR

FOR i := 0 TO 14 DO
    Checksum := Checksum XOR Frame[i];
END_FOR;
xFrameValid := (Checksum = Frame[15]);
```

### Loops and Function Blocks

Calling a function block instance (timer, counter, edge detector) inside a loop executes it once per iteration within a single scan. This is nearly always a mistake for timers and counters, because their behavior assumes one call per scan.

```iecst
// WRONG: TON advances ten times per scan and its behavior is no longer time-based per scan
FOR i := 0 TO 9 DO
    Tmr(IN := TRUE, PT := T#5s);
END_FOR;
```

If many identical elements need timers, declare an array of instances and call each exactly once per scan:

```iecst
VAR
    Tmrs   : ARRAY[0..9] OF TON;
    Inputs : ARRAY[0..9] OF BOOL;
    Done   : ARRAY[0..9] OF BOOL;
    i      : INT;
END_VAR

FOR i := 0 TO 9 DO
    Tmrs[i](IN := Inputs[i], PT := T#5s);   // one call per instance per scan
    Done[i] := Tmrs[i].Q;
END_FOR;
```

Each array element is a distinct instance with its own state, so this pattern is correct. Support for calling array-element instances with this syntax varies by platform. [Unverified: check compiler support.]

### Loops and Output Handling

Writing to a physical output inside a loop only updates the output image. The hardware output changes when the scan completes, so toggling an output repeatedly inside a loop produces no visible pulse train.

```iecst
// Does not produce 10 pulses; the physical output shows only the final value at scan end
FOR i := 1 TO 10 DO
    Out := TRUE;
    Out := FALSE;
END_FOR;
```

For pulses use timers or dedicated pulse-train and motion instructions.

### SVG: Loop Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 250" width="700" height="250" font-family="Arial, Helvetica, sans-serif" font-size="12">
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold">FOR vs WHILE vs REPEAT (svg_diagram)</text>
<text x="115" y="45" text-anchor="middle" font-weight="bold">FOR</text>
<rect x="55" y="55" width="120" height="30" fill="#e8f0fe" stroke="#1a56db" />
<text x="115" y="75" text-anchor="middle">init counter</text>
<rect x="55" y="105" width="120" height="30" fill="#fef3c7" stroke="#b45309" />
<text x="115" y="125" text-anchor="middle">test at top</text>
<rect x="55" y="155" width="120" height="30" fill="#dcfce7" stroke="#15803d" />
<text x="115" y="175" text-anchor="middle">body + step</text>
<line x1="115" y1="85" x2="115" y2="105" stroke="#111" marker-end="url(#lp)" />
<line x1="115" y1="135" x2="115" y2="155" stroke="#111" marker-end="url(#lp)" />
<path d="M55 170 L30 170 L30 120 L55 120" fill="none" stroke="#111" marker-end="url(#lp)" />
<text x="115" y="215" text-anchor="middle" font-size="11">0..n iterations</text>
<text x="350" y="45" text-anchor="middle" font-weight="bold">WHILE</text>
<rect x="290" y="80" width="120" height="30" fill="#fef3c7" stroke="#b45309" />
<text x="350" y="100" text-anchor="middle">test at top</text>
<rect x="290" y="140" width="120" height="30" fill="#dcfce7" stroke="#15803d" />
<text x="350" y="160" text-anchor="middle">body</text>
<line x1="350" y1="110" x2="350" y2="140" stroke="#111" marker-end="url(#lp)" />
<path d="M290 155 L265 155 L265 95 L290 95" fill="none" stroke="#111" marker-end="url(#lp)" />
<text x="350" y="215" text-anchor="middle" font-size="11">0..n iterations</text>
<text x="585" y="45" text-anchor="middle" font-weight="bold">REPEAT</text>
<rect x="525" y="80" width="120" height="30" fill="#dcfce7" stroke="#15803d" />
<text x="585" y="100" text-anchor="middle">body</text>
<rect x="525" y="140" width="120" height="30" fill="#fef3c7" stroke="#b45309" />
<text x="585" y="160" text-anchor="middle">UNTIL test</text>
<line x1="585" y1="110" x2="585" y2="140" stroke="#111" marker-end="url(#lp)" />
<path d="M525 155 L500 155 L500 95 L525 95" fill="none" stroke="#111" marker-end="url(#lp)" />
<text x="585" y="215" text-anchor="middle" font-size="11">1..n iterations</text>
</svg>

### Common Errors and Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Infinite loop (condition never changes) | Watchdog fault, CPU stop | Add an iteration cap and make the body change the condition |
| Waiting on an input, timer, or comm result inside a loop | Loop never exits (values frozen for the scan) | Use scan-to-scan state machines |
| Modifying the `FOR` counter in the body | Compile error or undefined behavior | Use `WHILE` if manual index control is needed |
| Relying on the counter value after `END_FOR` | Implementation-dependent | Save the needed index inside the loop |
| Counter type too small for the bound | Wrap-around and endless loop | Use `INT`/`DINT` with sufficient range |
| Array index out of range | Memory corruption or CPU fault | Match loop bounds to array bounds |
| Confusing `UNTIL` polarity with `WHILE` | Loop runs the wrong number of times | Remember: `WHILE` continues while TRUE, `REPEAT` stops when TRUE |
| Semicolon after `UNTIL condition` | Syntax error on some compilers | No semicolon before `END_REPEAT` |
| Calling timers/counters inside a loop on a single instance | Incorrect timing and counting | One call per instance per scan (array of instances) |
| Long loops in fast tasks | Task overruns, missed cycles | Slice the work or move it to a slower task |
| Integer overflow in accumulators | Wrong sums | Use wider accumulator types (`DINT`, `LREAL`) |
| Nested loops with large bounds | Multiplicative scan-time growth | Compute worst-case $N_{outer} \cdot N_{inner}$ |
| Toggling an output repeatedly in a loop | No physical effect | Use timers or pulse instructions |
| Floating-point loop control (`WHILE x <> 1.0`) | Never reaches exact equality | Use tolerances or integer counters |

### Best Practices

1. **Prefer `FOR`** when the count is known, since bounds are explicit and termination is guaranteed by construction.
2. **Cap every data-dependent loop** with an iteration counter and a fault flag on overflow.
3. **Keep loop bodies small** and bounds small. Compute worst-case time and compare it with the scan budget.
4. **Never wait inside a loop.** Let the scan cycle provide repetition, and use state machines for multi-scan activities.
5. **Use wide counter types** and match loop bounds to declared array ranges (or use bound-query functions).
6. **Extract results** (such as found indexes) inside the loop rather than depending on the counter after exit.
7. **Avoid modifying loop bounds or the counter** from inside the body.
8. **Use `EXIT` sparingly** and document it. Multiple exit points complicate reasoning.
9. **Slice large jobs** across scans with a retained index.
10. **Test edge cases:** zero iterations, one iteration, maximum iterations, and the iteration-cap path, using a simulator.
11. **Measure** actual scan time (the controller's scan-time diagnostics) after adding loops.
12. **Keep safety logic loop-free** where possible, so its execution time is fixed and easily analyzed. Safety functions belong on certified safety hardware.

### Testing and Verification Checklist

| Test | Purpose |
| --- | --- |
| Empty range (`start > end`) | Confirms zero-iteration behavior |
| Single iteration | Off-by-one check |
| Full range | Confirms correct totals and index handling |
| Cap reached | Confirms the fault path and no watchdog trip |
| Worst-case data | Measures maximum scan time |
| Negative step | Verifies down-counting bounds |
| Retained-index restart (power cycle) | Verifies sliced processing resumes safely |

### Conclusion

`FOR`, `WHILE`, and `REPEAT` provide bounded and conditional iteration in Structured Text, but PLC execution semantics make loop design unlike general-purpose programming: a loop runs to completion within one scan, blocks all other logic while it runs, and sees frozen input values. `FOR` is the safest choice for known counts, `WHILE` suits data-dependent repetition with a top test, and `REPEAT` guarantees one pass with a bottom test. In all cases, explicit iteration caps, wide counter types, in-range array access, and scan-time budgeting are what keep loops correct and safe. Implementation details such as counter value after exit, bound re-evaluation, and `CONTINUE` support differ by platform, so verify them against the target controller's documentation and test on a simulator or bench system.

### Related Topics

- Conditional statements: `IF` and `CASE`
- Arrays, structures, and user-defined data types in Structured Text
- PLC scan cycle, watchdog timers, and task configuration
- State machine design as an alternative to waiting loops
- Numerical algorithms in PLC code: filtering, interpolation, and root finding
- String handling and buffer processing
- Function block instances in arrays
- Structured Text coding standards and static analysis
- Performance measurement and scan-time optimization
- Functional safety and deterministic execution requirements
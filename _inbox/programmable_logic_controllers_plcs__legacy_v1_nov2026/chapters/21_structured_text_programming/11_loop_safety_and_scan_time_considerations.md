## Loop Safety and Scan Time Considerations


### Introduction and Motivation

A **Programmable Logic Controller (PLC)** executes its user program cyclically. Structured Text (ST), the IEC 61131-3 high-level textual language, provides iterative statements (`FOR`, `WHILE`, `REPEAT`) that have no direct counterpart in Ladder Diagram. These constructs are powerful, but in a cyclic real-time environment they carry a risk: **every iteration executed inside one scan lengthens that scan**. An unbounded or very long loop can stall the controller, delay outputs, starve communications, and trigger a watchdog fault that stops the CPU.

This topic covers how loops interact with the scan cycle, how to bound and budget loop execution, how to spread long work across multiple scans, and how to diagnose scan-time problems.

**Key Points**

- A loop executes to completion *within a single evaluation* of the program. Inputs are not refreshed and outputs are not written while the loop runs (in the typical scan model).
- A loop that waits for a physical event can never succeed, because the input image does not change during the scan.
- Every loop must have a provable upper bound on its iteration count and execution time.
- Heavy work should be **sliced** across scans instead of executed all at once.
- Scan-time behavior, watchdog configuration, and task models differ among vendors and firmware versions. Verify against your target runtime's documentation and measure on real hardware.

---

### The Scan Cycle and Where Loops Fit

**Refresher:** The PLC **scan cycle** is the repeating sequence in which the controller reads physical inputs into an input image, executes the user program, and writes the output image to physical outputs. The duration of one full cycle is the **scan time**, $T_{scan}$.

```mermaid
flowchart TD
    A[Start of scan] --> B[Read inputs into input image]
    B --> C[Execute user program]
    C --> D{Loop statement reached?}
    D -- No --> F[Continue program]
    D -- Yes --> E[Execute ALL iterations now]
    E --> F
    F --> G[Write output image to outputs]
    G --> H[Housekeeping: communications, diagnostics]
    H --> I[Watchdog check]
    I --> A
```

A simplified model of scan time is:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{sys}$$

where $T_{in}$ is input update time, $T_{prog}$ is user program execution time, $T_{out}$ is output update time, and $T_{sys}$ is system overhead (communications, diagnostics). Loops contribute directly to $T_{prog}$.

For a loop whose body costs $t_{body}$ per iteration with $N$ iterations, the loop's contribution is approximately:

$$T_{loop} \approx N \cdot t_{body} + t_{overhead}$$

Because $T_{loop}$ is added to the scan, the worst-case scan time grows with the worst-case $N$.

#### Consequences of a Longer Scan

| Effect | Explanation |
| --- | --- |
| Delayed input response | An input change can wait up to one full scan before the program sees it, so the worst-case reaction latency grows with $T_{scan}$. |
| Delayed output update | Outputs are written only at the end of the scan, so commanded changes are applied later. |
| Timer resolution loss | Timer elapsed values are updated on a per-scan or per-call basis, so dwell jitter can reach about one scan. Details are runtime-specific. |
| Missed fast events | Pulses shorter than $T_{scan}$ can be missed unless captured by hardware (interrupt inputs, high-speed counters). |
| Communication starvation | Some platforms run communications in the time left after the program, so long scans reduce throughput or cause timeouts. |
| Watchdog fault | If $T_{scan}$ exceeds the configured watchdog limit, the CPU typically enters a fault or stop state. |

---

### The Watchdog Timer

A **watchdog timer** is a supervisory timer that the controller restarts at each scan boundary. If the program does not complete in time and the timer expires, the controller declares a fault, usually moving to a stop or major-fault condition and forcing outputs to their configured fail-safe state.

The failure condition can be written as:

$$T_{scan} > T_{wd} \;\Rightarrow\; \text{watchdog fault}$$

For a cyclic task with period $T_{period}$, a well-designed system maintains a margin:

$$T_{exec,max} \le k \cdot T_{period}, \quad k \approx 0.5 \text{ to } 0.7$$

where $T_{exec,max}$ is the measured worst-case execution time and $k$ is a design utilization limit. [Inference] The value of $k$ is a common engineering rule of thumb, not a standard requirement. Choose it based on the application's jitter tolerance and the platform's scheduling behavior.

| Concept | Description |
| --- | --- |
| **Free-run (continuous) task** | The next scan starts as soon as the previous one ends, so $T_{scan}$ varies with program load. |
| **Periodic (cyclic) task** | The program runs at a fixed period. If execution exceeds the period, an overrun occurs. |
| **Event/interrupt task** | The program runs on a trigger and preempts lower-priority tasks. |
| **Watchdog time** | The maximum permitted execution time before a fault. It is configurable on many platforms. |

> **Warning:** Raising the watchdog limit to "make the fault go away" hides the underlying problem. The correct response to a watchdog fault is to bound, reduce, or distribute the work.

---

### Why Waiting Loops Never Work

The most common loop error in PLC code is using a loop to **wait for a physical event**:

```iecst
// WRONG: waits for a sensor inside one scan
WHILE NOT bSensorAtPosition DO
    ;                                  // do nothing
END_WHILE
bMotorStop := TRUE;
```

In the standard scan model, `bSensorAtPosition` comes from the input image, which was latched at the start of the scan. The loop cannot observe a change, so it never terminates, the watchdog expires, and the CPU faults. (Some platforms offer immediate-I/O instructions that bypass the image. Even then, a waiting loop blocks the entire task and is poor practice.)

#### Correct Pattern: Wait Across Scans

Remain in a **state** over many scans and test the condition once per scan:

```iecst
CASE eState OF
    ST_MOVING:
        bMotorRun := TRUE;
        IF bSensorAtPosition THEN
            bMotorRun := FALSE;
            eState    := ST_DONE;
        END_IF
END_CASE
```

Each scan executes the test exactly once, so the cost per scan is constant and small.

**Key Points**

- Waiting for time: use timer function blocks (`TON`, `TOF`, `TP`), never a counting loop used as a delay.
- Waiting for I/O: use a state machine that checks the condition each scan.
- A "busy-wait" delay loop is not a reliable time base, because iteration speed varies with CPU, firmware, and optimization.

---

### Classification of ST Loop Statements

#### FOR Loop

**Refresher:** The `FOR` statement iterates a control variable from a start value to an end value in steps of an optional `BY` increment.

```iecst
FOR i := 0 TO 9 BY 1 DO
    aSum := aSum + aData[i];
END_FOR
```

| Property | Detail |
| --- | --- |
| Iteration count | Determined at loop entry from start, end, and step. |
| Termination | Guaranteed if the step is nonzero and the control variable is not modified inside the loop. |
| Risk | Modifying the control variable inside the body, an end bound that is a variable, or control-variable overflow. |
| Preferred use | Array traversal and fixed-count processing. |

The number of iterations for a positive step $s$ is:

$$N = \left\lfloor \frac{end - start}{s} \right\rfloor + 1 \quad (end \ge start,\; s > 0)$$

#### WHILE Loop

`WHILE` tests a condition *before* each iteration and may execute zero times.

```iecst
WHILE (nIndex < nCount) AND (nIndex < MAX_ITEMS) DO
    // process item
    nIndex := nIndex + 1;
END_WHILE
```

Termination depends entirely on the body altering the condition. This is the least safe loop form unless an explicit independent iteration cap is added.

#### REPEAT Loop

`REPEAT ... UNTIL` tests *after* each iteration and always executes at least once.

```iecst
REPEAT
    nTries := nTries + 1;
    // attempt operation
UNTIL bSuccess OR (nTries >= MAX_TRIES)
END_REPEAT
```

#### EXIT and CONTINUE

- `EXIT` terminates the innermost loop immediately.
- `CONTINUE` skips the remainder of the current iteration (support for `CONTINUE` is not universal in older runtimes and varies by vendor).

#### Comparison

| Loop | Test position | Min. iterations | Termination guarantee | Safety rating |
| --- | --- | --- | --- | --- |
| `FOR` | Before (count-based) | 0 | Strong, if the variable is untouched | High |
| `WHILE` | Before | 0 | Depends on the body | Low without a cap |
| `REPEAT` | After | 1 | Depends on the body | Low without a cap |

---

### Principles of Loop Safety

#### Principle 1: Prove an Upper Bound

Every loop should have an iteration limit that is a **compile-time constant** or is clamped to one:

```iecst
VAR CONSTANT
    MAX_ITEMS : INT := 100;
END_VAR
VAR
    nCount : INT;       // may come from an HMI, recipe, or communication
    nLimit : INT;
    i      : INT;
END_VAR

// Clamp externally supplied counts before using them as a loop bound
nLimit := LIMIT(0, nCount, MAX_ITEMS);

FOR i := 1 TO nLimit DO
    // body
END_FOR
```

Never let an unvalidated external value (HMI entry, recipe field, network message, analog scaling) control the iteration count directly.

#### Principle 2: Add an Independent Guard to `WHILE` and `REPEAT`

```iecst
nGuard := 0;
WHILE bCondition DO
    // body that is expected to clear bCondition
    nGuard := nGuard + 1;
    IF nGuard >= GUARD_LIMIT THEN
        bLoopOverrun := TRUE;          // raise a diagnostic flag
        EXIT;
    END_IF
END_WHILE
```

The guard is independent of the logic that is supposed to terminate the loop, so a logic error cannot disable it.

#### Principle 3: Do Not Modify the FOR Control Variable

```iecst
// WRONG: manipulating the control variable
FOR i := 1 TO 10 DO
    IF aData[i] = 0 THEN
        i := 1;                        // can create an infinite loop
    END_IF
END_FOR
```

Many compilers reject or warn about this, and the IEC standard prohibits it. Use `EXIT`, a second flag, or a `WHILE` loop with a guard for such cases.

#### Principle 4: Beware of Control-Variable Overflow

If the loop's end value equals the maximum of the control variable's data type, the increment can wrap around and the loop never ends:

```iecst
VAR
    i : SINT;                          // range -128 to 127
END_VAR

// WRONG: i can never exceed 127, so the termination test may never fail
FOR i := 0 TO 127 DO
    // body
END_FOR
```

Use a control-variable type with at least one value of headroom beyond the end bound. In practice, use `INT` or `DINT` and keep the bound well inside the type range. The exact overflow behavior is implementation-dependent.

#### Principle 5: Keep Loop Bodies Cheap and Deterministic

| Avoid inside loops | Reason | Alternative |
| --- | --- | --- |
| Floating-point transcendental functions (`SIN`, `EXP`, `LN`, `SQRT`) | Can be slow on CPUs without hardware FPU. | Precompute, use lookup tables, or slice across scans. |
| String operations (`CONCAT`, `FIND`, `INSERT`, `STRING` copies) | Cost grows with string length and may use dynamic handling. | Limit string length, process once per event. |
| Nested loops over large arrays | Cost multiplies. | Flatten or slice. |
| Communication or file blocks | Can block or take unpredictable time. | Use asynchronous request/done handshakes. |
| Dynamic memory or unbounded data structures | Non-deterministic timing. | Use fixed-size arrays. |

#### Principle 6: Nested Loop Cost Multiplies

For nested loops with iteration counts $N_1, N_2, \ldots, N_d$ and innermost body cost $t_{body}$:

$$T_{nested} \approx \left(\prod_{j=1}^{d} N_j\right) \cdot t_{body}$$

A $50 \times 50$ nested loop with a 2 µs body costs $2500 \times 2\,\mu s = 5\,ms$ per scan. [Inference] The 2 µs figure is illustrative only and is not a benchmark. Real values depend entirely on the CPU, data types, and body complexity, so measure on the target controller.

---

### Estimating and Budgeting Scan Time

#### Execution-Time Budget

Treat scan time as a budget distributed across program sections.

| Program section | Typical content | Budget guideline |
| --- | --- | --- |
| I/O mapping | Copying inputs and outputs to structures | Small and constant |
| Safety monitoring and interlocks | Status checks | Small and constant |
| Control sequences | State machines | Small, scales with machine count |
| Regulatory control | PID blocks | Scales with loop count |
| Data processing | Array loops, filters, statistics | **Largest and most variable** |
| Communications handling | Message building and parsing | Variable |
| Diagnostics and HMI interface | Counters, logs | Small |

The total must remain below the utilization limit defined earlier:

$$\sum_{m} T_{exec,m} \le k \cdot T_{period}$$

#### Worked Example: Moving-Average Filter

**Example**

An application averages a buffer of $N = 200$ analog samples every scan, using a measured per-iteration cost of $t_{body} = 1.5\,\mu s$ (a hypothetical measured value).

$$T_{loop} \approx 200 \times 1.5\,\mu s = 300\,\mu s$$

If the task period is $T_{period} = 10\,ms$, the loop uses $300\,\mu s / 10\,ms = 3\%$ of the period. That is acceptable. If $N$ were raised to 5000 for a high-resolution log, the loop would cost about $7.5\,ms$ (75% of the period), which exceeds the design utilization limit and would require redesign. A running-sum implementation removes the loop entirely:

```iecst
// Running-sum moving average: O(1) per scan instead of O(N)
fSum := fSum - aBuffer[nWrite] + fNewSample;
aBuffer[nWrite] := fNewSample;
nWrite := (nWrite + 1) MOD BUFFER_SIZE;
fAverage := fSum / INT_TO_REAL(BUFFER_SIZE);
```

Floating-point accumulation drift can build up over long runs in this form. Periodically recompute the sum in a sliced background pass to correct it.

**Key Points**

- Replace $O(N)$ per-scan loops with incremental $O(1)$ updates whenever the algorithm allows.
- Always base budgeting on *measured* worst-case values on the real target hardware.

---

### Measuring Scan Time

#### Vendor Diagnostic Facilities

Most platforms expose scan-time statistics. Names and access methods differ.

| Platform family | Typical facility | Notes |
| --- | --- | --- |
| CODESYS-based runtimes | Task monitor with current, average, minimum, and maximum cycle time and jitter | Also provides watchdog settings per task. |
| Beckhoff TwinCAT 3 | Real-time monitor and task execution time display | Also supports task cycle-time and exceed-counter diagnostics. |
| Siemens (TIA Portal / S7) | Cycle-time diagnostics in the CPU properties and diagnostic buffer, plus system functions to read min/max cycle time | Cyclic OB monitoring time is configurable. |
| Rockwell Studio 5000 | Controller task properties with last, max, and interval scan times, and a watchdog per task | Behavior depends on task type. |

Consult your platform documentation for exact names and units.

#### In-Program Instrumentation

A program can measure the cost of a specific section using a high-resolution time source, if the platform provides one.

```iecst
// Pseudocode pattern: availability of a high-resolution timer function
// (for example, a system tick or timestamp function) is vendor-specific
tStart := SysTimeGetUs();

// ... code section under test (for example, a processing loop) ...

tEnd      := SysTimeGetUs();
tSection  := tEnd - tStart;

IF tSection > tSectionMax THEN
    tSectionMax := tSection;           // track worst case
END_IF
```

`SysTimeGetUs` is a placeholder name. Replace it with the equivalent timestamp or tick function in your environment.

#### Measurement Practice

1. Record the **maximum**, not just the average. Watchdog faults are caused by worst-case behavior.
2. Test with worst-case **data**, such as full buffers, maximum recipe sizes, and all alarms active.
3. Test with worst-case **system load**, such as all communications active and the HMI polling heavily.
4. Add margin for features that may be enabled later (online edits, additional devices).
5. Re-measure after any program change that touches loops.

---

### Scan-Slicing: Distributing Work Across Scans

When total work cannot fit into one scan, split it into **slices** executed over successive scans. This keeps per-scan cost bounded and constant.

```mermaid
flowchart LR
    A[Scan 1: items 1-50] --> B[Scan 2: items 51-100]
    B --> C[Scan 3: items 101-150]
    C --> D[Scan 4: items 151-200]
    D --> E[Done flag set]
    E --> A
```

#### Pattern: Cursor-Based Slicing

A **cursor** variable records the next item to process. Each scan processes at most `SLICE_SIZE` items.

**Example**

```iecst
FUNCTION_BLOCK FB_SlicedProcessor
VAR_INPUT
    bExecute : BOOL;                     // start a processing run
END_VAR
VAR_OUTPUT
    bBusy    : BOOL;
    bDone    : BOOL;
    fResult  : REAL;
END_VAR
VAR CONSTANT
    TOTAL_ITEMS : INT := 2000;
    SLICE_SIZE  : INT := 50;             // items per scan
END_VAR
VAR
    aData    : ARRAY[0..1999] OF REAL;
    nCursor  : INT := 0;
    nEnd     : INT;
    i        : INT;
    fAccum   : REAL;
    rtExec   : R_TRIG;
END_VAR

rtExec(CLK := bExecute);
bDone := FALSE;

IF rtExec.Q AND NOT bBusy THEN
    nCursor := 0;
    fAccum  := 0.0;
    bBusy   := TRUE;
END_IF

IF bBusy THEN
    nEnd := MIN(nCursor + SLICE_SIZE, TOTAL_ITEMS);   // exclusive end

    FOR i := nCursor TO nEnd - 1 DO                   // bounded: at most SLICE_SIZE iterations
        fAccum := fAccum + aData[i];
    END_FOR

    nCursor := nEnd;

    IF nCursor >= TOTAL_ITEMS THEN
        fResult := fAccum;
        bBusy   := FALSE;
        bDone   := TRUE;                              // one-scan done pulse
    END_IF
END_IF
```

The worst-case cost per scan is now $SLICE\_SIZE \cdot t_{body}$ regardless of $TOTAL\_ITEMS$. The total completion time is:

$$N_{scans} = \left\lceil \frac{TOTAL\_ITEMS}{SLICE\_SIZE} \right\rceil, \qquad T_{complete} \approx N_{scans} \cdot T_{scan}$$

For the example, $N_{scans} = \lceil 2000 / 50 \rceil = 40$ scans.

**Trade-offs of Slicing**

| Benefit | Cost |
| --- | --- |
| Bounded, predictable per-scan cost | Results are available several scans later. |
| Lower watchdog risk | The data may change during the run, so results can be inconsistent (a "torn" snapshot). |
| Keeps communications and I/O responsive | More code complexity and state to manage. |

If a consistent snapshot is required, copy the source data to a working buffer when the run begins (a bounded copy, possibly itself sliced) and process the copy.

#### Choosing the Slice Size

$$SLICE\_SIZE \le \frac{T_{budget}}{t_{body}}$$

where $T_{budget}$ is the time allotted to this task per scan. Choose a value comfortably below this bound and verify with measured worst-case timings.

---

### Adaptive Time-Budgeted Processing

When item cost varies, a count-based slice may not be enough. A **time-boxed** loop checks elapsed time and stops early:

```iecst
tStart := SysTimeGetUs();                // placeholder: vendor-specific timestamp function

WHILE (nCursor < TOTAL_ITEMS) AND (nGuard < MAX_PER_SCAN) DO
    ProcessItem(nCursor);
    nCursor := nCursor + 1;
    nGuard  := nGuard + 1;

    IF (SysTimeGetUs() - tStart) > BUDGET_US THEN
        EXIT;                            // out of time, resume next scan
    END_IF
END_WHILE
```

Both a time check and an independent iteration cap are used. The cap protects against a failing or non-monotonic time source. This pattern depends on a high-resolution time source being available and cheap to read. [Inference] On platforms where the timestamp call itself is slow, count-based slicing is more predictable.

---

### Offloading Work to Other Tasks

When work is large but non-urgent, move it out of the time-critical task.

| Strategy | Description | Typical use |
| --- | --- | --- |
| **Low-priority cyclic task** | Run heavy computation in a slower, lower-priority task. | Statistics, logging, recipe processing. |
| **Free-running background task** | Executes in idle CPU time. | Data compaction and diagnostics. |
| **Event-driven task** | Executes only when triggered. | Processing a received message. |
| **Dedicated hardware** | Use high-speed counters, motion controllers, or smart I/O. | Fast pulse counting, positioning. |

Cross-task data sharing requires care. A multi-word structure being written by one task can be read half-updated by a task that preempts it. Use the platform's mechanisms for consistent data exchange (double buffering with a "valid" flag, atomic copy functions, or synchronization primitives where provided). Preemption and data-consistency behavior is platform-specific.

```mermaid
sequenceDiagram
    participant FastTask as Fast Task (1 ms, high priority)
    participant Buf as Shared Buffer
    participant SlowTask as Slow Task (100 ms, low priority)
    FastTask->>Buf: Write data, then set Valid = TRUE
    SlowTask->>Buf: Read Valid
    alt Valid = TRUE
        SlowTask->>Buf: Copy data to local working copy
        SlowTask->>Buf: Clear Valid
        SlowTask->>SlowTask: Heavy processing on local copy
    else Valid = FALSE
        SlowTask->>SlowTask: Skip this cycle
    end
```

---

### Loops and I/O Update Behavior

A frequent misconception is that a loop can "watch" a changing physical signal.

| Misconception | Reality |
| --- | --- |
| "The loop will see the sensor change." | Inputs are read from an image refreshed once per scan, so values are constant during a loop. |
| "Setting an output inside the loop pulses it." | Outputs are written from the output image after the program finishes, so intermediate values are never seen by the field device. |
| "A `TON` timer inside a `WHILE` loop will elapse." | Timer function blocks usually update once per call based on system time or scan-based accumulation, depending on the platform, so repeated calls in a loop do not reliably advance the timer. |

```iecst
// WRONG: attempts to pulse an output within one scan
FOR i := 1 TO 5 DO
    bValve := TRUE;
    bValve := FALSE;
END_FOR
// Only the final value (FALSE) is written to the physical output.
```

To generate a pulse train, use a state machine or the pulse timer `TP` across multiple scans.

Some platforms provide **immediate I/O** instructions that read or write the physical point during execution. These bypass the image and have specific timing and consistency implications. Their use inside loops should be rare, deliberate, and documented.

---

### Common Loop Hazards and Their Remedies

| Hazard | Symptom | Cause | Remedy |
| --- | --- | --- | --- |
| Infinite `WHILE` | Watchdog fault, CPU stops | Condition never becomes false | Add an independent guard counter. |
| Waiting for an input in a loop | Watchdog fault | Input image does not change | Use a state machine. |
| Unbounded external count | Intermittent watchdog faults | HMI or recipe sets a huge value | Clamp with `LIMIT`. |
| Control variable wrap-around | Endless `FOR` | Bound equals maximum of the type | Use a wider type and keep the bound inside range. |
| Array index out of range | Major fault or memory corruption | Loop bound exceeds array size | Derive bounds from array declarations (for example `UPPER_BOUND`, where supported) and range-check. |
| Nested loops over large arrays | Scan time spikes | Multiplicative cost | Slice, restructure, or offload. |
| Loop calls a function block with side effects | Timers or edge detectors misbehave | Multiple calls per scan | Call stateful blocks once per scan, outside the loop. |
| Loop modifies the array it iterates | Skipped or repeated elements | Index shifting | Use a separate output array or iterate backward. |
| Slow function inside the loop body | Spikes in scan time | Costly math or strings | Precompute, simplify, or slice. |
| Worst-case data never tested | Fault only in production | Test used small data sets | Test at maximum sizes. |

#### Calling Stateful Function Blocks in Loops

Function block instances hold internal state. Calling the same instance multiple times in one scan (for example, calling one `TON` for every array element) corrupts its timing. Use an **array of instances**, one per element:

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

Each instance is called once per scan, so the loop is a safe way to service a fixed set of independent timers.

---

### Defensive Programming Techniques

#### Range-Safe Array Access

```iecst
// Clamp the index before use so an invalid index cannot cause a fault
nSafeIdx := LIMIT(ARRAY_MIN, nIndex, ARRAY_MAX);
fValue   := aData[nSafeIdx];
```

Some platforms can raise a runtime exception on an out-of-range index, while others silently read adjacent memory. Do not rely on either behavior. Validate indexes explicitly.

#### Iteration Counters and Diagnostics

```iecst
nIterations := 0;
FOR i := nStart TO nEnd DO
    // body
    nIterations := nIterations + 1;
END_FOR

IF nIterations > nIterationsMax THEN
    nIterationsMax := nIterations;       // expose to HMI for trend analysis
END_IF
```

Publishing the maximum iteration count lets operators and maintainers detect growth in workload before it causes a fault.

#### Overrun Handling Strategy

| Level | Action |
| --- | --- |
| **Detect** | Compare measured execution time against a warning threshold (for example, 70% of the watchdog or period). |
| **Annunciate** | Raise an alarm and log the event with timestamp and context. |
| **Degrade** | Reduce non-essential work (shrink the slice size, skip statistics) while keeping control functions running. |
| **Fail safe** | If a hard limit is reached, move outputs to a defined safe state through the platform's fault handling. |

#### Static Analysis and Coding Standards

Where the toolchain provides static analysis, enable rules for: unbounded loops, modification of `FOR` control variables, possible array overruns, unreachable `EXIT` conditions, and nested loop depth. Many organizations adopt coding standards (such as PLCopen coding guidelines) that restrict loop usage. Check which rules your organization or sector requires.

---

### Scan Time in Different Task Models

The meaning of "scan time" depends on how the task is scheduled.

| Task model | Behavior | Loop implication |
| --- | --- | --- |
| **Free-running** | Scans back-to-back, so $T_{scan}$ equals program time plus overhead. | Any loop directly lengthens every scan and affects all I/O latency. |
| **Fixed-period cyclic** | The program starts every $T_{period}$. | If execution exceeds the period, the runtime flags an overrun, and subsequent starts may be delayed or skipped depending on the platform. |
| **Preemptive priority** | A higher-priority task interrupts a lower one. | A heavy loop in a low-priority task increases its *response time* because of preemption, even if its own execution time is unchanged. |
| **Interrupt/event** | Runs on a hardware or timed event. | Loops should be extremely short, or avoided entirely, because they delay everything below. |

For a preempted task, the worst-case response time grows with interference from higher-priority tasks. For task $i$ with execution time $C_i$ and higher-priority task set $hp(i)$ with periods $T_j$ and execution times $C_j$, the classical fixed-priority response-time recurrence is:

$$R_i^{(n+1)} = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(n)}}{T_j} \right\rceil C_j$$

iterated from $R_i^{(0)} = C_i$ until it converges. The task meets its deadline if $R_i \le D_i$. This is a standard real-time scheduling analysis, and it assumes ideal preemption without blocking or jitter, so real PLC runtimes may deviate. Apply it as an estimate and verify with measurements.

---

### Design Checklist

Use this checklist when reviewing ST code that contains loops.

| # | Check | Pass criterion |
| --- | --- | --- |
| 1 | Is the maximum iteration count known? | A constant or clamped bound exists. |
| 2 | Is the loop waiting for an external event? | No. A state machine is used instead. |
| 3 | Do `WHILE` and `REPEAT` have independent guards? | Yes, with an explicit cap and an overrun flag. |
| 4 | Is the `FOR` control variable modified in the body? | No. |
| 5 | Could the control variable overflow? | No. The type has headroom beyond the bound. |
| 6 | Are array bounds derived from or checked against declarations? | Yes. |
| 7 | Is the worst-case body time known? | Measured on target hardware. |
| 8 | Does worst-case total execution fit the budget? | Within the chosen utilization limit of the period and well below the watchdog. |
| 9 | Are stateful blocks called once per scan per instance? | Yes. |
| 10 | Are slow operations (strings, transcendental math) inside the loop? | Avoided or justified. |
| 11 | Is external data (HMI, recipes, network) validated before use as a bound? | Yes. |
| 12 | Is a slicing or offloading strategy defined for large workloads? | Yes, where needed. |
| 13 | Are diagnostics (max iterations, max time) exposed? | Yes. |
| 14 | Has the code been tested with maximum-size data and full system load? | Yes. |

---

### Illustration: Scan Time vs. Loop Size

The following diagram shows how an unbounded growth in loop iteration count pushes the scan time toward the watchdog limit, and how slicing flattens the curve.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" role="img">
<title>Scan Time versus Loop Iterations (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Scan Time versus Loop Iterations (svg_diagram)</text>
<line x1="80" y1="320" x2="660" y2="320" stroke="#333333" stroke-width="1.5" />
<line x1="80" y1="320" x2="80" y2="50" stroke="#333333" stroke-width="1.5" />
<text x="370" y="360" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Iterations per scan, N</text>
<text x="25" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111" transform="rotate(-90 25 190)">Scan time</text>
<line x1="80" y1="100" x2="660" y2="100" stroke="#cc0000" stroke-width="1.5" stroke-dasharray="8,5" />
<text x="655" y="92" text-anchor="end" font-family="sans-serif" font-size="12" fill="#cc0000">Watchdog limit</text>
<line x1="80" y1="150" x2="660" y2="150" stroke="#cc8800" stroke-width="1.2" stroke-dasharray="4,4" />
<text x="655" y="142" text-anchor="end" font-family="sans-serif" font-size="12" fill="#cc8800">Design limit (k times period)</text>
<line x1="80" y1="290" x2="560" y2="60" stroke="#1f5fbf" stroke-width="2.5" />
<text x="400" y="190" font-family="sans-serif" font-size="12" fill="#1f5fbf">Unsliced loop: grows linearly</text>
<line x1="80" y1="290" x2="250" y2="205" stroke="#2e8b2e" stroke-width="2.5" />
<line x1="250" y1="205" x2="660" y2="205" stroke="#2e8b2e" stroke-width="2.5" />
<text x="450" y="225" font-family="sans-serif" font-size="12" fill="#2e8b2e">Sliced loop: capped per-scan cost</text>
<circle cx="250" cy="205" r="4" fill="#2e8b2e" />
<text x="250" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">slice size reached</text>
<circle cx="500" cy="87" r="5" fill="#cc0000" />
<text x="500" y="77" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#cc0000">watchdog fault</text>
</svg>

The curves are schematic. They show the qualitative relationship, not measured data.

---

### Practice Exercises

1. **Bound analysis:** A recipe system lets operators enter the number of ingredients (0 to 65535) and loops over an array of 40 recipe lines. Rewrite the loop so that no operator entry can cause a watchdog fault or an out-of-range access.
2. **Convert a waiting loop:** Rewrite a `WHILE NOT bHomeSwitch DO ... END_WHILE` homing routine as a state machine with a timeout fault, and explain why the original version cannot work in the standard scan model.
3. **Budget calculation:** A task has a 5 ms period and a measured per-iteration cost of 4 µs for a statistics loop. With a design limit of $k = 0.6$ and 1.5 ms already consumed by other code, compute the maximum number of iterations per scan, then choose a slice size.
4. **Slice a sort:** Implement a bubble sort over a 300-element array as a cursor-based sliced operation that performs at most 500 comparisons per scan, and compute the worst-case number of scans to complete.
5. **Response-time estimate:** Using the response-time recurrence, compute the worst-case response time of a 20 ms task ($C = 4$ ms) preempted by a 5 ms task ($C = 1$ ms) and a 10 ms task ($C = 2$ ms). Discuss what happens if the 20 ms task's loop doubles its cost.
6. **Timer array:** Create a function block that supervises 16 valve-travel timeouts using an array of `TON` instances and a bounded `FOR` loop, with a summary output indicating any timeout.
7. **Instrumentation:** Add max-execution-time and max-iteration tracking around a loop, expose both to an HMI structure, and define alarm thresholds at 70% and 90% of the period.

---

### Best Practices

- **Prefer `FOR` loops** with constant bounds. Use `WHILE` and `REPEAT` only with an independent iteration cap.
- **Never wait inside a loop** for an input, a timer, or a communication response. Use states and timers across scans.
- **Clamp every external value** before using it as a loop bound or array index.
- **Budget scan time** explicitly and measure the worst case on real hardware under maximum data and system load.
- **Slice or offload** any workload whose cost is large or variable.
- **Keep loop bodies minimal.** Move invariant calculations outside the loop, and avoid string handling and heavy math inside it.
- **Call each stateful function block instance once per scan**, using arrays of instances for collections.
- **Expose diagnostics** (current and maximum scan time, loop iteration maxima, overrun flags) so problems appear in trends before they appear as faults.
- **Do not raise the watchdog limit** to hide an overrun. Fix the root cause.
- **Treat loops in high-priority or interrupt tasks as exceptional**, and justify and document them.
- **Review and test loop changes** with the same rigor as safety-relevant logic, including static analysis where available.
- **Confirm platform behavior** (task scheduling, timer update semantics, overflow behavior, immediate I/O, overrun handling) in the target vendor's documentation.

---

**Conclusion**

Loops in Structured Text are valuable for array processing, table lookups, and repetitive calculations, but in a cyclic real-time controller they must be designed under strict rules. Because all iterations execute within one scan, every loop adds directly to scan time, input and output latency, and watchdog exposure. Safe loop design rests on provable iteration bounds, independent guards for conditional loops, validated external inputs, bounded and measured loop bodies, and correct use of states and timers for anything that must wait on the physical world. When workloads exceed the per-scan budget, scan-slicing and task offloading keep the controller deterministic. Consistent measurement, diagnostics, and review ensure that scan-time margins remain healthy as programs evolve. Task models, timer semantics, and fault handling differ between platforms, so confirm them against the target runtime.

**Related Topics**

- State machines in ST and multi-scan sequencing
- Task configuration: cyclic, free-running, event, and interrupt tasks
- Watchdog configuration and fault-handling organization blocks
- Timers and edge-detection function blocks (`TON`, `TOF`, `TP`, `R_TRIG`, `F_TRIG`)
- Arrays, bounds checking, and `UPPER_BOUND`/`LOWER_BOUND` usage
- Real-time scheduling analysis and response-time estimation
- Asynchronous communication handshakes (request/busy/done/error)
- Performance profiling and execution-time tracing tools
- PLCopen coding guidelines and static code analysis
- Immediate I/O and high-speed hardware-based processing
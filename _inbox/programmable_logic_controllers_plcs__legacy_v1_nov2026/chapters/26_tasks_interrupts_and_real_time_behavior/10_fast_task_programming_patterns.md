## Fast Task Programming Patterns


### Prerequisites

Fast task programming builds on a handful of concepts. Each is defined here so the rest of the material can rely on it.

| Term | Definition |
| --- | --- |
| **Scan cycle** | The repeating PLC sequence: read inputs, execute program logic, write outputs, perform housekeeping. |
| **Task** | A schedulable unit of PLC program execution: *cyclic* (fixed period), *event-driven* (runs on a trigger), or *continuous* (runs back-to-back). |
| **Fast task** | A cyclic or event-driven task with a short period or tight response requirement, typically in the range of a few milliseconds or less. The exact boundary depends on the platform. |
| **Period ($T$)** | The time between successive releases of a cyclic task. |
| **Deadline ($D$)** | The latest time, measured from release, by which the task must finish. |
| **Execution budget ($C$)** | The time allocated to a task body, normally at or above its worst-case execution time ($WCET$). |
| **Worst-case execution time ($WCET$)** | The longest time the task body can take to run, excluding time spent preempted. |
| **Utilization ($U$)** | The fraction of processor time a task needs: $U = C / T$. |
| **Preemption** | A higher-priority task or interrupt pausing a lower-priority one, which resumes afterward. |
| **Jitter** | Variation between scheduled and actual start or completion times. |
| **Process image** | A snapshot copy of I/O data that a task reads and writes during its execution. |

If any of these terms is unfamiliar, review it first. Fast task design is the practice of keeping $C$ small and predictable, and that is not meaningful without periods, budgets, and utilization.

### Concrete Starting Example

A labeling machine has a sensor that detects a product edge. A 1 ms task must fire a label applicator output within 2 ms of the edge, and the product moves on a conveyor, so every 1 ms of delay shifts the label position by a fixed distance.

The first version of the program was written like this: the 1 ms task reads the sensor, then calls a function block that formats a diagnostic string, scales 40 analog channels, searches a 500-entry recipe array for the current product, and finally sets the output. Most scans finish in 0.3 ms. On scans where the recipe search runs to the end of the array and a string is formatted, the task takes 1.4 ms, overruns its period, and the label lands in the wrong place about once per hour.

The fix was structural. The 1 ms task was reduced to three things: read the edge, compute the delay from a precomputed value, and set the output. The recipe search, string work, and analog scaling were moved to a 20 ms task that publishes ready-to-use numbers. The fast task now takes 0.08 ms every time, with almost no variation.

This is the central idea of the topic. **A fast task is a precision instrument: it should do the minimum necessary work, in a fixed number of steps, with no surprises.** The rest of the material builds the patterns that make that possible.

### Why Fast Tasks Need Special Treatment

A slow task with a 100 ms period can absorb a 5 ms surprise. A fast task with a 1 ms period cannot. Several effects make fast tasks different:

1. **Small margins.** The budget is a tiny absolute number, so a single expensive instruction can consume a large fraction of it.
2. **Preemption cost to others.** A fast, high-priority task preempts everything below it. Its execution time is subtracted from every lower-priority task, many times per second.
3. **Jitter sensitivity.** The processes served by fast tasks (motion, high-speed capture, synchronization) are the ones least tolerant of variable timing.
4. **Overhead share.** Fixed overhead per task release (context switch, process image copy, scheduler activity) is a larger fraction of a short period. [Unverified] The size of this overhead varies by platform and is often not published precisely, so it should be measured on the target.

**Key Points**

- The goal of a fast task is **determinism**: the same small amount of work, every cycle.
- Average speed is secondary. A task that is usually 0.1 ms but occasionally 1.5 ms is worse than one that is always 0.3 ms.
- Every design decision in a fast task is a decision about worst-case time.

### Utilization Impact of a Fast Task

Because it releases so often, a fast task's utilization adds up quickly:

$$U = \frac{C}{T}$$

| Task | $C$ (ms) | $T$ (ms) | $U$ |
| --- | --- | --- | --- |
| Fast task, lean | 0.10 | 1 | 0.10 |
| Fast task, bloated | 0.40 | 1 | 0.40 |
| Medium task | 2.00 | 10 | 0.20 |
| Slow task | 20.00 | 100 | 0.20 |

A bloated fast task alone consumes 40% of the processor. Everything beneath it in priority shares the remaining 60%, and its effect on their response times is also large, as the response-time equation shows:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

Here $hp(i)$ is the set of higher-priority tasks and $B_i$ is the worst-case blocking time. A 1 ms task with $C = 0.4$ ms contributes $0.4$ ms of interference for every millisecond of a lower-priority task's response time. Trimming it to $0.1$ ms removes 75% of that interference.

### Design Principles for Fast Tasks

| Principle | Meaning |
| --- | --- |
| **Minimal content** | Include only logic that truly needs the fast rate. |
| **Bounded execution** | Every path has a known maximum number of steps. No unbounded loops. |
| **Constant-time behavior** | Prefer designs where the work per scan is nearly the same on every scan. |
| **Precompute elsewhere** | Calculate expensive values in a slower task and hand over ready-to-use results. |
| **Simple data** | Use small, fixed-size, simple data types. |
| **No blocking** | Never wait on a lock, a communication reply, or a file operation. |
| **Single ownership** | Each variable the fast task writes has one writer, and variables it reads from slower tasks arrive through safe patterns. |
| **Observable** | Include cheap counters and a high-water mark so timing can be monitored. |

### Pattern 1: Do the Minimum, Defer the Rest

Split a function into a **time-critical core** and a **deferrable remainder**.

| Belongs in the fast task | Belongs in a slower task |
| --- | --- |
| Capturing an edge or counter value | Formatting strings and messages |
| Comparing a value to a precomputed threshold | Calculating thresholds, recipes, and profiles |
| Setting or clearing an output | Alarm text and event logging |
| Updating a short interlock chain | Statistics, trending, averaging for display |
| A simple fixed-gain control calculation | Gain scheduling, tuning, and adaptation |
| Reading a small number of channels | Scaling and filtering of non-critical channels |
| Fault detection flags (set only) | Fault classification and reporting |

**Example (before and after)**

*Before, all in the fast task:*

```iecst
// 1 ms task: too much work
rScaled := (rRaw - rOffset) * rGain;
sMsg := CONCAT('Position: ', REAL_TO_STRING(rScaled));
iIdx := FindRecipe(sProductCode);        // searches an array
IF rScaled > astRecipe[iIdx].rLimit THEN
    bReject := TRUE;
END_IF
```

*After, fast task only compares and sets:*

```iecst
// 1 ms task: minimum work
IF rRaw > rRawLimit THEN         // rRawLimit prepared by a slow task, in raw units
    bReject := TRUE;
END_IF
```

```iecst
// 20 ms task: prepares the fast task's numbers
iIdx      := FindRecipe(sProductCode);
rRawLimit := astRecipe[iIdx].rLimit / rGain + rOffset;   // converted once into raw units
sMsg      := CONCAT('Position: ', REAL_TO_STRING(rScaled));
```

The fast task no longer scales, searches, or formats. It performs one comparison against a value the slow task keeps current.

### Pattern 2: Precompute and Lookup

Replace repeated computation with a table or a value computed once.

#### Precomputed Constants

If a result depends only on slowly changing parameters, compute it when the parameter changes, not every scan.

**Example:** a conversion factor $k = \dfrac{\text{Span}}{\text{Counts}}$ should be calculated once in a slow task, and the fast task should multiply by $k$.

#### Lookup Tables

For functions that are expensive to compute, such as a nonlinear characteristic, store sampled values in an array and index into it.

```iecst
VAR_GLOBAL CONSTANT
    C_TBL_SIZE : INT := 64;
END_VAR
VAR_GLOBAL
    aCurve : ARRAY[0..63] OF REAL;     // filled by a slow task or at startup
END_VAR

// Fast task: direct index, no search, no loop
VAR iIdx : INT; END_VAR
iIdx := LIMIT(0, UDINT_TO_INT(udiCounts / 64), C_TBL_SIZE - 1);
rResult := aCurve[iIdx];
```

**Key Points**

- Direct indexing takes the same time regardless of the value, which is the property a fast task wants.
- Always **clamp the index** (`LIMIT`) so that an out-of-range input cannot access memory outside the array. [Inference] Out-of-range array access behavior varies by platform, and may produce a fault, a stop, or incorrect data.
- A table trades memory and a small interpolation error for predictable time.
- Interpolation between table entries adds precision at a small, constant cost.

### Pattern 3: Bounded Loops and Constant-Time Paths

#### Bound Every Loop

A loop whose iteration count depends on data makes $WCET$ hard to prove.

| Loop form | Suitability in a fast task |
| --- | --- |
| `FOR i := 1 TO 8 DO` with constant limits | Good, since the maximum is known |
| `FOR i := 1 TO iCount DO` where `iCount` is data | Acceptable only if `iCount` is clamped to a known maximum |
| `WHILE` or `REPEAT` depending on a data condition | Avoid. Termination and time are not guaranteed |
| Recursion | Avoid |

**Clamping example**

```iecst
iCount := LIMIT(0, iRequested, C_MAX_CH);     // C_MAX_CH is a small constant
FOR i := 1 TO iCount DO
    aOut[i] := aIn[i] * aGain[i];
END_FOR
```

#### Avoid Data-Dependent Search

Searching an array for a match runs a variable number of iterations. If the match could be anywhere, the worst case is the full length. Alternatives:

1. Search in a slow task and pass the found index to the fast task.
2. Use direct indexing (the key is the index).
3. Keep a "current item" pointer updated by event, not found by scanning.

#### Prefer Branch-Balanced Code

If the two sides of an `IF` have very different costs, the worst case is the more expensive side. Where possible, keep branch costs similar, or move the expensive branch out of the fast task. This is a *design* aim, since compilers and processors may reorder or optimize in ways that change actual cost.

### Pattern 4: Cheap Operations in the Hot Path

The cost of operations varies greatly. [Inference] The order below is a general tendency on many controllers, but relative costs depend on CPU architecture, firmware, and compiler, so measure on the target.

| Typically cheaper | Typically more expensive |
| --- | --- |
| Boolean logic | Floating-point division |
| Integer add, subtract, compare | Square root, trigonometric, logarithm, exponent |
| Bit operations, shifts | String operations (concatenate, convert, search) |
| Integer multiply | Large structure and array copies |
| Direct array index | Searching, sorting |
| Fixed-point scaling with integers | Calls into library or system functions of unknown cost |

**Techniques**

1. **Integer or fixed-point math.** Represent a scaled quantity as an integer (for example, tenths of a unit) and operate on integers.
2. **Multiply by a reciprocal.** Replace division by a constant with multiplication by its precomputed inverse.
3. **Avoid unnecessary type conversions** inside the loop.
4. **Do not copy large data.** Reference or index into data and avoid copying whole arrays or structures each scan.
5. **Shift for powers of two.** Dividing or multiplying by $2^n$ can be a shift where the language provides it.

**Example: reciprocal**

```iecst
// Slow task, once:
rInvSpan := 1.0 / rSpan;

// Fast task, every scan:
rNorm := (rRaw - rOffset) * rInvSpan;     // multiplication instead of division
```

**Example: fixed-point scaling**

To scale a 16-bit raw count (0 to 27648) to a 0.0 to 100.0 range with one decimal, using integer arithmetic only:

$$\text{Value}_{\times 10} = \frac{\text{Raw} \cdot 1000}{27648}$$

```iecst
// Raw is a DINT-sized value to avoid overflow in the intermediate product
dintValueX10 := (dintRaw * 1000) / 27648;     // result in tenths of a unit
```

**Notes**

- The intermediate product (`Raw * 1000`) must fit in the data type. Using a 16-bit type for it would overflow, so use `DINT`.
- Integer division truncates. If rounding matters, add half the divisor before dividing.
- This trades one division for integer operations. Whether that is faster depends on the CPU, so measure it.

### Pattern 5: Edge Detection and State Machines Instead of Polling Work

A fast task should react to *changes*, not repeat work whenever it runs.

#### Edge-Triggered Action

```iecst
// Execute the expensive-ish step only on the rising edge
IF bSensor AND NOT bSensorPrev THEN
    udiEdgeCount := udiEdgeCount + 1;
    udiTimestamp := udiNowTicks;
    bEdgeFlag    := TRUE;           // consumed by a slower task
END_IF
bSensorPrev := bSensor;
```

#### Small State Machine

A state machine spreads a sequence across scans, doing a small, fixed amount in each. Use an integer state variable with a `CASE`.

```iecst
CASE iState OF
    0: // IDLE
        IF bEdgeDetected THEN
            udiDelayRemaining := udiLabelDelayTicks;
            iState := 1;
        END_IF

    1: // WAIT FOR DELAY
        IF udiDelayRemaining > 0 THEN
            udiDelayRemaining := udiDelayRemaining - 1;
        END_IF
        IF udiDelayRemaining = 0 THEN
            bApplicator := TRUE;
            iState := 2;
        END_IF

    2: // PULSE
        udiPulseRemaining := udiPulseRemaining - 1;
        IF udiPulseRemaining = 0 THEN
            bApplicator := FALSE;
            iState := 0;
        END_IF
END_CASE
```

**Key Points**

- Each scan executes exactly one `CASE` branch, a short, bounded amount of code.
- A tick-based delay (decrementing a counter once per scan) is deterministic, since its resolution is exactly one task period. A system-timer-based delay (an on-delay function block) may have a different resolution or its own scan-dependent behavior, so check the platform's behavior.
- Define an `ELSE` branch (invalid state) that returns to a safe state.

### Pattern 6: Work Slicing

When a job is too large for one fast scan, process a fixed slice per execution.

```iecst
VAR_GLOBAL CONSTANT
    C_TOTAL     : INT := 200;
    C_PER_SCAN  : INT := 4;
END_VAR
VAR
    iNext : INT := 0;
    i     : INT;
END_VAR

FOR i := 1 TO C_PER_SCAN DO
    ProcessItem(iNext);
    iNext := iNext + 1;
    IF iNext >= C_TOTAL THEN
        iNext := 0;                 // wrap
    END_IF
END_FOR
```

**Cost and latency**

If one item costs $c_{\text{item}} = 0.01$ ms:

$$C_{\text{slice}} = 4 \times 0.01 = 0.04 \text{ ms}$$

A full pass over all items takes $\lceil 200 / 4 \rceil = 50$ task executions, which is 50 ms at a 1 ms period.

**Trade-off:** slicing bounds the execution time per scan, but each item is refreshed less often. Confirm that the refresh interval satisfies the process requirement. If it does not, the job belongs on a dedicated core, hardware offload, or a different design.

### Pattern 7: Data Handoff Between Fast and Slow Tasks

Fast tasks exchange data with slower tasks constantly. The handoff must never block the fast task and must never deliver a torn value.

#### Rules

1. The fast task **never waits** for the slow task.
2. Every shared variable has **one writer**.
3. Multi-word data uses a pattern that guarantees consistency, such as double buffering, a handshake, or a sequence counter.
4. The fast task treats a slow-task value as a **held setpoint** and uses it until a newer one arrives.

#### Slow-to-Fast: Double Buffer

```iecst
VAR_GLOBAL
    aParam    : ARRAY[0..1] OF ST_FastParams;   // written by the slow task
    uiActive  : UINT := 0;                      // index of the published buffer
END_VAR

// ---------- Slow task (writer) ----------
VAR uiW : UINT; END_VAR
uiW := 1 - uiActive;
aParam[uiW] := stNewParams;     // fill inactive buffer
uiActive := uiW;                // publish with a single-word write

// ---------- Fast task (reader) ----------
VAR uiR : UINT; END_VAR
uiR := uiActive;                // capture once
rLimit := aParam[uiR].rLimit;   // read fields from one buffer
rGain  := aParam[uiR].rGain;
```

**Notes**

- The fast task never waits and never sees a mixed record, provided the slow task does not write the same buffer twice during one fast scan. Because the fast task runs far more often than the slow task, this is normally satisfied, but verify it under overrun conditions.
- [Inference] On multi-core targets or runtimes with weak memory ordering, the buffer contents must become visible before the index. Confirm the ordering guarantees in the platform documentation.

#### Fast-to-Slow: Accumulate and Publish

The fast task cannot send every sample to a slow task. Instead it accumulates a summary and the slow task reads the summary.

| Summary type | Fast task does | Slow task gets |
| --- | --- | --- |
| Latest value | Overwrites each scan | The most recent value |
| Minimum / maximum | Updates running min and max | Extremes since last read |
| Count | Increments | Number of events |
| Sum for average | Adds each sample, counts samples | Average over the interval |
| Event queue | Writes events to a ring buffer | Every event in order |

For a counter that the slow task reads and resets, avoid the read-then-reset race. Let the slow task **record the last value it read** and compute differences instead of resetting:

```iecst
// Fast task (only writer):
udiEdgeCount := udiEdgeCount + 1;

// Slow task:
udiNew   := udiEdgeCount;                // capture once
udiDelta := udiNew - udiLastRead;        // events since last read (unsigned wrap-safe)
udiLastRead := udiNew;
```

Unsigned subtraction gives the correct delta even if the counter wraps around, as long as fewer than the counter's full range of counts occur between reads.

### Pattern 8: Hardware Offload

Some jobs are better removed from the CPU task entirely.

| Function | Offload option |
| --- | --- |
| Counting fast pulses | High-speed counter inputs |
| Capturing precise edge times | Timestamping or time-based input modules |
| Generating precise outputs | Time-based or pulse output modules, PWM or pulse-train outputs |
| Position-triggered outputs | Cam or position-compare outputs |
| Motion profiles | Dedicated motion modules or drives |
| Filtering and debouncing | Input module filter settings |

**Key Points**

- Hardware offload is often the correct answer when the required precision is finer than the task period.
- [Unverified] The available offload features, configuration, and timing resolution differ by controller and module family. Check the product documentation.
- A fast task can *configure* and *monitor* the offloaded function (small, bounded work) instead of performing it.

### Pattern 9: Interrupt-Triggered and Event-Driven Tasks

For events that are rare but need a quick response, an event-driven task can respond faster and cheaper than a fast cyclic task that polls.

| Approach | Behavior | Best for |
| --- | --- | --- |
| **Fast cyclic polling** | The task runs every period and checks the condition | Continuous control calculations at a fixed rate |
| **Event-driven or interrupt task** | Runs only when the trigger occurs | Rare events needing low latency |

**Interrupt-task rules**

1. **Keep the body very short.** Capture the event or timestamp, set a flag or enqueue a message, and return.
2. **Never block.** No waiting on locks, replies, or timers.
3. **Budget by worst arrival rate.** Utilization is $C_{\text{int}} / T_{\min}$ where $T_{\min}$ is the shortest interval between events.
4. **Defer heavy processing** to a normal task.
5. **Guard against bursts.** A noisy or chattering input can fire the interrupt thousands of times per second. Use hardware filters or limit the event rate in design.

**Example**

An interrupt runs for 40 µs and can occur at most every 250 µs:

$$U_{\text{int}} = \frac{40}{250} = 0.16$$

That 16% is unavailable to every task of lower priority.

[Unverified] Whether interrupt tasks are supported, how they are configured, their latency, and their restrictions on instructions differ by vendor and product.

### Pattern 10: Overrun Detection and Self-Monitoring

A fast task should report its own health at very low cost.

```iecst
VAR
    ulStartUs   : ULINT;
    ulEndUs     : ULINT;
    udiLastUs   : UDINT;
    udiMaxUs    : UDINT;
    udiBudgetUs : UDINT := 300;       // budget: 0.3 ms
    udiOverruns : UDINT;
    udiScanCnt  : UDINT;
END_VAR

ulStartUs := GetTimestampUs();        // placeholder: platform-specific

// ---- fast task body ----
// ...
// -------------------------

ulEndUs   := GetTimestampUs();
udiLastUs := ULINT_TO_UDINT(ulEndUs - ulStartUs);

IF udiLastUs > udiMaxUs    THEN udiMaxUs := udiLastUs; END_IF
IF udiLastUs > udiBudgetUs THEN udiOverruns := udiOverruns + 1; END_IF
udiScanCnt := udiScanCnt + 1;         // liveness: should always advance
```

**Notes**

- `GetTimestampUs()` is a placeholder for the platform's microsecond timer function.
- The instrumentation costs time. Measure that cost on the target, and include it in the budget if it stays in production.
- Wall-clock measurement around the body includes any time the task was preempted. For a task at the top priority, preemption is limited to interrupts, so the value is close to pure execution time. For lower-priority fast tasks, it is closer to response time.
- A **liveness counter** (`udiScanCnt`) lets a slower task detect that the fast task stopped running, by checking that the counter keeps advancing.

### Pattern 11: Deterministic I/O Handling

How I/O reaches the fast task determines its jitter.

1. **Keep fast-task I/O small.** Map only the channels the fast task needs into its process image. [Unverified] The ability to assign I/O to specific tasks differs by platform.
2. **Use one owner per output.** If a slower task also writes the output, a race occurs. Use a single writing task and have others send requests.
3. **Place fast I/O on fast modules or buses.** The overall response includes input filter time, bus cycle time, and output delay, in addition to the task period.
4. **Account for the full chain.**

$$t_{\text{response,max}} = t_{\text{input filter}} + t_{\text{bus in}} + T_{\text{task}} + R_{\text{task}} + t_{\text{bus out}} + t_{\text{output delay}}$$

This is a conservative chain bound. The task contributes up to one period of waiting (the input may change just after the task's input copy) plus its response time. Tighter bounds are possible when the I/O is synchronized to the task, but they depend on the platform.

**Worked example**

| Element | Time (ms) |
| --- | --- |
| Input filter | 0.20 |
| Input bus transfer | 0.25 |
| Task period $T$ | 1.00 |
| Task response time $R$ | 0.30 |
| Output bus transfer | 0.25 |
| Output module delay | 0.10 |
| **Worst-case total** | **2.10** |

**Conclusion:** the 2 ms requirement in the starting example is **not met** with this configuration (2.10 ms). Options: shorten the input filter, use a faster bus cycle, reduce the task period to 0.5 ms, or use a hardware time-based output. Task time is only one part of the response.

### Pattern 12: Defensive Design for Fast Tasks

Because a fast task often drives time-critical outputs, errors must not propagate silently.

| Technique | Purpose |
| --- | --- |
| **Clamp inputs and indices** | Prevent out-of-range values from causing a fault or wrong output |
| **Validate parameters on handoff** | The slow task checks new values before publishing, so the fast task only ever sees valid data |
| **Safe defaults** | If a parameter is missing or stale, the fast task falls back to a known safe value |
| **Stale-data detection** | Use a sequence or liveness counter to detect that the slow task stopped updating |
| **Explicit fault latch** | The fast task sets a fault flag, and a slow task handles the classification and reporting |
| **No division by variable** | Avoid dividing by a value that could be zero, or check before dividing |
| **Output state on fault** | Define what each output does if the task overruns or stops (hold, safe value, or off) |

**Example: stale-parameter detection**

```iecst
// Slow task publishes a heartbeat with each parameter update
udiParamBeat := udiParamBeat + 1;

// Fast task: detect that the heartbeat has stopped changing
udiFastScans := udiFastScans + 1;
IF udiParamBeat <> udiBeatSeen THEN
    udiBeatSeen  := udiParamBeat;
    udiFastScans := 0;
END_IF
bParamStale := (udiFastScans > C_STALE_SCANS);    // e.g. 200 scans = 200 ms at 1 ms

IF bParamStale THEN
    rLimit := C_SAFE_LIMIT;       // known safe fallback
END_IF
```

**Notes**

- Safety-rated functions follow the safety controller's own certified architecture and timing rules. A general-purpose fast task is not a substitute, and this pattern is for diagnostic and fallback behavior only.

### Anti-Patterns in Fast Tasks

| Anti-pattern | Why it hurts | Better approach |
| --- | --- | --- |
| String handling in the fast task | Variable and relatively high cost | Format strings in a slow task |
| `WHILE` loops on data conditions | Unbounded time, possible watchdog fault | Bounded `FOR` loop or state machine |
| Searching arrays | Data-dependent time | Precompute the index in a slow task |
| Floating-point trigonometry every scan | High cost | Lookup table or precomputed value |
| Calling large function blocks "just in case" | Their worst-case cost is unknown | Call only what the fast task needs, and measure it |
| Acquiring locks or waiting for flags | Blocking, priority inversion | Single-writer ownership and non-blocking patterns |
| Reading and writing communication data | Non-deterministic latency | Exchange through a slow task |
| Copying large structures every scan | Time spent on data movement | Index into data, or copy only changed fields |
| Several tasks writing the same output | Races, glitches | One output owner |
| Putting everything fast "to be safe" | Raises load on all lower tasks | Fast only what needs fast |
| Adding features without re-measuring | Budget drifts silently | Re-measure and update the budget on every change |

### Checklist for Reviewing a Fast Task

| Question | Pass condition |
| --- | --- |
| Does every statement need the fast rate? | Nothing deferrable remains |
| Is every loop bounded by a constant or clamped value? | Yes |
| Are there string, search, or sort operations? | None |
| Is expensive math precomputed? | Yes, or replaced with a table |
| Does the task ever wait for another task, lock, or reply? | Never |
| Does each shared variable have a single writer? | Yes |
| Is multi-word shared data protected by a handshake, double buffer, or sequence counter? | Yes |
| Is the measured maximum below budget with margin? | Yes |
| Is there an overrun counter and a liveness counter? | Yes |
| Is the full I/O chain time within the requirement? | Yes |
| Are all array indices clamped? | Yes |
| What happens to the outputs if the task overruns or stops? | Defined |

### Pattern Selection Guide

```mermaid
flowchart TD
    A["Function needs to run at a fast rate"] --> B{"Is timing finer than the<br/>task period required?"}
    B -- "Yes" --> C["Hardware offload<br/>(HSC, time-based I/O, cam outputs)"]
    B -- "No" --> D{"Is the event rare<br/>but latency-critical?"}
    D -- "Yes" --> E["Event or interrupt task<br/>(minimal body, defer the rest)"]
    D -- "No" --> F{"Is the work too large<br/>for one scan?"}
    F -- "Yes" --> G{"Can it be split into<br/>fixed slices or states?"}
    G -- "Yes" --> H["Work slicing or state machine"]
    G -- "No" --> I["Move to a slower task or<br/>another core; hand over results"]
    F -- "No" --> J{"Does it use expensive math<br/>or data-dependent search?"}
    J -- "Yes" --> K["Precompute in a slow task,<br/>use lookup table or fixed-point"]
    J -- "No" --> L["Keep in the fast task,<br/>bounded and instrumented"]
```

### Timing Budget Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" role="img">
<rect width="900" height="300" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">1 ms Fast Task: Bloated vs. Lean (svg_diagram)</text>
<text x="40" y="82" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Bloated</text>
<rect x="140" y="60" width="40" height="40" fill="#4e79a7" />
<rect x="180" y="60" width="150" height="40" fill="#e15759" />
<rect x="330" y="60" width="200" height="40" fill="#f28e2b" />
<rect x="530" y="60" width="130" height="40" fill="#59a14f" />
<rect x="660" y="60" width="40" height="40" fill="#76b7b2" />
<rect x="140" y="60" width="560" height="40" fill="none" stroke="#333333" stroke-width="2" />
<line x1="600" y1="50" x2="600" y2="110" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" />
<text x="600" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">1 ms period limit: overrun</text>
<text x="40" y="202" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Lean</text>
<rect x="140" y="180" width="40" height="40" fill="#4e79a7" />
<rect x="180" y="180" width="30" height="40" fill="#59a14f" />
<rect x="210" y="180" width="30" height="40" fill="#76b7b2" />
<rect x="240" y="180" width="360" height="40" fill="#eeeeee" stroke="#333333" stroke-dasharray="5,4" />
<text x="420" y="205" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">unused margin</text>
<line x1="600" y1="170" x2="600" y2="230" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" />
<text x="600" y="248" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">1 ms period limit</text>
<rect x="140" y="268" width="14" height="14" fill="#4e79a7" />
<text x="162" y="280" font-family="sans-serif" font-size="12" fill="#111111">Input read</text>
<rect x="260" y="268" width="14" height="14" fill="#e15759" />
<text x="282" y="280" font-family="sans-serif" font-size="12" fill="#111111">Search / scaling</text>
<rect x="400" y="268" width="14" height="14" fill="#f28e2b" />
<text x="422" y="280" font-family="sans-serif" font-size="12" fill="#111111">String work</text>
<rect x="520" y="268" width="14" height="14" fill="#59a14f" />
<text x="542" y="280" font-family="sans-serif" font-size="12" fill="#111111">Compare / logic</text>
<rect x="660" y="268" width="14" height="14" fill="#76b7b2" />
<text x="682" y="280" font-family="sans-serif" font-size="12" fill="#111111">Output write</text>
</svg>

### Measurement and Verification

1. **Measure the maximum, not only the average.** Track the high-water mark and the distribution.
2. **Test worst-case paths deliberately.** Drive every branch to its most expensive condition: all channels active, maximum clamped loop counts, error paths, startup, and mode transitions.
3. **Measure under system load.** Run with the communications, HMI, and slow tasks at peak, since shared caches, buses, and interrupts can inflate a fast task's time on some platforms.
4. **Measure jitter.** Record the variation in the start time of the task and in the time to the output, not only the execution time.
5. **Re-measure after every change.** A small edit in a function block called from the fast task can change its worst case.
6. **Add margin.** The observed maximum is only a lower bound on the true $WCET$, because an untested path may be slower.

**Margin formula**

$$C_{\text{budget}} = WCET_{\text{measured}} \cdot (1 + m)$$

where $m$ is a safety margin. [Inference] Margins of roughly 20 to 50 percent are common practice for fast tasks until worst cases are well understood, but this is a project policy, not a requirement of IEC 61131-3.

[Unverified] Tool names and locations for task timing, jitter, and trace differ by vendor, product family, and software version. Verify them against current platform documentation.

### Worked Example: Refactoring a Fast Task

**Scenario:** a 2 ms task on a controller handles a simple control loop and a few conveniences. The budget is $C = 0.4$ ms, which is a 20% utilization.

| Component | Measured worst case (ms) | Needs 2 ms rate? |
| --- | --- | --- |
| Input read | 0.05 | Yes |
| PID calculation | 0.10 | Yes |
| Analog scaling of 24 channels | 0.30 | Only 2 channels |
| Alarm string formatting | 0.25 | No |
| Recipe lookup | 0.35 | No |
| Output write | 0.05 | Yes |
| **Total** | **1.10** |  |

The total (1.10 ms) exceeds the 0.4 ms budget by a large amount.

**Refactor**

1. Keep input read, PID, output write, and scaling of the 2 critical channels. The cost of scaling 2 of 24 channels is $0.30 \times \dfrac{2}{24} = 0.025$ ms.
2. Move scaling of the other 22 channels, alarm string formatting, and recipe lookup to a 50 ms task.
3. The slow task publishes the recipe parameters through a double buffer.

**Result**

| Component | Worst case (ms) |
| --- | --- |
| Input read | 0.05 |
| PID calculation | 0.10 |
| Scaling (2 channels) | 0.025 |
| Output write | 0.05 |
| **Total** | **0.225** |

$$U = \frac{0.225}{2} \approx 0.11$$

**Output**



```
Before: C = 1.10 ms, U = 0.55  (budget exceeded)
After:  C = 0.225 ms, U = 0.11 (within 0.4 ms budget, 44% margin)
```

**Conclusion:** the refactor cut the fast task's worst case by about 80% and reduced its utilization from 0.55 to about 0.11, so it consumes much less time from every lower-priority task. The deferred work still runs, at a rate that suits it.

### Common Pitfalls

| Pitfall | Why it hurts | Remedy |
| --- | --- | --- |
| Treating "fast" as "important" | Fast tasks tax everything below them | Place logic in a fast task only if the process requires that rate |
| Budgeting for the average | The rare slow scan causes the fault | Budget the worst case, and track the maximum |
| Reusing library blocks of unknown cost | Hidden worst-case time | Measure each block, or write a lean version |
| Forgetting I/O and bus delay | The task is fast but the system is not | Compute the full response chain |
| Counter read-and-reset between tasks | Lost counts | Use delta-from-last-read |
| Using timers with unknown resolution for short delays | Delay accuracy limited by scan or timer granularity | Use tick counters for deterministic delays |
| Unclamped indices or loop limits | Faults or unbounded time | Clamp with a constant limit |
| No overrun visibility | Problems appear as unexplained faults | Add overrun, high-water, and liveness counters |
| Assuming optimization behavior | Compiler and runtime behavior varies | Measure on the target |
| Mixing safety-rated logic with general fast task logic | Certification and independence problems | Follow the vendor's safety architecture |

### Checkpoint: Verify Understanding

Answer these before moving on. Answers follow.

1. A fast task has $C = 0.25$ ms and $T = 1$ ms. What is its utilization, and by how much does it reduce the time available to lower-priority tasks per millisecond?
2. Why is a `WHILE` loop that runs until a data condition is met a poor fit for a fast task?
3. A fast task needs a nonlinear conversion that is expensive to compute. Name two ways to avoid computing it every scan.
4. A slow task wants the number of events a fast task has counted. Why is "read the counter, then reset it" risky, and what is a safer approach?
5. A response chain has an input filter of 0.3 ms, input bus 0.2 ms, task period 2 ms, task response 0.5 ms, output bus 0.2 ms, and output delay 0.1 ms. What is the worst-case total using the chain bound?

**Answers**

1. $U = 0.25 / 1 = 0.25$ (25%). It removes 0.25 ms from every millisecond available to lower-priority tasks.
2. The number of iterations depends on data, so the maximum execution time cannot be bounded. An unexpected condition could run the task past its period or into a watchdog fault.
3. Any two of: precompute the result in a slower task and pass it to the fast task, use a lookup table with direct indexing (with optional interpolation), or use a cheaper approximation or fixed-point arithmetic.
4. Between the read and the reset, the fast task may increment the counter, and that count is then erased by the reset. A safer approach is for the fast task to be the only writer and for the slow task to store the last value it read and compute the difference each time.
5. $0.3 + 0.2 + 2 + 0.5 + 0.2 + 0.1 = 3.3$ ms.

### Summary

**Key Points**

- A fast task should do the **minimum necessary work**, in **bounded, near-constant time**, with **no blocking**.
- Because fast tasks release often, their **utilization and preemption cost** weigh heavily on every lower-priority task.
- Use **precompute-and-handoff**: expensive calculation in slow tasks, a few cheap operations in the fast task.
- Use **lookup tables, fixed-point math, and reciprocals** to replace expensive operations, and measure the benefit on the target.
- **Bound every loop**, clamp indices, and avoid searches, strings, and recursion in the hot path.
- Use **edge detection, state machines, and work slicing** to spread effort across scans in fixed steps.
- Hand data across rate boundaries with **single-writer ownership, double buffers, delta counters, and accumulation**, and never wait on a slower task.
- Consider **hardware offload** and **event-driven or interrupt tasks** when the precision or latency needed exceeds what a cyclic task can deliver.
- Add **overrun, high-water, and liveness counters**, and define output behavior on overrun.
- Evaluate the **whole I/O response chain**, since the task period is only one contributor.
- Measure the worst case under load, add margin, and re-measure after every change.

**Conclusion**

Fast task programming is the discipline of keeping time-critical code small, bounded, and predictable. By deferring everything that does not need the fast rate, replacing expensive operations with precomputed values and cheap arithmetic, handing data across tasks without blocking, and verifying worst-case timing on the real hardware, a controller can meet tight deadlines while leaving the rest of the system the processor time it needs.

**Related Topics**

- Execution time budgeting and worst-case execution time analysis
- Task priorities, preemption, and response-time analysis
- Synchronization between tasks
- Multi-core controllers and task allocation
- Interrupt latency and interrupt service routine design
- High-speed counters, time-based I/O, and cam or position-compare outputs
- Fixed-point arithmetic and numeric precision in PLC programs
- Lookup tables, interpolation, and function approximation
- State machine design in IEC 61131-3
- Jitter measurement, tracing, and runtime diagnostics
- Fieldbus cycle times and I/O synchronization
- Functional safety timing and separation from standard tasks
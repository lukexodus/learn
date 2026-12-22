## Execution Time Budgeting

### Prerequisites

Execution time budgeting builds on a handful of terms. Each is defined here so the rest of the material can use it.

| Term | Definition |
| --- | --- |
| **Scan cycle** | The repeating sequence a PLC runs: read inputs, execute program logic, write outputs, perform housekeeping (communications, diagnostics). |
| **Task** | A schedulable unit of PLC program execution. It is either *cyclic* (runs every fixed period), *event-driven* (runs when a trigger occurs), or *continuous* (runs back-to-back). |
| **Period ($T$)** | The time between successive start times of a cyclic task. |
| **Deadline ($D$)** | The latest time, measured from the task's release, by which the task must finish. It is often equal to the period. |
| **Interrupt** | A hardware- or firmware-triggered event that suspends the current work so a higher-priority routine can run. |
| **Preemption** | A higher-priority task or interrupt pausing a lower-priority one, which resumes afterward. |
| **Watchdog** | A timer that faults the controller (or the task) if a task takes longer than a configured limit. |
| **Jitter** | Variation in when a task actually starts or finishes, compared with when it was scheduled to. |

### Concrete Starting Example

Before the formal definitions, consider one real situation.

A bottling line has a 10 ms periodic task that reads a fill-level sensor, runs a control loop, and writes a valve output. On the first day it works. After a few weeks, someone adds recipe handling and diagnostics to the same task. The fill valve now closes late once every few minutes, and the line occasionally faults with a "task watchdog" error.

The task has no timing budget. Nobody wrote down how much of the 10 ms each part of the program may consume, so each addition looked free. The task usually finishes in 6 ms, but on a scan where a recipe loads and an alarm burst occurs, it needs 11 ms. That overrun is the failure.

**Execution time budgeting** is the practice of allocating a fixed share of available time to each piece of a PLC program, measuring the real cost, and keeping a deliberate margin so the worst case still fits the deadline.

### Definition and Purpose

Execution time budgeting is the engineering discipline of:

1. Defining the **time available** (period, deadline, and CPU share) for each task.
2. Estimating and measuring the **time consumed** by each program component.
3. Allocating a **budget** to each component and verifying that the sum, including interrupts and preemption, stays within the available time with margin.
4. **Monitoring** actual execution at runtime and responding when budgets are violated.

**Key Points**

- A PLC program is correct only if it produces the right outputs **and** produces them on time.
- Timing failures often appear intermittently, because they occur only when several worst-case conditions coincide.
- A budget is a design constraint, set before coding and checked during commissioning. It is not a value you read off after problems appear.

### Core Vocabulary

Before budgeting, separate the different "times" that people informally call "scan time."

| Quantity | Symbol | Meaning |
| --- | --- | --- |
| Best-case execution time | $BCET$ | Shortest observed or analyzed run of the task body |
| Average-case execution time | $ACET$ | Typical run |
| Worst-case execution time | $WCET$ | Longest possible run of the task body, **excluding** time spent preempted |
| Response time | $R$ | Time from the task's release to its completion, **including** preemption and blocking |
| Period | $T$ | Interval between releases |
| Deadline | $D$ | Maximum allowed response time |
| Execution budget | $C$ | The time you allocate (and enforce) for the task body, normally $C \ge WCET$ |
| Slack | $S$ | $S = D - R$ |
| Utilization | $U$ | Fraction of CPU time a task needs: $U_i = C_i / T_i$ |

**Key Points**

- $WCET$ describes the task in isolation. $R$ describes the task in the real system, with everything that can delay it.
- A task meets its timing requirement only when $R \le D$. Having $WCET < T$ is necessary but not sufficient.
- The largest value you observe in testing is a **lower bound** on the true $WCET$, because untested paths may be slower. Measurement alone cannot prove a worst case.

### What Consumes Execution Time in a PLC

A task's execution time is the sum of several contributions. The budget must account for each one.

1. **Input processing:** copying the input process image, or reading fieldbus data.
2. **Program logic:** Boolean logic, comparisons, timers and counters, arithmetic, and function or function-block calls.
3. **Heavy operations:** floating-point math, trigonometry, string handling, array searches and sorting, data-logging, and file or recipe operations.
4. **Output processing:** writing the output process image to I/O.
5. **System overhead:** communication servicing (HMI, SCADA, programming-device connections), diagnostics, and firmware housekeeping.
6. **Preemption:** time the task spends suspended while higher-priority tasks or interrupts run.
7. **Blocking:** time spent waiting for a shared resource or a non-preemptible section.

[Inference] The relative cost of floating-point, string, and data-movement instructions depends heavily on the CPU architecture and firmware version. Treat any "cost per instruction" figure as something to measure on your own hardware, not something to assume.

### Time Budget Visualization

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 320" width="920" height="320" role="img">
<rect width="920" height="320" fill="#ffffff" />
<text x="460" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Time Budget of a 10 ms Periodic Task (svg_diagram)</text>
<text x="620" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">70% ceiling: 7.0 ms</text>
<text x="860" y="62" text-anchor="end" font-family="sans-serif" font-size="12" fill="#111111">Period / deadline: 10 ms</text>
<rect x="60" y="80" width="32" height="60" fill="#4e79a7" />
<rect x="92" y="80" width="64" height="60" fill="#f28e2b" />
<rect x="156" y="80" width="144" height="60" fill="#e15759" />
<rect x="300" y="80" width="80" height="60" fill="#76b7b2" />
<rect x="380" y="80" width="32" height="60" fill="#59a14f" />
<rect x="412" y="80" width="24" height="60" fill="#edc948" />
<rect x="436" y="80" width="184" height="60" fill="#dddddd" />
<rect x="620" y="80" width="240" height="60" fill="#f5d0d0" />
<rect x="60" y="80" width="800" height="60" fill="none" stroke="#333333" stroke-width="2" />
<text x="124" y="115" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">0.8</text>
<text x="228" y="115" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#ffffff">1.8</text>
<text x="340" y="115" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">1.0</text>
<line x1="620" y1="68" x2="620" y2="150" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" />
<line x1="860" y1="68" x2="860" y2="150" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" />
<line x1="436" y1="140" x2="436" y2="170" stroke="#333333" stroke-width="1.5" />
<text x="436" y="186" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Worst-case total: 4.7 ms (47% of period)</text>
<text x="60" y="160" font-family="sans-serif" font-size="12" fill="#111111">0 ms</text>
<rect x="60" y="212" width="14" height="14" fill="#4e79a7" />
<text x="82" y="224" font-family="sans-serif" font-size="13" fill="#111111">Input copy: 0.4 ms</text>
<rect x="60" y="237" width="14" height="14" fill="#f28e2b" />
<text x="82" y="249" font-family="sans-serif" font-size="13" fill="#111111">Interlock logic: 0.8 ms</text>
<rect x="60" y="262" width="14" height="14" fill="#e15759" />
<text x="82" y="274" font-family="sans-serif" font-size="13" fill="#111111">PID loops (12 x 0.15 ms): 1.8 ms</text>
<rect x="60" y="287" width="14" height="14" fill="#dddddd" stroke="#333333" />
<text x="82" y="299" font-family="sans-serif" font-size="13" fill="#111111">Headroom to ceiling: 2.3 ms</text>
<rect x="470" y="212" width="14" height="14" fill="#76b7b2" />
<text x="492" y="224" font-family="sans-serif" font-size="13" fill="#111111">Analog scaling: 1.0 ms</text>
<rect x="470" y="237" width="14" height="14" fill="#59a14f" />
<text x="492" y="249" font-family="sans-serif" font-size="13" fill="#111111">Output copy: 0.4 ms</text>
<rect x="470" y="262" width="14" height="14" fill="#edc948" />
<text x="492" y="274" font-family="sans-serif" font-size="13" fill="#111111">Diagnostics: 0.3 ms</text>
<rect x="470" y="287" width="14" height="14" fill="#f5d0d0" stroke="#333333" />
<text x="492" y="299" font-family="sans-serif" font-size="13" fill="#111111">Reserve above ceiling: 3.0 ms</text>
</svg>

### The Budgeting Workflow

```mermaid
flowchart TD
    A["Define timing requirements<br/>(periods, deadlines, jitter limits)"] --> B["Assign task type, period, and priority"]
    B --> C["Estimate WCET per component"]
    C --> D["Allocate budget C per component<br/>(WCET plus margin)"]
    D --> E["Compute utilization U and response times R"]
    E --> F{"All R <= D and<br/>U within ceiling?"}
    F -- "No" --> G["Reduce cost, slice work across scans,<br/>change periods or priorities, or upgrade CPU"]
    G --> C
    F -- "Yes" --> H["Implement with instrumentation"]
    H --> I["Measure on target hardware<br/>under worst-case load"]
    I --> J{"Measured max <= budget?"}
    J -- "No" --> G
    J -- "Yes" --> K["Commit budgets, set watchdogs,<br/>monitor in production"]
```

### Step 1: Define the Timing Requirements

Start from the process, not the PLC. For each control function, write down:

- **Required update rate:** how often the output must be recalculated. A common derivation is that the task period should be a fraction of the fastest process time constant being controlled. A frequently cited rule of thumb is to run a control loop several times faster than the process dynamics it controls. [Inference] This is a convention, and the right ratio depends on the loop type and performance goals.
- **Deadline:** the latest acceptable completion time, which is often one period.
- **Jitter tolerance:** how much variation in start or output timing the process can accept. Motion and high-speed sampling are far less tolerant than temperature control.
- **Consequence of a miss:** a minor quality deviation, a nuisance trip, or a safety hazard. This determines how much margin to demand.

### Step 2: Choose Task Structure, Periods, and Priorities

Group functions by required rate. Typical structures:

| Task class | Example period | Typical content |
| --- | --- | --- |
| Fast cyclic or interrupt | 1–5 ms | High-speed counters, motion, fast interlocks |
| Medium cyclic | 10–50 ms | PID loops, sequencing, analog scaling |
| Slow cyclic or continuous | 100 ms – 1 s+ | Alarms, recipe handling, diagnostics, data logging |

**Priority assignment:** under a preemptive scheduler, a common starting policy is **rate-monotonic assignment**, where shorter period means higher priority. It is well studied for independent periodic tasks. Platform-specific constraints (such as fixed priority ranges, or interrupt-class tasks that always outrank cyclic ones) can override it.

**Key Points**

- Keep fast tasks small. A short, high-priority task consumes less preemption time from everything below it.
- Do not put non-urgent work (logging, string formatting, communications handling) in a fast task.

### Step 3: Estimate the Worst-Case Execution Time

Estimate before you can measure, because measurement needs the code to exist, and budgeting decides what the code is allowed to cost.

**Approach A, Analytical estimation**

1. List every function and function block the task calls.
2. For each, find the **longest path** through it (the branch taken when all conditions are true, loops run to their maximum count, and so on).
3. Assign a per-call cost from vendor documentation, a benchmark on your hardware, or an earlier project.
4. Sum the costs along the worst-case path.

**Approach B, Measurement on target**

1. Instrument the code (see the Measurement section).
2. Drive the system through scenarios designed to trigger the longest paths: maximum alarm count, full recipe load, all channels active, communications at peak load.
3. Record the maximum and examine the distribution, not just the average.

**Approach C, Hybrid (recommended)**

Estimate analytically to set the initial budget, then validate and correct it with measurement. Replace estimates with measured worst cases as the design matures.

**Important limit:** the observed maximum is only a lower bound on the true $WCET$. Close the gap with deliberate worst-case test scenarios and a safety margin.

### Step 4: Allocate Budgets with Margin

Apply a safety margin $m$ to each component's worst-case estimate:

$$C_{\text{component}} = WCET_{\text{component}} \cdot (1 + m)$$

The task budget is the sum of its component budgets:

$$C_{\text{task}} = \sum_{k} C_{k}$$

**Choosing $m$:** margins are a judgment call. [Inference] Early in a project, when estimates are rough, larger margins are typical (for example 30–50%). They are tightened to roughly 10–25% once worst cases are measured on the target. These figures are common practice, not requirements of the IEC 61131-3 standard.

**Utilization ceiling:** do not plan to use 100% of the time available. For a task with period $T$:

$$U_{\text{task}} = \frac{C_{\text{task}}}{T}$$

[Inference] Many practitioners cap sustained utilization around 60–70% so that unexpected load (online edits, communication bursts, rare code paths) does not push the task past its deadline. The exact cap is a project policy.

### Worked Example: Budgeting a 10 ms Task

**Scenario:** one 10 ms cyclic task handling a small filling station. The ceiling policy is 70% utilization (7.0 ms).

| Component | Worst-case estimate (ms) | Margin | Budget (ms) |
| --- | --- | --- | --- |
| Input copy | 0.30 | +33% | 0.4 |
| Interlock logic | 0.60 | +33% | 0.8 |
| 12 PID loops at 0.10 ms each | 1.20 | +50% | 1.8 |
| 32 analog scalings at ~0.03 ms each | 0.80 | +25% | 1.0 |
| Output copy | 0.30 | +33% | 0.4 |
| Diagnostics | 0.25 | +20% | 0.3 |
| **Total** | **3.45** |  | **4.7** |

Because $C_{\text{task}} = 4.7$ ms:

$$U_{\text{task}} = \frac{4.7}{10} = 0.47$$

This is under the 0.70 ceiling, leaving $7.0 - 4.7 = 2.3$ ms of headroom for growth and for the task's response-time impact from other tasks.

**Output**



```
Budget total:         4.7 ms
Utilization:          47 %
Ceiling (policy):     7.0 ms  (70 %)
Headroom to ceiling:  2.3 ms
Reserve to deadline:  5.3 ms
```

**Conclusion:** the design is within budget. The 2.3 ms of headroom is deliberately **not allocated**. Spending it on new features requires a formal re-budget.

### Schedulability: Checking the Whole System

A single task's budget is not enough when several tasks share one CPU, because higher-priority tasks steal time from lower-priority ones.

#### Total Utilization

For $n$ cyclic tasks:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

Add the CPU share consumed by system overhead (communications, diagnostics, firmware) to get the total load.

#### Liu and Layland Utilization Bound

For $n$ independent, periodic, **preemptively scheduled** tasks with fixed priorities assigned rate-monotonically and each deadline equal to its period, the task set is guaranteed schedulable if:

$$U \le n\left(2^{1/n} - 1\right)$$

As $n$ grows, the bound approaches about 0.693. This test is **sufficient but not necessary**: a set above the bound may still be schedulable, which the more exact test below can show.

**Caveat:** PLC reality often violates these assumptions through shared I/O images, non-preemptible sections, communication tasks, and vendor-specific scheduling rules. Behavior may vary by platform and firmware. Use the bound as a screening test, not as proof.

#### Response-Time Analysis

For a task $i$, where $hp(i)$ is the set of higher-priority tasks and $B_i$ is the worst-case blocking time:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

Solve iteratively: start with $R_i^{(0)} = C_i + B_i$, substitute into the right-hand side, and repeat until the value stops changing (converges) or exceeds $D_i$ (not schedulable).

#### Worked Example: Three Tasks

| Task | Period $T$ (ms) | Budget $C$ (ms) | Priority |
| --- | --- | --- | --- |
| $\tau_1$ | 2 | 0.5 | Highest |
| $\tau_2$ | 10 | 1.5 | Medium |
| $\tau_3$ | 20 | 4.0 | Lowest |

Assume $B_i = 0$ and deadline equals period.

**Utilization:**

$$U = \frac{0.5}{2} + \frac{1.5}{10} + \frac{4}{20} = 0.25 + 0.15 + 0.20 = 0.60$$

**Liu and Layland bound for $n = 3$:**

$$3\left(2^{1/3} - 1\right) \approx 0.78$$

Since $0.60 \le 0.78$, the set passes the screening test.

**Response times:**

- $R_1 = 0.5$ ms.
- $R_2$: start at $1.5$. Then $1.5 + \lceil 1.5/2 \rceil (0.5) = 2.0$. Check again: $1.5 + \lceil 2.0/2 \rceil (0.5) = 2.0$. Converged, so $R_2 = 2.0$ ms.
- $R_3$: start at $4.0$.
  - Iteration 1: $4.0 + \lceil 4/2 \rceil (0.5) + \lceil 4/10 \rceil (1.5) = 4.0 + 1.0 + 1.5 = 6.5$
  - Iteration 2: $4.0 + \lceil 6.5/2 \rceil (0.5) + \lceil 6.5/10 \rceil (1.5) = 4.0 + 2.0 + 1.5 = 7.5$
  - Iteration 3: $4.0 + \lceil 7.5/2 \rceil (0.5) + \lceil 7.5/10 \rceil (1.5) = 4.0 + 2.0 + 1.5 = 7.5$Converged, so $R_3 = 7.5$ ms.

**Output**

| Task | $R$ (ms) | $D$ (ms) | Slack $D - R$ (ms) | Met? |
| --- | --- | --- | --- | --- |
| $\tau_1$ | 0.5 | 2 | 1.5 | Yes |
| $\tau_2$ | 2.0 | 10 | 8.0 | Yes |
| $\tau_3$ | 7.5 | 20 | 12.5 | Yes |

**Conclusion:** the lowest-priority task takes 7.5 ms to finish even though its own budget is only 4.0 ms. This gap is why per-task budgets alone are not enough.

### Interrupt Budgeting

Interrupt routines (hardware interrupts, time-based interrupts, and similar) preempt cyclic tasks, so their time is charged to every lower-priority task.

**Rules of thumb**

1. **Budget interrupts as tasks.** An interrupt that fires every $T_{\text{int}}$ and runs for $C_{\text{int}}$ contributes $C_{\text{int}} / T_{\text{int}}$ to utilization.
2. **Budget for the worst arrival rate,** not the average. A high-speed input that normally fires at 100 Hz but can burst to 1 kHz must be budgeted for the burst.
3. **Keep interrupt bodies minimal.** Capture the event or timestamp, set a flag, and defer heavy logic to a lower-priority task.
4. **Account for overhead.** The CPU spends time entering and leaving an interrupt, and [Unverified] this context-switch cost varies by platform and is often not published precisely, so measure it.
5. **Bound interrupt nesting and bursts.** Unbounded bursts (for example, a noisy input) can starve all lower-priority work. A hardware filter or software debounce limits this.

**Example**

A hardware interrupt runs for 80 µs and can occur at most every 500 µs. Its worst-case utilization is:

$$U_{\text{int}} = \frac{80}{500} = 0.16$$

So 16% of the CPU is unavailable to everything beneath it, and this must be subtracted before budgeting lower-priority tasks.

### Measuring Execution Time

#### Elapsed Time vs. Pure Execution Time

Wall-clock measurement around a task body includes any time the task was preempted. That value is closer to **response time** than to $WCET$. Keep this distinction in mind when you compare a measurement with a budget. If a measurement includes preemption, compare it with $D$ or $R$, not with $C$.

#### Portable Measurement Pattern

Many platforms provide a free-running microsecond (or finer) timestamp, under different names. The following Structured Text sketch uses a placeholder function `GetTimestampUs()` that you replace with your platform's equivalent.

**Example**

```iecst
PROGRAM PRG_FastTask
VAR
    ulStartUs   : ULINT;
    ulEndUs     : ULINT;
    udiLastUs   : UDINT;   // most recent elapsed time
    udiMaxUs    : UDINT;   // high-water mark since reset
    udiMinUs    : UDINT := 16#FFFFFFFF;
    udiBudgetUs : UDINT := 4700;   // 4.7 ms budget
    udiOverruns : UDINT;           // count of budget violations
    bResetStats : BOOL;
END_VAR

ulStartUs := GetTimestampUs();   // placeholder: platform-specific

// ---- task body: inputs, logic, outputs ----
FB_Interlocks();
FB_PidLoops();
FB_AnalogScaling();
// -------------------------------------------

ulEndUs   := GetTimestampUs();
udiLastUs := ULINT_TO_UDINT(ulEndUs - ulStartUs);

IF udiLastUs > udiMaxUs THEN udiMaxUs := udiLastUs; END_IF
IF udiLastUs < udiMinUs THEN udiMinUs := udiLastUs; END_IF
IF udiLastUs > udiBudgetUs THEN udiOverruns := udiOverruns + 1; END_IF

IF bResetStats THEN
    udiMaxUs := 0;
    udiMinUs := 16#FFFFFFFF;
    udiOverruns := 0;
    bResetStats := FALSE;
END_IF
```

**Notes**

- Subtracting the two `ULINT` timestamps before narrowing to `UDINT` avoids errors if the counter's lower bits roll over.
- Place measurements in a **separate diagnostic block** so that removing them for release does not alter the logic.
- The measurement itself costs time. Measure that cost once on the target and include it in the budget if the instrumentation stays in production.

#### Platform Tools

[Unverified] Tool names, locations, and availability differ by vendor, product family, and software version. Verify them against your platform's current documentation.

| Platform family | Typical built-in timing visibility |
| --- | --- |
| Siemens (TIA Portal) | CPU cycle-time display (current, minimum, maximum), diagnostic buffer entries for cycle-time violations, a runtime-measurement instruction on some CPU families, and the Trace tool |
| Rockwell (Studio 5000 Logix Designer) | Task and program properties showing scan-time statistics (last, maximum), task overlap indications, and GSV access to task attributes |
| CODESYS-based runtimes | The Task Configuration monitor, which typically shows cycle count, cycle time (current, average, minimum, maximum), and jitter |
| Beckhoff TwinCAT | Real-time monitoring of task execution time, and a per-task counter for cycle-time exceedances |

#### Designing Worst-Case Test Scenarios

Test deliberately, not only in normal operation:

1. **Maximum I/O activity:** every channel changing state.
2. **Alarm burst:** all alarms triggering in the same scan.
3. **Heavy communication load:** HMI screens loading, a SCADA poll, and a programming-device connection simultaneously.
4. **Recipe or batch load:** the largest data set.
5. **First scan and mode transitions:** startup initialization is often the longest scan.
6. **After an online edit or download:** [Inference] some platforms may take longer on the scan immediately following a change.
7. **Long-run soak test:** run for hours or days so that rare events can appear.

### Overrun Behavior and Watchdogs

#### What an Overrun Is

An **overrun** happens when a task has not finished by its next scheduled release. Typical platform responses fall into these categories. The specific behavior depends on the vendor, the task type, and configuration, so confirm it for your target.

| Response | Meaning |
| --- | --- |
| **Skipped release** | The next execution is skipped or delayed, which silently degrades the control rate. |
| **Queued or overlapped release** | The next execution starts late or runs back-to-back. |
| **Overlap counter or flag** | The runtime records that an overrun occurred. |
| **Watchdog fault** | The controller or task enters a fault state (often a stop or a major fault). |

#### Setting Watchdog Values

A watchdog is a **safety net**, not a performance target. Set it relative to the budget and the deadline.

$$C_{\text{task}} < \text{expected worst case} < D \le \text{watchdog}$$

- **Too tight:** nuisance faults from rare but legitimate slow scans.
- **Too loose:** a runaway loop is not detected until long after the process was affected.

[Inference] A common practice is to set the watchdog comfortably above the measured worst case (for example, a multiple of the budget) while remaining well below the point at which the process would be harmed. The right value is application-specific.

#### Designing for Graceful Overrun

- **Detect, then decide.** Use an overrun counter to log the event, and define what the process should do (hold last output, go to a safe state, or alarm only).
- **Treat repeated overruns as a design fault.** A single overrun may be benign, but a trend means the budget is wrong.
- **Make safety functions independent.** Safety-rated functions should not depend on a general-purpose task meeting its deadline, and they follow the safety controller's own timing rules.

### Techniques to Reduce Execution Cost

When the budget does not fit, reduce the cost or restructure it. Order of preference:

1. **Eliminate unnecessary work.** Do not compute values that nobody reads, and run logic only when its inputs change.
2. **Move work to a slower task.** Many functions (alarm processing, totalizers, statistics) do not need a 10 ms rate.
3. **Slice large jobs across scans.** Process a fixed number of items per execution rather than all at once.
4. **Bound every loop.** An unbounded `WHILE` loop makes $WCET$ unprovable. Prefer `FOR` loops with fixed limits, or bounded iterations per scan.
5. **Choose cheaper operations.** Use integer math where the precision suffices, and avoid repeated string formatting.
6. **Use hardware offload.** High-speed counters, dedicated motion modules, and smart I/O modules can take work away from the main CPU.
7. **Lengthen the period** if the process allows it, which reduces utilization proportionally.
8. **Upgrade the CPU** as the last resort, after confirming that code structure is not the root cause.

#### Work Slicing Example

Process 200 records, but only 10 per task execution, so that each execution has a bounded cost.

```iecst
VAR_INPUT CONSTANT
    C_TOTAL_RECORDS     : INT := 200;
    C_RECORDS_PER_SCAN  : INT := 10;
END_VAR
VAR
    iNext : INT := 1;     // next record to process
    i     : INT;
END_VAR

FOR i := 1 TO C_RECORDS_PER_SCAN DO
    IF iNext <= C_TOTAL_RECORDS THEN
        ProcessRecord(iNext);
        iNext := iNext + 1;
    END_IF
END_FOR

IF iNext > C_TOTAL_RECORDS THEN
    iNext := 1;           // wrap and start a new pass
END_IF
```

**Cost analysis:** if one record costs $c_{\text{rec}} = 0.05$ ms, each execution adds at most:

$$C_{\text{slice}} = 10 \times 0.05 = 0.5 \text{ ms}$$

**Trade-off:** a full refresh of all 200 records now takes $\lceil 200 / 10 \rceil = 20$ task executions. At a 10 ms period, that is 200 ms of data latency. Slicing trades data freshness for bounded execution time.

### Budgeting Ledger Template

Maintain a living table for every task and update it at each design review.

| Task | Period (ms) | Priority | Budget $C$ (ms) | Measured max (ms) | $U$ | Computed $R$ (ms) | Deadline (ms) | Watchdog (ms) | Owner |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FastIO | 2 | 1 | 0.5 |  | 0.25 |  | 2 |  |  |
| Control | 10 | 2 | 1.5 |  | 0.15 |  | 10 |  |  |
| Logging | 20 | 3 | 4.0 |  | 0.20 |  | 20 |  |  |
| **Totals** |  |  |  |  | **0.60** |  |  |  |  |

Add a "System overhead" row for communications and firmware load so the total reflects the real CPU.

### Common Pitfalls

| Pitfall | Why it hurts | Remedy |
| --- | --- | --- |
| Budgeting only the **average** | The average hides the rare slow scan that causes the fault. | Budget for the worst case and track the maximum. |
| Ignoring **preemption** | A task's response time can be much larger than its own budget. | Do response-time analysis, not just utilization. |
| Measuring only in **normal operation** | Worst-case paths never executed. | Test with deliberately worst-case scenarios. |
| Planning for **100%** utilization | Any unexpected load causes an overrun. | Enforce a utilization ceiling and unallocated headroom. |
| **Unbounded loops** or recursion | $WCET$ cannot be bounded. | Use bounded, sliced iteration. |
| Setting the watchdog from the **average** scan time | Nuisance faults. | Set it relative to measured worst case and the deadline. |
| Putting **slow work in fast tasks** | Raises preemption cost for every lower-priority task. | Keep fast tasks minimal. |
| Not re-budgeting after **changes** | Budgets drift out of date. | Make the ledger part of change control. |
| Forgetting **communication load** | HMI and SCADA traffic consumes CPU time. | Include a system-overhead allowance and test with peak traffic. |

### Checkpoint: Verify Understanding

Answer these before moving on. Answers follow.

1. A task has $C = 3$ ms and $T = 10$ ms. What is its utilization?
2. A task's measured elapsed time is 9 ms, but its code was measured to need only 4 ms of CPU. What most likely accounts for the difference?
3. Two tasks: $\tau_1$ with $C = 1$ ms, $T = 4$ ms (higher priority); $\tau_2$ with $C = 2$ ms, $T = 10$ ms. Find $R_2$ (assume $B = 0$).
4. Why is the maximum value seen in testing not a guaranteed $WCET$?

**Answers**

1. $U = 3/10 = 0.30$ (30%).
2. Preemption by higher-priority tasks or interrupts (and possibly blocking). Elapsed time includes time spent suspended.
3. Start at $R = 2$. Then $2 + \lceil 2/4 \rceil (1) = 3$. Then $2 + \lceil 3/4 \rceil (1) = 3$. Converged, so $R_2 = 3$ ms.
4. Testing covers only the paths and conditions that actually occurred. A longer path may exist that was never triggered, so the observed maximum is only a lower bound on the true worst case.

### Summary

**Key Points**

- A **budget** is a deliberate allocation of time. It is set in design, verified by measurement, and enforced by monitoring.
- Separate **execution time** ($C$, $WCET$) from **response time** ($R$). Only $R \le D$ confirms that a deadline is met.
- Keep **utilization below a ceiling** and leave **unallocated headroom**.
- Use **response-time analysis** when multiple tasks and interrupts share the CPU, and treat utilization bounds as screening tests only.
- **Bound loops, slice heavy work, and move non-urgent logic** to slower tasks.
- Instrument the code, test **worst-case scenarios**, and monitor **overrun counters** in production.
- Set watchdogs relative to the **measured worst case and the deadline**, as a last-resort safety net.

**Conclusion**

Execution time budgeting converts "it seems fast enough" into a checkable engineering claim. By allocating time per component, adding margin, analyzing the interaction between tasks and interrupts, and verifying on the real hardware, a PLC program can keep meeting its deadlines as it grows and as rare conditions occur.

**Related Topics**

- Worst-case execution time analysis techniques
- Scan cycle composition and I/O update timing
- Task priorities and preemption models across vendors
- Watchdog configuration and fault handling
- Cyclic, event-driven, and continuous task types
- Jitter measurement and mitigation
- Interrupt latency and interrupt service routine design
- Fieldbus cycle times and I/O synchronization
- Communication load and CPU overhead management
- Online-edit effects on scan time
- Scheduling theory: rate-monotonic and deadline-monotonic analysis, blocking, and priority inversion
- Runtime monitoring, diagnostics, and trend logging of task timing
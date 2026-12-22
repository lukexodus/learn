## Continuous, Periodic, and Event Tasks


### Overview

A **task** is the scheduling unit that decides when a PLC runs a piece of its program and at what priority relative to other pieces. Modern controllers do not run all logic in one loop. They run several tasks under a preemptive, priority-based scheduler (a scheduler that suspends a lower-priority task when a higher-priority one becomes ready). Each task has a **trigger type**, which defines what causes it to start:

- **Continuous (free-running) task:** restarts as soon as its previous execution finishes. Its period is whatever the execution time happens to be.
- **Periodic (cyclic, time-triggered) task:** starts at fixed time intervals regardless of how long the previous run took, provided it finished.
- **Event task:** starts when a defined event occurs, such as an input edge, a consumed network tag, a motion-axis registration, or a hardware interrupt.

Choosing the right trigger type for each control function determines determinism, latency, jitter, and CPU headroom.

**Key Points**

- A continuous task has no fixed period. Its scan time varies with program path, communications load, and the time stolen by higher-priority tasks.
- A periodic task gives a fixed sample interval $T$, which is required for numerical integration, differentiation, filtering, and motion interpolation.
- An event task gives the lowest reaction latency to asynchronous occurrences, but each handler must be short because it preempts other work.
- Priority decides who runs when several tasks are ready. Trigger type decides when a task becomes ready.
- Periodic tasks must finish before their next trigger. Otherwise an **overlap** (missed or delayed activation) occurs.
- A **watchdog** (a supervision timer that faults the controller if a task runs too long) protects against runaway execution.
- Data shared between tasks of different priority can be corrupted unless access is designed for preemption.
- Terminology and limits differ by vendor. IEC 61131-3 defines the generic model, and each platform maps it differently.

---

### Task Model Fundamentals

#### Task Components

| Element | Meaning |
| --- | --- |
| Trigger | Condition that makes the task ready (free-running, timer expiry, event) |
| Priority | Relative importance used to pick among ready tasks |
| Period / interval | Time between activations (periodic tasks) |
| Execution time $C$ | Time the task needs on the CPU per activation |
| Watchdog | Maximum allowed execution time before a fault is raised |
| Assigned programs | Program organization units (POUs) scheduled by the task |
| Preemption | Ability of a higher-priority ready task to suspend a running lower-priority task |

#### Task State Model

```mermaid
stateDiagram-v2
    [*] --> Waiting
    Waiting --> Ready : Trigger (timer expiry, event, or previous run complete)
    Ready --> Running : Scheduler selects highest-priority ready task
    Running --> Ready : Preempted by higher-priority task
    Running --> Waiting : Execution complete
    Running --> Running : Re-triggered while executing (overlap, handling is platform specific)
    Running --> Faulted : Watchdog expired
    Faulted --> Waiting : Fault cleared and restart
```

#### Scheduling Behavior

For a single CPU core with fixed-priority preemptive scheduling:

1. When a task becomes ready, it joins the ready set.
2. The scheduler runs the highest-priority ready task.
3. If a higher-priority task becomes ready, the running task is suspended at the next preemption point (the granularity is platform specific, for example instruction or rung boundaries) and resumes later where it left off.
4. Tasks of equal priority are typically served in order of activation or by time slicing, depending on the platform.

The continuous task is normally the lowest-priority consumer. It uses whatever CPU time the periodic and event tasks leave over.

---

### Task Timeline Illustration

The timeline below shows a periodic task with a 20 ms period, a high-priority event task, and a continuous task over 60 ms. The event arrives at 21 ms while the periodic task is running, preempts it for 1.5 ms, and the periodic task then resumes. The continuous task only runs in the gaps.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img">
<title>Task Scheduling Timeline (svg_diagram)</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Task Scheduling Timeline (svg_diagram)</text>
<text x="10" y="70" font-family="sans-serif" font-size="12" fill="currentColor">Event (P0)</text>
<text x="10" y="120" font-family="sans-serif" font-size="12" fill="currentColor">Periodic (P5)</text>
<text x="10" y="170" font-family="sans-serif" font-size="12" fill="currentColor">Continuous</text>
<line x1="100" y1="40" x2="100" y2="195" stroke="#888" stroke-dasharray="4,4" />
<line x1="300" y1="40" x2="300" y2="195" stroke="#888" stroke-dasharray="4,4" />
<line x1="500" y1="40" x2="500" y2="195" stroke="#888" stroke-dasharray="4,4" />
<text x="100" y="36" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">release</text>
<text x="300" y="36" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">release</text>
<text x="500" y="36" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">release</text>
<rect x="310" y="50" width="15" height="30" fill="#ff9e9e" stroke="#555" />
<rect x="100" y="100" width="40" height="30" fill="#9ecbff" stroke="#555" />
<rect x="300" y="100" width="10" height="30" fill="#9ecbff" stroke="#555" />
<rect x="325" y="100" width="30" height="30" fill="#9ecbff" stroke="#555" />
<rect x="500" y="100" width="40" height="30" fill="#9ecbff" stroke="#555" />
<rect x="140" y="150" width="160" height="30" fill="#b7e08a" stroke="#555" />
<rect x="355" y="150" width="145" height="30" fill="#b7e08a" stroke="#555" />
<rect x="540" y="150" width="160" height="30" fill="#b7e08a" stroke="#555" />
<line x1="310" y1="46" x2="310" y2="196" stroke="#d9534f" stroke-width="2" />
<text x="314" y="208" font-family="sans-serif" font-size="10" fill="#d9534f">event at 21 ms</text>
<line x1="100" y1="215" x2="720" y2="215" stroke="currentColor" />
<line x1="100" y1="215" x2="100" y2="220" stroke="currentColor" />
<line x1="200" y1="215" x2="200" y2="220" stroke="currentColor" />
<line x1="300" y1="215" x2="300" y2="220" stroke="currentColor" />
<line x1="400" y1="215" x2="400" y2="220" stroke="currentColor" />
<line x1="500" y1="215" x2="500" y2="220" stroke="currentColor" />
<line x1="600" y1="215" x2="600" y2="220" stroke="currentColor" />
<line x1="700" y1="215" x2="700" y2="220" stroke="currentColor" />
<text x="100" y="233" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">0</text>
<text x="200" y="233" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">10</text>
<text x="300" y="233" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">20</text>
<text x="400" y="233" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">30</text>
<text x="500" y="233" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">40</text>
<text x="600" y="233" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">50</text>
<text x="700" y="233" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">60</text>
<text x="410" y="250" font-family="sans-serif" font-size="11" text-anchor="middle" fill="currentColor">Time (ms)</text>
<text x="560" y="266" font-family="sans-serif" font-size="10" fill="currentColor">Periodic run at 20 ms is split by the event handler (1.5 ms)</text>
</svg>

The periodic task's response time at 20 ms is stretched from 4 ms to 5.5 ms because of the preemption. This delay is called **interference**. The continuous task's effective cycle includes every interval in which it was pushed aside.

---

### Continuous Tasks

#### Definition and Behavior

A continuous task repeats immediately after completing. It has no configured period and no fixed start time. The elapsed time between two consecutive starts is the **scan time**, which equals its own execution time plus the time consumed by anything that preempts it:

$$T_{scan,cont} \approx \frac{C_{cont}}{1 - U_{hp} - U_{sys}}$$

where $C_{cont}$ is the continuous task's own execution time, $U_{hp}$ is the CPU utilization of all higher-priority tasks, and $U_{sys}$ is the fraction reserved for system services (communications, diagnostics, housekeeping). This is an average-case approximation that assumes the CPU is shared as a leftover. Actual scan time varies with conditions, so measure it on target hardware.

On platforms such as Logix, a configurable **system overhead time slice** guarantees a minimum percentage of CPU time for communications and background services whenever the continuous task is running. Raising this percentage improves communication throughput but lengthens the continuous scan.

#### Characteristics

| Property | Continuous Task |
| --- | --- |
| Trigger | Completion of previous execution |
| Period | Variable (equals scan time) |
| Priority | Lowest (implicit on most platforms) |
| Jitter | High and uncontrolled |
| Typical use | Sequencing, interlocks, HMI handling, alarms, diagnostics, non-critical calculations |
| Preempted by | All periodic and event tasks |
| Cycle-time stability | Depends on program branches and background load |

#### Consequences of a Variable Scan Time

- **Timers:** A timer accumulates against the real-time clock but can only be evaluated once per scan, so a `TON` with a 10 ms preset in a 25 ms scan expires with up to one scan of added error.
- **Edge detection:** A signal pulse shorter than the scan time can be missed entirely, because the input is sampled only once per scan (or per I/O update).
- **Numerical methods:** Integrators and differentiators that assume a constant sample interval produce errors when the actual interval changes. For example, a PI controller assuming $T_s = 10$ ms but scanning every 14 ms integrates 40 percent too little (or too much, depending on how the integral term is coded).
- **Response variation:** The delay from a field change to a corresponding output change varies between roughly one and two scans, plus I/O update delays.

#### Appropriate Use

Use the continuous task for logic whose correctness does not depend on a fixed sample time: machine sequencing, mode handling, permissive logic, alarm management, communications handshakes, data formatting, and diagnostics. Move anything with a time base dependency to a periodic task.

---

### Periodic Tasks

#### Definition and Behavior

A periodic task is released by a timer every period $T$. If it completes before the next release, the controller idles it (or runs lower-priority work) until the next release. The execution time must satisfy $C \le T$ in the worst case, including interference from higher-priority tasks.

The key derived quantities:

$$U_i = \frac{C_i}{T_i} \qquad U_{total} = \sum_i \frac{C_i}{T_i}$$

**Release jitter** is the deviation of the actual start time from the ideal release time. For the $k$-th activation:

$$J_{start,k} = t_{start,k} - (t_0 + kT)$$

**Period jitter** is the deviation of the measured interval between successive starts from the configured period:

$$J_{period,k} = (t_{start,k+1} - t_{start,k}) - T$$

Jitter arises from higher-priority tasks and interrupts delaying the start, non-preemptible sections, timer resolution of the runtime, and bus or I/O synchronization.

#### Overlap

An overlap occurs when a periodic task is triggered again while its previous activation has not finished. What happens next is platform specific: the new activation may be discarded, queued, or flagged with a fault or counter. Overlaps indicate a task that is overloaded or starved by higher-priority work.

#### Choosing the Period

A common design relationship ties the period to the process dynamics:

$$f_s = \frac{1}{T} \ge k \cdot f_{bw}$$

where $f_{bw}$ is the closed-loop bandwidth and $k$ is typically chosen between 10 and 20 [Inference: a common rule of thumb for control loops; the right factor depends on the loop, the filtering, and the stability margin required].

| Function | Typical Period Range | Notes |
| --- | --- | --- |
| Servo/motion interpolation | 0.25 to 4 ms | Platform and drive dependent |
| Fast discrete control, high-speed registration support | 1 to 10 ms | Short deterministic loops |
| Process loops (flow, pressure) | 10 to 100 ms | Dependent on dynamics |
| Temperature, level | 100 ms to several seconds | Slow dynamics |
| Data logging, KPI aggregation | 100 ms to minutes | Not time-critical |

The ranges are illustrative; engineering judgment and measurement determine the actual choice.

#### Periodic PI Controller

A fixed-period task allows $T_s$ to be treated as a constant that matches the task interval:

```pascal
FUNCTION_BLOCK FB_PI_Periodic
VAR_INPUT
    rSP, rPV   : REAL;
    rKp        : REAL;
    rKi        : REAL;     // 1/s
    rTs        : REAL;     // seconds, MUST equal the periodic task interval
    rOutMin    : REAL := 0.0;
    rOutMax    : REAL := 100.0;
    xAuto      : BOOL;
    rManualOut : REAL;
END_VAR
VAR_OUTPUT
    rOut : REAL;
END_VAR
VAR
    rIntegral : REAL;
    rErr, rUnsat : REAL;
END_VAR

rErr := rSP - rPV;

IF xAuto THEN
    rUnsat := rKp * rErr + rIntegral;
    // Anti-windup (conditional integration): integrate only if not saturated
    // or if the error drives the output back toward range
    IF ((rUnsat < rOutMax) OR (rErr < 0.0)) AND ((rUnsat > rOutMin) OR (rErr > 0.0)) THEN
        rIntegral := rIntegral + rKi * rErr * rTs;
    END_IF
    rOut := LIMIT(rOutMin, rKp * rErr + rIntegral, rOutMax);
ELSE
    rOut := rManualOut;
    rIntegral := rManualOut - rKp * rErr;   // bumpless transfer
END_IF
```

If this block runs in a continuous task, `rTs` must be measured every scan and clamped to a sane range. In a periodic task it is a constant. Verify that the configured task interval and `rTs` agree, because a mismatch silently scales the integral action.

#### Timing Verification (Jitter Measurement)

```pascal
FUNCTION_BLOCK FB_TaskJitter
VAR_INPUT
    tNow      : TIME;     // free-running time base (platform specific)
    tNominal  : TIME;     // configured task interval
    xReset    : BOOL;
END_VAR
VAR_OUTPUT
    tLastInterval : TIME;
    tMaxInterval  : TIME;
    tMinInterval  : TIME;
    udiOverruns   : UDINT;   // intervals longer than 1.5 x nominal
END_VAR
VAR
    tPrev      : TIME;
    xHavePrev  : BOOL;
END_VAR

IF xReset THEN
    tMaxInterval := T#0MS; tMinInterval := T#0MS; udiOverruns := 0; xHavePrev := FALSE;
    RETURN;
END_IF

IF xHavePrev THEN
    tLastInterval := tNow - tPrev;
    IF tMaxInterval = T#0MS THEN
        tMinInterval := tLastInterval; tMaxInterval := tLastInterval;
    ELSE
        IF tLastInterval > tMaxInterval THEN tMaxInterval := tLastInterval; END_IF
        IF tLastInterval < tMinInterval THEN tMinInterval := tLastInterval; END_IF
    END_IF
    IF tLastInterval > (tNominal + tNominal / 2) THEN
        udiOverruns := udiOverruns + 1;
    END_IF
END_IF
tPrev := tNow;
xHavePrev := TRUE;
```

Time measurement resolution is limited by the platform's time base. Check the clock source's resolution and wrap-around behavior in the vendor documentation.

---

### Event Tasks

#### Definition and Behavior

An event task starts when a defined trigger occurs instead of a timer or loop completion. The runtime queues the task and the scheduler dispatches it by priority. Event tasks are meant for short handlers that must react to asynchronous occurrences with low latency.

Typical triggers:

- A digital input edge from an interrupt-capable module
- A consumed network tag or fieldbus data arrival
- A motion registration or axis-watch position event
- A fieldbus cycle boundary or distributed-clock sync event
- A software event, such as a rising edge of a Boolean variable or an explicit instruction that triggers the task
- Time-of-day or time-delay events (where the platform supports them)

#### Event Latency

The latency from the physical event to the first instruction of the handler is the sum of several components:

$$t_{lat} = t_{hw} + t_{dispatch} + t_{block}$$



$$t_{lat,max} = t_{hw,max} + t_{dispatch,max} + B + \sum_{j \in hp}C_j$$

where $t_{hw}$ is input module filter and backplane or bus delay, $t_{dispatch}$ is controller interrupt and scheduler overhead, $B$ is the longest non-preemptible section currently executing (interrupt disables, atomic operations, or system services), and the last term accounts for higher-priority tasks that must finish first. Software-detected events (variable polling) add up to one scheduler or scan period to the latency, whereas hardware-interrupt-driven events avoid that polling delay.

#### Event Handler Design Rules

1. Keep the handler short. It preempts lower-priority work, so its execution time $C$ is charged as interference to every lower-priority task.
2. Capture time-critical data first (timestamps, encoder positions, counters), then set a flag or queue an entry. Do the heavy processing in a periodic or continuous task.
3. Avoid loops with unbounded iteration counts, large array copies, string operations, and communication calls.
4. Handle **event bursts**: define what happens when the event occurs again before the previous handler completes (queue, lose, or fault, depending on platform).
5. Never assume the event task runs exactly once per physical event unless the platform guarantees queuing semantics. Count events at the source when completeness matters.

#### Event Capture with Deferred Processing

This pattern captures a position at the moment of a photo-eye edge in a high-priority event task and defers the work to a slower periodic task via a single-producer, single-consumer ring buffer:

```pascal
// Global declarations
VAR_GLOBAL CONSTANT
    RB_SIZE : UINT := 16;
END_VAR
VAR_GLOBAL
    aRegPos      : ARRAY[0..15] OF DINT;   // captured positions
    uiWriteIdx   : UINT;                    // modified only by the event task
    uiReadIdx    : UINT;                    // modified only by the periodic task
    udiLostCount : UDINT;                   // overflow counter
    diEncoderPos : DINT;                    // updated by the I/O or motion layer
END_VAR
```

```pascal
// Event task handler (high priority, short)
PROGRAM PRG_RegCapture
VAR
    uiNext : UINT;
END_VAR

uiNext := (uiWriteIdx + 1) MOD RB_SIZE;
IF uiNext <> uiReadIdx THEN
    aRegPos[uiWriteIdx] := diEncoderPos;    // capture immediately
    uiWriteIdx := uiNext;                   // publish after data is written
ELSE
    udiLostCount := udiLostCount + 1;       // buffer full: record loss
END_IF
```

```pascal
// Periodic task consumer (e.g. 10 ms)
PROGRAM PRG_RegProcess
VAR
    diPos : DINT;
    uiCount : UINT;
END_VAR

uiCount := 0;
WHILE (uiReadIdx <> uiWriteIdx) AND (uiCount < 4) DO    // bounded work per scan
    diPos := aRegPos[uiReadIdx];
    // ... compute reject window, tracking offset, etc. ...
    uiReadIdx := (uiReadIdx + 1) MOD RB_SIZE;
    uiCount := uiCount + 1;
END_WHILE
```

This works because each index is written by exactly one task. The pattern assumes single-word index updates are atomic on the target platform and that the memory model orders the data write before the index write; verify both on the specific CPU, particularly on multi-core runtimes.

---

### Selecting a Task Type

```mermaid
flowchart TD
    A["New control function"] --> B{"Needs a fixed time base?<br/>(PID, filtering, interpolation)"}
    B -- Yes --> P["Periodic task<br/>Period from process dynamics"]
    B -- No --> C{"Must react to an asynchronous event<br/>faster than a periodic task allows?"}
    C -- Yes --> E["Event task<br/>Short handler, defer heavy work"]
    C -- No --> D{"Time-insensitive?<br/>(sequencing, alarms, diagnostics)"}
    D -- Yes --> K["Continuous task"]
    D -- No --> R["Re-examine requirements<br/>and measure actual timing needs"]
```

| Criterion | Continuous | Periodic | Event |
| --- | --- | --- | --- |
| Start condition | Previous run complete | Timer expiry | Event occurrence |
| Timing determinism | Low | High | High latency bound, variable occurrence |
| Jitter | High | Low to moderate | Low (hardware triggered) |
| CPU load pattern | Uses all leftover time | Constant, predictable | Bursty |
| Supports numerical integration/filtering | Poorly | Yes | Only if events are periodic |
| Number per controller | Typically one | Several | Several |
| Typical priority | Lowest | Medium | Highest |
| Typical content | Sequencing, diagnostics | Loops, interpolation, I/O-synchronous logic | Capture, registration, emergency handling |

---

### Schedulability and Timing Analysis

#### CPU Utilization

For $n$ periodic tasks with execution time $C_i$ and period $T_i$ (deadline equal to period), the total utilization is $U=\sum C_i/T_i$. Under **rate-monotonic assignment** (shorter period gets higher priority), a sufficient (but not necessary) schedulability test is the Liu and Layland bound:

$$U \le n\left(2^{1/n} - 1\right)$$

As $n$ grows, the bound approaches $\ln 2 \approx 0.693$. A task set that exceeds the bound may still be schedulable; use response-time analysis to check.

#### Response-Time Analysis

For fixed-priority preemptive scheduling, the worst-case response time of task $i$ is the smallest fixed point of:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $hp(i)$ is the set of higher-priority tasks and $B_i$ is the maximum blocking from non-preemptible sections or shared resources. Start with $R_i^{(0)} = C_i + B_i$, iterate, and stop when the value no longer changes. The task is schedulable if $R_i \le D_i$ (its deadline, usually $T_i$).

**Example**

Three periodic tasks and one continuous task on a single CPU core, rate-monotonic priorities, blocking ignored:

| Task | Type | Period $T$ (ms) | Execution $C$ (ms) | Utilization |
| --- | --- | --- | --- | --- |
| Motion | Periodic, P1 | 2 | 0.3 | 0.150 |
| Process | Periodic, P2 | 10 | 1.5 | 0.150 |
| Packaging | Periodic, P3 | 50 | 6.0 | 0.120 |
| Main | Continuous | n/a | 8.0 | n/a |

Total periodic utilization: $U = 0.150 + 0.150 + 0.120 = 0.420$. The three-task Liu and Layland bound is $3(2^{1/3}-1) = 0.780$, so the set passes the sufficient test.

Response times:

- Motion: $R = 0.3$ ms.
- Process: $R^{(0)} = 1.5$; $R^{(1)} = 1.5 + \lceil 1.5/2 \rceil \cdot 0.3 = 1.8$; $R^{(2)} = 1.5 + \lceil 1.8/2 \rceil \cdot 0.3 = 1.8$. So $R = 1.8$ ms.
- Packaging: $R^{(0)} = 6.0$; $R^{(1)} = 6.0 + \lceil 6/2 \rceil \cdot 0.3 + \lceil 6/10 \rceil \cdot 1.5 = 8.4$; $R^{(2)} = 6.0 + \lceil 8.4/2 \rceil \cdot 0.3 + \lceil 8.4/10 \rceil \cdot 1.5 = 9.0$; $R^{(3)} = 6.0 + \lceil 9/2 \rceil \cdot 0.3 + \lceil 9/10 \rceil \cdot 1.5 = 9.0$. So $R = 9.0$ ms.

All three tasks finish well inside their periods. The continuous task receives the leftover $1 - 0.42 = 0.58$ of the CPU (ignoring system overhead), so its average scan time is approximately:

$$T_{scan,cont} \approx \frac{8.0}{0.58} \approx 13.8\ \text{ms}$$

If a 10 percent system-overhead share were reserved, the leftover would be about $0.48$ and the scan would be roughly $16.7$ ms. The continuous scan is a loose estimate, so confirm it with measurements.

**Output**

Illustrative task-monitor readings after a long run on a controller configured as above (values rounded):

| Task | Configured | Last (ms) | Max (ms) | Avg interval (ms) | Interval max (ms) | Overlaps |
| --- | --- | --- | --- | --- | --- | --- |
| Motion | 2 ms | 0.28 | 0.41 | 2.00 | 2.05 | 0 |
| Process | 10 ms | 1.45 | 2.20 | 10.00 | 10.08 | 0 |
| Packaging | 50 ms | 5.80 | 8.90 | 50.00 | 50.30 | 0 |
| Main (continuous) | n/a | 13.7 | 19.4 | 14.1 | 19.6 | n/a |

The measured maximum for Packaging (8.9 ms) agrees with the predicted worst-case response of 9.0 ms, which is a useful consistency check between analysis and measurement.

#### Practical Utilization Margins

[Inference] Many practitioners keep average periodic-task utilization well below the theoretical bound (often under 60 to 70 percent) to leave room for communications, diagnostics, program growth, and worst-case execution paths. The right margin depends on the platform, the determinism required, and how well worst-case execution time is known.

---

### Vendor Mapping

The terminology and capabilities below are representative. Limits, defaults, and behavior vary by controller family and firmware version, so verify them against the vendor manual.

| Concept | IEC 61131-3 | Rockwell Logix | CODESYS-based runtimes | Siemens (TIA Portal) |
| --- | --- | --- | --- | --- |
| Continuous | Programs not tied to a task run free-running at lowest priority | Continuous task (only one per controller) | Freewheeling task | Main cycle OB (OB1) |
| Periodic | Task with `INTERVAL` | Periodic task (timer triggered) | Cyclic task | Cyclic interrupt OBs |
| Event | Task with `SINGLE` (rising edge of a Boolean) | Event task (consumed tag, motion event, `EVENT` instruction, module input change, and others) | Event task, External event task | Hardware interrupt, time-delay interrupt, time-of-day interrupt, diagnostic and other event OBs |
| Priority scale | Lower number is higher priority; range is implementation defined | 1 to 15, lower number is higher priority; continuous task lies below all | 0 to 31, 0 is highest | Configurable per OB; defaults vary by CPU family |
| Supervision | Not specified in detail | Task watchdog (default 500 ms, configurable), overlap indication | Watchdog time and sensitivity | Maximum cycle time (default 150 ms), time-error OB for missed cyclic starts |
| Observation | Vendor specific | Task properties, Monitor tab (scan times, interval times, overlap count) | Task configuration, Monitor tab (cycle count, cycle time and jitter min/max) | Online and diagnostics, cycle time statistics, diagnostic buffer |

#### IEC 61131-3 Configuration Example

```pascal
CONFIGURATION PlcConfig
    VAR_GLOBAL
        xPhotoEye AT %IX0.0 : BOOL;
    END_VAR

    RESOURCE Res1 ON PLC
        TASK tReg     (SINGLE   := xPhotoEye, PRIORITY := 0);   // event
        TASK tMotion  (INTERVAL := T#2ms,      PRIORITY := 1);   // periodic
        TASK tProcess (INTERVAL := T#10ms,     PRIORITY := 2);   // periodic
        TASK tPack    (INTERVAL := T#50ms,     PRIORITY := 3);   // periodic

        PROGRAM pReg     WITH tReg     : PRG_RegCapture;
        PROGRAM pMotion  WITH tMotion  : PRG_Motion;
        PROGRAM pProcess WITH tProcess : PRG_Process;
        PROGRAM pPack    WITH tPack    : PRG_Packaging;
        PROGRAM pMain    : PRG_MainSequence;   // no WITH clause: free-running, lowest priority
    END_RESOURCE
END_CONFIGURATION
```

The standard defines `INTERVAL` (periodic), `SINGLE` (rising-edge event), and `PRIORITY` (0 is highest). How each runtime detects the `SINGLE` condition (polling versus interrupt) and how it handles programs without a task association depends on the implementation, so confirm both for the target runtime.

#### Rockwell Logix Notes

- A controller supports one continuous task and multiple periodic and event tasks (the maximum number depends on controller family and firmware).
- Periodic task period default is 10 ms. Priorities run 1 (highest) to 15 (lowest).
- Event tasks can be triggered by consumed tags, axis registration or watch events, motion group execution, module input data changes, and an explicit `EVENT` instruction, among others.
- Each task contains one or more programs, and each program contains routines. Programs within a task execute in their configured order.
- Controller I/O is updated asynchronously to task execution at each module's requested packet interval (RPI), so a task sees an input snapshot that may change between scans unless the logic copies it to a local value or uses the immediate-output and synchronized-data instructions appropriate to the controller.

#### Siemens Notes

- The main cycle OB runs the cyclic program. Its duration can be bounded from below by a configurable minimum cycle time, which makes the main cycle quasi-periodic at the cost of idle time.
- Cyclic interrupt OBs provide periodic execution with a configurable interval and phase offset, which lets several periodic OBs avoid releasing at the same instant.
- Process image partitions can be assigned to specific OBs so that a fast cyclic OB updates only the I/O it needs at a synchronized point.
- A time-error OB can run when a cyclic interrupt cannot start on schedule or when the maximum cycle time is exceeded; the exact conditions depend on the CPU family.

#### CODESYS Notes

- Task types include Cyclic, Freewheeling, Event, External event, and Status, depending on runtime version.
- Event tasks trigger on a rising edge of a configured Boolean variable. External event tasks bind to a runtime or hardware-specific event source.
- Watchdog settings consist of a time and a sensitivity (the number of consecutive exceedances tolerated before a fault).
- The task monitor reports cycle counts, execution times, and jitter statistics per task.

---

### Data Exchange Between Tasks

Because a higher-priority task can preempt a lower-priority one at almost any point, data shared between tasks can be read in a half-updated state (a **torn read**). For example, a lower-priority task copying a structure of three values may be interrupted after copying the first, then read the second and third after a higher-priority task has changed them.

Strategies:

1. **Single-word atomic access.** Reads and writes of a single machine word (for instance, one `DINT` on a 32-bit CPU) are typically atomic, but alignment and word-size behavior is platform specific.
2. **Snapshot at a fixed point.** The consuming task copies all needed inputs once at the start of its execution into local variables and works only with the copies.
3. **Disable preemption briefly.** Platform instructions (for example, a user-interrupt-disable and enable pair on Logix) can protect a short critical section. Keep it as short as possible because it adds to blocking time $B$ for every other task.
4. **Double buffering.** The producer writes into the inactive buffer and then flips a selector; the consumer reads the active buffer.
5. **Sequence counter (seqlock) pattern.** The writer increments a counter before and after updating data; the reader retries if the counter was odd or changed during the copy.

```pascal
// Writer: higher-priority periodic task
udiSeq := udiSeq + 1;           // odd: update in progress
stShared.rTemp  := rTempNew;
stShared.rPress := rPressNew;
stShared.diPos  := diPosNew;
udiSeq := udiSeq + 1;           // even: data stable

// Reader: lower-priority task (bounded retries)
FOR i := 1 TO 3 DO
    udiS1 := udiSeq;
    stCopy := stShared;
    udiS2 := udiSeq;
    IF (udiS1 = udiS2) AND ((udiS1 MOD 2) = 0) THEN
        xValid := TRUE;
        EXIT;
    END_IF
    xValid := FALSE;
END_FOR
```

The seqlock is correct only when the writer has higher priority than the reader (or the writer cannot be preempted by the reader). If a higher-priority reader could preempt a writer mid-update, it would see an odd counter forever. Multi-core runtimes also require attention to memory ordering. Validate the pattern on the target platform.

---

### I/O Update and Task Interaction

| Aspect | Consideration |
| --- | --- |
| Input snapshot timing | A task reads inputs as of its own input update (platform dependent); the snapshot age affects effective latency |
| Output update timing | Outputs written during a task become physical at the next output update, which may occur at task end, at a bus cycle, or asynchronously |
| Bus cycle vs task period | A task faster than the I/O bus cycle sees repeated stale data; align task period and bus cycle (for example, the task period is an integer multiple of the bus cycle) |
| Synchronization | Where the platform supports it, bind the periodic task to the fieldbus cycle so that input read, computation, and output write happen in a fixed relationship |
| Multiple tasks writing one output | Last writer wins; avoid by assigning each physical output to exactly one task |

Effective control latency (sensor to actuator) in a periodic task can be bounded as:

$$t_{loop,max} \approx t_{in} + T + R + t_{out}$$

where $t_{in}$ and $t_{out}$ are the input and output module and bus delays, $T$ accounts for the worst-case wait until the next task release, and $R$ is the task response time. This is a design-level approximation; refine it using vendor-documented I/O update timing.

---

### Watchdogs, Overruns, and Faults

| Mechanism | Purpose | Typical response |
| --- | --- | --- |
| Task watchdog | Detect a task running too long (infinite loop, excessive load) | Major fault, controller stops or enters a defined fault state |
| Overlap detection | Detect periodic task re-triggered before completion | Counter, minor fault, or skipped activation |
| Maximum cycle time | Detect main-cycle overrun | Time-error handling or CPU stop |
| Communication timeout | Detect a stalled producer or consumer | Fail-safe values or alarm |

Guidelines:

- Set watchdog values from **measured worst-case** execution times with margin, not guesses. [Inference] A margin of two to three times the observed maximum is a common starting point, but the right value balances nuisance trips against detection speed.
- A watchdog is a supervision tool, not a timing mechanism.
- Define the safe state of outputs when a task faults.
- Log overlap counts and maximum execution times continuously so degradation is visible before it causes a fault.

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Control loop in the continuous task | Variable sample time, wrong integral and derivative action | Move the loop to a periodic task |
| Periodic task period shorter than worst-case execution | Overlaps, watchdog faults | Increase the period or reduce load; run response-time analysis |
| Long-running event handler | Starves lower-priority tasks, increases their jitter | Capture and defer; keep the handler minimal |
| Many tasks released at the same instant | Burst interference at the common release time | Offset phases where supported |
| Same output written from multiple tasks | Unpredictable output state | One owner task per output |
| Sharing structures without protection | Torn reads and inconsistent decisions | Snapshots, atomic exchange, or controlled critical sections |
| Assuming event tasks never lose events | Missed counts under bursts | Count at the source, use queues, and monitor loss counters |
| Using timer presets as timing proof | Presets are configured values, not measurements | Measure actual intervals and execution times |
| Task period not matched to the I/O or bus cycle | Duplicate or stale samples, added latency | Align the task period to the bus cycle |
| Heavy communications or string handling in a high-priority task | Large execution-time variance | Move to the continuous or a low-priority periodic task |
| Ignoring system overhead | Underestimated scan times | Include system service time in utilization analysis |
| Platform assumptions copied across vendors | Surprising behavior at migration | Re-verify trigger, priority, and overlap semantics on each platform |

---

### Task Design Procedure

1. List every control function and record its timing requirement: needs a fixed sample time, needs bounded reaction latency, or only needs eventual execution.
2. Assign each function to a task type using the selection flowchart.
3. Choose periods from process dynamics and from the I/O or bus cycle. Prefer a small number of distinct periods (often harmonic multiples of each other) to limit the number of tasks and to simplify analysis.
4. Assign priorities. For periodic tasks, shorter period gets higher priority (rate-monotonic) unless a documented reason exists. Event tasks that capture critical data get the highest priority, with handlers kept minimal.
5. Estimate or measure execution time $C_i$ for each task, including worst-case paths.
6. Check utilization and compute response times including blocking.
7. Define data exchange mechanisms and ownership of outputs.
8. Configure watchdog and overlap handling and define fault behavior.
9. Commission with instrumentation: record execution time, interval, jitter, overlap count, and continuous scan time under worst-case load (all communications active, all alarms present, maximum product variants).
10. Re-test after any program change that affects execution time, and keep timing results as part of the documentation.

**Conclusion**

Continuous, periodic, and event tasks are the three trigger types that structure PLC real-time behavior. Continuous tasks soak up leftover CPU time and suit non-time-critical sequencing and diagnostics. Periodic tasks provide a fixed sample interval for control loops, motion, and synchronized I/O. Event tasks give the shortest reaction to asynchronous occurrences but must remain brief. Dependable real-time behavior comes from matching function to trigger type, setting priorities deliberately, verifying schedulability analytically, protecting shared data from preemption, and measuring task timing on the real controller.

**Related Topics**

- Interrupt handling, interrupt latency, and hardware interrupt modules
- PLC scan cycle, input and output image tables, and immediate I/O
- Task priority assignment strategies: rate-monotonic and deadline-monotonic
- Worst-case execution time estimation and measurement
- Fieldbus-synchronous execution, distributed clocks, and isochronous tasks
- Multi-core PLC runtimes, core affinity, and memory ordering
- Real-time operating systems underlying soft-PLC runtimes
- Watchdog design, fault handling, and safe-state behavior
- Motion control task configuration and interpolation cycles
- Time stamping, high-speed capture, and registration logic
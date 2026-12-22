## Scan Time Measurement and Optimization


### Overview

**Scan time** (also called cycle time) is the time a PLC CPU needs to complete one pass of its **scan cycle**: refreshing the input image table, executing the user program, updating the output image table, and performing communications and housekeeping. Scan time is one of the most important performance parameters of a PLC application. It sets the worst-case response time of the control logic, the timing resolution of timers and counters, the ability to catch short input pulses, and the stability of closed-loop control.

This reference covers how scan time is composed, how to measure it on common platforms, how to determine whether it is acceptable, and how to reduce or stabilize it. Exact register names, instruction behavior, and timing values vary by manufacturer, CPU family, and firmware, so always confirm against the vendor documentation.

**Key Points**

- Scan time is the sum of input update, program execution, output update, and service (communications and diagnostics) time.
- Two distinct values matter: the **average** (or last) scan time and the **maximum** scan time. The maximum determines worst-case behavior.
- Scan time should be measured on the real hardware under realistic load, because simulators do not reproduce CPU speed, I/O update time, or communication overhead.
- Optimization targets program logic, I/O configuration, communications load, and task architecture, in that order of typical impact [Inference: the ordering depends on the application].
- A fixed-interval (periodic) task is often preferable to a free-running cycle when deterministic timing is needed.
- A **watchdog** timer faults the CPU if the scan exceeds a configured limit, so measured maximum scan time must stay well below the watchdog setting.

### Scan Time Composition

The scan cycle is a repeating sequence of phases. The total scan time is approximately:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{svc}$$

where:

- $T_{in}$ is the input image table update time (reading input modules, including remote I/O data).
- $T_{prog}$ is the user program execution time.
- $T_{out}$ is the output image table update time (writing to output modules).
- $T_{svc}$ is the service time for communications, HMI/SCADA requests, diagnostics, and housekeeping.

The program execution time is the sum of the execution times of all instructions actually executed in the scan:

$$T_{prog} = \sum_{k=1}^{N} n_k \, t_k$$

where $n_k$ is the number of times instruction type $k$ executes in the scan and $t_k$ is its execution time. Instruction times are typically published by the vendor, ranging from tens of nanoseconds for simple bit instructions on modern CPUs to tens of microseconds for floating-point math, data moves of large blocks, or string handling [Inference: the exact values depend heavily on the CPU model].

```mermaid
flowchart LR
    A["Input update (T_in)"] --> B["Program execution (T_prog)"]
    B --> C["Output update (T_out)"]
    C --> D["Communications and housekeeping (T_svc)"]
    D --> A
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" font-family="Arial, Helvetica, sans-serif">
<title>Scan Time Composition (svg_diagram)</title>
<rect x="0" y="0" width="760" height="250" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Scan Time Composition (svg_diagram)</text>
<rect x="30" y="70" width="100" height="60" fill="#e8f0fe" stroke="#333333" stroke-width="1.5" />
<text x="80" y="97" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">T_in</text>
<text x="80" y="115" text-anchor="middle" font-size="10" fill="#333333">Input update</text>
<rect x="130" y="70" width="360" height="60" fill="#e6f4ea" stroke="#333333" stroke-width="1.5" />
<text x="310" y="97" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">T_prog</text>
<text x="310" y="115" text-anchor="middle" font-size="10" fill="#333333">User program execution</text>
<rect x="490" y="70" width="100" height="60" fill="#fde8e8" stroke="#333333" stroke-width="1.5" />
<text x="540" y="97" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">T_out</text>
<text x="540" y="115" text-anchor="middle" font-size="10" fill="#333333">Output update</text>
<rect x="590" y="70" width="140" height="60" fill="#fff4cc" stroke="#333333" stroke-width="1.5" />
<text x="660" y="97" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">T_svc</text>
<text x="660" y="115" text-anchor="middle" font-size="10" fill="#333333">Comms, diagnostics</text>
<line x1="30" y1="160" x2="730" y2="160" stroke="#333333" stroke-width="1.8" />
<line x1="30" y1="152" x2="30" y2="168" stroke="#333333" stroke-width="1.8" />
<line x1="730" y1="152" x2="730" y2="168" stroke="#333333" stroke-width="1.8" />
<text x="380" y="184" text-anchor="middle" font-size="12" fill="#111111">One scan: T_scan = T_in + T_prog + T_out + T_svc</text>
<text x="380" y="222" text-anchor="middle" font-size="10" fill="#444444">Segment widths are illustrative, not to scale for any specific CPU.</text>
</svg>

### Why Scan Time Matters

#### Input-to-Output Response Time

With an input update at the start of the scan and an output update at the end, the worst-case response from a field input change to the corresponding output change is approximately:

$$T_{resp,max} \approx T_{filter} + 2\,T_{scan} + T_{out,delay}$$

where $T_{filter}$ is the input module filter delay and $T_{out,delay}$ is the output module switching delay. Distributed I/O adds fieldbus update time in both directions. This is a general model, and actual behavior varies by platform.

#### Pulse Capture

A pulse can be missed if it starts and ends between two consecutive input updates. As a rule of thumb, the pulse width must exceed both the input filter time and the scan time:

$$W_{pulse} > \max(T_{filter},\, T_{scan})$$

#### Timer and Counter Resolution

On platforms where timers are updated once per scan or per instruction execution, timing accuracy is limited by scan time. A timer with a 10 ms preset on a 25 ms scan can overshoot by up to one scan time [Inference: behavior depends on whether the timer uses an internal free-running clock, which many modern platforms do].

#### Closed-Loop Control

For PID and similar sampled-data control, the sample period should be consistent. Variable scan time makes the effective sample period jitter, which degrades derivative action and integral accuracy. A rule of thumb is to sample at roughly 5 to 10 times the system's bandwidth or faster [Inference: guideline only; application-specific design is required]. Periodic tasks or interrupt-driven tasks are preferred for control loops.

#### Watchdog

The **watchdog timer** is a CPU supervision mechanism that faults the CPU (and drives outputs to a safe state) if a scan does not complete within a configured limit. The following relationship should hold with margin:

$$T_{scan,max} \ll T_{watchdog}$$

A common design practice is to keep the measured maximum scan time well below the watchdog limit (for example, at or below half) [Inference: margin is a design convention, not a universal standard].

### Scan Time Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Last scan time | Duration of the most recently completed scan | Quick status check |
| Average scan time | Mean over a window or since reset | Typical load estimate |
| Maximum scan time | Largest value observed since reset | Watchdog margin, worst-case latency |
| Minimum scan time | Smallest value observed since reset | Indicates conditional execution range |
| Jitter | Variation between scans, for example $T_{max} - T_{min}$ | Determinism of control and timing |
| Task execution time | Time a single task or block takes (distinct from interval) | Task-level budgeting |
| Task interval (period) | Configured period of a periodic task | Sampling time |
| CPU/task utilization | Fraction of the period used by execution | Headroom analysis |

For a periodic task, utilization is:

$$U = \frac{T_{exec}}{T_{period}}$$

A utilization consistently near 1 means little headroom, and overruns will occur whenever extra load appears (for example, a communication burst).

### Measurement Methods

#### Method 1: Built-In CPU Statistics

Most PLCs expose scan time through system registers, system tags, diagnostic buffers, or the engineering software. This is the preferred first method.

| Platform | Typical Source (verify against vendor documentation) |
| --- | --- |
| Siemens S7-1200/1500 | Cycle time statistics in the online diagnostics of the CPU; `RT_INFO` and `RD_SYS_T` style instructions; OB1 cycle monitoring time; local data/OB start information for cycle time (varies by OB and family) |
| Siemens S7-300/400 | System status information and cycle time in diagnostic buffer and CPU properties; the OB1 start information contains the previous cycle time |
| Rockwell Logix 5000 | Controller properties, Task Monitor, and GSV instruction reading task or program `LastScanTime`, `MaxScanTime`; `Task` object attributes such as `Rate`, `Priority`, `Watchdog`, `LastScanTime`, `MaxScanTime` |
| Rockwell SLC 500 / MicroLogix | Status file `S2` scan time words (for example, last scan time and maximum scan time words; exact word numbers differ by processor) |
| Mitsubishi MELSEC | Special registers holding current, minimum, and maximum scan time (for example, the SD series special registers on iQ-R/Q series; register numbers vary by series) |
| Omron CJ/CP/NJ | Auxiliary Area words for current, maximum, and minimum cycle time; CX-Programmer or Sysmac Studio monitor |
| CODESYS-based runtimes | Task configuration monitor showing average, minimum, maximum cycle time, jitter, and cycle count per task |

**Example (Logix Structured Text, reading task statistics via GSV)**

```iecst
// Read the maximum scan time of the task named MainTask (verify attribute names for your firmware version)
GSV(Task, MainTask, MaxScanTime, Task_MaxScan_us);
GSV(Task, MainTask, LastScanTime, Task_LastScan_us);
// Values are typically reported in microseconds
```

#### Method 2: Programmatic Measurement Using a System Clock

When no direct statistic is available, or when the time of a specific section must be measured, read a high-resolution system clock at the start of the section and at the end, and subtract.

**Example (IEC 61131-3 Structured Text, generic pattern using a 1 µs tick)**

```iecst
VAR
    t_start       : TIME;
    t_end         : TIME;
    t_delta       : TIME;
    t_max         : TIME;
    t_min         : TIME := T#1h;
    scan_count    : UDINT;
END_VAR

t_start := SystemTime();            // platform-specific function: replace as needed
// ... code section under test ...
t_end   := SystemTime();

t_delta := t_end - t_start;

IF t_delta > t_max THEN t_max := t_delta; END_IF;
IF t_delta < t_min THEN t_min := t_delta; END_IF;

scan_count := scan_count + 1;
```

`SystemTime()` is a placeholder name. Actual function blocks differ (for example, `TIME()` in CODESYS-based systems, `RUNTIME`/`RT_INFO` blocks in Siemens, or `GSV` with `WallClockTime` or `CurrentValue` attributes in Rockwell). Resolution and rollover behavior vary and should be confirmed.

**Measuring a full scan with a free-running timestamp**

Capturing a timestamp at the start of the first routine on every scan and subtracting the previous scan's timestamp gives the scan period:

```iecst
t_now := SystemTime();
scan_period := t_now - t_prev;
t_prev := t_now;
```

This measures the elapsed period, including time spent in higher-priority tasks that interrupted the program. That is often what matters for the application, but it differs from pure execution time.

#### Method 3: Toggle-Bit and Oscilloscope Measurement

A reliable external method is to toggle a physical output once per scan and measure its period with an oscilloscope or frequency counter.

**Example**

```iecst
// Place at the very start of the cyclic program; one write per scan
Scan_Toggle := NOT Scan_Toggle;
%QX0.7 := Scan_Toggle;
```

- The square wave on the output has a period of two scans, so $T_{scan} = T_{period}/2$.
- The measurement includes the real output update time, which makes it a true end-to-end check.
- Output module switching speed limits the accuracy. Use a fast (for example, transistor) output module rather than a slow relay output [Inference: relay output times can be several milliseconds and add error].

#### Method 4: Software Counting

Count scans over a known interval using a timer and compute the average:

$$\overline{T_{scan}} = \frac{T_{interval}}{N_{scans}}$$

**Example**

```iecst
VAR
    interval_timer : TON;
    scan_counter   : UDINT;
    avg_scan_us    : REAL;
END_VAR

interval_timer(IN := TRUE, PT := T#10s);
scan_counter := scan_counter + 1;

IF interval_timer.Q THEN
    avg_scan_us := 10000000.0 / UDINT_TO_REAL(scan_counter);   // 10 s in microseconds
    scan_counter := 0;
    interval_timer(IN := FALSE);
END_IF;
```

This yields an average only and hides spikes. Combine it with a maximum tracker. The timer's accuracy also depends on the platform's timer implementation.

#### Method 5: Trace and Profiling Tools

Many engineering environments provide trace or profiling features:

- Task monitors showing per-task execution time, interval, and overruns.
- Program-level or block-level run-time statistics (for example, per-routine execution time in Logix 5000 or per-block profiling on some CODESYS-based runtimes).
- Trace functions that sample variables at task rate and display timing.
- Diagnostic buffers that log watchdog warnings, cycle time exceedances, and task overruns.

Availability depends on platform and software version.

```mermaid
flowchart TD
    A["Need to measure scan time"] --> B{"Built-in statistics available?"}
    B -- Yes --> C["Read last, average, max from CPU or task monitor"]
    B -- No --> D{"Need external verification?"}
    D -- Yes --> E["Toggle output each scan and measure with oscilloscope"]
    D -- No --> F["Use system clock subtraction or scan counting in program"]
    C --> G{"Need section-level detail?"}
    G -- Yes --> H["Use per-block timing, profiler, or clock subtraction around the section"]
    G -- No --> I["Record results and compare with limits"]
```

### Building a Scan Time Monitor

A reusable monitor logs the key metrics, raises warnings before the watchdog is threatened, and supports trending.

**Example**

```iecst
FUNCTION_BLOCK FB_ScanMonitor
VAR_INPUT
    Reset         : BOOL;
    Warn_Limit    : TIME := T#50ms;    // warning threshold
END_VAR
VAR_OUTPUT
    Last          : TIME;
    Max           : TIME;
    Min           : TIME := T#1h;
    Avg           : TIME;
    Warn          : BOOL;
END_VAR
VAR
    t_prev        : TIME;
    t_now         : TIME;
    n             : UDINT;
    sum_us        : LREAL;
    first_scan    : BOOL := TRUE;
END_VAR

t_now := SystemTime();                 // platform-specific placeholder

IF Reset THEN
    Max := T#0s; Min := T#1h; n := 0; sum_us := 0.0; Warn := FALSE;
END_IF;

IF NOT first_scan THEN
    Last := t_now - t_prev;
    IF Last > Max THEN Max := Last; END_IF;
    IF Last < Min THEN Min := Last; END_IF;
    n := n + 1;
    sum_us := sum_us + TIME_TO_LREAL(Last) * 1000.0;   // conversion depends on platform
    Avg := LREAL_TO_TIME(sum_us / UDINT_TO_LREAL(n) / 1000.0);
    Warn := Max > Warn_Limit;
END_IF;

t_prev := t_now;
first_scan := FALSE;
```

Time conversion functions and units vary by platform, so adapt the arithmetic to the target. Place the monitor in a consistent location, and consider that the measurement itself adds a small amount of execution time.

**Recommended measurement procedure**

1. Run the machine through all operating modes (startup, normal, fault, recipe changes, manual mode).
2. Include peak communication loads (HMI screen changes, historian uploads, diagnostic tool connections).
3. Record the maximum for a representative period, not just a few seconds.
4. Compare the maximum scan time with the watchdog setting and the response-time requirements.
5. Repeat after every significant program, hardware, or network change.

### Factors That Increase Scan Time

| Factor | Mechanism | Notes |
| --- | --- | --- |
| Program size | More instructions executed per scan | Only executed code counts; skipped branches cost little |
| Instruction mix | Floating-point math, trigonometry, string operations, and block moves are slower than bit logic | Check vendor instruction timing tables |
| Loops | `FOR`, `WHILE`, or repeated jumps multiply execution time | Unbounded loops risk a watchdog fault |
| Array and indirect addressing | Indexed or pointer access can be slower than direct addressing | Platform dependent |
| Large data copies | Copying big arrays or structures every scan | Copy only on change or in segments |
| I/O count and module type | More modules lengthen $T_{in}$ and $T_{out}$ | Analog and specialty modules take longer than discrete modules |
| Distributed I/O | Fieldbus cycle and network delay | May update asynchronously on some platforms |
| Communications load | Service time for HMI, SCADA, OPC UA, MQTT, Modbus TCP, and so on | Many CPUs have a configurable communication load or time slice |
| Diagnostics and logging | Data logging, recipe handling, and alarm processing | Can create periodic spikes |
| Interrupts and higher-priority tasks | Preempt the main task | Extends elapsed scan period, not execution time |
| Online edits and debugging | Online program changes, breakpoints, and heavy monitoring | Usually temporary |
| Cache and memory type | Retentive or external memory may be slower | Platform dependent |

### Optimization Strategies

#### 1. Reduce Executed Instructions per Scan

- **Skip inactive code.** Use conditional execution (jump instructions, `IF` blocks, subroutine call conditions, or program enable/disable) so that code for idle equipment states or inactive machine sequences is not executed. Note that instructions in skipped regions may not update timers, counters, or outputs, so verify the behavior of outputs and timers inside skipped code on the target platform.
- **Use state-machine or sequencer structure.** Execute only the logic relevant to the current step.
- **Remove dead code and duplicate logic.** Consolidate repeated conditions into one intermediate tag.
- **Evaluate expensive computations once.** Store a result in a tag instead of recalculating it in several places.

**Example**

```iecst
// Before: floating-point conversion computed every scan
Flow_Scaled := (Raw_Flow - 4000.0) * (Max_Flow / 16000.0);

// After: executed only when the input value changes
IF Raw_Flow <> Raw_Flow_Prev THEN
    Flow_Scaled   := (Raw_Flow - 4000.0) * Scale_Factor;   // Scale_Factor precomputed = Max_Flow / 16000.0
    Raw_Flow_Prev := Raw_Flow;
END_IF;
```

Precomputing constants (such as `Scale_Factor`) removes a division from every execution.

#### 2. Choose Efficient Data Types and Operations

- Use the native word size of the CPU where possible. On a 32-bit or 64-bit CPU, `DINT` or `LINT` operations may be as fast as `INT`, and some platforms are faster with `DINT` than with `INT` [Inference: CPU-specific].
- Use integer math in place of floating-point math where precision allows.
- Replace division with multiplication by a precomputed reciprocal where appropriate.
- Avoid string operations, conversions, and formatted text inside the cyclic scan. Perform them on demand or in a lower-priority task.
- Avoid unnecessary type conversions between data types.

#### 3. Optimize Loops and Indexed Operations

- Bound the number of loop iterations. Do not iterate over an entire large array every scan if only a portion needs processing.
- Spread long array processing across multiple scans (a rolling index or chunking).

**Example (processing a large array in chunks)**

```iecst
VAR CONSTANT
    CHUNK_SIZE : DINT := 50;
    ARRAY_SIZE : DINT := 1000;
END_VAR
VAR
    idx_start : DINT := 0;
    i         : DINT;
END_VAR

FOR i := idx_start TO MIN(idx_start + CHUNK_SIZE - 1, ARRAY_SIZE - 1) DO
    Result[i] := Process(Data[i]);
END_FOR;

idx_start := idx_start + CHUNK_SIZE;
IF idx_start >= ARRAY_SIZE THEN
    idx_start := 0;
END_IF;
```

This spreads the workload so each scan processes 50 elements, and a full pass completes every 20 scans. It is appropriate only when a 20-scan refresh latency is acceptable.

#### 4. Optimize Data Movement

- Prefer block-copy instructions (for example, `COP`, `BLKMOV`, `MOVE` of structures) over element-by-element copies, because they are usually more efficient [Inference: depends on implementation].
- Copy only when data changes, using change detection or a trigger.
- Avoid copying entire structures between tasks every scan. Use shared global data or a handshake.

#### 5. Tune the I/O Configuration

- Keep unused I/O out of the configuration, and do not over-allocate process image sizes.
- Use **process image partitioning** (where supported) so that fast tasks update only the I/O they need.
- Set remote I/O update rates (for example, **Requested Packet Interval**) to match process needs. Updating all I/O at the fastest possible rate adds network and CPU load.
- Place time-critical I/O on local or high-speed modules, and slow signals (temperature, level) on slower update settings.
- Use hardware features for fast signals instead of reducing scan time: high-speed counters, interrupt inputs, latching inputs, and motion or technology modules with their own processors.
- Limit the use of immediate (direct) I/O instructions, since each one adds backplane or bus time.
- Increase input filter times only as far as the application allows, because filtering adds response delay (this does not change scan time, but it affects response).

#### 6. Control Communications Load

- Configure the CPU's **communications time slice** or load percentage where available. A larger slice improves HMI responsiveness but lengthens or makes scan time less predictable, depending on the platform.
- Reduce polling rates and the number of tags polled by HMI/SCADA, OPC UA, and other clients.
- Use block or array reads in place of many individual tag reads.
- Prefer event- or exception-based reporting (subscriptions, report-by-exception) over fast polling where the protocol supports it.
- Offload heavy tasks (historians, protocol conversion, data logging, string handling) to a gateway, edge device, or communication processor.
- Schedule non-critical communication bursts, such as recipe downloads, outside critical production phases.

#### 7. Use Task Architecture

Multi-task controllers allow splitting the program by timing requirement.

| Task Type | Characteristic | Typical Use |
| --- | --- | --- |
| Continuous (free-running) | Restarts after completion; variable period | General logic, background processing |
| Periodic | Fixed interval; consistent sample time | PID loops, motion, data acquisition |
| Event / interrupt | Triggered by hardware or software event | Fast response, high-speed capture |
| Startup / initialization | Runs once at start | Initialization |
| Background / low priority | Runs when time is free | Data handling, logging, diagnostics |

```mermaid
flowchart TD
    A["Program workload"] --> B["Event / interrupt task: fast signals, emergency response (highest priority)"]
    A --> C["Periodic task, short interval: PID and motion"]
    A --> D["Periodic task, medium interval: sequence logic and interlocks"]
    A --> E["Continuous or background task: logging, diagnostics, non-critical math"]
```

Guidelines:

- Assign higher priority and shorter intervals only to logic that truly needs them.
- Keep high-priority tasks short. A long high-priority task starves lower-priority tasks and may cause overruns.
- Choose periodic task intervals with margin, so that utilization $U$ stays comfortably below 1 (a design target such as $U \le 0.7$ is commonly used [Inference: convention, not a standard]).
- Be careful with data shared between tasks. Without synchronization, one task can read data that another task is partway through updating (data coherency problems). Use buffering, atomic copies, or the platform's synchronization mechanisms.

#### 8. Choose Free-Running versus Fixed-Cycle Operation

- **Free-running cycle:** scan time varies with program path and load. It is simple, and it is the fastest average response, but it has jitter.
- **Fixed (constant) cycle time:** the CPU waits until a set period has elapsed before starting the next scan. This stabilizes sampling intervals and often reduces jitter, but only if the configured period exceeds the maximum execution time. If execution exceeds the period, an overrun occurs (behavior is platform-specific: some CPUs log a warning, some skip a cycle, some fault).

The fixed cycle period $T_{fixed}$ should satisfy:

$$T_{fixed} \ge T_{exec,max} + T_{margin}$$

#### 9. Hardware Selection

If software optimization cannot meet requirements:

- Select a CPU with faster instruction execution and a faster backplane.
- Use a dedicated motion, safety, or high-speed controller for demanding functions.
- Split the application across multiple controllers, with deterministic communication between them.
- Check the instruction timing tables and benchmark data from the vendor [Inference: published benchmarks may not represent real programs].

### Optimization Workflow

1. **Define requirements.** Required response times, control loop sample times, pulse widths, and watchdog limit.
2. **Measure the baseline.** Record last, average, maximum, and minimum scan time under realistic load, and per-task data if available.
3. **Locate the load.** Determine whether the time goes to the program, I/O update, or communications. Use profiling, section timing, or by disabling sections during a controlled test on a safe, non-production setup.
4. **Optimize the largest contributor first.**
5. **Re-measure and compare** against the baseline, because estimates of savings are often inaccurate.
6. **Regression-test the logic.** Optimizations that change execution conditions (for example, skipping code) can change behavior. Verify that timers, counters, latches, and outputs inside conditionally executed code still behave correctly.
7. **Document the final scan time, margins, and task configuration.**

```mermaid
flowchart TD
    A["Define timing requirements"] --> B["Measure baseline: last, average, max, jitter"]
    B --> C{"Requirements met with margin?"}
    C -- Yes --> H["Document and monitor in service"]
    C -- No --> D["Identify dominant contributor: program, I/O, or communications"]
    D --> E["Apply targeted optimization"]
    E --> F["Re-measure under realistic load"]
    F --> G["Regression-test logic"]
    G --> C
```

### Worked Example: Budgeting a Scan

**Scenario.** A machine has a CPU with a 50 ms watchdog. The required worst-case reaction time from a photoeye to a reject solenoid is 60 ms. The measured values are:

| Item | Value |
| --- | --- |
| $T_{in}$ | 1.5 ms |
| $T_{prog}$ (maximum) | 14 ms |
| $T_{out}$ | 1.0 ms |
| $T_{svc}$ (maximum, with HMI active) | 6 ms |
| Input filter | 4 ms |
| Output module delay | 1 ms |

**Step 1: Maximum scan time**

$$T_{scan,max} = 1.5 + 14 + 1.0 + 6 = 22.5\,\text{ms}$$

**Step 2: Watchdog margin**

$$\frac{T_{scan,max}}{T_{watchdog}} = \frac{22.5}{50} = 0.45$$

The scan uses 45 percent of the watchdog limit, which is within the common half-limit design practice.

**Step 3: Worst-case response**

$$T_{resp,max} \approx 4 + 2(22.5) + 1 = 50\,\text{ms}$$

The 50 ms result is below the 60 ms requirement, with 10 ms of margin. The margin is only about 17 percent, so any growth in program or communication load could break the requirement.

**Step 4: Remedy options if the margin is insufficient**

- Move the reject logic to a 5 ms periodic task or an interrupt task, which changes the response model to approximately $T_{filter} + 2T_{task} + T_{out}$ with $T_{task}$ small.
- Reduce $T_{svc}$ by lowering HMI polling or the CPU communications time slice.
- Use a fast input with a latching or interrupt feature for the photoeye.

**Output**

| Case | $T_{scan,max}$ | $T_{resp,max}$ | Meets 60 ms? |
| --- | --- | --- | --- |
| Baseline | 22.5 ms | 50 ms | Yes (thin margin) |
| After HMI optimization ($T_{svc}$ reduced from 6 to 3 ms) | 19.5 ms | 44 ms | Yes |
| Reject logic in 5 ms periodic task | main task unchanged; reject path ≈ 4 + 2(5) + 1 = 15 ms | 15 ms | Yes (large margin) |

The third row assumes the I/O for the task is updated at the task rate, and that the task actually completes within its period. Verify both on the target platform.

### Python Simulation of Scan Time Statistics

The following script illustrates how average, maximum, jitter, and watchdog margin are computed from logged scan-time samples (for example, exported from a trend).

```python
import statistics

# Scan time samples in milliseconds (example data, as logged from a PLC trend)
samples = [18.2, 18.4, 18.1, 18.3, 21.7, 18.2, 18.5, 22.9, 18.3, 18.2]
watchdog_ms = 50.0

avg = statistics.mean(samples)
t_max = max(samples)
t_min = min(samples)
jitter = t_max - t_min
stdev = statistics.pstdev(samples)
margin = t_max / watchdog_ms

print(f"Average : {avg:.2f} ms")
print(f"Maximum : {t_max:.2f} ms")
print(f"Minimum : {t_min:.2f} ms")
print(f"Jitter  : {jitter:.2f} ms")
print(f"Std dev : {stdev:.2f} ms")
print(f"Watchdog utilization: {margin*100:.1f}%")
```

**Output**

```plaintext
Average : 19.28 ms
Maximum : 22.90 ms
Minimum : 18.10 ms
Jitter  : 4.80 ms
Std dev : 1.69 ms
Watchdog utilization: 45.8%
```

The occasional spikes (21.7 ms and 22.9 ms) are typical of periodic communication or diagnostic bursts. The average alone would hide them, which is why the maximum must always be recorded.

### Watchdog Configuration

- Set the watchdog above the realistic maximum scan time (with margin), but low enough that a runaway program is detected quickly.
- Watchdog faults usually stop the CPU and drive outputs to their configured fault state. Behavior varies by platform. Some platforms call a fault OB or routine first.
- Never disable or raise the watchdog just to suppress a fault without finding the cause. A watchdog fault is a symptom of unexpectedly long execution, an infinite loop, a communication flood, or a hardware problem.
- Consider a software warning threshold below the watchdog limit that alerts operators or maintenance before a fault occurs.

### Troubleshooting Scan Time Problems

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Scan time rises after adding an HMI or SCADA client | Communications service load | Reduce polling, review communications time slice, use block reads |
| Periodic scan time spikes | Logging, recipe handling, alarm bursts, string operations | Move to a low-priority task, spread the work across scans |
| Watchdog fault only at certain machine states | A rarely executed code path is very long, or a loop is unbounded | Test all states, add loop bounds, section-time the code |
| Scan time grows over weeks | Growing data structures, increasing logged records, or memory fragmentation | Review dynamic data handling and cleanup routines [Inference: platform dependent] |
| Fixed-cycle overrun warnings | Execution time exceeds configured period | Increase the period, optimize, or split tasks |
| Different scan time online than in simulation | Simulation does not model I/O or communications | Measure on real hardware |
| Scan time varies with number of connected engineering tools | Online monitoring or diagnostic traffic | Measure with tools disconnected, and limit trace load |
| Control loop unstable at times | Sample-time jitter from a variable scan | Move the loop to a periodic task |

### Common Pitfalls

1. **Relying on the average only.** The maximum and jitter determine whether the system meets worst-case requirements.
2. **Measuring in simulation or with an empty network.** Real I/O and communications change the result significantly.
3. **Optimizing without measuring.** Effort may go to code that contributes little.
4. **Skipping code without checking side effects.** Timers, counters, and outputs inside skipped regions may freeze or hold values.
5. **Overusing immediate I/O.** Each direct access adds delay and breaks the consistent-snapshot property of the image tables.
6. **Making high-priority tasks long.** This starves lower tasks and creates overruns.
7. **Ignoring data coherency across tasks.** Faster tasks can read partially updated data.
8. **Treating scan time as a safety measure.** Standard scan timing is not a substitute for certified safety functions. Safety functions should use hardwired safety circuits or certified safety controllers and I/O designed according to applicable functional safety standards.
9. **Not re-measuring after changes.** Added modules, tags, or program edits can shift timing.

### Best Practices Summary

- Establish timing requirements before programming, and verify them on hardware.
- Include a scan time monitor that records last, average, maximum, and minimum values, and alarm on a threshold below the watchdog.
- Keep the maximum scan time at or below about half of the watchdog limit [Inference: convention].
- Use periodic or interrupt tasks for time-critical or sampled functions.
- Execute only the logic that is needed, and spread large computations across scans.
- Use hardware features (high-speed counters, interrupt and latching inputs) for signals faster than the scan.
- Control communications load, and keep slow or bulky work out of the cyclic task.
- Re-measure and regression-test after every change.
- Document measured scan times, task configuration, and margins as part of the project records.

**Conclusion**

Scan time is the central timing parameter of PLC execution. It is built from input update, program execution, output update, and service time, and it determines response latency, pulse capture, timer accuracy, control loop quality, and watchdog margin. Reliable measurement combines built-in CPU statistics, program-based timing, and external verification with an output toggle and oscilloscope, always on real hardware under realistic load, and always tracking the maximum and the jitter, not only the average. Optimization is most effective when it is driven by measurement: reduce executed instructions, choose efficient data operations, tune I/O and communications, and use task architecture and hardware features to meet timing requirements that a single free-running scan cannot. Vendor-specific register names, instruction timings, and task behavior vary, so each project should confirm them against the documentation for its exact CPU and firmware.

**Related Topics**

- Watchdog timers and scan time fault handling
- Input and output image tables and immediate I/O
- Periodic, event, and interrupt task configuration
- Process image partitioning and task-based I/O updates
- Requested Packet Interval (RPI) and fieldbus cycle tuning
- High-speed counters, interrupt inputs, and latching inputs
- Constant (fixed) cycle time configuration and overrun handling
- PID loop sampling and sample-time jitter
- Communications time slice and CPU load management
- Program profiling, tracing, and diagnostic buffer analysis
- Data coherency between tasks
- Real-time performance and determinism in industrial networks
## The Scan Cycle and Program Execution Order


### Overview

A Programmable Logic Controller (PLC) does not react to inputs the way a hard-wired relay circuit does, where every rung is energized continuously and in parallel. Instead, a PLC is a **cyclic, sequential real-time computer**: it repeats a fixed loop of activities called the **scan cycle** (also called the *program scan*, *PLC cycle*, or *sweep*). During each pass, the controller reads inputs, executes user logic in a defined order, updates outputs, and performs housekeeping tasks.

The **scan cycle** determines:

- How quickly the PLC reacts to a field event (response time)
- Whether logic behaves deterministically and consistently
- The order in which rungs, networks, blocks, and tasks affect each other
- How communication, diagnostics, and interrupts share CPU time

Understanding the scan cycle and **program execution order** is essential for writing correct logic, diagnosing "phantom" behaviors (e.g., one-scan delays, race conditions, double-coil problems), tuning performance, and designing deterministic control.

**Key Points**

- The PLC executes logic **sequentially** in a repeating loop; it does not evaluate all rungs simultaneously.
- The **order** of rungs, networks, blocks, and tasks matters because later logic sees the results of earlier logic within the same scan.
- Scan time is variable (depending on program size, instruction mix, and communications load) unless the platform enforces a fixed cycle.
- Exact phase names, ordering details, and interrupt behavior vary by manufacturer, CPU family, and firmware version; consult the CPU manual for authoritative behavior.

---

### The Basic Scan Cycle

#### Phases of a Typical Scan

A conventional scan cycle consists of the following phases:

| Phase | Description |
| --- | --- |
| **1. Input scan (input update)** | The CPU reads the state of physical input modules and copies the values into the **input process image** (input image table) in memory. |
| **2. Program scan (logic execution)** | The CPU executes the user program from the first instruction to the last, in a defined order. Logic reads from the input image and writes to the output image and internal memory. |
| **3. Output scan (output update)** | The CPU copies the **output process image** to the physical output modules. |
| **4. Housekeeping / overhead** | Communications servicing, diagnostics, self-tests, watchdog reset, clock updates, programming-device requests, and mode/status handling. |

```mermaid
flowchart LR
    A[Start of Scan] --> B[Input Scan: Physical Inputs to Input Image]
    B --> C[Program Scan: Execute User Logic]
    C --> D[Output Scan: Output Image to Physical Outputs]
    D --> E[Housekeeping: Communications, Diagnostics, Watchdog]
    E --> A
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">PLC Scan Cycle Timeline (svg_diagram)</text>
<rect x="30" y="60" width="130" height="60" fill="#e8f0fe" stroke="#1a3c8f" stroke-width="2" />
<text x="95" y="86" text-anchor="middle" font-weight="bold">Input Scan</text>
<text x="95" y="104" text-anchor="middle" font-size="11">Inputs → Image</text>
<rect x="160" y="60" width="270" height="60" fill="#fff4e0" stroke="#b36b00" stroke-width="2" />
<text x="295" y="86" text-anchor="middle" font-weight="bold">Program Scan</text>
<text x="295" y="104" text-anchor="middle" font-size="11">Rung 1 → Rung 2 → ... → Rung N</text>
<rect x="430" y="60" width="130" height="60" fill="#e9f7ea" stroke="#1e7d32" stroke-width="2" />
<text x="495" y="86" text-anchor="middle" font-weight="bold">Output Scan</text>
<text x="495" y="104" text-anchor="middle" font-size="11">Image → Outputs</text>
<rect x="560" y="60" width="170" height="60" fill="#f3e8fe" stroke="#6a1b9a" stroke-width="2" />
<text x="645" y="86" text-anchor="middle" font-weight="bold">Housekeeping</text>
<text x="645" y="104" text-anchor="middle" font-size="11">Comms, Diagnostics, Watchdog</text>
<line x1="30" y1="150" x2="730" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="30" y1="144" x2="30" y2="156" stroke="#333" stroke-width="1.5" />
<line x1="730" y1="144" x2="730" y2="156" stroke="#333" stroke-width="1.5" />
<text x="380" y="172" text-anchor="middle" font-size="12">One scan cycle: T_scan</text>
<path d="M 730 90 C 760 90 760 200 380 200 C 0 200 0 90 30 90" fill="none" stroke="#555" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="380" y="222" text-anchor="middle" font-size="11">Cycle repeats continuously while the CPU is in RUN mode</text>
<text x="380" y="285" text-anchor="middle" font-size="12">Logic sees a frozen snapshot of the inputs for the entire program scan (process image).</text>
</svg>

#### Scan Time

The total scan time is the sum of the individual phases:

$$T_{scan} = T_{input} + T_{program} + T_{output} + T_{overhead}$$

where:

- $T_{input}$ is the input-update time (grows with the number and type of I/O points and remote I/O network updates)
- $T_{program}$ is the total execution time of all logic executed in the scan
- $T_{output}$ is the output-update time
- $T_{overhead}$ covers communications and system tasks

**Example:** With $T_{input} = 0.5\ ms$, $T_{program} = 4.0\ ms$, $T_{output} = 0.5\ ms$, and $T_{overhead} = 1.0\ ms$, the scan time is $T_{scan} = 6.0\ ms$, corresponding to a scan rate of about $1/0.006 \approx 167$ scans per second.

Program execution time can be estimated by summing the per-instruction execution times:

$$T_{program} \approx \sum_{i=1}^{N} n_i \, t_i$$

where $n_i$ is the number of times instruction type $i$ executes in a scan and $t_i$ is its execution time (from the CPU datasheet). Jumps, subroutine calls, and conditional execution make $n_i$ vary from scan to scan.

---

### Input and Output Process Images

#### Purpose

The **process image** is a region of CPU memory that holds a snapshot of the I/O. It provides:

- **Consistency:** an input cannot change value halfway through a scan, so the same input contact evaluated in rung 5 and rung 500 gives the same result.
- **Speed:** accessing RAM is much faster than reading a module across the backplane every time an instruction needs a value.
- **Glitch protection:** output modules change state once per scan rather than flickering as logic is evaluated.

#### Data Flow

```mermaid
sequenceDiagram
    participant FI as Field Inputs
    participant IM as Input Image
    participant PG as User Program
    participant OM as Output Image
    participant FO as Field Outputs
    FI->>IM: Input scan copies states
    IM->>PG: Instructions read image
    PG->>OM: Instructions write image
    OM->>FO: Output scan copies states
```

#### Consequences of the Process Image

1. **Input latency:** if an input changes just after the input scan, the program does not see the change until the next scan.
2. **Output latency:** if a rung energizes an output early in the program, the physical output does not change until the output scan at the end.
3. **Repeated coil writes:** writing to the same output at different points in the program only sends the **last** written state to the physical output (see the double-coil discussion below).

#### Worst-Case Response Time

For a standard (non-immediate) I/O update, the worst-case time from a field input change to the corresponding output change is approximately:

$$T_{response,max} \approx T_{filter} + 2\,T_{scan} + T_{output\_delay}$$

The two scan periods arise because the change can occur just after the input scan (waiting up to nearly one full scan to be read) and then the resulting output is updated only at the end of the next scan. $T_{filter}$ is the input module's filter delay and $T_{output\_delay}$ is the output module's switching delay.

The best-case response is approximately $T_{filter} + T_{program} + T_{output} + T_{output\_delay}$ plus any partial-scan effects.

**Example:** With $T_{scan} = 10\ ms$, $T_{filter} = 3\ ms$, and $T_{output\_delay} = 1\ ms$, the worst-case response is about $3 + 20 + 1 = 24\ ms$.

#### Immediate (Direct) I/O

Most platforms provide **immediate input** and **immediate output** instructions or configurable access that bypass the process image, reading or writing the physical module during program execution.

- Improves response for critical signals within a scan
- Consumes more scan time per access (backplane transaction)
- Does not guarantee updates to the rest of the image; the programmer must manage consistency
- Availability and behavior vary by platform and module type (remote I/O over a network may not support truly immediate access)

---

### Program Execution Order

#### Within a Program Scan

Within a single routine, logic is evaluated **sequentially** in the order in which the program is stored:

- **Ladder logic (LD):** rungs (networks) execute top to bottom; within a rung, evaluation is generally left to right, though the exact internal ordering of parallel branches is platform-defined and should not be relied upon.
- **Function Block Diagram (FBD):** blocks execute in an order derived from the data flow and, in most environments, an explicit or automatically determined **execution order number**.
- **Structured Text (ST) and Instruction List (IL):** statements execute in written order.
- **Sequential Function Chart (SFC):** active steps and transitions are evaluated according to the SFC runtime rules; actions associated with active steps execute in the order defined by the platform.

#### Order Dependency

Since later logic sees values written by earlier logic in the same scan, **rung order changes behavior**.

**Example (ladder logic, described textually):**

```text
Rung 1:  IF Start_PB THEN Motor_Run := TRUE
Rung 2:  IF Motor_Run THEN Indicator := TRUE
```

In this ordering, `Indicator` turns on in the **same scan** in which `Motor_Run` is set.

If the rungs are swapped, `Indicator` follows `Motor_Run` by **one scan** because rung 1 (now the indicator rung) reads `Motor_Run` before rung 2 (now the motor rung) sets it. This one-scan delay is typically harmless for indicators but can be significant for interlocks and sequencing.

#### Structured Text Example of Order Dependence

```text
// Order A
Step1_Done := Sensor_A AND Valve_Open;
Sequence_Next := Step1_Done;        // sees the updated Step1_Done this scan

// Order B (swapped)
Sequence_Next := Step1_Done;        // sees Step1_Done from the PREVIOUS scan
Step1_Done := Sensor_A AND Valve_Open;
```

#### Hierarchy of Program Organization

Modern PLCs organize code into a hierarchy, and execution order is defined at each level:

| Level | Examples | Order Determined By |
| --- | --- | --- |
| **Task / organization block** | Continuous task, periodic task, cyclic OB, event/interrupt task | Task type, priority, and period |
| **Program / program unit** | Programs assigned to a task | Order of program assignment within the task |
| **Routine / function block / function** | Main routine, subroutines, called FBs and FCs | Order of calls in the calling code |
| **Rung / network / statement** | Ladder rungs, ST statements | Order in which they are stored/written |

Only code that is **called** or **assigned to an active task** executes. Unreached code (skipped by jumps, disabled by conditional calls, or in an unscheduled task) does not run, and its outputs hold their last values or stay as configured.

---

### Task Types and Scheduling

Beyond the simple single-loop model, most contemporary controllers support multiple **tasks** with different triggering methods. The names differ across vendors, but the concepts are common.

| Task Type | Trigger | Typical Use |
| --- | --- | --- |
| **Continuous / cyclic (main) task** | Runs repeatedly as the base scan | General sequencing and logic |
| **Periodic (time-based) task** | Fixed time interval (e.g., every 10 ms) | PID loops, motion, sampling, filters |
| **Event task** | Occurs on an event (input edge, module event, trigger) | Rapid response to specific events |
| **Interrupt task** | Hardware or software interrupt | Time-critical handling, high-speed counter events |
| **Startup task** | Runs once when the CPU goes to RUN | Initialization |
| **Fault / error handler task** | Runs on a defined fault | Error recovery and graceful handling |
| **Background / low-priority task** | Runs when the CPU is otherwise idle | Non-critical calculations, data logging |

#### Prioritization and Preemption

Most multitasking PLC runtimes use **priority-based scheduling**:

- A higher-priority task can **preempt** a lower-priority task.
- Tasks of equal priority may be time-sliced or run to completion depending on the runtime.
- The continuous task typically has the lowest priority, with periodic and event tasks preempting it.

```mermaid
gantt
    title Illustrative Multi-Task Timeline (not to scale)
    dateFormat  X
    axisFormat %s
    section Continuous Task (Low Priority)
    Logic part 1       :a1, 0, 4
    Logic part 2       :a2, 7, 3
    Logic part 3       :a3, 12, 3
    section Periodic Task (Higher Priority)
    Cycle N            :b1, 4, 3
    Cycle N+1          :b2, 10, 2
```

In this illustration, the periodic task interrupts the continuous task, runs to completion, and hands the CPU back. The continuous task's scan time therefore stretches by the time consumed by higher-priority tasks.

#### Effect on Determinism

Periodic and interrupt tasks give more predictable timing than the free-running scan. Their **jitter** (variation in start time) depends on the runtime and the load. Key factors:

- Whether a higher-priority task is already executing
- Whether the runtime is non-preemptive at certain points
- Communication and system-service interruptions

#### Task Overrun

A periodic task **overruns** when its execution time plus preemption exceeds its configured period. Typical consequences (platform-dependent):

- Skipped or delayed executions
- An overlap or overrun fault or diagnostic flag
- Possible CPU fault or STOP if a watchdog limit is exceeded

The utilization of a periodic task can be approximated as:

$$U = \frac{C}{T}$$

where $C$ is the task's worst-case execution time and $T$ is its period. A common design guideline is to keep total utilization of all real-time tasks well below 100% so that communications and lower-priority work still receive CPU time [Inference: the acceptable percentage depends on the platform and application].

**Example:** A task with $C = 2\ ms$ and $T = 10\ ms$ has $U = 0.2$ (20% CPU utilization).

---

### Scan Cycle Modes and Timing Control

#### Free-Running vs. Fixed-Cycle Scan

| Mode | Behavior | Trade-off |
| --- | --- | --- |
| **Free-running scan** | The next scan begins immediately after the previous one completes | Scan time varies with program path; maximum throughput; less deterministic period |
| **Fixed-cycle (constant) scan** | Each scan is padded or scheduled to a fixed period | More consistent timing for time-based logic (e.g., integrals, filters); requires the program to always finish within the period |

In a fixed-cycle mode, if the program finishes early, the CPU waits or services background work until the next cycle start. If the program takes longer than the period, the platform typically reports an overrun.

#### Watchdog Timer

The **watchdog timer** is a safety mechanism that detects a runaway or stuck program.

- The CPU resets the watchdog at a defined point in each scan (or task).
- If the scan exceeds the configured watchdog time, the CPU raises a fault and typically enters STOP or a fault state.

A common configuration rule: set the watchdog to a value greater than the maximum expected scan time, with margin, but small enough to detect real faults within a process-safe time.

$$T_{watchdog} > T_{scan,max}$$

Many platforms also allow an explicit **watchdog reset instruction** for long loops or lengthy operations, though using it carelessly can mask genuine faults.

#### Minimum Scan Time / Scan Time Monitoring

Controllers expose statistics such as **last, minimum, and maximum scan time** through system status memory or diagnostic functions. Monitoring the maximum scan time under worst-case conditions (all branches active, heavy communications) is essential to confirm timing margins.

---

### Operating Modes and Their Effect on Execution

| Mode | Scan Behavior |
| --- | --- |
| **RUN** | Full scan cycle executes; outputs are driven by logic |
| **STOP / PROGRAM** | User program does not execute; outputs go to a configured safe state (off, hold last, or defined values) |
| **Startup transition (STOP to RUN)** | Initialization performed (cold/warm start handling, first-scan bit set, retentive memory restored) before normal scanning begins |
| **Test / debug / single-step** | Some platforms allow limited or single-cycle execution for debugging |
| **Fault mode** | Execution halted or degraded according to fault type and configuration |

#### First-Scan Behavior

Most PLCs provide a **first-scan bit** (or an initialization/startup routine) that is true only during the first scan after entering RUN. It is used to:

- Initialize variables, states, and setpoints
- Reset sequence steps
- Clear latches and set default modes

```text
IF FirstScan THEN
    State := 0;
    Setpoint := 50.0;
    Alarm_Latch := FALSE;
END_IF;
```

The name and behavior of this bit differ across platforms (e.g., a system flag, a startup organization block, or an initialization routine).

---

### Typical Scan-Related Phenomena and Pitfalls

#### One-Scan Delay

A value written late in the scan (or in a lower-priority task) is not seen by logic earlier in the program until the next scan. This is normal but can produce sequencing errors if not anticipated.

#### Double-Coil (Duplicate Output) Problem

Writing to the same output (or a non-latching coil) in more than one place is problematic because the **last executed write wins**, and earlier writes are overwritten.

```text
Rung 10:  Valve := ConditionA;     // sets Valve based on A
Rung 90:  Valve := ConditionB;     // overwrites the result of rung 10
```

Only the state from rung 90 reaches the output at the output scan. Good practice: drive each output from **one** location, combining conditions with Boolean logic, or use set/reset instructions deliberately and consistently.

#### Race Conditions and Edge Detection

Edge (one-shot) detection relies on comparing the current scan's value with the previous scan's stored value. If the same edge-detection instruction memory bit is reused in multiple places, or if logic executes conditionally (skipped by a jump), edges can be missed or fire incorrectly.

```text
// Rising edge detection using stored previous state
Pulse := Input AND NOT Input_Prev;
Input_Prev := Input;                 // must execute every scan to be reliable
```

Edge detection placed inside code that is skipped in some scans can yield false or missed edges because `Input_Prev` is not updated consistently.

#### Missed Fast Pulses

If an input pulse is **shorter than the scan time** (and shorter than the input filter plus update interval), the program may never see it. Solutions:

- **High-speed counter or interrupt inputs**
- **Pulse-catch / latching inputs** on the module (held until read)
- **Event or interrupt tasks**
- Increasing scan speed by optimizing logic

The approximate condition for guaranteed detection of a standard input pulse of width $t_p$ is:

$$t_p > T_{scan} + T_{filter}$$

(with pulse-catch functionality, this limitation is relaxed by hardware.)

#### Jumps, Loops, and Variable Scan Time

- **Jump instructions** skip sections of logic; skipped outputs hold their last state (for non-retentively written coils, behavior depends on the platform), and timers/counters in skipped sections may not update.
- **FOR/WHILE loops** can extend scan time unpredictably if loop counts are data-dependent. A `WHILE` loop waiting on a condition that never becomes true can trigger a watchdog fault.
- Long loops should be bounded, or spread across multiple scans using a state machine.

#### Timers and Scan Dependency

- Timer instructions in most modern platforms use the system clock and are not directly dependent on scan time, but their **update and evaluation** occur when the instruction is executed. If the timer instruction is skipped, or if the scan is slower than the timer resolution, accuracy is affected.
- Some legacy timer implementations accumulate time only when the instruction is scanned, so the effective resolution is limited to one scan.
- A timer's done bit is evaluated in the scan in which the instruction executes, so downstream logic sees it either in the same scan or the next, depending on rung order.

#### Communications and Scan Interaction

Communication servicing typically occurs in the overhead portion of the scan or in a dedicated communications time slice. Platforms may offer a configurable **communications percentage** or time slice; increasing it improves communications throughput but lengthens the scan, and vice versa. Exact tuning options vary by vendor.

---

### Worked Examples

#### Example 1: Scan Time Estimation

**Given:**

- Input update: $0.4\ ms$
- Output update: $0.4\ ms$
- Program: 2000 boolean instructions at $0.05\ \mu s$ each, plus 100 math instructions at $2\ \mu s$ each
- Overhead: $0.8\ ms$

**Program time:**

$$T_{program} = 2000 \times 0.05\ \mu s + 100 \times 2\ \mu s = 100\ \mu s + 200\ \mu s = 300\ \mu s = 0.3\ ms$$

**Total scan time:**

$$T_{scan} = 0.4 + 0.3 + 0.4 + 0.8 = 1.9\ ms$$

(Instruction times are illustrative, not vendor specifications.)

#### Example 2: Response Time Analysis

**Given:** $T_{scan} = 8\ ms$, input filter $T_{filter} = 5\ ms$, output module delay $T_{output\_delay} = 2\ ms$.

$$T_{response,max} \approx 5 + 2 \times 8 + 2 = 23\ ms$$

If the process requires a response within $15\ ms$, options include reducing filter time, using immediate I/O, moving the logic to a fast periodic or interrupt task, or using a module with on-board logic.

#### Example 3: Execution Order Affecting a Sequencer

```text
// Version 1: Step logic evaluated BEFORE actions
IF Step = 1 AND Start THEN Step := 2; END_IF;    // (A)
IF Step = 2 THEN Valve_Open := TRUE; END_IF;     // (B)
```

In Version 1, when `Start` occurs, step advances to 2 in (A) and the valve opens in the **same scan** in (B).

```text
// Version 2: Actions evaluated BEFORE step logic
IF Step = 2 THEN Valve_Open := TRUE; END_IF;     // (B)
IF Step = 1 AND Start THEN Step := 2; END_IF;    // (A)
```

In Version 2, the valve opens **one scan later**, because (B) checks `Step` before (A) changes it.

**Output:** Same logic, different order, different timing. This is normally insignificant, but critical in tight interlocks and safety-related timing.

#### Example 4: Detecting a Short Pulse

A sensor produces pulses of $2\ ms$. The scan time is $6\ ms$ with a $1\ ms$ input filter.

Detection is not guaranteed because $t_p = 2\ ms < T_{scan} + T_{filter} = 7\ ms$. Recommended approach: connect the sensor to a **high-speed counter or interrupt-capable input** or enable pulse-catch, then read the accumulated count or latched flag from the program.

---

### Vendor-Style Variations in Execution Models

The following summary is conceptual; details differ by product line and version.

| Execution Model | Description |
| --- | --- |
| **Single continuous scan (classic)** | One main program executed in a repeating loop, with I/O updated before and after |
| **Organization-block model** | A main cyclic block plus separate blocks for startup, timed interrupts, hardware interrupts, and fault responses, called by the operating system according to event type and priority |
| **Multi-task model** | Multiple user-defined tasks (continuous, periodic, event) with priorities, each containing one or more programs |
| **IEC 61131-3 runtime with task configuration** | Tasks declared with priority, interval, or event; programs assigned to tasks; function blocks instantiated inside programs |
| **PC-based / soft PLC with real-time OS** | Tasks scheduled by an RTOS or a real-time extension of a general-purpose OS; determinism depends on the RTOS configuration and system load |
| **Isochronous / synchronized model** | I/O update, program execution, and motion/network cycles synchronized to a common clock for tightly coupled control |

#### IEC 61131-3 Task Configuration Concept

```text
CONFIGURATION Plant
  RESOURCE CPU1 ON PLC
    TASK FastTask (INTERVAL := T#10ms, PRIORITY := 1);
    TASK SlowTask (INTERVAL := T#100ms, PRIORITY := 5);

    PROGRAM InstFast WITH FastTask : MotionControl;
    PROGRAM InstSlow WITH SlowTask : BatchSequencer;
  END_RESOURCE
END_CONFIGURATION
```

In this convention a lower priority number typically means higher priority, but the numbering direction is implementation-defined; consult the runtime documentation.

**Key Points**

- Programs assigned to the same task execute in a defined order within that task.
- Different tasks execute according to priority and trigger conditions, so data shared between tasks needs protection against inconsistent (torn) reads and writes.

---

### Data Consistency Between Tasks

When multiple tasks or interrupts access the same data, a lower-priority task can be **preempted midway** through reading or writing a multi-word value (such as a 32-bit or structure), producing an inconsistent value.

Mitigation techniques (availability varies by platform):

- Use **atomic** instructions or data types that the CPU accesses in a single operation
- Copy shared data in a **protected** or **non-interruptible** section (platform-specific functions to disable/enable interrupts or lock resources)
- Use a **handshake** or **double-buffer** pattern: the writer fills one buffer and then flips a flag, and the reader consumes the completed buffer
- Prefer **single-writer** design: only one task writes each shared variable

```mermaid
sequenceDiagram
    participant W as Fast Task (Writer)
    participant B as Shared Buffer
    participant R as Slow Task (Reader)
    W->>B: Write data to inactive buffer
    W->>B: Toggle active-buffer flag
    R->>B: Read active-buffer flag
    R->>B: Copy data from active buffer
    Note over W,R: Reader never reads a half-written buffer
```

---

### Design Guidelines for Predictable Scan Behavior

- **Keep scan time short and stable:** avoid unbounded loops; distribute heavy computations across scans using state machines.
- **Measure worst-case scan time**, not just typical scan time, with all branches, alarms, and communications active.
- **Match tasks to needs:** put fast control (PID, motion) in periodic tasks with adequate priority; leave slow supervisory logic in the continuous task.
- **Write each output once:** avoid duplicate coils and conflicting writers.
- **Be deliberate about order:** place input conditioning first, then core logic, then output mapping. A common program layout is: input mapping and scaling, alarms and interlocks, sequence/state logic, control algorithms, output mapping.
- **Initialize on first scan** and on mode transitions.
- **Use hardware features** (high-speed counters, interrupts, pulse catch, on-module compare) for signals faster than the scan.
- **Protect shared data** between tasks and communications handlers.
- **Configure the watchdog** with margin above worst-case scan time.
- **Document execution order** where it is functionally significant.
- **Verify safety-critical timing** using the vendor's documented response-time calculation, and use certified safety functions where required by risk assessment.

---

### Troubleshooting Scan-Related Problems

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Output flickers or does not follow logic | Double coil, conflicting writes from multiple locations | Consolidate output logic; use cross-reference to find all writes |
| Logic works only after a second scan/trigger | Rung order dependency causing one-scan delay | Reorder logic or restructure to be order independent |
| Fast sensor pulses missed | Pulse shorter than scan plus filter time | Use high-speed input, latching input, or interrupt task |
| Random scan time spikes | Communications bursts, heavy math or string operations, large data copies | Spread work over scans, tune communications, offload to periodic/background task |
| CPU faults to STOP with watchdog error | Endless or too-long loop, excessive task load | Bound loops, reduce load, review watchdog setting |
| Periodic task overrun warnings | Task execution time exceeds period, or preemption by higher-priority tasks | Optimize code, increase period, rebalance priorities |
| Edge-triggered logic fires twice or never | Edge memory bit shared or updated conditionally | Use unique memory per edge instruction; execute edge logic unconditionally each scan |
| Inconsistent multi-word data between tasks | Preemption during read/write | Use atomic access, buffering, or protected sections |
| Timer behaves inaccurately | Timer instruction skipped or scan time longer than timer resolution | Keep timer instructions executed each scan; use a periodic task for timing-critical functions |
| Outputs do not change at STOP | Outputs configured for hold or de-energize on STOP | Verify the STOP-state output configuration |

---

### Advantages and Limitations of the Scan-Cycle Model

**Advantages**

- **Deterministic, understandable behavior:** a consistent input snapshot simplifies reasoning about logic.
- **Simple programming model** for relay-replacement logic.
- **Built-in glitch immunity** through the process image.
- **Efficient use of memory and CPU** for typical discrete control.

**Limitations**

- **Latency** of up to about two scan periods for standard I/O.
- **Variable timing** in free-running mode.
- **Limited reaction** to events shorter than the scan unless hardware assistance is used.
- **Order sensitivity**, which can cause subtle bugs.
- Multitasking introduces **concurrency issues** that the pure single-scan model avoided.

---

### Conclusion

The PLC scan cycle is a repeating loop consisting of input update, program execution, output update, and housekeeping, with a process image providing a consistent snapshot of I/O throughout the program scan. Program execution order, from task priority down to individual rung or statement order, directly determines when and how data propagates through the logic, giving rise to behaviors such as one-scan delays, duplicate-coil overwrites, and edge-detection pitfalls. Modern controllers extend the basic scan with periodic, event, and interrupt tasks, priority-based scheduling, watchdogs, and immediate I/O for time-critical needs. Designing reliable PLC software requires measuring worst-case scan time, ordering logic deliberately, writing each output once, using hardware features for fast signals, and protecting data shared between tasks. Because phase sequencing, task types, interrupt handling, and timing details differ by manufacturer and firmware version, the specific CPU documentation remains the authoritative source for any real application.

---

### Related Topics

- I/O process image and immediate I/O instructions
- Watchdog timers and CPU fault handling
- Organization blocks, tasks, and interrupt programming
- Periodic tasks, event tasks, and task prioritization
- Scan time optimization techniques
- Timers, counters, and their scan-time dependencies
- Edge detection (one-shot) instructions and pitfalls
- State machines and sequencing across multiple scans
- High-speed counters and interrupt inputs
- Data consistency and inter-task communication
- Isochronous and synchronized real-time control
- Response-time calculations for safety functions
- Startup, restart, and mode-transition behavior
- Communications servicing and its effect on scan time
- Diagnostics: scan-time statistics and cycle monitoring
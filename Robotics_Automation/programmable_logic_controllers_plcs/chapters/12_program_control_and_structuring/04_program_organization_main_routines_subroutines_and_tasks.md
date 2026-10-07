## Program Organization: Main Routines, Subroutines, and Tasks


Program organization is the way a Programmable Logic Controller (PLC) application is divided into executable units and scheduled for execution. The controller runs **tasks**, each task triggers one or more **programs** (or organization blocks), each program contains a **main routine** that acts as the entry point, and the main routine calls **subroutines**, **functions**, and **function blocks** that hold the detailed logic. A well-organized structure makes an application readable, testable, reusable, and predictable in timing. Poor organization causes scan-time overruns, data conflicts between tasks, and logic that is difficult to troubleshoot.

Terminology, task types, priority schemes, memory models, and routine rules vary by manufacturer, platform, and firmware version. Always verify against the documentation for the specific controller in use.

### Organizational Hierarchy

Most modern platforms use a layered model. The names differ, but the layers are similar.

```mermaid
flowchart TD
    C[Controller / CPU] --> T1[Task: Continuous]
    C --> T2[Task: Periodic]
    C --> T3[Task: Event / Interrupt]
    T1 --> P1[Program A]
    T2 --> P2[Program B]
    T3 --> P3[Program C]
    P1 --> MR1[Main routine]
    MR1 --> S1[Subroutine: Inputs]
    MR1 --> S2[Subroutine: Sequence]
    MR1 --> S3[Subroutine: Outputs]
    S2 --> FB1[Function block instance]
    S2 --> FC1[Function]
    P2 --> MR2[Main routine]
    P3 --> MR3[Main routine]
```

| Layer | Description | Example names |
| --- | --- | --- |
| Controller | The CPU and its memory, I/O configuration, and scheduler | Controller, PLC, resource |
| Task | A scheduling container that defines when and how often programs run | Continuous task, periodic task, event task, cyclic OB |
| Program | A collection of routines and local data assigned to a task | Program, POU of type `PROGRAM`, organization block (OB) |
| Main routine | The entry point executed when the program is scanned | Main routine, `MainRoutine`, OB1 body, `Main` |
| Subroutine / routine | Called logic blocks holding specific functionality | Routine, subroutine, FC, `SBR` file |
| Function / function block | Reusable units with parameters (and, for function blocks, instance memory) | FC, FB, AOI, `FUNCTION_BLOCK` |
| Data | Tags and variables at controller, program, or local scope | Controller tags, program tags, local variables |

**Key Points**

- Each program has exactly one entry point that the scheduler runs, typically called the main routine (Logix), the main program body (IEC `PROGRAM`), or the cyclic organization block (Siemens OB1).
- Additional routines run only when called from the main routine or from another routine.
- The specific terms differ: Rockwell Logix uses tasks, programs, and routines; Siemens uses organization blocks, functions, function blocks, and data blocks; CODESYS and IEC 61131-3 use resources, tasks, and program organization units (POUs); legacy controllers such as the SLC 500 use program files with a main file and subroutine files.

### Program Organization Units (POUs) in IEC 61131-3

IEC 61131-3 defines the standard structuring units.

| POU type | Memory between calls | Purpose |
| --- | --- | --- |
| `PROGRAM` | Yes (instantiated once, assigned to a task) | Top-level unit; calls functions and function blocks |
| `FUNCTION_BLOCK` | Yes (per instance) | Devices or algorithms with internal state |
| `FUNCTION` | No | Stateless calculations returning a value |

The IEC configuration hierarchy is:



```
CONFIGURATION
 └── RESOURCE (the CPU)
      ├── TASK  (interval, priority, or event)
      └── PROGRAM instance  (associated with a task)
```

**Example (IEC configuration in text form)**



```
CONFIGURATION Plant
  RESOURCE CPU1 ON PLC
    TASK Fast   (INTERVAL := T#10ms,  PRIORITY := 1);
    TASK Slow   (INTERVAL := T#100ms, PRIORITY := 10);

    PROGRAM P_Motion  WITH Fast : MotionControl;
    PROGRAM P_Process WITH Slow : ProcessControl;
  END_RESOURCE
END_CONFIGURATION
```

Here `MotionControl` executes every 10 ms and `ProcessControl` every 100 ms. Syntax is representative; configuration is typically done through the vendor's engineering tool rather than hand-written text.

### Tasks

A **task** determines when its assigned programs execute. Tasks are prioritized, and the controller scheduler decides which task runs at any instant.

#### Task Types

| Task type | Trigger | Typical use | Typical vendor terms |
| --- | --- | --- | --- |
| Continuous | Runs repeatedly whenever no higher-priority task is running | General logic, HMI communication, low-priority processing | Continuous task (Logix), main cycle OB1 (Siemens), free-running task |
| Periodic (cyclic) | Fixed time interval | PID loops, motion, filtering, sampling | Periodic task, cyclic interrupt OB, `INTERVAL` task |
| Event | External or internal trigger | High-speed capture, emergency response, module events | Event task, hardware interrupt, process alarm |
| Startup / initialization | Runs once at power-up or mode change | Variable initialization, hardware setup | Startup OB, first-scan routine, prescan |
| Fault / error | Runs when a fault occurs | Fault logging, safe-state actions | Controller fault handler, error OB |
| Motion / axis | Synchronized to the drive or servo update | Coordinated motion | Motion group task |

#### Priority and Preemption

Most controllers use **preemptive priority scheduling**: a higher-priority task interrupts a lower-priority task that is running, and the lower-priority task resumes when the higher-priority task finishes. Some controllers use non-preemptive (cooperative) scheduling within a priority level.

```mermaid
flowchart TD
    A[Continuous task running] --> B{Periodic task interval elapsed?}
    B -- No --> A
    B -- Yes --> C[Preempt continuous task]
    C --> D[Run periodic task programs]
    D --> E[Periodic task finishes]
    E --> F[Resume continuous task]
    F --> A
```

**Key Points**

- Priority numbering conventions differ. On some platforms a lower number means a higher priority (Logix: 1 is the highest); on others a higher number means a higher priority. [Unverified] Confirm the convention for the target controller.
- A periodic task must complete before its next trigger. If it does not, an **overlap** occurs, and the controller sets a fault or overlap counter, depending on the platform.
- Equal-priority tasks may be time-sliced or run in sequence, depending on the scheduler.
- The continuous task typically receives the remaining CPU time after periodic and event tasks. A share of CPU time is often reserved for communications and system overhead; check the setting on the platform in use.

#### Task Timing Relationships

For a periodic task with period $T_p$ and execution time $C_p$, the CPU utilization contributed by that task is:

$$U_p = \frac{C_p}{T_p}$$

The total utilization across $n$ periodic tasks is:

$$U_{total} = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

A necessary condition for schedulability is $U_{total} \le 1$, and a practical design leaves a large margin for the continuous task, communications, and system services.

**Example**

| Task | Period $T$ | Execution time $C$ | Utilization |
| --- | --- | --- | --- |
| Motion | 5 ms | 0.8 ms | 0.16 |
| Process | 50 ms | 6 ms | 0.12 |
| Diagnostics | 500 ms | 20 ms | 0.04 |

$$U_{total} = 0.16 + 0.12 + 0.04 = 0.32$$

About 32 percent of the CPU is used by periodic tasks, leaving roughly 68 percent for the continuous task and system overhead. [Inference] Actual worst-case behavior also depends on preemption jitter and communication load, so measure on the target hardware.

#### Watchdog Timers

Each task normally has a **watchdog** that faults the controller if the task does not complete within a defined time. The watchdog value should exceed the worst-case execution time (including preemption by higher-priority tasks) with a margin, but not be so large that it hides real problems.

### The Scan Cycle and Where the Main Routine Fits

A typical scan for a continuous or cyclic task follows this order:

```mermaid
flowchart LR
    A[Read inputs] --> B[Execute main routine]
    B --> C[Subroutines called from main]
    C --> D[Write outputs]
    D --> E[Communications and housekeeping]
    E --> A
```

**Key Points**

- Many platforms update the input image before the task's programs run and write the output image after they finish. On other platforms, I/O update may be asynchronous to the program scan, or performed per task. [Unverified] Confirm the I/O update model.
- Each task may have its own I/O update timing, which means the same input can have different values in different tasks during one moment.
- Communication servicing (HMI, messaging) may run in the time not used by tasks, or in a separate system task.

### Main Routines

The **main routine** is the first routine executed in a program. It generally contains little logic itself and instead **coordinates** the calls to other routines, making the program flow visible in one place.

**Example (Ladder Style)**



```
Rung 0:  -------------------------------------( JSR  R_Inputs )
Rung 1:  -------------------------------------( JSR  R_Safety_Faults )
Rung 2:  -------------------------------------( JSR  R_Mode_Select )
Rung 3:  Mode_Auto ---------------------------( JSR  R_Auto_Sequence )
Rung 4:  Mode_Manual -------------------------( JSR  R_Manual_Control )
Rung 5:  -------------------------------------( JSR  R_Outputs )
```

**Example (Structured Text Style)**



```
(* MainRoutine *)
R_Inputs();
R_Safety_Faults();
R_Mode_Select();

IF Mode_Auto THEN
    R_Auto_Sequence();
ELSIF Mode_Manual THEN
    R_Manual_Control();
END_IF;

R_Outputs();
```

**Key Points**

- Call always-required routines (input processing, faults, alarms, output handling) unconditionally, and call mode-specific routines conditionally.
- Keep the main routine short and readable so that a technician can see the machine's structure at a glance.
- When a routine is not called, its logic is not executed, and outputs written only there retain their last values. Reset outputs explicitly when leaving a mode.

### Recommended Execution Order

A commonly used order within the main routine is:

| Step | Purpose |
| --- | --- |
| 1. Input processing | Scale analog inputs, debounce, filter, map I/O to internal tags |
| 2. Safety and fault logic | Evaluate interlocks, faults, and alarms |
| 3. Mode and state selection | Decide manual, automatic, maintenance, or fault mode |
| 4. Sequence and process logic | Execute machine sequence and control loops |
| 5. Equipment control | Motor, valve, and drive function blocks |
| 6. Output processing | Apply final permissives and write physical outputs |
| 7. Diagnostics and data handling | Logging, HMI data, statistics |

Placing output processing last means every output is written from one place based on the latest logic results within that scan.

### Subroutines and Reusable Units

A **subroutine** (routine) is a callable block of logic. The choice between routine types depends on the need for parameters and memory.

| Unit | Parameters | Internal memory | Best for |
| --- | --- | --- | --- |
| Plain routine / subroutine | Optional | No (uses program or global tags) | Dividing a program into sections |
| Function (FC) | Yes | No | Stateless calculations |
| Function block (FB) / Add-On Instruction | Yes | Yes, per instance | Devices with state (motor, valve, PID) |

**Example**



```
VAR
    Pump1 : FB_Motor;
    Pump2 : FB_Motor;
END_VAR

Pump1(start := P1_Start, stop := P1_Stop, fb_run := P1_Run);
Pump2(start := P2_Start, stop := P2_Stop, fb_run := P2_Run);
```

Both instances share code but keep independent data.

### Assigning Programs to Tasks

Deciding which logic belongs in which task is one of the main design decisions.

| Function | Suggested task type | Reason |
| --- | --- | --- |
| Machine sequencing, general discrete logic | Continuous or medium-rate periodic | Does not require tight timing |
| PID and analog control | Periodic, with a fixed interval matched to process dynamics | Control algorithms assume a constant sample time |
| Motion control, high-speed positioning | Fast periodic or motion task | Requires deterministic timing |
| High-speed capture, emergency response | Event or hardware interrupt | Short latency required |
| Communications and HMI data preparation | Continuous or slow periodic | Not time critical |
| Diagnostics, logging, statistics | Slow periodic | Low priority |
| Initialization | Startup routine or first-scan logic | Runs once |

For a PID loop with sample time $T_s$, a common guideline is to choose the task period so that:

$$T_p = T_s$$

and to select $T_s$ small relative to the process time constant $\tau$; a frequently quoted rule of thumb is $T_s \le \tau/10$. [Inference] Suitable values depend on the process and the control objective.

**Key Points**

- Use the fewest tasks that meet the timing requirements. Each extra task adds scheduling overhead and data-sharing complexity.
- Put only time-critical logic in the fast or high-priority tasks and keep them short.
- Avoid assigning the same program to more than one task unless the platform explicitly allows it.

### Data Scope and Sharing Between Tasks

Data can exist at several scopes.

| Scope | Visible to | Typical use |
| --- | --- | --- |
| Controller / global | All tasks and programs | Shared signals, HMI tags, inter-task exchange |
| Program | Routines within one program | Program-specific state |
| Local (routine or block) | Only the routine or block | Temporary or internal variables |
| Instance (function block) | The block instance | Internal state of a device |

#### Inter-Task Data Consistency

When a higher-priority task can preempt a lower-priority task, a multi-word value may be read while it is being written, producing a corrupted **torn** value. For example, a 32-bit or structured value updated by one task and read by another can be half old and half new.

**Techniques**

| Technique | Description |
| --- | --- |
| Single writer | Only one task writes a given tag; others only read |
| Atomic copy | Use platform block-transfer or buffered-copy features that copy in one uninterruptible operation |
| Handshake flags | Writer sets a data-valid flag after writing; reader clears it after reading |
| Double buffering | Writer fills a spare buffer and then swaps a pointer/index |
| Produced/consumed or message services | Use platform-provided synchronization for exchanging data |
| Copy at scan boundary | Copy shared data into local variables at the beginning of the task |

**Example (Handshake)**



```
(* Fast task: producer *)
IF new_sample THEN
    shared_value := sample;
    data_ready := TRUE;
END_IF;

(* Slow task: consumer *)
IF data_ready THEN
    local_value := shared_value;
    data_ready := FALSE;
END_IF;
```

The handshake reduces, but does not by itself eliminate, the risk if the task is preempted at the wrong moment. Where atomicity is required, use platform-supported atomic operations. [Unverified] The guarantees depend on the controller's scheduler and memory model.

### Startup, First Scan, and Mode Changes

| Event | Typical handling |
| --- | --- |
| Power-up / transition to run | Startup organization block or prescan routine initializes variables, resets sequences, and clears latches |
| First scan | A first-scan bit (available on many platforms) enables one-time initialization |
| Program mode to run mode | Decide whether retentive data is preserved or cleared |
| Fault or stop | Fault routine sets safe states and records fault information |

**Example**



```
IF First_Scan THEN
    Step        := 0;
    Cmd_Outputs := 0;
    Alarm_Reset := TRUE;
END_IF;
```

**Key Points**

- Define the desired restart behavior explicitly: warm restart (retain data), cold restart (initialize data), or manual restart with operator confirmation.
- Initialization routines should leave all outputs in a known safe state before normal execution begins.

### Program Structure Design Approaches

| Approach | Description | Benefits | Considerations |
| --- | --- | --- | --- |
| Functional | Routines grouped by function (inputs, alarms, sequence, outputs) | Familiar and simple | Logic for one machine is spread across routines |
| Equipment-based (modular) | Routines or blocks organized by machine, station, or device | Reuse and clear ownership | Needs consistent interfaces |
| State-machine driven | Sequence expressed as states with transitions | Clear machine behavior | Requires disciplined state handling |
| Hierarchical (ISA-88 style) | Layers of unit, equipment module, and control module | Scales for batch and process plants | Higher up-front design effort |
| Object-oriented / library-based | Standard blocks and types reused across projects | Consistent behavior and easy maintenance | Requires library governance |

```mermaid
flowchart TD
    L1[Main routine / scheduler] --> L2A[Line control]
    L1 --> L2B[Utilities and services]
    L2A --> L3A[Station 1 module]
    L2A --> L3B[Station 2 module]
    L3A --> L4A[Motor block]
    L3A --> L4B[Valve block]
    L3B --> L4A
    L3B --> L4C[Axis block]
    L2B --> L4D[Scaling function]
    L2B --> L4E[Alarm handler]
```

### Naming, Documentation, and Standards

- Use a consistent naming convention for tasks, programs, routines, and tags (for example, `R_` prefix for routines, `FB_` for function blocks, `P_` for programs).
- Comment every routine with its purpose, inputs, outputs, and any timing assumptions.
- Keep a design document or comment header that lists the tasks, their periods and priorities, and which programs run in each.
- Follow an organization or industry standard (for example, PLCopen guidelines or a company programming standard) to keep programs consistent across projects.

### Performance, Scan Time, and Diagnostics

- Total scan time of a continuous task is the sum of the executed routines, plus I/O update, communications, and time taken by preempting tasks.
- For a task that is preempted, the effective response time is:

$$R_i = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $C_i$ is the execution time of task $i$, $hp(i)$ is the set of higher-priority tasks, and $T_j$ and $C_j$ are the period and execution time of each higher-priority task $j$. This is the classic fixed-priority response-time equation and is solved iteratively. [Inference] It assumes independent periodic tasks with deterministic execution times, which real controllers only approximate.

**Example**

A low-priority task has $C_i = 4$ ms. A higher-priority task has $T_j = 10$ ms and $C_j = 2$ ms.

Start with $R = 4$: $R = 4 + \lceil 4/10 \rceil \cdot 2 = 6$.

Iterate: $R = 4 + \lceil 6/10 \rceil \cdot 2 = 6$. It converges at $R_i = 6$ ms.

**Diagnostic tools**

| Tool | Information |
| --- | --- |
| Task monitor | Execution time (last, maximum), interval, overlap count |
| Scan-time statistics | Minimum, maximum, average scan time |
| Watchdog status | Time remaining and fault history |
| Program cross-reference | Which tasks and routines use a tag |
| Trace / trend | Timing and value changes across tasks |

**Key Points**

- Always record maximum (not just average) execution time under the worst load condition, such as all sequences active and heavy communications.
- Keep the utilization of periodic tasks well below 100 percent, leaving headroom for future changes.
- Time-slice heavy processing (large arrays, string parsing, sorting) across several scans rather than doing it in one scan.

### Online Changes and Version Control

- Online edits to routine logic may be allowed in run mode, but changes to task configuration, data types, or interfaces may require a stop or a download.
- Each online edit can increase scan time briefly or temporarily change execution order. [Unverified] Behavior varies by platform and version.
- Maintain version control (a file naming scheme, change log, or source control system) for project files and shared libraries.
- Compare the offline project with the controller program before and after changes.

### Common Errors and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Task overlap fault or missed periodic interval | Task execution time exceeds its period | Shorten the task, lengthen the period, or move logic to a slower task |
| Watchdog timeout | Excessive loop, heavy routine, or preemption | Reduce work per scan; time-slice; check preempting tasks |
| Routine never executes | No call to it from the main routine or a called routine | Add the call; check the call condition |
| Program not running | Program not assigned to a task, or task inhibited | Assign to a task and enable it |
| Outputs stuck after mode change | Mode routine no longer called; outputs not reset | Reset outputs explicitly or write outputs in an always-called routine |
| Corrupted multi-word values between tasks | Preemption during read/write | Use single-writer, atomic copy, or handshake |
| PID behaves erratically | Task period not constant or too long | Assign to a periodic task with a fixed interval |
| Double-coil or conflicting writes | Same output written from several routines or tasks | Write each output from one location |
| Startup behaves unexpectedly | Missing or incorrect initialization | Add first-scan or startup routine logic |
| Different values of the same input in two tasks | Separate I/O update per task | Copy input to an internal tag once and share it |
| Long scan after adding logic | Insufficient headroom | Measure, optimize, and rebalance tasks |

### Best Practices

- Keep the main routine a simple coordinator that calls other routines in a defined order.
- Use the minimum number of tasks, and match each task's type, period, and priority to the function.
- Put time-critical, deterministic logic in periodic tasks, and keep them short.
- Use unconditional calls for safety, fault, alarm, and output routines.
- Write each output from a single place, and process outputs last.
- Use functions for stateless calculations and function blocks or Add-On Instructions for anything with memory.
- Protect shared data between tasks with single-writer ownership, atomic copies, or handshakes.
- Define startup and restart behavior explicitly.
- Measure worst-case task execution time and keep adequate margin below the period and watchdog value.
- Follow a naming convention and document task structure, periods, and priorities.
- Test with maximum load, mode transitions, power cycles, and simulated faults.
- Keep hardwired safety functions independent of the program organization.

**Conclusion**

Program organization defines how a PLC application is partitioned into tasks, programs, main routines, and subroutines, and how those units are scheduled and share data. A clear hierarchy, with a short main routine coordinating well-defined subroutines, function blocks, and functions, improves readability, reuse, and maintainability. Tasks must be chosen and prioritized to meet timing needs while keeping utilization, watchdog margins, and data consistency under control. Reliable systems depend on unconditional handling of safety and output logic, explicit initialization and restart behavior, careful data sharing between preempting tasks, and verification of platform-specific scheduling and I/O update rules.

**Related Topics**

- Subroutines and subroutine calls
- Jump and label instructions
- Master control relay instructions
- Scan cycle and I/O update models
- Periodic, event, and interrupt task configuration
- Watchdog timers and scan-time monitoring
- Function blocks, functions, and Add-On Instructions
- IEC 61131-3 configuration, resources, and POUs
- State machines and sequencing techniques
- Data synchronization between tasks
- Startup, restart, and fault-handling routines
- ISA-88 modular program structure
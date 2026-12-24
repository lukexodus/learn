## Tasks, Programs, and Routines


**Scope and Version Note**

This reference covers the three-level execution hierarchy of Logix 5000 controllers (CompactLogix, ControlLogix, GuardLogix and Compact GuardLogix) programmed in Studio 5000 Logix Designer: **tasks** (scheduling), **programs** (organization and scoped data) and **routines** (executable logic). It covers task types, priority and preemption, watchdogs, program scheduling, routine languages, subroutine calls, fault routines, prescan and the safety task. Limits, defaults, menu names and available features vary by Studio 5000 version, controller family and firmware revision. [Unverified] Wherever a specific number, default or menu path is given, confirm it against the Rockwell Automation Logix 5000 Controllers documentation for your version. This material is educational and does not replace the manufacturer's manuals or your site's programming standards.

---

### Prerequisites

Each prerequisite is defined briefly so later sections can build on it.

| Prerequisite | Short refresher |
| --- | --- |
| PLC scan | A PLC executes its logic repeatedly. One pass through the logic is a scan. |
| Tag-based memory | Memory is created by naming variables (tags) with a data type, such as `BOOL` or `DINT`. There are no fixed file addresses. |
| Scope | A controller-scoped tag is visible to every program. A program-scoped tag is visible only inside one program. |
| Preemption | A higher-priority piece of work can interrupt a lower-priority one, which resumes afterward. |
| Real-time constraint | Some functions (motion, PID, fast sequences) must run at a consistent interval, not whenever the controller happens to get to them. |
| IEC 61131-3 languages | Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST) and Sequential Function Chart (SFC) are the common PLC languages. |

If any row is unfamiliar, learn it first. The hierarchy below depends on all six.

---

### Concept: Three Levels, Three Questions

**Concrete first.** A bottling machine has a filler, a capper and a conveyor. Three needs exist:

1. The filler's servo sequence must run exactly every 5 ms, or the fill quality varies.
2. The conveyor and capper logic can run "whenever there is time", as fast as possible.
3. A technician opening the project must find the capper logic in seconds.

One flat list of logic cannot satisfy all three. Logix answers with a hierarchy:

| Level | Question it answers | Example |
| --- | --- | --- |
| **Task** | *When* does the code run? | A periodic task every 5 ms at high priority |
| **Program** | *Which group* of logic and data is this? | A program called `Capper` with its own tags |
| **Routine** | *What exactly* does the code do? | A routine `R_Sequence` written in Structured Text |

**Principle.** Tasks schedule programs. Programs contain routines and program-scoped tags. Routines contain the logic. The controller executes only what a task has scheduled, in the order the hierarchy defines.

**Key Points**

- The hierarchy is the execution model, not just a file layout. Moving a program from one task to another changes *when* it runs.
- Every project needs at least one task with at least one scheduled program, and every scheduled program needs a main routine, or no logic executes.

---

### Hierarchy Overview

```text
Controller
 └─ Tasks
     ├─ Task A (continuous | periodic | event)
     │   ├─ Program 1   (scheduled, runs first)
     │   │   ├─ Main Routine  ──► JSR ──► Subroutines
     │   │   ├─ Fault Routine (optional)
     │   │   └─ Program Tags
     │   └─ Program 2   (scheduled, runs second)
     └─ Task B
         └─ Program 3
 └─ Unscheduled Programs   (exist, but never run)
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 330" width="100%" role="img" aria-label="Task, program and routine hierarchy (svg_diagram)">
<title>Task, Program and Routine Hierarchy (svg_diagram)</title>
<text x="480" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">Task, Program and Routine Hierarchy (svg_diagram)</text>
<rect x="30" y="60" width="240" height="90" rx="8" fill="#e3f0ff" stroke="#333333" />
<text x="150" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold">Task</text>
<text x="150" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">type, priority, period, watchdog</text>
<text x="150" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">decides WHEN programs run</text>
<rect x="360" y="60" width="240" height="90" rx="8" fill="#fff4d6" stroke="#333333" />
<text x="480" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold">Program</text>
<text x="480" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">program tags, main routine, fault routine</text>
<text x="480" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">decides WHICH logic and data group</text>
<rect x="690" y="60" width="240" height="90" rx="8" fill="#e6f7e6" stroke="#333333" />
<text x="810" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold">Routine</text>
<text x="810" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">LD / FBD / ST / SFC logic</text>
<text x="810" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">decides WHAT is done</text>
<line x1="270" y1="105" x2="360" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#tp1)" />
<line x1="600" y1="105" x2="690" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#tp1)" />
<text x="315" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="10">schedules</text>
<text x="645" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="10">contains</text>
<rect x="30" y="200" width="900" height="95" rx="8" fill="#f2f2f2" stroke="#666666" />
<text x="480" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">Execution rule</text>
<text x="480" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">A task starts on its trigger, runs its programs in listed order, and each program runs its main routine.</text>
<text x="480" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">The main routine calls subroutines with JSR. Control returns up the chain until the task completes.</text>
</svg>

---

### Tasks

A **task** is the scheduling container. It defines the trigger, the priority and the time limit for the programs scheduled in it.

#### Task types

| Task type | Trigger | Typical use | Limit |
| --- | --- | --- | --- |
| Continuous | Restarts as soon as it finishes, at the lowest priority, whenever nothing of higher priority is running | General sequencing and background work | At most one per controller |
| Periodic | A fixed time interval | PID loops, filtering, motion-related logic, any function needing consistent timing | Several allowed |
| Event | A defined trigger, such as an `EVENT` instruction, a consumed tag, an axis event or a module input event | Immediate response to a specific occurrence | Several allowed |

[Unverified] Supported task counts (commonly up to 32 on higher-end controllers, fewer on smaller ones), supported event trigger types and the number of programs per task depend on the controller and software version.

#### Task properties

| Property | Meaning |
| --- | --- |
| Priority | 1 (highest) to 15 (lowest). A higher-priority task preempts a lower-priority task |
| Period | Time between starts of a periodic task |
| Watchdog | Maximum time from task start to task completion. If exceeded, the controller raises a major fault |
| Inhibit Task | Prevents the task and its programs from executing |
| Trigger and tag (event task) | The cause that starts the task |
| Execution time limit behavior | Whether the controller records overlaps and maximum scan time (visible in the Task Monitor) |

[Unverified] Typical defaults for a new periodic task are priority 10, period 10 ms and watchdog 500 ms. Check your version.

#### Priority and preemption

When two tasks are ready at the same time, the higher priority (lower number) runs first. When a higher-priority task becomes ready while a lower one is running, the lower one is paused and resumes later.

```mermaid
gantt
    title Preemption example (concept, not to scale)
    dateFormat  X
    axisFormat  %s
    section Periodic P5 every 10 units
    Run 1 :a1, 0, 2
    Run 2 :a2, 10, 12
    section Periodic P10 every 20 units
    Run 1 part A :b1, 2, 6
    Run 1 part B :b2, 12, 14
    section Continuous P15
    Scan part A :c1, 6, 10
    Scan part B :c2, 14, 20
```

In this sketch, the priority 5 task interrupts the priority 10 task at time 10, and the continuous task uses whatever time remains.

#### Periodic task timing

For a periodic task to hold its period, its execution time must stay below the period, including the time stolen by higher-priority tasks:

$$C_i + I_i \le T_i$$

where $C_i$ is the execution time of task $i$, $I_i$ is the interference from higher-priority tasks during one period, and $T_i$ is the period. A first-estimate indicator of total load for periodic tasks is:

$$U = \sum_{i} \frac{C_i}{T_i}$$

[Inference] This is a simplified estimate. It ignores the system overhead time slice, communication servicing, motion planning and multi-core distribution on newer controllers, and it does not by itself prove schedulability. Measure real execution times in the Task Monitor.

**Overlap.** If a periodic task is still running (or preempted) when its next trigger arrives, the controller counts an overlap. Overlaps signal that the period is too short for the work or that higher-priority tasks consume too much time.

#### The continuous task and system overhead

The continuous task does not have a period. Its scan time depends on its logic and on how often it is preempted. A configurable **system overhead time slice** reserves a share of controller time for communications and background services while the continuous task runs. [Unverified] A common default is 20 percent. Raising communication load (many HMIs, `MSG` instructions, I/O connections) lengthens the continuous task scan.

#### Event tasks

An event task runs when its trigger occurs, and it preempts lower-priority tasks. Examples include an `EVENT` instruction in another routine, a consumed tag arriving from a producer, or an I/O module event.

**Key Points**

- Use **periodic tasks** for anything whose timing matters, and the **continuous task** for non-critical work.
- Priority has meaning only relative to other tasks. Giving every task a high priority removes the benefit.
- An event task needs a bounded execution time and a trigger that cannot fire uncontrollably, or it can starve lower-priority tasks.
- The **watchdog** is a protection against runaway logic (for example an endless loop in Structured Text). It is not a timing guarantee for the period.
- Priorities of 1 to 3 are generally best reserved for time-critical system functions. [Unverified] Rockwell guidance for motion, safety and other specific tasks differs by feature, so follow the documentation for the feature you use.

---

### Programs

A **program** is the organizational unit that holds routines and program-scoped data.

| Aspect | Description |
| --- | --- |
| Scheduling | A program must be scheduled in a task to execute. Programs in the **Unscheduled Programs** folder exist but do not run |
| Order | Within a task, scheduled programs run in the order listed. The order can be changed by drag and drop |
| Main Routine | One routine designated as the entry point, executed when the program runs |
| Fault Routine | Optional routine that runs when a program-level instruction fault occurs |
| Program tags | Tags visible only to routines within this program |
| Parameters | Structured interface for passing data between programs. [Unverified] Available from specific software and firmware versions onward |
| Inhibit | Prevents the program from executing while leaving it in the task |

#### Program scope and naming

Because program tags are private, two programs can use the same tag name without conflict.

| Program | Program tag | Meaning |
| --- | --- | --- |
| `Filler` | `Fault` | Filler fault state |
| `Capper` | `Fault` | Capper fault state (a different memory location) |

If a program tag and a controller tag share a name, the program tag takes precedence inside that program. [Unverified] Confirm how your version displays and resolves this case, and avoid the situation by convention.

#### Program organization strategies

| Strategy | Programs correspond to | Good for |
| --- | --- | --- |
| By machine area | `Infeed`, `Filler`, `Capper`, `Outfeed` | Single machines with distinct sections |
| By function | `Safety_Handling`, `Motion`, `Alarms`, `HMI_Interface` | Cross-cutting concerns |
| By equipment type | `Conveyors`, `Pumps`, `Valves` | Large systems with many similar devices |
| Hybrid | Area programs plus shared function programs | Most real projects |

#### Passing data between programs

| Method | Description | Trade-off |
| --- | --- | --- |
| Controller-scoped tags | Any program reads and writes them | Simple, but hidden dependencies and name collisions grow with project size |
| Program parameters | Declared Input, Output or InOut interface on a program, with explicit connections | Clear interface, supports reuse. [Unverified] Requires a version that supports it |
| Add-On Instructions | Logic with a defined interface called from routines | Best for repeated equipment logic |
| Produced/consumed tags | Data exchange between controllers | Controller-to-controller only |

**Key Points**

- **Scheduling is what makes a program run.** A program in the Unscheduled folder is a frequent cause of "my logic does nothing".
- **Execution order matters.** If program `B` consumes a value written by program `A` in the same task, `A` should be listed first to avoid a one-scan delay.
- Keep **controller-scoped tags deliberate**, and keep internal state in program tags.
- A program can be scheduled in only one task at a time. [Unverified] Confirm for your version.

---

### Routines

A **routine** is the unit that contains executable logic.

#### Languages

| Language | Style | Typical use |
| --- | --- | --- |
| Ladder Diagram (LD) | Graphical rungs of contacts and coils | Discrete interlocks, simple sequencing, easy online troubleshooting |
| Function Block Diagram (FBD) | Blocks wired together | Analog processing, PID, signal flow |
| Structured Text (ST) | Text with `IF`, `CASE`, `FOR`, `WHILE` | Calculations, arrays, strings, algorithms |
| Sequential Function Chart (SFC) | Steps, transitions and actions | Sequential processes and batch-like sequences |

A single program can mix routines of different languages. [Unverified] Safety routines in the safety task support Ladder and Function Block Diagram only. Confirm for your controller.

#### Routine roles

| Role | Description |
| --- | --- |
| Main Routine | Called automatically when the program runs. Usually it calls subroutines |
| Subroutine | Called from another routine with `JSR` |
| Fault Routine | Runs if an instruction in the program causes a major fault. Optional |
| Prescan behavior | Routines (and AOI logic) execute once in a prescan phase when the controller moves from Program to Run mode. See the startup section |

#### Calling subroutines

The **`JSR` (Jump to Subroutine)** instruction transfers execution to another routine in the same program. Control returns to the instruction after `JSR` when the subroutine finishes (or when a `RET` instruction runs).

| Instruction | Purpose |
| --- | --- |
| `JSR` | Calls a routine, optionally with input parameters and return parameters |
| `SBR` | First instruction in a subroutine that receives input parameters |
| `RET` | Returns from a subroutine, optionally with return parameters |

**Example: A main routine that orchestrates subroutines (textual description)**

```text
Program "Filler"
  MainRoutine
    Rung 0: JSR  R_Inputs      // snapshot inputs
    Rung 1: JSR  R_Interlocks  // compute permissives
    Rung 2: JSR  R_Sequence    // state machine
    Rung 3: JSR  R_Motors      // call motor AOIs
    Rung 4: JSR  R_Outputs     // map results to outputs
    Rung 5: JSR  R_Alarms      // alarm bits
```

This **inputs, logic, outputs** order is a widely used convention. It gives the logic one consistent set of input values per execution.

**Example: Input snapshot routine (Structured Text)**

```st
// R_Inputs: copy asynchronously updated I/O into program tags once per execution
Start_PB    := Local:2:I.Data.0;
Stop_OK     := Local:2:I.Data.1;
Door_Closed := Local:2:I.Data.2;
Level_Raw   := Local:4:I.Ch0Data;
```

I/O modules send data at their own requested packet interval, independent of the task. A value read twice in one execution can therefore differ. Copying inputs once at the start gives later routines a stable snapshot. [Unverified] Whether the extra copy is justified depends on the application, since it costs a little memory and execution time.

**Example: Subroutine with parameters (Structured Text calling pattern)**

Calling routine (Ladder shown as text):

```text
JSR  R_Scale
     Input Par:   Level_Raw
                  4.0
     Return Par:  Level_m
```

Subroutine `R_Scale`:

```text
SBR  (Raw_In, Span_In)
  ...logic...
RET  (Result_Out)
```

```st
// Equivalent scaling math inside the subroutine body, as plain ST
// Raw count range 0..32767 assumed; verify the real module range.
Result_Out := (Raw_In * Span_In) / 32767.0;
```

[Unverified] The exact way `SBR`, `RET` and parameters are entered differs by language and version. Passing data through tags is also common and acceptable.

**Key Points**

- Keep routines **small and single-purpose**. They are easier to review, test and edit online.
- Online edits are made routine by routine. A smaller routine limits the effect of an edit.
- **Do not write the same output tag from several rungs or routines.** The last write in the execution wins, which makes behavior hard to predict.
- Recursion (a routine calling itself, directly or indirectly) is not supported in a useful way and risks stack problems. [Unverified] Check the documentation for call-depth limits on your controller.
- A routine called by `JSR` runs in the context of the calling program, so it sees that program's tags.

---

### Execution Model: Putting It Together

#### One task execution

```mermaid
flowchart TD
    A["Task trigger: time, event or continuous restart"] --> B["Task starts; watchdog timer begins"]
    B --> C["First scheduled program"]
    C --> D["Program Main Routine runs"]
    D --> E["JSR to subroutines as coded"]
    E --> F["Main Routine ends"]
    F --> G{"More scheduled programs?"}
    G -- "Yes" --> H["Next program in listed order"]
    H --> D
    G -- "No" --> I["Task ends; watchdog satisfied"]
    I --> J["Controller services outputs, communications and other tasks"]
```

#### Asynchronous I/O relative to tasks

Unlike controllers that copy all inputs at the start of the scan, Logix I/O modules update the controller's data at their **Requested Packet Interval (RPI)**, independent of task execution. Output tags written by logic are sent to the module at the output RPI (and, for some configurations, at the end of a task). A worst-case estimate for an input-to-output response in a periodic task is:

$$T_{resp,max} \approx T_{in,filter} + RPI_{in} + T_{task} + RPI_{out} + T_{out,delay}$$

where $T_{task}$ is the task period for a periodic task, or the continuous task scan time. [Inference] This is a general approximation. Backplane or network delays and controller loading add to it, so use the manufacturer's timing documentation for critical applications.

#### Startup and prescan

When the controller changes from Program mode to Run mode, it performs a **prescan** before normal execution. During prescan:

- Routines and Add-On Instruction logic run in a special initialization pass (an AOI's `Prescan` routine runs, if defined).
- Instructions that behave differently in prescan (for example some timers, counters and latching instructions) are initialized. Outputs are not driven by prescan logic.
- The `S:FS` style first-scan concept from older PLCs corresponds in Logix to prescan handling and to the **`S:FS`** status bit in the controller's `S` structure. [Unverified] Verify the exact status tag names and availability in your version.

**Key Points**

- Do not depend on a routine's logic having run in prescan to set outputs. Initialize required values explicitly, for example with a first-scan rung or an initialization routine triggered by the status bit.
- On power-up, the **Power-Up Handler** (if present and supported) runs when the controller powers up in Run mode, and the **Controller Fault Handler** runs on major faults not handled at program level. [Unverified] Availability varies by controller generation.

---

### Fault Handling

Logix has layers of fault handling that follow the hierarchy.

| Level | Routine | Runs when |
| --- | --- | --- |
| Program | Program Fault Routine | An instruction in that program causes a major fault |
| Controller | Controller Fault Handler | A major fault is not cleared by a program fault routine |
| Startup | Power-Up Handler | The controller powers up in Run mode (where supported) |

If no routine clears a major fault, the controller goes to a faulted state (in many cases stopping the program and setting outputs to their fault states).

**Typical causes of major faults related to this hierarchy.**

| Cause | Example |
| --- | --- |
| Watchdog expired | A task did not finish within its watchdog time. [Unverified] Commonly reported as Type 6, Code 1 |
| Array index out of range | Index tag larger than the array size |
| Instruction error | Divide by zero, invalid parameter |
| Missing routine or invalid JSR | A `JSR` references a routine that does not exist |
| I/O connection failure | A module configured to fault the controller on connection loss. [Unverified] Commonly Type 3 |

**Example: Program fault routine (Structured Text concept)**

```st
// Program Fault Routine: handle only faults you understand
// GSV/SSV read and write fault information (instruction usage varies by version)
// Pseudocode for the pattern:
//   Read the fault type and code of this program
//   IF it is a known, recoverable code THEN
//      record the event in a log tag
//      clear the fault
//   END_IF;
//   Leave all other faults uncleared so the controller faults visibly.
```

[Unverified] Clearing faults requires the appropriate `GSV`/`SSV` instructions and fault object attributes. Follow the documentation, and test thoroughly.

**Key Points**

- A fault routine that clears every fault hides real problems. Clear only specific, understood, safe-to-ignore faults.
- Log what was cleared so maintenance can see it.
- Faults in a safety application have separate, stricter handling. Do not attempt to clear safety faults with standard logic.

---

### Safety Task (GuardLogix)

On GuardLogix and Compact GuardLogix controllers, the hierarchy gains one special task.

| Aspect | Description |
| --- | --- |
| Safety task | A periodic task reserved for safety logic. [Unverified] Only one per controller, and always periodic |
| Safety programs | Contain safety routines and safety tags |
| Safety routines | Written in Ladder or Function Block Diagram using certified safety instructions |
| Safety tags | Only safety logic writes them. Standard logic reads them through safety tag mapping |
| Safety signature and lock | The signature identifies the safety application. Locking prevents unauthorized change |
| Timing | The safety task period and watchdog contribute to the safety reaction time |

```text
Tasks
 ├─ MainTask (continuous)           → standard programs
 ├─ Periodic tasks                  → standard programs
 └─ SafetyTask (periodic, safety)   → safety program(s)
       └─ SafetyProgram
            ├─ Safety Tags
            └─ Safety Routines (LD / FBD)
```

**Key Points**

- Keep safety logic in the safety task, and operational logic in standard tasks.
- Standard logic must never be the only barrier against a hazard.
- After any change to safety logic, re-validate affected functions and record the new safety signature.

---

### Worked Example: Task Plan for a Packaging Machine

**Requirement.** A machine has an infeed conveyor, a filler with a servo axis, a capper, an HMI and diagnostics. The filler sequence needs consistent timing. Other logic is less time-critical.

#### Step 1: Choose the tasks

| Task | Type | Period | Priority | Programs (in order) |
| --- | --- | --- | --- | --- |
| `Motion_Task` | Periodic | Aligned with the motion group's coarse update period | 5 | `Filler_Motion` |
| `Control_Task` | Periodic | 20 ms | 10 | `Infeed`, `Filler`, `Capper`, `Alarms` |
| `MainTask` | Continuous | n/a | 15 | `Diagnostics`, `HMI_Interface` |

[Unverified] Motion planning has its own timing rules and recommended priorities. Follow the motion documentation.

#### Step 2: Estimate load (first pass)

Suppose measured worst-case execution times are 1.2 ms for `Motion_Task` (period 5 ms) and 4 ms for `Control_Task` (period 20 ms):

$$U = \frac{1.2}{5} + \frac{4}{20} = 0.24 + 0.20 = 0.44$$

So the two periodic tasks together use about 44 percent of the controller time on this simplified model, leaving the rest for the continuous task, communications and the system overhead time slice.

Check that the lower-priority periodic task still fits in its period, accounting for interference from the higher-priority task. The high-priority task can run up to $\lceil 20/5 \rceil = 4$ times during one 20 ms period:

$$C_{ctl} + 4 \cdot C_{mot} = 4 + 4 \times 1.2 = 8.8\ \text{ms} \le 20\ \text{ms}$$

So `Control_Task` completes within its period in this estimate. [Inference] This is a worst-case style estimate that ignores communication servicing and controller overhead. Confirm with the Task Monitor on the real controller.

#### Step 3: Set watchdogs

| Task | Period | Watchdog (example) | Reasoning |
| --- | --- | --- | --- |
| `Motion_Task` | 5 ms | 5 to 10 ms | Should finish well within its period. A longer watchdog hides problems |
| `Control_Task` | 20 ms | 40 ms | Allows for preemption by `Motion_Task` while still catching runaway logic |
| `MainTask` | n/a | 500 ms | Continuous scan with communication load |

[Unverified] These values are illustrative. Select them from measured execution times and your application's tolerance.

#### Step 4: Structure the programs and routines

```text
Control_Task
 ├─ Infeed
 │   ├─ MainRoutine   (JSR to the routines below)
 │   ├─ R_Inputs
 │   ├─ R_Interlocks
 │   ├─ R_Motors
 │   └─ R_Outputs
 ├─ Filler
 │   ├─ MainRoutine
 │   ├─ R_Inputs, R_Sequence, R_Motors, R_Outputs
 ├─ Capper
 │   └─ ...
 └─ Alarms
     └─ MainRoutine
Motion_Task
 └─ Filler_Motion
     ├─ MainRoutine
     └─ R_AxisControl
MainTask
 ├─ Diagnostics
 └─ HMI_Interface
```

#### Step 5: Write a routine

A sequence routine for the capper written as a state machine in Structured Text:

```st
// Capper.R_Sequence  (program-scoped tags: State, Cap_Timer, etc.)
CASE State OF
    0:  // Idle
        Cap_Run := 0;
        IF Bottle_Present AND Interlock_OK THEN
            State := 10;
        END_IF;

    10: // Apply cap
        Cap_Run := 1;
        Cap_Timer.PRE := 1500;          // ms
        Cap_Timer.TimerEnable := 1;
        IF Cap_Timer.DN THEN
            Cap_Timer.TimerEnable := 0;
            State := 20;
        END_IF;

    20: // Release
        Cap_Run := 0;
        IF NOT Bottle_Present THEN
            State := 0;
        END_IF;

    ELSE
        State := 0;                     // safe default for an undefined state
END_CASE;

// Any interlock loss returns the sequence to idle
IF NOT Interlock_OK THEN
    State := 0;
    Cap_Run := 0;
END_IF;
```

[Unverified] Timer handling differs between `TON` instructions and structure-member manipulation. The `TimerEnable` pattern shown is illustrative, and a `TON` instruction in a ladder or ST call is the normal approach. Use your standard.

#### Step 6: Verify on the controller

1. **Verify** the project and resolve errors.
2. **Download** with the controller in Program mode, then go to Run mode.
3. Open the **Task Monitor** and read each task's execution time, maximum time and overlap count.
4. Confirm that **no overlaps** occur and that execution times sit well below the periods.
5. Check **Major and Minor Faults** in Controller Properties.
6. Archive the project with a revision note.

**Output**

| Check | Expected result |
| --- | --- |
| `Motion_Task` | Maximum execution time clearly below 5 ms, zero overlaps |
| `Control_Task` | Maximum execution time clearly below 20 ms, zero overlaps |
| `MainTask` | Scan time stable, communications healthy |
| Faults | No major faults, minor faults explained |

---

### Choosing the Right Task Type

```mermaid
flowchart TD
    A["New piece of logic"] --> B{"Must it run at a consistent time interval?"}
    B -- "Yes" --> P["Periodic task. Set period, priority and watchdog from measured timing"]
    B -- "No" --> C{"Must it react immediately to a specific event?"}
    C -- "Yes" --> E["Event task. Bound execution time, control the trigger rate"]
    C -- "No" --> D["Continuous task. Background and general sequencing"]
    P --> F{"Safety function?"}
    E --> F
    D --> F
    F -- "Yes" --> S["GuardLogix safety task with safety routines"]
    F -- "No" --> G["Standard task as selected"]
```

| Requirement | Suggested task type | Reason |
| --- | --- | --- |
| PID loop with a fixed sample time | Periodic | Integral and derivative terms depend on a constant sample time |
| Servo or motion-related logic | Periodic (aligned with the motion group) | The motion planner needs consistent updates |
| Fast response to a specific input | Event | Runs immediately on the trigger |
| Machine sequencing, interlocks | Periodic (20 to 100 ms) or continuous | Timing is less strict, and a fixed period gives predictable behavior |
| HMI data preparation, diagnostics, logging | Continuous | Background work with no timing requirement |
| Safety function | Safety task | Certified execution and safety reaction time |

---

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Logic does nothing | Program unscheduled, task or program inhibited, no main routine set, controller in Program mode | Check the Controller Organizer: the program must be under a task. Check inhibit flags, main routine assignment and controller mode |
| Periodic task overlaps | Execution time longer than period, interference from higher-priority tasks | Task Monitor: read execution time and maximum time. Lengthen the period, simplify logic, split work or revise priorities |
| Watchdog major fault | Endless loop, very long loop in ST, heavy preemption, watchdog set too short | Read fault type and code. Inspect loops. Compare watchdog to measured maximum time |
| Continuous task very slow | High communication load, large system overhead share, heavy logic, many preemptions | Review overhead time slice, `MSG` traffic, HMI polling and the periodic task load |
| Value one scan late | Producer program listed after the consumer program | Reorder the programs, or use parameters and defined data flow |
| Output changes erratically | Same tag written in several places | Cross Reference the tag, and consolidate writes |
| Input changes mid-execution | Asynchronous I/O update | Copy the input to a program tag at the start of the program |
| Major fault from an instruction | Array index out of range, divide by zero, JSR to a missing routine | Read the fault type and code, use the fault routine for diagnosis, correct the logic |
| Event task never runs | Trigger not configured, trigger tag never changes, task inhibited | Check the trigger definition and the task's inhibit status |
| Event task starves other work | Trigger fires too often, execution time too long | Limit the trigger rate, shorten the logic, review priority |
| Online edit has unexpected effect | Edit made in a routine that other programs depend on, test not performed | Use a pending-edit workflow, test on a spare system, review Cross Reference first |

**Useful tools in Studio 5000.**

| Tool | Use |
| --- | --- |
| Task Monitor (Controller Properties) | Execution time, maximum time, overlap count, rate |
| Cross Reference | All places a tag or routine is used |
| Controller Properties, Major / Minor Faults | Fault type, code, time and information |
| Controller Organizer | Visual check of task, program and routine placement |
| Verify | Compile check before download |
| Compare | Online versus offline comparison |

---

### Best Practices and Common Pitfalls

**Best practices**

- Plan the task structure **before writing logic**. Decide which functions need timing guarantees and which do not.
- Use **as few tasks as the application needs**. Each additional task adds scheduling interaction and complexity.
- Assign **priorities deliberately** so that faster, more critical tasks have higher priority, and document the plan.
- Set **periods and watchdogs from measured execution times** with a margin, and recheck after logic changes.
- Organize programs **by machine area or function**, and order them so that producers run before consumers.
- Keep **routines small and single-purpose**, with a consistent main routine pattern (inputs, logic, outputs).
- Use **program-scoped tags** for internal state and controller-scoped tags only for shared data.
- Use **Add-On Instructions** for repeated equipment logic rather than copying routines.
- Handle faults **selectively** and visibly.
- For safety, keep **safety logic in the safety task**, and validate every change.

**Common pitfalls**

- Leaving programs in the **Unscheduled** folder.
- Giving every periodic task a short period and a high priority, which starves lower-priority work and communications.
- Setting a watchdog so long that it never catches a problem, or so short that it faults during normal preemption.
- Putting all logic in one program or one huge routine.
- Writing the same tag from several routines.
- Assuming an input stays constant throughout a program execution.
- Using long `FOR` or `WHILE` loops in Structured Text without bounding their iteration count.
- Clearing all faults in a fault routine.
- Ignoring the execution order of programs when data flows between them.
- Moving a program between tasks without rechecking timing and data flow.

---

### Checkpoints

Answer these before moving on.

1. What question does each level (task, program, routine) answer?
2. Which task type can exist only once per controller, and which task type is best for a PID loop?
3. What must be true for a routine's logic to execute?
4. A periodic task has a 20 ms period, 4 ms execution time, and a higher-priority task of 1.2 ms runs every 5 ms. Estimate the worst-case time for the lower-priority task to complete one execution.
5. Why can two programs each have a tag named `Fault`?
6. Why is copying inputs into program tags at the start of a program sometimes useful?
7. What does a task watchdog protect against, and what happens when it expires?

**Checkpoint Answers**

1. A task answers *when* code runs. A program answers *which group* of logic and data it belongs to. A routine answers *what exactly* the code does.
2. The continuous task can exist only once per controller. A periodic task is best for a PID loop, because the loop needs a constant sample time.
3. The routine must be the main routine of a program (or be called by `JSR` from one), the program must be scheduled in a task, and neither the program nor the task may be inhibited. The controller must also be in Run mode.
4. Within one 20 ms period, the higher-priority task can run $\lceil 20/5 \rceil = 4$ times, so the worst-case estimate is $4 + 4 \times 1.2 = 8.8$ ms. This is a simplified estimate that excludes communication servicing and overhead.
5. Program tags are scoped to their own program, so each program has its own namespace and its own memory location for each name.
6. I/O modules update the controller asynchronously at their RPI, so a tag read twice in one execution can have two values. Copying it once at the start gives all later logic a consistent value.
7. The watchdog catches a task that takes too long to complete, for example because of an endless loop or excessive preemption. When it expires, the controller raises a major fault.

---

**Conclusion**

Logix execution is organized as a three-level hierarchy. Tasks decide when code runs through their type, priority, period and watchdog. Programs group logic and private data, and run in listed order inside the task that schedules them. Routines hold the logic in the language that suits the job and call each other with `JSR`. Good designs use periodic tasks for timing-sensitive work, a continuous task for background work, small single-purpose routines, deliberate data scope and measured timing. They handle faults selectively, and they keep safety logic in the dedicated safety task with its own validation and change control.

**Related Topics**

- Task Monitor analysis and execution-time measurement
- Event task triggers: `EVENT` instruction, consumed tags, motion events and module input events
- Add-On Instructions: interface design, prescan and `EnableInFalse` logic
- Program parameters and structured program interfaces
- Structured Text programming patterns: state machines, loops with bounded iteration and arrays
- Sequential Function Chart design and execution
- `GSV` and `SSV` instructions for reading and setting system and fault attributes
- I/O RPI planning, connection budgeting and the system overhead time slice
- Motion groups, coarse update periods and task alignment
- GuardLogix safety task design, safety reaction time and safety signature management
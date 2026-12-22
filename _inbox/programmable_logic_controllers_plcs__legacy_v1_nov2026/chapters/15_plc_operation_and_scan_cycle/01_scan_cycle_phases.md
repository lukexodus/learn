## Scan Cycle Phases


### Overview

A **scan cycle** (also called a program scan or PLC scan) is the repeating sequence of operations a PLC's CPU performs while in RUN mode. Each pass reads the field inputs, executes the user program, services communications, writes the outputs, and performs internal housekeeping and diagnostics. The PLC repeats this sequence continuously, and the time one full pass takes is the **scan time** (or cycle time).

The scan cycle is what makes a PLC a **deterministic, cyclic** controller. Program logic is not event-driven by default. It is re-evaluated from the first instruction to the last every cycle, using a consistent snapshot of the inputs. Understanding the phases explains why outputs lag inputs, why a fast pulse can be missed, why instruction order matters, and why a long program can degrade control.

**Key Points**

- The scan cycle has four classic phases: **input scan (input image update)**, **program scan (logic execution)**, **output scan (output image update)**, and **housekeeping (communications and diagnostics)**. Different vendors reorder, split, or rename them.
- The program works on a **process image** (a memory copy of the I/O), not on the physical terminals directly, unless an immediate instruction is used.
- Total scan time is the sum of the phase times, and it is variable (it depends on which branches execute) unless the CPU fixes the cycle time.
- A watchdog timer detects a scan that runs too long and puts the CPU into a fault state.
- Interrupts, periodic tasks, and immediate I/O instructions let time-critical work run outside the normal scan order.
- Phase order, naming, timing, process-image behavior, and watchdog handling vary by vendor, CPU model, firmware, and engineering-software version. Always verify against the CPU manual.

### The Classic Scan Cycle

(svg_diagram) The four phases repeat continuously while the CPU is in RUN mode.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 330" width="860" height="330" role="img">
<title>PLC Scan Cycle Phases (svg_diagram)</title>
<rect x="0" y="0" width="860" height="330" fill="#ffffff" />
<text x="430" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">PLC Scan Cycle Phases (svg_diagram)</text>
<rect x="30" y="110" width="170" height="90" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="115" y="140" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">1. Input scan</text>
<text x="115" y="160" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">copy field inputs</text>
<text x="115" y="176" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">into input image</text>
<line x1="200" y1="155" x2="250" y2="155" stroke="#111111" stroke-width="3" />
<polygon points="250,149 262,155 250,161" fill="#111111" />
<rect x="262" y="110" width="170" height="90" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="347" y="140" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">2. Program scan</text>
<text x="347" y="160" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">execute logic using</text>
<text x="347" y="176" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">the process images</text>
<line x1="432" y1="155" x2="482" y2="155" stroke="#111111" stroke-width="3" />
<polygon points="482,149 494,155 482,161" fill="#111111" />
<rect x="494" y="110" width="170" height="90" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="579" y="140" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">3. Output scan</text>
<text x="579" y="160" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">copy output image</text>
<text x="579" y="176" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">to field outputs</text>
<line x1="664" y1="155" x2="714" y2="155" stroke="#111111" stroke-width="3" />
<polygon points="714,149 726,155 714,161" fill="#111111" />
<rect x="690" y="215" width="150" height="80" rx="6" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="765" y="245" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">4. Housekeeping</text>
<text x="765" y="265" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">communications,</text>
<text x="765" y="281" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">diagnostics, watchdog</text>
<line x1="765" y1="200" x2="765" y2="215" stroke="#111111" stroke-width="3" />
<line x1="690" y1="255" x2="115" y2="255" stroke="#111111" stroke-width="3" />
<line x1="115" y1="255" x2="115" y2="200" stroke="#111111" stroke-width="3" />
<polygon points="109,212 115,200 121,212" fill="#111111" />
<text x="400" y="248" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">repeat while in RUN mode</text>
</svg>

```mermaid
flowchart TD
    A["Power-up or STOP to RUN transition"] --> B["Startup: initialize memory, run startup logic"]
    B --> C["Phase 1: Input scan, field inputs to input image"]
    C --> D["Phase 2: Program scan, execute logic top to bottom"]
    D --> E["Phase 3: Output scan, output image to field outputs"]
    E --> F["Phase 4: Housekeeping, communications and diagnostics"]
    F --> G{"Watchdog OK and mode still RUN?"}
    G -- "Yes" --> C
    G -- "No, fault" --> H["CPU fault or STOP, outputs go to configured fault state"]
```

### Phase 0: Startup and Mode Transitions

Before the first scan after power-up or a STOP-to-RUN change, the CPU performs one-time actions:

- **Self-tests** of memory, firmware, and hardware.
- **Hardware configuration check** (compare configured and installed modules).
- **Memory initialization**, which depends on the startup type (see below).
- **Startup logic** (for example a first-scan bit or a startup organization block) that sets initial values.
- **Output handling:** outputs stay at the safe or configured value until the first output update.

| Startup type | Typical behavior |
| --- | --- |
| Cold start | Non-retentive data and the process image are cleared to defaults, and the program starts from the beginning |
| Warm start | Retentive data is kept, non-retentive data is reset, and the program restarts from the beginning |
| Hot start / resume | Execution continues where it stopped (only on some CPUs) |

Terms differ between vendors. Check the CPU manual for what is retained and what is cleared.

Many platforms provide a **first-scan flag** (a bit that is TRUE only during the first scan) that is used to initialize values.

### Phase 1: Input Scan (Input Image Update)

The CPU reads the physical input modules and copies the signal states into the **input process image** (also called the input image table or process image input, PII).

**Purpose and behavior**

- The program sees a **frozen snapshot** of the inputs. If a field input changes during the program scan, the program does not see the change until the next input scan.
- Using a snapshot keeps logic consistent. If the same input appears in several rungs, it has the same value in all of them within that scan.
- Input modules may apply their own **input filter** (for example 0.1 to 10 ms), which adds delay before the CPU sees the change.
- For remote I/O on a fieldbus, the CPU copies the latest data that the network has delivered. The network update runs asynchronously to the scan, so the data can be one or more network cycles old.

**Example**

A pushbutton wired to an input closes 2 ms after the input scan has finished and the program scan has just started. The program does not see the closure during this scan. The new state enters the input image at the start of the next scan.

#### Bypassing the Image: Immediate Inputs

Most PLCs provide an **immediate input** instruction (or direct I/O access), which reads the physical input at the moment of execution rather than using the image. It is used for fast inputs, but it uses extra time per call and can make logic inconsistent if the same input is read at different instants in one scan. Immediate instructions are typically limited to local I/O or specific modules [vendor-specific].

### Phase 2: Program Scan (Logic Execution)

The CPU executes the user program instruction by instruction, in the order in which the program is organized.

**Characteristics**

- **Order of execution:** within a routine, ladder rungs execute top to bottom and left to right, and structured text executes statement by statement. Across routines, the order is set by the task and program organization (main routine and subroutine calls, organization blocks, or program organization units called from a main program).
- **Results are written to memory and to the output image,** not to the physical outputs. The output image holds the value of the last write during the scan.
- **Last write wins:** if an output coil or assignment appears more than once, the last execution in the scan determines the output image value. Duplicate outputs are a common programming error.
- **Internal memory changes take effect immediately.** An internal bit or variable written in one rung is visible to the rungs below it in the same scan. A rung above it sees the new value only in the next scan.

**Example: Instruction Order**

Two rungs, with `A` an internal bit and `B` an output:

```plaintext
Rung 1:  IF Start THEN  A := TRUE;
Rung 2:  B := A;
```

If `Start` becomes TRUE, `B` follows in the **same scan**, since Rung 2 executes after Rung 1. If the rungs were reversed (`B := A` first, then `A := TRUE`), `B` would follow one scan later.

(svg_diagram) Order dependence within a scan:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 220" width="800" height="220" role="img">
<title>Instruction Order Affects Update Timing (svg_diagram)</title>
<rect x="0" y="0" width="800" height="220" fill="#ffffff" />
<text x="400" y="24" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Instruction Order Affects Update Timing (svg_diagram)</text>
<rect x="30" y="50" width="340" height="140" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="200" y="76" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">Order 1: A set first, then B := A</text>
<text x="200" y="110" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Scan N: Start = TRUE</text>
<text x="200" y="132" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">A becomes TRUE, then B := A reads TRUE</text>
<text x="200" y="160" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">B changes in the same scan</text>
<rect x="430" y="50" width="340" height="140" rx="6" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="600" y="76" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">Order 2: B := A first, then A set</text>
<text x="600" y="110" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Scan N: B := A reads old A (FALSE)</text>
<text x="600" y="132" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">then A becomes TRUE</text>
<text x="600" y="160" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">B changes one scan later</text>
</svg>

**Example: Structured Text Showing Scan Effects**

```pascal
PROGRAM ScanDemo
VAR
    StartPB     : BOOL;   // mapped to a physical input (via input image)
    Run         : BOOL;   // internal latch
    Motor       : BOOL;   // mapped to a physical output (via output image)
    ScanCount   : UDINT;
    FirstScan   : BOOL := TRUE;
END_VAR

IF FirstScan THEN
    Run       := FALSE;
    ScanCount := 0;
    FirstScan := FALSE;
END_IF;

ScanCount := ScanCount + 1;       // increments once per scan of this program

// Latching logic: evaluated top to bottom every scan
IF StartPB THEN
    Run := TRUE;
END_IF;

Motor := Run;                      // written to the output image, not yet to the terminal
END_PROGRAM
```

The physical `Motor` output changes only during the output scan that follows this program scan. Platforms differ in how the first-scan flag is provided, and the `FirstScan := TRUE` initialization shown is a common pattern that depends on how the runtime initializes variables.

#### Program Scan Time

The program scan time depends on:

- The number and type of instructions (simple bit logic is fast, floating-point math, string handling, and data moves are slower).
- Which branches execute (conditional jumps, subroutine calls, and loops change the executed length from scan to scan).
- CPU speed and architecture.

Many manufacturers publish instruction execution times (for example in microseconds per 1000 bit instructions, or per instruction type), which allow an estimate:

$$T_{prog} \approx \sum_{i} n_i \cdot t_i$$

where $n_i$ is the number of executions of instruction type $i$ in the scan and $t_i$ is its execution time.

**Example**

| Instruction type | Count executed | Time each (assumed) | Subtotal |
| --- | --- | --- | --- |
| Bit logic | 4000 | 0.05 µs | 200 µs |
| Integer math/compare | 600 | 0.2 µs | 120 µs |
| Floating-point math | 150 | 1.0 µs | 150 µs |
| Data move/copy (words) | 400 | 0.3 µs | 120 µs |
| Function/function block calls | 80 | 2.0 µs | 160 µs |

$$T_{prog} \approx 200 + 120 + 150 + 120 + 160 = 750\ \mu\text{s} = 0.75\ \text{ms}$$

The instruction times are assumed for illustration. Use the CPU manual's data for a real estimate, and measure on the actual CPU.

### Phase 3: Output Scan (Output Image Update)

At the end of the program scan, the CPU copies the **output process image** to the physical output modules, which then energize or de-energize the field devices.

**Behavior**

- The outputs change **once per scan** (at the output update), regardless of how many times the program changed the output image during the scan. Brief intermediate states of an output in the program do not appear at the terminals.
- Output modules have their own delay. Relay outputs take several milliseconds to switch, and transistor outputs react in microseconds to about a millisecond.
- For remote I/O, the CPU writes the data to the network interface, and the network delivers it to the remote module asynchronously. The physical output changes later by the network cycle plus the module's own delay.
- Outputs may be held at their last state, forced off, or set to a substitute value when the CPU stops, depending on configuration.

**Example**

An output is set TRUE in rung 5 and reset FALSE in rung 40 in the same scan. At the end of the scan, the image is FALSE, and the physical output never turns ON. This is a design error when the intent was a pulse.

#### Immediate Outputs

An **immediate output** instruction writes to the physical output at the moment it executes (and usually updates the image). It is used for fast response or to avoid waiting for the end of the scan. Availability and restrictions are vendor-specific.

### Phase 4: Housekeeping (Communications and Diagnostics)

The CPU also performs internal tasks that are not part of the user program. They may occur at the end of the scan, be interleaved, or run on a separate processor or time slice.

| Task | Description |
| --- | --- |
| Communication servicing | Handles requests from HMIs, SCADA, programming tools, and other PLCs, and updates data in the communication interfaces |
| Network and fieldbus updates | Exchanges process data with I/O networks (may run asynchronously from the scan) |
| Self-diagnostics | Checks the CPU, memory, power supply, battery, and I/O modules |
| Timer and counter housekeeping | Updates system clocks, timer bases, and calendar |
| Online edits and downloads | Processes program changes made online |
| Memory management | Handles retentive memory and file operations |
| Watchdog reset | Retriggers the scan-time watchdog |

**Communications time slice:** many CPUs reserve a configurable percentage of the cycle for communications, or let the communications task run in the background at a lower priority. A higher communications share increases the scan time, but gives faster response to HMIs and tools.

$$T_{comm} = f_{comm} \cdot T_{scan}$$

[The relationship is simplified. Actual implementations vary, for example as a fixed time slice or a percentage of the total.]

### Scan Time

The total scan time is approximately:

$$T_{scan} = T_{input} + T_{prog} + T_{output} + T_{overhead}$$

where $T_{overhead}$ includes communications servicing, diagnostics, and housekeeping.

**Example**

- $T_{input} = 0.2\ \text{ms}$ (read local and network input data)
- $T_{prog} = 0.75\ \text{ms}$ (from the earlier estimate)
- $T_{output} = 0.2\ \text{ms}$
- $T_{overhead} = 0.5\ \text{ms}$ (communications and diagnostics)

$$T_{scan} = 0.2 + 0.75 + 0.2 + 0.5 = 1.65\ \text{ms}$$

#### Free-Running and Fixed-Cycle Modes

| Mode | Behavior | Notes |
| --- | --- | --- |
| Free-running (continuous) | The next scan starts immediately after the previous one | Scan time varies with the program path, so jitter is present |
| Fixed cycle / periodic task | The scan starts at fixed intervals (for example every 10 ms), and the CPU waits if it finishes early | Gives a repeatable sample time for control loops; the scan must always complete within the period |

If a fixed-cycle scan takes longer than its period, the CPU reports an **overrun** (a "scan overrun" or "cycle time exceeded" condition), and the response is configurable, for example continue and set a flag, or fault.

#### Scan Time Statistics

CPUs maintain system values for the **last**, **minimum**, and **maximum** scan time. The **maximum** scan time is the most relevant for worst-case timing analysis.

### Input-to-Output Response Time

The time between a change at an input terminal and the corresponding change at an output terminal depends on where the change falls within the scan.

$$T_{resp,min} = T_{in,delay} + T_{prog} + T_{out,delay}$$

This best case occurs when the input changes just before the input scan.

$$T_{resp,max} = T_{in,delay} + 2\,T_{scan} + T_{out,delay}$$

The worst case occurs when the input changes just after the input scan. The change waits one full scan for the next input scan, then the program runs, and the output is written at the end of that scan. [A common conservative formula. Some references use $T_{in,delay} + T_{scan} + T_{prog} + T_{out,delay}$ for the case with the input image update at the start of the scan. The factor of two is a safe upper bound.]

**Example**

- Input filter delay: 3 ms
- Scan time (maximum): 20 ms
- Output delay (relay): 10 ms

$$T_{resp,max} = 3 + 2\cdot20 + 10 = 53\ \text{ms}$$

If the application requires a response within 30 ms, this configuration is not acceptable. Options include shortening the scan, reducing the input filter, using a transistor output, using immediate I/O, or using a hardware interrupt or a dedicated fast module.

(svg_diagram) Timeline showing worst-case response:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 280" width="900" height="280" role="img">
<title>Worst-Case Input to Output Response (svg_diagram)</title>
<rect x="0" y="0" width="900" height="280" fill="#ffffff" />
<text x="450" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Worst-Case Input to Output Response (svg_diagram)</text>
<line x1="40" y1="150" x2="860" y2="150" stroke="#111111" stroke-width="2" />
<rect x="40" y="110" width="60" height="40" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="70" y="135" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Input</text>
<rect x="100" y="110" width="180" height="40" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="190" y="135" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Program (scan N)</text>
<rect x="280" y="110" width="60" height="40" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="310" y="135" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Output</text>
<rect x="340" y="110" width="100" height="40" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="390" y="135" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Housekeeping</text>
<rect x="440" y="110" width="60" height="40" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="470" y="135" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Input</text>
<rect x="500" y="110" width="180" height="40" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="590" y="135" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Program (scan N+1)</text>
<rect x="680" y="110" width="60" height="40" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="710" y="135" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Output</text>
<line x1="102" y1="215" x2="102" y2="160" stroke="#991b1b" stroke-width="3" />
<polygon points="96,170 102,158 108,170" fill="#991b1b" />
<text x="102" y="235" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Field input changes just</text>
<text x="102" y="249" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">after the input scan</text>
<line x1="740" y1="215" x2="740" y2="160" stroke="#166534" stroke-width="3" />
<polygon points="734,170 740,158 746,170" fill="#166534" />
<text x="740" y="235" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Output terminal</text>
<text x="740" y="249" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">changes here</text>
</svg>

### The Watchdog Timer

The **watchdog timer** monitors the scan time. It is reset at the end of each scan (or during housekeeping). If the scan takes longer than the **watchdog time**, the CPU assumes a program or hardware failure (for example an infinite loop) and goes to a fault state or STOP, and outputs go to their configured fault state.

| Setting | Typical guidance |
| --- | --- |
| Watchdog time | Set above the worst-case scan time with margin, for example 2 to 5 times the maximum measured scan time [common practice; many CPUs default to values such as 100 ms to 500 ms] |
| Reaction | CPU fault, STOP, or a configured fault routine |
| Resetting inside long loops | Some CPUs have an instruction to retrigger the watchdog, which should be used carefully |

A very long scan can occur from loops with large iteration counts, large array operations, string processing, or heavy communications. Loops in PLC code should have a fixed, bounded count.

**Example**

A `WHILE` loop waits for a condition that never becomes true, because it depends on an input that only updates at the next input scan. The program stays in the loop, the input image never updates, and the watchdog trips. **A program should never wait in a loop for an input change.** Use state variables and let the scan repeat instead.

### Beyond the Classic Cycle: Tasks, Interrupts, and Priorities

Modern PLCs run more than one program path with defined priorities.

| Mechanism | Description | Typical use |
| --- | --- | --- |
| Continuous / cyclic task | Runs in the normal scan, free-running | Main program logic |
| Periodic (time-driven) task | Executes at a fixed interval, preempting lower-priority tasks | Control loops, sampling, motion |
| Event (interrupt) task | Executes on a hardware or software event, such as an input edge, a counter compare, or a fault | Fast response, capture, safety fault handling |
| Startup task | Runs once at transition to RUN | Initialization |
| Fault / error handler | Runs when a fault occurs (for example an I/O access error or scan overrun) | Fault reaction without a CPU stop |
| Background task | Runs at the lowest priority in spare time | Logging, non-critical computation |

Tasks have **priorities**. A higher-priority task can interrupt a lower-priority one, which then resumes after it finishes. Preemption makes the scan time of the lower-priority task longer and variable. This is called **jitter**.

#### Process Image Partitions

Many CPUs divide the process image into **partitions**, each tied to a particular task, so that each task has its own input and output update. A fast periodic task can then update its own I/O at its own rate, without waiting for the main scan. Data shared between tasks must be protected, because a higher-priority task can interrupt a lower-priority one in the middle of reading or writing multi-word data (for example a 32-bit value), which results in an inconsistent value (data tearing).

**Example**

A 10 ms periodic task and a 50 ms cyclic task share a 32-bit position value. If the 50 ms task reads the value as two 16-bit words and the 10 ms task updates the value between the two reads, the 50 ms task gets one old word and one new word. The remedies include atomic or consistent-copy instructions, interrupt disabling during the copy, or a handshake [platform-specific].

```mermaid
flowchart LR
    A["High priority: event task on input edge"] --> B["Preempts lower priority tasks"]
    C["Medium priority: 10 ms periodic task"] --> B
    D["Low priority: cyclic main task with own I/O update"] --> E["Delayed by higher priority tasks"]
    B --> E
    F["Background: logging and housekeeping"] --> G["Runs in spare time only"]
```

### Vendor Variations

The four-phase model is a simplification. Real controllers differ.

| Aspect | Variation |
| --- | --- |
| Input update | Some CPUs update inputs at the start of each task rather than once per scan |
| Output update | Some write outputs at the end of each task, or only at the end of the whole scan |
| Process image | Some CPUs support direct access to I/O or have no separate image for some modules |
| Communications | Some use a time slice in the scan, others run communications on a separate processor or at lower priority |
| Order of phases | Housekeeping may come at the start or the end |
| Scan model | Soft PLCs and PC-based controllers run the scan as a real-time task alongside an operating system, and jitter depends on the operating system and runtime configuration |
| Multi-core CPUs | Tasks can run in parallel on different cores [vendor-specific] |
| Network I/O | In modern systems the I/O network cycle often runs asynchronously, and synchronous or isochronous modes can tie the network cycle to the task cycle |

**Examples of common platform behaviors** (verify in the vendor documentation):

- A Siemens S7-style CPU updates the process image of inputs before the cyclic program and writes the process image of outputs after it, and it provides separate organization blocks for startup, cyclic, time-driven, and event-driven execution.
- A Rockwell Logix-style controller organizes work into tasks (continuous, periodic, event), updates I/O on a configured schedule (the Requested Packet Interval for network I/O), and provides immediate output instructions for local outputs.
- IEC 61131-3-based runtimes (for example CODESYS-based controllers) run tasks with priorities and intervals, and each task can have an assigned I/O update behavior.

### Practical Consequences

#### Pulse Detection Limits

An input pulse shorter than the combined input filter and scan time can be missed. For a pulse of width $t_p$ to be reliably seen by the program, in the worst case:

$$t_p > T_{scan} + T_{in,filter}$$

**Example**

With a 20 ms scan time and a 3 ms input filter, pulses shorter than about 23 ms may be missed. A sensor producing 5 ms pulses needs a high-speed counter, a latching input, a hardware interrupt, or a shorter scan.

#### One-Shot (Edge) Instructions

Rising-edge and falling-edge detection compares the present scan's value with the previous scan's value. The edge is therefore detected in a scan only if the signal changed between two consecutive input scans.

```pascal
FUNCTION_BLOCK FB_EdgeDemo
VAR_INPUT
    Sig        : BOOL;
END_VAR
VAR_OUTPUT
    Rising     : BOOL;   // TRUE for exactly one scan
END_VAR
VAR
    Prev       : BOOL;
END_VAR

Rising := Sig AND NOT Prev;   // TRUE only in the scan where Sig changed 0 -> 1
Prev   := Sig;                // remember this scan's value for the next scan
END_FUNCTION_BLOCK
```

The standard `R_TRIG` function block does the same. If the edge output feeds a rung that is skipped in the scan the edge occurs (for example by a jump instruction or an unexecuted branch), the edge is lost, because `Prev` was not updated consistently.

#### Timers and Counters Are Scan-Dependent

- A timer's accuracy is limited by how often the timer instruction executes, because some implementations update the accumulated value only when the instruction is scanned. If the instruction is skipped for a time, the timer may lose time or, in some platforms, catch up [platform-specific].
- A counter counts transitions seen in the input image, so counts can be lost if the input toggles faster than the scan.

#### Race Conditions Between Scans

Logic that relies on two signals changing in the same scan can behave unexpectedly, because signals from different modules or networks are updated at different instants. Use latches, state machines, and explicit handshakes instead of assuming simultaneous changes.

#### Output Stuck-On During Long Scans

If the scan time grows far beyond normal (for example while a large online edit or a heavy communication load occurs), outputs hold the last written values until the next output update. This can matter for processes where an output must switch off promptly. A watchdog, a fixed-cycle mode, and independent hardware protection reduce this risk.

### Measuring and Optimizing Scan Time

**Measurement**

- Read the CPU's system status values for last, minimum, and maximum scan time.
- Use the engineering tool's diagnostic buffer, task monitor, or trace.
- Toggle an output once per scan and measure its period with an oscilloscope. The period is two scans.
- Measure under worst-case conditions (all branches active, full communications load, maximum recipe or array sizes).

**Optimization techniques**

| Technique | Effect |
| --- | --- |
| Move slow logic to a lower-frequency periodic task | Keeps the fast path short |
| Use subroutine or block call conditions to skip inactive sections | Reduces executed instructions |
| Avoid large loops, string handling, and unneeded floating-point in fast tasks | Lowers $T_{prog}$ |
| Use block moves and array instructions instead of many single moves | Reduces overhead |
| Reduce communications load (poll less often, send changes only) | Lowers housekeeping time |
| Use hardware features: high-speed counters, interrupt tasks, technology modules | Removes timing-critical work from the scan |
| Choose a faster CPU or enable multi-core support where available | Increases throughput |
| Keep the process image size reasonable | Reduces input and output scan time |

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Scan time exceeded / watchdog fault | Infinite loop, large loop, heavy computation, watchdog set too short | Bound loops, move work to a slower task, raise the watchdog with justification |
| Output does not turn on briefly (pulse missing) | Output set and reset within one scan | Restructure logic, so the output is written once, or use a timer-based pulse |
| Input pulse missed | Pulse shorter than the scan time plus filter | Use a high-speed input, a latch, or an interrupt |
| Output changes one scan late | Logic order, reading a value before it is written | Reorder the logic or accept the delay deliberately |
| Output flickers | Multiple writes to the same output in different rungs | Make each output controlled in exactly one place |
| Scan time varies greatly | Conditional execution, communications bursts, online edits | Use fixed-cycle mode and measure the maximum |
| Control loop unstable | Variable sample time (jitter), scan too slow | Run the loop in a periodic task with a fixed interval |
| Inconsistent multi-word values between tasks | Data tearing due to preemption | Use consistent-copy mechanisms or handshakes |
| Edge detected twice or never | Edge logic placed in code that does not execute every scan | Keep edge detection in code that runs every scan |
| Remote I/O data seems delayed | Network update rate slower than the scan | Check the network cycle time or RPI, and include it in response calculations |

### Best Practices

- Treat the scan cycle as the fundamental timing model, and calculate worst-case response times from the **maximum** scan time.
- Write each output in only one place in the program, and use internal bits for intermediate logic.
- Never wait in a loop for an input or an external event. Use state machines that progress once per scan.
- Keep loops bounded and short, and move heavy processing to a lower-priority task.
- Use fixed-cycle or periodic tasks for control loops, filters, and anything requiring a constant sample time.
- Use hardware features (high-speed counters, interrupts, capture inputs) for events faster than the scan.
- Reserve immediate I/O instructions for the few cases that need them, and document each use.
- Protect data shared between tasks of different priorities.
- Set the watchdog from measured data, and define the fault behavior of outputs.
- Monitor scan time during commissioning and after program changes, including under worst-case load.
- Test startup, mode transition, and fault behavior, not only normal operation.

**Conclusion**

The PLC scan cycle is a repeating sequence of input update, program execution, output update, and housekeeping that gives the controller deterministic, snapshot-based behavior. Because logic works on process images and outputs change only at defined update points, scan time, instruction order, task priorities, and I/O delays together determine how quickly and consistently a PLC responds. Accurate timing analysis, bounded program structure, appropriate use of periodic and interrupt tasks, and awareness of vendor-specific behavior are what turn this model into reliable control.

**Related Topics**

- Process image, immediate I/O, and I/O addressing
- Scan time calculation and worst-case response analysis
- Periodic, event, and interrupt tasks and priority handling
- Watchdog configuration and fault routines
- PLC startup types: cold start, warm start, and hot start
- Program organization: main routines, subroutines, and function blocks
- Edge detection, timers, and counters in the scan context
- High-speed counters and hardware interrupts
- Network I/O update rates and synchronization with the scan
- Soft PLCs, real-time operating systems, and jitter
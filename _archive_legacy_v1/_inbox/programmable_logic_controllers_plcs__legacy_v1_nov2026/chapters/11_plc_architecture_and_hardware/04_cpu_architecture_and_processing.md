## CPU Architecture and Processing


### Overview

The Central Processing Unit (CPU) of a Programmable Logic Controller (PLC) is the module that executes the user program, manages memory, services communications, supervises the system, and coordinates the exchange of data with input/output (I/O) modules. Unlike a general-purpose computer, a PLC CPU is built around **deterministic, cyclic execution**, **industrial ruggedness**, and **continuous self-supervision**.

This reference covers the internal building blocks of a PLC CPU, processor and memory architecture, the firmware layer, the scan cycle and process image, task scheduling and interrupts, instruction execution, timing calculations, watchdog and fault handling, multi-core, safety and redundant CPU designs, and practical selection and troubleshooting guidance.

[Inference] The specific figures, task limits, and mode names in this reference are representative of common industry practice. Actual behavior varies by vendor, model, and firmware version, so confirm details in the manufacturer's documentation.

### Role of the CPU in a PLC System

The CPU performs five groups of functions:

| Function | Description |
| --- | --- |
| Program execution | Interprets or runs the compiled user program written in IEC 61131-3 languages (Ladder Diagram, Function Block Diagram, Structured Text, Instruction List, Sequential Function Chart) |
| Data management | Maintains variables, tags, timers, counters, and retentive data in memory |
| I/O coordination | Refreshes the input and output process images through the backplane or fieldbus |
| Communications | Handles programming-device access, HMI/SCADA data exchange, and controller-to-controller messaging |
| Supervision | Runs self-tests, monitors the watchdog, records diagnostics, and enforces operating modes |

### Internal Building Blocks

A PLC CPU module typically integrates the following blocks:

- **Processor core(s):** Executes the firmware and the user program. Implementations include general-purpose 32-bit cores (such as ARM or x86 families), vendor-specific ASICs, and in some designs FPGAs.
- **Firmware memory (ROM/Flash):** Holds the operating system, runtime, instruction library, and communication stacks.
- **Load (program) memory:** Non-volatile storage, such as Flash or a memory card, for the project (program blocks, configuration, and data initial values).
- **Work memory (RAM):** Fast volatile memory holding the executing code and data variables.
- **Retentive memory (NVRAM or battery/supercapacitor-backed RAM):** Preserves selected data across power loss.
- **I/O interface or backplane controller:** Moves data between the CPU and I/O modules, and may be an ASIC with its own state machine.
- **Communication processor or ports:** Ethernet, serial, fieldbus, and USB interfaces. Some CPUs offload protocol handling to dedicated controllers.
- **Watchdog timer:** Independent hardware timer that forces a safe state if the CPU stops servicing it.
- **Real-time clock (RTC):** Provides date and time for timestamps, scheduling, and logging.
- **Power monitoring:** Detects brown-out and power-fail conditions so the CPU can save retentive data and shut down in an orderly way.

### CPU Block Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img">
<title>PLC CPU Module Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="400" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">PLC CPU Module Architecture (svg_diagram)</text>
<rect x="40" y="60" width="520" height="250" rx="8" ry="8" fill="#f4f7fb" stroke="#1f4e79" stroke-width="2" />
<text x="50" y="76" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1f4e79">CPU Module</text>
<rect x="60" y="85" width="110" height="75" fill="#cfe8ff" stroke="#1f4e79" stroke-width="1.5" />
<text x="115" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Processor</text>
<text x="115" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Core(s) / ASIC</text>
<rect x="190" y="85" width="110" height="75" fill="#d5f0d5" stroke="#2e6b2e" stroke-width="1.5" />
<text x="245" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Firmware</text>
<text x="245" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OS / Runtime</text>
<rect x="320" y="85" width="110" height="75" fill="#fff2c9" stroke="#8a6d00" stroke-width="1.5" />
<text x="375" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Load Memory</text>
<text x="375" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Flash / Card</text>
<rect x="450" y="85" width="100" height="75" fill="#f8d4d4" stroke="#8b1e1e" stroke-width="1.5" />
<text x="500" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">I/O Interface</text>
<text x="500" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Backplane ASIC</text>
<rect x="60" y="175" width="490" height="26" fill="#e0e0e0" stroke="#333333" stroke-width="1.5" />
<text x="305" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Internal Bus (Address / Data / Control)</text>
<line x1="115" y1="160" x2="115" y2="175" stroke="#333333" stroke-width="1.5" />
<line x1="245" y1="160" x2="245" y2="175" stroke="#333333" stroke-width="1.5" />
<line x1="375" y1="160" x2="375" y2="175" stroke="#333333" stroke-width="1.5" />
<line x1="500" y1="160" x2="500" y2="175" stroke="#333333" stroke-width="1.5" />
<rect x="60" y="216" width="110" height="75" fill="#e8dcf5" stroke="#5b3a8a" stroke-width="1.5" />
<text x="115" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Work RAM</text>
<text x="115" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Code + Data</text>
<rect x="190" y="216" width="110" height="75" fill="#e8dcf5" stroke="#5b3a8a" stroke-width="1.5" />
<text x="245" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Retentive</text>
<text x="245" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">NVRAM</text>
<rect x="320" y="216" width="110" height="75" fill="#ffe0b8" stroke="#a15c00" stroke-width="1.5" />
<text x="375" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Watchdog</text>
<text x="375" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">+ RTC</text>
<rect x="450" y="216" width="100" height="75" fill="#cfe8ff" stroke="#1f4e79" stroke-width="1.5" />
<text x="500" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Comm</text>
<text x="500" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Processor</text>
<line x1="115" y1="201" x2="115" y2="216" stroke="#333333" stroke-width="1.5" />
<line x1="245" y1="201" x2="245" y2="216" stroke="#333333" stroke-width="1.5" />
<line x1="375" y1="201" x2="375" y2="216" stroke="#333333" stroke-width="1.5" />
<line x1="500" y1="201" x2="500" y2="216" stroke="#333333" stroke-width="1.5" />
<rect x="40" y="330" width="520" height="40" fill="#f0f0f0" stroke="#333333" stroke-width="1.5" />
<text x="300" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Communication Ports: Ethernet | Serial | Fieldbus | USB</text>
<line x1="500" y1="291" x2="500" y2="330" stroke="#333333" stroke-width="1.5" />
<line x1="550" y1="188" x2="592" y2="188" stroke="#333333" stroke-width="1.5" />
<rect x="592" y="60" width="16" height="250" fill="#bbbbbb" stroke="#333333" stroke-width="1.5" />
<text x="600" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Backplane</text>
<rect x="650" y="80" width="130" height="50" fill="#d5f0d5" stroke="#2e6b2e" stroke-width="1.5" />
<text x="715" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Input Modules</text>
<rect x="650" y="165" width="130" height="50" fill="#f8d4d4" stroke="#8b1e1e" stroke-width="1.5" />
<text x="715" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Output Modules</text>
<rect x="650" y="250" width="130" height="50" fill="#fff2c9" stroke="#8a6d00" stroke-width="1.5" />
<text x="715" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Analog / Special</text>
<line x1="608" y1="105" x2="650" y2="105" stroke="#333333" stroke-width="1.5" />
<line x1="608" y1="190" x2="650" y2="190" stroke="#333333" stroke-width="1.5" />
<line x1="608" y1="275" x2="650" y2="275" stroke="#333333" stroke-width="1.5" />
<text x="400" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Simplified functional view; physical implementations vary by vendor and model.</text>
</svg>

### Processor Architecture

#### Processor Technologies

| Technology | Description | Typical Role |
| --- | --- | --- |
| General-purpose microprocessor/microcontroller | 16-bit or 32-bit cores (commonly ARM-based, with x86 in industrial PC-based controllers) | Main execution engine on most current CPUs |
| Dedicated Boolean (bit) processor or ASIC | Hardware optimized for single-bit logic operations | Historically used to accelerate ladder-style bit logic; [Inference] still present in some designs |
| Word/arithmetic processor | Handles integer, floating-point, and data-movement instructions | Math, comparison, and data handling |
| FPGA | Reconfigurable logic implementing time-critical functions | Fast I/O, motion interpolation, and protocol handling in some platforms |
| Multi-core processor | Two or more cores sharing memory or running partitioned workloads | Separating control tasks from communications and services |

#### Memory Architecture: Von Neumann and Harvard

- **Von Neumann:** Code and data share one address space and bus. This is simpler, but instruction fetch and data access compete for bus bandwidth.
- **Harvard:** Code and data use separate memories and buses, so both can be accessed in the same cycle. Many microcontroller cores use a modified Harvard design, with separate instruction and data caches over a unified main memory.

[Inference] Most modern PLC CPUs use a modified Harvard arrangement internally because of their microcontroller-class cores, but the exact organization is rarely disclosed in detail.

#### Instruction Execution Fundamentals

The processor repeats the **fetch-decode-execute** cycle:

1. **Fetch:** Read the next instruction from memory.
2. **Decode:** Determine the operation and its operands.
3. **Execute:** Perform the operation (Boolean, arithmetic, move, jump, or call).
4. **Write back:** Store the result to memory or a register.

Pipelining, caching, and branch prediction overlap or accelerate these steps on higher-end cores. These features improve average speed but can make the worst-case execution time harder to bound. For hard real-time tasks, engineers rely on vendor-specified worst-case figures.

### Memory Organization Within the CPU

A refresher of the main memory areas follows.

| Memory Area | Technology | Volatility | Contents |
| --- | --- | --- | --- |
| Firmware | ROM or Flash | Non-volatile | Operating system, runtime, instruction set, communication stacks |
| Load memory | Flash, memory card | Non-volatile | Project: program blocks, configuration, initial data |
| Work memory (code) | RAM | Volatile | Program blocks being executed |
| Work memory (data) | RAM | Volatile | Variables, tags, timers, counters, and data blocks |
| Retentive memory | NVRAM, battery- or supercapacitor-backed RAM, or Flash save-on-power-fail | Retained across power loss | Selected variables, counters, and recipes marked as retentive |
| Process image (I/O) | RAM | Volatile | Snapshot copies of inputs and pending outputs |
| System memory | RAM | Volatile | Diagnostic buffers, system flags, communication buffers |

### Firmware and Operating Environment

The CPU firmware provides services between the hardware and the user program:

- **Real-time operating system (RTOS) or real-time kernel:** Schedules tasks, services interrupts, and manages memory.
- **Runtime engine:** Executes the compiled IEC 61131-3 program. Some platforms interpret an intermediate bytecode, while others compile to native machine code at download time. [Inference] Native-code compilation generally yields faster execution than interpretation but differs by platform.
- **System function library:** Built-in timers, counters, PID blocks, math functions, string handling, and communication blocks.
- **Communication stacks:** TCP/IP, vendor protocols, fieldbus protocols, and web and OPC UA servers, depending on the model.
- **Diagnostics and logging:** Event logs, fault buffers, and module status.
- **Security services:** [Inference] Higher-end CPUs may include signed firmware, secure boot, user authentication, and encrypted communications, depending on model and firmware.

### The Scan Cycle

#### Concept

Most PLC CPUs run the user program in a repeating **scan cycle**. One pass through the cycle is a **scan**, and its duration is the **scan time** or **cycle time**.

The classic cycle contains these phases:

1. **Input scan (input image update):** The CPU reads the physical state of the inputs and copies it into the input process image.
2. **Program execution:** The CPU solves the user program in order, using the input image and internal memory, and writes results to the output image.
3. **Output scan (output image update):** The CPU copies the output image to the physical outputs.
4. **Communications and housekeeping:** The CPU services communication requests, runs diagnostics, and handles other system functions.
5. **Watchdog service and cycle check:** The CPU resets the watchdog and compares the scan time against its configured limit.

#### Scan Cycle Flow

```mermaid
flowchart TD
    A["Power-up"] --> B["Self-test and firmware initialization"]
    B --> C["Restart handling: restore or clear memory"]
    C --> D["Update input process image"]
    D --> E["Execute user program"]
    E --> F["Write output process image to outputs"]
    F --> G["Communications and housekeeping"]
    G --> H["Service watchdog and check scan time"]
    H --> D
```

#### Process Image Rationale

The CPU works from a **snapshot** of inputs for the entire program execution phase. This provides:

- **Consistency:** Every instruction in a scan sees the same input value. Otherwise, an input that changes mid-scan could cause one rung to see ON and a later rung to see OFF.
- **Speed:** Reading from internal RAM is faster than reading from a module during every instruction.
- **Stability:** Outputs change once per scan instead of flickering as intermediate results change.

The trade-off is **latency**. A signal that changes just after the input snapshot is not seen until the next scan.

#### Immediate (Direct) I/O

Many platforms provide instructions that bypass the process image and access a module directly during program execution. Use these for time-critical signals, but they cost additional execution time per access and can create inconsistent views of data within a scan. Support and naming vary by vendor.

#### Scan Time Model

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{comm} + T_{ovh}$$

where:

- $T_{in}$ is the input image update time
- $T_{prog}$ is the user program execution time
- $T_{out}$ is the output image update time
- $T_{comm}$ is the time allotted to communications
- $T_{ovh}$ is system overhead (diagnostics, housekeeping)

An approximation of program execution time is:

$$T_{prog} \approx \sum_{k=1}^{n} N_k \cdot t_k$$

where $N_k$ is the number of executions of instruction type $k$ in one scan and $t_k$ is the execution time of that instruction type.

**Example**

Consider a program per scan with 3000 Boolean instructions at $0.1\,\mu s$, 500 integer math instructions at $0.4\,\mu s$, and 100 floating-point instructions at $2\,\mu s$:

$$T_{prog} = 3000 \times 0.1 + 500 \times 0.4 + 100 \times 2 = 300 + 200 + 200 = 700\,\mu s$$

Assume $T_{in} = 0.3$ ms, $T_{out} = 0.3$ ms, $T_{comm} = 0.5$ ms, and $T_{ovh} = 0.2$ ms. Then:

$$T_{scan} = 0.3 + 0.7 + 0.3 + 0.5 + 0.2 = 2.0\text{ ms}$$

**Output**

The estimated scan time is 2.0 ms. [Inference] These instruction times are illustrative and do not represent a specific product. Real timings depend on the CPU, instruction type, operand location, and firmware.

#### Worst-Case Response Time

For an input-to-output response through the scan cycle, the worst case occurs when the input changes just after the CPU has sampled it:

$$T_{resp,max} \approx T_{filter} + 2\,T_{scan} + T_{out,delay}$$

where $T_{filter}$ is the input module filter time and $T_{out,delay}$ is the output module switching delay (for example, relay contact operate time). The best case is approximately:

$$T_{resp,min} \approx T_{filter} + T_{prog} + T_{out,delay}$$

**Example**

With $T_{scan} = 8$ ms, $T_{filter} = 3$ ms, and a relay output delay of $T_{out,delay} = 10$ ms:

$$T_{resp,max} \approx 3 + 2 \times 8 + 10 = 29\text{ ms}$$

**Output**

A worst-case response of about 29 ms. Signals that require a faster reaction need a faster scan, a periodic fast task, immediate I/O, hardware interrupts, or hardware counters.

### Program Execution Order and Its Effects

Within one scan, the CPU solves logic in sequence, typically from the first rung or statement to the last. Internal variables update immediately in memory, and only physical I/O is latched via the process image. **Order therefore matters** when one statement uses a value produced by another.

**Example**

```pascal
// Order A: consumer is placed BEFORE producer
Motor_Run   := Start_Latch;                                   // reads value from the previous scan
Start_Latch := (Start_PB OR Start_Latch) AND NOT Stop_PB;     // updates latch

// Order B: producer is placed BEFORE consumer
Start_Latch := (Start_PB OR Start_Latch) AND NOT Stop_PB;     // updates latch
Motor_Run   := Start_Latch;                                   // reads value updated this scan
```

**Output**

In Order A, `Motor_Run` follows `Start_Latch` one scan late. In Order B, both update in the same scan. For a 10 ms scan, Order A adds a 10 ms lag. This is harmless for slow processes but can matter for interlocks or sequencing.

### Task Scheduling and Interrupts

Modern CPUs run multiple program units through a scheduler, not just a single scan loop.

#### Common Task Types

| Task Type | Trigger | Typical Use |
| --- | --- | --- |
| Continuous (free-running) | Restarts as soon as it completes, in background time | General sequencing and logic |
| Cyclic (periodic) | Fixed time interval (for example, every 2 ms) | Motion, PID loops, fast sampling |
| Event-driven | A defined condition or tag change | Responding to specific events |
| Hardware interrupt | A physical input edge or module event | Very fast response, such as a high-speed capture |
| Time-delay or time-of-day interrupt | A one-shot delay or a scheduled time | Scheduled actions |
| Startup | CPU restart or mode change | Initialization routines |
| Fault/diagnostic handler | System error or diagnostic alarm | Error recovery and safe-state logic |

[Inference] Naming and capabilities differ by vendor, for example Organization Blocks, periodic and event tasks, or IEC task configurations with priority levels.

#### Priority and Preemption

- **Preemptive scheduling:** A higher-priority task interrupts a lower-priority one, which resumes later. This is common in IEC-based runtimes and in many PLC platforms.
- **Cooperative scheduling:** A task runs to completion before another starts.
- Priority numbering conventions vary. In some platforms a lower number means higher priority, and in others the reverse is true.

#### CPU Utilization

For a set of periodic tasks, utilization is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

where $C_i$ is the execution time of task $i$ and $T_i$ is its period. A commonly cited schedulability bound for fixed-priority rate-monotonic scheduling is:

$$U \le n\left(2^{1/n} - 1\right)$$

[Inference] PLC schedulers differ from the idealized model, and communications and system overhead consume additional CPU time. Use the bound as a rough planning guide, and use vendor tools to measure actual task times.

**Example**

| Task | $C_i$ (ms) | $T_i$ (ms) | $C_i / T_i$ |
| --- | --- | --- | --- |
| Motion | 0.4 | 2 | 0.20 |
| Sequence | 2.0 | 10 | 0.20 |
| Process/HMI | 10.0 | 100 | 0.10 |

$$U = 0.20 + 0.20 + 0.10 = 0.50$$

For $n = 3$, the bound is:

$$3\left(2^{1/3} - 1\right) \approx 3 \times 0.26 = 0.78$$

**Output**

The utilization of 0.50 is below the 0.78 bound, which suggests reasonable headroom before communications and overhead are added.

#### Jitter

**Jitter** is the variation in the actual start time of a periodic task compared to its nominal schedule. Causes include preemption by higher-priority tasks, communication interrupts, and background system services. Place time-critical logic in the highest-priority periodic task and keep its execution short.

### CPU Operating Modes and Startup

| Mode | Behavior |
| --- | --- |
| STOP / PROGRAM | User program does not execute and outputs go to a configured safe state. Programs can typically be downloaded in this mode. |
| STARTUP / RESTART | CPU initializes memory according to the restart type and may run startup routines. |
| RUN | CPU executes the user program cyclically and updates I/O. |
| FAULT / MAJOR FAULT | CPU stops execution after a severe error, such as a program error, watchdog expiry, or hardware fault. |
| TEST / REMOTE | Mode enabling debugging, forcing, or remote control, depending on the platform. |

#### Restart Types

- **Cold restart:** Clears most non-retentive and often retentive data and reinitializes from the initial values.
- **Warm restart:** Preserves retentive data and clears or initializes the rest.
- **Hot restart:** Resumes from the interrupted point. [Inference] This is supported only on some platforms.

Terminology and the exact data affected differ by vendor.

State transitions of the CPU can be summarized as follows:

```mermaid
stateDiagram-v2
    [*] --> PowerOn
    PowerOn --> SelfTest
    SelfTest --> Stop: tests pass
    SelfTest --> Fault: tests fail
    Stop --> Startup: mode switch to RUN
    Startup --> Run: initialization complete
    Run --> Stop: mode switch to STOP
    Run --> Fault: major fault or watchdog expiry
    Fault --> Stop: fault cleared and reset
```

### Watchdog and Fault Handling

#### Watchdog Timer

The **watchdog timer** is an independent counter that must be reset periodically by the CPU. If the CPU stalls, perhaps because of an endless loop or a hardware problem, the counter expires and the system transitions to a defined safe state, typically fault or stop with outputs de-energized.

Two levels are common:

- **System watchdog:** Monitors the health of the CPU firmware.
- **Scan (cycle) watchdog:** Monitors the user-program scan time against a configured maximum.

The scan watchdog limit should exceed the worst-case scan time with margin, but it should still be short enough to detect a real fault promptly. A common practice is to set it at a multiple of the typical scan time, such as two to five times. [Inference] The right ratio depends on how much the scan varies and how quickly the process must reach a safe state.

#### Fault Categories

- **Minor (non-fatal) faults:** Logged, but execution continues. Examples include arithmetic overflow, a battery low warning, or a recoverable communication loss.
- **Major (fatal) faults:** Cause a mode change to FAULT or STOP. Examples include a program error, watchdog timeout, or memory corruption.
- **Module and network faults:** Loss of an I/O module or a remote station may trigger a fault handler, set status bits, or stop the CPU, depending on configuration.

### Power Loss and Retentive Data

When the CPU detects a falling supply voltage, it uses stored energy (hold-up capacitance) to complete critical operations such as saving retentive data to non-volatile storage or switching outputs to a safe state. Retention methods include:

- **Battery-backed RAM:** Requires periodic battery replacement. Battery-low flags warn before data is lost.
- **Supercapacitor-backed RAM:** Limited duration, with no battery maintenance.
- **Flash or FRAM/MRAM:** Writes retentive data without a battery.

**Key practice:** Mark only the data that must survive power loss as retentive, because larger retentive areas increase save time and memory use.

### Instruction Timing and Performance Metrics

#### Typical Performance Indicators

| Metric | Meaning |
| --- | --- |
| Boolean instruction time | Time for a basic bit operation, often quoted in nanoseconds to microseconds |
| Word/integer instruction time | Time for integer math or data moves |
| Floating-point instruction time | Time for real-number operations |
| Memory size | Program and data capacity |
| Scan time | Total cycle duration for a given program |
| Task resolution | Smallest configurable periodic task interval |
| Interrupt latency | Delay from event to start of the handler |
| Determinism | Consistency of timing across scans |

#### Illustrative Instruction Time Ranges

| Instruction Category | Illustrative Range |
| --- | --- |
| Boolean (bit) | Roughly tens of nanoseconds to about 1 µs |
| Integer arithmetic | Roughly 0.1 to 1 µs |
| Floating-point arithmetic | Roughly 0.5 to 5 µs |
| String and complex functions | Tens of microseconds or more |

[Unverified] These ranges are generalized and not tied to a specific product or benchmark. Always use the manufacturer's published figures.

**Key practice:** Published instruction times are not a substitute for measuring scan time on the actual project, because the program mix, data access patterns, and communication load change the result.

### Communication Handling Inside the CPU

Communications compete with the user program for CPU time. Common mechanisms include:

- **Fixed communication time slice:** A set percentage or duration of each scan is reserved for communications.
- **Background processing:** Communications run at lower priority, using idle time.
- **Dedicated communication processors or offload engines:** Hardware handles protocol stacks, reducing CPU load.
- **Task-priority control:** The engineer configures how much time or priority communications receive.

Increasing the communication share raises HMI and SCADA responsiveness but increases scan time. Reducing it improves scan time but may slow network traffic. [Inference] Heavy use of messaging, web services, or data logging can raise scan time noticeably on lower-end CPUs.

### Multi-Core and Virtualized CPUs

Newer controllers may use multi-core processors to:

- Run the real-time control task on a dedicated core while another core handles communications, web services, and diagnostics.
- Separate safety and standard control functions on independent cores or partitions.
- Host additional workloads such as data analytics, containers, or an OPC UA server alongside the control runtime. [Inference] This is more common on industrial PC-based and edge-capable controllers.

Design considerations include:

- **Core isolation:** Prevents non-real-time workloads from interfering with deterministic tasks.
- **Shared memory bandwidth:** Cores sharing memory can still interfere with each other's timing.
- **Hypervisor or partitioning support:** Enforces separation between real-time and general-purpose workloads.

### Safety and Redundant CPU Architectures

#### Safety CPUs

Safety-rated CPUs are designed to detect their own failures and drive outputs to a safe state. Common techniques include:

- **Dual-channel (1oo2) architecture:** Two independent processing channels compare results, and any mismatch triggers a safe-state response.
- **Lockstep execution:** Two cores execute the same instructions in synchronized fashion, with hardware comparison of results.
- **Diverse redundancy:** Different hardware or software implementations on each channel reduce common-cause failures.
- **Extended self-tests:** Periodic memory, instruction set, and I/O diagnostics.
- **Certified safety functions:** Safety integrity levels (such as SIL 2 or SIL 3 under IEC 61508/IEC 62061) and performance levels under ISO 13849 are assigned by the product's certification.

[Inference] The exact architecture and the certified safety level depend on the product, so confirm in the product's safety manual and certificate.

#### Redundant (Hot-Standby) CPUs

- Two CPUs run in parallel: a **primary** controlling the process and a **standby** tracking its state.
- A synchronization link transfers program state and data from primary to standby.
- On primary failure, the standby takes over, ideally without disturbing the outputs (bumpless transfer).
- Switchover time is platform-specific. [Inference] It typically ranges from milliseconds to a few hundred milliseconds, so verify against the datasheet.

### Diagnostics and Monitoring of CPU Health

Common diagnostic resources include:

- **Status indicators (LEDs):** Run, stop, fault, battery, communication, and force indicators.
- **Cycle time statistics:** Minimum, maximum, and last scan time. Monitor the maximum value because it reveals the worst-case load.
- **CPU load indicators:** Percentage of time used by the control task versus communications and overhead.
- **Memory usage:** Free work memory, load memory, and retentive memory.
- **Diagnostic buffer/event log:** Time-stamped record of faults, mode changes, and module events.
- **Task monitoring:** Per-task execution time, overruns, and missed periodic triggers.

**Example**

A structured-text monitoring routine, using generic names that stand in for vendor-specific system functions:

```pascal
PROGRAM ScanMonitor
VAR
    ScanTimeLast_ms : REAL;   // Provided by a system function or system variable
    ScanTimeMax_ms  : REAL;
    ScanLimit_ms    : REAL := 20.0;   // Engineering limit for alarm
    ScanTooLong     : BOOL;
END_VAR

// ScanTimeLast_ms is assumed to be provided by a vendor system block.
IF ScanTimeLast_ms > ScanTimeMax_ms THEN
    ScanTimeMax_ms := ScanTimeLast_ms;
END_IF;

ScanTooLong := ScanTimeMax_ms > ScanLimit_ms;
END_PROGRAM
```

**Output**

`ScanTooLong` becomes TRUE once the highest observed scan time exceeds 20 ms, which can trigger an alarm before the watchdog limit is reached. Names and access methods for scan-time values differ across platforms.

### Common Causes of Long or Unstable Scan Times

- Large loops (`FOR`, `WHILE`) executing many iterations in a single scan
- Heavy string handling or table searches in each scan
- Excessive floating-point math or trigonometric functions
- Large data copies or array operations performed every scan
- High communication load, messaging bursts, or data logging
- Many tasks competing, or high-priority tasks that run too long
- Excessive use of immediate I/O instructions
- Large numbers of remote I/O points or slow network updates

#### Mitigation Strategies

- Spread heavy operations over multiple scans (for example, process one array segment per scan).
- Move non-critical logic to slower periodic tasks.
- Use hardware features (high-speed counters, motion controllers) instead of software for fast signals.
- Reduce communication burden through event-based updates and larger data blocks.
- Select a CPU with higher performance or additional cores when the above steps are insufficient.

### Design and Selection Guidance

| Factor | Consideration |
| --- | --- |
| Required scan time or task period | Choose a CPU whose measured performance leaves margin for the fastest task |
| Program and data size | Confirm memory with a growth allowance |
| Instruction mix | Heavy floating-point, string, or motion work needs stronger CPUs |
| Communication load | Number of connections, protocols, and bandwidth requirements |
| Determinism and jitter | Prefer CPUs with documented real-time performance for motion and fast control |
| Retention needs | Verify the retentive memory size and method |
| Safety and availability | Select safety-rated or redundant CPUs when required |
| Security | Consider secure boot, access control, and encryption when needed |
| Lifecycle | Check firmware support policy and long-term availability |

### Best Practices

- Keep the program deterministic. Avoid unbounded loops and unpredictable execution paths.
- Place time-critical logic in the fastest, highest-priority task, and keep it short.
- Order program logic so producers run before consumers where same-scan response is required.
- Set the scan watchdog with a justified margin, not an arbitrarily large value.
- Monitor maximum scan time during commissioning and under peak load.
- Limit retentive data to what is necessary.
- Test restart behavior (cold, warm, and power-loss recovery) as part of commissioning.
- Document task priorities, periods, and expected execution times.
- Re-measure timing after firmware updates or major program changes.

### Common Pitfalls

- **Assuming instantaneous response:** Input-to-output delay includes filters, scan time, and output delay.
- **Ignoring execution order:** One-scan lags can cause subtle sequencing and interlock errors.
- **Overloading a single CPU:** Combining fast motion, heavy communications, and large data processing without measuring load.
- **Setting the watchdog too high:** A long limit delays detection of a stalled program.
- **Misusing retentive memory:** Marking everything retentive slows saves and can preserve invalid states across restarts.
- **Relying on typical rather than worst-case scan time:** Timing-critical logic must tolerate the maximum scan.
- **Confusing the process image with the physical state:** Output bits written in the program do not change field devices until the output update.

**Key Points**

- The PLC CPU combines a processor, firmware, work and retentive memory, an I/O interface, communications, a watchdog, and a real-time clock.
- Most CPUs use 32-bit microprocessor cores, sometimes with ASICs or FPGAs, and increasingly multi-core designs.
- The scan cycle (input update, program execution, output update, communications and housekeeping) provides consistent, deterministic behavior through the process image.
- Scan time is the sum of I/O update, program execution, communications, and overhead, and worst-case response time is roughly two scans plus filter and output delays.
- Multi-task scheduling (continuous, periodic, event, and interrupt tasks) with priorities and preemption supports fast and slow control functions on one CPU.
- The watchdog timer, fault handling, and defined operating modes keep the controller in a safe, known state.
- Retentive memory and restart types determine what data survives power loss and restarts.
- Safety CPUs use redundant channels and self-tests, and redundant CPU pairs provide high availability.
- Always confirm vendor-specific performance figures, task limits, and mode behavior in the manufacturer's documentation.

**Conclusion**

Understanding CPU architecture and processing allows engineers to predict how a PLC will behave in time, memory, and failure conditions. The scan cycle and process image give predictable logic evaluation, while task scheduling, interrupts, and hardware offloading extend that model to demanding applications. Good design starts with realistic timing estimates, adds margin for communications and growth, and confirms the result with measured scan times and a verified watchdog and restart configuration. Because architectures and numbers differ widely between products, validate every assumption against the manufacturer's current specifications.

**Related Topics**

- PLC Scan Cycle Timing and Optimization
- Process Image and Immediate I/O Access
- Task Configuration and Priority Management
- PLC Memory Types and Retentive Data
- Watchdog Timers and Fault Routines
- Interrupt-Driven Programming
- High-Speed Counters and Motion Interfaces
- Safety PLC Architecture and Functional Safety
- Redundant PLC Systems and Synchronization
- Multi-Core Controllers and Real-Time Virtualization
- PLC Cybersecurity and Secure Boot
- CPU Diagnostics and Troubleshooting
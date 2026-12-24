## PLC Architecture and Scan Cycle


### Overview

A **Programmable Logic Controller (PLC)** is a ruggedized, deterministic industrial computer built to read field inputs, evaluate user-defined control logic, and drive field outputs reliably in harsh environments. Two ideas define how every PLC behaves:

1. **Hardware and firmware architecture**: a CPU, layered memory, an I/O subsystem, communication interfaces, and a real-time runtime that hosts the user program.
2. **The scan cycle**: a repeating execution model in which inputs are sampled, the program is evaluated, and outputs are updated in a fixed sequence.

Understanding both is essential for writing correct, predictable, and maintainable automation software. Many PLC bugs (missed pulses, one-scan delays, unexpected output behavior, scan time overruns) are direct consequences of the scan-cycle execution model.

**Key Points**

- A PLC does not react to events instantaneously. It **samples** its environment once per scan and acts on that snapshot.
- Logic operates on an **I/O image** (a memory copy of the physical I/O), not directly on the terminals, in the classic model.
- Scan time is a first-class design parameter: it determines response time, jitter, and the shortest pulse that can be reliably detected.
- Vendors differ in details (task models, image handling, restart behavior). The concepts are universal; the specifics are vendor and model dependent.

### PLC Hardware Architecture

#### Functional Blocks

| Block | Role |
| --- | --- |
| **Power supply** | Converts mains or 24 V DC to regulated internal rails, supplies the backplane, and often provides power-fail detection and ride-through |
| **CPU module** | Executes firmware and the user program, manages memory, scheduling, diagnostics, and communication |
| **Memory** | Holds firmware, user program, data, retentive values, and I/O images |
| **Backplane / internal bus** | Moves I/O data and diagnostics between the CPU and local modules |
| **Digital input (DI) modules** | Condition and isolate on/off signals (typically 24 V DC or 120/230 V AC) with input filtering |
| **Digital output (DO) modules** | Switch loads via transistor or relay outputs |
| **Analog input (AI) modules** | Convert 4–20 mA, 0–10 V, RTD, or thermocouple signals using ADCs |
| **Analog output (AO) modules** | Provide analog setpoints through DACs |
| **Special function modules** | High-speed counters, motion/positioning, weighing, safety I/O |
| **Communication interfaces** | Industrial Ethernet, fieldbus masters/slaves, serial ports, OPC UA servers |

#### Block Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" role="img" font-family="Helvetica, Arial, sans-serif">
<title>PLC Architecture (svg_diagram)</title>
<text x="450" y="26" font-size="18" font-weight="bold" text-anchor="middle" fill="#222222">PLC Architecture (svg_diagram)</text>
<rect x="20" y="60" width="120" height="80" rx="6" fill="#f4b6b6" stroke="#444444" />
<text x="80" y="105" font-size="14" text-anchor="middle" fill="#222222">Power Supply</text>
<rect x="170" y="60" width="380" height="200" rx="8" fill="#e8eef7" stroke="#444444" />
<text x="360" y="82" font-size="14" font-weight="bold" text-anchor="middle" fill="#222222">CPU Module</text>
<rect x="190" y="95" width="160" height="50" rx="4" fill="#a9d2f0" stroke="#444444" />
<text x="270" y="116" font-size="12" text-anchor="middle" fill="#222222">Processor</text>
<text x="270" y="132" font-size="12" text-anchor="middle" fill="#222222">Firmware / RTOS</text>
<rect x="370" y="95" width="160" height="50" rx="4" fill="#bfe3b4" stroke="#444444" />
<text x="450" y="116" font-size="12" text-anchor="middle" fill="#222222">Program Memory</text>
<text x="450" y="132" font-size="12" text-anchor="middle" fill="#222222">(user logic)</text>
<rect x="190" y="158" width="160" height="50" rx="4" fill="#f6efa6" stroke="#444444" />
<text x="270" y="179" font-size="12" text-anchor="middle" fill="#222222">Data Memory</text>
<text x="270" y="195" font-size="12" text-anchor="middle" fill="#222222">(retentive / non-retentive)</text>
<rect x="370" y="158" width="160" height="50" rx="4" fill="#f8d6a8" stroke="#444444" />
<text x="450" y="179" font-size="12" text-anchor="middle" fill="#222222">I/O Image Tables</text>
<text x="450" y="195" font-size="12" text-anchor="middle" fill="#222222">(inputs / outputs)</text>
<rect x="190" y="220" width="340" height="30" rx="4" fill="#d9d9d9" stroke="#444444" />
<text x="360" y="240" font-size="12" text-anchor="middle" fill="#222222">Watchdog, Diagnostics, Communication Controller</text>
<rect x="620" y="70" width="230" height="50" rx="6" fill="#f8d6a8" stroke="#444444" />
<text x="735" y="100" font-size="12" text-anchor="middle" fill="#222222">HMI / SCADA / MES / OPC UA clients</text>
<rect x="620" y="140" width="230" height="50" rx="6" fill="#f6efa6" stroke="#444444" />
<text x="735" y="170" font-size="12" text-anchor="middle" fill="#222222">Engineering Workstation</text>
<rect x="620" y="210" width="230" height="50" rx="6" fill="#bfe3b4" stroke="#444444" />
<text x="735" y="240" font-size="12" text-anchor="middle" fill="#222222">Remote I/O, Drives, Robots (fieldbus)</text>
<g stroke="#555555" stroke-width="1.5">
<line x1="550" y1="95" x2="620" y2="95" />
<line x1="550" y1="165" x2="620" y2="165" />
<line x1="550" y1="235" x2="620" y2="235" />
<line x1="80" y1="140" x2="80" y2="300" />
<line x1="360" y1="260" x2="360" y2="300" />
<line x1="240" y1="326" x2="240" y2="350" />
<line x1="400" y1="326" x2="400" y2="350" />
<line x1="560" y1="326" x2="560" y2="350" />
<line x1="720" y1="326" x2="720" y2="350" />
</g>
<rect x="20" y="300" width="860" height="26" rx="4" fill="#c9c9c9" stroke="#444444" />
<text x="450" y="318" font-size="13" text-anchor="middle" fill="#222222">Backplane / Internal I/O Bus</text>
<rect x="170" y="350" width="140" height="60" rx="6" fill="#a9d2f0" stroke="#444444" />
<text x="240" y="385" font-size="13" text-anchor="middle" fill="#222222">Digital Input</text>
<rect x="330" y="350" width="140" height="60" rx="6" fill="#bfe3b4" stroke="#444444" />
<text x="400" y="385" font-size="13" text-anchor="middle" fill="#222222">Digital Output</text>
<rect x="490" y="350" width="140" height="60" rx="6" fill="#f6efa6" stroke="#444444" />
<text x="560" y="385" font-size="13" text-anchor="middle" fill="#222222">Analog Input</text>
<rect x="650" y="350" width="140" height="60" rx="6" fill="#f8d6a8" stroke="#444444" />
<text x="720" y="385" font-size="13" text-anchor="middle" fill="#222222">Analog Output</text>
<g font-size="11" text-anchor="middle" fill="#222222">
<text x="240" y="430">Switches, sensors</text>
<text x="240" y="444">(24 V DC)</text>
<text x="400" y="430">Contactors, solenoids,</text>
<text x="400" y="444">indicator lamps</text>
<text x="560" y="430">Transmitters</text>
<text x="560" y="444">(4-20 mA, 0-10 V)</text>
<text x="720" y="430">Valves, drives</text>
<text x="720" y="444">(analog setpoints)</text>
</g>
</svg>

#### Form Factors

| Form Factor | Characteristics | Typical Use |
| --- | --- | --- |
| **Compact / brick** | Fixed I/O, CPU and I/O in one housing | Small machines |
| **Modular / rack-based** | CPU, power supply, and I/O modules on a backplane | Mid to large machines and lines |
| **Distributed I/O** | Remote I/O stations connected through a fieldbus | Spread-out installations |
| **Soft PLC** | PLC runtime on an industrial PC (e.g., with a real-time OS or hypervisor extension) | Motion-heavy, PC-integrated systems |
| **PAC (Programmable Automation Controller)** | PLC with PC-like capabilities (richer data handling, multiple languages) | Hybrid control and data tasks |
| **Safety PLC** | Redundant, cross-checked processing with safety certification | Machine safety, emergency stop |

#### Memory Organization

| Memory Area | Contents | Persistence |
| --- | --- | --- |
| **Firmware / system memory** | Operating system, runtime, drivers | Non-volatile (flash) |
| **Load / program memory** | Stored user project (code, configuration) | Non-volatile |
| **Work / execution memory** | Running program code and data | Volatile (RAM), reloaded from load memory |
| **Input image (process image of inputs)** | Snapshot of input states | Volatile |
| **Output image (process image of outputs)** | Pending output states to be written | Volatile |
| **Internal markers / flags** | Intermediate bits and words | Configurable (retentive or not) |
| **Data blocks / global variables** | Structured data, recipes, setpoints | Configurable |
| **Retentive memory** | Counters, setpoints, production counts that must survive power loss | Battery-backed RAM, FRAM, or flash-backed |

Vendors use different naming (for instance, Siemens distinguishes *load memory* and *work memory*; Rockwell Logix uses a tag-based memory model with controller-scoped and program-scoped tags). The exact capacity, retention mechanism, and naming vary by model.

#### Firmware and Runtime Architecture

Internally, a PLC typically consists of:

- A **real-time operating system or dedicated executive** that schedules tasks and services interrupts.
- A **PLC runtime** that interprets or executes compiled user code (many modern controllers compile IEC 61131-3 code to native machine code, others use bytecode/interpreters) [implementation varies by vendor].
- **System services**: diagnostics, time synchronization, logging, security, firmware update.
- **Communication stacks**: fieldbus master/slave, TCP/IP, OPC UA, web services.
- **I/O drivers** that exchange data with local and remote I/O.

### The Scan Cycle

#### Concept

The scan cycle is the repeated execution loop of the PLC in RUN mode. In its classic form it consists of four phases:

1. **Housekeeping / system tasks**: self-diagnostics, watchdog servicing, communication processing, handling of online changes.
2. **Input scan**: physical input states are copied into the **input image**.
3. **Program execution**: the user program is evaluated using the input image and internal memory, writing results to the **output image** and internal memory.
4. **Output scan**: the output image is copied to the physical outputs.

The ordering of the housekeeping step relative to I/O handling differs between vendors. Some controllers service communication in time slices distributed across the cycle.

```mermaid
flowchart TD
    A["Power-up or STOP to RUN transition"] --> B["Startup: self-test, memory init, restart handling"]
    B --> C["Housekeeping: diagnostics, watchdog restart, communication servicing"]
    C --> D["Input scan: copy physical inputs to input image"]
    D --> E["Program execution: evaluate programs and blocks in order"]
    E --> F["Output scan: copy output image to physical outputs"]
    F --> G["Optional idle time until minimum or fixed cycle time"]
    G --> C
    E -. "scan time exceeds watchdog" .-> H["Major fault: CPU enters STOP or fault state, outputs go to safe state"]
```

#### Scan Time

The total scan time is the sum of its components:

$$T_{scan} = T_{sys} + T_{in} + T_{prog} + T_{out} + T_{comm}$$

where $T_{sys}$ is system overhead (diagnostics, housekeeping), $T_{in}$ and $T_{out}$ are the I/O update times, $T_{prog}$ is the program execution time, and $T_{comm}$ is the time spent servicing communications. The program time can be approximated as:

$$T_{prog} \approx \sum_{i} n_i \, t_i$$

where $n_i$ is how many times instruction type $i$ executes in a scan and $t_i$ is its execution time. Because conditional branches, loops, and data-dependent instructions change $n_i$, scan time varies from one scan to the next, which is the source of **scan jitter**.

**Factors influencing scan time**

| Factor | Effect |
| --- | --- |
| Program size and complexity | Longer $T_{prog}$ |
| Instruction mix (floating-point, string handling, array loops) | Higher per-instruction cost |
| Number and type of I/O modules | Longer $T_{in}$ and $T_{out}$ |
| Communication load (HMI, OPC UA, diagnostics) | Larger $T_{comm}$, more jitter |
| CPU performance class | Scales all components |
| Interrupts and higher-priority tasks | Preempt the main task and extend its elapsed time |

#### Response Time

Because inputs are sampled once per scan, the worst-case delay from a physical input change to the resulting output reaction is commonly approximated as:

$$T_{resp,max} \approx T_{filter} + 2\,T_{scan} + T_{out}$$

where $T_{filter}$ is the input module filter delay and $T_{out}$ is the output module update delay. The factor of two arises when the input changes just after the input scan: it is not seen until the next scan, and the output is only written at the end of that following scan. The best case is roughly $T_{filter} + T_{prog} + T_{out}$.

**Example (illustrative)**: with $T_{filter} = 3$ ms, $T_{scan} = 10$ ms, and $T_{out} = 1$ ms:

$$T_{resp,max} \approx 3 + 2 \times 10 + 1 = 24 \text{ ms}$$

With distributed I/O on a fieldbus whose cycle is not synchronized with the PLC scan, add the input-side and output-side bus update delays:

$$T_{resp,max} \approx T_{filter} + T_{bus,in} + 2\,T_{scan} + T_{bus,out} + T_{out}$$

With $T_{bus,in} = T_{bus,out} = 2$ ms the example becomes $3 + 2 + 20 + 2 + 1 = 28$ ms. These expressions are approximations. Actual behavior depends on the controller, bus synchronization (isochronous modes), and process image configuration.

#### Minimum Detectable Pulse

An input pulse is guaranteed to be sampled only if it lasts longer than the sampling interval plus filtering:

$$t_{pulse} > T_{scan} + T_{filter}$$

Shorter pulses may be missed entirely. Remedies include hardware interrupts, high-speed counter inputs, input latching (pulse-stretching) modules, and faster dedicated tasks.

### Execution Consequences of the Scan Model

#### 1. Logic Is Evaluated in Order

Within a scan, program elements execute sequentially, so the order of statements determines how fast a signal propagates through a chain of dependent logic.

```iecst
// Order A: dependencies evaluated in reverse order
// A change in Input takes 3 scans to reach Out3
Out3 := Out2;
Out2 := Out1;
Out1 := Input;

// Order B: dependencies evaluated in forward order
// A change in Input reaches Out3 within the same scan
Out1 := Input;
Out2 := Out1;
Out3 := Out2;
```

Rule of thumb: evaluate producers before consumers, unless a one-scan delay is intentional.

#### 2. Last Write Wins on Outputs

Only the final value in the output image at the end of program execution is transferred to the physical output. Multiple assignments to the same output within a scan (the "double coil" problem in ladder logic) produce confusing behavior.

```iecst
// Anti-pattern: the first assignment is always overwritten
Valve := FillRequest;
// ... other logic ...
Valve := DrainRequest;   // only this value reaches the output

// Better: one consolidated assignment
Valve := FillRequest OR DrainRequest;
```

Because standard IEC code allows repeated assignment, many coding standards require a single write location per output variable.

#### 3. Edge Detection

Level signals stay true for many scans. Operations that must occur once per event require **edge detection** (one-shot logic).

```iecst
VAR
    PartSensor : BOOL;
    SensorEdge : R_TRIG;     // standard IEC 61131-3 rising-edge function block
    PartCount  : DINT;
END_VAR

SensorEdge(CLK := PartSensor);
IF SensorEdge.Q THEN
    PartCount := PartCount + 1;   // executes once per detected part
END_IF;

// Anti-pattern: increments every scan while the sensor is TRUE
// IF PartSensor THEN PartCount := PartCount + 1; END_IF;
```

#### 4. Timers and Counters

Timer instructions compare elapsed time (from the system clock) against presets each time they are evaluated, so their effective resolution is bounded by scan time. Instances must be called every scan (or whenever they should update); a timer inside a conditionally skipped branch will not advance as expected in many implementations [verify against the target platform's documentation].

#### 5. Avoid Blocking Loops

Loops such as `WHILE` or `FOR` that wait for an external condition cannot work, because inputs only update between scans. A waiting loop would never see the input change and would trigger a watchdog fault.

```iecst
// Anti-pattern: input image is frozen during this scan, so this can never exit
WHILE NOT DoorClosed DO
    ;   // waits forever, watchdog trips
END_WHILE;

// Correct: state machine advances one step per scan
CASE State OF
    0: IF StartCmd THEN State := 10; END_IF;
    10: IF DoorClosed THEN State := 20; END_IF;   // re-evaluated every scan
    20: ClampOutput := TRUE;
END_CASE;
```

#### 6. First-Scan and Initialization Logic

Initialization routines should run exactly once after startup. IEC code lacks a universally standardized first-scan flag, but patterns exist:

```iecst
VAR
    Initialized : BOOL := FALSE;   // non-retentive: resets on cold or warm restart
END_VAR

IF NOT Initialized THEN
    State := 0;
    Setpoint := DefaultSetpoint;
    Initialized := TRUE;
END_IF;
```

Vendors also provide startup blocks (for example, Siemens startup OBs such as OB100) or system status flags. Retentive variables keep their last values across restarts, so initialization logic must account for which variables are retentive.

### Task Model and Program Organization

Modern PLCs extend the single cyclic scan with multiple **tasks** of differing triggers and priorities.

| Task Type | Trigger | Typical Use |
| --- | --- | --- |
| **Cyclic / continuous** | Runs repeatedly, back-to-back or with a minimum cycle time | Main sequencing and general logic |
| **Periodic (timed)** | Fixed interval (e.g., 2 ms, 10 ms, 100 ms) | Motion, PID loops, fast interlocks |
| **Event / interrupt** | Hardware interrupt, input change, or communication event | Fast reaction, registration marks, high-speed capture |
| **Startup / shutdown** | Mode transition or restart | Initialization, safe-state handling |
| **Fault / diagnostic** | Error condition | Error handling and recovery |

Higher-priority tasks preempt lower-priority ones. A periodic task therefore runs with bounded jitter, while the lower-priority main task has variable elapsed time.

#### IEC 61131-3 Configuration Example

The IEC 61131-3 software model organizes a **Configuration** containing **Resources** (one per processing unit), each hosting **Tasks** that execute **Programs**:

```iecst
CONFIGURATION PlantConfig
    RESOURCE CPU1 ON PLC
        TASK FastTask(INTERVAL := T#2ms,  PRIORITY := 1);
        TASK MainTask(INTERVAL := T#20ms, PRIORITY := 5);
        TASK SlowTask(INTERVAL := T#200ms, PRIORITY := 10);

        PROGRAM MotionPrg  WITH FastTask : MotionControl;
        PROGRAM LinePrg    WITH MainTask : LineSequence;
        PROGRAM DiagPrg    WITH SlowTask : Diagnostics;
    END_RESOURCE
END_CONFIGURATION
```

Task and priority syntax is standardized, but how priorities map (lower number = higher priority or the reverse) and which scheduling options are available vary by vendor.

#### Schedulability Check

For $n$ periodic tasks with worst-case execution times $C_i$ and periods $T_i$, CPU utilization is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

A classic sufficient condition for rate-monotonic fixed-priority scheduling is $U \le n\left(2^{1/n} - 1\right)$ (approximately 0.78 for three tasks). Rate-monotonic scheduling assigns higher priority to shorter periods, and the bound assumes independent, preemptible tasks. Real PLC runtimes add overheads (I/O updates, communication, non-preemptible sections), so the bound is an initial estimate only.

### Vendor Terminology Mapping

| Concept | Siemens (S7) | Rockwell (Logix) | IEC 61131-3 / CODESYS-style |
| --- | --- | --- | --- |
| Main cyclic execution | OB1 | Continuous task | Cyclic task |
| Timed execution | Cyclic interrupt OBs (e.g., OB30–OB38 range) | Periodic task | Task with INTERVAL |
| Event execution | Hardware interrupt OBs | Event task | Event/external task |
| Program units | OB, FB, FC, DB | Program, Routine, AOI | PROGRAM, FUNCTION_BLOCK, FUNCTION |
| Input/output image | Process image (PII/PIQ) | I/O tags updated at the module RPI | Process image per task or device |
| Startup handling | Startup OBs (e.g., OB100) | Prescan, first-scan status flag | Platform-specific |

**Important vendor difference**: Some platforms update inputs synchronously at the start of the program scan, while others update I/O tags asynchronously relative to the program (as Rockwell Logix does at each module's requested packet interval). In an asynchronous model an input value can change **during** program execution, so a program that reads the same input twice may see different values. The usual remedy is to copy needed inputs into buffer tags at the start of the routine and use only the buffered copies.

### Operating Modes and Restart Behavior

```mermaid
stateDiagram-v2
    [*] --> Startup
    Startup --> STOP: init complete, mode switch in STOP
    Startup --> RUN: restart handling complete, mode switch in RUN
    STOP --> RUN: run command or switch
    RUN --> STOP: stop command or switch
    RUN --> FAULT: watchdog timeout or major fault
    FAULT --> STOP: fault cleared
    STOP --> [*]: power off
```

- **STOP / PROGRAM**: the user program is not executed. Outputs go to a configured safe state (off, hold last value, or substitute value, depending on module configuration). Downloads and configuration changes are typically performed here.
- **RUN**: the scan cycle executes normally.
- **FAULT**: a major error (for example, watchdog timeout, programming error, hardware failure) halts execution and applies the configured output fault behavior.

**Restart types** (terminology varies): a **cold restart** reinitializes all non-retentive and often retentive data, while a **warm restart** preserves retentive data and reinitializes the rest. Some platforms also offer a **hot restart** that resumes at the interrupted point. Define what each data item must do after restart, and what each output module does when the CPU stops.

### Watchdog and Scan-Time Supervision

A **watchdog timer** monitors that the scan completes within a configured maximum time $T_{wd}$. If $T_{scan} > T_{wd}$, the CPU raises a major fault. Good practice:

- Configure $T_{wd}$ with sufficient margin above the measured worst-case scan time, but low enough to detect genuine hangs.
- Measure **maximum** scan time, not just the average, under worst-case conditions (all alarms active, all communications connected, recipes loading).
- Use controller diagnostics (current, minimum, and maximum scan time counters) and log them.
- Where determinism matters more than throughput, use a **fixed-cycle** (periodic) task rather than a free-running one, and monitor **cycle overrun** counters.

### Scan Cycle Simulation (Python)

This educational simulation demonstrates the image-table model: inputs are copied once, logic runs against the copy, and outputs are written last. It uses a classic start/stop latch.

```python
import time

class SimplePLC:
    def __init__(self, cycle_ms=10):
        self.cycle_s = cycle_ms / 1000.0
        # "Physical" world
        self.phys_in = {"start_pb": False, "stop_pb": True}   # stop is an NC contact
        self.phys_out = {"motor": False}
        # Memory areas
        self.in_image = dict(self.phys_in)
        self.out_image = dict(self.phys_out)
        self.mem = {"run_latch": False}
        # Diagnostics
        self.scan_count = 0
        self.max_scan_s = 0.0

    def read_inputs(self):
        self.in_image = dict(self.phys_in)          # one consistent snapshot

    def execute_program(self):
        i, m, o = self.in_image, self.mem, self.out_image
        m["run_latch"] = (i["start_pb"] or m["run_latch"]) and i["stop_pb"]
        o["motor"] = m["run_latch"]

    def write_outputs(self):
        self.phys_out.update(self.out_image)

    def housekeeping(self):
        pass                                          # diagnostics, comms, etc.

    def run(self, scans, stimulus):
        for n in range(scans):
            stimulus(n, self.phys_in)                 # the outside world changes
            t0 = time.perf_counter()
            self.housekeeping()
            self.read_inputs()
            self.execute_program()
            self.write_outputs()
            elapsed = time.perf_counter() - t0
            self.max_scan_s = max(self.max_scan_s, elapsed)
            self.scan_count += 1
            print(f"scan={n} start={self.in_image['start_pb']!s:5} "
                  f"stop_ok={self.in_image['stop_pb']!s:5} motor={self.phys_out['motor']}")
            time.sleep(max(0.0, self.cycle_s - elapsed))   # fixed-cycle behavior

def stimulus(n, phys_in):
    if n == 2: phys_in["start_pb"] = True     # press start
    if n == 3: phys_in["start_pb"] = False    # release start
    if n == 6: phys_in["stop_pb"] = False     # press stop (NC contact opens)
    if n == 7: phys_in["stop_pb"] = True      # release stop

plc = SimplePLC(cycle_ms=10)
plc.run(9, stimulus)
```

**Output**

```text
scan=0 start=False stop_ok=True  motor=False
scan=1 start=False stop_ok=True  motor=False
scan=2 start=True  stop_ok=True  motor=True
scan=3 start=False stop_ok=True  motor=True
scan=4 start=False stop_ok=True  motor=True
scan=5 start=False stop_ok=True  motor=True
scan=6 start=False stop_ok=False motor=False
scan=7 start=False stop_ok=True  motor=False
scan=8 start=False stop_ok=True  motor=False
```

The motor stays on after the start button is released because of the seal-in latch, and turns off when the stop contact opens. Any event shorter than one scan interval would be invisible to this model, because the world is only observed once per scan.

### Techniques to Control Scan Time and Determinism

| Technique | Benefit |
| --- | --- |
| Split logic into tasks by required response time | Fast logic runs often, slow logic runs rarely |
| Use periodic tasks for control loops (PID, motion) | Constant sampling period, bounded jitter |
| Move heavy computation (recipes, string handling, data logging) to slow tasks | Protects fast task budgets |
| Spread long operations across scans (state machines, chunked array processing) | Avoids long spikes in $T_{scan}$ |
| Limit communication servicing time slices | Reduces jitter |
| Use hardware interrupts or HSC inputs for fast events | Bypasses scan-time limits for edge capture |
| Use immediate I/O instructions or direct peripheral access sparingly | Reads/writes terminals directly, but breaks image consistency |
| Use synchronized (isochronous) I/O and fieldbus modes | Aligns bus cycle with task cycle, reducing latency and jitter |
| Review and cap loop iteration counts | Bounds worst-case $T_{prog}$ |

### Safety PLCs and Redundancy

- **Safety PLCs** run safety logic on redundant, cross-monitored processing channels (commonly dual-channel with comparison), with a defined **safety cycle time** and a **safety response time** that must be verified against the machine's stopping time. Safety logic is typically in a separate, protected program section or task with its own signature and password.
- **Redundant (hot standby) PLC systems** keep a primary and standby controller synchronized, typically exchanging state at defined points in the scan cycle, and fail over on fault. Synchronization adds to scan time. Design and verification details are vendor and certification dependent.

### Robotics and Automation Context

- A PLC acting as **cell master** exchanges handshake signals with robot controllers (e.g., `ProgramSelect`, `Start`, `InPosition`, `Done`, `Fault`). Because both sides sample at their own cycle times, handshakes must be **level-based and acknowledged** (request held until acknowledge, then released) rather than single-scan pulses, which are easily missed.
- The PLC scan cycle is usually much slower than a robot controller's servo loop (often sub-millisecond). The PLC coordinates sequences while the robot controller owns trajectory execution.
- When PLC tasks and fieldbus cycles are not synchronized, the **latency between a camera trigger, a PLC decision, and a robot motion start** can vary by a full scan or bus cycle. Time-critical tracking applications therefore use hardware triggers, timestamps, or synchronized motion tasks.
- Higher-level software (for example, ROS 2 nodes, cell supervisors) should treat PLC data as **sampled snapshots** with timestamps and quality, not as event-accurate signals.

### Testing and Verification

- **Simulation**: run programs on a controller simulator or soft PLC to examine scan behavior before deployment (timing results are not representative of real hardware).
- **Unit testing** of function blocks with scripted inputs per scan (as in the Python model above). Tests should step the program scan by scan, set inputs, and assert on outputs and internal state.
- **Scan time budgeting**: record maximum scan time during FAT/SAT with all functions exercised, and include margin against the watchdog.
- **Fault injection**: simulate module failures, communication loss, and power cycling to verify output safe states and restart behavior.
- **Static analysis and coding standards** (for example, PLCopen coding guidelines): single writer per variable, no blocking loops, explicit initialization, bounded loops.

### Common Pitfalls

- Assuming the PLC reacts to inputs instantly instead of at the next scan.
- Missing short pulses because $t_{pulse} < T_{scan}$.
- Duplicate writes to the same output (last write wins).
- Using level signals where one-shot edge detection is needed (counters incrementing every scan).
- Unbounded or blocking loops causing watchdog faults.
- Reading asynchronously updated inputs multiple times within a scan and seeing inconsistent values.
- Not defining retentive versus non-retentive data, causing incorrect state after restart.
- Ignoring scan jitter when tuning digital control loops (use a periodic task so the sampling period is constant).
- Increasing communications load (new HMI screens, OPC UA clients) without re-measuring maximum scan time.
- Assuming behavior documented for one vendor applies to another.

### Design Checklist

1. Define response-time requirements per function and assign each to an appropriate task (cyclic, periodic, or interrupt).
2. Estimate and measure worst-case scan time, and set the watchdog with margin.
3. Compute minimum detectable pulse width for critical inputs and use hardware features where necessary.
4. Write each output in one place and order logic from producers to consumers.
5. Use edge detection for event-driven actions and state machines instead of blocking loops.
6. Specify retention, initialization, and restart behavior for all data and outputs.
7. Define safe output behavior for STOP, fault, and communication loss.
8. Buffer asynchronously updated inputs when consistency is required.
9. Test with scripted scan-by-scan scenarios and fault injection.
10. Track scan-time metrics in operation to detect regression as the program evolves.

**Conclusion**

PLC architecture and the scan cycle together define what a PLC program can and cannot guarantee. The hardware and firmware architecture (CPU, memory areas, I/O subsystem, runtime, task scheduler) provides a deterministic execution environment, while the scan cycle structures time into sampled input, ordered logic evaluation, and batched output update. Reliable automation software follows from respecting these properties: treat inputs as sampled snapshots, treat scan time and jitter as design parameters, order and structure logic deliberately, supervise execution with watchdogs, and define behavior explicitly for startup, faults, and shutdown. Vendor-specific details (image handling, task priorities, restart modes) change the specifics, so always confirm behavior against the documentation of the target controller.

**Related Topics**

- IEC 61131-3 languages (Ladder Diagram, Function Block Diagram, Structured Text, Sequential Function Chart)
- PLC program organization: function blocks, user-defined types, libraries, and the PLCopen coding guidelines
- Task scheduling, interrupts, and jitter analysis on PLC runtimes
- Fieldbus and industrial Ethernet cycle synchronization (EtherCAT distributed clocks, PROFINET IRT, TSN)
- Motion control function blocks (PLCopen Motion Control)
- Safety PLC programming and safety response-time calculation (ISO 13849, IEC 62061)
- Soft PLC, virtual PLC, and real-time hypervisor deployments
- Redundant controller architectures and bumpless failover
- PLC testing: simulation, virtual commissioning, automated test frameworks
- State machine design patterns for PLC sequencing (ISA-88 states, PackML)
## PLC Hardware Architecture and Scan Cycle


### Overview

A Programmable Logic Controller (PLC) is a ruggedized, deterministic industrial computer that reads field inputs, executes a user program, and drives field outputs. In Cyber-Physical Systems (CPS) and Industry 4.0, the PLC is the real-time control element that couples physical processes (motors, valves, conveyors, sensors) to higher-level information systems. Two ideas define its behavior:

- **Hardware architecture**: the physical and logical building blocks (power supply, CPU, memory, I/O modules, backplane, communication interfaces).
- **Scan cycle**: the cyclic execution model that determines timing, determinism, and the visible behavior of the control logic.

**Key Points**

- A PLC is built around a CPU module, memory, an I/O subsystem, a power supply, and communication interfaces.
- Execution is cyclic. Inputs are sampled into an image, the program runs against that image, and results are written to the outputs.
- Scan time and I/O latency set the real-time response limits of the control system.
- Isolation, filtering, watchdogs, and retentive memory are what make PLCs suitable for harsh industrial environments.

---

### PLC Hardware Architecture

#### Block Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>PLC Modular Hardware Architecture (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">PLC Modular Hardware Architecture (svg_diagram)</text>
<rect x="20" y="40" width="720" height="230" rx="8" fill="#f5f7fa" stroke="#34495e" stroke-width="2" />
<text x="32" y="58" font-weight="bold" fill="#34495e">PLC Rack / Chassis</text>
<rect x="40" y="75" width="90" height="120" rx="5" fill="#f9e79f" stroke="#7d6608" />
<text x="85" y="130" text-anchor="middle">Power</text>
<text x="85" y="146" text-anchor="middle">Supply</text>
<text x="85" y="162" text-anchor="middle" font-size="10">24 VDC / 120-240 VAC</text>
<rect x="150" y="75" width="200" height="120" rx="5" fill="#aed6f1" stroke="#1b4f72" />
<text x="250" y="93" text-anchor="middle" font-weight="bold">CPU Module</text>
<rect x="162" y="103" width="85" height="30" rx="3" fill="#ffffff" stroke="#1b4f72" />
<text x="204" y="122" text-anchor="middle" font-size="11">Processor</text>
<rect x="255" y="103" width="85" height="30" rx="3" fill="#ffffff" stroke="#1b4f72" />
<text x="297" y="122" text-anchor="middle" font-size="11">Work RAM</text>
<rect x="162" y="141" width="85" height="30" rx="3" fill="#ffffff" stroke="#1b4f72" />
<text x="204" y="160" text-anchor="middle" font-size="11">Load Flash</text>
<rect x="255" y="141" width="85" height="30" rx="3" fill="#ffffff" stroke="#1b4f72" />
<text x="297" y="160" text-anchor="middle" font-size="11">Retentive RAM</text>
<text x="250" y="187" text-anchor="middle" font-size="10">Watchdog / Mode switch / Ethernet</text>
<rect x="370" y="75" width="80" height="120" rx="5" fill="#abebc6" stroke="#145a32" />
<text x="410" y="125" text-anchor="middle">Digital</text>
<text x="410" y="141" text-anchor="middle">Input</text>
<text x="410" y="157" text-anchor="middle" font-size="10">DI</text>
<rect x="460" y="75" width="80" height="120" rx="5" fill="#abebc6" stroke="#145a32" />
<text x="500" y="125" text-anchor="middle">Digital</text>
<text x="500" y="141" text-anchor="middle">Output</text>
<text x="500" y="157" text-anchor="middle" font-size="10">DO</text>
<rect x="550" y="75" width="80" height="120" rx="5" fill="#f5cba7" stroke="#6e2c00" />
<text x="590" y="125" text-anchor="middle">Analog</text>
<text x="590" y="141" text-anchor="middle">Input</text>
<text x="590" y="157" text-anchor="middle" font-size="10">AI</text>
<rect x="640" y="75" width="80" height="120" rx="5" fill="#f5cba7" stroke="#6e2c00" />
<text x="680" y="125" text-anchor="middle">Analog</text>
<text x="680" y="141" text-anchor="middle">Output</text>
<text x="680" y="157" text-anchor="middle" font-size="10">AO</text>
<rect x="40" y="215" width="680" height="22" rx="4" fill="#d5d8dc" stroke="#566573" />
<text x="380" y="231" text-anchor="middle" font-weight="bold">Backplane Bus (data + power distribution)</text>
<line x1="85" y1="195" x2="85" y2="215" stroke="#566573" stroke-width="2" />
<line x1="250" y1="195" x2="250" y2="215" stroke="#566573" stroke-width="2" />
<line x1="410" y1="195" x2="410" y2="215" stroke="#566573" stroke-width="2" />
<line x1="500" y1="195" x2="500" y2="215" stroke="#566573" stroke-width="2" />
<line x1="590" y1="195" x2="590" y2="215" stroke="#566573" stroke-width="2" />
<line x1="680" y1="195" x2="680" y2="215" stroke="#566573" stroke-width="2" />
<rect x="370" y="310" width="80" height="40" rx="4" fill="#ffffff" stroke="#145a32" />
<text x="410" y="334" text-anchor="middle" font-size="11">Switches, PBs</text>
<rect x="460" y="310" width="80" height="40" rx="4" fill="#ffffff" stroke="#145a32" />
<text x="500" y="334" text-anchor="middle" font-size="11">Contactors</text>
<rect x="550" y="310" width="80" height="40" rx="4" fill="#ffffff" stroke="#6e2c00" />
<text x="590" y="334" text-anchor="middle" font-size="11">4-20 mA TX</text>
<rect x="640" y="310" width="80" height="40" rx="4" fill="#ffffff" stroke="#6e2c00" />
<text x="680" y="334" text-anchor="middle" font-size="11">VFD / Valve</text>
<line x1="410" y1="195" x2="410" y2="310" stroke="#145a32" stroke-dasharray="4,3" />
<line x1="500" y1="195" x2="500" y2="310" stroke="#145a32" stroke-dasharray="4,3" />
<line x1="590" y1="195" x2="590" y2="310" stroke="#6e2c00" stroke-dasharray="4,3" />
<line x1="680" y1="195" x2="680" y2="310" stroke="#6e2c00" stroke-dasharray="4,3" />
<text x="545" y="370" text-anchor="middle" font-size="11" fill="#555">Field devices (sensors and actuators)</text>
<rect x="40" y="310" width="130" height="40" rx="4" fill="#ffffff" stroke="#1b4f72" />
<text x="105" y="334" text-anchor="middle" font-size="11">Engineering PC</text>
<rect x="190" y="310" width="130" height="40" rx="4" fill="#ffffff" stroke="#1b4f72" />
<text x="255" y="326" text-anchor="middle" font-size="11">HMI / SCADA /</text>
<text x="255" y="341" text-anchor="middle" font-size="11">MES / OPC UA</text>
<line x1="205" y1="195" x2="105" y2="310" stroke="#1b4f72" stroke-dasharray="4,3" />
<line x1="290" y1="195" x2="255" y2="310" stroke="#1b4f72" stroke-dasharray="4,3" />
<text x="180" y="395" text-anchor="middle" font-size="11" fill="#555">Network and programming interfaces</text>
</svg>

#### Core Functional Blocks

| Block | Function | Notes |
| --- | --- | --- |
| **Power supply** | Converts mains (e.g., 120/230 VAC) or 24 VDC to the logic voltages (e.g., 5 V / 3.3 V) the backplane and CPU need | Often supplies 24 VDC to field sensors. Sized by total backplane current budget |
| **CPU module** | Executes the user program, manages memory, handles diagnostics and communications | Contains processor, firmware, memory, watchdog, mode selector |
| **Memory** | Stores firmware, program, data, and retentive values | See memory table below |
| **I/O modules** | Interface the CPU to field signals through conditioning and isolation | Digital, analog, and specialty (counter, positioning, temperature) |
| **Backplane / bus** | Carries data and power between CPU and modules | Proprietary parallel/serial bus or rack-based bus |
| **Communication modules** | Fieldbus and network connectivity | Industrial Ethernet (PROFINET, EtherNet/IP, Modbus TCP), PROFIBUS, serial, OPC UA |
| **Programming port** | Engineering access for download, online monitoring, and debugging | Typically Ethernet or USB |

#### CPU Internals

The CPU module typically contains:

- **Main processor**: a microprocessor or SoC. Many vendors use an ASIC or FPGA for bit-level (Boolean) instruction acceleration. Details are vendor-specific.
- **Firmware / operating system**: a real-time executive that implements the scan cycle, task scheduler, communication stacks, and diagnostics.
- **Watchdog timer**: a hardware timer that must be reset every scan. If the scan exceeds its limit, the CPU faults and typically drives outputs to a defined safe state.
- **Mode switch**: RUN / STOP (and sometimes PROGRAM or REMOTE) selects whether the program executes.
- **Status indicators**: LEDs for RUN, STOP, fault, force, and communication state.

#### Memory Organization

| Memory type | Technology | Content | Volatility |
| --- | --- | --- | --- |
| **System / firmware memory** | Flash / ROM | OS, instruction set, drivers | Non-volatile |
| **Load memory** | Flash / memory card | Stored project (program, configuration) | Non-volatile |
| **Work memory** | RAM | Executing program code and active data | Volatile |
| **Retentive memory** | Battery-backed or supercapacitor-backed RAM, or NVRAM/FRAM | Values flagged to survive power loss (counters, setpoints, recipe data) | Retained through power cycles |

IEC 61131-3 defines located-variable addressing that maps variables to physical memory areas:

| Prefix | Area | Example |
| --- | --- | --- |
| `%I` | Input image | `%IX0.0` (bit), `%IW2` (word) |
| `%Q` | Output image | `%QX0.1`, `%QW4` |
| `%M` | Internal / marker memory | `%MX10.0`, `%MW20` |

**Retentive vs. non-retentive variables.** A power cycle or warm restart typically clears non-retentive variables to their initial values, while variables declared `RETAIN` keep their values. Exact warm/cold restart semantics are vendor-dependent.

#### Input/Output Subsystem

**Digital Inputs (DI)**

- Detect discrete ON/OFF states (typically 24 VDC, also 120/230 VAC variants).
- Each channel has a threshold detector, a hardware or software **input filter** (to reject contact bounce and noise), and **optical isolation** (optocoupler) between field and logic.
- **Sinking vs. sourcing**:
  - A *sinking input* provides a current path to common, so the sensor sources current into it (PNP sensor).
  - A *sourcing input* supplies current to the sensor, which sinks it to common (NPN sensor).

**Digital Outputs (DO)**

- Drive loads such as solenoids, contactor coils, and indicator lamps.
- Output types:
  - **Relay**: handles AC/DC, higher currents, slower switching (milliseconds), finite mechanical life.
  - **Transistor (MOSFET/BJT)**: DC only, fast, long life, lower current.
  - **Triac / SSR**: AC loads, no moving parts.
- Inductive loads require flyback diodes or snubbers to suppress voltage spikes.

**Analog Inputs (AI)**

- Convert continuous signals (4–20 mA, 0–10 V, thermocouple, RTD) via an **ADC** to integer counts.
- Resolution of an $n$-bit converter over full-scale range $FS$:

$$LSB = \frac{FS}{2^{n}}$$

- Scaling a 4–20 mA signal to engineering units (EU):

$$EU = EU_{min} + \frac{I - 4\,\text{mA}}{16\,\text{mA}}\,(EU_{max} - EU_{min})$$

- A current below roughly 4 mA (for example near 0 mA) indicates **wire break** on a live-zero loop, which is why 4–20 mA is preferred over 0–20 mA for diagnostics.

**Analog Outputs (AO)**

- A **DAC** converts integer counts to a current or voltage that drives valve positioners, VFD speed references, and similar devices.

**Specialty modules**: high-speed counters, motion/positioning, PID/temperature loops, weighing, serial (RS-232/485), and safety I/O.

#### Form Factors and Topologies

| Form factor | Description | Typical use |
| --- | --- | --- |
| **Compact / brick** | CPU, power supply, and fixed I/O in one housing | Small machines |
| **Modular / rack** | Separate CPU and hot- or cold-swappable I/O on a backplane | Medium to large systems |
| **Distributed (remote) I/O** | I/O stations connected to the CPU over a fieldbus or industrial Ethernet | Large plants, reduced wiring |
| **Soft PLC / PC-based** | IEC 61131-3 runtime on an industrial PC or real-time OS | Integration with vision, AI, and IT workloads |
| **Edge / virtual PLC** | Containerized or virtualized runtime on edge infrastructure | Industry 4.0 flexible automation |

Other architectural variants include **redundant CPUs** (hot-standby with synchronization), **safety PLCs** (SIL/PL-rated, dual-channel, with diagnostics), and **hybrid controllers**.

#### Hardware Robustness Features

- Galvanic isolation (typically 500 V to several kV, depending on module)
- Wide operating temperature ranges and conformal coating options
- EMC immunity (surge, burst, ESD)
- Short-circuit and overload protection on outputs
- Diagnostic interrupts for wire break, short circuit, and out-of-range values
- Configurable **substitute values** or **hold-last-value** behavior on fault

---

### The Scan Cycle

#### Concept

The PLC executes in a continuous, deterministic loop. It does not react to inputs asynchronously in the program body. It samples a *snapshot* of the inputs, computes, and then updates outputs.

#### Phases of the Classic Scan Cycle

1. **Housekeeping / Overhead (system tasks)**: self-diagnostics, watchdog reset, memory checks, and servicing communications (programming-device requests, network messaging).
2. **Input Scan**: the state of all physical inputs is copied into the **process image of inputs** (the *input image table*).
3. **Program Scan (Execution)**: the user logic executes top to bottom, rung by rung or statement by statement, reading from the input image and internal memory, and writing results to the **process image of outputs** and internal variables.
4. **Output Scan**: the output image table is copied to the physical output modules.

```mermaid
flowchart TD
    A([Power-up / STOP to RUN]) --> B[Initialization: self-test, memory init, retentive restore]
    B --> C[Housekeeping: diagnostics, communications, watchdog reset]
    C --> D[Input Scan: physical inputs copied to input image]
    D --> E[Program Execution: logic evaluated against images]
    E --> F[Output Scan: output image copied to physical outputs]
    F --> G{Scan time under watchdog limit?}
    G -- Yes --> C
    G -- No --> H[Watchdog fault: CPU STOP, outputs to safe state]
```

**Note on ordering.** Some platforms run the communication/housekeeping slice at the start of the scan, others at the end, and some time-slice it as a fixed percentage of the scan. The logical sequence "read inputs, execute, write outputs" is common to all, while the precise placement of overhead is vendor-dependent.

#### Image Table Behavior

```mermaid
sequenceDiagram
    participant Field as Field Inputs
    participant PI as Input Image
    participant Prog as User Program
    participant PQ as Output Image
    participant Out as Field Outputs
    Field->>PI: Input scan (snapshot copy)
    Note over PI: Values frozen for the whole program scan
    Prog->>PI: Read inputs
    Prog->>PQ: Write results
    PQ->>Out: Output scan (bulk copy)
    Note over Out: Outputs change only here
```

Because the program reads a frozen snapshot:

- A field input that changes mid-scan is not seen until the next input scan.
- Writing an output multiple times in one scan only sends the *final* value to the physical output. Intermediate states are never visible externally.
- Logic is consistent within one scan, since every instruction sees the same input values.

#### Scan Time

**Definition.** Scan time (cycle time) is the duration of one full pass:

$$T_{scan} = T_{ovh} + T_{in} + T_{prog} + T_{out}$$

where:

- $T_{ovh}$ is housekeeping and communications overhead,
- $T_{in}$ is the input-image update time (scales with I/O count and bus speed),
- $T_{prog}$ is user-program execution time,
- $T_{out}$ is the output-image update time.

An estimate of the program term is:

$$T_{prog} \approx \sum_{i} N_i \cdot t_i$$

where $N_i$ is the count of instructions of type $i$ and $t_i$ is their execution time. Boolean instructions are typically much faster than floating-point math, data moves, or function-block calls. Absolute per-instruction times are vendor- and CPU-specific [Unverified for any given model; consult the manufacturer's instruction-timing tables].

**Factors that increase scan time:**

- Larger programs and heavy floating-point or string handling
- More I/O points or slower distributed I/O (network update times)
- Communication load (messaging, diagnostics, online monitoring)
- Loops (`FOR`, `WHILE`) with large iteration counts
- Complex function blocks (PID, motion, sorting, recipe handling)

#### Response Time and Determinism

The **I/O response time** is the delay between a physical input event and the corresponding output reaction.

- **Worst case**: the input changes just after the input scan, so it is seen on the *next* scan, and its effect reaches the outputs at the end of that scan:

$$T_{resp,max} \approx T_{filter} + 2\,T_{scan} + T_{out,delay}$$

- **Best case**: the input changes just before the input scan:

$$T_{resp,min} \approx T_{filter} + T_{prog} + T_{out} + T_{out,delay}$$

where $T_{filter}$ is the input module filter time and $T_{out,delay}$ is the output module switching delay (for example, relay operate time).

**Determinism** means the worst-case response is bounded and predictable. It requires a bounded scan, which in turn requires bounded loops, no unbounded blocking calls, and a configured watchdog.

**Jitter.** If the scan is not fixed-period, $T_{scan}$ varies with program path and communication load. Cyclic tasks with a fixed interval reduce jitter.

#### Watchdog Timer

- A hardware (and/or firmware) timer is reset at the end of each scan.
- If $T_{scan} > T_{watchdog}$ (for example, an infinite loop or a runaway block), the CPU enters a fault or STOP state.
- Outputs go to a configured safe state (de-energized, hold-last, or substitute values).
- The watchdog limit is typically set to a multiple of the normal worst-case scan time, for example $T_{watchdog} \approx 2\text{–}3 \times T_{scan,max}$ [Inference: a common engineering rule of thumb, not a standard requirement].

#### Worked Example: Scan Timing and Response

**Example**

Given:

- $T_{ovh} = 1.5\ \text{ms}$
- $T_{in} = 0.2\ \text{ms}$
- $T_{prog} = 3.0\ \text{ms}$
- $T_{out} = 0.3\ \text{ms}$
- Input filter $T_{filter} = 3\ \text{ms}$
- Output delay $T_{out,delay} = 0.5\ \text{ms}$

Scan time:

$$T_{scan} = 1.5 + 0.2 + 3.0 + 0.3 = 5.0\ \text{ms}$$

Worst-case response:

$$T_{resp,max} \approx 3 + 2(5.0) + 0.5 = 13.5\ \text{ms}$$

Best-case response:

$$T_{resp,min} \approx 3 + 3.0 + 0.3 + 0.5 = 6.8\ \text{ms}$$

**Output**

- Scan time: 5.0 ms (200 Hz update rate)
- Response window: 6.8 ms to 13.5 ms

**Conclusion**: a signal requiring reaction faster than about 13.5 ms (for example, a high-speed reject gate) cannot be guaranteed by this cyclic scan alone. It needs a hardware interrupt, a high-speed counter or technology module, a faster cyclic task, or immediate I/O instructions.

#### Program Execution Order Effects

Because execution is sequential within a scan, **the order of logic matters**.

**Example (ladder logic, text rendition)**



```
Rung 1:   |--[ Start_PB ]--+--[ /Stop_PB ]--( Motor_Req )--|
|
Rung 2:   |--[ Motor_Req ]-----------------( Motor_Out )--|
```

- If Rung 1 precedes Rung 2, `Motor_Out` follows `Start_PB` within the *same* scan.
- If the order is reversed, `Motor_Out` lags by **one scan**, because Rung 2 reads the stale value of `Motor_Req` from the previous scan.

**Key Points**

- Place producer logic before consumer logic where timing matters.
- Avoid "double coil" (writing the same output in multiple places). The last write wins, producing hard-to-debug behavior.
- Edge detection (`R_TRIG`, `F_TRIG`) is evaluated once per scan, so a pulse shorter than one scan can be missed entirely.

#### Structured Text Example: Scan-Aware Logic

```iecst
PROGRAM MotorControl
VAR
    StartPB   AT %IX0.0 : BOOL;   // Input image
    StopPB    AT %IX0.1 : BOOL;   // Normally-closed stop wired as TRUE when healthy
    MotorCmd  AT %QX0.0 : BOOL;   // Output image
    StartEdge : R_TRIG;           // Rising-edge detector
    ScanCount : UDINT;            // Counts scans (non-retentive)
END_VAR

StartEdge(CLK := StartPB);

// Seal-in (latching) logic
IF StartEdge.Q THEN
    MotorCmd := TRUE;
END_IF;

IF NOT StopPB THEN
    MotorCmd := FALSE;            // Stop has priority (evaluated last)
END_IF;

ScanCount := ScanCount + 1;
END_PROGRAM
```

**Output**: `MotorCmd` is written to the output image during program execution but only reaches the physical output during the *Output Scan* at the end of the scan.

---

### Task Model in IEC 61131-3 Controllers

Modern PLCs generalize the single loop into multiple **tasks**, each with its own trigger and priority.

| Task type | Trigger | Typical use |
| --- | --- | --- |
| **Cyclic (periodic)** | Fixed interval (e.g., 10 ms) | Control loops, motion, sampling |
| **Freewheeling (continuous)** | Restarts immediately after completion | Background or non-time-critical logic |
| **Event-driven** | Rising edge of a Boolean or hardware interrupt | Rapid response, alarms |
| **Startup / shutdown** | Mode transitions | Initialization, safe-state handling |

**Example (task configuration in IEC 61131-3 syntax)**

```iecst
CONFIGURATION Plant
  RESOURCE CPU1 ON PLC
    TASK FastTask(INTERVAL := T#10ms, PRIORITY := 1);
    TASK SlowTask(INTERVAL := T#100ms, PRIORITY := 5);
    PROGRAM P_Fast WITH FastTask : MotorControl;
    PROGRAM P_Slow WITH SlowTask : DataLogging;
  END_RESOURCE
END_CONFIGURATION
```

**Key Points**

- Higher-priority tasks **preempt** lower-priority ones (in preemptive implementations; the exact scheduling policy is vendor-dependent).
- Each task has its own effective scan with its own I/O update behavior. I/O consistency between tasks may require explicit handling.
- A **task overrun** (execution time exceeding its interval) raises a diagnostic event or fault, depending on configuration.

---

### Techniques to Beat Scan Limitations

| Technique | Description | Trade-off |
| --- | --- | --- |
| **Immediate I/O instructions** | Read or write a physical point mid-scan, bypassing the image | Breaks the consistent-snapshot guarantee |
| **Hardware interrupts** | Input edge triggers an interrupt routine (OB/ISR) that preempts the scan | Must keep ISR short and deterministic |
| **Periodic interrupts / fast tasks** | Execute critical logic at a faster fixed interval | Uses CPU budget |
| **High-speed counters** | Hardware counts pulses independent of the scan | Extra module or CPU feature |
| **Technology / motion modules** | Offload time-critical functions to dedicated processors | Cost, added configuration |
| **Distributed intelligence** | Smart drives and I/O execute local logic | System complexity |
| **Optimization** | Remove unneeded code, avoid long loops, use efficient data types | Engineering effort |

---

### Startup, Modes, and Fault Behavior

1. **Power-up**: self-test, firmware boot, load program from load memory to work memory, restore retentive data.
2. **STOP mode**: program not executed. Outputs go to their STOP-state configuration (typically OFF or hold-last or substitute values).
3. **STARTUP / initialization**: variables initialized (cold start) or retained (warm start), startup tasks run.
4. **RUN mode**: the scan cycle executes continuously.
5. **Fault handling**: on a watchdog timeout, program error (such as division by zero or array out-of-bounds), or I/O fault, the CPU either executes a fault-handler routine and continues or transitions to STOP, depending on configuration.

**Key Points**

- Always design the **fail-safe state** of every output. A de-energized-on-fault convention (normally-energized safety circuits) is the common practice.
- Safety-critical functions belong on certified safety hardware and logic, not on standard PLC logic alone.

---

### Practical Design Guidelines

- Estimate worst-case $T_{scan}$ and verify against the process's required response time with margin.
- Set input filter times to match sensor characteristics (shorter for fast proximity sensors, longer for noisy mechanical contacts).
- Keep the main cyclic program deterministic: avoid unbounded loops and heavy string or file operations in time-critical tasks.
- Partition work into prioritized tasks (fast control vs. slow supervisory logic).
- Monitor scan time (min, max, and average) at commissioning and in production, since the maximum value reveals worst-case behavior.
- Use diagnostics (wire-break, short-circuit, and module-fault alarms) rather than assuming healthy field wiring.
- Document I/O mapping, including sinking/sourcing type, voltage level, and fail-safe state.

**Conclusion**

A PLC's behavior is determined jointly by its hardware (CPU, memory, isolated I/O, backplane, and communication interfaces) and its cyclic execution model. The scan cycle of input scan, program execution, and output scan gives consistent, predictable logic at the cost of bounded latency. Understanding the scan-time budget and the worst-case response formula lets engineers decide when standard cyclic logic suffices and when interrupts, high-speed hardware, or distributed intelligence are required.

---

**Related Topics**

- IEC 61131-3 programming languages (Ladder Diagram, Function Block Diagram, Structured Text, Instruction List, Sequential Function Chart)
- IEC 61131-3 data types, variables, and program organization units
- Task configuration, scheduling, and interrupt-driven execution
- Fieldbus and industrial Ethernet I/O (PROFINET, EtherNet/IP, EtherCAT, Modbus TCP)
- Sinking/sourcing wiring, sensor types, and signal conditioning
- Analog signal scaling, filtering, and calibration
- Safety PLCs and functional safety (SIL, PL, IEC 61508 / IEC 62061 / ISO 13849)
- Redundant and high-availability PLC architectures
- Soft PLCs, virtual PLCs, and edge-based control for Industry 4.0
- PLC diagnostics, watchdog configuration, and cycle-time monitoring
- OPC UA integration and PLC-to-MES/SCADA data exchange
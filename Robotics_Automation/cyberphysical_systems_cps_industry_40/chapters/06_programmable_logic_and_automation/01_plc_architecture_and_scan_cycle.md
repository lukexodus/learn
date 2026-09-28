## PLC Architecture and Scan Cycle


### Overview

A Programmable Logic Controller (PLC) is an industrial digital computer designed to control machinery and processes in real time, ruggedized for factory-floor conditions (electrical noise, vibration, temperature extremes) and built for deterministic, cyclic execution rather than general-purpose computing. In Cyber-Physical Systems and Industry 4.0 architectures, PLCs form the primary bridge between the physical process (sensors, actuators, motors) and higher-level digital systems (SCADA, MES, cloud analytics), making their internal architecture and execution model foundational to understanding CPS control-layer behavior.

### Hardware Architecture

#### 1. Central Processing Unit (CPU) Module

Executes the user program, manages memory, and coordinates communication with I/O modules. Contains the processor, working memory (RAM), and firmware/operating memory (ROM/Flash) that holds the runtime executive and diagnostic routines.

#### 2. Power Supply Module

Converts facility AC (or DC) power to the regulated low-voltage DC required by the CPU and backplane. Often modular and separately rated for redundancy in high-availability CPS deployments.

#### 3. Input Modules

Convert real-world signals into a form the CPU can process:

- **Discrete/digital inputs**: on/off signals from limit switches, push buttons, proximity sensors (typically 24V DC or 120/240V AC).
- **Analog inputs**: continuous signals (4-20mA, 0-10V) from sensors like pressure transducers, thermocouples, or flow meters, digitized via onboard analog-to-digital converters (ADC).

#### 4. Output Modules

Convert CPU-generated digital values into physical actions:

- **Discrete outputs**: relay, transistor, or triac outputs driving motor starters, solenoids, indicator lamps.
- **Analog outputs**: drive variable-speed drives, control valves, or other devices needing continuous signals via digital-to-analog conversion (DAC).

#### 5. Communication Modules

Provide connectivity to fieldbuses and industrial networks (Modbus, PROFINET, EtherNet/IP, OPC UA) enabling integration with HMIs, SCADA systems, and higher CPS layers such as MES/ERP.

#### 6. Backplane/Bus

The physical and electrical interconnect (rack-based or modular) over which the CPU, I/O, and communication modules exchange data at high speed, typically with a fixed, deterministic bus-access protocol.

### PLC Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 420" font-family="sans-serif">
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold">PLC Hardware Architecture (svg_diagram)</text>

<rect x="60" y="330" width="560" height="30" fill="#d5d8dc" stroke="black" stroke-width="1.5" />
<text x="340" y="350" text-anchor="middle" font-size="13" font-weight="bold">Backplane / Communication Bus</text>

<rect x="60" y="200" width="100" height="110" fill="#f9e79f" stroke="black" stroke-width="1.5" />
<text x="110" y="255" text-anchor="middle" font-size="12" font-weight="bold">Power</text>
<text x="110" y="270" text-anchor="middle" font-size="12" font-weight="bold">Supply</text>

<rect x="185" y="180" width="130" height="130" fill="#aed6f1" stroke="black" stroke-width="1.5" />
<text x="250" y="235" text-anchor="middle" font-size="12" font-weight="bold">CPU</text>
<text x="250" y="250" text-anchor="middle" font-size="11">(Processor,</text>
<text x="250" y="265" text-anchor="middle" font-size="11">RAM, Firmware)</text>

<rect x="335" y="180" width="110" height="130" fill="#a9dfbf" stroke="black" stroke-width="1.5" />
<text x="390" y="230" text-anchor="middle" font-size="12" font-weight="bold">Input</text>
<text x="390" y="245" text-anchor="middle" font-size="12" font-weight="bold">Module</text>
<text x="390" y="262" text-anchor="middle" font-size="10">Digital / Analog</text>

<rect x="465" y="180" width="110" height="130" fill="#f5b7b1" stroke="black" stroke-width="1.5" />
<text x="520" y="230" text-anchor="middle" font-size="12" font-weight="bold">Output</text>
<text x="520" y="245" text-anchor="middle" font-size="12" font-weight="bold">Module</text>
<text x="520" y="262" text-anchor="middle" font-size="10">Digital / Analog</text>

<rect x="185" y="70" width="260" height="80" fill="#d2b4de" stroke="black" stroke-width="1.5" />
<text x="315" y="105" text-anchor="middle" font-size="12" font-weight="bold">Communication Module</text>
<text x="315" y="122" text-anchor="middle" font-size="10">Modbus / PROFINET / EtherNet-IP / OPC UA</text>

<line x1="250" y1="150" x2="250" y2="180" stroke="black" stroke-width="1.5" />
<line x1="110" y1="310" x2="110" y2="330" stroke="black" stroke-width="1.5" />
<line x1="250" y1="310" x2="250" y2="330" stroke="black" stroke-width="1.5" />
<line x1="390" y1="310" x2="390" y2="330" stroke="black" stroke-width="1.5" />
<line x1="520" y1="310" x2="520" y2="330" stroke="black" stroke-width="1.5" />


<text x="390" y="170" text-anchor="middle" font-size="10" font-style="italic">Sensors →</text>

<text x="520" y="170" text-anchor="middle" font-size="10" font-style="italic">→ Actuators</text>

</svg>

### The Scan Cycle

The scan cycle is the deterministic, repeating execution loop that defines PLC operation. Unlike general-purpose computers running multitasking operating systems, a PLC executes a fixed sequence of phases repeatedly, which is central to its real-time predictability in CPS control loops.

#### Phase 1: Input Scan (Read Inputs)

The CPU reads the state of all physical input points and copies their values into an internal memory area called the **input image table** (or process image input). During program execution, the logic reads from this snapshot rather than directly polling physical inputs, ensuring all rungs of logic see a consistent, unchanging set of input values for that scan.

#### Phase 2: Program Execution (Logic Solve)

The CPU executes the user program — typically written in Ladder Logic, Structured Text, Function Block Diagram, Instruction List, or Sequential Function Chart per IEC 61131-3 — reading from the input image table and writing results to the **output image table**, top to bottom, left to right, rung by rung (for ladder logic).

#### Phase 3: Output Scan (Write Outputs)

The CPU transfers the values from the output image table to the physical output modules, energizing or de-energizing actual field devices. As with inputs, outputs are updated in a single batch operation rather than continuously during logic execution.

#### Phase 4: Housekeeping / Overhead

Includes communication servicing (responding to network requests from HMI/SCADA/engineering workstations), internal diagnostics, memory management, and watchdog timer servicing. Watchdog timers detect scan cycles that exceed a maximum allowed duration, triggering a fault state to prevent a hung program from silently failing to control the process.

### Scan Cycle Flow

```mermaid
flowchart TD
    A[Start of Scan] --> B[Input Scan: Copy physical inputs to Input Image Table]
    B --> C[Program Execution: Solve logic using Input Image Table, write to Output Image Table]
    C --> D[Output Scan: Write Output Image Table to physical outputs]
    D --> E[Housekeeping: Communications, Diagnostics, Watchdog Service]
    E --> A
```

### Key Points

- The **image table architecture** (reading a snapshot of inputs, writing a batch of outputs) is what makes ladder logic execution deterministic and race-condition-free within a single scan, since logic never sees inputs changing mid-execution.
- **Scan time** is the total time for one complete cycle and is a key performance metric; it varies with program size, complexity, and number of I/O points. [Inference] Typical scan times range from under a millisecond to tens of milliseconds depending on CPU class and program size, but exact figures are vendor- and configuration-dependent and should be verified against the specific PLC's datasheet.
- Because inputs are only sampled once per scan, an input pulse shorter than the scan time may be missed entirely — a critical consideration when interfacing PLCs with fast physical events (this is why high-speed counter modules or interrupt-driven inputs exist as an exception to standard scan-based sampling).
- **Watchdog timers** are a safety-critical mechanism: if a scan cycle fails to complete within its configured maximum time, the PLC transitions to a fault/stop state rather than continuing with potentially corrupted or stale logic execution.
- Some modern PLCs support **immediate I/O instructions** that bypass the image table to read/write physical I/O directly mid-scan, used sparingly for time-critical operations at the cost of breaking full determinism guarantees for that specific I/O point.

### Execution Models Beyond the Basic Scan

- **Cyclic (free-running) scan**: The default model described above; the CPU repeats the cycle continuously as fast as the program and housekeeping allow.
- **Fixed/constant scan time**: The CPU pads each cycle to a configured fixed duration, useful when consistent timing (rather than maximum speed) matters for control loop stability, such as PID loops relying on a known, constant sample period.
- **Interrupt-driven execution**: Certain events (high-speed counter thresholds, communication interrupts, timed interrupts) can preempt the normal scan to execute a dedicated interrupt service routine, then return control to the main scan — used for time-critical operations that cannot wait for the next normal scan.

### Example: Scan Time Impact on Control Loop Timing

Consider a PLC-based PID temperature control loop where the scan time is $T_{scan} = 10\text{ ms}$ and the controller is implemented purely within cyclic scan logic (no fixed-interval interrupt). The effective sampling period for the PID algorithm is bounded below by $T_{scan}$, and if the program varies in execution time scan-to-scan (due to conditional branches), the PID's assumed fixed sample period $T_s$ may not exactly match actual elapsed time between executions. This timing jitter can introduce error into derivative and integral terms.

$$u(k) = K_p e(k) + K_i \sum_{i=0}^{k} e(i)\,T_s + K_d \frac{e(k) - e(k-1)}{T_s}$$

[Inference] If $T_s$ used in the discrete PID calculation assumes a fixed value but actual scan-to-scan timing varies, the integral and derivative terms accumulate a modeling error proportional to the mismatch; this is why many industrial PLC PID function blocks measure actual elapsed time each scan rather than assuming a constant $T_s$, though the exact implementation is vendor-specific.

### IEC 61131-3 Programming Languages (Execution Context)

| Language | Description |
| --- | --- |
| **Ladder Diagram (LD)** | Graphical, resembles electrical relay logic; most common for discrete control |
| **Function Block Diagram (FBD)** | Graphical, blocks connected by signal flow lines; common for process/continuous control |
| **Structured Text (ST)** | Textual, Pascal-like syntax; suited to complex algorithms and math |
| **Instruction List (IL)** | Textual, low-level assembly-like (largely deprecated in newer standards) |
| **Sequential Function Chart (SFC)** | Graphical, state-machine/sequence-oriented; suited to batch and sequential processes |

All of these languages compile down to execution within the same scan-cycle model described above — the language choice affects program authoring and readability, not the underlying cyclic execution architecture.

### PLC Role in CPS/Industry 4.0 Architecture

In a layered Industry 4.0 architecture, the PLC typically sits at the **control layer**, directly interfacing with field-level sensors/actuators below it and communicating upward to SCADA/HMI and MES/ERP systems via industrial protocols (OPC UA being increasingly standard for CPS interoperability due to its platform-independent, semantically rich data modeling). The deterministic scan cycle is what allows the PLC to provide the hard real-time guarantees that upper CPS layers (which may run on non-real-time IT infrastructure) generally cannot.

### Conclusion

PLC architecture combines ruggedized, modular hardware (CPU, I/O modules, power supply, communication modules on a shared backplane) with a deterministic scan-cycle execution model (input scan, program execution, output scan, housekeeping) that together provide the predictable, real-time control behavior required at the physical-digital boundary of Cyber-Physical Systems. Understanding the image table mechanism and scan timing behavior is essential for correctly interfacing PLCs with both fast physical processes and higher-level Industry 4.0 systems.

**Next Steps**

- IEC 61131-3 programming languages in depth (Ladder Logic, Structured Text, SFC)
- PID control implementation within PLC scan-cycle constraints
- High-speed counters and interrupt-driven I/O handling
- Industrial communication protocols: Modbus, PROFINET, EtherNet/IP, OPC UA
- PLC redundancy and high-availability architectures
- Integration of PLCs with SCADA and MES systems in Industry 4.0 stacks
- Safety PLCs and SIL-rated (Safety Integrity Level) architectures
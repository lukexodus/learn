## Central Processing Unit Fundamentals


### Overview

The Central Processing Unit (CPU) of a Programmable Logic Controller (PLC) is the module that executes the user program, manages memory, services communications, and coordinates all input/output (I/O) activity. It is the deterministic "brain" of the controller. Unlike a general-purpose office computer CPU, a PLC CPU is engineered for **real-time, cyclic, fault-tolerant operation** in electrically noisy industrial environments, running continuously for months or years without restart.

Physically, a PLC CPU may be a dedicated module that plugs into a rack or backplane (modular PLCs such as Allen-Bradley ControlLogix, Siemens S7-1500), or an integrated unit combining CPU, power supply, and onboard I/O in one housing (compact/brick PLCs such as Siemens S7-1200, Mitsubishi FX series, Allen-Bradley Micro800).

**Key Points**

- The CPU executes the control program repeatedly in a deterministic cycle.
- It reads inputs, evaluates logic, and writes outputs based on memory-resident data.
- It supervises system health through diagnostics and a watchdog timer.
- It provides communication interfaces for programming, HMI/SCADA, and networked devices.
- Behavior, timing, and feature sets vary by manufacturer, family, and firmware version.

---

### Functional Role of the CPU

The CPU performs five major functions:

1. **Program execution:** Interprets and runs the user program written in IEC 61131-3 languages (Ladder Diagram, Function Block Diagram, Structured Text, Instruction List, Sequential Function Chart) or vendor-specific equivalents.
2. **Data handling:** Reads and writes the process image of inputs and outputs, internal bits, timers, counters, and numeric registers.
3. **Communication management:** Services programming-device connections, fieldbus and industrial Ethernet protocols, and peer-to-peer messaging.
4. **Diagnostics and supervision:** Monitors power, memory integrity, program execution time, I/O module health, and internal faults.
5. **Mode control:** Manages operating states such as RUN, STOP/PROGRAM, and FAULT.

### Internal Architecture of a PLC CPU

A PLC CPU comprises several cooperating hardware blocks.

```mermaid
flowchart TD
    PS[Power Supply] --> CPU
    subgraph CPU[CPU Module]
        MP[Microprocessor / ASIC]
        SYS[System ROM / Firmware]
        LOAD[Load Memory - Flash/EEPROM]
        WORK[Work Memory - RAM]
        RET[Retentive Memory - Battery RAM/FRAM]
        WDT[Watchdog Timer]
        CLK[Real-Time Clock]
        COMM[Communication Controllers]
    end
    MP <--> SYS
    MP <--> LOAD
    MP <--> WORK
    MP <--> RET
    MP <--> WDT
    MP <--> CLK
    MP <--> COMM
    CPU <--> BUS[Backplane / I/O Bus]
    BUS <--> IO[Input & Output Modules]
    COMM <--> NET[Ethernet / Fieldbus / Serial / USB]
    NET <--> PG[Programming Device, HMI, SCADA]
```

#### Microprocessor or Processing Engine

The processing core fetches, decodes, and executes instructions. Modern PLC CPUs commonly use one of the following:

- **General-purpose embedded microprocessors** (ARM-based or x86-based cores).
- **Custom ASICs (Application-Specific Integrated Circuits)** that accelerate Boolean/bit operations, which dominate ladder logic.
- **Multi-core or hybrid designs** where one core handles the deterministic control task while another handles communications, web services, or high-level tasks. [Inference] Exact core partitioning differs among vendors and is often not fully published.

Two performance-related characteristics are important:

- **Word size:** Typically 16-bit, 32-bit, or 64-bit internal data paths, influencing numeric range and arithmetic speed.
- **Instruction execution time:** Vendors often publish the time to execute a bit instruction (for example, tens of nanoseconds) and a word/floating-point instruction (hundreds of nanoseconds to microseconds). These are vendor-specified figures under defined conditions and may not reflect real-world program timing.

#### Memory Subsystems

PLC CPUs organize memory by function and volatility.

| Memory Type | Typical Technology | Volatility | Purpose |
| --- | --- | --- | --- |
| System/Firmware memory | ROM, Flash | Non-volatile | Stores operating system, instruction set, and diagnostics |
| Load memory | Flash, EEPROM, memory card | Non-volatile | Stores the downloaded user program, configuration, and (often) project data |
| Work memory | SRAM, DRAM | Volatile | Holds executable program code and data during RUN |
| Retentive memory | Battery-backed SRAM, FRAM, NVRAM | Non-volatile (via battery or technology) | Preserves selected data (counters, setpoints, recipes) across power loss |

**Memory organization** within the user data area commonly includes:

- **Input image table (process image input):** A snapshot of physical input states.
- **Output image table (process image output):** Values to be written to physical outputs.
- **Internal/marker/auxiliary bits:** General-purpose flags and intermediate results.
- **Timers and counters:** Storage for preset, accumulated, and status values.
- **Data registers/data blocks/tags:** Integer, floating-point, string, array, and structured data.
- **Special/system bits:** Status flags such as first-scan, always-on, clock pulses, and fault indicators.

#### Watchdog Timer

The watchdog timer is a hardware timer that must be periodically reset by the CPU during normal operation. If the program or firmware hangs, or the scan exceeds a configured limit, the watchdog expires and the CPU enters a fault state, typically forcing outputs to a safe condition. This prevents a runaway program from leaving outputs in an uncontrolled state.

#### Real-Time Clock (RTC)

An onboard clock/calendar supports time-stamping of events, scheduled operations, and time-of-day logic. Retention of the RTC across power loss usually depends on a capacitor or battery.

#### Communication Controllers

The CPU integrates or interfaces with communication hardware, such as:

- Ethernet ports (PROFINET, EtherNet/IP, Modbus TCP, OPC UA where supported)
- Serial ports (RS-232/RS-485, Modbus RTU)
- USB (programming or firmware/memory transfer)
- Fieldbus interfaces (PROFIBUS, DeviceNet, CANopen, via onboard ports or communication modules)

#### Backplane or Internal I/O Bus Interface

For modular systems, the CPU communicates with I/O modules over a backplane bus. In compact PLCs, the bus is internal to the housing. The bus interface determines maximum I/O count, data transfer speed, and deterministic update behavior.

### CPU Operating Modes

Most PLC CPUs implement a small set of operating modes. Names differ by manufacturer.

| Mode | Typical Names | Behavior |
| --- | --- | --- |
| Run | RUN, RUN mode | Executes the user program and updates I/O |
| Stop | STOP, PROGRAM, PROG | Program not executed; outputs go to a defined off/safe state; downloads and edits typically permitted |
| Fault | FAULT, ERROR, SF | Major fault detected; CPU halts execution until cleared |
| Startup | STARTUP, INIT | Initialization sequence before entering RUN (clearing non-retentive memory, running startup logic) |
| Remote/Test | REMOTE, TEST | Allows mode changes or online debugging from software; feature availability varies |

Many CPUs include a physical keyswitch or a software-based mode control to prevent accidental changes. [Inference] Some newer platforms replace physical keyswitches with password-protected software mode control and role-based access.

### The Scan Cycle

The most fundamental CPU behavior is the **scan cycle**, in which the CPU repeatedly performs a fixed sequence of operations.

```mermaid
flowchart TD
    A[Power-Up / Startup Initialization] --> B[Self-Diagnostics]
    B --> C[Read Physical Inputs into Input Image]
    C --> D[Execute User Program Logic]
    D --> E[Write Output Image to Physical Outputs]
    E --> F[Service Communications and Housekeeping]
    F --> G{Watchdog OK and Scan Complete?}
    G -- Yes --> C
    G -- No --> H[Fault Handling / Output Safe State]
```

#### Scan Cycle Stages

1. **Input scan:** The CPU reads the state of all (or configured) input points and copies them into the input image table. During program execution, the program reads from this frozen snapshot, not from the live terminals. This guarantees consistent logic evaluation within a single scan.
2. **Program scan (logic solve):** The CPU executes program instructions sequentially, typically from the first rung/line to the last, following the program organization (main routine and any called subroutines/function blocks).
3. **Output scan:** Results in the output image table are written to the physical output modules.
4. **Housekeeping / overhead:** The CPU handles communications, internal diagnostics, memory management, and system tasks.

#### Scan Time

The total time for one complete cycle is the **scan time** (or cycle time):

$$T_{scan} = T_{input} + T_{program} + T_{output} + T_{overhead}$$

Where:

- $T_{input}$ is the input update time
- $T_{program}$ is the user program execution time
- $T_{output}$ is the output update time
- $T_{overhead}$ is communications and system housekeeping time

The program execution component depends on program size and instruction mix:

$$T_{program} \approx \sum_{i=1}^{N} t_i$$

where $t_i$ is the execution time of the $i$-th instruction executed during that scan (instructions skipped by jumps or false-condition branches may take less time or be bypassed, depending on the platform).

**Response time** of a control loop from input change to output reaction can range from roughly one to two scan times, plus I/O module filter and update delays:

$$T_{response,max} \approx T_{input\_filter} + 2 \cdot T_{scan} + T_{output\_delay}$$

The worst case occurs when an input changes immediately after the input scan has completed, so it is not seen until the next scan.

**Example**

Assume a small program with:

- $T_{input} = 0.5$ ms
- $T_{program} = 4.0$ ms
- $T_{output} = 0.5$ ms
- $T_{overhead} = 1.0$ ms
- Input filter = 3 ms, output module delay = 1 ms

$$T_{scan} = 0.5 + 4.0 + 0.5 + 1.0 = 6.0 \text{ ms}$$



$$T_{response,max} \approx 3 + 2(6.0) + 1 = 16 \text{ ms}$$

**Output**

The controller reacts to a discrete input change within roughly 16 ms in the worst case, and faster on average. [Inference] Actual timing on a real device depends on the manufacturer's scan model, module update rates, and task configuration.

#### Scan Models: Fixed vs. Variable, Synchronous vs. Asynchronous

- **Variable (free-running) scan:** The CPU starts a new scan immediately after finishing the last. Scan time varies with program path.
- **Fixed (periodic/cyclic) scan:** The CPU executes the program at a set interval, idling any leftover time. This improves determinism for timers and PID loops.
- **Event/interrupt-driven tasks:** Higher-priority routines interrupt the cyclic scan when triggered (see Task Scheduling).
- **Asynchronous I/O update:** On many modular platforms (for example, ControlLogix), I/O is updated independently of the program scan via network packets at a configured Requested Packet Interval (RPI), so the program reads the most recently received data rather than a single scan-start snapshot. [Unverified] Precise behavior varies by platform and configuration; consult the vendor manual.

### Task Scheduling and Program Organization

Modern CPUs offer multitasking to prioritize time-critical logic.

| Task Type | Trigger | Typical Use |
| --- | --- | --- |
| Continuous/cyclic (main) | Free-running or fixed period | General control logic |
| Periodic | Fixed time interval | PID loops, motion, data sampling |
| Event/interrupt | Input edge, hardware interrupt, fault, or event | Fast reaction, high-speed counters, alarms |
| Startup | CPU transitions to RUN | Initialization of variables |
| Fault/error | Program or system error | Recovery or controlled shutdown |

**Priority:** Higher-priority tasks pre-empt lower-priority tasks. If a periodic task cannot finish within its period, an overlap or **task watchdog** fault can occur.

IEC 61131-3 organizes code into **Program Organization Units (POUs)**: Programs, Function Blocks, and Functions. Vendor implementations map these onto their own structures (for example, Organization Blocks in Siemens, Tasks/Programs/Routines in Rockwell).

### Program Execution in Ladder Logic

Ladder logic is evaluated rung by rung, typically left to right and top to bottom.

**Example**

A motor start/stop seal-in circuit in Structured Text form:



```
(* Motor start/stop with seal-in *)
Motor_Run := (Start_PB OR Motor_Run) AND NOT Stop_PB AND NOT Overload_Trip;
```

The equivalent ladder logic is: a normally open `Start_PB` contact in parallel with a normally open `Motor_Run` contact, in series with normally closed `Stop_PB` and `Overload_Trip` contacts, driving the `Motor_Run` coil.

**Output**

| Scan | Start_PB | Stop_PB | Overload_Trip | Motor_Run (before) | Motor_Run (after) |
| --- | --- | --- | --- | --- | --- |
| 1 | 0 | 0 | 0 | 0 | 0 |
| 2 | 1 | 0 | 0 | 0 | 1 |
| 3 | 0 | 0 | 0 | 1 | 1 (sealed in) |
| 4 | 0 | 1 | 0 | 1 | 0 |

Because the CPU evaluates rungs in a defined order, the position of a rung matters. A coil written later in the program is read by earlier rungs as its previous-scan value, a behavior that programmers must account for.

### Data Representation and Instruction Types

PLC CPUs support a range of data types, defined by IEC 61131-3 and extended by vendors.

| Data Type | Size | Example Use |
| --- | --- | --- |
| BOOL | 1 bit | Discrete I/O, flags |
| BYTE | 8 bits | Packed bits |
| INT / SINT / DINT / LINT | 16 / 8 / 32 / 64 bits (signed) | Counts, analog scaled values |
| UINT / UDINT | 16 / 32 bits (unsigned) | Raw analog values, addresses |
| WORD / DWORD | 16 / 32 bits | Bit-mask operations |
| REAL / LREAL | 32 / 64 bits (floating-point) | Engineering-unit calculations, PID |
| TIME / DATE / TOD / DT | Vendor-defined | Time-based logic |
| STRING | Variable | Messages, barcodes |

Analog scaling with integer math is a common CPU-level task. For a 0-27648 raw count (a common 0-100% range on some Siemens analog modules) to engineering units:

$$EU = EU_{min} + \frac{(Raw - Raw_{min})}{(Raw_{max} - Raw_{min})} \cdot (EU_{max} - EU_{min})$$

**Instruction categories:**

- Bit/relay logic (contacts, coils, set/reset, edge detection)
- Timers and counters
- Compare and math (add, subtract, multiply, divide, square root)
- Move, copy, and data conversion
- Shift, rotate, and bitwise logic
- Program control (jump, call subroutine, return, master control relay)
- PID and process control
- Communication and messaging
- Motion, high-speed counter, and interrupt instructions

### Memory Addressing Schemes

Manufacturers use different addressing conventions. Familiarity with the concept, not a single syntax, is what carries over.

| Style | Example | Description |
| --- | --- | --- |
| Absolute (I/O-address based) | `%I0.0`, `%Q0.1`, `%MW10` (IEC style) | Location-based address |
| Tag-based (symbolic) | `Motor_Start`, `Tank1.Level` | Named variables with data types; used by modern Rockwell and Siemens platforms |
| File/Element-based (legacy) | `I:1/0`, `N7:0`, `B3:1/2` | Older Allen-Bradley PLC-5/SLC-500 style |
| Register-based | `X0`, `Y0`, `M0`, `D0` | Mitsubishi-style device names |

IEC 61131-3 direct addressing uses the prefixes `%I` (input), `%Q` (output), and `%M` (memory), followed by a size prefix (`X` bit, `B` byte, `W` word, `D` double word, `L` long word).

### Diagnostics and Fault Handling

The CPU continuously monitors itself and its environment.

**Self-diagnostic checks (typical):**

- Memory checksum/parity verification
- Power supply voltage monitoring
- Battery status
- Watchdog timeout
- I/O module presence and configuration match
- Communication link status
- Program logic errors (for example, division by zero, array index out of range, invalid pointers)

**Fault classification (names vary by vendor):**

| Fault Class | Severity | Typical CPU Response |
| --- | --- | --- |
| Minor / non-fatal | Low | Sets a diagnostic flag; program continues |
| Major / recoverable | Medium | Triggers a fault-handler routine; may allow the program to continue after correction |
| Major / non-recoverable | High | CPU stops (FAULT mode); outputs go to a defined state |
| Hardware / system fault | Critical | CPU halts; may require power cycle or module replacement |

Diagnostic LEDs on the CPU (for example, RUN, STOP, ERROR/SF, BATTERY, FORCE, comm-link) provide immediate status. Diagnostic buffers and fault logs accessible through the programming software record the sequence of events with timestamps.

**Key Points**

- Outputs on CPU fault are commonly configurable (hold last state, turn off, or user-defined). This must be set deliberately for safety.
- Forcing I/O overrides normal logic and is flagged by an indicator; it should be used with strict procedures.
- Standard CPUs are not automatically safety-rated. Safety functions require certified safety CPUs (for example, IEC 61508 SIL-rated) or separate safety relays.

### Retentive vs. Non-Retentive Data

On power loss or a STOP-to-RUN transition, the CPU treats data differently:

- **Retentive data:** Preserved (via battery-backed RAM, FRAM, or flash write). Used for counters, production totals, setpoints, and recipes.
- **Non-retentive data:** Cleared or reset to initial values at startup.

Programmers explicitly configure retentive ranges or tag attributes. Excessive writes to flash-based retentive storage can wear the medium, so cyclic writes of frequently changing values should be avoided. [Inference] Endurance limits differ by device and are documented in the hardware datasheets.

### Communication Functions of the CPU

Beyond scanning, the CPU acts as a network node.

| Function | Description | Typical Protocols |
| --- | --- | --- |
| Programming/diagnostic access | Download, upload, online monitor | Vendor protocols over Ethernet/USB/serial |
| Controller-to-I/O | Cyclic exchange with distributed I/O | PROFINET IO, EtherNet/IP, PROFIBUS DP, EtherCAT |
| Controller-to-controller | Peer data exchange | Vendor messaging, OPC UA, MQTT (platform-dependent) |
| Controller-to-HMI/SCADA | Tag/data access | OPC UA, Modbus TCP, vendor drivers |
| Web/IT services | Diagnostics pages, data logging | HTTP/HTTPS, FTP, SNMP (platform-dependent) |

Communication load consumes CPU time, contributing to $T_{overhead}$. Many CPUs provide a configurable **communication time slice** (percentage of scan time reserved for comms) to balance control determinism against network responsiveness.

### Performance and Selection Criteria

When choosing or comparing CPUs, engineers consider:

| Criterion | Considerations |
| --- | --- |
| Processing speed | Bit and word instruction times; typical scan for the program size |
| Memory capacity | Program memory, data memory, retentive memory, and expansion via memory cards |
| I/O capacity | Maximum local and distributed I/O points; number of racks or network nodes |
| Communication ports | Number and type of Ethernet, serial, and fieldbus interfaces |
| Special functions | High-speed counters, pulse outputs, motion control, PID, embedded web server |
| Programming languages | IEC 61131-3 languages supported |
| Redundancy and safety | Hot-standby redundancy, safety-rated variants |
| Environmental rating | Operating temperature, vibration, humidity, EMC immunity |
| Firmware and lifecycle | Update availability, long-term support, cybersecurity features |
| Cost and ecosystem | Software licensing, spare parts, engineer familiarity |

### Cybersecurity Considerations at the CPU Level

Modern CPUs increasingly include protections against unauthorized access:

- Password or role-based access to program upload/download and mode change
- Program and know-how protection (block encryption or copy protection)
- Signed firmware and secure boot [Inference] on newer platforms
- Ability to disable unused services and ports
- Network segmentation support and certificate-based communication (for example, OPC UA security)

**Key Points**

- Default credentials and unused open services are common weaknesses.
- Keep firmware current subject to validation, since update processes and behaviors are vendor-specific.

### Comparison of Common CPU Architectures

| Aspect | Compact/Brick PLC | Modular PLC | Soft PLC / PC-based | PAC (Programmable Automation Controller) |
| --- | --- | --- | --- | --- |
| Form factor | Integrated CPU + I/O | Separate CPU, rack, I/O modules | Software runtime on an industrial PC | Modular, multi-discipline controller |
| Scalability | Limited, with expansion modules | High | Depends on hardware and I/O interfaces | High |
| Determinism | High | High | Depends on real-time OS/extension | High |
| Typical use | Small machines | Large machines and process plants | Flexible, computationally heavy tasks | Mixed logic, motion, and process control |

### Practical Example: Estimating Scan Time from a Program

**Example**

A program contains 500 bit instructions, 100 word math/compare instructions, and 20 floating-point instructions. Suppose vendor data indicates:

- Bit instruction: 0.05 µs
- Word instruction: 0.2 µs
- Floating-point instruction: 1.0 µs

$$T_{program} = 500(0.05) + 100(0.2) + 20(1.0) = 25 + 20 + 20 = 65 \ \mu s$$

Adding an I/O update and overhead of 1.5 ms:

$$T_{scan} \approx 0.065 + 1.5 = 1.565 \text{ ms}$$

**Output**

Estimated scan time is about 1.6 ms. [Inference] Real scan times typically exceed simple instruction sums because of communication servicing, task switching, memory access patterns, and system overhead, so measured values from the controller's diagnostics should be used for design decisions.

### Troubleshooting CPU-Related Issues

| Symptom | Possible Cause | Corrective Action |
| --- | --- | --- |
| CPU in FAULT with watchdog error | Scan time exceeded limit; infinite loop | Optimize program, remove blocking loops, adjust watchdog if justified |
| CPU will not enter RUN | Hardware config mismatch, missing module, keyswitch position, major fault | Check I/O configuration, clear fault, verify mode switch |
| Lost retentive data | Depleted battery, memory fault | Replace battery promptly (per vendor guidance), restore data from backup |
| Intermittent stops | Power supply instability, electrical noise, overheating | Verify supply quality, grounding, shielding, and cabinet temperature |
| Slow response or HMI lag | High communication load, long scan time | Adjust communication time slice, reduce polling, optimize program |
| Program cannot be downloaded | Access protection, firmware/software version mismatch | Verify credentials, match software and firmware compatibility |

**Conclusion**

The PLC CPU is the deterministic core of an automation system. Its behavior is defined by the interaction of a processing engine, structured memory, a cyclic scan model, task scheduling, diagnostics, and communication services. Understanding the scan cycle, memory organization, operating modes, and fault handling allows engineers to design programs that are predictable, efficient, and safe. Specific timing, memory, and fault behaviors vary by manufacturer and firmware, so vendor documentation should be consulted for exact values.

**Related Topics**

- Scan cycle timing and optimization techniques
- Memory types, organization, and addressing in PLCs
- Power supply modules and backplane design
- Input/output module types and interfacing
- IEC 61131-3 programming languages
- PLC communication protocols and industrial networks
- Redundant and fault-tolerant CPU architectures
- Safety PLCs and functional safety standards (IEC 61508, ISO 13849)
- PLC cybersecurity and access control
- Diagnostics, troubleshooting, and preventive maintenance
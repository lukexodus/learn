## Central Processing Unit (CPU) Fundamentals

### Overview

The Central Processing Unit (CPU) is the core hardware module of a PLC responsible for executing the control program, managing memory, coordinating I/O data exchange, and communicating with other devices. Unlike a general-purpose computer CPU, a PLC CPU is designed around a deterministic, cyclical execution model optimized for reliability and predictable timing rather than raw computational throughput.

### Key Points

- The PLC CPU executes a repeating scan cycle: input scan, program execution (logic solve), output scan, and housekeeping/communication tasks.
- Scan time is a critical performance metric, directly affecting how quickly a PLC can respond to changing field conditions.
- CPUs vary widely in processing power, memory capacity, and I/O handling capability, from small embedded microcontrollers in fixed I/O PLCs to multi-core processors in high-end modular racks.
- Watchdog timers and diagnostic routines are built into CPU firmware to detect and respond to abnormal execution behavior.

### The PLC Scan Cycle

The scan cycle is the fundamental operational loop of the CPU.

```mermaid
flowchart LR
    A[Input Scan] --> B[Program Execution / Logic Solve]
    B --> C[Output Scan]
    C --> D[Housekeeping and Communication]
    D --> A
```

1. **Input Scan** — the CPU reads the current state of all physical input signals (digital and analog) and copies these values into an internal input image table (also called the input status file or process image input)
2. **Program Execution** — the CPU solves the user-written logic (Ladder Diagram, Structured Text, etc.) using the values in the input image table, writing results to an internal output image table; physical outputs are not yet updated during this phase
3. **Output Scan** — the CPU copies the output image table values to the physical output modules, energizing or de-energizing actual field devices
4. **Housekeeping and Communication** — the CPU performs internal diagnostics, services communication requests (e.g., responding to HMI polls, programming software connections), updates the watchdog timer, and prepares for the next cycle

[Inference] Some modern CPUs support alternative execution models such as immediate I/O updates or multitasking with configurable priority, which can modify this strict sequential behavior; the classic image-table scan model remains the conceptual baseline taught for understanding PLC timing.

### Scan Time

**Scan time** is the total duration required to complete one full scan cycle, typically measured in milliseconds.

$$T_{scan} = T_{input} + T_{logic} + T_{output} + T_{housekeeping}$$

Factors affecting scan time include:

- **Program size and complexity** — more rungs, instructions, or Structured Text statements increase $T_{logic}$
- **Number of I/O points** — more physical I/O increases $T_{input}$ and $T_{output}$
- **Communication overhead** — active network connections, especially with many connected devices, add to $T_{housekeeping}$
- **CPU clock speed and architecture** — faster processors and optimized instruction execution reduce all time components

[Inference] Typical scan times for small to mid-range PLCs commonly fall in the range of a few hundred microseconds to tens of milliseconds; however, actual scan times depend heavily on program size, specific hardware model, and configuration, so this range should be treated as a general orientation rather than a guaranteed figure for any given system.

### Memory Organization

A PLC CPU manages several distinct memory regions:

- **Program memory** — stores the compiled user logic program (Ladder Diagram, Structured Text, etc.)
- **Data memory** — stores variable values, including the input/output image tables, internal bits/coils, timers, counters, and user-defined tags
- **System memory** — stores firmware, operating system routines, and CPU configuration parameters
- **Retentive memory** — a subset of data memory that preserves values through power cycles, typically implemented via battery-backed RAM, non-volatile RAM (NVRAM), or flash memory, depending on platform

| Memory Type | Volatility | Typical Contents |
| --- | --- | --- |
| Program Memory | Non-volatile (flash/EEPROM) | Compiled logic, configuration |
| Data Memory (non-retentive) | Volatile (RAM) | Working variables, image tables |
| Retentive Memory | Non-volatile or battery-backed | Counters, latched bits, recipe data |
| System/Firmware Memory | Non-volatile (flash) | Operating system, boot loader |

### Watchdog Timer

The **watchdog timer** is a critical CPU safety feature that monitors scan cycle execution time. If a scan cycle exceeds a configured maximum duration (indicating a program fault, infinite loop, or hardware malfunction), the watchdog timer triggers a fault condition, typically forcing outputs to a safe state (commonly de-energized) and halting or restarting the CPU, depending on configuration and manufacturer.

### CPU Operating Modes

Most PLC CPUs support distinct operating modes, commonly including:

- **RUN mode** — the CPU actively executes the scan cycle and updates physical outputs
- **PROGRAM/STOP mode** — the CPU halts logic execution, allowing safe program editing or downloading; outputs are typically forced to a de-energized safe state
- **REMOTE RUN / REMOTE PROGRAM** — modes allowing mode changes to be initiated remotely via programming software over a network connection, subject to physical key-switch or security permissions on many platforms

[Unverified] The exact naming and behavior of operating modes vary by manufacturer; some platforms include additional modes such as TEST or PAUSE with distinct behaviors that should be confirmed against the specific CPU's documentation.

### Processor Architecture Types

- **Fixed/Embedded CPU** — integrated into a compact, non-modular PLC (e.g., small Micro800 or FX-series units), typically a single-core microcontroller with limited but sufficient processing power for small applications
- **Modular Rack-Based CPU** — a dedicated CPU module inserted into a backplane alongside separate I/O modules, offering greater processing power, memory, and expandability (e.g., ControlLogix, S7-1500)
- **Redundant CPU Configurations** — dual or triplicated CPU modules operating in synchronized lockstep or hot-standby arrangements, used in high-availability applications where a single CPU failure must not interrupt process control

### Redundant CPU Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Redundant CPU Architecture (svg_diagram)</text>
<rect x="80" y="70" width="200" height="100" fill="none" stroke="#2b6cb0" stroke-width="2" rx="6" />
<text x="180" y="115" text-anchor="middle" font-size="13">Primary CPU</text>
<text x="180" y="135" text-anchor="middle" font-size="11">(Active)</text>
<rect x="420" y="70" width="200" height="100" fill="none" stroke="#718096" stroke-width="2" rx="6" />
<text x="520" y="115" text-anchor="middle" font-size="13">Secondary CPU</text>
<text x="520" y="135" text-anchor="middle" font-size="11">(Standby)</text>
<line x1="280" y1="120" x2="420" y2="120" stroke="#2f855a" stroke-width="2" />
<text x="350" y="105" text-anchor="middle" font-size="11">Sync Link</text>
<rect x="250" y="220" width="200" height="50" fill="none" stroke="#b83280" stroke-width="2" rx="6" />
<text x="350" y="250" text-anchor="middle" font-size="12">Common I/O Backplane</text>
<line x1="180" y1="170" x2="300" y2="220" stroke="#333" stroke-width="1" />
<line x1="520" y1="170" x2="400" y2="220" stroke="#333" stroke-width="1" stroke-dasharray="3" />
</svg>

### Example: Calculating Approximate Program Execution Contribution

If a Ladder Logic program contains 500 basic instructions, and the CPU's documented average instruction execution time is 0.1 microseconds per basic instruction, the approximate logic-solve time contribution can be estimated as:

$$T_{logic} \approx 500 \times 0.1\,\mu s = 50\,\mu s$$

[Inference] This calculation is a simplified estimate; actual execution time varies based on instruction type (basic boolean instructions execute faster than complex math or communication instructions), memory access patterns, and CPU-specific optimizations, so real-world scan times should be measured empirically using the programming software's diagnostic tools rather than calculated purely theoretically.

### Practical Diagnostic Considerations

- Most programming software (Studio 5000, TIA Portal, GX Works3) provides real-time scan time monitoring, showing minimum, maximum, and current scan time values
- Consistently increasing scan times over operating life can indicate memory fragmentation, communication overload, or a developing hardware fault
- Excessively long scan times relative to process requirements can cause missed fast transient input signals, particularly for high-speed counting or motion applications, which is why many CPUs offer dedicated high-speed counter (HSC) hardware or interrupt-driven subroutines independent of the main scan cycle

### Conclusion

The CPU is the computational heart of a PLC, executing a deterministic scan cycle that reads inputs, solves logic, and updates outputs on a repeating basis. Its architecture — from memory organization to watchdog protection to operating modes — is purpose-built for reliability and predictable timing in industrial environments, distinguishing it fundamentally from general-purpose computing architectures despite superficial similarities in underlying microprocessor technology.

**Related Topics**

- Input/Output (I/O) Modules and Signal Types
- High-Speed Counters and Interrupt-Driven Subroutines
- PLC Memory Addressing Schemes by Manufacturer
- Redundancy and High-Availability PLC Architectures
- Program Scan Modes: Cyclic vs. Event-Driven Execution
- Watchdog Timers and Fault Diagnostics
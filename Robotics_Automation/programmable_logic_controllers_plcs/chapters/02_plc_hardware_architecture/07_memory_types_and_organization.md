## Memory Types and Organization

### Overview

PLC memory architecture organizes how the system stores its operating firmware, user-written program logic, and runtime data. Understanding memory types — their volatility, retentiveness, and function — is essential for troubleshooting data loss issues, planning battery maintenance, and designing programs that correctly preserve critical values through power cycles.

### Key Points

- PLC memory is divided into distinct functional regions: system/firmware memory, program memory, and data memory.
- Data memory is further split between **retentive** (preserved through power loss) and **non-retentive** (reset on power loss) storage.
- Retentive memory is implemented through various physical technologies depending on platform: battery-backed RAM, non-volatile RAM (NVRAM), or flash-based storage with capacitor-backed write-on-power-loss mechanisms.
- Memory addressing conventions differ significantly by manufacturer, ranging from symbolic tag-based systems to fixed-format addresses.

### Functional Memory Regions

**System/Firmware Memory**

Stores the CPU's operating system, boot loader, and internal diagnostic routines. This memory is factory-programmed and updated only through manufacturer-provided firmware update procedures, not accessible or modifiable through normal application programming.

**Program Memory**

Stores the compiled user application — the Ladder Diagram, Structured Text, Function Block Diagram, or other IEC 61131-3 language logic written by the programmer. Program memory is non-volatile, implemented via flash or EEPROM technology, ensuring the control program survives power loss without requiring battery backup.

**Data Memory**

Stores runtime variable values, including:

- Input and output image tables (current I/O states)
- Internal memory bits/coils (intermediate logic flags)
- Timer and counter accumulated values and status bits
- User-defined tags/variables (integers, floating point, strings, structures)

```mermaid
flowchart TD
    A[PLC Memory Architecture] --> B[System/Firmware Memory]
    A --> C[Program Memory]
    A --> D[Data Memory]
    D --> D1[Non-Retentive Data]
    D --> D2[Retentive Data]
    D1 --> D1a[Input/Output Image Tables]
    D1 --> D1b[Non-Retentive Internal Bits]
    D2 --> D2a[Retentive Counters/Timers]
    D2 --> D2b[Latched Internal Bits]
    D2 --> D2c[Recipe/Configuration Data]
```

### Retentive vs. Non-Retentive Memory

**Non-retentive memory** loses its value on power cycle or program download, resetting to a default state (typically zero or false) when the CPU restarts.

**Retentive memory** preserves its value through power loss, CPU restart, and in some cases, program downloads (though a full program download often does reset retentive values unless the platform offers a specific "preserve values" download option).

**Common uses for retentive memory:**

- Production counters that must not reset to zero after a power outage
- Recipe or setpoint data that operators configure and expect to persist
- Fault history logs
- Sequence step tracking in processes that must resume from the correct state after power restoration, rather than restarting from the beginning

[Inference] Whether a given memory location is retentive by default or requires explicit configuration varies significantly by manufacturer and programming environment; some platforms make all data non-retentive by default unless explicitly marked retentive, while others reserve specific address ranges as inherently retentive. This distinction should always be verified in the specific programming software rather than assumed.

### Physical Retentive Memory Technologies

- **Battery-Backed RAM** — a lithium battery maintains power to volatile RAM chips during CPU power-off periods, preserving data until the battery depletes; requires periodic battery replacement and monitoring, often with a low-battery warning indicator or diagnostic bit
- **Non-Volatile RAM (NVRAM) / FRAM** — memory technology that retains data without any battery, using materials that maintain state without continuous power (e.g., ferroelectric RAM), eliminating battery maintenance requirements
- **Flash-Based Retentive Storage with Power-Loss Capture** — some modern CPUs use a capacitor or supercapacitor to hold enough charge during a power-loss event to complete a final write of retentive data to flash memory before fully shutting down

[Unverified] The specific retentive memory technology used varies by CPU model and manufacturer generation; newer CPU designs increasingly favor battery-free technologies (NVRAM/FRAM or capacitor-assisted flash) over traditional battery-backed RAM, but battery-backed designs remain common in many currently deployed systems, so maintenance personnel should verify the specific technology and any associated battery replacement schedule for their installed hardware.

### Memory Addressing Conventions by Manufacturer

Memory addressing schemes vary substantially across manufacturers:

**Allen-Bradley (Studio 5000 / Logix platform):**

- Uses **symbolic tag-based addressing** — variables are named (e.g., `Motor_Run`, `Tank1_Level`) rather than referenced by fixed numeric addresses
- Tags are organized into user-defined data types (UDTs), arrays, and program/controller scope

**Siemens (TIA Portal):**

- Uses a combination of symbolic tags and traditional absolute addressing (e.g., `I0.0` for input byte 0, bit 0; `Q0.1` for output byte 0, bit 1; `M10.0` for memory/marker bit)
- Data blocks (DBs) store structured user data, referenced symbolically or by absolute offset

**Legacy Allen-Bradley (SLC 500/PLC-5, RSLogix 500):**

- Uses fixed-format addressing (e.g., `N7:0` for integer file 7, element 0; `B3:0/1` for binary file 3, word 0, bit 1)

**Mitsubishi (GX Works):**

- Uses device-type prefixes with numeric addresses (e.g., `X0` for input, `Y0` for output, `M0` for internal relay/marker, `D0` for data register)

### Addressing Comparison Table

| Manufacturer/Platform | Addressing Style | Example |
| --- | --- | --- |
| Allen-Bradley (Logix/Studio 5000) | Symbolic tag-based | `Conveyor1_Run` |
| Siemens (TIA Portal) | Symbolic + absolute | `Q0.1`, `"Motor_Run"` |
| Legacy Allen-Bradley (SLC 500) | Fixed file/element format | `N7:0`, `B3:0/1` |
| Mitsubishi (GX Works) | Device-type prefix | `X0`, `Y0`, `M0`, `D0` |

[Unverified] Addressing conventions and available data types evolve across software versions within each manufacturer's product line; the examples above reflect commonly documented conventions but should be verified against the specific software version in use, as newer releases sometimes introduce additional symbolic capabilities layered atop legacy addressing schemes.

### Memory Sizing Considerations

When specifying a CPU, available memory is typically divided into separate budgets for:

- **Program memory (logic storage)** — measured in kilobytes or megabytes, limiting the total size of the compiled application logic
- **Data memory (tag/variable storage)** — measured separately, limiting the total number and size of variables, arrays, and structures
- Some platforms specify a combined total memory figure rather than separate program/data budgets; [Inference] this distinction is manufacturer and CPU-model specific and should be confirmed against the specific hardware datasheet during system sizing

**Example sizing scenario:** A CPU rated for 2 MB of user memory running a program with 500 KB of compiled logic and 200 arrays of 100 floating-point elements each would consume:

$$\text{Array Memory} = 200 \times 100 \times 4\,\text{bytes} = 80{,}000\,\text{bytes} \approx 78\,\text{KB}$$

Leaving substantial headroom within the 2 MB budget in this example. [Inference] Actual memory consumption per data type (integer, floating point, string, structure) varies by platform-specific data type sizing conventions, so this calculation illustrates the general method rather than a universally applicable formula.

### Battery Monitoring and Maintenance Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 240">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Retentive Memory Battery Backup (svg_diagram)</text>
<rect x="80" y="60" width="180" height="90" fill="none" stroke="#2b6cb0" stroke-width="2" rx="4" />
<text x="170" y="90" text-anchor="middle" font-size="12">CPU Module</text>
<text x="170" y="110" text-anchor="middle" font-size="11">RAM (Retentive Data)</text>
<rect x="120" y="160" width="100" height="30" fill="none" stroke="#b83280" stroke-width="2" />
<text x="170" y="180" text-anchor="middle" font-size="10">Lithium Battery</text>
<line x1="170" y1="150" x2="170" y2="160" stroke="#333" stroke-width="2" />
<rect x="420" y="60" width="200" height="90" fill="none" stroke="#2f855a" stroke-width="2" rx="4" />
<text x="520" y="90" text-anchor="middle" font-size="12">Low Battery Indicator</text>
<text x="520" y="110" text-anchor="middle" font-size="11">Diagnostic Bit / LED</text>
<line x1="260" y1="105" x2="420" y2="105" stroke="#666" stroke-width="1.5" stroke-dasharray="4" />
</svg>

### Practical Maintenance Guidance

- Monitor **low-battery diagnostic indicators** where battery-backed retentive memory is used, and follow manufacturer-specified replacement intervals proactively rather than waiting for failure
- Before performing a firmware update or major program download, verify whether the operation will clear retentive data, and back up critical retentive values if the platform does not guarantee their preservation across that operation
- When migrating a program between CPU models or firmware versions, verify that retentive memory address ranges and behavior remain consistent, since [Unverified] some platform migrations have historically required careful attention to retentive memory mapping to avoid unintended data loss or reset behavior — specifics should be confirmed against the manufacturer's migration documentation for the exact CPU models involved

### Conclusion

PLC memory is organized into distinct functional regions — system firmware, program storage, and data memory — with data memory further divided between retentive and non-retentive storage. The physical technology implementing retentive memory (battery-backed RAM, NVRAM/FRAM, or capacitor-assisted flash) affects maintenance requirements, while addressing conventions vary substantially across manufacturers, from Allen-Bradley's symbolic tag-based system to Siemens' hybrid symbolic/absolute addressing. Understanding these distinctions is essential for both initial system design and long-term maintenance planning.

**Related Topics**

- Central Processing Unit (CPU) Fundamentals
- Data Types and Tag Structures in IEC 61131-3 Programming
- Firmware Updates and Program Download Procedures
- Battery Maintenance and Diagnostic Monitoring
- Recipe Management and Retentive Data Design Patterns
- CPU Migration and Program Porting Between Platforms
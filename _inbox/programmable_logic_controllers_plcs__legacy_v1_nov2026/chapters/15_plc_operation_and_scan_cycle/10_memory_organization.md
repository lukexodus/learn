## Memory Organization


### Overview

A Programmable Logic Controller (PLC) stores its operating firmware, user program, configuration, and live process data in several distinct memory regions. **Memory organization** is how the CPU divides, names, addresses, protects, and preserves those regions.

It determines:

- Where physical input and output states are mirrored (the I/O image tables).
- Where internal bits, timers, counters, and numeric values live.
- Which data survives a power loss and which is reset.
- How a programmer refers to a location (absolute address, symbolic tag, or IEC 61131-3 direct representation).
- How much program and data a controller can hold.

Quick refresher: the **scan cycle** is the repeating sequence of reading inputs into an input image, executing the user program, writing results to an output image, and servicing communications and diagnostics. The scan cycle reads and writes the memory areas described here.

**Key Points**

- PLC memory is split into **system memory** (owned by the firmware) and **application memory** (owned by the user), with data memory as a sub-area of application memory.
- The **I/O image tables** are RAM copies of physical I/O. They let the program see a consistent snapshot during one scan.
- Addressing styles differ by vendor: file/word-based, tag-based, or IEC direct representation. The underlying concepts are the same.
- Retentive versus non-retentive designation controls what happens to data on power cycle or mode change.
- Exact capacities, memory footprints, and power-up behavior vary by manufacturer, family, and firmware version. Always verify against the specific controller's documentation.

### Physical Memory Technologies

| Technology | Volatility | Typical Role in a PLC |
| --- | --- | --- |
| ROM / Mask ROM | Non-volatile, read-only | Legacy firmware storage |
| EPROM / EEPROM | Non-volatile, rewritable (limited cycles) | Firmware, legacy program backup |
| Flash | Non-volatile, block-rewritable (limited cycles) | Firmware, user program storage, load memory |
| SRAM / DRAM | Volatile | Work memory: execution of the program, I/O images, data |
| Battery-backed RAM | Retained while the battery is healthy | Legacy retentive data and program storage |
| FRAM / NVRAM | Non-volatile, high endurance | Retentive data on modern CPUs |
| SD / CompactFlash cards | Non-volatile, removable | Program backup, data logging, firmware updates, recipes |

**Key Points**

- Fast volatile RAM is used for execution because scan time depends on memory access speed.
- Non-volatile storage holds the program and the values the user marks as retentive.
- Flash has a finite write-endurance, so frequent cyclic writes to flash-backed storage are bad practice. [Inference: the exact endurance varies by device; consult the vendor's specification.]

### Logical Memory Partitioning

Most PLCs present memory logically as follows:

1. **System memory (executive memory)**
   - Firmware / operating system (the executive).
   - System status, diagnostic buffers, scan-time statistics, and special/system flags.
   - Communication buffers and hardware configuration data.
   - Not directly modifiable by the user program, except through defined interfaces such as special registers.
2. **Application (user) memory**
   - **Program memory (logic memory):** the compiled or interpreted user program (ladder, function block diagram, structured text, instruction list, sequential function chart).
   - **Data memory:** the values the program reads and writes while running.
3. **Load memory versus work memory** (used on some platforms such as Siemens S7)
   - *Load memory* is non-volatile and stores the downloaded project.
   - *Work memory* is RAM that holds the executable code and data blocks while the CPU runs.
   - The total memory need is $M_{total} = M_{system} + M_{program} + M_{data}$.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 540" width="100%" role="img" aria-label="PLC memory map">
<title>PLC Memory Map (svg_diagram)</title>
<rect x="0" y="0" width="760" height="540" fill="#ffffff" />
<text x="380" y="30" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#111111">PLC Memory Map (svg_diagram)</text>
<rect x="20" y="45" width="720" height="480" rx="10" fill="#f7f7f7" stroke="#333333" stroke-width="2" />
<rect x="40" y="70" width="310" height="320" rx="8" fill="#e8eaf0" stroke="#4a5568" stroke-width="1.5" />
<text x="195" y="94" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">System Memory (Executive)</text>
<rect x="55" y="108" width="280" height="55" rx="5" fill="#ffffff" stroke="#4a5568" />
<text x="195" y="141" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Firmware / Operating System</text>
<rect x="55" y="173" width="280" height="55" rx="5" fill="#ffffff" stroke="#4a5568" />
<text x="195" y="206" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">System Status and Diagnostic Data</text>
<rect x="55" y="238" width="280" height="55" rx="5" fill="#ffffff" stroke="#4a5568" />
<text x="195" y="271" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Communication and Scan Buffers</text>
<rect x="55" y="303" width="280" height="55" rx="5" fill="#ffffff" stroke="#4a5568" />
<text x="195" y="336" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Hardware Configuration Data</text>
<rect x="40" y="405" width="310" height="105" rx="8" fill="#fdf1d8" stroke="#b7791f" stroke-width="1.5" />
<text x="195" y="430" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Non-Volatile Storage</text>
<text x="195" y="456" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Flash / EEPROM / SD Card</text>
<text x="195" y="476" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Battery-Backed RAM / FRAM</text>
<text x="195" y="496" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">(program backup + retentive data)</text>
<rect x="380" y="70" width="340" height="440" rx="8" fill="#e6f4ea" stroke="#2f855a" stroke-width="1.5" />
<text x="550" y="94" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Application (User) Memory</text>
<rect x="395" y="108" width="310" height="80" rx="5" fill="#ffffff" stroke="#2f855a" />
<text x="550" y="134" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Program Memory</text>
<text x="550" y="156" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Tasks / Programs / Routines</text>
<text x="550" y="174" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Function Blocks / Functions</text>
<text x="550" y="212" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Data Memory</text>
<rect x="395" y="222" width="310" height="40" rx="5" fill="#ffffff" stroke="#2f855a" />
<text x="550" y="247" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Input Image Table (%I / I:)</text>
<rect x="395" y="272" width="310" height="40" rx="5" fill="#ffffff" stroke="#2f855a" />
<text x="550" y="297" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Output Image Table (%Q / O:)</text>
<rect x="395" y="322" width="310" height="40" rx="5" fill="#ffffff" stroke="#2f855a" />
<text x="550" y="347" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Internal Bits / Markers (%M / B3:)</text>
<rect x="395" y="372" width="310" height="40" rx="5" fill="#ffffff" stroke="#2f855a" />
<text x="550" y="397" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Timers and Counters</text>
<rect x="395" y="422" width="310" height="40" rx="5" fill="#ffffff" stroke="#2f855a" />
<text x="550" y="447" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Numeric Registers / Tags / Data Blocks</text>
<rect x="395" y="472" width="310" height="30" rx="5" fill="#fff7e0" stroke="#b7791f" stroke-dasharray="5,3" />
<text x="550" y="492" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Retentive Areas (preserved on power loss)</text>
</svg>

### Memory Classification

```mermaid
flowchart TD
    A["PLC Memory"] --> B["System Memory"]
    A --> C["Application Memory"]
    B --> B1["Firmware / Executive"]
    B --> B2["System Status and Diagnostics"]
    B --> B3["Communication Buffers"]
    C --> D["Program Memory"]
    C --> E["Data Memory"]
    E --> E1["I/O Image Tables"]
    E --> E2["Internal Bits / Markers"]
    E --> E3["Timers and Counters"]
    E --> E4["Numeric Registers / Tags"]
    E --> E5["Structures / UDTs / Arrays"]
    E --> E6["Retentive and Non-Retentive Areas"]
```

### System Memory

System memory is reserved for the controller's executive software and for state that the executive maintains.

- **Executive / firmware:** schedules tasks, performs the input and output scans, interprets or runs the user program, services communications, and handles faults.
- **System status data:** mode (RUN, PROGRAM/STOP, REMOTE), first-scan flags, last scan time, minimum and maximum scan time, battery status, fault codes, clock/calendar values.
- **Diagnostic buffers:** event logs and fault logs (for example, a diagnostic buffer holding the last N events).
- **Hardware configuration data:** module slots, rack layout, I/O addresses, communication parameters.

Many platforms expose selected system data to the program as read-only or read/write special memory. Examples are the **S** status file on SLC/PLC-5, **System/Special Markers** (SM and SD) on Mitsubishi, the **Auxiliary Area (A)** on Omron, and **GSV/SSV** system objects on Logix controllers.

### Program Memory

Program memory holds the organized logic that the CPU executes.

- Organizational units follow the IEC 61131-3 hierarchy: **Programs**, **Function Blocks (FB)**, and **Functions (FC)**. Vendors add terms such as Tasks, Routines, Organization Blocks (OB), and Subroutines.
- Memory consumed depends on the number and type of instructions and on the language. Instructions such as floating-point math, string handling, and message instructions use more memory than simple contact or coil instructions. [Inference: relative footprints depend on the compiler and firmware.]
- On many modern platforms, comments and symbolic names are stored in the project file on the engineering PC. Some platforms optionally store them in the controller, which consumes extra memory.

### Data Memory

Data memory is the working storage of the running program. Typical sub-areas are listed below.

#### I/O Image Tables

The **input image table** is a RAM copy of the physical input states, captured at the start of each scan (the *input scan*). The **output image table** holds the values the program wants the outputs to take. It is copied to the physical output modules at the end of the scan (the *output scan*).

**Key Points**

- During program execution, the program reads the *image* and not the live terminal, so one input has one consistent value for the entire scan.
- Writing to an output image does not change the physical output until the output scan (unless an *immediate output* instruction is used).
- A **force** overrides the value in the image table or at the module level and is stored in a force table. Forces persist until removed and can be hazardous if forgotten.

#### Internal Bits (Markers, Flags, Auxiliary Relays)

Single-bit storage with no physical terminal. It is used for intermediate logic results, seal-in latches, state flags, and handshake bits. Examples include `%M0.0` (IEC/Siemens), `B3:0/0` (SLC/PLC-5), `M0` (Mitsubishi), and a BOOL tag (Logix).

#### Timers and Counters

Timers and counters are structured data. Each instance stores several fields: a preset, an accumulated value, and status bits such as done, timing, and enable.

- In SLC/PLC-5, they live in dedicated files (`T4`, `C5`) with three words per element.
- In Logix-based platforms, `TIMER` and `COUNTER` are structure data types with PRE, ACC, and status members. [Inference: a typical footprint is 12 bytes per instance, but verify per firmware version.]
- In IEC 61131-3, TON, TOF, TP, CTU, CTD, and CTUD are function blocks, and each needs its own instance in data memory.

#### Numeric Registers and Tags

Storage for integers, floating-point values, and other data types. Common elementary types are:

| IEC Type | Size | Range / Notes |
| --- | --- | --- |
| BOOL | 1 bit (often allocated as a byte or word) | TRUE / FALSE |
| SINT / BYTE | 8 bits | -128 to 127 (SINT) |
| INT / WORD | 16 bits | -32768 to 32767 (INT) |
| DINT / DWORD | 32 bits | -2147483648 to 2147483647 (DINT) |
| LINT / LWORD | 64 bits | Supported on some platforms |
| REAL | 32 bits | IEEE 754 single precision |
| LREAL | 64 bits | IEEE 754 double precision |
| STRING | Variable (length + characters) | Maximum length is platform dependent |
| TIME | Typically 32 or 64 bits | Duration |

#### Arrays, Structures, and User-Defined Types

Arrays store $n$ elements of one type contiguously, so the array size is:

$$S_{array} = n \times s_{element}$$

Structures (and user-defined types, UDTs) group mixed types into a single logical unit, such as a motor object with command, status, and setpoint members. Platforms may insert padding for alignment, so the structure size can exceed the sum of its members. [Inference: padding rules vary by CPU architecture and firmware.]

### Interaction of Memory Areas with the Scan Cycle

```mermaid
flowchart LR
    A["Field Inputs"] -->|"Input scan"| B["Input Image Table"]
    B --> C["User Program Execution"]
    C <-->|"Read / Write"| D["Data Memory: bits, timers, counters, registers, tags"]
    C --> E["Output Image Table"]
    E -->|"Output scan"| F["Field Outputs"]
    G["System Memory: firmware, status, diagnostics"] -.-> C
    H["Non-Volatile / Retentive Storage"] <-.-> D
```

The relationship between scan time and memory can be expressed as:

$$T_{scan} = T_{input} + T_{program} + T_{output} + T_{overhead}$$

$T_{program}$ grows with program size and with the cost of data accesses (indirect addressing, string operations, and large array loops). $T_{overhead}$ includes communications and housekeeping done by the system memory's executive.

### Addressing Schemes

An **address** identifies a memory location. Three broad schemes exist.

#### 1. Fixed, File/Word-Based Addressing

Memory is organized into numbered *files* or *areas*, and each location is addressed by file, element, and bit. Classic Allen-Bradley SLC 500 / PLC-5 notation looks like this:

| File | Purpose | Example |
| --- | --- | --- |
| O0 | Output image | `O:2/0` (slot 2, bit 0) |
| I1 | Input image | `I:1/3` (slot 1, bit 3) |
| S2 | Status | `S:1/15` (first-scan bit) |
| B3 | Bit | `B3:0/5` (word 0, bit 5) |
| T4 | Timer | `T4:0.ACC` |
| C5 | Counter | `C5:2.PRE` |
| N7 | Integer | `N7:10` |
| F8 | Float | `F8:4` |

#### 2. Symbolic (Tag-Based) Addressing

Locations are named with human-readable tags, and the compiler allocates the physical address. Rockwell Logix controllers, Siemens S7-1200/1500 (optimized data blocks), Beckhoff TwinCAT, and CODESYS-based platforms use this method.

- **Scope:** *controller (global) scope* versus *program (local) scope*. Local scope limits a name to one program.
- **I/O tags** are created automatically from the I/O configuration (for example, a structured name such as `Local:1:I.Data`).
- Symbolic access keeps the program readable and independent from the memory layout.

#### 3. IEC 61131-3 Direct Representation

The standard defines a *located variable* syntax that maps a variable to a physical or memory location:

$$\%\,[\text{location}][\text{size}]\,\text{address}$$

- **Location prefix:** `I` (input), `Q` (output), `M` (memory).
- **Size prefix:** `X` (single bit, default), `B` (byte), `W` (word, 16 bits), `D` (double word, 32 bits), `L` (long word, 64 bits).

| Address | Meaning |
| --- | --- |
| `%IX0.0` or `%I0.0` | Input, byte 0, bit 0 |
| `%QX1.3` | Output, byte 1, bit 3 |
| `%IW4` | Input word starting at byte 4 |
| `%QD8` | Output double word starting at byte 8 |
| `%MW20` | Memory word 20 |
| `%MD40` | Memory double word 40 |

#### Cross-Vendor Comparison

| Concept | IEC / CODESYS | Siemens (S7) | Allen-Bradley (Logix) | Mitsubishi (MELSEC) | Omron (CJ/CS) | Modbus Reference |
| --- | --- | --- | --- | --- | --- | --- |
| Digital input | `%IX0.0` | `I0.0` | Tag mapped from module | `X0` | CIO area bit | `1xxxx` (discrete input) |
| Digital output | `%QX0.0` | `Q0.0` | Tag mapped from module | `Y0` | CIO area bit | `0xxxx` (coil) |
| Internal bit | `%MX0.0` | `M0.0` | BOOL tag | `M0` | `W` area bit | Coil / holding bit |
| Word register | `%MW0` | `MW0` or `DB1.DBW0` | INT/DINT tag | `D0` | `D0` (DM area) | `4xxxx` (holding register) |
| Analog input | `%IW0` | `IW64` (example) | Tag mapped from module | `D` (via module buffer) | CIO / DM | `3xxxx` (input register) |
| Retentive area | `VAR RETAIN` | Retentive markers / DBs | Value retained by controller type | `L` latch relays / latched ranges | `H` (holding) area | N/A |

Notation, numbering (octal, decimal, or hexadecimal), and exact area names depend on the family and generation.

### Bit and Word Relationships

A word holds a fixed number of bits (16 on most classic platforms). The number of words needed for $N_{bits}$ bits is:

$$N_{words} = \left\lceil \frac{N_{bits}}{16} \right\rceil$$

A bit inside a word is addressed by word and bit number, for example bit 3 of word `N7:0` is `N7:0/3`. Moving a word to another location moves all 16 bits at once, so bit addresses and word addresses can alias the same memory. Be careful to avoid double use.

### Indirect and Indexed Addressing

Indirect addressing uses a variable's value to select the actual address. This supports loops, recipes, and table lookups.

- **Allen-Bradley:** `N7:[N10:0]` (index held in `N10:0`).
- **Logix:** array subscripts such as `Recipe[Idx].Setpoint`.
- **IEC 61131-3 / CODESYS:** arrays, plus `POINTER TO` or `REF_TO` on supporting platforms.
- **Siemens:** array indexing in SCL/optimized data blocks and legacy pointer types.

**Key Points**

- An index outside the array limits can cause a major fault on some platforms or silently overwrite adjacent memory on others. Range-check indices before use.
- Indirect access can be slower than direct access. [Inference: the cost depends on the CPU and compiler.]

### Retentive and Non-Retentive Memory

| Property | Retentive | Non-Retentive |
| --- | --- | --- |
| Behavior on power loss | Value preserved | Value cleared or set to initial value |
| Behavior on STOP-to-RUN | Typically preserved | Typically reset on a cold start |
| Typical use | Production counts, recipes, setpoints, operating hours | Temporary calculations, sequencing flags |
| IEC keyword | `VAR RETAIN` / `VAR PERSISTENT` | Default `VAR` |

IEC 61131-3 distinguishes three restart types. Details vary by vendor.

- **Cold restart:** all variables initialized (retentive too, on some platforms).
- **Warm restart:** retentive variables keep values and others initialize.
- **Hot restart:** execution resumes with all values preserved.

Retentive memory relies on batteries, capacitors, FRAM, or flash. Weak or dead batteries can corrupt or clear retained values, so battery status flags should be monitored and the battery replaced on schedule.

### Memory Sizing and Allocation

Estimate required memory by summing each category.

**Example**

Image table sizing for a small machine using 16-bit words:

- 500 discrete inputs: $\lceil 500/16 \rceil = 32$ words = 64 bytes
- 300 discrete outputs: $\lceil 300/16 \rceil = 19$ words = 38 bytes
- 100 analog inputs (1 word each) = 100 words = 200 bytes
- 40 analog outputs (1 word each) = 40 words = 80 bytes

$$M_{image} = 64 + 38 + 200 + 80 = 382 \text{ bytes}$$

Data tables for 200 timers at an assumed 12 bytes each ($200 \times 12 = 2400$ bytes) and a 1000-element REAL array at 4 bytes each ($1000 \times 4 = 4000$ bytes) add to this.

**Output**

$$M_{data} \approx 382 + 2400 + 4000 = 6782 \text{ bytes}$$

This is only the data listed. Program memory, system overhead, and spare capacity add to the total. A common practice is to reserve headroom (a design margin) for future changes. [Inference: a 20 to 30 percent spare capacity is a frequent rule of thumb, not a standard.]

### Byte Order (Endianness)

Multi-byte values (INT, DINT, REAL) are stored byte by byte. The ordering depends on the processor and protocol.

- Siemens S7 stores multi-byte values big-endian (most significant byte first).
- Rockwell Logix controllers store values little-endian.
- Modbus transmits each 16-bit register big-endian, but the word order of 32-bit values across two registers is not standardized and differs between devices.

When exchanging data between systems, verify byte and word order, or values such as REAL will be misinterpreted.

### Memory Protection and Integrity

- **Access control:** passwords, user levels, and read/write locks on the program and data.
- **Know-how / source protection:** encryption or hiding of block contents on supporting platforms.
- **Memory write protection:** a keyswitch or mode switch (RUN, PROGRAM, REMOTE) that prevents online edits.
- **Error detection:** checksums/CRC over program memory and ECC memory on higher-end CPUs. A detected corruption normally triggers a CPU fault and stop.
- **Watchdog timers:** detect a program or scan that exceeds its allowed time, which can indicate a logic or memory-access problem.
- **Backup and restore:** project upload/download, SD card images, and project archives protect against loss.

### Example

#### Mapping Located Variables in Structured Text

```pascal
VAR
    StartPB   AT %IX0.0 : BOOL;    // input image bit
    StopPB    AT %IX0.1 : BOOL;    // input image bit
    MotorRun  AT %QX0.0 : BOOL;    // output image bit
    Seal      AT %MX0.0 : BOOL;    // internal bit (marker)
    RunTimer  : TON;               // timer instance in data memory
END_VAR

VAR RETAIN
    RunSeconds : DINT;             // retentive numeric value
END_VAR

Seal := (StartPB OR Seal) AND NOT StopPB;
MotorRun := Seal;

RunTimer(IN := MotorRun, PT := T#1s);
IF RunTimer.Q THEN
    RunSeconds := RunSeconds + 1;
    RunTimer(IN := FALSE);   // restart the timing interval
END_IF;
```

**Output**

- `StartPB` and `StopPB` are read from the input image table, which was captured at the start of the scan.
- `Seal` is an internal bit with no physical terminal. It holds the latched state between scans.
- `MotorRun` is written to the output image table. The physical output changes at the output scan.
- `RunTimer` occupies a timer structure instance in data memory.
- `RunSeconds` is stored in a retentive area, so it survives a power cycle (assuming the retentive memory is healthy). Behavior may vary by platform and restart type.

#### Equivalent Classic File-Based Addresses

| Function | Address |
| --- | --- |
| Start pushbutton | `I:1/0` |
| Stop pushbutton | `I:1/1` |
| Motor contactor | `O:2/0` |
| Seal-in bit | `B3:0/0` |
| Run timer | `T4:0` |
| Run-seconds counter | `N7:0` |

### Common Problems and Troubleshooting

| Symptom | Probable Memory-Related Cause | Remedy |
| --- | --- | --- |
| Output flickers or behaves unexpectedly | The same bit/coil is written in multiple places | Use one writer per output, or collect conditions into one rung or statement |
| Unexpected value changes | Overlapping addresses (for example, a word and its bits used for different purposes) or an array overrun | Review the address map and use range checks |
| Values lost after power cycle | Data not marked retentive, or the battery is depleted | Configure retentive areas and replace the battery |
| Controller faults with an out-of-range index | Index exceeds array bounds | Limit the index before use |
| Download fails or "memory full" | Program or data exceeds capacity | Optimize, remove unused data, or select a larger CPU |
| Scan time increases after adding data handling | Large loops or string operations | Spread work over multiple scans or use a periodic task |
| Wrong 32-bit or REAL values from a remote device | Byte or word order mismatch | Swap bytes or words as required by the device |
| Outputs stay on or off regardless of logic | Active force | Check and remove forces after verifying safety |

### Best Practices

- Use symbolic names and structured data types so the logic is independent of the physical layout.
- Keep an address/tag map (documentation) for I/O and for shared memory.
- Reserve address ranges by function (for example, alarms, recipes, communications) and leave spare space.
- Designate retentive data deliberately. Do not make everything retentive.
- Avoid frequent cyclic writes to flash-based storage.
- Initialize data on the first scan or cold start where required.
- Range-check indirect addresses and array indices.
- Back up the program and the retained data, and document the version.
- Monitor system diagnostics such as battery status, memory use, and scan time.

**Conclusion**

PLC memory organization separates the firmware-managed system area from the user's program and data, and it uses the I/O image tables to give each scan a consistent view of the process. Understanding addressing schemes, data types, retentive behavior, and memory limits lets a programmer write predictable, maintainable, and efficient logic across vendor platforms. Verify platform-specific behavior against the controller manufacturer's documentation.

**Related Topics**

- Input and output scan process and image table update timing
- Immediate I/O instructions and their effect on scan time
- Retentive data handling and restart behavior (cold, warm, hot)
- Data types and user-defined structures
- Forcing and its effect on memory and safety
- Indirect addressing, pointers, and arrays
- Communications memory mapping (Modbus, EtherNet/IP, PROFINET data exchange)
- Program upload, download, and backup management
- Diagnostics: memory faults, watchdog, and battery monitoring
- Memory optimization and scan time analysis
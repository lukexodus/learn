## Memory Types and Memory Organization


### Overview

A Programmable Logic Controller (PLC) is a real-time computer, and its behavior depends on how its **memory** is built and organized. Memory in a PLC serves four broad purposes:

1. **Firmware / operating system storage:** the permanent code that implements the scan cycle, instruction set, communications stack, and diagnostics.
2. **User program storage:** the control logic written by the engineer (ladder, function block diagram, structured text, etc.), stored in a compiled or interpreted form.
3. **Data storage:** the current state of inputs, outputs, internal flags, timers, counters, and numerical values used by the program.
4. **Configuration and retentive storage:** hardware configuration, network parameters, recipes, and values that must survive power loss.

Understanding memory types (the *physical technology*) and memory organization (the *logical layout and addressing*) is essential for programming, troubleshooting, capacity planning, backup and restore, and cybersecurity.

**Key Points**

- Memory **technology** determines volatility, speed, endurance, and cost.
- Memory **organization** determines how the programmer addresses data (bit, byte, word, tag, symbol) and how the CPU stores it.
- Exact memory sizes, area names, address syntax, and retention behavior differ by manufacturer, family, and firmware version; always consult the specific CPU manual.

---

### Memory Technologies Used in PLCs

#### Classification

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, Helvetica, sans-serif" font-size="12">
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">PLC Memory Technology Taxonomy (svg_diagram)</text>
<rect x="290" y="40" width="180" height="34" fill="#e8f0fe" stroke="#1a3c8f" stroke-width="2" />
<text x="380" y="62" text-anchor="middle" font-weight="bold">PLC Memory</text>
<rect x="90" y="110" width="200" height="34" fill="#fff4e0" stroke="#b36b00" stroke-width="2" />
<text x="190" y="132" text-anchor="middle" font-weight="bold">Volatile</text>
<rect x="470" y="110" width="200" height="34" fill="#e9f7ea" stroke="#1e7d32" stroke-width="2" />
<text x="570" y="132" text-anchor="middle" font-weight="bold">Non-Volatile</text>
<line x1="380" y1="74" x2="190" y2="110" stroke="#333" stroke-width="1.5" />
<line x1="380" y1="74" x2="570" y2="110" stroke="#333" stroke-width="1.5" />
<rect x="20" y="190" width="120" height="50" fill="#ffffff" stroke="#b36b00" />
<text x="80" y="212" text-anchor="middle">SRAM</text>
<text x="80" y="228" text-anchor="middle" font-size="10">(battery/cap backed)</text>
<rect x="160" y="190" width="120" height="50" fill="#ffffff" stroke="#b36b00" />
<text x="220" y="212" text-anchor="middle">DRAM / SDRAM</text>
<text x="220" y="228" text-anchor="middle" font-size="10">(work memory)</text>
<line x1="190" y1="144" x2="80" y2="190" stroke="#333" />
<line x1="190" y1="144" x2="220" y2="190" stroke="#333" />
<rect x="330" y="190" width="90" height="50" fill="#ffffff" stroke="#1e7d32" />
<text x="375" y="212" text-anchor="middle">ROM /</text>
<text x="375" y="228" text-anchor="middle">EPROM</text>
<rect x="430" y="190" width="90" height="50" fill="#ffffff" stroke="#1e7d32" />
<text x="475" y="212" text-anchor="middle">EEPROM</text>
<rect x="530" y="190" width="90" height="50" fill="#ffffff" stroke="#1e7d32" />
<text x="575" y="212" text-anchor="middle">Flash</text>
<rect x="630" y="190" width="110" height="50" fill="#ffffff" stroke="#1e7d32" />
<text x="685" y="212" text-anchor="middle">FRAM / MRAM</text>
<text x="685" y="228" text-anchor="middle" font-size="10">(NVRAM)</text>
<line x1="570" y1="144" x2="375" y2="190" stroke="#333" />
<line x1="570" y1="144" x2="475" y2="190" stroke="#333" />
<line x1="570" y1="144" x2="575" y2="190" stroke="#333" />
<line x1="570" y1="144" x2="685" y2="190" stroke="#333" />
<text x="380" y="300" text-anchor="middle" font-size="12">Real controllers combine several technologies to balance speed, endurance, retention, and cost.</text>
</svg>

#### Comparison of Technologies

| Technology | Volatile? | Typical Role in a PLC | Write Behavior | Strengths | Limitations |
| --- | --- | --- | --- | --- | --- |
| **ROM / Mask ROM** | No | Boot code, legacy firmware | Factory-programmed only | Cheap, reliable | Not field-updatable |
| **EPROM** | No | Legacy program/firmware storage | UV-erase, programmer-written | Long retention | Inconvenient erase process; largely obsolete |
| **EEPROM** | No | Configuration, small retentive data, legacy program storage | Byte-wise electrical erase/write | Fine granularity, non-volatile | Limited write endurance, slow writes |
| **Flash (NOR/NAND)** | No | Firmware, load memory, memory cards | Block erase, page/word write | High density, low cost per bit | Limited program/erase cycles, block-erase overhead |
| **SRAM** | Yes | Fast work memory, retentive data with battery/capacitor backup | Fast, unlimited endurance (practical) | Very fast, simple | Needs continuous power or backup; costly per bit |
| **DRAM / SDRAM** | Yes | Large work memory in high-end/PC-based controllers | Fast, requires refresh | High density, low cost per bit | Needs refresh circuitry; volatile |
| **FRAM (FeRAM)** | No | Retentive data without battery | Fast, byte-wise | Near-SRAM speed, very high endurance, non-volatile | Lower density, higher cost per bit |
| **MRAM** | No | Retentive data, battery-free memory | Fast, byte-wise | High endurance, non-volatile | Cost and density trade-offs |
| **Battery-backed RAM** | Effectively no (while battery is good) | Retentive data in older or some current designs | Same as SRAM | Fast retentive storage | Battery replacement, battery failure risk |
| **Memory card / SD / CFast / USB** | No | Program transfer, backup, data logging, firmware updates | Flash file system | Removable, large capacity | Flash wear; card compatibility |

**Key Points**

- **Volatile** memory loses contents when power is removed; **non-volatile** memory retains them.
- **Write endurance** matters: Flash and EEPROM tolerate a finite number of program/erase cycles (commonly on the order of $10^4$ to $10^6$, technology and vendor dependent [Unverified for any specific device]), so programs must not write to them every scan.
- Many modern CPUs use FRAM/MRAM or capacitor-backed SRAM to eliminate maintenance-prone batteries.

---

### Functional Memory Areas

A PLC's total memory is divided into functional regions. The names differ between vendors, but the roles are consistent.

| Functional Area | Purpose | Typical Technology | Modified By |
| --- | --- | --- | --- |
| **System / firmware memory** | Operating system, instruction set, drivers, protocol stacks | Flash or ROM | Firmware update only |
| **Load memory** | Non-volatile storage of the downloaded project (program blocks, data block initial values, configuration) | Flash, EEPROM, memory card | Programming download |
| **Work (execution) memory** | Memory holding the active, executable program and data during RUN | RAM (SRAM/SDRAM) | CPU during operation |
| **System data / diagnostic memory** | Diagnostic buffer, error flags, status words, clock | RAM, some non-volatile | CPU / firmware |
| **Retentive memory** | Data preserved through power loss | Battery-backed RAM, FRAM, or flash-save on power-down | CPU, according to retentive configuration |
| **Hardware configuration memory** | I/O configuration, network settings, module parameters | Non-volatile | Configuration download |
| **Data log / recipe storage** | Historical logs, recipes | Memory card, internal flash | Program or user |

#### Load Memory vs. Work Memory

Many architectures (notably those with a distinct load/work split) copy the program from non-volatile **load memory** into fast **work memory** at startup:

```mermaid
flowchart LR
    A[Engineering Software] -->|Download| B[Load Memory - Non-Volatile]
    B -->|Copy at Power-Up / STOP to RUN| C[Work Memory - RAM]
    C --> D[CPU Executes Program]
    D --> E[Process Image and Data Areas]
    E -->|Retentive Data| F[Retentive Storage]
    F -->|Restore at Power-Up| E
```

**Key Points**

- The program executes from work memory; load memory acts as permanent storage.
- Total capacity is shared or partitioned depending on the design; some platforms use a single unified memory pool instead.
- Not all vendors expose this split; some describe a single "user memory" with a separate "retentive" configuration.

---

### Data Memory Organization

#### Fundamental Data Units

| Unit | Size | Notes |
| --- | --- | --- |
| **Bit** | 1 bit | Smallest unit; Boolean (BOOL) value |
| **Nibble** | 4 bits | Used in BCD digit representation |
| **Byte** | 8 bits | Basic addressable unit in many systems |
| **Word** | 16 bits | Common unit in older and many current PLCs |
| **Double word (DWORD)** | 32 bits | Integers, floating point (REAL) |
| **Long word (LWORD)** | 64 bits | 64-bit integers, LREAL |

#### Common Data Types (IEC 61131-3)

| Type | Size | Range / Use |
| --- | --- | --- |
| BOOL | 1 bit | TRUE / FALSE |
| BYTE | 8 bits | Bit string |
| WORD | 16 bits | Bit string |
| DWORD | 32 bits | Bit string |
| SINT / USINT | 8 bits | Signed: -128 to 127; unsigned: 0 to 255 |
| INT / UINT | 16 bits | Signed: -32,768 to 32,767; unsigned: 0 to 65,535 |
| DINT / UDINT | 32 bits | Signed: $-2^{31}$ to $2^{31}-1$ |
| LINT / ULINT | 64 bits | Signed: $-2^{63}$ to $2^{63}-1$ |
| REAL | 32 bits | IEEE 754 single precision |
| LREAL | 64 bits | IEEE 754 double precision |
| TIME, DATE, TOD, DT | Implementation-defined | Time-related types |
| STRING / WSTRING | Variable | Character data |

Range of an $n$-bit signed integer (two's complement):

$$-2^{n-1} \le x \le 2^{n-1} - 1$$

Range of an $n$-bit unsigned integer:

$$0 \le x \le 2^{n} - 1$$

**Example:** A 16-bit signed INT ranges from $-2^{15} = -32768$ to $2^{15}-1 = 32767$.

#### Numeric Representation

- **Two's complement:** standard for signed integers.
- **BCD (Binary-Coded Decimal):** each 4-bit nibble encodes one decimal digit; used with thumbwheels and some displays. A 16-bit BCD word represents 0–9999.
- **IEEE 754 REAL (32-bit):** 1 sign bit, 8 exponent bits, 23 mantissa bits.

$$value = (-1)^{s} \times 1.m \times 2^{\,e - 127}$$

**Example:** The 32-bit pattern `0x41200000` has $s = 0$, exponent bits $10000010_2 = 130$, mantissa $0.25$ (binary `01000...0`), so $value = 1.25 \times 2^{3} = 10.0$.

#### Byte Order (Endianness)

Multi-byte values can be stored in **big-endian** (most significant byte at lowest address) or **little-endian** order. Communications (e.g., Modbus, fieldbus) and some CPUs use different orders, so byte/word swapping is often required when exchanging data across platforms. Modbus registers are 16-bit big-endian by definition, but the ordering of the two words in a 32-bit value is *not* standardized and varies by device.

---

### Memory Addressing Schemes

PLC platforms use one of two dominant paradigms: **absolute (address-based)** and **symbolic/tag-based** addressing. Many systems support both.

#### Absolute (Direct) Addressing

The programmer references a fixed location in a defined memory area. Syntax is vendor-specific. The following examples are illustrative, drawn from common conventions:

| Convention | Input Bit | Output Bit | Internal Bit | Word/Register |
| --- | --- | --- | --- | --- |
| IEC 61131-3 direct variables | `%IX0.0` | `%QX0.0` | `%MX1.3` | `%MW10`, `%MD20` |
| Siemens-style | `I0.0` | `Q0.0` | `M1.3` | `MW10`, `MD20`, `DB1.DBX0.0` |
| Mitsubishi-style | `X0` | `Y0` | `M100` | `D100` |
| Modicon-style (0x/1x/3x/4x) | Coil `0xxxx`/Input `1xxxx` | Coil `0xxxx` | Coil `0xxxx` | Input reg `3xxxx` / Holding reg `4xxxx` |
| Allen-Bradley (legacy file-based) | `I:1/0` | `O:2/0` | `B3:0/1` | `N7:0`, `F8:0` |

IEC 61131-3 direct variable format:

```text
%  <location prefix>  <size prefix>  <address>
   I = input          X = bit          e.g. %IX0.0
   Q = output         B = byte         e.g. %QB4
   M = memory         W = word         e.g. %MW10
                      D = double word  e.g. %MD20
                      L = long word    e.g. %ML8
```

**Example:** `%IX0.3` is bit 3 of the input byte 0. `%MW10` is the 16-bit word at memory word index 10 (byte address 20 in byte-addressed schemes).

Byte-to-bit mapping: bit address = byte index $\times$ 8 + bit index. For `%MX2.5`, the absolute bit position is $2 \times 8 + 5 = 21$.

Overlapping word and byte views: In byte-addressed architectures, `MW10` occupies bytes 10 and 11; `MW11` overlaps bytes 11 and 12. Careless mixing of overlapping addresses is a classic source of bugs.

#### Symbolic and Tag-Based Addressing

Variables are named (e.g., `Motor1_Run`, `Tank_Level`) and the compiler or controller assigns the physical memory location.

Advantages:

- Self-documenting code
- Location independence: memory can be reorganized without editing logic
- Support for structured data (UDTs/structures), arrays, and instances

Trade-offs:

- Tag databases consume memory (names, metadata, in some platforms)
- Cross-platform data exchange requires an explicit mapping table
- Some platforms optimize access differently for symbolic vs. absolute data

#### Indexed and Indirect Addressing

Used to iterate over arrays or tables. The effective address is computed at runtime:

$$A_{eff} = A_{base} + (index \times element\_size)$$

**Example:** An array of `REAL` values (4 bytes each) starting at byte 100, with `index = 5`, gives $A_{eff} = 100 + 5 \times 4 = 120$.

```text
// Structured Text (IEC 61131-3 style)
FOR i := 0 TO 9 DO
    SumValue := SumValue + Samples[i];
END_FOR;
```

**Note:** Out-of-range indices can corrupt adjacent memory or trigger a CPU fault, depending on the platform and whether range checking is enabled. Behavior may vary by vendor and firmware version.

---

### Memory Areas by Function

#### Process Image Memory

The **process image** is a snapshot of I/O held in RAM so the program sees consistent values during a scan.

- **Process image input (PII):** copy of physical inputs, refreshed at the start of the scan.
- **Process image output (PIO):** values written by the program, copied to physical outputs at the end of the scan.

```mermaid
sequenceDiagram
    participant IN as Physical Inputs
    participant PII as Input Image
    participant CPU as Program Execution
    participant PIO as Output Image
    participant OUT as Physical Outputs
    IN->>PII: 1. Input scan (copy)
    PII->>CPU: 2. Program reads image
    CPU->>PIO: 3. Program writes image
    PIO->>OUT: 4. Output scan (copy)
```

This mechanism guarantees consistency within a scan: a physical input changing mid-scan does not alter the value the program sees until the next input update. Immediate/direct I/O instructions can bypass the image at a cost of longer execution time.

#### Internal Bit / Flag / Marker Memory

General-purpose Boolean and word storage used for intermediate logic results, interlocks, and state flags. Vendors call these markers, flags, internal relays, or bit files. Retentive and non-retentive ranges are usually configurable.

#### Timers and Counters

- **Timers:** typically stored as structures containing a preset (PT), elapsed time (ET), and status bits (IN, Q/DN, TT/EN).
- **Counters:** structures containing preset (PV), current value (CV), and status bits (Q/DN, overflow/underflow).

Timer/counter memory can be a dedicated area (fixed number of devices) or allocated as instances of function blocks (IEC 61131-3 style, e.g., `TON`, `CTU`).

#### Data Blocks, Data Files, and Structures

- **Global data blocks / data files / global tags:** accessible from any program section.
- **Instance data:** private data belonging to a function block instance, preserving state between calls.
- **User-defined types (UDT/structures):** group related elements into a single named type (e.g., a `Motor` type with `Cmd`, `Status`, `Speed`, `Fault` members).
- **Arrays:** ordered collections of one data type.

Memory footprint of a structure equals the sum of its members plus any alignment padding, which depends on the platform's packing rules.

**Example:**

```text
TYPE Motor :
STRUCT
    Cmd_Start  : BOOL;
    Cmd_Stop   : BOOL;
    Running    : BOOL;
    Fault      : BOOL;
    SpeedSP    : REAL;    // 4 bytes
    SpeedPV    : REAL;    // 4 bytes
END_STRUCT
END_TYPE

VAR
    Pumps : ARRAY[1..8] OF Motor;
END_VAR
```

If the four BOOL members pack into one byte and alignment pads to a 4-byte boundary, one `Motor` element could occupy 12 bytes, so eight pumps would use $8 \times 12 = 96$ bytes [Inference: packing and alignment vary by vendor].

#### Stack, Heap, and Temporary (Local) Memory

- **Local/temporary memory (L stack):** holds block-local variables and interface parameters that exist only while the block executes.
- **Call stack:** stores return addresses and local frames; excessive nesting or recursion (where permitted) can cause **stack overflow** and a CPU fault.
- **Heap:** used for dynamic allocation (rare in classic PLCs; present in some PC-based runtimes and object-oriented IEC 61131-3 extensions).

#### System Memory Areas

- **System bits / special relays:** first-scan bit, always-on/off bits, clock pulses, error and status flags.
- **System clock memory:** configurable pulse bytes at fixed frequencies (e.g., 0.5 Hz to 10 Hz options in some platforms).
- **Diagnostic buffer:** circular log of system events and faults.

---

### Retentive Memory and Power-Fail Behavior

#### Concept

**Retentive** data keeps its value across power cycles and, depending on configuration, across STOP→RUN transitions. Non-retentive data is initialized to zero or a specified initial value.

#### Retention Mechanisms

| Mechanism | How It Works | Considerations |
| --- | --- | --- |
| **Battery-backed SRAM** | A lithium cell maintains RAM contents while main power is off | Battery must be monitored and replaced; failure may cause data loss |
| **Supercapacitor-backed RAM** | Capacitor supplies limited-duration backup | Retention time is limited (hours to days depending on design) |
| **FRAM / MRAM** | Non-volatile by nature | No battery; high endurance; larger capacity may add cost |
| **Save-on-power-down to Flash/EEPROM** | Hold-up capacitors provide enough energy to copy critical data to non-volatile memory at loss of power | Limited retentive area size; flash wear limits |
| **Explicit save to memory card/file** | Program writes data (recipes, logs) to storage | User-controlled; watch write frequency |

#### Startup Types

| Startup Type | Description |
| --- | --- |
| **Cold start** | Non-retentive data reset to initial values; retentive data may also be reset depending on platform and configuration |
| **Warm start** | Retentive data preserved; non-retentive data initialized |
| **Hot start / resume** | Execution continues from the interrupted point (available only on some platforms) |

Names and semantics of startup modes vary by vendor and are not standardized across manufacturers. Always verify the CPU's documented behavior.

#### Flash Wear Consideration

If a program continuously writes to a flash-backed retentive area, the write-cycle limit can be exhausted. For endurance $E$ cycles and a write period $T_w$, the lifetime is approximately:

$$T_{life} = E \times T_w$$

**Example:** With $E = 100{,}000$ cycles and one write per minute, $T_{life} = 100{,}000\ min \approx 69.4\ days$ if the same cells are rewritten each time [Inference: wear leveling in a file system or controller would extend this]. This illustrates why frequently changing counters should live in RAM or FRAM rather than being saved to flash on every change.

#### Best Practices for Retention

- Mark only necessary variables as retentive; large retentive areas increase backup time and cost.
- Save infrequently changing data (recipes, calibration constants) to flash on **event** (operator command), not cyclically.
- Monitor battery status bits and alarm on low battery.
- Include a data validity check (e.g., checksum or magic number) for retentive blocks to detect corruption after power loss.

---

### Memory Capacity and Sizing

#### Units

- Memory is quoted in **bytes, KB, MB**, or in some older systems, in **words** or **steps** (program instructions).
- 1 KB = 1024 bytes (binary convention) is common, though some documents use 1000.

#### Estimating Data Memory

Total data memory required:

$$M_{data} = \sum_{i} n_i \times s_i$$

where $n_i$ is the number of elements of type $i$ and $s_i$ is the size in bytes of each.

**Example:** 500 BOOLs (packed 8 per byte) = 63 bytes (rounded up); 200 INTs $\times$ 2 = 400 bytes; 100 REALs $\times$ 4 = 400 bytes; 50 timers $\times$ 12 bytes (assumed) = 600 bytes. Total $\approx 63 + 400 + 400 + 600 = 1463$ bytes, before overhead, alignment, and tag metadata [Inference: per-timer size varies by platform].

#### Estimating Program Memory

Program size depends on instruction mix, language, and compiler. Rules of thumb (for example, average bytes per instruction/rung) are platform-specific and should be replaced with measured values from the engineering software's memory-usage report after a compile.

#### Sizing Guidelines

- Reserve **headroom**, commonly 20–30% or more, for future expansion, online edits, and diagnostics buffers [Inference: a practice guideline, not a standard].
- Account for **communications buffers**, **data logging**, **recipe** storage, and **HMI tag** structures.
- Verify whether **online editing** temporarily duplicates blocks in memory, requiring additional free space.
- Check whether large data structures should reside in a memory card or external historian rather than CPU memory.

---

### Memory Organization Models by Platform Style

The table below contrasts several common organizational philosophies. It is a conceptual summary; exact structures vary by product line.

| Model | Description | Typical Traits |
| --- | --- | --- |
| **Fixed-file / data-table model** | Memory divided into numbered files by data type (output, input, status, bit, timer, counter, integer, float) | Rigid addressing (`N7:5`); each file has defined element structure; common in legacy controllers |
| **Area-based model** | Memory divided into named areas (inputs, outputs, markers, timers, counters, data registers) with fixed address prefixes | Compact, absolute addressing; often word-oriented (`D`, `M`, `X`, `Y`) |
| **Block-based model** | Program organized into code blocks and data blocks with symbolic or absolute access | Strong separation of code and data; instance data for function blocks |
| **Tag-based (symbolic) model** | Memory allocated automatically to named tags; no fixed user-visible address map | Flexible, self-documenting; large structures and arrays supported natively |
| **IEC 61131-3 runtime model** | Variables declared in POU (Program Organization Unit) interfaces; direct variables optionally mapped with `AT %...` | Portable syntax; memory layout is runtime-defined |
| **PC-based / soft PLC model** | Runs on an operating system with virtual memory; PLC data allocated inside a runtime process | Large memory, dynamic allocation, OS-dependent determinism |

#### IEC 61131-3 Variable Declaration Example

```text
VAR
    StartPB     AT %IX0.0 : BOOL;            // mapped to physical input
    MotorRun    AT %QX0.0 : BOOL;            // mapped to physical output
    Counter1              : INT := 0;        // internal, initialized to 0
END_VAR

VAR RETAIN
    ProductCount          : DINT;            // retained across power cycles
END_VAR

VAR PERSISTENT
    CalibrationFactor     : REAL := 1.0;     // persists across download/cold start (runtime dependent)
END_VAR
```

**Key Points**

- `RETAIN` and `PERSISTENT` qualifiers request retentive behavior; exactly what survives (power cycle, warm restart, cold restart, program download) depends on the runtime implementation.
- Absolute mapping using `AT` is optional and binds a variable to a direct address.

---

### Memory Protection and Integrity

#### Protection Mechanisms

| Mechanism | Purpose |
| --- | --- |
| **Password / access levels** | Restrict reading, writing, or modifying programs and data |
| **Know-how / block protection** | Hide or encrypt block contents |
| **Write protection / memory lock** | Prevent overwriting via hardware switch or configuration |
| **Program signing / checksums** | Detect unauthorized or corrupted program changes |
| **Secure boot / firmware signing** | Ensure only authenticated firmware executes (available on some newer platforms) |
| **Memory error detection** | Parity or ECC (Error-Correcting Code) detects and possibly corrects bit errors in RAM |
| **Watchdog timer** | Detects runaway execution (indirectly protects against corrupt program state) |

#### Data Integrity Techniques

- **Parity:** detects single-bit errors.
- **ECC:** commonly corrects single-bit and detects double-bit errors (SECDED) in higher-end controllers and safety CPUs.
- **CRC/checksum:** verifies stored program or configuration integrity at startup or periodically.

Safety-rated controllers (per IEC 61508 and related standards) often implement redundant memory, cyclic memory tests, and cross-comparison between two processing channels.

#### Cybersecurity Considerations

- Unrestricted remote read/write access to memory areas (for example, through open protocols) can allow tampering with process values.
- Apply access control, network segmentation, and disable unused services.
- Maintain offline backups of program and configuration for recovery.

---

### Memory Cards and External Storage

Many PLCs use removable flash media for:

- **Program transfer and cloning** across multiple identical machines
- **Backup and restore** of the full project
- **Firmware updates**
- **Data logging and recipes** (CSV or binary files)
- **Extension of load memory** on some platforms

Considerations:

- Use industrial-grade cards; consumer cards may have shorter life or poor temperature tolerance.
- File-system wear: frequent log writes should be buffered and written in larger blocks.
- Some controllers require the card to remain inserted (e.g., when it serves as load memory); others do not.
- Card format, file system (FAT/FAT32/proprietary), and size limits are vendor specific.

---

### Memory Access Timing and Performance

- **RAM access** is fast (nanoseconds to tens of nanoseconds), so work memory access dominates execution speed.
- **Flash write and erase** operations are slow relative to RAM (microseconds to milliseconds, and erase in tens of milliseconds or more); avoid writing to flash inside time-critical tasks.
- **Data alignment:** on some processors, accessing a 32-bit value at an odd address is slower or causes a fault.
- **Cache and wait states:** higher-end CPUs use caches; determinism analysis should consider worst-case, not average, access time.

Approximate contribution of memory-heavy operations to scan time:

$$T_{scan} = T_{input} + T_{program} + T_{output} + T_{comm/overhead}$$

Large block copies (e.g., array moves, string handling, and file operations) increase $T_{program}$, so scan-time monitoring is important when moving large data volumes.

---

### Practical Example: Memory Layout Planning for a Bottling Line

**Scenario:** A PLC controls a filler with 24 stations, recipe management, and OEE counters.

| Data Group | Approach | Retention |
| --- | --- | --- |
| Station I/O | Direct-mapped inputs/outputs in process image | Non-retentive |
| Station state machine | Array of 24 `Station` UDTs | Non-retentive (re-initialized on start) |
| Recipes (20 recipes $\times$ 40 parameters) | Global data block/array of REAL | Retentive, written to flash only on operator "Save" |
| Production counters | `DINT` tags | Retentive (FRAM/battery-backed) |
| Alarm history | Circular buffer of 200 entries | Written to memory card periodically |
| HMI communication buffer | Dedicated block with fixed layout | Non-retentive |

Recipe memory estimate: $20 \times 40 \times 4 = 3200$ bytes for parameters, plus names and metadata.

**Rationale:** Frequently changing counters use fast retentive memory; infrequently changed recipes use flash with event-driven writes; high-volume logging is offloaded to removable storage.

---

### Common Problems and Troubleshooting

| Symptom | Possible Cause | Corrective Action |
| --- | --- | --- |
| Retentive values lost after power-off | Battery depleted, retentive range not configured, or cold start executed | Replace battery, configure retentive ranges, verify startup type |
| "Memory full" on download | Program and data exceed load or work memory | Optimize data, use memory card, remove unused blocks, upgrade CPU |
| Data changes unexpectedly | Overlapping address usage (e.g., `MW10` and `MB11`), array index overflow, or external write via communications | Use symbolic addressing, enable range checks, review cross-reference |
| CPU faults with index or pointer errors | Out-of-range array index or invalid indirect address | Validate indexes, use bounds checking |
| Stack overflow / block-call depth fault | Excessive nesting or large local data | Flatten call hierarchy, move large temporary data to static memory |
| Slow scan when handling strings/arrays | Large copy or search operations | Spread operations across scans, use pointers/references, reduce data size |
| Flash write failures over time | Endurance exhausted by frequent writes | Move frequent writes to RAM/FRAM, write on event only |
| Wrong byte/word order in communications | Endianness mismatch | Apply byte/word swap, verify device documentation |
| Program lost after firmware update | Update process cleared memory or incompatible version | Always back up project before updating firmware |

---

### Best Practices

- **Plan memory** early: define naming, data structures, retention needs, and reserve headroom.
- **Prefer symbolic/structured data** over scattered absolute addresses to reduce overlap errors.
- **Limit retentive data** to what is essential and validate it at startup.
- **Avoid frequent writes** to flash/EEPROM-backed storage; use RAM/FRAM for high-frequency data.
- **Document memory maps** for data exchanged with HMI, SCADA, drives, and other PLCs.
- **Validate array bounds and pointers** in code, especially with indirect addressing.
- **Back up** the complete project and retentive data before firmware updates or hardware replacement.
- **Monitor** battery and memory diagnostics through system status bits and alarms.
- **Protect** program and data memory with access controls appropriate to the site's cybersecurity policy.

---

### Conclusion

PLC memory combines several physical technologies (ROM/Flash for permanence, RAM for speed, FRAM/MRAM or battery-backed RAM for retention) organized into logical areas: firmware, load memory, work memory, process images, data blocks, timers and counters, and system areas. Programmers interact with this memory through absolute or symbolic addressing and standard data types, while the controller manages the process image, retentive behavior, and startup handling. Correct use of memory organization affects reliability, scan time, maintainability, and data integrity. Because area names, capacities, addressing syntax, and retention behavior vary by manufacturer and model, the CPU-specific manual remains the authoritative reference for any real design.

---

### Related Topics

- CPU architecture and scan cycle operation
- I/O process image and immediate I/O instructions
- IEC 61131-3 data types, variables, and Program Organization Units
- Retentive variables, startup modes, and power-fail handling
- Flash memory endurance, wear leveling, and memory card management
- Battery maintenance and backup strategies for PLCs
- Program backup, restore, and version control
- Data structures, arrays, and user-defined types in PLC programming
- Indirect addressing and pointer usage
- Endianness and data exchange over Modbus and fieldbus protocols
- Memory protection, access levels, and PLC cybersecurity
- Safety CPU memory integrity (ECC, cyclic memory tests, redundancy)
- Data logging and recipe management
- Scan time analysis and performance optimization
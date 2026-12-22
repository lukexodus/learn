## Classic STEP 7 with S7 300 and S7 400 Systems


**Scope and Version Note**

This reference covers the classic Siemens engineering generation: STEP 7 V5.x (SIMATIC Manager) programming SIMATIC S7-300 and S7-400 controllers. It does not cover TIA Portal engineering or the S7-1200/S7-1500 families, except where they are compared for migration purposes. Exact block numbers, default values, CPU capabilities and menu names vary by STEP 7 version, CPU firmware and order number. [Unverified] Wherever a specific number or default is given, confirm it against the manual for your CPU and software version. [Unverified] Siemens has announced lifecycle changes (phase-out and discontinuation notices) for parts of the S7-300 and S7-400 range, so check the Siemens Industry Online Support lifecycle status of any part before specifying it for new designs. This material is educational and does not replace the manufacturer's documentation for your exact hardware.

---

### Prerequisites

Each prerequisite is defined briefly so that later sections can build on it.

| Prerequisite | Short refresher |
| --- | --- |
| PLC scan cycle | A PLC repeatedly copies inputs into memory, executes the program, and copies results to outputs. |
| Binary, hexadecimal and BCD numbers | A byte has 8 bits, a word 16 bits, a double word 32 bits. Hexadecimal is written `16#FF`. BCD stores one decimal digit per 4 bits. |
| Ladder logic basics | A graphical language of contacts (conditions) and coils (outputs) evolved from relay diagrams. |
| Fieldbus basics | A fieldbus links a controller with remote I/O over a serial or Ethernet cable. PROFIBUS DP and PROFINET IO are the two Siemens fieldbuses used with these CPUs. |
| Windows engineering PC | Classic STEP 7 runs on a Windows PC and connects to the CPU by MPI/PROFIBUS adapter or Ethernet. |

If any row is unfamiliar, learn it first. Everything below builds on these five ideas.

---

### Concept: What "Classic" Means

**Concrete first.** A packaging line has a conveyor, a start button, a stop button and a motor contactor. The controller is a CPU 315-2 PN/DP in a rack, with two signal modules and a remote ET 200M I/O station on PROFIBUS. The engineer opens SIMATIC Manager, configures the hardware in HW Config, writes a program in the LAD/STL/FBD editor, and downloads it to the CPU. Every part of this workflow is what "classic STEP 7" refers to.

**Principle.** Classic STEP 7 is defined by these characteristics:

1. **Absolute-addressed memory model.** Inputs, outputs, markers, timers, counters and data blocks live at fixed byte/bit addresses (for example `I 0.0`, `Q 4.1`, `MW 10`, `DB10.DBW4`). Symbols are a naming layer on top.
2. **Separate tools for separate jobs.** SIMATIC Manager (project), HW Config (hardware), NetPro (network and connections), the program editor, the symbol editor and PLCSIM are separate applications launched from one shell.
3. **Block-based structure.** Programs are made of Organization Blocks (OB), Functions (FC), Function Blocks (FB) and Data Blocks (DB), plus system blocks inside the CPU.
4. **Statement List (STL) as the native machine-level language,** with an accumulator and status-word model.

**Key Points**

- S7-300 is the compact, modular, mid-range family. S7-400 is the high-end family for large, fast or redundant systems.
- Both use the same engineering software and the same programming model. A well-written program for one is usually portable to the other with hardware reconfiguration. [Unverified] Portability depends on CPU capabilities, memory size and the specific system blocks used.
- Modern projects normally use TIA Portal with S7-1500. Classic skills remain relevant because many S7-300/400 installations are still in service and require maintenance, modification and migration.

---

### Software Environment

**Core package.** STEP 7 V5.x includes SIMATIC Manager, HW Config, NetPro, the LAD/STL/FBD editor, the Symbol Editor, diagnostics tools, and the Automation License Manager for license handling. [Unverified] The latest V5.5 service packs have specific Windows version requirements; check the release notes before choosing an engineering PC or virtual machine.

**Optional packages.**

| Package | Purpose |
| --- | --- |
| S7-SCL | Structured Control Language, a Pascal-like high-level text language |
| S7-GRAPH | Sequential function chart style language for step sequences |
| S7-HiGraph | State-graph language for state machines |
| CFC | Continuous Function Chart, graphical block interconnection (used in process control) |
| S7-PLCSIM | Software simulator of S7-300/400 CPUs |
| PDIAG / ProDiag-type tools | Process diagnostics |
| STEP 7 Safety (S7 F Systems) | Fail-safe programming for F-CPUs |

**Key tools inside SIMATIC Manager.**

| Tool | Function |
| --- | --- |
| HW Config | Arrange racks, modules and DP/PN stations; set module parameters and addresses |
| NetPro | Configure subnets and communication connections |
| LAD/STL/FBD editor | Write and monitor blocks |
| Symbol Editor | Maintain the symbol table (names for absolute addresses) |
| Monitor/Modify Variables (VAT) | Watch and change values online |
| Reference Data | Cross-references, address assignment, call structure |
| Diagnose Hardware / Module Information | Inspect CPU state, diagnostic buffer, module faults |
| Compare Blocks / Archive | Compare offline versus online programs; archive projects |

---

### Hardware Platforms

#### S7-300 rack layout

An S7-300 station is built on a DIN rail (the *mounting rail*) with a fixed slot order:

- **Slot 1:** power supply (PS 307), optional but usual.
- **Slot 2:** CPU.
- **Slot 3:** interface module (IM 360/361) for expansion racks, or a reserved empty slot.
- **Slots 4 to 11:** signal modules (SM), function modules (FM) and communication processors (CP), up to 8 modules per rack.

Up to three additional expansion racks can be connected through IM modules, giving a maximum of four racks. [Unverified] The rack and module limits depend on the CPU and IM combination.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 290" width="100%" role="img" aria-label="S7-300 rack layout (svg_diagram)">
<title>S7-300 Rack Layout (svg_diagram)</title>
<text x="480" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">S7-300 Rack Layout (svg_diagram)</text>
<rect x="20" y="50" width="920" height="140" rx="8" fill="#f7f7f7" stroke="#555555" />
<rect x="30" y="62" width="76" height="110" rx="5" fill="#fff4d6" stroke="#333333" />
<text x="68" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">PS 307</text>
<text x="68" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="10">power</text>
<rect x="112" y="62" width="76" height="110" rx="5" fill="#e6f7e6" stroke="#333333" />
<text x="150" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">CPU</text>
<text x="150" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="10">31x</text>
<rect x="194" y="62" width="76" height="110" rx="5" fill="#eeeeee" stroke="#333333" stroke-dasharray="5 3" />
<text x="232" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">IM</text>
<text x="232" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="10">optional</text>
<rect x="276" y="62" width="76" height="110" rx="5" fill="#e3f0ff" stroke="#333333" />
<text x="314" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">SM</text>
<rect x="358" y="62" width="76" height="110" rx="5" fill="#e3f0ff" stroke="#333333" />
<text x="396" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">SM</text>
<rect x="440" y="62" width="76" height="110" rx="5" fill="#e3f0ff" stroke="#333333" />
<text x="478" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">SM</text>
<rect x="522" y="62" width="76" height="110" rx="5" fill="#e3f0ff" stroke="#333333" />
<text x="560" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">SM</text>
<rect x="604" y="62" width="76" height="110" rx="5" fill="#e3f0ff" stroke="#333333" />
<text x="642" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">SM</text>
<rect x="686" y="62" width="76" height="110" rx="5" fill="#e3f0ff" stroke="#333333" />
<text x="724" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">SM</text>
<rect x="768" y="62" width="76" height="110" rx="5" fill="#e3f0ff" stroke="#333333" />
<text x="806" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">SM</text>
<rect x="850" y="62" width="76" height="110" rx="5" fill="#e3f0ff" stroke="#333333" />
<text x="888" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">SM</text>
<text x="68" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Slot 1</text>
<text x="150" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Slot 2</text>
<text x="232" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Slot 3</text>
<text x="314" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Slot 4</text>
<text x="396" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Slot 5</text>
<text x="478" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Slot 6</text>
<text x="560" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Slot 7</text>
<text x="642" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Slot 8</text>
<text x="724" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Slot 9</text>
<text x="806" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Slot 10</text>
<text x="888" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Slot 11</text>
<text x="480" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Default digital addresses: slot 4 = bytes 0-3, slot 5 = bytes 4-7, and so on (4 bytes per slot).</text>
<text x="480" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Default analog addresses: slot 4 = bytes 256-271, slot 5 = bytes 272-287, and so on (16 bytes per slot).</text>
</svg>

**Key Points**

- The default addresses are slot-based, and HW Config lets you override them. Always confirm actual addresses in HW Config rather than assuming the defaults.
- Slot 3 is reserved even when no IM is fitted, so the first signal module is always at slot 4.

#### S7-300 CPU families

| Group | Examples | Typical role |
| --- | --- | --- |
| Compact CPUs | CPU 312C, 313C, 314C-2 | CPU with integrated digital/analog I/O and counting functions |
| Standard CPUs | CPU 312, 314, 315-2 DP, 315-2 PN/DP | General machine control |
| High-end CPUs | CPU 317-2 PN/DP, CPU 319-3 PN/DP | Larger programs, faster execution, more communication connections |
| Technology and fail-safe variants | CPU 315T, CPU 31xF | Motion control, safety |

CPU designations such as "-2 DP" or "-2 PN/DP" indicate the integrated interfaces (MPI/DP, PROFINET). [Unverified] Specific CPU lists change as products are phased out.

#### S7-400 rack layout

The S7-400 uses larger, backplane-based racks.

| Rack type | Description |
| --- | --- |
| UR1, UR2 | Universal racks that can serve as the central rack or as an expansion rack |
| CR2, CR3 | Central racks |
| ER1, ER2 | Expansion racks |

An S7-400 central rack carries the power supply, one or more CPUs (multicomputing allows up to four CPUs in one rack), interface modules for expansion racks, signal modules, and CPs. A central rack can be extended with several expansion racks through IM 460/461 or IM 463 interface modules.

**S7-400 CPU families.**

| Group | Examples |
| --- | --- |
| Standard | CPU 412-x, 414-x, 416-x, 417-x |
| Redundant (H) | CPU 412-5H, 414-4H, 414-5H, 416-5H, 417-4H, 417-5H |
| Fail-safe (F, FH) | 414-xH F/FH and similar |

[Unverified] Exact CPU designations vary with generation; consult the current catalog or the lifecycle notice for the CPUs in your plant.

#### Memory structure

Both families separate memory into three regions:

| Memory | Contents | Notes |
| --- | --- | --- |
| Load memory | Complete program (blocks, configuration data) | Memory card based on the CPU: Micro Memory Card (MMC) for S7-300, RAM/FLASH memory card for S7-400 |
| Work memory | Executable code and data of blocks currently in use | RAM inside the CPU |
| System memory | Process images (I, Q), markers (M), timers (T), counters (C), local data (L) | Fixed areas, sized by CPU |

**Key Points**

- A memory card is required for operation in many S7-300 CPUs, because it holds the load memory. Removing it while powered can destroy data. [Unverified] Behavior differs by CPU.
- Retentive behavior (which markers, timers, counters and data blocks survive power loss or a restart) is configured in the CPU properties in HW Config.

---

### Hardware Configuration

**Example: Configure a station**

1. In SIMATIC Manager, create a new project and insert a SIMATIC 300 Station.
2. Open **Hardware** to start HW Config.
3. Choose the rail from the catalog and place it. Insert the PS in slot 1 and the CPU in slot 2.
4. Place signal modules in slots 4 and up. Select the exact order number (MLFB) from the catalog.
5. Double-click the CPU and set:
   - MPI, DP or PROFINET addresses and subnet,
   - cycle monitoring time and cycle load from communication,
   - startup behavior and retentive areas,
   - clock memory byte (for blinking bits) and protection level.
6. Double-click each module and set its parameters (input filter, diagnostics, measurement type for analog modules).
7. Add DP master/slave stations from the catalog (for example an ET 200M or ET 200S station) and assign DP addresses.
8. Save and compile. Download the configuration to the CPU while it is in STOP.

**Key Points**

- The configuration in HW Config must match the real hardware. A mismatch commonly triggers diagnostic interrupts (OB82) or module faults and often turns on the CPU's red SF LED.
- Compiling and downloading the hardware configuration does not download the program blocks, and vice versa. Both are separate parts of the load.
- **MPI** (Multi Point Interface) is the CPU's built-in programming interface. Its default address on a new CPU is typically 2, and each device on the subnet must have a unique address.
- **PROFIBUS DP** addresses range from 0 to 126, and unique addresses are needed within one DP subnet.

---

### Memory Model and Addressing

#### Address areas

| Area | Identifier | Meaning |
| --- | --- | --- |
| Inputs (process image) | `I` | Copy of input module states |
| Outputs (process image) | `Q` | Values to be written to output modules |
| Peripheral inputs/outputs | `PIB`, `PIW`, `PQB`, `PQW` | Direct access to modules, bypassing the process image |
| Markers (flags) | `M` | General-purpose memory bits |
| Timers | `T` | Timer cells |
| Counters | `C` | Counter cells |
| Data blocks | `DB`, `DBX/DBB/DBW/DBD` | Structured data storage |
| Local data (stack) | `L` | Temporary data valid only during one block call |

#### Address notation

| Size | Notation | Example |
| --- | --- | --- |
| Bit | `I x.y` | `I 0.0`, `Q 4.1`, `M 10.3` |
| Byte | `IB x` | `IB 0`, `MB 10` |
| Word (16 bit) | `IW x` | `IW 0`, `MW 10` |
| Double word (32 bit) | `ID x` | `ID 0`, `MD 10` |
| DB bit | `DBX x.y` | `DB10.DBX 0.0` |
| DB word | `DBW x` | `DB10.DBW 4` |

Word and double-word addresses use consecutive bytes with big-endian ordering, meaning the lowest byte address holds the most significant byte. A word `MW 10` occupies `MB 10` (high byte) and `MB 11` (low byte). `MW 10` and `MW 11` therefore overlap. This is a frequent source of bugs.

#### Data types

| Type | Size | Example literal |
| --- | --- | --- |
| BOOL | 1 bit | `TRUE` |
| BYTE | 8 bit | `B#16#7F` |
| WORD | 16 bit | `W#16#FFFF` |
| DWORD | 32 bit | `DW#16#0000FFFF` |
| INT | 16 bit signed | `-32768 ... 32767` |
| DINT | 32 bit signed | `L#100000` |
| REAL | 32 bit float | `1.5`, `1.0E3` |
| S5TIME | 16 bit | `S5T#5S`, `S5T#200MS` |
| TIME | 32 bit | `T#1H30M` |
| DATE, TOD, DT | various | `D#2026-11-10`, `TOD#12:00:00` |
| CHAR, STRING | 8 bit / variable | `'A'`, `'text'` |
| ARRAY, STRUCT, UDT | composite | user-defined |
| POINTER, ANY | 48 / 80 bit | `P#M 10.0`, `P#DB10.DBX0.0 BYTE 10` |

**Symbolic addressing.** The symbol table (Symbol Editor) maps names to absolute addresses. Example:

| Symbol | Address | Data type | Comment |
| --- | --- | --- | --- |
| Start_PB | I 0.0 | BOOL | Start pushbutton (normally open) |
| Stop_OK | I 0.1 | BOOL | Stop pushbutton wired normally closed; TRUE when healthy |
| Motor_Run | Q 4.0 | BOOL | Motor contactor |
| Analog_In_1 | PIW 256 | INT | Analog input at slot 4 (default address) |

---

### Program Organization

#### Block types

| Block | Role |
| --- | --- |
| OB (Organization Block) | Entry point called by the operating system. OB1 is the main cycle. |
| FC (Function) | Reusable code with parameters and no memory of its own |
| FB (Function Block) | Reusable code with its own memory, held in an instance data block |
| DB (Data Block) | Global data storage, or instance data for an FB |
| SFC / SFB | System functions and system function blocks already inside the CPU |
| UDT | User-defined data type template |

**Key Points**

- **FC versus FB.** A FC has no persistent memory, so values must be passed in and out by parameters or stored in global data. A FB stores its static variables in an instance DB, so it remembers state between calls (timers, edge memory, latches).
- **Multi-instance.** A FB can call other FBs and store their instance data inside its own instance DB, which reduces the number of separate DBs.

#### Organization blocks

| OB | Trigger | Default priority (approx.) |
| --- | --- | --- |
| OB1 | Free-running cycle | 1 |
| OB10 to OB17 | Time-of-day interrupts | 2 |
| OB20 to OB23 | Time-delay interrupts | 3 |
| OB30 to OB38 | Cyclic interrupts (OB35 default 100 ms) | 7 to 15 |
| OB40 to OB47 | Hardware interrupts from modules | 16 to 23 |
| OB80 | Time error (for example cycle overrun) | 26 |
| OB81 | Power supply fault | 26 |
| OB82 | Diagnostic interrupt | 26 |
| OB83 | Module insert/remove (S7-400) | 26 |
| OB85 | Program cycle error, I/O access error in process image update | 26 |
| OB86 | Rack or DP/PN station failure | 26 |
| OB100 | Warm restart | 27 |
| OB101, OB102 | Hot restart, cold restart (S7-400 only, CPU dependent) | 27 |
| OB121 | Programming error (synchronous) | priority of the interrupted block |
| OB122 | I/O access error (synchronous) | priority of the interrupted block |

[Unverified] Which OBs exist, and their priorities, depend on the CPU. Many S7-300 CPUs provide only a subset (for example, OB35 as the sole cyclic interrupt), and S7-400 priorities can be reconfigured.

**Key Points**

- A higher-priority OB interrupts a lower-priority one. Interrupted code resumes after the higher-priority OB finishes.
- If an asynchronous error occurs (for example OB80, OB82 or OB86 conditions) and the matching OB is not present in the program, the CPU typically goes to STOP. This is a standard behavior, but the exact set of errors that force STOP is CPU dependent.
- Each OB has a **start information** area at the start of its temporary (L) data. It describes the event that triggered the OB, such as the failed module address in OB82 or the failed station in OB86. Diagnostic OBs use it to decide the response.

---

### Scan Cycle and Startup

#### Cyclic execution

```mermaid
flowchart TD
    A["Startup OB100 or OB102 completes"] --> B["Operating system writes process image of outputs to modules"]
    B --> C["Operating system reads inputs into process image of inputs"]
    C --> D["Execute OB1 and all called blocks"]
    D --> E["Operating system tasks and communication handling"]
    E --> B
    D -. "Interrupt event" .-> F["Higher-priority OB runs"]
    F -. "Returns" .-> D
```

The process image is a snapshot taken once per cycle, so within one cycle every read of `I 0.0` returns the same value even if the field input changes. Direct peripheral access (`PIW`, `PQW`, `L PIB`) reads or writes the module itself and bypasses the process image.

**Cycle time.** The cycle time is approximately:

$$T_{cycle} = T_{PII} + T_{prog} + T_{PIQ} + T_{OS}$$

where $T_{PII}$ is the input image update time, $T_{prog}$ is the user program execution time including interrupts, $T_{PIQ}$ is the output image update time and $T_{OS}$ is operating system and communication overhead.

**Cycle monitoring.** The CPU monitors the maximum cycle time, set in the CPU properties, with a default commonly of 150 ms on S7-300. If the cycle exceeds the monitoring time, OB80 is called. If OB80 is missing, or if it is called again because the overrun persists, the CPU goes to STOP.

**Response time.** A worst-case estimate for an input-to-output reaction is:

$$T_{resp,max} \approx 2 \cdot T_{cycle} + T_{in,delay} + T_{out,delay} + T_{bus}$$

[Inference] This is a common simplified model rather than a Siemens-published formula. Use the formulas in the CPU manual for design calculations, because they account for interrupts, communication load and bus timing.

#### Startup

When a CPU switches from STOP to RUN (or powers on), it runs a startup OB before starting the cyclic program:

| Startup type | OB | Behavior |
| --- | --- | --- |
| Warm restart | OB100 | Non-retentive memory is reset, retentive memory is kept. Available on both families. |
| Hot restart | OB101 | Execution resumes where it stopped. S7-400 only, CPU dependent. |
| Cold restart | OB102 | All memory areas are initialized. S7-400 only, CPU dependent. |

S7-300 CPUs support only the warm restart. Use OB100 to initialize data, reset sequences and set safe initial states.

---

### Programming Languages

#### Language overview

| Language | Style | Typical use |
| --- | --- | --- |
| LAD (Ladder) | Graphical contacts and coils | Discrete logic, familiar to electricians |
| FBD (Function Block Diagram) | Graphical logic gates | Boolean and arithmetic data flow |
| STL (Statement List) | Text, assembler-like | Compact code, indirect addressing, complete instruction set |
| SCL (optional) | Structured text | Algorithms, loops, calculations |
| S7-GRAPH (optional) | Step chains | Sequential processes |

Any LAD or FBD block can be viewed as STL, but not every STL block can be shown graphically.

#### STL model: accumulators and the status word

STL works through registers inside the CPU:

- **ACCU1 and ACCU2** are accumulators (S7-400 also has ACCU3 and ACCU4). `L` (load) pushes a value into ACCU1 and moves the previous ACCU1 value into ACCU2. `T` (transfer) writes ACCU1 to a destination.
- **Status word** bits describe the result of the last operation.

| Status bit | Name | Meaning |
| --- | --- | --- |
| RLO | Result of logic operation | The running Boolean result |
| STA | Status | Value of the addressed bit |
| OR | OR | Pending AND-before-OR |
| OV, OS | Overflow, stored overflow | Arithmetic overflow indicators |
| CC0, CC1 | Condition codes | Comparison and arithmetic result flags |
| BR | Binary result | Used to carry an enable output out of a block |
| FC | First check | Marks the start of a new logic string |

**Example: Motor start/stop with self-holding (STL)**

```stl
      A(
      O     "Start_PB"          // I 0.0
      O     "Motor_Run"         // Q 4.0, self-holding contact
      )
      A     "Stop_OK"           // I 0.1, NC stop button is TRUE when healthy
      =     "Motor_Run"         // Q 4.0
```

**Output**

| Start_PB | Stop_OK | Motor_Run (before) | Motor_Run (after) |
| --- | --- | --- | --- |
| 1 | 1 | 0 | 1 |
| 0 | 1 | 1 | 1 (held) |
| 0 | 0 | 1 | 0 (stopped) |
| 0 | 0 or broken wire | 0 | 0 |

The stop button is wired normally closed so a wire break stops the motor. This is an ordinary design practice for non-safety stop functions. Emergency stops need a certified safety function and are outside the scope of a standard program.

**Example: On-delay timer (STL)**

```stl
      A     "Start_PB"
      L     S5T#5S              // preset time, S5TIME format
      SD    T 1                 // on-delay timer 1
      A     T 1                 // timer output
      =     "Alarm_Lamp"
```

S5 timers have five types: `SP` (pulse), `SE` (extended pulse), `SD` (on-delay), `SS` (retentive on-delay), `SA` (off-delay). The S5TIME format is a 3-digit BCD value plus a time base. Its maximum range is about 2 hours 46 minutes. For longer times use the IEC timers (such as `SFB4` TON) or counters.

**Example: Counter (STL)**

```stl
      A     "Part_Sensor"
      CU    C 1                 // count up
      A     "Reset_PB"
      R     C 1
      L     C 1                 // current count in BCD-coded form
      T     MW 20
      L     C 1
      L     100
      >=I
      =     "Batch_Full"
```

`L C 1` loads the count as a binary number and `LC C 1` loads it in BCD. [Unverified] Always confirm which form a given instruction produces, because mixing BCD and binary values is a classic source of wrong values.

---

### Worked Example: Conveyor Control

**Requirement.** A conveyor motor starts on a start pushbutton and stops on a stop pushbutton or a motor-protection fault. A belt-speed analog signal (0 to 10 V, representing 0 to 2.0 m/s) must be scaled to engineering units and displayed. The motor logic should be reusable for several conveyors.

**Hardware.** CPU 315-2 PN/DP, SM 321 (digital input) at slot 4, SM 322 (digital output) at slot 5, SM 331 (analog input) at slot 6.

[Unverified] Default addresses for this layout would normally be: digital input bytes 0 to 3, digital output bytes 4 to 7, analog input starting at byte 256 + 2 × 16 = 288. Verify in HW Config.

**Step 1: Analog scaling function (SCL).** S7 analog modules return a 16-bit integer in which the nominal range typically corresponds to 0 to 27648 counts. The scaling relationship is:

$$ENG = \frac{RAW}{27648}\,(HI\_LIM - LO\_LIM) + LO\_LIM$$

```scl
FUNCTION FC100 : VOID
TITLE = 'Scale analog input to engineering units'
VAR_INPUT
  RAW    : INT;        // module raw value
  LO_LIM : REAL;       // engineering value at 0 counts
  HI_LIM : REAL;       // engineering value at 27648 counts
END_VAR
VAR_OUTPUT
  ENG    : REAL;
END_VAR
BEGIN
  ENG := (INT_TO_REAL(RAW) / 27648.0) * (HI_LIM - LO_LIM) + LO_LIM;
END_FUNCTION
```

The standard library also provides `FC105 SCALE` and `FC106 UNSCALE`, which add range checking and error outputs. Prefer them where available.

**Step 2: Reusable motor function block (SCL).**

```scl
FUNCTION_BLOCK FB10
TITLE = 'Motor start/stop with fault latch'
VAR_INPUT
  Start   : BOOL;
  Stop_OK : BOOL;      // TRUE when the NC stop circuit is healthy
  Prot_OK : BOOL;      // TRUE when motor protection is healthy
END_VAR
VAR_OUTPUT
  Run     : BOOL;
  Fault   : BOOL;
END_VAR
VAR
  Run_Latch : BOOL;    // static memory kept in the instance DB
END_VAR
BEGIN
  Fault := NOT Prot_OK;
  Run_Latch := (Start OR Run_Latch) AND Stop_OK AND Prot_OK;
  Run := Run_Latch;
END_FUNCTION_BLOCK
```

**Step 3: Instance data block.** Create `DB10` as an instance DB of `FB10`, and name it `Conv1_Motor`.

**Step 4: Call both blocks from OB1 (STL).**

```stl
      CALL  FB 10, DB 10
       Start   := "Start_PB"
       Stop_OK := "Stop_OK"
       Prot_OK := "Motor_Prot_OK"
       Run     := "Motor_Run"
       Fault   := "Motor_Fault"

      CALL  FC 100
       RAW     := PIW 288
       LO_LIM  := 0.0
       HI_LIM  := 2.0
       ENG     := MD 30
```

`PIW 288` reads the analog module directly from the peripheral area, and `MD 30` stores the result as a REAL.

**Key Points**

- One FB with different instance DBs controls any number of identical motors (Conv1, Conv2 and so on).
- The FB keeps its latch in the instance DB, so the logic remembers its state between scans without using fixed markers.
- Programming-error protection: when a block is reusable, avoid absolute addresses inside it and pass everything in through parameters.

**Step 5: Download and test.**

1. Set the PG/PC interface (Set PG/PC Interface) to the connection you use, such as MPI adapter or Industrial Ethernet.
2. Compile the hardware configuration and the blocks, then download with the CPU in STOP.
3. Switch the CPU to RUN. Monitor the blocks online.
4. Use a variable table to observe `I 0.0`, `Q 4.0` and `MD 30`.
5. Test with PLCSIM first when possible, then on hardware with the machine in a safe state.

---

### Data Blocks and Indirect Addressing

**Global DB access.**

```stl
      OPN   DB 20               // open DB20 as the shared DB
      L     DBW 4               // load word at byte 4
      T     MW 40
```

Alternatively use the fully qualified form `L DB20.DBW 4`. The `OPN` instruction opens a DB into the DB register. A later `OPN` or a block call can change which DB is open, so mistakes here cause reads from the wrong DB.

**Indirect addressing with an address register.** The CPU has two address registers, AR1 and AR2, that hold area-internal pointers.

**Example: Sum 10 consecutive INT values in DB20 (STL)**

```stl
// Block interface: TEMP variables  Count : INT,  Sum : INT
      OPN   DB 20
      LAR1  P#0.0               // AR1 points to byte 0
      L     0
      T     #Sum
      L     10                  // number of elements
NEXT: T     #Count
      L     DBW [AR1,P#0.0]     // element at the AR1 address
      L     #Sum
      +I
      T     #Sum
      +AR1  P#2.0               // advance AR1 by 2 bytes (one INT)
      L     #Count
      LOOP  NEXT                // decrement ACCU1, jump while not zero
```

**Key Points**

- `P#` denotes a pointer constant. A pointer holds a byte address and a bit number, for example `P#10.3`.
- `+I` is 16-bit integer addition and does not protect against overflow on its own. Check `OV` where overflow is possible.
- SCL offers arrays with loops, which are easier to read for this kind of task. STL is useful when you need to read or maintain existing code.
- The ANY pointer (80 bits) describes a data area (type, repetition count, DB number, address) and is used to pass variable-sized areas to system functions such as `SFC20 BLKMOV`.

---

### System Functions and Standard Library

#### Common system functions

| SFC/SFB | Name | Purpose |
| --- | --- | --- |
| SFC1 | READ_CLK | Read the CPU clock |
| SFC20 | BLKMOV | Copy a memory area |
| SFC21 | FILL | Fill a memory area |
| SFC24 | TEST_DB | Check whether a DB exists and its length |
| SFC46 | STP | Switch the CPU to STOP |
| SFC6 | RD_SINFO | Read OB start information |
| SFC13 | DPNRM_DG | Read DP slave diagnostics |
| SFC14, SFC15 | DPRD_DAT, DPWR_DAT | Consistent read/write of DP data longer than 4 bytes |
| SFC51 | RDSYSST | Read system status lists |
| SFC35 | MP_ALM | Trigger multiprocessor interrupt (S7-400) |
| SFB4, 3, 5 | TON, TP, TOF... | IEC timers (check availability on the CPU) |

[Unverified] SFC and SFB availability and numbers vary with the CPU. Look at the block folder of your CPU (the "System Blocks" in the offline project) to see what exists.

#### Standard Library

STEP 7 ships with libraries including:

- **Standard Library:** IEC function blocks, S5-S7 converting blocks, TI-S7 converting blocks, PID Control blocks, communication blocks, organization blocks.
- **PID control:** `FB41 CONT_C` (continuous controller), `FB42 CONT_S` (step controller) and `FB43 PULSEGEN` (pulse generation). Call a PID block from a cyclic interrupt OB such as OB35, and set its sample time parameter equal to the OB's cycle time, otherwise the integral and derivative terms are wrong.

---

### Interrupts and Error Handling

**Cyclic interrupt example.** OB35 runs every 100 ms by default. Use it for PID loops and time-critical filtering that must not depend on the variable OB1 cycle time. Configure the interval in the CPU properties on the Cyclic Interrupts tab.

**Diagnostic and failure OBs.**

| OB | Typical cause | Typical response |
| --- | --- | --- |
| OB80 | Cycle time exceeded | Reduce load; log the event |
| OB82 | Module diagnostic (wire break, short circuit) | Read start info, flag the module, alarm |
| OB85 | I/O access error during process image update | Set an error flag; check the module and wiring |
| OB86 | DP/PN station or rack failure | Mark the station failed, switch the process to a safe state |
| OB121 | Programming error (for example, DB does not exist, BCD error) | Correct the program |
| OB122 | I/O access error during direct peripheral access | Check module presence and address |

**Key Points**

- Including empty OB82/OB85/OB86 blocks keeps the CPU in RUN for those faults, but it hides problems. A better practice is to put diagnostic logic in them that sets alarms and records the faulty address from the start information.
- Synchronous errors (OB121, OB122) occur inside the block that caused them. Asynchronous errors (OB80 to OB87) are triggered by events unrelated to the current instruction.
- Interrupt OBs have their own local data (L stack). Deeply nested calls and large temp areas can exhaust it, causing a stack error. [Unverified] The L stack size depends on the CPU.

---

### Communication

#### Interfaces

| Interface | Typical speed | Use |
| --- | --- | --- |
| MPI | 187.5 kbit/s by default (higher on some CPUs) | Programming, HMI, small networks, global data |
| PROFIBUS DP | 9.6 kbit/s to 12 Mbit/s | Remote I/O, drives, field devices |
| PROFINET IO | 100 Mbit/s Ethernet | Remote I/O, controller-to-controller, supervision (CPUs with a PN interface) |
| Industrial Ethernet via CP | 10/100 Mbit/s | Plant networks (CP 343-1, CP 443-1) for CPUs without a PN interface |

#### DP master/slave basics

The CPU acts as the DP master. Each slave (for example, an ET 200M with a set of signal modules) receives a unique DP address. Its I/O is mapped into the master's address space and appears as `I`/`Q`/`PIW`/`PQW` addresses. Device description files (GSD) integrate third-party slaves in HW Config.

#### S7 communication

S7 communication uses connections configured in NetPro and function blocks such as `GET`/`PUT` (one-sided read and write, only the initiating CPU needs a block) and `BSEND`/`BRCV` or `USEND`/`URCV` (two-sided exchange with both CPUs calling a block). On S7-300 these are FBs in the library, while on S7-400 they are SFBs in the CPU. [Unverified] Block numbers (for example `FB14` GET and `FB15` PUT on S7-300, `SFB14` and `SFB15` on S7-400) vary by CPU.

For open communication (TCP, ISO-on-TCP, UDP) with CPUs that have a PN interface, use the open user communication blocks (for example `TCON`, `TSEND`, `TRCV`, `TDISCON`). [Unverified] Check the block numbers for your CPU in the Standard Library.

**Key Points**

- Only the initiating side needs program blocks for `GET`/`PUT`, but the target data must be accessible. Data blocks with symbolic or optimized access settings from newer platforms are not a factor in classic STEP 7, so plain absolute addresses are used.
- Each CPU supports a limited number of simultaneous connections. Plan the connection resources, especially for HMI, programming devices and communication partners.

---

### S7-400 Specifics

**Multicomputing.** Several CPUs in one rack execute their programs in parallel and share the backplane. Each CPU has its own program, and `SFC35 MP_ALM` can trigger a synchronized interrupt on all of them.

**Redundant H-systems.** An S7-400H consists of two identical subsystems, each with a CPU and its own power supply, connected by synchronization modules and fiber-optic cables. Both CPUs run the program in lockstep, and if one fails the other takes over without interrupting the process. Remote I/O is usually connected to both subsystems through redundant DP or switched ET 200M (ET 200M with redundant IM 153-2). [Unverified] Details of redundancy, synchronization and switchover timing vary by CPU and are described in the S7-400H manual.

**Fail-safe variants.** F-CPUs run a certified safety program alongside the standard program, using fail-safe I/O and the PROFIsafe protocol.

**Restart types.** S7-400 CPUs may support OB100, OB101 and OB102, depending on the CPU.

---

### Diagnostics and Troubleshooting

#### CPU LEDs

| LED | Typical meaning |
| --- | --- |
| SF | System fault. Look in the diagnostic buffer. |
| BF / BF1 / BF2 | Bus fault on DP/PN interface |
| DC5V | Internal 5 V supply status |
| FRCE | Force job active |
| RUN | CPU in RUN |
| STOP | CPU in STOP |

#### Diagnostic buffer

Open the CPU online and read **Module Information > Diagnostic Buffer**. Each entry shows a time stamp, an event and the OB or block that was involved. The sequence of entries before the CPU switched to STOP is the main clue for diagnosing it.

#### Troubleshooting table

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| CPU in STOP, SF on | Missing OB for an asynchronous error; programming error; cycle-time overrun | Read the diagnostic buffer; look for OB80, OB82, OB85, OB86, OB121 or OB122 events |
| BF LED on | DP cable or termination problem; slave addressed wrongly; slave powered off | Check the cable, bus terminators and DP address of each slave |
| Cannot go online | Wrong PG/PC interface; MPI address clash; CPU protection level | Verify Set PG/PC Interface and the MPI address; check the protection password |
| Outputs not changing though the program looks correct | Output also written elsewhere; CPU in STOP; output module not configured | Use the cross-reference to find all writes to the address; check module configuration |
| Random wrong values | MW/MB overlap; BCD/binary confusion; wrong DB open | Review the address assignment in Reference Data; check `OPN DB` usage |
| Download fails | Memory too small; block protection or CPU password | Check the load memory capacity; unlock the CPU |
| Analog value always 0 or 7FFF | Wire break, wrong measuring-range jumper or parameter | Check the module parameters in HW Config and the physical range setting |

#### Memory reset (MRES)

A memory reset clears the CPU's work memory and its stored program, leaving the CPU in a defined initial state. On S7-300 CPUs with a mode selector, the general procedure is to set the selector to MRES, wait for the STOP LED to flash, release it back to STOP, and repeat the switch to MRES within a short time to confirm. [Unverified] The exact sequence, the LED flash patterns and what happens to the load memory content on the memory card differ per CPU, so follow the operating instructions of your CPU.

#### Monitoring and forcing

- **Monitor/Modify Variables** shows and changes values online.
- **Force** writes a value to an address permanently until the force is removed. [Unverified] Forcing support and behavior varies by CPU. Treat forcing as a maintenance tool with safety implications. A forced output can ignore the program logic entirely.

---

### Maintenance, Lifecycle and Migration

#### Classic STEP 7 compared with TIA Portal

| Aspect | Classic STEP 7 V5.x | TIA Portal |
| --- | --- | --- |
| Project environment | SIMATIC Manager plus separate tools | One integrated environment |
| Hardware configuration | HW Config | Device view |
| Variable names | Symbol table separate from absolute addresses | PLC tags, symbolic by default |
| Data block access | Absolute addressing only | Optimized access available on newer CPUs |
| Target CPUs | S7-300, S7-400 | S7-1200, S7-1500, and in many versions S7-300/400 as well |
| Languages | LAD, FBD, STL, plus optional packages | LAD, FBD, STL (S7-1500), SCL, GRAPH |

[Unverified] Which TIA Portal versions can still program S7-300/400 CPUs, and how far each supports them, depends on the version. Check the TIA Portal release notes.

#### Migration considerations

1. **Archive and document the existing project.** Include the hardware configuration, the program and the network configuration.
2. **Decide whether to upgrade or to keep operating.** Replacing only the engineering environment while keeping S7-300/400 hardware is different from replacing the CPU.
3. **Use the migration tooling.** TIA Portal can import classic STEP 7 projects. [Unverified] The conversion is not always complete, so review SFCs, SFBs, special modules, communication connections, and optional-package content such as S7-GRAPH after import.
4. **Plan for differences.** Absolute-addressing code that relies on overlapping markers or pointer arithmetic can behave differently or need redesign on newer platforms.
5. **Test on a simulator or a spare system** before the plant change.

---

### Best Practices and Common Pitfalls

**Best practices**

- Use symbolic names with a consistent naming scheme, and keep comments on every network.
- Write reusable FBs with instance DBs for repeated equipment. Avoid absolute addresses inside them.
- Reserve address ranges (for example `MB 0` to `MB 9` for clock memory and system flags) and document the marker map.
- Provide OB80, OB82, OB85, OB86, OB121 and OB122 deliberately, with diagnostic logic and alarms.
- Initialize data and outputs in OB100.
- Wire stop and protection signals so that a broken wire produces a stop (normally closed contacts).
- Keep archives and an offline project that exactly matches what is running in the CPU. Use block comparison before every change.
- Protect programs and CPUs with passwords and appropriate protection levels.

**Common pitfalls**

- Writing to the same output or marker from several places, so that the last write in the cycle wins.
- Overlapping `MW`, `MD` and `MB` addresses.
- Mixing BCD and binary values in timers, counters and arithmetic.
- Leaving empty or missing diagnostic OBs, which causes unexpected STOP or hides faults.
- Using direct peripheral access (`PIW`) for some signals and process-image access for others in the same logic, producing inconsistent snapshots.
- Using a PID block in OB1 instead of a cyclic interrupt OB.
- Assuming default I/O addresses without checking HW Config.
- Downloading a changed program without keeping an archive of the previous version.

---

### Checkpoints

Answer these before moving on.

1. Why does `MW 10` conflict with `MW 11`?
2. What is the difference between an FC and an FB, and when would you choose an FB?
3. Which slot holds the CPU in an S7-300 rack, and which slot holds the first signal module?
4. What does the CPU do when the cycle monitoring time is exceeded and OB80 is missing?
5. Why should a PID block be called from OB35 rather than OB1?
6. Why is a stop button usually wired normally closed in a standard (non-safety) start/stop circuit?

**Checkpoint Answers**

1. A word at `MW 10` occupies bytes 10 and 11, and a word at `MW 11` occupies bytes 11 and 12. They share byte 11, so writing one changes part of the other.
2. A FC has no memory of its own, while an FB keeps static data in an instance DB. Choose an FB when logic must remember state between calls (latches, timers, edge detection) or when you need several independent copies of the same logic.
3. The CPU is in slot 2, and the first signal module is in slot 4. Slot 3 is reserved for an interface module.
4. The CPU goes to STOP, because an unhandled time error stops the CPU.
5. OB35 runs at a fixed interval, so the PID sample time is constant. The OB1 cycle time varies, which makes the integral and derivative terms inaccurate.
6. A broken wire or a power loss opens the circuit and produces a stop signal, so the failure results in a stop instead of an undetected inability to stop.

---

**Conclusion**

Classic STEP 7 with S7-300 and S7-400 CPUs combines a modular hardware platform, an absolute-addressed memory model, a block-structured program driven by organization blocks, and a set of separate engineering tools in SIMATIC Manager. Working effectively with these systems means understanding the scan cycle and process image, the address and data-type rules, the OB priority and error-handling structure, and the differences between FCs, FBs and DBs. These skills support maintaining the large installed base of S7-300/400 systems and planning their migration to newer platforms.

**Related Topics**

- PROFIBUS DP network design, GSD files and DP diagnostics
- PROFINET IO configuration for S7-300/400 CPUs and CP modules
- S7-GRAPH and S7-SCL programming
- PID control with FB41 CONT_C and loop tuning
- S7-400H redundancy: synchronization, switchover and redundant I/O
- S7-300/400 F-CPUs and STEP 7 Safety
- HMI connection (WinCC, WinCC flexible) to S7-300/400 over MPI, PROFIBUS and Ethernet
- Program archiving, version control and block comparison in classic projects
- Migration from classic STEP 7 to TIA Portal and S7-1500
## Cross Platform Concept Mapping


### Overview

Every PLC vendor builds on the same core ideas: a cyclic execution engine, discrete and analog I/O, retentive memory, timers and counters, structured programs, and industrial networks. Each vendor names, scopes, and addresses these ideas differently. **Cross platform concept mapping** is the discipline of building a translation table between those vendor-specific realizations, so that logic, data, and architecture can be understood, migrated, or integrated across platforms.

This reference covers five ecosystem families:

| Vendor | Representative Families | Engineering Software | Native Programming Style |
| --- | --- | --- | --- |
| Siemens | S7-1200, S7-1500 (also legacy S7-300/400) | TIA Portal (STEP 7) | Symbolic, block-oriented, IEC-style |
| Rockwell Automation (Allen-Bradley) | ControlLogix, CompactLogix | Studio 5000 Logix Designer | Tag-based, task/program/routine |
| Mitsubishi Electric | MELSEC iQ-R, iQ-F (FX5), legacy Q/L/FX | GX Works3 (GX Works2 for legacy) | Device-based (X, Y, M, D) plus labels |
| Omron | NJ/NX (Sysmac), CJ/CP/CS | Sysmac Studio, CX-Programmer | Variable-based (NJ/NX), memory-area-based (CJ/CP) |
| Schneider Electric | Modicon M340/M580, M241/M251/M262 | Control Expert (formerly Unity Pro), EcoStruxure Machine Expert | Hybrid %-addressing plus symbols (M340/M580), CODESYS-based IEC (Machine Expert) |

**Refresher: IEC 61131-3.** This international standard defines PLC programming languages (Ladder Diagram, Function Block Diagram, Structured Text, Sequential Function Chart, and the deprecated Instruction List), the program organization units (Program, Function, Function Block), and the elementary data types. It is the strongest common denominator across vendors. The mapping approach below uses it as a neutral intermediate layer.

**Refresher: scan cycle.** A PLC repeatedly reads inputs, executes the program, writes outputs, and services communications. This cyclic behavior is the basis for nearly every cross-platform timing and logic equivalence question.

**Key Points**

- Concept mapping is a translation of semantics, not just syntax. The same ladder rung can behave differently across platforms because of scan, I/O update, or retention rules.
- A neutral intermediate model (IEC 61131-3 concepts) reduces an N-by-N mapping problem to N mappings to a common layer.
- The highest-risk mismatches are usually data representation (BCD, word order, string layout), execution model (tasks, I/O refresh), and timer or counter semantics.
- Vendor behavior varies by CPU family, firmware, and software version. Always verify against the specific manual for the target hardware.

### Layered Mapping Model

The recommended approach is to describe a control system in five layers and map each layer independently.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 470" width="860" height="470" role="img" aria-labelledby="t1">
<title id="t1">Cross Platform Concept Mapping Common Layer Model (svg_diagram)</title>
<rect x="0" y="0" width="860" height="470" fill="#ffffff" />
<text x="430" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Cross Platform Concept Mapping (svg_diagram)</text>
<rect x="270" y="170" width="320" height="120" rx="14" fill="#e8f0fe" stroke="#1a56db" stroke-width="2" />
<text x="430" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#0b2a6f">Common Concept Layer</text>
<text x="430" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0b2a6f">IEC 61131-3 neutral model</text>
<text x="430" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0b2a6f">Task · POU · Variable · Data Type</text>
<text x="430" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0b2a6f">I/O · Network · Diagnostics</text>
<line x1="270" y1="190" x2="190" y2="110" stroke="#555555" stroke-width="1.5" />
<line x1="430" y1="170" x2="430" y2="110" stroke="#555555" stroke-width="1.5" />
<line x1="590" y1="190" x2="670" y2="110" stroke="#555555" stroke-width="1.5" />
<line x1="300" y1="290" x2="250" y2="350" stroke="#555555" stroke-width="1.5" />
<line x1="560" y1="290" x2="610" y2="350" stroke="#555555" stroke-width="1.5" />
<rect x="80" y="60" width="220" height="50" rx="8" fill="#fff4e5" stroke="#b45309" stroke-width="1.5" />
<text x="190" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#5a2d05">Siemens</text>
<text x="190" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#5a2d05">OB / FC / FB / DB</text>
<rect x="320" y="60" width="220" height="50" rx="8" fill="#fff4e5" stroke="#b45309" stroke-width="1.5" />
<text x="430" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#5a2d05">Rockwell</text>
<text x="430" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#5a2d05">Task / Program / Routine / Tag</text>
<rect x="560" y="60" width="220" height="50" rx="8" fill="#fff4e5" stroke="#b45309" stroke-width="1.5" />
<text x="670" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#5a2d05">Mitsubishi</text>
<text x="670" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#5a2d05">Device X/Y/M/D + Labels</text>
<rect x="140" y="350" width="220" height="50" rx="8" fill="#fff4e5" stroke="#b45309" stroke-width="1.5" />
<text x="250" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#5a2d05">Omron</text>
<text x="250" y="390" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#5a2d05">Sysmac Variables / CIO-D Areas</text>
<rect x="500" y="350" width="220" height="50" rx="8" fill="#fff4e5" stroke="#b45309" stroke-width="1.5" />
<text x="610" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#5a2d05">Schneider</text>
<text x="610" y="390" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#5a2d05">%I / %Q / %MW + DFB / POU</text>
<text x="430" y="445" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Each vendor maps to the common layer instead of to every other vendor.</text>
</svg>

The five layers to map are:

1. **Hardware and I/O architecture**: CPU, backplane, remote I/O, power.
2. **Memory and data model**: addressing, data types, retention.
3. **Program model**: tasks, program units, languages, instructions.
4. **Runtime semantics**: scan cycle, I/O update, timers, edge detection, startup behavior.
5. **Connectivity and services**: fieldbus, peer data exchange, motion, safety, diagnostics.

### Hardware and I/O Architecture Mapping

| Concept | Siemens | Rockwell | Mitsubishi | Omron | Schneider |
| --- | --- | --- | --- | --- | --- |
| Controller | CPU (e.g., CPU 1516-3 PN/DP) | Controller (e.g., 1756-L8x, 5069-L3x) | CPU module (iR-R, iQ-F CPU) | CPU Unit (NX/NJ, CJ2) | CPU (BMXP34, BMEP58, TM241/TM251) |
| Local expansion | Signal modules on a rail (S7-1500 backplane bus) | 1756 chassis or 5069 compact I/O | Main base unit plus extension base units; iQ-F extension modules | CPU rack and expansion racks (CJ); NX bus units (NX) | BMX racks (M340/M580); TM3 expansion modules (M241) |
| Distributed I/O | ET 200SP, ET 200MP over PROFINET | POINT I/O, FLEX I/O, Armor Block over EtherNet/IP | CC-Link IE Field remote I/O | NX I/O via EtherCAT coupler | Modicon X80 drops, STB, TM5 / TM7 islands |
| Preferred I/O network | PROFINET | EtherNet/IP | CC-Link IE Field / TSN | EtherCAT | Modbus TCP, EtherNet/IP (M580 DIO/RIO) |
| Configuration location | Device configuration (hardware catalog) | I/O Configuration tree | Module Configuration (Navigation window) | I/O Map and EtherCAT Configuration (NJ/NX) | Hardware Configuration / DTM or Device Tree |

**Concept:** Distributed I/O means I/O modules located away from the CPU and linked by a fieldbus. Its mapping question is always the same: which protocol carries cyclic I/O data, and how does the CPU address it?

### Memory and Addressing Mapping

Three addressing philosophies exist, and a platform may combine more than one:

- **Absolute or device addressing:** fixed memory areas with a letter prefix (e.g., `X0`, `D100`, `%MW10`).
- **Symbolic or tag-based addressing:** user-named variables resolved by the compiler (e.g., `Motor_Run`).
- **Hybrid:** a symbolic name bound to an address, or the compiler automatically placing variables.

#### Address Area Equivalents

| Function | Siemens | Rockwell | Mitsubishi (iQ-R / iQ-F) | Omron CJ/CP | Omron NJ/NX | Schneider M340/M580 | Schneider M241 / CODESYS-style |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Physical input bit | `%I0.0` | `Local:1:I.Data.0` (or alias tag) | `X0` | `0.00` (CIO area) | Variable bound to I/O port | `%I0.1.0` (topological) | `%IX0.0` |
| Physical output bit | `%Q0.0` | `Local:2:O.Data.0` | `Y0` | `100.00` (CIO area) | Variable bound to I/O port | `%Q0.2.0` | `%QX0.0` |
| Internal bit | `%M0.0`, DB bool | BOOL tag | `M0` | `W0.00` (Work area) | BOOL variable | `%M0` | `%MX0.0` |
| Latched or retentive bit | Retain attribute | Tag values retained by controller memory (see retention note) | `L0` (latch relay) | `H0.00` (Holding area) | Variable with Retain attribute | `%M` in retentive range | Persistent or retain variables |
| 16-bit register | `%MW0`, DB Word | INT tag | `D0` | `D0` (Data Memory) | INT or WORD variable | `%MW0` | `%MW0` |
| 32-bit register | `%MD0`, DB DWord | DINT tag | `D0` + `D1` (two words) or labelled double word | `D0` + `D1` (two words) | DINT variable | `%MD0` (overlaps `%MW0` and `%MW1`) | `%MD0` |
| Floating point | `%MD`, Real | REAL tag | Float labels, `E`-instructions | Two-word real (CJ) | REAL variable | `%MF0` | `%MD0` (typed REAL via AT) |
| Constants | Constants in tag table | Constant attribute | Constant values / labels | `#` prefix literals | Constant attribute | `%KW0` | Constant VAR |
| System status | System memory bits | S: status file / GSV | `SM` (special relay), `SD` (special register) | `A` Auxiliary Area | System-defined variables (`_Sys...`, `P_...`) | `%S`, `%SW` | System library variables |

**Note on radix:** Mitsubishi MELSEC iQ-R/Q/L devices such as `X` and `Y` use hexadecimal numbering, while MELSEC iQ-F (FX) uses octal numbering for `X` and `Y`. Mixing these up silently produces wrong I/O mapping.

**Note on retention:** Retention rules depend on memory area, CPU parameters, battery or flash backup, and start type (cold versus warm). Verify per hardware family.

#### Address Translation Template

The following generic notation expresses one signal on every platform. Suppose `StartPB` is the first input bit, `StopPB` is the second, and `MotorRun` is the first output bit:

| Signal | Siemens | Rockwell | Mitsubishi iQ-R | Omron CJ | Schneider M340 |
| --- | --- | --- | --- | --- | --- |
| `StartPB` | `%I0.0` | `Local:1:I.Data.0` | `X0` | `0.00` | `%I0.1.0` |
| `StopPB` | `%I0.1` | `Local:1:I.Data.1` | `X1` | `0.01` | `%I0.1.1` |
| `MotorRun` | `%Q0.0` | `Local:2:O.Data.0` | `Y10` | `100.00` | `%Q0.2.0` |

The exact numbers depend on slot, module type, and configuration, so treat them as illustrative.

### Data Type Mapping

| IEC Type | Siemens | Rockwell | Mitsubishi (GX Works3 names) | Omron NJ/NX | Schneider Control Expert / Machine Expert |
| --- | --- | --- | --- | --- | --- |
| BOOL | Bool | BOOL | Bit | BOOL | BOOL (EBOOL for forced/edge-aware in Control Expert) |
| 8-bit | Byte, SInt, USInt | SINT | Bit String [8-bit] (limited use) | BYTE, SINT, USINT | BYTE, SINT, USINT |
| 16-bit signed | Int | INT | Word [Signed] | INT | INT |
| 16-bit unsigned | UInt | Version-dependent | Word [Unsigned] | UINT | UINT |
| 32-bit signed | DInt | DINT | Double Word [Signed] | DINT | DINT |
| 32-bit unsigned | UDInt | Version-dependent | Double Word [Unsigned] | UDINT | UDINT |
| 64-bit | LInt, LWord | LINT | Limited / family-dependent | LINT, LWORD | LINT (Machine Expert), limited on Control Expert |
| REAL (32-bit) | Real | REAL | FLOAT (Single Precision) | REAL | REAL |
| LREAL (64-bit) | LReal | Limited (LREAL in newer versions) [Unverified for specific versions] | FLOAT (Double Precision) | LREAL | LREAL (platform-dependent) |
| Time duration | Time | DINT in ms (no native TIME tag type for most uses) | Time | TIME | TIME |
| String | String (header with max/actual length), WString | STRING (LEN + DATA[82]) | String | STRING | STRING |
| Array | Array[lo..hi] of T | Tag arrays | Array labels | ARRAY | ARRAY |
| User-defined structure | UDT (PLC data type) | UDT | Structure | STRUCT (also UNION and ENUM) | DDT (Control Expert) / STRUCT |

**Data Representation Pitfalls**

1. **BCD versus binary:** Legacy Omron CJ timers and counters, some Mitsubishi instructions, and many 7-segment interfaces use Binary Coded Decimal. Value `123` in BCD is `0x0123`, not `0x007B`. Mixing BCD and binary produces wrong values without any fault.
2. **32-bit word order:** A 32-bit value stored across two 16-bit registers can have its low word first or its high word first. Some platforms and protocols differ. Modbus devices notoriously vary. Verify against the device manual before mapping 32-bit data.
3. **Byte order:** Siemens S7 native memory layout is big-endian, while many other CPUs are little-endian. This matters when sharing raw data blocks across a network without typed conversion.
4. **BOOL packing:** Some platforms store a BOOL as a full byte or even a 32-bit word in a tag, while others pack bits into words. Bit-addressed access (e.g., `.0`) behaves differently on each.
5. **String layout:** Siemens strings carry a header of maximum and current length. Rockwell strings use a LEN field plus an 82-character data array by default. CODESYS-style strings are null-terminated. Transferring strings across platforms needs an explicit conversion.
6. **Integer overflow:** Overflow wraps, saturates, or sets an arithmetic fault bit depending on platform and instruction. Test boundary values.

### Program Organization and Task Mapping

| Concept | Siemens | Rockwell | Mitsubishi iQ-R | Omron NJ/NX | Schneider Control Expert | Schneider Machine Expert |
| --- | --- | --- | --- | --- | --- | --- |
| Top-level scheduler unit | Organization Block (OB) | Task | Program execution type (initial, scan, fixed-scan, event, standby) | Task (primary periodic, periodic, event) | Task (MAST, FAST, AUX, event) | Task (cyclic, freewheeling, event, external) |
| Main cyclic entry point | OB1 (Main) | Continuous task, Main Routine | Scan execution program | Primary periodic task program | MAST task section | MAST or cyclic task |
| Periodic fast task | Cyclic interrupt OBs (e.g., OB30 to OB38) | Periodic task | Fixed-scan execution program | Periodic task | FAST task | Cyclic task with short interval |
| Event or interrupt | Hardware interrupt OB (OB40), time-delay OB (OB20) | Event task | Interrupt program (I pointers), event execution program | Event task | Event tasks (I/O event or timer event) | Event or external task |
| Startup logic | Startup OB (OB100) | Prescan, first-scan status bit | Initial execution program, `SM402` | `P_First_Run` or equivalent | `%S13` (first cycle in RUN), `%S0`, `%S1` | Startup or init code in program |
| Code container | Program Block: FC, FB | Program with Routines | Program (POU) | Program (POU) | Section, Sub-routine | Program POU |
| Reusable function | Function (FC) | Add-On Instruction (AOI, stateful) / Routine with parameters | Function (FUN) | Function (FUN) | EF/DFB with no state, Function | Function |
| Reusable with memory | Function Block (FB) + instance DB | AOI (instance tag holds state) | Function Block (FB) with label instance | Function Block (FB) with instance variable | DFB (Derived Function Block) | Function Block |
| Data structure | UDT | UDT | Structure | Structure | DDT | STRUCT |

**Concept:** A *function block instance* is a block of code bundled with its own persistent state (static data). Calling the same function block twice with two instances yields independent memory. It maps conceptually to Siemens FB + instance DB, Rockwell AOI + tag, and IEC FB + variable.

#### Execution Model Mapping



```
Common model
  Task (when and how often)
    -> Program / Organization unit (what to run)
       -> Routine / Section / Block (how it is organized)
          -> Instruction / Network / Rung (the logic)
```

| Level | Siemens | Rockwell | Mitsubishi | Omron | Schneider |
| --- | --- | --- | --- | --- | --- |
| Scheduler | OB | Task | Execution type | Task | Task |
| Unit | FB, FC | Program | Program | Program | Section / Program |
| Subdivision | Network | Routine, Rung | Block (ladder), Step | Rung / Section | Rung / Section |

### Programming Language Mapping

| Language | Siemens | Rockwell | Mitsubishi | Omron | Schneider |
| --- | --- | --- | --- | --- | --- |
| Ladder Diagram | LAD | Ladder Logic (RLL) | Ladder (LD) | Ladder | LD |
| Function Block Diagram | FBD | FBD | FBD/LD | FBD (NJ/NX) | FBD |
| Structured Text | SCL | ST | ST | ST | ST |
| Sequential Function Chart | S7-GRAPH (option) | SFC | SFC | SFC (CJ legacy) | SFC / Grafcet |
| Instruction List | STL (legacy, S7-300/400 and S7-1200/1500 limited) | Not offered | Instruction list (GX Works2) | Mnemonic (CX-Programmer) | IL |
| Continuous Function Chart | CFC (specific products) | Not offered | Not typical | Not typical | CFC (Machine Expert) |

**Conceptual equivalence of Structured Text:** SCL (Siemens), ST (Rockwell, Mitsubishi, Omron, Schneider) are all based on the IEC 61131-3 ST language, but each has vendor extensions, including instance call syntax, array index handling, and specific system function names. Pure IEC-style ST code ports with the least friction.

### Instruction-Level Mapping

#### Bit Logic

| Function | Siemens LAD / SCL | Rockwell Ladder | Mitsubishi IL | Omron CJ Mnemonic | Schneider IL |
| --- | --- | --- | --- | --- | --- |
| Normally open contact (examine ON) | `--| |--` / `A` | `XIC` | `LD`, `AND`, `OR` | `LD`, `AND`, `OR` | `LD`, `AND`, `OR` |
| Normally closed contact (examine OFF) | `--|/|--` / `AN` | `XIO` | `LDI`, `ANI`, `ORI` | `LD NOT`, `AND NOT`, `OR NOT` | `LDN`, `ANDN`, `ORN` |
| Output coil | `--( )--` | `OTE` | `OUT` | `OUT` | `ST` |
| Set (latch) | `--(S)--` | `OTL` | `SET` | `SET` | `S` |
| Reset (unlatch) | `--(R)--` | `OTU` | `RST` | `RSET` | `R` |
| Rising edge | `P_TRIG` / `R_TRIG` | `ONS`, `OSR` | `LDP`, `ANDP`, `PLS` | `DIFU` | `R_TRIG`, `P` contact |
| Falling edge | `N_TRIG` / `F_TRIG` | `OSF` | `LDF`, `ANDF`, `PLF` | `DIFD` | `F_TRIG`, `N` contact |

**Concept: edge detection.** A rising-edge detector is true for exactly one scan when a signal changes from FALSE to TRUE. It requires a stored previous-scan value. Siemens `P_TRIG` and Rockwell `ONS` require an explicit memory bit supplied by the programmer. Mitsubishi `PLS` and `LDP`, and Omron `DIFU`, manage previous-state memory internally per instruction instance. IEC `R_TRIG` stores state inside its function block instance. This leads to a classic porting bug: reusing one memory bit for two edge detectors silently breaks one of them.

#### Timers

| Behavior | Siemens | Rockwell | Mitsubishi | Omron CJ | Omron NJ/NX | Schneider |
| --- | --- | --- | --- | --- | --- | --- |
| On-delay | `TON` (IEC timer + instance) | `TON` (TIMER tag) | `OUT Tn Kx` (timer device) | `TIM` | `TON` | `TON` |
| Off-delay | `TOF` | `TOF` | Constructed with logic or off-delay FB | Constructed with logic (e.g., `TIM` + latch) | `TOF` | `TOF` |
| Pulse | `TP` | Constructed with `TON` + logic | Constructed | Constructed | `TP` | `TP` |
| Retentive or accumulating | `TONR` | `RTO` | `STn` (retentive timer device) | `TTIM` | Constructed with `TON` + counter pattern | Constructed or retentive timer library |
| Preset format | `TIME` (e.g., `T#5s`) | Integer in ms | Integer in a time base set by CPU parameters | BCD or binary, 0.1 s units for `TIM` | `TIME` | `TIME` |
| Elapsed value | `ET` | `.ACC` | Current value `TNn` | Timer PV | `ET` | `ET` |
| Done or output flag | `Q` | `.DN` | Contact `Tn` | Timer flag | `Q` | `Q` |

**Timer porting hazards**

- Rockwell `.PRE` and `.ACC` are integer milliseconds, while IEC timers use a `TIME` type.
- Omron `TIM` numbers and `CNT` numbers share the same index space in CJ-series memory. Using the same number for both causes a conflict.
- Mitsubishi timer resolution depends on CPU parameter settings. An unreviewed `K50` can mean 5 s or 50 ms depending on the time base.
- Timer instruction execution rate matters. A timer inside a skipped routine or conditionally-called block stops updating on some platforms and continues on others. Verify target behavior.

#### Counters

| Behavior | Siemens | Rockwell | Mitsubishi | Omron CJ | Omron NJ/NX | Schneider |
| --- | --- | --- | --- | --- | --- | --- |
| Count up | `CTU` | `CTU` | Counter device `Cn` with `OUT Cn Kx` | `CNT` (counts down from preset) | `CTU` | `CTU` |
| Count down | `CTD` | `CTD` | Counter with logic | `CNT` | `CTD` | `CTD` |
| Up/down | `CTUD` | `CTU` + `CTD` pairing | Constructed | `CNTR` (reversible) | `CTUD` | `CTUD` |
| Count value | `CV` | `.ACC` | Current value | Counter PV | `CV` | `CV` |
| Done | `QU`, `QD` | `.DN` | Contact | Counter flag | `Q`, `QU`, `QD` | `Q`, `QU`, `QD` |

#### Data Handling and Math

| Function | Siemens | Rockwell | Mitsubishi | Omron CJ | Omron NJ/NX | Schneider |
| --- | --- | --- | --- | --- | --- | --- |
| Move 16-bit | `MOVE` | `MOV` | `MOV` | `MOV` | `:=` | `:=` / `MOVE` |
| Move 32-bit | `MOVE` (DWord) | `MOV` (DINT) | `DMOV` | `MOVL` | `:=` | `:=` |
| Add | `ADD` / `+` | `ADD` | `+` | `+` (binary), `+B` (BCD) | `+` | `ADD` / `+` |
| Compare | `==`, `<>`, `<` ... | `EQU`, `NEQ`, `LES` ... | `LD=`, `LD<>`, `LD<` ... | `=`, `<>`, `<` (CMP family) | `=`, `<>`, `<` | `=`, `<>`, `<` |
| Block copy | `MOVE_BLK`, `BLKMOV` | `COP`, `CPS` | `BMOV` | `XFER` | `MemCopy` / array assignment | `BLKMOVE` / `memcpy` |
| Indexed access | Array index, pointer | Array index | Index registers (`Z`) or array labels | Index registers (`IR`) | Array index | `%MW[Index]` / array |
| Subroutine call | Block call (FC/FB) | `JSR` | `CALL`, FB call | `SBS` | FB/FUN call | `SR`, call |

### Worked Example: Seal-In Motor Start with On-Delay

**Requirement:** A start pushbutton energizes a motor output that latches itself on. A stop pushbutton drops it. A "run confirmed" lamp turns on 5 seconds after the motor starts.

**Note:** The stop signal is treated here as logically TRUE when the stop button is pressed to keep the example readable. In real installations the stop button is wired normally closed so that a broken wire stops the motor, which inverts this logic.

**Example: Neutral IEC Structured Text**



```
MotorRun := (StartPB OR MotorRun) AND NOT StopPB;

OnDelay(IN := MotorRun, PT := T#5s);
RunLamp := OnDelay.Q;
```

**Example: Siemens SCL (S7-1500)**



```
"MotorRun" := ("StartPB" OR "MotorRun") AND NOT "StopPB";

"OnDelay_DB"(IN := "MotorRun", PT := T#5s);
"RunLamp" := "OnDelay_DB".Q;
```

**Example: Rockwell Logix (neutral text ladder)**



```
BST XIC(StartPB) NXT XIC(MotorRun) BND XIO(StopPB) OTE(MotorRun);
XIC(MotorRun) TON(OnDelay,5000,0);
XIC(OnDelay.DN) OTE(RunLamp);
```

**Example: Mitsubishi MELSEC iQ-R (instruction list)**



```
LD   X0
OR   Y10
ANI  X1
OUT  Y10

LD   Y10
OUT  T0 K50       // 5 s only if the timer time base is 100 ms
LD   T0
OUT  Y11
```

**Example: Omron CJ (mnemonic)**



```
LD      0.00
OR      100.00
AND NOT 0.01
OUT     100.00

LD      100.00
TIM     0000 #0050     // BCD preset, 0.1 s units = 5 s
LD      T0000
OUT     100.01
```

**Example: Schneider Control Expert (ST)**



```
MotorRun := (StartPB OR MotorRun) AND NOT StopPB;
TON_1(IN := MotorRun, PT := T#5s);
RunLamp := TON_1.Q;
```

**Output**

| Time | StartPB | StopPB | MotorRun | RunLamp |
| --- | --- | --- | --- | --- |
| Idle | 0 | 0 | 0 | 0 |
| Start pressed | 1 | 0 | 1 | 0 |
| Start released | 0 | 0 | 1 (latched) | 0 |
| 5 s after start | 0 | 0 | 1 | 1 |
| Stop pressed | 0 | 1 | 0 | 0 (timer resets) |

The logic is identical on every platform. What changes is addressing, timer preset format and units, and the mechanism that holds timer state (instance DB, tag structure, timer device, or BCD number).

### Scan Cycle and I/O Update Semantics

For every platform the basic cycle can be expressed as:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{comm}$$

where $T_{in}$ is input refresh time, $T_{prog}$ is program execution time, $T_{out}$ is output refresh time, and $T_{comm}$ is communications and housekeeping time.

A rough worst-case response from a physical input change to the resulting output change is:

$$T_{resp,max} \approx T_{filter} + 2\,T_{scan} + T_{out}$$

The factor of 2 appears because an input change can arrive just after the input snapshot, so it waits one full scan to be read and another to take effect. On networked I/O, add the network update time (for example the Requested Packet Interval on EtherNet/IP, or the cycle time of PROFINET, EtherCAT, or CC-Link IE) at both the input and output side [Inference: exact figures depend on network configuration].

| Aspect | Siemens | Rockwell | Mitsubishi | Omron | Schneider |
| --- | --- | --- | --- | --- | --- |
| Input image | Process image input (PII), refreshed at cycle start (partitions possible) | I/O data updated asynchronously at module RPI; copied into controller memory independent of task timing | Refresh method at END processing by default | I/O refresh in cycle (cyclic refresh) | Inputs sampled at start of MAST cycle |
| Direct (immediate) access | `:P` suffix for peripheral access | `IOT` (immediate output), or synchronous copy for consistency | Direct access devices (`DX`, `DY`) | `!` immediate refresh prefix, `IORF` | Direct I/O access functions (platform-dependent) |
| Output image | Process image output (PIQ), written at cycle end | Output data sent to module at RPI | Refresh at END | Refresh at end of cycle | Outputs written at end of cycle |
| Consistency across tasks | Managed via process image partitions | Not automatically atomic across tasks; use synchronous copy or buffering | Managed by execution type | Managed by task assignment | Managed by task assignment |

**Key Points**

- Rockwell's asynchronous I/O model means an input can change between two rungs in the same scan. Platforms with a single process image per cycle give a stable snapshot. When porting from one model to the other, add an explicit snapshot copy where logic depends on consistency.
- Multi-task systems introduce a data consistency problem: a 32-bit or array write from one task can be read half-updated by another. Use platform-specific atomic mechanisms or double-buffering [Inference: some platforms guarantee atomicity only for elementary types].

### Startup, System Resources, and Clock Mapping

| Resource | Siemens | Rockwell | Mitsubishi | Omron | Schneider M340/M580 |
| --- | --- | --- | --- | --- | --- |
| First scan after RUN | `FirstScan` system memory bit, OB100 | `S:FS` or prescan | `SM402` | `P_First_Cycle` (NJ/NX), `A200.11` (CJ) | `%S13` |
| Cold start | OB100 with cold start type | Download or power-up default state | Initial processing | Power-up / program transfer | `%S0` |
| Warm start | OB100 warm start behavior | Power cycle retaining tag values | Latch-retained operation | Retain/holding areas preserved | `%S1` |
| Always ON | `AlwaysTRUE` system memory | Constant TRUE | `SM400` | `P_On` | Constant TRUE |
| Clock pulses | Clock memory byte (e.g., 1 Hz) | Build with `TON` or `GSV` | `SM410` to `SM413` family | `P_0_1s`, `P_1s`, and others | `%S4` (10 ms), `%S5` (100 ms), `%S6` (1 s), `%S7` (1 min) |
| Diagnostic info | Diagnostics buffer, `GET_DIAG` | `GSV`, fault routine, controller log | `SD` registers, event history | `A` area, NJ/NX event log | `%SW` words |

Names and bit numbers vary by CPU generation. Confirm against the manual for the exact target.

### Communication and Fieldbus Mapping

#### Protocol Landscape

| Role | Siemens | Rockwell | Mitsubishi | Omron | Schneider |
| --- | --- | --- | --- | --- | --- |
| Native real-time I/O fieldbus | PROFINET IO, PROFIBUS DP | EtherNet/IP (CIP), DeviceNet | CC-Link IE Field, CC-Link IE TSN, CC-Link | EtherCAT, EtherNet/IP, DeviceNet | Modbus TCP, EtherNet/IP, CANopen |
| Native PLC messaging | S7 communication (PUT/GET), open user communication (TCP/UDP) | CIP explicit messaging (`MSG`) | SLMP (SeamLess Message Protocol), MC protocol | FINS | Modbus / UMAS |
| Open standards | Modbus TCP, OPC UA | Modbus (add-on), OPC UA (via product) | Modbus (via module), OPC UA | Modbus TCP, OPC UA (NX/NJ) | OPC UA, Modbus TCP |
| Motion network | PROFINET IRT, PROFIdrive | CIP Motion, SERCOS | CC-Link IE motion, SSCNET | EtherCAT (CiA 402) | SERCOS, CANmotion |

#### Cyclic versus Acyclic Communication

- **Implicit or cyclic (real-time) communication:** the data is exchanged at a fixed period without the application requesting it. Examples: PROFINET IO data, EtherNet/IP I/O connections, EtherCAT process data, CC-Link IE cyclic data.
- **Explicit or acyclic communication:** the application requests data on demand. Examples: Rockwell `MSG`, Siemens `PUT`/`GET`, Modbus read or write requests, FINS commands.

#### Controller-to-Controller Data Exchange Mapping

| Concept | Siemens | Rockwell | Mitsubishi | Omron | Schneider |
| --- | --- | --- | --- | --- | --- |
| Shared cyclic data | I-Device or PROFINET controller-controller | Produced / consumed tags | Link devices (`B`, `W`) in cyclic link | Data links, NJ/NX network variables | I/O scanning, Global data (family-dependent) |
| On-demand read or write | `PUT` / `GET`, `TSEND` / `TRCV` | `MSG` (CIP data table read/write) | SLMP / read-write instructions | `FINS` send/receive, `CMND` | `READ_VAR`, `WRITE_VAR`, Modbus TCP messaging |

### Analog Signal Scaling Mapping

All platforms read an analog input as an integer raw count. To convert raw counts to engineering units, use linear scaling:

$$y = y_{min} + \frac{(x - x_{min})\,(y_{max} - y_{min})}{x_{max} - x_{min}}$$

where $x$ is the raw value, $x_{min}$ and $x_{max}$ are the raw range for the configured signal, and $y_{min}$ and $y_{max}$ are the engineering limits.

**Example:** A 4 to 20 mA pressure transmitter spans 0 to 10 bar. Using Siemens normalized values where 4 to 20 mA maps to 0 to 27648 counts:

$$y = 0 + \frac{(13824 - 0)(10 - 0)}{27648 - 0} = 5.0\ \text{bar}$$

**Typical raw ranges (module and mode dependent)**

| Platform | Typical raw range for a unipolar standard signal |
| --- | --- |
| Siemens S7-1200/1500 analog modules | 0 to 27648 (nominal range) |
| Schneider M340 analog modules | Commonly 0 to 10000 for unipolar ranges [Unverified: confirm module and range] |
| Rockwell, Mitsubishi, Omron | Configurable per module and mode, often integer-count or engineering-unit options. Always read the module manual |

The porting step is to replace $x_{min}$ and $x_{max}$ with the target module's configured range. Reusing the source platform's constants is a common error that gives a gain mismatch.

### Motion, Safety, and Diagnostics Mapping

| Domain | Siemens | Rockwell | Mitsubishi | Omron | Schneider |
| --- | --- | --- | --- | --- | --- |
| Motion object model | Technology Objects (axis, kinematics) | Axis tags, Motion Group, CIP Motion | Simple Motion module, motion SFC | Axis variables, PLCopen motion function blocks over EtherCAT | PLCopen motion blocks (Machine Expert), motion libraries |
| Typical motion instructions | `MC_Power`, `MC_MoveAbsolute` (PLCopen) | `MSO`, `MAM`, `MAJ`, `MAS` | Dedicated motion instructions | `MC_Power`, `MC_MoveAbsolute` (PLCopen) | `MC_Power`, `MC_MoveAbsolute` (PLCopen) |
| Safety controller | S7-1500F, PROFIsafe | GuardLogix, CIP Safety | Safety CPU, CC-Link IE Field Safety | NX-S series, safety over EtherCAT | Modicon M580 Safety, Preventa |
| Fault handling | Error OBs (e.g., OB82, OB121), `GET_ERROR` | Fault routine, major and minor faults | Error codes, `SM`/`SD` | Troubleshooting log, `A` area flags | `%SW` words, Hot standby |
| Online editing | Download changes without stop (CPU-dependent) | Online edits with accept/test/assemble flow | RUN write | Online editing | Online modification |

PLCopen motion function blocks (`MC_*`) are a vendor-neutral standard for motion control, and they are the best abstraction for porting motion logic.

### Project Files, Exchange Formats, and Tooling

| Artifact | Siemens | Rockwell | Mitsubishi | Omron | Schneider |
| --- | --- | --- | --- | --- | --- |
| Native project | TIA Portal project | `.ACD` | GX Works3 project | Sysmac Studio `.smc2` | Control Expert `.STU` (archive `.STA`), Machine Expert `.project` |
| Textual or exchange export | SCL source (`.scl`), XML (Openness), tag tables as Excel | `.L5X` (XML) | CSV label and device export, FB library export | Variable and POU import or export (text/XML) | `.XEF` and `.ZEF` (XML), PLCopen XML |
| Neutral format support | PLCopen XML support depends on version and product [Unverified for specific releases] | Limited; L5X is proprietary | Limited [Unverified] | PLCopen XML import/export in Sysmac Studio | PLCopen XML support in Machine Expert and Control Expert |

**Refresher: PLCopen XML.** PLCopen XML (TC6) is an open XML interchange format for IEC 61131-3 programs defined by the PLCopen organization. It carries POUs, data types, and configuration in a vendor-neutral form, although support and fidelity vary widely by vendor.

### Migration Workflow

```mermaid
flowchart TD
    A["Inventory source system"] --> B["Extract functional requirements"]
    B --> C["Build I/O and data mapping sheets"]
    C --> D["Map task and scan model"]
    D --> E["Translate logic to neutral IEC model"]
    E --> F["Implement on target platform"]
    F --> G["Verify timing, scaling, and retention"]
    G --> H{"Simulation and FAT passed?"}
    H -- "No" --> E
    H -- "Yes" --> I["Commissioning and as-built documentation"]
```

**Stepwise Method**

1. **Inventory:** list all I/O, data blocks, tasks, networks, libraries, HMI tags, and third-party interfaces.
2. **Extract intent:** document what the logic is supposed to do (state machines, interlocks, sequences), rather than copying it line by line.
3. **Map I/O and data:** build an address translation table with source address, symbol, data type, scaling, retention, and target address.
4. **Map execution:** assign source cyclic, interrupt, and startup logic to target tasks with matching or documented timing.
5. **Translate:** convert to a neutral representation (IEC Structured Text or function blocks) before implementing in the target, so vendor-specific idioms do not carry over.
6. **Verify:** compare outputs under identical input sequences, test boundary values, power cycle behavior, and fault handling.
7. **Document:** record all intentional behavior differences.

### Personal Mapping Sheet Template

A reusable table keeps a team aligned during any cross-platform project:

| Item | Source Name | Source Address | Type | Scaling / Units | Retentive | Target Name | Target Address | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Motor start | `StartPB` | `%I0.0` | BOOL | n/a | No | `StartPB` | `X0` | Wired NO |
| Tank level | `LT101` | `%IW64` | INT | 0 to 27648 raw → 0 to 100 % | No | `LT101` | `D100` | Rescale to target module range |
| Batch count | `BatchCnt` | DB10.DBD4 | DINT | counts | Yes | `BatchCnt` | `D200` (word order checked) | Retain enabled |

### Common Pitfalls and Gotchas

1. **Different meaning of the same word:** "Task" on Rockwell is a scheduler object, while a "program" on Siemens is not a scheduling unit. "Section" on Schneider and "Block" on Mitsubishi are organizational, not scheduling, units.
2. **Duplicate coils:** driving the same output from several rungs behaves differently on different platforms. Typically the last write wins, but compilers may warn or reject it. Use a single write location per output.
3. **Implicit versus explicit memory for edge and timer instructions:** some instructions need user-supplied bits or instances, others hide them.
4. **Timer and counter indexing:** pool-based devices (Mitsubishi `T`/`C`, Omron `TIM`/`CNT`) have shared or limited numbering. Instance-based timers (Siemens, Rockwell, IEC) scale freely.
5. **Retention differences:** a value retained on one platform after power loss may be cleared on another, or retained only under certain start types.
6. **Numeric format mismatches:** BCD, byte order, and word order errors create wrong values that still look plausible.
7. **Scan-time dependence:** logic that relies on a specific scan time (for example integrators or counters sampled per scan) must be moved to a periodic task with a fixed interval.
8. **Network semantics:** an EtherNet/IP implicit connection, a PROFINET IO device, and an EtherCAT slave all provide cyclic I/O, but connection setup, device description files (EDS, GSDML, ESI), and failure behavior differ.
9. **Vendor library lock-in:** proprietary instructions (PID, communications, string handling) rarely have exact equivalents. Wrap them in a function block interface so replacements are localized.

All behavior in this reference is generalized. Details can change between CPU families, firmware versions, and engineering software releases, so validate against current vendor documentation before relying on any specific equivalence.

**Conclusion**

Cross platform concept mapping gives engineers a systematic way to reason about PLC systems independent of any one brand. By translating each platform into a common model of tasks, program units, variables, data types, I/O, and networks, and then checking the runtime semantics that make equivalent-looking logic behave differently, teams can migrate, integrate, and maintain mixed-vendor automation with predictable results. The most reliable practice is to capture intent in a neutral IEC 61131-3 form, maintain explicit address and data mapping sheets, and verify timing, scaling, and retention on the target platform.

**Related Topics**

- IEC 61131-3 portability and PLCopen XML exchange
- Address translation and tag database migration tools
- Timer, counter, and edge-detection semantic differences
- Scan cycle, task scheduling, and I/O update models
- Industrial network protocol mapping (PROFINET, EtherNet/IP, EtherCAT, CC-Link IE, Modbus TCP, OPC UA)
- PLCopen motion function block mapping
- Safety PLC concept mapping (PROFIsafe, CIP Safety, FSoE)
- HMI/SCADA tag mapping during PLC migration
- Legacy-to-modern migration planning, FAT/SAT testing, and rollback strategies
## Delta, Fatek, and Panasonic Controllers


### Introduction

**Delta Electronics** (Taiwan), **Fatek Automation** (Taiwan), and **Panasonic** (Japan) each supply PLC families aimed mostly at machine builders, OEMs, and small to mid-size automation. They are common in Asian markets and in cost-sensitive applications such as packaging, textile, plastics, food, building services, and general machinery.

Each vendor has its own engineering software, memory map, instruction set, and communication stack. Their device naming and programming style are closer to Japanese-style PLCs (device letters plus numbers, dense application-instruction sets) than to IEC symbolic-only tools. Some families also offer IEC 61131-3 environments.

**IEC 61131-3 refresher:** This is the international standard defining PLC programming languages (Ladder Diagram, Function Block Diagram, Structured Text, Sequential Function Chart, Instruction List) and the program organization model (programs, function blocks, functions).

**Scan cycle refresher:** A PLC repeatedly reads inputs, executes the user program, services communications, and writes outputs. One pass of this loop is the scan cycle, and its duration is the scan time.

**Key Points**

- The three vendors are not interchangeable. Programs, addresses, libraries, and instruction names must be re-implemented when moving between them.
- Model names, memory sizes, port counts, supported protocols, and software compatibility change with firmware and software releases. Verify against the current vendor catalog, manuals, and release notes.
- Items marked [Unverified] or [Inference] are version- or model-dependent, or are general guidance not tied to a specific manual.

---

### Platform Positioning

| Aspect | Delta | Fatek | Panasonic |
| --- | --- | --- | --- |
| Typical role | Compact to modular PLCs, motion controllers, integrated drive and HMI ecosystem | Compact and expandable PLCs, cost-sensitive OEM machines | Compact to modular PLCs with a strong installed base in Japan and Asia |
| Main families | DVP, AS, AH500, AX (motion, CODESYS-based) | FBs, FBe, B1 / B1z | FP0R, FP-X, FP-XH, FPΣ, FP0H, FP2 / FP2SH (legacy), FP7 |
| Main engineering tools | WPLSoft, ISPSoft, DIADesigner, DIAStudio [Unverified] | WinProladder | FPWIN GR, Control FPWIN Pro, FPWIN GR7, Control FPWIN Pro7 |
| IEC 61131-3 environment | ISPSoft (AS, AH500, and DVP), DIADesigner (AX) | Ladder-centric. IEC support varies by tool version. [Unverified] | Control FPWIN Pro and Pro7 |
| Ladder and legacy mnemonics | Strongly resemble Mitsubishi FX-style mnemonics | Own mnemonic set (ORG / OUT style) [Unverified] | Own mnemonic set (ST / OT style) |
| Typical communication | Modbus RTU / ASCII / TCP, Ethernet, CANopen, EtherCAT (motion lines) | Fatek protocol, Modbus RTU / TCP, Ethernet boards | MEWTOCOL-COM, Modbus RTU, Ethernet, PLC Link, MEWNET |

[Inference] Delta is the broadest of the three, with a drive, HMI, motion, and servo ecosystem. Panasonic is strong in compact PLCs and a well-defined IEC path via FPWIN Pro. Fatek focuses on cost-effective compact PLCs.

---

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 470" width="820" height="470" role="img" aria-label="Multi-vendor PLC network (svg_diagram)">
<title>Multi-Vendor PLC Network (svg_diagram)</title>
<rect x="0" y="0" width="820" height="470" fill="#ffffff" stroke="#999999" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Multi-Vendor PLC Network (svg_diagram)</text>
<rect x="30" y="55" width="220" height="70" rx="6" fill="#e8f0fe" stroke="#334466" />
<text x="140" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Engineering PC</text>
<text x="140" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ISPSoft / WinProladder / FPWIN</text>
<rect x="300" y="55" width="220" height="70" rx="6" fill="#fff4e0" stroke="#664422" />
<text x="410" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">SCADA / HMI</text>
<text x="410" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Modbus master / vendor drivers</text>
<rect x="570" y="55" width="220" height="70" rx="6" fill="#e9f7ec" stroke="#2f6a3c" />
<text x="680" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Data logger / gateway</text>
<text x="680" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MQTT / OPC UA gateway (optional)</text>
<line x1="40" y1="170" x2="780" y2="170" stroke="#333333" stroke-width="3" />
<text x="410" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ethernet (Modbus TCP) and/or RS-485 (Modbus RTU)</text>
<line x1="140" y1="125" x2="140" y2="170" stroke="#333333" stroke-width="2" />
<line x1="410" y1="125" x2="410" y2="170" stroke="#333333" stroke-width="2" />
<line x1="680" y1="125" x2="680" y2="170" stroke="#333333" stroke-width="2" />
<rect x="40" y="215" width="220" height="80" rx="6" fill="#f3e8fe" stroke="#553377" />
<text x="150" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Delta PLC (DVP / AS / AH500)</text>
<text x="150" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Digital and analog modules</text>
<text x="150" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Delta VFD / servo / DOP HMI</text>
<rect x="300" y="215" width="220" height="80" rx="6" fill="#fde8e8" stroke="#773333" />
<text x="410" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Fatek PLC (FBs / FBe / B1)</text>
<text x="410" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Expansion I/O and comm boards</text>
<text x="410" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Counters / pulse outputs</text>
<rect x="560" y="215" width="220" height="80" rx="6" fill="#e8fafd" stroke="#2a6677" />
<text x="670" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Panasonic PLC (FP-X / FP7)</text>
<text x="670" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MEWTOCOL / Modbus / Ethernet</text>
<text x="670" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Positioning and analog units</text>
<line x1="150" y1="170" x2="150" y2="215" stroke="#333333" stroke-width="2" />
<line x1="410" y1="170" x2="410" y2="215" stroke="#333333" stroke-width="2" />
<line x1="670" y1="170" x2="670" y2="215" stroke="#333333" stroke-width="2" />
<rect x="40" y="350" width="740" height="70" rx="6" fill="#f5f5f5" stroke="#555555" />
<text x="410" y="380" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Field Level</text>
<text x="410" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sensors, actuators, contactors, valves, drives, servo axes</text>
<line x1="150" y1="295" x2="150" y2="350" stroke="#333333" stroke-width="2" />
<line x1="410" y1="295" x2="410" y2="350" stroke="#333333" stroke-width="2" />
<line x1="670" y1="295" x2="670" y2="350" stroke="#333333" stroke-width="2" />
</svg>

---

### Common Foundations

#### Scan Time and Response Time

Scan time is approximately:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{comm}$$

where $T_{in}$ and $T_{out}$ are the I/O refresh times, $T_{prog}$ is the user program execution time, and $T_{comm}$ is the time spent servicing communication and system tasks.

A conservative worst-case input-to-output response for a point updated once per scan is:

$$t_{resp} \approx t_{filter} + 2 \times T_{scan} + t_{out}$$

**Example**

An input has a 10 ms filter, the scan time is 8 ms, and the output delay is 5 ms.

$$t_{resp} \approx 10 + 2 \times 8 + 5 = 31\ ms$$

[Inference] This is a planning estimate. Interrupt inputs, immediate I/O refresh instructions, and high-speed counters on all three platforms can respond faster than the scan-based estimate. Verify by measurement.

#### Device-Based Memory Model

All three platforms organize memory by **device type** (a letter prefix plus a number), not only by symbolic names. The typical concepts are:

| Concept | Delta | Fatek | Panasonic |
| --- | --- | --- | --- |
| Physical inputs | `X` | `X` | `X` |
| Physical outputs | `Y` | `Y` | `Y` |
| Internal relays (bit) | `M` | `M` | `R` |
| Step or sequence relays | `S` | `S` | (internal relays or SFC steps) |
| Timers | `T` | `T` | `T` (contact) with `SV` / `EV` values |
| Counters | `C` (and high-speed `HC` on some families) | `C` | `C` (contact) with `SV` / `EV` values |
| Data registers (16-bit) | `D` | `R`, `D` | `DT` |
| Link or network registers | Models vary | Models vary | `LD` (link data), `L` (link relays) |
| Index registers | `E`, `F` (family-dependent) | Models vary | `IX`, `IY` |

[Unverified] Exact device ranges, retentive areas, and special-purpose areas depend on the model. Fatek's use of `R` and `D` registers, including battery-backed versus flash-backed ranges, must be read from the specific manual.

#### Number Bases for Bit Addressing

Bit-addressing conventions can differ and cause wiring and addressing mistakes:

| Platform | Typical Convention |
| --- | --- |
| Delta | `X` and `Y` use **octal** numbering (`X0`–`X7`, then `X10`–`X17`) in the DVP-style device naming |
| Panasonic | Word-based addressing (`WX`, `WY`, `WR`) with **hexadecimal** bit index within a word (`X0`–`X9`, `XA`–`XF`, then `X10`) |
| Fatek | Verify in the manual for the specific family. [Unverified] |

**Key Points**

- Octal and hexadecimal bit numbering is a frequent source of address errors. Always cross-check I/O addresses against the terminal markings and the I/O list.
- Do not assume `X8` or `X9` exist on a platform with octal numbering.

---

### Delta Controllers

#### Product Families

| Family | Typical Role | Notes |
| --- | --- | --- |
| **DVP-SS2 / SA2 / SX2 / SE** | Compact, economical machine control | Slim units. Some models include analog I/O or Ethernet. [Unverified: feature splits vary by model] |
| **DVP-ES2 / EX2** | Mid-range compact with expansion | Expansion modules for I/O, analog, and communication |
| **DVP-EH3 / SV2** | Higher performance or higher I/O count | Larger program and data memory, faster execution [Unverified] |
| **AS series (AS200 / AS300)** | Newer compact and modular controllers | Built-in communication and motion features (model-dependent) [Unverified] |
| **AH500 series** | Modular mid-to-high range PLC | Rack-based, many I/O, communication, and motion modules. Some CPU variants support redundancy. [Unverified] |
| **AX series** | EtherCAT-based motion and machine controllers | Uses a CODESYS-based environment [Unverified] |

#### Engineering Software

| Tool | Purpose |
| --- | --- |
| **WPLSoft** | Classic programming tool for DVP, with Ladder, Instruction List, and SFC |
| **ISPSoft** | IEC 61131-3 environment for AS, AH500, and DVP. It uses POUs with LD, FBD, ST, SFC, and IL, and supports function blocks and functions |
| **DIADesigner** | Environment for AX motion and machine controllers (CODESYS-based) [Unverified] |
| **DIAStudio** | Integrated engineering suite combining several Delta tools [Unverified] |
| **COMMGR** | Communication manager providing connection drivers (USB, serial, Ethernet) between the software and the PLC |
| **DOPSoft** | HMI programming for Delta DOP panels |

#### Memory and Addressing (DVP-Style)

| Device | Type | Description |
| --- | --- | --- |
| `X` | Bit | Physical inputs (octal) |
| `Y` | Bit | Physical outputs (octal) |
| `M` | Bit | Auxiliary relays. Some ranges are latched (retentive) and others are special flags |
| `S` | Bit | Step relays, used for SFC and step ladder |
| `T` | Bit and word | Timers. The time base depends on the timer number range |
| `C` | Bit and word | Counters (16-bit and 32-bit ranges, high-speed counters in dedicated ranges) |
| `D` | Word | Data registers. Some ranges are latched and others are special registers |
| `E`, `F` | Word | Index registers for indirect addressing |
| `K`, `H` | Constants | Decimal and hexadecimal constants |

#### Modbus Address Mapping (DVP-Style)

DVP-class controllers expose device memory as Modbus addresses. The typical base offsets are:

| Device | Typical Modbus Base (hex) |
| --- | --- |
| `S` | 0000 |
| `X` | 0400 |
| `Y` | 0500 |
| `T` | 0600 |
| `M` | 0800 |
| `C` | 0E00 |
| `D` | 1000 |

For a data register $D_n$ in the base range:

$$A_{wire} = 4096 + n$$

**Example**

Register `D100`:

$$A_{wire} = 4096 + 100 = 4196 = 0x1064$$

[Unverified] Extended ranges (for example, higher `D` registers), newer families such as AS and AH500, and some models use different mappings. Confirm in the communication manual for the exact model and firmware before commissioning.

#### Delta Instruction List Examples

DVP-style mnemonics resemble Mitsubishi FX-style instruction lists.

**Example: Seal-in (start/stop latch)**

```text
LD  X0        // start pushbutton (NO)
OR  Y0        // seal-in contact
ANI X1        // stop (NC contact in logic)
OUT Y0        // motor output
```

**Example: On-delay timer**

```text
LD  X0
TMR T0 K50    // preset 50, time = 50 x time base
LD  T0
OUT Y1
```

With a 100 ms time base on `T0`, `K50` gives a delay of $50 \times 0.1 = 5\ s$. The time base is determined by the timer number range and model. [Unverified] Confirm the ranges in the manual.

**Output**

| Condition | Result |
| --- | --- |
| `X0` pressed, `X1` healthy | `Y0` turns on and latches through the `Y0` contact |
| `X1` opens | `Y0` turns off |
| `X0` held for 5 s | `T0` turns on and `Y1` turns on |

**Key Points**

- Stop pushbuttons are typically wired as normally closed so that a wire break stops the motor. The logic therefore uses the input as a normally-open contact in series. In IL form, the instruction (`AND` versus `ANI`) depends on whether the input is TRUE when healthy.
- Standard stop buttons are not safety functions. Emergency stop must use certified safety hardware.

#### Delta Structured Text Example (ISPSoft-Style)

ISPSoft supports IEC 61131-3 POUs. Variable declarations are normally entered in symbol tables, and the logic is entered in the editor. The portable function block below shows the logic structure.

**Example**

```iecst
FUNCTION_BLOCK FB_Pump
VAR_INPUT
    xAuto        : BOOL;     // automatic mode enable
    xLevelLow    : BOOL;     // TRUE = level below low setpoint
    xLevelHigh   : BOOL;     // TRUE = level at or above high setpoint
    xOverloadOK  : BOOL;     // TRUE = healthy
    xFlowOK      : BOOL;     // TRUE = flow detected
    xReset       : BOOL;
END_VAR
VAR_OUTPUT
    xPump        : BOOL;
    xFault       : BOOL;
END_VAR
VAR
    tonDryRun    : TON;
    rtReset      : R_TRIG;
    xLatch       : BOOL;
END_VAR

// Dry-run protection: pump commanded but no flow
tonDryRun(IN := xPump AND NOT xFlowOK, PT := T#5S);
IF tonDryRun.Q OR NOT xOverloadOK THEN
    xFault := TRUE;
END_IF

// Reset on rising edge only when causes are cleared
rtReset(CLK := xReset);
IF rtReset.Q AND xOverloadOK AND NOT tonDryRun.Q THEN
    xFault := FALSE;
END_IF

// Level control with hysteresis
IF NOT xAuto OR xLevelHigh OR xFault THEN
    xLatch := FALSE;
ELSIF xLevelLow THEN
    xLatch := TRUE;
END_IF

xPump := xLatch AND NOT xFault;
```

**Output**

| Condition | Result |
| --- | --- |
| Auto enabled, level low | `xPump` turns on and latches |
| Level reaches high | `xLatch` drops and `xPump` turns off |
| No flow for more than 5 s while running | `xFault` TRUE and pump off |
| Overload trips | `xFault` TRUE until the overload clears and a reset edge occurs |

#### Delta Communication

| Interface | Typical Use | Notes |
| --- | --- | --- |
| RS-232 / RS-485 (onboard or via communication cards) | Modbus RTU / ASCII, HMI, drives | Delta drives (VFDs) are commonly controlled over Modbus using dedicated instructions |
| Ethernet (onboard or module) | Modbus TCP, programming, SCADA | Availability depends on the model |
| CANopen | Distributed I/O, drives | Onboard or module-based on some families |
| EtherCAT | High-performance motion | Motion-oriented controllers such as AX and some AS and AH motion modules [Unverified] |
| PROFIBUS DP / DeviceNet | Legacy plant integration | Usually via dedicated modules [Unverified] |

DVP-class controllers provide dedicated serial communication instructions. Typical instructions include an RS instruction for free-format serial communication, and MODRD and MODWR for Modbus read and write operations. [Unverified] Instruction numbers, flag and register assignments, timeout settings, and per-port configuration registers differ by family, so consult the instruction manual.

**Example: Modbus Master Read Pattern (Pseudocode)**

```text
// [Unverified] Pseudocode. Instruction operands and flag names are model-dependent.
LD  M1000                      // always ON
MODRD K1 H1000 K4              // slave 1, start register, 4 registers
// On completion flag: process the response data registers
// On timeout or error flag: increment error counter and retry
```

#### Delta Motion and Drives

- **Pulse-train outputs** on compact families drive stepper and servo drives using step/direction or CW/CCW pulses (frequency limits are model-dependent).
- **Motion modules and motion-capable CPUs** on AH500, AS, and AX add multi-axis control with position, speed, and cam functions. EtherCAT is used on the networked motion lines. [Unverified]
- **Delta VFD and servo drives** can be integrated over Modbus, CANopen, or EtherCAT, depending on the drive and the PLC.

---

### Fatek Controllers

#### Product Families

| Family | Typical Role | Notes |
| --- | --- | --- |
| **FBs series** | Main compact and expandable PLC family | Expansion modules, communication boards, high-speed counters, and pulse outputs |
| **FBe series** | Cost-effective variant of the FB platform | Fewer features than FBs. [Unverified] |
| **B1 / B1z series** | Entry-level compact controllers | Simple machine and building applications [Unverified] |

Naming conventions (digit counts, letter suffixes for power and output types) differ among models. [Unverified] Confirm the part number structure in the current Fatek catalog.

#### Engineering Software

| Tool | Purpose |
| --- | --- |
| **WinProladder** | Main programming and monitoring software, with ladder editing, register tables, and online monitoring |
| **FvDesigner** | HMI configuration software for Fatek HMI products [Unverified] |
| **Communication utilities** | Used for settings and diagnostics over serial or Ethernet |

#### Memory Areas (Conceptual)

| Device | Type | Description |
| --- | --- | --- |
| `X` / `Y` | Bit | Physical inputs and outputs |
| `M` | Bit | Internal relays, with volatile and retentive ranges |
| `S` | Bit | Step relays |
| `T` / `C` | Bit and word | Timers and counters |
| `R` | Word | Data registers, with battery-backed and special ranges |
| `D` | Word | Data registers |
| ROM registers | Word | Flash-backed storage ranges for data that must survive power loss [Unverified] |
| `WX`, `WY`, `WM`, `WS` | Word view | 16-bit word views of the bit areas [Unverified] |

[Unverified] Exact range counts, retentive areas, and word-view names depend on the model. Read the memory map in the manual for the exact CPU.

#### Fatek Programming Style

Fatek programming is ladder-centric. Application instructions are used for data transfer, arithmetic, comparison, shift, conversion, and communication. The following sample shows the seal-in pattern in conceptual form.

**Example: Seal-in in ladder form**

```text
  X0        X1                 Y0
--| |--+----|/|----------------( )--
|
  Y0   |
--| |--+
```

**Example: Equivalent instruction list (illustrative)**

```text
ORG  X0
OR   Y0
AND NOT X1
OUT  Y0
```

[Unverified] The mnemonics shown are representative of the Fatek ORG / OUT style. Verify the exact spelling and operand syntax in the WinProladder instruction reference.

#### Fatek Communication

| Interface | Notes |
| --- | --- |
| **Fatek standard protocol** | Frame-based master/slave protocol with a start character, station number, command code, data, checksum, and end character. Used by WinProladder and some HMIs and SCADA drivers |
| **Modbus RTU / ASCII** | Serial master or slave, depending on the port and configuration |
| **Modbus TCP / Ethernet** | Via Ethernet communication boards or modules (for example, the FBs-CBE class) [Unverified] |
| **Other fieldbuses** | Communication modules for additional networks exist for some models [Unverified] |

**Key Points**

- Check the port configuration (baud rate, parity, station number) on both sides when a serial link fails. These are the most common causes of silent communication faults.
- When using Modbus, confirm how Fatek registers map to Modbus addresses and whether the documentation uses one-based or zero-based numbering.

#### Fatek Special Functions

- **High-speed counters** on compact CPUs for encoders and pulse counting (channels and maximum frequency vary by model).
- **Pulse outputs** for stepper and servo axes (frequency and channel count vary by model).
- **Expansion modules** for analog I/O, temperature (RTD and thermocouple), and communication.

---

### Panasonic Controllers

#### Product Families

| Family | Typical Role | Notes |
| --- | --- | --- |
| **FP0R** | Compact, small machines | Control units with a small footprint, expansion via FP0 modules |
| **FP-X / FP-XH** | Compact with strong expansion options | Communication cassettes, expansion modules, and built-in features that vary by version |
| **FPΣ (FP-Sigma)** | Compact with expansion units | Integrated high-speed counter and pulse output (model-dependent) |
| **FP0H** | Newer compact platform | [Unverified] Feature set varies by variant |
| **FP2 / FP2SH** | Modular, legacy | Rack-based. [Unverified] Largely superseded by FP7 in new designs |
| **FP7** | Modern modular PLC | Built-in Ethernet, SD card, USB, IEC 61131-3 programming via Control FPWIN Pro7 |

[Inference] FP7 is the modern flagship of the FP line, and older compact families remain in service in many installations. Check the current Panasonic catalog for availability and lifecycle status.

#### Engineering Software

| Tool | Purpose |
| --- | --- |
| **FPWIN GR** | Classic ladder and instruction-list programming for FP0R, FPΣ, FP-X, and other compact families |
| **Control FPWIN Pro** | IEC 61131-3 environment (LD, FBD, ST, SFC, IL) for compact families and FP2 |
| **FPWIN GR7** | Ladder-oriented tool for FP7 |
| **Control FPWIN Pro7** | IEC 61131-3 environment for FP7 |
| **Configurator / network tools** | For MEWNET and related network settings |

#### Memory Areas

| Device | Type | Description |
| --- | --- | --- |
| `X` / `Y` | Bit | External inputs and outputs, with word views `WX` and `WY` |
| `R` | Bit | Internal relays, with word view `WR`. Special relays occupy a defined range |
| `L` | Bit | Link relays for PLC link networks, with word view `WL` |
| `T` / `C` | Bit | Timer and counter contacts, with elapsed value `EV` and set value `SV` |
| `DT` | Word | General data registers. Special data registers occupy a defined range |
| `LD` | Word | Link data registers for PLC link networks |
| `IX` / `IY` | Word | Index registers for indirect addressing |
| `K`, `H` | Constants | Decimal and hexadecimal constants |

Timer and counter numbers share a common number area in FP-class controllers. The boundary between timers and counters is set in a system register, so a number used as a timer cannot also be used as a counter. [Unverified] Confirm the default boundary and how it can be changed for the specific model.

#### Panasonic Instruction List Examples

**Example: Seal-in**

```text
ST   X0       // start
OR   Y0       // seal-in
AN/  X1       // stop
OT   Y0
```

**Example: On-delay timer**

```text
ST   X0
TMX  0, K50   // timer 0, preset 50
ST   T0
OT   Y1
```

Timer instruction variants select the time base (for example, 1 ms, 10 ms, 100 ms, or 1 s). [Inference] With a 100 ms base, `K50` gives $50 \times 0.1 = 5\ s$. Confirm the instruction names and time-base units in the instruction reference for the specific family.

**Output**

| Condition | Result |
| --- | --- |
| `X0` pressed, `X1` healthy | `Y0` turns on and latches |
| `X1` opens | `Y0` turns off |
| `X0` held for 5 s | `T0` contact closes and `Y1` turns on |

#### Panasonic IEC 61131-3 Example (Control FPWIN Pro Style)

In Control FPWIN Pro and Pro7, the standard IEC timers and edge detectors are available, and logic can be written in ST.

**Example**

```iecst
FUNCTION_BLOCK FB_ConveyorZone
VAR_INPUT
    xEnable      : BOOL;
    xEntrySensor : BOOL;
    xExitSensor  : BOOL;
    xDriveOK     : BOOL;
    xReset       : BOOL;
END_VAR
VAR_OUTPUT
    xRun         : BOOL;
    xJam         : BOOL;
END_VAR
VAR
    tonJam       : TON;
    rtReset      : R_TRIG;
END_VAR

// Jam detection: entry sensor blocked while exit sensor stays clear
tonJam(IN := xRun AND xEntrySensor AND NOT xExitSensor, PT := T#8S);
IF tonJam.Q THEN
    xJam := TRUE;
END_IF

rtReset(CLK := xReset);
IF rtReset.Q AND NOT tonJam.Q THEN
    xJam := FALSE;
END_IF

xRun := xEnable AND xDriveOK AND NOT xJam;
```

**Output**

| Condition | Result |
| --- | --- |
| Enable and drive OK, no jam | `xRun` TRUE |
| Entry sensor blocked for 8 s with exit clear | `xJam` TRUE and `xRun` FALSE |
| Jam cleared and reset edge | `xJam` FALSE, run permitted again |

#### Panasonic Communication

| Interface | Notes |
| --- | --- |
| **MEWTOCOL-COM** | Panasonic's serial and Ethernet command protocol, with a text-based request and response format. Widely supported by HMIs and SCADA drivers |
| **MEWTOCOL7-COM** | Extended variant for the FP7 platform [Unverified] |
| **Modbus RTU** | Master and slave on serial ports of many models |
| **Modbus TCP / Ethernet** | Built in on FP7 and available through Ethernet options on some compact models [Unverified] |
| **PLC Link (MEWNET)** | Shared link relays and link registers between PLCs without explicit messaging code |

A MEWTOCOL-COM frame has this general structure:

```text
<start char><station number><#><command code><parameters><BCC><terminator>
```

where the BCC is a block check character computed over the frame. [Unverified] Command codes, parameter layout, and the BCC algorithm should be taken from the MEWTOCOL manual for the specific model.

---

### Cross-Vendor Programming Pattern Comparison

| Pattern | Delta (IL) | Fatek (IL, illustrative) | Panasonic (IL) |
| --- | --- | --- | --- |
| Start a rung with a contact | `LD X0` | `ORG X0` | `ST X0` |
| Start with a negated contact | `LDI X0` | `ORG NOT X0` | `ST/ X0` |
| Series contact | `AND X1` | `AND X1` | `AN X1` |
| Series negated contact | `ANI X1` | `AND NOT X1` | `AN/ X1` |
| Parallel contact | `OR Y0` | `OR Y0` | `OR Y0` |
| Output coil | `OUT Y0` | `OUT Y0` | `OT Y0` |
| Set / reset | `SET Y1` / `RST Y1` | `SET` / `RST` style [Unverified] | `SET` / `RST` |
| Timer | `TMR T0 K50` | Timer instruction [Unverified] | `TMX 0, K50` |

[Unverified] The Fatek column is representative. Mnemonic spelling and operand format must be confirmed in the WinProladder reference.

---

### Analog Signal Scaling

Raw analog values depend on the module, the configured range, and the platform. A scaling function should therefore take the raw range as parameters:

$$y = y_{min} + \frac{x - x_{min}}{x_{max} - x_{min}} \times (y_{max} - y_{min})$$

**Example**

```iecst
FUNCTION F_Scale : REAL
VAR_INPUT
    iRaw    : INT;
    iRawMin : INT;
    iRawMax : INT;
    rEngMin : REAL;
    rEngMax : REAL;
END_VAR
VAR
    rSpan   : REAL;
    rRaw    : REAL;
END_VAR

rSpan := INT_TO_REAL(iRawMax) - INT_TO_REAL(iRawMin);
IF rSpan = 0.0 THEN
    F_Scale := rEngMin;          // avoid division by zero
    RETURN;
END_IF

// Clamp raw value to configured range
IF iRaw < iRawMin THEN
    rRaw := INT_TO_REAL(iRawMin);
ELSIF iRaw > iRawMax THEN
    rRaw := INT_TO_REAL(iRawMax);
ELSE
    rRaw := INT_TO_REAL(iRaw);
END_IF

F_Scale := rEngMin + ((rRaw - INT_TO_REAL(iRawMin)) / rSpan) * (rEngMax - rEngMin);
```

**Output**

For a 4–20 mA pressure transmitter mapped to a raw range of 0 to 4000 (a hypothetical module range) and an engineering range of 0 to 10 bar, a raw value of 1000 gives:

$$y = 0 + \frac{1000 - 0}{4000 - 0} \times (10 - 0) = 2.5\ bar$$

[Unverified] Real modules use different raw ranges (for example, 0 to 4000, 0 to 8000, 0 to 32000, or signed ranges). Many modules also have built-in scaling and offset parameters. Confirm against the module manual, and verify live-zero (4 mA) handling.

---

### Pulse Output Frequency Calculation

For positioning with stepper or servo drives using pulse-train outputs, the required frequency is:

$$f = \frac{v}{p} \times N_{ppr}$$

where $v$ is the linear speed, $p$ is the travel per motor revolution, and $N_{ppr}$ is the number of pulses per revolution configured in the drive.

**Example**

A lead screw advances $p = 10\ mm$ per revolution, the drive is set to $N_{ppr} = 10000$ pulses per revolution, and the target speed is $v = 200\ mm/s$.

$$f = \frac{200}{10} \times 10000 = 200000\ Hz = 200\ kHz$$

If the PLC's pulse output cannot reach this frequency, reduce the pulses per revolution (increase the drive electronic gear ratio), reduce the speed, or move to a fieldbus-based motion solution (such as EtherCAT or CANopen motion). Maximum pulse frequencies depend on the model and on the output type (transistor versus relay). Relay outputs cannot be used for pulse outputs.

---

### Project Workflow

```mermaid
flowchart TD
    A[Define I/O list and functional specification] --> B[Select vendor family and CPU model]
    B --> C[Create project and set CPU type, memory, and system registers]
    C --> D[Define I/O addresses and symbols]
    D --> E[Write logic: ladder / IL / ST per tool capability]
    E --> F[Compile and check errors]
    F --> G{Hardware available?}
    G -- No --> H[Use simulator if supported]
    G -- Yes --> I[Configure communication port and connect]
    H --> I
    I --> J[Download program and settings]
    J --> K[Commission: monitor, force with procedure, tune]
    K --> L[Set password protection and back up project]
```

---

### Platform Selection Guide

```mermaid
flowchart TD
    A[Define application] --> B{Main need}
    B -- Drive, servo, HMI from one vendor --> C[Delta DVP / AS / AH500 / AX]
    B -- Lowest cost, simple compact machine --> D[Fatek FBs / FBe / B1 or Delta DVP-S series]
    B -- IEC 61131-3 with modular expansion and Ethernet --> E[Panasonic FP7 or Delta AS / AH500]
    B -- Existing installed base --> F[Stay with the installed vendor family]
    C --> G{Motion axes}
    G -- Few pulse axes --> H[Pulse output models]
    G -- Many synchronized axes --> I[EtherCAT motion controller or module]
    E --> J[Confirm network and I/O requirements against catalog]
    D --> J
```

---

### Cybersecurity and Access Protection

These platforms commonly rely on serial and legacy protocols (Modbus, MEWTOCOL-COM, Fatek protocol) that offer no authentication or encryption, so protection depends on architecture and device settings.

- Segment control networks and restrict engineering access with firewalls, VPN, or managed switches, following IEC 62443 guidance.
- Set **program and upload passwords** where the CPU and software support them. [Unverified] The protection levels (read, write, upload, and so on) differ by vendor and model.
- Disable unused communication ports and services, and change default station numbers and IP addresses where practical.
- Avoid exposing Modbus TCP or vendor-specific ports to untrusted networks.
- Keep firmware and engineering software current and review release notes for security fixes.
- Store project backups in controlled storage and record the firmware, software, and password-policy versions with each backup.

---

### Migration and Interoperability

| Scenario | Notes |
| --- | --- |
| **Delta DVP to AS / AH500** | [Inference] Concepts and many device types are similar. ISPSoft provides a project path, but instruction sets, memory ranges, and hardware configuration need review |
| **Panasonic FPWIN GR to Control FPWIN Pro** | Conversion is possible within the same vendor tools, but verify instruction mapping and system registers |
| **Panasonic FP2 to FP7** | [Inference] A migration is a re-engineering task with hardware and software review |
| **Fatek WinProladder across families** | Within the same family, projects generally transfer with CPU type changes. Verify register ranges |
| **Cross-vendor migration** | No automatic conversion. Rebuild from the function specification, I/O list, and logic documentation |
| **IEC 61131-3 portable logic** | Function blocks written in standard ST (such as the examples in this reference) port well, but declarations, libraries, and I/O mapping must be adapted |

---

### Best Practices

1. **Maintain a master I/O list** with the physical terminal, the device address, the symbolic name, and the wiring type (NO or NC) for every point.
2. **Confirm numbering conventions** (octal, hexadecimal, or decimal) before addressing I/O or building communication maps.
3. **Use symbols and comments** even in device-addressed tools. Document every register block used for external interfaces.
4. **Reserve address blocks** for SCADA, HMI, and gateway exchange, and keep them stable across projects.
5. **Understand retentive areas.** Place only values that must survive power loss in latched or flash-backed ranges, and avoid cyclically writing to flash-backed storage because flash endurance is limited. [Inference]
6. **Handle faults explicitly.** Include communication timeouts, sensor-out-of-range checks, feedback supervision, and drive-fault handling.
7. **Control scan time** by limiting heavy loops, large data moves, and excessive communication instructions per scan.
8. **Use interrupts and high-speed functions** for time-critical inputs, and do not rely on scan-based inputs for fast events.
9. **Keep safety functions on certified safety hardware**, not on standard inputs and outputs.
10. **Pin and record versions** of the CPU firmware, expansion modules, and engineering software, and archive the project before every commissioning change.

---

### Common Issues and Troubleshooting

| Symptom | Likely Causes | Actions |
| --- | --- | --- |
| Cannot connect to the PLC | Wrong COM port, baud rate, parity, or station number. Wrong driver in the communication manager. Cable pinout | Verify port settings on both sides, test the cable, and verify the selected driver (for example, COMMGR on Delta) |
| Communication works intermittently | Missing RS-485 termination or bias, ground differences, noise | Add termination at the bus ends, use shielded twisted pair, check grounding |
| Modbus data off by one register | Zero-based versus one-based addressing confusion | Verify the mapping convention in the documentation and the master's configuration |
| Wrong I/O point activates | Octal or hexadecimal numbering mistake, or the address was miscounted when mapping to terminals | Compare the I/O list with the terminal labels and check the base of the numbering |
| Timer runs at the wrong speed | Different time base for the timer number or instruction variant | Check the time-base rule for that timer number or instruction |
| Timer or counter conflict (Panasonic) | Same number used for both a timer and a counter | Check the system register boundary and reassign numbers |
| Retained data lost on power cycle | Value placed in a non-retentive range, battery depleted, or memory cleared on download | Move the value to a retentive range, check battery status, and review download options |
| Scan time too long or watchdog error | Excessive loops, heavy communication instructions, large block moves | Measure scan time, optimize the program, and reduce communication load |
| Pulse axis loses steps | Frequency above the output limit, acceleration too high, or relay output used | Check maximum frequency, ramp settings, and output type |
| Analog value incorrect | Range mismatch between module configuration, signal type, and scaling | Verify the channel configuration, wiring, and scaling parameters |

---

**Conclusion**

Delta, Fatek, and Panasonic controllers share the device-addressed memory model, scan-based execution, and dense application-instruction sets typical of compact PLCs. They differ in tools, instruction sets, memory maps, and communication stacks. Delta stands out for its broad ecosystem of PLCs, drives, HMI, and motion. Panasonic offers a clear IEC 61131-3 route through Control FPWIN Pro and Pro7 along with the modern FP7. Fatek provides cost-effective ladder-centric compact controllers. Reliable work on any of them depends on verifying addressing conventions, retentive memory behavior, communication settings, and model-specific limits against the current vendor documentation, and on keeping logic structured enough to be re-implemented on another platform when required.

**Related Topics**

- IEC 61131-3 Structured Text and function block design for portability
- Delta ISPSoft project structure, POUs, and function block libraries
- Delta COMMGR configuration and Delta VFD control over Modbus
- Delta AX and EtherCAT motion control
- Fatek WinProladder register tables and communication parameter setup
- Panasonic MEWTOCOL-COM and PLC Link (MEWNET) configuration
- Panasonic FP7 and Control FPWIN Pro7 programming
- Modbus RTU and Modbus TCP register mapping and troubleshooting
- Pulse-train positioning and high-speed counter configuration
- PLC program migration between vendor platforms
- IEC 62443 cybersecurity measures for legacy industrial protocols
- Project backup, version control, and change management for PLC software
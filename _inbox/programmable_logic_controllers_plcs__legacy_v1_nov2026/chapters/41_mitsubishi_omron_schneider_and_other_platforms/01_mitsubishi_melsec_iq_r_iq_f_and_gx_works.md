## Mitsubishi MELSEC iQ R, iQ F, and GX Works


### Overview

**MELSEC iQ-R** and **MELSEC iQ-F** are Mitsubishi Electric's two main current PLC platforms. Both are programmed with the same engineering software, **GX Works3**, which is part of the **MELSOFT iQ Works** suite.

- **iQ-R** is the modular, high-end platform. It succeeds the Q series and is used for mid-size to large machines and process lines. It supports multi-CPU architectures, safety, redundancy, process control, motion, and C-language controllers.
- **iQ-F** (the FX5 family: FX5U, FX5UC, FX5UJ, FX5S) is the compact, "brick-style" platform. It succeeds the FX3 family and is used for small to medium machines. It has built-in I/O, Ethernet, high-speed counters, and pulse outputs.
- **GX Works3** is the IEC 61131-3-oriented engineering tool for both families. It provides label (symbolic) programming, structured ladder, ST, FBD/LD, function blocks, module labels, simulation, and diagnostics.

**Key Points**

- iQ-R and iQ-F share one engineering tool but have different hardware architectures, capacities, and address conventions. Notably, iQ-R uses **hexadecimal** X/Y addresses and iQ-F uses **octal** X/Y addresses.
- Specifications (model lineups, step counts, speeds, supported modules, GX Works3 and firmware requirements) change by hardware revision and software version. Items marked [Unverified] must be checked in the current Mitsubishi catalog and manuals.
- Always match the GX Works3 version to the CPU module's firmware version, because newer CPU functions require newer GX Works3 releases.

### Platform Positioning

| Aspect | MELSEC iQ-R | MELSEC iQ-F (FX5) |
| --- | --- | --- |
| Form factor | Modular: base unit, power supply, CPU, I/O and intelligent modules | Compact CPU with built-in I/O, plus adapters and extension modules |
| Typical scale | Mid to large systems | Small to medium machines |
| CPU variants | Basic, High-performance, ENCPU (built-in network), Process, Safety, Redundant-capable, Motion, C Controller | FX5U, FX5UC, FX5UJ, FX5S |
| Program capacity | About 10K to 1200K steps depending on model [Unverified] | Tens of K steps (FX5U about 64K steps) [Unverified] |
| X/Y address notation | Hexadecimal (X0 to X1FFF) | Octal (X0 to X1777) |
| Multi-CPU | Up to 4 CPU modules sharing the system bus | Not applicable |
| Primary networks | CC-Link IE TSN, CC-Link IE Field, CC-Link IE Control, Ethernet | Built-in Ethernet, CC-Link IE Field Network Basic, plus optional CC-Link IE TSN and other masters |
| Engineering tool | GX Works3 | GX Works3 |
| Memory expansion | SD card, extended SRAM cassette | SD card |
| Typical use | Production lines, process plants, large machines, high-speed motion | Standalone machines, packaging, small assembly, utilities |

Related engineering products in the same ecosystem include MT Developer2 (Motion CPUs), GT Designer3 (GOT HMI), MX Component (PC communication library), and GX Works2 (legacy Q, L, and FX3 families).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="760" height="430" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111">MELSEC Platform and Engineering Overview (svg_diagram)</text>
<rect x="240" y="38" width="280" height="56" rx="6" fill="#f3f3f3" stroke="#555" stroke-width="2" />
<text x="380" y="62" text-anchor="middle" font-weight="bold" fill="#111">Engineering PC</text>
<text x="380" y="80" text-anchor="middle" fill="#111">GX Works3 (MELSOFT iQ Works)</text>
<line x1="380" y1="94" x2="380" y2="136" stroke="#555" stroke-width="2" />
<rect x="15" y="136" width="730" height="40" rx="6" fill="#fff4d6" stroke="#b80" stroke-width="2" />
<text x="380" y="153" text-anchor="middle" font-weight="bold" fill="#111">Networks</text>
<text x="380" y="169" text-anchor="middle" fill="#111">Ethernet (SLMP, MC protocol, Modbus/TCP, OPC UA) and CC-Link IE (TSN, Field, Field Basic)</text>
<line x1="225" y1="176" x2="225" y2="200" stroke="#555" stroke-width="2" />
<line x1="602" y1="176" x2="602" y2="200" stroke="#555" stroke-width="2" />
<rect x="15" y="200" width="420" height="150" rx="6" fill="#e6f0fb" stroke="#2a62a8" stroke-width="2" />
<text x="225" y="220" text-anchor="middle" font-weight="bold" fill="#111">MELSEC iQ-R (modular, base unit)</text>
<rect x="27" y="232" width="60" height="58" rx="4" fill="#fff" stroke="#2a62a8" />
<text x="57" y="266" text-anchor="middle" font-size="11" fill="#111">Power</text>
<rect x="95" y="232" width="60" height="58" rx="4" fill="#fff" stroke="#2a62a8" />
<text x="125" y="266" text-anchor="middle" font-size="11" fill="#111">CPU</text>
<rect x="163" y="232" width="60" height="58" rx="4" fill="#fff" stroke="#2a62a8" />
<text x="193" y="266" text-anchor="middle" font-size="11" fill="#111">DI / DO</text>
<rect x="231" y="232" width="60" height="58" rx="4" fill="#fff" stroke="#2a62a8" />
<text x="261" y="266" text-anchor="middle" font-size="11" fill="#111">AI / AO</text>
<rect x="299" y="232" width="60" height="58" rx="4" fill="#fff" stroke="#2a62a8" />
<text x="329" y="266" text-anchor="middle" font-size="11" fill="#111">Position</text>
<rect x="367" y="232" width="60" height="58" rx="4" fill="#fff" stroke="#2a62a8" />
<text x="397" y="266" text-anchor="middle" font-size="11" fill="#111">Network</text>
<text x="225" y="315" text-anchor="middle" fill="#111">Main base + extension bases, multi-CPU up to 4</text>
<text x="225" y="335" text-anchor="middle" fill="#111">Safety, Process, Motion, C Controller CPUs</text>
<rect x="460" y="200" width="285" height="150" rx="6" fill="#fde8e8" stroke="#a33" stroke-width="2" />
<text x="602" y="220" text-anchor="middle" font-weight="bold" fill="#111">MELSEC iQ-F (compact, FX5)</text>
<rect x="472" y="232" width="50" height="58" rx="4" fill="#fff" stroke="#a33" />
<text x="497" y="266" text-anchor="middle" font-size="11" fill="#111">Adapter</text>
<rect x="530" y="232" width="110" height="58" rx="4" fill="#fff" stroke="#a33" />
<text x="585" y="258" text-anchor="middle" font-size="11" fill="#111">CPU module</text>
<text x="585" y="274" text-anchor="middle" font-size="11" fill="#111">built-in I/O</text>
<rect x="648" y="232" width="85" height="58" rx="4" fill="#fff" stroke="#a33" />
<text x="690" y="258" text-anchor="middle" font-size="11" fill="#111">Extension /</text>
<text x="690" y="274" text-anchor="middle" font-size="11" fill="#111">Intelligent</text>
<text x="602" y="315" text-anchor="middle" fill="#111">FX5U, FX5UC, FX5UJ, FX5S</text>
<text x="602" y="335" text-anchor="middle" fill="#111">Built-in Ethernet, SD card, high-speed I/O</text>
<line x1="225" y1="350" x2="225" y2="375" stroke="#555" stroke-width="2" />
<line x1="602" y1="350" x2="602" y2="375" stroke="#555" stroke-width="2" />
<rect x="15" y="375" width="730" height="42" rx="6" fill="#f3f3f3" stroke="#555" stroke-width="2" />
<text x="380" y="393" text-anchor="middle" font-weight="bold" fill="#111">Field layer</text>
<text x="380" y="409" text-anchor="middle" fill="#111">Sensors, actuators, servo and inverter drives, remote I/O, GOT HMI</text>
</svg>

### MELSEC iQ-R Architecture

#### CPU Module Families

| CPU Family | Example Models | Purpose |
| --- | --- | --- |
| Basic model | R00CPU, R01CPU, R02CPU | Entry-level, smaller programs |
| High-performance model | R04CPU, R08CPU, R16CPU, R32CPU, R120CPU | General-purpose control, large programs, multi-CPU |
| Built-in network model | R04ENCPU, R08ENCPU, R16ENCPU, R32ENCPU, R120ENCPU | High-performance CPU with built-in network function (CC-Link IE) |
| Process CPU | R08PCPU, R16PCPU, R32PCPU, R120PCPU | Process control with PID/process instructions, redundant systems |
| Safety CPU | R08SFCPU, R16SFCPU, R32SFCPU, R120SFCPU | Safety functions (used with a safety function module) |
| Motion CPU | R16MTCPU, R32MTCPU, R64MTCPU | Multi-axis motion control programmed with MT Developer2 |
| C Controller | R12CCPU-V | C/C++ real-time programs on a VxWorks-based module, beside a PLC CPU |

[Unverified: the exact model lineup, program capacity per model (for example R04CPU about 40K steps up to R120CPU about 1200K steps), and firmware dependencies. Confirm in the current catalog.]

Mitsubishi catalogs quote very short basic instruction times for the fastest models, on the order of a nanosecond for a contact instruction. Real scan time depends on program content, refresh volume, and network load, so benchmark the actual application.

#### Hardware Structure

- **Base units:** a main base unit (for example R35B, R38B, R312B: 5, 8, 12 slots) holds the power supply, CPU, and modules. Extension base units (R6xB series) add slots. A system can have multiple extension bases (up to 7 per manual [Unverified]).
- **Power supply modules:** the R6xP series, for AC or DC input. Check the current budget of the base against the module draw.
- **System bus:** a high-speed backplane bus links modules and, in multi-CPU systems, the CPU modules. Intelligent modules exchange data through the bus using **refresh** or direct access.
- **Memory:** the CPU holds program memory, a shared device/label memory, and data memory. Memory is expandable with an SD memory card and (on some models) an extended SRAM cassette.
- **Battery:** battery-backed memory retains latch devices and the clock. Replace the battery on schedule and monitor the BAT LED and related special relays.
- **CPU interfaces:** a RUN/STOP/RESET switch, status LEDs (for example READY, ERR, RUN, USER, BAT), an SD card slot, and USB and Ethernet ports.

#### I/O and Intelligent Modules (Examples)

| Category | Example Modules | Notes |
| --- | --- | --- |
| Digital input | RX10 (AC), RX40C7, RX41C4 (DC) | 16 or 32 points |
| Digital output | RY10R2 (relay), RY40NT5P, RY41NT2P (transistor) | Check sink/source and current ratings |
| Analog | R60AD4, R60DA4 and related models; temperature input R60RD8-G, R60TD8-G | Resolution and ranges depend on the model and settings |
| Positioning (pulse) | RD75P2, RD75P4, RD75D2, RD75D4 | Open-collector or differential pulse trains |
| Simple motion | RD77MS2/4/8/16 (SSCNET III/H), RD77GF4/8/16/32 (CC-Link IE Field), RD78G4/8/16 (CC-Link IE TSN) | Parameter-based multi-axis positioning |
| High-speed counter | RD62P2, RD62D2 | Encoder and pulse counting |
| Networks | RJ71GN11-T2 (CC-Link IE TSN), RJ71GF11-T2 (CC-Link IE Field), RJ71EN71 (Ethernet and CC-Link IE), RJ71EIP91 (EtherNet/IP), RJ71PN92 (PROFINET IO), RJ71PB91V (PROFIBUS-DP), RJ71C24 (serial) | Module availability varies |
| Information | RD81OPC96 (OPC UA server), RD81MES96N (MES interface), RD81DL96 (high-speed data logger) | IT/OT integration |

[Unverified: module model numbers and functions can change. Confirm against the module configuration list in GX Works3 and the current catalog.]

#### Multiple CPU Configuration

An iQ-R system can host up to four CPU modules (CPU No.1 to No.4). A typical split is a PLC CPU for sequence control plus a Motion CPU or C Controller for real-time motion or C code. CPUs exchange data through **CPU buffer memory** (multiple CPU shared memory) and refresh settings, and start synchronously according to the multiple CPU parameters. Design the shared-data map explicitly and keep each CPU's responsibilities clear.

#### Safety, Redundancy, and Process Options

- **Safety CPU:** executes safety programs with separate safety logic and safety-related I/O or CC-Link IE Field safety remote stations. Certification levels (for example up to SIL3/PL e) depend on the product and system configuration [Unverified]. Follow the safety manual, because safety programs have restricted instructions and a separate project workflow.
- **Redundancy:** Process CPUs can form a redundant pair through a redundant function module (R6RFM) with tracking cables. The standby CPU takes over on failure of the control system.
- **Process control:** the Process CPU provides process-control instruction sets (PID loop control and related function blocks) and online program change suited to continuous operation.

### MELSEC iQ-F Architecture

#### CPU Modules and Expansion

| Item | Description |
| --- | --- |
| FX5U | Main general-purpose CPU. Built-in I/O (for example 32, 64, or 80 points), AC or DC power variants, relay or transistor outputs, built-in analog (2 inputs, 1 output), RS-485, Ethernet, SD card |
| FX5UC | Compact, connector-type CPU with DC power |
| FX5UJ | Smaller, lower-cost CPU for simpler machines |
| FX5S | Compact entry model |
| Adapters | Mounted on the left of the CPU. Serial (RS-232C, RS-485), analog (AD/DA, temperature) and other adapters |
| Extension modules | Mounted on the right: additional DI/DO and intelligent modules (analog, temperature control, network masters, positioning) |

[Unverified: model names, I/O counts, and the maximum number of extension modules vary by CPU. Verify in the FX5 user's manual.]

Model suffixes encode power, output type, and wiring polarity. For example, R means relay output and T means transistor output. ES/ESS usually indicates AC power and DS/DSS DC power, with SS meaning source-type I/O. Check the hardware manual before wiring.

#### Built-In Functions

- **High-speed counters and pulse inputs:** built-in counters on the input terminals, up to the order of 200 kHz on suitable terminals [Unverified: confirm per model].
- **Pulse output and positioning:** transistor-output models drive several axes directly, with positioning instructions such as `DRVI` (relative), `DRVA` (absolute), `PLSV` (variable speed), and `ZRN` (zero return), plus a table-based operation setting in GX Works3 [Unverified: axis count and speeds per model].
- **Ethernet:** built-in port supporting SLMP/MC protocol, socket communication, and CC-Link IE Field Network Basic master function. Modbus/TCP and other protocols depend on the model and firmware.
- **Serial:** built-in RS-485 plus adapters for Modbus RTU, inverter communication, and non-procedural protocols.
- **SD card:** program backup, boot, data logging, and file storage.
- **Motion:** optional simple motion modules (for example FX5-40SSC-S and FX5-80SSC-S for SSCNET III/H) for servo systems.
- **Networks:** optional modules such as FX5-CCLGN-MS (CC-Link IE TSN), FX5-CCLIEF (CC-Link IE Field), FX5-ENET and FX5-ENET/IP, FX5-DP-M (PROFIBUS-DP), and FX5-ASL-M (AnyWireASLINK) [Unverified: confirm names and functions].

### Device and Address Model

#### Common Devices

| Device | Name | Type | Notes |
| --- | --- | --- | --- |
| X | Input | Bit | Hexadecimal on iQ-R, octal on iQ-F |
| Y | Output | Bit | Hexadecimal on iQ-R, octal on iQ-F |
| M | Internal relay | Bit | General-purpose bit memory |
| L | Latch relay | Bit | Retained through power loss |
| B | Link relay | Bit | Network link data |
| F | Annunciator | Bit | Fault flags for diagnostics |
| SM | Special relay | Bit | System flags (SM400 always ON) |
| D | Data register | Word | General-purpose word memory |
| W | Link register | Word | Network link data |
| SD | Special register | Word | System information |
| R, ZR | File register | Word | Extended data (R is bank-based, ZR is serial) |
| T, ST, LT, LST | Timers | Mixed | Timer unit set by parameter |
| C, LC | Counters | Mixed | LC is the 32-bit counter |
| Z, LZ | Index registers | Word / Double word | Indirect addressing |
| P, I | Pointers, interrupt pointers | Pointer | Jumps, subroutines, interrupts |
| U\G | Module buffer memory | Word | Direct access to intelligent module memory |

Frequently used special devices:

| Device | Function |
| --- | --- |
| SM400 | Always ON |
| SM401 | Always OFF |
| SM402 | ON for one scan after RUN begins |
| SM403 | OFF for one scan after RUN begins |
| SM410, SM412 | 0.1 s and 1 s clock pulses |

#### Addressing Notation: Hexadecimal Versus Octal

- **iQ-R:** X and Y are hexadecimal, so `X0` to `X9`, then `XA` to `XF`, then `X10`.
- **iQ-F:** X and Y are octal, so `X0` to `X7`, then `X10`. The addresses `X8` and `X9` do not exist.

The same address string therefore points at a different physical terminal on the two families. This is a common error when porting code between iQ-R and iQ-F.

**Example**

| Address | iQ-R physical point index | iQ-F physical point index |
| --- | --- | --- |
| X10 | 16 (hexadecimal 10) | 8 (octal 10) |

#### Labels

GX Works3 encourages **label programming**. Labels are symbolic variables, with these properties:

- **Global labels** are shared across programs. **Local labels** are private to a POU (program organization unit).
- Supported data types include Bit, Word [Signed], Double Word [Signed], FLOAT (Single Precision), FLOAT (Double Precision), String, Time, structures, arrays, and function block instances.
- A label can be allocated to a device automatically (the system chooses the memory) or assigned to a specific device manually.
- Attributes such as constant and latch (retain) are configurable.
- **Module labels** expose intelligent-module data (settings and I/O data) as named labels, replacing raw buffer-memory addresses such as `U1\G11`.

Array syntax in a label declaration uses ranges such as `ARRAY [0..9] OF INT`.

### Program Organization and Execution

#### Program Structure in GX Works3

GX Works3 organizes a project as follows:

- **Program files** (POU Programs) registered with an execution type.
- **Function blocks (FB)** and **functions (FUN)** for reusable logic, written in ladder, ST, or FBD/LD.
- **Task or execution types** that decide when a program runs.
- **Libraries** of standard functions and function blocks (timers, counters, edge detection, comparison, conversion, and so on), and Mitsubishi **module function blocks** for intelligent modules, typically named with an `M+` prefix [Unverified: verify names in the library list].

Programming languages available: Ladder diagram, Structured text (ST), FBD/LD, and SFC (MELSAP3 style) on supported CPUs and versions. Available languages and features differ by family. For example, check the FX5 manual for SFC support.

#### Execution Types

| Execution Type | Behavior |
| --- | --- |
| Initial | Runs once at the start of RUN, for initialization |
| Scan | Runs every scan, in registered priority order |
| Fixed scan | Runs at a fixed interval and interrupts scan programs |
| Event | Runs when an event or interrupt condition is satisfied |
| Standby | Registered but executed only when called by another program |

[Unverified: types available depend on the CPU family and version. The FX5 may offer a subset.]

#### Scan Cycle

```mermaid
flowchart TD
    A["Power on or STOP to RUN"] --> B["Initial processing: self-diagnostics, parameter and I/O check"]
    B --> C["Run initial execution type programs once"]
    C --> D["Input refresh and link refresh"]
    D --> E["Run scan execution type programs in priority order"]
    E --> F["END processing: output refresh, link refresh, service processing"]
    F --> G{"Constant scan enabled?"}
    G -- "Yes" --> H["Wait until constant scan time elapses"]
    G -- "No" --> D
    H --> D
    I["Fixed scan interval or event or interrupt"] -.-> J["Interrupts running programs and executes the registered program"]
```

The exact order and timing of refresh (I/O, link, intelligent module) are configurable and CPU-dependent. Verify them in the CPU module user's manual.

A simple scan time model is:

$$T_{scan} = T_{refresh} + T_{prog} + T_{END}$$

where $T_{refresh}$ covers I/O and network refresh, $T_{prog}$ is the sum of all program execution times, and $T_{END}$ is system and communication service time. The program part can be estimated as:

$$T_{prog} \approx \sum_{i} N_i \, t_i$$

where $N_i$ is the number of instructions of type $i$ and $t_i$ is its execution time [Inference: a planning estimate only, since actual times depend on operands and memory type]. The scan must satisfy $T_{scan} < T_{WDT}$, where $T_{WDT}$ is the watchdog timer setting (a typical default is 200 ms [Unverified]). Exceeding it stops the CPU with a watchdog error.

With **constant scan** enabled, the CPU holds the scan at a fixed time $T_{const}$ provided $T_{scan} \le T_{const}$. This gives repeatable timing for counting, filtering, and sampled calculations.

### GX Works3 Engineering Environment

#### Installation and Compatibility

- GX Works3 is a Windows application. Check the system requirements for the specific version [Unverified: supported Windows versions change by release].
- Project files use the `.gx3` extension. Legacy tools use `.gxw` (GX Works2) and `.gpj` (GX Developer).
- Match the GX Works3 version to the CPU firmware. Opening a project that uses newer functions in an older tool is limited or blocked.
- GX Works3 can import many projects from earlier tools for migration, but converted projects need review of devices, instructions, and special relays [Unverified: supported source formats and conversion scope].

#### Project Workflow

```mermaid
flowchart LR
    A["New project: series and CPU type"] --> B["Module configuration"]
    B --> C["System, CPU, and module parameters"]
    C --> D["Global labels and data types"]
    D --> E["Programs, FBs, and functions"]
    E --> F["Convert and build"]
    F --> G["Simulate with GX Simulator3"]
    G --> H["Write to PLC"]
    H --> I["Monitor, device test, diagnostics"]
    I --> J["Backup and documentation"]
```

**Example: iQ-R commissioning steps**

1. Create a new project and choose the series (RCPU), the CPU type (for example R08CPU), and a default programming language.
2. Build the **module configuration**: select the base unit and place power, CPU, I/O, and intelligent modules (or read the configuration from a connected CPU).
3. Set **parameters**: system parameters (I/O assignment, multiple CPU), CPU parameters (name, watchdog and RAS, device ranges, latch ranges, memory, boot, constant scan, interrupt and fixed-scan settings), and module parameters (Ethernet, CC-Link IE, analog, positioning).
4. Declare **global labels** and structures, and use **module labels** for intelligent modules.
5. Register programs and set the execution type and priority. Write ladder, ST, or FB logic.
6. **Convert/Build** and clear all errors and warnings.
7. Run **GX Simulator3** for logic checks, within the simulator's feature limits.
8. Set the **connection destination** (USB or Ethernet to the CPU) and use **Write to PLC** for parameters and programs. Some parameter changes take effect only after a CPU reset or power cycle.
9. Monitor in ladder or watch windows, use device test, and review the event history.
10. Save the project, and keep a versioned archive of the project, firmware versions, and parameter set.

#### Key GX Works3 Capabilities

- **Module configuration and navigation:** a graphical view of the system with a parameters tree and a module list.
- **Label editor:** table-based declaration of labels, arrays, structures, and FB instances.
- **Ladder, ST, and FBD/LD editors:** ladder editing, structured ST editing, and conversion for compile.
- **Online monitoring:** ladder monitor, watch windows, device batch monitor, and device test (forced set and reset).
- **Simulation:** GX Simulator3 runs programs without hardware, with limits on supported instructions and modules.
- **Online change:** modifies a running program with restrictions (CPU model and function dependent) [Unverified: scope depends on CPU and version].
- **Diagnostics:** module diagnostics, system monitor, and an **event history** that records errors and operations with timestamps.
- **Data logging and memory operations:** CPU or module data logging to the SD card on supported models, and memory/SD card operations.
- **Security settings:** file passwords, remote passwords, security key authentication, and IP filters on supported modules [Unverified: scope depends on product and version].
- **Documentation:** comments, device and label cross references, and printing.

### Programming Examples

#### Ladder: Seal-In Motor Start/Stop

Text (list) form of a classic latching circuit:



```
LD   X0      // Start pushbutton (normally open)
OR   Y10     // Seal-in by the output itself
ANI  X1      // Stop pushbutton wired normally closed (loses power -> stop)
OUT  Y10     // Motor contactor output
```

Here `X10` and `Y10` denote different physical points on iQ-R (hexadecimal) and iQ-F (octal). Address assignment follows the physical wiring.

#### ST: Start Delay With a Standard Timer Function Block



```
(* Global labels:
   bStart  : Bit            bound to start input
   bStop   : Bit            bound to stop input (NC wiring: TRUE = healthy)
   bMotor  : Bit            bound to motor contactor output
   tonDelay: TON            function block instance from the standard library *)

tonDelay(IN := bStart AND bStop, PT := T#2s);
bMotor := tonDelay.Q;
```

Library names and instance declaration details can differ slightly by GX Works3 version. Use the library browser to confirm the exact function block names.

#### Structured Text State Machine



```
(* Labels: uState : UINT; bRun, bFault, bDone : BOOL;
           tonStep : TON; *)

CASE uState OF
    0:  // Idle
        IF bRun AND NOT bFault THEN
            uState := 10;
        END_IF;

    10: // Start conveyor, delay before the next action
        tonStep(IN := TRUE, PT := T#3s);
        IF tonStep.Q THEN
            tonStep(IN := FALSE, PT := T#3s);
            uState := 20;
        END_IF;

    20: // Wait for completion
        IF bDone THEN
            uState := 0;
        END_IF;

    ELSE
        uState := 0;
END_CASE;

IF bFault THEN
    uState := 0;
END_IF;
```

Keep the state variable in a retentive or non-retentive label deliberately, and decide the restart behavior after a power loss.

#### User-Defined Function Block

Declare the labels in the FB editor, then write the body in ST.

| Class | Label | Type | Purpose |
| --- | --- | --- | --- |
| Input | bOpenCmd | Bit | Open command |
| Input | bOpenFb | Bit | Open limit switch |
| Input | bClosedFb | Bit | Closed limit switch |
| Input | tTimeout | Time | Travel timeout |
| Output | bValveOut | Bit | Valve solenoid |
| Output | bFault | Bit | Travel timeout fault |
| Internal | tonTravel | TON | Travel timer |



```
bValveOut := bOpenCmd;
tonTravel(IN := (bOpenCmd AND NOT bOpenFb) OR (NOT bOpenCmd AND NOT bClosedFb),
          PT := tTimeout);
bFault := tonTravel.Q;
```

Each FB instance keeps its own internal state, so one definition can serve many valves.

#### Analog Scaling

Analog input modules convert the signal to a digital value. A common range maps 4 to 20 mA to 0 to 32000 on iQ-R analog modules [Unverified: depends on module and the input range and resolution mode set in the module parameters]. Linear scaling to engineering units is:

$$E = E_{min} + \frac{D - D_{min}}{D_{max} - D_{min}} \left(E_{max} - E_{min}\right)$$

For a 0 to 10 bar sensor on 4 to 20 mA with $D_{min}=0$ and $D_{max}=32000$:

$$P = 10 \times \frac{D}{32000}$$



```
// ADC_Ch1_Digital is the module label (or U\G address) for CH1 digital output value.
// Replace with the actual module label from the module label list.
rPressure := INT_TO_REAL(ADC_Ch1_Digital) * 10.0 / 32000.0;
```

**Output**

For $D = 16000$, the result is $P = 5.0$ bar, which is the midpoint of the range.

For the iQ-F built-in analog input (0 to 10 V mapped to a 12-bit value, for example 0 to 4000 [Unverified]), replace the span with the documented range.

#### Common Instruction Families

| Family | Examples | Notes |
| --- | --- | --- |
| Contacts and outputs | LD, LDI, AND, ANI, OR, ORI, OUT, SET, RST, PLS, PLF | Basic ladder instructions |
| Transfer | MOV, DMOV, EMOV, BMOV, FMOV | D prefix is double-word, E prefix is floating-point |
| Arithmetic | +, -, *, /, and double-word and floating-point variants | Operand data type must match the instruction variant |
| Comparison | =, <>, >, <, >=, <= (and double-word variants) | Contact-style comparison |
| Program control | CALL, RET, FEND, FOR, NEXT, interrupt enable and disable | Subroutines and interrupts |
| Data conversion | INT_TO_REAL and similar functions, BCD, BIN | Use explicit conversion for typed labels |
| Pulse suffix | P | Execute on the rising edge of the input |

[Unverified: confirm instruction names and operands in the MELSEC iQ-R and iQ-F programming manuals for the exact CPU and version.]

### Communication and Networking

| Network or Protocol | iQ-R | iQ-F | Notes |
| --- | --- | --- | --- |
| Built-in Ethernet | Yes | Yes | Programming, SLMP, MC protocol, socket, and other functions by model |
| SLMP (Seamless Message Protocol) | Yes | Yes | Open request/response protocol for reading and writing devices |
| MC protocol (1E, 3E, 4E frames) | Yes | Yes | Mitsubishi's earlier frame family, which SLMP generalizes |
| Modbus/TCP, Modbus RTU | Via Ethernet module, CPU port, or serial module | Via Ethernet or serial adapter | Function availability varies |
| CC-Link IE TSN | RJ71GN11-T2, ENCPU variants | FX5-CCLGN-MS | Time-sensitive deterministic Ethernet at 1 Gbps |
| CC-Link IE Field | RJ71GF11-T2, ENCPU variants | FX5-CCLIEF | Gigabit control network |
| CC-Link IE Field Network Basic | CPU Ethernet port | CPU Ethernet port | Lower-cost 100 Mbps master function |
| CC-Link IE Control, MELSECNET/H | Yes, via modules | Not applicable | Controller-to-controller and legacy networks |
| EtherNet/IP, PROFINET IO, PROFIBUS-DP | Modules | Some modules | For mixed-vendor systems |
| OPC UA server | RD81OPC96 | Not applicable [Unverified] | IT/OT interoperability |
| Serial | RJ71C24 | Adapters, built-in RS-485 | Modbus RTU, non-procedural, inverter links |

#### Link Devices and Refresh

On CC-Link and CC-Link IE cyclic networks, data is exchanged in link devices:

- **RX, RY:** remote input and output bits.
- **RWr, RWw:** remote registers (read and write).
- **LB, LW:** link relay and link register areas for controller-to-controller links.

**Link refresh** copies link device areas to CPU devices (for example RX to X, or LW to W) according to the network parameters. Plan device ranges so that link refresh does not overwrite devices used for other purposes, and keep refresh data volume in mind when estimating scan time.

#### SLMP 3E Frame Example

The following example reads 5 words starting at `D100` using a binary 3E frame with Q/L-compatible device addressing (subcommand `0000`, 1-byte device code). Native iQ-R extended addressing uses a different subcommand and wider device fields. Verify the accepted frame form, the communication data code (binary or ASCII), and the port in the module parameters and the SLMP reference manual [Unverified: behavior varies with CPU firmware and Ethernet parameter settings].

Request bytes (hexadecimal):



```
50 00 00 FF FF 03 00 0C 00 10 00 01 04 00 00 64 00 00 A8 05 00
```

| Bytes | Meaning |
| --- | --- |
| 50 00 | Subheader (request) |
| 00 | Network number |
| FF | PC number |
| FF 03 | Request destination module I/O number (03FF) |
| 00 | Request destination station number |
| 0C 00 | Request data length (12 bytes follow) |
| 10 00 | Monitoring timer (0x0010 x 250 ms = 4 s) |
| 01 04 | Command 0401 (batch read) |
| 00 00 | Subcommand 0000 (word units) |
| 64 00 00 | Head device number 100 |
| A8 | Device code for D |
| 05 00 | Number of device points (5) |

```python
import socket
import struct


def recv_exact(sock, n):
    buf = b""
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("connection closed")
        buf += chunk
    return buf


def slmp_read_words(host, port, head_device, points, dev_code=0xA8, timeout=2.0):
    """Batch read of word devices using a 3E binary frame (compatible addressing)."""
    body = struct.pack("<HHH", 0x0010, 0x0401, 0x0000)    # timer, command, subcommand
    body += head_device.to_bytes(3, "little") + bytes([dev_code])
    body += struct.pack("<H", points)
    req = bytes([0x50, 0x00, 0x00, 0xFF, 0xFF, 0x03, 0x00])
    req += struct.pack("<H", len(body)) + body

    with socket.create_connection((host, port), timeout=timeout) as s:
        s.sendall(req)
        header = recv_exact(s, 9)                          # subheader..data length
        length = struct.unpack_from("<H", header, 7)[0]
        payload = recv_exact(s, length)
    end_code = struct.unpack_from("<H", payload, 0)[0]
    if end_code != 0:
        raise RuntimeError("SLMP end code 0x%04X" % end_code)
    return list(struct.unpack_from("<" + "H" * points, payload, 2))


# Example call (IP and port come from the Ethernet module parameters)
# print(slmp_read_words("192.168.3.10", 5007, 100, 5))
```

**Output**

A successful call returns a list such as `[0, 12, 345, 0, 7]`, the raw 16-bit values of D100 to D104. A non-zero end code indicates a protocol or device error.

**Security note:** SLMP and MC protocol as commonly deployed do not provide strong authentication or encryption by default [Inference: depends on configuration and module]. Restrict access with network segmentation, IP filters, firewalls, and remote password functions where available.

### Motion, Positioning, and Data Integration

- **Pulse positioning:** RD75-type modules (iQ-R) and built-in or adapter outputs (iQ-F) drive stepper and servo amplifiers with pulse trains.
- **Network-based simple motion:** RD77MS (SSCNET III/H), RD77GF (CC-Link IE Field), and RD78G (CC-Link IE TSN) modules provide multi-axis positioning, interpolation, and synchronous control from parameters set in the Simple Motion setting tool within GX Works3. On iQ-F, FX5-SSC modules provide a similar function.
- **Motion CPU:** the RnMTCPU runs motion programs (including Motion SFC) configured with MT Developer2, beside a PLC CPU in a multi-CPU system, for cam, synchronous, and high-axis-count applications.
- **Data logging and MES:** CPU SD card logging, RD81DL96 high-speed data logging, and RD81MES96N database or MES linking move data to IT systems without PC middleware.
- **HMI:** GOT series operator terminals (programmed in GT Designer3) connect over Ethernet or serial links and can access PLC devices directly.

### Diagnostics and Maintenance

| Symptom | Typical Cause | Action |
| --- | --- | --- |
| CPU ERR LED on, CPU stopped | Stop error: watchdog timeout, parameter error, program error | Read the event history and error code in GX Works3, correct, and reset |
| ERR LED flashing, CPU running | Continuation error: for example, intelligent module fault or battery low | Check module diagnostics and replace or repair the module |
| BAT LED on | Low or missing battery | Replace the battery, and check latch data and clock afterward |
| Module not recognized | I/O assignment mismatch or hardware fault | Compare the module configuration to the actual system, and read the configuration from the CPU |
| Cannot write to PLC | Password protection, mode, or version mismatch | Check security settings, CPU mode, and GX Works3 version |
| Network station faulty | Cable, switch, parameter, or IP duplication | Use the network diagnostics and link status devices |
| Timing instability | Long scan, heavy refresh, or interrupt conflicts | Review scan time monitors, use constant scan, and reduce refresh volume |
| Wrong terminal energized after migration | Hex versus octal addressing confusion | Re-map X/Y addresses against the wiring |

**Key diagnostic tools**

- **Event history** in GX Works3 records errors, power events, and operations.
- **Module diagnostics and system monitor** show module status and error details.
- **Scan time monitoring** through special registers (SD area) and the monitor displays shows current, minimum, and maximum scan time.
- **Special relays and registers** (SM, SD) expose error flags and operational data to the program for alarm handling.
- **Ethernet diagnostics, communication tests, and connection status** support network troubleshooting.

**Backup practice**

Back up the project, parameter files, firmware version list, and any SD card content. For iQ-R and iQ-F, store the exact GX Works3 version used so that the project can be reopened consistently.

### Security and Protection

- **Access control:** file passwords, remote passwords (for Ethernet module access), and security key authentication limit who can read or write programs and parameters [Unverified: availability and scope depend on CPU model and firmware].
- **Network protection:** IP filters, disabling unused protocols and ports, and placing controllers in a segmented OT network (for example IEC 62443 zones and conduits).
- **Change control:** use controlled project versions and keep the CPU RUN/STOP/RESET switch and key-switch practices consistent with site policy.
- **Operational safety:** do not rely on the standard CPU for safety functions. Use Safety CPUs and certified safety I/O with their documented procedures.

### Migration and Compatibility

- **From Q series to iQ-R:** the hardware is different, and program conversion is partly automated but needs review. Common differences include I/O numbering and base unit structure, device ranges and defaults, special relay and register numbers, instruction changes, memory layout, and the replacement of buffer-memory addressing with module labels and FBs. Mitsubishi publishes replacement handbooks for these transitions [Unverified: check the current documents and tool support].
- **From FX3 to iQ-F (FX5):** the FX5 retains octal X/Y addressing, which eases the transition, but instruction details, device ranges, and special devices differ. Expansion hardware is not interchangeable. FX5 provides compatibility accessories and adapters for some older FX modules [Unverified: scope].
- **Between iQ-F and iQ-R:** the engineering tool is the same, but programs are not directly portable. Plan address translation (octal to hexadecimal), device ranges, task settings, and different module sets.

### Selection and Design Guidance

1. Estimate I/O count, program size, number of motion axes, and network topology, then choose the family: iQ-F for compact machines with moderate I/O, iQ-R when capacity, multi-CPU, safety, redundancy, or process functions are needed.
2. Check CPU model against program step count and memory needs. Include headroom for growth.
3. Choose the control network by determinism and device ecosystem: CC-Link IE TSN for deterministic multi-vendor motion and I/O, CC-Link IE Field for cell controllers, Ethernet for IT/OT data exchange.
4. Use labels and function blocks for maintainability, and decide naming and structure conventions before coding.
5. Reserve device ranges for network refresh, retained data, and diagnostics so they never overlap.
6. Define latch (retentive) data deliberately, as it affects restart behavior after power loss.
7. Plan SD card and backup practice for programs, logs, and recipes.
8. Apply security settings and network segmentation from the start.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Confusing hexadecimal (iQ-R) and octal (iQ-F) X/Y addresses | Wrong terminal energized or monitored | Label wiring with physical addresses, and review the I/O assignment |
| Version mismatch between GX Works3 and CPU firmware | Write errors or missing functions | Maintain a version matrix per machine |
| Overlapping device ranges (link refresh and application) | Corrupted data | Keep a device allocation map |
| Using raw buffer-memory addresses without documentation | Hard-to-maintain code | Prefer module labels and Module FBs |
| Relying on default latch ranges | Unexpected retained or lost values | Set latch ranges explicitly in the CPU parameters |
| Long scan time from heavy refresh or loops | Watchdog error or sluggish response | Monitor scan time, trim refresh, use fixed-scan programs |
| Using online change without checking its limits | Failed or unsafe modification | Confirm supported changes, test in simulation, and follow site procedures |
| Treating SLMP as a secure protocol | Unauthorized read or write | Segment the network and restrict access |

**Conclusion**

MELSEC iQ-R and iQ-F cover the range from compact machines to large, multi-CPU, safety, and process systems. Both are engineered in GX Works3, which provides label-based programming, structured languages, function blocks, module labels, simulation, and diagnostics. Good results come from choosing the platform and CPU by capacity and function, keeping address conventions explicit (especially hexadecimal versus octal), matching software and firmware versions, planning network refresh and memory deliberately, and verifying every specification-dependent detail against the current Mitsubishi manuals.

**Related Topics**

- MELSEC iQ-R multiple CPU programming and shared memory design
- CC-Link IE TSN configuration and device commissioning
- Simple Motion modules and synchronous control setup in GX Works3
- Motion CPU programming with MT Developer2
- Safety CPU and Safety function module programming
- Process CPU, PID function blocks, and redundant system operation
- GX Works3 function block libraries and reusable code design
- GX Simulator3 testing and debugging techniques
- SLMP and MC protocol client development
- OPC UA, MES, and data logger modules for IT/OT integration
- GOT HMI integration with GT Designer3
- Migrating from Q series and FX3 programs to iQ-R and iQ-F
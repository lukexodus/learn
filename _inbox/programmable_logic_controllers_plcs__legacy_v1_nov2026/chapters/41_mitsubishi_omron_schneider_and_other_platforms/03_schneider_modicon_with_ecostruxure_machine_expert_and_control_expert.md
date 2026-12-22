## Schneider Modicon with EcoStruxure Machine Expert and Control Expert


### Introduction

**Modicon** is Schneider Electric's PLC and PAC (Programmable Automation Controller) brand. It is one of the oldest in industrial automation, since the original Modicon 084 introduced Modbus-based control in 1968. Today the portfolio is split across two engineering software environments under the **EcoStruxure** umbrella:

- **EcoStruxure Machine Expert** is for machine-builder controllers (the M2xx family, LMC motion controllers, and related devices). It is built on the **CODESYS V3** runtime and development platform. It is the successor of the SoMachine product line.
- **EcoStruxure Control Expert** is for process, infrastructure, and large-machine controllers (Modicon M340, M580, and legacy Premium/Quantum). It is the successor of Unity Pro and, before that, PL7.
- **EcoStruxure Machine Expert - Basic** is a lighter tool for entry-level controllers such as the M221 (successor of SoMachine Basic). It is mentioned here for completeness.

**IEC 61131-3 refresher:** This is the international standard defining PLC programming languages (Ladder Diagram, Function Block Diagram, Structured Text, Sequential Function Chart, Instruction List) and the program organization model (programs, function blocks, functions).

**CODESYS refresher:** CODESYS is a vendor-independent IEC 61131-3 development system and runtime used by many PLC manufacturers. Machine Expert uses it as its engine, so project structure and many features resemble other CODESYS-based tools.

**Key Points**

- "Modicon" names a hardware brand. The software you use depends on the controller family, not on the brand.
- Control Expert and Machine Expert are separate tools with different project models, memory models, and library ecosystems.
- Model numbers, memory sizes, port counts, supported protocols, and software compatibility change between firmware and software releases. Always verify against the current Schneider Electric catalog, the product compatibility tool, and the software release notes.

---

### Platform Landscape

#### Controller Families

| Family | Typical Role | Engineering Software | Notes |
| --- | --- | --- | --- |
| **Modicon M221** | Compact, cost-sensitive machines | Machine Expert - Basic | Fixed or expandable I/O, entry-level communication |
| **Modicon M241 / M251** | Mid-range machines | Machine Expert | Onboard Ethernet, serial, CANopen (model-dependent), TM3 expansion |
| **Modicon M262** | High-performance machines, IIoT-oriented | Machine Expert | Fast execution, onboard Ethernet, TM3/TM5 expansion, motion and data features (model-dependent) |
| **Modicon LMC058 / LMC078** | Motion-centric machines | Machine Expert | Motion bus (CANmotion, Sercos, or EtherCAT, model-dependent) |
| **Modicon M340** | Mid-range process and infrastructure | Control Expert | X80 modular I/O, in-rack or Ethernet communication modules |
| **Modicon M580** | High-end ePAC with Ethernet backplane | Control Expert | Ethernet-based architecture, redundancy, safety variants, cybersecurity features |
| **Modicon M580 Hot Standby** | Redundant process control | Control Expert | Two synchronized CPUs |
| **Modicon M580 Safety** | Functional safety plus standard control | Control Expert | Safety-certified CPU and safety I/O |
| **Modicon Premium / Quantum** | Legacy | Control Expert | [Unverified] Largely end-of-sale. Migration tooling toward M580 exists. |

[Inference] The M2xx and LMC controllers are mostly intended for machine builders. M340 and M580 are mostly intended for process, utility, and infrastructure applications. The boundary is not strict, and large machines can use M580.

#### Software Comparison

| Aspect | EcoStruxure Machine Expert | EcoStruxure Control Expert |
| --- | --- | --- |
| Heritage | SoMachine (CODESYS V3-based) | Unity Pro / PL7 (Schneider-proprietary IEC 61131-3 implementation) |
| Languages | LD, FBD, ST, SFC, CFC, IL | LD, FBD, ST, SFC, IL |
| Object-oriented extensions | Yes (methods, properties, interfaces, inheritance) | No |
| Reusable block concept | Function Blocks, Functions, Programs | Derived Function Blocks (DFB), Elementary Function Blocks (EFB), Functions |
| Data structures | Structures (DUT), enumerations, arrays | Derived Data Types (DDT), IODDT, Device DDT, arrays |
| Memory model | Symbolic variables (direct addressing optional) | Located (`%M`, `%MW`, `%I`, `%Q`) and unlocated (symbolic) variables |
| Task model | Cyclic, Freewheeling, Event, External event | MAST, FAST, AUX tasks, event tasks |
| Typical project file | `.project` (archive: `.projectarchive`) | `.STU` (archive: `.STA`, export: `.XEF`/`.ZEF`) |
| Visualization | Integrated visualization and HMI integration | Operator screens, with HMI projects built in separate HMI tooling |
| Redundancy | Not a typical use case | Hot Standby on M580 |
| Safety | Safety tooling for compatible safety-capable devices | M580 Safety integrated into the same project |

**Key Points**

- Only the Control Expert side has DFBs, DDTs, and located-variable addressing as first-class concepts. Machine Expert uses the CODESYS V3 conventions.
- Moving a program between the two tools is a re-implementation task. Logic concepts transfer, but libraries, I/O mapping, task models, and data structures do not.

---

### Selecting the Right Software and Controller

```mermaid
flowchart TD
    A[Define application] --> B{Application type}
    B -- Machine, packaging, motion --> C{Complexity and performance}
    B -- Process, utility, infrastructure --> D{Redundancy or safety needed?}
    C -- Simple, low I/O --> E[M221 with Machine Expert - Basic]
    C -- Mid-range logic and fieldbus --> F[M241 / M251 with Machine Expert]
    C -- High performance, data, IIoT --> G[M262 with Machine Expert]
    C -- Multi-axis motion --> H[LMC058 / LMC078 with Machine Expert]
    D -- No, mid-range --> I[M340 with Control Expert]
    D -- No, large or Ethernet-centric --> J[M580 with Control Expert]
    D -- Redundancy --> K[M580 Hot Standby with Control Expert]
    D -- Safety --> L[M580 Safety with Control Expert]
```

---

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 460" width="800" height="460" role="img" aria-label="Modicon system architecture (svg_diagram)">
<title>Modicon System Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="460" fill="#ffffff" stroke="#999999" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Modicon System Architecture (svg_diagram)</text>
<rect x="30" y="55" width="200" height="60" rx="6" fill="#e8f0fe" stroke="#334466" />
<text x="130" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Engineering PC</text>
<text x="130" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Control Expert / Machine Expert</text>
<rect x="300" y="55" width="200" height="60" rx="6" fill="#fff4e0" stroke="#664422" />
<text x="400" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Supervisory / SCADA / OPC UA</text>
<text x="400" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Control network</text>
<rect x="570" y="55" width="200" height="60" rx="6" fill="#e9f7ec" stroke="#2f6a3c" />
<text x="670" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">HMI Panels</text>
<text x="670" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Modbus TCP / EtherNet/IP</text>
<line x1="60" y1="150" x2="740" y2="150" stroke="#333333" stroke-width="3" />
<text x="400" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ethernet control network</text>
<line x1="130" y1="115" x2="130" y2="150" stroke="#333333" stroke-width="2" />
<line x1="400" y1="115" x2="400" y2="150" stroke="#333333" stroke-width="2" />
<line x1="670" y1="115" x2="670" y2="150" stroke="#333333" stroke-width="2" />
<rect x="60" y="190" width="220" height="80" rx="6" fill="#f3e8fe" stroke="#553377" />
<text x="170" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">M580 Rack (Control Expert)</text>
<text x="170" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Power supply + CPU + X80 I/O</text>
<text x="170" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">+ Ethernet communication module</text>
<rect x="320" y="190" width="200" height="80" rx="6" fill="#fde8e8" stroke="#773333" />
<text x="420" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">M241 / M262 (Machine Expert)</text>
<text x="420" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Onboard I/O + TM3 / TM5 modules</text>
<text x="420" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CANopen / Serial / Ethernet</text>
<rect x="560" y="190" width="200" height="80" rx="6" fill="#e8fafd" stroke="#2a6677" />
<text x="660" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Drives and Motion</text>
<text x="660" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Altivar / Lexium via fieldbus</text>
<line x1="170" y1="150" x2="170" y2="190" stroke="#333333" stroke-width="2" />
<line x1="420" y1="150" x2="420" y2="190" stroke="#333333" stroke-width="2" />
<line x1="660" y1="150" x2="660" y2="190" stroke="#333333" stroke-width="2" />
<rect x="60" y="340" width="220" height="70" rx="6" fill="#f5f5f5" stroke="#555555" />
<text x="170" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Ethernet RIO Drops (X80 I/O)</text>
<text x="170" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Remote I/O adapters, ring or daisy chain</text>
<line x1="170" y1="270" x2="170" y2="340" stroke="#333333" stroke-width="2" />
<text x="215" y="310" font-family="Arial, sans-serif" font-size="11" fill="#111111">Device network</text>
</svg>

---

### Hardware Architecture

#### Modicon M580 (Control Expert)

The M580 is built around an **Ethernet backplane** (alongside the traditional X Bus) and supports Ethernet-based remote I/O.

1. **Power supply module** (BMXCPS series) supplies the rack.
2. **CPU module** (BMEP58xxxx series) runs the application and can host Ethernet services. Higher models have more memory, more I/O capacity, and more network services.
3. **Backplane** (BMEXBP series) holds the modules, and multi-rack configurations are possible.
4. **X80 I/O modules** (BMX series: discrete, analog, counter, motion, and application-specific).
5. **Ethernet communication modules** (for example, BMENOC series) provide additional Ethernet interfaces and can act as an I/O scanner or network manager.
6. **Remote I/O adapters** (BMECRA series) place X80 I/O in remote drops over Ethernet.

[Unverified] Exact part numbers, capacity limits (number of I/O points, drops, and distributed devices), and CPU feature sets vary by model and firmware. Use the Schneider Electric catalog and selector tools to confirm.

**Specialized variants:**

| Variant | Purpose |
| --- | --- |
| **Hot Standby** (for example, BMEH58xxxx) | Two synchronized CPUs for redundancy with bumpless switchover (design-dependent) |
| **Safety** (for example, BMEP58xxxxS) | SIL 3-capable safety CPU with safety I/O (per product certification) |

#### Modicon M340 (Control Expert)

A compact modular platform sharing the X80 I/O family. CPUs (BMXP34xxxx) have onboard Ethernet and serial/USB ports depending on the model. [Inference] M340 is often chosen where Ethernet-backplane features of M580 are not needed.

#### Machine Expert Controllers (M241, M251, M262, LMC)

These are compact or modular controllers with onboard I/O (model-dependent) and expansion through:

- **TM3** I/O expansion modules (digital, analog, expert, safety).
- **TM5 / TM7** modular and distributed I/O systems.
- Fieldbus and Ethernet cartridges or onboard interfaces such as Modbus serial, CANopen, Modbus TCP, EtherNet/IP, and OPC UA (model- and firmware-dependent).

---

### Software Overview

#### EcoStruxure Control Expert

Control Expert is a Windows-based integrated environment containing:

- **Project Browser:** Structural view (hardware configuration, communication networks, program, derived types, variables and FB instances, animation tables, operator screens, documentation).
- **Configuration editor:** Graphical rack and module configuration with parameter dialogs.
- **Language editors:** LD, FBD, ST, SFC, IL.
- **Data Editor:** Single place to declare variables, DDTs, FB instances, and DFB types.
- **Library Manager (EF/EFB):** Standard and application-specific libraries.
- **Debug and diagnostics:** Animation tables, runtime screens, breakpoints and step-by-step execution, diagnostic viewers.
- **Simulator:** PC-based PLC simulator for off-line testing (feature scope varies by software and controller release).

**Project file types (typical):**

| Extension | Meaning |
| --- | --- |
| `.STU` | Project source file |
| `.STA` | Archive (project plus application data) |
| `.XEF` / `.ZEF` | Export formats (exchange with other projects or tools) |

#### EcoStruxure Machine Expert

Machine Expert is a CODESYS V3-based environment containing:

- **Device tree** (controller, I/O expansion, fieldbus devices, drives, HMI).
- **Application tree** (Library Manager, POUs, DUTs, GVLs, Task Configuration, Visualizations).
- **Language editors:** LD, FBD, ST, SFC, CFC, IL.
- **Controller diagnostics** and **Trace**.
- **Simulation** and **online change** (availability varies by controller and version).
- Integration of **HMI** and **drive** configuration in the same project (supported HMI and drive families vary by release).

**Key Points**

- Machine Expert projects behave like other CODESYS V3 projects, including Library Manager version handling, device description files, and PLCopen XML exchange.
- Machine Expert versions are tied to controller firmware versions. A project built for one firmware version may not download to a controller with an incompatible one.

---

### Project Workflow

```mermaid
flowchart TD
    A[Create project] --> B[Select controller and firmware version]
    B --> C[Configure hardware: I/O modules, communication, fieldbus devices]
    C --> D[Declare data: variables, structures, I/O mapping]
    D --> E[Configure tasks and libraries]
    E --> F[Program logic: LD / FBD / ST / SFC]
    F --> G[Build / Analyze project]
    G --> H{Hardware available?}
    H -- No --> I[Simulate]
    H -- Yes --> J[Connect and download]
    I --> J
    J --> K[Commission: animate, trace, tune]
    K --> L[Save to non-volatile memory and archive project]
```

---

### Control Expert: Memory and Variables

#### Located and Unlocated Variables

Control Expert historically uses **located variables**, which are tied to direct addresses:

| Address Type | Meaning |
| --- | --- |
| `%I` / `%Q` | Discrete input / output bits (topological address: rack, module, channel) |
| `%IW` / `%QW` | Input / output words (analog and others) |
| `%M` | Internal memory bit |
| `%MW` | Internal memory word (16-bit) |
| `%MD` / `%MF` | Double word / floating point mapped over `%MW` |
| `%KW` | Constant word |
| `%S` / `%SW` | System bit / system word |

Modern projects favor **unlocated (symbolic) variables** and structured data. The compiler allocates storage automatically, and located addresses are used only where an external system (for example, a SCADA tag list based on Modbus register numbers) requires fixed addresses.

#### Data Types

| Type | Description |
| --- | --- |
| `BOOL` | Boolean |
| `EBOOL` | Extended boolean with edge detection and forcing support, commonly used for discrete I/O |
| `INT` / `DINT` / `UINT` / `UDINT` | Integers |
| `REAL` | 32-bit floating point |
| `TIME` / `DATE` / `TOD` / `DT` | Time-related |
| `STRING` | Text |
| `ARRAY` | Fixed-size arrays |
| **DDT** | User-defined structured data (Derived Data Type) |
| **IODDT** | I/O Derived Data Type: predefined structure for a module's channels |
| **Device DDT** | Structure auto-generated for a module in M580/M340 configuration, holding I/O data and health information |

**DDT refresher:** A Derived Data Type is a user-defined structure (or array of structures) that groups related variables under one name.

**Key Points**

- Prefer **Device DDTs** and DDT-based data models over scattered `%MW` addresses. They are self-documenting and resilient to rack layout changes.
- Reserve `%MW` blocks only for explicit external interfaces, and document every block.

---

### Control Expert: Tasks and Scan Cycle

| Task | Behavior |
| --- | --- |
| **MAST** | Master task, either cyclic (runs continuously) or periodic (fixed period). One per project. |
| **FAST** | Periodic, higher-priority task for time-critical logic |
| **AUX0 to AUX3** | Auxiliary periodic tasks of lower priority (number available depends on the CPU) |
| **Event tasks** | Triggered by hardware events (for example, counter or discrete input events) or timers |

[Unverified] The number and types of tasks available vary between M340 and M580 and between CPU models. Verify with the CPU documentation.

#### Task Utilization

For a periodic task:

$$U = \frac{T_{exec}}{T_{period}} \times 100\%$$

**Example**

A MAST task has $T_{period} = 20\ ms$ and a measured worst-case execution time of $T_{exec} = 8\ ms$.

$$U = \frac{8}{20} \times 100\% = 40\%$$

Keep worst-case utilization comfortably below 100% so that communication, FAST preemption, and online changes do not cause overruns. An overrun is indicated by system bits and words, and a watchdog may stop the CPU depending on configuration.

#### Response-Time Estimate with Ethernet Remote I/O

$$t_{resp} \approx t_{in} + T_{RPI} + T_{cycle} + T_{RPI} + t_{out}$$

Where $T_{RPI}$ is the Requested Packet Interval for the remote I/O connection, $T_{cycle}$ is the effective task cycle, and $t_{in}$ and $t_{out}$ are input filter and output module delays.

**RPI refresher:** The Requested Packet Interval is the period at which a scanner and an I/O adapter exchange cyclic data.

[Inference] This is a planning estimate. Real response depends on I/O scanning model, network load, and task priorities, and must be verified by measurement.

---

### Control Expert: Programming Examples

#### Example: Derived Function Block (DFB) for Motor Control

A DFB is a user-defined function block with typed inputs, outputs, public and private variables, and a section of code. It can be instantiated many times and edited centrally.

**Example**

DFB name: `DFB_Motor`

| Category | Name | Type | Description |
| --- | --- | --- | --- |
| Input | `Start` | BOOL | Start command |
| Input | `StopOK` | BOOL | TRUE when stop circuit is healthy (NC wiring) |
| Input | `OverloadOK` | BOOL | TRUE when thermal protection is healthy |
| Input | `RunFB` | BOOL | Contactor auxiliary feedback |
| Input | `Reset` | BOOL | Fault reset |
| Output | `Contactor` | BOOL | Contactor command |
| Output | `Running` | BOOL | Confirmed running |
| Output | `Fault` | BOOL | Fault state |
| Private | `tonFB` | TON | Feedback timeout timer |
| Private | `rtReset` | R_TRIG | Reset edge detection |
| Private | `Latch` | BOOL | Seal-in memory |

```iecst
(* DFB_Motor : Structured Text section *)

(* Feedback supervision *)
tonFB(IN := Contactor AND NOT RunFB, PT := T#2s);
IF tonFB.Q THEN
    Fault := TRUE;
END_IF;

(* Overload trip *)
IF NOT OverloadOK THEN
    Fault := TRUE;
END_IF;

(* Fault reset on rising edge, only if causes are cleared *)
rtReset(CLK := Reset);
IF rtReset.Q AND OverloadOK AND StopOK AND NOT tonFB.Q THEN
    Fault := FALSE;
END_IF;

(* Seal-in logic *)
IF NOT StopOK OR Fault THEN
    Latch := FALSE;
ELSIF Start THEN
    Latch := TRUE;
END_IF;

(* Outputs *)
Contactor := Latch AND NOT Fault;
Running   := Contactor AND RunFB;
```

**Output**

| Condition | Result |
| --- | --- |
| Start pressed, no fault | `Contactor` latches TRUE |
| Stop circuit opens | `Latch` and `Contactor` drop to FALSE |
| Feedback absent for more than 2 s | `Fault` TRUE, `Contactor` FALSE |
| Overload trips | `Fault` TRUE until overload clears and a reset edge occurs |

**Key Points**

- A standard stop pushbutton is not a safety function. Emergency stop and other safety functions must use certified safety hardware and a validated safety application.
- Input and output parameters of a DFB are exchanged by value or by reference depending on type. Large arrays and structures are typically passed as in/out (reference) parameters. Verify behavior in the software documentation.

#### Example: Analog Scaling Function

The raw value range depends on the module type and the channel range configured. The scaling function therefore takes the raw range as parameters.

$$y = y_{min} + \frac{x - x_{min}}{x_{max} - x_{min}} \times (y_{max} - y_{min})$$

**Example**

```iecst
(* Function: Scale_Analog   Return type: REAL *)
(* Inputs: Raw (INT), RawMin (INT), RawMax (INT), EngMin (REAL), EngMax (REAL) *)

VAR_LOCAL
    Span : REAL;
    RawR : REAL;
END_VAR

Span := INT_TO_REAL(RawMax) - INT_TO_REAL(RawMin);

IF Span = 0.0 THEN
    Scale_Analog := EngMin;     (* avoid division by zero *)
ELSE
    (* Clamp raw value to the configured range *)
    IF Raw < RawMin THEN
        RawR := INT_TO_REAL(RawMin);
    ELSIF Raw > RawMax THEN
        RawR := INT_TO_REAL(RawMax);
    ELSE
        RawR := INT_TO_REAL(Raw);
    END_IF;

    Scale_Analog := EngMin + ((RawR - INT_TO_REAL(RawMin)) / Span) * (EngMax - EngMin);
END_IF;
```

Usage:

```iecst
Pressure_bar := Scale_Analog(Raw := AI_Pressure_Raw,
                             RawMin := 0, RawMax := 10000,
                             EngMin := 0.0, EngMax := 100.0);
```

**Output**

With `AI_Pressure_Raw = 2500`, the result is $y = 0 + \frac{2500}{10000} \times 100 = 25.0$ bar.

[Unverified] Raw ranges for analog modules differ by module and configured range (for example, 0 to 10000 for a current range, or a signed range for bipolar voltage). Confirm against the module documentation, or use the module's built-in scaling parameters where available.

#### Example: Module Health Supervision with Device DDT

Device DDTs expose module status. The exact field names depend on the module and software version, so the code below uses placeholder names.

```iecst
(* [Inference] Field names such as MOD_HEALTH are illustrative. *)
(* Check the generated Device DDT structure for the actual names. *)

IF NOT AnalogCard_Slot3.MOD_HEALTH THEN
    AlarmAnalogCardFault := TRUE;
    (* Hold last good value or force safe process value *)
    Pressure_bar := Pressure_LastGood;
ELSE
    AlarmAnalogCardFault := FALSE;
    Pressure_LastGood := Pressure_bar;
END_IF;
```

#### Example: Communication Function Blocks

Control Expert provides explicit communication function blocks for Modbus and other messaging (for example, `READ_VAR`, `WRITE_VAR`, `DATA_EXCH`). These use a **management parameter array** and an **address string** produced by an address-building function.

```iecst
(* [Unverified] Pseudocode skeleton. Address string syntax and parameter layout *)
(* depend on module, protocol, and software version. Consult the communication manual. *)

(* Address := ADDM('<rack.module.channel{ip}unit string for the target>'); *)
(* READ_VAR(ADR := Address, OBJ := '%MW', NUM := 0, NB := 10,  *)
(*          GEST := MgmtArray, RECP := RemoteData);            *)

IF MgmtArray[1] = 0 THEN
    (* Operation complete and error-free: use RemoteData *)
ELSE
    (* Handle communication error code *)
END_IF;
```

**Key Points**

- Always check the **activity bit** and **report word** of the management array before using transferred data.
- Prefer scanner-based cyclic exchange (I/O scanning) for deterministic data and use explicit messaging for occasional or diagnostic data.

---

### Control Expert: I/O Scanning and Network Configuration

On M580, remote I/O and distributed devices are configured as follows:

1. Add the **Ethernet module** or use the CPU's onboard Ethernet service.
2. Define **IP addressing** (static addresses or a DHCP/FDR-based approach where used).
3. Add **remote I/O drops** (using the RIO adapter) or **distributed devices** (Modbus TCP or EtherNet/IP devices).
4. Set the **RPI** and **timeout multiplier** per connection.
5. Map the exchanged data to **Device DDTs** or variables.

| Network Concept | Description |
| --- | --- |
| **RIO (Remote I/O)** | X80 I/O drops scanned deterministically by the CPU over Ethernet |
| **DIO (Distributed I/O)** | Third-party or Schneider devices over Modbus TCP or EtherNet/IP |
| **Ring / daisy-chain topology** | Redundant or linear device network, typically with RSTP or dual-ring switch technology (design-dependent) |
| **Network management** | Services such as NTP, SNMP, and web diagnostics, subject to security configuration |

---

### Machine Expert: Project Structure

```text
Project
├── Device tree
│   ├── Controller (e.g., M262)
│   │   ├── PLC Logic
│   │   │   ├── Application
│   │   │   │   ├── Library Manager
│   │   │   │   ├── POUs (PRG, FB, FUN)
│   │   │   │   ├── DUTs (structures, enums)
│   │   │   │   ├── GVLs (global variable lists)
│   │   │   │   ├── Task Configuration
│   │   │   │   └── Visualizations (optional)
│   │   ├── Onboard I/O and Ethernet interfaces
│   │   ├── Expansion bus (TM3 / TM5 modules)
│   │   └── Fieldbus (Modbus, CANopen, EtherNet/IP, etc.)
│   ├── Drives (Altivar, Lexium, etc.)
│   └── HMI (where supported)
```

**Key Points**

- Hardware is configured in the device tree, and I/O channels are mapped to variables in the **I/O Mapping** editor.
- The selected controller **firmware version** in the project should match the physical device.

### Machine Expert: Tasks

| Task Type | Behavior |
| --- | --- |
| **Cyclic** | Fixed interval (for example, 10 ms) |
| **Freewheeling** | Restarts after completion |
| **Event** | Triggered by a variable change |
| **External event** | Triggered by a hardware event |

Each task has a priority and optional watchdog. Overruns can trigger exceptions that stop the application, depending on settings.

### Machine Expert: Programming Examples

#### Example: Object-Oriented Actuator with Interface

CODESYS V3-based Machine Expert supports interfaces and methods, enabling polymorphic equipment control.

**Example**

```iecst
INTERFACE I_Actuator
    METHOD Enable : BOOL
    END_METHOD
    METHOD Disable : BOOL
    END_METHOD
    PROPERTY IsActive : BOOL
    END_PROPERTY
END_INTERFACE
```

```iecst
FUNCTION_BLOCK FB_Valve IMPLEMENTS I_Actuator
VAR_OUTPUT
    xDrive : BOOL;
END_VAR
VAR
    xActive : BOOL;
END_VAR

METHOD Enable : BOOL
    xActive := TRUE;
    xDrive  := TRUE;
    Enable  := TRUE;
END_METHOD

METHOD Disable : BOOL
    xActive := FALSE;
    xDrive  := FALSE;
    Disable := TRUE;
END_METHOD

PROPERTY IsActive : BOOL
    (* Getter *)
    IsActive := xActive;
END_PROPERTY
```

```iecst
PROGRAM PLC_PRG
VAR
    fbValve1  : FB_Valve;
    ifActuator: I_Actuator;
END_VAR

ifActuator := fbValve1;          (* assign FB instance to interface reference *)
IF xCmdEnable THEN
    ifActuator.Enable();
ELSE
    ifActuator.Disable();
END_IF
```

**Output**

When `xCmdEnable` is TRUE, `xDrive` of `fbValve1` becomes TRUE and `IsActive` reports TRUE. When it is FALSE, both go to FALSE.

**Key Points**

- Interfaces let a single control routine handle different actuator types (valve, motor, damper) that implement the same methods.
- The property and method syntax shown follows CODESYS V3 conventions. Exact editor handling (separate method and property objects in the device tree) differs from a single-text view.

#### Example: State Machine with Enumeration

```iecst
{attribute 'qualified_only'}
TYPE E_State :
(
    Idle    := 0,
    Filling := 1,
    Full    := 2,
    Empty   := 3,
    Fault   := 4
);
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_Tank
VAR_INPUT
    xCmdFill     : BOOL;
    xHighLevel   : BOOL;
    xLowLevel    : BOOL;
    xReset       : BOOL;
    tFillTimeout : TIME := T#60S;
END_VAR
VAR_OUTPUT
    xInletValve  : BOOL;
    xOutletValve : BOOL;
    eState       : E_State := E_State.Idle;
END_VAR
VAR
    tonFill      : TON;
END_VAR

tonFill(IN := eState = E_State.Filling, PT := tFillTimeout);

CASE eState OF
    E_State.Idle:
        xInletValve := FALSE; xOutletValve := FALSE;
        IF xCmdFill THEN eState := E_State.Filling; END_IF

    E_State.Filling:
        xInletValve := TRUE; xOutletValve := FALSE;
        IF xHighLevel THEN
            eState := E_State.Full;
        ELSIF tonFill.Q THEN
            eState := E_State.Fault;
        END_IF

    E_State.Full:
        xInletValve := FALSE; xOutletValve := TRUE;
        IF xLowLevel THEN eState := E_State.Idle; END_IF

    E_State.Fault:
        xInletValve := FALSE; xOutletValve := FALSE;
        IF xReset THEN eState := E_State.Idle; END_IF
END_CASE
```

**Output**

- Command fill: `Idle → Filling → Full` when the high-level sensor is reached.
- Draining continues until the low-level sensor trips, returning to `Idle`.
- If filling exceeds the timeout, the machine enters `Fault` with both valves closed until reset.

---

### Libraries

| Environment | Library Concept |
| --- | --- |
| **Control Expert** | **EF/EFB libraries** (system and application functions), user **DFB libraries**, and communication, motion, PID, and process libraries delivered with the software or as add-ons |
| **Machine Expert** | CODESYS **Library Manager** with IEC standard, system, controller-specific, motion (PLCopen-style), and fieldbus libraries |

**Key Points**

- Pin library versions per project and update deliberately. A library update can alter function block behavior.
- In Control Expert, DFBs and DDTs can be shared as part of a user library, but changes to a type definition can affect all instances in the project.

---

### Communication Protocols

| Protocol | Typical Use | Platform Notes |
| --- | --- | --- |
| **Modbus TCP** | SCADA, HMI, drives, third-party devices | Server and client support on most Ethernet-capable Modicon controllers |
| **Modbus RTU / ASCII (serial)** | Meters, drives, legacy devices | Onboard serial ports or modules |
| **EtherNet/IP** | Distributed devices and scanners | Scanner or adapter, platform-dependent |
| **CANopen** | Machine devices and I/O | Onboard or module-based on Machine Expert controllers |
| **PROFIBUS DP / PROFINET** | Third-party and Siemens-heavy plants | Typically via dedicated modules or gateways |
| **OPC UA** | IT/OT integration | [Unverified] Server availability varies by controller, module, and firmware |
| **SNMP / web diagnostics** | Network and device diagnostics | Subject to security configuration |

**Modbus function code summary:** FC01 (read coils), FC02 (read discrete inputs), FC03 (read holding registers), FC04 (read input registers), FC05/FC06 (write single coil/register), FC15/FC16 (write multiple coils/registers).

#### Modbus Addressing Caution

Modbus register numbering can be one-based in documentation and zero-based on the wire. Schneider documentation commonly maps Modbus holding registers to `%MW` words, but the offset and mapping rules depend on the controller family. Verify the mapping and offset convention against the controller manual before commissioning.

---

### Machine Expert: Typical Communication Setup (Modbus TCP Master)

1. In the device tree, add a **Modbus TCP Master** to the controller's Ethernet interface (the exact device name varies by version).
2. Add a **Modbus TCP Slave device** with its IP address and unit identifier.
3. Define the **channels** (function code, offset, length, trigger period).
4. Map channel registers to variables in the I/O mapping.
5. Download and verify with the diagnostic views for master and slave.

---

### Motion and Drives

| Platform | Motion Approach |
| --- | --- |
| **LMC058 / LMC078** | Dedicated motion controllers with PLCopen motion function blocks and a motion bus (model-dependent) |
| **M262** | Motion capability depends on the model and bus used (for example, a fast Ethernet-based motion option) |
| **M580** | Motion via X80 motion modules or networked drives, depending on the architecture |
| **Drives (Altivar, Lexium)** | Integrated via fieldbus using control/status words, or via dedicated libraries and device descriptions |

**Drive process-data pattern:**

- PLC to drive: **Control Word** and **Reference**
- Drive to PLC: **Status Word** and **Actual Value**

Bit assignments and scaling depend on the drive family, firmware, and the selected communication profile. Consult the drive manual.

**Example**

```iecst
(* Machine Expert style. Constants wCW_Run / wCW_Stop and masks come from the drive manual. *)
IF xDriveEnable THEN
    wDriveCW  := wCW_Run;
    iDriveRef := REAL_TO_INT(rSpeedSetpointPct * rRefScale);
ELSE
    wDriveCW  := wCW_Stop;
    iDriveRef := 0;
END_IF
xDriveReady := (wDriveSW AND wSW_ReadyMask) <> 0;
```

**Key Points**

- Always supervise drive communication loss (drive timeout parameters and PLC-side watchdog on a heartbeat or status change).
- Commission drive limits and ramps with the drive's own tool or DTM, and not only from the PLC.

---

### Functional Safety

#### M580 Safety with Control Expert

M580 Safety uses a safety CPU and safety I/O modules (the BMXS... family, for example) running a certified safety application alongside the standard application in one Control Expert project.

**Key concepts:**

| Concept | Description |
| --- | --- |
| **Safety and non-safety separation** | Safety logic runs in the safety part of the application, and data exchange to the non-safety part is restricted and defined |
| **Operating modes** | The CPU distinguishes a safe mode and a maintenance mode, where safety-related changes are restricted in safe mode |
| **Safety signature** | A computed signature identifies the safety application and detects unauthorized change |
| **Safety function blocks** | Certified blocks for typical functions (emergency stop, guard door, two-hand control, and others) |
| **Validation** | Verification of the safety application against the specification, with documentation and acceptance tests |

**Key Points**

- Certification (for example, SIL 3 under IEC 61508 or PL e under ISO 13849) applies to the validated safety function as implemented, not merely to the use of safety hardware.
- Follow the product safety manual and machinery or process-safety standards. A qualified safety engineer should review the safety concept and acceptance test.
- Do not implement safety functions in the standard (non-safety) application.

#### Machine Expert Safety

Machine Expert environments support safety logic on safety-capable controllers and modules (for example, safety expansion modules in the TM3 and TM5 families). [Unverified] The safety hardware options, tool names, and workflows vary by controller family and software release. Check the safety guide for the specific platform.

---

### Diagnostics and Debugging

| Tool / Feature | Environment | Purpose |
| --- | --- | --- |
| **Animation tables** | Control Expert | Monitor and modify groups of variables online |
| **Runtime screens (operator screens)** | Control Expert | Custom diagnostic or operator views inside the engineering tool |
| **Module and rack diagnostics** | Control Expert | Read module health, error codes, and channel status |
| **System bits and words (`%S`, `%SW`)** | Control Expert | Detect overruns, battery issues, stop causes, and I/O faults |
| **Breakpoints and step execution** | Both | Halt logic and inspect state (with process impact) |
| **Simulator** | Both (scope varies) | Test logic on the PC without hardware |
| **Online mode / Login** | Machine Expert | Monitor, write, and force variables in the editors |
| **Trace** | Machine Expert | Oscilloscope-like capture against task cycles |
| **Task monitor** | Machine Expert | Execution time, jitter, and utilization per task |
| **Web server diagnostics** | Both (module-dependent) | Browser-based status pages, subject to security configuration |

**Key Points**

- Forcing outputs on a live machine can be hazardous. Use only under a defined procedure.
- Breakpoints stop task execution and can cause process disturbances or watchdog faults on a running plant. Prefer simulation or a test bench where possible.

---

### Download, Online Modification, and Persistence

| Operation | Control Expert | Machine Expert |
| --- | --- | --- |
| **Full download** | Transfers the complete application, normally with the CPU in stop | Compiles and transfers the application, with the PLC stopped |
| **Online modification** | Supports changes in RUN with restrictions on structure and data changes | Supports online change, and some changes require full download or re-initialization |
| **Persistence** | Application and data saved to internal flash or memory card, with a backup option | Boot application stored in non-volatile memory, with SD card use varying by controller |
| **Retentive data** | Retained via memory handling and located-address backup mechanisms | `VAR RETAIN` and `VAR PERSISTENT` declarations |

Behavior may vary by CPU, firmware, and software version, and some changes reset retentive data. Test the procedure on a non-production system first.

---

### Cybersecurity

Schneider Electric aligns its controller cybersecurity guidance with **IEC 62443** and a defense-in-depth approach. Practical measures for Modicon systems:

- Segment control networks and restrict engineering access with firewalls, VPN, and managed switches.
- Set an **application password** and use the controller's **access control** options to enable only the required services.
- Disable unused services (web server, FTP, TFTP, SNMP, Modbus, EtherNet/IP) and unused Ethernet ports.
- Keep controller firmware and engineering software updated, reading release notes for security fixes.
- [Unverified] Secure communication features (encrypted protocols, role-based user management, and certificate handling) depend on the controller family, module, and firmware.
- Archive projects and configurations in controlled storage, and protect them with access control.

---

### Migration and Compatibility

| Scenario | Notes |
| --- | --- |
| **Unity Pro to Control Expert** | Projects can generally be opened in newer Control Expert versions, with conversion handled by the software. Verify version-to-version rules. |
| **Premium / Quantum to M580 (or M340)** | [Unverified] Schneider Electric provides migration tools and guidance. Hardware, I/O addressing, and communication differ and require engineering review. |
| **SoMachine to Machine Expert** | Projects can generally be converted, with checks needed for libraries and device versions. |
| **M258 to M262 / other Machine Expert controllers** | Logic is portable in concept but device, library, and task differences require adaptation. |
| **Control Expert to Machine Expert (or reverse)** | No direct conversion. Treat as re-implementation using documented logic and I/O lists. |

Always check the product compatibility matrix (software version, firmware version, and module versions) before upgrading.

---

### Version Control and Documentation

- Use **archives** (`.STA` in Control Expert, project archives in Machine Expert) to capture a complete project snapshot.
- Use **project compare** tools where available to review differences between versions.
- [Inference] Source control for these tools is typically managed by versioning archives and exported files (XEF/ZEF in Control Expert, PLCopen XML in Machine Expert). Define the approach per team practice.
- Generate documentation (I/O lists, cross-references, program printouts) from the project, and keep it synchronized with the hardware configuration.

---

### Best Practices

1. **Standardize naming** for variables, DFBs/FBs, DDTs/DUTs, and I/O with consistent prefixes.
2. **Use structured data** (DDT/DUT) and symbolic variables instead of raw addresses.
3. **Encapsulate equipment logic** in reusable DFBs or function blocks (motors, valves, PID loops).
4. **Separate hardware mapping from logic** using Device DDTs, GVLs, or mapping structures.
5. **Handle faults explicitly**: module health, communication timeouts, sensor out-of-range, and feedback faults.
6. **Budget task time** by measuring worst-case execution and keeping margin.
7. **Pin versions** of software, firmware, and libraries, and record them in the documentation.
8. **Keep safety logic in the safety application** and validate it using the documented procedure.
9. **Document external interfaces** (Modbus maps, OPC UA nodes, `%MW` blocks) in a maintained register list.
10. **Archive before each commissioning change** and keep a known-good backup.

---

### Common Issues and Troubleshooting

| Symptom | Likely Causes | Actions |
| --- | --- | --- |
| Cannot connect to CPU | Wrong IP or subnet, firewall or access control, wrong connection driver | Verify addressing, check cable and switch, review CPU access control |
| Download refused | Software, firmware, or configuration version mismatch | Align project controller version with the physical firmware, check compatibility |
| Module not recognized or in error | Configured module differs from installed hardware, bus or slot problem | Compare configuration with hardware, check module diagnostics and LEDs |
| CPU in stop or fault after download | Task overrun, invalid configuration, memory issue | Check system bits and logs, review task utilization, review configuration errors |
| RIO drop or distributed device not communicating | Wrong IP or device name, RPI too fast, topology or switch issue | Verify addressing, relax RPI, review network diagnostics |
| Unexpected analog values | Range mismatch between module configuration, wiring, and scaling | Verify channel configuration, wiring, and scaling parameters |
| Retentive data lost | Download or online change reset retain, battery or memory issue | Review retain behavior and battery or memory status, test the procedure |
| Modbus data offset by one register | Zero-based versus one-based numbering confusion | Verify the register mapping and offset convention in documentation and tool settings |

---

**Conclusion**

The Modicon portfolio spans compact machine controllers through high-availability process controllers, and the engineering tool depends on the family. EcoStruxure Machine Expert (CODESYS V3-based) serves the M2xx and LMC controllers, with object-oriented programming, device-tree configuration, and integrated drive and HMI engineering. EcoStruxure Control Expert serves M340 and M580, with DFBs, DDTs, Device DDTs, a multi-task model, Ethernet remote I/O, redundancy, and safety options. Effective use requires matching software, firmware, and module versions, using structured data, handling faults explicitly, and following current Schneider Electric documentation for the specific controller and release.

**Related Topics**

- IEC 61131-3 languages and structured programming techniques
- Control Expert DFB and DDT library design
- M580 Ethernet RIO architecture, RSTP, and dual-ring topologies
- M580 Hot Standby configuration and switchover behavior
- M580 Safety application development and validation
- CODESYS V3 object-oriented programming in Machine Expert
- Modbus TCP, EtherNet/IP, and OPC UA configuration on Modicon controllers
- PLCopen motion control and Lexium/Altivar integration
- HMI integration (Magelis and other panels) with Modicon controllers
- IEC 62443 cybersecurity hardening for Modicon systems
- Migration from Unity Pro, Premium, and Quantum to Control Expert and M580
- Project archiving, version control, and change management for PLC software
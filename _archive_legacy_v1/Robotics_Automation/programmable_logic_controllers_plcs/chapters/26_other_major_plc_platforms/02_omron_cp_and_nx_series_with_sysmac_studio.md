## Omron CP and NX Series with Sysmac Studio


### Overview

**Omron** offers several PLC families. This topic covers two that sit at different points in its portfolio, together with the engineering environment used for the newer one:

- **CP series (CP1E, CP1L, CP1H, CP2E)**: Compact, brick-style controllers with embedded I/O for small machines. CP1E, CP1L, and CP1H are programmed in **CX-Programmer** (often within the **CX-One** suite). **CP2E** is programmed in **Sysmac Studio**.
- **NX series (NX1P2, NX102, NX502, NX701)**: Modular machine-automation controllers with EtherCAT and EtherNet/IP built in, programmed in **Sysmac Studio**. The **NJ series** (NJ101, NJ301, NJ501) is the earlier generation that shares the same Sysmac architecture.
- **Sysmac Studio**: A single engineering tool that covers controller programming, EtherCAT slave configuration, motion axes, safety (NX-series safety controllers), NA-series HMI screens, simulation, and diagnostics.

**Key Points**

- CP series uses a **CIO-based, address-oriented memory model** (CIO, W, H, D, T, C) inherited from the CS/CJ/CQM lineage, while NX uses a **variable-based, IEC 61131-3 model** with typed, named variables.
- NX controllers are built around **EtherCAT** as the internal and field network, with **EtherNet/IP** for controller-to-controller and upper-level communication, and **OPC UA** on selected models.
- Sysmac Studio integrates PLC, motion, safety, vision, and HMI configuration in one project (the "Sysmac" concept).
- CP1x programs are not directly downloadable to NX. Migration requires conversion and rework.

Model numbers, specifications, firmware, software versions, and lifecycle status change over time. Verify current information in Omron's manuals (for example, the NX-series CPU Unit Hardware User's Manual and the Sysmac Studio Operation Manual) and product lifecycle notices before design or purchase.

### Portfolio Positioning

```mermaid
flowchart TB
    OM["Omron PLC and controller portfolio"]
    OM --> CP["CP series (compact)"]
    OM --> CJ["CJ / CS series (modular, legacy address-based)"]
    OM --> NJNX["Sysmac platform: NJ and NX"]
    CP --> CP1E["CP1E"]
    CP --> CP1L["CP1L"]
    CP --> CP1H["CP1H"]
    CP --> CP2E["CP2E"]
    NJNX --> NX1P["NX1P2"]
    NJNX --> NX102["NX102"]
    NJNX --> NX502["NX502"]
    NJNX --> NX701["NX701"]
    NJNX --> NJ["NJ101 / NJ301 / NJ501 (earlier generation)"]
    NJNX --> NXS["NX-SL / NX-SI / NX-SO safety, NX-series safety CPU"]
    SS["Sysmac Studio"] --> NJNX
    SS -. "CP2E only" .-> CP2E
    CX["CX-Programmer / CX-One"] --> CP1E
    CX --> CP1L
    CX --> CP1H
    CX --> CJ
```

| Attribute | CP series | NX series |
| --- | --- | --- |
| Form factor | Compact main unit with embedded I/O | Modular CPU unit with NX bus I/O and EtherCAT slaves |
| Typical scale | Small machines, tens to low hundreds of I/O | Small to very large machines and lines |
| Engineering software | CX-Programmer (CP1E/L/H), Sysmac Studio (CP2E) | Sysmac Studio |
| Memory model | Address-based (CIO, W, H, D) | Variables (symbolic) with IEC 61131-3 data types |
| Languages | Ladder, mnemonic; ST on some models and tools | Ladder, ST, FBD (varies by version), plus ST-based motion instructions |
| Field network | Serial, limited Ethernet, CompoBus/S (model dependent) | EtherCAT, EtherNet/IP |
| Motion | Pulse-train output and positioning instructions | Integrated multi-axis motion with PLCopen-based function blocks |
| Safety | External safety relays or units | Safety CPU and NX safety I/O over Fail-safe over EtherCAT (FSoE) |

### CP Series Hardware

#### Models

| Model | Characteristics | Typical Use |
| --- | --- | --- |
| **CP1E** | Entry-level, embedded I/O (E-type and N-type variants), limited expansion | Simple machines, cost-sensitive |
| **CP1L** | Mid-range compact, more memory, more expansion, built-in USB, optional serial ports | General small machine control |
| **CP1H** | High-end compact, built-in high-speed counters and pulse outputs, optional analog and communication boards | Machines needing positioning and high-speed I/O |
| **CP2E** | Newer compact model, embedded Ethernet, Sysmac Studio programming | Small machines with Ethernet connectivity |

I/O counts, pulse output frequency, program capacity, and communication options depend on the exact model (for example, the CP1H-XA versus CP1H-Y). Consult the CP-series manuals for exact values.

#### Naming Pattern (Illustrative)

```plaintext
CP1L-M40DR-A
|   | |  || |
|   | |  || +-- Power supply (A = AC)
|   | |  |+---- Output type (R relay, T transistor sink, T1 transistor source)
|   | |  +----- D = DC input
|   | +-------- Total embedded I/O points (40)
|   +---------- M = medium-size CPU (L = smaller CPU units, M = with more capacity)
 +-------------- Series
```

The suffix meaning differs between models. Consult the catalog for the exact code.

#### Expansion

- **Expansion I/O Units** (CP1W series) attach to the right side of the main unit.
- **Expansion boards / option boards** (for example, serial communication boards) fit into slots on CP1L and CP1H.
- **Analog and temperature units** are available in the CP1W range.
- The number of expansion units and total I/O is limited per model.

### CP Series Memory Areas

The CP series uses **word-oriented memory areas** addressed by letter and number.

| Area | Name | Description |
| --- | --- | --- |
| **CIO** | Core I/O area | Embedded and expansion I/O bits (for example, CIO 0.00 input, CIO 100.00 output), internal work bits |
| **W** | Work area | Internal relays without retention |
| **H** | Holding area | Retentive bits and words |
| **A** | Auxiliary area | System flags and status (for example, first scan, always ON, cycle time) |
| **D** | Data Memory | Word storage, retained; `DM` may be used in text |
| **T** | Timer area | Timer completion flags and PV |
| **C** | Counter area | Counter completion flags and PV |
| **TK** | Task flags | Task status |
| **IR / DR** | Index and data registers | Indirect addressing |

**Example addresses**

```plaintext
0.00        Input bit, word 0 bit 00 (embedded input)
100.01      Output bit, word 100 bit 01 (embedded output)
W10.05      Work bit
H5.00       Holding (retentive) bit
D200        Data Memory word 200
TIM 0001    Timer number 1 (time base 0.1 s)
CNT 0002    Counter number 2
A200.11     Auxiliary flag (first cycle flag, for example; verify in the manual)
```

The CP1E, CP1L, and CP1H memory areas differ in size and in details. CP2E supports variable-based programming through Sysmac Studio in addition to address-based access [verify per model and firmware].

#### Timers, Counters, and Instructions

| Instruction | Function |
| --- | --- |
| `TIM` / `TIMH` | ON-delay timer, with 0.1 s and 0.01 s bases |
| `CNT` / `CNTR` | Down counter and reversible counter |
| `MOV`, `MOVL` | Move word or double word |
| `CMP`, `CPS` | Compare unsigned and signed |
| `ADD`, `SUB`, `MUL`, `DIV` | Arithmetic |
| `SET`, `RSET`, `KEEP` | Bit set, reset, and latch |
| `DIFU`, `DIFD` | Rising and falling edge one-shot |
| `PLS2`, `ACC`, `SPED`, `ORG` | Pulse output and positioning (CP1H and CP1L transistor models) |
| `PRV`, `INI` | High-speed counter read and control |
| `FAL`, `FALS` | Failure alarm and severe failure alarm |

Exact instruction sets differ between CP1E, CP1L, CP1H, and CP2E. Verify the instruction reference.

### CP Series Programming Example

**Motor start/stop with feedback supervision (ladder, textual sketch)**

```plaintext
Rung 1: Start/stop latch
| 0.00 (Start) |--+--| /0.01 (Stop) |--| /W0.00 (Fault) |----( 100.00 Motor )--|
|                 |
| 100.00 |--------+

Rung 2: Feedback supervision timer
| 100.00 |--| /0.02 (Run feedback) |-------------------( TIM 0001 #30 )--|

Rung 3: Latch fault
| T0001 |----------------------------------------------( SET W0.00 )--|

Rung 4: Reset fault
| 0.03 (Reset) |--------------------------------------( RSET W0.00 )--|
```

`#30` on a 0.1 s timer represents 3.0 s. Check the time base of the timer instruction used.

### CP Series Communication

| Interface | Availability | Use |
| --- | --- | --- |
| **USB peripheral port** | CP1E, CP1L, CP1H | Programming and monitoring |
| **RS-232C and RS-422A/485 (option boards)** | CP1L, CP1H, some CP1E | Serial devices, Host Link, Modbus RTU (via macro or protocol), NT Link to HMIs |
| **Ethernet (option board or built-in)** | CP1L-EL/EM, CP1H with option, CP2E | FINS/UDP, FINS/TCP, and other protocols depending on the model |
| **CompoBus/S** | CP1H, CP1L (with option) | Remote I/O |
| **Host Link (C-mode / FINS)** | Serial | Host computer or HMI access |

**FINS (Factory Interface Network Service)** is Omron's message protocol for reading and writing memory areas across serial, Ethernet, and controller link networks. Third-party systems commonly access Omron PLCs through FINS.

### NX Series Hardware

#### Controller Models

| Series | Models | Characteristics |
| --- | --- | --- |
| **NX1P2** | NX1P2-9024DT, NX1P2-1040DT and others | Compact machine controller with built-in I/O, integrated EtherCAT master, EtherNet/IP, and NX bus expansion |
| **NX102** | NX102-1000, -1100, -1200, -9000 series | Mid-range; EtherCAT, EtherNet/IP, and SD card; Database Connection and OPC UA on some models |
| **NX502** | NX502-1000, -1100, -1200 series | Higher performance, up to more EtherCAT slaves and axes |
| **NX701** | NX701-1600, -1700 | Top performance, large memory and axis count, multiple EtherNet/IP ports |
| **NJ series** | NJ101, NJ301, NJ501 | Predecessor generation, same Sysmac architecture and programming model |

The number of controllable axes, EtherCAT slaves, program capacity, and task counts differ by model. Consult the controller's specification tables.

#### System Architecture

```mermaid
flowchart LR
    PC["Sysmac Studio (engineering PC)"] -->|"USB or Ethernet"| CPU["NX CPU Unit"]
    CPU --- NXBUS["NX bus: NX I/O units (digital, analog, temperature, safety)"]
    CPU -->|"EtherCAT master"| ECAT["EtherCAT network"]
    ECAT --> SRV["Servo drives: 1S series"]
    ECAT --> INV["Inverters"]
    ECAT --> RIO["Remote I/O: NX / GX / third-party"]
    ECAT --> VIS["Vision, sensors, and others"]
    CPU -->|"EtherNet/IP"| NA["NA series HMI"]
    CPU -->|"EtherNet/IP"| OTH["Other controllers / SCADA"]
    CPU -->|"OPC UA / Database (some models)"| IT["IT systems"]
```

#### NX I/O and Communication Units

| Category | Examples | Notes |
| --- | --- | --- |
| **Digital I/O** | NX-ID, NX-OD series | Input and output units with push-in terminals |
| **Analog I/O** | NX-AD, NX-DA series | Current and voltage, with different resolutions |
| **Temperature** | NX-TS series | Thermocouple and RTD |
| **Position / counting** | NX-EC series | Encoder input and high-speed counter |
| **Pulse output** | NX-PG series | Pulse train to servo/stepper drives |
| **Safety** | NX-SL, NX-SI, NX-SO series | Safety CPU and safety I/O over FSoE |
| **IO-Link** | NX-ILM series | IO-Link master |
| **Communication** | NX-CIF (serial), NX-EIP (EtherNet/IP), and others | Additional protocols |
| **EtherCAT coupler** | NX-ECC series | Remote I/O node on EtherCAT |
| **Power / system** | NX-PD, NX-PF, NX-PC series | Additional power feeding and field power |

**NX bus versus EtherCAT**: NX I/O units next to the CPU use the internal **NX bus**, while distributed nodes connect via EtherCAT couplers. Both appear in the same project and are configured in the Sysmac Studio Configurations and Setup.

### Sysmac Studio

#### Project Structure

```mermaid
flowchart TD
    PRJ["Sysmac Studio Project"]
    PRJ --> CS["Configurations and Setup"]
    PRJ --> PG["Programming"]
    PRJ --> SIM["Simulation and Debugging"]
    CS --> EC["EtherCAT (slaves, node addresses, DC settings)"]
    CS --> CPUS["CPU/Expansion Racks (NX bus units)"]
    CS --> MS["Motion Control Setup (axes, axes groups)"]
    CS --> ETH["Controller Setup (built-in EtherNet/IP, TCP/IP)"]
    CS --> TASK["Task Settings"]
    CS --> DT["Data Trace settings"]
    PG --> POU["POUs (programs, function blocks, functions)"]
    PG --> DATA["Data (data types, global variables)"]
    PG --> LIB["Libraries"]
```

| Area | Function |
| --- | --- |
| **Configurations and Setup** | Hardware definition: CPU, NX units, EtherCAT slaves, Ethernet parameters, motion axes, task settings |
| **Programming** | POUs, global variables, data types, task assignment |
| **Multiview Explorer** | Tree navigation: Configuration, Programming, Data, Simulation |
| **Toolbox** | Instructions and function block library |
| **Watch and Data Trace** | Online monitoring and oscilloscope-style data capture |
| **Simulation** | Offline execution of the controller program together with simulated axes and I/O |
| **3D Simulation (option)** | 3D machine model interaction with the program [Unverified: feature set depends on the version and license] |
| **Safety** | NX safety CPU programming and safety I/O settings |
| **NA HMI** | Screens and objects for NA-series programmable terminals |

Features depend on the Sysmac Studio edition, version, and license. Verify in the Sysmac Studio Operation Manual.

#### Task and Program Model

NX controllers run programs in **tasks** of different types.

| Task Type | Description | Typical Use |
| --- | --- | --- |
| **Primary periodic task** | Highest priority; synchronized with the EtherCAT process data cycle; runs motion control and I/O refresh | Motion, fast control |
| **Priority-16 periodic task** | Fixed-period task below the primary task | Fast auxiliary logic |
| **Priority-17 and lower periodic tasks** | Additional periodic tasks with lower priority | General logic |
| **Event tasks** | Triggered by an event (for example, an interrupt or a variable event) | Response to specific conditions |

```mermaid
sequenceDiagram
    participant EC as EtherCAT cycle
    participant PT as Primary periodic task
    participant P2 as Periodic task (lower priority)
    participant SV as System services (communication, etc.)
    EC->>PT: I/O refresh at cycle start
    PT->>PT: Execute programs and motion control
    PT->>EC: Output refresh
    PT->>P2: Remaining time slot
    P2->>P2: Execute lower priority programs
    P2->>SV: Yield to system services
```

$$T_{task} \geq T_{exec} + T_{overhead}$$

The primary period (for example, 500 µs to 8 ms, model dependent) must be longer than the execution time of the primary task programs plus system overhead. Exceeding the period raises a **task period exceeded** error. Selectable periods and the number of tasks depend on the CPU model.

#### Programming Languages and POU Types

| Language | Availability | Use |
| --- | --- | --- |
| **Ladder Diagram (LD)** | Programs, function blocks, functions | Discrete logic |
| **Structured Text (ST)** | Programs, function blocks, functions | Calculation, arrays, and algorithms |
| **Function Block Diagram (FBD)** | Version dependent | Continuous or data-flow logic |
| **Inline ST in LD** | Available | Compact calculations within ladder rungs |

| POU Type | Description |
| --- | --- |
| **Program** | Executed by a task |
| **Function Block (FB)** | Reusable logic with instance memory |
| **Function (FUN)** | Reusable logic without memory, returns a value |

#### Variables and Data Types

Sysmac Studio uses **named variables** rather than absolute addresses.

| Category | Description |
| --- | --- |
| **Global variables** | Accessible from all programs; can be published for network access |
| **Local variables** | Scoped to a POU |
| **External variables** | References to global variables in a POU |
| **Attributes** | `Retain`, `Constant`, `Network Publish` (Input, Output, or Publish Only), initial value, and `AT` (assignment to an I/O port) |

**Common data types**

| Type | Size | Notes |
| --- | --- | --- |
| `BOOL` | 1 bit |  |
| `BYTE`, `WORD`, `DWORD`, `LWORD` | 8, 16, 32, 64 bits | Bit-string types |
| `SINT`, `INT`, `DINT`, `LINT` | 8, 16, 32, 64 bits signed |  |
| `USINT`, `UINT`, `UDINT`, `ULINT` | Unsigned equivalents |  |
| `REAL`, `LREAL` | 32 and 64-bit float |  |
| `TIME`, `DATE`, `TOD`, `DT` | Time types |  |
| `STRING` | Character string | Length specified at declaration |
| **Structures, arrays, enumerations, unions** | User-defined | Defined in the **Data Types** section |

**I/O ports and device variables**

Every NX unit and EtherCAT slave exposes **I/O ports** (for example, `E001_Input00`). Assign a global variable to a port in the **I/O Map**, or use **Device Variables** that are created automatically with the slave. This keeps program logic independent of hardware addressing.

#### Structured Text Example

```pascal
// Motor control with feedback supervision (Sysmac Studio ST, illustrative)
// Variables: Start_PB, Stop_PB, Fault_Reset, Run_FB (BOOL inputs)
//            Motor_Run (BOOL output), Motor_Fault (BOOL)
//            FbTimer (TON instance), Latched (BOOL)

IF Fault_Reset THEN
    Motor_Fault := FALSE;
END_IF;

IF Start_PB AND NOT Stop_PB AND NOT Motor_Fault THEN
    Latched := TRUE;
END_IF;

IF Stop_PB OR Motor_Fault THEN
    Latched := FALSE;
END_IF;

Motor_Run := Latched;

FbTimer(IN := Motor_Run AND NOT Run_FB, PT := T#3s);

IF FbTimer.Q THEN
    Motor_Fault := TRUE;
    Latched := FALSE;
END_IF;
```

Timer and instruction names follow the Sysmac Studio instruction reference and IEC 61131-3 conventions. Verify syntax for the installed version.

#### Function Block Example (Interface)

| Name | Usage | Type | Description |
| --- | --- | --- | --- |
| `Cmd_Start` | Input | BOOL | Start command |
| `Cmd_Stop` | Input | BOOL | Stop command |
| `Permissive` | Input | BOOL | Interlocks satisfied |
| `Run_FB` | Input | BOOL | Contactor feedback |
| `FB_Timeout` | Input | TIME | Feedback timeout |
| `Run_Out` | Output | BOOL | Output to starter |
| `Sts_Fault` | Output | BOOL | Fault |
| `Timer1` | Internal | TON | Feedback timer |

### EtherCAT Configuration

EtherCAT is a real-time Ethernet fieldbus in which a master sends one frame that each slave processes on the fly. The NX-series CPU includes a built-in **EtherCAT master**.

#### Configuration Steps in Sysmac Studio

1. Open **Configurations and Setup > EtherCAT** and add the **EtherCAT master** (the CPU's port).
2. Right-click the master and add slaves from the catalog (servo drives, couplers, third-party ESI-based devices).
3. Set each slave's **node address**, either automatically or matching the physical rotary switches.
4. Register third-party slaves by importing **ESI (EtherCAT Slave Information) XML files**.
5. Set the **Distributed Clock (DC)** options for slaves that need synchronization (such as servo drives).
6. Assign **PDO (Process Data Object)** mappings, using the default or customizing the process data.
7. Use **Compare and Merge with Actual Network Configuration** to build or verify the configuration from the physical network.
8. Transfer to the controller and confirm the EtherCAT status.

#### Concepts

| Concept | Description |
| --- | --- |
| **PDO** | Cyclic process data exchanged every EtherCAT cycle |
| **SDO** | Acyclic service data for configuration and diagnostics |
| **Distributed Clock** | Shared time reference across slaves for synchronized outputs and sampling |
| **Topology** | Line, star (with junctions), and tree; ring redundancy is available for selected models and configurations [verify support] |
| **Cycle time** | Set by the primary period, and must accommodate the frame length and slave processing |
| **Hot connect** | Slaves that can be attached or removed while the network runs |

**Approximate frame time**

$$T_{frame} \approx \frac{(N_{bytes} + N_{overhead}) \times 8}{100 \times 10^{6}} + N_{slaves} \times T_{delay}$$

Here $N_{bytes}$ is the total process data size, $N_{overhead}$ the frame and per-datagram overhead, and $T_{delay}$ the per-slave forwarding delay. This is a rough estimate; use the Sysmac Studio network analysis and actual hardware limits to confirm the achievable cycle time.

### Motion Control

The NX controller includes integrated motion control based on **PLCopen Motion Control** function blocks, executed in the primary periodic task.

#### Axis Types

| Axis Type | Description |
| --- | --- |
| **Servo axis** | Connected through EtherCAT to a servo drive in cyclic synchronous position, velocity, or torque mode (CSP, CSV, CST) |
| **Virtual servo axis** | Software-only axis for master signals and simulation |
| **Encoder axis** | Encoder input used as a master reference |
| **Pulse output axis** | Pulse train output through NX-PG units or built-in outputs |

#### Common Motion Instructions

| Instruction | Function |
| --- | --- |
| `MC_Power` | Enable the axis |
| `MC_Home` | Home the axis |
| `MC_MoveAbsolute`, `MC_MoveRelative` | Positioning |
| `MC_MoveVelocity` | Continuous velocity move |
| `MC_Stop`, `MC_Halt` | Stop motion |
| `MC_Reset` | Clear axis errors |
| `MC_GearIn`, `MC_CamIn` | Electronic gearing and cam profiles |
| `MC_MoveLinear`, `MC_MoveCircular` | Interpolated moves in axes groups |
| `MC_GroupEnable` | Enable an axes group |

**Example: absolute move in Structured Text**

```pascal
// MyAxis is an _sAXIS_REF variable mapped to Axis 0 in Motion Control Setup
// Power and MoveAbs are FB instances of MC_Power and MC_MoveAbsolute

Power(Axis := MyAxis, Enable := Axis_Enable, Status => Axis_Ready);

MoveAbs(Axis := MyAxis,
        Execute := Move_Trigger AND Axis_Ready,
        Position := 250.0,
        Velocity := 500.0,
        Acceleration := 2000.0,
        Deceleration := 2000.0,
        Done => Move_Done,
        Busy => Move_Busy,
        Error => Move_Error,
        ErrorID => Move_ErrorID);
```

Axis reference type names and instruction parameters follow the Sysmac Studio Motion Control Instructions reference and vary by version.

### Communication

#### Protocol Overview

| Protocol | CP series | NX series | Notes |
| --- | --- | --- | --- |
| **EtherCAT** | No | Yes (built-in master) | Field-level real-time |
| **EtherNet/IP** | Via option or select models | Yes (built-in) | Tag data links and CIP messaging |
| **FINS/UDP, FINS/TCP** | Yes (with Ethernet) | Yes | Omron message protocol |
| **Modbus TCP / RTU** | Via option boards, macros | Via function blocks and communication units | Verify the library or unit |
| **OPC UA server** | No | Selected models (for example, NX102, NX502, NX701) | Vendor-neutral data access |
| **Database Connection (SQL)** | No | Selected models | Direct logging to a database [verify model support] |
| **MQTT** | No | Selected models and firmware | Verify support in the model manual |
| **Serial (RS-232C, RS-485)** | Yes | Via NX-CIF or built-in on some models | Host Link, NT Link, Modbus RTU |
| **CompoBus/S, CompoNet** | CP1 (CompoBus/S) | Via gateways | Legacy remote I/O |

#### EtherNet/IP Tag Data Links

The NX built-in EtherNet/IP port supports **tag data links**, which exchange variables cyclically between controllers by name.

1. Set the **Network Publish** attribute of a global variable to **Output** (send) or **Input** (receive).
2. Open the **Tag Data Link Setting** (Network Configurator function integrated into Sysmac Studio).
3. Register the remote devices, and create **tag sets** and **connections** with a **Requested Packet Interval (RPI)**.
4. Transfer the settings to the controller and confirm the connection status.

Data types must match on both ends, and the maximum tag and connection counts depend on the controller.

#### Messaging

| Method | Description |
| --- | --- |
| **CIP communications instructions** | `CIPRead`, `CIPWrite` for reading and writing remote variables |
| **Socket instructions** | `SktUDPSend`, `SktTCPConnect`, `SktTCPSend`, `SktTCPRcv` and related for custom protocols |
| **FINS instructions** | Access CP, CJ, and CS series memory from NX/NJ |

#### Access from Third-Party Systems

- **OPC UA** (on models with the server) exposes variables with the **Network Publish** attribute.
- **FINS/UDP** or **FINS/TCP** can read the memory of CP and CJ controllers; for NX/NJ, use published variables through the supported methods.
- **CIP (EtherNet/IP)** provides variable access by name from compatible clients.

### Simulation and Debugging

| Tool | Use |
| --- | --- |
| **Simulator (Sysmac Studio)** | Runs the user program, including motion instructions, on the PC with simulated slaves and axes |
| **Watch Tab Page** | Read and modify variables online |
| **Data Trace** | Records selected variables against triggers with a resolution tied to the task period |
| **Break and step (online)** | Set breakpoints and step through programs (available in simulation, and with restrictions online) |
| **Cross Reference** | Locate where variables are used |
| **Program check** | Static build check for errors and warnings |
| **Controller Error Log** | Time-stamped events (observation, minor fault, partial fault, major fault) |
| **Troubleshooter** | Displays error causes and corrective actions |
| **Mechanical Data Trace / 3D Simulation** | Motion-related analysis [Unverified: availability varies by version and license] |

Simulation timing does not reproduce the real controller's execution time, EtherCAT jitter, or drive dynamics. Treat simulator results as functional verification only.

### Error Classification (NX/NJ)

| Level | Effect |
| --- | --- |
| **Observation** | Information; operation continues |
| **Minor fault** | Operation continues; user program can react |
| **Partial fault** | Part of the system stops (for example, a motion axis or a task) |
| **Major fault** | Program execution stops |

The specific classification of an event, and whether the controller stops, differ by error code and model. Consult the Troubleshooting Manual.

### Migration from CP and CJ to NX

| From | To | Notes |
| --- | --- | --- |
| CP1E / CP1L / CP1H | CP2E (Sysmac Studio) or NX1P2 | CP2E keeps a compact form factor; NX1P2 moves to the variable-based model |
| CJ1 / CJ2 | NX102 / NX502 | Different architecture; unit and network replacement needed |
| CX-Programmer ladder | Sysmac Studio ladder | Conversion tools exist (for example, converting CX-Programmer projects) but need manual rework of addresses, special instructions, and communications |
| CIO/D address logic | Variables and structured data | Redesign with data types, function blocks, and I/O ports is recommended over a one-to-one copy |
| Serial and Host Link systems | EtherNet/IP, OPC UA | Update HMI and SCADA connections |

**Migration checklist**

- Build an inventory of I/O, special units, networks, and HMI dependencies.
- Map memory areas to named variables and structures.
- Replace pulse-based positioning with EtherCAT servo axes or NX-PG units.
- Re-implement timers, counters, and instructions with IEC 61131-3 equivalents.
- Verify scan and task timing under the task model.
- Test in the Sysmac Studio simulator, then on hardware.

### Security

| Feature | Description |
| --- | --- |
| **User program protection** | Password protection or **data protection** of POUs and the project |
| **Controller access control** | **Security settings** including user authentication and operation authority on newer NX and NJ firmware |
| **Communications security** | Restricting access to the Ethernet ports and turning off unused services; OPC UA supports certificates and encryption |
| **Safe operation** | **Operation authority verification** with user accounts at different levels (administrator, designer, operator, and observer) [Inference: level names and functions depend on the version] |
| **Network segmentation** | Use firewalls and VLANs, and keep the control network separate from the IT network |

Apply IEC 62443 principles. The exact security features vary by controller model and firmware.

### Common Problems and Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Cannot go online | Wrong connection type, IP, or port; firewall | Verify the communication settings (USB or Ethernet), IP address, and PC network adapter |
| Configuration mismatch error | Actual EtherCAT or NX bus units differ from the configuration | Use **Compare and Merge** with the actual network configuration |
| EtherCAT slave not recognized | Wrong node address, ESI not installed, cable fault | Check the cable, node address, and ESI registration |
| Task period exceeded | Program execution time greater than the primary period | Optimize the program, move logic to a lower-priority task, or lengthen the period |
| Axis error on enable | Drive fault, DC synchronization problem, or missing home | Read the axis error ID, clear the drive alarm, and verify the DC and PDO settings |
| Variables reset after power cycle | Variable not assigned the Retain attribute | Set the Retain attribute and verify the retention memory |
| Tag data link not established | Mismatched tag names, types, or RPI, or a connection limit | Check the tag definitions and network parameters, and review the connection count |
| CP1 timer or counter behaves unexpectedly | Duplicate timer or counter number | Use each `TIM`/`CNT` number only once |
| CP program lost after power off | Battery depleted, or no backup in flash | Replace the battery (where fitted) and back up the program to the flash or memory cassette |

Error codes and LED behavior vary by model. Consult the Troubleshooting Manual.

### Selection Guidance

| Requirement | Suggested Choice | Reason |
| --- | --- | --- |
| Very small machine with basic logic | CP1E or CP2E | Cost-effective, embedded I/O |
| Small machine with pulse positioning | CP1H or CP1L | Built-in pulse outputs and high-speed counters |
| Compact machine with EtherCAT or EtherNet/IP | NX1P2 | Sysmac architecture in a compact form |
| Multi-axis machine with integrated motion | NX102 or NX502 | EtherCAT servo control and motion instructions |
| Large or high-speed line, many axes | NX701 | Top performance and capacity |
| Integrated safety | NX safety CPU and safety I/O | FSoE-based safety |
| Maintaining existing machines | CP1x or CJ | Plan lifecycle and migration |

### Best Practices

- Use **named variables, structures, and function blocks** in NX projects, and reserve fixed addresses for external interfaces only.
- Keep the **primary periodic task** light, restricted to motion and time-critical logic, and put other logic in lower-priority tasks.
- Register **ESI files and document the EtherCAT topology, node addresses, and PDO mappings**.
- Choose the **EtherCAT cycle time** deliberately, and verify jitter and load with Data Trace.
- Use **Retain** and **Constant** attributes intentionally.
- Test in **Simulator** before hardware download, and confirm timing on real hardware.
- Apply **user authentication, project protection, and unused service shutdown**.
- Back up projects, and record the Sysmac Studio, controller firmware, and unit versions.
- For CP series, allocate the **CIO, W, H, and D areas** on a written map, and keep timer and counter numbers unique.
- Plan the **lifecycle**: identify discontinued CP and CJ components and schedule migration.

### Summary

**Conclusion**

Omron's CP series provides compact, address-based controllers for small machines, programmed mainly in CX-Programmer, while the NX series (with the earlier NJ series) provides a variable-based, IEC 61131-3 machine-automation platform built on EtherCAT and EtherNet/IP and engineered entirely in Sysmac Studio. Sysmac Studio unifies hardware configuration, tasks, programming, motion, safety, simulation, and HMI in a single project. Successful use of these platforms depends on choosing the right family for the machine scale, structuring NX programs around tasks, variables, and function blocks, configuring EtherCAT and EtherNet/IP carefully, and planning migration from legacy address-based programs with deliberate redesign rather than a direct copy.

**Related Topics**

- CX-Programmer and CX-One for CP1E, CP1L, and CP1H
- Omron CIO, Work, Holding, and Data Memory area organization
- FINS protocol and Host Link communications
- Sysmac Studio task design and the primary periodic task
- EtherCAT slave configuration, PDO mapping, and Distributed Clock
- PLCopen motion control and axes groups on NX controllers
- EtherNet/IP tag data links and CIP messaging
- OPC UA server and Database Connection on NX controllers
- NX safety CPU and Fail-safe over EtherCAT (FSoE)
- NA series HMI integration with Sysmac Studio
- Migrating CP and CJ programs to NX
- Sysmac Studio simulation and data trace
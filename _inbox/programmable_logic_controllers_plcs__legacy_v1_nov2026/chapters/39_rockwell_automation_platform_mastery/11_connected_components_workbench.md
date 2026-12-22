## Connected Components Workbench


### Introduction

Connected Components Workbench (CCW) is Rockwell Automation's integrated engineering environment for its "component-class" automation products. In PLC terms, its main target is the **Micro800** controller family (Micro810, Micro820, Micro830, Micro850, Micro870). From a single software package you can:

- Program Micro800 controllers in IEC 61131-3 languages.
- Configure and commission PowerFlex drives and other supported devices.
- Design **PanelView 800** (PV800) HMI applications.
- Configure software-configurable safety relays and other supported devices.

CCW is distinct from **Studio 5000 Logix Designer**, which targets the Logix 5000 family (ControlLogix, CompactLogix, GuardLogix). CCW uses IEC-style variables and data types, whereas Logix uses its own tag-based model.

Menu names, device support, instruction availability, and limits vary by CCW version, controller model, and firmware revision. Verify specifics against the release notes and user manuals for your installed versions.

**Key Points**

- CCW is one project environment for a small machine: controller logic, HMI screens, drive parameters, and device configuration in a single solution.
- Programming uses **Ladder Diagram (LD)**, **Function Block Diagram (FBD)**, and **Structured Text (ST)**. Sequential Function Chart and Instruction List are not part of the Micro800 programming set in CCW [Unverified: confirm for your version].
- Reusable code is built with **User-Defined Function Blocks (UDFBs)**, which keep per-instance state, and **User-Defined Functions (UDFs)**, which are stateless.
- Variables are declared in grids (Local and Global), not created implicitly by addressing. Embedded I/O is exposed through system-generated variables such as `_IO_EM_DI_00`.
- Communication paths include USB (programming), Ethernet (EtherNet/IP and Modbus TCP on Ethernet-capable models), and serial (Modbus RTU, CIP Serial, ASCII).
- A free **Standard Edition** exists, and a licensed **Developer Edition** adds extra capabilities.

### Editions and Licensing

| Edition | Cost Model | Typical Use |
| --- | --- | --- |
| Standard | Free download (registration typically required) | Programming, configuration, and HMI design for supported devices |
| Developer | Licensed, activated through Rockwell's licensing system | Adds productivity and development features beyond Standard [Unverified: the exact feature differences change between releases, so check the current edition comparison] |

Downloads are typically obtained from Rockwell's Product Compatibility and Download Center (PCDC). The Windows versions supported, the required disk space, and the prerequisite components depend on the CCW release. Check the installation guide before installing.

### Supported Devices Overview

| Device Class | Examples | What CCW Provides |
| --- | --- | --- |
| Controllers | Micro810, Micro820, Micro830, Micro850, Micro870 | Programming, I/O configuration, communications, motion, diagnostics |
| HMI | PanelView 800 terminals | Screen design, tag binding, alarms, trends, recipes |
| Drives | PowerFlex 4-class, 520-series (for example PowerFlex 525), and others | Parameter configuration, guided setup, monitoring |
| Safety | Guardmaster 440C-CR30 software-configurable safety relay | Safety logic configuration |
| Motor protection and other devices | E300 electronic overload relay, soft starters, and others | Device parameter configuration [Unverified: the supported list varies by version] |

### Environment Layout

(svg_diagram) The diagram below shows how a PC running CCW connects to the devices it configures.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="100%" role="img" aria-labelledby="ccw-title">
<title id="ccw-title">CCW Device Ecosystem (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">CCW Device Ecosystem (svg_diagram)</text>
<rect x="250" y="50" width="260" height="80" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="380" y="78" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">Engineering PC</text>
<text x="380" y="98" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Connected Components Workbench</text>
<text x="380" y="116" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Project Organizer, Editors, Debugger</text>
<rect x="30" y="250" width="200" height="90" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="130" y="278" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">Micro800 Controller</text>
<text x="130" y="298" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Embedded I/O, Plug-in Modules,</text>
<text x="130" y="316" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Expansion I/O</text>
<rect x="270" y="250" width="200" height="90" rx="8" fill="#fef9c3" stroke="#854d0e" stroke-width="1.5" />
<text x="370" y="278" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">PanelView 800</text>
<text x="370" y="298" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">HMI screens, alarms,</text>
<text x="370" y="316" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">trends, recipes</text>
<rect x="510" y="250" width="220" height="90" rx="8" fill="#fae8ff" stroke="#6b21a8" stroke-width="1.5" />
<text x="620" y="278" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">Drives and Other Devices</text>
<text x="620" y="298" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">PowerFlex, safety relay,</text>
<text x="620" y="316" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">overload relay</text>
<line x1="330" y1="130" x2="130" y2="250" stroke="#111111" stroke-width="1.5" />
<text x="195" y="178" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">USB / Ethernet</text>
<line x1="380" y1="130" x2="370" y2="250" stroke="#111111" stroke-width="1.5" />
<text x="425" y="195" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Ethernet / USB / SD</text>
<line x1="430" y1="130" x2="620" y2="250" stroke="#111111" stroke-width="1.5" />
<text x="560" y="178" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Ethernet / Serial</text>
<line x1="230" y1="300" x2="270" y2="300" stroke="#111111" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="470" y1="300" x2="510" y2="300" stroke="#111111" stroke-width="1.5" stroke-dasharray="4 3" />
<text x="380" y="380" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Dashed lines: runtime communication paths between devices (Ethernet or serial)</text>
</svg>

### Workspace Components

| Pane | Purpose |
| --- | --- |
| Project Organizer | Tree of controllers, programs, UDFBs, UDFs, data types, global variables, and attached devices |
| Device Toolbox | Catalog of devices to add (controllers, drives, HMIs, modules) and of instructions and language elements when an editor is open |
| Editor area | LD, FBD, or ST editors; variable grids; device configuration pages; HMI screen editor |
| Properties | Settings for the selected object, such as controller, module, or variable |
| Output | Build results, errors, and warnings |
| Connection Browser | Browse and select the communication path to a controller or device |

### Project Workflow

```mermaid
flowchart TD
    A["Create project and add controller"] --> B["Configure hardware: embedded I/O, plug-in modules, expansion I/O"]
    B --> C["Declare variables and data types"]
    C --> D["Write programs: LD, FBD, ST, UDFBs"]
    D --> E["Build and review errors"]
    E -->|"Errors"| D
    E -->|"Clean build"| F["Connect: USB, Ethernet, or Serial"]
    F --> G["Download to controller"]
    G --> H["Run, monitor, and debug"]
    H -->|"Changes needed"| D
    H --> I["Configure drives, HMI, safety devices"]
    I --> J["Save, archive, and document"]
```

### Creating a Project

1. Start CCW and choose to create a new project, or add a controller to an existing solution.
2. In the Device Toolbox, select the exact catalog number, for example a 2080-LC50 family Micro850 variant. Select the correct model and firmware revision, because the instruction set and memory differ by model.
3. Rename the project and the controller to meaningful names.
4. Open the controller's configuration page and define the following:
   - Embedded I/O options (such as input filter settings and analog ranges).
   - Plug-in modules (such as serial, analog, or memory backup modules) in their slots.
   - Expansion I/O modules, in their physical order.
5. Add programs and assign them to tasks.
6. Declare variables, write logic, and build.

Right after adding a controller, CCW creates variables for the I/O it has been told about. If you later change the plug-in or expansion configuration, review any logic that referenced the old I/O variables.

### Micro800 Hardware Context

| Model | Notable Characteristics |
| --- | --- |
| Micro810 | Compact, fixed I/O, limited expansion, no plug-in slots [Unverified: confirm the current model options] |
| Micro820 | Embedded Ethernet, plug-in slots, small I/O counts |
| Micro830 | Serial-based, plug-in slots, 10/16/24/48-point options, embedded high-speed counter and pulse capability |
| Micro850 | Embedded Ethernet, expansion I/O support, higher I/O counts, embedded pulse-train outputs for motion |
| Micro870 | Larger program and memory capacity, greater expansion capability |

Memory sizes, expansion module limits, embedded high-speed counter frequencies, and the number of supported motion axes differ by model. Use the user manual and datasheet for your catalog number.

### IEC 61131-3 Languages in CCW

| Language | Strengths | Typical Use |
| --- | --- | --- |
| Ladder Diagram (LD) | Graphical, familiar to electricians | Interlocks, discrete logic, motor control |
| Function Block Diagram (FBD) | Data-flow view, easy to see signal paths | Analog processing, PID loops, signal conditioning |
| Structured Text (ST) | Compact for math, loops, and arrays | Calculations, string handling, state machines |

Each program, UDFB, and UDF is written in one language. Mixed-language solutions are built by calling UDFBs, which can be written in a different language, from other programs.

### Variables and Data Types

#### Variable Grids

Variables are declared in the **Local Variables** grid of a program, UDFB, or UDF, or in the **Global Variables** grid of the controller. The main columns are:

| Column | Meaning |
| --- | --- |
| Name | Identifier used in logic |
| Data Type | BOOL, INT, REAL, TIME, STRING, arrays, UDT, function block types, and so on |
| Dimension | Array dimensions, for example `[0..9]` |
| String Size | Maximum characters for STRING variables |
| Direction | For UDFBs and UDFs: Var, Input, Output, or In/Out |
| Initial Value | Value at download or power-up (depending on retention) |
| Retained | Whether the value persists through power cycles |
| Alias | Maps a variable name onto another variable, commonly used to give an I/O variable a descriptive name |
| Attribute | Read or Read/Write access for external communications, such as an HMI |
| Comment | Documentation text |

#### Common Data Types

| Type | Size | Notes |
| --- | --- | --- |
| BOOL | 1 bit | Discrete |
| SINT / USINT | 8-bit | Signed or unsigned |
| INT / UINT | 16-bit | Signed or unsigned |
| DINT / UDINT | 32-bit | Signed or unsigned |
| LINT / ULINT | 64-bit | Availability depends on controller and firmware |
| REAL | 32-bit float | Single-precision |
| LREAL | 64-bit float | Availability depends on controller and firmware |
| TIME | Duration | Literals like `T#500ms`, `T#5s` |
| STRING | Up to 255 characters | Default length is set in the grid |
| Arrays | Multi-dimensional | The maximum number of dimensions and elements is limited by the controller |
| User-defined types | Structures | Created in the Data Types section of the project |

#### I/O and System Variables

| Pattern | Meaning |
| --- | --- |
| `_IO_EM_DI_00` | Embedded digital input 0 |
| `_IO_EM_DO_00` | Embedded digital output 0 |
| `_IO_EM_AI_00` | Embedded analog input 0 |
| `_IO_P1_...` | Plug-in module in slot 1 |
| `_IO_X1_...` | Expansion module 1 |
| `_SYSVA_...` | System variables such as first scan, scan time, and constants [Unverified: exact names vary by firmware, so browse the variable list] |

The generated I/O names are terse. A common practice is to use an **alias** so logic reads as `Start_PB` instead of `_IO_EM_DI_00`.

### Program Organization and Tasks

- A Micro800 project has a **cyclic task** that executes its assigned programs in order, repeatedly.
- **Interrupt tasks** can be assigned for time-critical logic. Types include the **Selectable Timed Interrupt (STI)**, which executes at a fixed period, the **Event Input Interrupt (EII)** triggered by an input edge, the **High-Speed Counter (HSC) interrupt**, and a **User Fault Routine (UFR)** executed on a controller fault.
- A watchdog monitors task execution time. A cyclic program that exceeds the watchdog limit causes a controller fault.
- Keep interrupt programs short, because they preempt the cyclic task.

The number of programs, the minimum STI period, and the available interrupts vary by controller model and firmware.

### Instruction Set Highlights

| Category | Examples |
| --- | --- |
| Bit logic | Contacts, coils, set/reset, rising/falling edge detection (`R_TRIG`, `F_TRIG`) |
| Timers and counters | `TON`, `TOF`, `TP`, `CTU`, `CTD`, `CTUD` |
| Math and comparison | ADD, SUB, MUL, DIV, comparisons, `ABS`, `SQRT`, `MIN`, `MAX`, `LIMIT` |
| Conversion | `ANY_TO_REAL`, `ANY_TO_INT`, and similar |
| Strings | Concatenation, find, mid, and conversion functions |
| Process | PID function blocks (for example the `IPIDCONTROLLER` block in the Micro800 library) |
| High-speed I/O | `HSC`, PWM, PTO and motion function blocks |
| Communications | `MSG_CIPGENERIC`, `MSG_CIPSYMBOLIC`, `MSG_MODBUS`, serial-port ASCII instructions |
| Motion | `MC_Power`, `MC_Home`, `MC_MoveAbsolute`, `MC_MoveRelative`, `MC_MoveVelocity`, `MC_Halt`, `MC_Stop`, `MC_Reset` |

Instruction names and parameter lists are version-dependent. Open the instruction's help page from the Device Toolbox to check pin names.

### Example 1: Motor Start/Stop with Seal-In

**Variables (Local):**

| Name | Type | Alias / Notes |
| --- | --- | --- |
| Start_PB | BOOL | Alias of `_IO_EM_DI_00` |
| Stop_PB | BOOL | Alias of `_IO_EM_DI_01` (wired normally closed) |
| Fault_In | BOOL | Alias of `_IO_EM_DI_02` |
| Motor_Run | BOOL | Alias of `_IO_EM_DO_00` |
| StartDelay | TON | Timer instance |
| Conveyor_Run | BOOL | Alias of `_IO_EM_DO_01` |

**Example (Ladder, text sketch):**

```text
Rung 1: Seal-in motor control

 +--] [ Start_PB ----+
|                    |
-+                    +--] [ Stop_PB ---]/[ Fault_In ---( Motor_Run )--
|                    |
 +--] [ Motor_Run ---+

Rung 2: Delayed start for downstream conveyor

--] [ Motor_Run ---[ TON  StartDelay  PT:=T#5s ]--
--] [ StartDelay.Q ------------------------------( Conveyor_Run )--
```

With the stop button wired as a normally closed contact, the input reads TRUE during normal operation, so the logic uses a normally open instruction (`] [`) for `Stop_PB`. A broken wire then reads as a stop.

**Example (Structured Text equivalent):**

```text
Motor_Run := (Start_PB OR Motor_Run) AND Stop_PB AND NOT Fault_In;

StartDelay(IN := Motor_Run, PT := T#5s);
Conveyor_Run := StartDelay.Q;
```

**Output** (expected behavior):

- Pressing and releasing `Start_PB` with no fault energizes `Motor_Run`, which stays on through the seal-in.
- 5 seconds after `Motor_Run` turns on, `Conveyor_Run` turns on.
- Opening the stop circuit, or a fault, drops `Motor_Run` and then `Conveyor_Run`.

### Example 2: User-Defined Function Block

A **UDFB** is a reusable block with its own internal state. Each instance keeps its own variables, much like an Add-On Instruction in Logix. A **UDF** returns a value from its inputs and keeps no state.

**UDFB `Motor_Ctrl` interface:**

| Name | Direction | Type | Purpose |
| --- | --- | --- | --- |
| Start | Input | BOOL | Start request |
| Stop | Input | BOOL | Stop request (TRUE = OK to run) |
| Fault | Input | BOOL | External fault |
| Feedback | Input | BOOL | Run contactor feedback |
| FeedbackTime | Input | TIME | Allowed time to confirm run |
| Run | Output | BOOL | Run command |
| FailToStart | Output | BOOL | Feedback not confirmed in time |
| FbTimer | Var | TON | Internal timer |

**Example (ST body):**

```text
Run := (Start OR Run) AND Stop AND NOT Fault AND NOT FailToStart;

FbTimer(IN := Run AND NOT Feedback, PT := FeedbackTime);
FailToStart := FbTimer.Q OR (FailToStart AND Run);

IF NOT Run THEN
    FailToStart := FALSE;
END_IF;
```

**Usage (ST in a program):**

```text
Pump1(Start := Pump1_Start, Stop := Pump1_Stop, Fault := Pump1_Ovl,
      Feedback := Pump1_Fb, FeedbackTime := T#3s);
Pump1_Out := Pump1.Run;
```

Here `Pump1` is declared as a variable of type `Motor_Ctrl`. Declare `Pump2` and call it the same way for a second motor, with independent state.

**Key Points**

- UDFBs can be exported and imported to share them between projects. The Rockwell sample code libraries supply prebuilt examples.
- Protecting a UDFB's source (where the version supports it) hides its logic from downstream users. Store the unprotected source safely.
- Avoid writing to global variables from inside UDFBs. Passing values through inputs and outputs keeps blocks reusable.

### Example 3: Analog Scaling

Scaling converts raw analog counts to engineering units with a linear mapping:

$$y = y_{min} + \frac{(x - x_{min})(y_{max} - y_{min})}{x_{max} - x_{min}}$$

For a 12-bit input module reading 0 to 4095 counts that maps to a 0.0 to 100.0 percent level:

```text
Level_Pct := ANY_TO_REAL(Level_Raw) * 100.0 / 4095.0;
Level_Pct := LIMIT(0.0, Level_Pct, 100.0);   // clamp to range
```

**Output:** if `Level_Raw` is 2048, `Level_Pct` is approximately 50.01.

The actual raw range depends on the module and its configured range (voltage or current, resolution, and sign). Confirm the count range from the module's documentation and configuration page.

### Example 4: Discrete PID in an STI

A discrete positional PID computes the output from the error $e_k = SP - PV$ at sample period $T_s$:

$$u_k = K_p e_k + K_i T_s \sum_{j=0}^{k} e_j + K_d \frac{e_k - e_{k-1}}{T_s}$$

Production applications normally use the controller's built-in PID function block. The explicit code below shows the structure, including an anti-windup clamp on the integral term. Run it in a **Selectable Timed Interrupt** so that $T_s$ is constant.

```text
Err := SP - PV;
Integral := Integral + (Err * Ts);
Integral := LIMIT(IntegralMin, Integral, IntegralMax);   // anti-windup
Deriv := (Err - PrevErr) / Ts;
Out := (Kp * Err) + (Ki * Integral) + (Kd * Deriv);
Out := LIMIT(0.0, Out, 100.0);
PrevErr := Err;
```

If the program runs in the cyclic task instead, the scan time varies and the effective $T_s$ changes, which degrades tuning. [Inference: a measured or fixed sample time inside an STI gives more repeatable loop behavior, but verify against your scan-time characteristics.]

### Communications

#### Connecting from CCW

| Method | Typical Use |
| --- | --- |
| USB | Direct programming connection, first-time setup, and recovering a controller with an unknown IP address |
| Ethernet (EtherNet/IP) | Programming, monitoring, and downloads over the network on Ethernet-capable models |
| Serial | Programming or communication on serial-port models using a configured driver |

Use the **Connection Browser** to select the controller. The communication driver components installed with CCW provide the underlying paths [Unverified: the specific driver technology and its names depend on the CCW version].

#### Controller Ethernet Configuration

On Ethernet-capable controllers, configure these in the controller's **Ethernet** properties:

- IP address, subnet mask, and gateway.
- Whether the address is static or obtained by BOOTP or DHCP. Factory defaults vary by model, so check the manual.
- Optionally, port and protocol settings.

#### Serial Port Configuration

Configure the embedded or plug-in serial port in the controller's **Serial Port** properties:

| Setting | Examples |
| --- | --- |
| Driver | CIP Serial, Modbus RTU, ASCII |
| Baud rate | 9600, 19200, and others |
| Parity / stop bits | None, Even, Odd; 1 or 2 stop bits |
| Modbus role | Master or slave, with a node address |

Both ends of a link must agree on baud rate, parity, stop bits, and Modbus role.

#### Modbus Mapping (Controller as Slave or Server)

In the controller's **Modbus Mapping** settings, link Modbus addresses to variables so that external masters or clients can read or write them. A typical mapping is:

| Modbus Address (conventional) | Data | Example Variable |
| --- | --- | --- |
| 000001 | Coil | `Pump1_Run` |
| 100001 | Discrete input | `Tank_High_Level` |
| 300001 | Input register | `Level_Raw` |
| 400001 | Holding register | `Setpoint_Level` |

Variables mapped for external write must have the proper attribute (Read/Write) and appropriate data types. Register width, byte and word order, and array mapping behavior differ by system. Verify the byte order when exchanging REAL or DINT values with a third-party device.

#### Modbus Master Messaging

`MSG_MODBUS` is the instruction used by a Micro800 controller to read or write data on a remote Modbus device. It is configured through structured inputs for these items:

| Input | What It Holds |
| --- | --- |
| Local configuration | Channel (port), trigger type, Modbus function (for example read holding registers), and element count |
| Target configuration | Starting address and node address of the remote device |
| Local address | Array of variables that holds the data read or the data to be written |

Because the data structure names and field meanings are version-specific, base your implementation on the sample project and instruction help for your CCW version.

#### CIP Messaging and Symbolic Access

- `MSG_CIPGENERIC` sends explicit CIP service requests to other EtherNet/IP devices.
- `MSG_CIPSYMBOLIC` reads or writes tags by name on other controllers that support symbolic access.
- Logix controllers can in turn exchange data with a Micro800 through messaging. The supported messaging types and tag naming conventions depend on the controller and firmware.
- Implicit (Class 1) I/O connections are not universally available on Micro800 controllers. [Unverified: confirm support for your model and firmware before designing an architecture around it.]

### HMI Development with PanelView 800

CCW includes an HMI editor for **PanelView 800** terminals. The workflow is:

1. Add a PV800 terminal (matching catalog number and firmware) to the solution.
2. Define the **communication** to the controller (Ethernet or serial), including the controller's address or node.
3. Create **tags** that reference controller variables by name, or define internal HMI-only tags.
4. Build **screens** with objects such as buttons, numeric displays, indicators, trends, and alarm views.
5. Define **alarms**, **recipes**, **security**, and **languages** if required.
6. **Validate** the application, then **download** it to the terminal over Ethernet or USB, or transfer it by SD card.

**Example (Tag Binding Concept):**

| HMI Object | Bound Variable | Behavior |
| --- | --- | --- |
| Momentary button | `Start_Cmd` | Writes TRUE while pressed |
| Indicator | `Motor_Run` | On when the motor runs |
| Numeric display | `Level_Pct` | Shows engineering-unit value |
| Numeric input | `Setpoint_Level` | Writes operator entry |

As with a Logix system, use a **request and arbitrate** pattern. The HMI sets a command bit and the controller logic acts on it only if permissives allow, then clears the request. Controller-side validation and clamping of setpoints protects the process even if an HMI limit is misconfigured.

Feature limits (screen count, alarm count, trend points, recipe size, language support) vary by terminal model and firmware. Check them in the PV800 documentation before sizing an application.

### Drive and Device Configuration

CCW provides device configuration pages for supported drives and other devices. Common tasks include:

- Adding the drive to the solution and connecting to it through the embedded serial port, Ethernet adapter, or the controller's communications path.
- Using guided or wizard-style setup for basic parameters (motor nameplate data, acceleration and deceleration times, control source, speed reference source).
- Uploading and downloading parameter sets, and comparing the device against the project values.
- Monitoring status and fault information while commissioning.

When a PowerFlex drive is controlled from a Micro800 controller, the control path is typically one of these:

| Control Method | Notes |
| --- | --- |
| Hardwired I/O | Simple start/stop and analog speed reference |
| Serial (Modbus RTU) | Uses `MSG_MODBUS` or sample code from Rockwell |
| EtherNet/IP | Uses CIP messaging or sample code, depending on the drive's communication option |

Rockwell publishes sample UDFBs and application notes for common drives. Review them for current instructions rather than deriving register maps from memory.

### Motion Control

Micro850-class controllers can drive stepper or servo amplifiers through embedded **pulse-train outputs (PTO)**:

- Define each **axis** in the controller's motion configuration, associating it with a PTO channel and its limit, home, and direction I/O.
- Configure units, scaling (pulses per user unit), and maximum velocity and acceleration.
- Use the `MC_` function blocks to sequence the axis.

**Example (Structured Text sketch):**

```text
PowerAxis(Axis := Axis1, Enable := TRUE);
HomeAxis(Axis := Axis1, Execute := Home_Cmd);

MoveAbs(Axis := Axis1, Execute := Move_Cmd, Position := Target_Pos,
        Velocity := 100.0, Acceleration := 500.0, Deceleration := 500.0);
```

The `PowerAxis`, `HomeAxis`, and `MoveAbs` variables would be declared as instances of the matching motion function blocks. Parameter names differ between releases, so consult the instruction help. The number of axes and the maximum pulse rate are model-specific.

### Safety Configuration

Standard Micro800 controllers do not perform safety functions. For safety, CCW can configure a **software-configurable safety relay** such as the Guardmaster 440C-CR30, using a dedicated safety editor. Key practices are:

- Keep safety logic fully inside the safety relay. Do not make a safety function depend on the standard controller or on HMI communication.
- Use the relay's own verification and signature features and follow the validation procedure in its manual.
- Document and lock the configuration after validation.

### Debugging, Forcing, and Simulation

| Tool | Purpose |
| --- | --- |
| Online monitoring | View variable values in the logic editors and variable grids while the controller runs |
| Watch window | Track selected variables in one place |
| Force/Lock | Override a variable or I/O value for testing [use with caution] |
| Run/Program mode control | Switch the controller between running and stopped states |
| Run Mode Change | Download modified logic without stopping the controller, where supported |
| Controller diagnostics | View fault codes, scan times, and status |
| Simulator | Run logic on a PC without hardware, where the edition and version provide it [Unverified: the simulator availability depends on edition and release] |

**Key Points**

- Treat forces as temporary. A forced output can create unsafe conditions if the process or people are not isolated. Follow your site's lockout and force procedures.
- Before using Run Mode Change on a live machine, verify the downloaded change, because errors affect the running process immediately.
- A simulated environment does not reproduce all I/O behavior, communication timing, or fault conditions. Test on hardware before commissioning.

### Memory Backup, Firmware, and Restart

- **Backup/restore module:** an optional plug-in memory module (such as the 2080-MEMBAK-RTC, which can also provide a real-time clock) stores a copy of the project so a replacement controller can be loaded without a PC.
- **Retained variables:** only variables marked Retained persist through power loss. All other variables reset to their initial values.
- **Firmware updates:** use the firmware update utility that matches your CCW version (for example, ControlFLASH or ControlFLASH Plus), and keep the firmware revision in the project consistent with the controller. Always review the release notes first, because updating firmware can change behavior.
- **Fault recovery:** the User Fault Routine can handle selected faults. Major faults stop the controller until cleared.

### Security

- Apply a **controller password** and enable program protection options that restrict upload and download.
- Disable unused communication ports and protocols, and limit physical access to USB and serial ports.
- Segment the industrial network and restrict who can reach the controller's Ethernet port.
- Keep CCW and controller firmware updated, and review Rockwell security advisories for your products.
- Support for secure communication features (for example CIP Security) depends on the controller and firmware [Unverified: confirm for each model].

### Project Management and Documentation

- A CCW **solution** (typically saved with a `.ccwsln` file) holds the controller, HMI, and device projects. CCW can also save a portable **archive** for backup and transfer [Unverified: confirm the archive file extension and the content in your version].
- Export variable lists to a spreadsheet-compatible format for review or bulk editing, and import them back after validation.
- Use consistent naming, for example `Equipment_Function` (such as `Pump1_Run`), and write comments on variables and rungs.
- Back up the project after every commissioning milestone, and store the archive alongside the firmware revision and the device parameter files.
- The Connected Components Accelerator Toolkit (CCAT) provides prebuilt code, screens, and documentation for common machine functions. Review its compatibility with your CCW version before use.

### Migration to Logix

CCW and Logix Designer use different programming models, so a Micro800 project does not generally convert automatically to a Logix project [Unverified: check for current Rockwell migration utilities]. A manual migration usually follows these steps:

1. Inventory the I/O, the communications, and the HMI tags.
2. Map data types: IEC types to Logix types, STRING lengths, and UDTs.
3. Re-implement UDFBs as Add-On Instructions or routines.
4. Rebuild communication (Modbus, CIP messaging) with Logix equivalents.
5. Rebuild or migrate HMI screens from PanelView 800 to a FactoryTalk View ME or PanelView Plus project.
6. Test thoroughly against the original behavior, including timing-sensitive logic.

### Troubleshooting

| Symptom | Common Causes | Checks |
| --- | --- | --- |
| Cannot find the controller over USB | Driver not installed, bad cable, wrong CCW version for the firmware | Check Device Manager, try another cable and port, confirm firmware compatibility |
| Cannot connect over Ethernet | Wrong IP, subnet mismatch, BOOTP/DHCP setting, firewall or switch issue | Ping the controller, verify the IP on the controller's configuration (via USB if needed) |
| Build errors on undeclared variables | Typo, missing declaration, wrong scope (local vs global) | Check the variable grids and the Output pane messages |
| Download fails | Firmware or controller model mismatch, controller in a fault state, memory exceeded | Match the project's controller catalog number and firmware revision to the hardware |
| I/O variable not updating | I/O module not configured in the project, module wiring, forced value | Check the hardware configuration and look for forces |
| Controller faults to a watchdog error | Cyclic logic too slow, long loops, heavy messaging | Review the scan time diagnostics and move time-critical logic to an STI |
| HMI shows tag errors | Controller address wrong, tag attribute set to read-only, variable renamed | Verify the communication setup and tag bindings, then re-validate and download |
| Modbus values wrong | Address offset by one, byte or word order, data type mismatch | Confirm the 0-based or 1-based addressing convention and the register data format |
| Retained values lost | Variable not marked Retained, memory module or battery issue | Check the variable attribute and the retention settings |

### Best Practices

- Select the exact controller model and firmware revision at project creation, and keep them aligned with the hardware.
- Use aliases for all physical I/O and keep a documented I/O list.
- Prefer UDFBs for repeated devices such as motors, valves, and PID loops.
- Keep the cyclic task fast, and move periodic control to STIs.
- Validate inputs from the HMI in the controller, and use a request-and-arbitrate command pattern.
- Keep safety functions in dedicated safety hardware, independent from the standard controller and the HMI.
- Archive the project, the firmware revision, and drive parameter files together after each release.
- Check the release notes before upgrading CCW or firmware, because instruction behavior and device support can change.

**Conclusion**

Connected Components Workbench gives small and mid-sized machine builders a single environment for programming Micro800 controllers, designing PanelView 800 HMIs, and configuring drives and safety devices. Its IEC 61131-3 variable-based model, UDFB reuse, STI-based timed execution, and built-in messaging cover most standalone-machine needs. Good results come from careful hardware and firmware selection, clean variable and alias management, a clear request-and-arbitrate interface to the HMI, and disciplined backup and documentation. Feature availability and limits vary by CCW edition, version, controller model, and firmware, so confirm them in the current Rockwell documentation before committing to a design.

**Related Topics**

- Micro800 controller selection and I/O sizing
- IEC 61131-3 Structured Text programming for Micro800
- User-Defined Function Blocks and library management
- Micro800 high-speed counters and interrupt tasks
- Embedded motion control with PTO axes
- Modbus RTU and Modbus TCP integration with Micro800
- CIP messaging between Micro800 and Logix controllers
- PanelView 800 application design and alarm management
- PowerFlex 520-series drive commissioning
- Guardmaster 440C-CR30 safety relay configuration
- Connected Components Accelerator Toolkit (CCAT)
- Migrating from Micro800 to CompactLogix and Studio 5000
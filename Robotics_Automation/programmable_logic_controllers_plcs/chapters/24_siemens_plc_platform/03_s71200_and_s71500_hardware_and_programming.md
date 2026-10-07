## S7-1200 and S7-1500 Hardware and Programming


### Introduction

The SIMATIC S7-1200 and S7-1500 are Siemens' two mainstream PLC platforms, both engineered with the Totally Integrated Automation Portal (TIA Portal), Siemens' unified engineering environment for controllers, HMI, and drives. The S7-1200 is the compact "basic" controller for small to mid-sized machines. The S7-1500 is the modular "advanced" controller for mid-range to high-end machines, lines, and plants. Both use PROFINET as the primary communication interface, share the same symbolic programming model with optimized block access, and support the IEC 61131-3 languages LAD, FBD, and SCL.

**Key Points**

- **S7-1200:** compact CPU with onboard I/O, expandable with signal boards, signal modules, and communication modules.
- **S7-1500:** modular CPU on a backplane rack, with a front display, faster execution, larger memory, and a broader range of variants (Compact, Technology, Failsafe, Redundant, Software Controller).
- Programs are organized into **organization blocks (OB), functions (FC), function blocks (FB), and data blocks (DB)**.
- Both platforms default to **optimized block access**, which uses symbolic addressing and compiler-managed memory layout.
- Programs are not directly interchangeable between the two families. Hardware configuration, instruction availability, and some system behaviors differ.
- Specifications vary by CPU model and firmware version [Unverified for individual models], so always consult the datasheet.

### Platform Comparison

Values are indicative. Exact figures depend on the CPU model and firmware.

| Aspect | S7-1200 | S7-1500 |
| --- | --- | --- |
| Target applications | Small to medium machines, stand-alone equipment | Medium to large machines, production lines, plants |
| Construction | Compact CPU with integrated I/O | Modular CPU on a mounting rail with a system power supply option |
| Expansion | Signal board (SB), up to 8 signal modules (SM) on larger CPUs, up to 3 communication modules (CM) | Up to 32 modules per rack on standard CPUs (rack layout varies by CPU) |
| Communication | Integrated PROFINET, with a second port or integrated switch on some models | One to three interfaces depending on CPU; PROFINET, and PROFIBUS via CM or on some CPUs |
| Display | None on the CPU | Front display for diagnostics and IP address setup |
| Performance | Basic | High to very high, with fast bit and word execution |
| Motion control | PTO-based axes and basic motion instructions | Advanced motion; Technology CPUs add cams, gearing, and kinematics |
| Safety | Failsafe variants available | Failsafe variants with a broader safety scope |
| Redundancy | Not available | R-series and H-series CPUs |
| Web server | Available | Available, with user-defined pages |
| OPC UA | Server on newer firmware, license dependent [Unverified] | Server (and client on some CPUs), license dependent |
| Program memory | Limited | Large, scaling by CPU class |

### S7-1200 Hardware

#### CPU Family and Naming

CPU models are named `CPU 121xC`. The most common are CPU 1211C, 1212C, 1214C, 1215C, and 1217C. The digits reflect the performance class and I/O count.

The power/input/output variant is written as a three-part suffix:

| Suffix | Supply voltage | Digital inputs | Digital outputs |
| --- | --- | --- | --- |
| **DC/DC/DC** | 24 V DC | 24 V DC | 24 V DC transistor |
| **AC/DC/Relay** | 120/240 V AC | 24 V DC | Relay |
| **DC/DC/Relay** | 24 V DC | 24 V DC | Relay |

Transistor outputs switch faster and are required for pulse train output (PTO). Relay outputs are slower, handle higher voltages, and are not suitable for high-speed pulsing.

#### Expansion Options

| Module type | Abbreviation | Mounting | Typical use |
| --- | --- | --- | --- |
| Signal board | SB | Snaps onto the front of the CPU | Adds a small number of I/O points without changing the footprint |
| Signal module | SM | Right of the CPU | Digital, analog, and RTD/thermocouple I/O |
| Communication module | CM | Left of the CPU | RS-232, RS-485, PROFIBUS master/slave, GSM, IO-Link master |
| Communication processor | CP | Left of the CPU | Additional Ethernet or WAN connectivity |

Expansion limits, the number of allowed modules, and available options depend on the CPU model [Unverified for each CPU].

#### Integrated Technology

- **High-speed counters (HSC):** count fast encoder or sensor pulses independently of the scan cycle.
- **Pulse train output (PTO) and pulse-width modulation (PWM):** drive stepper or servo drives, or provide variable outputs.
- **PID control:** PID_Compact and related technology objects.
- **Motion control:** positioning axes and the associated motion instructions.

#### Memory Areas

| Memory | Purpose |
| --- | --- |
| **Load memory** | Non-volatile storage for the program, data, and configuration (internal, and expandable with a memory card) |
| **Work memory** | Volatile execution memory for code and data |
| **Retentive memory** | A limited area that keeps values through power loss |
| **Memory card (SIMATIC)** | Used for program transfer, firmware updates, and data logging |

#### Wiring Considerations

- Sinking/sourcing configuration for DC inputs depends on how the common terminal is wired.
- Transistor outputs are sourcing on standard DC/DC/DC models.
- Keep the 24 V DC sensor supply distinct from the CPU supply when specified by the manual, and use appropriate fusing and surge protection for relay outputs.
- Consult the equipment manual for terminal assignments and derating curves [Unverified for specific models].

### S7-1500 Hardware

#### CPU Series

CPU names follow the pattern `CPU 15xx-y PN/DP`. The two digits after the 15 indicate the performance class, from the CPU 1511 up to the CPU 1518. The number after the hyphen counts the interfaces.



```
CPU 1516-3 PN/DP
|   ||  | |  |
|   ||  | |  +-- Additional PROFIBUS DP master interface
|   ||  | +----- PROFINET interface
|   ||  +------- Number of communication interfaces
|   |+---------- Performance class
|   +----------- Series (15 = S7-1500)
 +--------------- CPU
```

#### Variants

| Variant | Example | Purpose |
| --- | --- | --- |
| Standard | CPU 1511-1 PN, 1513-1 PN, 1515-2 PN, 1516-3 PN/DP, 1518-4 PN/DP | General automation |
| Compact | CPU 1511C-1 PN, 1512C-1 PN | Integrated I/O and technology functions |
| Technology (T-CPU) | CPU 1511T-1 PN, 1515T-2 PN | Advanced motion control |
| Failsafe (F-CPU) | CPU 1511F-1 PN, 1516F-3 PN/DP | Safety-related functions, with certification levels per the applicable certificate |
| Redundant (R/H) | CPU 1513R-1 PN, 1515R-2 PN, 1517H-3 PN | High availability |
| Software Controller | CPU 1507S | PLC runtime on an industrial PC |
| Drive Controller | CPU 1504D TF, 1507D TF | Controller plus SINAMICS drive functions |
| Multifunctional Platform | CPU 1515 MFP | PLC plus Linux and C++ applications |

Model availability changes over time [Unverified], so check the Siemens catalog.

#### Rack Structure

- The CPU is mounted on a **S7-1500 mounting rail** with an integrated profile rail for the backplane bus.
- A **system power supply (PS)** can feed the backplane bus. A **load power supply (PM)** supplies 24 V DC for field devices and I/O.
- Modules connect through a **U-connector** on the rail, forming the backplane bus.
- I/O modules are available in different widths (for example 25 mm and 35 mm) with front connectors. Pre-wired **front connectors** speed up module replacement.
- Digital, analog, technology, and communication modules all use the same rack.

```mermaid
flowchart LR
    PS[System PS] --- CPU[CPU]
    CPU --- DI[Digital Input]
    DI --- DQ[Digital Output]
    DQ --- AI[Analog Input]
    AI --- AQ[Analog Output]
    AQ --- TM[Technology Module]
    TM --- CM[Communication Module]
    PM[Load PM 24 V DC] -.->|Field supply| DI
    PM -.-> DQ
```

#### Display and Diagnostics

The CPU **front display** allows the operator to:

- View diagnostic messages, module status, and firmware version.
- Set the IP address and PROFINET device name.
- Perform a memory reset or restore factory settings (with password protection where configured).
- Display an overview of the CPU state (RUN, STOP, ERROR).

Older or entry-level models may have a smaller or no display [Unverified for specific models].

#### System Diagnostics

The S7-1500 provides system-wide diagnostics that integrate messages directly with HMI and the web server, with no user programming needed for standard hardware faults. Messages appear in TIA Portal, on the CPU display, on the web server, and in supported HMI alarm views.

### Communication Capabilities

| Function | S7-1200 | S7-1500 |
| --- | --- | --- |
| PROFINET IO controller | Yes | Yes |
| PROFINET IO device (I-device) | Yes | Yes |
| PROFIBUS | Via CM 1242-5 / CM 1243-5 | Via CM or built-in interface on some CPUs |
| S7 communication (PUT/GET) | Yes, configurable | Yes, configurable |
| Open User Communication (TCP, UDP, ISO-on-TCP) | Yes | Yes |
| Modbus TCP | Yes | Yes |
| OPC UA | Server on newer firmware, license dependent [Unverified] | Server, license dependent |
| MQTT | Library, or via firmware on newer versions [Unverified] | Library or dedicated function on newer firmware [Unverified] |
| Web server | Yes | Yes, with more features |

**PUT/GET security:** access via PUT/GET is disabled by default on newer firmware and must be enabled explicitly in the CPU properties. Enabling it reduces access protection, so restrict it to networks that require it.

### Programming Model

#### Program Execution

The CPU runs an operating system that calls organization blocks. The typical cycle is:

1. Update the process image of inputs.
2. Execute OB1 and any blocks it calls.
3. Write the process image of outputs.
4. Handle communication and diagnostics.

Interrupt OBs (cyclic, hardware, time-of-day, diagnostic) can preempt the main cycle based on priority.

```mermaid
flowchart TD
    A[Power On] --> B[Startup OBs - OB100]
    B --> C[Read Inputs into Process Image]
    C --> D[Execute OB1 Main Program]
    D --> E[Write Process Image to Outputs]
    E --> F[Communication and Diagnostics]
    F --> C
    G[Interrupt Event] -.->|Preempts by priority| D
```

#### Block Types

| Block | Description | Instance memory |
| --- | --- | --- |
| **OB** | Entry points called by the OS (OB1, OB100 startup, OB30-OB38 cyclic interrupts, OB82 diagnostic, OB86 rack failure, and so on) | No |
| **FC** | Reusable code with no static memory | No |
| **FB** | Reusable code with static variables stored in an instance | Yes (instance DB or multi-instance) |
| **DB** | Global data storage, or the instance memory of an FB | Yes |
| **PLC data type (UDT)** | User-defined structure | N/A |

Specific OB numbers and numbering ranges vary by CPU family and firmware [Unverified for each model].

#### Variable Declaration Sections

| Section | Meaning |
| --- | --- |
| `Input` | Parameters passed to the block |
| `Output` | Values returned from the block |
| `InOut` | Parameters passed by reference and modified in place |
| `Static` | Retained between calls (FB only) |
| `Temp` | Exists only during one call |
| `Constant` | Fixed values |

#### Data Types

| Category | Types |
| --- | --- |
| Bit and bit string | `Bool`, `Byte`, `Word`, `DWord`, `LWord` |
| Integer | `SInt`, `Int`, `DInt`, `LInt`, `USInt`, `UInt`, `UDInt`, `ULInt` |
| Floating point | `Real`, `LReal` |
| Time | `Time`, `LTime`, `Date`, `Time_Of_Day`, `Date_And_Time`, `DTL` |
| Character | `Char`, `WChar`, `String`, `WString` |
| Composite | `Array`, `Struct`, user-defined `UDT` |
| Pointer and reference | `Pointer`, `Any`, `Variant`, `REF_TO` (support depends on family and version) |

Availability of 64-bit types and other newer types varies between the S7-1200 and S7-1500 and between firmware versions [Unverified].

#### Tags and Addressing

- **PLC tags** map symbolic names to absolute addresses, for example `Start_PB` at `%I0.0` and `Motor_Q` at `%Q0.0`.
- **Optimized block access** is the default for DBs. The compiler assigns memory locations, so engineers work only symbolically, and access is more efficient.
- **Non-optimized access** keeps a fixed layout with offsets, which is useful when external systems need absolute addresses.
- Changing the access type of an existing DB can initialize its contents in some cases, so plan the change carefully.

### Instruction Set Highlights

| Group | Examples |
| --- | --- |
| Bit logic | Contacts, coils, `SET`, `RESET`, edge detection (`P_TRIG`, `N_TRIG`, `R_TRIG`, `F_TRIG`) |
| Timers | `TP` (pulse), `TON` (on-delay), `TOF` (off-delay), `TONR` (retentive) |
| Counters | `CTU`, `CTD`, `CTUD` |
| Comparison and math | `CMP`, `ADD`, `SUB`, `MUL`, `DIV`, `CALCULATE`, `SQRT` |
| Move and conversion | `MOVE`, `MOVE_BLK`, `CONVERT`, `SCALE_X`, `NORM_X` |
| Program control | `JMP`, `LABEL`, `RET` |
| Communication | `TSEND_C`, `TRCV_C`, `PUT`, `GET`, `MB_CLIENT`, `MB_SERVER` |
| Technology | `PID_Compact`, `MC_Power`, `MC_MoveAbsolute`, `CTRL_HSC` |
| Diagnostics | `RD_SYS_T`, `WR_SYS_T`, `Get_Diag`, `LED` |

Instruction names and availability vary by CPU and TIA Portal version [Unverified for each instruction].

### Programming Examples

#### Example 1: Start/Stop Seal-In Logic (SCL)

**Example**

```pascal
FUNCTION_BLOCK "FB_StartStop"
VERSION : 0.1
   VAR_INPUT
      StartPB  : Bool;   // Momentary start, normally open
      StopPB   : Bool;   // Stop, normally closed (TRUE = not pressed)
      Overload : Bool;   // TRUE = overload tripped
   END_VAR
   VAR_OUTPUT
      Run : Bool;
   END_VAR

BEGIN
   #Run := (#StartPB OR #Run) AND #StopPB AND NOT #Overload;
END_FUNCTION_BLOCK
```

**Output**

| Step | StartPB | StopPB | Overload | Run |
| --- | --- | --- | --- | --- |
| 1 | FALSE | TRUE | FALSE | FALSE |
| 2 | TRUE | TRUE | FALSE | TRUE |
| 3 | FALSE | TRUE | FALSE | TRUE (sealed in) |
| 4 | FALSE | FALSE | FALSE | FALSE |
| 5 | TRUE | TRUE | TRUE | FALSE |

The output variable is read and written in the same block, which works as a seal-in because the output value persists in the instance memory between calls.

#### Example 2: Analog Scaling and Alarm (SCL)

**Example**

```pascal
FUNCTION_BLOCK "FB_TankLevel"
VERSION : 0.1
   VAR_INPUT
      RawValue  : Int;      // 0..27648 typical for a 4-20 mA channel
      LevelMin  : Real;     // Engineering unit at 0 %
      LevelMax  : Real;     // Engineering unit at 100 %
      HighLimit : Real;
   END_VAR
   VAR_OUTPUT
      Level     : Real;
      HighAlarm : Bool;
   END_VAR
   VAR
      Hysteresis : Real := 2.0;
   END_VAR

BEGIN
   // Linear scaling
   #Level := #LevelMin +
             (INT_TO_REAL(#RawValue) / 27648.0) * (#LevelMax - #LevelMin);

   // High alarm with hysteresis
   IF #Level >= #HighLimit THEN
      #HighAlarm := TRUE;
   ELSIF #Level <= (#HighLimit - #Hysteresis) THEN
      #HighAlarm := FALSE;
   END_IF;
END_FUNCTION_BLOCK
```

Analog input modules typically present a normalized integer range (commonly 0 to 27648 for the nominal range of unipolar signals). The exact range, over-range, and underflow behavior depend on the module and its configuration [Unverified for each module], so check the module manual. Explicit type conversion functions such as `INT_TO_REAL` are accepted in current versions, and the exact conversion syntax may vary by TIA Portal version.

**Output**

For `RawValue = 13824`, `LevelMin = 0.0`, `LevelMax = 100.0`, `Level` evaluates to $\frac{13824}{27648}\times 100 = 50.0$.

The general scaling relation is:

$$Level = L_{min} + \frac{Raw}{27648}\,(L_{max} - L_{min})$$

#### Example 3: Timed Sequence with a CASE Statement (SCL)

**Example**

```pascal
FUNCTION_BLOCK "FB_FillSequence"
VERSION : 0.1
   VAR_INPUT
      Start      : Bool;
      LevelHigh  : Bool;
      Stop       : Bool;
   END_VAR
   VAR_OUTPUT
      InletValve : Bool;
      Agitator   : Bool;
      DrainValve : Bool;
      State      : Int;
   END_VAR
   VAR
      MixTimer : TON_TIME;
   END_VAR

BEGIN
   IF #Stop THEN
      #State := 0;
   END_IF;

   CASE #State OF
      0:  // Idle
         #InletValve := FALSE; #Agitator := FALSE; #DrainValve := FALSE;
         IF #Start THEN #State := 10; END_IF;

      10: // Filling
         #InletValve := TRUE;
         IF #LevelHigh THEN #InletValve := FALSE; #State := 20; END_IF;

      20: // Mixing
         #Agitator := TRUE;
         #MixTimer(IN := TRUE, PT := T#30s);
         IF #MixTimer.Q THEN
            #Agitator := FALSE;
            #MixTimer(IN := FALSE, PT := T#30s);
            #State := 30;
         END_IF;

      30: // Draining
         #DrainValve := TRUE;
         IF NOT #LevelHigh THEN #DrainValve := FALSE; #State := 0; END_IF;
   END_CASE;
END_FUNCTION_BLOCK
```

The timer is declared as `TON_TIME` in the static section so that its state is stored in the instance data. Timer declaration syntax can vary by TIA Portal version. Interlocks and safety functions in a real process must not rely solely on standard program logic.

### Hardware Configuration Workflow

```mermaid
flowchart TD
    A[Create Project] --> B[Add CPU with correct order number and firmware]
    B --> C[Add I/O modules in the Device view]
    C --> D[Set CPU properties: cycle time, protection, clock memory]
    D --> E[Assign IP address and PROFINET name]
    E --> F[Add IO devices in Network view]
    F --> G[Define PLC tags and DBs]
    G --> H[Write program in OB1 and blocks]
    H --> I[Compile hardware and software]
    I --> J[Download to CPU or PLCSIM]
    J --> K[Go online and test]
```

Key steps and settings:

1. **Select the CPU with the exact order number (MLFB) and firmware version** that matches the physical device.
2. **Set the IP address** on the PROFINET interface, and assign the PROFINET device name to physical hardware using the "Assign PROFINET device name" function.
3. **Configure protection:** set the access level and password under **Protection & Security**.
4. **Enable system and clock memory** bytes only if needed by the project.
5. **Configure the cycle time monitoring** (maximum scan time) suited to the application.
6. **Set the startup behavior** (warm restart, with or without retentive data).

### Retentive Data and Startup Behavior

| Item | Behavior |
| --- | --- |
| Retentive bit memory | The number of retentive `M` bytes is set in the CPU properties |
| Retentive DB variables | With optimized DBs, individual variables can be flagged as retentive. On many CPUs this is set per variable |
| Warm restart | Non-retentive data is initialized; retentive data is kept |
| Cold start | Not supported as a standard transition on all models [Unverified]; use a memory reset or restore defaults as appropriate |
| Startup OB | OB100 executes once at power-up or transition to RUN, useful for initialization |

### Diagnostics and Troubleshooting

| Tool | Use |
| --- | --- |
| **Diagnostic buffer** | Chronological log of CPU events (mode changes, hardware faults, programming errors) |
| **Watch tables** | Read and modify multiple tags online |
| **Force tables** | Persistently override values; remain active until removed |
| **Trace** | Record variables with defined trigger conditions |
| **Cross-references** | Find where tags and blocks are used |
| **Compare** | Show differences between offline project and online CPU |
| **Front display and web server** | Check state and diagnostics without a programming device |
| **Error-handling OBs** | OB82 (diagnostic), OB86 (rack failure), OB121 (programming error), and OB122 (I/O access error) let the program react to faults [Unverified for each CPU] |

If no error OB is present for certain faults, the CPU may transition to STOP, which is the intended behavior for serious errors on many configurations.

### Performance and Design Considerations

- **Scan time** grows with program size and communication load. Use cyclic interrupt OBs for time-critical tasks, and keep OB1 free of heavy computation.
- **Optimized access** helps performance, but forces the use of symbolic addressing in external systems.
- **Communication load** can be limited in the CPU properties so that communication does not extend the scan time excessively.
- **Modular design:** use FBs with multi-instances, PLC data types, and library types to standardize machine modules.
- **Memory:** compare the required program and data size against the CPU's work and load memory before selecting a model.
- **Scalability:** the S7-1200 suits standalone machines, while the S7-1500 suits systems with many distributed I/O stations, complex motion, or safety and redundancy needs.

### Security Considerations

- Configure **access protection levels** (Full, Read, HMI, No access) with strong, unique passwords.
- Enable **know-how protection** for proprietary blocks when needed.
- Disable **PUT/GET** and unused services (web server, OPC UA) where they are not required.
- Use **secure PG/PC communication** and certificates in supported versions.
- Place controllers behind a segmented network and firewall, following defense-in-depth practices such as the IEC 62443 zones-and-conduits model.
- Keep firmware current, and validate updates in a test environment first.

Available protections depend on CPU model and firmware [Unverified for each model].

### Migrating Between S7-1200 and S7-1500

| Topic | Consideration |
| --- | --- |
| Hardware | No direct module compatibility; the rack and I/O differ |
| Program | Most SCL, LAD, and FBD logic ports with adjustments; some instructions and technology objects differ |
| Data blocks | Both use optimized access, but verify types and retentive settings |
| Communication | PROFINET configuration carries over conceptually; verify device names, IP addresses, and connection resources |
| Technology objects | Motion and PID objects may need reconfiguration |
| Testing | Re-verify timing, I/O mapping, and safety functions after migration |

TIA Portal offers a **Change device** function that assists with swapping a CPU type within a project, but it does not guarantee that the program will compile without changes, so review all warnings and errors.

### Common Pitfalls

- **Firmware mismatch** between the configured CPU and the real device, causing download errors.
- **Unassigned PROFINET device names**, which prevent IO devices from connecting.
- **Using relay outputs for PTO or fast pulsing**, which they cannot support.
- **Reading outputs of optimized DBs from external systems** that require absolute addressing.
- **Leaving PUT/GET enabled** on exposed networks.
- **Forgotten force entries** remaining active after commissioning.
- **Non-retentive variables assumed to persist** through a power cycle.
- **Long-running code in OB1**, which causes scan-time violations and may trigger a CPU STOP.
- **Ignoring analog module scaling and range** parameters.
- **Downloading to the wrong device** on a shared subnet.

**Conclusion**

The S7-1200 and S7-1500 share a common engineering environment, programming model, and communication foundation, while differing in scale, modularity, performance, and available options. The S7-1200 provides an economical compact solution with integrated I/O and basic technology functions, while the S7-1500 delivers higher performance, richer diagnostics, and specialized variants for motion, safety, redundancy, and PC-based control. Reliable projects depend on correct hardware selection, exact firmware and order-number alignment, disciplined program structure, appropriate protection settings, and thorough online testing. Specific specifications, instructions, and behaviors differ by CPU and firmware version, so confirm details against the datasheets and manuals for the target device.

**Related Topics**

- PROFINET IO configuration, device naming, and diagnostics
- Optimized and non-optimized data block access
- Organization blocks, interrupts, and the S7 execution model
- PLC data types (UDTs) and structured program design
- Structured Control Language (SCL) programming techniques
- Motion control and technology objects on S7-1200/1500
- PID_Compact configuration and tuning
- OPC UA and Modbus TCP integration
- Failsafe programming with STEP 7 Safety
- PLCSIM and PLCSIM Advanced simulation
- Migrating from S7-300/400 to S7-1500
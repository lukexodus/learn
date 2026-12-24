## Siemens Controller Families (LOGO, S7 1200, S7 1500, ET 200)


### Overview

Siemens organizes its programmable controller portfolio into tiers that scale by application complexity, performance, and connectivity. This reference covers four families:

- **LOGO!**: a compact logic module for small, standalone control tasks.
- **SIMATIC S7-1200 (including S7-1200 G2)**: the "Basic Controller" for compact machines and small systems.
- **SIMATIC S7-1500**: the "Advanced Controller" for demanding machines, process plants, and high-speed or safety-critical applications.
- **SIMATIC ET 200**: a family of distributed I/O systems, plus distributed controllers (ET 200SP CPU, ET 200pro CPU, ET 200SP Open Controller).

Two terms are used throughout:

- **TIA Portal (Totally Integrated Automation Portal)** is Siemens' engineering framework. It combines the STEP 7 programming software, hardware configuration, HMI, drives, and diagnostics in one project. S7-1200, S7-1500, and ET 200 are engineered in it. LOGO! uses its own tool.
- **PROFINET** is the industrial Ethernet standard Siemens uses for real-time I/O communication between a controller (IO controller) and field devices (IO devices).

Specifications below (memory sizes, module counts, firmware features) vary by hardware revision and firmware version. Always confirm against the current data sheet or system manual for the exact article number.

### Portfolio Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 510" width="820" height="510" role="img" aria-label="Siemens controller portfolio by application complexity">
<title>(svg_diagram) Siemens Controller Portfolio by Application Complexity</title>
<rect width="820" height="510" fill="#ffffff" />
<text x="410" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">(svg_diagram) Siemens Controller Portfolio by Application Complexity</text>
<rect x="30" y="250" width="180" height="130" rx="8" fill="#fff4d6" stroke="#b58900" stroke-width="2" />
<text x="120" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">LOGO! 8</text>
<text x="120" y="297" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Logic module</text>
<text x="120" y="317" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">8 DI / 4 DO base unit</text>
<text x="120" y="337" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Expansion: DM / AM</text>
<text x="120" y="357" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">LOGO!Soft Comfort</text>
<rect x="230" y="170" width="200" height="210" rx="8" fill="#e3f1fb" stroke="#1f6fb2" stroke-width="2" />
<text x="330" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">S7-1200 / S7-1200 G2</text>
<text x="330" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Basic Controller</text>
<text x="330" y="239" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CPU 1211C to 1217C (G1)</text>
<text x="330" y="261" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SB / SM / CM expansion</text>
<text x="330" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Integrated PROFINET</text>
<text x="330" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">HSC, PTO, PID</text>
<text x="330" y="327" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">G2: NFC, motion, TIA V20+</text>
<rect x="450" y="70" width="340" height="310" rx="8" fill="#e6f6e6" stroke="#2e7d32" stroke-width="2" />
<text x="620" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">S7-1500 Advanced Controller</text>
<text x="620" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Standard: 1511 / 1513 / 1515 / 1516 / 1517 / 1518</text>
<text x="620" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Compact (onboard I/O): 1511C / 1512C</text>
<text x="620" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fail-safe (F) and Technology (T) variants</text>
<text x="620" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Redundant: S7-1500R / S7-1500H</text>
<text x="620" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Software Controller: 1507S / 1508S T</text>
<text x="620" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">MFP / ODK (C/C++ next to PLC program)</text>
<text x="620" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Front display, system diagnostics, Trace</text>
<text x="620" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Security Integrated, OPC UA</text>
<text x="620" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Engineered in STEP 7 Professional</text>
<rect x="30" y="395" width="760" height="62" rx="8" fill="#f3e5f5" stroke="#7b1fa2" stroke-width="2" />
<text x="410" y="420" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">ET 200 Distributed I/O: SP, MP, AL, pro, eco PN (PROFINET / PROFIBUS)</text>
<text x="410" y="442" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Distributed controllers: ET 200SP CPU, ET 200pro CPU, ET 200SP Open Controller</text>
<line x1="30" y1="482" x2="780" y2="482" stroke="#444444" stroke-width="2" />
<polygon points="780,476 794,482 780,488" fill="#444444" />
<text x="410" y="502" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Increasing application complexity, I/O count, and performance</text>
</svg>

### Core Concepts

#### I/O and Memory Terminology

- **DI / DQ**: digital inputs / digital outputs (e.g., 24 V DC signals, or relay contacts).
- **AI / AQ**: analog inputs / outputs (e.g., 0–10 V, 4–20 mA).
- **Signal Module (SM)**: an expansion module for additional I/O.
- **Signal Board (SB)**: a small add-on board that clips into the front of an S7-1200 CPU.
- **Communication Module (CM)**: adds interfaces such as RS485, RS232, or PROFIBUS.
- **Work memory**: volatile memory holding the running program and data.
- **Load memory**: non-volatile memory holding the project (program, hardware configuration, data blocks).
- **Retentive memory**: data that survives a power cycle.
- **Process image**: a snapshot of inputs and outputs the CPU copies at the start and end of each scan cycle.

#### Typical Naming Convention

A CPU designation such as **CPU 1214C DC/DC/DC** encodes the supply voltage, the digital input type, and the output type (DC, relay). S7-1500 names encode capability, e.g. **CPU 1516F-3 PN/DP**:

- `1516` is the performance class.
- `F` means fail-safe.
- `3` is the number of interfaces.
- `PN/DP` shows the supported PROFINET and PROFIBUS interfaces.

### LOGO! (Logic Module)

LOGO! (current generation commonly referred to as **LOGO! 8**) is an all-in-one compact logic module with an integrated power supply, I/O, optional display and keypad, and a built-in Ethernet port.

#### Hardware Characteristics

- **Base unit**: typically 8 digital inputs and 4 digital outputs. Some DC variants allow certain inputs to be used as analog 0–10 V inputs.
- **Output types**: relay (for loads such as contactors and small motors, per the variant's rating) or transistor outputs (24 V DC, small current).
- **Variants**: with integrated display ("RCE", "CE") or without ("RCEo" and similar "o" types), in 12/24 V DC, 24 V AC/DC, and 115/230 V AC supply versions.
- **Expansion**: digital modules (DM8, DM16), analog modules (AM2, AM2 AQ, AM2 PT100). The maximum LOGO! 8 configuration is commonly stated as 24 DI, 20 DQ, 8 AI, and 8 AQ.
- **Add-ons**: LOGO! TDE (external text display), LOGO! Power supplies, LOGO! CSM (small Ethernet switches), and LOGO! CMR (cellular/remote communication modules).
- **Storage**: microSD card slot for program backup and data logging.

#### Software and Programming

- **Engineering tools**: LOGO!Soft Comfort (PC software) and the browser-based LOGO!Web Editor. LOGO! does not use TIA Portal.
- **Languages**: Ladder (LAD) and Function Block Diagram (FBD) in the PC software. On-device editing is limited.
- **Program size**: LOGO! 8 supports up to 400 function blocks per program. This is a block-count limit, not a byte-based memory limit.
- **Function blocks** include basic logic (AND, OR, NOT, XOR), flip-flops (RS), timers (on-delay, off-delay, pulse), counters, analog comparators and amplifiers, PI controller, weekly and yearly timers, and message texts.

#### Communication

- Integrated Ethernet supports S7 communication and Modbus TCP.
- An embedded web server provides remote monitoring on supported firmware.
- LOGO! can interact with S7-1200 and S7-1500 CPUs over S7 communication. It is not a PROFINET IO controller or IO device.
- LOGO! is not a safety controller. Do not use it for certified safety functions.

#### Typical Applications

Lighting control, gate and door control, pumps and booster stations, simple ventilation or heating logic, small conveyors, and educational or prototype setups.

**Example**

A start/stop motor circuit with a seal-in and a 5-second warning horn, built from LOGO! function blocks:

| Block | Type | Inputs | Output |
| --- | --- | --- | --- |
| B001 | RS flip-flop | S = I1 (Start, NO pushbutton), R = NOT I2 (Stop, wired NC, so I2 = 1 in normal state) | Q1 (motor contactor) |
| B002 | On-delay (Ton) | Trg = B001 output, T = 05:00 s | Q2 (warning horn) |

**Output**

| I1 (Start) | I2 (Stop NC) | Q1 (Motor) | Behavior |
| --- | --- | --- | --- |
| 0 | 1 | 0 | Idle |
| 1 | 1 | 1 | Start pressed, motor latches on |
| 0 | 1 | 1 | Start released, motor stays on (seal-in) |
| 0 | 0 | 0 | Stop pressed (or wire break), motor off |

Wiring the stop button as normally closed makes a broken wire act as a stop. This is standard fail-safe wiring practice.

### S7-1200 (Basic Controller)

The S7-1200 is a compact, modular controller with integrated I/O and an integrated PROFINET interface. It is engineered in TIA Portal with STEP 7 Basic or Professional.

#### Original (G1) CPU Models

| CPU | Onboard DI / DQ | Onboard AI / AQ | Approx. work memory | Signal Modules | PROFINET ports |
| --- | --- | --- | --- | --- | --- |
| 1211C | 6 / 4 | 2 / 0 | 50 KB | None | 1 |
| 1212C | 8 / 6 | 2 / 0 | 75 KB | Up to 2 | 1 |
| 1214C | 14 / 10 | 2 / 0 | 100 KB | Up to 8 | 1 |
| 1215C | 14 / 10 | 2 / 2 | 125 KB | Up to 8 | 2 |
| 1217C | 14 / 10 (includes differential I/O for high-speed use) | 2 / 2 | 150 KB | Up to 8 | 2 |

Values are representative and vary by firmware and hardware version.

CPU variants differ by supply and output type: **DC/DC/DC** (24 V DC supply, 24 V DC inputs, transistor outputs), **DC/DC/Rly**, and **AC/DC/Rly** (line-voltage supply with relay outputs). Relay outputs suit mixed or higher-current loads but have limited switching speed and contact life. Transistor outputs are required for PTO/PWM pulse outputs.

#### Expansion Options

- **Signal Board (SB)**: one per CPU. Adds a small number of I/O, an analog output, or RS485 without extending the rack width.
- **Signal Modules (SM)**: mounted on the right of the CPU.
- **Communication Modules (CM) / Communication Processors (CP)**: mounted on the left, up to three. Examples include CM 1241 (RS232/RS485 for Modbus RTU, USS, freeport), PROFIBUS CMs for master or slave roles, and CP modules for cellular or telecontrol functions.
- **Technology**: IO-Link master SM, weighing and counting modules, and other special modules.

#### Integrated Functions

- **High-speed counters (HSC)** for encoders and pulse inputs.
- **Pulse train outputs (PTO) and PWM** for stepper or servo drives with pulse/direction interfaces.
- **Motion control** via technology objects (positioning axes, with PLCopen-based motion instructions).
- **PID control** with PID_Compact, PID_3Step, and PID_Temp, including auto-tuning.
- **Communication**: PROFINET IO controller, S7 communication, Open User Communication (TCP, UDP, ISO-on-TCP), and Modbus TCP. Web server and (with the matching license and firmware) OPC UA server are also available.
- **Languages**: LAD, FBD, and SCL. STL is not available on S7-1200.
- **Safety**: fail-safe CPUs (e.g., CPU 1212FC, 1214FC, 1215FC) run standard and safety programs, with PROFIsafe-capable F-I/O.

#### Strengths and Limits

- **Strengths**: low cost, small footprint, one engineering environment shared with S7-1500, solid communication.
- **Limits**: restricted memory and cycle-time performance compared with S7-1500, a limited number of expansion modules, a smaller set of advanced features (e.g., no redundancy, no STL/GRAPH, a smaller technology scope).

### S7-1200 G2

S7-1200 G2 is the next generation of the S7-1200 family. The information below is drawn from vendor and distributor material and should be verified against the current G2 system manual.

- G2 CPUs can only be programmed with TIA Portal V20 or later; earlier STEP 7 versions are not supported. [conrad](https://asset.conrad.com/media10/ada/160267/c1/-/de/SIMATIC-S7-1200-G2-Basisinformationen_original)
- G2 offers better processing performance and more program and data memory than earlier S7-1200 controllers. [digikey](https://www.digikey.be/nl/product-highlight/s/siemens/simatic-s7-1200-g2-controllers)
- New capabilities include NFC (near-field communication) for wireless diagnostics and device information, plus integrated motion control for single axes and simple kinematics via technology objects in TIA Portal. [mouser](https://www.mouser.dk/new/siemens/siemens-simatic-s7-1200-g2-basic-controllers/)
- The supported motion technology objects include TO_PositioningAxis, TO_SpeedAxis, TO_SynchronousAxis, TO_ExternalEncoder, TO_CamTrack, TO_OutputCam, TO_MeasuringInput, TO_Cam, and TO_Kinematics. [ued](https://ued.co.uk/siemens_simatic_s71200_g2)
- The hardware offers removable high-density push-in terminal blocks. [ued](https://ued.co.uk/siemens_simatic_s71200_g2)
- A matching SITOP power module, PM1207 G2, takes 120/230 V AC and delivers 24 V at 5 A in a 70 mm wide housing. [ued](https://ued.co.uk/siemens_simatic_s71200_g2)
- Standard and fail-safe G2 CPUs are engineered in a single STEP 7 Basic package without a separate safety license. Verify the exact licensing for your TIA Portal version. [scribd](https://www.scribd.com/document/725980973/New-S7-1200-G2)
- Siemens provides a TIA Portal add-in migration tool that assists in moving projects from S7-1200 to S7-1200 G2. [digikey](https://www.digikey.be/nl/product-highlight/s/siemens/simatic-s7-1200-g2-controllers)
- A retailer listing for the fail-safe CPU 1212FC G2 (6ES7212-1AF50-0XB0) shows a March 2025 release date. A Siemens information sheet indicates staged CPU availability from roughly mid-2025 through the end of 2025. [Unverified: current availability per region and CPU variant.] [galaxus](https://www.galaxus.at/en/s1/product/siemens-cpu-1212fc-ups-56547166)[conrad](https://asset.conrad.com/media10/ada/160267/c1/-/de/SIMATIC-S7-1200-G2-Basisinformationen_original)

**Migration considerations** (behavior may vary by project):

1. Upgrade the project to TIA Portal V20 or higher first.
2. Run the migration add-in and review its compatibility report.
3. Re-check hardware (terminal blocks, signal boards, and communication modules differ between G1 and G2).
4. Re-test technology objects, since motion and counter configuration may differ.
5. Re-validate timing, since the faster CPU can change scan-cycle behavior.

### S7-1500 (Advanced Controller)

The S7-1500 is Siemens' high-performance controller family, introduced with TIA Portal V12. It is built around a fast backplane bus, a front display for diagnostics and commissioning, integrated system diagnostics, and security functions.

#### CPU Subfamilies

| Subfamily | Examples | Purpose |
| --- | --- | --- |
| Standard | 1511-1 PN, 1513-1 PN, 1515-2 PN, 1516-3 PN/DP, 1517-3 PN/DP, 1518-4 PN/DP | General machine and plant automation |
| Compact | 1511C-1 PN, 1512C-1 PN | Onboard I/O and technology functions (counting, positioning) |
| Fail-safe (F) | 1511F, 1513F, 1515F, 1516F, 1517F, 1518F | Combined standard and safety programs (PROFIsafe) |
| Technology (T / TF) | 1511T, 1515T, 1516T, 1517T (and TF) | Advanced motion control (cams, gearing, kinematics) |
| Redundant | S7-1500R (e.g., 1513R-1 PN, 1515R-2 PN), S7-1500H (e.g., 1517H-3 PN, 1518HF-4 PN) | High availability (R: system redundancy; H: hot-standby) |
| Software Controller | CPU 1507S, 1507S F, 1508S T | PLC runtime on an industrial PC |
| MFP / ODK | CPU 1518-4 PN/DP MFP | Run C/C++ code alongside the PLC program |
| Distributed | ET 200SP CPUs, ET 200pro CPUs, ET 200SP Open Controller | Controller in the I/O station (see ET 200 section) |

Model naming for the redundant and software variants should be verified against the current Siemens catalog.

#### Performance Classes (Representative)

| CPU | Approx. program memory | Approx. data memory | Bit-operation time |
| --- | --- | --- | --- |
| 1511-1 PN | 150 KB | 1 MB | 60 ns |
| 1513-1 PN | 300 KB | 1.5 MB | 40 ns |
| 1515-2 PN | 500 KB | 3 MB | 30 ns |
| 1516-3 PN/DP | 1 MB | 5 MB | 10 ns |
| 1517-3 PN/DP | 2 MB | 8 MB | 2 ns |
| 1518-4 PN/DP | 6 MB | 20 MB | 1 ns |

[Unverified: figures differ across hardware and firmware releases. Confirm in the CPU manual for your exact article number and firmware.]

#### System Architecture

- **Central rack**: a 35 mm DIN rail holds a system power supply (PS) in slot 0, the CPU in slot 1, and I/O modules to its right, for up to 32 modules in total. The same I/O modules are used in ET 200MP stations.
- **Power**: the system power supply (PS) feeds the backplane bus. The load power supply (PM) feeds field-side circuits.
- **Memory card**: a SIMATIC Memory Card is required for operation, since it holds the load memory.
- **Technology modules (TM)**: counting, position input, pulse output, and timer modules for fast signals.
- **Display**: the front display shows diagnostics, IP settings, and CPU status without a PC.

#### Key Capabilities

- **Languages**: LAD, FBD, STL, SCL, and GRAPH (sequential control).
- **Communication**: multiple PROFINET interfaces (with IRT support), PROFIBUS (on DP-capable CPUs), S7 communication, Open User Communication, Modbus TCP, OPC UA server and client (license and firmware dependent), and a web server.
- **Security Integrated**: access protection levels, know-how and copy protection, secure communication (TLS), and certificate management.
- **Motion control**: T-CPUs support advanced motion functions including cams, synchronous operation, and kinematics for robotics and handling.
- **Diagnostics**: integrated system diagnostics, trace function (oscilloscope-style recording), and PLCSIM Advanced for simulation.
- **Engineering tool**: STEP 7 Professional in TIA Portal.

**Example**

A reusable motor control block in SCL, valid on S7-1200 and S7-1500:

```scl
FUNCTION_BLOCK "FB_MotorControl"
VAR_INPUT
  Start       : Bool;   // Start pushbutton (normally open)
  StopNC      : Bool;   // Stop pushbutton (normally closed): TRUE = not pressed
  OverloadOK  : Bool;   // Motor protection OK
END_VAR
VAR_OUTPUT
  Contactor   : Bool;
END_VAR
VAR
  Run         : Bool;   // Seal-in memory
END_VAR
BEGIN
  #Run := (#Start OR #Run) AND #StopNC AND #OverloadOK;
  #Contactor := #Run;
END_FUNCTION_BLOCK
```

A closed-loop control call, placed in a cyclic interrupt OB (e.g., OB30) so the sampling time stays constant:

```scl
"PID_Compact_1"(Setpoint    := "Tank_SP",
                Input_PER   := "Tank_Level_PEW",
                Output_PER  => "Valve_PQW");
```

### ET 200 (Distributed I/O and Distributed Controllers)

ET 200 is the umbrella name for Siemens' decentralized I/O. Remote I/O stations connect to a controller over PROFINET (or PROFIBUS) and extend I/O to where the signals are, reducing wiring. Some ET 200 stations also contain a CPU and act as distributed controllers.

#### Family Overview

| Family | Protection | Typical use |
| --- | --- | --- |
| ET 200SP | IP20 | Compact, modular, in-cabinet I/O (15 mm module width, BaseUnits, hot-swapping) |
| ET 200SP HA | IP20 | High-availability distributed I/O for process automation |
| ET 200MP | IP20 | S7-1500 I/O modules used remotely in a larger modular station |
| ET 200AL | IP65/67 | Compact, in-field I/O with M8/M12 connectors |
| ET 200pro | IP65/67 | Modular in-field I/O, optionally with CPU or motor starters |
| ET 200eco PN | IP65/67 | Cost-optimized compact block I/O with M12 connectors |
| ET 200S, ET 200M, ET 200iSP | various | Legacy families still in installed bases (check current lifecycle status) |

#### ET 200SP Station Structure

1. **Interface module (IM)**: connects the station to PROFINET (e.g., IM 155-6 PN ST, HF, or BA types) or PROFIBUS, and manages the backplane bus.
2. **BaseUnits**: plug-in carriers that hold the I/O modules and provide the wiring. Light and dark variants control potential-group (voltage) separation.
3. **I/O modules**: digital, analog, technology, and communication modules.
4. **Server module**: a mandatory closing module at the right end of the station.

The number of I/O modules per station depends on the interface module type and variant.

#### ET 200 as Distributed Controllers

- **ET 200SP CPU** (e.g., CPU 1510SP-1 PN, 1511SP-1 PN, 1512SP-1 PN, plus F variants): an S7-1500-class controller in the ET 200SP form factor.
- **ET 200pro CPU** (e.g., CPU 1513pro-2 PN, 1516pro-2 PN, 1516pro F-2 PN): an S7-1500-class controller for IP65/67 environments.
- **ET 200SP Open Controller (e.g., CPU 1515SP PC2)**: a controller combined with a PC platform that can run Windows applications alongside the PLC program.

#### PROFINET Device Identification

An IO device is identified by its **PROFINET device name**, not its IP address. At startup the IO controller assigns the IP address to the device by name using the Discovery and Configuration Protocol (DCP). If the device name stored in the IO device does not match the name in the project, the device will not join the IO system.

**Example**

Adding an ET 200SP station in TIA Portal:

1. Add the controller (e.g., S7-1500 CPU) in the project.
2. In the Network view, drag an ET 200SP interface module from the hardware catalog.
3. Connect the IM's PROFINET port to the CPU's PROFINET interface (or to a switch).
4. In the Device view, insert BaseUnits and I/O modules, then the server module.
5. Use **Online & diagnostics > Functions > Assign PROFINET device name** to write the device name.
6. Download the hardware configuration to the CPU and verify the green status LEDs on the station.

A diagnostics sketch using the DeviceStates instruction to read the status of stations in an IO system:

```scl
// #hwIdPnIoSystem = hardware identifier of the PROFINET IO system
// #stationFaulty  = Array[0..128] of Bool (one bit per station number)
#ret := DeviceStates(LADDR := #hwIdPnIoSystem,
                     MODE  := 2,     // 2 = faulty stations
                     STATE := #stationFaulty);
```

[Unverified: confirm the MODE constants and STATE array layout in the instruction help for your CPU firmware.]

### Architecture Diagrams

```mermaid
flowchart LR
    LOGO["LOGO! 8 (standalone)"] -->|"S7 / Modbus TCP over Ethernet"| PLC1200["S7-1200 / G2 CPU"]
    PLC1200 -->|"PROFINET IO"| SP1["ET 200SP station (IM 155-6 PN)"]
    PLC1200 -->|"PROFINET IO"| AL1["ET 200AL (IP65/67 I/O)"]
    PLC1500["S7-1500 CPU"] -->|"PROFINET IO (RT / IRT)"| SP2["ET 200SP station"]
    PLC1500 -->|"PROFINET IO"| MP1["ET 200MP station (IM 155-5 PN)"]
    PLC1500 -->|"PROFINET IO"| ECO1["ET 200eco PN"]
    PLC1500 <-->|"S7 / OPC UA"| PLC1200
    DCPU["ET 200SP CPU (distributed controller)"] -->|"I-device / S7 communication"| PLC1500
```

```mermaid
flowchart TD
    A["Define automation task"] --> B{"Simple logic only, fewer than about 400 blocks, no PROFINET IO, no safety?"}
    B -->|"Yes"| L["LOGO! 8"]
    B -->|"No"| C{"Fail-safe, redundancy, or advanced motion needed?"}
    C -->|"Yes"| D["S7-1500 (F, R/H, or T variants)"]
    C -->|"No"| E{"Large program, fast cycle time, or many networks?"}
    E -->|"Yes"| F["S7-1500 Standard or Compact"]
    E -->|"No"| G["S7-1200 or S7-1200 G2"]
    D --> H{"I/O spread across the plant?"}
    F --> H
    G --> H
    H -->|"Yes"| I["Add ET 200 distributed I/O (SP, MP, AL, eco)"]
    H -->|"Controller needed in field"| J["ET 200SP CPU or ET 200pro CPU"]
    H -->|"No"| K["Central rack or onboard I/O"]
```

### Comparison Matrix

| Attribute | LOGO! 8 | S7-1200 / G2 | S7-1500 | ET 200 |
| --- | --- | --- | --- | --- |
| Role | Logic module | Basic Controller | Advanced Controller | Distributed I/O and distributed controllers |
| Engineering tool | LOGO!Soft Comfort / LOGO!Web Editor | TIA Portal (STEP 7 Basic or Professional; G2 requires V20+) | TIA Portal (STEP 7 Professional) | TIA Portal (hardware configuration); GSD file for non-Siemens controllers |
| Languages | LAD, FBD (function-block style) | LAD, FBD, SCL | LAD, FBD, STL, SCL, GRAPH | Depends on the controller used (CPU variants as S7-1500) |
| Program scale | Up to 400 blocks | Kilobyte-range work memory (tens to ~150 KB on G1) | Hundreds of KB to multiple MB | Controller-dependent |
| I/O | 8 DI / 4 DO base, expandable to the LOGO! 8 maximum | Onboard + SB + up to 8 SM (CPU-dependent) | Modular, up to 32 modules per central rack; scalable via PROFINET | Station-based, many stations per IO system |
| Network | Ethernet (S7, Modbus TCP) | PROFINET, optional PROFIBUS, Modbus, OPC UA (licensed) | PROFINET (IRT), PROFIBUS, OPC UA, Modbus TCP | PROFINET or PROFIBUS |
| Motion | None (simple timing only) | PTO, technology objects; G2 adds more integrated motion | Strong (T-CPUs for cams, kinematics) | Via the controller |
| Safety | No | F-CPUs (1212FC and others) | F-CPUs | F-modules (PROFIsafe) |
| Redundancy | No | No | S7-1500R / H | ET 200SP HA and S2 redundancy options |
| Typical cost tier | Lowest | Low to medium | Medium to high | Varies by family |

### Timing and Performance

**Scan cycle.** A cyclic controller executes: read inputs into the process image, run the program, write outputs, and handle communication tasks. The cycle time can be modeled as:

$$T_{cycle} = T_{in} + T_{prog} + T_{out} + T_{comm}$$

where $T_{in}$ and $T_{out}$ are the I/O update times, $T_{prog}$ is the program execution time, and $T_{comm}$ is the time allotted to communication and background tasks.

**PROFINET RT update time.** For distributed I/O, the update time of a station is the send clock multiplied by the reduction ratio:

$$T_{update} = SendClock \times ReductionRatio$$

For example, with a send clock of 1 ms and a reduction ratio of 2, $T_{update} = 1\,ms \times 2 = 2\,ms$. Total reaction time for a signal path also includes input filtering, the CPU cycle, and output delays, so it is longer than the update time alone.

### Engineering Workflow in TIA Portal (S7-1200, S7-1500, ET 200)

1. **Create a project** and use **Add new device** to pick the exact CPU article number and firmware version.
2. **Configure hardware** in the Device view: signal modules, communication modules, IP address, and cycle and communication load settings.
3. **Build the network** in the Network view: add ET 200 stations, assign IO devices to the IO controller, and set device names.
4. **Define the PLC tags** (symbolic I/O names) and create blocks (OBs, FBs, FCs, DBs).
5. **Compile** the hardware and software, and resolve warnings about unsupported instructions for the selected CPU.
6. **Download** to the CPU over Ethernet. First-time connection may require assigning an IP address via the **Accessible devices** function.
7. **Go online**, monitor tags and diagnostics, and test with watch tables or PLCSIM / PLCSIM Advanced before commissioning.

LOGO! uses a separate and simpler workflow: write the program in LOGO!Soft Comfort or the Web Editor, then transfer it over Ethernet, or edit it on the device itself.

### Selection Guidance

- **LOGO!**: fewer than about 20 I/O points, no complex data handling, no PROFINET IO, no safety requirement, budget-driven. Not suited to recipe management, large data processing, or deterministic fieldbus control.
- **S7-1200 / G2**: compact machines with a small number of axes, modest memory needs, and PROFINET connectivity to HMIs and remote I/O. G2 is the natural choice for new designs needing integrated motion and more memory, assuming TIA Portal V20+ availability.
- **S7-1500**: large programs, fast cycle times, many technology objects, high-availability requirements, and strict cybersecurity needs. Choose T-CPUs for advanced motion, F-CPUs for integrated safety, and R/H systems for continuous-operation plants.
- **ET 200 distributed I/O**: whenever signals are distant from the controller or located in the field. Choose IP20 families (SP, MP) for the cabinet, and IP65/67 families (AL, eco PN, pro) for in-field mounting without a cabinet.
- **ET 200 distributed controllers**: when machine modules need local intelligence, or when the controller must be in the field itself.

### Common Pitfalls

- **Firmware and TIA Portal mismatch**: a CPU's firmware version restricts which instructions and features are available. Selecting a newer firmware in the project than the real device holds will cause download or compile errors.
- **S7-1200 G2 versus G1 tooling**: G2 cannot be programmed in TIA Portal versions before V20, and G2 hardware accessories may not be interchangeable with G1. Check ordering data before purchasing.
- **Exceeding module limits**: the number of signal modules (S7-1200), total modules per rack (S7-1500), and modules per ET 200SP station depend on the specific CPU or interface module.
- **PROFINET device names**: duplicate or mismatched names are a leading cause of "device not found" faults after replacing a station. Use a replacement workflow that relies on neighbor detection (LLDP) where configured, and verify names after commissioning.
- **Relay output limits**: relay outputs are slow and wear out under high switching frequency. Use transistor outputs for fast or frequent switching.
- **Power budget**: S7-1500 backplane power (PS) and field power (PM) are separate budgets. The TIA Portal power budget tool should be reviewed after adding modules.
- **Missing memory card**: S7-1500 CPUs do not run without a SIMATIC Memory Card.
- **Safety**: do not use LOGO! or standard-only CPUs for safety functions. Use F-CPUs with certified F-I/O and complete the safety acceptance process.

### Lifecycle and Migration

- **S7-1200 to S7-1200 G2**: use the TIA Portal migration add-in and re-validate hardware and technology objects. G2 requires TIA Portal V20 or higher.
- **S7-300/400 to S7-1500**: Siemens provides migration tools and guidance in TIA Portal. S7-300/400 are legacy platforms, so confirm current lifecycle status.
- **ET 200S, ET 200M, ET 200iSP**: legacy families that remain in many installed plants. Check lifecycle status before specifying them for new designs. [Unverified: current lifecycle phase per product; confirm on Siemens Industry Online Support.]
- **Always** consult Siemens Industry Online Support for the lifecycle status of a specific article number.

**Key Points**

- The Siemens portfolio scales from LOGO! (simple logic) through S7-1200 (basic) to S7-1500 (advanced), with ET 200 providing distributed I/O and distributed controllers.
- LOGO! uses LOGO!Soft Comfort. S7-1200, S7-1500, and ET 200 are engineered in TIA Portal.
- S7-1200 G2 requires TIA Portal V20 or later and adds more performance, NFC, and integrated motion technology objects.
- S7-1500 offers Standard, Compact, Fail-safe, Technology, Redundant, Software, and Distributed variants for the full range of demanding applications.
- ET 200 families split into IP20 (SP, MP) and IP65/67 (AL, pro, eco PN), and IO devices are identified by PROFINET device name.
- Check firmware, TIA Portal version, module limits, and safety requirements before selecting hardware.

**Conclusion**

Selecting a Siemens controller is a question of matching task size, communication, motion, safety, and availability requirements to the right tier, then using ET 200 to place I/O close to the process. Because S7-1200 and S7-1500 share TIA Portal, programs, libraries, and skills carry across the Basic and Advanced tiers, which makes scaling up or standardizing a plant significantly easier.

**Related Topics**

- TIA Portal project structure and device configuration
- S7-1200 and S7-1500 programming languages (LAD, FBD, SCL, GRAPH)
- PROFINET IO, IRT, and network topologies
- PROFIsafe and fail-safe programming
- Motion control technology objects and PLCopen
- S7-1500 Software Controller and PLCSIM Advanced simulation
- PLC security: access protection, TLS, and certificate management
- OPC UA integration and MQTT connectivity
- Migration from S7-300/400 to S7-1500
- ET 200SP HA and redundancy concepts
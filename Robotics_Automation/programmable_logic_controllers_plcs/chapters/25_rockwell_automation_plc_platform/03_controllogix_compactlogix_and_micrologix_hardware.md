## ControlLogix, CompactLogix, and MicroLogix Hardware


### Overview

Rockwell Automation's Allen-Bradley controller hardware spans three product lines that occupy different positions in the portfolio:

- **ControlLogix (1756)**: Chassis-based, high-performance controllers for large and complex applications, with redundancy, high-end motion, and process capability.
- **CompactLogix (1769 and 5069)**: Compact, mid-range controllers with embedded Ethernet and integrated motion, sharing the Logix programming model with ControlLogix.
- **MicroLogix (1000, 1100, 1200, 1400, 1500)**: Legacy small fixed and expandable controllers using file-based addressing, programmed with RSLogix 500 or RSLogix Micro. Most are discontinued or in limited lifecycle phases, but the installed base is large.

ControlLogix and CompactLogix belong to the **Logix 5000** family and are programmed in Studio 5000 Logix Designer with symbolic tags. MicroLogix belongs to the legacy file-based generation, along with SLC 500 and PLC-5.

Catalog numbers, specifications, firmware availability, and lifecycle status change over time. Verify current data in the Rockwell Automation Product Compatibility and Download Center (PCDC), product selection guides, and lifecycle notices before specifying hardware.

**Key Points**

- ControlLogix and CompactLogix share the same instruction set, tag model, and project structure. Code portability between them is possible but limited by memory, task counts, connection limits, and feature support.
- MicroLogix uses a different addressing model (`N7:0`, `B3:0/5`) and a different software tool. Programs must be migrated, not simply downloaded, to move to Logix.
- Controller firmware, Studio 5000 version, and module firmware must be compatible.
- Selection depends on I/O count, performance, motion axes, safety, redundancy, and lifecycle considerations.

### Product Line Positioning

```mermaid
flowchart TB
    AB["Allen-Bradley Controller Hardware"]
    AB --> CL["ControlLogix (1756)"]
    AB --> COM["CompactLogix"]
    AB --> ML["MicroLogix (legacy)"]

    CL --> CL7["1756-L7x (legacy generation)"]
    CL --> CL8["1756-L8x (5580 series)"]
    CL --> CLS["GuardLogix 1756-L7xS / L8xS"]

    COM --> C70["5370: 1769-L1x, L2x, L3x"]
    COM --> C80["5380: 5069-L3x"]
    COM --> C48["5480: 5069-L4x"]
    COM --> CGS["Compact GuardLogix 5370 / 5380"]

    ML --> M1["MicroLogix 1000"]
    ML --> M11["MicroLogix 1100"]
    ML --> M12["MicroLogix 1200"]
    ML --> M14["MicroLogix 1400"]
    ML --> M15["MicroLogix 1500"]
```

| Attribute | ControlLogix | CompactLogix | MicroLogix |
| --- | --- | --- | --- |
| Form factor | Modular chassis (1756) | Compact modular, DIN rail | Fixed or expandable brick, DIN rail or panel |
| Typical scale | Large, thousands of I/O points | Small to medium machines and skids | Very small machines |
| Programming software | Studio 5000 Logix Designer | Studio 5000 Logix Designer | RSLogix 500 / RSLogix Micro |
| Addressing | Symbolic tags | Symbolic tags | File-based |
| Multitasking | Yes, priorities 1 to 15 | Yes | Limited (selectable timed interrupts, high-speed counter interrupts) |
| Redundancy | Supported (1756 redundancy system) | Not supported | Not supported |
| Motion | Integrated over EtherNet/IP, and SERCOS on earlier generations | Integrated over EtherNet/IP | Limited (pulse-train output on select models) |
| Safety | GuardLogix | Compact GuardLogix | Not integrated |
| Lifecycle | Active (5580); older series in mature or limited phases | Active (5380, 5480); older series mature or limited | Mostly discontinued or limited |

### ControlLogix Hardware

#### System Architecture

A ControlLogix system consists of a **1756 chassis** (backplane plus power supply) holding a controller and any combination of communication, I/O, motion, and specialty modules.

```mermaid
flowchart LR
    subgraph CH["1756 Chassis"]
        PS["Power supply (1756-PA / PB / HSC)"]
        CPU["Controller (1756-L8x)"]
        EN["EtherNet/IP bridge (1756-EN2T / EN4TR)"]
        IN["Input module (1756-IB16)"]
        OUT["Output module (1756-OB16E)"]
        AN["Analog module (1756-IF8 / OF8)"]
    end
    CPU --- BP["Backplane (ControlBus / 1756 backplane)"]
    EN --- BP
    IN --- BP
    OUT --- BP
    AN --- BP
    EN --> NET["EtherNet/IP network"]
    NET --> RIO["Remote I/O: 1734 POINT I/O, 5069, drives, HMI"]
```

#### Chassis

| Item | Description |
| --- | --- |
| Sizes | Typically 4, 7, 10, 13, and 17 slot chassis (1756-A4, A7, A10, A13, A17) |
| Series | Series B chassis are common; ControlBus backplane supports multicast and module-to-module communication |
| Slot numbering | Slot 0 is the leftmost slot; the path to a module uses the slot number |
| Mounting | Panel mounted; adequate spacing and ventilation are required |
| Hot insertion | Modules support removal and insertion under power (RIUP); the process must tolerate the resulting connection loss |

Available chassis sizes and series depend on the current catalog. Consult the ControlLogix chassis installation instructions.

#### Power Supplies

- Power supplies mount on the chassis side (1756-PA72, PB72 and others) or are chassis-adapter types (1756-PAR2 for redundant supplies).
- The **power budget** must be checked: the sum of the current draw of all modules on the 5 V and 24 V backplane rails must not exceed the supply rating.

$$I_{5V,total} = \sum_{m} I_{5V,m} \leq I_{5V,supply}$$

The same check applies to the 24 V rail. Module current figures are published in the module specifications and in the Rockwell Integrated Architecture Builder (IAB) and Power Supply sizing tools.

#### Controller Generations

| Series | Catalog Examples | Notes |
| --- | --- | --- |
| ControlLogix 5560 / 5561 / 5562 / 5563 / 5564 / 5565 (L6x) | 1756-L61, L62, L63, L64, L65 | Older; mostly discontinued |
| ControlLogix 5570 (L7x) | 1756-L71, L72, L73, L74, L75 | Mature; large installed base; USB port for programming |
| ControlLogix 5580 (L8x) | 1756-L81E, L82E, L83E, L84E, L85E and variants | Current generation, faster processing, embedded Ethernet, higher connection counts |
| GuardLogix 5570 / 5580 | 1756-L7xS, L8xS | Safety-capable controllers with a safety partner or dual-core architecture |

Model numbers, memory sizes, and exact capabilities vary by series and firmware.

#### Typical Controller Features

| Feature | Description |
| --- | --- |
| Memory | User memory sized by model (from a few MB to tens of MB and above on higher-end models) |
| Non-volatile storage | Secure Digital (SD) card or internal flash for project storage and load on power-up; the 5570 and later use an SD card slot |
| Mode switch | RUN / REM / PROG key switch on the front |
| Status indicators | RUN, FORCE, SD, OK, and I/O LEDs; four-character status display on many models |
| Communication ports | USB (programming), embedded Ethernet on 5580, and backplane connectivity |
| Energy storage | 5570 controllers use an energy storage module (ESM) instead of a battery; 5580 controllers use no battery for memory retention [Unverified: verify per model] |

#### Communication and Specialty Modules

| Module | Function |
| --- | --- |
| 1756-EN2T / EN2TR / EN3TR / EN4TR | EtherNet/IP bridge; the R suffix indicates support for Device Level Ring (DLR) |
| 1756-CN2 / CN2R | ControlNet bridge |
| 1756-DNB | DeviceNet scanner |
| 1756-DHRIO | Data Highway Plus / Remote I/O (legacy) |
| 1756-RM2 | Redundancy module (for redundant controller systems) |
| 1756-MVI / ProSoft modules | Third-party protocol gateways (Modbus, PROFIBUS, and others) |
| 1756-HSC | High-speed counter module |
| 1756-M02AE, M03SE | Legacy motion interface modules |
| 1756-DMxx | Fast digital I/O with timestamping and scheduled outputs [Unverified: verify catalog] |

#### I/O Modules (1756)

| Category | Examples | Notes |
| --- | --- | --- |
| Digital input | 1756-IB16, IB16D, IA16, IB32 | DC and AC inputs, with diagnostic and event-capable variants |
| Digital output | 1756-OB16E, OB16D, OA16, OW16I | Electronically fused, diagnostic, and relay variants |
| Analog input | 1756-IF16, IF8, IF6CIS, IF8H | Current or voltage, isolated variants, HART-enabled variants |
| Analog output | 1756-OF8, OF4, OF6VI | Voltage or current |
| Temperature | 1756-IRT8I, IR6I | Thermocouple and RTD |
| Specialty | 1756-HSC, 1756-PLS | Counting and programmable limit switch |

Modules support **electronic keying**, **RIUP**, per-point diagnostics on some types, and **producer/consumer** connections. Modules can be placed locally in the controller chassis or in remote chassis through communication bridges.

#### Redundancy (ControlLogix)

A **1756 redundancy system** uses two identical chassis, each containing a controller, a redundancy module, and communication modules, connected by a fiber-optic link.

| Element | Description |
| --- | --- |
| Primary and secondary chassis | Identical hardware and firmware revisions are required |
| Redundancy module (1756-RM2) | Synchronizes data and status between chassis |
| Switchover | Secondary assumes control if the primary fails; outputs continue with defined behavior |
| Synchronization | Handled by the redundancy module; program scan time is affected by data synchronization load |

Redundancy sizing, supported controllers, and firmware combinations are documented in the ControlLogix Redundancy user manual.

### CompactLogix Hardware

#### Generations

| Series | Controller Catalog | Local I/O Bus | Notes |
| --- | --- | --- | --- |
| CompactLogix 5370 (L1, L2, L3) | 1769-L16ER, L18ER, L24ER, L27ERM, L30ER, L33ER, L36ERM and others | 1769 Compact I/O | Embedded Ethernet, mid-range; mature generation |
| CompactLogix 5380 | 5069-L306ER, L310ER, L320ER, L330ER, L340ER, L350ERM and others | 5069 Compact 5000 I/O | Higher performance, integrated motion, dual Ethernet ports |
| CompactLogix 5480 | 5069-L4xx | 5069 Compact 5000 I/O | Real-time controller running alongside a Windows-based environment [Inference: architecture and naming vary by release] |
| CompactLogix 5350 / 5330 | 1769-L31 to L35E | 1769 | Older; largely discontinued |
| Compact GuardLogix 5370 / 5380 | 1769-L30ERMS, 5069-L306ERMS and similar | 1769 or 5069 | Integrated safety and standard control |

Suffixes in catalog numbers encode features such as embedded Ethernet (`E`, `ER`), motion capability (`M`), safety (`S`), and memory tier; the meaning differs across series, so consult the selection guide.

#### 5069 Compact 5000 I/O System

```mermaid
flowchart LR
    PS["24 V DC supply"] --> CPU["5069 controller"]
    CPU --- IO1["5069-IB16"]
    IO1 --- IO2["5069-OB16"]
    IO2 --- IO3["5069-IF8"]
    IO3 --- IO4["5069-OF8"]
    IO4 --- END["End cap / 5069-ECR"]
    CPU -->|"Ethernet port 1 / 2"| NET["EtherNet/IP network"]
    NET --> RIO["5069-AEN2TR adapter with remote I/O"]
```

| Feature | Description |
| --- | --- |
| Local expansion | Modules snap together on a DIN rail; local I/O count is limited by controller model |
| Power | 5069 modules use system power (SA) and field power (MOD) buses; supplemental power modules (5069-FPD, 5069-PS) extend the buses when current limits are reached |
| Distributed I/O | 5069-AEN2TR EtherNet/IP adapter provides remote I/O nodes |
| Module features | Hot swap where supported, diagnostics, and timestamp capabilities depending on module |
| Removable terminal blocks | Spring or screw type, depending on the module |

#### 1769 Compact I/O System

- Used by 5370 CompactLogix and earlier platforms.
- Modules attach with a side-mounting bus connector and require an end cap.
- Power is supplied by the 1769 power supplies (1769-PA2, PB2, and others) or the controller.
- The **power budget** and the **maximum local module count** depend on the controller, and the number of modules is limited.

The same budget check as for ControlLogix applies to the 5 V and 24 V rails:

$$\sum I_{modules} \leq I_{available}$$

#### Local vs Distributed I/O in CompactLogix

| Option | Mechanism | Notes |
| --- | --- | --- |
| Local I/O | Directly attached to the controller through the local bus | Fastest update, limited module count |
| Distributed I/O | EtherNet/IP adapters (5069-AEN2TR, 1734-AENTR, 1769-AENTR, and 1794-AENTR) | Scales I/O count; performance depends on RPI and network load |
| Device-level ring | DLR topology using dual-port adapters | Fault tolerance for single link failures |

#### Embedded Communication

| Feature | Description |
| --- | --- |
| Ethernet ports | Two Ethernet ports on many 5370 and 5380 controllers, supporting linear, star, or DLR topologies (specific mode support varies) |
| Serial port | Provided on some 5370 models (RS-232) for DF1 or ASCII devices |
| USB | Programming and firmware update port on many models |
| Connection limits | Number of EtherNet/IP connections and TCP connections depends on the model |
| SD card | Optional storage for project backup and load on power-up |

#### Selection Considerations for CompactLogix

| Criterion | Guidance |
| --- | --- |
| I/O count | Choose the model tier by required local I/O and connection count |
| Motion axes | Higher tiers support more axes; check the axis limits for the model |
| Memory | Size for the program, tags, and future growth |
| Task and program limits | Check the maximum tasks and programs supported |
| Safety | Use Compact GuardLogix models when safety logic is integrated |
| Network topology | Verify DLR and dual-IP support if required |

### MicroLogix Hardware

#### Family Overview

| Model | Form | Typical I/O | Key Characteristics |
| --- | --- | --- | --- |
| MicroLogix 1000 | Fixed | 10 to 32 points | Very small; RS-232 port; limited memory; discontinued |
| MicroLogix 1100 | Fixed | 10 or 16 embedded I/O, expandable | Embedded Ethernet, web server, LCD display; expandable with 1762 modules; limited or discontinued |
| MicroLogix 1200 | Fixed | 24 or 40 points, expandable | RS-232, expandable with 1762 I/O; discontinued |
| MicroLogix 1400 | Fixed | 20 or 32 points, expandable | Faster processing, embedded Ethernet, high-speed counters, two serial ports; limited or discontinued |
| MicroLogix 1500 | Modular | Base unit plus 1769 modules | Processor plus base with 1769 Compact I/O, supports up to 16 modules; discontinued |

Availability and lifecycle status differ by model. Confirm current status with Rockwell lifecycle information.

#### Architecture

- Fixed base unit with embedded I/O and power supply (AC or DC options).
- Expansion through **1762 expansion I/O** (MicroLogix 1100, 1200, 1400) or **1769 Compact I/O** (MicroLogix 1500).
- Memory is organized into **data files** and **program files**, and retention uses battery or capacitor backup, or non-volatile memory modules depending on the model.
- Memory modules (for example, 1766-MM1 for the 1400, 1763-MM1 for the 1100) store a program image for transfer and backup.

#### Memory Map (Data Files)

| File | Type | Default Number | Example |
| --- | --- | --- | --- |
| O | Output | 0 | `O:0/0` |
| I | Input | 1 | `I:0/0` |
| S | Status | 2 | `S:1/15` (first scan bit) |
| B | Binary | 3 | `B3:0/5` |
| T | Timer | 4 | `T4:0.ACC` |
| C | Counter | 5 | `C5:0.PRE` |
| R | Control | 6 | `R6:0.POS` |
| N | Integer | 7 | `N7:0` |
| F | Float | 8 | `F8:0` |
| ST | String | user-defined | `ST9:0` |
| L | Long integer | user-defined | `L10:0` |

**Example addresses**

```plaintext
I:0/2        Embedded input point 2
O:0/1        Embedded output point 1
I:1/0        Expansion module in slot 1, input bit 0
N7:10        Integer file element 10
T4:3.DN      Timer 3 done bit
```

#### Communications

| Port / Protocol | Availability | Use |
| --- | --- | --- |
| RS-232 (DF1, ASCII, Modbus RTU) | Most models | Programming, HMI, and third-party devices |
| RS-485 (DH-485, Modbus RTU) | 1200, 1500, and some 1400 configurations | Multi-drop networks with SLC 500 and other devices |
| Ethernet (EtherNet/IP, Modbus TCP/CIP messaging) | 1100 and 1400 | Programming, MSG, HMI |
| USB via converter | With external interface converters | Programming |
| DeviceNet, ControlNet | Via scanners or gateways | Legacy network integration |

Ethernet-equipped MicroLogix controllers support peer-to-peer messaging using the `MSG` instruction. Supported command sets depend on the model.

#### Special Features

| Feature | Description |
| --- | --- |
| High-speed counter (HSC) | Available on selected embedded inputs, used for encoder inputs |
| Pulse train output (PTO) and PWM | Available on models with FET outputs; supports basic positioning |
| Selectable timed interrupt (STI) | Runs a subroutine at fixed intervals |
| Event input interrupt (EII) | Triggers a subroutine on an input event |
| Embedded analog | On the 1400 and 1100 (limited), some models offer built-in analog channels or expansion analog modules |
| Data logging | 1100 and 1400 models support data logging to memory |
| Web server | Available on the 1100 and 1400 for simple monitoring |

### Communication Positioning Across the Three Lines

```mermaid
flowchart LR
    ENG["Engineering workstation"] -->|"Ethernet / USB"| CL["ControlLogix / CompactLogix"]
    ENG -->|"Serial (DF1) / Ethernet"| ML["MicroLogix"]
    CL <-->|"EtherNet/IP: produced / consumed tags, MSG"| CL2["Another Logix controller"]
    CL <-->|"MSG (PCCC / CIP)"| ML
    CL --> RIO["Remote I/O and drives"]
    ML --> HMI["PanelView Standard / Plus"]
    CL --> HMI
```

| Function | ControlLogix / CompactLogix | MicroLogix |
| --- | --- | --- |
| Peer-to-peer data | Produced/consumed tags, MSG | MSG (PCCC style) |
| I/O over Ethernet | Native EtherNet/IP I/O connections | Limited or none (via gateways) |
| Legacy compatibility | MSG can address PLC-5 and SLC style files | Native |

When a Logix controller messages a MicroLogix, the Logix `MSG` instruction uses typed reads and writes to file addresses (for example, `N7:0`). Data type and element counts must match.

### Environmental, Electrical, and Installation Considerations

| Topic | Guidance |
| --- | --- |
| Operating temperature | Standard modules typically operate over about 0 to 60 °C; extended temperature (XT) variants exist for wider ranges. Check the module data sheet. |
| Enclosure | Mount in an appropriate enclosure; controllers are open-type equipment. |
| Power | Use a properly sized 24 V DC supply (or the 120/240 V AC options for supplies and MicroLogix models). |
| Grounding and shielding | Follow the Rockwell "Industrial Automation Wiring and Grounding Guidelines". |
| Spacing and airflow | Maintain the minimum clearances specified in the installation instructions. |
| Hazardous locations | Use modules with the appropriate Class I Division 2, Zone 2, or other certifications; some I/O has intrinsically safe variants. |
| Field wiring | Use removable terminal blocks (RTBs) or wiring systems appropriate for each module type. |

### Firmware and Compatibility Management

| Item | Practice |
| --- | --- |
| Controller firmware | Update with ControlFLASH or ControlFLASH Plus; the firmware **major revision** must match the project revision for download |
| Studio 5000 version | Each firmware major revision is supported by a specific version of the software |
| Module firmware | Update as needed; **electronic keying** determines which module revisions are accepted |
| MicroLogix firmware | Updated with ControlFLASH for supported models; check operating system revisions |
| Compatibility source | Use the PCDC to confirm supported combinations |

### Selecting Between the Three Families

| Requirement | Suggested Choice | Reason |
| --- | --- | --- |
| Large plant, thousands of I/O, redundancy | ControlLogix | Chassis scalability, redundancy option, and the highest performance tier |
| Process or batch application with many analog loops | ControlLogix | Broad I/O and process module range |
| Machine with integrated motion and moderate I/O | CompactLogix 5380 | Integrated motion, embedded Ethernet, and compact footprint |
| Integrated safety on a machine | Compact GuardLogix | Combined safety and standard control |
| Maintaining an existing small machine | MicroLogix | Only for existing installations; plan a migration |
| New small standalone machine | Micro800 (CCW) or CompactLogix | MicroLogix is generally no longer recommended for new designs |

### Migration Paths from MicroLogix

| From | To | Notes |
| --- | --- | --- |
| MicroLogix 1000 / 1100 / 1200 / 1400 | Micro850 / Micro870 (Micro800) or CompactLogix | Program conversion tools exist; verify instruction mapping |
| MicroLogix 1500 | CompactLogix 5370 or 5380 | 1769 I/O can sometimes be reused with 5370 |
| MicroLogix serial and DH-485 networks | EtherNet/IP | Replace with Ethernet-capable devices or gateways |

Conversion tools and kits vary by model and release. After conversion, review timers, counters, indirect addressing, communication instructions, and high-speed counter or interrupt logic manually.

### Common Problems and Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Module shows keying fault | Module catalog or revision differs from configuration | Match the keying setting or update the configuration or firmware |
| Controller OK LED flashing red | Major recoverable or nonrecoverable fault | Read the fault in Logix Designer, check the fault code, clear after correction |
| I/O modules not communicating | Backplane power budget exceeded, or wrong slot configuration | Recalculate the budget, verify slot numbers |
| Remote I/O connection lost | Network issue, duplicate IP, or RPI too aggressive | Check the cabling, IP addresses, and RPI settings |
| MicroLogix stuck in fault mode | Program error, memory corruption, or a battery or memory module problem | Check the fault code in the status file (`S:6`), clear and reload the program |
| Cannot go online with MicroLogix | Wrong driver or communication settings | Verify the RSLinx driver, baud rate, and node address |
| Project will not download to controller | Firmware major revision differs from the project | Flash the controller or convert the project revision |

Fault codes and LED behavior differ by model and firmware; consult the relevant user manual.

### Best Practices

- Perform a **power budget** and **connection count** check as part of hardware design.
- Reserve spare slots and spare I/O capacity, typically 10 to 20 percent, for future changes [Inference: a common guideline, not a fixed standard].
- Keep a hardware register listing catalog numbers, series letters, and firmware revisions.
- Choose the electronic keying setting deliberately.
- Use the SD card or another backup medium to store the project image, and archive the `.ACD` file.
- Place the controller **key switch** in RUN for production and control physical access to the panel.
- Plan lifecycle: identify discontinued components and plan migration and spare parts early.
- Keep MicroLogix documentation and software toolchains archived, including a virtual machine with a compatible operating system.

### Summary

**Conclusion**

ControlLogix provides scalable, high-performance chassis-based control with redundancy and broad module support. CompactLogix delivers the same Logix programming model in a compact form for machine-level applications, with local Compact I/O and EtherNet/IP distributed I/O. MicroLogix represents the legacy file-based generation for small applications, now mostly relegated to maintenance of installed systems. Effective hardware selection and maintenance depend on I/O and performance requirements, power and connection budgets, firmware compatibility, environmental conditions, and lifecycle planning.

**Related Topics**

- Logix 5000 controller memory organization and connection limits
- 1756 chassis power budgeting and module selection
- 5069 Compact 5000 I/O configuration and power distribution
- EtherNet/IP adapters and Device Level Ring topologies
- GuardLogix and Compact GuardLogix safety architecture
- ControlLogix redundancy system configuration
- Firmware management with ControlFLASH Plus
- MicroLogix instruction set, HSC, and interrupt programming
- MSG instruction between Logix and MicroLogix
- Migrating MicroLogix to Micro800 or CompactLogix
- Electronic keying and module replacement procedures
- Hazardous-location and extended-temperature hardware options
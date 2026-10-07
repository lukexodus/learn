## Allen-Bradley Product Family Overview


### Overview

**Allen-Bradley** is the flagship automation brand of **Rockwell Automation**. In the PLC domain it covers programmable controllers, distributed and local I/O, industrial networks, human-machine interfaces (HMI), motor control and drives, safety, and the engineering software used to configure them. Rockwell groups its controller portfolio around the **Logix** architecture, a common control engine, tag-based data model, and programming environment shared across many hardware platforms, alongside legacy families (PLC-5, SLC 500, MicroLogix) that remain widely installed.

The portfolio, catalog numbers, firmware versions, and lifecycle status change over time. Verify current product status in the Rockwell Automation Product Compatibility and Download Center (PCDC) and the product lifecycle notices before specifying or purchasing.

**Key Points**

- **Logix** (ControlLogix, CompactLogix, GuardLogix, Compact GuardLogix, SoftLogix / Studio 5000 Logix Emulate) is the current tag-based platform, programmed in **Studio 5000 Logix Designer**.
- **Micro800** (Micro810, Micro820, Micro830, Micro850, Micro870) is the entry-level family, programmed in **Connected Components Workbench (CCW)**.
- **Legacy families** (PLC-2, PLC-3, PLC-5, SLC 500, MicroLogix) use file-based addressing and are programmed in RSLogix 5, RSLogix 500, or RSLogix Micro. Many are discontinued or in end-of-life phases.
- **EtherNet/IP** (CIP over standard Ethernet) is the primary network. DeviceNet, ControlNet, and Data Highway Plus (DH+) are legacy or specialized.
- **Integrated Architecture** is Rockwell's term for the combined ecosystem of controllers, I/O, networks, drives, HMI, and software.

### Portfolio Map

```mermaid
flowchart TB
    AB["Allen-Bradley (Rockwell Automation)"]
    AB --> CTRL["Controllers"]
    AB --> IO["I/O Systems"]
    AB --> NET["Networks"]
    AB --> HMI["HMI / Visualization"]
    AB --> DRV["Drives / Motion / Motor Control"]
    AB --> SAF["Safety"]
    AB --> SW["Software"]

    CTRL --> LOGIX["Logix: ControlLogix, CompactLogix, GuardLogix, SoftLogix"]
    CTRL --> MICRO["Micro800: Micro820, 830, 850, 870"]
    CTRL --> LEG["Legacy: PLC-5, SLC 500, MicroLogix"]

    IO --> I1["1756 Chassis I/O"]
    IO --> I2["1769 Compact I/O"]
    IO --> I3["5069 Compact 5000 I/O"]
    IO --> I4["1734 POINT I/O / 1738 ArmorPOINT"]
    IO --> I5["1732 ArmorBlock, 1791 Block I/O"]
    IO --> I6["1794 FLEX I/O / 1798 FLEX 5000"]

    NET --> N1["EtherNet/IP"]
    NET --> N2["DeviceNet"]
    NET --> N3["ControlNet"]
    NET --> N4["DH+ / DH-485"]

    HMI --> H1["PanelView 800 / Plus / 5000"]
    HMI --> H2["FactoryTalk View ME / SE"]
    HMI --> H3["FactoryTalk Optix"]

    DRV --> D1["PowerFlex"]
    DRV --> D2["Kinetix servo"]
    DRV --> D3["Motor control centers, soft starters"]

    SAF --> S1["GuardLogix / Compact GuardLogix"]
    SAF --> S2["Guard I/O, GuardShield, SafeZone"]

    SW --> SW1["Studio 5000 Logix Designer"]
    SW --> SW2["Connected Components Workbench"]
    SW --> SW3["FactoryTalk suite"]
```

### Logix Controller Family

The Logix architecture shares a common control engine, instruction set, and tag-based memory model. The same project structure (tasks, programs, routines) applies across ControlLogix and CompactLogix, which supports scalability and code portability between platforms. Portability is not unconditional: controller-specific features, memory limits, and I/O support differ.

#### ControlLogix (1756)

- High-end, chassis-based controller for large, complex applications.
- Modular: controller, communication modules, and I/O share a backplane.
- Supports multiple controllers in one chassis, redundancy, and high-speed motion.
- Typical applications: large discrete plants, process and batch, high-axis-count motion.

| Feature | Description |
| --- | --- |
| Form factor | 1756 chassis with slot-based modules |
| Controllers | 1756-L7x (legacy), 1756-L8x (current generation) |
| Redundancy | 1756 redundancy system with redundancy modules (1756-RM2, for example) |
| Communications | EtherNet/IP, ControlNet, DeviceNet, and others via 1756 communication modules |
| Motion | Integrated motion over EtherNet/IP with Kinetix drives; SERCOS on older generations |
| Safety | GuardLogix (1756-L7xS/L8xS) with SIL 3 / PL e capability [certification depends on configuration and firmware; consult the safety reference manual] |

#### CompactLogix (1769 and 5069)

- Mid-range, compact controllers with embedded Ethernet ports.
- **5380 CompactLogix** (5069-L3x): high-performance, integrated motion, dual Ethernet ports.
- **5370 CompactLogix** (1769-L3x): earlier generation, on the 1769 Compact I/O bus.
- **5480 CompactLogix** (5069-L4x): a Windows-based/real-time hybrid controller for edge and data-intensive use [Inference: availability and exact naming vary by release].
- Suits machine-level control, packaging, and small to mid-size lines.

#### GuardLogix and Compact GuardLogix

- Integrated safety and standard control in a single controller.
- The controller has a **safety partner** or dual-processor architecture and a safety task with separate signature and locking.
- Programmed in the same Studio 5000 project as the standard logic.

#### SoftLogix and Emulate

- **SoftLogix 5800** ran Logix as a soft controller on a PC (legacy).
- **Studio 5000 Logix Emulate** simulates Logix controllers on a PC for testing, virtual commissioning, and training.

### Micro800 Family

Entry-level controllers designed for standalone machines and low I/O counts. They use the **IEC 61131-3** languages and are programmed in **CCW**.

| Model | Typical Characteristics |
| --- | --- |
| Micro810 | Smallest, 12 I/O, with smart relay style; limited expandability |
| Micro820 | Embedded Ethernet, Modbus, plug-in modules |
| Micro830 | Serial and USB, plug-in modules, motion axes (limited) |
| Micro850 | Expandable with 2085 expansion I/O, embedded Ethernet |
| Micro870 | Higher memory, more expansion I/O, embedded Ethernet |

Micro800 controllers use a **variable-based** model with structured text, ladder, and function block diagram. The program organization differs from Logix (no tasks in the same form; projects contain programs and function blocks with a simpler execution model).

### Legacy Families

| Family | Programming | Addressing | Status |
| --- | --- | --- | --- |
| PLC-2 / PLC-3 | Legacy software | Register/word | Long obsolete |
| PLC-5 | RSLogix 5 | File-based (N7:0, B3:0) | Discontinued; widespread installed base |
| SLC 500 | RSLogix 500 | File-based | Discontinued; widespread installed base |
| MicroLogix (1000, 1100, 1200, 1400, 1500) | RSLogix Micro / RSLogix 500 | File-based | Mostly discontinued or limited; check lifecycle |

**Legacy file-based addressing example**

```plaintext
N7:0        Integer file 7, element 0
B3:0/5      Binary file 3, word 0, bit 5
T4:1.ACC    Timer file 4, element 1, accumulated value
I:1/3       Input, slot 1, bit 3
O:2/0       Output, slot 2, bit 0
```

**Logix tag-based addressing example**

```plaintext
Motor_Start_PB        BOOL
Tank_Level_PV         REAL
Conveyor_Speed        DINT
Pump[1].Run_Cmd       BOOL      (array of a UDT)
Local:2:I.Data.5      (module-defined input tag, slot 2, bit 5)
```

### I/O Systems

| Series | Catalog | Typical Use |
| --- | --- | --- |
| 1756 ControlLogix I/O | 1756-xxx | Chassis-based, high-density, high-performance |
| 5069 Compact 5000 I/O | 5069-xxx | Local and distributed I/O for 5380/5480 |
| 1769 Compact I/O | 1769-xxx | Local expansion for 5370 CompactLogix and legacy Compact |
| 1734 POINT I/O | 1734-xxx | Distributed, slice-based, IP20 |
| 1738 ArmorPOINT | 1738-xxx | IP67 distributed I/O, on-machine |
| 1732 ArmorBlock | 1732-xxx | IP67 block I/O |
| 1794 FLEX I/O / 1798 FLEX 5000 | 1794 / 1798 | Distributed, hazardous-area options (FLEX) |
| 1719 Ex I/O | 1719-xxx | Hazardous-area (intrinsically safe) [consult approvals for details] |

I/O can be **local** (backplane) or **remote/distributed** (via EtherNet/IP adapter modules such as 1734-AENTR, 5094-AENTR, or 1756-EN2T bridges).

### Networks

#### EtherNet/IP

EtherNet/IP is an industrial application-layer protocol that carries the **Common Industrial Protocol (CIP)** over standard TCP/UDP/IP on Ethernet. It is managed by ODVA.

- **Explicit messaging** (TCP port 44818): configuration, diagnostics, and on-demand reads/writes (MSG instruction).
- **Implicit (I/O) messaging** (UDP port 2222): cyclic produced/consumed I/O data with a Requested Packet Interval (RPI).

$$T_{RPI} \geq \text{module minimum} \quad \text{and} \quad \text{network load} = \sum \frac{\text{bytes per packet}}{T_{RPI}}$$

Choose the RPI based on process needs. A shorter RPI increases network and CPU load. Actual limits depend on the controller, module, and network topology.

#### Other Networks

| Network | Notes |
| --- | --- |
| ControlNet | Deterministic, scheduled coax network; legacy but installed |
| DeviceNet | CIP over CAN; sensors and simple devices |
| DH+ / DH-485 | Legacy peer-to-peer messaging for PLC-5 and SLC |
| Modbus, serial (DF1, ASCII) | Serial via controller ports or modules |
| IO-Link | Sensor-level via master modules |
| PROFINET, PROFIBUS | Via gateways or third-party scanners |

### HMI and Visualization

| Product | Role |
| --- | --- |
| PanelView 800 | Entry-level terminals, programmed in CCW |
| PanelView Plus 7 | Mid-range, FactoryTalk View ME |
| PanelView 5000 | Newer generation, Studio 5000 View Designer |
| FactoryTalk View ME | Machine Edition, runs on terminals |
| FactoryTalk View SE | Site Edition, supervisory, client/server |
| FactoryTalk Optix | Newer, web-based HMI and edge platform [Inference: exact scope and licensing change with releases] |

### Drives and Motion

| Family | Function |
| --- | --- |
| PowerFlex 520 / 525 | Compact AC drives |
| PowerFlex 750-Series | Heavy-duty AC drives with embedded EtherNet/IP and safe-torque-off options |
| PowerFlex 6000-Series | Medium voltage |
| Kinetix 5100 / 5500 / 5700 / 6500 | Servo drives, integrated motion over EtherNet/IP |
| Kinetix 350 / 300 | Entry-level servo |
| Independent Cart Technology (iTRAK, MagneMotion) | Linear transport systems |

**Integrated motion** in Logix uses CIP Motion: motion planning runs in the controller and drives receive position, velocity, or torque references over EtherNet/IP with time synchronization (CIP Sync, IEEE 1588 PTP).

### Safety

- **GuardLogix / Compact GuardLogix**: safety controllers with integrated standard logic.
- **Guard I/O**: safety I/O modules (for example, 1734-IB8S, 5069-IB8S).
- **Safety sensors**: GuardShield light curtains, Guardmaster relays and switches.
- **Safety network**: **CIP Safety** runs on EtherNet/IP or DeviceNet.
- **Micro800 safety**: Guardmaster 440C-CR30 configurable relays.

Safety ratings (SIL, PL, category) apply to a complete safety function, not to a single component. Follow the safety reference manuals and the applicable standards (IEC 61508, IEC 62061, ISO 13849-1).

### Software Ecosystem

| Software | Purpose |
| --- | --- |
| **Studio 5000 Logix Designer** | Programming ControlLogix, CompactLogix, GuardLogix (ladder, FBD, ST, SFC) |
| **Studio 5000 Architect** | System-level design, multi-controller and multi-user projects |
| **Studio 5000 View Designer** | PanelView 5000 HMI development |
| **Studio 5000 Logix Emulate** | Controller simulation |
| **Studio 5000 Simulation Interface** | Connects to third-party simulation models |
| **RSLogix 5 / RSLogix 500 / RSLogix 5000** | Legacy programming; RSLogix 5000 is the earlier name of Logix Designer |
| **Connected Components Workbench** | Micro800, PowerFlex, PanelView 800, and other component-level devices |
| **RSLinx Classic** | Driver and communication layer for online access |
| **FactoryTalk Linx** | Newer communication and data server, with FactoryTalk Services |
| **FactoryTalk suite** | View, Historian, AssetCentre, Batch, Analytics, and others |
| **Logix Echo** | Virtualized/emulated Logix for testing at larger scale [Unverified: naming and capabilities vary by release] |

### Project Organization in Logix

```mermaid
flowchart TD
    C["Controller"] --> T1["Continuous Task"]
    C --> T2["Periodic Task"]
    C --> T3["Event Task"]
    T1 --> P1["Program: MainProgram"]
    T2 --> P2["Program: Fast_IO"]
    P1 --> R1["Main Routine (MainRoutine)"]
    R1 --> R2["Sub-routines (JSR)"]
    P1 --> TG["Program-scoped tags"]
    C --> CT["Controller-scoped (global) tags"]
    C --> IOC["I/O Configuration"]
    C --> MT["Motion Groups"]
```

| Element | Description |
| --- | --- |
| **Controller** | Top-level object containing tasks, tags, and I/O configuration |
| **Task** | Scheduling unit: continuous, periodic, or event; each has a priority |
| **Program** | Container for routines and program-scoped tags |
| **Routine** | Code unit in ladder, FBD, ST, or SFC; one is the main routine |
| **Add-On Instruction (AOI)** | Reusable, encapsulated logic block with parameters and local tags |
| **User-Defined Type (UDT)** | Structured data type |
| **Tag** | Named memory element, either controller-scoped or program-scoped |

**Example: Structured Text motor start with a UDT**

```pascal
// UDT: Motor_UDT { Start_Cmd BOOL; Stop_Cmd BOOL; Running BOOL; Fault BOOL }
IF Motor01.Start_Cmd AND NOT Motor01.Stop_Cmd AND NOT Motor01.Fault THEN
    Motor01.Running := 1;
END_IF;

IF Motor01.Stop_Cmd OR Motor01.Fault THEN
    Motor01.Running := 0;
END_IF;
```

### Choosing a Platform

| Requirement | Suggested Family | Reason |
| --- | --- | --- |
| Simple stand-alone machine, low I/O | Micro820 / Micro850 | Low cost, CCW, embedded I/O |
| Small to mid machine with motion and Ethernet | CompactLogix 5380 | Integrated motion, common Logix environment |
| Large plant, redundancy, many modules | ControlLogix | Chassis scalability and redundancy |
| Integrated safety | GuardLogix / Compact GuardLogix | Safety and standard control in one controller |
| Legacy maintenance | SLC 500, PLC-5, MicroLogix | Only for existing installations; plan migration |
| Virtual commissioning | Studio 5000 Logix Emulate | Offline testing |

### Naming Conventions for Catalog Numbers

Catalog numbers follow a pattern that often encodes the series and function. Examples:

| Catalog | Reading |
| --- | --- |
| 1756-L83E | ControlLogix 1756 controller, L8 generation, model 3, embedded Ethernet |
| 1756-EN2T | 1756 EtherNet/IP bridge module |
| 1756-IB16 | 1756 16-point DC input |
| 1756-OB16E | 1756 16-point DC electronically fused output |
| 5069-L320ER | Compact 5000 controller, 5380 series |
| 2080-LC50-48QWB | Micro850, 48 I/O |
| 1734-AENTR | POINT I/O EtherNet/IP adapter, dual-port |
| 1769-IQ16 | 1769 16-point DC input |

The exact meaning of suffix letters differs across families; consult the product selection guides.

### Compatibility and Lifecycle Considerations

- Controller firmware, Studio 5000 version, and module firmware must be **compatible**; use the Product Compatibility and Download Center (PCDC).
- Firmware updates are performed with **ControlFLASH** or **ControlFLASH Plus**.
- Projects saved in a newer software version cannot be opened in older ones; plan version management.
- Rockwell lifecycle phases include Active, Active Mature, Limited, and Discontinued; verify the current phase for each catalog number.
- Migration tools exist to convert PLC-5, SLC 500, and MicroLogix projects to Logix (for example, the Rockwell **Project Migrator** and, for I/O, conversion kits). Details vary by product and release.

### Security Notes

- CIP and EtherNet/IP were designed for open interoperability; security relies on network design (segmentation, firewalls, DMZ) rather than protocol-level protection alone.
- Use controller **security settings** (source protection, trusted slot, change detection, FactoryTalk Security) and keep firmware current.
- Newer platforms support **CIP Security** (TLS/DTLS-based authentication and encryption for EtherNet/IP) on selected devices and firmware [availability varies by device and release].
- Follow **IEC 62443** guidance and vendor hardening documents.

### Summary

**Conclusion**

The Allen-Bradley family is organized around the Logix architecture (ControlLogix, CompactLogix, GuardLogix) for tag-based, scalable control in Studio 5000, with Micro800 as the entry-level option and a large legacy base of PLC-5, SLC 500, and MicroLogix systems. Around the controllers sit a modular I/O portfolio, EtherNet/IP as the dominant network, PanelView and FactoryTalk HMI products, PowerFlex and Kinetix drives, and integrated CIP Safety. Platform selection depends on I/O count, performance, motion, safety, and lifecycle considerations, and must be validated against current compatibility and lifecycle data.

**Related Topics**

- Studio 5000 Logix Designer environment and project structure
- Logix tag database, data types, and scope
- Tasks, programs, and routines scheduling
- Add-On Instructions and User-Defined Types
- EtherNet/IP and CIP: implicit versus explicit messaging, RPI tuning
- 1756 chassis I/O versus 5069 Compact 5000 I/O configuration
- Connected Components Workbench and Micro800 programming
- GuardLogix safety programming and CIP Safety
- Integrated motion with Kinetix and CIP Motion
- Migrating PLC-5, SLC 500, and MicroLogix to Logix
- FactoryTalk View and PanelView integration
- Controller security and CIP Security
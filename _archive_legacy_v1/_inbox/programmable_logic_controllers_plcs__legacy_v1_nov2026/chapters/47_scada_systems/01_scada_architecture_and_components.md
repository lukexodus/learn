## SCADA Architecture and Components


### Overview

**SCADA (Supervisory Control and Data Acquisition)** is a class of industrial control system architecture that gathers data from geographically distributed or plant-wide field devices, presents it to operators through a central or distributed supervisory layer, records it for analysis, and allows supervisory commands to be sent back to the process. SCADA typically supervises processes such as water and wastewater networks, oil and gas pipelines, electrical transmission and distribution, rail and transit systems, and large manufacturing or utility facilities.

**SCADA architecture** is the arrangement of the components (field instruments, remote terminal units, controllers, communication networks, servers, databases, operator clients, and enterprise interfaces) and the data flows between them. **SCADA components** are the individual functional elements within that arrangement.

Several related terms are used throughout this reference:

- **Field device**: a sensor or actuator that interacts directly with the process (transmitters, switches, valves, drives).
- **PLC (Programmable Logic Controller)**: a ruggedized controller that executes control logic in a repeating scan cycle.
- **RTU (Remote Terminal Unit)**: a field device, often at a remote site, that collects I/O, may execute local logic, and communicates with a master station, frequently over wide-area links and with support for event buffering and time-stamping.
- **IED (Intelligent Electronic Device)**: a microprocessor-based device (common in electrical systems) such as a protection relay or meter that exposes data and control points over a communication protocol.
- **Master station / SCADA server**: the central software and hardware that polls or receives data from field devices, processes it, and serves it to clients.
- **Front-end processor (FEP) / communications server**: a component that manages protocol drivers and communication channels to field devices.
- **HMI (Human-Machine Interface)**: the operator-facing display and control application.
- **Historian**: a time-series data store optimized for high-volume, timestamped process data.
- **Tag/point**: a named data item (for example, an analog value, a status bit, or a command point).
- **Polling**: the master repeatedly requests data from each device on a schedule.
- **Report by exception (RBE) / unsolicited reporting**: a device sends data only when a value changes beyond a deadband or an event occurs.
- **Sequence of Events (SOE)**: a time-ordered record of discrete state changes with source timestamps.
- **WAN (Wide Area Network)**: a network spanning large distances, such as cellular, radio, satellite, microwave, or leased lines.
- **DMZ (Demilitarized Zone)**: a network segment placed between trust zones to mediate traffic.

**Key Points**

- A SCADA system is a **supervisory** layer. Time-critical control and protection normally execute in local controllers (PLCs, RTUs, or IEDs) so that the process remains safe and stable if communication to the master is lost.
- SCADA data paths pass through several stages (field device, controller/RTU, communication network, front-end, server, historian, clients). The slowest or least reliable stage limits overall performance and availability.
- Architecture choices (centralized, distributed, redundant, or hybrid) are driven by geography, availability requirements, number of points, protocol landscape, and cybersecurity requirements.
- Safety functions must be implemented in safety-rated logic and hardwired protection, independent of the SCADA system.
- Cybersecurity architecture is part of the SCADA architecture, not an afterthought. Guidance appears in ISA/IEC 62443 (security for industrial automation and control systems) and NIST SP 800-82 (operational technology security).
- Product names, supported protocols, redundancy features, and configuration procedures vary by vendor and software version. Verify against the documentation of the platform in use.

### Hierarchical Model of SCADA

SCADA is often described in layers. The Purdue Enterprise Reference Architecture (the Purdue Model) and the ISA-95 functional hierarchy are widely used frameworks for naming the layers, and many sites adapt them.

| Level | Name | Typical Content |
| --- | --- | --- |
| 0 | Process / field devices | Sensors, transmitters, actuators, drives |
| 1 | Basic control | PLCs, RTUs, IEDs, local controllers |
| 2 | Supervisory control | SCADA servers, HMI clients, engineering workstations, historian (local) |
| 3 | Site operations | Site-level historian, MES, batch management, asset management |
| 3.5 | Industrial DMZ | Mediation between operations and enterprise networks |
| 4 and 5 | Enterprise and external | Business systems, enterprise networks, cloud services |

```mermaid
flowchart TD
    L5["Level 4-5: Enterprise and Cloud Services"] --> DMZ["Level 3.5: Industrial DMZ"]
    DMZ --> L3["Level 3: Site Operations: MES, Site Historian"]
    L3 --> L2["Level 2: Supervisory: SCADA Servers, HMI Clients, Engineering Workstation"]
    L2 --> L1["Level 1: Basic Control: PLCs, RTUs, IEDs"]
    L1 --> L0["Level 0: Field Devices: Sensors and Actuators"]
```

**Key Points**

- Layer labels are a communication aid, and real systems blur the boundaries. Cloud and edge computing, IIoT gateways, and remote access add data paths that cross the traditional layers. Each crossing should be an explicit, controlled conduit.
- Network zones and conduits (an ISA/IEC 62443 concept) formalize how traffic is allowed between layers.

### Core Components

#### Field Instrumentation and Actuators

| Element | Role |
| --- | --- |
| Sensors and transmitters | Measure process variables (level, flow, pressure, temperature, quality) |
| Analog signals | Commonly 4–20 mA, 0–10 V, or digital fieldbus values |
| Discrete signals | On/off states such as limit switches and run feedback |
| Actuators | Valves, pumps, motor starters, variable frequency drives |
| Smart/networked instruments | Provide process data plus diagnostics over HART, Modbus, PROFIBUS, PROFINET, EtherNet/IP, FOUNDATION Fieldbus, or other protocols |

#### Controllers: PLCs, RTUs, and IEDs

| Device | Typical Use | Characteristics |
| --- | --- | --- |
| PLC | Plant-wide or process-area control | Deterministic scan, rich I/O and logic capabilities, typically on reliable local networks |
| RTU | Remote or distributed sites (pump stations, wellheads, substations, pipeline valves) | Ruggedized, low-power options, supports wide-area communications, event buffering, time-stamping, and store-and-forward |
| IED | Electrical protection and metering | Protection functions plus data exposure over standardized protocols |
| PAC (Programmable Automation Controller) | Mixed control, data handling, and communication | Often blends PLC and PC-style capabilities |

The distinction between PLC and RTU has narrowed because many modern controllers offer both. The practical difference is the intended environment: RTUs are designed for remote sites, intermittent or low-bandwidth links, and unattended operation.

#### Communication Infrastructure

| Medium | Typical Use | Considerations |
| --- | --- | --- |
| Ethernet (copper or fiber) | Plant networks and substations | High bandwidth, needs managed switches and segmentation |
| Serial (RS-232/RS-485) | Legacy devices and multi-drop buses | Low bandwidth, sequential polling |
| Licensed or unlicensed radio | Remote sites without cable | Line-of-sight, interference, limited bandwidth |
| Cellular (4G/5G, private LTE) | Distributed assets | Variable latency, carrier dependency, needs secure tunnel and device management |
| Satellite | Very remote locations | High latency, usage cost |
| Microwave | Backbone links between sites | Line-of-sight, link budget planning |
| Leased lines or fiber WAN | Dedicated, predictable links | Cost, provisioning time |
| Power-line or other carrier | Niche applications | Limited bandwidth |

#### Front-End Processors and Protocol Drivers

The front-end layer translates between field protocols and the SCADA server's internal data model. It handles channel management, polling schedules, timeouts, retries, quality assignment, and time-stamping.

| Function | Description |
| --- | --- |
| Protocol drivers | Implement protocols such as Modbus, DNP3, IEC 60870-5-104, IEC 61850, OPC UA, and vendor-specific protocols |
| Channel and device management | Define communication paths, addresses, and scan rates |
| Data quality assignment | Attach good, uncertain, or bad quality to each value |
| Time-stamping | Use source time-stamps where the device provides them |
| Communication redundancy | Switch between primary and backup channels |
| Gateway/translation | Present data from one protocol to another system |

#### SCADA Servers (Master Station)

The server layer holds the real-time database, processes alarms and events, executes server-side logic, and serves data to clients.

| Server Role | Function |
| --- | --- |
| Real-time/tag server | Maintains the current value, quality, and timestamp of every point |
| Alarm and event server | Evaluates limits, manages alarm states, and records events |
| Historian/data logging server | Stores time-series data for trends and reports |
| Application/logic server | Runs calculations, scheduled tasks, and automation scripts |
| Communications/front-end server | Hosts protocol drivers |
| Web/mobile gateway server | Serves browser or mobile clients |
| Engineering/configuration server | Holds project definitions and supports controlled changes |

Roles can be combined on one machine in small systems or separated across dedicated servers in large systems.

#### HMI Clients and Operator Workstations

| Client Type | Role |
| --- | --- |
| Operator workstation | Full-featured operating interface in a control room |
| Engineering workstation | Configuration, programming, and diagnostics |
| Supervisor/management client | Overview and reporting access |
| Web/mobile client | Browser or app access, commonly view-only or limited control |
| Video wall/large display | Shared situational awareness in control rooms |
| Remote/vendor client | Controlled and time-limited external support access |

For HMI design principles that apply to these clients, see the topic *Faceplates and Reusable Objects*, which describes parameterized per-device displays, and the topic *Mobile and Web Based HMIs*, which describes browser and mobile clients and their security considerations.

#### Historian and Databases

| Component | Purpose |
| --- | --- |
| Process historian | High-volume time-series storage with compression and fast range queries |
| Relational database | Configuration, recipes, events, work orders, and reports |
| Alarm/event journal | Time-ordered records of alarm and operator events |
| Audit trail store | Tamper-resistant records of user and configuration actions |
| Archive storage | Long-term retention of older data |

For trending and historian design, see the topic *Trends and Historical Charts*.

#### Supporting Infrastructure

| Element | Role |
| --- | --- |
| Time synchronization | NTP, or PTP where tighter accuracy is needed, so timestamps align across devices and servers |
| Directory and identity services | Central user management and authentication |
| Network infrastructure | Managed switches, routers, firewalls, VPN or access gateways |
| Power and environmental systems | UPS, generators, cabinet climate control, surge protection |
| Backup and recovery systems | Backups of projects, configuration, and databases |
| Monitoring and diagnostics | Network, server, and application health supervision |

### Data Flow Through a SCADA System

```mermaid
flowchart LR
    A["Field Device: Sensor or Actuator"] --> B["PLC / RTU / IED: Local I/O and logic"]
    B --> C["Communication Network: LAN or WAN"]
    C --> D["Front-End / Protocol Driver"]
    D --> E["SCADA Server: Real-time database, alarms, logic"]
    E --> F["HMI Clients"]
    E --> G["Historian"]
    E --> H["Enterprise / MES Interface via DMZ"]
    F -->|"Operator commands"| E
    E -->|"Command request"| D
    D --> C
    C --> B
    B --> A
```

| Stage | Data Handled | Key Concern |
| --- | --- | --- |
| Acquisition | Raw I/O values, status, diagnostics | Accuracy, scaling, sampling |
| Local processing | Scaling, alarming, local control, buffering | Deterministic behavior and local autonomy |
| Transport | Protocol messages over LAN/WAN | Latency, bandwidth, reliability, security |
| Front-end | Decoded points with quality and timestamp | Timeouts, retries, channel failover |
| Server processing | Alarms, calculations, tag updates | Throughput and consistency |
| Presentation | Displays, alarms, trends | Usability and clarity |
| Storage | Historian and event records | Retention, integrity, retrieval |
| Command path | Operator requests back to the field | Authorization, validation, confirmation |

### Polling and Report-by-Exception

How the master obtains data strongly affects bandwidth, latency, and scalability.

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Cyclic polling | Master queries each device in turn at a fixed interval | Simple, predictable, easy to diagnose | Wastes bandwidth on unchanged data, and scan time grows with device count |
| Report by exception | Device sends data when values change beyond a deadband or events occur | Efficient bandwidth use, fast event notification | Needs device support, integrity polls to recover from missed messages |
| Unsolicited response | Device initiates messages (for example, in DNP3) | Low latency for events | Needs careful configuration to avoid collisions on shared media |
| Hybrid (integrity poll plus exceptions) | Periodic full poll combined with event reports | Balanced, resilient | More configuration |
| Store-and-forward | Remote device buffers data during communication loss and sends later | Prevents data loss in intermittent links | Requires buffer capacity and timestamped data |

**Polling cycle estimate.** For a serial multi-drop or radio network polled sequentially, the time to complete one full cycle is approximately:

$$T_{cycle} = \sum_{i=1}^{N} \left( t_{req,i} + t_{resp,i} + t_{turn,i} \right)$$

where $N$ is the number of devices, $t_{req,i}$ is the request transmission time, $t_{resp,i}$ is the response transmission time, and $t_{turn,i}$ is the turnaround and processing delay for device $i$. For example, 40 devices with an average total exchange time of 0.35 s each yield:

$$T_{cycle} = 40 \times 0.35 = 14 \text{ s}$$

A value that changes faster than 14 s cannot be reliably tracked by polling alone, which is a reason to use report by exception for fast events. Real timing also includes retries and timeouts [Inference: actual cycle times depend on protocol, link speed, and error rate].

**Message transmission time.** For a message of $L$ bits on a link of rate $R$ bits per second, the serialization delay is:

$$t_{tx} = \frac{L}{R}$$

For example, a 100-byte (800-bit) message at 9600 bit/s takes $800/9600 \approx 0.083$ s, before protocol and turnaround overhead.

### Common SCADA Protocols

| Protocol | Typical Domain | Characteristics |
| --- | --- | --- |
| Modbus (RTU/ASCII/TCP) | General industrial, simple devices | Register-based, simple, no built-in security or timestamps |
| DNP3 | Water, electric utilities, pipelines | Supports event buffering, time-stamped events, unsolicited reporting, and optional secure authentication |
| IEC 60870-5-101/104 | Electric power and utilities | Serial (101) and TCP/IP (104) variants with timestamped events |
| IEC 61850 | Substation automation | Object-oriented model, with fast peer messaging (GOOSE) and client/server (MMS) |
| OPC UA | Cross-vendor integration | Secure, with an information model and subscriptions, and platform-independent |
| OPC Classic (DA/HDA/AE) | Legacy integration | COM/DCOM-based, harder to secure, often replaced by OPC UA |
| EtherNet/IP and CIP | Rockwell and ODVA ecosystems | Producer/consumer and explicit messaging |
| PROFINET and PROFIBUS | Siemens and PI ecosystems | Real-time fieldbus and Ethernet |
| MQTT (including Sparkplug) | IIoT and edge-to-cloud | Lightweight publish/subscribe, with Sparkplug defining payload and state conventions |
| BACnet | Building automation | Building-oriented object model |

**Key Points**

- Many legacy protocols (for example, basic Modbus) provide **no authentication or encryption**. Compensate with network segmentation, secure gateways, VPN tunnels, and protocol-aware firewalls, or use a secured protocol option where available.
- Protocols that carry **source timestamps and event buffering** (DNP3, IEC 60870-5, IEC 61850) support accurate sequence-of-events analysis, which polling-only protocols cannot provide.
- Protocol choice must consider what the field devices support, because gateways add cost, latency, and a failure point.

### Architectural Patterns

#### Monolithic (Centralized) Architecture

A single master station connects to all field devices.

| Characteristic | Detail |
| --- | --- |
| Structure | One central server and operator clients, with all field communication converging on the master |
| Strengths | Simple, easy to manage |
| Limitations | Single point of failure, scalability limits, and heavy WAN dependency |

#### Distributed Architecture

Functions are spread across multiple servers or sites, often by area, process unit, or function.

| Characteristic | Detail |
| --- | --- |
| Structure | Local servers at sites coordinate with each other and with a central supervisory level |
| Strengths | Local autonomy, reduced WAN dependency, scalable |
| Limitations | More complex configuration, data consistency and synchronization considerations |

#### Networked and Multi-Tier Architecture

Multiple SCADA systems or tiers (site, regional, corporate) exchange data through standardized interfaces. Site systems keep control local while upper tiers aggregate data for broader oversight.

#### Client-Server

Servers hold data and logic while thin or thick clients display and interact. This is the dominant pattern in modern SCADA and enables many clients without additional field traffic.

#### IIoT and Edge-Enabled (Cloud-Integrated) Architecture

Edge gateways collect data at the site and publish it to cloud or enterprise platforms for analytics, dashboards, and remote visibility, often using MQTT or OPC UA.

| Characteristic | Detail |
| --- | --- |
| Strengths | Scalable analytics, centralized visibility, flexible deployment |
| Limitations | Expanded attack surface, dependence on external connectivity, and data governance questions |
| Design rule | Treat cloud connectivity as a controlled, outbound-oriented conduit with strong authentication, and keep control authority local |

```mermaid
flowchart TD
    subgraph Remote["Remote Sites"]
        R1["RTU / PLC Site A"]
        R2["RTU / PLC Site B"]
        R3["RTU / PLC Site C"]
    end
    subgraph WAN["Communication Network"]
        W["Radio / Cellular / Fiber WAN with secure tunnels"]
    end
    subgraph Control["Control Center"]
        FE["Front-End / Protocol Servers"]
        SV1["Primary SCADA Server"]
        SV2["Standby SCADA Server"]
        HI["Historian"]
        OP["Operator Workstations"]
    end
    subgraph DMZZ["Industrial DMZ"]
        GW["Data Gateway / Reverse Proxy"]
    end
    EN["Enterprise / Cloud"]
    R1 --> W
    R2 --> W
    R3 --> W
    W --> FE
    FE --> SV1
    FE --> SV2
    SV1 <--> SV2
    SV1 --> HI
    SV1 --> OP
    SV1 --> GW
    GW --> EN
```

### Redundancy and High Availability

Availability needs vary. Critical infrastructure often requires continued operation through single failures.

| Element | Redundancy Approach | Considerations |
| --- | --- | --- |
| SCADA servers | Hot standby, warm standby, or active-active pairs | Failover time, state synchronization, and avoiding split-brain conditions |
| Front-end/communication servers | Redundant units with automatic channel switching | Both must reach all devices, or failover must re-route |
| Networks | Ring topologies (for example, RSTP) or parallel networks (PRP/HSR where appropriate) | Verify failover time against the requirement |
| WAN links | Primary plus backup (for example, fiber with cellular backup) | Backup path security and bandwidth |
| Controllers/RTUs | Redundant CPUs or dual communication paths | Switchover behavior depends on the platform |
| Historian | Redundant collectors, store-and-forward, replicated databases | Avoid duplicate or missing data after failover |
| Power | UPS, generators, dual feeds | Runtime, maintenance, and testing |
| Control center | Backup control center at a separate location | Data replication, switchover procedure, and periodic testing |

**Availability calculation.** For a component with mean time between failures $MTBF$ and mean time to repair $MTTR$, steady-state availability is:

$$A = \frac{MTBF}{MTBF + MTTR}$$

For example, $MTBF = 8760$ h (about one year) and $MTTR = 4$ h give $A = 8760 / 8764 \approx 0.99954$, or about 99.954%. For two independent redundant components (either one sufficient), the combined availability is:

$$A_{sys} = 1 - (1 - A)^2$$

With $A = 0.99954$, $A_{sys} = 1 - (0.00046)^2 \approx 0.9999998$. This idealized result assumes independent failures and perfect failover, and real systems fall short because of common-cause failures, failover faults, and shared dependencies such as power, network, or software defects [Inference: actual availability must be established by analysis and testing].

**Key Points**

- Redundancy must be **tested under failure**, because untested failover is unproven. Include failover and failback in acceptance testing.
- Remote sites should retain **local control autonomy** so that a communication or master-station failure does not stop the process.
- Redundancy adds synchronization traffic and configuration complexity, which should be included in performance and security design.

### Local Autonomy and Fail-Safe Behavior

| Principle | Implementation |
| --- | --- |
| Local control continues without the master | Control logic and protective interlocks run in the PLC or RTU |
| Defined behavior on communication loss | Specify whether outputs hold, go to a safe state, or switch to a local mode |
| Watchdog and heartbeat supervision | Detect loss of the master or of the controller by monitoring a changing counter |
| Local manual operation | Provide local operator controls where required for emergency operation |
| Data buffering | Store events and values locally during outages and forward later |

**Example: Communication Watchdog in a Remote Controller (IEC 61131-3 Structured Text)**

The controller supervises a heartbeat counter written by the master and takes a defined fallback action if it stops changing. The fallback shown is illustrative, and the correct behavior is determined by process and safety requirements.

```iecst
FUNCTION_BLOCK FB_MasterWatchdog
VAR_INPUT
    iMasterBeat : UINT;     // counter incremented by the SCADA master at a fixed interval
    iTimeout    : TIME;     // maximum allowed time without a change
END_VAR
VAR_OUTPUT
    qMasterOk   : BOOL;     // TRUE while the master heartbeat is changing
    qLocalMode  : BOOL;     // TRUE when the controller should use its local fallback logic
END_VAR
VAR
    uLast       : UINT;
    xChanged    : BOOL;
    tWatch      : TON;
END_VAR

xChanged := (iMasterBeat <> uLast);
uLast    := iMasterBeat;

// Timer runs only while no change is detected
tWatch(IN := NOT xChanged, PT := iTimeout);

qMasterOk  := NOT tWatch.Q;
qLocalMode := tWatch.Q;     // fall back to local autonomous logic on timeout
```

**Output**

If the master stops updating its heartbeat for longer than `iTimeout`, `qMasterOk` becomes FALSE and `qLocalMode` becomes TRUE, so local logic can take the documented fallback action. As written, the timer resets whenever a change is seen. The heartbeat is a diagnostic and availability mechanism and not a safety function.

### Tag and Data Model

A well-structured tag model underpins every other SCADA function.

| Attribute | Description |
| --- | --- |
| Name and hierarchy | A consistent naming convention reflecting site, area, equipment, and signal (for example, `Site1.Area2.P101.Sts.Running`) |
| Data type | Boolean, integer, real, string, or structured |
| Engineering units and range | Units, minimum, and maximum for scaling and validation |
| Source address | Device, protocol address, and data type mapping |
| Scan class / reporting mode | Poll rate or exception settings |
| Alarm configuration | Limits, priorities, deadbands, delays |
| Logging configuration | Historian interval, deadband, compression |
| Quality and timestamp | Attached to each value at acquisition |
| Security | Read and write permissions per role |
| Description and metadata | Plain-language description, asset reference |

**Structured tags (user-defined types)** group related members of a device (commands, status, configuration, values) so one definition is reused for many instances. This mirrors the PLC data type and simplifies HMI binding, as described in the topic *Faceplates and Reusable Objects*.

**Example: Scaling Check for an Analog Point**

A linear analog input is converted to engineering units by:

$$x = x_{min} + \frac{I - I_{min}}{I_{max} - I_{min}} \times (x_{max} - x_{min})$$

For a 4–20 mA level transmitter spanning 0–5 m, an input of 8 mA gives $x = 0 + \frac{8 - 4}{20 - 4} \times 5 = 1.25$ m. A reading below about 4 mA (for example, 3.6 mA) is commonly treated as a wire-break or fault condition, with the exact threshold defined by the instrument and project standard.

### Alarms, Events, and Operator Interaction

Alarm handling is one of the most operationally important SCADA functions.

| Function | Description |
| --- | --- |
| Alarm detection | Limit, state-change, and rate-of-change alarms, ideally evaluated near the source with timestamps |
| Alarm presentation | Banner, summary, history, and indicators on process graphics |
| Acknowledgment and shelving | Controlled operator actions with logging |
| Event logging | Operator actions, system events, and communication status |
| Notification | Pagers, SMS, email, or mobile push for on-call staff, with escalation |
| Alarm analysis | Rates, top contributors, and stale alarm reporting |

For alarm states, priorities, and display components, see the topic *Alarm Displays on HMI*. Alarm management practice is guided by ANSI/ISA-18.2 and IEC 62682, with performance benchmarks from EEMUA 191.

### Command and Control Path

Operator commands travel from the HMI through the server and communication layers to the field controller. Each stage should authenticate, authorize, validate, and log.

```mermaid
sequenceDiagram
    participant Op as Operator
    participant HMI as HMI Client
    participant SRV as SCADA Server
    participant FE as Front-End
    participant RTU as RTU / PLC
    Op->>HMI: Request command (confirm)
    HMI->>SRV: Command with authenticated user
    SRV->>SRV: Check role, area, state, and limits
    SRV->>FE: Forward command request
    FE->>RTU: Protocol write (select / operate as applicable)
    RTU->>RTU: Evaluate permissives, interlocks, mode, limits
    RTU-->>FE: Status and execution result
    FE-->>SRV: Updated point values
    SRV-->>HMI: Display actual state, log result
    HMI-->>Op: Confirmation based on feedback
```

| Practice | Rationale |
| --- | --- |
| Show actual device feedback, not the issued command | Prevents false confidence |
| Use request-bit handshakes or select-before-operate | The field controller decides and confirms before acting |
| Enforce limits and permissives in the field controller | Remote clients and other protocols can write too |
| Use confirmation dialogs and reauthentication for high-consequence actions | Reduces accidental or unauthorized operation |
| Limit automatic retries for momentary commands | Repeating a pulse command could repeat a physical action |
| Log user, time, workstation, and result | Supports audit and incident review |

**Select-before-operate (SBO)** is a two-step command pattern (select, then operate) used in some protocols (for example, DNP3 and IEC 60870-5) to confirm that the correct point is armed before the action executes. For the request-bit pattern and controller-side validation, see the topic *Faceplates and Reusable Objects*, and for role design see *User Management and Access Control*.

### Time Synchronization and Sequence of Events

Accurate time is essential for correlating events across devices.

| Source | Characteristic |
| --- | --- |
| Device timestamp (source time) | Reflects when the event occurred at the device, and is preferred for event sequencing |
| Server arrival timestamp | Reflects when the master received the data, which includes network and polling delay |
| Historian timestamp | May use source or arrival time depending on configuration |

Practices:

- Synchronize clocks using NTP, or PTP/IRIG-B/GPS-based sources where tighter accuracy is required (for example, in electric substations).
- Store timestamps in **UTC** and convert for display.
- Document which timestamp each data path records.
- Monitor for clock drift, since an unsynchronized device can scramble event order.

### Security Architecture

SCADA systems are long-lived, often contain legacy components, and are connected to critical processes, so security is a core architectural concern.

```mermaid
flowchart TD
    EXT["Enterprise / Internet / Cloud"] --> FW1["Perimeter Firewall"]
    FW1 --> DMZ["Industrial DMZ: Data gateways, remote access, patch and AV servers"]
    DMZ --> FW2["Industrial Firewall"]
    FW2 --> SUP["Supervisory Zone: SCADA servers, historian, HMI clients"]
    SUP --> FW3["Control Zone Firewall"]
    FW3 --> CTL["Control Zone: PLCs, RTUs, IEDs"]
    REM["Remote Sites over WAN"] --> VPN["VPN / Secure Tunnel Gateway"]
    VPN --> FW3
```

| Control | Purpose |
| --- | --- |
| Zones and conduits | Group assets by function and risk, and restrict traffic between zones (ISA/IEC 62443 concept) |
| Industrial DMZ | No direct path between enterprise and control networks, and all data exchange is mediated |
| Firewalls with allow-listing | Permit only required sources, destinations, and ports and protocols |
| Secure remote access | VPN or zero-trust gateway with multi-factor authentication, session logging, and time-limited vendor access |
| Encrypted and authenticated protocols | Use secured options (for example, OPC UA security modes, TLS-protected links, DNP3 secure authentication) where supported |
| Role-based access control | Individual accounts, least privilege, and separation of duties |
| Hardening and patching | Remove unnecessary services, apply tested patches under change control |
| Application allow-listing and endpoint protection | Restrict software on servers and workstations, adapted to OT constraints |
| Removable media control | Prevents uncontrolled data transfer |
| Logging and monitoring | Centralized logs, network monitoring, and anomaly detection suited to OT protocols |
| Backup and recovery | Protected, tested backups of projects, configurations, and databases |
| Asset inventory | Known list of devices, firmware versions, and network paths |

**Key Points**

- Do not expose SCADA servers or field controllers directly to the internet. Use DMZ-mediated or VPN-based access.
- Cellular and radio links are part of the attack surface and need encryption, authentication, and private addressing where possible.
- For user, role, and audit design, see the topic *User Management and Access Control*.

### Capacity and Sizing

Sizing avoids discovering limits during commissioning.

| Dimension | Considerations |
| --- | --- |
| Point count | Total tags by type (analog, discrete, calculated) and growth allowance |
| Update rates | Fast, normal, and slow scan classes, and exception reporting |
| Client count | Concurrent operator, engineering, and web clients |
| Alarm rates | Normal and peak (flood) event rates |
| Historian load | Logged tags, intervals, compression, and retention |
| Network bandwidth | LAN and WAN utilization with headroom |
| Server resources | CPU, memory, disk, and database performance at peak load |
| Redundancy overhead | Synchronization traffic and failover load |

An upper-bound estimate of the update rate demanded from field sources is:

$$R = \sum_{g=1}^{G} \frac{N_g}{T_g}$$

where $N_g$ is the number of tags in scan group $g$ and $T_g$ is its update period in seconds. For example, 2,000 tags at 2 s, 10,000 tags at 10 s, and 30,000 tags at 60 s give $R = 1000 + 1000 + 500 = 2500$ tag reads per second, which is an upper bound for polling. Exception-based reporting usually transfers less [Inference: depends on protocol and process variability].

Historian storage can be estimated with:

$$S = N_{tags} \times \frac{T_{ret}}{T_s} \times B_{rec}$$

where $T_{ret}$ is the retention period, $T_s$ is the logging interval, and $B_{rec}$ is the bytes per record. For example, 5,000 logged tags at a 10 s interval for 365 days with 24 bytes per record gives $5000 \times \frac{31{,}536{,}000}{10} \times 24 \approx 3.78 \times 10^{11}$ bytes, roughly 378 GB before compression and database overhead. For performance targets and tuning practices, see the topic *HMI Performance and Communication Optimization*.

### Typical Industry Architectures

| Industry | Typical Architecture Features |
| --- | --- |
| Water and wastewater | Many remote pump stations, reservoirs, and treatment plants, with radio or cellular links to a central SCADA, RTUs or PLCs with local control, DNP3 or Modbus, and store-and-forward |
| Oil and gas pipelines | Long-distance links (satellite, microwave, cellular), flow computers and RTUs, leak detection integration, and strict timing for custody transfer data |
| Electric power (transmission and distribution) | IEC 61850 and DNP3 or IEC 60870-5-104, protection IEDs, precise time synchronization, and strong regulatory security requirements |
| Manufacturing and process plants | Plant-wide Ethernet, PLC/DCS integration, MES connection through a DMZ, and high operator-client counts |
| Transportation (rail, tunnels, traffic) | Distributed field equipment, strict availability, integration with video and communications systems |
| Building and facility management | BACnet or Modbus devices, web-based clients, integration with energy management |

### Example: Water Utility SCADA Design

**Situation:** a water utility supervises 60 remote pump stations and reservoirs and 3 treatment plants from a central control room.

1. **Field level:** each remote site has a PLC or RTU with local control, run-fail logic, and level-based start/stop, so pumping continues if communication is lost.
2. **Communications:** primary private cellular APN with encrypted tunnels, plus licensed radio at critical stations as a backup path.
3. **Protocols:** DNP3 with report by exception and periodic integrity polls, source-timestamped events, and store-and-forward at the RTU.
4. **Control center:** redundant SCADA servers (hot standby), redundant front-end servers, a historian pair, and operator workstations. All servers synchronized with a local NTP source.
5. **Local autonomy:** each station has a communication watchdog and a defined fallback behavior (hold last safe state or run local logic), documented in the functional specification.
6. **Alarm design:** alarm detection at the RTU with timestamps, priorities from an alarm rationalization, and an on-call notification system with escalation.
7. **Security:** zones for control center, communication gateways, and remote sites, an industrial DMZ for the enterprise and reporting interface, MFA for remote access, and a vendor access procedure with time-limited accounts.
8. **Tag model:** structured tags per pump and per site, with consistent naming and standardized faceplates.
9. **Disaster recovery:** a backup control center with replicated historian data, and a documented and periodically tested switchover procedure.
10. **Acceptance:** FAT and SAT include failover tests, communication-loss tests, alarm flood tests, and security tests, with results recorded.

### Design Workflow

```mermaid
flowchart TD
    A["Define requirements: functions, availability, geography, regulations"] --> B["Inventory field devices, protocols, and I/O"]
    B --> C["Select architecture pattern and redundancy level"]
    C --> D["Design communications and network zones"]
    D --> E["Design tag model, alarms, and historian"]
    E --> F["Design security: DMZ, access, hardening, monitoring"]
    F --> G["Size servers, network, and storage"]
    G --> H["Define local autonomy and failure behavior"]
    H --> I["Test: FAT, failover, security, performance"]
    I --> J["Commission, document, train, and maintain"]
    J --> A
```

### Testing and Validation

| Test Case | Expected Result |
| --- | --- |
| Point-to-point (I/O) checks | Every field signal reads and scales correctly at the HMI |
| Command checks | Each command reaches the intended device, the controller decides, and feedback matches |
| Communication loss | Affected points show bad quality, a communication alarm is raised, and local control continues |
| Store-and-forward | Data buffered during an outage appears in history with correct timestamps |
| Server failover and failback | Failover time meets the requirement, clients reconnect, and no data is lost or duplicated |
| Network or link failover | Backup path activates and the system behaves as designed |
| Alarm tests | Alarm detection, acknowledgment, shelving, and notification work end to end |
| Alarm flood | Display remains responsive, and highest priorities stay visible |
| Time synchronization | Events from different devices are correctly ordered |
| Security tests | Role enforcement, firewall rules, and remote access controls are verified, including bypass attempts |
| Capacity and soak test | Performance is stable at maximum planned load over extended operation |
| Backup and restore | Projects, configuration, and databases restore correctly |
| Disaster recovery drill | Backup control center takes over within the target |
| Default credentials | None remain active after commissioning |

Test on the deployed architecture (controllers, networks, servers, clients, WAN links), because behavior can differ from a single-station development environment. For the general testing process and operator training, see the topic *HMI Testing and Operator Training*.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Relying on the master for time-critical control | Process affected by communication or server failure | Keep control and protection in local controllers |
| Single points of failure (server, link, power, gateway) | Total loss of supervision | Redundancy analysis and tested failover |
| Flat network with no segmentation | Easy lateral movement for attackers | Zones, conduits, firewalls, and DMZ |
| Unauthenticated legacy protocols exposed on WAN links | Spoofed or altered data and commands | Secure tunnels, gateways, and protocol-aware firewalls |
| Pure polling over slow links | Stale data and long cycle times | Report by exception with integrity polls |
| No source timestamps | Unreliable event sequencing | Use protocols and devices with source time-stamping, and synchronize clocks |
| Inconsistent tag naming | Confusion and engineering errors | Naming standard and structured tags |
| Ignoring data quality | Operators trust stale or bad values | Quality propagation and visible indicators |
| Unmanaged remote vendor access | Uncontrolled exposure | Gateway, MFA, time-limited accounts, and logging |
| Untested failover and recovery | Failure during a real incident | Scheduled failover and disaster recovery tests |
| Inadequate capacity planning | Slow performance as the system grows | Sizing with growth margin and monitoring |
| Unpatched, unmonitored systems | Known vulnerabilities and undetected compromise | Patch management, asset inventory, and monitoring |
| Treating cloud integration as an unrestricted link | Expanded attack surface | Controlled conduits and keep control authority local |
| Undocumented architecture | Hard to maintain and secure | Current diagrams, tag lists, and configuration records |
| Safety functions implemented only in SCADA | Unsafe during communication or server failure | Safety-rated logic and hardwired protection |

### Documentation Checklist for SCADA Architecture

- Requirements specification (functions, availability, performance, regulatory)
- System architecture diagrams (logical, network, zones and conduits)
- Asset inventory (devices, firmware, software versions, IP addressing)
- Protocol and communication design (channels, scan classes, timeouts, redundancy)
- Tag database and naming standard, with structured type definitions
- Alarm philosophy, rationalized alarm list, and notification design
- Historian configuration, retention, and storage sizing
- Redundancy and failover design, including switchover procedures
- Local autonomy and fail-safe behavior specification
- Security design (zones, firewall rules, remote access, accounts, patching, monitoring)
- Time synchronization design
- Capacity and performance calculations
- Backup, restore, and disaster recovery procedures
- Test plans, records, and acceptance results
- Change history and configuration management records

**Conclusion**

A SCADA system is an assembly of field devices, controllers and RTUs, communication networks, front-end drivers, servers, historians, and operator clients, organized in layers so that local controllers keep the process safe and stable while the supervisory layer provides visibility, alarming, data collection, and remote command. Sound architecture matches the pattern (centralized, distributed, multi-tier, or edge-enabled) to geography and availability needs, chooses protocols and polling strategies suited to the links, preserves data quality and source timestamps, and defines local autonomy for communication or master failures. Redundancy, capacity sizing, and a security architecture based on zones, conduits, and an industrial DMZ must be designed in from the start, validated by failover, security, and load testing on the deployed system, and maintained through documentation, patching, monitoring, and periodic review.

**Related Topics**

- Purdue Model and ISA-95 functional hierarchy
- ISA/IEC 62443 zones, conduits, and security levels
- DNP3 protocol operation and secure authentication
- IEC 60870-5-104 and IEC 61850 for power systems
- OPC UA information modeling and security
- RTU and PLC selection for remote sites
- Radio, cellular, and satellite telemetry design
- SCADA redundancy and disaster recovery design
- Industrial DMZ and secure remote access design
- Time synchronization (NTP, PTP, IRIG-B, GPS)
- Historian design and edge-to-cloud data integration
- SCADA alarm management and notification systems
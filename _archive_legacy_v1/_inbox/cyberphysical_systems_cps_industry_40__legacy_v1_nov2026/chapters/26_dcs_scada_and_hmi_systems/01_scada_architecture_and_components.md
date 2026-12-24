## SCADA Architecture and Components


### Overview

**Supervisory Control and Data Acquisition (SCADA)** is a class of industrial control system (ICS) architecture that provides centralized monitoring, data acquisition, alarming, historical logging, and supervisory control of geographically distributed or plant-wide processes. SCADA sits above the real-time control layer (PLCs, RTUs, DCS controllers, intelligent electronic devices) and below enterprise systems (MES, ERP, analytics platforms). In Cyber-Physical Systems (CPS) and Industry 4.0 contexts, SCADA is the principal bridge between physical processes (sensors and actuators) and digital services (historians, cloud analytics, digital twins).

Core functions:

- **Data acquisition:** polling or subscribing to field devices for process values, status, and diagnostics.
- **Supervisory control:** issuing setpoints, mode changes, and discrete commands (start/stop, open/close) to lower-level controllers. Closed-loop, millisecond-scale control stays in the field controllers.
- **Human supervision:** presenting process state through Human-Machine Interface (HMI) graphics, trends, and alarm lists.
- **Alarm and event management:** detecting abnormal conditions, prioritizing them, and recording operator actions.
- **Historical archiving:** storing time-series data for compliance, troubleshooting, and optimization.
- **Integration:** exposing data northbound to MES, ERP, cloud, and analytics through standard interfaces such as OPC UA, MQTT, and REST.

### Functional Architecture Layers

SCADA is commonly described using the Purdue Enterprise Reference Architecture (PERA) / ISA-95 functional hierarchy. The Purdue model organizes an industrial enterprise into levels:

| Level | Name | Typical Content |
| --- | --- | --- |
| 0 | Process (Field) | Sensors, actuators, drives, instruments |
| 1 | Basic Control | PLCs, RTUs, DCS controllers, protection relays |
| 2 | Area Supervisory Control | SCADA servers, HMI, engineering workstations, alarm servers |
| 3 | Site Operations | Historians, MES, batch management, site-wide servers |
| 3.5 | Industrial DMZ | Firewalls, jump hosts, data diodes, replicated historians |
| 4 | Site Business Planning | ERP, scheduling, enterprise IT |
| 5 | Enterprise / Cloud | Corporate network, cloud services |

SCADA components primarily occupy Levels 1 to 3. Level numbering varies between publications; treat the table as a reference convention rather than a rigid standard.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="760" height="520" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>SCADA Layered Architecture (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">SCADA Layered Architecture (svg_diagram)</text>
<rect x="40" y="44" width="680" height="62" fill="#e8eef9" stroke="#34495e" />
<text x="380" y="68" text-anchor="middle" font-weight="bold">Level 4-5: Enterprise / Cloud</text>
<text x="380" y="90" text-anchor="middle">ERP, Corporate IT, Cloud Analytics, Digital Twin</text>
<rect x="40" y="116" width="680" height="46" fill="#fdecea" stroke="#c0392b" />
<text x="380" y="144" text-anchor="middle" font-weight="bold">Level 3.5: Industrial DMZ (Firewalls, Data Diode, Replicated Historian)</text>
<rect x="40" y="172" width="680" height="82" fill="#eaf7ee" stroke="#27ae60" />
<text x="380" y="194" text-anchor="middle" font-weight="bold">Level 3: Site Operations</text>
<text x="380" y="216" text-anchor="middle">Historian, MES, Batch Manager, Application Servers</text>
<text x="380" y="238" text-anchor="middle">Reporting, Asset Management</text>
<rect x="40" y="264" width="680" height="92" fill="#fff7e0" stroke="#e67e22" />
<text x="380" y="286" text-anchor="middle" font-weight="bold">Level 2: Supervisory (SCADA)</text>
<text x="380" y="308" text-anchor="middle">SCADA Primary / Standby Servers, HMI Clients</text>
<text x="380" y="330" text-anchor="middle">Engineering Workstation, Alarm Server, Communication Front-End</text>
<rect x="40" y="366" width="680" height="62" fill="#f3e8fa" stroke="#8e44ad" />
<text x="380" y="390" text-anchor="middle" font-weight="bold">Level 1: Basic Control</text>
<text x="380" y="412" text-anchor="middle">PLCs, RTUs, IEDs, DCS Controllers</text>
<rect x="40" y="438" width="680" height="62" fill="#eeeeee" stroke="#555" />
<text x="380" y="462" text-anchor="middle" font-weight="bold">Level 0: Process</text>
<text x="380" y="484" text-anchor="middle">Sensors, Transmitters, Valves, Motors, Drives</text>
<line x1="380" y1="428" x2="380" y2="438" stroke="#333" stroke-width="2" />
<line x1="380" y1="356" x2="380" y2="366" stroke="#333" stroke-width="2" />
<line x1="380" y1="254" x2="380" y2="264" stroke="#333" stroke-width="2" />
<line x1="380" y1="162" x2="380" y2="172" stroke="#333" stroke-width="2" />
<line x1="380" y1="106" x2="380" y2="116" stroke="#333" stroke-width="2" />
</svg>

### Core Components

#### 1. Field Instrumentation (Sensors and Actuators)

Field devices are the physical interface to the process.

- **Sensors and transmitters:** measure temperature, pressure, flow, level, vibration, voltage, current, and similar quantities. Signals are typically 4-20 mA analog, HART (hybrid analog/digital), or digital fieldbus (PROFIBUS PA, FOUNDATION Fieldbus, IO-Link, PROFINET).
- **Actuators:** control valves, variable frequency drives (VFDs), motor starters, solenoids, and circuit breakers.

Analog scaling follows a linear relationship. For a 4-20 mA transmitter with engineering range $[EU_{min}, EU_{max}]$:

$$EU = EU_{min} + \frac{I - 4}{16}\,(EU_{max} - EU_{min})$$

where $I$ is the loop current in mA.

#### 2. Remote Terminal Units (RTUs)

An **RTU** is a microprocessor-based field device designed for remote, often harsh and low-bandwidth, installations (pipelines, substations, water distribution, wellheads).

- Ruggedized hardware, wide temperature range, low power, battery/solar backup.
- Supports **store-and-forward** and **report-by-exception** to cope with unreliable links.
- Time-stamped event buffering (Sequence of Events, SOE) with local clocks synchronized via GPS or NTP/PTP.
- Communicates via DNP3, IEC 60870-5-101/104, Modbus RTU/TCP over serial, radio, cellular, satellite, or leased lines.

#### 3. Programmable Logic Controllers (PLCs)

A **PLC** executes deterministic scan-cycle logic (IEC 61131-3 languages such as Ladder Diagram, Structured Text, Function Block Diagram) for local control. In SCADA systems PLCs act as field controllers that expose tag data to the SCADA master, typically over Modbus TCP, EtherNet/IP, PROFINET, or OPC UA. The functional boundary between RTU and PLC has narrowed; modern devices often provide both capabilities.

#### 4. Intelligent Electronic Devices (IEDs)

IEDs are protection, metering, and control devices common in power systems (protective relays, power quality meters). They commonly use IEC 61850 (MMS and GOOSE) or DNP3 to report to SCADA.

#### 5. Communication Infrastructure

The communication layer links the SCADA master to field devices. Options:

- **Wired:** Ethernet (copper/fiber), serial RS-232/RS-485, leased lines.
- **Wireless:** licensed/unlicensed radio (VHF/UHF, spread spectrum), cellular (LTE/5G, private networks), satellite, microwave, LoRaWAN for low-rate telemetry.
- **Topologies:** point-to-point, point-to-multipoint (poll/response master-slave), ring (redundant fiber), star, and mesh.

#### 6. Communication Front-End / Front-End Processor (FEP)

The FEP (or protocol gateway/driver layer) handles protocol-specific polling and translation, isolating the SCADA application from device-specific protocols. Responsibilities:

- Scan scheduling (polling cycles, exception polling, integrity polls).
- Protocol translation to the internal tag database.
- Channel failover and quality tagging of data (good, bad, uncertain, stale).
- Time-stamping and SOE processing.

#### 7. SCADA Master Station (SCADA Server)

The **master station** is the central software and hardware platform that executes the supervisory logic.

- **Real-time database (tag database):** in-memory store of point values, quality flags, timestamps, limits, and engineering units.
- **Data acquisition engine:** manages polling and subscriptions.
- **Alarm engine:** evaluates limits and states, applies priorities, suppression, and shelving.
- **Command engine:** validates and routes operator commands, often with select-before-operate (SBO) handshakes.
- **Scripting/calculation engine:** derived tags, totalizers, and supervisory logic.
- **Redundancy manager:** primary/standby or hot-hot server synchronization.

#### 8. Human-Machine Interface (HMI)

The HMI provides operator visualization and interaction.

- **Graphics:** process mimic diagrams, faceplates, trends, and overview displays.
- **Alarm banners and summary lists** with acknowledgment and filtering.
- **Trend viewers** for real-time and historical data.
- **Role-based access** and operator action logging.
- **Delivery modes:** thick client, thin client/terminal server, and HTML5 web clients.

Design guidance for effective operator displays is codified in ISA-101 (HMI) and ISA-18.2 (alarm management); high-performance HMI practice favors muted palettes and reserving color for abnormal conditions.

#### 9. Data Historian

A historian stores time-series process data with high write throughput and compression.

- Typical compression: **deadband** filtering and **swinging door** (or similar) algorithms that store only points deviating beyond tolerance from a projected line.
- Supports interpolation, aggregates (min/max/avg), and retrieval by tag and time range.
- Often replicated to the enterprise zone for analytics without exposing the control network.

For a deadband of $\Delta$, a new sample $x_n$ is archived only if:

$$|x_n - x_{last}| > \Delta$$

where $x_{last}$ is the last archived value.

#### 10. Engineering Workstation (EWS)

The EWS is used to configure tag databases, build graphics, program controllers, manage versions, and download configurations. It carries high privilege and is a high-value security target.

#### 11. Alarm, Event, and Reporting Servers

Dedicated servers (or services) for alarm journals, event logs, shift reports, regulatory compliance reports, and audit trails.

#### 12. Application and Integration Servers

OPC UA servers/gateways, MQTT brokers, SQL databases, and REST/web service interfaces connect SCADA to MES, ERP, CMMS, and cloud platforms.

### Communication Models

**Polling (master/slave):** the master sequentially queries each outstation. Simple and deterministic, but latency scales with the number of stations and channel bandwidth. A rough polling cycle estimate:

$$T_{cycle} \approx \sum_{i=1}^{N} \left( t_{req,i} + t_{turn,i} + t_{resp,i} \right)$$

where $N$ is the number of outstations, $t_{req,i}$ and $t_{resp,i}$ are the request and response transmission times, and $t_{turn,i}$ is the device turnaround time.

**Report by exception (unsolicited response):** outstations report only on change, reducing bandwidth. DNP3 and IEC 60870-5-104 support this, usually combined with periodic integrity polls to resynchronize.

**Publish/subscribe:** MQTT (with Sparkplug B for industrial payload and state semantics) and OPC UA PubSub decouple producers from consumers and scale well for IIoT-style telemetry.

**Client/server:** OPC UA and Modbus TCP use request/response sessions between clients and servers.

### Common Protocols

| Protocol | Typical Domain | Notes |
| --- | --- | --- |
| Modbus RTU/TCP | General industrial | Simple, widely supported, no native security |
| DNP3 | Electric, water, oil and gas | Event buffering, time-stamping; Secure Authentication available |
| IEC 60870-5-101/104 | Electric utilities | 101 serial, 104 over TCP/IP |
| IEC 61850 | Substation automation | MMS, GOOSE, Sampled Values |
| OPC UA | Cross-vendor integration | Information modeling, built-in security |
| MQTT / Sparkplug B | IIoT, cloud telemetry | Lightweight pub/sub |
| EtherNet/IP, PROFINET | Plant-floor control | Controller-to-SCADA tag access |

### SCADA Generations

1. **Monolithic (first generation):** standalone mainframe/minicomputer systems with proprietary networks and no connectivity to other systems.
2. **Distributed (second generation):** functions spread across LAN-connected stations, still largely proprietary protocols.
3. **Networked (third generation):** open architectures, standard protocols, commodity operating systems, WAN connectivity; increased cybersecurity exposure.
4. **IoT/cloud-integrated (fourth generation, commonly cited):** web/cloud interfaces, edge computing, MQTT/OPC UA, containerized services, and analytics integration.

Generation boundaries are an informal industry classification; sources differ in the exact definitions.

### Deployment Architectures

#### Centralized (Single Server)

One SCADA server and a handful of clients. Suitable for small facilities; single point of failure unless made redundant.

#### Redundant (Primary/Standby)

Two servers synchronized via a heartbeat link; the standby takes over on failure. Failover time and data continuity depend on implementation and configuration, so validate through testing.

#### Distributed / Multi-Site

Local SCADA servers at each site feed a central "super-master" or enterprise historian. Local autonomy persists if the WAN fails.

#### Hierarchical (Tiered)

Regional control centers aggregate multiple local stations, common in pipelines, utilities, and water systems.

#### Edge-Enabled / Hybrid Cloud

Edge gateways pre-process and buffer data, publishing to cloud services while retaining local supervisory function. Cloud connectivity is typically unidirectional or tightly mediated through the DMZ.

```mermaid
flowchart TD
    subgraph L0["Level 0 - Process"]
        S1[Sensors]
        A1[Actuators]
    end
    subgraph L1["Level 1 - Basic Control"]
        PLC[PLC]
        RTU[RTU]
        IED[IED]
    end
    subgraph L2["Level 2 - Supervisory"]
        FEP[Communication Front-End]
        SRV1[SCADA Server Primary]
        SRV2[SCADA Server Standby]
        HMI[HMI Clients]
        EWS[Engineering Workstation]
    end
    subgraph L3["Level 3 - Site Operations"]
        HIST[Historian]
        MES[MES]
    end
    DMZ[Industrial DMZ]
    ENT[Enterprise / Cloud]

    S1 --> PLC
    PLC --> A1
    S1 --> RTU
    S1 --> IED
    PLC --> FEP
    RTU --> FEP
    IED --> FEP
    FEP --> SRV1
    FEP --> SRV2
    SRV1 <--> SRV2
    SRV1 --> HMI
    EWS --> SRV1
    SRV1 --> HIST
    HIST --> MES
    HIST --> DMZ
    DMZ --> ENT
```

### Data Flow and Tag Model

SCADA systems organize process data as **tags** (points). A tag generally contains:

- **Name / address:** unique identifier and device register mapping.
- **Value, quality, timestamp (VQT):** the minimum triple for reliable data (OPC defines quality codes such as Good, Bad, Uncertain).
- **Engineering units and range:** scaling and limits.
- **Alarm configuration:** limits (LL, L, H, HH), deadbands, priorities, delays.
- **Archive configuration:** logging rate, deadband, compression.

Typical flow: field signal → controller register → protocol driver/FEP → tag database → (HMI display, alarm engine, historian) → northbound integration.

### Alarm Management Essentials

Alarm philosophy follows ISA-18.2 / IEC 62682 lifecycle concepts:

- **Rationalization:** every alarm should be justified, prioritized, and linked to an operator action.
- **Prioritization:** commonly three or four levels (e.g., critical, major, minor, advisory).
- **Suppression techniques:** state-based suppression, shelving, delay timers, and deadbands to prevent chattering.
- **Performance metrics:** commonly cited targets include a manageable average alarm rate per operator per hour; consult ISA-18.2 and site policy for actual benchmarks, since targets vary by industry and process.

### Redundancy and High Availability

Reliability of redundant configuration with component availability $A$ in a parallel arrangement:

$$A_{sys} = 1 - (1 - A)^n$$

where $n$ is the number of redundant, independent components. This assumes independent failures and perfect switchover, so real-world availability is lower; common-cause failures (shared power, shared network, software bugs) reduce the benefit.

Redundancy can be applied at several points: servers, network paths (ring/PRP/HSR), communication channels to RTUs, power supplies, historians, and controllers.

### Cybersecurity Architecture

SCADA networks were historically isolated ("air-gapped") but are now commonly interconnected, which expands the attack surface. Recommended practices include:

- **Segmentation and zones/conduits** per IEC 62443, using firewalls between Levels 2, 3, 3.5, and 4.
- **Industrial DMZ** for all IT/OT data exchange; avoid direct enterprise-to-control connections.
- **Authentication and authorization:** role-based access control, multi-factor authentication for remote access, and unique accounts.
- **Protocol security:** OPC UA security policies and certificates, DNP3 Secure Authentication, TLS-protected MQTT; legacy protocols such as Modbus lack authentication and should be isolated or protected with gateways.
- **Hardening and patching:** application whitelisting, disabling unused services, and a tested patch process.
- **Monitoring:** passive OT network monitoring and anomaly detection, along with centralized log collection.
- **Backup and recovery:** offline backups of configurations, controller programs, and historian data, with tested restoration procedures.
- **Secure remote access:** jump hosts, VPN with MFA, and session recording.

### Example: Water Distribution SCADA

**Scenario:** A municipal utility monitors 40 remote pumping stations and reservoirs over cellular and radio links.

**Design:**

- **Level 0:** level transmitters (4-20 mA), flow meters, pump motors with VFDs.
- **Level 1:** a PLC/RTU at each station performs local pump sequencing and protection (high-level, low-suction pressure). Local control continues if communications drop.
- **Communications:** private LTE APN or licensed radio; DNP3 over TCP with unsolicited responses enabled, plus an integrity poll every 15 minutes.
- **Level 2:** redundant SCADA servers at the control center, a front-end processor handling DNP3 channels, and HMI clients for operators.
- **Level 3:** historian archiving flow and pressure; reporting server producing daily regulatory reports.
- **DMZ:** replicated historian providing read-only data to the corporate network.

**Sample tag definition (generic pseudo-configuration):**

```yaml
tag:
  name: PS12.WetWell.Level
  source:
    protocol: dnp3
    outstation: 12
    point_type: analog_input
    index: 4
  scaling:
    raw_min: 4000      # 4 mA, scaled counts
    raw_max: 20000     # 20 mA
    eu_min: 0.0
    eu_max: 6.5
    unit: m
  alarms:
    LL: 0.4
    L: 0.8
    H: 5.2
    HH: 5.9
    deadband: 0.05
    delay_s: 10
    priority:
      LL: critical
      HH: critical
      L: minor
      H: major
  archive:
    deadband: 0.02
    max_interval_s: 300
```

Actual configuration syntax varies by SCADA product; the YAML above illustrates the data a tag definition holds and is not tied to a specific vendor format.

**Example: querying a SCADA-style Modbus TCP point with Python (pymodbus)**

```python
from pymodbus.client import ModbusTcpClient

client = ModbusTcpClient("192.168.10.21", port=502)
client.connect()

# Read 1 holding register (raw 4-20 mA scaled counts)
rr = client.read_holding_registers(address=100, count=1, slave=1)
if not rr.isError():
    raw = rr.registers[0]
    eu_min, eu_max = 0.0, 6.5
    raw_min, raw_max = 4000, 20000
    level_m = eu_min + (raw - raw_min) / (raw_max - raw_min) * (eu_max - eu_min)
    print(f"Wet well level: {level_m:.2f} m")
client.close()
```

**Output (illustrative):**



```
Wet well level: 3.12 m
```

Parameter names in pymodbus (for example `slave` versus `device_id`) differ between library versions; consult the documentation for the installed version.

### Performance and Sizing Considerations

- **Tag count:** drives memory, polling load, and licensing; small systems hold hundreds of tags, large ones hundreds of thousands to millions.
- **Scan rates:** faster scanning increases network and CPU load; use exception-based reporting where the protocol supports it.
- **Bandwidth budgeting:** for a serial or radio channel, estimate frame sizes and polling intervals before committing to a topology.
- **Latency budget:** operator-visible latency includes field sensing, controller scan, communication, FEP processing, tag update, and HMI refresh.
- **Historian write load:** points per second multiplied by retention determines storage; compression typically reduces volume substantially, with the ratio depending on signal behavior [Inference].

### Common Design Pitfalls

- Placing control logic that needs hard real-time response in the SCADA layer instead of the PLC/RTU.
- Flat networks without segmentation between operations, engineering, and enterprise zones.
- Unmanaged alarm floods due to poor rationalization.
- Single points of failure in power, communications, or the historian.
- Inadequate time synchronization, which corrupts SOE and event correlation.
- Weak or shared credentials on engineering workstations and HMIs.
- Treating the vendor default configuration as production-ready.

### Standards and References

- ISA-95 / IEC 62264: enterprise-control system integration.
- ISA-101: HMI design.
- ISA-18.2 / IEC 62682: alarm management.
- IEC 62443: industrial automation and control systems security.
- IEC 61131-3: PLC programming languages.
- IEC 60870-5, IEC 61850, DNP3 (IEEE 1815): telecontrol and substation protocols.
- OPC UA (IEC 62541): unified architecture for interoperability.
- NIST SP 800-82: guide to operational technology security.

### Conclusion

A SCADA system is a layered, protocol-mediated architecture in which field devices and controllers (Levels 0 and 1) provide deterministic control, a supervisory layer (Level 2) aggregates data and offers operator visibility, and site and enterprise layers (Levels 3 and above) deliver historical analysis and business integration. Sound design balances local autonomy, redundancy, bandwidth, and operator ergonomics, while enforcing segmentation and layered security. Behavior and capabilities vary by vendor and product, so validate designs through factory acceptance testing (FAT) and site acceptance testing (SAT).

**Related Topics**

- Distributed Control System (DCS) architecture and comparison with SCADA
- HMI design principles (ISA-101) and high-performance graphics
- DNP3 and IEC 60870-5-104 protocol internals
- OPC UA information modeling and PubSub
- MQTT Sparkplug B for IIoT telemetry
- Alarm rationalization and ISA-18.2 lifecycle
- Historian compression algorithms and data modeling
- IEC 62443 zones, conduits, and security levels
- SCADA redundancy, failover testing, and disaster recovery
- Cloud and edge integration for SCADA data
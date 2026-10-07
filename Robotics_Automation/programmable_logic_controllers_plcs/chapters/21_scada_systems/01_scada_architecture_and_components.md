## SCADA architecture and components


### Overview

Supervisory Control and Data Acquisition (SCADA) is a system architecture for monitoring and supervising geographically distributed or plant-wide industrial processes. A SCADA system gathers data from field devices such as Programmable Logic Controllers (PLCs) and Remote Terminal Units (RTUs), presents it to operators, stores it for analysis, and lets authorized users issue supervisory commands (setpoint changes, start/stop requests, mode changes). Real-time control loops normally stay in the PLC or RTU, while SCADA provides the supervisory layer above them.

| Aspect | Local HMI (machine level) | SCADA (supervisory level) |
| --- | --- | --- |
| Scope | One machine or cell | Multiple areas, plants, or remote sites |
| Typical host | Panel-mount HMI | Servers and operator workstations |
| Data sources | Usually one or few PLCs | Many PLCs, RTUs, IEDs, and third-party systems |
| Data retention | Short local history | Historian with long-term archive |
| Typical extras | Basic alarms and trends | Redundancy, multi-user security, reporting, enterprise integration |

**Key Points**

- SCADA is an architecture, not a single product. It comprises field instrumentation, controllers, communications, servers, client stations, a historian, and supporting infrastructure.
- Control authority remains in the PLC or RTU. A SCADA outage should not stop local control, and protective functions belong in the controller or safety system.
- Terminology, licensing, and features vary by vendor and platform, so confirm capabilities in the product documentation.
- Industrial cybersecurity frameworks such as ISA/IEC 62443 and reference models such as ISA-95 give structure for design and are applied according to site policy and regulation.

### Functional Layers

SCADA architecture is commonly described in layers. The ISA-95/Purdue-style model is a widely used reference. Level numbering and naming vary by author and site.

| Level | Name | Typical equipment | Function |
| --- | --- | --- | --- |
| 0 | Process | Sensors, actuators, drives, instruments | Measure and act on the physical process |
| 1 | Basic control | PLCs, RTUs, safety controllers | Execute control logic and interlocks |
| 2 | Supervisory control | SCADA servers, HMI clients, engineering workstations | Monitor, alarm, command, and configure |
| 3 | Operations management | Historian, MES, batch, reporting servers | Production management and data aggregation |
| 3.5 | Industrial DMZ | Gateways, jump hosts, patch and replication servers | Controlled boundary between OT and IT |
| 4-5 | Enterprise | ERP, business networks, cloud services | Business planning and analytics |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>SCADA layered architecture (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">SCADA Layered Architecture (svg_diagram)</text>
<rect x="150" y="45" width="460" height="45" rx="6" fill="#ececec" stroke="#333" />
<text x="380" y="72" text-anchor="middle">Enterprise: ERP, business network, cloud analytics</text>
<rect x="150" y="105" width="460" height="40" rx="6" fill="#f3dfe9" stroke="#333" />
<text x="380" y="130" text-anchor="middle">Industrial DMZ: gateways, remote access, replication</text>
<rect x="150" y="160" width="460" height="55" rx="6" fill="#fdf1d8" stroke="#333" />
<text x="380" y="183" text-anchor="middle">Operations: historian, MES, reporting</text>
<text x="380" y="201" text-anchor="middle" font-size="11">Level 3</text>
<rect x="150" y="230" width="460" height="55" rx="6" fill="#dff3e3" stroke="#333" />
<text x="380" y="253" text-anchor="middle">Supervisory: SCADA servers, HMI clients, engineering station</text>
<text x="380" y="271" text-anchor="middle" font-size="11">Level 2</text>
<rect x="150" y="300" width="460" height="45" rx="6" fill="#e8eef7" stroke="#333" />
<text x="380" y="328" text-anchor="middle">Control: PLCs, RTUs, safety controllers (Level 1)</text>
<rect x="150" y="360" width="460" height="40" rx="6" fill="#ffffff" stroke="#333" />
<text x="380" y="385" text-anchor="middle">Field: sensors, actuators, drives (Level 0)</text>
<line x1="380" y1="90" x2="380" y2="105" stroke="#333" stroke-width="2" />
<line x1="380" y1="145" x2="380" y2="160" stroke="#333" stroke-width="2" />
<line x1="380" y1="215" x2="380" y2="230" stroke="#333" stroke-width="2" />
<line x1="380" y1="285" x2="380" y2="300" stroke="#333" stroke-width="2" />
<line x1="380" y1="345" x2="380" y2="360" stroke="#333" stroke-width="2" />
</svg>

### Core Components

```mermaid
flowchart LR
    FLD[Field Devices: sensors, actuators] --> PLC[PLCs / RTUs]
    PLC --> COM[Communication Network: Ethernet, serial, radio, cellular, fiber]
    COM --> FEP[Front-End Processor / Driver Layer / OPC Server]
    FEP --> SRV[SCADA Server: tag database, alarm engine, logic]
    SRV --> HIS[(Historian)]
    SRV --> CLI[Operator HMI Clients]
    SRV --> ENG[Engineering Workstation]
    SRV --> DMZ[Industrial DMZ]
    HIS --> DMZ
    DMZ --> ENT[Enterprise / MES / Cloud]
    CLI --> SRV
```

#### 1. Field Instrumentation and Actuators

Sensors (pressure, temperature, level, flow, position) convert physical quantities to electrical signals such as 4-20 mA, or provide digital data over fieldbus or Ethernet. Actuators (valves, drives, motor starters) carry out commands. Smart instruments can also report diagnostics through protocols such as HART or IO-Link, where supported.

#### 2. PLCs, RTUs, and IEDs

| Device | Description | Typical use |
| --- | --- | --- |
| PLC | Rugged controller executing cyclic logic and I/O scanning | Plants, machines, process units |
| RTU | Remote unit optimized for low power, wide-area communication, and store-and-forward | Pipelines, water and wastewater sites, remote wells, substations |
| IED | Intelligent electronic device with embedded protection and metering | Electrical substations |
| DCS controller | Controller within a distributed control system | Large continuous processes |

The boundary between PLC and RTU has blurred, since many modern controllers offer RTU features such as report-by-exception, event buffering, and cellular or radio interfaces. Confirm actual features per model.

#### 3. Communication Infrastructure

| Medium | Typical use | Considerations |
| --- | --- | --- |
| Industrial Ethernet (copper) | Plant and control networks | Distance limits, EMI, segmentation |
| Fiber optic | Long runs, noisy areas, backbones | Immune to EMI, higher installation cost |
| Serial (RS-232/485) | Legacy devices, multi-drop buses | Low bandwidth, polling latency |
| Licensed or unlicensed radio | Remote sites without cable | Line-of-sight, interference, licensing rules vary by country |
| Cellular (LTE/5G) | Distributed remote sites | Carrier dependence, security tunnels required |
| Satellite | Very remote assets | High latency, recurring cost |
| Leased line / MPLS | Utility wide-area networks | Cost, provider dependence |

#### 4. Front-End Processor, Driver Layer, and OPC Servers

The front-end layer speaks the field protocols and converts them to the SCADA server's internal tag model. It may be a built-in driver set, a separate communication server, or an OPC UA server or gateway. Separating it from the main server allows load balancing and isolates protocol quirks.

#### 5. SCADA Server (Master Station)

The server is the runtime heart of the system. It typically provides:

- The **tag database** (real-time data table of all points)
- The **alarm and event engine**
- **Scripting and logic** for calculations and supervisory sequences
- **Command handling** with permission checks and audit logging
- **Client services** that publish screens and data to operator stations
- **Redundancy management** where duplicate servers are used

#### 6. Operator HMI Clients

Workstations, thin clients, or web/mobile clients that display screens, trends, and alarms. Multiple clients can connect to the same server, and roles determine what each user can see or do.

#### 7. Historian

A time-series database that archives tag values, alarms, and events with compression. It supports trending, reports, analysis, and regulatory records. It can be integrated in the SCADA server or run as a separate server.

#### 8. Engineering Workstation

Used to configure the SCADA project, build screens, manage tags, and download configuration. Because it can change the whole system, it should be hardened, access-controlled, and used under change management.

#### 9. Supporting Servers and Services

| Service | Purpose |
| --- | --- |
| Domain/directory services | Central user accounts and group policy |
| Time server (NTP/PTP) | Consistent timestamps across devices |
| Patch and antivirus servers | Controlled updates for OT systems |
| Backup server | Project, database, and configuration backups |
| Remote access gateway | Controlled vendor and engineer access |
| Log and security monitoring | Central collection of events and security logs |

### Data Acquisition Methods

| Method | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Cyclic polling | Master asks each device in turn at fixed intervals | Simple and predictable | Wasted traffic, slow with many devices or slow links |
| Report by exception (RBE) | Device sends data only when it changes beyond a deadband | Efficient on low-bandwidth links | Requires device and protocol support |
| Unsolicited response | Device initiates messages on events | Fast event delivery | Needs master support and collision handling |
| Subscription (for example, OPC UA) | Server sends monitored item changes | Lower load, structured data | Needs server and client support |
| Store-and-forward | Device buffers data during outage and forwards later | No data loss on link failure | Timestamps must come from the device |
| Integrity poll | Periodic full read to resync | Recovers from missed events | Extra traffic |

A rough polling-cycle estimate for a serial or radio network with $N$ devices, each taking $T_i$ seconds per exchange, is:

$$T_{cycle} \approx \sum_{i=1}^{N} T_i$$

With 40 remote sites at 0.5 s each, a full poll takes about 20 s, which limits update rates and motivates report-by-exception. [Inference: real performance also depends on retries, turnaround delays, and link quality.]

**Example** (estimating polling cycle times for a network):

```python
def poll_cycle(devices, t_per_device_s, retry_factor=1.0):
    """Approximate time for one full poll of all devices."""
    return devices * t_per_device_s * retry_factor

for label, n, t in [("Radio network", 40, 0.5), ("Ethernet plant", 40, 0.02)]:
    print(f"{label}: {poll_cycle(n, t):.2f} s per cycle")
```

**Output**

```text
Radio network: 20.00 s per cycle
Ethernet plant: 0.80 s per cycle
```

### Communication Protocols

| Protocol | Typical domain | Notes |
| --- | --- | --- |
| Modbus (RTU/TCP) | General industrial, third-party devices | Simple, widely supported, no built-in security |
| DNP3 | Electric utilities, water | Supports unsolicited responses, event buffering, timestamps; Secure Authentication extension exists |
| IEC 60870-5-104 / 101 | Electric utilities (common outside North America) | Telecontrol protocols with event handling |
| IEC 61850 | Substation automation | Object-oriented data model, fast peer messaging |
| EtherNet/IP | Rockwell and multi-vendor plants | Symbolic tags, CIP-based |
| PROFINET / S7 | Siemens and multi-vendor plants | Common in factory and process automation |
| OPC UA | Multi-vendor integration | Browsable model, security modes, subscriptions |
| MQTT (with Sparkplug) | IIoT and edge-to-cloud | Publish/subscribe, efficient on constrained links |

Protocol choice affects security, bandwidth, and interoperability. Many legacy protocols lack authentication and encryption, so segmentation and secure tunnels are needed.

### SCADA Topologies

| Topology | Description | Typical use | Consideration |
| --- | --- | --- | --- |
| Monolithic (historical) | Single mainframe-style master with proprietary links | Early systems | Little integration, single point of failure |
| Distributed | Multiple servers sharing functions over a LAN | Plants and campuses | Better scalability and resilience |
| Networked | Open protocols, multiple stations, wide-area links | Utilities, pipelines | Depends on network security and design |
| Web / thin client | Browser-based clients, central server | Broad user access | Requires TLS, hardening, and access control |
| Edge and cloud hybrid | Local SCADA plus cloud analytics or remote dashboards | Distributed assets, IIoT | Data flow and security must be designed carefully |

Communication patterns between master and remote sites:

| Pattern | Description |
| --- | --- |
| Point-to-point | Master to one remote device |
| Multi-drop | Master shares a bus with multiple devices |
| Star | Master connects to each site individually |
| Ring | Sites form a loop, allowing an alternate path on failure |
| Mesh / radio repeater | Sites relay data through neighbors |

### Redundancy and High Availability

| Level | Redundancy option |
| --- | --- |
| Server | Primary and standby servers with automatic failover (hot standby) or manual switchover (cold standby) |
| Network | Ring topologies (for example, RSTP or MRP) or parallel networks (for example, PRP) |
| Historian | Mirrored or clustered archives, with store-and-forward from the collectors |
| Communications to remotes | Dual paths such as primary radio plus cellular backup |
| Power | UPS and generator support for servers, switches, and RTUs |
| Controllers | Redundant PLC pairs for critical processes |

Availability of a system with independent parallel redundant units can be estimated as:

$$A_{sys} = 1 - (1 - A)^{n}$$

For two servers each with $A = 0.99$: $A_{sys} = 1 - (0.01)^2 = 0.9999$, or 99.99%. This assumes independent failures, which shared power, shared network, or common software faults can violate, so treat the result as an upper bound. Failover time and behavior vary by product and should be verified by test.

### Alarms, Events, and Historian Integration

- The SCADA alarm engine evaluates limits, states, and calculated conditions, then presents them with priority, acknowledgment, and history. Where possible, generate alarm bits and timestamps in the PLC or RTU so detection does not depend on polling.
- Sequence-of-events (SOE) data uses device timestamps and synchronized clocks to order events across sites.
- The historian stores values with compression (for example, deadband or swinging-door methods) and supports aggregate queries such as average, min, max, and time-weighted average.
- Storage should be sized and retention defined: $S = N_{tags} \times R \times B \times T$, where $R$ is records per tag per day, $B$ is bytes per record, and $T$ is retention in days.

### Security Architecture

| Control | Description |
| --- | --- |
| Zones and conduits | Group assets by function and risk (IEC 62443), and control traffic between zones through defined conduits |
| Industrial DMZ | Place data-sharing servers between OT and IT so no direct sessions cross the boundary |
| Firewalls | Allow only required protocols, ports, and addresses |
| Role-based access and audit | Individual accounts, least privilege, and an attributable audit trail |
| Secure remote access | VPN or gateway with multi-factor authentication and session logging |
| Hardening and patching | Disable unused services, apply tested updates, use application allow-listing |
| Encrypted protocols | Use OPC UA security modes, TLS, and secure protocol variants where supported |
| Monitoring | Central logging, and network monitoring tuned for industrial protocols |
| Backup and recovery | Offline copies and tested restore procedures |

### Design and Deployment Workflow

```mermaid
flowchart TD
    A[Define requirements: sites, tag count, update rates, availability, security] --> B[Select architecture and topology]
    B --> C[Design network, zones, and redundancy]
    C --> D[Select protocols, drivers, and time synchronization]
    D --> E[Size servers, historian storage, and licenses]
    E --> F[Configure tags, alarms, screens, and security roles]
    F --> G[Factory acceptance test with simulated devices]
    G --> H[Install and commission with site acceptance test]
    H --> I[Failure testing: link loss, server failover, restart]
    I --> J[Train operators and hand over documentation]
    J --> K[Operate, monitor, patch, and manage change]
```

### Sizing Considerations

| Factor | Question to answer |
| --- | --- |
| Tag count | How many points are read, written, alarmed, and logged? |
| Update rates | What scan or subscription rate does each signal class need? |
| Client count | How many concurrent operators and remote viewers? |
| Network bandwidth | Can links, especially radio or cellular, carry the traffic with margin? |
| Storage | What retention is needed at what resolution? |
| Availability | Which functions need failover, and what recovery time is acceptable? |
| Growth | How many sites and points will be added, and does licensing allow it? |

Vendors license by tag count, client count, or features, and platform limits differ. Verify capacities in the product documentation and validate with load tests.

### Testing and Commissioning

| Test | Method |
| --- | --- |
| Point-to-point checkout | Verify each field signal from sensor through PLC to SCADA display |
| Communication tests | Confirm reads, writes, and data quality on each link |
| Alarm tests | Trigger alarms and verify priority, text, acknowledgment, and logging |
| Failover tests | Fail a server, network path, and communication link, and measure recovery |
| Data integrity | Compare historian values with the PLC monitor and field instruments |
| Load test | Run with expected clients, tag counts, and event floods |
| Security tests | Verify roles, firewall rules, and remote access controls, under authorization and change control |
| Time synchronization | Confirm consistent timestamps across devices |
| Backup and restore | Restore to a test system and confirm operation |

Testing on live equipment must follow site safety and change-control procedures.

### Common Problems and Troubleshooting

| Symptom | Likely causes | Corrective action |
| --- | --- | --- |
| Stale data from a remote site | Link failure, radio interference, RTU power loss | Check communication status, link quality, and power |
| Slow screen or data updates | Too many tags, slow polling on low-bandwidth links | Use report by exception, scan classes, and subscriptions |
| Events out of order | Unsynchronized clocks, master-assigned timestamps | Use NTP/PTP and device timestamps |
| Server failover does not occur | Misconfigured heartbeat, split network, licensing | Review redundancy configuration and test |
| Historian gaps | Collector offline, no store-and-forward, storage full | Enable buffering, monitor free space, set rollover |
| Duplicate or missing alarms | Alarming defined in both PLC and SCADA | Choose one detection location |
| Unauthorized changes | Shared accounts, broad engineering access | Enforce individual accounts and controlled download rights |
| Client cannot connect | Firewall rule, certificate issue, licensing limit | Check rules, certificates, and client count |
| Wrong values | Data type, byte order, or scaling mismatch | Compare with the PLC monitor and correct mapping |

### Best Practices

1. Keep control and protective logic in the PLC, RTU, or safety system so a SCADA outage does not stop the process.
2. Design the network with segmentation, an industrial DMZ, and least-privilege firewall rules from the start.
3. Choose acquisition methods that match link characteristics, using report by exception and store-and-forward on constrained links.
4. Use PLC or RTU timestamps and synchronized clocks for sequence-critical events.
5. Build in redundancy where availability requirements justify it, and verify failover by test.
6. Standardize tag naming, structured tags, and an object library so projects scale.
7. Use individual accounts, role-based permissions, and an attributable audit trail.
8. Size storage and licensing for growth, and monitor free space and system health.
9. Document architecture, addresses, and configurations, and keep backups under change control.
10. Test failure cases and recovery, not only normal operation.

**Conclusion**

SCADA architecture combines field devices, PLCs and RTUs, communication networks, a driver or front-end layer, servers with tag, alarm, and logic engines, operator clients, a historian, engineering tools, and supporting services, arranged in layers from the process up to the enterprise. Effective designs match acquisition methods and protocols to the communication links, keep control authority in the controllers, add redundancy where availability demands it, and enforce security through segmentation, an industrial DMZ, role-based access, and audit trails. Careful sizing, systematic commissioning, failure testing, and documentation keep the system dependable as it grows.

**Related Topics**

- SCADA communication protocols (Modbus, DNP3, IEC 60870-5-104, IEC 61850)
- OPC UA server and client configuration
- Historian design and time-series data compression
- Remote terminal unit (RTU) configuration and telemetry
- SCADA redundancy and high-availability design
- Industrial DMZ and network segmentation (ISA/IEC 62443)
- Alarm management (ISA-18.2, IEC 62682)
- Sequence of events recording and time synchronization
- Web-based and mobile SCADA clients
- SCADA project lifecycle, testing, and change management
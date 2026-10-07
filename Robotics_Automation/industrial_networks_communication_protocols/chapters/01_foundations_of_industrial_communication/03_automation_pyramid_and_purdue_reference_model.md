## Automation Pyramid and Purdue Reference Model


### Overview

Industrial enterprises are commonly described through hierarchical reference models that partition functions, data flows, and network zones into layers. Two closely related models dominate the vocabulary of industrial communication:

- **Automation Pyramid** (also called the ISA-95 functional hierarchy or automation hierarchy): a functional model that arranges enterprise activities by time scale and abstraction, from physical processes up to business planning.
- **Purdue Enterprise Reference Architecture (PERA) / Purdue Model for Control Hierarchy**: a reference architecture developed at Purdue University in the early 1990s (Theodore Williams and colleagues), later adapted for industrial network segmentation and adopted as the conceptual basis of the ISA-95 (IEC 62264) levels and the zone-and-conduit thinking in ISA/IEC 62443.

Both describe roughly the same stack. The pyramid emphasizes *what functions run where and how fast*; the Purdue model, as used in practice, emphasizes *which systems belong in which network zone and what may communicate with what*.

**Key Points**

- The models are conceptual. Real plants blend levels, skip levels, or flatten them, especially with Industrial Ethernet, cloud services, and IIoT.
- Time scale and determinism requirements relax as you move up: microseconds to milliseconds at the bottom, hours to months at the top.
- Data volume and scope grow as you move up, while real-time criticality shrinks.
- The Purdue model is the most common basis for network segmentation, firewall placement, and the Industrial DMZ (IDMZ).

### Historical Context

```mermaid
timeline
    title Development of Hierarchical Industrial Models
    1989-1992 : Purdue Reference Model for CIM
              : PERA developed at Purdue University
    1995 : ISA-95 effort begins (enterprise-control integration)
    2000 : ANSI/ISA-95 Part 1 published
    2000s : IEC 62264 international adoption of ISA-95
          : Purdue levels adopted for network zoning
    2010s : ISA/IEC 62443 zones and conduits
          : Industrial DMZ becomes standard practice
    2015-present : IIoT, cloud, edge computing challenge strict layering
                 : Industry 4.0 RAMI 4.0 and NAMUR Open Architecture (NOA)
```

[Inference: the dates for the earliest Purdue work are approximate and vary by source; the ISA-95 Part 1 publication year is generally cited as 2000.]

### The Automation Pyramid

#### Classical Layers

The automation pyramid is usually drawn with five layers, sometimes collapsed to four or expanded to six depending on the source.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" font-family="Helvetica, Arial, sans-serif">
<title>Automation Pyramid (svg_diagram)</title>
<rect width="760" height="460" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Automation Pyramid (svg_diagram)</text>
<polygon points="380,50 470,110 290,110" fill="#c0392b" stroke="#ffffff" stroke-width="2" />
<text x="380" y="95" text-anchor="middle" font-size="12" fill="#ffffff" font-weight="bold">ERP</text>
<polygon points="290,110 470,110 530,170 230,170" fill="#e67e22" stroke="#ffffff" stroke-width="2" />
<text x="380" y="146" text-anchor="middle" font-size="13" fill="#ffffff" font-weight="bold">MES</text>
<polygon points="230,170 530,170 590,230 170,230" fill="#f1c40f" stroke="#ffffff" stroke-width="2" />
<text x="380" y="206" text-anchor="middle" font-size="13" fill="#1a1a1a" font-weight="bold">SCADA / HMI</text>
<polygon points="170,230 590,230 650,290 110,290" fill="#27ae60" stroke="#ffffff" stroke-width="2" />
<text x="380" y="266" text-anchor="middle" font-size="13" fill="#ffffff" font-weight="bold">Control (PLC / DCS / RTU)</text>
<polygon points="110,290 650,290 710,350 50,350" fill="#2980b9" stroke="#ffffff" stroke-width="2" />
<text x="380" y="326" text-anchor="middle" font-size="13" fill="#ffffff" font-weight="bold">Field (Sensors / Actuators / Drives)</text>
<text x="740" y="80" text-anchor="end" font-size="11" fill="#444444">Months / weeks</text>
<text x="740" y="140" text-anchor="end" font-size="11" fill="#444444">Hours / shifts</text>
<text x="740" y="200" text-anchor="end" font-size="11" fill="#444444">Seconds / minutes</text>
<text x="740" y="260" text-anchor="end" font-size="11" fill="#444444">ms to seconds</text>
<text x="740" y="320" text-anchor="end" font-size="11" fill="#444444">us to ms</text>
<text x="380" y="395" text-anchor="middle" font-size="12" fill="#444444">Upward: more data scope, longer time scale, lower real-time criticality</text>
<text x="380" y="415" text-anchor="middle" font-size="12" fill="#444444">Downward: tighter determinism, closer to the physical process</text>
</svg>

#### Layer Descriptions

| Layer | Typical Systems | Primary Function | Typical Time Scale | Typical Communication |
| --- | --- | --- | --- | --- |
| Field | Sensors, actuators, drives, valves, remote I/O | Measure and act on the physical process | Microseconds to milliseconds | 4–20 mA, HART, IO-Link, fieldbus, Industrial Ethernet |
| Control | PLC, DCS controllers, RTU, safety controllers | Execute deterministic control logic | Milliseconds to seconds | Fieldbus, PROFINET, EtherNet/IP, EtherCAT, Modbus |
| Supervisory (SCADA/HMI) | SCADA servers, HMIs, historians, engineering stations | Visualize, supervise, alarm, log | Seconds to minutes | OPC UA/DA, Modbus TCP, DNP3, vendor protocols |
| Manufacturing operations (MES) | MES, batch management, quality, maintenance (CMMS) | Schedule, track, and optimize production | Minutes to hours | SQL, OPC UA, web services, message brokers |
| Enterprise (ERP) | ERP, supply chain, finance, business intelligence | Plan resources, orders, inventory, finance | Days to months | Enterprise IT protocols, REST, EDI |

**Key Points**

- Performance requirements invert across the pyramid: determinism dominates the bottom, throughput and interoperability dominate the top.
- Each layer typically exchanges data with its immediate neighbors, not with distant layers.

#### Mapping to ISA-95 Functional Levels

ISA-95 (IEC 62264) defines functional levels numbered 0 to 4:

- **Level 0**: the physical process (equipment being sensed and actuated).
- **Level 1**: sensing and manipulating (sensors, actuators, basic controllers).
- **Level 2**: monitoring and supervisory control (HMI, SCADA, alarms).
- **Level 3**: manufacturing operations management (MES, scheduling, quality).
- **Level 4**: business planning and logistics (ERP).

The ISA-95 model defines time frames for these levels, commonly quoted as: Level 4 in months/weeks/days, Level 3 in days/shifts/hours/minutes/seconds, and Levels 0–2 in seconds and below [Inference: exact wording of the time frames varies among editions of the standard].

### The Purdue Reference Model

#### Origin and Purpose

The Purdue Enterprise Reference Architecture originated as a methodology for computer-integrated manufacturing (CIM). Its practical legacy in industrial cybersecurity is the **Purdue Model for Control Hierarchy**, a level-based network layout that ICS security guidance uses to place assets into zones and constrain traffic between them.

#### Levels

```mermaid
flowchart TD
    subgraph ENT["Enterprise Zone"]
        L5["Level 5: Enterprise Network<br/>Corporate IT, cloud, internet access"]
        L4["Level 4: Site Business Planning and Logistics<br/>ERP, email, site IT services"]
    end
    subgraph DMZ["Industrial DMZ (Level 3.5)"]
        L35["Level 3.5: IDMZ<br/>Patch servers, jump hosts, historian mirrors, proxies"]
    end
    subgraph MFG["Manufacturing / Operations Zone"]
        L3["Level 3: Site Operations<br/>MES, historian, engineering workstations, domain services"]
        L2["Level 2: Area Supervisory Control<br/>HMI, SCADA servers, alarm systems"]
        L1["Level 1: Basic Control<br/>PLC, DCS controllers, RTU, safety controllers"]
        L0["Level 0: Process<br/>Sensors, actuators, drives, instruments"]
    end
    L5 --- L4
    L4 --- L35
    L35 --- L3
    L3 --- L2
    L2 --- L1
    L1 --- L0
```

| Level | Name | Representative Assets | Zone |
| --- | --- | --- | --- |
| 5 | Enterprise network | Corporate IT, cloud services, internet gateway | Enterprise |
| 4 | Site business planning and logistics | ERP, business applications, email, file servers | Enterprise |
| 3.5 | Industrial DMZ | Jump servers, patch and antivirus servers, historian replicas, reverse proxies, remote access gateways | DMZ |
| 3 | Site operations | Production servers, MES, plant historian, engineering workstations, domain controllers | Manufacturing |
| 2 | Area supervisory control | HMIs, SCADA servers, alarm servers, operator consoles | Manufacturing (Cell/Area) |
| 1 | Basic control | PLCs, DCS controllers, RTUs, safety instrumented system (SIS) logic solvers | Manufacturing (Cell/Area) |
| 0 | Process | Sensors, actuators, drives, field instruments | Manufacturing (Cell/Area) |

**Key Points**

- The **Enterprise Zone** covers Levels 4–5 and typically follows standard IT security practice.
- The **Manufacturing Zone** covers Levels 0–3 and is treated as the operational technology (OT) environment with availability and safety as priorities.
- The **Industrial DMZ (Level 3.5)** is a buffer segment placed between IT and OT so that no direct session crosses the boundary; data is brokered through DMZ services.

#### Relationship Between the Pyramid and Purdue Levels

| Automation Pyramid | ISA-95 Level | Purdue Level(s) |
| --- | --- | --- |
| Field | 0 / 1 (sensing) | 0 |
| Control | 1 | 1 |
| Supervisory (SCADA/HMI) | 2 | 2 |
| MES / operations | 3 | 3 (with 3.5 as boundary) |
| ERP / enterprise | 4 | 4 and 5 |

The correspondence is approximate. The pyramid is a functional taxonomy, whereas Purdue levels are frequently treated as network and asset zones.

### Data Flow and Communication Patterns

#### Vertical Communication

Data flows up (measurements, alarms, production counts) and down (setpoints, recipes, schedules, work orders).

**Example: A production order cascading down and results flowing up**

1. ERP (Level 4) releases a production order.
2. MES (Level 3) schedules the order and sends a recipe to supervisory systems.
3. SCADA/HMI (Level 2) downloads parameters and operator setpoints to controllers.
4. PLC (Level 1) executes control logic, reading sensors and driving actuators (Level 0).
5. Counts, quality data, and downtime events flow back up through the same layers to MES and ERP.

#### Horizontal Communication

Peers within a level exchange data: controller-to-controller interlocks (Level 1), redundant SCADA server synchronization (Level 2), and MES-to-MES interfaces across lines (Level 3).

#### Typical Protocols by Level

| Level | Typical Protocols and Interfaces |
| --- | --- |
| 0–1 | 4–20 mA, HART, IO-Link, PROFIBUS, PROFINET, EtherNet/IP, EtherCAT, Modbus |
| 1–2 | EtherNet/IP, PROFINET, Modbus TCP, DNP3, IEC 60870-5-104, IEC 61850, OPC UA |
| 2–3 | OPC UA, OPC DA (legacy), SQL/ODBC, MQTT, historian interfaces |
| 3–4 | Web services (REST/SOAP), message queues, B2MML (ISA-95 XML schema), SQL |
| 4–5 | Standard enterprise IT protocols (HTTPS, SMTP, cloud APIs) |

[Inference: protocol placement is a common pattern, not a rule; many plants mix protocols across levels.]

#### Determinism Versus Throughput

A useful engineering intuition is that permissible latency grows roughly by orders of magnitude per layer. For a control loop with sample time $T_s$, the total loop delay $T_{delay}$ (sensing, communication, computation, actuation) must remain a small fraction of the dominant process time constant $\tau$ to preserve stability margins. A common rule of thumb is:

$$T_{delay} \lesssim \frac{\tau}{10}$$

**Example**

A flow loop with $\tau = 2\ \text{s}$ should keep total loop delay below about $0.2\ \text{s}$. A motion control axis with an effective time constant of $10\ \text{ms}$ needs sub-millisecond communication jitter. A daily production report tolerates delays of minutes, which is why the same network technology cannot serve every layer without segmentation and prioritization.

### Network Segmentation and Security Use

#### Why Purdue Became a Security Reference

Flat networks let a compromise in a corporate IT system propagate to controllers. The Purdue layout gives a vocabulary for constraining that propagation:

- Group assets by function and criticality into zones.
- Restrict traffic to defined conduits.
- Enforce that IT-to-OT communication terminates in the IDMZ rather than crossing directly.

This maps naturally onto **ISA/IEC 62443** concepts:

- **Zone**: a grouping of logical or physical assets sharing common security requirements.
- **Conduit**: a controlled communication path between zones.
- **Security Level (SL)**: a target or achieved level of protection for a zone or conduit.

#### Reference Segmentation Architecture

```mermaid
flowchart LR
    NET["Internet / Cloud"] --> FW1["Enterprise Firewall"]
    FW1 --> ENT["Levels 4-5: Enterprise Zone"]
    ENT --> FW2["IT/OT Firewall (outer)"]
    FW2 --> DMZ["Level 3.5: IDMZ<br/>Jump host, patch server, historian replica"]
    DMZ --> FW3["IT/OT Firewall (inner)"]
    FW3 --> SITE["Level 3: Site Operations"]
    SITE --> FW4["Cell/Area Firewall or Switch ACLs"]
    FW4 --> CELL["Levels 0-2: Cell/Area Zones<br/>HMI, PLC, Field devices"]
```

**Design principles commonly applied:**

1. **No direct IT-to-OT sessions**: terminate connections in the IDMZ, then initiate a separate session inward.
2. **Deny by default**: only explicitly required protocols and endpoints are permitted through each conduit.
3. **Brokered data exchange**: replicate historian data or use proxies in the IDMZ so enterprise users query the replica, not live control systems.
4. **Controlled remote access**: route vendor and remote access through a jump host with multi-factor authentication and session logging.
5. **Segment cells**: separate production cells so a fault or compromise in one does not propagate to others.
6. **Preserve safety**: keep safety instrumented systems (SIS) on isolated or highly restricted segments.

**Example: Firewall rule set for a historian replication conduit (conceptual)**

```plaintext
ALLOW  Site-Historian (L3)  ->  IDMZ-Historian-Replica : TCP 443   (HTTPS replication)
ALLOW  Enterprise-BI  (L4)  ->  IDMZ-Historian-Replica : TCP 443   (read queries)
DENY   Enterprise (L4/L5)   ->  Site-Historian (L3)    : ANY
DENY   Enterprise (L4/L5)   ->  Controllers (L1)       : ANY
LOG    all DENY events to central SIEM
```

Port numbers and protocols above are illustrative; real rule sets depend on vendor products and site policy.

### Worked Example: Beverage Bottling Plant

Consider a bottling plant with three filling lines.

| Level | Assets in this plant |
| --- | --- |
| 0 | Fill-level sensors, capping torque sensors, pneumatic valves, servo drives |
| 1 | One PLC per line running line control, plus a safety PLC per line |
| 2 | Line HMIs and a plant SCADA server with alarm management |
| 3 | MES tracking batches and downtime, plant historian, engineering workstation, Active Directory |
| 3.5 | Jump host, patch server, historian replica, file transfer proxy |
| 4 | ERP with production orders and inventory, corporate email |
| 5 | Corporate WAN and cloud analytics tenant |

**Data flow for quality reporting:**

1. Sensors (Level 0) report fill volume to the line PLC (Level 1) over PROFINET.
2. The PLC publishes counts and rejects to SCADA (Level 2) via OPC UA.
3. SCADA writes to the plant historian (Level 3).
4. The historian replicates to the IDMZ replica (Level 3.5).
5. Enterprise analytics (Levels 4–5) query only the replica, never the Level 3 historian.

This preserves visibility for the business while keeping enterprise clients out of the manufacturing zone.

### Strengths of the Layered Models

- **Common vocabulary**: engineers, IT staff, and vendors can locate a system with a single level number.
- **Design guidance**: informs network topology, firewall placement, and asset inventory.
- **Risk containment**: supports defense in depth and zone-based security controls.
- **Standards alignment**: maps to ISA-95/IEC 62264 for information exchange and ISA/IEC 62443 for security.
- **Time-scale reasoning**: clarifies why control networks and business networks have different requirements.

### Limitations and Criticisms

| Limitation | Explanation |
| --- | --- |
| Too rigid for modern architectures | Cloud analytics, edge computing, and IIoT sensors often connect across levels rather than through them |
| Assumes strict adjacency | Real data flows frequently bypass intermediate levels, e.g., a smart sensor sending directly to a cloud platform |
| Blurred boundaries | Modern PLCs run OPC UA servers, databases, and web servers, mixing Level 1, 2, and 3 functions |
| Flat networks in practice | Many plants never implemented the segmentation the model implies |
| Not a security control by itself | Drawing levels does not enforce anything; zones must be implemented with firewalls, access control, and monitoring |
| Vertical only | Emphasizes vertical hierarchy and under-represents lifecycle and value-stream dimensions |

### Evolution Beyond the Pyramid

#### Industry 4.0 and RAMI 4.0

The Reference Architectural Model Industrie 4.0 (RAMI 4.0) extends the hierarchy into a three-dimensional model combining **hierarchy levels** (aligned with IEC 62264/61512, extended with *Product* and *Connected World*), **life cycle and value stream** (IEC 62890), and **architecture layers** (asset, integration, communication, information, functional, business).

#### Convergence and Flattening

Technologies such as Time-Sensitive Networking (TSN), OPC UA pub/sub, and edge gateways allow direct connections from field devices to higher-level applications, which erodes the strict hierarchy. The pyramid then functions as a logical model, while physical connectivity becomes more mesh-like.

```mermaid
flowchart TD
    subgraph CLASSIC["Classical strict hierarchy"]
        A4["ERP"] --> A3["MES"] --> A2["SCADA"] --> A1["PLC"] --> A0["Field"]
    end
    subgraph MODERN["Converged architecture"]
        B4["Cloud / ERP / Analytics"]
        BE["Edge Gateway / OPC UA Server"]
        B1["PLC / Smart Devices"]
        B0["Field Devices"]
        B0 --> B1
        B1 --> BE
        B0 -. "OPC UA / MQTT" .-> BE
        BE --> B4
    end
```

#### NAMUR Open Architecture (NOA)

NOA, promoted in the process industry, adds a secondary monitoring and optimization channel parallel to the core automation path. Data from field devices flows through a one-way (data-diode-style) gateway to open IT applications without risking interference with the core control loop.

[Inference: NOA implementations vary; the one-way property is typically described as a design goal and is implemented through vendor-specific mechanisms.]

#### Zero Trust in OT

Zero trust principles (never trust by network position, verify every session, least privilege) are increasingly applied to OT environments as a complement to Purdue-style zoning, rather than a replacement. [Speculation: how thoroughly zero trust replaces perimeter zoning in industrial plants is still being debated and varies by sector.]

### Practical Guidance

**Steps for applying the Purdue model to an existing plant:**

1. **Inventory assets**: enumerate controllers, HMIs, servers, switches, and remote access paths.
2. **Assign levels**: place each asset at the level matching its function, noting mixed-function devices.
3. **Map communication flows**: document which systems talk to which, on what protocols and ports.
4. **Identify boundary crossings**: flag any flow that traverses levels or the IT/OT boundary.
5. **Design the IDMZ**: define which services live in Level 3.5 and how data is brokered.
6. **Define zones and conduits**: group assets with similar risk and criticality, then specify permitted conduits.
7. **Implement controls**: firewalls, managed switches with VLANs and ACLs, and monitoring.
8. **Validate and maintain**: test rules, monitor for policy violations, and revisit after changes.

**Common mistakes:**

- Treating the diagram as the security posture without implementing enforcement.
- Placing historians or MES servers directly reachable from the corporate network.
- Allowing vendor remote access straight into Level 2 or below.
- Ignoring wireless and cellular paths that bypass the hierarchy.
- Overlooking portable media and engineering laptops as cross-level bridges.

### Comparison of the Two Models

| Aspect | Automation Pyramid / ISA-95 | Purdue Model (as used in ICS security) |
| --- | --- | --- |
| Primary focus | Functional hierarchy and information exchange | Network zoning and control hierarchy |
| Main use | Systems integration, MES/ERP interfaces | Segmentation, firewall placement, risk zoning |
| Number of layers | Commonly 4–5 (Levels 0–4) | Levels 0–5 plus 3.5 (IDMZ) |
| Key related standard | ISA-95 / IEC 62264 | ISA/IEC 62443 (zones and conduits) |
| Handling of IT/OT boundary | Implicit between Levels 3 and 4 | Explicit via Level 3.5 IDMZ |
| Typical audience | Automation and manufacturing engineers | Network and cybersecurity engineers |

### Conclusion

The automation pyramid and the Purdue reference model provide a shared hierarchical vocabulary for industrial systems: physical process and field devices at the base, deterministic control above them, supervisory and manufacturing operations layers next, and enterprise planning at the top. The pyramid explains what runs where and at what time scale; the Purdue model, together with the Industrial DMZ and ISA/IEC 62443 zones and conduits, explains how to separate those layers into defensible network zones. Modern architectures built on Industrial Ethernet, TSN, OPC UA, edge computing, and cloud analytics increasingly cut across the strict hierarchy, so the models are best applied as logical reference frameworks that guide segmentation and interface design rather than as literal physical wiring diagrams.

### Related Topics

- ISA-95 / IEC 62264 object models and B2MML
- ISA/IEC 62443 zones, conduits, and security levels
- Industrial DMZ design patterns and remote access architecture
- OPC UA information modeling, security, and Pub/Sub
- SCADA architecture and DNP3 / IEC 60870-5-104 protocols
- MES functions and ISA-88 batch control models
- RAMI 4.0 and Industry 4.0 reference architectures
- NAMUR Open Architecture (NOA)
- Time-Sensitive Networking (TSN) and converged networks
- Network segmentation with VLANs, ACLs, and industrial firewalls
- OT asset discovery and passive network monitoring
- Zero trust architecture in operational technology
- Edge computing and IIoT gateways in industrial plants
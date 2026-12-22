## Purdue Enterprise Reference Architecture

### Overview

The Purdue Enterprise Reference Architecture (PERA) is an enterprise engineering framework developed at Purdue University that describes how the functions of an industrial enterprise, from physical process control to business planning, are organized, integrated, and staffed. In industrial networking and cybersecurity, "the Purdue Model" usually means its functional hierarchy: a layered map of Levels 0 to 5 that classifies assets, assigns them to network zones, and defines which levels should communicate with which.

The model is a reference, not a protocol or a product. It gives engineers a shared vocabulary for:

- Classifying every device, server, and application by function and time-criticality.
- Designing network segmentation (VLANs, subnets, firewalls, DMZs).
- Deciding where protocols such as EtherNet/IP, PROFINET, Modbus TCP, and OPC UA belong.
- Mapping security zones and conduits under ISA/IEC 62443.

**Key Points**

- PERA originated as an enterprise-integration methodology, not as a network security model. The level-based network model is a later adaptation of its functional hierarchy.
- Levels 0 to 4 correspond to the ISA-95 / IEC 62264 functional hierarchy. Level 5 (enterprise network) and Level 3.5 (Industrial DMZ) are conventions added by the industrial security and networking community.
- The central design rule is that traffic crosses boundaries in a controlled, brokered way. Enterprise (IT) traffic should not reach control-level (OT) devices directly.
- Higher levels operate on slower, business-oriented time scales. Lower levels operate in deterministic, real-time scales.
- The model remains a strong asset-classification and communication-mapping tool, but modern IIoT, cloud, and edge architectures strain its strict layering.

### Historical Background and Evolution

- **Late 1980s:** Theodore J. Williams and the Purdue Laboratory for Applied Industrial Control developed the Purdue Reference Model for Computer Integrated Manufacturing (CIM). It was published through the Instrument Society of America (ISA) around 1989.
- **1990s:** The model was generalized into the Purdue Enterprise Reference Architecture, an enterprise-wide methodology covering the whole life cycle of an enterprise or project. Williams described it in the journal *Computers in Industry* (1994).
- **GERAM and ISO 15704:** PERA is one of the architectures that fed the Generalised Enterprise Reference Architecture and Methodology (GERAM), standardized in ISO 15704.
- **ISA-95 / IEC 62264:** The functional hierarchy of PERA/CIM was adopted into the ISA-95 (IEC 62264) standards for integrating enterprise and control systems, giving the widely used Levels 0 to 4.
- **ISA-99 / IEC 62443 and vendor reference designs:** The security community overlaid network zones on the hierarchy. It added a DMZ between business and operations networks (conventionally labeled Level 3.5) and an enterprise network layer (Level 5). Vendor guides such as Cisco and Rockwell Automation's Converged Plantwide Ethernet (CPwE) popularized this layout.
- **NIST SP 800-82 (Guide to Operational Technology Security):** Uses the same layered thinking when describing ICS network architectures and DMZ placement.

### Core Concepts of the Original PERA

The original PERA describes an enterprise through three interacting architectures and a life cycle:

| PERA Component | Description |
| --- | --- |
| Information Systems Architecture | Software, data, and information-processing functions (control, scheduling, planning) |
| Manufacturing / Equipment Architecture | Physical equipment, sensors, machines, and networks that perform the process |
| Human and Organizational Architecture | Roles, skills, responsibilities, and staffing that operate the system |

The life cycle runs from concept and definition through functional and detailed design, construction and commissioning, operation, and eventually decommissioning. PERA's key insight is that automation decisions must be made together with human and organizational decisions, because the allocation of tasks between people and machines shapes the whole system.

In industrial networking practice, almost all attention goes to the **functional hierarchy**, covered in the rest of this reference.

### The Functional Hierarchy: Levels 0 to 5

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 630" width="800" height="630" role="img" aria-label="Purdue Model Functional Hierarchy (svg_diagram)">
<title>Purdue Model Functional Hierarchy (svg_diagram)</title>
<rect x="0" y="0" width="800" height="630" fill="#ffffff" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Purdue Model Functional Hierarchy (svg_diagram)</text>
<rect x="20" y="50" width="760" height="60" rx="6" fill="#e6eef9" stroke="#4a78c2" stroke-width="1.5" />
<rect x="20" y="50" width="10" height="60" fill="#4a78c2" />
<text x="45" y="74" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Level 5 - Enterprise Network</text>
<text x="45" y="96" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Corporate data center, cloud services, internet edge, enterprise IT</text>
<text x="765" y="74" text-anchor="end" font-family="Arial, Helvetica, sans-serif" font-size="12" font-style="italic" fill="#444444">Days to years</text>
<rect x="20" y="126" width="760" height="60" rx="6" fill="#e6eef9" stroke="#4a78c2" stroke-width="1.5" />
<rect x="20" y="126" width="10" height="60" fill="#4a78c2" />
<text x="45" y="150" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Level 4 - Site Business Planning and Logistics</text>
<text x="45" y="172" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">ERP, production scheduling, email, file servers, business analytics</text>
<text x="765" y="150" text-anchor="end" font-family="Arial, Helvetica, sans-serif" font-size="12" font-style="italic" fill="#444444">Days to months</text>
<rect x="20" y="202" width="760" height="60" rx="6" fill="#fdf1d6" stroke="#e0a030" stroke-width="2" stroke-dasharray="6 4" />
<rect x="20" y="202" width="10" height="60" fill="#e0a030" />
<text x="45" y="226" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Level 3.5 - Industrial DMZ</text>
<text x="45" y="248" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Historian replica, patch relay, jump hosts, remote access gateway, protocol brokers</text>
<text x="765" y="226" text-anchor="end" font-family="Arial, Helvetica, sans-serif" font-size="12" font-style="italic" fill="#444444">Brokered, not time-critical</text>
<rect x="20" y="278" width="760" height="60" rx="6" fill="#e3f3e9" stroke="#3c9a5f" stroke-width="1.5" />
<rect x="20" y="278" width="10" height="60" fill="#3c9a5f" />
<text x="45" y="302" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Level 3 - Site Operations and Control</text>
<text x="45" y="324" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">MES, historian, batch management, site directory services, asset management</text>
<text x="765" y="302" text-anchor="end" font-family="Arial, Helvetica, sans-serif" font-size="12" font-style="italic" fill="#444444">Shifts to days</text>
<rect x="20" y="354" width="760" height="60" rx="6" fill="#e3f3e9" stroke="#3c9a5f" stroke-width="1.5" />
<rect x="20" y="354" width="10" height="60" fill="#3c9a5f" />
<text x="45" y="378" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Level 2 - Area Supervisory Control</text>
<text x="45" y="400" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">HMI, SCADA servers, alarm servers, engineering workstations</text>
<text x="765" y="378" text-anchor="end" font-family="Arial, Helvetica, sans-serif" font-size="12" font-style="italic" fill="#444444">Seconds to minutes</text>
<rect x="20" y="430" width="760" height="60" rx="6" fill="#e3f3e9" stroke="#3c9a5f" stroke-width="1.5" />
<rect x="20" y="430" width="10" height="60" fill="#3c9a5f" />
<text x="45" y="454" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Level 1 - Basic Control</text>
<text x="45" y="476" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">PLCs, DCS controllers, RTUs, safety controllers, protection relays</text>
<text x="765" y="454" text-anchor="end" font-family="Arial, Helvetica, sans-serif" font-size="12" font-style="italic" fill="#444444">Milliseconds to seconds</text>
<rect x="20" y="506" width="760" height="60" rx="6" fill="#e3f3e9" stroke="#3c9a5f" stroke-width="1.5" />
<rect x="20" y="506" width="10" height="60" fill="#3c9a5f" />
<text x="45" y="530" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Level 0 - Process</text>
<text x="45" y="552" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Sensors, actuators, drives, valves, motors, instruments</text>
<text x="765" y="530" text-anchor="end" font-family="Arial, Helvetica, sans-serif" font-size="12" font-style="italic" fill="#444444">Real-time (microseconds to milliseconds)</text>
<rect x="300" y="188" width="200" height="12" rx="3" fill="#c0392b" />
<text x="400" y="198" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="9" font-weight="bold" fill="#ffffff">FIREWALL</text>
<rect x="300" y="264" width="200" height="12" rx="3" fill="#c0392b" />
<text x="400" y="274" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="9" font-weight="bold" fill="#ffffff">FIREWALL</text>
<rect x="30" y="592" width="14" height="14" fill="#4a78c2" />
<text x="50" y="604" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Enterprise (IT) zone</text>
<rect x="230" y="592" width="14" height="14" fill="#e0a030" />
<text x="250" y="604" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Industrial DMZ</text>
<rect x="380" y="592" width="14" height="14" fill="#3c9a5f" />
<text x="400" y="604" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Industrial (OT) zone</text>
<rect x="560" y="592" width="14" height="14" fill="#c0392b" />
<text x="580" y="604" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Firewall boundary</text>
</svg>

#### Summary Table

| Level | Name | Primary Function | Typical Assets | Typical Protocols | Time Scale |
| --- | --- | --- | --- | --- | --- |
| 5 | Enterprise Network | Corporate IT services, cloud, internet access | Data centers, SaaS, corporate AD, email | HTTPS, SMB, SQL, MQTT/AMQP to cloud | Days to years |
| 4 | Site Business Planning and Logistics | Production scheduling, inventory, orders | ERP, supply chain, reporting servers | HTTPS, SQL, REST, SOAP, B2MML | Days to months |
| 3.5 | Industrial DMZ | Brokered exchange between IT and OT | Historian replica, patch relay, jump host, reverse proxy | HTTPS, OPC UA, RDP via gateway, MQTT, SFTP | Not time-critical |
| 3 | Site Operations and Control | Plant-wide operations management | MES, historian, batch, site AD/DNS/NTP, asset mgmt | OPC UA, SQL, HTTPS, SMB | Shifts to days |
| 2 | Area Supervisory Control | Supervision, alarming, operator interaction | HMI, SCADA server, engineering workstation | OPC UA, OPC Classic, EtherNet/IP, PROFINET, S7comm, Modbus TCP, DNP3 | Seconds to minutes |
| 1 | Basic Control | Execute control logic, read inputs, write outputs | PLC, DCS controller, RTU, SIS logic solver, relays | EtherNet/IP, PROFINET, Modbus TCP, EtherCAT, DNP3, IEC 61850 | Milliseconds to seconds |
| 0 | Process | Physical sensing and actuation | Sensors, transmitters, valves, drives, motors | 4-20 mA, HART, IO-Link, PROFIBUS PA, FOUNDATION Fieldbus, AS-Interface | Real-time |

#### Level 0: Process

Level 0 is the physical process: instruments that measure (temperature, pressure, flow, position) and devices that act (valves, motors, drives, solenoids). Connectivity ranges from hard-wired analog signals to digital fieldbuses and point-to-point links.

- 4-20 mA current loops, optionally with HART digital signaling superimposed.
- IO-Link for smart sensor and actuator point-to-point links to an IO-Link master.
- PROFIBUS PA and FOUNDATION Fieldbus H1 for intrinsically safe process instrumentation.
- Increasingly, Ethernet-APL (Advanced Physical Layer) for two-wire Ethernet to field instruments.

Devices at this level are often not IP-addressable, which limits cyber exposure but also limits visibility. Compromise typically happens through the controller above them.

#### Level 1: Basic Control

Level 1 contains the controllers that execute the control program: read inputs, run logic, write outputs. This includes programmable logic controllers (PLCs), DCS controllers, remote terminal units (RTUs), and protection relays. Safety instrumented system (SIS) logic solvers also sit here functionally, though they are usually placed on a dedicated, separately protected network (see IEC 61511 and IEC 61508 for safety lifecycle requirements).

Key characteristics:

- Deterministic cyclic communication (for example EtherNet/IP implicit I/O, PROFINET RT/IRT, EtherCAT).
- Peer-to-peer controller communication (produced/consumed tags, controller-to-controller messaging).
- Network design emphasizes availability: ring topologies (DLR, MRP) and parallel redundancy (PRP/HSR).

#### Level 2: Area Supervisory Control

Level 2 is where operators interact with the process. Human-machine interfaces (HMIs), SCADA servers, alarm managers, and engineering workstations poll or subscribe to Level 1 controllers, display state, issue setpoints and commands, and download programs to controllers.

Level 2 assets are the most common pivot point for attackers moving from IT networks into control logic, because they are general-purpose computers (often Windows) with trusted access to controllers. Engineering workstations in particular hold the credentials and software needed to reprogram PLCs.

#### Level 3: Site Operations and Control

Level 3 coordinates production across areas and lines of a single site:

- Manufacturing execution systems (MES) and batch management.
- Process historians collecting time-series data from Level 2 and Level 1.
- Site-level infrastructure (Active Directory domain controllers, DNS, NTP, file servers, patch servers, backup servers).
- Asset and configuration management systems for controller program backup.

Level 3 is the highest level considered part of the real-time plant operation. Loss of Level 3 services may degrade operations but should not by itself stop safe control execution, if the architecture is designed correctly.

#### Level 3.5: Industrial DMZ

The industrial demilitarized zone is a network segment between the enterprise (IT) side and the industrial (OT) side. It is not part of the original CIM/ISA-95 hierarchy. It is a widely adopted security convention. Its purpose is to prevent any direct session between enterprise systems and industrial systems.

**Typical DMZ services**

- Historian replica or reverse proxy, so business users read plant data without touching the Level 3 historian.
- Patch and antivirus relay (for example a WSUS replica or update proxy) that stages approved updates.
- Remote access gateway and jump host with multi-factor authentication, session recording, and time-boxed approvals.
- OPC UA aggregation servers, MQTT brokers, or API gateways that publish approved data outward.
- File transfer staging (SFTP), with malware scanning, for moving files in or out.
- Optionally, unidirectional gateways (data diodes) for high-consequence environments.

**Design rules**

1. No traffic passes through the DMZ. Every session terminates on a DMZ host, and a separate session continues on the other side.
2. Firewall policy is default-deny, with explicit allow rules per host, port, and direction.
3. DMZ hosts are hardened, monitored, and not domain-joined to the corporate directory unless carefully justified.
4. Prefer connections initiated from the more trusted (OT) side toward the DMZ. For example, the Level 3 historian pushes to the DMZ replica rather than the DMZ pulling from Level 3.

#### Level 4: Site Business Planning and Logistics

Level 4 hosts the site's business-facing systems: ERP clients and connectors, production planning, inventory, quality reporting, and general office IT. Interaction with Level 3 typically exchanges production orders, recipes or work definitions, and completion/actuals reports. ISA-95 Part 2 and Part 5 define the object models and transactions for this exchange, and B2MML is a common XML implementation.

#### Level 5: Enterprise Network

Level 5 is the corporate network: data centers, cloud workloads, wide-area networking, and internet access. Many organizations treat Level 4 and Level 5 together as the "Enterprise Zone." Level 5 is not part of ISA-95, but it is useful to make the corporate/cloud boundary explicit.

### Communication Patterns and Data Flow Rules

The Purdue Model implies a few guiding principles for data movement:

1. **Adjacent-level communication.** Levels communicate primarily with their immediate neighbors. Data climbs the hierarchy through aggregation and filtering, and commands descend through authorization and translation.
2. **No direct IT-to-OT paths.** Enterprise systems do not open sessions to Level 3 or below. They talk to the DMZ.
3. **Brokered cross-boundary flows.** Data crossing the DMZ is replicated, proxied, or published, never routed.
4. **Time-criticality increases downward.** Hard real-time traffic (cyclic I/O) must be isolated from general-purpose traffic.
5. **Least privilege per flow.** Every flow is described by source, destination, protocol, port, direction, and business justification.

```mermaid
flowchart TD
    subgraph ENT["Enterprise Zone (IT)"]
        L5["Level 5: Enterprise network and cloud"]
        L4["Level 4: ERP, scheduling, business users"]
    end
    subgraph DMZ["Industrial DMZ"]
        L35["Level 3.5: Historian replica, jump host, patch relay"]
    end
    subgraph IND["Industrial Zone (OT)"]
        L3["Level 3: MES, historian, site services"]
        L2["Level 2: HMI, SCADA, engineering workstation"]
        L1["Level 1: PLC, DCS controller, RTU"]
        L0["Level 0: Sensors, actuators, drives"]
    end
    L5 <--> L4
    L4 <-->|"Firewall policy A: HTTPS only"| L35
    L35 <-->|"Firewall policy B: brokered sessions"| L3
    L3 <--> L2
    L2 <--> L1
    L1 <--> L0
    L4 -.->|"Denied: direct path"| L3
```

**Example: Production count delivered to ERP**

1. A PLC (Level 1) increments a part counter tag from a Level 0 photoelectric sensor.
2. A SCADA server (Level 2) reads the tag using EtherNet/IP explicit messaging (TCP 44818) or an OPC UA subscription (TCP 4840).
3. The Level 3 historian stores the value and the MES aggregates it into a work-order completion record.
4. The Level 3 historian pushes the data to a DMZ replica over OPC UA or an HTTPS API.
5. The ERP system (Level 4) retrieves production actuals from the DMZ service over HTTPS (TCP 443), or the MES publishes a B2MML message to an integration broker located in the DMZ.

At no step does the ERP system open a connection to a Level 3 or lower host.

#### Protocol-to-Level Placement

| Protocol | Transport / Identifier | Typical Levels | Notes |
| --- | --- | --- | --- |
| 4-20 mA, HART | Analog current, HART FSK overlay | 0 to 1 | Physical wiring, no IP |
| IO-Link | 3-wire point-to-point | 0 | Master connects to fieldbus or Ethernet |
| PROFIBUS DP/PA | RS-485 / MBP | 0 to 1 | PA is used for process instruments |
| Modbus RTU | RS-485 serial | 0 to 1 | No authentication or encryption |
| Modbus TCP | TCP 502 | 1 to 2 | No built-in authentication or encryption |
| EtherNet/IP (CIP) | TCP 44818 (explicit), UDP 2222 (implicit I/O), multicast | 1 to 2 | CIP Security adds optional authentication and encryption |
| PROFINET | EtherType 0x8892 (RT), UDP 34964 (context mgmt) | 1 to 2 | RT is Layer 2 and not routable |
| EtherCAT | EtherType 0x88A4 | 1 | Layer 2, typically a dedicated segment |
| S7comm | TCP 102 | 1 to 2 | Siemens S7; secure variants exist on newer devices |
| DNP3 | TCP/UDP 20000 | 1 to 3 | Utilities; Secure Authentication optional |
| IEC 60870-5-104 | TCP 2404 | 2 to 3 | Telecontrol in power systems |
| IEC 61850 | MMS over TCP 102; GOOSE EtherType 0x88B8; SV 0x88BA | 1 to 2 | GOOSE and SV are Layer 2 multicast |
| OPC UA | TCP 4840 (opc.tcp), HTTPS | 1 to 4 | Built-in security model with certificates |
| OPC Classic (DA/HDA/AE) | DCOM over TCP 135 plus dynamic ports | 2 to 3 | Firewall-hostile; use tunnelers or migrate to OPC UA |
| MQTT / Sparkplug B | TCP 1883 / 8883 | 3 to 5 | Broker-based publish/subscribe |
| SNMP | UDP 161/162 | All levels | Prefer SNMPv3 |
| RDP / HTTPS / SMB | TCP 3389 / 443 / 445 | 2 to 5 | Restrict tightly; brokered through DMZ across IT/OT boundary |

Port numbers and behavior can vary by vendor, firmware, and configuration. Verify against device documentation.

### Network Design and Addressing

#### Example VLAN and Subnet Plan (Site Octet 10)

| VLAN | Name | Subnet | Level |
| --- | --- | --- | --- |
| 40 | Business | 10.10.40.0/24 | 4 |
| 35 | Industrial DMZ | 10.10.35.0/24 | 3.5 |
| 30 | Site Operations | 10.10.30.0/24 | 3 |
| 20 | Supervisory | 10.10.20.0/24 | 2 |
| 101 | Control Cell A | 10.10.101.0/24 | 1 (with Level 0 IP devices) |
| 102 | Control Cell B | 10.10.102.0/24 | 1 (with Level 0 IP devices) |
| 110 | Safety | 10.10.110.0/24 | 1 (SIS) |
| 250 | OT Management | 10.10.250.0/24 | Switch and device management |

Embedding the level in the third octet (or in the VLAN ID) makes policy review and log analysis easier, because anyone can tell the level from an address.

#### Topology and Redundancy

| Mechanism | Standard | Typical Use | Recovery Behavior |
| --- | --- | --- | --- |
| RSTP | IEEE 802.1D / 802.1w | General switched networks | Sub-second to seconds, configuration-dependent |
| MRP | IEC 62439-2 | PROFINET rings | Configurable recovery profiles (for example 500, 200, 30, or 10 ms) |
| DLR | ODVA EtherNet/IP | Device-level rings | Fast recovery, often in the low tens of milliseconds or better, device-dependent |
| PRP | IEC 62439-3 | Two parallel LANs | Zero recovery time |
| HSR | IEC 62439-3 | Ring with duplicated frames | Zero recovery time |

Recovery times are vendor- and configuration-dependent. Validate in the actual deployment.

#### Time Synchronization

- Use NTP from Level 3 or a DMZ time source for general servers and HMIs.
- Use IEEE 1588 Precision Time Protocol (PTP) where microsecond-level synchronization is needed (motion control, sequence-of-events recording, CIP Sync).
- Avoid pulling time directly from the internet into Level 2 and below.

#### Control Loop Latency Budget

A simplified worst-case response time for a controller reacting to an input change is:

$$T_{resp,max} \approx T_{sensor} + 2\,T_{scan} + T_{net} + T_{act}$$

The factor of 2 arises because an input change may arrive just after the input scan (one scan lost before it is sampled) and then must still be processed and written in the following scan. This is a simplified model. Real systems with asynchronous I/O, update intervals (RPI), or task priorities vary.

**Example**

With $T_{sensor} = 1$ ms, $T_{scan} = 10$ ms, $T_{net} = 2$ ms, and $T_{act} = 5$ ms:

$$T_{resp,max} \approx 1 + 2(10) + 2 + 5 = 28 \text{ ms}$$

Adding unmanaged, high-latency, or congested paths (for example routing control traffic through enterprise firewalls) can consume this budget, which is one reason cyclic control traffic stays local to Level 1 and Level 2 segments.

### Security Zones, Conduits, and IEC 62443

ISA/IEC 62443 is the standards family for industrial automation and control system (IACS) security. It defines:

- **Zone:** a grouping of assets that share common security requirements.
- **Conduit:** a logical grouping of communication channels connecting two or more zones, with its own security requirements.
- **Security Level (SL):** a measure of the protection required against a class of attacker.

| SL | Protects Against |
| --- | --- |
| SL 1 | Casual or coincidental violation |
| SL 2 | Intentional violation using simple means, low resources, generic skills, low motivation |
| SL 3 | Intentional violation using sophisticated means, moderate resources, IACS-specific skills, moderate motivation |
| SL 4 | Intentional violation using sophisticated means, extended resources, IACS-specific skills, high motivation |

Relevant parts: IEC 62443-2-1 (security program), 62443-3-2 (risk assessment and zone/conduit partitioning), 62443-3-3 (system security requirements and SLs), and 62443-4-1 / 4-2 (secure development lifecycle and component requirements). The seven foundational requirements are identification and authentication control, use control, system integrity, data confidentiality, restricted data flow, timely response to events, and resource availability.

**Mapping the Purdue Model to zones and conduits**

- Levels 0 to 2 are commonly split into several zones (for example one per production cell or area, plus a separate safety zone).
- Level 3 is usually one site operations zone.
- Level 3.5 is its own zone, and the two firewalls around it are conduits.
- Levels 4 and 5 form the enterprise zone.

Zones need not map one-to-one to levels. The risk assessment determines the final partitioning, and the Purdue levels serve as the starting grid.

#### Example Firewall Policy (nftables)

The following Level 3.5 firewall has three interfaces (`l3_ops`, `l35_dmz`, `l4_biz`). Behavior may vary by nftables version and kernel. Test in a lab before production.

```text
table inet purdue_l35 {
    chain forward {
        type filter hook forward priority 0; policy drop;

        ct state invalid drop
        ct state established,related accept

        # Level 3 -> DMZ (trusted side initiates)
        iifname "l3_ops" oifname "l35_dmz" ip saddr 10.10.30.20 ip daddr 10.10.35.20 tcp dport 4840 accept comment "Historian to DMZ replica (OPC UA)"
        iifname "l3_ops" oifname "l35_dmz" ip saddr 10.10.30.40 ip daddr 10.10.35.40 tcp dport 8530 accept comment "Patch server pulls approved updates"

        # DMZ -> Level 3 (jump host session only)
        iifname "l35_dmz" oifname "l3_ops" ip saddr 10.10.35.30 ip daddr 10.10.30.30 tcp dport 3389 accept comment "DMZ jump host to Level 3 jump server"

        # Level 4 -> DMZ
        iifname "l4_biz" oifname "l35_dmz" ip saddr 10.10.40.0/24 ip daddr 10.10.35.20 tcp dport 443 accept comment "Business users read historian replica"
        iifname "l4_biz" oifname "l35_dmz" ip saddr 10.10.40.0/24 ip daddr 10.10.35.30 tcp dport 443 accept comment "Remote access gateway portal"

        # DMZ -> Level 4
        iifname "l35_dmz" oifname "l4_biz" ip saddr 10.10.35.40 ip daddr 10.10.40.5 tcp dport 3128 accept comment "Patch relay uses enterprise proxy"

        # Direct Level 4 <-> Level 3 paths are never permitted (rate-limited logging, then policy drop)
        iifname "l4_biz" oifname "l3_ops" limit rate 5/second log prefix "PURDUE-L4-L3-DENY " counter drop
        iifname "l3_ops" oifname "l4_biz" limit rate 5/second log prefix "PURDUE-L3-L4-DENY " counter drop
    }
}
```

Packets exceeding the log rate limit skip the logging rules and are still dropped by the chain's default policy.

#### Example Passive Detection Rule (Suricata)

Passive monitoring through SPAN ports or network TAPs at Levels 2, 3, and the DMZ gives visibility without risking control traffic. This rule alerts when a host outside the approved HMI list issues Modbus write operations to the controller network:

```text
alert modbus !$HMI_HOSTS any -> $PLC_NET 502 (msg:"OT Modbus write from non-HMI host"; modbus: access write; sid:3100001; rev:1;)
```

`HMI_HOSTS` and `PLC_NET` are address variables defined in the Suricata configuration (for example `[10.10.20.11,10.10.20.12]` and `10.10.101.0/24`). The Modbus parser must be enabled, and keyword syntax can vary by Suricata version.

### Practical Example: Auditing a Communication Matrix

The following Python script checks a flow list against simplified Purdue segmentation rules:

- **R1:** IT-to-OT traffic must terminate in the DMZ.
- **R2:** Skipping a level inside OT triggers a review warning.
- **R3:** The DMZ may peer only with Levels 3, 4, and 5.
- **R4:** Cleartext protocols that cross a level boundary produce a warning.

```python
#!/usr/bin/env python3
"""Audit a communication matrix against simplified Purdue-model rules."""
from dataclasses import dataclass

INSECURE_PORTS = {21: "FTP", 23: "Telnet", 69: "TFTP", 80: "HTTP"}


@dataclass(frozen=True)
class Flow:
    name: str
    src_level: float
    dst_level: float
    port: int
    proto: str = "tcp"


def is_it(level: float) -> bool:
    return level >= 4


def is_ot(level: float) -> bool:
    return level <= 3


def audit(flow: Flow) -> list[tuple[str, str]]:
    findings = []
    s, d = flow.src_level, flow.dst_level

    # R1: no direct IT <-> OT traffic
    if (is_it(s) and is_ot(d)) or (is_ot(s) and is_it(d)):
        findings.append(("VIOLATION", "R1: IT/OT traffic must terminate in the Level 3.5 DMZ"))

    # R2: level skipping inside the OT zone needs review
    if is_ot(s) and is_ot(d) and abs(s - d) > 1:
        findings.append(("WARNING", "R2: OT traffic skips a level; review or broker via an OPC UA server"))

    # R3: DMZ peers only with Levels 3, 4, 5
    if 3.5 in (s, d):
        other = d if s == 3.5 else s
        if other < 3:
            findings.append(("VIOLATION", "R3: DMZ may only peer with Levels 3, 4, and 5"))

    # R4: cleartext protocols across boundaries
    if s != d and flow.port in INSECURE_PORTS:
        findings.append(("WARNING", f"R4: cleartext {INSECURE_PORTS[flow.port]} crosses a level boundary"))

    return findings


def worst(findings: list[tuple[str, str]]) -> str:
    if any(sev == "VIOLATION" for sev, _ in findings):
        return "VIOLATION"
    return "WARNING" if findings else "OK"


def fmt(level: float) -> str:
    return f"L{level:g}"


flows = [
    Flow("HMI-01 to PLC-01", 2, 1, 44818),
    Flow("Historian to DMZ replica", 3, 3.5, 4840),
    Flow("ERP to MES order download", 4, 3, 443),
    Flow("Corp laptop to PLC", 5, 1, 502),
    Flow("MES to PLC direct read", 3, 1, 4840),
    Flow("Remote gateway to HMI", 3.5, 2, 3389),
    Flow("DMZ report export to ERP", 3.5, 4, 21),
    Flow("Business user to replica", 4, 3.5, 443),
]

counts = {"OK": 0, "WARNING": 0, "VIOLATION": 0}
for flow in flows:
    findings = audit(flow)
    status = worst(findings)
    counts[status] += 1
    print(f"[{status}] {flow.name}: {fmt(flow.src_level)} -> {fmt(flow.dst_level)} ({flow.proto}/{flow.port})")
    for _, message in findings:
        print(f"    {message}")

print(f"\nSummary: {counts['VIOLATION']} violations, {counts['WARNING']} warnings, {counts['OK']} compliant")
```

**Output**

```text
[OK] HMI-01 to PLC-01: L2 -> L1 (tcp/44818)
[OK] Historian to DMZ replica: L3 -> L3.5 (tcp/4840)
[VIOLATION] ERP to MES order download: L4 -> L3 (tcp/443)
    R1: IT/OT traffic must terminate in the Level 3.5 DMZ
[VIOLATION] Corp laptop to PLC: L5 -> L1 (tcp/502)
    R1: IT/OT traffic must terminate in the Level 3.5 DMZ
[WARNING] MES to PLC direct read: L3 -> L1 (tcp/4840)
    R2: OT traffic skips a level; review or broker via an OPC UA server
[VIOLATION] Remote gateway to HMI: L3.5 -> L2 (tcp/3389)
    R3: DMZ may only peer with Levels 3, 4, and 5
[WARNING] DMZ report export to ERP: L3.5 -> L4 (tcp/21)
    R4: cleartext FTP crosses a level boundary
[OK] Business user to replica: L4 -> L3.5 (tcp/443)

Summary: 3 violations, 2 warnings, 3 compliant
```

### Practical Example: Brokered Remote Access

Vendor and contractor access is a frequent source of Purdue violations (VPNs landing directly on Level 2 or 3). The recommended pattern terminates the external session in the DMZ and brokers a second, controlled session inward.

```mermaid
sequenceDiagram
    autonumber
    participant V as Vendor Engineer (Level 5)
    participant GW as DMZ Remote Access Gateway (Level 3.5)
    participant JS as Level 3 Jump Server
    participant EWS as Level 2 Engineering Workstation
    V->>GW: HTTPS login with MFA
    GW->>GW: Verify identity, device posture, and time-boxed approval
    GW->>JS: Brokered RDP session (TCP 3389)
    JS->>EWS: Role-restricted administrative session
    EWS-->>JS: Session activity
    JS-->>GW: Session recording and logs
    GW-->>V: Screen stream only (no file or clipboard transfer unless approved)
    Note over GW,JS: No routed path exists between Level 5 and Level 3
```

**Patch management flow**

1. The DMZ patch relay downloads vendor updates through the enterprise proxy.
2. Updates are scanned and validated in a staging environment that mirrors the plant.
3. The Level 3 patch server pulls approved updates from the DMZ relay (OT-initiated).
4. Level 2 and Level 3 hosts receive patches in maintenance windows. Controller firmware is handled through the engineering workstation under change control.

### Real-World Incidents Mapped to the Model

The following summaries are based on public reporting. Details vary between sources.

| Incident | Relevance to the Purdue Levels |
| --- | --- |
| Stuxnet (discovered 2010) | Malware spread across Windows hosts (including via removable media) and then manipulated Siemens S7 PLC logic through engineering software, demonstrating that Level 2 engineering workstations are a path to Level 1 controllers |
| Ukraine power grid attack (December 2015) | Attackers reportedly used harvested credentials and remote access to reach operator workstations and open breakers, illustrating weak IT/OT separation and remote access controls |
| Industroyer / CrashOverride (2016) | Malware spoke native grid protocols (IEC 101/104, IEC 61850, OPC DA), showing that attackers can operate at Level 1 and 2 using legitimate industrial protocols |
| TRITON / TRISIS (2017) | Targeted Schneider Electric Triconex safety controllers at a petrochemical facility, showing that SIS networks require isolation and strict controller mode protections |
| Colonial Pipeline (May 2021) | A ransomware attack on business systems (Level 4/5) led the operator to halt pipeline operations as a precaution, showing that operational dependence on IT systems erodes the practical benefit of segmentation |

### Modern Challenges and Limitations

The Purdue Model predates cloud analytics, IIoT, and software-defined control. Several modern patterns strain a strict layered hierarchy.

**IIoT and edge connectivity**

Smart sensors and gateways may publish directly to cloud platforms and bypass levels. Typical mitigations are:

- An edge gateway placed at Level 3 or in the DMZ, with outbound-only connections (for example MQTT over TLS to a broker).
- Unidirectional gateways or data diodes where outbound-only is not strong enough.
- Strict inventory and policy for any device with its own cellular or cloud connection.

**Unified Namespace (UNS)**

A UNS places a central broker (commonly MQTT with Sparkplug B) as a hub where every system publishes and subscribes, often organizing topics by the ISA-95 equipment hierarchy (enterprise, site, area, line, cell). This flattens point-to-point integrations. The security and segmentation burden then moves to broker placement, authentication, topic authorization, and TLS.

**NAMUR Open Architecture (NOA)**

NOA (NAMUR NE 175) adds a secondary, monitoring-and-optimization data channel alongside the core process control channel. A one-way gateway or controlled interface isolates the core automation, so analytics can read data without being able to affect control.

**Virtualization and software-defined control**

Virtualized HMIs, SCADA servers, and virtual or centralized controllers (for example under the Open Process Automation Forum's O-PAS Standard) blur level boundaries. Several levels may share one hardware platform, so isolation then depends on hypervisor and virtual network segmentation.

**Wireless and private 5G**

Wireless links at Levels 0 to 2 extend the attack surface beyond physical cable access. They require network access control, strong cryptography, and RF planning.

**Remote and vendor access**

Persistent cloud-based remote maintenance bypasses the DMZ unless it is routed through an approved, monitored gateway.

**Zero trust and microsegmentation**

NIST SP 800-207 describes zero trust architecture, which verifies each access request instead of trusting network location. In OT, practitioners apply it as an overlay on Purdue-style segmentation: identity-aware access to jump hosts, microsegmentation within cells, and continuous monitoring, always within the availability and safety constraints of control systems.

**Criticisms**

- It is a functional model, not a complete security architecture. A well-segmented Purdue layout can still be compromised through allowed paths.
- Many real plants contain cross-level flows (for example MES reading controller data directly) that the strict model considers violations.
- It assumes hierarchical data flow, while modern analytics architectures are often publish/subscribe and cloud-connected. [Inference] Most current industrial deployments are hybrids, with a Purdue-style core and additional data paths layered on.

### Reference Architectures and Standards

| Source | Relevance |
| --- | --- |
| ISA-95 / IEC 62264 | Functional hierarchy (Levels 0 to 4), object models, and enterprise-control integration |
| ISA/IEC 62443 | Zones, conduits, security levels, and secure development lifecycle |
| NIST SP 800-82 Rev. 3 | OT security guidance, network architecture, and DMZ recommendations |
| Cisco / Rockwell CPwE | Validated Enterprise Zone, Industrial DMZ, and Industrial Zone designs |
| ISO 15704 / GERAM | Generalised enterprise reference architecture that includes PERA |
| MITRE ATT&CK for ICS | Adversary tactics and techniques organized around industrial assets |

### Design Checklist and Best Practices

1. **Inventory and classify.** Assign every asset (including Level 0 IP devices) to a level, zone, owner, and criticality.
2. **Document all flows.** Maintain a communication matrix of source, destination, protocol, port, direction, and justification. Audit it automatically.
3. **Default deny.** Apply allow-list policy at every zone boundary, including internal cell boundaries.
4. **Build a real DMZ.** Terminate all IT/OT sessions in the DMZ and avoid routing through it.
5. **Avoid dual-homed hosts.** A workstation or server with interfaces in both IT and OT networks defeats segmentation.
6. **Separate identity.** Use dedicated OT directory services or tightly controlled trust relationships, with MFA for remote and privileged access.
7. **Isolate safety.** Keep safety instrumented systems on dedicated networks with controlled engineering access and hardware key-switch protections where available.
8. **Segment by cell and function.** Use VLANs and firewalls or access control lists between production cells and between engineering and operations.
9. **Monitor passively.** Deploy network TAPs or SPAN-based sensors that understand industrial protocols, and forward logs over one-way or controlled channels.
10. **Manage change and patches.** Use staged testing, maintenance windows, and compensating controls for unpatchable legacy equipment.
11. **Control transient devices.** Handle laptops, USB media, and vendor equipment through scanning stations and approved procedures.
12. **Back up and recover.** Keep offline, verified backups of controller programs, HMI projects, and server images, and rehearse recovery.
13. **Protect availability first.** Validate that security controls (inline firewalls, IPS, encryption) do not violate latency and determinism requirements.

### Common Pitfalls

- Treating the DMZ as a routed pass-through instead of a termination point.
- Allowing "temporary" firewall rules that become permanent.
- Placing the historian only in Level 4 or Level 5, forcing broad inbound access to Level 2 or Level 3.
- Using OPC Classic across firewalls and opening wide dynamic DCOM port ranges.
- Relying on the label "air-gapped" while USB media, laptops, and vendor modems create bridges.
- Assuming that segmentation alone is sufficient without hardening, monitoring, and incident response.
- Ignoring Level 0 and Level 1 devices that now have IP stacks, web servers, and default credentials.

### Conclusion

The Purdue Enterprise Reference Architecture provides the foundational vocabulary of industrial network architecture. Its layered functional hierarchy (Levels 0 to 5, with the Level 3.5 Industrial DMZ) lets engineers classify assets, place protocols, define zones and conduits, and reason about where traffic belongs. It does not guarantee security by itself, and modern IIoT, cloud, and software-defined architectures require extensions such as brokered data publication, one-way gateways, microsegmentation, and zero trust principles. Used as a baseline for asset classification and flow control, it remains an effective starting point for designing and auditing industrial networks.

**Related Topics**

- ISA-95 / IEC 62264 Enterprise-Control System Integration models
- ISA/IEC 62443 zones, conduits, and security levels in depth
- Industrial DMZ design and unidirectional gateway (data diode) deployment
- OPC UA security model and information modeling
- EtherNet/IP, CIP Security, and PROFINET network design
- Network redundancy protocols (RSTP, MRP, DLR, PRP, HSR)
- Industrial firewall policy design and microsegmentation
- Passive OT network monitoring and protocol-aware intrusion detection
- Unified Namespace, MQTT Sparkplug B, and IIoT integration patterns
- NAMUR Open Architecture (NOA) and secondary data channels
- Remote access architecture and privileged access management for OT
- Safety instrumented system networking (IEC 61511 / IEC 61508)
- MITRE ATT&CK for ICS threat modeling
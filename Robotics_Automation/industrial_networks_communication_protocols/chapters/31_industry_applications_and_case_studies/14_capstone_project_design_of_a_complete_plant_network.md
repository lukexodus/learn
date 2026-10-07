## Capstone Project Design of a Complete Plant Network


### Purpose and Learning Outcomes

A capstone design integrates the whole discipline of industrial networking into one coherent, defensible, buildable design. The deliverable is a complete plant network: requirements, architecture, topology, protocols, addressing, redundancy, performance, time synchronisation, wireless, cybersecurity, operations, commissioning plan, and documentation. This reference walks through a worked design for a fictional plant and gives the calculations, configuration patterns, test plans, and grading criteria needed to complete a similar project independently.

After completing the project the engineer should be able to:

1. Translate production, safety, and business requirements into measurable network requirements.
2. Partition a plant into zones and conduits and justify the partition.
3. Select topologies and redundancy mechanisms based on recovery time budgets.
4. Choose industrial protocols per function and explain the trade-offs.
5. Produce an IP and VLAN plan with growth headroom.
6. Quantify bandwidth, latency, and availability with simple models.
7. Specify security controls, remote access, and monitoring.
8. Plan factory acceptance and site acceptance testing and produce handover documentation.

**Key terms used throughout (each defined at first use):**

| Term | Meaning |
| --- | --- |
| Purdue model / ISA-95 | A reference hierarchy: Level 0 (process), 1 (basic control), 2 (supervisory), 3 (operations management), 4/5 (enterprise) |
| IEC 62443 | The industrial automation cybersecurity standard series, built on zones (groups of assets with equal security needs) and conduits (controlled communication paths between zones) |
| PROFINET IO | An Ethernet-based real-time protocol for controllers and I/O devices (PROFIBUS & PROFINET International) |
| EtherNet/IP | An Ethernet-based protocol that carries the Common Industrial Protocol (CIP), maintained by ODVA |
| MRP | Media Redundancy Protocol (IEC 62439-2): ring redundancy with a ring manager and defined recovery profiles |
| RSTP | Rapid Spanning Tree Protocol (IEEE 802.1w, now part of 802.1D): loop prevention with faster convergence |
| PRP / HSR | Parallel Redundancy Protocol / High-availability Seamless Redundancy (IEC 62439-3): zero-recovery-time redundancy by duplicating frames over two paths |
| OPC UA | A platform-independent, secure client-server and publish-subscribe data exchange standard (IEC 62541) |
| PTP | Precision Time Protocol (IEEE 1588): sub-microsecond clock synchronisation over Ethernet |
| DMZ | Demilitarised zone: an intermediate network segment between two trust levels |
| IO-Link | A point-to-point sensor and actuator communication standard (IEC 61131-9) |

### Case Study Brief: Plant Alpha

Plant Alpha is a fictional beverage bottling and packaging plant, chosen because it combines discrete machine lines, continuous process control, utilities, material handling, and enterprise integration.

**Production areas**

- Three filling lines. Each line has a blow-moulder, filler, labeller, packer, and palletiser, with a nominal rate of 36,000 bottles per hour per line.
- A syrup and blending room with analog process control (flow, level, temperature, conductivity) and a clean-in-place (CIP) system.
- Utilities: compressed air, chillers, boilers, and water treatment.
- A high-bay warehouse with automated guided vehicles (AGVs) and conveyors.
- A quality laboratory, offices, and plant-wide CCTV.

**Business and IT context**

- ERP at the corporate data centre, a plant-level manufacturing execution system (MES), and a historian.
- Need for energy and OEE (overall equipment effectiveness) data for corporate dashboards and a cloud analytics service.
- Remote support requirements from machine builders.

**Estimated network population:** about 718 IP-addressed devices (PLCs, drives, remote I/O, HMIs, vision systems, servers, cameras, access points, meters).

### Requirements Specification

#### Functional requirements

| ID | Requirement |
| --- | --- |
| F1 | Real-time control communication within each line between PLCs, drives, and I/O |
| F2 | Line-to-line and line-to-supervisory data exchange for SCADA and MES |
| F3 | Alarms and historian data collection from all PLCs |
| F4 | Recipe download from MES to line controllers |
| F5 | Warehouse AGV fleet control and conveyor integration |
| F6 | Plant CCTV and access to quality lab instruments |
| F7 | Energy meter data collection |
| F8 | Secure remote vendor access |
| F9 | One-way or tightly controlled data publication to corporate IT and cloud |

#### Non-functional requirements (the numbers the design must meet)

| ID | Requirement | Target |
| --- | --- | --- |
| N1 | Line control network availability | ≥ 99.9% yearly (not more than about 8.8 h downtime) |
| N2 | Recovery after any single link or switch failure inside a line | Faster than the I/O watchdog time (no machine stop) |
| N3 | Cyclic I/O update | 2 ms for fast axes, 8 ms for general I/O |
| N4 | Controller-to-controller interlock latency | Under 50 ms end to end |
| N5 | Time synchronisation | Under 1 µs inside motion groups, under 10 ms across the plant |
| N6 | Growth | 30% spare ports and 40% address headroom per VLAN |
| N7 | Security | Target Security Level SL-T 2 for line zones, SL-T 3 for the DMZ |
| N8 | Maintainability | Replace a failed switch within 30 minutes with automated configuration restore |
| N9 | Wireless | AGV roaming below 50 ms without losing the fleet session |

#### Constraints

- Brownfield integration with some existing PROFIBUS devices (gateway needed).
- Washdown areas needing IP67/IP69K devices and stainless enclosures.
- Production cannot stop for more than planned shutdown windows.
- Budget limits fibre to building and line distribution, with copper inside cells.

### Step 1: Architecture and Zoning

Start from the Purdue model and map zones and conduits per IEC 62443. A zone groups assets that share security requirements, while conduits are the controlled paths and carry all inter-zone traffic.

| Zone | Purdue level | Contents | Target SL |
| --- | --- | --- | --- |
| Line 1 / 2 / 3 control zones | 1 | PLCs, drives, remote I/O, line HMIs, vision | SL-T 2 |
| Process zone (syrup, CIP) | 1 | Process controllers, remote I/O | SL-T 2 |
| Utilities zone | 1 | Chiller, boiler, compressor controllers, meters | SL-T 2 |
| Warehouse zone | 1/2 | AS/RS, conveyors, AGV fleet manager | SL-T 2 |
| Supervisory zone | 2 | SCADA servers, HMI servers, alarm servers | SL-T 2 |
| Operations zone | 3 | MES, historian, engineering workstations | SL-T 2 |
| Industrial DMZ | 3.5 | Historian replica, patch and antivirus servers, remote access gateway | SL-T 3 |
| Enterprise IT | 4/5 | ERP, corporate services | Out of scope, but interface defined |
| Safety (functional) | 1 | Safety PLC functions and safe I/O | Handled by functional safety design |

Design principle: keep real-time cell traffic inside the cell, and bring only the data that other zones need through conduits.

```mermaid
flowchart TD
    IT[Enterprise IT and cloud] -->|Firewall pair with allow-list| DMZ[Industrial DMZ]
    DMZ -->|Firewall pair, pull only| OPS[Level 3 operations: MES, historian, engineering]
    OPS -->|Firewall or L3 ACL| SUP[Level 2 supervisory: SCADA, HMI servers]
    SUP -->|L3 switch with ACLs| L1A[Line 1 control zone]
    SUP --> L1B[Line 2 control zone]
    SUP --> L1C[Line 3 control zone]
    SUP --> PRC[Process and utilities zones]
    SUP --> WH[Warehouse zone]
    VEN[Vendor remote access] -->|MFA and jump host| DMZ
    L1A -.->|Real-time I/O stays inside the cell| L1A
```

### Step 2: Topology and Redundancy

#### Topology decisions

- **Core:** two layer-3 core switches with a high-speed cross-link, placed in separate fire compartments where the building allows.
- **Distribution to cells:** dual-homed fibre uplinks from each ring head or cell switch to both cores.
- **Line cells:** a ring of industrial managed switches per line (or per machine group), with PLCs and drives attached directly or daisy-chained through integrated two-port switches.
- **Utilities and warehouse:** rings or stars depending on geography, with fibre between buildings.
- **Wireless:** access points on the OT network for AGVs and mobile HMIs, with controllers at the core.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="900" height="470" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#111111">Plant Alpha Network Topology (svg_diagram)</text>
<rect x="330" y="40" width="240" height="36" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="450" y="63" text-anchor="middle" font-weight="bold" fill="#111111">Enterprise IT / cloud</text>
<line x1="450" y1="76" x2="450" y2="96" stroke="#555555" stroke-width="2" />
<rect x="300" y="96" width="300" height="36" rx="8" fill="#fff4e5" stroke="#e8590c" />
<text x="450" y="119" text-anchor="middle" font-weight="bold" fill="#111111">IT/OT firewall pair (HA)</text>
<line x1="600" y1="114" x2="650" y2="114" stroke="#555555" stroke-width="2" />
<rect x="650" y="90" width="200" height="60" rx="8" fill="#fff4e5" stroke="#e8590c" />
<text x="750" y="112" text-anchor="middle" font-weight="bold" fill="#111111">Industrial DMZ</text>
<text x="750" y="130" text-anchor="middle" fill="#111111" font-size="11">Historian replica · jump host</text>
<text x="750" y="144" text-anchor="middle" fill="#111111" font-size="11">Patch server · remote access</text>
<line x1="450" y1="132" x2="450" y2="160" stroke="#555555" stroke-width="2" />
<rect x="300" y="160" width="130" height="40" rx="8" fill="#f3f0ff" stroke="#6741d9" />
<text x="365" y="185" text-anchor="middle" font-weight="bold" fill="#111111">Core A</text>
<rect x="470" y="160" width="130" height="40" rx="8" fill="#f3f0ff" stroke="#6741d9" />
<text x="535" y="185" text-anchor="middle" font-weight="bold" fill="#111111">Core B</text>
<line x1="430" y1="180" x2="470" y2="180" stroke="#6741d9" stroke-width="3" />
<rect x="60" y="150" width="190" height="60" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="155" y="173" text-anchor="middle" font-weight="bold" fill="#111111">Servers</text>
<text x="155" y="191" text-anchor="middle" fill="#111111" font-size="11">MES · SCADA · historian</text>
<line x1="250" y1="180" x2="300" y2="180" stroke="#555555" stroke-width="2" />
<rect x="650" y="175" width="200" height="40" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="750" y="200" text-anchor="middle" font-weight="bold" fill="#111111">OT Wi-Fi controllers</text>
<line x1="600" y1="185" x2="650" y2="195" stroke="#555555" stroke-width="2" />
<line x1="365" y1="200" x2="365" y2="235" stroke="#555555" stroke-width="2" />
<line x1="535" y1="200" x2="535" y2="235" stroke="#555555" stroke-width="2" />
<line x1="115" y1="235" x2="780" y2="235" stroke="#555555" stroke-width="2" />
<text x="700" y="228" fill="#111111" font-size="11">dual-homed fibre uplinks</text>
<line x1="115" y1="235" x2="115" y2="262" stroke="#555555" stroke-width="2" />
<line x1="280" y1="235" x2="280" y2="262" stroke="#555555" stroke-width="2" />
<line x1="445" y1="235" x2="445" y2="262" stroke="#555555" stroke-width="2" />
<line x1="610" y1="235" x2="610" y2="262" stroke="#555555" stroke-width="2" />
<line x1="780" y1="235" x2="780" y2="262" stroke="#555555" stroke-width="2" />
<rect x="40" y="262" width="150" height="50" rx="8" fill="#e6fcf5" stroke="#2b8a3e" />
<text x="115" y="284" text-anchor="middle" font-weight="bold" fill="#111111">Line 1 ring</text>
<text x="115" y="301" text-anchor="middle" fill="#111111" font-size="11">MRP · PROFINET</text>
<rect x="205" y="262" width="150" height="50" rx="8" fill="#e6fcf5" stroke="#2b8a3e" />
<text x="280" y="284" text-anchor="middle" font-weight="bold" fill="#111111">Line 2 ring</text>
<text x="280" y="301" text-anchor="middle" fill="#111111" font-size="11">MRP · PROFINET</text>
<rect x="370" y="262" width="150" height="50" rx="8" fill="#e6fcf5" stroke="#2b8a3e" />
<text x="445" y="284" text-anchor="middle" font-weight="bold" fill="#111111">Line 3 ring</text>
<text x="445" y="301" text-anchor="middle" fill="#111111" font-size="11">MRP · PROFINET</text>
<rect x="535" y="262" width="150" height="50" rx="8" fill="#e6fcf5" stroke="#2b8a3e" />
<text x="610" y="284" text-anchor="middle" font-weight="bold" fill="#111111">Process + utilities</text>
<text x="610" y="301" text-anchor="middle" fill="#111111" font-size="11">ring · HART · APL</text>
<rect x="700" y="262" width="160" height="50" rx="8" fill="#e6fcf5" stroke="#2b8a3e" />
<text x="780" y="284" text-anchor="middle" font-weight="bold" fill="#111111">Warehouse</text>
<text x="780" y="301" text-anchor="middle" fill="#111111" font-size="11">ring · conveyors · AGV APs</text>
<line x1="115" y1="312" x2="115" y2="335" stroke="#555555" stroke-width="2" />
<line x1="280" y1="312" x2="280" y2="335" stroke="#555555" stroke-width="2" />
<line x1="445" y1="312" x2="445" y2="335" stroke="#555555" stroke-width="2" />
<line x1="610" y1="312" x2="610" y2="335" stroke="#555555" stroke-width="2" />
<line x1="780" y1="312" x2="780" y2="335" stroke="#555555" stroke-width="2" />
<rect x="40" y="335" width="150" height="50" rx="8" fill="#ffffff" stroke="#2b8a3e" />
<text x="115" y="357" text-anchor="middle" fill="#111111" font-size="12">PLC · drives · I/O</text>
<text x="115" y="374" text-anchor="middle" fill="#111111" font-size="12">HMI · vision · safety</text>
<rect x="205" y="335" width="150" height="50" rx="8" fill="#ffffff" stroke="#2b8a3e" />
<text x="280" y="357" text-anchor="middle" fill="#111111" font-size="12">PLC · drives · I/O</text>
<text x="280" y="374" text-anchor="middle" fill="#111111" font-size="12">HMI · vision · safety</text>
<rect x="370" y="335" width="150" height="50" rx="8" fill="#ffffff" stroke="#2b8a3e" />
<text x="445" y="357" text-anchor="middle" fill="#111111" font-size="12">PLC · drives · I/O</text>
<text x="445" y="374" text-anchor="middle" fill="#111111" font-size="12">HMI · vision · safety</text>
<rect x="535" y="335" width="150" height="50" rx="8" fill="#ffffff" stroke="#2b8a3e" />
<text x="610" y="357" text-anchor="middle" fill="#111111" font-size="12">Syrup room · CIP</text>
<text x="610" y="374" text-anchor="middle" fill="#111111" font-size="12">Chillers · boilers · meters</text>
<rect x="700" y="335" width="160" height="50" rx="8" fill="#ffffff" stroke="#2b8a3e" />
<text x="780" y="357" text-anchor="middle" fill="#111111" font-size="12">AS/RS · conveyors</text>
<text x="780" y="374" text-anchor="middle" fill="#111111" font-size="12">AGVs over Wi-Fi</text>
<text x="450" y="418" text-anchor="middle" fill="#111111" font-size="12">Safety functions use hard-wired circuits or certified safety protocols (PROFIsafe / CIP Safety) inside each cell.</text>
<text x="450" y="438" text-anchor="middle" fill="#111111" font-size="12">Real-time I/O traffic stays inside each ring; only supervisory data crosses the core.</text>
</svg>

#### Redundancy selection

| Mechanism | Typical recovery | Where to use in Plant Alpha | Notes |
| --- | --- | --- | --- |
| RSTP | Hundreds of ms to seconds, depending on topology size and settings [Unverified] | Core and distribution layers, office-grade segments | Do not use alone where I/O watchdogs are shorter than recovery |
| MRP (IEC 62439-2) | Profiles of 500, 200, 30, or 10 ms | Line cell rings of limited size | The ring manager blocks one ring port; ring size and profile are linked [Unverified for limits] |
| PRP / HSR (IEC 62439-3) | Zero | Critical links: controller to key servers, safety-adjacent controllers, SCADA servers | PRP needs two independent LANs, HSR uses a ring and special nodes |
| Link aggregation (LACP) | Under a second typically | Core-to-core and core-to-server uplinks | Needs switch support for multi-chassis aggregation for chassis diversity |
| Controller redundancy | Controller-specific | Process and utilities (high availability PLCs) | Network must provide two independent paths |

#### The recovery-time rule

An I/O connection fails if the network is disrupted for longer than the connection's watchdog. For a cyclic connection with update time $T_{cycle}$ and watchdog factor $N_{wd}$ (PROFINET default is commonly 3 missed cycles), the redundancy recovery time must satisfy:

$$T_{recovery} < N_{wd} \times T_{cycle}$$

For a general I/O connection with $T_{cycle} = 8$ ms and $N_{wd} = 3$:

$$N_{wd} \times T_{cycle} = 3 \times 8\ \text{ms} = 24\ \text{ms}$$

An MRP ring with the default 200 ms profile fails this condition, and every I/O device would drop its connection when a link breaks. Options:

- Use the 10 ms MRP profile (recovers inside the 24 ms budget).
- Raise the update time to 16 ms with a factor of 3 (48 ms budget) and use the 30 ms profile.
- Use PRP/HSR for that segment.

This calculation belongs in the design record for every redundant segment.

### Step 3: Protocol Selection

| Function | Selected protocol | Reason and alternatives |
| --- | --- | --- |
| Line I/O, drives, remote I/O | PROFINET IO RT (one protocol per line) | Real-time Ethernet with integrated device topology discovery. EtherNet/IP with CIP is an equivalent choice when the machine builders use it |
| Safety | PROFIsafe (or CIP Safety on EtherNet/IP lines) | Black-channel safety protocols run over the same network. Safety design is independent of network performance |
| Sensors in machines | IO-Link masters on the PROFINET network | Point-to-point sensor parameterisation and diagnostics |
| Process instruments | 4–20 mA with HART to remote I/O, Ethernet-APL for new installations | APL (10BASE-T1L, IEEE 802.3cg) gives two-wire Ethernet to field devices over long distances |
| Legacy devices | PROFIBUS DP through gateway | Isolated behind a gateway, with a retirement plan |
| Supervisory data (SCADA to PLC) | OPC UA (TCP 4840) with signing and encryption, or native EtherNet/IP or S7 where the vendor requires it | Secure, vendor-neutral, with information models |
| MES and historian | OPC UA from the supervisory zone, REST and ISA-95 messages (B2MML) toward the MES | Avoid direct PLC polling from the MES |
| Cloud analytics | MQTT with TLS (port 8883) via the DMZ, Sparkplug B payloads | Outbound only, with brokers in the DMZ |
| AGV fleet | VDA 5050 over MQTT (AGV to fleet manager) | Open interface between vehicles and master control, over OT Wi-Fi |
| Energy meters | Modbus TCP (port 502) through a gateway that is read-only | Simple, widely supported |
| CCTV | ONVIF and RTSP on a dedicated VLAN | Bandwidth heavy, so isolate |
| Time | PTP (IEEE 1588) in cells, NTP elsewhere | See Step 6 |
| Network management | SNMPv3, syslog, LLDP | Discovery and monitoring |

Principles behind the selection:

- **One real-time protocol per line** reduces troubleshooting cost, even if the plant overall is mixed.
- **Real-time traffic does not cross layer 3.** PROFINET RT and EtherNet/IP implicit I/O stay within a VLAN or ring, and only non-real-time supervisory traffic is routed.
- **Prefer secure protocols** (OPC UA with security, MQTT over TLS) at upper levels, and compensate for insecure legacy protocols (Modbus TCP) with segmentation and read-only gateways.

### Step 4: IP and VLAN Plan

The plan below allocates one VLAN and one subnet per zone, with a consistent numbering rule: the third octet reflects the VLAN or area.

| VLAN | Name | Subnet | Gateway |
| --- | --- | --- | --- |
| 10 | Network management | 10.10.10.0/24 | 10.10.10.1 |
| 30 | Operations (L3) | 10.10.30.0/24 | 10.10.30.1 |
| 40 | Supervisory (L2) | 10.10.40.0/24 | 10.10.40.1 |
| 60 | CCTV | 10.10.60.0/24 | 10.10.60.1 |
| 70 | OT Wi-Fi | 10.10.70.0/24 | 10.10.70.1 |
| 101 | Line 1 control | 10.10.101.0/24 | 10.10.101.1 |
| 102 | Line 2 control | 10.10.102.0/24 | 10.10.102.1 |
| 103 | Line 3 control | 10.10.103.0/24 | 10.10.103.1 |
| 110 | Process and utilities | 10.10.110.0/24 | 10.10.110.1 |
| 120 | Warehouse | 10.10.120.0/24 | 10.10.120.1 |
| 250 | Industrial DMZ | 10.10.250.0/24 | 10.10.250.1 |
| 251 | Vendor access | 10.10.251.0/27 | 10.10.251.1 |

Address allocation within each line subnet follows a fixed convention: for example .1 gateway, .2–.9 switches, .10–.49 controllers and HMIs, .50–.199 I/O and drives, .200–.249 reserved and spare, .250–.254 temporary and service.

#### Example: validating the plan with Python

```python
import ipaddress

# name, VLAN, subnet, planned devices
plan = [
    ("Mgmt", 10, "10.10.10.0/24", 60),
    ("L3 Ops", 30, "10.10.30.0/24", 40),
    ("L2 SCADA", 40, "10.10.40.0/24", 25),
    ("CCTV", 60, "10.10.60.0/24", 70),
    ("OT Wi-Fi", 70, "10.10.70.0/24", 30),
    ("Line1", 101, "10.10.101.0/24", 120),
    ("Line2", 102, "10.10.102.0/24", 120),
    ("Line3", 103, "10.10.103.0/24", 140),
    ("Utilities", 110, "10.10.110.0/24", 50),
    ("Warehouse", 120, "10.10.120.0/24", 45),
    ("DMZ", 250, "10.10.250.0/24", 12),
    ("Vendor", 251, "10.10.251.0/27", 6),
]

MAX_UTIL = 60.0   # design rule: at most 60 % of usable addresses used (N6 headroom)
networks = []
total = 0
for name, vlan, cidr, devices in plan:
    net = ipaddress.ip_network(cidr)
    usable = net.num_addresses - 2
    util = 100.0 * devices / usable
    flag = "  <-- exceeds headroom rule" if util > MAX_UTIL else ""
    print(f"{name}: VLAN {vlan}, {net}, usable={usable}, devices={devices}, util={util:.1f}%{flag}")
    networks.append(net)
    total += devices

overlaps = [(a, b) for i, a in enumerate(networks) for b in networks[i + 1:] if a.overlaps(b)]
print(f"Total devices: {total}")
print(f"Overlapping subnets: {overlaps if overlaps else 'none'}")
```

**Output**

```plaintext
Mgmt: VLAN 10, 10.10.10.0/24, usable=254, devices=60, util=23.6%
L3 Ops: VLAN 30, 10.10.30.0/24, usable=254, devices=40, util=15.7%
L2 SCADA: VLAN 40, 10.10.40.0/24, usable=254, devices=25, util=9.8%
CCTV: VLAN 60, 10.10.60.0/24, usable=254, devices=70, util=27.6%
OT Wi-Fi: VLAN 70, 10.10.70.0/24, usable=254, devices=30, util=11.8%
Line1: VLAN 101, 10.10.101.0/24, usable=254, devices=120, util=47.2%
Line2: VLAN 102, 10.10.102.0/24, usable=254, devices=120, util=47.2%
Line3: VLAN 103, 10.10.103.0/24, usable=254, devices=140, util=55.1%
Utilities: VLAN 110, 10.10.110.0/24, usable=254, devices=50, util=19.7%
Warehouse: VLAN 120, 10.10.120.0/24, usable=254, devices=45, util=17.7%
DMZ: VLAN 250, 10.10.250.0/24, usable=254, devices=12, util=4.7%
Vendor: VLAN 251, 10.10.251.0/27, usable=30, devices=6, util=20.0%
Total devices: 718
Overlapping subnets: none
```

Line 3 sits at 55.1% occupancy, close to the 60% rule. Its growth plan should include a second subnet or a larger prefix allocation reserved now, because renumbering a running line is costly.

#### Address and name management

- Use static addresses (or DHCP reservations) for controllers and servers, and device naming for PROFINET (the device name is stored in the device, and the controller assigns the IP).
- Keep a single source of truth for addresses (an IPAM tool or a controlled spreadsheet), and tie it to the asset inventory.
- Avoid public address space on the OT side. If the plant must connect to overlapping partner address ranges, use NAT at the vendor access boundary only.

### Step 5: Performance Engineering

#### Example: PROFINET load on a controller port

An RT frame with 64 bytes of I/O data carries: Ethernet header and VLAN tag 18 bytes, frame ID 2 bytes, I/O data 64 bytes, cycle counter and status 4 bytes, frame check sequence 4 bytes, plus 20 bytes of preamble and interframe gap:

$$18 + 2 + 64 + 4 + 4 + 20 = 112\ \text{bytes} = 896\ \text{bits}$$

A Line 1 PLC controls 80 general I/O devices at 8 ms and 20 fast devices at 2 ms. Each device exchanges one frame per direction per cycle, so per direction at the controller port:

$$R_{general} = \frac{80 \times 896\ \text{bit}}{8\ \text{ms}} = 8.96\ \text{Mbit/s} \qquad R_{fast} = \frac{20 \times 896\ \text{bit}}{2\ \text{ms}} = 8.96\ \text{Mbit/s}$$



$$R_{total} = 17.92\ \text{Mbit/s} \approx 17.9\%\ \text{of a 100 Mbit/s link}$$

Cyclic real-time traffic is well below saturation. A common design guideline is to keep the cyclic share of a link below about half of capacity so that acyclic traffic (diagnostics, alarms, engineering access) and bursts do not threaten the cycle. [Inference: this is a design margin, not a protocol rule.] Gigabit links are used on the controller and on ring uplinks where many devices share a ring segment.

#### Example: uplink oversubscription

If a line ring aggregates $N_{ports}$ access ports of speed $S_{access}$ onto an uplink of speed $S_{uplink}$:

$$\text{Oversubscription} = \frac{N_{ports} \times S_{access}}{S_{uplink}}$$

For 100 devices at 100 Mbit/s (10 Gbit/s of access capacity) with a 2 Gbit/s ring (two links in a ring act as one path for planning):

$$\frac{100 \times 100\ \text{Mbit/s}}{2000\ \text{Mbit/s}} = 5{:}1$$

That ratio is acceptable only because actual device traffic is a small fraction of port capacity, so the design should be checked with real traffic estimates, not port speeds. Vision systems and video are the usual exceptions, and they get their own links.

#### Example: end-to-end latency for a controller interlock

Two PLCs in the same ring exchange an interlock signal. The worst case crosses 11 switches. A 128-byte frame at 100 Mbit/s takes:

$$t_{ser} = \frac{128 \times 8}{100 \times 10^{6}} = 10.24\ \mu s$$

With store-and-forward switch latency of about 5 µs per hop (an assumption; check data sheets):

$$t_{path} \approx 11 \times (10.24 + 5)\ \mu s \approx 168\ \mu s$$

The network contributes under 0.2 ms. The controller scan time and the exchange cycle (for example 8 ms update plus two scans of 5 ms each) dominate the interlock latency and still meet the 50 ms requirement N4. If the target were 5 ms, the PLC program and update times would need attention, not the network.

#### Example: availability model

Treat the path from a line PLC to the supervisory servers as a chain of elements in series. A redundant pair is modelled as parallel elements:

$$A_{parallel} = 1 - (1 - a_1)(1 - a_2)$$

Assume single switch availability 0.999 for the distribution pair, 0.9995 for each core switch, and 0.9995 for the single access switch serving a device:

$$A_{core} = 1 - (1 - 0.9995)^2 = 0.99999975$$



$$A_{dist} = 1 - (1 - 0.999)^2 = 0.999999$$



$$A_{path} = A_{core} \times A_{dist} \times A_{access} \approx 0.99999975 \times 0.999999 \times 0.9995 \approx 0.99950$$

The expected downtime is about $8760 \times (1 - 0.9995) \approx 4.4$ hours per year for a device behind a single access switch. The redundant layers contribute almost nothing, and the single access switch dominates the result. This is the design insight: redundancy in the core cannot compensate for a single point of failure at the edge. Mitigations include ring topologies where each device has two paths, dual-homed critical devices (PRP), fast spare replacement, and moving critical devices to switches with redundant power. The model assumes independent failures, so common-cause failures (shared power, shared duct, firmware bugs) reduce real availability.

### Step 6: Quality of Service and Time Synchronisation

#### Traffic classes and marking

| Class | Examples | Layer 2 priority (PCP) | Layer 3 marking (DSCP) | Treatment |
| --- | --- | --- | --- | --- |
| Real-time control | PROFINET RT, EtherNet/IP implicit I/O | 6 (PROFINET RT is defined at priority 6) | Per protocol defaults | Strict priority queue, bounded rate |
| Time synchronisation | PTP | 7 or per profile | CS6/EF [Unverified for profile] | High priority |
| Network control | STP, MRP, LLDP | 7 | CS6 | High priority |
| Supervisory and HMI | OPC UA, alarms | 4 | AF31 or similar | Guaranteed minimum |
| Video | CCTV | 3 | AF41 or similar | Rate-limited |
| Best effort | Engineering, backups, office | 0 | 0 | Default |

Values here are design suggestions. Confirm each protocol's required markings and the switch queue implementation against vendor documentation.

#### Multicast handling

EtherNet/IP implicit I/O and PTP use multicast. Enable IGMP snooping with a querier on each VLAN carrying multicast I/O, and do not apply a blunt multicast storm control limit that would drop legitimate I/O traffic. Broadcast storm control is safe at a low percentage in control VLANs.

#### Time synchronisation design

- **Plant grandmaster:** a GNSS-disciplined PTP grandmaster clock with holdover, plus a second unit for redundancy.
- **Cell level:** switches act as PTP transparent or boundary clocks so that drive groups and motion axes share a time base within the 1 µs requirement N5.
- **Plant level:** NTP from the same reference to servers, HMIs, and PLCs that need only millisecond accuracy. The DMZ fetches external time only through a controlled path.
- **Validation:** monitor offset from master and path delay, alarm on sustained offsets, and keep logs for event correlation.

### Step 7: Wireless Design

Wireless serves AGVs, mobile HMIs, and handheld scanners. It is not used for real-time control inside the lines.

- **Site survey:** predictive and on-site survey for the warehouse, including metal racking reflections, and for washdown areas.
- **Standards:** Wi-Fi 6 or newer in 5 GHz and 6 GHz where regulation permits. The 2.4 GHz band is kept for legacy devices because of interference.
- **Roaming:** fast roaming (IEEE 802.11r with 802.11k/v) with a target below 50 ms (N9), tested with the actual AGV radios.
- **Security:** WPA3-Enterprise or WPA2-Enterprise with certificate-based authentication, separate SSIDs and VLANs for AGVs and handhelds, and the wireless controllers inside the OT security boundary.
- **Safety:** AGV safety functions (scanners, emergency stops) are on the vehicle and not dependent on the Wi-Fi link, and remote stop uses a certified safety wireless solution, not general Wi-Fi.

### Step 8: Security Design

#### Conduit and firewall rule matrix

All inter-zone traffic is denied by default. Only the flows below are allowed, each with a documented purpose.

| From | To | Protocol and port | Direction | Purpose |
| --- | --- | --- | --- | --- |
| Supervisory (SCADA servers) | Line control zones (PLCs) | OPC UA TCP 4840, or EtherNet/IP explicit TCP 44818 | SCADA initiates | Tag access, alarms |
| Operations (historian) | Supervisory (OPC UA servers) | OPC UA TCP 4840 | Historian initiates | Data collection |
| Operations (MES) | Supervisory | HTTPS or OPC UA | MES initiates | Recipe and order exchange |
| Operations (historian) | DMZ (historian replica) | Vendor replication protocol over TLS | Operations initiates (pull-through) | Publish data to the DMZ |
| DMZ | Enterprise IT | HTTPS and MQTT over TLS 8883 | DMZ or IT initiates, per design | Reporting and cloud analytics |
| Enterprise IT | Operations or lower | Denied | None | No direct IT access to OT |
| Vendor | DMZ (jump host) | HTTPS or RDP gateway with MFA | Vendor initiates | Time-limited support sessions |
| DMZ (jump host) | Target zone | RDP, vendor tool ports | Jump host initiates | Supervised maintenance |
| All zones | Management VLAN | SNMPv3, syslog, NTP | Devices to servers | Monitoring and time |
| Wi-Fi AGVs | Warehouse zone | MQTT (VDA 5050) over TLS | Vehicle initiates | Fleet communication |

Where possible, use outbound-initiated connections from the more trusted zone and avoid inbound connections into the control zones.

#### Example: access port and ACL configuration pattern

The syntax below is generic and resembles common managed-switch command lines. Command names and available options differ between vendors, so adapt it to the selected platform.

```plaintext
vlan 101
 name LINE1-CONTROL

interface GigabitEthernet1/0/5
 description Line1 PLC controller port
 switchport mode access
 switchport access vlan 101
 spanning-tree portfast
 spanning-tree bpduguard enable
 storm-control broadcast level 5.00
 lldp transmit
 lldp receive

ip access-list extended SUP-TO-LINE1
 permit tcp host 10.10.40.10 host 10.10.101.10 eq 4840
 permit tcp host 10.10.40.10 host 10.10.101.10 eq 44818
 deny   ip any any log

interface Vlan101
 ip address 10.10.101.1 255.255.255.0
 ip access-group SUP-TO-LINE1 in
```

Notes:

- Disable unused ports and place them in an unused VLAN.
- Use port security or 802.1X where devices support it. Many industrial devices do not support 802.1X, so use MAC-based allow lists and physical port locks for those.
- Do not enable features that interfere with real-time protocols (for example DHCP snooping on ports that rely on protocol-specific address assignment) without testing.

#### Remote access

- All vendor access goes through the DMZ gateway with multi-factor authentication, session recording, and time-limited accounts.
- Vendor devices never connect directly to a control zone.
- File transfer goes through a scanned staging area.
- Access is approved per session and logged against a work order.

#### Monitoring and detection

- Passive OT network monitoring through SPAN ports or taps, producing an asset inventory and detecting new devices, protocol anomalies, and unexpected communication paths.
- Central log collection (syslog) and SNMPv3 polling for switch health, with alarms on link flaps, topology changes, and ring manager events.
- Backup of switch and PLC configurations to a protected repository, with a restore tested for requirement N8.
- Patch and vulnerability management with maintenance windows, compensating controls for equipment that cannot be patched.

### Step 9: Cabling and Physical Infrastructure

- **Copper:** shielded Cat5e or better for 100 Mbit/s, up to 100 m per segment. M12 D-coded connectors in machine areas, with IP67 or IP69K rating in washdown zones. Follow the installation guideline of the chosen protocol organisation for cable type and colour coding.
- **Fibre:** OS2 single-mode between buildings and OM3 or OM4 multimode inside the plant for ring and uplink connections. Fibre also avoids ground potential differences and lightning-induced faults between buildings.
- **Separation from power:** maintain separation distances between data cables and power cables per the applicable installation standards (IEC 61918, ISO/IEC 11801-3 for industrial premises, EN 50174-2). Cross power cables at right angles.
- **Grounding and shielding:** shield grounding at both ends where equipotential bonding permits, per the installation guide.
- **Panels and enclosures:** industrial-rated switches with extended temperature range, redundant DC power inputs, DIN-rail mounting, and spare capacity of at least 30% in ports (N6).

**Example: access switch sizing for Line 1**

Of the 120 Line 1 devices, assume 50 are in daisy chains of 5 devices through integrated two-port switches (10 switch ports), and 70 attach directly. Required ports:

$$P = 10 + 70 = 80 \qquad P_{spare} = 80 \times 1.25 = 100$$

With 24-port access switches where 2 ports are reserved for ring connections (22 usable):

$$N_{switches} = \lceil 100 / 22 \rceil = 5$$

Daisy chains must stay short, since each additional device in a chain adds latency and a failure of a mid-chain device cuts off the devices behind it unless the chain closes into a ring.

### Step 10: Implementation, Testing, and Handover

```mermaid
gantt
    title Capstone Project Schedule
    dateFormat YYYY-MM-DD
    section Analysis
    Requirements and site survey :a1, 2026-11-02, 10d
    Risk assessment per IEC 62443-3-2 :a2, after a1, 7d
    section Design
    Architecture and addressing :b1, after a2, 10d
    Security zones and firewall rules :b2, after b1, 7d
    section Build
    Lab factory acceptance test :c1, after b2, 14d
    Installation and cabling :c2, after c1, 14d
    section Handover
    Site acceptance test and training :d1, after c2, 10d
    Documentation and sign-off :d2, after d1, 5d
```

#### Factory and site acceptance tests

| Test | Method | Pass criterion |
| --- | --- | --- |
| Ring failover | Unplug a ring link while cyclic I/O runs | No I/O connection loss, recovery time under the segment budget (N2) |
| Core failover | Power off Core A, then Core B | Supervisory data continues within the design recovery time |
| Controller restart | Restart a PLC and the SCADA server | Connections re-establish automatically |
| Broadcast storm | Inject controlled broadcast traffic into a test VLAN | Storm control limits impact, other VLANs unaffected |
| Throughput | Traffic generator on uplinks | No loss below the design load, measured oversubscription as designed |
| Latency | Timestamped interlock between two PLCs | Under the N4 limit with margin |
| Time sync | PTP monitoring over 24 hours | Offset below 1 µs in motion groups, below 10 ms plant-wide (N5) |
| Wireless roaming | AGV drive test through all access points | Roaming below 50 ms, no fleet session loss (N9) |
| Security | Verify default-deny, attempt blocked flows, scan from IT side | Only listed flows work, no direct IT-to-control path |
| Remote access | Vendor session through jump host | MFA enforced, session recorded, access expires |
| Backup and restore | Replace a switch from backup | Configured and in service within 30 minutes (N8) |
| Power loss | Remove one power feed to switches | Switches stay up on the second feed |

#### Handover documentation

- Network architecture and topology diagrams per zone.
- IP, VLAN, and device name plan with ownership.
- Cable and fibre schedule, patch panel and port maps.
- Switch, router, firewall, and controller configurations and backups.
- Redundancy design record with recovery-time calculations per segment.
- Security zone and conduit document, firewall rule justification, and risk assessment.
- Test reports (FAT, SAT) with measured values.
- Operations manual: monitoring, alarm response, change management, backup and restore, spare parts list.
- Training records.

### Risk Register

| Risk | Impact | Mitigation |
| --- | --- | --- |
| MRP recovery longer than watchdog | Line stops on any link fault | Verify the recovery rule per segment, choose the profile or PRP, test in FAT |
| Single access switch failure | Loss of a cell | Ring topology, dual-homed critical devices, hot spares |
| Mixed vendor interoperability issues | Delays at commissioning | Early lab integration with real devices, conformance certificates |
| Legacy PROFIBUS devices | Obsolete, hard to support | Gateway isolation and a retirement plan |
| Flat network growth | Broadcast and security issues | VLAN per zone, address headroom, change control |
| Insecure vendor access | Intrusion path | DMZ gateway, MFA, session recording |
| Unpatched embedded systems | Exploitable vulnerabilities | Segmentation, monitoring, compensating controls, vendor patch process |
| Wireless coverage gaps in the warehouse | AGV stoppages | Survey, validation drive tests, margin in design |
| Time synchronisation failure | Wrong event ordering, motion faults | Redundant grandmaster, offset monitoring |
| Undocumented changes | Lost knowledge, outages | Change management, automated configuration backups |

### Common Pitfalls

- **Designing from port speed, not from traffic and timing budgets.** The cyclic budget, recovery time, and watchdog factor drive the design.
- **Layer-3 routing of real-time I/O,** which breaks protocols that rely on layer 2 and adds latency.
- **Putting the whole plant in one flat VLAN,** which spreads broadcasts and removes any security boundary.
- **Treating redundancy in the core as availability for the plant,** while access switches remain single points of failure.
- **Leaving the DMZ out,** or allowing inbound connections from IT into control zones.
- **Enabling IT features that break OT protocols,** such as blunt multicast limits, DHCP snooping, or aggressive port security, without testing.
- **Ignoring physical-layer quality:** poor shielding, wrong connectors, and cable routing near power cables cause intermittent faults that look like protocol problems.
- **No growth plan,** so address space and ports run out within a few years.
- **No tested restore procedure,** so recovery from a failed switch depends on tribal knowledge.
- **Skipping documentation and handover,** which makes the design unmaintainable.

### Capstone Deliverables and Grading Rubric

| Deliverable | Content | Weight |
| --- | --- | --- |
| Requirements document | Functional and non-functional requirements with measurable targets | 10% |
| Architecture and zoning | Purdue mapping, zones, conduits, justification | 15% |
| Topology and redundancy | Diagram, redundancy choices, recovery-time calculations | 15% |
| Protocol and addressing plan | Protocol table with rationale, VLAN and IP plan with headroom | 15% |
| Performance analysis | Bandwidth, latency, availability, oversubscription calculations | 15% |
| Security design | Rule matrix, remote access, monitoring, configuration pattern | 15% |
| Test and commissioning plan | FAT and SAT cases with pass criteria, schedule | 10% |
| Documentation quality and risk register | Clarity, completeness, traceability to requirements | 5% |

A strong submission shows traceability: each design decision references the requirement it satisfies and each requirement maps to a test.

**Key Points**

- A plant network design starts from measurable requirements (availability, recovery time, cycle time, latency, growth, security level), and every later decision is traced back to them.
- Zone and conduit partitioning (IEC 62443 with the Purdue model) places real-time traffic inside cells and sends only the data other zones need through firewalled conduits and an industrial DMZ.
- The recovery rule $T_{recovery} < N_{wd} \times T_{cycle}$ decides which redundancy mechanism (MRP profile, RSTP, PRP/HSR) is acceptable for each segment.
- One real-time protocol per line, secure protocols at the upper levels, gateways and segmentation for legacy and insecure protocols.
- Address and VLAN plans need headroom and a consistent convention, and should be validated by script or tooling.
- Quantitative models for load, latency, and availability expose real weak points, such as the single access switch that dominates plant availability.
- QoS, multicast handling, and PTP must be configured deliberately and tested, since generic IT defaults can break industrial protocols.
- Security is designed in: default-deny conduits, brokered remote access, monitoring, and tested backup and restore.
- Acceptance testing with measurable pass criteria and complete handover documentation make the design operable.

**Conclusion**

A complete plant network design is the integration of many individual disciplines under one set of measurable requirements. The most valuable habits are quantitative: compute cyclic loads, check recovery times against watchdogs, model availability including the edge, and validate address plans. Combined with a zone-based security architecture, a tested operations process, and clear documentation, these habits turn a collection of protocols and devices into a network that meets production needs for decades. The same method scales from a small machine cell to a multi-site enterprise, with only the numbers and the number of zones changing.

**Related Topics**

- IEC 62443-3-2 risk assessment and zone and conduit modelling workshops
- IEC 62439 redundancy protocols (MRP, PRP, HSR) in depth
- PROFINET and EtherNet/IP commissioning and diagnostics
- OPC UA information modelling and security configuration
- MQTT Sparkplug B for plant-to-cloud architectures
- Ethernet-APL for process instrumentation
- Time-Sensitive Networking (TSN) for converged plant networks
- OT network monitoring, asset inventory, and incident response
- Network digital twins and simulation for design validation
- Lifecycle management: change control, patching, and obsolescence planning
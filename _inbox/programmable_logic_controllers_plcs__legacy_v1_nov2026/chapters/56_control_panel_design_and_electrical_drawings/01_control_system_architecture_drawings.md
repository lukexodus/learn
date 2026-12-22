## Control System Architecture Drawings


### Overview

A control system architecture drawing is a high-level diagram that shows how the major elements of an automation system are organized and connected: field devices, remote I/O, PLCs, drives, networks, operator interfaces, servers, power sources, and links to external systems. It answers the question "what is in this system and how does it communicate?" before any wiring detail is shown.

Architecture drawings are the first documents produced in a control panel and electrical design package, and they are the reference from which later drawings (power distribution, schematics, terminal layouts, panel layouts, network diagrams) are derived. They serve several audiences:

- **Project managers and clients**: scope confirmation, equipment count, cost and schedule estimation.
- **Control engineers**: allocation of I/O, controllers, and network segments.
- **Electrical designers**: input for panel sizing, power budgets, and detailed schematics.
- **Commissioning and maintenance staff**: a map for troubleshooting and for locating equipment and network paths.
- **IT and cybersecurity staff**: identification of network boundaries, zones, and data flows.
- **Reviewers and auditors**: evidence of design intent, redundancy, and compliance with specifications.

**Terminology refresher**

- **PLC (Programmable Logic Controller)**: an industrial computer that executes control logic cyclically, reading inputs and writing outputs.
- **Remote I/O (RIO)**: input/output modules located away from the controller and connected through a fieldbus or industrial Ethernet.
- **HMI (Human-Machine Interface)**: a local display or panel through which operators view and command the process.
- **SCADA (Supervisory Control and Data Acquisition)**: server-based software that collects data from controllers, provides plant-wide visualization, alarming, and logging.
- **VFD (Variable Frequency Drive)**: a power converter that controls AC motor speed.
- **Fieldbus / industrial Ethernet**: digital communication networks (for example PROFINET, EtherNet/IP, Modbus TCP, PROFIBUS, DeviceNet, IO-Link) linking controllers and devices.
- **P&ID (Piping and Instrumentation Diagram)**: a process drawing showing equipment, piping, instruments, and control loops. It is a common upstream input to architecture drawings.
- **Single-line (one-line) diagram**: a simplified electrical diagram showing power distribution with one line representing all conductors.
- **Network topology**: the arrangement of nodes and links (star, line, ring, tree).
- **Demilitarized zone (DMZ)**: a network segment placed between two security zones to mediate traffic.

> Drawing conventions, symbols, and required content differ between companies, industries, and regions. Always follow the project specification, the client's drawing standards, and the applicable standards for your jurisdiction.

### Role in the Drawing Package

Architecture drawings sit at the top of a hierarchy of design documents. Detail increases and scope narrows at each level.

| Level | Document | Primary content | Typical audience |
| --- | --- | --- | --- |
| 1 | Process description, P&IDs, functional specification | What the process does, control philosophy | Process and controls engineers |
| 2 | **Control system architecture drawing** | Major components, networks, interconnections | All stakeholders |
| 3 | Network diagram | IP addressing, switches, VLANs, protocols | Controls and IT |
| 3 | Power distribution single-line diagram | Supply, protection, transformers, panel feeders | Electrical designers |
| 3 | I/O list and I/O allocation | Signal list, module assignment | Controls engineers |
| 4 | Electrical schematics (ladder or wiring diagrams) | Circuit detail, device connections | Panel builders, technicians |
| 4 | Panel layout and back-panel drawings | Physical placement, dimensions | Panel shop |
| 5 | Terminal and cable schedules, field wiring diagrams | Terminals, cable tags, routing | Installers |
| 5 | Bill of materials (BOM) | Parts, quantities, part numbers | Procurement |

**Key Points**

- The architecture drawing must agree with every lower-level drawing. Any change to the controller count, network topology, or panel location should be reflected here first, then propagated downward.
- It is a communication tool, not a wiring document. Show structure and relationships, not individual conductors.

### Architecture Drawing Types

Several related views are often grouped under the term "architecture drawing". Each shows a different aspect of the same system.

| Drawing type | What it shows | Typical use |
| --- | --- | --- |
| System block diagram | Major components and their relationships at a high level | Proposals, kickoff, scope definition |
| Control system architecture (layered) | Levels from field to enterprise (Purdue-style layers) | System design, cybersecurity zoning |
| Network architecture | Switches, links, topology, protocols, redundancy paths | Network design and commissioning |
| Power architecture | Power sources, UPS, supplies, distribution to panels | Power budgeting and protection |
| Communication / data flow | Data paths between devices and servers with protocols | Interface specification |
| Panel interconnection diagram | Panels or cabinets and the cables or networks between them | Multi-panel installations |
| Safety system architecture | Safety controllers, safety I/O, e-stops, safety networks | Safety functional design |
| Redundancy architecture | Duplicate controllers, networks, power paths | High-availability systems |

Smaller projects may combine several of these onto one sheet. Larger projects separate them to keep each sheet readable.

### Layered Reference Model

A widely used way to organize control system architecture is a layered (hierarchical) model, often based on the Purdue Enterprise Reference Architecture and its adoption in ISA/IEC 62443 zone and conduit thinking. The levels group devices by function.

| Level | Name | Typical equipment |
| --- | --- | --- |
| 0 | Process / field | Sensors, transmitters, actuators, valves, motors |
| 1 | Basic control | PLCs, DCS controllers, safety controllers, remote I/O, drives |
| 2 | Area supervisory | Local HMIs, SCADA servers for the area, engineering workstations |
| 3 | Site operations | Historian, site-level SCADA, batch/MES, domain services |
| 3.5 | Industrial DMZ | Firewalls, jump servers, data diodes, replicated servers |
| 4 | Business / enterprise | ERP, business networks |
| 5 | External / cloud | Enterprise services, remote vendor access, cloud analytics |

The precise numbering and level names vary between organizations, and modern architectures with edge computing and IIoT do not always fit neatly into the hierarchy. Use the model as an organizing aid, not as a rigid rule.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="760" height="520" role="img">
<title>Layered Control System Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="520" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Layered Control System Architecture (svg_diagram)</text>
<rect x="40" y="45" width="680" height="52" rx="6" fill="#ededed" stroke="#333333" />
<text x="60" y="68" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Level 4/5: Enterprise</text>
<text x="60" y="86" font-family="sans-serif" font-size="11" fill="#111111">ERP, business systems, remote access, cloud services</text>
<rect x="40" y="107" width="680" height="40" rx="6" fill="#f8cecc" stroke="#333333" />
<text x="380" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Level 3.5: Industrial DMZ (firewalls, jump host)</text>
<rect x="40" y="157" width="680" height="62" rx="6" fill="#f4d9f4" stroke="#333333" />
<text x="60" y="180" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Level 3: Site Operations</text>
<text x="60" y="198" font-family="sans-serif" font-size="11" fill="#111111">Historian, SCADA servers (redundant), engineering workstation</text>
<rect x="40" y="229" width="680" height="62" rx="6" fill="#fff2cc" stroke="#333333" />
<text x="60" y="252" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Level 2: Area Supervisory</text>
<text x="60" y="270" font-family="sans-serif" font-size="11" fill="#111111">Operator HMI stations, local panel HMIs</text>
<rect x="40" y="301" width="680" height="62" rx="6" fill="#d6ecff" stroke="#333333" />
<text x="60" y="324" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Level 1: Basic Control</text>
<text x="60" y="342" font-family="sans-serif" font-size="11" fill="#111111">PLCs, safety controller, remote I/O, VFDs</text>
<rect x="40" y="373" width="680" height="62" rx="6" fill="#e2f0d9" stroke="#333333" />
<text x="60" y="396" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Level 0: Process / Field</text>
<text x="60" y="414" font-family="sans-serif" font-size="11" fill="#111111">Sensors, valves, motors, e-stops, instruments</text>
<line x1="380" y1="97" x2="380" y2="107" stroke="#333333" stroke-width="2" />
<line x1="380" y1="147" x2="380" y2="157" stroke="#333333" stroke-width="2" />
<line x1="380" y1="219" x2="380" y2="229" stroke="#333333" stroke-width="2" />
<line x1="380" y1="291" x2="380" y2="301" stroke="#333333" stroke-width="2" />
<line x1="380" y1="363" x2="380" y2="373" stroke="#333333" stroke-width="2" />
<text x="380" y="470" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Conduits between levels are controlled and documented</text>
<text x="380" y="490" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Lower levels depend on fewer external services and have higher availability needs</text>
</svg>

### Content of an Architecture Drawing

#### Elements to Show

| Element | Information to include |
| --- | --- |
| Controllers | Tag/name, model or family, location (panel ID), role (primary, safety, motion) |
| Remote I/O | Station name, communication type, location, number of modules or channels (if known) |
| Drives and motor controllers | Tag, rating (if relevant), network connection, location |
| Operator interfaces | HMI tags, size or type, location, connection |
| Servers and workstations | SCADA, historian, engineering station, with redundancy indication |
| Network infrastructure | Switches, routers, firewalls, media converters, wireless access points |
| Network links | Medium (copper, fiber), protocol, speed, topology, redundancy protocol |
| Field instrumentation groups | Instrument classes or areas, connection type (hardwired, HART, fieldbus, IO-Link) |
| Power sources | Incoming supply, UPS, power supplies, distribution points (in the power view) |
| Panels and enclosures | Panel ID, location, and what each contains |
| External interfaces | Interconnections to other systems (third-party PLCs, package units, MES, ERP) |
| Safety elements | Safety controllers, safety I/O, safety networks, e-stop chains |
| Security boundaries | Firewalls, zone borders, remote access paths |
| Legend and notes | Symbol meanings, line types, assumptions, revision history |

#### Information to Omit

Keep architecture drawings uncluttered. These details belong elsewhere:

- Individual wire numbers, terminal numbers, and cable core assignments.
- Complete signal lists and per-channel I/O assignments.
- Full IP address tables for large systems (a summary or reference to the network diagram is better).
- Detailed power circuit protection ratings, unless the sheet is a power architecture.

### Symbols and Conventions

#### Equipment Representation

There is no single universal symbol set for architecture diagrams. Common practice is to use labeled rectangles and simple icons with a legend. Where formal symbols apply, use the relevant standards.

| Subject | Commonly referenced standard (verify current edition) |
| --- | --- |
| Electrical schematic symbols | IEC 60617, IEEE/ANSI Y32.2 / ANSI/IEEE 315 |
| Reference designations and tagging | IEC 81346, IEC 61346, project-specific tagging |
| Instrumentation and P&ID symbols | ISA-5.1 |
| Binary logic and function diagrams | IEC 60617 |
| Documentation of electrical equipment | IEC 61082, IEC 62023 |
| Control panel construction | IEC 61439, UL 508A, NFPA 79, IEC 60204-1 |
| Cybersecurity zones and conduits | ISA/IEC 62443 |

> Which standards apply depends on the region, the industry, the client specification, and the legal framework. The list is a starting point and does not replace the project specification.

#### Line Styles

Use a consistent line style system and describe it in the legend. A typical scheme:

| Line style | Typical meaning |
| --- | --- |
| Solid, heavy | Primary network backbone (for example Ethernet fiber) |
| Solid, medium | Ethernet copper or fieldbus link |
| Dashed | Redundant or backup path, or wireless link |
| Dotted | Optional or future connection |
| Double line | Safety network or safety-related connection |
| Color-coded | Different protocols or network segments (for example control network, device network, safety, management) |

Do not rely on color alone. Prints may be monochrome, and some readers are color-blind. Add line labels, patterns, or markers in addition to color.

#### Labeling

Every device and link should carry:

- A unique **tag** following the project tagging convention (for example `PLC-01`, `RIO-03`, `HMI-02`, `SW-A1`).
- A short **description** or function.
- A **location or panel reference** (for example `CP-100`).
- For links: **protocol**, **medium**, and **speed or type** where relevant (for example `PROFINET, Cu, 100 Mbit/s`).

### Network Topologies in Architecture Drawings

The chosen topology determines cabling cost, fault tolerance, and recovery time, so it should be visible on the architecture drawing.

| Topology | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Star | Each device connects to a central switch | Easy to troubleshoot, device failure is isolated | Switch is a single point of failure, more cabling |
| Line (daisy chain) | Devices connected in series, often through built-in switch ports | Minimal cabling | One break can isolate all downstream devices |
| Ring | Line closed on itself, with a manager or protocol that blocks one link | Single-fault tolerant, moderate cabling | Recovery time depends on protocol and ring size |
| Tree | Hierarchy of switches | Scales to larger sites | Upper-level switches are critical |
| Dual network (parallel) | Two independent networks, devices connect to both | Very high availability | Higher cost and complexity |
| Mesh | Multiple interconnections between switches | Resilient | Complex to design and manage |

Typical redundancy protocols shown on drawings include Rapid Spanning Tree Protocol (RSTP), Media Redundancy Protocol (MRP), Device Level Ring (DLR), Parallel Redundancy Protocol (PRP), and High-availability Seamless Redundancy (HSR). Supported protocols and recovery times depend on the equipment and the version, so reference the manufacturer data.

The effect of topology on availability can be estimated by comparing a series chain with a ring. For a line of $n$ devices each reachable only through the previous ones, the number of devices lost on a single link failure at position $k$ is $n - k + 1$. For a ring, a single link failure leaves all devices reachable, with a recovery interruption $T_{rec}$ determined by the protocol.

**Example**

A line of 8 remote I/O stations loses on average the following number of stations for a single random link break (assuming one link between the controller and station 1 and one between each consecutive pair, giving 8 equally likely failures):

$$\bar{N}_{lost} = \frac{1}{8}\sum_{k=1}^{8} (8 - k + 1) = \frac{8 + 7 + \dots + 1}{8} = \frac{36}{8} = 4.5$$

The same 8 stations in a ring (with one additional link closing the ring) lose none after the protocol reconverges. The architecture drawing should make this difference visible by drawing the closing link and labeling the redundancy protocol.

### Architecture Example: Packaging Line

The following illustrative example shows the kind of content found on a system architecture drawing for a small to mid-size line with one main controller, two remote I/O stations, three drives, and a supervisory layer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 560" width="800" height="560" role="img">
<title>Packaging Line Control Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="560" fill="#ffffff" stroke="#999999" />
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Packaging Line Control Architecture (svg_diagram)</text>
<rect x="60" y="50" width="170" height="50" rx="6" fill="#f4d9f4" stroke="#333333" />
<text x="145" y="72" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">SCADA-01</text>
<text x="145" y="89" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Control room, Server Rack</text>
<rect x="320" y="50" width="170" height="50" rx="6" fill="#f4d9f4" stroke="#333333" />
<text x="405" y="72" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">HIST-01</text>
<text x="405" y="89" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Historian server</text>
<rect x="580" y="50" width="170" height="50" rx="6" fill="#f4d9f4" stroke="#333333" />
<text x="665" y="72" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">EWS-01</text>
<text x="665" y="89" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Engineering workstation</text>
<line x1="145" y1="100" x2="145" y2="140" stroke="#333333" stroke-width="2" />
<line x1="405" y1="100" x2="405" y2="140" stroke="#333333" stroke-width="2" />
<line x1="665" y1="100" x2="665" y2="140" stroke="#333333" stroke-width="2" />
<line x1="145" y1="140" x2="665" y2="140" stroke="#333333" stroke-width="4" />
<text x="400" y="134" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Supervisory LAN, Ethernet, 1 Gbit/s fiber backbone</text>
<rect x="320" y="165" width="170" height="40" rx="6" fill="#fff2cc" stroke="#333333" />
<text x="405" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">SW-01 Core switch</text>
<line x1="405" y1="140" x2="405" y2="165" stroke="#333333" stroke-width="3" />
<line x1="405" y1="205" x2="405" y2="240" stroke="#333333" stroke-width="3" />
<rect x="320" y="240" width="170" height="64" rx="6" fill="#d6ecff" stroke="#333333" />
<text x="405" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">PLC-01 (CP-100)</text>
<text x="405" y="279" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Main line controller</text>
<text x="405" y="293" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Standard + safety</text>
<rect x="60" y="250" width="170" height="44" rx="6" fill="#fff2cc" stroke="#333333" />
<text x="145" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">HMI-01 (CP-100)</text>
<text x="145" y="286" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">15 in touch panel</text>
<line x1="230" y1="272" x2="320" y2="272" stroke="#333333" stroke-width="2" />
<text x="275" y="266" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#111111">Ethernet</text>
<line x1="405" y1="304" x2="405" y2="335" stroke="#333333" stroke-width="3" />
<line x1="130" y1="335" x2="680" y2="335" stroke="#333333" stroke-width="3" />
<text x="405" y="329" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Control network, PROFINET ring (MRP), copper 100 Mbit/s</text>
<line x1="130" y1="335" x2="130" y2="370" stroke="#333333" stroke-width="2" />
<line x1="290" y1="335" x2="290" y2="370" stroke="#333333" stroke-width="2" />
<line x1="450" y1="335" x2="450" y2="370" stroke="#333333" stroke-width="2" />
<line x1="610" y1="335" x2="610" y2="370" stroke="#333333" stroke-width="2" />
<line x1="680" y1="335" x2="680" y2="352" stroke="#333333" stroke-width="2" />
<rect x="55" y="370" width="150" height="62" rx="6" fill="#e2f0d9" stroke="#333333" />
<text x="130" y="392" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111111">RIO-01 (JB-10)</text>
<text x="130" y="408" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Infeed conveyor I/O</text>
<rect x="215" y="370" width="150" height="62" rx="6" fill="#e2f0d9" stroke="#333333" />
<text x="290" y="392" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111111">RIO-02 (JB-20)</text>
<text x="290" y="408" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Packer I/O</text>
<rect x="375" y="370" width="150" height="62" rx="6" fill="#fce4d6" stroke="#333333" />
<text x="450" y="392" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111111">VFD-01 / 02</text>
<text x="450" y="408" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Conveyor drives (MCC-1)</text>
<rect x="535" y="370" width="150" height="62" rx="6" fill="#fce4d6" stroke="#333333" />
<text x="610" y="392" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111111">VFD-03</text>
<text x="610" y="408" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Packer drive (MCC-1)</text>
<line x1="680" y1="352" x2="680" y2="352" stroke="#333333" stroke-width="2" />
<line x1="130" y1="432" x2="130" y2="470" stroke="#333333" stroke-width="1.5" />
<line x1="290" y1="432" x2="290" y2="470" stroke="#333333" stroke-width="1.5" />
<rect x="55" y="470" width="310" height="44" rx="6" fill="#ededed" stroke="#333333" />
<text x="210" y="490" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Field devices: sensors, photo-eyes, valves, e-stops</text>
<text x="210" y="505" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Hardwired 24 V DC and 4-20 mA</text>
<rect x="470" y="470" width="280" height="44" rx="6" fill="#ededed" stroke="#333333" />
<text x="610" y="490" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Motors M1 to M3 (400 V AC, 3-phase)</text>
<text x="610" y="505" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Power from MCC-1, not shown here</text>
<line x1="450" y1="432" x2="450" y2="450" stroke="#333333" stroke-width="1.5" />
<line x1="610" y1="432" x2="610" y2="470" stroke="#333333" stroke-width="1.5" />
<line x1="450" y1="450" x2="610" y2="450" stroke="#333333" stroke-width="1.5" />
<text x="400" y="545" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#555555">Illustrative example. Tags, protocols, and ratings are placeholders for a real project.</text>
</svg>

The same architecture can be written as a structured device and link list that complements the drawing:

| Tag | Device | Location | Role | Connected to | Link |
| --- | --- | --- | --- | --- | --- |
| SCADA-01 | SCADA server | Control room | Supervision, alarms | SW-01 | Ethernet, fiber |
| HIST-01 | Historian server | Control room | Data logging | SW-01 | Ethernet, fiber |
| EWS-01 | Engineering workstation | Control room | Programming | SW-01 | Ethernet, copper |
| SW-01 | Managed core switch | CP-100 | Network backbone | PLC-01, HMI-01, servers | Ethernet |
| PLC-01 | Main controller (standard and safety) | CP-100 | Line control | SW-01, ring | Ethernet, PROFINET |
| HMI-01 | Operator panel | CP-100 door | Local operation | PLC-01 | Ethernet |
| RIO-01, RIO-02 | Remote I/O stations | JB-10, JB-20 | Distributed I/O | Ring | PROFINET, copper |
| VFD-01 to 03 | Variable frequency drives | MCC-1 | Motor control | Ring | PROFINET, copper |

### Power Architecture

A power architecture drawing (or a power section on the control architecture sheet) shows how electrical energy reaches the control system. It is closely related to the single-line diagram but concentrates on control power.

| Element | Details to show |
| --- | --- |
| Incoming supply | Voltage, phases, frequency, source designation |
| Main disconnect and protection | Device tag, rating |
| Transformers | Primary and secondary voltage, kVA |
| Control power supplies | 24 V DC supplies, redundancy modules, ratings |
| UPS | Rating, runtime, loads supported |
| Distribution to panels | Feeder tags, protection devices |
| Critical and non-critical loads | Separation of loads on UPS and non-UPS circuits |
| Grounding and bonding | Reference to the grounding scheme |

#### Power Budget

A simple budget ensures each supply is sized for its load with margin.

$$P_{load} = \sum_{i=1}^{n} P_i$$



$$P_{supply,req} = \frac{P_{load}}{\eta_{allowed}} \times (1 + m)$$

where $P_i$ are the individual load powers, $\eta_{allowed}$ is the maximum allowed loading factor of the supply (for example 0.8 to keep headroom), and $m$ is the growth margin for future expansion.

**Example**

For a 24 V DC control circuit, the loads are: PLC rack 45 W, 40 digital input channels at an average of 0.15 W, 24 digital output channels with 4 W of average load, and 6 field instruments at 0.6 W:

$$P_{load} = 45 + (40 \times 0.15) + (24 \times 4) + (6 \times 0.6) = 45 + 6 + 96 + 3.6 = 150.6\ \text{W}$$

Using $\eta_{allowed} = 0.8$ and a growth margin $m = 0.2$:

$$P_{supply,req} = \frac{150.6}{0.8} \times 1.2 = 225.9\ \text{W}$$

The nominal DC current at 24 V is $225.9 / 24 \approx 9.4$ A. A standard 10 A supply is a candidate, and the final selection depends on inrush, temperature derating, and the supply datasheet. If a redundant pair is used, each supply must be able to carry the full load alone.

### Network Architecture Details

A dedicated network architecture drawing adds the information needed to implement and secure the network.

| Item | Content |
| --- | --- |
| Switch list | Tag, model, location, role (core, distribution, access) |
| Port assignment | Port-to-device mapping for uplinks and critical devices |
| VLAN plan | VLAN ID, purpose, subnet |
| IP addressing scheme | Subnets per segment, reserved ranges, static versus DHCP |
| Protocols | Industrial protocols used on each segment |
| Redundancy | Ring manager designation, protocol settings, redundant paths |
| Time synchronization | Source (NTP, PTP), distribution path |
| Security boundaries | Firewalls, zone and conduit identification, remote access |
| Cable specifications | Category (for example Cat5e or Cat6), fiber type, maximum lengths |

#### Segment Length and Bandwidth Checks

Twisted-pair Ethernet segments are limited to roughly 100 m between active devices under common standards, and fiber segments depend on the transceiver and fiber type. Verify against the equipment data sheets and cabling standards.

A basic bandwidth check for a cyclic I/O network adds up the cyclic traffic from all devices:

$$B_{total} = \sum_{i=1}^{n} \frac{8 \, (S_i + O)}{T_{cyc,i}}$$

where $S_i$ is the payload size in bytes for device $i$, $O$ is the per-frame overhead in bytes, and $T_{cyc,i}$ is its update cycle in seconds. The result should stay well below the link capacity, with a conservative planning ceiling (a common rule of thumb is to keep cyclic traffic at roughly 30% to 50% of link bandwidth to leave room for acyclic and diagnostic traffic [Inference: the appropriate ceiling depends on the protocol and the design guidelines of the vendor]).

**Example**

With 30 devices, each exchanging $S = 64$ bytes of payload plus $O = 60$ bytes of overhead every $T_{cyc} = 8$ ms:

$$B_{total} = 30 \times \frac{8 \times (64 + 60)}{0.008} = 30 \times 124{,}000 = 3.72\ \text{Mbit/s}$$

On a 100 Mbit/s link this is about 3.7% utilization per direction as counted here, which leaves wide margin. A 1 ms cycle would raise the figure by a factor of eight, to about 30 Mbit/s (about 30%).

### Safety System Architecture

Safety functions (emergency stop, light curtains, safety door interlocks, safe torque off) are shown separately or highlighted on the main drawing.

| Item | Content |
| --- | --- |
| Safety controller | Integrated safety PLC, standalone safety controller, or safety relay |
| Safety I/O | Distributed safety I/O stations and their network |
| Safety network | Protocol (for example PROFIsafe, CIP Safety, FSoE) and link to the standard network |
| Safety devices | E-stops, interlock switches, light curtains, safety mats, enabling devices |
| Safe outputs | Safety contactors, safe torque off inputs on drives |
| Reset and muting | Reset devices and muting sensors |
| Performance requirement | Required performance level (PL) or safety integrity level (SIL) per function, referencing the risk assessment |

Safety-related connections should be easy to distinguish on the drawing, for example by a double line or a distinct color combined with a label. The drawing documents the architecture, while the safety requirement specification, risk assessment, and verification calculations are separate documents that must be kept consistent with it.

### Redundancy Architecture

When the design includes redundancy, the drawing must show every duplicated element and its relationship.

| Element | What to show |
| --- | --- |
| Redundant controllers | Both units, the synchronization link(s), and the I/O network connections |
| Redundant networks | Both paths, switch pairs, and which devices are dual-connected |
| Redundant power | Two supplies, decoupling or redundancy module, separate feeds |
| Redundant servers | Active and standby with their heartbeat link |
| Shared dependencies | Items that are still single points of failure (switches, shared cable trays, a single UPS) |

A common review technique is to trace a single-point-of-failure walk across the drawing: remove each element or link in turn and confirm that the function remains available. Any element whose removal stops a critical function should be either justified or duplicated.

### Interfaces to External Systems

Architecture drawings should make boundaries and ownership explicit.

| Interface | Information to document |
| --- | --- |
| Third-party equipment (packaged units, OEM machines) | Vendor, controller type, protocol, data exchanged, responsibility split |
| Other plant control systems | System name, protocol, direction of data, exchange method |
| Enterprise systems (MES, ERP, historian replication) | Path through the DMZ, protocol, data direction |
| Remote access | Method (VPN, jump host), authentication, who can connect |
| Utilities and building systems | Hardwired signals or gateway, signal list reference |

Where a boundary exists, mark it with a distinct border or label (for example "Scope boundary: by OEM"), and state who is responsible for each side. Ambiguity at interfaces is a frequent cause of commissioning delays.

### Drawing Development Process

```mermaid
flowchart TD
    A[Collect inputs: URS, P&IDs, process description, specifications] --> B[Define system scope and boundaries]
    B --> C[Identify areas, panels, and equipment locations]
    C --> D[Estimate I/O and group into stations]
    D --> E[Select architecture: controller layout, network topology, redundancy]
    E --> F[Allocate power and safety architecture]
    F --> G[Draft architecture drawing with legend and tags]
    G --> H[Internal review: consistency, SPOF walk, standards]
    H --> I{Issues found?}
    I -- Yes --> E
    I -- No --> J[Client and stakeholder review]
    J --> K{Comments?}
    K -- Yes --> G
    K -- No --> L[Issue for design]
    L --> M[Derive network diagram, I/O list, schematics, panel layouts]
    M --> N[Maintain through change control until as-built]
```

#### Preparing the I/O Estimate

An early I/O count drives controller sizing, remote I/O station count, and panel dimensions. A common planning approach counts signals by type and applies a spare allowance:

$$N_{total} = N_{used} \times (1 + s)$$

where $N_{used}$ is the counted number of signals of a given type and $s$ is the spare ratio (commonly specified by the client, for example 10% to 20%).

**Example**

If the design uses 142 digital inputs, 96 digital outputs, 38 analog inputs, and 12 analog outputs, with a 20% spare requirement:

| Signal type | Used | Total with 20% spare | Module size (example) | Modules |
| --- | --- | --- | --- | --- |
| Digital input | 142 | 171 (rounded up) | 32 channels | 6 |
| Digital output | 96 | 116 (rounded up) | 32 channels | 4 |
| Analog input | 38 | 46 (rounded up) | 8 channels | 6 |
| Analog output | 12 | 15 (rounded up) | 4 channels | 4 |

Rounding up to full modules usually provides additional unused channels beyond the nominal spare ratio. The module sizes in the table are examples and differ by vendor.

### Documentation Standards and Practices

#### Title Block and Sheet Control

A drawing sheet normally includes a title block with:

- Project name and number, client, site.
- Drawing title, drawing number, and sheet number.
- Revision letter or number, revision date, and description of change.
- Author, checker, and approver identifiers.
- Scale (if applicable) and sheet size.
- Relevant standards or company template identifiers.

#### Revision Management

| Practice | Reason |
| --- | --- |
| Single source of truth: one controlled drawing for each architectural view | Prevents conflicting versions |
| Revision history table on each sheet | Traceability of changes |
| Change requests linked to revisions | Impact assessment and approval |
| Cross-checks against downstream drawings after each change | Keeps the package consistent |
| Status labels (preliminary, for review, for construction, as-built) | Communicates reliability of the document |
| Native file and PDF retained together | Editability and archival |

#### Naming and Tagging

Use a consistent, documented tagging scheme so a device has one name across the architecture drawing, I/O list, schematics, PLC program, and HMI. A typical structure combines device type, number, and location, for example `RIO-02` for the second remote I/O station and `CP-100` for the first control panel in area 1. The exact scheme should follow the project or client standard (for example IEC 81346 reference designations where required).

### Review and Quality Checklist

Before issue, reviewers verify:

- [ ] Every device has a unique tag, a description, and a location.
- [ ] Every link has a protocol and medium identified.
- [ ] All networks, VLANs, and zone boundaries match the network design.
- [ ] Redundant paths are shown and correspond to the design basis.
- [ ] Single points of failure are identified and either accepted or removed.
- [ ] Power sources and critical loads on UPS are consistent with the power drawings.
- [ ] Safety architecture is distinguishable and consistent with the safety specification.
- [ ] External interfaces and scope boundaries are marked.
- [ ] Remote access and security boundaries are shown.
- [ ] Legend, notes, and revision table are complete and current.
- [ ] Equipment counts match the I/O list, BOM, and panel layouts.
- [ ] Applicable standards and client specification requirements are met.
- [ ] Drawing is legible at the intended print size and in monochrome.

### Common Pitfalls

- **Too much detail on one sheet**: mixing wiring, network, power, and safety on a single page makes the drawing unreadable. Split into views.
- **Too little detail**: unlabeled boxes and links give no information on protocols, locations, or roles.
- **Inconsistent tagging**: different names on the architecture, I/O list, and software cause confusion in commissioning.
- **Drawings that do not match as-built**: changes made on site are not reflected, so the next engineer is misled.
- **Hidden single points of failure**: a redundant controller pair with one shared switch or one power feed.
- **Missing scope boundaries**: unclear responsibility for third-party equipment and interfaces.
- **Ignoring security zones**: direct connections between plant and business networks that bypass the DMZ.
- **Relying on color alone**: the drawing becomes ambiguous in monochrome prints or for color-blind readers.
- **No legend**: readers must guess what line styles and symbols mean.
- **Undocumented assumptions**: unstated assumptions about cable lengths, bandwidth, or loads that later prove false.
- **Not planning for expansion**: no spare capacity in ports, racks, power, or panel space.
- **Outdated standards or templates**: reference to superseded standard editions without checking the contract requirements.

### Practical Tips

- Start the drawing from the **process and physical layout**, then add control and network layers on top, so that device placement matches reality.
- Keep one **overview sheet** that fits on a single page and gives the whole system at a glance, then use detail sheets per area, panel, or network segment.
- Place **servers and higher-level systems at the top** and **field devices at the bottom**, so the vertical axis follows the layered model.
- Draw **network links as straight lines** with minimal crossings, and label link endpoints (port or interface) where it helps troubleshooting.
- Include a **document reference** on each sheet that points to the network diagram, power single-line, I/O list, and schematics for deeper detail.
- Use **layers** in CAD or drawing software to turn views (power, safety, network) on and off from the same base.
- Ask early for **client template, tagging scheme, and drawing standards**, to avoid rework.
- Treat the architecture drawing as a **living document** during design, and freeze each issue with a clear revision.

**Conclusion**

Control system architecture drawings give a shared, high-level picture of how a PLC-based system is built: what the components are, where they are, how they communicate, how they are powered, how they are made safe, and where they connect to other systems. Good architecture drawings use a consistent layered structure, clear tagging and line conventions, a legend, and explicit marking of redundancy, safety, security boundaries, and external interfaces. They stay consistent with the network diagram, I/O list, power single-line, schematics, and panel layouts that derive from them, and they are kept under revision control through commissioning and as-built handover. Project specifications, client standards, and the applicable regional standards determine the exact content and format required.

**Related Topics**

- Power distribution single-line diagrams for control panels
- Network diagrams, IP addressing, and VLAN planning for industrial networks
- I/O lists, I/O allocation, and spare capacity planning
- Electrical schematic drawings: ladder diagrams and wiring diagrams
- Control panel layout and back-panel design
- Terminal block layouts, cable schedules, and field wiring diagrams
- Industrial network security zoning (ISA/IEC 62443) and the Purdue model
- Safety system architecture and functional safety documentation
- Drawing standards and tagging (IEC 81346, IEC 60617, ISA-5.1)
- As-built documentation and revision control for control systems
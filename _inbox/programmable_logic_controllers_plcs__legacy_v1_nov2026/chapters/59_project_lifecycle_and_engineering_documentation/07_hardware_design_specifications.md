## Hardware Design Specifications

A **Hardware Design Specification (HDS)** is the engineering document that defines the physical and electrical architecture of a PLC-based control system: which controllers, I/O modules, power supplies, networks, enclosures, field devices, and protective components are used, how they are arranged and interconnected, and what environmental, electrical, and regulatory requirements they must meet. Where the Functional Design Specification states how the system must behave, the HDS states what physical equipment delivers that behavior and how it is built, powered, cooled, wired, and installed. It is the primary source for procurement, panel fabrication, electrical drawing production, and hardware-related testing.

### Purpose and Role in the Project Lifecycle

The HDS sits between the requirements and functional definition on one side and the detailed electrical design, fabrication, and installation on the other.

```mermaid
flowchart LR
    URS["User Requirements Specification"] --> FDS["Functional Design Specification"]
    FDS --> HDS["Hardware Design Specification"]
    IOL["I/O List"] --> HDS
    STD["Client and Site Standards"] --> HDS
    ENV["Environmental and Area Classification Data"] --> HDS
    HDS --> BOM["Bill of Materials and Procurement"]
    HDS --> DWG["Panel Layouts, Schematics, Network Drawings"]
    HDS --> FAB["Panel Fabrication and Wiring"]
    FAB --> FAT["Factory Acceptance Test"]
    FAT --> SAT["Installation and Site Acceptance Test"]
    SAT --> ASB["As-Built Hardware Documentation"]
```

**Key Points**

- The HDS answers **"what is it built from, and how is it connected?"**, while the Functional Design Specification answers "how does it behave?" and the Software Design Specification answers "how is the logic structured?"
- It fixes decisions that are expensive to change late: platform selection, I/O capacity, power architecture, network topology, enclosure size, and hazardous-area protection methods.
- It must be consistent with the I/O list, since module counts, spare capacity, and panel sizing derive from it.
- It supports **lifecycle cost** decisions: spare parts, obsolescence, maintainability, and vendor support.
- It is a controlled document, baselined at approval and updated to as-built at handover.

### Hardware Design Specification Compared with Related Documents

| Document | Question answered | Typical author | Level of detail |
| --- | --- | --- | --- |
| URS | What does the owner need? | Owner / process engineer | Business and operational needs |
| FDS | How shall the system behave? | Control systems engineer | Modes, sequences, interlocks, alarms |
| **HDS** | **What equipment is used and how is it arranged and connected?** | **Control / electrical engineer** | **Architecture, components, power, networks, enclosures, environment** |
| SDS | How is the software structured? | PLC programmer | Program organization, data types, function blocks |
| I/O list | What signals exist and where are they terminated? | Control / instrumentation engineer | Signal-level register |
| Electrical drawings | How is it wired? | Electrical designer | Schematics, layouts, terminal plans |
| Network design document | How is communication structured? | Control / IT-OT engineer | Topology, addressing, segmentation |
| FAT/SAT protocols | How is compliance proven? | Test engineer | Step-by-step tests with pass/fail criteria |

On smaller projects, hardware design content may be combined with the system design description or with the FDS. On larger or regulated projects, a separate HDS is usual because it can be independently reviewed, procured against, and verified.

### Standards and Reference Frameworks

Which standards apply depends on industry, jurisdiction, and contract. The list below indicates typical references.

| Area | Standards (examples) |
| --- | --- |
| PLC equipment | IEC 61131-1 (general information) and IEC 61131-2 (equipment requirements and tests) |
| Electrical equipment of machines | IEC 60204-1, NFPA 79 |
| Industrial control panels (North America) | UL 508A, NFPA 70 (National Electrical Code), CSA C22.1 |
| Low-voltage switchgear and controlgear assemblies | IEC 61439 series |
| Enclosure ingress protection | IEC 60529 (IP codes) |
| Enclosure types (North America) | NEMA 250 |
| Hazardous areas | IEC 60079 series (Ex protection), ATEX directives, NEC Articles 500 to 505 (Class/Division and Zone systems), IECEx scheme |
| Functional safety | IEC 61508, IEC 61511, ISO 13849-1, IEC 62061 |
| Electromagnetic compatibility | IEC 61000 series, EN 61326-1 |
| Environmental testing | IEC 60068 series |
| Industrial networks and cabling | IEC 61918 (installation of communication networks), ISO/IEC 11801, TIA-568, ODVA and PROFINET installation guidelines |
| Industrial cybersecurity | ISA/IEC 62443 |
| Instrumentation tagging | ISA-5.1 |
| Grounding and bonding | IEC 60364, IEEE 1100 (Emerald Book), NEC Article 250 |
| Surge protection | IEC 61643 series, IEC 62305 (lightning protection) |
| CE / machinery regulation (EU) | Machinery Directive and its successor regulation, Low Voltage Directive, EMC Directive |
| Marine, rail, and other sectors | Sector-specific classification and type-approval rules where applicable |

[Inference] Regulation numbers, directive names, and edition dates change over time, so the applicable list should be confirmed against the project contract and the current authority having jurisdiction.

### Recommended Document Structure

```markdown
1. Document Control (revision history, approvals, distribution)
2. Introduction
   2.1 Purpose
   2.2 Scope (in-scope / out-of-scope)
   2.3 Definitions, Acronyms, Abbreviations
   2.4 Reference Documents (URS, FDS, I/O list, P&IDs, standards, drawings)
   2.5 Assumptions and Constraints
3. System Architecture Overview
   3.1 Block Diagram (controllers, I/O, HMI, networks, field devices)
   3.2 Control System Hierarchy
   3.3 Redundancy and Availability Strategy
4. Design Basis and Environmental Conditions
5. Controller Platform Specification
6. I/O System Specification
7. Power System Design
8. Network and Communications Hardware
9. HMI, SCADA, and Operator Interface Hardware
10. Field Instrumentation and Final Element Interface
11. Enclosure and Panel Design
12. Wiring, Cabling, and Termination
13. Grounding, Bonding, and Surge Protection
14. Safety System Hardware
15. Hazardous Area Requirements
16. Cybersecurity Hardware Measures
17. Spare Parts, Spare Capacity, and Expansion
18. Maintenance and Diagnostic Provisions
19. Documentation and Labeling Requirements
20. Testing and Acceptance Requirements
21. Bill of Materials Summary
22. Traceability Matrix
Appendices (I/O summary, power budget, heat load, cable schedule, network addressing)
```

### Section-by-Section Content Guidance

#### Document Control

Record title, project number, revision, author, reviewer, approver, date, and a change log describing what changed and why. Because hardware choices drive procurement, a revision history that ties changes to purchase orders and drawings is particularly valuable.

#### Scope, References, and Assumptions

State the physical boundary of the specification (for example, "Control panels CP-1 and CP-2 and remote I/O panel RIO-1 at Lift Station 1") and exclusions (for example, "MCC buckets, field instruments supplied by others, and SCADA servers"). Record the revision of each reference document used. List assumptions, such as "Supply voltage is 400 VAC, three-phase, 50 Hz, with a permitted variation of ±10 %," because incorrect assumptions are a frequent cause of late redesign.

#### System Architecture Overview

Provide a block diagram showing controllers, remote I/O, drives, HMIs, network switches, gateways, and field networks, together with a short narrative. Even when the specification is vendor-neutral, an architecture diagram communicates intent quickly.

(svg_diagram) An example generic architecture:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Generic PLC System Hardware Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="460" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Generic PLC System Hardware Architecture (svg_diagram)</text>

<rect x="40" y="46" width="170" height="50" fill="#e8f0fe" stroke="#1a3d7c" stroke-width="1.5" />
<text x="125" y="76" text-anchor="middle" fill="#111111">SCADA / Historian</text>
<rect x="270" y="46" width="170" height="50" fill="#e8f0fe" stroke="#1a3d7c" stroke-width="1.5" />
<text x="355" y="76" text-anchor="middle" fill="#111111">Operator Panel (HMI)</text>
<rect x="500" y="46" width="200" height="50" fill="#e8f0fe" stroke="#1a3d7c" stroke-width="1.5" />
<text x="600" y="76" text-anchor="middle" fill="#111111">Engineering Workstation</text>

<line x1="125" y1="96" x2="125" y2="130" stroke="#333333" stroke-width="1.5" />
<line x1="355" y1="96" x2="355" y2="130" stroke="#333333" stroke-width="1.5" />
<line x1="600" y1="96" x2="600" y2="130" stroke="#333333" stroke-width="1.5" />
<rect x="40" y="130" width="660" height="26" fill="#fff8e1" stroke="#8a6d00" stroke-width="1.5" />
<text x="370" y="148" text-anchor="middle" fill="#111111">Industrial Ethernet (managed switch, segmented control network)</text>

<line x1="200" y1="156" x2="200" y2="190" stroke="#333333" stroke-width="1.5" />
<rect x="100" y="190" width="200" height="64" fill="#e6f4ea" stroke="#1e6b34" stroke-width="2" />
<text x="200" y="218" text-anchor="middle" font-weight="bold" fill="#111111">PLC Control Panel CP-1</text>
<text x="200" y="238" text-anchor="middle" fill="#111111">CPU, local I/O, power supply</text>

<line x1="480" y1="156" x2="480" y2="190" stroke="#333333" stroke-width="1.5" />
<rect x="380" y="190" width="200" height="64" fill="#e6f4ea" stroke="#1e6b34" stroke-width="2" />
<text x="480" y="218" text-anchor="middle" font-weight="bold" fill="#111111">Remote I/O Panel RIO-1</text>
<text x="480" y="238" text-anchor="middle" fill="#111111">Network adapter, I/O modules</text>

<line x1="640" y1="156" x2="640" y2="190" stroke="#333333" stroke-width="1.5" />
<rect x="610" y="190" width="120" height="64" fill="#e6f4ea" stroke="#1e6b34" stroke-width="2" />
<text x="670" y="218" text-anchor="middle" font-weight="bold" fill="#111111">VFD / Drives</text>
<text x="670" y="238" text-anchor="middle" fill="#111111">Networked</text>

<line x1="150" y1="254" x2="150" y2="300" stroke="#333333" stroke-width="1.5" />
<line x1="250" y1="254" x2="250" y2="300" stroke="#333333" stroke-width="1.5" />
<line x1="450" y1="254" x2="450" y2="300" stroke="#333333" stroke-width="1.5" />
<line x1="510" y1="254" x2="510" y2="300" stroke="#333333" stroke-width="1.5" />
<rect x="100" y="300" width="100" height="44" fill="#fdecea" stroke="#b00020" stroke-width="1.5" />
<text x="150" y="327" text-anchor="middle" fill="#111111">Analog field</text>
<rect x="210" y="300" width="100" height="44" fill="#fdecea" stroke="#b00020" stroke-width="1.5" />
<text x="260" y="327" text-anchor="middle" fill="#111111">Discrete field</text>
<rect x="400" y="300" width="100" height="44" fill="#fdecea" stroke="#b00020" stroke-width="1.5" />
<text x="450" y="327" text-anchor="middle" fill="#111111">Valves, switches</text>
<rect x="510" y="300" width="100" height="44" fill="#fdecea" stroke="#b00020" stroke-width="1.5" />
<text x="560" y="327" text-anchor="middle" fill="#111111">Transmitters</text>

<rect x="40" y="380" width="660" height="40" fill="#f3e8fd" stroke="#5b2a86" stroke-width="1.5" />
<text x="370" y="405" text-anchor="middle" fill="#111111">Power distribution: incoming supply, protection, 24 VDC supplies, UPS (if required), grounding</text>
<text x="380" y="446" text-anchor="middle" font-size="12" fill="#444444">Illustrative only. Actual architectures depend on project requirements and selected platform.</text>
</svg>

#### Design Basis and Environmental Conditions

Record the conditions that the hardware must tolerate, because they drive enclosure selection, thermal design, and component derating.

| Parameter | Example specification entry |
| --- | --- |
| Ambient temperature (indoor panel room) | 5 to 40 °C |
| Ambient temperature (outdoor panel) | -20 to 50 °C, including solar loading |
| Relative humidity | 5 to 95 %, non-condensing |
| Altitude | Up to 1000 m without derating |
| Ingress protection | IP54 minimum indoors; IP66 or NEMA 4X outdoors or washdown |
| Corrosion environment | Coastal, chemical, or wastewater atmospheres (for example, hydrogen sulfide) requiring conformal coating or stainless enclosures |
| Vibration and shock | Per IEC 60068-2-6 and -27 where applicable |
| EMC environment | Industrial (for example, per IEC 61000-6-2 and 61000-6-4) |
| Hazardous area | Zone or Division classification, gas group, temperature class |
| Supply voltage and frequency | Nominal value, tolerance, and permitted dips and interruptions |

Component ratings should be checked against these conditions. Many PLC modules specify operating temperature limits and altitude derating, so datasheet values should be verified for the selected hardware.

#### Controller Platform Specification

The specification should define the controller requirements and the evaluation basis for selecting a platform.

| Item | Typical content |
| --- | --- |
| **Platform family** | Vendor, family, and generation, with justification (owner standard, lifecycle status, local support) |
| **CPU performance** | Required scan time, program and data memory, number of tasks, motion or process control capability |
| **Memory and retention** | Program memory, retentive data capacity, removable storage |
| **Redundancy** | None, hot-standby, or cold-standby, with failover requirements |
| **Communication ports** | Number and types (Ethernet, serial, fieldbus) |
| **Programming languages** | IEC 61131-3 language support needed |
| **Diagnostics** | Module diagnostics, system logs, web server, SNMP or equivalent |
| **Security features** | Role-based access, program protection, secure communications, firmware signing |
| **Lifecycle status** | Active, mature, or end-of-life, and vendor's announced support period |
| **Certifications** | CE, UL/cUL, ATEX/IECEx where needed, SIL or PL certification for safety CPUs |

**Controller sizing.** Early sizing estimates memory and scan time from I/O count and function complexity. A rough relationship used for budgeting is:

$$M_{\text{program}} \approx k_{\text{io}} \cdot N_{\text{io}} + k_{\text{loops}} \cdot N_{\text{loops}} + k_{\text{eq}} \cdot N_{\text{equipment}} + M_{\text{overhead}}$$

where $N_{\text{io}}$ is the I/O count, $N_{\text{loops}}$ is the number of regulatory control loops, $N_{\text{equipment}}$ is the number of equipment modules, the $k$ values are platform- and standard-specific memory coefficients, and $M_{\text{overhead}}$ covers communications, HMI data, and system functions. [Inference] The coefficients depend on the programming style and platform and are typically derived from past projects or vendor sizing tools, so they should be treated as estimates only. Include a growth allowance, commonly 25 to 50 %, subject to owner requirements.

#### I/O System Specification

This section converts the I/O list into hardware.

| Item | Specification content |
| --- | --- |
| **Module types** | Discrete input (voltage, sink/source), discrete output (relay, transistor, triac), analog input (current, voltage, HART-capable), analog output, RTD, thermocouple, high-speed counter |
| **Channel density** | Channels per module (for example, 8, 16, 32) with rationale |
| **Isolation** | Channel-to-channel, group, and field-to-backplane isolation requirements |
| **Diagnostics** | Open-wire detection, short-circuit detection, over/under-range reporting |
| **Fail-safe output behavior** | Output state on CPU stop, communication loss, or module fault (hold last, off, or preset value) |
| **Hot swap** | Removable-under-power capability, if needed |
| **Remote I/O** | Locations, network type, and the reason for remote versus centralized I/O |
| **Spare policy** | Spare channels per module, spare slots, spare rack space |
| **Distribution** | Duty/standby devices on separate modules; grouping by area or equipment |

Module and spare sizing follow from the I/O list. For $N_{\text{signals}}$ signals of a given type, spare fraction $f_{\text{spare}}$, and $c_{\text{module}}$ channels per module:

$$N_{\text{modules}} = \left\lceil \frac{\left\lceil N_{\text{signals}} \cdot (1 + f_{\text{spare}}) \right\rceil}{c_{\text{module}}} \right\rceil$$

**Example:** 57 analog inputs with 20 % spare and 8-channel AI modules:

$$N_{\text{channels}} = \lceil 57 \cdot 1.20 \rceil = \lceil 68.4 \rceil = 69$$



$$N_{\text{modules}} = \left\lceil \frac{69}{8} \right\rceil = \lceil 8.63 \rceil = 9$$

Nine 8-channel modules provide 72 channels, leaving 15 spare channels (about 26 % of the 57 installed signals).

**Module summary table (example):**

| Panel | Type | Channels per module | Modules | Installed signals | Spare channels | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| CP-1 | DI 24 VDC | 16 | 4 | 52 | 12 | Group A: pumps; Group B: valves |
| CP-1 | DO relay | 16 | 2 | 24 | 8 | Interposing relays for loads above module rating |
| CP-1 | AI 4-20 mA | 8 | 3 | 18 | 6 | HART pass-through not required |
| CP-1 | AO 4-20 mA | 4 | 1 | 3 | 1 | Valve positioners and VFD references |
| RIO-1 | DI 24 VDC | 16 | 2 | 26 | 6 | Remote cluster at inlet works |

#### Power System Design

Power design deserves its own section because it involves capacity, protection, quality, and availability.

**Incoming supply and distribution:**

- Supply voltage, phases, frequency, and short-circuit current rating (SCCR) of the panel, which must meet or exceed the available fault current at the installation point.
- Main isolator or disconnect, with lockout capability.
- Branch circuit protection (circuit breakers or fuses) coordinated for selectivity.
- Surge protective devices at the incoming supply and, where required, on field-facing circuits.

**24 VDC power supplies:**

- Separate supplies or protected branches for the **controller and I/O logic**, **field devices and loop power**, and **inductive loads such as relays and solenoids**, to prevent noise and faults from propagating.
- Redundant supplies with diode or redundancy modules where availability requires.
- Electronic fuses or per-circuit protection to isolate faults.
- Monitoring outputs wired to the PLC so that supply failure is alarmed.

**Power budget.** The supply must meet the total load with margin:

$$I_{\text{supply}} \ge \left(\sum_{k} I_k\right) \cdot (1 + m)$$

where $I_k$ are the individual loads (module backplane current, field loads, relay coils, instruments) and $m$ is the design margin (for example, 20 to 25 %). [Inference] The specific margin is a design and owner-standard decision and should account for temperature derating and future expansion.

**Example 24 VDC budget:**

| Load | Quantity | Current each (A) | Subtotal (A) |
| --- | --- | --- | --- |
| PLC CPU and backplane (supply-rated) | 1 | 1.2 | 1.2 |
| DI module field supply (average) | 4 | 0.25 | 1.0 |
| DO relay coils | 24 | 0.04 | 0.96 |
| 4-20 mA loops (two-wire) | 21 | 0.02 | 0.42 |
| HMI | 1 | 0.8 | 0.8 |
| Network switch | 1 | 0.5 | 0.5 |
| **Total** |  |  | **4.88** |

With a 25 % margin, the required supply current is $4.88 \times 1.25 = 6.1$ A, so a 10 A supply would be a reasonable selection and a 5 A supply would not.

**Uninterruptible power supply (UPS) and backup:**

- State whether the controller, network, and HMI are on a UPS, and the required ride-through time.
- Specify battery type, expected life, and monitoring. [Inference] Battery life depends on temperature, charge profile, and manufacturer, so replacement intervals should be taken from vendor data.
- Specify the **power-loss and restoration behavior** in coordination with the FDS, including which outputs fall to a safe state.

**Brownout and dips.** State the required tolerance to voltage dips and short interruptions, and verify that the PLC supply and I/O modules meet it (for example, a stated hold-up time for the 24 VDC supply).

#### Network and Communications Hardware

| Item | Specification content |
| --- | --- |
| **Topology** | Star, line, ring (with ring redundancy protocol), or hybrid |
| **Switches** | Managed industrial switches, port count, speed, PoE needs, redundancy protocol support, DIN-rail or rack mounting, operating temperature |
| **Media** | Copper (shielded or unshielded twisted pair), fiber (single-mode or multimode), cable category, connector types, maximum lengths |
| **Fieldbus segments** | Protocol, topology limits, termination, segment length and device count limits |
| **Addressing** | IP scheme, subnets, VLANs, device naming (see the addressing table below) |
| **Segmentation** | Separation of control, supervisory, and enterprise networks, with firewalls or industrial DMZ per ISA/IEC 62443 principles |
| **Remote access** | Method, authentication, and hardware (VPN gateway, secure remote access appliance) |
| **Time synchronization** | NTP or PTP source, where timestamps matter |
| **Redundancy** | Ring redundancy or parallel networks, with failover time requirements |
| **Wireless** | Radio or cellular modems, antenna and surge protection, frequency and licensing considerations |

**Network addressing example (illustrative):**

| Device | Role | IP address | Subnet | VLAN |
| --- | --- | --- | --- | --- |
| PLC-01 | Main controller | 192.168.10.10 | 255.255.255.0 | 10 |
| RIO-1 | Remote I/O adapter | 192.168.10.21 | 255.255.255.0 | 10 |
| VFD-101 | Drive | 192.168.10.31 | 255.255.255.0 | 10 |
| HMI-01 | Operator panel | 192.168.10.51 | 255.255.255.0 | 10 |
| SW-01 | Managed switch | 192.168.10.2 | 255.255.255.0 | 10 |

Addresses are placeholders. Real addressing follows the owner's IT/OT policy.

**Cable length limits.** For twisted-pair Ethernet, the commonly cited maximum channel length is 100 m, with specific limits depending on cable category and installation. [Inference] Fiber is typically selected for longer runs, for electrical isolation between buildings, and for electrically noisy environments, but the choice depends on distance, cost, and environment.

#### HMI, SCADA, and Operator Interface Hardware

Specify panel-mounted HMIs (size, resolution, touch or keypad, brightness, operating temperature, IP rating at the front face), industrial PCs, server hardware, workstation specifications, and displays. State environmental ratings, mounting method, and spare screen or storage capacity. Local operator devices such as pushbuttons, selector switches, pilot lights, emergency stops, and beacons should be listed with their types, colors (aligned to the applicable standard or owner convention), contact blocks, and mounting details.

#### Field Instrumentation and Final Element Interface

The HDS defines the **electrical interface** between the PLC and field devices, even when instruments are supplied by others.

| Interface topic | Content |
| --- | --- |
| **Signal standards** | 4-20 mA (loop-powered or externally powered), 24 VDC discrete, relay contacts |
| **HART and smart devices** | Pass-through, multiplexers, or asset management access |
| **Loop power and isolation** | Source of loop power, galvanic isolators, signal conditioners |
| **Interposing relays** | Where PLC outputs drive loads above module ratings or at different voltages |
| **Motor interface** | Starters, soft starters, or VFDs: hardwired, networked, or both; stop, start, run feedback, fault, local/remote selection |
| **Valve actuators** | Solenoid voltage, single or double solenoid, limit switch type, positioner signals, fail positions |
| **Field junction boxes** | Types, ratings, terminal counts, spare terminals |
| **Cable types** | Instrument cables (twisted pair, shielded), control cables, power cables, and their segregation |

#### Enclosure and Panel Design

| Topic | Specification content |
| --- | --- |
| **Enclosure type** | Material (painted steel, stainless steel, fiberglass, polycarbonate), rating (IP/NEMA), size, door type, mounting (wall, floor, free-standing) |
| **Layout rules** | Segregation of power and control; separation of AC and DC; instrument signals away from power wiring; clearances for heat and access |
| **Backplane / mounting** | Mounting plate, DIN rails, wire duct, labeling |
| **Thermal design** | Heat load calculation, ventilation, filter fans, air conditioners, heaters, thermostats |
| **Spare space** | Spare mounting space for growth (commonly a percentage of the plate area as set by owner standards) |
| **Accessibility** | Maintenance access, working clearances, door swing, lighting, service receptacle |
| **Lifting and shipping** | Lifting eyes, shipping bracing, transport protection |
| **Markings** | Nameplates, warning labels, arc-flash or shock labels, SCCR label as required |

**Thermal calculation.** The enclosure internal temperature rise should be kept within component limits. The heat that must be removed is the internal dissipation minus the heat naturally dissipated through the enclosure surface (for a sealed enclosure):

$$P_{\text{remove}} = P_{\text{diss}} - k \cdot A \cdot \left(T_{\text{int,max}} - T_{\text{amb,max}}\right)$$

where $P_{\text{diss}}$ is the total internal power dissipation, $k$ is the enclosure's heat transfer coefficient (given by the enclosure manufacturer, and dependent on material and finish), $A$ is the effective surface area, $T_{\text{int,max}}$ is the maximum permitted internal temperature, and $T_{\text{amb,max}}$ is the maximum ambient temperature. If $P_{\text{remove}} \le 0$, passive cooling may suffice, and if it is positive, active cooling or ventilation is required. Manufacturer sizing tools and datasheets should be used for final selection. [Inference] Solar loading, mounting position, and neighboring heat sources can shift results significantly, so a margin is advisable.

**Example heat load summary:**

| Component | Quantity | Dissipation each (W) | Subtotal (W) |
| --- | --- | --- | --- |
| PLC CPU and power supply (losses) | 1 | 25 | 25 |
| I/O modules | 10 | 4 | 40 |
| 24 VDC power supply (losses) | 2 | 20 | 40 |
| Ethernet switch | 1 | 12 | 12 |
| Relays and terminals | 30 | 1 | 30 |
| HMI (if inside) | 1 | 15 | 15 |
| **Total** |  |  | **162** |

Values are illustrative. Real dissipation values come from component datasheets.

```mermaid
flowchart TD
    A["Define environment and IP/NEMA rating"] --> B["Compile component dissipation (datasheets)"]
    B --> C["Select enclosure size from layout and spare space"]
    C --> D["Calculate heat to remove"]
    D --> E{"Passive cooling adequate?"}
    E -- "Yes" --> F["Sealed enclosure, verify margin"]
    E -- "No" --> G{"Ambient cleaner and cooler than interior?"}
    G -- "Yes" --> H["Filter fan and exhaust"]
    G -- "No" --> I["Air conditioner or heat exchanger"]
    F --> J["Add heater/thermostat if low-temperature or condensation risk"]
    H --> J
    I --> J
    J --> K["Re-verify component temperature limits"]
```

#### Wiring, Cabling, and Termination

| Topic | Typical specification content |
| --- | --- |
| **Conductor types** | Insulation, temperature rating, flame rating, and colors (for example, per IEC 60204-1 or NFPA 79 conventions) |
| **Conductor sizing** | Based on current, voltage drop, and protective device, with minimum sizes for control and instrumentation |
| **Color coding** | AC power, DC power, common/neutral, ground, foreign voltage |
| **Segregation** | Separate routing for power, control, and instrumentation; crossing at right angles |
| **Shielding** | Shield termination method (single-ended grounding for analog signals is common, though practice depends on the system and EMC considerations) |
| **Terminals** | Types (screw, spring, push-in), ratings, spare terminals, disconnect or fused terminals where needed |
| **Ferrules and labeling** | Wire ferrules on stranded conductors, wire numbers matching drawings |
| **Cable glands and entries** | Types, sealing, and hazardous-area certification where required |
| **Cable schedule** | Tag, from, to, type, size, length, and routing |

**Voltage drop check.** For a conductor of resistance per unit length $r$, length $L$ (one way), and current $I$, the round-trip voltage drop is:

$$\Delta V = 2 \cdot I \cdot r \cdot L$$

For a 4-20 mA loop, the loop must also be verified so that the transmitter's minimum operating voltage is available:

$$V_{\text{supply}} - I_{\max} \cdot \left(R_{\text{input}} + R_{\text{cable}} + R_{\text{other}}\right) \ge V_{\text{tx,min}}$$

where $I_{\max}$ is the maximum loop current (often taken as 20 to 22 mA, accounting for alarm levels), $R_{\text{input}}$ is the PLC analog input resistance, $R_{\text{cable}}$ is the loop cable resistance, and $V_{\text{tx,min}}$ is the transmitter minimum voltage from its datasheet.

**Example:** 24 V loop supply, 250 Ω input, 30 Ω cable, 22 mA maximum, transmitter minimum 12 V:

$$24 - 0.022 \cdot (250 + 30) = 24 - 6.16 = 17.84 \text{ V} \ge 12 \text{ V}$$

The loop has about 5.8 V of headroom. Other loop components, such as isolators and HART resistors, should be included in $R_{\text{other}}$ when present.

#### Grounding, Bonding, and Surge Protection

| Topic | Specification content |
| --- | --- |
| **Protective earth (PE) bonding** | Bonding of enclosures, doors, mounting plates, and metallic structures to the protective earth system |
| **Functional / signal ground** | Reference for shield termination and noise control, with defined single-point connection where used |
| **Ground bar layout** | Separate PE and instrument ground bars connected at a defined point |
| **Shield grounding** | Method, location, and continuity through junction boxes |
| **Surge protection** | Devices at incoming power, signal lines entering from outdoors or between buildings, and communication lines |
| **Lightning protection** | Coordination with the site lightning protection design where required |
| **Ground resistance** | Target values per site or owner standards |

[Inference] Grounding practice varies by standard, site conditions, and equipment manufacturer recommendations, so the specification should reference the owner's grounding standard and the selected equipment's installation manuals.

#### Safety System Hardware

Where the project includes safety functions, the HDS should identify the hardware that executes them, using requirements from the Safety Requirements Specification (SRS). Integrity levels (SIL or PL) come from the risk assessment or the SRS, not from the hardware specification author.

| Item | Specification content |
| --- | --- |
| **Safety controller** | Standalone safety PLC, integrated safety CPU, or safety relays, with certified rating |
| **Safety I/O** | Certified modules, diagnostic coverage, and separation from standard I/O |
| **Emergency stop circuits** | Dual-channel wiring, stop category, reset type (manual), monitoring |
| **Safety field devices** | Light curtains, safety mats, interlock switches, safety valves, with certification |
| **Wiring rules** | Separation, color coding, and protection against cross-faults |
| **Proof test provisions** | Test points, bypass facilities, and test procedures required |
| **Response time** | Hardware contribution to the safety response time |
| **Common-cause protection** | Physical separation of redundant channels, diversity where specified |

#### Hazardous Area Requirements

For equipment in or connected to classified areas, specify:

- The area classification (Zone 0/1/2 for gas, Zone 20/21/22 for dust, or Class/Division), gas group, and temperature class.
- Protection methods: intrinsic safety (Ex i), flameproof enclosures (Ex d), increased safety (Ex e), purged or pressurized enclosures (Ex p), and others.
- Associated apparatus in the safe area, such as **intrinsically safe barriers or isolators**, and their entity parameters.
- Certified cable glands, junction boxes, and field devices.
- Separation of intrinsically safe and non-intrinsically safe wiring, with distinct identification (commonly light blue for IS wiring).
- Loop calculations or system certification documentation, which are separate deliverables referenced by the HDS.

#### Cybersecurity Hardware Measures

Define hardware-supported measures aligned with the owner's OT security policy and ISA/IEC 62443 concepts:

- Network segmentation hardware (managed switches with VLANs, firewalls, industrial DMZ components).
- Physical port protection: lockable enclosures, port blockers, or disabled unused ports.
- Key switches for controller mode selection where required.
- Secure remote access gateways.
- Hardware-based logging and time synchronization.
- Controller security features and firmware management provisions.

#### Spare Parts, Spare Capacity, and Expansion

Define:

- **Spare capacity** in I/O channels, rack slots, memory, communication ports, network switch ports, power supplies, enclosure space, and cable entries.
- **Commissioning spares** supplied with the project.
- **Recommended maintenance spares** list (for example, one of each module type, fuses, relays, power supply, HMI, and network switch).
- **Obsolescence considerations**: lifecycle status and vendor commitments for each major component. [Inference] Vendor lifecycle information changes over time, so it should be rechecked close to procurement.

**Example spare policy:**

| Resource | Minimum spare | Basis |
| --- | --- | --- |
| I/O channels per type | 20 % installed spare | Owner standard (example) |
| Rack slots | 2 empty slots per rack | Growth and replacement |
| Controller memory | 40 % free at FAT | Growth |
| Enclosure plate space | 25 % free | Additional modules or devices |
| Network switch ports | 20 % spare | Added devices |
| 24 VDC power capacity | 25 % margin | Added loads |

These values are illustrative. The owner's specification governs.

#### Maintenance and Diagnostic Provisions

Specify features that help troubleshooting and maintenance:

- LED indications on modules and power supplies, and diagnostic data available to the HMI or SCADA.
- Test points, disconnect terminals, and signal injection facilities for loop checks.
- Panel service features (internal light, service outlet, laptop shelf, document pocket).
- Labeling and identification to support rapid fault finding.
- Remote diagnostics capability and the hardware for it.
- Calibration access for instruments.

#### Documentation and Labeling Requirements

List the deliverables that accompany the hardware, typically:

- General arrangement and panel layout drawings.
- Schematic and wiring diagrams.
- Terminal and cable schedules.
- I/O module layouts and address maps.
- Network drawings and addressing tables.
- Bill of materials with part numbers and manufacturer details.
- Datasheets, certificates, and test reports.
- Operation and maintenance manuals.
- As-built updates at handover.

Labeling rules should specify device tags, wire numbers, terminal numbers, nameplate text and size, language, and durability, and must match the I/O list and drawings exactly.

#### Testing and Acceptance Requirements

| Test | Content |
| --- | --- |
| **Visual and mechanical inspection** | Compliance with drawings, workmanship, labeling, torque of terminals, enclosure integrity |
| **Insulation resistance / dielectric** | Per applicable standards for power circuits |
| **Protective bonding continuity** | Verification of PE continuity |
| **Power-up test** | Controlled energization, supply voltage and polarity checks |
| **I/O point-to-point test** | Each signal verified from terminal to PLC to HMI |
| **Communications test** | Network connectivity, addressing, redundancy failover |
| **Redundancy test** | CPU, power supply, and network failover behavior |
| **Thermal run** | Operation at load to verify temperature rise, where specified |
| **Power-loss and restoration test** | Behavior consistent with the specification |
| **Documentation review** | As-built drawings match the delivered panel |

### Hardware Selection Process

```mermaid
flowchart TD
    A["1. Gather requirements: URS, FDS, I/O list, standards, environment"] --> B["2. Define architecture and redundancy strategy"]
    B --> C["3. Select platform candidates against criteria"]
    C --> D["4. Size I/O, power, memory, network, and enclosure"]
    D --> E["5. Select components and verify ratings and certifications"]
    E --> F["6. Draft HDS and BOM"]
    F --> G["7. Design review: electrical, instrumentation, programming, operations, safety"]
    G --> H{"Issues found?"}
    H -- "Yes" --> D
    H -- "No" --> I["8. Approve and baseline"]
    I --> J["9. Procure, fabricate, and inspect"]
    J --> K["10. FAT, shipping, installation, SAT"]
    K --> L["11. As-built update and handover"]
```

**Selection criteria (weighted evaluation).** A weighted decision matrix supports transparent platform and component selection.

$$S_j = \sum_{i} w_i \cdot r_{ij}, \quad \sum_i w_i = 1$$

where $S_j$ is the total score of option $j$, $w_i$ is the weight of criterion $i$, and $r_{ij}$ is the rating of option $j$ on that criterion.

| Criterion | Weight | Option A rating (1 to 5) | Option B rating (1 to 5) |
| --- | --- | --- | --- |
| Owner standard compliance | 0.25 | 5 | 3 |
| Technical fit (performance, I/O, protocols) | 0.20 | 4 | 4 |
| Lifecycle status and vendor support | 0.15 | 4 | 3 |
| Total cost of ownership | 0.15 | 3 | 5 |
| Local availability of spares and expertise | 0.10 | 5 | 3 |
| Cybersecurity and diagnostic features | 0.10 | 4 | 4 |
| Certification fit (hazardous area, safety) | 0.05 | 4 | 4 |

For these example values:

$$S_A = 0.25(5) + 0.20(4) + 0.15(4) + 0.15(3) + 0.10(5) + 0.10(4) + 0.05(4) = 4.20$$



$$S_B = 0.25(3) + 0.20(4) + 0.15(3) + 0.15(5) + 0.10(3) + 0.10(4) + 0.05(4) = 3.65$$

The weights and ratings are illustrative and reflect judgement, so they should be agreed with the owner before use.

### Worked Example: Lift Station Control Panel CP-1

The following excerpt illustrates style and structure. It is not a complete or site-specific specification, and all values are examples.

**Example**

```markdown
#### 11.2 Control Panel CP-1 Enclosure

HW-ENC-001  CP-1 shall be a wall-mounted, painted-steel enclosure rated IP66 /
            NEMA 4. [URS-031]
HW-ENC-002  CP-1 shall be installed outdoors; its design ambient shall be
            -10 to 45 °C including solar gain. [Design Basis 4.1]
HW-ENC-003  Internal temperature shall not exceed 55 °C at maximum ambient
            with the full installed load. Cooling shall be selected from the
            heat load calculation in Appendix C.
HW-ENC-004  CP-1 shall provide at least 25 % free mounting plate area after
            installation.
HW-ENC-005  CP-1 shall contain a thermostat-controlled heater to prevent
            condensation.

#### 7.3 CP-1 Power Distribution

HW-PWR-001  CP-1 shall be supplied from 230 VAC, single-phase, 50 Hz, with a
            tolerance of ±10 %.
HW-PWR-002  The incoming supply shall be protected by a circuit breaker with
            a short-circuit rating not less than the available fault current
            at the panel.
HW-PWR-003  CP-1 shall include a surge protective device on the incoming
            supply.
HW-PWR-004  CP-1 shall provide two 24 VDC power supplies: one for PLC and
            I/O logic, and one for field loop power, each sized with at
            least 25 % current margin.
HW-PWR-005  Loss of either 24 VDC supply shall be monitored by the PLC and
            annunciated at the HMI.
HW-PWR-006  A UPS shall maintain PLC, network switch, and HMI for a minimum
            of 15 minutes after loss of the incoming supply.

#### 6.4 CP-1 I/O

HW-IO-001   Pump 1 and Pump 2 signals shall be assigned to separate I/O
            modules.
HW-IO-002   Each I/O module type shall have a minimum of 20 % spare channels,
            installed and terminated.
HW-IO-003   Analog input modules shall detect open-wire and out-of-range
            conditions and report them to the PLC.
HW-IO-004   Discrete outputs controlling loads above the module rating shall
            use interposing relays located in CP-1.
```

**Traceability and Bill of Materials (illustrative):**

| Item | Description | Qty | Requirement | Notes |
| --- | --- | --- | --- | --- |
| 1 | Wall-mount enclosure, IP66, 800 x 600 x 300 mm | 1 | HW-ENC-001 | Painted steel |
| 2 | PLC CPU with Ethernet | 1 | HW-PLC-001 | Platform per owner standard |
| 3 | DI module, 24 VDC, 16 ch | 4 | HW-IO-001, HW-IO-002 | Spare per policy |
| 4 | AI module, 4-20 mA, 8 ch | 3 | HW-IO-003 | Open-wire diagnostics |
| 5 | 24 VDC power supply, 10 A | 2 | HW-PWR-004 | Separate logic and field |
| 6 | UPS, 15 min runtime | 1 | HW-PWR-006 | With status contact to PLC |
| 7 | Surge protective device | 1 | HW-PWR-003 | Incoming AC |
| 8 | Managed industrial Ethernet switch | 1 | HW-NET-001 | 8 ports |

### Requirement Writing Guidance

Hardware requirements should follow the same discipline as functional requirements.

| Principle | Description |
| --- | --- |
| **Unique ID** | For example `HW-PWR-004`, enabling traceability to the BOM, drawings, and tests |
| **Unambiguous** | One reasonable interpretation |
| **Verifiable** | Inspection, measurement, test, or review can prove it |
| **Quantified** | Units, ratings, tolerances, and ranges given |
| **Reference-based** | Cites standards and datasheets instead of restating them |
| **Implementation-appropriate** | Specifies required performance or approved components, without over-constraining |
| **Traceable** | Linked to URS, FDS, risk assessment, or standard |

**Normative language:** "shall" for mandatory requirements, "should" for recommendations, "may" for options, and "will" for statements of fact or intent.

**Example: weak versus strong wording**

| Weak | Strong |
| --- | --- |
| "The panel shall have enough spare space." | "CP-1 shall have at least 25 % free mounting plate area after installation." |
| "Use a good quality power supply." | "The 24 VDC supply shall provide at least 25 % current margin over the calculated load at the maximum enclosure temperature." |
| "The network shall be reliable." | "The control network shall use a ring topology with a redundancy protocol that recovers from a single link failure within 50 ms (vendor-specific; to be confirmed at FAT)." |

### Traceability

| Source | HDS requirement | Design element | Verification |
| --- | --- | --- | --- |
| URS-031 (outdoor installation) | HW-ENC-001, HW-ENC-002 | Enclosure datasheet, heat load calculation | FAT visual inspection, thermal calculation review |
| FDS power-loss behavior | HW-PWR-006 | UPS selection | FAT power-loss test |
| I/O list spare policy | HW-IO-002 | Module summary table | FAT I/O point-to-point and count verification |
| SRS safety function SIF-03 | HW-SAF-002 | Safety relay selection | FAT safety function test, proof test plan |
| Owner cybersecurity policy | HW-NET-004 | Managed switch with VLAN configuration | FAT network verification |

The matrix should confirm that each requirement has a verification method and each hardware element has a source requirement.

### Interfaces with Other Deliverables

| Deliverable | Relationship to HDS |
| --- | --- |
| **I/O list** | Source of signal counts, types, and addresses; the HDS must remain consistent with it |
| **FDS** | Defines behaviors that hardware must support, such as power-loss response and redundancy |
| **SDS / PLC software** | Depends on controller memory, task capabilities, and I/O configuration |
| **Electrical drawings** | Implement the HDS as schematics, layouts, and terminal plans |
| **Network design document** | Details the network portion of the HDS |
| **Safety Requirements Specification** | Defines functions and integrity requirements that safety hardware must meet |
| **P&IDs and instrument index** | Identify field devices connected to the system |
| **FAT / SAT protocols** | Verify hardware compliance with the HDS |
| **Maintenance manuals and spare parts lists** | Derived from the HDS and BOM |

### Tools and Practices

- **Word processors with controlled templates** are the most common authoring tool.
- **ECAD tools** (such as EPLAN, AutoCAD Electrical, or SEE Electrical) produce schematics, panel layouts, BOMs, and cable schedules, and can synchronize with I/O lists.
- **Manufacturer selection and sizing tools** support power supply sizing, thermal calculation, and I/O configuration.
- **Spreadsheets** hold power budgets, heat loads, module summaries, and network address plans.
- **Requirements management tools** support IDs, links, and impact analysis on larger or regulated projects.
- **Document control or version control systems** manage revisions, approvals, and audit history.
- [Inference] Generating BOMs and I/O layouts from a shared engineering database can reduce transcription errors, but the benefit depends on tooling and workflow.

### Industry Variations

| Context | Emphasis in the HDS |
| --- | --- |
| **Discrete / machine control** | Compact panel design, machine safety hardware, drive and motion hardware, fast I/O, vibration tolerance |
| **Process control** | Instrument loop power and isolation, redundancy, hazardous-area interfaces, distributed remote I/O |
| **Water / wastewater** | Outdoor and corrosive environments, remote telemetry, power backup, surge protection, wide geographic distribution |
| **Oil and gas / chemical** | Hazardous area equipment, SIS hardware, fire and gas systems, redundancy, extensive certification |
| **Building automation** | Distributed controllers, field bus networks, enclosure and wiring practices tied to building codes |
| **Pharmaceutical / regulated** | Component traceability, calibration status, change control, validated hardware configuration |
| **Brownfield retrofit** | Compatibility with existing wiring, footprint constraints, phased cutover, legacy interface hardware |

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Hardware chosen before I/O and environment are known | Undersized or unsuitable equipment | Base sizing on a reviewed I/O list and a documented design basis |
| No spare capacity | Late changes force new racks or enclosures | Define and verify a spare policy |
| Power budget omitted | Overloaded supplies, nuisance resets | Calculate loads with margin and derating |
| Thermal design ignored | Premature failures and unexplained faults | Perform a heat load calculation and verify temperature limits |
| Duty and standby devices on the same module or supply | A single failure disables both | Distribute across modules, supplies, and power feeders |
| Mixing power and signal wiring | Noise and measurement errors | Segregation rules and shielded cable for instrumentation |
| Inadequate grounding and surge protection | Equipment damage and noise | Specify bonding, shield grounding, and SPDs at defined points |
| Fault current rating not checked | Non-compliant panel and safety risk | Confirm SCCR against the available fault current |
| Unclear fail-safe outputs on CPU stop or module fault | Unsafe or unexpected output behavior | Specify output behavior per module and verify at FAT |
| Obsolete components specified | Short lifecycle, difficult support | Check vendor lifecycle status before approval |
| Safety hardware mixed with standard hardware without design basis | Compromised safety integrity | Follow the SRS and segregate safety I/O |
| Hazardous-area requirements discovered late | Costly redesign and recertification | Obtain area classification drawings at project start |
| Hardware and drawings disagree | Fabrication errors and rework | Single source of truth and formal change control |
| Network addressing and segmentation left to commissioning | Conflicts, security gaps | Define addressing and segmentation during design |
| Labeling inconsistent with I/O list | Troubleshooting errors | Generate labels from the master I/O list |
| As-built documentation not updated | Maintenance relies on inaccurate data | Make as-built update a handover deliverable |

### Hardware Design Specification Quality Checklist

- [ ] Scope, references, and assumptions are recorded, including document revisions.
- [ ] The design basis lists environmental, electrical, and regulatory conditions.
- [ ] The architecture diagram shows controllers, I/O, networks, HMI, drives, and power.
- [ ] Controller platform selection is justified and lifecycle status verified.
- [ ] I/O module counts match the I/O list, with spare capacity per policy.
- [ ] Duty and standby devices are distributed across modules, supplies, and feeders.
- [ ] A 24 VDC power budget with margin and supply segregation is documented.
- [ ] Fault current rating (SCCR) is specified and verified against site data.
- [ ] A heat load calculation supports the enclosure and cooling selection.
- [ ] Network topology, addressing, segmentation, and redundancy are defined.
- [ ] Wiring, cabling, shielding, segregation, and labeling rules are stated.
- [ ] Grounding, bonding, and surge protection are specified.
- [ ] Safety hardware references the SRS, and integrity levels come from the risk assessment or SRS.
- [ ] Hazardous-area equipment, protection methods, and certifications are specified.
- [ ] Output fail-safe behavior and power-loss behavior are defined and consistent with the FDS.
- [ ] Cybersecurity hardware measures align with the owner's policy.
- [ ] Spare parts and expansion provisions are defined.
- [ ] Each requirement has a unique ID, is verifiable, and uses "shall" consistently.
- [ ] Traceability exists from requirements to design elements and verification.
- [ ] The BOM is consistent with the specification and drawings.
- [ ] Review by electrical, instrumentation, control, programming, operations, maintenance, and safety personnel is recorded.
- [ ] Revision history and approvals are recorded.
- [ ] An as-built update is planned for handover.

**Conclusion**

A Hardware Design Specification defines the physical foundation of a PLC-based control system: the architecture, controllers, I/O, power, networks, enclosures, wiring, grounding, safety and hazardous-area provisions, and the environmental and regulatory conditions they must satisfy. A strong HDS rests on a documented design basis, sizing calculations for I/O, power, memory, and heat, explicit spare and redundancy policies, unambiguous and verifiable requirements, and consistency with the I/O list, functional specification, and safety requirements. When it is reviewed across disciplines, linked to procurement and drawings through traceability, verified at FAT and SAT, and updated to as-built, it reduces rework, avoids late-stage redesign, and gives maintenance teams an accurate record of the installed system for its entire service life.

**Related Topics**

- I/O list development and spare capacity planning
- Functional Design Specification and Software Design Specification
- PLC hardware selection, module configuration, and lifecycle management
- Control panel design, layout, and thermal management
- UL 508A, IEC 60204-1, and NFPA 79 panel compliance
- Power distribution, 24 VDC supply design, and UPS sizing
- Industrial network design, redundancy protocols, and segmentation (ISA/IEC 62443)
- Grounding, shielding, EMC, and surge protection practices
- Hazardous area classification and intrinsic safety design
- Functional safety hardware and Safety Requirements Specification
- Electrical schematics, cable schedules, and terminal plans
- Factory Acceptance Test and Site Acceptance Test procedures for hardware
- Spare parts management and obsolescence planning
- Management of change and as-built documentation
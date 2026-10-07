## Open Process Automation and Open Automation Standards


### Scope and Definitions

**Open automation** is the practice of building industrial control systems from interchangeable components that follow vendor-neutral, publicly specified standards. These standards cover interfaces, information models, configuration formats, security, and system management. The alternative is a proprietary architecture in which one supplier's controllers, I/O, networks, engineering tools, and applications are tightly coupled and cannot be substituted without rework.

**Open Process Automation (OPA)** is the best-known open-automation initiative for the process industries (oil and gas, chemicals, refining, mining, pharmaceuticals, power). It is led by the **Open Process Automation Forum (OPAF)**, which operates under The Open Group, a vendor-neutral consortium. OPAF was formed in 2016. Its main output is the **O-PAS Standard** (Open Process Automation Standard), which defines a reference architecture and information model so that a heterogeneous ecosystem of automation resources can interoperate.

O-PAS is described as a "standard of standards" because it adopts established industry standards wherever they exist and creates new specifications only where none do. This is the key design principle: O-PAS selects, profiles, and constrains existing standards (OPC UA, IEC 62443, IEC 61131-3, IEC 61499, DMTF Redfish, and others) and defines how they fit together. [opcfoundation](https://opcconnect.opcfoundation.org/2022/06/achieving-interoperability-for-process-automation-systems/)

**Terminology**

| Term | Meaning |
| --- | --- |
| **OPAF** | Open Process Automation Forum, the Open Group forum that develops O-PAS |
| **O-PAS** | Open Process Automation Standard, the specification itself |
| **OPA** | Open Process Automation, the general concept and initiative |
| **DCS** | Distributed Control System, the traditional proprietary architecture O-PAS aims to open up |
| **DCN** | Distributed Control Node, the generic compute node that hosts control and other applications |
| **DCP** | Distributed Control Platform, the collection of DCNs, networks, and management services |
| **OCF** | O-PAS Connectivity Framework, the OPC UA-based communication backbone |
| **OCI** | O-PAS Communication Interface, the interface used to connect components to the OCF |
| **OSM** | Orchestration and System Management |
| **CPS** | Control Processing Service (term varies by version) |
| **Profile** | A defined subset of standards options that products must implement for conformance |

---

### Motivation: Why Open Automation

Process plants run for 30 to 50 years, while the control system hardware and software around them turn over on much shorter cycles. Traditional DCS architectures create recurring problems:

- **Vendor lock-in.** Replacing a controller, I/O subsystem, or engineering tool often forces a wholesale migration.
- **Costly migrations.** Control logic, graphics, and configuration live in proprietary formats, so moving to a new platform is largely manual rework.
- **Slow innovation adoption.** New capabilities (analytics, edge compute, containers, modern cybersecurity) arrive on the vendor's schedule.
- **Obsolescence risk.** Proprietary components reach end of life, with limited alternatives.
- **Integration cost.** Connecting third-party equipment typically needs gateways and custom mapping.

Open automation targets these through four properties:

| Property | Definition | Practical meaning |
| --- | --- | --- |
| **Interoperability** | Components from different suppliers exchange data and work together | Mix controllers, I/O, and applications from multiple vendors |
| **Interchangeability** | One conforming component can replace another | Swap a controller without redesigning the system |
| **Portability** | Configuration and applications move between platforms | Move control logic from one vendor's system to another's |
| **Scalability** | The system grows or shrinks without architectural change | Same architecture for a small unit or a whole site |

Security is treated as a fifth property built in from the start, typically aligned to IEC 62443.

---

### The O-PAS Standard

#### Version History

The standard was designed to evolve in stages, with early versions addressing interoperability and later versions addressing configuration portability, application portability, and orchestration. [opcfoundation](https://opcconnect.opcfoundation.org/2022/06/achieving-interoperability-for-process-automation-systems/)

| Version | Focus | Status notes |
| --- | --- | --- |
| **1.0** | Interoperability (connectivity, information model, security basics) | Released as a preliminary standard so industry could provide feedback. |
| **2.0** | Configuration portability, expanded information model | Preliminary standard |
| **2.1** | Refined information model plus configuration portability capabilities | Reported as published in February 2023 in its final form. A preliminary version appeared earlier. |
| **3.0** | Application portability, system orchestration, physical platform detail | Described in March 2024 reporting as scheduled for later in 2024 or shortly after. [www.isa.org +2](https://www.isa.org/intech/20190601/) |

The searches I ran did not return confirmation of Version 3.0 publication or a later version, so its status and part numbering must be [Unverified]. Version numbers, part titles, and conformance scope change over time, so always verify the current edition in The Open Group Library.

#### Parts of the Standard

The standard is organized as multiple parts. The list below reflects the commonly cited structure and is version-dependent [Unverified for the latest edition].

| Part | Subject (approximate) |
| --- | --- |
| Part 1 | Technical Architecture Overview |
| Part 2 | Security |
| Part 3 | Profiles |
| Part 4 | O-PAS Connectivity Framework (OCF) |
| Part 5 | System Management |
| Part 6 | Information and Exchange Models |
| Part 7 | Physical Platform |
| Part 8 | Application Portability (introduced for Version 3) |
| Part 9 | System Orchestration |

Reporting on Version 3 drafting named application portability as Part 8, the Distributed Control Node physical platform as Part 7, and orchestration as Part 9. [arcweb](https://www.arcweb.com/industry-best-practices/end-users-share-perspectives-open-process-automation-arc-forum-asia)

---

### Reference Architecture

The O-PAS architecture replaces the monolithic DCS with a distributed set of standardized nodes on an open, secure, OPC UA-based communication backbone.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="820" height="330" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="820" height="330" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">(svg_diagram) O-PAS Style Reference Architecture</text>
<rect x="20" y="40" width="780" height="46" rx="6" fill="#f3e8ff" stroke="#7e22ce" />
<text x="410" y="60" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Enterprise / Advanced Applications</text>
<text x="410" y="77" text-anchor="middle" font-size="10" fill="#111111">Analytics, optimization, MES, historians, asset management (via OPC UA)</text>
<rect x="20" y="98" width="780" height="46" rx="6" fill="#fde2e2" stroke="#b91c1c" />
<text x="410" y="118" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Orchestration and System Management (OSM)</text>
<text x="410" y="135" text-anchor="middle" font-size="10" fill="#111111">Deploy, configure, monitor, update nodes and applications (Redfish, OPC UA)</text>
<rect x="20" y="156" width="780" height="34" rx="6" fill="#e0e7ff" stroke="#4338ca" />
<text x="410" y="178" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">O-PAS Connectivity Framework (OCF): OPC UA client/server, PubSub, global discovery</text>
<rect x="20" y="206" width="180" height="70" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="110" y="230" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Distributed Control Node</text>
<text x="110" y="247" text-anchor="middle" font-size="10" fill="#111111">IEC 61131-3 / 61499</text>
<text x="110" y="261" text-anchor="middle" font-size="10" fill="#111111">control applications</text>
<rect x="220" y="206" width="180" height="70" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="310" y="230" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Distributed Control Node</text>
<text x="310" y="247" text-anchor="middle" font-size="10" fill="#111111">Advanced computing /</text>
<text x="310" y="261" text-anchor="middle" font-size="10" fill="#111111">edge applications</text>
<rect x="420" y="206" width="180" height="70" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="510" y="230" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Gateway</text>
<text x="510" y="247" text-anchor="middle" font-size="10" fill="#111111">Legacy / third-party</text>
<text x="510" y="261" text-anchor="middle" font-size="10" fill="#111111">systems and protocols</text>
<rect x="620" y="206" width="180" height="70" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="710" y="230" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Field Devices / I/O</text>
<text x="710" y="247" text-anchor="middle" font-size="10" fill="#111111">HART, FOUNDATION Fieldbus,</text>
<text x="710" y="261" text-anchor="middle" font-size="10" fill="#111111">PROFIBUS, Ethernet-APL</text>
<line x1="110" y1="206" x2="110" y2="192" stroke="#444444" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="310" y1="206" x2="310" y2="192" stroke="#444444" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="510" y1="206" x2="510" y2="192" stroke="#444444" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="710" y1="206" x2="710" y2="192" stroke="#444444" stroke-width="1.5" marker-end="url(#arr3)" />
<text x="410" y="304" text-anchor="middle" font-size="10" fill="#444444">Security architecture (IEC 62443-aligned) spans every layer</text>
<text x="410" y="320" text-anchor="middle" font-size="10" fill="#444444">Simplified conceptual view; actual O-PAS component names vary by version</text>
</svg>

#### Core Building Blocks

| Component | Role |
| --- | --- |
| **O-PAS Connectivity Framework (OCF)** | The data backbone. It is based on OPC UA (IEC 62541), using client/server and, in later work, publish/subscribe for data exchange between components. |
| **Distributed Control Node (DCN)** | A commodity-style compute node that hosts control or other applications. It provides the runtime for application execution. |
| **Orchestration and System Management (OSM)** | Manages lifecycle: deploy, configure, start, stop, monitor, and update nodes and applications across the system. |
| **Gateways** | Translate between the OCF and legacy or third-party protocols so brownfield equipment can join. |
| **Information and exchange models** | Standard OPC UA models for data, configuration, and alarms that give different vendors' components the same meaning for the same data. |
| **Security architecture** | Based on IEC 62443 concepts such as zones, conduits, and security levels, plus OPC UA security (certificates, signing, encryption). |
| **System management interface** | Uses the DMTF Redfish RESTful protocol for managing servers. |
| **Execution engines** | Reference function blocks and execution engines for IEC 61131 and IEC 61499. [controlglobal](https://www.controlglobal.com/control/distributed-control/article/33038934/plug-and-play-products-testbeds-built-on-o-pas-foundation)[controlglobal](https://www.controlglobal.com/control/distributed-control/article/33038934/plug-and-play-products-testbeds-built-on-o-pas-foundation) |

The O-PAS reference architecture treats I/O as potentially separate from control. In conventional DCSs, I/O is bound to a specific controller. In the open architecture, I/O can be shared across the network so that any suitable control node can read it, which supports controller replacement and load balancing.

---

### Underlying Standards ("Standard of Standards")

| Standard | Body | Role in open automation |
| --- | --- | --- |
| **OPC UA (IEC 62541)** | OPC Foundation / IEC | Secure, platform-independent communication and information modeling |
| **IEC 62443** | IEC / ISA | Industrial automation and control system cybersecurity: zones, conduits, security levels, secure development lifecycle |
| **IEC 61131-3** | IEC | PLC programming languages (ST, LD, FBD, SFC, IL) |
| **IEC 61499** | IEC | Event-driven, distributed function-block architecture for portable control applications |
| **DMTF Redfish** | DMTF | RESTful hardware and server management |
| **AutomationML (IEC 62714)** | IEC / AutomationML e.V. | Engineering data exchange, used for configuration portability models |
| **FDI (IEC 62769)** | FieldComm Group, ODVA, OPC Foundation, PI, FDT Group | Device integration (device description plus packages) |
| **HART / FOUNDATION Fieldbus / PROFIBUS PA** | FieldComm, PI | Field-level device communication |
| **Ethernet-APL (IEC 63057 SPE basis)** | Industry consortium | Two-wire Ethernet to the field for hazardous areas |
| **Containers (OCI, Kubernetes)** | Linux Foundation / CNCF | Application packaging and orchestration technologies, studied for DCN and OSM use |
| **IEC 61850, IEC 60870-5-104** | IEC | Power-system protocols reachable through gateways |

The IEC 63057 reference is the single-pair Ethernet physical-layer basis for Ethernet-APL. The exact mapping of IEEE and IEC numbers varies, so verify specifics before citing.

---

### Configuration and Application Portability

#### The Portability Problem

Control applications contain logic, tags, alarm limits, interlocks, and graphics. In proprietary systems, these are stored in vendor-specific formats. Open automation separates three layers:

| Layer | What moves | Enabling standards |
| --- | --- | --- |
| **Configuration portability** | Control strategy structure, I/O assignments, parameters, alarms | IEC 61131-3 / IEC 61499 models, AutomationML, OPC UA information models |
| **Application portability** | Compiled or containerized applications running on different DCNs | IEC 61499 runtimes, containers, standard runtime interfaces |
| **System portability** | The whole system definition and its deployment | Orchestration descriptors, declarative system models |

Application portability means taking applications bought from software suppliers and moving them among systems within a company in accordance with applicable licenses. It is distinct from configuration portability and requires a standardized runtime environment. [isa](https://www.isa.org/intech/20190601/)

#### IEC 61499 and Portable Control

IEC 61499 describes applications as networks of **function blocks** connected by **event** and **data** flows, separate from the **devices** and **resources** that run them. An application can be partitioned and mapped onto different devices without rewriting its logic. This separation makes it a good fit for portable, distributed control.

An illustrative (simplified) structure of a function block type, written in the IEC 61499 XML style used by open tools:

```xml
<FBType Name="PID_Loop" Comment="Simplified illustrative PID function block">
  <InterfaceList>
    <EventInputs>
      <Event Name="REQ">
        <With Var="PV"/><With Var="SP"/><With Var="Kp"/><With Var="Ti"/><With Var="Td"/>
      </Event>
    </EventInputs>
    <EventOutputs>
      <Event Name="CNF"><With Var="OUT"/></Event>
    </EventOutputs>
    <InputVars>
      <VarDeclaration Name="PV" Type="REAL"/>
      <VarDeclaration Name="SP" Type="REAL"/>
      <VarDeclaration Name="Kp" Type="REAL"/>
      <VarDeclaration Name="Ti" Type="REAL"/>
      <VarDeclaration Name="Td" Type="REAL"/>
    </InputVars>
    <OutputVars>
      <VarDeclaration Name="OUT" Type="REAL"/>
    </OutputVars>
  </InterfaceList>
</FBType>
```

The element names follow the IEC 61499 compliance profile in general terms. Actual tool-exported files (for example from Eclipse 4diac) include more attributes, algorithms, and an execution control chart, and file formats vary by tool and version.

---

### The O-PAS Connectivity Framework and OPC UA

OPC UA provides the information-modeling and transport layer. The key features that matter for open automation:

- **Client/server** for request/response and subscriptions.
- **PubSub** for one-to-many, low-overhead delivery, with brokered (MQTT, AMQP) and brokerless (UDP multicast, Ethernet layer 2) mappings. PubSub can run over TSN for deterministic delivery.
- **Information models** that describe data semantics. Companion specifications (for example DI for devices, PA-DIM for process automation device information) standardize meaning.
- **Security** at the application layer: X.509 certificates, signing, encryption, and user authentication.
- **Global Discovery Server (GDS)** for certificate and application management.

Early certification coverage was described as including the connectivity framework, network requirements, system management, security, and OPC UA client/server with a global discovery server. [controlglobal](https://www.controlglobal.com/home/article/33038934/plug-and-play-products-testbeds-built-on-o-pas-foundation)

#### Example: Reading a Process Value over OPC UA (Python)

This example uses the open-source `asyncua` library and illustrates the vendor-neutral access pattern that an open architecture enables. The endpoint, namespace, and node identifiers are placeholders.

```python
import asyncio
from asyncua import Client

ENDPOINT = "opc.tcp://192.0.2.10:4840"           # placeholder address (RFC 5737 range)
NODE_ID = "ns=2;s=Unit1.TIC101.PV"              # placeholder node identifier

async def main():
    async with Client(url=ENDPOINT) as client:
        node = client.get_node(NODE_ID)
        value = await node.read_value()
        print(f"TIC101 PV = {value}")

asyncio.run(main())
```

**Output**

```text
TIC101 PV = 87.4
```

The value shown is illustrative. This example uses no security policy and is suitable for a lab only. In production, configure a security policy such as `Basic256Sha256` with certificates and user authentication, consistent with the zones and conduits defined for the plant.

---

### Orchestration and System Management

Orchestration is a major differentiator from traditional DCSs. It handles lifecycle operations across many nodes through a common interface.

**Typical OSM responsibilities**

- Discover and inventory nodes and their capabilities.
- Deploy and start applications on suitable DCNs.
- Monitor health, performance, and resource use.
- Fail over or rebalance applications when a node fails.
- Apply software and firmware updates in a controlled sequence.
- Enforce security policy and manage certificates.

```mermaid
flowchart TD
    A[System definition: applications, resource needs, redundancy policy] --> B[OSM schedules placement on Distributed Control Nodes]
    B --> C[Node agent deploys application: container or runtime image]
    C --> D[Application starts and registers on OCF]
    D --> E[Health and performance monitoring]
    E --> F{Node or application failure?}
    F -->|no| E
    F -->|yes| G[OSM selects replacement node]
    G --> H[State transfer / warm start]
    H --> D
    E --> I{Update available?}
    I -->|yes| J[Staged rollout with rollback plan]
    J --> C
    I -->|no| E
```

**Considerations specific to control**

Container orchestrators such as Kubernetes were designed for IT workloads, where a restart delay of seconds is acceptable. Control applications have different requirements:

- **Determinism.** Scan times from about 10 ms to 1 s demand bounded jitter, which standard Linux kernels and default container networking may not give without tuning (real-time kernels, CPU pinning, isolated cores).
- **State continuity.** A failover must preserve process state and avoid bumping outputs.
- **Safety separation.** Safety instrumented systems (IEC 61511 for process, IEC 61508 for functional safety) are normally kept independent of the open control layer. O-PAS focuses on basic process control, and safety integration is a separate concern.
- **Change control.** Updates to running control applications go through management of change (MOC) procedures. Orchestration must support auditability.

[Inference] Because of these constraints, real-time-capable orchestration for process control is likely to be the hardest and slowest-maturing part of the open-automation stack.

---

### Conformance and Certification

Standards only deliver interoperability if products actually conform. OPAF uses a **profile-based** approach.

| Concept | Description |
| --- | --- |
| **Profile** | A set of requirements for a product category (for example, a DCN, a gateway, or a component of the OCF). It selects which options in the underlying standards are mandatory. |
| **Conformance** | A product meets the requirements of one or more profiles. |
| **Verification lab / test tools** | Independent labs execute test suites against products. |
| **Certification** | OPAF described an initial certification wave that was scheduled to become operational in the first quarter of 2022, following a certification policy published in February 2020. [arcweb](https://www.arcweb.com/industry-best-practices/end-users-share-perspectives-open-process-automation-arc-forum-asia) |

Certification scope has been introduced in stages (for example connectivity and system management first, with portability and orchestration profiles to follow as those parts mature). Check The Open Group's certification register for the products and profiles currently certified.

---

### Related Open Automation Initiatives

O-PAS is one of several efforts. They overlap and are increasingly complementary.

| Initiative | Domain | Core idea |
| --- | --- | --- |
| **NAMUR Open Architecture (NOA)** | Process industry (brownfield) | Adds a secondary, read-only monitoring-and-optimization channel alongside the core control system without touching it |
| **Module Type Package (MTP, VDI/VDE/NAMUR 2658)** | Modular process plants | Standardized, machine-readable description of process modules for plug-and-produce integration under a process orchestration layer |
| **OPC UA FX (Field eXchange)** | Factory and process, controller-to-controller and controller-to-device | OPC Foundation extension for deterministic, open field-level communication, designed to work over TSN |
| **Asset Administration Shell (IEC 63278)** | Industry 4.0 | Standardized digital representation of an asset, with submodels for data and capabilities (Plattform Industrie 4.0 concept) |
| **IEC 61499 and Eclipse 4diac** | Distributed control | Open-source IEC 61499 development environment and runtime |
| **PLCopen** | Machine and factory automation | Standardized function block libraries and the OPC UA mapping for IEC 61131-3 |
| **Ethernet-APL** | Process field level | Single-pair Ethernet with power for hazardous areas, enabling Ethernet to the instrument |
| **Open-source controllers and edge runtimes** | Edge/IT-OT convergence | Linux-based soft PLCs and container runtimes (availability and maturity vary) |
| **Software-defined automation / virtual PLC (vPLC)** | Factory and process | Control logic decoupled from hardware and run as software on commodity servers |

**NOA in more detail.** NAMUR Open Architecture is a pragmatic approach for existing plants. The core automation (the "NOA core") keeps running unchanged. A separate **monitoring and optimization (M+O)** path uses a unidirectional connection, often through a data diode or secured gateway, to extract data for analytics and condition monitoring. This avoids risk to control and fits plants that cannot replace their DCS.

**MTP in more detail.** An MTP file packages a module's interfaces, services, human-machine interface, and process-control-engineering information in a vendor-neutral format (using AutomationML and OPC UA). A **Process Orchestration Layer (POL)** then reads MTPs and composes modules into a production process without custom integration.

---

### Industrial Network Implications

Open automation changes network design because communication becomes the backbone instead of an internal bus.

| Aspect | Implication |
| --- | --- |
| **IT/OT convergence** | Standard Ethernet and IP networks carry control traffic, so network engineering and cybersecurity skills become central to control engineering. |
| **Segmentation** | IEC 62443 zones and conduits partition DCNs, gateways, management, and enterprise connections. |
| **Determinism** | Control traffic over shared networks needs QoS (DSCP, VLAN priority) at a minimum and TSN (IEEE 802.1AS, 802.1Qbv) where hard timing is required. |
| **Redundancy** | Network redundancy such as PRP, HSR, MRP, or RSTP rings complements node-level redundancy. Recovery time must be shorter than the control loop's tolerance. |
| **Time synchronization** | Orchestrated, distributed systems require accurate time (PTP/gPTP) for event sequencing and alarm timestamps. |
| **Discovery and naming** | OPC UA discovery and the GDS replace static, vendor-specific addressing. |
| **Bandwidth and latency budgets** | Moving I/O onto the network increases traffic. Capacity and delay budgets should be verified (see network calculus and queueing models). |

#### Example: Latency Budget for a Networked Control Loop

A control loop that formerly ran inside one controller now spans an I/O node, the network, and a DCN. The budget must fit within the scan cycle.

$$T_{loop} = t_{input} + t_{net,up} + t_{exec} + t_{net,down} + t_{output}$$

**Example**

Assume a 100 ms control scan with these (illustrative) contributions:

| Component | Time |
| --- | --- |
| I/O input processing | 10 ms |
| Network, I/O to DCN | 2 ms |
| Control execution | 20 ms |
| Network, DCN to I/O | 2 ms |
| I/O output processing | 10 ms |

$$T_{loop} = 10 + 2 + 20 + 2 + 10 = 44\ \text{ms}$$

This uses 44% of the scan period and leaves headroom for jitter and retransmission. If network delay under congestion rose to 15 ms each way, the total would reach $10 + 15 + 20 + 15 + 10 = 70$ ms, still inside 100 ms but with a much thinner margin. Process loops are slower than discrete-machine loops, so most process control tolerates this, but fast loops (compressor anti-surge control, for example) may need much tighter budgets and dedicated handling.

---

### Security Architecture

Security is a design driver, not an add-on.

#### IEC 62443 Alignment

- **Zones and conduits.** Group assets by criticality and function (control, safety, management, DMZ) and control the communication paths between them.
- **Security levels (SL 1 to SL 4).** Target levels (SL-T) are set per zone from risk assessment, and component and system capabilities (SL-C) must meet them.
- **Foundational requirements (FR 1 to FR 7).** Identification and authentication control, use control, system integrity, data confidentiality, restricted data flow, timely response to events, and resource availability.
- **Secure product development lifecycle (IEC 62443-4-1)** and **component requirements (IEC 62443-4-2)** for suppliers.

#### OPC UA Security

| Mechanism | Purpose |
| --- | --- |
| Application instance certificates (X.509) | Mutual authentication of applications |
| Message signing and encryption | Integrity and confidentiality of the channel |
| User authentication tokens | Role-based access to nodes and methods |
| GDS and certificate management | Scalable trust distribution and renewal |

#### Risks Specific to Open Architectures

| Risk | Description | Mitigation |
| --- | --- | --- |
| **Larger attack surface** | Commodity hardware, standard OS, and containers expose well-known vulnerabilities | Patch management, minimal images, hardening, vulnerability scanning with MOC |
| **Supply chain** | Multi-vendor software and images | Signed artifacts, software bills of materials (SBOMs), trusted registries |
| **Orchestrator compromise** | OSM can deploy and modify applications everywhere | Strong authentication, role separation, signed change sets, audit logs |
| **Certificate sprawl** | Many OPC UA applications need managed certificates | GDS-based lifecycle automation |
| **Flat networks** | Open IP connectivity can enable lateral movement | Segmentation per zone and conduit, monitoring at conduits |
| **Legacy gateways** | Gateways may bridge insecure legacy protocols | Isolate in dedicated zones, restrict allowed functions |

---

### Migration Strategies

Most plants cannot replace a DCS in one step, so open automation adoption is generally incremental.

| Strategy | Description | Typical use |
| --- | --- | --- |
| **Greenfield** | Build a new unit or plant with an O-PAS style architecture | New capacity projects, field trials |
| **Overlay (NOA-style)** | Add an open monitoring and optimization layer beside existing control | Analytics and optimization with minimal control risk |
| **Island replacement** | Replace one controller group or unit with open components, connected through gateways | Lifecycle replacement of obsolete subsystems |
| **I/O-first** | Introduce open, networked I/O while retaining existing control logic | Reducing I/O cabling cost and lock-in |
| **Full migration** | Convert control logic and graphics to an open platform | Major turnarounds, with significant engineering effort |

**Practical steps**

1. Inventory existing control logic, I/O, networks, and interfaces.
2. Specify requirements using O-PAS conformance as a procurement criterion (for example in requests for proposal).
3. Pilot on a low-risk unit before wider deployment.
4. Validate timing and failover behavior in a testbed or a digital twin of the network.
5. Define MOC, patching, and certificate-management processes for the new components.
6. Train operations and engineering staff on the new tools.

---

### Benefits and Challenges

| Benefits | Challenges |
| --- | --- |
| Reduced vendor lock-in and improved negotiating position | Standards are still maturing, especially application portability and orchestration |
| Component interchangeability and best-of-breed selection | Few products certified across all profiles so far [Inference, verify against the certification register] |
| Easier technology refresh (hardware lifecycle decoupled from software) | Integration responsibility shifts toward the owner or system integrator |
| Faster adoption of analytics, edge compute, and modern security | Skills gap in IT/OT, networking, and cybersecurity |
| Lower long-term migration cost through portable configuration | Real-time determinism over commodity IT infrastructure needs careful engineering |
| Unified, standards-based security model | Larger, more diverse attack surface to defend |
| Scalable architecture for small and large systems | Safety systems remain separate, so full convergence is limited |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating "open" as "plug and play" | Integration surprises, unmet timing | Require conformance evidence, test in a pilot, budget for integration |
| Assuming portability without a runtime contract | Logic moves but behaves differently | Specify execution semantics, validate on each target |
| Ignoring determinism in virtualized stacks | Jitter, missed scans | Real-time kernels, CPU isolation, network QoS and TSN, measured validation |
| Putting safety functions in the open layer | Safety integrity compromised | Keep SIS independent per IEC 61511 and IEC 61508 |
| Weak certificate management | Outages or untrusted peers | Deploy a GDS and automate renewal |
| Unmanaged software updates | Control disruption or vulnerabilities | MOC-integrated, staged updates with rollback |
| Mixing OT and IT patch cadences | Instability | Separate zones, defined maintenance windows |
| Overestimating version maturity | Building on unfinished parts | Check the current status of each part and profile before committing |

---

### Key Points

- Open Process Automation (OPAF and the O-PAS Standard) defines a vendor-neutral reference architecture for process control built from Distributed Control Nodes, an OPC UA-based connectivity framework, and orchestration and system management.
- O-PAS is a "standard of standards." It profiles existing standards (OPC UA, IEC 62443, IEC 61131-3, IEC 61499, Redfish, AutomationML) and creates new specifications only where gaps exist.
- The roadmap progresses from interoperability, to configuration portability, to application portability and system orchestration. Confirm the latest published version and part structure at the source.
- Profile-based conformance and certification, with independent verification, are what turn the standard into practical interoperability.
- Complementary initiatives (NOA, MTP, OPC UA FX, AAS, Ethernet-APL, IEC 61499) address brownfield overlay, modular plants, field-level communication, digital representation, and portable control.
- Open architectures move communication to a shared Ethernet and IP backbone, which raises the importance of segmentation, QoS or TSN, time synchronization, and IEC 62443-aligned security.
- Orchestration and determinism for control workloads are the hardest technical problems, and safety systems stay separate.
- Adoption is incremental: greenfield pilots, NOA-style overlays, and island replacements precede full migrations.

### Conclusion

Open process automation and related open automation standards aim to break the coupling between control hardware, software, and vendors that has defined traditional DCS architectures. Success depends on conformance-tested interoperability, secure OPC UA-based communication, portable control applications, and manageable orchestration. For network engineers, the main shift is that the industrial network becomes the system backbone, so segmentation, determinism, time synchronization, and security must be engineered with the same rigor as the control logic itself. Because the standards and certification programs are still evolving, practitioners should verify current versions, parts, and certified products before committing to an architecture.

### Related Topics

- OPC UA information models, companion specifications, and PubSub over TSN
- OPC UA FX (Field eXchange) and controller-to-controller communication
- IEC 62443 zones, conduits, and security levels in practice
- IEC 61499 function blocks and Eclipse 4diac runtimes
- NAMUR Open Architecture (NOA) and monitoring-and-optimization channels
- Module Type Package (MTP) and modular process plants
- Asset Administration Shell (IEC 63278) and AutomationML (IEC 62714)
- Ethernet-APL and single-pair Ethernet for the process field level
- Virtual PLCs, software-defined automation, and real-time containers
- Time-Sensitive Networking scheduling for converged control networks
- Digital twins for validating open-architecture migrations
- Functional safety integration (IEC 61511, IEC 61508) alongside open control
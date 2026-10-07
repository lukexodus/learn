## OPC UA Field Level Communications Initiative


### Overview

The **OPC UA Field Level Communications (FLC) Initiative** is an OPC Foundation program, announced in 2018, to extend OPC UA down to the field level of industrial automation. Its goal is a single, open, vendor-neutral, standards-based communication framework spanning sensors, actuators, drives, I/O, controllers, edge devices, and cloud systems. It is built on **OPC UA Client/Server**, **OPC UA PubSub (Part 14)**, and **Time-Sensitive Networking (TSN)**.

The initiative targets the long-standing split between the IT-facing part of the automation pyramid (OPC UA) and the field-level part (proprietary or fragmented industrial Ethernet and fieldbus protocols such as PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, and POWERLINK).

**Key Points**

- The FLC Initiative is an organizational and technical effort. Its main technical deliverable is the **OPC UA FX (Field eXchange)** family of specifications.
- It is a joint effort of many automation vendors and standards organizations. [Unverified: current member list and exact participation levels]
- It uses OPC UA semantics plus TSN determinism on standard Ethernet, rather than creating a new fieldbus.
- Scope: controller-to-controller (C2C), controller-to-device (C2D), device-to-device, and field-to-cloud data exchange.

### Motivation and Problem Statement

| Problem | FLC Initiative Response |
| --- | --- |
| Many incompatible fieldbuses and industrial Ethernet variants | One common, open stack at all levels |
| Vendor-specific device description formats (GSDML, ESI, EDS) | OPC UA information models and Companion Specifications |
| Gateways and protocol converters between control and IT layers | Native OPC UA from sensor to cloud |
| Proprietary real-time mechanisms and dedicated ASICs | Standard IEEE 802.1 TSN Ethernet |
| Limited controller-to-controller interoperability across vendors | Standardized C2C connection and data exchange models |
| Fragmented engineering and commissioning workflows | Standardized configuration, connection management, and asset models |
| Inconsistent security across levels | OPC UA security model applied end to end |

### Initiative Goals

1. **A single open standard** for field-level communication, from the device to the cloud.
2. **Multi-vendor interoperability** of controllers, drives, I/O, sensors, and other devices.
3. **Real-time, deterministic communication** using TSN.
4. **Consistent semantics** by modeling field devices with OPC UA information models.
5. **Converged networks** in which control, diagnostics, and IT traffic share one Ethernet infrastructure.
6. **Security by design**, applying OPC UA authentication, authorization, and message-level protection.
7. **Certification and conformance** through OPC Foundation testing and compliance programs.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>FLC Initiative Technology Architecture (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold">FLC Initiative Architecture (svg_diagram)</text>
<rect x="40" y="45" width="680" height="55" fill="#e8f0fe" stroke="#1a56db" />
<text x="380" y="68" text-anchor="middle" font-weight="bold">Cloud / MES / ERP / Analytics</text>
<text x="380" y="88" text-anchor="middle">OPC UA Client/Server, PubSub over MQTT/AMQP</text>
<rect x="40" y="110" width="680" height="55" fill="#e6f7ec" stroke="#1e8e3e" />
<text x="380" y="133" text-anchor="middle" font-weight="bold">Edge / Supervisory Controllers</text>
<text x="380" y="153" text-anchor="middle">OPC UA FX Controller-to-Controller (C2C)</text>
<rect x="40" y="175" width="680" height="55" fill="#fff4e5" stroke="#c77700" />
<text x="380" y="198" text-anchor="middle" font-weight="bold">Controllers (PLC / Motion / Robot)</text>
<text x="380" y="218" text-anchor="middle">OPC UA FX Controller-to-Device (C2D), Connection Management</text>
<rect x="40" y="240" width="680" height="55" fill="#f3e8fd" stroke="#7b1fa2" />
<text x="380" y="263" text-anchor="middle" font-weight="bold">Field Devices</text>
<text x="380" y="283" text-anchor="middle">Drives, I/O, Sensors, Actuators (AutomationComponents)</text>
<rect x="40" y="305" width="680" height="55" fill="#fce8e6" stroke="#d93025" />
<text x="380" y="328" text-anchor="middle" font-weight="bold">Transport</text>
<text x="380" y="348" text-anchor="middle">OPC UA PubSub (UADP / Ethernet) + TSN (802.1AS, Qbv, CB, Qci, Qcc)</text>
<rect x="40" y="370" width="680" height="45" fill="#e8eaed" stroke="#3c4043" />
<text x="380" y="398" text-anchor="middle" font-weight="bold">Standard Ethernet (IEEE 802.3), incl. Single Pair Ethernet / APL (Advanced Physical Layer) options</text>
</svg>

### Technology Building Blocks

| Building Block | Role in the Initiative |
| --- | --- |
| **OPC UA Client/Server** | Configuration, diagnostics, browsing, method calls (non-cyclic) |
| **OPC UA PubSub (Part 14)** | Cyclic, real-time, one-to-many data exchange |
| **UADP over Ethernet (EtherType 0xB62C)** | Layer 2 real-time encoding and transport |
| **TSN (IEEE 802.1)** | Deterministic delivery, time synchronization, redundancy, policing |
| **OPC UA Information Models** | Semantic description of devices and functions |
| **OPC UA Security** | Authentication, authorization, signing, encryption, key distribution (SKS) |
| **Companion Specifications** | Domain-specific models (e.g., PLCopen, Robotics, Machinery) |
| **OPC UA FX** | The field-level specification suite that composes the above |
| **Ethernet-APL / 10BASE-T1L** | Physical layer option for process automation and field devices [Unverified: APL scope within FLC deliverables] |

### Workgroup Organization

The FLC Initiative was structured into coordinated working groups. The high-level areas are as follows. [Unverified: exact group names and numbering, which have evolved over time]

| Workgroup Area | Focus |
| --- | --- |
| **Technical / Architecture** | Overall architecture, FX specification development |
| **Controller-to-Controller (C2C)** | Cross-vendor PLC and controller data exchange |
| **Controller-to-Device (C2D)** | Devices such as I/O, drives, and sensors |
| **Safety** | Functional safety communication over OPC UA (**OPC UA Safety**) |
| **Motion** | Synchronized motion control use cases |
| **Process Automation** | Needs of the process industry (e.g., Ethernet-APL alignment) |
| **Marketing / Liaison** | Communication and cooperation with other standards bodies |
| **Certification / Testing** | Conformance test tools and compliance programs |

### Liaisons with Other Organizations

The initiative coordinates with standards bodies and industry organizations whose work intersects with field-level communication.

| Organization | Relationship |
| --- | --- |
| **IEEE 802.1 TSN Task Group** | TSN standards used as the deterministic transport |
| **IEC/IEEE 60802** | TSN Profile for Industrial Automation |
| **PI (PROFIBUS & PROFINET International)** | Collaboration on OPC UA and TSN; PROFINET over TSN |
| **ODVA** | EtherNet/IP and CIP over TSN; OPC UA interworking |
| **CLPA (CC-Link Partner Association)** | Industrial Ethernet interoperability |
| **ETG (EtherCAT Technology Group)** | Mapping and coexistence discussions |
| **PLCopen** | Function-block-oriented motion and PLC information models |
| **Ethernet-APL Project** | Two-wire Ethernet physical layer for process automation |
| **FieldComm Group, NAMUR, ODVA, PI, OPC Foundation** | Process-industry technology alignment [Unverified: exact roles] |

Where the initiative and other bodies overlap in scope, the level of formal agreement varies. [Inference: liaison depth and outcomes vary by organization]

### OPC UA FX (Field eXchange)

**OPC UA FX** is the concrete technical result of the FLC Initiative: a set of OPC UA specifications for communication, connection management, and configuration at the field level.

#### Core Concepts

| Concept | Description |
| --- | --- |
| **AutomationComponent** | A logical unit (e.g., a controller or device) that exposes functionality through OPC UA |
| **FunctionalEntity** | A function within an AutomationComponent with defined inputs, outputs, and configuration |
| **Connection Endpoint** | Interface of a FunctionalEntity used to establish cyclic data connections |
| **Connection Manager** | Component that handles creation, monitoring, and teardown of connections |
| **Asset / Configuration Information** | Standardized models for identity, configuration, and diagnostics |
| **Communication Stack** | PubSub with UADP (fixed-layout real-time) over Ethernet/TSN |

#### Connection Establishment Flow

```mermaid
sequenceDiagram
    participant ENG as Engineering / Initiator
    participant A as AutomationComponent A (Publisher side)
    participant B as AutomationComponent B (Subscriber side)
    participant NET as TSN Network (CNC/CUC)
    ENG->>A: Browse FunctionalEntities and Endpoints (Client/Server)
    ENG->>B: Browse FunctionalEntities and Endpoints (Client/Server)
    ENG->>A: Call EstablishConnections (connection parameters)
    A->>B: Configure peer side and PubSub settings
    A->>NET: Request stream reservation (period, size, latency)
    NET-->>A: Stream parameters (VLAN, PCP, offsets)
    A-->>ENG: Connection established, status
    A-->>B: Cyclic UADP NetworkMessages (scheduled traffic)
    ENG->>A: Monitor ConnectionStatus / Diagnostics
    ENG->>A: Call CloseConnections (teardown)
```

The standardized methods used for connection management (for example, `EstablishConnections` and `CloseConnections`) let any compliant engineering tool create connections between devices from different vendors without proprietary tooling. [Unverified: exact method names and argument structures; confirm against the current OPC UA FX specification]

#### Specification Parts and Scope

OPC UA FX content is organized into multiple parts (Information Model, Connection Management, Data Exchange, Asset and Configuration, and others). [Unverified: part numbers and publication status, which progress incrementally across releases]

| Scope Stage | Focus |
| --- | --- |
| **Stage 1: Controller-to-Controller (C2C)** | Interoperable data exchange and connection management between controllers |
| **Stage 2: Controller-to-Device (C2D)** | Standard device models for I/O, drives, and similar devices |
| **Later Stages** | Motion, safety, functional extensions, and broader device classes |

### Communication Patterns Supported

| Pattern | Mechanism | Example |
| --- | --- | --- |
| **Cyclic I/O exchange** | PubSub, UADP, fixed layout over Ethernet/TSN | Controller reading drive feedback each cycle |
| **Acyclic access** | Client/Server services, methods | Parameter read/write, firmware info |
| **Event and alarm reporting** | Client/Server subscriptions or PubSub events | Device diagnostic alarms |
| **Synchronized multi-device operation** | TSN time synchronization (802.1AS) and scheduled traffic | Multi-axis motion |
| **Vertical streaming to cloud** | PubSub over MQTT/AMQP, JSON or UADP | Edge analytics |

### Data Modeling for Field Devices

Field-level devices are described through OPC UA **information models** built from **ObjectTypes**, **VariableTypes**, and **Companion Specification** content. A simplified device model might look like this:

```plaintext
AutomationComponent: Drive_01
├── Identification (DeviceType, Manufacturer, SerialNumber)
├── FunctionalEntity: SpeedControl
│   ├── Inputs
│   │   └── SpeedSetpoint (Float, rpm)
│   ├── Outputs
│   │   └── ActualSpeed (Float, rpm)
│   └── Configuration
│       └── MaxAcceleration (Float)
├── Diagnostics
│   └── StatusWord (UInt16)
└── Connection Endpoints
    ├── SpeedSetpoint (Subscriber side)
    └── ActualSpeed (Publisher side)
```

A controller binds to `SpeedSetpoint` and `ActualSpeed` through standardized connection management. The data then flows cyclically as PubSub messages, while the model remains browsable through Client/Server.

### Real-Time and Determinism Considerations

Cycle-time targets depend on the application class. The figures below are indicative.

| Application Class | Typical Cycle Time | Jitter Requirement |
| --- | --- | --- |
| Process automation / monitoring | 100 ms - 1 s | Relaxed |
| Discrete factory automation | 1 - 10 ms | Moderate |
| Motion control | 31.25 µs - 1 ms | Sub-microsecond to microsecond range |
| Safety-related cyclic exchange | Application dependent | Bounded, with watchdog monitoring |

A standard timing relationship for a cyclic connection:

$$T_{cycle} \geq T_{tx} + T_{net,max} + T_{proc,sub}$$

where $T_{tx}$ is the publisher transmission time, $T_{net,max}$ is the worst-case network latency, and $T_{proc,sub}$ is the subscriber processing time. The schedule must satisfy this inequality with margin.

### Security Model

The initiative applies OPC UA's security architecture consistently across levels.

| Layer | Mechanism |
| --- | --- |
| **Application authentication** | X.509 application instance certificates |
| **User authentication/authorization** | User identity tokens, role-based access |
| **Client/Server channel** | SecureChannel with signing and encryption |
| **PubSub messages** | Message signing and encryption with group keys |
| **Key distribution** | Security Key Service (SKS) and SecurityGroups |
| **Network layer** | VLAN segmentation, 802.1Qci policing, optional 802.1X/MACsec |

Security for constrained field devices (limited CPU, memory, and certificate-handling capability) remains an active design concern. [Inference: lightweight provisioning and certificate lifecycle management are open deployment challenges]

### OPC UA Safety

The initiative includes work on **functional safety** communication. OPC UA Safety defines a safety layer, following the **black channel principle**, so that safety-related data can be transported over the same standard OPC UA and TSN infrastructure. The safety layer detects transmission errors (corruption, repetition, loss, delay, insertion, masquerade) independently of the underlying channel.

**Key Points**

- The **black channel** principle means the transport is not assumed to be safe; the safety layer adds its own integrity measures.
- The target integrity levels and certification path follow IEC 61784-3 and IEC 61508 concepts. [Unverified: exact SIL claims and certification status]

### Conformance and Certification

| Element | Description |
| --- | --- |
| **Profiles and Facets** | Defined in OPC UA Part 7 to state what a product supports |
| **Compliance Test Tool (CTT)** | OPC Foundation tool to verify specification conformance |
| **Independent test labs** | Third-party labs performing certification |
| **Interoperability events (plugfests)** | Multi-vendor demonstrations and testing |

Multi-vendor demonstrations of the initiative's technology have been shown at industrial trade events. [Unverified: specific event dates and participants]

### Comparison: FLC Initiative vs Traditional Fieldbus Approaches

| Aspect | FLC Initiative (OPC UA FX + TSN) | Conventional Fieldbus / Industrial Ethernet |
| --- | --- | --- |
| Governance | Open, multi-organization | Usually a single consortium per protocol |
| Data semantics | OPC UA information models | Protocol-specific device descriptions |
| Hardware | Standard Ethernet with TSN features | Often specialized ASICs/FPGA |
| Vertical integration | Native | Usually needs gateways |
| Multi-protocol convergence | Targeted through TSN | Limited, protocol-dependent |
| Maturity | Emerging, expanding | Mature, large installed base |
| Migration | Coexistence and gradual adoption | Existing deployments dominate |

### Migration and Adoption Strategy

```mermaid
flowchart LR
    A[Legacy Fieldbus Plant] --> B[Add OPC UA Client/Server Gateways]
    B --> C[Introduce OPC UA PubSub for C2C]
    C --> D[Deploy TSN Infrastructure]
    D --> E[Adopt OPC UA FX for C2D]
    E --> F[Converged OPC UA over TSN Plant]
```

**Practical steps**

1. **Assess** the existing installed base and classify real-time requirements per machine and line.
2. **Introduce OPC UA** at the supervisory and C2C level first, where real-time requirements are less strict.
3. **Upgrade network infrastructure** to TSN-capable bridges at the cell or line level.
4. **Pilot FX-based connections** between a limited number of compliant devices.
5. **Establish time synchronization, security, and monitoring practices** before scaling.
6. **Expand** to device-level communication as compliant products become available.

### Benefits and Limitations

| Benefits | Limitations / Open Issues |
| --- | --- |
| Open, vendor-neutral data semantics | Specification suite still maturing; coverage of device classes is incomplete [Inference] |
| Converged networks reduce infrastructure cost | TSN configuration tooling (CNC/CUC) interoperability still developing [Inference] |
| Consistent security model end to end | Constrained devices must support certificates and key management |
| Reduced gateways and protocol conversion | Large installed base of legacy fieldbus equipment |
| Multi-vendor interoperability | Hard real-time motion performance must be proven per product and application |
| Simplified engineering via standardized connection management | Skills and tooling for TSN and FX need wide availability |

### Example: Declaring a Controller-to-Controller Exchange (Conceptual)

The following pseudo-configuration shows the information an engineering tool gathers to establish a C2C connection. It is conceptual and does not reproduce a normative schema.

```yaml
connection:
  name: LineA_to_LineB_Handshake
  publisher:
    component: Controller_A
    endpoint: ProductReady        # FunctionalEntity output
  subscriber:
    component: Controller_B
    endpoint: UpstreamReady       # FunctionalEntity input
  transport:
    profile: pubsub-eth-uadp
    encoding: UADP-fixed-layout
    publishing_interval_ms: 2
    vlan_id: 10
    pcp: 6
  timing:
    max_latency_us: 500
    keep_alive_multiplier: 3      # watchdog: missed cycles before fault
  security:
    mode: SignAndEncrypt
    security_group: LineControl_SG
```

**Output**: After the connection is established, the publisher sends a UADP NetworkMessage every 2 ms. The subscriber marks the connection faulted if the keep-alive window is exceeded (3 missed cycles). Behavior of fault handling can vary by implementation.

### Summary Table: Key Terms

| Term | Meaning |
| --- | --- |
| **FLC** | Field Level Communications (initiative name) |
| **FX** | Field eXchange (specification suite) |
| **C2C / C2D** | Controller-to-Controller / Controller-to-Device |
| **UADP** | UA Datagram Protocol (PubSub binary encoding) |
| **TSN** | Time-Sensitive Networking |
| **CNC / CUC** | Central Network Controller / Central User Configurator |
| **SKS** | Security Key Service |
| **APL** | Advanced Physical Layer (Ethernet-APL) |
| **CTT** | Compliance Test Tool |

### Conclusion

The OPC UA Field Level Communications Initiative aims to make OPC UA the common open communication layer for the whole automation stack, including the field level that has been dominated by proprietary industrial Ethernet and fieldbus protocols. By combining OPC UA information models, PubSub, and security with TSN's deterministic Ethernet, and by standardizing connection management and device models through OPC UA FX, the initiative targets multi-vendor interoperability, network convergence, and simpler engineering. Adoption is gradual and coexists with established protocols, so careful migration planning, conformance testing, and attention to device security are central to successful deployments.

**Related Topics**

- OPC UA FX specification parts: connection management, information model, and asset management
- OPC UA over TSN: PubSub over Ethernet with IEEE 802.1 TSN
- OPC UA PubSub (Part 14): DataSets, WriterGroups, and UADP encoding
- IEC/IEEE 60802 TSN Profile for Industrial Automation
- OPC UA Safety and the black channel principle
- OPC UA Security: SecureChannel, PubSub security, and Security Key Service
- Ethernet-APL and 10BASE-T1L for field devices
- OPC UA Companion Specifications (PLCopen, Robotics, Machinery, PackML)
- PROFINET over TSN and EtherNet/IP over TSN convergence
- OPC UA Compliance Test Tool and certification programs
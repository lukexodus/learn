## OPC UA for Industrial Interoperability


### Overview

OPC UA (Open Platform Communications Unified Architecture) is a platform-independent, secure industrial interoperability standard designed to enable uniform standardized and secure communication across application domains and levels of the automation control hierarchy — from field-level sensors up through control systems to enterprise IT — progressively replacing OPC Classic and many vendor-specific protocols. Unlike the transport-focused protocols covered elsewhere in this chapter (MQTT, CAN, EtherCAT), OPC UA's defining contribution is a standardized **information model**: not just how bytes move, but how the meaning of the data they carry is described, discovered, and exchanged consistently across vendors.

### OPC UA's Core Design Goals

**Key Points**

- **Platform independence**: OPC UA is defined independently of any specific operating system, programming language, or hardware platform, in contrast to its predecessor OPC Classic, which was tied to Windows-specific COM/DCOM technology — this platform independence is a primary reason OPC UA has seen broader adoption across embedded, Linux-based, and cross-vendor industrial contexts than OPC Classic achieved
- **Unified architecture**: a single specification family covering data access, alarms/events, historical data, and program execution, replacing OPC Classic's separate, loosely related specifications for each of these concerns
- **Built-in security**: OPC UA specifies application authentication, user authentication, message signing, and encryption as part of the core standard rather than as an optional add-on — a deliberate contrast to many older industrial protocols that were designed assuming a physically isolated network and have had security retrofitted, often awkwardly, after the fact
- **Information modeling**: OPC UA defines a formal, extensible object model (nodes, references, types) allowing a device or system to expose not just raw data values but their semantic meaning, relationships, and structure in a standardized, machine-interpretable way — this is the capability that most distinguishes OPC UA from a purely transport-level protocol

### Client-Server Model (Classic OPC UA)

```mermaid
flowchart LR
    C1[OPC UA Client: SCADA/HMI] -->|request/response, session-based| S[OPC UA Server: PLC/Device]
    C2[OPC UA Client: Historian] -->|request/response, session-based| S
    S --> AS[Address Space: structured Information Model]
```

**Key Points**

- OPC UA's original and still widely deployed communication model is **client-server**: a client establishes a session with a server and issues requests (read, write, browse, subscribe to changes) against that server's exposed **address space** — a structured, standardized representation of the server's data organized as a graph of nodes and typed references between them
- This client-server model is well suited to request/response and monitored-item subscription patterns (a client "subscribing" to be notified of changes to a specific node, conceptually similar to a topic subscription but negotiated per-session with the specific server rather than via a broker) but was explicitly noted, even in the OPC UA PubSub extension's own motivating rationale, as a protocol for flexible best-effort communication in automation without hard real-time requirements — the client-server model alone does not address the harder real-time determinism needs some field-level automation requires
- **Address space browsing**: a client can discover a server's structure and capabilities dynamically at runtime by browsing its address space, rather than requiring the client to have prior, hardcoded knowledge of exactly what that specific server exposes — this dynamic discoverability is a direct benefit of OPC UA's formal information modeling and a capability CANopen's fixed object-dictionary addressing (index/sub-index known in advance from a device profile) does not provide in the same way

### OPC UA PubSub Extension

To address the client-server model's limitations for many-to-many and lower-level field communication, OPC UA was extended with a Publish/Subscribe data exchange capability (Part 14 of the specification), opening up new usage scenarios including many-to-many communication.

```mermaid
flowchart LR
    P1[Publisher Node] -->|IP multicast / UDP| M((Multicast Group))
    P2[Publisher Node] --> M
    M --> S1[Subscriber Node]
    M --> S2[Subscriber Node]
    M --> S3[Subscriber Node]
```

**Key Points**

- OPC UA PubSub extends OPC UA's reach to the deepest levels of the shop floor, enabling optimized, low-power, low-latency communication on local networks between controllers, sensors, and embedded devices — a domain where full client-server session negotiation would be comparatively heavyweight, with early implementations demonstrated running on constrained 8-bit controllers using as little as 2kB of SRAM. PubSub also enables use of UDP for establishing low-latency, loss-tolerant connections on local networks.
- Notably, OPC UA PubSub can operate in a **brokerless** mode using IP multicast, distinct from MQTT's broker-mediated architecture — an implementation demonstrated brokerless OPC UA Pub/Sub via IP multicast using the standard's binary message encoding format, more structurally similar to DDS's brokerless peer discovery model than to MQTT's centralized broker
- This PubSub extension addresses many-to-many communication needs the client-server model handles awkwardly (a client-server session is inherently one client talking to one server at a time, even if multiple clients can each independently subscribe to the same server), while retaining the same underlying OPC UA information model for describing what the published data actually means

### OPC UA PubSub over TSN: Real-Time Determinism

**Key Points**

- Recognizing that PubSub over standard best-effort Ethernet still does not meet hard-real-time determinism requirements, OPC UA has been further integrated with Time-Sensitive Networking (TSN) — a set of IEEE 802.1 Ethernet extensions providing time synchronization and traffic shaping — specifically to enable communication with critical real-time requirements, directly connecting OPC UA to the broader industrial Ethernet determinism landscape covered under EtherCAT and industrial Ethernet
- This combination uses TSN as a link-layer (Level 2) protocol configured so it does not interfere with traditional Level 3 traffic (standard UDP/TCP), allowing real-time OPC UA PubSub traffic and non-real-time traffic to coexist on the same physical network — a capability specifically termed "converged networking," letting a single Ethernet infrastructure serve both deterministic field-level control traffic and conventional IT traffic rather than requiring physically separate networks for each
- Key TSN mechanisms involved include IEEE 802.1AS (high-precision time synchronization, a profile of the PTP concept introduced under distributed computation across onboard processors) and IEEE 802.1Qbv (time-aware traffic shaping, scheduling specific time slots for real-time traffic) — together providing the deterministic timing guarantee that plain multicast UDP PubSub alone cannot
- A notable implementation detail from this integration effort: because a real-time publisher's timing must not depend on non-deterministic OS scheduling, the publisher can be run inside a hardware-triggered interrupt to ensure short delays and small jitter — directly connecting back to the interrupt-driven, deferred-work architecture discussed under interrupt handling and hardware timers, here applied specifically to guarantee an OPC UA publish operation's timing determinism

### Open-Source Reference Implementation: open62541

**Key Points**

- **open62541** is a widely used open-source OPC UA implementation, licensed under the Mozilla Public License 2.0, that can be freely copied and distributed and used in proprietary products — a similar role to SOEM's position in the EtherCAT ecosystem, providing a non-proprietary foundation for OPC UA adoption without requiring a from-scratch protocol implementation
- Multi-year, multi-phase community development efforts (led by organizations including OSADL, Fraunhofer IOSB, and Kalycito, with participation from companies such as Intel, Siemens, and Pepperl+Fuchs) have progressively added OPC UA PubSub over TSN capability, VLAN support (IEEE 802.1Q), and real-time performance enhancements to open62541, with an explicit stated goal of making it a fully-fledged hard-real-time successor to older real-time Ethernet communication systems
- These development phases have also produced a certifiable OPC UA server implementation adhering to the OPC Foundation's "micro embedded device server" profile, extending OPC UA's practical reach down to genuinely constrained embedded targets rather than only larger industrial PCs and PLCs
- [Unverified: the most current phase and specific feature completeness of this ongoing community effort should be verified against current open62541 project documentation and OSADL's project pages directly, given the multi-year, phase-based nature of this development work and the pace at which TSN/PubSub tooling continues to evolve]

### OPC UA's Role Relative to Other Protocols in This Chapter

**Example**

| Protocol | Primary Strength | OPC UA's Relationship |
| --- | --- | --- |
| CAN/CANopen | Robust, low-cost, well-established field bus with standardized device profiles (CiA 402) | OPC UA operates at a higher information-modeling layer; a gateway can expose CANopen device data through an OPC UA server's address space for enterprise-level access |
| EtherCAT | Extremely low-jitter, high-determinism motion control | OPC UA PubSub over TSN targets a similar real-time determinism goal via a different mechanism (TSN traffic shaping vs. EtherCAT's processing-on-the-fly), and the two are not mutually exclusive within one facility's overall network architecture |
| MQTT | Lightweight, broker-mediated, IoT/cloud-oriented telemetry bridging | OPC UA PubSub can operate brokerless via multicast, and OPC UA's formal information model provides richer, more standardized semantic description than MQTT's schema-less topic/payload approach (partially addressed for MQTT by Sparkplug B) |
| PROFINET / EtherNet/IP | Established plant-floor Ethernet-based fieldbus with vendor ecosystem backing | OPC UA is often positioned as a higher-level, vendor-neutral interoperability layer that can coexist with or bridge across these more entrenched fieldbus ecosystems, rather than necessarily replacing them outright |

**Key Points**

- OPC UA's distinguishing value proposition across this comparison is less about competing directly with EtherCAT or CAN at the deterministic motion-control layer and more about providing a standardized, secure, semantically rich interoperability layer that can span from the field level up through SCADA, MES, and ERP systems within the same architectural framework — the "unified architecture" in its name reflects this cross-level ambition specifically
- A common industrial architecture pattern uses a deterministic fieldbus (EtherCAT, CANopen) for the innermost real-time control loop, with OPC UA serving as the standardized interoperability and information-modeling layer bridging that control-level data up to supervisory, MES, and enterprise systems — reflecting the same layered "certified deterministic core + flexible supervisory/interoperability layer" pattern seen elsewhere in this domain's treatment of hybrid architectures, here applied specifically to enterprise-level rather than robotics-supervisory integration

---

**Related Topics**

- open62541 SDK integration and certification against OPC Foundation device server profiles
- IEEE 802.1AS time synchronization and 802.1Qbv traffic shaping configuration for converged TSN networks
- OPC UA information modeling (companion specifications, custom object types) for domain-specific device interoperability
- Gateway/bridging architectures exposing CANopen, EtherCAT, or MQTT device data through an OPC UA address space
- OPC UA security model (application/user authentication, message signing and encryption) for networked industrial deployments
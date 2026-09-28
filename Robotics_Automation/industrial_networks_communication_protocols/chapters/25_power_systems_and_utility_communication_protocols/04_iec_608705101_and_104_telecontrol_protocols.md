## IEC 60870-5-101 and 104 Telecontrol Protocols

### Overview

IEC 60870-5 is a family of telecontrol protocol standards developed primarily for electric power system SCADA communication, with particularly strong adoption across Europe, the Middle East, Asia, and much of the international utility market outside North America. Within this family, **IEC 60870-5-101** defines the serial companion standard for master-station-to-outstation telecontrol communication, while **IEC 60870-5-104** extends the same underlying application layer over TCP/IP networks, closely paralleling the DNP3-serial-versus-DNP3/IP relationship in overall architectural purpose.

### Standard Family Structure

**Key Points**

- **IEC 60870-5-1 through -5-5**: define the core transmission frame formats, link transmission procedures, application data structures, and basic application functions shared across the companion standards, forming the common foundation rather than being end-user-facing standards in themselves
- **IEC 60870-5-101**: the serial companion standard, specifying a complete, interoperable telecontrol protocol for point-to-point, multi-point, and multiple point-to-point serial link configurations, historically deployed over RS-232/RS-485 and radio/leased-line SCADA links
- **IEC 60870-5-104**: extends IEC 60870-5-101's application layer over a TCP/IP transport, replacing the serial-specific link layer with a TCP-based transport while retaining the same underlying Application Service Data Unit (ASDU) structure and information object model, enabling straightforward conceptual (though not automatic protocol-level) compatibility between 101 and 104 systems bridged via a gateway

### Application Service Data Unit (ASDU) Structure

```mermaid
flowchart TB
    A[ASDU] --> B[Data Unit Identifier]
    B --> B1[Type Identification]
    B --> B2[Variable Structure Qualifier]
    B --> B3[Cause of Transmission COT]
    B --> B4[Common Address of ASDU]
    A --> C[Information Objects]
    C --> C1[Information Object Address IOA]
    C --> C2[Information Element - value/status]
    C --> C3[Time Tag - optional, per Type ID]
```

**Key Points**

- The **Type Identification (Type ID)** field specifies the exact information object format carried within the ASDU — analogous in role to DNP3's object group/variation combination — with standardized Type IDs defined for single-point information, double-point information, measured values (normalized, scaled, and floating-point variants), counters, and various control/command types
- The **Cause of Transmission (COT)** field explicitly declares why this particular message is being sent (e.g., spontaneous change, periodic/cyclic transmission, request/response to an interrogation command, activation confirmation), giving the receiving station explicit context for interpreting and processing the message correctly — a somewhat more explicit mechanism than DNP3's implicit reliance on solicited-versus-unsolicited response function codes for similar contextual purpose
- The **Common Address of ASDU** identifies the specific station/sector the message pertains to, while the **Information Object Address (IOA)** within each contained information object identifies the specific data point, together forming the addressing hierarchy analogous to DNP3's outstation address plus object index addressing scheme
- **Time tags**, present on specific Type IDs designed for time-tagged event reporting, allow accurate sequence-of-events recording similar in purpose to DNP3's time-tagged event objects, important for post-disturbance analysis and protection coordination review

### Key Application Functions

**Key Points**

- **General Interrogation (GI)**: a master-initiated command requesting the outstation to report the current status/value of all its monitored points, functionally analogous to DNP3's Class 0 integrity poll, typically used at startup, after a communication interruption, or periodically to ensure master-outstation data consistency
- **Clock Synchronization**: a defined procedure and message type for synchronizing outstation clocks to the master station's time reference, supporting accurate time-tagging of subsequently reported events
- **Command Transmission with Confirmation**: control commands (e.g., a switching command to a circuit breaker) follow an activation/confirmation/termination sequence — the master sends an activation command, the outstation confirms receipt and acceptance (or rejection) of the command, executes it, and then reports activation termination — providing an explicit multi-step handshake somewhat analogous in safety intent to DNP3's Select-Before-Operate pattern, though structured differently at the message-exchange level
- **Counter Interrogation**: dedicated commands for retrieving accumulator/counter values (e.g., energy totals), including support for freezing counter values at a specific instant for consistent multi-point energy accounting reads

### IEC 60870-5-101 Serial Link Layer

**Key Points**

- IEC 60870-5-101 supports both **balanced** (peer-to-peer, either station can initiate transmission) and **unbalanced** (strict master/slave polling, similar in spirit to DNP3 serial's traditional polled model) link transmission procedures, with the choice depending on the specific network topology and application requirements configured for a given SCADA system
- Serial physical media historically includes point-to-point RS-232 links, multi-point RS-485 or radio configurations, and modem-based leased-line connections, reflecting the same practical long-haul, geographically dispersed distribution automation context that has kept legacy serial protocols relevant in utility SCADA despite the broader industry shift toward IP-based communication
- Frame structure includes fixed-length and variable-length frame formats with defined start/stop characters and checksum-based error detection, providing basic transmission integrity assurance appropriate to the noisier or lower-quality serial/radio links common in field deployments

### IEC 60870-5-104: TCP/IP Adaptation

```mermaid
flowchart LR
    subgraph Master["Control Center"]
        M[SCADA Master]
    end
    subgraph RTU["Substation/Field RTU"]
        R[104 Outstation]
    end
    M -->|TCP Port 2404, persistent connection| R
    R -->|APDU: I-format, S-format, U-format frames| M
```

**Key Points**

- IEC 60870-5-104 runs over a **persistent TCP connection**, conventionally on **TCP port 2404**, replacing the serial link layer's framing and error-detection mechanisms with TCP's inherent reliable, ordered delivery, while preserving the IEC 60870-5-101 application layer's ASDU structure largely unchanged — meaning the fundamental information object model and application function behavior carries over directly between the two standards
- The **Application Protocol Data Unit (APDU)** in IEC 60870-5-104 uses three frame format types: **I-format** (Information transfer, carrying actual ASDUs), **S-format** (Supervisory, acknowledging received sequence numbers without carrying new data), and **U-format** (Unnumbered, used for connection control functions such as TESTFR — test frame/keep-alive — and STARTDT/STOPDT to start/stop data transmission on an established connection)
- Sequence numbering and explicit acknowledgment at the APDU level, layered atop TCP's own reliability, provides application-layer-visible confirmation of message receipt and supports detection of data loss scenarios even in the presence of underlying TCP-level connection issues, along with configurable timeout parameters governing acknowledgment and test-frame keep-alive behavior

### IEC 60870-5-104 Redundancy Considerations

**Key Points**

- [Inference] Because IEC 60870-5-104 relies on a persistent TCP connection, redundant communication path architectures (dual NIC/dual network path configurations, or protocol-level redundant connection handling where supported by specific master/outstation implementations) are commonly implemented in critical SCADA deployments to avoid a single network path failure disrupting real-time telecontrol communication — though the specific redundancy mechanism (network-layer redundancy versus any application-layer dual-connection support) varies by vendor implementation and deployment architecture rather than being uniformly standardized within the base 104 specification itself

### Comparison to DNP3

| Aspect | IEC 60870-5-101/104 | DNP3 |
| --- | --- | --- |
| Primary Regional Adoption | Europe, Middle East, Asia, broader international | North America (predominant), some international |
| Data Modeling Approach | Type ID + Cause of Transmission + IOA | Object Group + Variation + Point Index |
| Unsolicited/Spontaneous Reporting | Spontaneous COT-tagged transmission | Unsolicited Response with Class-based buffering |
| Control Safety Pattern | Activation/Confirmation/Termination sequence | Select-Before-Operate (SBO) |
| IP Transport | 104 (TCP port 2404) | DNP3/IP (TCP port 20000, or UDP) |
| Security Extension | IEC 62351-based extensions | Secure Authentication (SAv5) |

**Key Points**

- [Inference] Despite differing terminology and specific message-exchange mechanics, both protocol families address fundamentally similar SCADA master-outstation communication requirements, and the choice between them for a given utility or region has historically been shaped more by regional standardization history, vendor ecosystem prevalence, and existing installed-base considerations than by a clear-cut technical superiority of one over the other for typical utility telecontrol applications
- Utilities and system integrators operating internationally, or integrating acquired systems from different regional origins, not uncommonly need protocol gateway/translation capability between DNP3 and IEC 60870-5-101/104 environments within a single overall SCADA integration landscape

### Security Considerations

**Key Points**

- The base IEC 60870-5-101/104 standards, similar to base DNP3, include no inherent cryptographic authentication or encryption, and **IEC 62351** (the same broader utility communication security standard family referenced for IEC 61850) defines the relevant security extensions applicable to the IEC 60870-5 family, addressing authentication and, where implemented, encryption of the underlying communication
- [Unverified] As with the other utility protocols discussed in this context, actual deployment maturity of IEC 62351-based security extensions for IEC 60870-5-104 varies by vendor, region, and regulatory driver, and should be verified against the specific systems and current regulatory requirements applicable to a given utility rather than assumed present by default
- Network-layer protections (VPN tunneling for 104 traffic traversing untrusted network segments, firewall rules restricting TCP port 2404 access to known, authorized master/outstation IP pairs) remain a standard compensating control in the frequently encountered scenario of legacy or unauthenticated field devices still in service

### Related Topics

- IEC 62351 Security Extensions for IEC 60870-5 and IEC 61850 Protocol Families
- DNP3 Protocol Architecture and Data Objects (comparative reference)
- ASDU Type Identification Reference and Information Object Encoding
- SCADA Master Station Redundancy and Failover Architecture
- General Interrogation and Clock Synchronization Procedures in Telecontrol Systems
- Protocol Gateway Design for Mixed DNP3/IEC 60870-5 SCADA Environments
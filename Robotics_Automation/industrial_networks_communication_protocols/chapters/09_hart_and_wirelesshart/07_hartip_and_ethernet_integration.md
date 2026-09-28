## HART-IP and Ethernet Integration

### Overview

HART-IP is a transport mechanism that carries native HART commands and data over standard TCP/IP and UDP/IP networks, allowing HART's application-layer command structure — Universal, Common Practice, and Device-Specific commands — to reach host systems, gateways, and increasingly field devices themselves via Ethernet infrastructure rather than being confined to a 4-20 mA current loop or a WirelessHART mesh. HART-IP's defining architectural property is that it does not redefine HART's application layer at all; it simply provides an additional transport option, meaning the same command semantics apply whether a HART message ultimately arrives via FSK over copper, TDMA mesh radio, or HART-IP over Ethernet.

### HART-IP's Position in the Overall HART Architecture

```mermaid
flowchart TD
    A["HART Application Layer<br/>(Universal / Common Practice / Device-Specific Commands)"] --> B["Wired HART: FSK over 4-20 mA loop"]
    A --> C["WirelessHART: TDMA Mesh over 2.4 GHz radio"]
    A --> D["HART-IP: Native HART commands<br/>encapsulated in TCP/IP or UDP/IP"]
```

Because all three transport paths carry the identical underlying HART command set, a host application written to interact with HART commands can, in principle, interoperate with a device regardless of which physical transport ultimately delivers the message — the practical integration work shifts to whichever gateway or interface device performs the transport translation.

### Primary Use Cases for HART-IP

| Use Case | Description |
| --- | --- |
| Gateway backhaul | A WirelessHART Gateway commonly uses HART-IP to relay mesh device data to a host system over the plant's existing Ethernet infrastructure |
| Multiplexer replacement | Traditional HART multiplexers (which aggregate multiple wired HART loops for host access) are increasingly being replaced or complemented by HART-IP-capable interfaces that expose the same aggregated data over Ethernet |
| Native Ethernet field devices | Some newer field devices and I/O systems implement HART-IP directly, communicating with hosts over Ethernet without an intermediate FSK loop or wireless mesh at all |
| Host-to-host integration | Asset Management Systems, historians, and DCS platforms can exchange HART device data using HART-IP as a standardized Ethernet-based interface, rather than proprietary vendor protocols |

### HART-IP Message Structure

HART-IP wraps native HART command/response payloads within a defined header structure suited to IP transport, distinguishing message types and supporting session-oriented communication over TCP:

| Field | Purpose |
| --- | --- |
| Version | HART-IP protocol version identifier |
| Message Type | Distinguishes request, response, publish (unsolicited), and other message categories |
| Message ID | Identifies which HART-IP-level function is being invoked (e.g., session initiation, HART pass-through command) |
| Transaction ID | Correlates a request with its corresponding response, supporting multiple outstanding transactions |
| Byte Count | Length of the following payload |
| Payload | The encapsulated native HART command/response data (address, command number, byte count, data, as in wired/wireless HART) |

Because the encapsulated payload retains native HART command structure, a HART-IP gateway or interface device typically performs a comparatively simple encapsulation/de-encapsulation function rather than a deep protocol translation — the HART command semantics pass through largely unchanged, with HART-IP responsible primarily for framing, session management, and IP addressing.

### TCP versus UDP Usage in HART-IP

| Transport | Typical Use |
| --- | --- |
| TCP | Session-oriented, confirmed request/response exchanges — configuration, diagnostics, one-off command access, analogous to Explicit Messaging in CIP-based networks |
| UDP | Unsolicited or publish-style data (e.g., a Gateway continuously publishing updated process variable data to a subscribed host), prioritizing lower overhead over guaranteed delivery for frequently-refreshed data |

This TCP/UDP split mirrors the general pattern seen elsewhere in industrial networking (such as EtherNet/IP's TCP-for-explicit, UDP-for-implicit split) of using confirmed, connection-oriented transport for configuration-type traffic and lighter-weight transport for frequently repeating process data. [Inference: exact default port assignments and specific message type mappings to TCP versus UDP should be verified against the current FieldComm Group HART-IP specification, as implementation conventions may vary by gateway vendor within the bounds the specification allows.]

### Session Establishment

```mermaid
sequenceDiagram
    participant Host as Host Application
    participant GW as HART-IP Gateway
    Host->>GW: TCP Connection Request (standard HART-IP port)
    GW-->>Host: TCP Connection Established
    Host->>GW: Session Initiation Message (HART-IP)
    GW-->>Host: Session Response (session established)
    loop Ongoing communication
        Host->>GW: HART-IP Request (encapsulated HART command)
        GW->>GW: Translate to native HART, query field device/mesh
        GW-->>Host: HART-IP Response (encapsulated HART response)
    end
```

Once a session is established, a host can issue any HART command supported by the underlying field device, with the Gateway responsible for translating between HART-IP's Ethernet-framed messages and the actual wired or wireless HART transport reaching the physical device.

### Relationship to WirelessHART Gateways

A WirelessHART Gateway's most common practical role is precisely this HART-IP translation function: the Gateway maintains the TDMA mesh schedule, security key management, and routing on the wireless side, while presenting a HART-IP interface (typically over the plant's standard Ethernet) to host systems on the wired side. This means a host system integrating with a WirelessHART deployment is, in practice, usually integrating with HART-IP rather than needing any awareness of the underlying mesh's TDMA scheduling or channel hopping details — those complexities are fully encapsulated behind the Gateway's HART-IP interface.

### Comparison with Wired HART Multiplexer Integration

| Aspect | Traditional HART Multiplexer | HART-IP Interface |
| --- | --- | --- |
| Physical connection to host | Typically serial (RS-232/RS-485) | Standard Ethernet |
| Protocol exposed to host | Often proprietary or modem-emulation-style pass-through | Standardized HART-IP over TCP/UDP |
| Scalability | Limited by serial port count and multiplexer channel capacity | Leverages existing Ethernet infrastructure, generally easier to scale |
| Host software requirement | Vendor-specific multiplexer driver often required | Any HART-IP-compliant client can integrate, reducing vendor lock-in for the transport layer |

[Inference: the degree to which HART-IP has actually displaced legacy multiplexer-based integration in existing brownfield plants versus being adopted primarily in new installations is a market-adoption question not verifiable from protocol specification documents alone.]

### Security Considerations for HART-IP

Because HART-IP places HART traffic onto standard IP networks, it inherits both the opportunities and the exposure profile of Ethernet-based communication — meaning general IT/OT network security practices (network segmentation, firewalling, access control on the ports/services used by HART-IP) become directly relevant in a way they are not for a physically isolated 4-20 mA loop. [Inference: the FieldComm Group HART-IP specification addresses certain security aspects such as authentication, but the specific mechanisms, their mandatory versus optional status, and current best-practice recommendations should be verified against the current HART-IP specification and FieldComm Group security guidance, since IP-based security posture is generally managed in conjunction with broader plant network security architecture rather than by the HART-IP protocol alone.]

### Practical Integration Implications

- **Reduced integration complexity for hosts**: because HART-IP retains native HART semantics, a host system's application logic for interpreting HART commands and responses can largely remain unchanged whether the underlying device is wired, wireless, or natively Ethernet-connected — only the transport/session layer differs.
- **Gateway as the integration boundary**: for both wired-loop and WirelessHART deployments, the Gateway or multiplexer-replacement device is typically the single point where HART-IP translation occurs, making it the natural point for network segmentation between the process control network and broader plant IT infrastructure.
- **Coexistence with legacy infrastructure**: HART-IP does not require replacing existing wired HART loops or WirelessHART mesh deployments; it is additive, functioning as a modern Ethernet-facing interface layered on top of infrastructure that may otherwise remain entirely unchanged.

**Key Points**

- HART-IP adds a transport option without altering HART's application-layer command semantics, meaning Universal, Common Practice, and Device-Specific commands function identically regardless of the underlying transport.
- WirelessHART Gateways commonly use HART-IP as their host-facing interface, fully encapsulating mesh-specific complexity (TDMA scheduling, channel hopping, mesh security) behind a standard Ethernet interface.
- The TCP-for-confirmed/UDP-for-publish split in HART-IP mirrors a general industrial networking pattern of matching transport reliability characteristics to traffic criticality.
- Because HART-IP rides on standard IP networking, standard network security practices become directly applicable in a way they are not for isolated analog current loops.

### Related Topics

- WirelessHART Network Architecture and Mesh Topology
- WirelessHART Security and TDMA Scheduling
- HART Protocol Architecture and Frequency Shift Keying
- HART Command Structure and Device Types
- EtherNet/IP and CIP over Standard Ethernet
- Device Description Language and Device Integration
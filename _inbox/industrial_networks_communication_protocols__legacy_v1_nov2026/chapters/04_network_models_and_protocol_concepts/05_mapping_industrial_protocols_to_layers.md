## Mapping Industrial Protocols to Layers


### Overview and Purpose

Mapping a protocol to layers means stating which functions of a layered reference model the protocol implements, and which specification defines each function. Two reference models are in common use:

- The **OSI reference model** (ISO/IEC 7498-1) has seven layers: Physical (1), Data Link (2), Network (3), Transport (4), Session (5), Presentation (6), and Application (7).
- The **TCP/IP model** (RFC 1122) has four layers: Link, Internet, Transport, and Application. The Application layer absorbs OSI Layers 5 to 7.

Industrial protocols follow neither model strictly. Many fieldbuses implement only Layers 1, 2, and 7 (the **reduced three-layer model**), where the Application layer absorbs whatever Layer 3 to 6 functions the protocol needs. Ethernet-based protocols may reuse the full TCP/IP stack, bypass IP entirely, or do both for different traffic types.

A correct mapping answers practical engineering questions:

| Question | Layer that decides it |
| --- | --- |
| What cable, connector, and topology are allowed? | Physical |
| How are devices addressed on a segment, and who may transmit? | Data Link |
| Can traffic cross a router? | Network (presence or absence of an IP header) |
| Which TCP or UDP ports must a firewall allow? | Transport |
| How are connections established and supervised? | Session functions, usually inside the application protocol |
| How are values encoded (byte order, data types)? | Presentation functions, usually inside the application protocol |
| What do the services and data objects mean? | Application |

**Key Points**

- A mapping describes what the protocol **specification defines**, not what the cable looks like or what a vendor markets.
- The same product name can cover several stacks. For example, a PROFINET device uses Layer 2 frames for cyclic data and UDP/IP for acyclic data.
- Layer boundaries for some mechanisms (TLS, ARP, VPNs, MPLS) are placed differently by different authors, so mappings are conventions that aid analysis rather than facts of nature.

### Mapping Methodology

#### Evidence-Based Classification

The layer coverage of an unknown or unfamiliar protocol can be determined from observable evidence.

| Evidence | What it reveals |
| --- | --- |
| Medium and signaling (RS-485, CAN, MBP, Ethernet PHY, 4 to 20 mA with FSK) | Layer 1 type |
| Frame delimiters, station address, CRC or FCS | Layer 2 format and addressing |
| EtherType value in an Ethernet frame | Whether the next header is IP (0x0800, 0x86DD) or a protocol mapped directly onto Ethernet |
| IPv4 Protocol field or IPv6 Next Header | Transport protocol (6 TCP, 17 UDP) |
| TCP or UDP port number | Application protocol (by convention, not guarantee) |
| Handshake, connection-open service, session identifier | Session functions |
| Encoding rules (ASN.1 BER, binary, JSON, byte order conventions) | Presentation functions |
| Function codes, object model, services | Application layer |

```mermaid
flowchart TD
    S["Start: capture or specification"] --> M{"Medium"}
    M -- "Serial, CAN, MBP, current loop" --> R["Fieldbus: Layers 1, 2, 7 only, unless the standard defines more"]
    M -- "Ethernet or Wi-Fi" --> ET{"EtherType"}
    ET -- "0x0800 or 0x86DD" --> IP["IP-based stack"]
    ET -- "Protocol-specific, for example 0x8892 or 0x88A4" --> L2["Layer 2 only: Layers 1, 2, 7. Not routable"]
    IP --> PR{"IP Protocol or Next Header"}
    PR -- "TCP" --> TP["TCP port gives the application protocol"]
    PR -- "UDP" --> UP["UDP port gives the application protocol"]
    TP --> UL{"Session or encoding layers defined separately?"}
    UP --> UL
    UL -- "Yes, for example TLS, ISO session and presentation" --> FULL["Document Layers 5 and 6 explicitly"]
    UL -- "No" --> AL["Treat Layers 5 to 7 as one application layer"]
    R --> CH["Check whether any Layer 3 or 4 function exists inside the protocol, such as a network layer for routing or a transport function for segmentation"]
```

#### Mapping Rules

1. **Map by function, not by name.** If a protocol segments large messages, it implements a Transport-like function, even when it has no separate transport layer.
2. **Count the headers.** The number and type of headers in a captured frame show which layers are present.
3. **Apply the routability test.** If there is no IP header (or another network-layer header), the traffic stays inside one Layer 2 domain.
4. **Record every stack a device uses.** A single device usually runs several stacks side by side (cyclic, acyclic, discovery, time synchronization, management).
5. **Separate the standard from the implementation.** Implementations may add optional layers, such as TLS or VPN tunnels, that are not part of the base protocol.

### Matrix: Common Industrial Protocols by Layer

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 440" width="780" height="440" role="img" aria-label="Industrial protocol to layer mapping matrix (svg_diagram)">
<title>Industrial protocol to layer mapping matrix (svg_diagram)</title>
<rect x="0" y="0" width="780" height="440" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#0f172a">Industrial Protocol to Layer Mapping Matrix (svg_diagram)</text>
<text x="114" y="70" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" font-weight="bold" fill="#334155">Modbus RTU</text>
<text x="190" y="70" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" font-weight="bold" fill="#334155">PROFIBUS DP</text>
<text x="266" y="70" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" font-weight="bold" fill="#334155">CANopen</text>
<text x="342" y="70" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" font-weight="bold" fill="#334155">HART</text>
<text x="418" y="70" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" font-weight="bold" fill="#334155">Modbus TCP</text>
<text x="494" y="70" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" font-weight="bold" fill="#334155">EtherNet/IP</text>
<text x="570" y="70" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" font-weight="bold" fill="#334155">OPC UA</text>
<text x="646" y="70" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" font-weight="bold" fill="#334155">PROFINET RT</text>
<text x="722" y="70" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" font-weight="bold" fill="#334155">EtherCAT</text>
<text x="8" y="117" font-family="Arial, Helvetica, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">7 App</text>
<text x="8" y="161" font-family="Arial, Helvetica, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">6 Pres</text>
<text x="8" y="205" font-family="Arial, Helvetica, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">5 Sess</text>
<text x="8" y="249" font-family="Arial, Helvetica, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">4 Trans</text>
<text x="8" y="293" font-family="Arial, Helvetica, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">3 Net</text>
<text x="8" y="337" font-family="Arial, Helvetica, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">2 Link</text>
<text x="8" y="381" font-family="Arial, Helvetica, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">1 Phys</text>
<rect x="77" y="90" width="74" height="220" fill="#dbeafe" stroke="#334155" />
<text x="114" y="182" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">Modbus</text>
<text x="114" y="198" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">functions</text>
<text x="114" y="214" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">absorbs L3-6</text>
<rect x="77" y="310" width="74" height="44" fill="#fee2e2" stroke="#334155" />
<text x="114" y="329" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">Addr + CRC</text>
<text x="114" y="343" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">Modbus serial</text>
<rect x="77" y="354" width="74" height="44" fill="#f1f5f9" stroke="#334155" />
<text x="114" y="381" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">RS-485/232</text>
<rect x="153" y="90" width="74" height="220" fill="#dbeafe" stroke="#334155" />
<text x="190" y="182" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">DP-V0/V1/V2</text>
<text x="190" y="198" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">services</text>
<text x="190" y="214" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">absorbs L3-6</text>
<rect x="153" y="310" width="74" height="44" fill="#fee2e2" stroke="#334155" />
<text x="190" y="329" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">FDL token +</text>
<text x="190" y="343" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">master/slave</text>
<rect x="153" y="354" width="74" height="44" fill="#f1f5f9" stroke="#334155" />
<text x="190" y="381" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">RS-485/fiber</text>
<rect x="229" y="90" width="74" height="220" fill="#dbeafe" stroke="#334155" />
<text x="266" y="182" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">CiA 301</text>
<text x="266" y="198" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">PDO/SDO/NMT</text>
<text x="266" y="214" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">absorbs L3-6</text>
<rect x="229" y="310" width="74" height="44" fill="#fee2e2" stroke="#334155" />
<text x="266" y="329" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">CAN frame</text>
<text x="266" y="343" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">arbitration</text>
<rect x="229" y="354" width="74" height="44" fill="#f1f5f9" stroke="#334155" />
<text x="266" y="381" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">ISO 11898-2</text>
<rect x="305" y="90" width="74" height="220" fill="#dbeafe" stroke="#334155" />
<text x="342" y="182" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">HART</text>
<text x="342" y="198" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">commands</text>
<text x="342" y="214" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">absorbs L3-6</text>
<rect x="305" y="310" width="74" height="44" fill="#fee2e2" stroke="#334155" />
<text x="342" y="329" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">HART frame</text>
<text x="342" y="343" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">master/slave</text>
<rect x="305" y="354" width="74" height="44" fill="#f1f5f9" stroke="#334155" />
<text x="342" y="373" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">4-20 mA</text>
<text x="342" y="387" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">+ FSK</text>
<rect x="381" y="90" width="74" height="132" fill="#dbeafe" stroke="#334155" />
<text x="418" y="146" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">Modbus</text>
<text x="418" y="162" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">+ MBAP</text>
<text x="418" y="178" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">header</text>
<rect x="381" y="222" width="74" height="44" fill="#dcfce7" stroke="#334155" />
<text x="418" y="249" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">TCP 502</text>
<rect x="381" y="266" width="74" height="44" fill="#fef3c7" stroke="#334155" />
<text x="418" y="293" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">IPv4</text>
<rect x="381" y="310" width="74" height="44" fill="#fee2e2" stroke="#334155" />
<text x="418" y="337" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">Ethernet II</text>
<rect x="381" y="354" width="74" height="44" fill="#f1f5f9" stroke="#334155" />
<text x="418" y="381" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">Ethernet PHY</text>
<rect x="457" y="90" width="74" height="132" fill="#dbeafe" stroke="#334155" />
<text x="494" y="146" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">CIP objects,</text>
<text x="494" y="162" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">connections,</text>
<text x="494" y="178" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">encapsulation</text>
<rect x="457" y="222" width="74" height="44" fill="#dcfce7" stroke="#334155" />
<text x="494" y="241" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">TCP/UDP</text>
<text x="494" y="255" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">44818/2222</text>
<rect x="457" y="266" width="74" height="44" fill="#fef3c7" stroke="#334155" />
<text x="494" y="285" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">IPv4</text>
<text x="494" y="299" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">+ multicast</text>
<rect x="457" y="310" width="74" height="44" fill="#fee2e2" stroke="#334155" />
<text x="494" y="337" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">Ethernet II</text>
<rect x="457" y="354" width="74" height="44" fill="#f1f5f9" stroke="#334155" />
<text x="494" y="381" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">Ethernet PHY</text>
<rect x="533" y="90" width="74" height="132" fill="#dbeafe" stroke="#334155" />
<text x="570" y="146" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">UA services,</text>
<text x="570" y="162" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">encoding,</text>
<text x="570" y="178" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">session, SC</text>
<rect x="533" y="222" width="74" height="44" fill="#dcfce7" stroke="#334155" />
<text x="570" y="249" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">TCP 4840</text>
<rect x="533" y="266" width="74" height="44" fill="#fef3c7" stroke="#334155" />
<text x="570" y="293" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">IPv4/IPv6</text>
<rect x="533" y="310" width="74" height="44" fill="#fee2e2" stroke="#334155" />
<text x="570" y="337" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">Ethernet II</text>
<rect x="533" y="354" width="74" height="44" fill="#f1f5f9" stroke="#334155" />
<text x="570" y="381" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">Ethernet PHY</text>
<rect x="609" y="90" width="74" height="220" fill="#dbeafe" stroke="#334155" />
<text x="646" y="182" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">PROFINET IO</text>
<text x="646" y="198" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">RT services</text>
<text x="646" y="214" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">absorbs L3-6</text>
<rect x="609" y="310" width="74" height="44" fill="#fee2e2" stroke="#334155" />
<text x="646" y="329" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">Eth 0x8892</text>
<text x="646" y="343" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">VLAN prio</text>
<rect x="609" y="354" width="74" height="44" fill="#f1f5f9" stroke="#334155" />
<text x="646" y="381" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">Ethernet PHY</text>
<rect x="685" y="90" width="74" height="220" fill="#dbeafe" stroke="#334155" />
<text x="722" y="182" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">EtherCAT</text>
<text x="722" y="198" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">PDO/mailbox</text>
<text x="722" y="214" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">absorbs L3-6</text>
<rect x="685" y="310" width="74" height="44" fill="#fee2e2" stroke="#334155" />
<text x="722" y="329" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">Eth 0x88A4</text>
<text x="722" y="343" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">on-the-fly</text>
<rect x="685" y="354" width="74" height="44" fill="#f1f5f9" stroke="#334155" />
<text x="722" y="381" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0f172a">Ethernet PHY</text>
<text x="390" y="420" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#334155">Simplified: PROFINET acyclic services and EtherCAT-over-UDP use IP, and OPC UA also runs over other transports</text>
</svg>

### Coverage Summary

The following table lists which layers each protocol defines itself. "Own" means the protocol specification defines the layer, "Reused" means a standard from another family is used, and a dash means the layer does not exist as a separate function.

| Protocol | L1 Physical | L2 Data Link | L3 Network | L4 Transport | L5 to L7 |
| --- | --- | --- | --- | --- | --- |
| Modbus RTU / ASCII | Reused (RS-232, RS-485) | Own (Modbus serial line) | — | — | Own (Modbus) |
| PROFIBUS DP | Reused (RS-485, fiber) | Own (FDL) | — | — | Own (DP-V0, V1, V2) |
| PROFIBUS PA / FOUNDATION Fieldbus H1 | Own (IEC 61158-2 MBP) | Own | — | — | Own |
| CANopen | Reused (ISO 11898-2) | Reused (ISO 11898-1 CAN) | — | — | Own (CiA 301) |
| DeviceNet | Reused (CAN) | Reused (CAN) | — | — | Own (CIP) |
| HART | Own (FSK on 4 to 20 mA) | Own | — | — | Own |
| IO-Link | Own (three-wire) | Own | — | — | Own |
| Modbus TCP | Reused (Ethernet) | Reused (Ethernet II) | Reused (IP) | Reused (TCP 502) | Own (Modbus + MBAP) |
| EtherNet/IP | Reused (Ethernet) | Reused (Ethernet II) | Reused (IP) | Reused (TCP, UDP) | Own (encapsulation + CIP) |
| OPC UA client/server | Any | Any | Any | Reused (TCP 4840), or HTTPS, WebSockets | Own (services, encodings, session, secure channel) |
| MQTT | Any | Any | Any | Reused (TCP 1883, 8883) | Own (MQTT) |
| PROFINET RT / IRT | Reused (Ethernet) | Reused (Ethernet, EtherType 0x8892) | — (cyclic) | — (cyclic) | Own (PROFINET IO) |
| EtherCAT (native) | Reused (Ethernet PHY) | Own use of Ethernet (EtherType 0x88A4, on-the-fly) | — | — | Own (mailbox, process data) |
| IEC 61850 GOOSE / SV | Reused (Ethernet) | Reused (EtherType 0x88B8, 0x88BA, multicast) | — | — | Own (GOOSE, SV encoding) |
| IEC 61850 MMS | Reused (Ethernet) | Reused (Ethernet) | Reused (IP) | Reused (TCP 102 with RFC 1006) | Own (MMS over OSI upper layers) |
| BACnet/IP | Reused (Ethernet) | Reused (Ethernet) | Own (BACnet network layer over BVLC) | Reused (UDP 47808) | Own (BACnet) |
| LonWorks (LonTalk) | Own (several media) | Own | Own | Own | Own (all seven layers specified) |

### Family 1: Serial and Classic Fieldbuses

These protocols use the reduced three-layer model. Their Layer 2 handles access control and addressing, and their Layer 7 handles services.

| Protocol | Layer 1 | Layer 2 | Layer 7 and absorbed functions |
| --- | --- | --- | --- |
| **Modbus serial** | RS-485 two-wire (or RS-232 point-to-point) | Unit address 1 to 247, CRC-16 (RTU) or LRC (ASCII), silent-interval framing, master/slave | Function codes, register model, exception responses, master response timeout |
| **PROFIBUS DP** | RS-485 or fiber, 9.6 kbit/s to 12 Mbit/s | FDL: token passing among masters, master/slave polling, station addresses 0 to 126, SD1/SD2/SD3/SD4 frame formats | DP-V0 cyclic data exchange, DP-V1 acyclic read/write and alarms, DP-V2 additions, GSD device descriptions |
| **PROFIBUS PA** | MBP, 31.25 kbit/s, intrinsically safe, bus powered | FDL | DP-V1 plus PA device profile |
| **FOUNDATION Fieldbus H1** | MBP, 31.25 kbit/s | Link Active Scheduler (scheduled and unscheduled traffic), token passing | Fieldbus Access Sublayer, Fieldbus Message Specification, function block user layer |
| **CANopen** | ISO 11898-2 | CAN frames, bitwise arbitration, 11-bit identifier acts as COB-ID | NMT, SYNC, PDO (cyclic), SDO (acyclic, segmented), EMCY, heartbeat, object dictionary |
| **DeviceNet** | CAN physical with power | CAN, 11-bit identifier scheme | CIP connections and objects |
| **HART** | FSK on 4 to 20 mA (1200 and 2200 Hz), 1200 bit/s | Master/slave frames, short and long addresses, parity checksum | Universal, common-practice, and device-specific commands. HART-IP carries the same commands over TCP/UDP (port 5094) |
| **AS-Interface** | Two-wire cable carrying power and data, own modulation | Master call, slave reply, cyclic polling | Slave profiles for binary I/O and analog extensions |
| **IO-Link** | Three-wire point-to-point, 4.8, 38.4, or 230.4 kbaud | IO-Link frames, master/device cycles | Process data, ISDU parameter access, device descriptions (IODD) |
| **INTERBUS** | Ring of RS-485 style segments | Summation frame in a shift-register ring | Process data channel plus PCP for parameter messaging |

**Key Points**

- The Layer 2 station address is the only address. It is meaningful on one segment and has no routing capability.
- Segmentation of large objects is a Layer 7 task in these protocols. In CANopen, an SDO transfer of more than 4 bytes is split into segments of up to 7 data bytes each, with a toggle bit for sequencing.
- Device description files (GSD, EDS, DD, IODD) belong to a user or engineering layer above Layer 7 and are not part of the OSI stack.

### Family 2: IP-Based Industrial Ethernet Protocols

These protocols reuse the TCP/IP stack and add their own application layer.

| Protocol | Transport and port | Layer 5 to 7 notes |
| --- | --- | --- |
| **Modbus TCP** | TCP 502 | MBAP header (transaction ID, protocol ID, length, unit ID) followed by the Modbus PDU. No session layer: each request is matched by transaction ID |
| **Modbus/TCP Security** | TCP 802 | Modbus TCP wrapped in TLS, with certificate-based authentication |
| **EtherNet/IP** | TCP 44818 (explicit messaging), UDP 44818 (discovery), UDP 2222 (implicit I/O, often multicast) | 24-byte encapsulation header and CIP. Forward_Open establishes connections with a requested packet interval (RPI) and timeout |
| **OPC UA client/server** | TCP 4840 (UA TCP binary), also HTTPS and WebSockets | Secure channel (sign and encrypt), session, services (Browse, Read, Write, Call, Subscribe), binary, JSON, or XML encoding, information model |
| **OPC UA PubSub** | UDP multicast, MQTT, AMQP, or Ethernet Layer 2 (including over TSN) | UADP or JSON message encoding, publisher and subscriber model |
| **MQTT / Sparkplug B** | TCP 1883, TCP 8883 (TLS), WebSockets | Broker-based publish/subscribe with QoS 0, 1, 2, retained messages, last will. Sparkplug B adds a topic namespace and payload definition for industrial data |
| **IEC 60870-5-104** | TCP 2404 | APCI control information (I, S, U formats) plus ASDU. Maps the reduced stack of IEC 60870-5 onto TCP/IP |
| **DNP3 over IP** | TCP or UDP 20000 | DNP3 data link frames, a pseudo-transport function, and the application layer carried inside TCP or UDP |
| **IEC 61850 MMS** | TCP 102 (RFC 1006 transport) | MMS (ISO 9506) over OSI session (ISO 8327), presentation (ISO 8823, ASN.1 BER), and ACSE. This is one of the few industrial uses of genuine OSI upper layers |
| **Siemens S7comm** | TCP 102 (ISO-on-TCP) | TPKT and COTP framing, then the S7 protocol |
| **BACnet/IP** | UDP 47808 | BVLC virtual link layer, BACnet network layer (supports routing across different data links), application layer |
| **SNMP, NTP, DHCP, syslog** | UDP 161/162, 123, 67/68, 514 | Infrastructure services shared with IT networks |

**Key Points**

- Firewall rules and security zones are written against the Transport layer (port numbers) and, for deeper inspection, the Application layer (function codes, object names).
- Port numbers identify protocols only by convention. Devices can be configured for other ports, and malicious traffic can use standard ones.
- BACnet is an example of a field protocol that defines its own **Network layer**, with a four-layer architecture corresponding to OSI Layers 1, 2, 3, and 7.

### Family 3: Layer 2 Real-Time Ethernet Protocols

These protocols use standard Ethernet PHY and MAC hardware but map directly onto Ethernet frames through an EtherType, without IP or TCP/UDP headers, for their time-critical cyclic data.

| Protocol | EtherType | Layer 2 behavior | Layer 7 notes |
| --- | --- | --- | --- |
| **PROFINET RT** | 0x8892 | Standard Ethernet frames with VLAN priority tagging, cyclic data identified by FrameID | PROFINET IO device model, cyclic I/O, alarms |
| **PROFINET IRT** | 0x8892 | Time-slotted communication with synchronized cycles (requires dedicated hardware support) | As above, with isochronous cycle |
| **EtherCAT** | 0x88A4 | One frame passes through all devices. Each device processes it on the fly and inserts or extracts its data | Process data, mailbox protocols (CoE, FoE, EoE). UDP encapsulation also exists (UDP port 34980) |
| **Ethernet POWERLINK** | 0x88AB | Managing node schedules time slots (cyclic and asynchronous phases) | CANopen-style object dictionary |
| **SERCOS III** | 0x88CD | Ring or line topology with a fixed communication cycle | SERCOS IDN-based services for drives |
| **IEC 61850 GOOSE** | 0x88B8 | Multicast Ethernet frames with VLAN priority, retransmission schemes | GOOSE data set and state encoding |
| **IEC 61850 Sampled Values** | 0x88BA | Multicast Ethernet frames carrying measurement samples | Sampled value encoding |
| **IEEE 1588 PTP over Ethernet** | 0x88F7 | Layer 2 transport of time messages (also available over UDP, ports 319 and 320) | Clock synchronization. IEEE 802.1AS (gPTP) is Layer 2 only |
| **LLDP** | 0x88CC | Layer 2 neighbor discovery | Topology discovery used by engineering tools |

The same device often mixes stacks. A PROFINET device, for example, uses:

- Layer 2 frames (EtherType 0x8892) for cyclic data, discovery (DCP), and alarms.
- UDP/IP (DCE/RPC, port 34964) for connection establishment and acyclic read/write.
- LLDP for neighbor information, and SNMP for network management.
- ARP and ICMP for basic IP behavior.

```mermaid
flowchart TD
    D["PROFINET IO device"] --> C["Cyclic I/O and alarms: Ethernet, EtherType 0x8892, no IP"]
    D --> A["Connection setup and acyclic data: UDP/IP, DCE/RPC, port 34964"]
    D --> N["Neighbor discovery: LLDP, EtherType 0x88CC"]
    D --> M["Management: SNMP over UDP/IP"]
    D --> R["Address resolution: ARP, EtherType 0x0806"]
    C --> X["Not routable"]
    A --> Y["Routable"]
    N --> X
    M --> Y
    R --> X
```

**Key Points**

- Routability is a property of the traffic class, not of the product. A single device may have both non-routable cyclic traffic and routable acyclic traffic.
- Routable variants exist for some Layer 2 protocols (for example, R-GOOSE and R-SV in IEC 61850-90-5, EtherCAT over UDP), but their timing and security characteristics differ.
- TSN (Time-Sensitive Networking) features such as IEEE 802.1AS (time sync), 802.1Qbv (scheduled traffic), 802.1Qbu with 802.3br (frame preemption), and 802.1CB (frame replication and elimination) operate at Layer 2 and are shared by several protocols.

### Family 4: Wireless and Special Stacks

| Protocol | Stack description |
| --- | --- |
| **WirelessHART** | Physical: IEEE 802.15.4 at 2.4 GHz. Data link: TDMA with channel hopping. Network: mesh routing. Transport: reliable delivery. Application: HART commands. Defines more layers than a wired fieldbus because of mesh routing |
| **ISA100.11a** | Physical: IEEE 802.15.4. Data link: TDMA with channel hopping. Network: IPv6-based (6LoWPAN). Transport: UDP-based. Application: object-oriented services |
| **Wi-Fi (IEEE 802.11)** | Physical and MAC sublayer defined by IEEE 802.11, then standard IP and the industrial protocols above |
| **LonWorks (LonTalk)** | A fieldbus that defines services for all seven OSI layers (ANSI/CEA-709.1, ISO/IEC 14908-1) |

These examples show that the reduced three-layer model is a design pattern for wired, single-segment fieldbuses, not a rule for all industrial communication. Mesh and wide-area systems need routing, so they bring back Network and Transport functions.

### Cross-Layer Mechanisms and Special Cases

Several mechanisms resist assignment to a single layer.

| Mechanism | Typical placement | Notes |
| --- | --- | --- |
| **ARP / Neighbor Discovery** | Between Layer 2 and 3 | ARP is carried directly in Ethernet frames (EtherType 0x0806) but resolves IP addresses |
| **TLS / DTLS** | Between Layer 4 and Layer 7 (often described as Layers 5 or 6) | Used by OPC UA (HTTPS), MQTT over TLS, Modbus/TCP Security, CIP Security |
| **OPC UA Secure Channel** | Session and Presentation functions inside Layer 7 | Provides signing and encryption independent of TLS |
| **IPsec** | Layer 3 | Authenticates and encrypts IP packets, creating tunnels between sites |
| **VLAN (802.1Q) and priority (802.1p)** | Layer 2 | Tag inserted between the source MAC and the EtherType |
| **DSCP** | Layer 3 | QoS marking in the IP header |
| **Redundancy: MRP, DLR, RSTP** | Layer 2 | Ring and loop management |
| **Redundancy: PRP, HSR** | Layer 2 | Duplicated frames with sequence tags, zero recovery time |
| **Time synchronization (PTP)** | Layer 2 or Layer 4 | Hardware timestamping at the PHY or MAC is essential for accuracy |
| **Functional safety (PROFIsafe, CIP Safety, FSoE)** | Above Layer 7 | Safety protocols add their own CRC, sequence counter, and watchdog over an untrusted "black channel", so the underlying mapping does not need to be safe |
| **Device profiles and function blocks** | Above Layer 7 (user layer) | Standardize device behavior, such as drive profiles |
| **Industrial gateways** | Layer 7 | Terminate one stack and re-originate data on another |

### Relationship to Standards

IEC 61158 organizes fieldbus specifications by layer, and IEC 61784 selects which combinations of IEC 61158 layer types make up an interoperable communication profile family (CPF).

| IEC 61158 part | Layer content |
| --- | --- |
| 61158-2 | Physical layer specification and service |
| 61158-3 | Data link layer service definition |
| 61158-4 | Data link layer protocol specification |
| 61158-5 | Application layer service definition |
| 61158-6 | Application layer protocol specification |

Commonly cited profile families are shown below. Verify the numbering and scope against the current edition of IEC 61784.

| CPF | Technology |
| --- | --- |
| CPF 1 | FOUNDATION Fieldbus |
| CPF 2 | CIP (DeviceNet, ControlNet, EtherNet/IP) |
| CPF 3 | PROFIBUS and PROFINET |
| CPF 6 | INTERBUS |
| CPF 8 | CC-Link |
| CPF 9 | HART |
| CPF 12 | EtherCAT |
| CPF 13 | Ethernet POWERLINK |
| CPF 15 | Modbus (Modbus-RTPS) |
| CPF 16 | SERCOS |

The standards describe protocol functions using OSI-style service primitives: request, indication, response, and confirm. A confirmed service uses all four, and an unconfirmed service uses request and indication only.

### Automated Frame Classification

A packet capture can be mapped to layers programmatically by reading the EtherType, the IPv4 Protocol field, and the transport ports. The following sketch classifies frames and reports whether the traffic is routable.

**Example**

```python
import struct

ETHERTYPES = {
    0x0806: "ARP",
    0x8892: "PROFINET RT/IRT",
    0x88A4: "EtherCAT",
    0x88AB: "Ethernet POWERLINK",
    0x88B8: "IEC 61850 GOOSE",
    0x88BA: "IEC 61850 Sampled Values",
    0x88CC: "LLDP",
    0x88CD: "SERCOS III",
    0x88F7: "IEEE 1588 PTP (Layer 2)",
}
TCP_PORTS = {
    502: "Modbus TCP", 802: "Modbus/TCP Security (TLS)",
    102: "ISO-on-TCP (S7comm or IEC 61850 MMS)",
    44818: "EtherNet/IP explicit messaging (CIP)", 4840: "OPC UA binary (opc.tcp)",
    1883: "MQTT", 8883: "MQTT over TLS", 2404: "IEC 60870-5-104", 20000: "DNP3",
}
UDP_PORTS = {
    2222: "EtherNet/IP implicit I/O (CIP)", 44818: "EtherNet/IP encapsulation (CIP)",
    47808: "BACnet/IP", 34964: "PROFINET RPC (DCE/RPC)", 20000: "DNP3",
    123: "NTP", 161: "SNMP", 319: "PTP event", 320: "PTP general",
    34980: "EtherCAT over UDP",
}


def classify(frame: bytes) -> list[str]:
    out = ["L1  Ethernet PHY (assumed from an Ethernet capture)"]
    dst, src, et = struct.unpack(">6s6sH", frame[:14])
    pos = 14
    if et == 0x8100:                                   # 802.1Q VLAN tag
        tci, et = struct.unpack(">HH", frame[14:18])
        out.append(f"L2  Ethernet II + 802.1Q tag (VID {tci & 0x0FFF}, PCP {tci >> 13})")
        pos = 18
    else:
        out.append("L2  Ethernet II")
    if et == 0x0800:                                   # IPv4
        ihl = (frame[pos] & 0x0F) * 4
        proto = frame[pos + 9]
        out.append(f"L3  IPv4 (protocol {proto})")
        l4 = pos + ihl
        if proto in (6, 17):
            sp, dp = struct.unpack(">HH", frame[l4:l4 + 4])
            table = TCP_PORTS if proto == 6 else UDP_PORTS
            name = "TCP" if proto == 6 else "UDP"
            app = table.get(dp) or table.get(sp) or "unknown application"
            out.append(f"L4  {name} {sp} -> {dp}")
            out.append(f"L5-7 {app}")
            out.append("Stack: IP-based | Routable: yes")
        else:
            out.append("Stack: IP-based, non-TCP/UDP | Routable: yes")
    else:                                              # protocol mapped onto Ethernet
        app = ETHERTYPES.get(et, "unknown EtherType")
        out.append("L3  none")
        out.append("L4  none")
        out.append(f"L5-7 {app} (EtherType {et:#06x})")
        out.append("Stack: Layer 2 only | Routable: no")
    return out
```

Applying `classify()` to five synthetic sample frames (a Modbus TCP request to port 502, an EtherNet/IP implicit I/O datagram to UDP port 2222, a VLAN-tagged PROFINET RT frame, an EtherCAT frame, and a VLAN-tagged GOOSE frame) gives:

**Output**



```
== Modbus TCP request
   L1  Ethernet PHY (assumed from an Ethernet capture)
   L2  Ethernet II
   L3  IPv4 (protocol 6)
   L4  TCP 49852 -> 502
   L5-7 Modbus TCP
   Stack: IP-based | Routable: yes
== EtherNet/IP implicit I/O
   L1  Ethernet PHY (assumed from an Ethernet capture)
   L2  Ethernet II
   L3  IPv4 (protocol 17)
   L4  UDP 2222 -> 2222
   L5-7 EtherNet/IP implicit I/O (CIP)
   Stack: IP-based | Routable: yes
== PROFINET RT cyclic (VLAN)
   L1  Ethernet PHY (assumed from an Ethernet capture)
   L2  Ethernet II + 802.1Q tag (VID 0, PCP 6)
   L3  none
   L4  none
   L5-7 PROFINET RT/IRT (EtherType 0x8892)
   Stack: Layer 2 only | Routable: no
== EtherCAT frame
   L1  Ethernet PHY (assumed from an Ethernet capture)
   L2  Ethernet II
   L3  none
   L4  none
   L5-7 EtherCAT (EtherType 0x88a4)
   Stack: Layer 2 only | Routable: no
== GOOSE message
   L1  Ethernet PHY (assumed from an Ethernet capture)
   L2  Ethernet II + 802.1Q tag (VID 0, PCP 4)
   L3  none
   L4  none
   L5-7 IEC 61850 GOOSE (EtherType 0x88b8)
   Stack: Layer 2 only | Routable: no
```

Port-based identification is a heuristic. Services on non-standard ports, tunneled traffic, or routable variants of Layer 2 protocols (such as EtherCAT over UDP) require inspection of the payload. The routability flag here describes the native mapping.

### Consequences of the Mapping

Knowing which layers a protocol implements predicts its behavior in design and operation.

| Mapping feature | Consequence |
| --- | --- |
| No Network layer | Stays inside one segment or Layer 2 domain. Needs a gateway to reach IP networks |
| IP present | Routable, NAT-able, filterable by IP and port. Adds routing latency and jitter |
| Layer 2 only, EtherType-based | Lowest latency overhead, but all devices must share a Layer 2 domain (with VLANs, bridging, or tunnels) |
| TCP at Layer 4 | Reliable and ordered, but timeouts, retransmissions, and connection limits affect latency and device capacity |
| UDP at Layer 4 | Low overhead and multicast support, but no delivery guarantee. The application handles loss |
| Session functions in the application layer | Watchdog and timeout behavior is protocol-specific and must be configured at the application level |
| Presentation functions in the application layer | Byte order, word order, data types, and scaling must be agreed at integration time |
| No built-in security layer | Protection depends on segmentation, physical security, gateways, or an added layer (TLS, IPsec, MACsec) |
| Redundancy mechanism at Layer 2 | Recovery time depends on the specific protocol (RSTP, MRP, DLR, PRP, HSR) |

#### Fixed Overhead Comparison

For each protocol the fixed overhead is the sum of all header, trailer, preamble, and gap bytes around the payload:

$$L_{overhead} = \sum_{N} L_{PCI,N} \qquad \eta = \frac{L_{data}}{L_{data} + L_{overhead}}$$

The table compares a single response carrying 8 bytes of process data. The values are illustrative and rest on stated assumptions. Verify them against each specification.

| Protocol | Fixed overhead | Assumptions | $\eta$ at 8 data bytes |
| --- | --- | --- | --- |
| Modbus RTU response | 5 characters | Address, function code, byte count, 2-byte CRC (each character 11 bits on the wire) | 62% |
| PROFIBUS DP (SD2) | 9 characters | SD2 frame with a data unit | 47% |
| CAN (11-bit identifier) | 47 bits | 44 frame bits plus 3-bit interframe space, no bit stuffing | 58% |
| Modbus TCP response | 87 bytes | MBAP, function, byte count, TCP, IPv4, Ethernet header and FCS, preamble, interframe gap | 8% |
| PROFINET RT | 48 bytes, with data field padded to at least 40 | VLAN tagged | 9% |
| EtherCAT | 52 bytes, frame padded to 64 bytes | Single datagram with working counter | 9% |

The figures show overhead only and are not a speed comparison, since the media run at very different bit rates. The Ethernet-based protocols recover efficiency by aggregating many values into one frame, as EtherCAT does for many devices or PROFINET does for many I/O points.

### Protocol Mapping in Gateways

A gateway connects stacks by terminating one at Layer 7 and re-originating the data through the other. A Modbus RTU to OPC UA gateway, for example, contains two complete stacks and a mapping layer between them.

```mermaid
flowchart LR
    subgraph South["Serial side: Layers 1, 2, 7"]
        S1["RS-485 PHY"] --> S2["Modbus serial: address, CRC, timing"] --> S7["Modbus functions and registers"]
    end
    S7 --> MAP["Mapping layer: register to node, scaling, units, byte and word order, quality"]
    MAP --> N7["OPC UA information model, session, services"]
    subgraph North["IP side: Layers 1 to 7"]
        N7 --> N5["UA secure channel"] --> N4["TCP 4840"] --> N3["IP"] --> N2["Ethernet"] --> N1["Ethernet PHY"]
    end
```

A typical mapping definition specifies the following for each variable:

```json
{
  "device": "pump_1",
  "serial": { "port": "/dev/ttyS1", "baud": 19200, "parity": "E", "unit_id": 1, "timeout_ms": 500 },
  "variables": [
    {
      "name": "discharge_pressure",
      "source": { "function": 3, "address": 100, "count": 2, "type": "float32", "word_order": "CDAB" },
      "scale": { "factor": 0.01, "offset": 0.0 },
      "unit": "bar",
      "target": { "node_id": "ns=2;s=Pump1.DischargePressure", "access": "read" },
      "poll_ms": 1000,
      "quality_on_timeout": "Bad_NoCommunication"
    }
  ]
}
```

The mapping layer must decide:

- **Data types and byte or word order:** Modbus transmits 16-bit registers most-significant byte first but does not define how a 32-bit value spans two registers.
- **Units and scaling:** Raw counts to engineering units.
- **Quality and status:** How a lost slave or a Modbus exception is reflected in the other protocol's status codes.
- **Timing:** Polling interval on the serial side versus subscription publishing intervals on the IP side. A serial bus polled too fast can be saturated by a gateway.
- **Security:** The gateway is the point where an unauthenticated segment meets an IP network, so it is a natural enforcement point.

### Security Implications of Layer Mapping

| Mapped feature | Security consideration |
| --- | --- |
| Reduced stack with no authentication | Anyone with bus access can read and inject traffic. Rely on physical access control and zone isolation |
| Layer 2 only protocols | Cannot be filtered by IP firewalls. Protect with VLAN segmentation, port security, 802.1X, MACsec where supported |
| IP-based without TLS (classic Modbus TCP, DNP3 without Secure Authentication, EtherNet/IP without CIP Security) | Rely on segmentation, firewalls, and function-code allow-listing through deep packet inspection |
| TLS or protocol-native security (OPC UA, MQTT over TLS, Modbus/TCP Security) | Certificate management becomes an operational task |
| Gateways | Concentrate risk. Harden, minimize enabled services, log, and place at zone conduits |
| Tunnels | Hide inner headers from inspection points. Inspect at the tunnel endpoints |

Under IEC 62443, a mapped stack helps decide where **zones** (groups of assets with common security requirements) and **conduits** (controlled paths between zones) are placed. Typically, a Layer 2-only segment is a zone boundary by itself, and the router or firewall that connects zones is the conduit.

### Troubleshooting by Layer Mapping

The mapping tells the engineer which tools and checks apply.

| Protocol type | Layer 1 checks | Layer 2 checks | Higher-layer checks |
| --- | --- | --- | --- |
| Serial fieldbus | Termination, biasing, shield, baud rate, signal levels (oscilloscope or bus analyzer) | Address conflicts, CRC or parity error counters, lost tokens, bus load | Configuration files (GSD, EDS), register maps, scaling, byte order |
| IP-based | Link LEDs, cable test, speed and duplex | VLAN, MAC table, FCS errors, ARP | IP address and routing, TCP/UDP port reachability, application services, security settings |
| Layer 2 real-time Ethernet | Link, cable, SFP | EtherType filters, VLAN priority, ring or redundancy state, topology (LLDP) | Device configuration, cycle time, watchdog, device names or station addresses |

Practical filters for a protocol analyzer include `eth.type == 0x8892` (PROFINET RT), `ecat` (EtherCAT), `goose` (IEC 61850 GOOSE), `tcp.port == 502` (Modbus TCP), and `enip` or `cip` (EtherNet/IP). Command names, display filters, and options vary by tool and version.

### Common Pitfalls

- **Treating a product name as a single stack.** Check each traffic type separately (cyclic, acyclic, discovery, time sync, management).
- **Assuming port numbers prove the protocol.** Ports are conventions. Confirm with payload inspection.
- **Forgetting the routability limits of Layer 2 protocols.** Cyclic PROFINET, EtherCAT, and GOOSE frames stop at the first router.
- **Mixing up the Modbus PDU and the OSI PDU.** Modbus uses PDU and ADU with its own definitions.
- **Assigning TLS or ARP to the wrong layer.** Document the convention used and be consistent within a project.
- **Ignoring the user layer.** Interoperability needs matching device profiles and device descriptions, not only matching Layers 1 to 7.
- **Relying on a generic layer count.** "Seven layers" is a teaching model. The real question is which functions each protocol provides and where.

### Design Guidelines

1. **Create a layer map for every link in the architecture.** Record the medium, data link protocol, address scheme, transport protocol and port, and application protocol, including secondary traffic classes.
2. **Place gateways at stack boundaries.** Define Layer 7 mapping rules for types, units, scaling, byte order, and quality.
3. **Plan Layer 2 domains for non-routable protocols.** Use VLANs, appropriate switch configuration, and keep real-time domains compact.
4. **Open only the ports the mapping requires.** Derive firewall rules from the Transport and Application entries of the map.
5. **Prefer protocol-native or layered security where available.** Use TLS-based variants, OPC UA security, or CIP Security when the devices support them, and segment where they do not.
6. **Verify with captures.** Confirm each mapped layer by examining real frames rather than relying on documentation alone.
7. **Keep the map current.** Firmware updates can add services, ports, or security layers.

**Conclusion**

Mapping industrial protocols to layers means identifying which functions each protocol defines at the Physical, Data Link, Network, Transport, Session, Presentation, and Application levels, and which functions it borrows from other standards. Classic fieldbuses implement a reduced Layer 1, 2, and 7 stack in which the Application layer absorbs the needed upper-layer functions. IP-based industrial Ethernet protocols reuse TCP/IP and add their own application layer. Real-time Ethernet protocols map directly onto Ethernet frames for cyclic data and often use IP for configuration and acyclic traffic. Wireless and building protocols reintroduce Network and Transport functions when routing is needed. A reliable map predicts routability, determinism, security posture, overhead, gateway requirements, and where to look when troubleshooting.

**Related Topics**

- OSI Seven Layer Model
- TCP/IP Model
- Reduced Three Layer Fieldbus Model
- Encapsulation, Headers, and Protocol Data Units
- IEC 61158 and IEC 61784 Communication Profiles
- Master/Slave, Token Passing, and Producer/Consumer Communication Models
- Real-Time Ethernet (PROFINET, EtherCAT, POWERLINK, SERCOS III)
- Time-Sensitive Networking (TSN) Standards
- Network Redundancy Protocols (RSTP, MRP, DLR, PRP, HSR)
- Industrial Protocol Gateways and Data Mapping
- OPC UA Architecture and Transport Mappings
- Functional Safety Communication and the Black Channel Principle
- IEC 62443 Zones and Conduits
- Packet Capture and Protocol Analysis with Wireshark
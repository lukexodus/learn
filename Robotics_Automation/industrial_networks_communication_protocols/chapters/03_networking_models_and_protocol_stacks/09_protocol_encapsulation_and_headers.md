## Protocol Encapsulation and Headers


Protocol encapsulation is the mechanism by which each layer of a protocol stack wraps the data received from the layer above with its own control information, called a header (and, for some protocols, a trailer), before passing it to the layer below. The receiving system reverses the process, called decapsulation, stripping each layer's header in turn and delivering the payload upward. Encapsulation is what allows independent protocols at different layers to cooperate: each layer needs to understand only its own header and treats everything above it as opaque payload.

In industrial networks, encapsulation is central to understanding how a Modbus request travels over Ethernet, how EtherNet/IP wraps CIP messages, how PROFINET real-time frames bypass IP entirely, and how VLAN tags, tunnels, and gateways add or remove layers along the path.

**Key Points**

- Each layer adds control information (header, and sometimes trailer) around the payload it receives from the layer above.
- The unit of data has a layer-specific name: message/data (Application), segment or datagram (Transport), packet (Network), frame (Data Link), bits (Physical).
- Headers carry addressing, protocol demultiplexing fields, length, sequencing, and error-detection information.
- Overhead per frame reduces efficiency, which matters greatly for small industrial payloads such as a 2-byte register value.
- Some industrial protocols intentionally skip layers (for example PROFINET RT and EtherCAT) to achieve deterministic, low-latency communication.

### Core Concepts

#### Protocol Data Units

A Protocol Data Unit (PDU) is the unit of data exchanged at a given layer. The Service Data Unit (SDU) is the payload a layer receives from above; the PDU is the SDU plus that layer's own header (and trailer).

$$PDU_{n} = Header_{n} + SDU_{n} = Header_{n} + PDU_{n+1}$$

| Layer (TCP/IP) | Typical PDU name | Example protocol |
| --- | --- | --- |
| Application | Message / data | Modbus PDU, MQTT packet, CIP message |
| Transport | Segment (TCP) / datagram (UDP) | TCP, UDP |
| Internet | Packet / datagram | IPv4, IPv6 |
| Network Access | Frame | Ethernet II, IEEE 802.3 |
| Physical | Bits / symbols | 100BASE-TX line coding |

#### Encapsulation and Decapsulation Flow

```mermaid
flowchart TB
    subgraph SENDER["Sender"]
        S1["Application data"]
        S2["Transport: TCP/UDP header + data"]
        S3["Network: IP header + segment"]
        S4["Data Link: Ethernet header + packet + FCS trailer"]
        S5["Physical: bit stream"]
        S1 -->|"add transport header"| S2
        S2 -->|"add IP header"| S3
        S3 -->|"add Ethernet header and FCS"| S4
        S4 -->|"encode and transmit"| S5
    end
    subgraph RECEIVER["Receiver"]
        R5["Physical: bit stream"]
        R4["Data Link: verify FCS, strip Ethernet header"]
        R3["Network: verify checksum, strip IP header"]
        R2["Transport: reassemble, strip TCP/UDP header"]
        R1["Application data delivered"]
        R5 --> R4 --> R3 --> R2 --> R1
    end
    S5 ==>|"medium"| R5
```

#### Demultiplexing Fields

The receiver must know which protocol handles the payload at each layer. Each header therefore contains a field that identifies the next-higher protocol:

| Header | Demultiplexing field | Example values |
| --- | --- | --- |
| Ethernet II | EtherType (2 bytes) | `0x0800` IPv4, `0x86DD` IPv6, `0x0806` ARP, `0x8100` VLAN tag, `0x88CC` LLDP, `0x8892` PROFINET, `0x88A4` EtherCAT, `0x88B8` GOOSE, `0x88BA` Sampled Values |
| IPv4 | Protocol (1 byte) | `1` ICMP, `6` TCP, `17` UDP |
| IPv6 | Next Header (1 byte) | `6` TCP, `17` UDP, `58` ICMPv6 |
| TCP / UDP | Destination port (2 bytes) | `502` Modbus/TCP, `44818` EtherNet/IP explicit (TCP and UDP), `2222` EtherNet/IP implicit I/O (UDP), `4840` OPC UA, `1883` MQTT, `8883` MQTT over TLS, `20000` DNP3, `2404` IEC 60870-5-104 |

### Data Link Layer: Ethernet Framing

#### Ethernet II Frame Format

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Preamble | 7 | Alternating bits for clock synchronization (not counted in frame size) |
| Start Frame Delimiter (SFD) | 1 | `0xAB` marks start of frame (not counted in frame size) |
| Destination MAC | 6 | Receiver hardware address |
| Source MAC | 6 | Sender hardware address |
| 802.1Q tag (optional) | 4 | TPID `0x8100` plus priority (PCP), DEI, and VLAN ID |
| EtherType / Length | 2 | Upper-layer protocol identifier (values of 1536 or more) or payload length (IEEE 802.3) |
| Payload | 46 to 1500 | Upper-layer data, padded to minimum 46 bytes |
| Frame Check Sequence (FCS) | 4 | CRC-32 over the frame, appended as a trailer |

The minimum frame size (destination MAC through FCS) is 64 bytes and the standard maximum is 1518 bytes (1522 with a VLAN tag). The default MTU (Maximum Transmission Unit) is 1500 bytes of payload.

#### 802.1Q VLAN Tag Structure

```text
| TPID (16 bits) | PCP (3 bits) | DEI (1 bit) | VID (12 bits) |
|     0x8100     |  priority    |  drop elig. |   VLAN ID     |
```

PCP (Priority Code Point) values `0` to `7` are used in industrial networks to prioritize real-time traffic. PROFINET RT commonly uses priority 6, and PTP (Precision Time Protocol) event traffic is often marked with a high priority; actual assignments vary by configuration and vendor.

### Network Layer: IPv4 Header

#### IPv4 Header Format

```text
 0                   1                   2                   3
 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1
+-------+-------+---------------+-------------------------------+
|Version|  IHL  |    DSCP/ECN   |         Total Length          |
+-------+-------+---------------+---+---------------------------+
|         Identification        |Flg|      Fragment Offset      |
+---------------+---------------+---+---------------------------+
|      TTL      |   Protocol    |        Header Checksum        |
+---------------+---------------+-------------------------------+
|                       Source Address                          |
+---------------------------------------------------------------+
|                    Destination Address                        |
+---------------------------------------------------------------+
|                    Options (if IHL > 5)                       |
+---------------------------------------------------------------+
```

| Field | Size | Purpose |
| --- | --- | --- |
| Version | 4 bits | `4` for IPv4 |
| IHL | 4 bits | Header length in 32-bit words (minimum 5, meaning 20 bytes) |
| DSCP / ECN | 6 + 2 bits | Quality-of-service marking and congestion notification |
| Total Length | 16 bits | Header plus data, in bytes (maximum 65535) |
| Identification, Flags, Fragment Offset | 16 + 3 + 13 bits | Fragmentation control |
| TTL | 8 bits | Hop limit, decremented by each router |
| Protocol | 8 bits | Identifies the transport protocol |
| Header Checksum | 16 bits | Ones' complement checksum over the header only |
| Source / Destination Address | 32 bits each | IPv4 addresses |

**Example: Interpreting a raw IPv4 header**

```text
45 00 00 34 1A 2B 40 00 40 06 B1 E6 C0 A8 0A 0A C0 A8 0A 14
```

| Bytes | Value | Meaning |
| --- | --- | --- |
| `45` | Version 4, IHL 5 | 20-byte header |
| `00` | DSCP/ECN 0 | Best effort |
| `00 34` | 52 | Total length 52 bytes |
| `1A 2B` | Identification | Fragment identifier |
| `40 00` | Flags `010`, offset 0 | Don't Fragment set |
| `40` | TTL 64 | Hop limit |
| `06` | Protocol 6 | TCP |
| `B1 E6` | Checksum | Header checksum (value shown is illustrative) |
| `C0 A8 0A 0A` | 192.168.10.10 | Source |
| `C0 A8 0A 14` | 192.168.10.20 | Destination |

### Transport Layer: TCP and UDP Headers

#### UDP Header (8 bytes)

| Field | Size | Purpose |
| --- | --- | --- |
| Source Port | 16 bits | Sender's port |
| Destination Port | 16 bits | Receiver's port (application demultiplexing) |
| Length | 16 bits | UDP header plus data |
| Checksum | 16 bits | Optional in IPv4, mandatory in IPv6 |

UDP is connectionless and adds minimal overhead, which is why it is used for EtherNet/IP implicit I/O, OPC UA PubSub over UDP, PTP, and many discovery protocols.

#### TCP Header (20 to 60 bytes)

```text
 0                   1                   2                   3
 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1
+-------------------------------+-------------------------------+
|          Source Port          |       Destination Port        |
+-------------------------------+-------------------------------+
|                        Sequence Number                        |
+---------------------------------------------------------------+
|                    Acknowledgment Number                      |
+-------+-----+-+-+-+-+-+-+-+-+-------------------------------+
| Data  |Rsvd |C|E|U|A|P|R|S|F|           Window Size         |
|Offset |     |W|C|R|C|S|S|Y|I|                               |
|       |     |R|E|G|K|H|T|N|N|                               |
+-------+-----+-+-+-+-+-+-+-+-+-------------------------------+
|           Checksum            |        Urgent Pointer         |
+-------------------------------+-------------------------------+
|                    Options (if Data Offset > 5)               |
+---------------------------------------------------------------+
```

| Field | Purpose |
| --- | --- |
| Sequence / Acknowledgment Numbers | Ordered, reliable byte-stream delivery |
| Data Offset | Header length in 32-bit words |
| Flags (SYN, ACK, FIN, RST, PSH, URG, ECE, CWR) | Connection setup, teardown, and control |
| Window Size | Flow control (receive window) |
| Checksum | Covers header, data, and a pseudo-header |
| Options | MSS, window scaling, timestamps, SACK |

The TCP Maximum Segment Size (MSS) is typically the MTU minus IP and TCP header sizes:

$$MSS = MTU - Header_{IP} - Header_{TCP} = 1500 - 20 - 20 = 1460 \text{ bytes}$$

### Application Layer: Industrial Protocol Headers

#### Modbus/TCP: MBAP Header and PDU

Modbus/TCP prepends a 7-byte MBAP (Modbus Application Protocol) header to the Modbus PDU:

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Transaction Identifier | 2 | Matches responses to requests |
| Protocol Identifier | 2 | `0x0000` for Modbus |
| Length | 2 | Number of following bytes (Unit ID + PDU) |
| Unit Identifier | 1 | Slave address, used mainly by gateways to serial lines |
| PDU: Function Code | 1 | For example `0x03` Read Holding Registers |
| PDU: Data | N | Function-specific parameters |

Modbus RTU (serial) instead uses `Address (1) + PDU + CRC-16 (2)`, so the CRC trailer provides error detection that Modbus/TCP delegates to TCP and Ethernet.

#### EtherNet/IP Encapsulation Header

EtherNet/IP wraps CIP in a 24-byte encapsulation header:

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Command | 2 | For example `0x0065` RegisterSession, `0x006F` SendRRData, `0x0070` SendUnitData |
| Length | 2 | Length of the data portion |
| Session Handle | 4 | Assigned by the target at registration |
| Status | 4 | Result code |
| Sender Context | 8 | Echoed back in the reply |
| Options | 4 | Reserved (zero) |

The fields are transmitted little-endian.

#### PROFINET RT Frame

PROFINET RT (Real-Time, Class 1) frames are carried directly in Ethernet with EtherType `0x8892`, bypassing IP and TCP/UDP:

```text
| Dst MAC | Src MAC | [802.1Q tag] | EtherType 0x8892 | FrameID (2) | Cyclic data | Cycle Counter (2) | Data Status (1) | Transfer Status (1) | FCS |
```

The FrameID selects the frame type and identifies the communication relationship (for example, ranges are allocated for RT Class 1 cyclic data, alarms, and DCP discovery). Acyclic services such as record data read/write and connection establishment use RPC over UDP.

#### EtherCAT Frame

EtherCAT uses EtherType `0x88A4`, with an EtherCAT header (11 bits length, reserved bit, 4 bits type) followed by one or more datagrams. Each slave reads and writes its portion of the datagram on the fly as the frame passes through, so the frame is processed in hardware without IP-layer involvement.

### Complete Encapsulation Example: Modbus/TCP Request

A client at 192.168.10.10 reads two holding registers from a PLC at 192.168.10.20 using Modbus/TCP.

**Layer-by-layer construction**

| Layer | Header contents | Size (bytes) |
| --- | --- | --- |
| Modbus PDU | Function `03`, start address `006B`, quantity `0002` | 5 |
| MBAP header | Transaction `0001`, Protocol `0000`, Length `0006`, Unit `01` | 7 |
| TCP header | Src port ephemeral (e.g., 49832), Dst port 502, flags PSH+ACK | 20 |
| IPv4 header | Src 192.168.10.10, Dst 192.168.10.20, Protocol 6 | 20 |
| Ethernet II | Dst MAC, Src MAC, EtherType `0800` | 14 |
| Ethernet FCS | CRC-32 | 4 |

**Byte totals**

- Application data (MBAP + PDU): 12 bytes
- Total on the wire before padding: 12 + 20 + 20 + 14 + 4 = 70 bytes
- Payload seen by Ethernet: 12 + 20 + 20 = 52 bytes, which exceeds the 46-byte minimum, so no padding is required.

**Overhead calculation**

$$\text{Efficiency} = \frac{\text{Application data}}{\text{Total frame}} = \frac{5}{70} \approx 7.1\%$$

when counting only the 5-byte Modbus PDU as useful data. Even counting the full 12-byte application unit, efficiency is $12/70 \approx 17.1\%$. This illustrates why small industrial messages carry heavy relative overhead.

**Example: Building the frame with Scapy (Python)**

```python
from scapy.all import Ether, IP, TCP, Raw

# MBAP header (7 bytes) + Modbus PDU (5 bytes)
mbap = bytes.fromhex("0001 0000 0006 01".replace(" ", ""))
pdu  = bytes.fromhex("03 006B 0002".replace(" ", ""))

frame = (
    Ether(src="00:11:22:33:44:55", dst="66:77:88:99:aa:bb")
    / IP(src="192.168.10.10", dst="192.168.10.20")
    / TCP(sport=49832, dport=502, flags="PA", seq=1000, ack=2000)
    / Raw(load=mbap + pdu)
)

frame.show2()          # Recomputes lengths and checksums
print(len(bytes(frame)))   # Length excluding preamble/SFD/FCS
```

**Output**

```text
66
```

Scapy's serialized frame excludes the 4-byte FCS (added by the NIC), so $14 + 20 + 20 + 12 = 66$ bytes.

### Encapsulation Variations in Industrial Networks

#### Tunneling and Nested Encapsulation

Tunneling places a complete packet inside the payload of another protocol:

| Technique | Encapsulation | Industrial use |
| --- | --- | --- |
| VLAN stacking (802.1ad, Q-in-Q) | Ethernet frame with two VLAN tags | Service-provider or multi-tenant plant backbones |
| GRE | IP packet inside GRE inside IP | Site-to-site links |
| IPsec (ESP tunnel mode) | Original IP packet encrypted inside new IP packet | Secure remote access |
| VXLAN | Ethernet frame inside UDP (port 4789) | Data-center and large campus segmentation |
| Modbus gateway | Modbus/TCP MBAP converted to Modbus RTU frame (MBAP removed, CRC added) | TCP-to-serial bridging |
| EtherNet/IP over CIP routing | CIP messages routed across networks (for example, to DeviceNet or ControlNet) via encapsulated routing paths | Multi-network CIP systems |

#### Layer-Skipping Protocols

| Protocol | EtherType | Reason for skipping IP/TCP |
| --- | --- | --- |
| PROFINET RT / IRT | `0x8892` | Deterministic cycle times; no routing required |
| EtherCAT | `0x88A4` | On-the-fly processing in slave hardware |
| IEC 61850 GOOSE / SV | `0x88B8` / `0x88BA` | Sub-millisecond substation messaging using multicast MAC addresses |
| POWERLINK | `0x88AB` | Time-slotted determinism |
| LLDP | `0x88CC` | Link-local neighbor discovery |

These frames cannot be routed by ordinary IP routers; they are confined to a single Layer 2 domain unless bridged or tunneled.

### Fragmentation and MTU

When a packet exceeds the MTU of an outgoing link, IPv4 routers may fragment it (unless the Don't Fragment flag is set), and the receiver reassembles it. Fragmentation adds overhead (each fragment carries an IP header) and is generally avoided in industrial networks.

**Example: Fragmenting a 3000-byte IP payload over a 1500-byte MTU**

$$\text{Max payload per fragment} = 1500 - 20 = 1480 \text{ bytes (a multiple of 8)}$$

| Fragment | Payload bytes | Offset field (in 8-byte units) | More Fragments flag |
| --- | --- | --- | --- |
| 1 | 1480 | 0 | 1 |
| 2 | 1480 | 185 | 1 |
| 3 | 40 | 370 | 0 |

Total: $1480 + 1480 + 40 = 3000$ bytes.

Path MTU Discovery (RFC 1191 for IPv4, RFC 8201 for IPv6) uses the Don't Fragment flag and ICMP feedback to determine the smallest MTU along a path. IPv6 routers do not fragment packets; only the source may fragment.

### SVG Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 260" width="680" height="260" font-family="Arial, Helvetica, sans-serif">
<text x="340" y="22" font-size="15" font-weight="bold" text-anchor="middle">Modbus/TCP Frame Encapsulation (svg_diagram)</text>
<rect x="20" y="50" width="90" height="60" fill="#fde68a" stroke="#78350f" stroke-width="2" />
<text x="65" y="76" font-size="12" text-anchor="middle" font-weight="bold">Ethernet</text>
<text x="65" y="94" font-size="11" text-anchor="middle">Header 14 B</text>
<rect x="110" y="50" width="90" height="60" fill="#bbf7d0" stroke="#14532d" stroke-width="2" />
<text x="155" y="76" font-size="12" text-anchor="middle" font-weight="bold">IPv4</text>
<text x="155" y="94" font-size="11" text-anchor="middle">Header 20 B</text>
<rect x="200" y="50" width="90" height="60" fill="#bfdbfe" stroke="#1e3a8a" stroke-width="2" />
<text x="245" y="76" font-size="12" text-anchor="middle" font-weight="bold">TCP</text>
<text x="245" y="94" font-size="11" text-anchor="middle">Header 20 B</text>
<rect x="290" y="50" width="90" height="60" fill="#fbcfe8" stroke="#831843" stroke-width="2" />
<text x="335" y="76" font-size="12" text-anchor="middle" font-weight="bold">MBAP</text>
<text x="335" y="94" font-size="11" text-anchor="middle">Header 7 B</text>
<rect x="380" y="50" width="200" height="60" fill="#e9d5ff" stroke="#581c87" stroke-width="2" />
<text x="480" y="76" font-size="12" text-anchor="middle" font-weight="bold">Modbus PDU</text>
<text x="480" y="94" font-size="11" text-anchor="middle">FC + data (5 B in this example)</text>
<rect x="580" y="50" width="80" height="60" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="620" y="76" font-size="12" text-anchor="middle" font-weight="bold">FCS</text>
<text x="620" y="94" font-size="11" text-anchor="middle">Trailer 4 B</text>
<line x1="20" y1="135" x2="660" y2="135" stroke="#374151" stroke-width="1.5" />
<text x="340" y="155" font-size="12" text-anchor="middle">Ethernet frame (70 B on the wire, excluding preamble and SFD)</text>
<line x1="110" y1="175" x2="580" y2="175" stroke="#374151" stroke-width="1.5" />
<text x="345" y="195" font-size="12" text-anchor="middle">IP packet (20 + 20 + 7 + 5 = 52 B)</text>
<line x1="200" y1="215" x2="580" y2="215" stroke="#374151" stroke-width="1.5" />
<text x="390" y="235" font-size="12" text-anchor="middle">TCP segment (20 + 7 + 5 = 32 B)</text>
</svg>

### Inspecting Encapsulation in Practice

#### Wireshark Display Filters

| Goal | Filter |
| --- | --- |
| Modbus/TCP traffic | `mbtcp` or `tcp.port == 502` |
| EtherNet/IP and CIP | `enip` or `cip` |
| PROFINET real-time | `pn_rt` |
| Frames with a VLAN tag | `vlan` |
| Specific EtherType | `eth.type == 0x8892` |
| IP fragments | `ip.flags.mf == 1 or ip.frag_offset > 0` |
| TCP retransmissions | `tcp.analysis.retransmission` |

#### Command-Line Capture Example

```bash
# Capture Modbus/TCP traffic on eth0 and write to a file
tcpdump -i eth0 -s 0 -w modbus.pcap 'tcp port 502'

# Show link-level headers and hex/ASCII payload for the first 10 packets
tcpdump -i eth0 -e -XX -c 10 'tcp port 502'
```

Interface names, privileges, and available options vary by operating system and tool version.

### Common Pitfalls

| Issue | Cause | Mitigation |
| --- | --- | --- |
| Frames dropped or truncated | MTU mismatch, especially after adding VLAN tags or tunnel headers | Verify end-to-end MTU; account for added headers (for example, IPsec ESP adds tens of bytes; overhead depends on cipher and mode) |
| Checksum errors in captures | Checksum offload: the NIC computes checksums after the capture point | Disable capture-side checksum validation or offload when analyzing local traffic |
| Real-time frames not crossing a router | Layer 2-only protocols (PROFINET RT, EtherCAT, GOOSE) are not routable | Keep devices in one Layer 2 domain or use protocol-specific gateways |
| Modbus responses mismatched | Transaction ID reuse or gateway reordering | Use unique Transaction Identifiers per outstanding request |
| Priority ignored | Switches not trusting or mapping PCP/DSCP markings | Configure QoS trust and queue mappings consistently |
| Padding misread as data | Ethernet pads short frames to 46 bytes of payload | Use the IP Total Length field, not the frame length, to determine the real payload size |

**Conclusion**

Encapsulation is the foundation of layered networking: every layer contributes a header that carries the addressing, demultiplexing, sequencing, and integrity information needed at that layer, and the receiver peels these headers off in reverse order. Understanding exact header layouts, sizes, and demultiplexing fields allows engineers to compute overhead, diagnose captured traffic, size MTUs correctly, and recognize where industrial protocols intentionally deviate from the standard IP stack to achieve determinism.

**Related Topics**

- Ethernet frame structure and switching behavior
- IPv4 and IPv6 addressing and header differences
- TCP connection lifecycle, flow control, and congestion control
- VLANs, 802.1Q priority tagging, and QoS in industrial networks
- Tunneling protocols (GRE, IPsec, VXLAN) for remote access
- Real-time Ethernet protocols (PROFINET IRT, EtherCAT, POWERLINK)
- Protocol analysis with Wireshark and tcpdump
- Path MTU discovery and fragmentation behavior
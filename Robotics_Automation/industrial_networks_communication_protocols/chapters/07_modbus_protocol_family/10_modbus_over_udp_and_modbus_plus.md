## Modbus over UDP and Modbus Plus


### Introduction

Two Modbus-related communication variants sit outside the mainstream serial (RTU/ASCII) and TCP mappings:

1. **Modbus over UDP** carries the standard Modbus PDU inside User Datagram Protocol datagrams. It is **not part of the official Modbus Organization specifications**, which define only serial line and TCP/IP mappings (plus the TLS-secured Modbus/TCP Security profile). It appears in some vendor products, gateways, and open-source stacks, and its framing is by convention rather than by standard.
2. **Modbus Plus (MB+)** is a proprietary, token-passing, peer-to-peer local area network developed by Modicon (now Schneider Electric) in the 1980s. It uses its own data-link and network layers, runs at 1 Mbit/s over shielded twisted pair, and carries Modbus-style commands as its application layer. It is a legacy technology, and the specification is controlled by Schneider Electric rather than published as an open standard.

Although both use the word "Modbus," they differ fundamentally. Modbus over UDP is a lightweight transport binding of the open protocol, while Modbus Plus is a distinct network technology that merely hosts Modbus-compatible services.

**Key Points**

- Modbus over UDP is unofficial: there is no normative specification, port assignment, or conformance test from the Modbus Organization. [Inference] Interoperability between different vendors' UDP implementations therefore cannot be assumed.
- Common UDP practice reuses the Modbus TCP ADU (MBAP header + PDU) as the datagram payload, one ADU per datagram, on UDP port 502. Some devices instead send the serial-style RTU frame. The variant must be confirmed per device.
- UDP is connectionless and unreliable: no retransmission, ordering, or delivery confirmation. The Modbus client must supply timeouts and retries.
- UDP allows lightweight, low-overhead exchanges and supports broadcast and multicast at the IP layer.
- Modbus Plus is a 1 Mbit/s token-bus network supporting up to 64 nodes per network (32 per cable section without repeaters), with global data sharing and peer-to-peer messaging.
- Modbus Plus is a legacy technology. New designs generally use Modbus TCP, Ethernet-based protocols, or newer PLC networks, while Modbus Plus survives in installed Modicon 984, Quantum, and Compact systems.

### Modbus over UDP

#### Motivation

UDP offers properties that TCP does not:

| Property | UDP | TCP |
| --- | --- | --- |
| Connection setup | None | Three-way handshake |
| Delivery guarantee | None | Acknowledged, retransmitted |
| Ordering | None | Guaranteed |
| Per-message overhead | 8-byte UDP header | 20-byte TCP header plus state |
| Server resource use | Minimal; no per-client connection | One socket/state per connection |
| Broadcast / multicast | Supported | Not supported |
| Head-of-line blocking | None | Possible under loss |

These characteristics suit constrained embedded devices with very few connection slots, wireless or lossy links where TCP retransmission backoff hurts latency, and discovery or broadcast-style operations.

#### Standardization Status

The Modbus Organization publishes:

- *Modbus Application Protocol Specification V1.1b3* (PDU and data model)
- *Modbus over Serial Line Specification and Implementation Guide V1.02*
- *Modbus Messaging on TCP/IP Implementation Guide V1.0b*
- *Modbus/TCP Security Protocol Specification*

None defines a UDP mapping. Port 502 is registered for TCP; some implementations reuse 502 for UDP as well, but this is a convention. Behavior varies by vendor and software library.

#### Common Framing Variants

```mermaid
flowchart TD
    PDU["Modbus PDU (Function Code + Data)"]
    PDU --> V1["Variant A: MBAP + PDU (Modbus TCP ADU in one datagram)"]
    PDU --> V2["Variant B: Address + PDU + CRC-16 (RTU frame in one datagram)"]
    PDU --> V3["Variant C: ASCII frame in one datagram (rare)"]
    V1 --> UDP["UDP datagram, typically port 502"]
    V2 --> UDP
    V3 --> UDP
    UDP --> IP["IPv4 / IPv6"]
```

**Variant A: MBAP + PDU (most common)**

```plaintext
IP header | UDP header (8 B) | MBAP (7 B)                         | PDU
| TID(2) PID(2) Len(2) Unit(1)      | FC + Data
```

- Reuses the Modbus TCP ADU unchanged, so existing parsing code and gateway logic apply.
- The Transaction Identifier is significant: because UDP does not order or match replies, the client uses it to pair responses with requests and to discard duplicates or stale replies.
- The UDP checksum, not a Modbus CRC, provides integrity.
- The Length field still counts Unit ID plus PDU bytes.

**Variant B: RTU frame in a datagram**

```plaintext
IP header | UDP header (8 B) | Address (1) | FC + Data | CRC-16 (2)
```

- Common in serial-to-Ethernet converters operating in a "UDP raw" mode.
- Retains the serial CRC-16 as redundant protection, and no MBAP header is present.
- Timing rules (3.5-character silence) do not apply because the datagram boundary delimits the frame.

**Distinguishing the variants**

The first bytes reveal the format: a Variant A datagram begins with a Transaction ID followed by `00 00`, whereas a Variant B datagram begins with the server address and function code. Wireshark's Modbus dissector is bound to TCP port 502 by default, so UDP captures may need "Decode As" configuration.

#### Datagram Size

The PDU limit (253 bytes) keeps a Modbus ADU at 260 bytes (Variant A) or 256 bytes (Variant B), far below typical Ethernet MTU limits (1500 bytes). No IP fragmentation occurs, and one Modbus message always fits in a single datagram.

$$\text{ADU}_{UDP,A} = 7 + 253 = 260\ \text{bytes}, \qquad \text{Datagram} = 8 + 260 = 268\ \text{bytes}$$

#### Message Example (Variant A)

Read 3 holding registers starting at address 107 from unit 17:

```plaintext
Request datagram payload:
00 01  00 00  00 06  11  03  00 6B  00 03

Response datagram payload:
00 01  00 00  00 09  11  03  06  02 2B  00 00  00 64
```

The payloads are identical to the Modbus TCP frames for the same transaction; only the carrying transport differs.

#### Client Behavior

Because UDP provides no reliability, the client takes on the responsibilities TCP would otherwise handle.

1. **Timeout:** start a timer when sending. If no valid reply arrives, the transaction fails or is retried.
2. **Retry:** resend the request, ideally with the **same Transaction ID** for idempotent requests, so a late reply to the original is still accepted, or with a new ID if the client wants to distinguish attempts.
3. **Matching:** accept only replies whose source IP, source port, Transaction ID, Unit ID, and function code match an outstanding request.
4. **Duplicate handling:** discard replies for transactions that have already completed.
5. **Rate limiting:** avoid sending bursts that overflow a small device's receive buffer, since datagrams that arrive faster than the server can handle are silently dropped.

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server (UDP 502)
    C->>S: Request TID=7
    Note over C: Timer starts
    S--xC: Response lost
    Note over C: Timeout expires
    C->>S: Retry TID=7
    S-->>C: Response TID=7
    Note over C: Match TID and source; accept
```

**Retry policy for writes**

A timeout on a write does not reveal whether the server executed it. Absolute-value writes ("set register 5 to 100", FC 06/16) are safe to repeat. Non-idempotent commands (pulse, increment, toggle) should be verified by a read-back before any retry, or avoided over UDP.

#### Server Behavior

- Bind a UDP socket to the configured port (commonly 502) and receive datagrams from any source.
- Validate the datagram (length at least the minimum ADU size, Protocol Identifier `0x0000`, consistent Length field), then process it exactly as a Modbus TCP server would.
- Reply to the **source IP address and port** of the request, echoing the Transaction ID and Unit ID.
- Silently discard malformed datagrams. There is no connection to close, so a bad frame cannot desynchronize a stream, which is one advantage over TCP.
- Servers are stateless with respect to clients; a single socket serves all clients, and concurrent write conflicts follow last-write-wins semantics as with TCP.

#### Broadcast and Multicast

UDP permits IP-layer broadcast (for example, the subnet broadcast address) and multicast, which enables patterns that TCP cannot support.

| Pattern | Use | Caution |
| --- | --- | --- |
| Subnet broadcast request | Device discovery, or writing a value to many devices | All recipients may reply simultaneously, causing a response storm |
| Broadcast write with no reply | Emulates serial broadcast (address 0) | No confirmation; verify by reads |
| Multicast group | Sending to a defined set of devices | Requires IGMP-aware switches; not routed by default |

Because the Modbus PDU has no built-in broadcast semantics in the TCP mapping, behavior on receiving a broadcast datagram (respond or stay silent) is implementation specific. [Inference] Devices that follow serial conventions may execute writes addressed to Unit ID 0 without replying.

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Very low per-message overhead and latency | No delivery guarantee; lost datagrams must be detected by timeout |
| No connection state on constrained servers | No standard; interoperability is vendor specific |
| Supports broadcast and multicast | No ordering; responses may arrive out of order or duplicated |
| No head-of-line blocking on lossy links | Easily spoofed source addresses; no authentication |
| Datagram boundaries preserve message framing | Firewalls and NAT often treat UDP differently, requiring explicit rules |
| Simple to implement in stateless firmware | Amplification and reflection abuse possible if the server replies to spoofed sources |

#### Security Considerations

- Modbus over UDP inherits the base protocol's lack of authentication, authorization, and encryption. Any host that can send a datagram to the port may issue any supported function.
- UDP source addresses can be forged. A spoofed request can cause a server to send replies to a victim (reflection), although Modbus responses are small relative to typical amplification attacks. Write requests carry the additional risk of unauthorized process changes.
- Recommended controls include restricting UDP 502 to known clients with firewall rules, segmenting the OT network (IEC 62443 zones and conduits), disabling UDP service where it is unnecessary, and tunnelling through a VPN when traffic must cross untrusted networks.
- Modbus/TCP Security (TLS) applies to TCP only. DTLS-based Modbus is not part of the official specification.

#### Python Example: Simple UDP Client (Variant A)

```python
import socket, struct

def udp_read_holding(host, unit, start, qty, tid=1, port=502,
                     timeout=1.0, retries=2):
    pdu = struct.pack(">BHH", 0x03, start, qty)
    frame = struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit) + pdu
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as s:
        s.settimeout(timeout)
        for _ in range(retries + 1):
            s.sendto(frame, (host, port))
            try:
                data, addr = s.recvfrom(300)
            except socket.timeout:
                continue
            if addr[0] != host or len(data) < 9:
                continue
            r_tid, r_pid, length, r_unit = struct.unpack(">HHHB", data[:7])
            if r_tid != tid or r_pid != 0 or r_unit != unit:
                continue
            if data[7] & 0x80:
                raise RuntimeError(f"exception 0x{data[8]:02X}")
            count = data[8]
            return list(struct.unpack(f">{count // 2}H", data[9:9 + count]))
        raise TimeoutError("no valid response")

# regs = udp_read_holding("192.168.1.20", unit=1, start=0, qty=4)
```

This skeleton is illustrative. Production code needs source-port handling, proper transaction ID management, and logging.

#### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| No response at all | Device does not offer UDP service, wrong port, firewall dropping UDP | Confirm UDP support in the manual; check port and firewall rules |
| Garbage or CRC-like trailing bytes | Device uses RTU-in-UDP (Variant B) | Send an address + PDU + CRC frame instead of MBAP |
| Occasional timeouts | Datagram loss, receive buffer overrun, congestion | Increase timeout, add retries, lower request rate |
| Late replies paired with wrong request | Weak Transaction ID matching | Verify the TID, source address, and function code |
| Works on the local subnet, fails across routers | Broadcast or multicast not routed; NAT/firewall | Use unicast or configure routing |
| Response arrives from a different port | Server replies from an ephemeral port | Match on IP and TID rather than strict port equality |

### Modbus Plus

#### Overview

Modbus Plus (MB+) is a proprietary local area network introduced by Modicon in the 1980s to link PLCs, programming terminals, HMIs, drives, and I/O in a plant. It is designed for peer-to-peer communication with high throughput for its era, providing deterministic token rotation and a "global database" for fast data sharing across nodes.

| Characteristic | Value |
| --- | --- |
| Media | Shielded twisted pair (special MB+ cable), also fiber via repeaters |
| Data rate | 1 Mbit/s |
| Access method | Token passing on a logical ring over a physical bus |
| Topology | Linear bus with taps; repeaters extend the network |
| Nodes per cable section | Up to 32 without a repeater |
| Nodes per network | Up to 64 (addresses 1–64) |
| Maximum cable length | About 450 m (1500 ft) per section; up to about 1800 m (6000 ft) with repeaters (typical published figures) |
| Physical layer | RS-485-style differential signaling with synchronous HDLC-like framing |
| Standardization | Proprietary (Schneider Electric); no open specification |
| Status | Legacy; mature and maintained for installed base |

Published distance and node figures vary between product families and documents, and the manufacturer's installation guides are authoritative.

#### Protocol Layering

Modbus Plus implements a layered architecture similar in spirit to the OSI model, although it is not an OSI standard.

| Layer | Modbus Plus Function |
| --- | --- |
| Application | Modbus-compatible commands (read/write registers and bits), program and diagnostic services |
| Network (routing) | Multi-hop routing using up to five routing path bytes to cross bridges between networks |
| Data link | Token passing, HDLC-style framing, CRC-16, acknowledgement |
| Physical | 1 Mbit/s RS-485-style differential signaling on shielded twisted pair |

#### Token-Passing Access

Each node holds a station address between 1 and 64. The token passes in **ascending address order** among the active nodes, forming a logical ring on the physical bus. A node holding the token may transmit one or more messages (subject to a maximum hold time), then passes the token to the next active node.

```mermaid
flowchart LR
    N1["Node 1"] -->|"token"| N2["Node 2"]
    N2 -->|"token"| N5["Node 5"]
    N5 -->|"token"| N9["Node 9"]
    N9 -->|"token"| N1
```

Properties of the mechanism:

- **Determinism:** the maximum wait for the token is bounded by the number of active nodes and their token hold time, giving predictable worst-case access latency.
- **Ring maintenance:** nodes join and leave the ring automatically. When a node is powered up, it listens to token traffic, is recognized by its predecessor, and is inserted; if a node disappears, the ring reforms without it after a timeout.
- **No collisions:** only the token holder transmits.
- **Token rotation time** (TRT) grows with the number of nodes and traffic load.

$$T_{rotation} \approx \sum_{i=1}^{N} \left( t_{pass} + t_{msg,i} \right)$$

where $N$ is the number of active nodes, $t_{pass}$ is the token pass time, and $t_{msg,i}$ is the time node $i$ spends transmitting messages while holding the token. [Inference] Vendors typically publish rotation times of the order of a few milliseconds to tens of milliseconds for typical loading; actual values depend on message volume and configuration.

#### Communication Services

Modbus Plus offers two main data-exchange mechanisms.

**1. Peer-to-Peer Messaging (Explicit Messaging)**

- A node sends a routed message to a specific destination address.
- Messages carry Modbus-style commands to read or write coils, discrete inputs, input registers, and holding registers, with a transfer size of up to about 100 registers per message on typical hardware (limits vary by device).
- Applications use function blocks such as `MSTR` (master) in Modicon PLC programming environments to initiate the transaction.
- The receiving node's communication processor answers automatically without user logic in many implementations.

**2. Global Data (Token-Piggybacked Broadcast)**

- Each node may publish a small block of data, historically up to **32 words** (16-bit registers), that is appended to the token frame each time that node passes the token.
- All other nodes on the same network receive the block automatically, with no polling and no explicit request.
- The mechanism suits fast, deterministic distribution of status and interlocks across many controllers, with a single write updating every subscriber.
- Global data is limited to the local network (not routed across bridges) and is sized small by design.

| Feature | Peer-to-Peer Messaging | Global Data |
| --- | --- | --- |
| Initiation | Requested by a node | Automatic on every token pass |
| Scope | Any reachable node, including routed networks | Same network only |
| Size | Up to ~100 registers per message (device dependent) | Up to 32 registers per node |
| Delivery | Acknowledged transaction | Broadcast with each token cycle |
| Typical use | Programming, configuration, bulk data | Fast shared status and interlocks |

#### Addressing and Routing

Each node has a **station address** in the range 1–64 that is set by DIP switches or software. To cross networks, Modbus Plus uses a **routing path** of up to five address bytes; each byte names the next node (typically a bridge) to forward the message through, and the final byte addresses the destination. A message can therefore traverse multiple bridged Modbus Plus networks, or reach a serial Modbus device through a bridge.

$$\text{Route} = [\,a_1,\ a_2,\ a_3,\ a_4,\ a_5\,], \qquad a_i \in \{0, 1, \dots, 64\}$$

where zero bytes mark unused path positions.

**Example: Routing Concept**

A programming terminal on Network A reaches a PLC on Network B through Bridge 7 on Network A, which connects to Network B where the target PLC is at address 12. The route is: `7, 12, 0, 0, 0`.

#### Bridges and Gateways

| Device | Function |
| --- | --- |
| Bridge Plus (BP85 family) | Connects two Modbus Plus networks and routes messages between them |
| Bridge Multiplexer (BM85) | Connects Modbus Plus to several serial Modbus (RS-232/RS-485) devices |
| Modbus Plus to Ethernet gateways | Translates between Modbus Plus and Modbus TCP, often exposing each MB+ node as a Unit ID |
| Repeaters (RR85) | Extend the cable length and node count |

The bridge multiplexer is the classic route for integrating serial Modbus devices into an MB+ network. Modbus Plus to Modbus TCP gateways are common migration tools, and they map the routing path bytes to an addressing scheme such as the MBAP Unit Identifier or a gateway-defined address table. The exact mapping is vendor specific.

#### Relationship to Modbus

| Aspect | Modbus (RTU/ASCII/TCP) | Modbus Plus |
| --- | --- | --- |
| Specification | Open, published by the Modbus Organization | Proprietary |
| Model | Client/server (master/slave) | Peer-to-peer token bus |
| Multi-master | Serial: no; TCP: yes | Yes, natively |
| Data rate | Serial up to ~115 kbit/s typical; TCP up to Ethernet speed | 1 Mbit/s |
| Access | Poll/response; TCP/IP based | Token passing |
| Shared data | Not defined | Global data |
| Routing | Gateway/Unit ID | Up to five-byte routing path |
| Data model | Coils, discrete inputs, input registers, holding registers | Same registers accessible via Modbus-style commands |

Modbus Plus does not encapsulate an RTU frame. It carries equivalent read/write semantics in its own frame format, and gateway hardware performs the translation to standard Modbus PDUs.

#### Physical Installation

- **Cable:** dedicated twin-axial shielded twisted-pair Modbus Plus cable, with a defined impedance, terminated with special connectors and taps.
- **Taps and drops:** each node connects via a short drop cable and a tap; dual-cable (redundant) configurations exist on some products for cable redundancy.
- **Termination:** both ends of the trunk must be terminated with the specified terminating connectors; incorrect termination causes token loss and reformation of the ring.
- **Grounding:** shields are grounded per the installation guide, at one designated point, to avoid ground loops.
- **Diagnostics:** most MB+ devices provide LED indicators showing token activity, with defined blink patterns that identify a healthy ring, a node that cannot join, or a cable fault.

Typical LED indicators on Modicon devices show a rapid pattern for normal token rotation and slower patterns for isolation or fault conditions. Patterns differ between products, so the product manual is authoritative.

#### Diagnostics and Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Node never joins the ring | Address conflict, bad cable or tap, missing termination | Verify unique address; test cable continuity and termination |
| Intermittent token loss | Loose connector, excessive cable length, electrical noise | Inspect connectors; check length limits and grounding |
| Slow response | Long token rotation time due to many nodes or heavy traffic | Reduce message volume; split into more networks with bridges |
| Duplicate address behavior | Two nodes with the same address | Assign unique addresses; the ring can become unstable |
| Messages fail across a bridge | Wrong route bytes or bridge not routing | Check the routing path and bridge configuration |
| Global data missing | Node not sharing, or on a different network | Confirm the publisher's global data configuration and network scope |

Schneider Electric provides network statistics on many devices (token pass counters, retry counters, error counters). Special diagnostic software such as network analyzers for MB+ can display node lists and ring status.

#### Migration from Modbus Plus

Modbus Plus is a legacy technology. Common migration paths:

| Strategy | Description | Notes |
| --- | --- | --- |
| Gateway retention | Keep MB+ nodes, add a Modbus Plus to Modbus TCP gateway | Fastest; allows SCADA to move to Ethernet immediately |
| Ethernet module replacement | Replace the MB+ communication module with an Ethernet (Modbus TCP) module in the PLC | Requires reprogramming of `MSTR` blocks to Ethernet messaging |
| Platform upgrade | Move to newer PLC families with native Ethernet | Larger project; opportunity to modernize |
| Peer data via Ethernet | Replace global data with Ethernet I/O scanning or publish/subscribe mechanisms | Requires redesign of shared-data logic and scan-time analysis |

**Migration checklist**

1. Inventory all MB+ nodes, addresses, routes, and bridges.
2. Document global data usage (which node publishes what) and messaging blocks.
3. Map each MB+ route to a target Modbus TCP IP address and Unit ID.
4. Validate timing: Ethernet-based replacement of global data changes update rates and determinism.
5. Test with the gateway in parallel before cutover.
6. Update HMI and SCADA drivers and register mappings.
7. Plan spare parts, since MB+ hardware is increasingly hard to source.

### Comparison of Modbus over UDP and Modbus Plus

| Aspect | Modbus over UDP | Modbus Plus |
| --- | --- | --- |
| Official status | Unofficial, no specification | Proprietary, Schneider Electric |
| Layer | Transport binding for the Modbus PDU | Complete network technology |
| Physical medium | Any IP network (Ethernet, Wi-Fi) | Dedicated twisted-pair MB+ cable |
| Speed | Network dependent | 1 Mbit/s |
| Reliability | Best-effort; client-managed | Token passing with acknowledgement |
| Determinism | None inherent | Bounded token rotation |
| Topology | IP routed | Bus, up to 64 nodes per network |
| Multi-master | Yes (stateless) | Yes (peer-to-peer) |
| Broadcast | IP broadcast/multicast | Global data via token |
| Current relevance | Niche, vendor-specific | Legacy installed base |
| Security | None (spoofable) | None; relies on physical isolation |

### Comparison with Other Modbus Mappings

| Feature | Modbus RTU | Modbus ASCII | Modbus TCP | Modbus over UDP | Modbus Plus |
| --- | --- | --- | --- | --- | --- |
| Official | Yes | Yes | Yes | No | Proprietary |
| Transport | RS-485/RS-232 | RS-485/RS-232 | TCP/IP | UDP/IP | MB+ token bus |
| Error check | CRC-16 | LRC | TCP checksum | UDP checksum (plus CRC in Variant B) | HDLC-style CRC-16 |
| Reliability | Retry by client | Retry by client | TCP guaranteed | Retry by client | Link-level acknowledgement |
| Clients | One | One | Many | Many | Many (peers) |
| Typical speed | Up to ~115 kbit/s | Up to ~38 kbit/s | 10/100/1000 Mbit/s | Network speed | 1 Mbit/s |

### Design Guidelines

**For Modbus over UDP**

1. Use it only where a device or gateway documents UDP support, and confirm the framing variant (MBAP or RTU-style) and port.
2. Prefer Variant A (MBAP) with strict Transaction ID matching.
3. Implement timeouts, bounded retries, and duplicate-reply rejection in the client.
4. Restrict writes over UDP to idempotent operations or verify by read-back.
5. Limit request rate to avoid overrunning small device buffers.
6. Filter UDP 502 at the network boundary and segment the OT network.
7. Choose Modbus TCP when reliability, ordering, or compatibility matters more than minimal overhead.

**For Modbus Plus**

1. Document every node address, route, bridge, and global data assignment.
2. Keep cable lengths, taps, and terminations within the manufacturer's rules.
3. Keep global data compact and reserve it for fast shared status.
4. Monitor token rotation time and error counters as health indicators.
5. Stock spare communication modules and cable, given diminishing availability.
6. Plan a migration path to Ethernet-based communications, typically starting with a gateway.

**Conclusion**

Modbus over UDP and Modbus Plus extend the Modbus family in different directions. Modbus over UDP is an informal, lightweight transport binding that reuses the standard PDU, usually inside an MBAP-framed datagram, trading TCP's reliability and ordering for low overhead and broadcast capability. Because it has no formal specification, its framing, ports, and broadcast behavior are vendor specific, and clients must supply their own timeouts, retries, and transaction matching. Modbus Plus is a proprietary, 1 Mbit/s token-passing peer-to-peer network with deterministic access, routed messaging, and a global data mechanism, and it remains important mainly for maintaining and migrating installed Modicon systems. Both lack built-in security and rely on network isolation and segmentation for protection. Details such as datagram formats, node limits, message sizes, and cable lengths vary by product and vendor, so device documentation and manufacturer installation guides should govern any design or troubleshooting work.

**Related Topics**

- Modbus TCP Frame Structure and MBAP Header
- Modbus RTU Frame Structure and Timing
- Modbus Master and Slave (Client and Server) Behavior
- Modbus Gateways and Serial-to-Ethernet Conversion
- Token-Passing Network Access Methods
- Modbus/TCP Security (TLS)
- UDP Socket Programming and Datagram Reliability
- Migrating Legacy Modicon Networks to Ethernet
- Wireshark Analysis of Industrial Protocols
- Industrial Network Segmentation with IEC 62443
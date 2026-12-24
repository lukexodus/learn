## Ethernet Frame Format and MAC Addressing


### Overview

Ethernet (IEEE 802.3) is the dominant data-link and physical technology in industrial networks. Every industrial Ethernet protocol (PROFINET, EtherNet/IP, Modbus TCP, EtherCAT, POWERLINK, OPC UA over TCP) is carried, directly or indirectly, in Ethernet frames. Understanding the frame layout and the MAC (Media Access Control) addressing scheme is the foundation for network design, troubleshooting with packet captures, VLAN and QoS configuration, and real-time traffic engineering.

A **frame** is the unit of data at the data-link layer (Layer 2 of the OSI model). A **MAC address** is the 48-bit identifier used at Layer 2 to deliver frames between devices on the same broadcast domain.

**Key Points**

- The standard Ethernet frame carries a 6-byte destination address, 6-byte source address, a 2-byte EtherType/Length field, a payload of 46 to 1500 bytes, and a 4-byte Frame Check Sequence (FCS).
- The minimum frame size is 64 bytes and the maximum standard size is 1518 bytes (1522 with one 802.1Q VLAN tag), excluding preamble and start frame delimiter.
- MAC addresses are 48 bits, written as six hexadecimal octets, and are divided into an OUI (vendor) part and a device-specific part.
- Two flag bits in the first octet distinguish unicast/multicast and globally/locally administered addresses.
- Industrial protocols use dedicated EtherTypes (for example 0x8892 for PROFINET, 0x88A4 for EtherCAT) and reserved multicast MAC ranges.
- Values such as jumbo frame size and exact timing figures are typical or specification-level; verify against the current IEEE 802.3 and 802.1 standards and device datasheets.

### Ethernet Layering Context

```mermaid
flowchart TD
    APP["Application: PROFINET / EtherNet/IP / Modbus TCP / OPC UA"] --> TRANS["Transport: TCP / UDP"]
    TRANS --> NET["Network: IPv4 / IPv6"]
    NET --> LLC["Data Link (Ethernet MAC): frame, MAC address, FCS"]
    LLC --> PHY["Physical: 10/100/1000BASE-T, fiber, SPE"]
    APP -. "Real-time profiles bypass IP" .-> LLC
```

- **MAC sublayer**: frame assembly, addressing, FCS generation and checking, and (in half-duplex) CSMA/CD access control.
- **Physical layer**: line coding, signaling, and medium attachment; the frame is delivered to it as a bit stream preceded by a preamble.
- Modern industrial networks use switched, full-duplex links, so collisions and CSMA/CD are effectively not used; the frame format is unchanged.

### Ethernet II Frame Format

Two frame formats coexist historically: **Ethernet II (DIX)** and **IEEE 802.3 with LLC/SNAP**. Ethernet II is the format used by IP and almost all industrial protocols. The distinguishing rule is the value of the two-byte field after the source address: values of 1536 (0x0600) or greater are an EtherType (Ethernet II), values of 1500 or less are a payload length (IEEE 802.3).

**Frame layout on the wire**

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Preamble | 7 | Alternating 10101010 pattern for receiver clock synchronization |
| Start Frame Delimiter (SFD) | 1 | 10101011, marks the start of the frame |
| Destination MAC | 6 | Receiver address (unicast, multicast, or broadcast) |
| Source MAC | 6 | Sender address (always unicast) |
| [802.1Q tag] | 4 (optional) | VLAN tag: TPID 0x8100 plus TCI |
| EtherType / Length | 2 | Upper-layer protocol identifier, or payload length |
| Payload (data) | 46 to 1500 | Upper-layer data, padded if shorter than 46 bytes |
| Frame Check Sequence (FCS) | 4 | CRC-32 over destination through payload |
| Interframe Gap (IFG) | 12 (idle time) | Minimum idle time between frames, not part of the frame |

```plaintext
 0         7 8   9                 14 15               20 21  22 23 ........ 1520 1521 1524
+-----------+-----+-----------------+------------------+------+---------------+------+
| Preamble  | SFD | Destination MAC |   Source MAC     | Type |    Payload    | FCS  |
|  7 bytes  | 1 B |     6 bytes     |     6 bytes      | 2 B  |  46-1500 B    | 4 B  |
+-----------+-----+-----------------+------------------+------+---------------+------+
|<------------- Frame (64 to 1518 bytes, excluding preamble/SFD) ------->|
```

**Frame size arithmetic**

$$L_{\min} = 6 + 6 + 2 + 46 + 4 = 64\ \text{bytes}, \qquad L_{\max} = 6 + 6 + 2 + 1500 + 4 = 1518\ \text{bytes}$$

The minimum payload of 46 bytes exists historically so that, in half-duplex Ethernet, a frame lasts long enough for collisions to be detected across the maximum network diameter. Shorter upper-layer data is padded with zeros to reach 46 bytes; the upper layer must carry its own length field to discard the padding (for example, the IP total-length field).

**Total time on the wire**

Including preamble, SFD, and the interframe gap, the wire occupancy of a frame is:

$$L_{\text{wire}} = L_{\text{frame}} + 7 + 1 + 12 = L_{\text{frame}} + 20\ \text{bytes}$$



$$T_{\text{frame}} = \frac{8 \cdot L_{\text{wire}}}{R}$$

where $R$ is the link rate in bit/s. For a minimum frame on 100 Mbit/s Ethernet, $L_{\text{wire}} = 84$ bytes and $T = 84 \cdot 8 / 10^8 = 6.72\ \mu s$. For a maximum frame ($L_{\text{wire}} = 1538$ bytes), $T \approx 123\ \mu s$ at 100 Mbit/s and about 12.3 µs at 1 Gbit/s.

**Payload efficiency**

$$\eta = \frac{L_{\text{payload}}}{L_{\text{payload}} + 38}$$

where 38 bytes is the fixed overhead (preamble/SFD 8, header 14, FCS 4, IFG 12). For a 1500-byte payload, $\eta \approx 97.5\%$; for a 46-byte payload, $\eta \approx 54.8\%$. Small cyclic industrial telegrams therefore use the link far less efficiently than bulk transfers.

### Field-by-Field Description

**Preamble and SFD**

- Seven bytes of 0xAA (10101010) followed by one byte 0xAB (10101011), transmitted least significant bit first.
- Used for clock recovery and frame delimiting at the physical layer; they are generally not visible in packet captures because the network interface strips them.

**Destination and Source Address**

- Each is a 48-bit MAC address; the destination is first so a receiver (or switch) can decide quickly whether to accept or forward the frame.
- The source address is always a unicast address; a switch learns it to build its forwarding table.

**EtherType / Length**

- Identifies the protocol carried in the payload (Ethernet II) or the payload length (IEEE 802.3).
- Common values:

| EtherType | Protocol |
| --- | --- |
| 0x0800 | IPv4 |
| 0x0806 | ARP |
| 0x86DD | IPv6 |
| 0x8100 | 802.1Q VLAN tag (C-VLAN) |
| 0x88A8 | 802.1ad S-VLAN tag (provider bridging) |
| 0x88CC | LLDP |
| 0x88F7 | PTP (IEEE 1588) over Ethernet |
| 0x8892 | PROFINET real-time |
| 0x88A4 | EtherCAT |
| 0x88AB | POWERLINK |
| 0x88E3 | Media Redundancy Protocol (MRP) |
| 0x8100 / 0x88F5 | VLAN / MVRP [Inference: MVRP uses 0x88F5; verify in the IEEE registry] |

The authoritative list is the IEEE EtherType registry; verify values for protocols not in routine use.

**Payload**

- 46 to 1500 bytes for a standard frame (the MTU, Maximum Transmission Unit, is 1500 bytes).
- Jumbo frames (commonly up to about 9000 bytes) are a non-standard extension used in some data-center and storage networks; they are rare on industrial real-time networks [Inference: support varies by device, and all devices on a path must agree].

**Frame Check Sequence (FCS)**

- A 32-bit cyclic redundancy check using the generator polynomial:

$$G(x) = x^{32} + x^{26} + x^{23} + x^{22} + x^{16} + x^{12} + x^{11} + x^{10} + x^{8} + x^{7} + x^{5} + x^{4} + x^{2} + x + 1$$

- Computed over destination address, source address, (optional tag), EtherType, and payload.
- The receiver recomputes the CRC; frames with a mismatch are silently discarded by the MAC and counted as CRC/FCS errors.
- The FCS detects all burst errors up to 32 bits and most longer error patterns, but it does not authenticate or protect against intentional modification.

### IEEE 802.3 with LLC and SNAP

When the two-byte field is 1500 or less, the frame uses IEEE 802.3 length semantics followed by an IEEE 802.2 LLC header:

| Field | Size | Notes |
| --- | --- | --- |
| DSAP | 1 byte | Destination service access point |
| SSAP | 1 byte | Source service access point |
| Control | 1 byte (or 2) | Typically 0x03 (unnumbered information) |
| SNAP: OUI | 3 bytes | Organization code (0x000000 for EtherType encapsulation) |
| SNAP: Protocol ID | 2 bytes | EtherType value |

LLC/SNAP reduces the usable payload by 8 bytes. It is used by protocols such as spanning tree (STP/RSTP BPDUs use LLC with SAP 0x42) and some legacy stacks, while IP-based industrial traffic overwhelmingly uses Ethernet II.

### IEEE 802.1Q VLAN Tagging

An 802.1Q tag inserts 4 bytes between the source address and the EtherType field.

| Field | Bits | Description |
| --- | --- | --- |
| TPID (Tag Protocol Identifier) | 16 | 0x8100 for a customer VLAN tag |
| PCP (Priority Code Point) | 3 | Class of service, values 0 to 7 (IEEE 802.1p) |
| DEI (Drop Eligible Indicator) | 1 | Marks frames that may be dropped under congestion |
| VID (VLAN Identifier) | 12 | VLAN number, 0 to 4095 (0 and 4095 are reserved; 1 is the default VLAN) |

```plaintext
| Dest MAC | Src MAC | TPID 0x8100 | PCP(3) DEI(1) VID(12) | EtherType | Payload | FCS |
|    6     |    6    |      2      |           2           |     2     | 42-1500 |  4  |
```

- The tagged maximum frame size becomes 1522 bytes; the minimum remains 64 bytes, so the minimum payload is effectively 42 bytes before padding.
- The FCS is recomputed when a switch adds or removes a tag.
- **PCP-based prioritization** is widely used in PROFINET (real-time cyclic traffic commonly uses priority 6) and other industrial profiles, while best-effort traffic uses lower priorities [Inference: exact defaults depend on the profile and vendor configuration].
- VLANs segment a broadcast domain logically, separating, for example, control, safety, vision, and office traffic.

**Example: Parsing a tagged frame**

```plaintext
Raw bytes (hex):
01 0E CF 00 00 00  00 1B 1B 12 34 56  81 00 C0 0A  88 92  [payload ...]

Dest MAC : 01:0E:CF:00:00:00  (PROFINET multicast range)
Src MAC  : 00:1B:1B:12:34:56
TPID     : 0x8100 (802.1Q tag)
TCI      : 0xC00A -> PCP = 6, DEI = 0, VID = 10
EtherType: 0x8892 (PROFINET real-time)
```

TCI decoding: $\text{0xC00A} = 1100\,0000\,0000\,1010_2$, so PCP is the top three bits $(110_2 = 6)$, DEI is the next bit (0), and VID is the lower twelve bits $(0000\,0000\,1010_2 = 10)$.

### MAC Address Structure

A MAC address (also called an EUI-48 or, formerly, a hardware or physical address) is a 48-bit number, written as six octets in hexadecimal, for example `00:1B:1B:12:34:56` or `00-1B-1B-12-34-56` or `001B.1B12.3456`.

```plaintext
 Octet 0 (first)        Octet 1   Octet 2 | Octet 3   Octet 4   Octet 5
+---------------------+---------+---------+---------+---------+---------+
| b7 ... b2  | b1 | b0|                   |                              |
+---------------------+---------+---------+---------+---------+---------+
|<-------- OUI (24 bits, vendor) -------->|<-- NIC-specific (24 bits) -->|
```

**Bits in the first octet**

| Bit | Name | Meaning |
| --- | --- | --- |
| b0 (least significant) | I/G (Individual/Group) | 0 = unicast, 1 = multicast (group) |
| b1 | U/L (Universal/Local) | 0 = globally unique (OUI-assigned), 1 = locally administered |

- Ethernet transmits each octet least significant bit first, so the I/G bit is the first bit of the address on the wire; this lets a receiver recognize multicast and broadcast immediately.
- **OUI (Organizationally Unique Identifier)**: the first 24 bits (with the two flag bits inside the first octet), assigned by the IEEE Registration Authority to a manufacturer. Example OUIs identify vendors; a lookup against the IEEE registry reveals the vendor of a device.
- **NIC-specific part**: the last 24 bits are assigned by the vendor to ensure each interface is unique, supporting about 16.7 million addresses per OUI.
- **Locally administered addresses** (U/L = 1) are set by software or administrators, for example virtual machines, virtual interfaces, or privacy-oriented randomization; uniqueness is then the administrator's responsibility.

**Address types**

| Type | Example | Identification | Behavior |
| --- | --- | --- | --- |
| Unicast | `00:1B:1B:12:34:56` | I/G bit = 0 | Delivered to one interface |
| Multicast | `01:00:5E:xx:xx:xx` (IPv4 multicast), `33:33:xx:xx:xx:xx` (IPv6 multicast) | I/G bit = 1 | Delivered to a group of interested receivers |
| Broadcast | `FF:FF:FF:FF:FF:FF` | All bits set | Delivered to all devices in the broadcast domain |

$$\text{Number of possible addresses} = 2^{48} \approx 2.8 \times 10^{14}$$

**Reserved and well-known industrial and infrastructure addresses**

| Address / range | Use |
| --- | --- |
| `01:80:C2:00:00:00` | Spanning tree (STP/RSTP/MSTP BPDU) group address |
| `01:80:C2:00:00:0E` | LLDP (nearest-bridge) and PTP peer-delay (802.1AS uses this for link-local operation) |
| `01:1B:19:00:00:00` | PTP (IEEE 1588) over Layer 2, default (non-peer-delay) messages |
| `01:0E:CF:00:00:00` to `01:0E:CF:00:04:FF` [Inference] | PROFINET DCP and real-time multicast ranges |
| `01:0E:CF:00:01:01` [Inference] | MRP test/control frames in PROFINET networks |
| `01:00:5E:00:00:00` to `01:00:5E:7F:FF:FF` | IPv4 multicast mapping |
| `33:33:00:00:00:00` to `33:33:FF:FF:FF:FF` | IPv6 multicast mapping |

Address values flagged as [Inference] should be confirmed in the relevant protocol specification (for example, the PROFINET and MRP specifications) before being used in filters or ACLs.

### Address Resolution: MAC and IP

Industrial devices are addressed by IP at Layer 3, but frames are delivered by MAC at Layer 2. **ARP (Address Resolution Protocol, EtherType 0x0806)** maps an IPv4 address to a MAC address on the local network:

1. The sender broadcasts an ARP request: "Who has IP A.B.C.D? Tell W.X.Y.Z."
2. The owner of that IP replies by unicast with its MAC address.
3. The sender caches the mapping in its ARP table for a limited time (commonly minutes).

```plaintext
ARP request  : Dest MAC FF:FF:FF:FF:FF:FF, Src MAC 00:1B:1B:12:34:56, EtherType 0x0806
               Sender IP 192.168.10.10, Target IP 192.168.10.20, Target MAC 00:00:00:00:00:00
ARP reply    : Dest MAC 00:1B:1B:12:34:56, Src MAC 00:0E:8C:AA:BB:CC
               Sender IP 192.168.10.20, Sender MAC 00:0E:8C:AA:BB:CC
```

- **IPv6** uses Neighbor Discovery (ICMPv6) instead of ARP.
- PROFINET devices are commonly located by **DCP (Discovery and Configuration Protocol)**, which operates directly over Ethernet multicast, and by device name rather than by IP address alone.
- ARP has no authentication; ARP spoofing is a known attack in flat industrial networks (see the security section).

### Switch Forwarding and the MAC Address Table

Switches use the source and destination MAC addresses in each frame to forward efficiently:

1. **Learning**: the switch records the source MAC address and the ingress port in its MAC (CAM) table, with an aging timer (commonly about 300 seconds by default [Inference: vendor-dependent]).
2. **Forwarding**: if the destination MAC is in the table, the frame is sent only to that port.
3. **Flooding**: if the destination is unknown, or is broadcast, the frame is flooded to all ports in the VLAN except the ingress port.
4. **Filtering**: if the destination lies on the ingress port's own segment, the frame is dropped.
5. **Multicast handling**: without IGMP snooping (or an equivalent mechanism), multicast frames are flooded like broadcast frames, which can overload low-speed device ports.

```mermaid
flowchart TD
    A["Frame arrives at switch port"] --> B["Learn: record source MAC and ingress port"]
    B --> C{"Destination is broadcast or multicast?"}
    C -- "Yes" --> D["Flood in VLAN (or forward per IGMP snooping / group tables)"]
    C -- "No" --> E{"Destination MAC in table?"}
    E -- "Yes, same port" --> F["Filter (drop)"]
    E -- "Yes, other port" --> G["Forward to that port"]
    E -- "No" --> H["Flood unknown unicast in VLAN"]
```

- Switch forwarding modes: **store-and-forward** (full frame received and FCS checked before forwarding, adds latency of one frame time) and **cut-through** (forwarding starts after the destination address is read, lower latency but may propagate corrupted frames).
- Per-hop store-and-forward delay for a maximum frame at 100 Mbit/s is about 123 µs, which matters for cycle-time budgeting in real-time applications.

$$T_{\text{path}} \approx \sum_{k=1}^{H} \left( T_{\text{frame},k} + T_{\text{switch},k} + T_{\text{prop},k} \right)$$

where $H$ is the number of hops, $T_{\text{switch}}$ is the internal switching latency, and $T_{\text{prop}}$ is the cable propagation delay (roughly 5 ns per meter in copper [Inference: typical velocity factor]).

### Industrial Protocol Use of Ethernet Frames

| Protocol | Layer-2 usage | Notes |
| --- | --- | --- |
| PROFINET RT | Directly in Ethernet frames (EtherType 0x8892), with VLAN priority; cyclic data without IP/UDP | Frame ID field in the payload selects the data type |
| PROFINET DCP | Multicast Ethernet frames (EtherType 0x8892) | Device discovery and name/IP assignment |
| PROFINET IRT | Time-scheduled frames with dedicated hardware support | Requires IRT-capable switches and ASICs |
| EtherCAT | EtherType 0x88A4; frames processed on the fly by slave hardware | Master sends one frame that passes through all slaves |
| POWERLINK | EtherType 0x88AB; a managing node polls controlled nodes | Deterministic polling cycle |
| EtherNet/IP | Standard Ethernet II carrying IPv4/UDP/TCP (CIP encapsulation) | Uses multicast for implicit I/O messaging |
| Modbus TCP | Ethernet II, IPv4, TCP port 502 | No special Layer-2 features |
| OPC UA | Ethernet II, IP, TCP (or UDP and Layer 2 for PubSub with TSN) | Layer-2 PubSub uses a dedicated EtherType [Unverified: confirm the value in the specification] |

**Example: PROFINET RT frame structure (conceptual)**

```plaintext
| Dest MAC (multicast or unicast) | Src MAC | 0x8100 VLAN (PCP 6) | 0x8892 |
| Frame ID (2 B) | Cyclic data + IOPS/IOCS | Cycle counter (2 B) | Data status (1 B) | Transfer status (1 B) | FCS |
```

The Frame ID determines whether the frame is, for example, cyclic real-time data, an alarm, or a DCP message; the field layout inside the payload is defined by the PROFINET specification.

### Frame Errors and Diagnostics

| Symptom / counter | Likely cause | Action |
| --- | --- | --- |
| FCS / CRC errors | EMC noise, damaged cable or connector, duplex mismatch, faulty PHY | Inspect cabling and shielding, check auto-negotiation, replace components |
| Runt frames (under 64 bytes) | Collisions in half-duplex, faulty transceiver | Verify duplex, replace failing device |
| Giants / oversize frames | MTU mismatch, jumbo frames or extra tags on a path that does not support them | Align MTU and VLAN-tag settings |
| Alignment errors | Frame length not a multiple of 8 bits, cabling faults | Check cabling |
| Late collisions | Half-duplex with excessive cable length or duplex mismatch | Fix duplex settings, use switched full-duplex |
| Dropped frames (queue overflow) | Congestion, broadcast storm | Apply QoS, storm control, and segmentation |
| MAC flapping | Loops, duplicate MAC addresses, redundant path misconfiguration | Check spanning tree or ring redundancy, eliminate duplicates |

- **Packet capture**: mirror a switch port (SPAN) or use a network TAP and analyze with Wireshark; protocol dissectors exist for PROFINET, EtherNet/IP, EtherCAT, and others. Capture filters can match the EtherType or MAC range, for example `ether proto 0x8892` or `ether dst 01:0e:cf:00:00:00`.
- **Duplex mismatch** (one side auto-negotiated, the other forced) is a classic cause of slow links with late collisions and CRC errors.
- **Duplicate MAC addresses** cause intermittent connectivity as the switch repeatedly relearns the address on different ports; they arise from cloned images or locally administered addresses set incorrectly.

### Example

**Example: Building and parsing an Ethernet II frame in Python**

```python
import struct
import zlib

def mac_to_bytes(mac: str) -> bytes:
    return bytes(int(b, 16) for b in mac.replace("-", ":").split(":"))

def build_frame(dst: str, src: str, ethertype: int, payload: bytes) -> bytes:
    if len(payload) < 46:
        payload = payload + bytes(46 - len(payload))   # pad to the 46-byte minimum
    header = mac_to_bytes(dst) + mac_to_bytes(src) + struct.pack("!H", ethertype)
    fcs = zlib.crc32(header + payload) & 0xFFFFFFFF
    return header + payload + struct.pack("<I", fcs)   # FCS is sent least significant byte first

def parse_frame(frame: bytes) -> dict:
    dst, src = frame[0:6], frame[6:12]
    (etype,) = struct.unpack("!H", frame[12:14])
    offset = 14
    vlan = None
    if etype == 0x8100:                                 # 802.1Q tag present
        (tci,) = struct.unpack("!H", frame[14:16])
        vlan = {"pcp": tci >> 13, "dei": (tci >> 12) & 1, "vid": tci & 0x0FFF}
        (etype,) = struct.unpack("!H", frame[16:18])
        offset = 18
    payload = frame[offset:-4]
    fcs_rx = struct.unpack("<I", frame[-4:])[0]
    fcs_calc = zlib.crc32(frame[:-4]) & 0xFFFFFFFF
    fmt = lambda b: ":".join(f"{x:02X}" for x in b)
    return {
        "dst": fmt(dst), "src": fmt(src),
        "multicast": bool(dst[0] & 0x01),
        "local_admin": bool(src[0] & 0x02),
        "vlan": vlan, "ethertype": hex(etype),
        "payload_len": len(payload), "fcs_ok": fcs_rx == fcs_calc,
    }

frame = build_frame("01:0E:CF:00:00:00", "00:1B:1B:12:34:56", 0x8892, b"\xFE\xFF" + bytes(10))
print(len(frame), "bytes")
print(parse_frame(frame))
```

**Output**

```plaintext
64 bytes
{'dst': '01:0E:CF:00:00:00', 'src': '00:1B:1B:12:34:56', 'multicast': True,
 'local_admin': False, 'vlan': None, 'ethertype': '0x8892', 'payload_len': 46, 'fcs_ok': True}
```

The script builds a minimum-size frame (14-byte header + 46-byte padded payload + 4-byte FCS = 64 bytes). In real systems the network interface hardware generates and checks the FCS, and the operating system rarely exposes it; the example illustrates the structure only. Raw-socket sending additionally requires elevated privileges and OS-specific APIs.

### MAC Address Management in Industrial Practice

- **Uniqueness**: each device needs a unique MAC per interface; multi-port devices with an internal switch (for example, PROFINET devices with two ports) typically use a base MAC for the device plus additional consecutive addresses for each port, used by protocols such as LLDP [Inference: the allocation scheme is vendor-specific].
- **Device replacement**: a replacement device has a different factory MAC address. Systems that identify devices by name (PROFINET) or by IP assigned through a configuration, rather than by MAC, simplify replacement.
- **MAC-based access control**: port security (limiting the learned MACs per port, or binding allowed MACs) and 802.1X (port-based authentication) can restrict access; plain MAC filtering alone is easily bypassed because MAC addresses can be spoofed.
- **Inventory and documentation**: record MAC addresses together with device names, IP addresses, and locations, since MAC addresses appear in switch tables and captures during troubleshooting.
- **Redundancy protocols** (MRP, RSTP, HSR, PRP) rely on MAC-level mechanisms: MRP and RSTP use reserved multicast addresses, and PRP duplicates frames with a redundancy control trailer (RCT) appended to the frame [Inference: confirm frame details in IEC 62439-3].

### Cybersecurity Considerations

- **MAC flooding** (filling the switch's address table with bogus source addresses) can force the switch into flooding behavior, exposing traffic; mitigate with port security limits.
- **MAC spoofing** impersonates another device; it is possible because the source address is a software-settable field.
- **ARP spoofing / poisoning** redirects traffic through an attacker; mitigations include dynamic ARP inspection, static entries for critical devices, and network segmentation.
- **VLAN hopping** via double tagging or switch spoofing can bypass segmentation; disable unused trunking negotiation, set native VLANs to an unused VLAN, and prune allowed VLANs.
- **Broadcast and multicast storms** cause denial of service; apply storm control and IGMP snooping.
- Layer-2 protections complement, but do not replace, IEC 62443 zone and conduit design, authentication, and encrypted protocols at higher layers.

### Design Guidelines

- Use Ethernet II framing with standard 1500-byte MTU on industrial networks unless every device on the path is verified to support otherwise.
- Account for VLAN tags (4 bytes) and any additional headers when checking maximum frame size limits on switches.
- Use VLANs and priority (PCP) consistently across all switches so real-time traffic keeps its priority end to end.
- Limit broadcast domain size; apply storm control and IGMP snooping where multicast is used.
- Configure auto-negotiation consistently (prefer auto on both ends, or fixed on both ends) to avoid duplex mismatch.
- Document MAC, IP, and name assignments; avoid cloning MAC addresses across devices.
- Capture traffic with port mirroring or TAPs during commissioning to verify EtherTypes, VLAN tags, and multicast behavior.
- Budget latency with per-hop store-and-forward delays, especially for long daisy chains of switches in line topologies.
- Use port security and 802.1X where the threat model and device capabilities allow.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Duplex mismatch | CRC errors, collisions, poor throughput | Standardize negotiation settings and verify link status |
| MTU or VLAN-tag size mismatch | Dropped oversize frames, intermittent failures for large payloads | Align MTU settings and allow for tagged frames |
| Duplicate MAC addresses | Intermittent connectivity, MAC flapping | Ensure unique addresses, avoid image cloning of MAC settings |
| Unfiltered multicast | Low-speed ports saturated, devices overloaded | IGMP snooping or multicast filtering |
| Assuming MAC address equals device identity | Spoofing and replacement problems | Use authentication and name-based or certificate-based identity |
| Ignoring minimum frame padding in captures | Confusion over trailing zeros | Use upper-layer length fields to discard padding |
| Relying on the FCS for security | Undetected malicious changes | Use authentication and encryption at higher layers |

### Limitations and Caveats

- Values such as multicast address ranges for industrial protocols, EtherType assignments, and default priorities follow the individual protocol specifications and can change between versions; confirm against the current documents.
- Jumbo frame sizes, cut-through behavior, MAC-table aging defaults, and port-MAC allocation schemes are implementation-specific.
- Behavior of switches and network interface cards (for example, FCS stripping, padding handling, VLAN tag offload) varies by vendor and driver, which affects what a packet capture shows.
- Timing calculations here are idealized and exclude queuing delay, interference from other traffic, and device-internal processing time.

**Key Points (Summary)**

- The Ethernet II frame consists of destination MAC, source MAC, optional 802.1Q tag, EtherType, payload (46 to 1500 bytes), and a CRC-32 FCS, for a 64 to 1518 byte frame (1522 tagged).
- MAC addresses are 48-bit identifiers split into a vendor OUI and a device-specific part, with I/G and U/L flag bits in the first octet; unicast, multicast, and broadcast addresses govern delivery scope.
- Switches learn source MACs, forward by destination MAC, and flood broadcast, multicast (without snooping), and unknown unicast frames.
- Industrial protocols identify themselves through EtherTypes and reserved multicast MAC ranges, and rely on VLAN priority for traffic differentiation.
- Frame overhead, per-hop latency, and link rate determine achievable cycle times; diagnostic counters and packet captures reveal physical and configuration faults.
- Layer-2 security controls (port security, DAI, storm control, VLAN hardening) are essential because MAC addresses and ARP are unauthenticated.

**Conclusion**

The Ethernet frame format and MAC addressing scheme are the common denominator of every industrial Ethernet protocol. Knowing the exact field layout, the meaning of the address bits, the effect of VLAN tags on frame size and priority, and how switches learn and forward frames allows engineers to design deterministic networks, interpret packet captures correctly, troubleshoot physical and configuration errors, and apply effective Layer-2 security measures.

**Related Topics**

- IEEE 802.1Q VLANs, priority, and QoS for industrial traffic
- Time-Sensitive Networking (IEEE 802.1AS, 802.1Qbv, 802.1Qbu)
- ARP, IPv4 addressing, and subnetting in industrial networks
- Spanning Tree (RSTP), MRP, HSR, and PRP redundancy
- IGMP snooping and multicast management
- Packet capture and protocol analysis with Wireshark
- Layer-2 security: port security, 802.1X, dynamic ARP inspection
- PROFINET, EtherCAT, and EtherNet/IP frame structures
## Ethernet Frame Format and EtherTypes


### Introduction and Scope

The **Ethernet frame** is the unit of data exchanged at the Data Link layer of an Ethernet network. Its layout is defined by the MAC sublayer of IEEE 802.3, with the **EtherType** values that identify the payload protocol administered by the IEEE Registration Authority. Because nearly every industrial Ethernet protocol (Modbus TCP, EtherNet/IP, PROFINET, EtherCAT, POWERLINK, SERCOS III, OPC UA, and others) is carried in Ethernet frames, an engineer who can read a frame at the byte level can diagnose faults, size cycle times, configure switches and filters, and verify that a device conforms to its protocol.

This reference covers:

- The complete untagged frame structure, field by field
- Frame size limits and how they are derived
- Distinguishing Ethernet II (DIX) framing from IEEE 802.3 length-based framing with LLC and SNAP
- MAC addressing: unicast, multicast, broadcast, and the local/universal bits
- VLAN tagging (IEEE 802.1Q), stacked tags (802.1ad), and priority code points
- EtherType registry structure and the values most relevant to industrial networks
- The Frame Check Sequence (CRC-32) and error detection
- Frame overhead, efficiency, and cycle-time arithmetic
- Special frame types: PAUSE, LLDP, PTP, and jumbo frames
- Parsing frames in Python and building a Wireshark display-filter toolkit
- Troubleshooting and common pitfalls

Field layouts, EtherType assignments, and reserved multicast addresses are well established, but registry contents grow over time. Details that vary by edition, by implementation, or that could not be confirmed against the current IEEE registry are marked **[Unverified]**. Engineering judgments are marked **[Inference]**. Always confirm against the current edition of IEEE 802.3, IEEE 802.1Q, and the IEEE EtherType registry. Device behavior may vary.

### Frame Structure Overview

An Ethernet frame is a sequence of octets (bytes) transmitted in a defined order. On the wire it is preceded by a preamble and start frame delimiter that are generated and consumed by the PHY/MAC and are not usually shown by capture tools.

```mermaid
flowchart LR
    PRE["Preamble 7 B"] --> SFD["SFD 1 B"]
    SFD --> DA["Destination MAC 6 B"]
    DA --> SA["Source MAC 6 B"]
    SA --> TAG["Optional 802.1Q tag 4 B"]
    TAG --> LT["Length / EtherType 2 B"]
    LT --> PAY["Payload 46-1500 B"]
    PAY --> FCS["FCS 4 B"]
    FCS --> IFG["Inter-frame gap 12 B times"]
```

(svg_diagram) The byte layout below shows the untagged frame and the same frame with an 802.1Q VLAN tag inserted.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 300" width="920" height="300" role="img" aria-label="Ethernet frame layout, untagged and tagged (svg_diagram)">
<title>Ethernet Frame Layout, Untagged and Tagged (svg_diagram)</title>
<text x="460" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Ethernet Frame Layout, Untagged and Tagged (svg_diagram)</text>
<text x="10" y="58" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Untagged (Ethernet II)</text>
<rect x="10" y="68" width="90" height="46" fill="currentColor" fill-opacity="0.06" stroke="currentColor" stroke-dasharray="4 3" />
<text x="55" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Preamble</text>
<text x="55" y="103" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">7 B</text>
<rect x="100" y="68" width="50" height="46" fill="currentColor" fill-opacity="0.06" stroke="currentColor" stroke-dasharray="4 3" />
<text x="125" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">SFD</text>
<text x="125" y="103" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">1 B</text>
<rect x="150" y="68" width="130" height="46" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="215" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Dest MAC</text>
<text x="215" y="103" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">6 B</text>
<rect x="280" y="68" width="130" height="46" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="345" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Source MAC</text>
<text x="345" y="103" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">6 B</text>
<rect x="410" y="68" width="70" height="46" fill="currentColor" fill-opacity="0.3" stroke="currentColor" />
<text x="445" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">EtherType</text>
<text x="445" y="103" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">2 B</text>
<rect x="480" y="68" width="280" height="46" fill="currentColor" fill-opacity="0.12" stroke="currentColor" />
<text x="620" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Payload (46 to 1500 B)</text>
<text x="620" y="103" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">padded if shorter than 46 B</text>
<rect x="760" y="68" width="70" height="46" fill="currentColor" fill-opacity="0.3" stroke="currentColor" />
<text x="795" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">FCS</text>
<text x="795" y="103" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">4 B</text>
<rect x="830" y="68" width="80" height="46" fill="none" stroke="currentColor" stroke-dasharray="2 3" />
<text x="870" y="88" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">IFG</text>
<text x="870" y="103" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">12 B times</text>
<text x="10" y="168" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">With IEEE 802.1Q tag</text>
<rect x="150" y="178" width="130" height="46" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="215" y="198" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Dest MAC</text>
<text x="215" y="213" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">6 B</text>
<rect x="280" y="178" width="130" height="46" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="345" y="198" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Source MAC</text>
<text x="345" y="213" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">6 B</text>
<rect x="410" y="178" width="70" height="46" fill="currentColor" fill-opacity="0.45" stroke="currentColor" />
<text x="445" y="198" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">TPID 0x8100</text>
<text x="445" y="213" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">2 B</text>
<rect x="480" y="178" width="70" height="46" fill="currentColor" fill-opacity="0.45" stroke="currentColor" />
<text x="515" y="198" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">PCP/DEI/VID</text>
<text x="515" y="213" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">2 B</text>
<rect x="550" y="178" width="70" height="46" fill="currentColor" fill-opacity="0.3" stroke="currentColor" />
<text x="585" y="198" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">EtherType</text>
<text x="585" y="213" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">2 B</text>
<rect x="620" y="178" width="210" height="46" fill="currentColor" fill-opacity="0.12" stroke="currentColor" />
<text x="725" y="198" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Payload (42 to 1500 B)</text>
<text x="725" y="213" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">minimum frame still 64 B</text>
<rect x="830" y="178" width="70" height="46" fill="currentColor" fill-opacity="0.3" stroke="currentColor" />
<text x="865" y="198" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">FCS</text>
<text x="865" y="213" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">4 B</text>
<text x="460" y="262" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Dashed boxes are generated by the PHY/MAC and normally hidden from capture tools</text>
<text x="460" y="280" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">The FCS covers destination MAC through payload (including the tag when present)</text>
</svg>

### Field-by-Field Description

| Field | Size (bytes) | Content and Purpose |
| --- | --- | --- |
| Preamble | 7 | Seven octets of `0x55` (`10101010`) that let the receiver's clock recovery lock. Generated by the MAC or PHY. |
| Start Frame Delimiter (SFD) | 1 | `0xD5` (`10101011`). The final two `1` bits mark the start of the frame proper. |
| Destination MAC address | 6 | The receiving station (unicast), a group of stations (multicast), or all stations (broadcast). |
| Source MAC address | 6 | The transmitting station. Always a unicast address. |
| VLAN tag (optional) | 4 | IEEE 802.1Q tag: TPID plus Tag Control Information. |
| Length/Type | 2 | Interpreted as a length (1500 or less) or as an EtherType (1536 or more). |
| Payload (data and pad) | 46 to 1500 | Upper-layer data. If shorter than 46 bytes (42 with a VLAN tag), the MAC adds padding. |
| Frame Check Sequence (FCS) | 4 | CRC-32 computed over destination address through the end of the payload and pad. |
| Inter-Frame Gap (IFG) | 12 byte times | Idle time between frames. Not part of the frame. |

#### Bit and Byte Ordering

- Bytes are transmitted in order from the destination address onward.
- Within each byte, the **least significant bit is transmitted first** (LSB-first). This matters for the individual/group bit of the destination address (the least significant bit of the first octet), which a receiver can inspect early.
- Multi-byte header fields such as the EtherType and VLAN tag are shown and interpreted in **network byte order** (big-endian, most significant byte first).
- The FCS is transmitted in a bit-ordered way that differs from the intuitive byte order. Software that computes it usually relies on library routines or the NIC hardware instead.

### Frame Size Limits

| Quantity | Value | Notes |
| --- | --- | --- |
| Minimum frame size | 64 bytes | Destination address through FCS inclusive. |
| Maximum untagged frame size | 1518 bytes | 14-byte header + 1500-byte payload + 4-byte FCS. |
| Maximum tagged frame size | 1522 bytes | One 802.1Q tag adds 4 bytes (extended by the 802.3ac amendment). |
| Maximum payload (MTU) | 1500 bytes | The standard Ethernet MTU. |
| Minimum payload | 46 bytes (untagged), 42 (tagged) | Shorter data is padded. |
| Envelope size | 2000 bytes | Later amendments allow a larger frame envelope for protocol-added headers **[Unverified: exact amendment and wording]**. |
| Jumbo frames | Commonly up to about 9000 bytes | Not part of IEEE 802.3. Support varies by device and must be enabled consistently end to end. |

The 64-byte minimum arises from half-duplex collision detection. A sender must still be transmitting when a collision signal returns from the far end of the maximum-diameter collision domain. At 10 and 100 Mb/s the slot time is 512 bit times, which is 64 bytes:

$$\frac{512\ \text{bits}}{8\ \text{bits/byte}} = 64\ \text{bytes}$$

Full-duplex switched links do not suffer collisions, but the minimum frame size is retained so that frames remain interoperable across half-duplex and full-duplex segments. Frames shorter than 64 bytes seen on a wire are called **runts** and are normally the result of collisions or faults.

### Ethernet II versus IEEE 802.3 Framing

Two historical frame formats share the same physical layout. The 2-byte field after the source address is interpreted differently:

| Value in field | Interpretation | Format |
| --- | --- | --- |
| 1500 (`0x05DC`) or less | **Length** of the payload in bytes | IEEE 802.3 with LLC (and optionally SNAP) |
| 1536 (`0x0600`) or more | **EtherType** identifying the payload protocol | Ethernet II (DIX) |
| 1501 to 1535 | Undefined and not used | Invalid |

Because modern IP-based and industrial protocols use EtherTypes directly, **Ethernet II framing is by far the most common**. IEEE 802.3 length-based framing remains in use for a few protocols, such as the spanning tree BPDUs that bridges exchange.

```mermaid
flowchart TD
    A["Read 2-byte Length/Type field"] --> B{"Value >= 0x0600 (1536)?"}
    B -- "Yes" --> C["Ethernet II: field is the EtherType"]
    C --> C1["Dispatch payload to protocol, e.g. 0x0800 IPv4"]
    B -- "No" --> D{"Value <= 0x05DC (1500)?"}
    D -- "Yes" --> E["IEEE 802.3: field is payload length"]
    E --> F["Parse LLC header (DSAP, SSAP, Control)"]
    F --> G{"DSAP and SSAP both 0xAA?"}
    G -- "Yes" --> H["SNAP header: OUI 3 B + Protocol ID 2 B"]
    G -- "No" --> I["Dispatch by SAP, e.g. 0x42 for spanning tree"]
    D -- "No" --> J["Invalid value, discard"]
```

#### LLC and SNAP

When the field is a length, the first bytes of the payload carry an **IEEE 802.2 LLC header**:

| LLC Field | Size | Description |
| --- | --- | --- |
| DSAP | 1 | Destination Service Access Point |
| SSAP | 1 | Source Service Access Point |
| Control | 1 or 2 | Frame type (unnumbered frames use 1 byte) |

If DSAP and SSAP are both `0xAA` and control is `0x03`, a **SNAP** (Subnetwork Access Protocol) header follows: a 3-byte Organizationally Unique Identifier (OUI) and a 2-byte protocol ID. With the OUI `00-00-00`, the protocol ID is an EtherType, which lets EtherType-identified protocols be carried over LLC.

Spanning tree BPDUs typically use LLC with DSAP and SSAP set to `0x42`. Some industrial and legacy protocols (including parts of Cisco CDP and some bridging protocols) rely on SNAP **[Unverified: per implementation]**.

### MAC Addressing

A MAC address is 48 bits (6 bytes) and is written as six hexadecimal byte pairs, for example `00-1B-1B-12-34-56` or `00:1b:1b:12:34:56`.

#### Structure

| Bits | Name | Meaning |
| --- | --- | --- |
| First octet, bit 0 (LSB) | **I/G** (Individual/Group) | 0 = unicast (individual), 1 = group (multicast or broadcast) |
| First octet, bit 1 | **U/L** (Universal/Local) | 0 = universally administered (assigned by the manufacturer), 1 = locally administered |
| Bytes 0 to 2 (excluding the two flag bits) | OUI (Organizationally Unique Identifier) | Identifies the vendor, assigned by the IEEE Registration Authority |
| Bytes 3 to 5 | NIC-specific part | Assigned by the vendor for each device |

The first-octet decoding is useful in the field. For example, in `01-80-C2-00-00-0E`, the first octet `0x01` has the I/G bit set, so it is a multicast address. In `02-00-00-00-00-01`, the first octet `0x02` has the U/L bit set, so it is a locally administered unicast address.

```python
def classify_mac(mac: str) -> dict:
    """Return the key attributes of a MAC address string."""
    octets = [int(x, 16) for x in mac.replace("-", ":").split(":")]
    if len(octets) != 6:
        raise ValueError("MAC address must have six octets")
    first = octets[0]
    broadcast = all(o == 0xFF for o in octets)
    return {
        "address": ":".join(f"{o:02x}" for o in octets),
        "group (multicast/broadcast)": bool(first & 0x01),
        "locally administered": bool(first & 0x02),
        "broadcast": broadcast,
        "OUI": "-".join(f"{o:02X}" for o in octets[:3]),
    }

for m in ("00-1B-1B-12-34-56", "01-80-C2-00-00-0E", "02:00:00:00:00:01", "ff:ff:ff:ff:ff:ff"):
    print(classify_mac(m))
```

**Output**



```
{'address': '00:1b:1b:12:34:56', 'group (multicast/broadcast)': False, 'locally administered': False, 'broadcast': False, 'OUI': '00-1B-1B'}
{'address': '01:80:c2:00:00:0e', 'group (multicast/broadcast)': True, 'locally administered': False, 'broadcast': False, 'OUI': '01-80-C2'}
{'address': '02:00:00:00:00:01', 'group (multicast/broadcast)': False, 'locally administered': True, 'broadcast': False, 'OUI': '02-00-00'}
{'address': 'ff:ff:ff:ff:ff:ff', 'group (multicast/broadcast)': True, 'locally administered': False, 'broadcast': True, 'OUI': 'FF-FF-FF'}
```

#### Address Types

| Type | Example | Behavior |
| --- | --- | --- |
| Unicast | `00:1b:1b:12:34:56` | Delivered to one station. Switches forward using the MAC address table. |
| Broadcast | `ff:ff:ff:ff:ff:ff` | Delivered to every station in the broadcast domain (for example ARP requests). |
| Multicast | `01:00:5e:xx:xx:xx` | Delivered to a group. IPv4 multicast maps into the `01:00:5e` range. |

An IPv4 multicast group maps to a MAC address by placing the low 23 bits of the IP address into the low 23 bits of `01:00:5e:00:00:00`. This mapping is **many-to-one** because 28 significant bits of the group address are squeezed into 23:

$$2^{28 - 23} = 32\ \text{IP groups per MAC address}$$

Industrial protocols that use multicast for implicit I/O (EtherNet/IP and some PROFINET traffic) therefore need IGMP snooping or multicast filtering on switches to avoid flooding.

#### Reserved Multicast Addresses in the 802.1 Range

Addresses starting `01-80-C2-00-00-0x` are link-local and are **not forwarded by compliant bridges**:

| Address | Typical Use |
| --- | --- |
| `01-80-C2-00-00-00` | Spanning tree (bridge group address) |
| `01-80-C2-00-00-01` | MAC Control PAUSE frames |
| `01-80-C2-00-00-02` | Slow protocols (LACP, OAM) |
| `01-80-C2-00-00-03` | 802.1X port authentication (PAE group address) |
| `01-80-C2-00-00-0E` | LLDP (nearest-bridge group address) and 802.1AS gPTP |

Industrial protocols use their own reserved multicast addresses for discovery and real-time functions. Examples include the PROFINET DCP and RT-class multicast addresses in the `01-0E-CF-00-00-xx` range and the PTP multicast address `01-1B-19-00-00-00` for layer-2 transport **[Unverified: confirm the exact addresses used by each profile and release]**.

### VLAN Tagging (IEEE 802.1Q)

A VLAN-tagged frame carries a 4-byte tag inserted between the source address and the original Length/Type field. The tag contains:

| Field | Size | Description |
| --- | --- | --- |
| TPID (Tag Protocol Identifier) | 16 bits | `0x8100`, which takes the place of the EtherType position and signals that a tag follows. |
| PCP (Priority Code Point) | 3 bits | Class of service, values 0 to 7 (IEEE 802.1p). |
| DEI (Drop Eligible Indicator) | 1 bit | Marks frames that may be dropped first during congestion (formerly CFI). |
| VID (VLAN Identifier) | 12 bits | VLAN number, 0 to 4095. |

Special VID values: 0 means a **priority-tagged** frame with no VLAN membership, 1 is commonly the default VLAN, and 4095 is reserved. Usable VLAN IDs are therefore 1 to 4094 (4094 identifiers).

$$\text{Tag Control Information} = (\text{PCP} \ll 13)\ |\ (\text{DEI} \ll 12)\ |\ \text{VID}$$

For example, PCP 6, DEI 0, VID 100 gives $(6 \ll 13) | 100 = 0xC064$.

#### Priority Code Point Usage

The eight PCP values are used by industrial switches to classify frames into output queues. IEEE 802.1Q recommends a default traffic-class mapping that depends on the number of available queues **[Unverified: the recommended table and its numbering of "best effort" versus "background"]**. A common practice in industrial networks is:

| PCP | Typical Use in Industrial Practice **[Inference]** |
| --- | --- |
| 7 | Network control, critical alarms |
| 6 | Real-time cyclic traffic (for example PROFINET RT, with PCP 6 often cited) |
| 5 | Isochronous or high-priority real-time data |
| 4 | Video, other time-sensitive traffic |
| 3 | Important or high-priority acyclic data |
| 2 | Excellent-effort traffic |
| 1, 0 | Background and best-effort traffic |

The exact mapping is a local policy. Consistency across all switches and end devices on the path is more important than the particular values, so document the mapping and verify it on every device.

#### Stacked Tags (IEEE 802.1ad, Q-in-Q)

Service providers and some large plants add a second tag so that a customer's VLANs can be carried inside a provider VLAN. The outer tag uses TPID `0x88A8` (S-VLAN) and the inner uses `0x8100` (C-VLAN). Some legacy equipment uses `0x9100` for the outer tag **[Unverified: non-standard]**. Each tag adds 4 bytes, so double-tagged frames reach 1526 bytes.

### The EtherType Field

#### Registry Structure

EtherType values are assigned by the **IEEE Registration Authority**. The registry is public, and a vendor can obtain a value for a new protocol. The numeric ranges follow a pattern:

| Range | Meaning |
| --- | --- |
| `0x0000` to `0x05DC` | Not EtherTypes; interpreted as a payload length |
| `0x0600` and above | Valid EtherType values |
| `0x0800` to `0x08FF` | Historically assigned to IP-family protocols |
| `0x8000` to `0x8FFF` and above | Many later assignments, including most industrial protocols |
| `0x88B5`, `0x88B6` | Reserved for local experimental use, never for a production product |
| `0xFFFF` | Reserved |

The experimental values are valuable in research and prototyping because they cannot collide with registered protocols.

#### Common EtherTypes

| EtherType | Protocol | Notes |
| --- | --- | --- |
| `0x0800` | IPv4 | Carries the large majority of industrial and enterprise traffic. |
| `0x0806` | ARP | Resolves IPv4 addresses to MAC addresses. |
| `0x8035` | RARP | Reverse ARP, now historical. |
| `0x86DD` | IPv6 | Includes Neighbor Discovery over ICMPv6. |
| `0x8100` | IEEE 802.1Q | Customer VLAN tag (TPID). |
| `0x88A8` | IEEE 802.1ad | Service VLAN tag (Q-in-Q). |
| `0x8808` | MAC Control | PAUSE (802.3x) and priority flow control (802.1Qbb). |
| `0x8809` | Slow Protocols | LACP and OAM. |
| `0x888E` | IEEE 802.1X (EAPOL) | Port-based authentication. |
| `0x88CC` | LLDP | Link Layer Discovery Protocol. |
| `0x88E5` | MACsec | IEEE 802.1AE link-layer encryption. |
| `0x88F7` | PTP | IEEE 1588 over layer-2 Ethernet. |
| `0x88F5` | MVRP | Multiple VLAN Registration Protocol (802.1ak). |
| `0x8847` | MPLS unicast | Mainly service-provider networks. |
| `0x8892` | PROFINET | PROFINET real-time and DCP frames. |
| `0x8893` | PROFINET | Also assigned in the PROFINET family **[Unverified: usage]**. |
| `0x88A4` | EtherCAT | Standard EtherCAT frames. |
| `0x88AB` | Ethernet POWERLINK | Master-managed real-time Ethernet. |
| `0x88CD` | SERCOS III | Cyclic motion-control telegrams. |
| `0x8100` | VLAN | Repeated here as the first lookup in any tagged frame. |
| `0x22F0` | IEEE 1722 (AVTP) | Audio/video transport; also used for time-sensitive streams. |
| `0x22EA` | SRP (Stream Reservation Protocol) | IEEE 802.1Qat reservation. |
| `0x891D` | TTEthernet | Time-Triggered Ethernet. |
| `0x88FB` | PRP supervision | IEC 62439-3 Parallel Redundancy Protocol **[Unverified: confirm usage]**. |
| `0x892F` | HSR | High-availability Seamless Redundancy tag. |
| `0x8902` | CFM (Connectivity Fault Management) | IEEE 802.1ag, ITU-T Y.1731. |
| `0x9000` | Ethernet Configuration Testing Protocol | Loopback test frames. |

Multiple EtherTypes appear in some product families (for example, PROFINET uses `0x8892` for its main real-time and discovery frames). Consult each protocol's specification for any additional assignments it uses.

#### EtherType Dispatch

A host or switch looks at the EtherType, which may be the field right after the source address or the one after a VLAN tag, to pick the correct handler.

```mermaid
flowchart TD
    A["Frame received, FCS valid"] --> B["Read bytes 12-13"]
    B --> C{"Equals 0x8100 or 0x88A8?"}
    C -- "Yes" --> D["Read 4-byte tag, then EtherType at bytes 16-17"]
    C -- "No" --> E["EtherType is at bytes 12-13"]
    D --> F{"EtherType"}
    E --> F
    F -- "0x0800" --> G["IPv4 stack"]
    F -- "0x0806" --> H["ARP"]
    F -- "0x86DD" --> I["IPv6 stack"]
    F -- "0x8892" --> J["PROFINET RT / DCP"]
    F -- "0x88A4" --> K["EtherCAT slave controller"]
    F -- "0x88CC" --> L["LLDP"]
    F -- "0x88F7" --> M["PTP"]
    F -- "other" --> N["Discard or pass to raw-socket handler"]
```

### Worked Example: Decoding a Frame

The following is a hypothetical ARP request on an untagged link, shown in hexadecimal. The addresses are illustrative.

**Example**



```
ff ff ff ff ff ff   00 1b 1b 12 34 56   08 06
00 01 08 00 06 04 00 01   00 1b 1b 12 34 56   c0 a8 00 0a
00 00 00 00 00 00   c0 a8 00 14
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00   (padding)
xx xx xx xx   (FCS)
```

| Offset | Bytes | Meaning |
| --- | --- | --- |
| 0 to 5 | `ff ff ff ff ff ff` | Destination: broadcast |
| 6 to 11 | `00 1b 1b 12 34 56` | Source MAC |
| 12 to 13 | `08 06` | EtherType = ARP |
| 14 to 15 | `00 01` | ARP hardware type: Ethernet |
| 16 to 17 | `08 00` | ARP protocol type: IPv4 |
| 18 | `06` | Hardware address length: 6 |
| 19 | `04` | Protocol address length: 4 |
| 20 to 21 | `00 01` | Operation: request |
| 22 to 27 | `00 1b 1b 12 34 56` | Sender MAC |
| 28 to 31 | `c0 a8 00 0a` | Sender IP: 192.168.0.10 |
| 32 to 37 | `00 00 00 00 00 00` | Target MAC (unknown) |
| 38 to 41 | `c0 a8 00 14` | Target IP: 192.168.0.20 |

The ARP message itself is 28 bytes. The 14-byte header plus 28-byte message equals 42 bytes, so 18 bytes of zero padding are added to reach the 46-byte minimum payload (the padding is the filler shown above), and the 4-byte FCS then gives the 64-byte minimum frame.

$$14 + 46 + 4 = 64\ \text{bytes}$$

### Frame Check Sequence (CRC-32)

The FCS is a 32-bit cyclic redundancy check over the destination address, source address, (tag,) Length/Type, and payload/pad. It detects transmission errors. Receivers compute the CRC over the received frame and discard any frame that does not match.

The generator polynomial is:

$$G(x) = x^{32}+x^{26}+x^{23}+x^{22}+x^{16}+x^{12}+x^{11}+x^{10}+x^{8}+x^{7}+x^{5}+x^{4}+x^{2}+x+1$$

which is represented as `0x04C11DB7` in the normal bit order.

The implementation details that make hand-coded checks error-prone:

- The register is initialized to all ones (`0xFFFFFFFF`).
- Bits are processed LSB-first for each byte (the reflected form, polynomial `0xEDB88320`).
- The final value is complemented (XORed with `0xFFFFFFFF`).
- The 4 FCS bytes are appended in little-endian order of the CRC value as computed by the reflected algorithm.

Python's `zlib.crc32` computes this same CRC-32. Many capture tools do not show the FCS because the NIC strips it, so a capture file normally has no FCS unless the capture hardware preserves it.

```python
import zlib
import struct

def ethernet_fcs(frame_without_fcs: bytes) -> bytes:
    """Compute the 4-byte Ethernet FCS (little-endian wire order)."""
    crc = zlib.crc32(frame_without_fcs) & 0xFFFFFFFF
    return struct.pack("<I", crc)

def pad_to_minimum(frame_without_fcs: bytes) -> bytes:
    """Pad so that frame + 4-byte FCS reaches the 64-byte minimum."""
    min_without_fcs = 60
    if len(frame_without_fcs) < min_without_fcs:
        frame_without_fcs += bytes(min_without_fcs - len(frame_without_fcs))
    return frame_without_fcs

def build_frame(dst: str, src: str, ethertype: int, payload: bytes,
                vlan: tuple | None = None) -> bytes:
    """Build a full frame with padding and FCS. vlan = (pcp, dei, vid)."""
    d = bytes(int(x, 16) for x in dst.split(":"))
    s = bytes(int(x, 16) for x in src.split(":"))
    header = d + s
    if vlan:
        pcp, dei, vid = vlan
        tci = (pcp << 13) | (dei << 12) | (vid & 0x0FFF)
        header += struct.pack(">HH", 0x8100, tci)
    header += struct.pack(">H", ethertype)
    body = pad_to_minimum(header + payload)
    return body + ethernet_fcs(body)

frame = build_frame("ff:ff:ff:ff:ff:ff", "00:1b:1b:12:34:56",
                    0x88B5, b"HELLO", vlan=(6, 0, 100))
print(len(frame), frame.hex(" "))
```

**Output**



```
64 ff ff ff ff ff ff 00 1b 1b 12 34 56 81 00 c0 64 88 b5 48 45 4c 4c 4f 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 <FCS 4 bytes>
```

The last four bytes are the FCS value, which is deterministic for the given content but is shown here only symbolically. The frame uses the local-experimental EtherType `0x88B5`, so it does not collide with any registered protocol. The total length is 64 bytes, which confirms that padding brought the frame to the minimum size.

### Parsing Frames in Python

The following parser reads a captured frame (without preamble and FCS), handles up to two VLAN tags, and distinguishes Ethernet II from 802.3/LLC.

```python
import struct

ETHERTYPES = {
    0x0800: "IPv4", 0x0806: "ARP", 0x86DD: "IPv6",
    0x8100: "802.1Q VLAN", 0x88A8: "802.1ad S-VLAN",
    0x8808: "MAC Control", 0x8809: "Slow Protocols",
    0x888E: "802.1X EAPOL", 0x88CC: "LLDP", 0x88F7: "PTP",
    0x8892: "PROFINET", 0x88A4: "EtherCAT",
    0x88AB: "POWERLINK", 0x88CD: "SERCOS III",
    0x88E5: "MACsec", 0x892F: "HSR",
}

def mac(b: bytes) -> str:
    return ":".join(f"{x:02x}" for x in b)

def parse_frame(data: bytes) -> dict:
    if len(data) < 14:
        raise ValueError("Frame shorter than the 14-byte header")
    result = {"dst": mac(data[0:6]), "src": mac(data[6:12]), "tags": []}
    result["dst_is_group"] = bool(data[0] & 0x01)
    offset = 12
    typ = struct.unpack(">H", data[offset:offset + 2])[0]
    while typ in (0x8100, 0x88A8) and len(data) >= offset + 6:
        tci = struct.unpack(">H", data[offset + 2:offset + 4])[0]
        result["tags"].append({
            "tpid": hex(typ), "pcp": tci >> 13,
            "dei": (tci >> 12) & 1, "vid": tci & 0x0FFF,
        })
        offset += 4
        typ = struct.unpack(">H", data[offset:offset + 2])[0]
    payload = data[offset + 2:]
    if typ >= 0x0600:
        result["format"] = "Ethernet II"
        result["ethertype"] = f"0x{typ:04x} ({ETHERTYPES.get(typ, 'unknown')})"
        result["payload_len"] = len(payload)
    elif typ <= 1500:
        result["format"] = "IEEE 802.3 with LLC"
        result["length_field"] = typ
        if len(payload) >= 3:
            dsap, ssap, ctrl = payload[0], payload[1], payload[2]
            result["llc"] = {"dsap": hex(dsap), "ssap": hex(ssap), "control": hex(ctrl)}
            if dsap == 0xAA and ssap == 0xAA and len(payload) >= 8:
                oui = payload[3:6].hex("-")
                pid = struct.unpack(">H", payload[6:8])[0]
                result["snap"] = {"oui": oui, "protocol_id": hex(pid)}
    else:
        result["format"] = "Invalid length/type value"
    return result

sample = bytes.fromhex(
    "ffffffffffff 001b1b123456 8100 c064 88b5".replace(" ", "")
) + b"HELLO" + bytes(37)
print(parse_frame(sample))
```

**Output**



```
{'dst': 'ff:ff:ff:ff:ff:ff', 'src': '00:1b:1b:12:34:56', 'tags': [{'tpid': '0x8100', 'pcp': 6, 'dei': 0, 'vid': 100}], 'dst_is_group': True, 'format': 'Ethernet II', 'ethertype': '0x88b5 (unknown)', 'payload_len': 42}
```

The payload length is 42 because the tagged frame's minimum payload is 42 bytes before the FCS. The EtherType `0x88B5` is reserved for local experiments and so appears as unknown.

### Frame Overhead and Efficiency

Every frame carries fixed overhead that reduces usable payload throughput. The on-wire cost of a frame is its size plus the preamble, SFD, and inter-frame gap:

$$L_{wire} = \max(P + H + 4,\ 64) + 20$$

where $P$ is the payload in bytes, $H$ is the header length (14 bytes untagged, 18 tagged), 4 is the FCS, and 20 covers preamble, SFD, and inter-frame gap (7 + 1 + 12). Efficiency and frame rate are:

$$\eta = \frac{P}{L_{wire}} \qquad f_{max} = \frac{R}{8\,L_{wire}} \qquad t_{frame} = \frac{8\,L_{wire}}{R}$$

where $R$ is the line rate in bit/s. The table below shows the result for typical payload sizes at 100 Mb/s (untagged):

| Payload (B) | Wire size (B) | Efficiency | Max frame rate (frames/s) | Frame time (µs) |
| --- | --- | --- | --- | --- |
| 46 (minimum) | 84 | 54.8 % | 148,810 | 6.72 |
| 100 | 138 | 72.5 % | 90,580 | 11.04 |
| 512 | 550 | 93.1 % | 22,727 | 44.00 |
| 1500 (maximum) | 1538 | 97.5 % | 8,127 | 123.04 |

Even the ideal case never reaches 100 %, and the common case in industrial control (small cyclic frames) is dominated by overhead. A device network that exchanges 60-byte payloads can only use about two-thirds of the nominal rate for payload.

**Example**

A PROFINET-style cycle in which a controller sends one 60-byte-payload frame to each of 32 devices every 2 ms, over a 100 Mb/s full-duplex link. Using the formulas above, each frame has a wire size of $60 + 14 + 4 + 20 = 98$ bytes (the 78-byte frame is above the 64-byte minimum, so no padding applies).

- Frame time: $t_{frame} = 8 \times 98 / 100\text{e}6 = 7.84\ \mu s$
- Time per cycle for the controller's transmissions: $32 \times 7.84\ \mu s = 250.88\ \mu s$

**Output**

$$U = \frac{250.88\ \mu s}{2000\ \mu s} \approx 12.5\ \%$$

A 100 Mb/s controller port is therefore about 12.5 % utilized by cyclic output traffic in one direction. The incoming traffic from the devices uses the other direction of the full-duplex link in the same way. Adding a 4-byte VLAN tag increases each wire size to 102 bytes and the utilization to about 13.1 %.

### Special Frame Types

#### MAC Control and PAUSE (EtherType `0x8808`)

A PAUSE frame asks the link partner to stop transmitting for a number of quanta (each quantum is 512 bit times):

| Field | Value |
| --- | --- |
| Destination | `01-80-C2-00-00-01` |
| EtherType | `0x8808` |
| Opcode | `0x0001` (PAUSE) |
| Pause time | 16-bit number of quanta |
| Padding | Filler to reach the 64-byte minimum |

Priority-based flow control (802.1Qbb) uses opcode `0x0101` and a per-priority enable vector. Because PAUSE stops all traffic on a port, it can add unpredictable latency to real-time frames, and many industrial designs disable it on control ports **[Inference]**.

#### LLDP (EtherType `0x88CC`)

The Link Layer Discovery Protocol sends periodic frames, by default to `01-80-C2-00-00-0E`, that advertise identity and capabilities as a series of TLVs (type-length-value fields). Mandatory TLVs are Chassis ID, Port ID, and TTL, and optional ones include port description, system name, and capabilities. Industrial profiles such as PROFINET use LLDP for neighbor detection and topology discovery. Each TLV has a 7-bit type and a 9-bit length packed into 2 bytes:

$$\text{TLV header} = (\text{type} \ll 9)\ |\ \text{length}$$

#### PTP over Ethernet (EtherType `0x88F7`)

IEEE 1588 and its IEEE 802.1AS profile can exchange timing messages directly in Ethernet frames. The standard multicast destinations are `01-1B-19-00-00-00` (the general PTP address) and `01-80-C2-00-00-0E` (the peer-delay and gPTP address). Hardware timestamping at the PHY or MAC (supported by IEEE 802.3bf timestamping interfaces) makes the delay deterministic enough for sub-microsecond synchronization.

#### EtherCAT (EtherType `0x88A4`)

An EtherCAT frame has a 2-byte EtherCAT header (length plus type) followed by one or more datagrams. Each slave reads and writes its portion "on the fly" as the frame passes through, which is why the same standard frame can be used by many devices. Because modifications happen in hardware while the frame is in flight, the FCS is recalculated by each slave rather than regenerated by a software stack.

#### Jumbo Frames

Jumbo frames use payloads larger than 1500 bytes (commonly up to 9000). They lower per-byte overhead on bulk transfers but are not part of IEEE 802.3, are not typical for field devices, and require every device in the path to support the same size. A mismatch silently drops large frames, causing symptoms that look like a path MTU problem.

### Frame Handling in Switches

```mermaid
sequenceDiagram
    participant H1 as Host A
    participant SW as Switch
    participant H2 as Host B
    H1->>SW: Frame (dst = Host B, src = Host A)
    SW->>SW: Verify FCS, learn src MAC on ingress port
    SW->>SW: Look up dst MAC in address table
    alt Destination known
        SW->>H2: Forward on the single egress port
    else Destination unknown or broadcast
        SW->>H2: Flood on all ports in the VLAN except ingress
    end
    SW->>SW: Classify by PCP into an egress queue
```

A learning bridge reads the source address of each frame to associate it with the arrival port, and it uses the destination address to choose an egress port. Frames with a destination that is unknown, broadcast, or an unfiltered multicast are flooded to all other ports in the VLAN. Switches may operate as **store-and-forward** (receive the entire frame, verify the FCS, then forward) or **cut-through** (begin forwarding after reading the destination address). Store-and-forward adds a delay of at least one frame time per hop, which for a maximum-size 1518-byte frame at 100 Mb/s is approximately:

$$t_{S\&F} \approx \frac{8 \times 1518}{100\text{e}6} \approx 121\ \mu s$$

Cut-through switches reduce this latency but can propagate corrupt frames, because the FCS is checked only after forwarding has begun **[Inference: behavior varies by product]**.

### Wireshark Display Filters

Common filters for working with industrial frames:

| Goal | Display filter |
| --- | --- |
| Only PROFINET real-time frames | `eth.type == 0x8892` |
| Only EtherCAT frames | `eth.type == 0x88a4` |
| LLDP neighbor traffic | `eth.type == 0x88cc` |
| PTP over layer 2 | `eth.type == 0x88f7` |
| VLAN-tagged frames | `vlan` |
| A specific VLAN ID | `vlan.id == 100` |
| Frames with priority 6 | `vlan.priority == 6` |
| Broadcast frames | `eth.dst == ff:ff:ff:ff:ff:ff` |
| Any multicast | `eth.dst[0] & 1` |
| Frames from one device | `eth.src == 00:1b:1b:12:34:56` |
| Bad checksums (when FCS is captured) | `eth.fcs.status == "Bad"` |
| Short frames (possible runts) | `frame.len < 60` |
| Exclude IP traffic to focus on layer 2 | `!ip && !ipv6` |

Filter field names are stable across recent Wireshark releases but may change between versions **[Unverified: check against the installed version]**. Most capture hardware strips the FCS before passing a frame to the capture library, so FCS-based filters work only with specific capture adapters or taps.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Large frames dropped, small frames pass | MTU mismatch (jumbo enabled on one side, or a VLAN tag pushes a full-size frame over the limit) | Compare MTU on all devices in the path, and test with fixed-size pings using the "don't fragment" flag. |
| Frames below 64 bytes in a capture | Capture artifact (the NIC strips padding or FCS) or real runts from collisions | Check whether the capturing NIC offloads padding, and look at collision counters. |
| FCS or CRC error counters rising | Bad cable, EMI, duplex mismatch, failing transceiver | Inspect cabling and shield bonding, verify duplex settings, replace suspect components. |
| Devices on a VLAN cannot communicate | Tag mismatch, trunk misconfiguration, native VLAN mismatch | Verify tagging on each port, and capture on both sides of the switch. |
| Real-time frames delayed under load | PCP not honored, wrong queue mapping, PAUSE or EEE enabled | Verify the PCP-to-queue map on every switch and review flow control settings. |
| Industrial protocol frames not forwarded | Switch or firewall filtering unknown EtherTypes, or a reserved multicast address blocked | Check EtherType and multicast filters, and the switch's ability to pass layer-2 protocols. |
| Excessive broadcast traffic | Loop, misbehaving device, or no multicast filtering | Check spanning tree state, then enable IGMP snooping and storm control. |
| A device ignores a valid frame | Destination MAC filter in the NIC does not include the multicast group | Configure the NIC's multicast filter or promiscuous mode for diagnosis. |
| Unexpected EtherType in capture | Vendor-specific or experimental protocol, or tag misinterpretation | Look up the value in the IEEE registry and check for stacked VLAN tags. |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Confusing Length with EtherType | Parser misreads the payload and mishandles LLC frames | Use the threshold `0x0600` and handle both forms. |
| Forgetting the VLAN tag when computing offsets | Payload fields read at the wrong position | Check for `0x8100` or `0x88A8` before reading the EtherType. |
| Assuming the FCS is present in captures | Tools show no FCS and checks fail | Know whether the capture adapter preserves the FCS. |
| Assuming 1500-byte payload always fits | Tagging, tunneling, or encapsulation exceeds the MTU | Account for tag and tunnel header overhead in design. |
| Building raw frames with an unregistered EtherType | Collision with a real protocol | Use `0x88B5` or `0x88B6` for experiments, and register a value for products. |
| Treating nominal link rate as payload rate | Capacity plans that overestimate usable bandwidth | Use the per-frame overhead formula and frame rates. |
| Inconsistent PCP mapping across switches | Real-time traffic loses priority mid-path | Standardize and document the mapping. |
| Ignoring reserved multicast addresses | Link-local protocols (LLDP, STP) leak or get blocked unexpectedly | Know the `01-80-C2-00-00-0x` range behavior of each device. |
| Using byte-order mistakes in hand-built frames | Wrong EtherType or tag values on the wire | Use big-endian packing for all header fields. |

**Key Points**

- An untagged Ethernet frame has a 14-byte header (destination, source, Length/Type), a 46 to 1500 byte payload, and a 4-byte FCS, for a frame size of 64 to 1518 bytes. The preamble, SFD, and 12-byte inter-frame gap add 20 bytes of on-wire overhead.
- A Length/Type value of `0x0600` or more is an EtherType (Ethernet II), and a value of 1500 or less is a payload length that is followed by LLC (and possibly SNAP).
- MAC addresses are 48 bits. The first-octet low-order bit marks group addresses, and the next bit marks locally administered addresses. Reserved `01-80-C2-00-00-0x` addresses are link-local and are not forwarded by compliant bridges.
- An IEEE 802.1Q tag adds 4 bytes (TPID `0x8100`, 3-bit PCP, 1-bit DEI, 12-bit VID), raising the maximum frame to 1522 bytes. Stacked tags use TPID `0x88A8` for the outer tag.
- EtherTypes are administered by the IEEE Registration Authority. Industrial examples include `0x8892` (PROFINET), `0x88A4` (EtherCAT), `0x88AB` (POWERLINK), `0x88CD` (SERCOS III), `0x88F7` (PTP), `0x88CC` (LLDP), and `0x8808` (MAC Control). `0x88B5` and `0x88B6` are reserved for local experiments.
- The FCS is a CRC-32 over the destination address through the payload and pad, and receivers discard frames that fail it.
- Small cyclic frames make efficiency far lower than the nominal link rate, so capacity must be planned in frames per second and cycle utilization.
- Many industrial faults trace back to frame-level issues such as MTU mismatches, tag errors, PCP mapping, and filtered EtherTypes, all of which are visible in a capture.

**Conclusion**

The Ethernet frame is the common container under every industrial Ethernet protocol, and the fields that surround the payload (addresses, tag, EtherType, and FCS) determine how switches forward it, how stacks demultiplex it, and how much network capacity it consumes. Reading frames at the byte level, knowing the dispatch rules for Length and EtherType values, understanding VLAN tags and priority, and calculating per-frame overhead give an engineer the tools to design cycle times, configure switch policy, and diagnose faults in real networks. Because EtherType assignments, reserved addresses, and product behavior change over time and differ across vendors, always verify details against the current IEEE standards and registry, and against the documentation of the specific devices in use.

**Related Topics**

- IEEE 802.3 standard family overview and PHY layer architecture
- MAC addressing, OUI lookup, and address management in plants
- IEEE 802.1Q VLANs, trunking, and inter-VLAN routing
- IEEE 802.1p priority classification and QoS design
- LLDP and topology discovery in PROFINET and other industrial profiles
- IP encapsulation: IPv4, IPv6, UDP, and TCP headers over Ethernet
- Multicast, IGMP snooping, and layer-2 multicast filtering
- Time-Sensitive Networking (802.1AS, Qbv, Qbu, CB)
- Ethernet FCS, CRC theory, and error detection
- Ethernet switching: store-and-forward and cut-through latency
- Layer-2 redundancy protocols (RSTP, MRP, PRP, HSR)
- Protocol analysis with Wireshark and layer-2 capture hardware
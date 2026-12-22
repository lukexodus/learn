## MAC Addressing and OUIs

### Overview

A **Media Access Control (MAC) address** is the 48-bit Layer 2 identifier that Ethernet uses to deliver frames between devices on the same broadcast domain. In IEEE terminology the format is **EUI-48** (Extended Unique Identifier, 48 bits). The older term "MAC-48" is deprecated in IEEE usage.

An **Organizationally Unique Identifier (OUI)** is a 24-bit value assigned by the **IEEE Registration Authority (RA)**. It forms the upper half of a globally unique MAC address and identifies the organization that assigned the address, usually the manufacturer.

In industrial networks, MAC addresses matter beyond basic switching:

- Real-time protocols such as PROFINET, EtherCAT, POWERLINK, PRP/HSR, and MRP use dedicated EtherTypes and reserved multicast MAC addresses.
- Device commissioning (PROFINET DCP, BOOTP/DHCP tools) often keys on the MAC printed on the device label.
- Asset inventory, passive network monitoring, and security controls frequently use the OUI to fingerprint vendors.
- Device replacement, virtualization, and redundancy mechanisms all change or duplicate MAC addresses in ways that affect uptime.

### MAC Address Structure

A MAC address is six octets (48 bits), conventionally written in hexadecimal. The first three octets carry the OUI (or another 24-bit company identifier), and the last three are assigned by the organization.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 290" width="760" height="290" role="img" aria-label="MAC address layout">
<rect width="760" height="290" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">MAC Address Layout (svg_diagram)</text>
<text x="197" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">OUI / CID: 24 bits</text>
<text x="557" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Extension identifier: 24 bits</text>
<path d="M20 62 V56 H374 V62" fill="none" stroke="#333333" stroke-width="1.5" />
<path d="M380 62 V56 H734 V62" fill="none" stroke="#333333" stroke-width="1.5" />
<rect x="20" y="66" width="114" height="40" fill="#cfe3ff" stroke="#2b5aa8" stroke-width="1.5" />
<rect x="140" y="66" width="114" height="40" fill="#cfe3ff" stroke="#2b5aa8" stroke-width="1.5" />
<rect x="260" y="66" width="114" height="40" fill="#cfe3ff" stroke="#2b5aa8" stroke-width="1.5" />
<rect x="380" y="66" width="114" height="40" fill="#d6f0d6" stroke="#2e7d32" stroke-width="1.5" />
<rect x="500" y="66" width="114" height="40" fill="#d6f0d6" stroke="#2e7d32" stroke-width="1.5" />
<rect x="620" y="66" width="114" height="40" fill="#d6f0d6" stroke="#2e7d32" stroke-width="1.5" />
<g font-family="Arial, sans-serif" font-size="14" fill="#111111" text-anchor="middle">
<text x="77" y="91">Octet 1</text>
<text x="197" y="91">Octet 2</text>
<text x="317" y="91">Octet 3</text>
<text x="437" y="91">Octet 4</text>
<text x="557" y="91">Octet 5</text>
<text x="677" y="91">Octet 6</text>
</g>
<line x1="20" y1="106" x2="100" y2="156" stroke="#555555" stroke-dasharray="4 3" />
<line x1="134" y1="106" x2="660" y2="156" stroke="#555555" stroke-dasharray="4 3" />
<g stroke-width="1.5">
<rect x="100" y="156" width="70" height="38" fill="#eeeeee" stroke="#666666" />
<rect x="170" y="156" width="70" height="38" fill="#eeeeee" stroke="#666666" />
<rect x="240" y="156" width="70" height="38" fill="#eeeeee" stroke="#666666" />
<rect x="310" y="156" width="70" height="38" fill="#eeeeee" stroke="#666666" />
<rect x="380" y="156" width="70" height="38" fill="#eeeeee" stroke="#666666" />
<rect x="450" y="156" width="70" height="38" fill="#eeeeee" stroke="#666666" />
<rect x="520" y="156" width="70" height="38" fill="#ffe0b2" stroke="#e65100" />
<rect x="590" y="156" width="70" height="38" fill="#f8c9d4" stroke="#b71c1c" />
</g>
<g font-family="Arial, sans-serif" font-size="14" fill="#111111" text-anchor="middle">
<text x="135" y="180">b7</text>
<text x="205" y="180">b6</text>
<text x="275" y="180">b5</text>
<text x="345" y="180">b4</text>
<text x="415" y="180">b3</text>
<text x="485" y="180">b2</text>
<text x="555" y="180">b1 U/L</text>
<text x="625" y="180">b0 I/G</text>
</g>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111">
<text x="100" y="220">b1 = U/L (Universal/Local): 0 = universally administered (UAA), 1 = locally administered (LAA)</text>
<text x="100" y="244">b0 = I/G (Individual/Group): 0 = unicast, 1 = multicast or broadcast</text>
<text x="100" y="268">Ethernet transmits each octet LSB first, so b0 of octet 1 is the first address bit on the wire.</text>
</g>
</svg>

**Key Points**

- Total address space is $2^{48} = 281{,}474{,}976{,}710{,}656$ addresses.
- Two bits of the first octet are reserved for control functions (I/G and U/L). Globally unique unicast addresses therefore have $2^{46} = 70{,}368{,}744{,}177{,}664$ possible values.
- The OUI is only meaningful for universally administered addresses. A locally administered address (U/L = 1) carries no vendor information.

### Notation Formats

The same address can be written several ways depending on the tool or platform.

| Format | Example | Typical Use |
| --- | --- | --- |
| Colon-separated | `00:00:bc:12:34:56` | Linux, macOS, Wireshark, most CLI tools |
| Hyphen-separated | `00-00-BC-12-34-56` | Windows, IEEE registry, device labels |
| Dotted triplets | `0000.bc12.3456` | Cisco IOS and IOS-XE |
| Plain hexadecimal | `0000bc123456` | Databases, some engineering tools and firmware configuration files |

Hexadecimal digits are case-insensitive. Notation is purely presentational and does not change the address.

### Bit Order on the Wire

IEEE 802.3 Ethernet transmits each octet **least significant bit first**. This is called *canonical* bit order. Because the I/G bit is the least significant bit of the first octet, it is the first address bit transmitted after the Start Frame Delimiter. A receiver can therefore decide whether a frame is a group-addressed frame almost immediately.

**Example**

For the first octet `0x01` (multicast), the bits on the wire are `1 0 0 0 0 0 0 0`.

For the third octet of the OUI `00:00:BC`, `0xBC = 10111100` in binary. Transmitted LSB first, the wire order is `0 0 1 1 1 1 0 1`.

Legacy token-based LANs (Token Ring, FDDI) transmitted MSB first (*non-canonical* order). Bridging to Ethernet required bit-reversal of address fields, which is a historical source of confusion when reading old documentation. Modern Ethernet-only industrial networks do not need to handle this.

### Address Types

#### Individual/Group (I/G) and Universal/Local (U/L) Bits

The two low-order bits of the first octet define four classes.

| I/G (b0) | U/L (b1) | Class | Example |
| --- | --- | --- | --- |
| 0 | 0 | Universally administered unicast (UAA) | `00:00:BC:12:34:56` |
| 0 | 1 | Locally administered unicast (LAA) | `02:42:AC:11:00:02` |
| 1 | 0 | Universal group (multicast) | `01:80:C2:00:00:0E` |
| 1 | 1 | Local group (including broadcast) | `33:33:00:00:00:01`, `FF:FF:FF:FF:FF:FF` |

A quick visual check: for a locally administered unicast address, the second hexadecimal digit of the first octet is `2`, `6`, `A`, or `E`. For a universal unicast address, it is `0`, `4`, `8`, or `C`.

#### Unicast, Multicast, and Broadcast

- **Unicast:** delivered to a single interface. Every switch port and NIC accepts frames whose destination matches its own address.
- **Multicast:** delivered to a group of interfaces. Receivers must subscribe, either by configuring the NIC's multicast filter or, for IP multicast, by joining a group via IGMP/MLD.
- **Broadcast:** `FF:FF:FF:FF:FF:FF`. It is a special multicast case that every interface on the broadcast domain processes.

```mermaid
flowchart TD
    A["48-bit MAC address"] --> B{"First octet bit 0, I/G"}
    B -->|1| C{"All 48 bits equal 1?"}
    C -->|Yes| D["Broadcast FF:FF:FF:FF:FF:FF"]
    C -->|No| E{"First octet bit 1, U/L"}
    E -->|0| E1["Universal group, for example 01:00:5E or 01:80:C2"]
    E -->|1| E2["Local group, for example 33:33 IPv6 multicast"]
    B -->|0| F{"First octet bit 1, U/L"}
    F -->|0| G["Universally administered unicast, OUI identifies the assigner"]
    F -->|1| H["Locally administered unicast, assigned by software or administrator"]
```

### OUIs and the IEEE Registry

#### Assignment Types

The IEEE Registration Authority sells blocks of address space in several sizes.

| Assignment | Prefix Length | Addresses per Assignment | Notes |
| --- | --- | --- | --- |
| MA-L (MAC Address Block Large) | 24 bits (the traditional OUI) | $2^{24} = 16{,}777{,}216$ | Most common for manufacturers |
| MA-M (MAC Address Block Medium) | 28 bits | $2^{20} = 1{,}048{,}576$ | Shares a 24-bit prefix among several assignees |
| MA-S (MAC Address Block Small) | 36 bits | $2^{12} = 4{,}096$ | Replaced the older IAB |
| IAB (Individual Address Block) | 36 bits | $2^{12} = 4{,}096$ | Legacy; superseded by MA-S, existing IABs remain valid |
| CID (Company ID) | 24 bits | Not for globally unique addresses | Assigned with the local bit set; used to build locally administered identifiers |

With MA-M and MA-S, the 24-bit OUI alone does not identify a single vendor. Several organizations may share one 24-bit prefix, so a lookup must match the longest prefix (28 or 36 bits) in the registry.

#### Capacity Math

The number of devices a manufacturer can produce under one MA-L is

$$N_{\text{MA-L}} = 2^{24} = 16{,}777{,}216$$

For randomly generated locally administered addresses, the probability that at least two of $n$ devices collide in a flat $2^{46}$ space is approximated by the birthday bound

$$P \approx 1 - e^{-\frac{n^2}{2 \cdot 2^{46}}}$$

For $n = 1000$ devices this evaluates to roughly $7.1 \times 10^{-9}$. This is negligible for a single plant network, but it assumes uniform random selection over all 46 free bits. Schemes that fix upper bits (such as Docker's `02:42` prefix with an address derived from the IP address) have a much smaller effective space.

#### Examples of Industrial OUIs

| OUI | Registered Organization (typical) |
| --- | --- |
| `00:00:BC` | Rockwell Automation (Allen-Bradley) |
| `00:0E:8C` | Siemens |
| `00:01:05` | Beckhoff Automation |
| `00:A0:45` | Phoenix Contact |
| `00:30:DE` | WAGO |
| `00:90:E8` | Moxa |
| `00:80:63` | Hirschmann (Belden) |
| `00:0E:CF` | PROFIBUS Nutzerorganisation (PNO) |
| `00:80:C2` | IEEE 802.1 Working Group |
| `00:00:5E` | IANA |

Large vendors typically hold many OUIs, so this table is illustrative and not exhaustive. Always verify against the current IEEE public registry or a regularly updated database such as the one bundled with Wireshark.

#### Reading the OUI from a Group Address

For a universal group address, the OUI is obtained by clearing the I/G bit. For example, `01:80:C2:00:00:0E` carries the OUI `00:80:C2` (IEEE 802.1), and `01:00:5E:xx:xx:xx` carries `00:00:5E` (IANA).

### Reserved and Well-Known Addresses

| Address | Purpose |
| --- | --- |
| `FF:FF:FF:FF:FF:FF` | Broadcast (ARP requests, DHCP discover, many discovery protocols) |
| `01:80:C2:00:00:00` | Spanning Tree BPDUs (STP/RSTP/MSTP) |
| `01:80:C2:00:00:01` | IEEE 802.3x PAUSE frames |
| `01:80:C2:00:00:02` | Slow Protocols (LACP, OAM) |
| `01:80:C2:00:00:03` | 802.1X EAPOL (PAE group address); also an optional LLDP address |
| `01:80:C2:00:00:0E` | LLDP (nearest bridge); IEEE 802.1AS gPTP and Layer 2 peer-delay messages |
| `01:1B:19:00:00:00` | IEEE 1588 PTP over Layer 2 (non-peer-delay messages, default profile) |
| `01:00:5E:xx:xx:xx` | IPv4 multicast mapping |
| `33:33:xx:xx:xx:xx` | IPv6 multicast mapping |
| `01:00:0C:CC:CC:CC` | Cisco CDP, VTP, DTP |
| `01:0E:CF:00:00:00` | PROFINET DCP Identify multicast |
| `01:15:4E:00:01:00` | HSR/PRP supervision frames (IEC 62439-3 default) |
| `01:15:4E:00:00:01` | MRP test frames (IEC 62439-2); the `01:15:4E:00:00:xx` block carries other MRP frames |
| `00:00:5E:00:01:xx` | VRRP IPv4 virtual router MAC (`xx` = VRID) |
| `00:00:0C:07:AC:xx` | HSRP version 1 virtual MAC (`xx` = group) |

IEEE 802.1 bridges generally do not relay frames addressed to the `01:80:C2:00:00:00` through `01:80:C2:00:00:0F` range. The exact treatment depends on bridge type and configuration.

#### IPv4 Multicast to MAC Mapping

An IPv4 multicast MAC address is formed by placing the low-order 23 bits of the group address into the low 23 bits of `01:00:5E:00:00:00`. Because IPv4 multicast addresses carry 28 significant bits, 5 bits are lost, and **32 different IP groups map to the same MAC address**.

**Example**

For group `239.192.1.5`, the second octet `192 = 0xC0` has its top bit dropped, giving `0x40`. The MAC address is therefore `01:00:5E:40:01:05`. The groups `224.1.1.5` and `239.129.1.5` both map to `01:00:5E:01:01:05`.

For IPv6, the MAC address is `33:33` followed by the low 32 bits of the group address. `ff02::1` maps to `33:33:00:00:00:01`.

### Frame Placement

The two MAC addresses sit at the start of every Ethernet frame header.

| Field | Size | Notes |
| --- | --- | --- |
| Preamble | 7 bytes | Clock synchronization (not part of the frame proper) |
| Start Frame Delimiter | 1 byte | `0xAB` |
| Destination MAC | 6 bytes | Receiver (unicast, multicast, or broadcast) |
| Source MAC | 6 bytes | Always a unicast address; I/G bit should be 0 |
| 802.1Q tag (optional) | 4 bytes | TPID `0x8100` plus priority, DEI, and VLAN ID |
| EtherType / Length | 2 bytes | Values of 1536 (`0x0600`) or more are EtherTypes |
| Payload | 46 to 1500 bytes | Padded to the 46-byte minimum |
| Frame Check Sequence | 4 bytes | CRC-32 |

Common industrial EtherTypes:

| EtherType | Protocol |
| --- | --- |
| `0x0800` / `0x0806` / `0x86DD` | IPv4 / ARP / IPv6 |
| `0x8892` | PROFINET RT |
| `0x88A4` | EtherCAT |
| `0x88AB` | Ethernet POWERLINK |
| `0x88CD` | SERCOS III |
| `0x88CC` | LLDP |
| `0x88E3` | MRP |
| `0x88F7` | PTP |
| `0x88FB` / `0x892F` | PRP / HSR |

A NIC accepts an incoming frame if the destination matches its own unicast address, the broadcast address, a multicast address it has subscribed to, or if the NIC is in promiscuous mode. Many NICs implement multicast filtering with a hash table, so a host may occasionally receive multicast frames it did not subscribe to, and software must filter them.

### Switch Forwarding and MAC Learning

Layer 2 switches build a **MAC address table** (also called the forwarding database, FDB, or CAM table) by recording the *source* MAC of each received frame against the ingress port and VLAN. Forwarding decisions use the *destination* MAC.

```mermaid
flowchart TD
    A["Frame received on ingress port"] --> B["Validate FCS and frame size"]
    B -->|Invalid| X["Drop and increment error counters"]
    B -->|Valid| C["Learn: record source MAC against port and VLAN"]
    C --> D{"Destination MAC type?"}
    D -->|Unicast| E{"Entry in MAC table?"}
    E -->|Yes, different port| F["Forward to learned egress port"]
    E -->|Yes, same port| G["Filter and drop"]
    E -->|No| H["Flood to all ports in VLAN except ingress"]
    D -->|Broadcast| H
    D -->|Multicast| R{"In 01:80:C2:00:00:00 to 0F range?"}
    R -->|Yes| S["Not relayed by bridge, handled locally or dropped"]
    R -->|No| I{"Static entry or IGMP snooping group?"}
    I -->|Yes| J["Forward to member ports only"]
    I -->|No| H
```

Behavioral notes (details vary by vendor, model, and firmware):

- **Aging:** dynamic entries expire after an inactivity timer. Many switches default to 300 seconds, and the value is configurable.
- **Learning scope:** most managed switches use Independent VLAN Learning, where the same MAC may exist in multiple VLANs with separate entries.
- **Table capacity:** industrial edge switches often have smaller MAC tables than data-center switches. When the table is full, unknown unicast traffic is flooded.
- **Static entries:** administrators can pin unicast or multicast MAC addresses to ports. This is common for Layer 2 real-time multicast traffic and for stable device-to-port bindings.

### Role in Industrial Protocols

#### PROFINET

PROFINET IO devices are initially identified by MAC address during commissioning. The Discovery and Configuration Protocol (DCP) uses the multicast address `01:0E:CF:00:00:00` for Identify requests, and an engineering tool can assign a device name and IP address to a device by targeting its MAC. Real-time cyclic data uses EtherType `0x8892` directly over Ethernet, not IP. PROFINET devices with built-in switches typically expose one MAC for the device interface and one per external port, which LLDP uses for topology discovery.

#### EtherNet/IP and Modbus TCP

Both run over TCP/IP, so MAC addressing is handled by ARP. A commissioning tool for EtherNet/IP devices (such as a BOOTP/DHCP utility) typically matches the MAC printed on the device label to an offered IP address. EtherNet/IP implicit I/O often uses IP multicast, which maps to `01:00:5E` MAC addresses and relies on IGMP snooping to avoid flooding. EtherNet/IP devices commonly perform IPv4 address conflict detection via ARP probes (RFC 5227).

#### EtherCAT

EtherCAT slaves process frames on the fly and do not use the MAC address to select data. Addressing relies on position or configured station addresses inside the EtherCAT datagram. The master usually sends frames with a broadcast or reserved destination, and slave behavior is defined by the EtherCAT specification rather than by MAC-based forwarding.

#### Ethernet POWERLINK

POWERLINK uses EtherType `0x88AB` and reserved multicast addresses in the `01:11:1E:00:00:xx` block for frames such as Start of Cyclic (SoC) and Poll Response (PRes). [Unverified] The exact per-frame address assignments should be confirmed in the EPSG DS 301 specification.

#### PRP and HSR

In both PRP and HSR (IEC 62439-3), a doubly attached node normally presents the same MAC address on both of its ports, so a frame duplicated across two paths is recognized as the same logical frame. Supervision frames use the `01:15:4E:00:01:xx` block. Misconfigured bridging between redundant networks can cause the same MAC address to appear on multiple ports (MAC flapping).

#### Time Synchronization

PTP over Layer 2 uses `01:1B:19:00:00:00` for most messages in the default profile, and `01:80:C2:00:00:0E` for peer-delay messages. IEEE 802.1AS (gPTP) uses `01:80:C2:00:00:0E`. PTP over UDP/IPv4 uses IPv4 multicast groups such as `224.0.1.129`, which maps to `01:00:5E:00:01:81`.

### Mapping to EUI-64 and IPv6

IPv6 can derive a 64-bit interface identifier from a 48-bit MAC address ("modified EUI-64", RFC 4291):

1. Split the MAC address into its two 24-bit halves.
2. Insert `FF:FE` between them.
3. Invert the U/L bit (bit 1 of the first octet).

**Example**

For `00:00:BC:12:34:56`, the result is `02:00:BC:FF:FE:12:34:56`, which yields the link-local address `fe80::200:bcff:fe12:3456`.

Embedding the MAC in a routable address exposes the vendor and device identity. Many operating systems now default to stable-privacy or randomized interface identifiers (RFC 7217) instead. Industrial devices with minimal IPv6 stacks may still use EUI-64.

### Practical Examples

#### Python: Parsing, Classifying, and Converting MAC Addresses

**Example**

```python
import re

OUI_TABLE = {
    "00:00:BC": "Rockwell Automation (Allen-Bradley)",
    "00:0E:8C": "Siemens",
    "00:01:05": "Beckhoff Automation",
    "00:90:E8": "Moxa",
    "00:30:DE": "WAGO",
    "00:A0:45": "Phoenix Contact",
    "00:0E:CF": "PROFIBUS Nutzerorganisation (PNO)",
    "00:80:C2": "IEEE 802.1 Working Group",
}


def parse_mac(text: str) -> bytes:
    """Accept colon, hyphen, dotted, or plain hex notation."""
    digits = re.sub(r"[^0-9A-Fa-f]", "", text)
    if len(digits) != 12:
        raise ValueError(f"Not a 48-bit MAC address: {text!r}")
    return bytes.fromhex(digits)


def classify(mac: bytes) -> dict:
    first = mac[0]
    address = mac.hex(":").upper()
    if mac == b"\xff" * 6:
        return {"address": address, "type": "broadcast",
                "administration": "n/a", "oui": None, "vendor": None}
    is_group = bool(first & 0x01)   # I/G bit
    is_local = bool(first & 0x02)   # U/L bit
    oui = None
    if not is_local:
        # Clear the I/G bit to recover the registered OUI value
        oui = (bytes([first & 0xFE]) + mac[1:3]).hex(":").upper()
    return {
        "address": address,
        "type": "multicast" if is_group else "unicast",
        "administration": "local (LAA)" if is_local else "universal (UAA)",
        "oui": oui,
        "vendor": OUI_TABLE.get(oui) if oui else None,
    }


def modified_eui64(mac: bytes) -> bytes:
    return bytes([mac[0] ^ 0x02]) + mac[1:3] + b"\xff\xfe" + mac[3:]


def ipv4_multicast_mac(ip: str) -> str:
    _, b, c, d = (int(x) for x in ip.split("."))
    return "01:00:5E:{:02X}:{:02X}:{:02X}".format(b & 0x7F, c, d)


for sample in ["00-00-BC-12-34-56", "01:80:c2:00:00:0e",
               "0200.bc12.3456", "02:42:ac:11:00:02", "ff:ff:ff:ff:ff:ff"]:
    i = classify(parse_mac(sample))
    print(f"{i['address']}  {i['type']:<9}  {i['administration']:<16}  "
          f"OUI={i['oui']}  vendor={i['vendor']}")

print(modified_eui64(parse_mac("00:00:BC:12:34:56")).hex(":").upper())
for group in ["239.192.1.5", "224.1.1.5", "239.129.1.5"]:
    print(group, "->", ipv4_multicast_mac(group))
```

**Output**

```plaintext
00:00:BC:12:34:56  unicast    universal (UAA)   OUI=00:00:BC  vendor=Rockwell Automation (Allen-Bradley)
01:80:C2:00:00:0E  multicast  universal (UAA)   OUI=00:80:C2  vendor=IEEE 802.1 Working Group
02:00:BC:12:34:56  unicast    local (LAA)       OUI=None  vendor=None
02:42:AC:11:00:02  unicast    local (LAA)       OUI=None  vendor=None
FF:FF:FF:FF:FF:FF  broadcast  n/a               OUI=None  vendor=None
02:00:BC:FF:FE:12:34:56
239.192.1.5 -> 01:00:5E:40:01:05
224.1.1.5 -> 01:00:5E:01:01:05
239.129.1.5 -> 01:00:5E:01:01:05
```

The last two lines show the 32:1 IPv4 multicast overlap: two different groups share one MAC address.

#### Linux: Inspecting and Changing MAC Addresses

```bash
# Show interface MAC addresses (brief)
ip -br link show

# Show the neighbor (ARP) cache: IP-to-MAC bindings
ip neigh show

# Show the bridge forwarding database (Linux bridge)
bridge fdb show br br0

# Set a locally administered MAC (some drivers require the link to be down first)
sudo ip link set dev eth0 down
sudo ip link set dev eth0 address 02:00:00:aa:bb:01
sudo ip link set dev eth0 up
```

On Windows, `getmac /v` and `ipconfig /all` list adapter MAC addresses, and `arp -a` shows the ARP cache.

#### Cisco IOS: MAC Table, Static Entries, and Port Security

Syntax and supported options vary by platform and software release.

```plaintext
! Inspect the MAC table and aging
show mac address-table
show mac address-table address 0000.bc12.3456
show mac address-table aging-time

! Change the dynamic aging timer (seconds)
mac address-table aging-time 600

! Pin a multicast MAC address to specific member ports in VLAN 10
mac address-table static 0100.5e40.0105 vlan 10 interface GigabitEthernet1/0/1 GigabitEthernet1/0/2

! Limit learned MACs on an access port that serves one controller
interface GigabitEthernet1/0/5
 switchport mode access
 switchport access vlan 10
 switchport port-security
 switchport port-security maximum 1
 switchport port-security mac-address sticky
 switchport port-security violation restrict
```

The `shutdown` violation mode places the port in an error-disabled state. In an industrial setting, that can interrupt a production cell, so many designs prefer `restrict` combined with logging and alerting.

#### Wireshark and tshark

```plaintext
# Display filters
eth.addr == 00:00:bc:12:34:56
eth.addr[0:3] == 00:00:bc
eth.dst.ig == 1
eth.src.lg == 1
eth.dst == ff:ff:ff:ff:ff:ff

# Capture filters (BPF)
ether host 00:00:bc:12:34:56
ether multicast
ether proto 0x8892
```

```bash
# Build a passive list of source MACs seen in a capture
tshark -r plant.pcapng -T fields -e eth.src | sort -u
```

### Security Considerations

- **MAC spoofing:** a MAC address is a software-configurable value on most NICs. Controls that rely only on the MAC address (static DHCP reservations, MAC allow-lists, MAC Authentication Bypass) stop casual mistakes but do not stop a determined attacker.
- **CAM table overflow:** flooding a switch with frames from many forged source MACs can exhaust the MAC table, causing the switch to flood traffic. Port security limits and storm control mitigate this.
- **ARP spoofing:** ARP is unauthenticated, so an attacker can bind a victim IP address to its own MAC. DHCP snooping with Dynamic ARP Inspection mitigates this where supported. Many legacy industrial devices cannot participate in authentication, which makes switch-level controls the primary option.
- **OUI fingerprinting:** the OUI reveals the likely vendor. Passive asset-discovery tools use this together with protocol analysis, but locally administered or virtual MACs yield no vendor information.
- **Privacy:** MAC addresses are persistent identifiers. This matters mainly for wireless and mobile devices, whereas fixed industrial endpoints typically keep their burned-in addresses for life.

### Troubleshooting

| Symptom | Likely Cause | What to Check |
| --- | --- | --- |
| Switch logs MAC flapping between ports | Loop, miswired redundancy, duplicate MAC, or virtual MAC moving between hosts | Cabling and ring/redundancy configuration; `show mac address-table` history; duplicate NIC or VM clones |
| Device unreachable after hardware replacement | New MAC address invalidates a DHCP reservation, static ARP entry, or port-security binding | DHCP lease table, ARP caches, sticky MAC entries, vendor device-replacement procedure |
| Intermittent loss of multicast I/O | IGMP snooping without a querier, missing static multicast MAC entry, or the 32:1 mapping overlap | Querier status, group membership, MAC table multicast entries |
| Two devices answer to one IP | Duplicate IP with different MACs | ARP cache, `ip neigh`, switch MAC table, EtherNet/IP address conflict detection logs |
| Frames to a known device are flooded | MAC entry aged out or table full | Aging time vs. device traffic interval; table utilization |
| Software license invalid after virtual machine move | License bound to a MAC that changed | Hypervisor MAC assignment; configure a static MAC |

Behavior and log messages differ between vendors and firmware versions.

### Virtualization and Software Controllers

Virtual NICs receive MAC addresses from the hypervisor, and common ranges are recognizable by OUI or prefix:

| Prefix | Typical Source |
| --- | --- |
| `00:50:56`, `00:0C:29` | VMware |
| `00:15:5D` | Microsoft Hyper-V |
| `52:54:00` | QEMU/KVM default |
| `02:42:xx` | Docker default bridge (locally administered) |

For soft PLCs, virtual controllers, and historian servers, assign static MAC addresses where the hypervisor allows it. Some software licenses and network policies are tied to the MAC address, and an unplanned change breaks them. Cloning a virtual machine without regenerating its MAC address creates duplicates on the plant network.

### Best Practices

- Record each device's MAC address in the asset inventory at commissioning, ideally with the switch port it connects to.
- Use the OUI for first-pass identification only, and confirm with protocol-level information such as LLDP, DCP, or CIP identity.
- Treat MAC-based access control as a supplementary measure, not a primary one.
- Pin critical multicast groups and rely on IGMP snooping with a querier for IP multicast, rather than allowing unknown multicast to flood.
- Prefer addressing schemes that survive device replacement (device names, DHCP client identifiers, vendor-supported replacement features) over bare MAC-based reservations.
- Use locally administered addresses only for virtual or software-defined interfaces, and follow a documented scheme to avoid collisions.
- Keep a current copy of the IEEE OUI database in analysis tools, since registrations change over time.

**Conclusion**

MAC addressing is the foundation of Ethernet delivery. The 48-bit structure, the I/G and U/L bits, and the OUI together determine whether an address is unicast, multicast, or broadcast, and whether it is globally unique or locally assigned. In industrial networks these concepts extend into protocol design (reserved multicast addresses for real-time and redundancy protocols), commissioning workflows, switch table behavior, and security posture. A working grasp of MAC structure and OUI registration makes captures, switch tables, and device labels much easier to interpret.

**Related Topics**

- Ethernet frame format and EtherTypes
- VLAN tagging (IEEE 802.1Q) and priority (IEEE 802.1p)
- ARP, Neighbor Discovery, and IPv4 address conflict detection
- IGMP/MLD snooping and Layer 2 multicast filtering
- Spanning Tree and redundancy protocols (RSTP, MRP, PRP, HSR)
- LLDP and topology discovery
- Port security, DHCP snooping, Dynamic ARP Inspection, and IEEE 802.1X
- PROFINET DCP and device naming
- Time synchronization with PTP and IEEE 802.1AS
- IEEE 802c Structured Local Address Plan (SLAP)
## Addressing Schemes: MAC, IP, Node, and Station Addresses


### Overview

An **address** is an identifier that lets a communication system name the source and destination of a message so it can be delivered to the right entity. Industrial networks stack several addressing schemes, each solving a different problem at a different layer:

- **Physical / hardware addresses** (Ethernet MAC addresses) identify a network interface on a single link (Layer 2 domain).
- **Logical network addresses** (IPv4, IPv6) identify a host on an internetwork and support routing across links (Layer 3).
- **Transport selectors** (TCP/UDP ports) identify a **Service Access Point (SAP)**, meaning the logical point where a service user accesses a layer's service, within a host (Layer 4).
- **Node, station and device addresses** (CAN node-ID, PROFIBUS station address, Modbus unit ID, DeviceNet MAC ID, DNP3 link address) identify a device on a fieldbus segment, usually with a very small address space.
- **Name-based and object-based addresses** (PROFINET device name, OPC UA NodeId, CIP class/instance/attribute path, Modbus register address) identify devices, services or data items at the application layer.

A **service primitive** is an abstract interaction event across a layer boundary (request, indication, response, confirm). Primitives carry address parameters, such as called and calling address, which the protocol then maps into header fields (PCI, Protocol Control Information).

**Key Points**

- Addresses are layered. A complete application message is typically identified by several addresses at once (for example, MAC address + IP address + TCP port + Modbus unit ID + register address).
- Addresses have a **scope**: a MAC address is meaningful on one link, an IP address across a routed network, a PROFIBUS station address on one segment (and its repeaters), and a CAN identifier on one bus.
- Address spaces vary from 7 bits (about 128 values) in fieldbuses up to 128 bits in IPv6. Small address spaces limit the number of devices but allow compact frames.
- Address **assignment** (static, switch-selected, DHCP, name-based, DCP) is as important as address format, and a major source of commissioning faults.

---

### Address Classification

| Property | Options | Examples |
| --- | --- | --- |
| **Layer** | Data link, network, transport, application | MAC, IP, TCP port, Modbus unit ID |
| **Scope** | Link-local, segment-wide, network-wide, global | MAC (link), PROFIBUS station (segment), IPv4 public (global) |
| **Structure** | Flat or hierarchical | MAC is flat (OUI prefix aside), IP is hierarchical (network + host) |
| **Assignment** | Burned-in, manual, DHCP, name-based, auto-negotiated | MAC burned-in, DeviceNet MAC ID by DIP switch, PROFINET device name by DCP |
| **Cast type** | Unicast, multicast, broadcast, anycast | See below |
| **Identifies** | Interface, host, service, device role, data item | MAC = interface, port = service, register = data item |

#### Cast types

| Cast type | Meaning | Ethernet | IPv4 | IPv6 | Fieldbus examples |
| --- | --- | --- | --- | --- | --- |
| **Unicast** | One specific destination | I/G bit = 0 | Host address | Host address | PROFIBUS station address, CANopen SDO |
| **Multicast** | A defined group | I/G bit = 1 | `224.0.0.0/4` | `ff00::/8` | GOOSE, EtherNet/IP implicit I/O, PROFINET RT multicast |
| **Broadcast** | All devices on the scope | `FF:FF:FF:FF:FF:FF` | Limited `255.255.255.255`, directed (subnet-all-ones) | Not used (replaced by multicast) | PROFIBUS global address 127, Modbus serial address 0, DNP3 address `0xFFFF` |
| **Anycast** | Nearest member of a group | Not defined | Not standard | Supported | Rare in industrial use |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" width="900" height="460" role="img" aria-labelledby="t4 d4">
<title id="t4">Layered Addressing of an Industrial Message (svg_diagram)</title>
<desc id="d4">A Modbus TCP read request shown as nested headers. From the outside in: Ethernet MAC addresses, IPv4 addresses, TCP ports, Modbus unit ID, function code and register address. Brackets show the scope of each address.</desc>
<rect width="900" height="460" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Layered Addressing of an Industrial Message (svg_diagram)</text>
<rect x="40" y="50" width="820" height="320" rx="6" fill="#fdf1e0" stroke="#333333" />
<text x="60" y="74" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Ethernet frame: Dst MAC 00:1B:1B:AA:BB:CC | Src MAC 3C:97:0E:11:22:33 | EtherType 0x0800</text>
<rect x="70" y="90" width="760" height="260" rx="6" fill="#e8f1fb" stroke="#333333" />
<text x="90" y="114" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">IPv4 header: Src 192.168.10.5 | Dst 192.168.10.20 | Protocol 6 (TCP)</text>
<rect x="100" y="130" width="700" height="200" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="120" y="154" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">TCP header: Src port 49321 (ephemeral) | Dst port 502 (Modbus SAP)</text>
<rect x="130" y="170" width="640" height="140" rx="6" fill="#fff8e1" stroke="#333333" />
<text x="150" y="194" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Modbus ADU: MBAP (transaction ID, protocol ID 0, length, Unit ID 1)</text>
<rect x="160" y="212" width="580" height="80" rx="6" fill="#ffffff" stroke="#333333" />
<text x="180" y="238" font-family="Arial, sans-serif" font-size="13" fill="#111111">PDU: function code 0x03 | start register address 0x006B | quantity 3</text>
<text x="180" y="262" font-family="Arial, sans-serif" font-size="12" fill="#555555">Application-level address: the data item (holding register)</text>
<text x="450" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Scope: MAC = one link | IP = routed network | Port = one host | Unit ID = device behind a gateway | Register = data item</text>
<text x="450" y="412" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">A router rewrites the MAC addresses at every hop and leaves the IP addresses unchanged.</text>
<text x="450" y="432" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Addresses are examples from private and documentation-style ranges.</text>
</svg>

---

### MAC Addresses

#### Format

An IEEE 802 MAC address (EUI-48) is 48 bits, usually written as six hexadecimal octets, for example `00:1B:1B:AA:BB:CC` (or `00-1B-1B-AA-BB-CC`).

```text
 Octet 0                                   Octets 3-5
+----------------------------------+------------------+
| Bit1 | Bit0 |  OUI bits 23..2    | NIC-specific part|
| U/L  | I/G  |                    | (24 bits)        |
+----------------------------------+------------------+
|<---- OUI (24 bits, first 3 octets) ---->|
```

- **I/G bit** (least significant bit of the first octet, the first bit transmitted on the wire): 0 = individual (unicast), 1 = group (multicast or broadcast).
- **U/L bit** (second least significant bit of the first octet): 0 = universally administered (globally unique, assigned by the manufacturer), 1 = locally administered (set by software or an administrator).
- **OUI** (Organizationally Unique Identifier): the first three octets, assigned by the IEEE Registration Authority to a manufacturer. The remaining 24 bits are assigned by that manufacturer. A manufacturer that exhausts its block receives another OUI.
- The broadcast address is `FF:FF:FF:FF:FF:FF`.

**Example**

Decode `01:00:5E:7F:00:01`:

- First octet `0x01` = `00000001` binary, so I/G = 1 (group address) and U/L = 0.
- The prefix `01:00:5E` is reserved for IPv4 multicast mapping.

Decode `3C:97:0E:11:22:33`: first octet `0x3C` = `00111100`, so I/G = 0 (unicast) and U/L = 0 (universally administered).

Decode `02:AB:CD:00:00:01`: first octet `0x02` = `00000010`, so I/G = 0 and U/L = 1 (locally administered).

#### Well-known industrial multicast and special MAC addresses

| Address | Use |
| --- | --- |
| `01:80:C2:00:00:0E` | LLDP and PTP-over-Ethernet (IEEE 802.1AB, IEEE 802.1AS) nearest-bridge group address |
| `01:80:C2:00:00:00` | Spanning tree bridge group address (BPDUs) |
| `01:1B:19:00:00:00` | PTP over Ethernet (IEEE 1588 default multicast) |
| `01:0C:CD:01:00:00` to `01:0C:CD:01:01:FF` | IEC 61850 GOOSE multicast range |
| `01:0C:CD:04:00:00` to `01:0C:CD:04:01:FF` | IEC 61850 Sampled Values multicast range |
| `01:0E:CF:00:00:00` | PROFINET DCP identify multicast |
| `01:0E:CF:00:01:00` etc. | PROFINET RT multicast ranges (verify against the PROFINET specification) |
| `01:00:5E:xx:xx:xx` | IPv4 multicast mapping |
| `33:33:xx:xx:xx:xx` | IPv6 multicast mapping |

#### Role in industrial Ethernet

- **Switch forwarding**: a switch learns source MACs per port and builds a **forwarding table** (MAC address table). Unicast frames to known MACs go out one port. Unknown unicast, broadcast and (without multicast filtering) multicast frames are flooded.
- **Real-time protocols on raw Ethernet**: PROFINET RT, EtherCAT, POWERLINK and GOOSE address frames directly by MAC address and EtherType with no IP header. EtherCAT slaves do not need MAC addresses for cyclic processing, because frames are processed on the fly and the master's broadcast-style frame passes through all slaves. Slaves are addressed in the frame by position (auto-increment address) or by a configured station address (16-bit), not by MAC.
- **Device identity**: MAC addresses are frequently used as a unique device identifier in commissioning tools, for example to select a device for IP assignment through a DCP identify, or in a DHCP server reservation.

#### Multicast IP-to-MAC mapping

IPv4 multicast addresses map into the MAC range `01:00:5E:00:00:00` to `01:00:5E:7F:FF:FF` by copying the **low 23 bits** of the IP address into the low 23 bits of the MAC address. Because an IPv4 multicast group address has 28 variable bits, 5 bits are lost and **32 different IP groups map to the same MAC address**.

$$\text{MAC}_{\text{low 23 bits}} = \text{IP}_{\text{low 23 bits}}, \qquad \text{ambiguity factor} = 2^{28 - 23} = 32$$

**Example**: `239.1.1.1` and `239.129.1.1` both map to `01:00:5E:01:01:01`. The low 23 bits of `239.1.1.1` are `0x010101`, and the second octet `129 = 0x81` loses its top bit, which gives `0x01`. Receivers must filter on the full IP address, because the switch filters only on MAC.

For IPv6, the low 32 bits of the group address are appended to `33:33`.

#### ARP: resolving IP to MAC

The **Address Resolution Protocol** (RFC 826) maps an IPv4 address to a MAC address on the local link.

```mermaid
sequenceDiagram
    participant A as Host A 192.168.10.5
    participant LAN as Link (broadcast domain)
    participant B as Host B 192.168.10.20
    A->>LAN: ARP request (broadcast FF:FF:FF:FF:FF:FF) Who has 192.168.10.20?
    LAN->>B: Frame delivered to all stations
    B->>A: ARP reply (unicast) 192.168.10.20 is at 00:1B:1B:AA:BB:CC
    Note over A: Cache entry stored with timeout
    A->>B: Ethernet frame to 00:1B:1B:AA:BB:CC carrying IP packet
```

- The sender checks its **ARP cache** first. Entries expire, so a changed device (for example, a replaced PLC that took over the IP address) is learned after the timeout or when a **gratuitous ARP** announces the new mapping. Timeout values depend on the operating system.
- ARP resolves only **on-link** destinations. For an off-link destination the host resolves the **default gateway's** MAC address and sends the frame there.
- IPv6 replaces ARP with **Neighbor Discovery** (ICMPv6 Neighbor Solicitation and Advertisement).
- ARP has no authentication. ARP spoofing (poisoning) can redirect traffic in an unprotected control network. Mitigations include port security, Dynamic ARP Inspection and static entries for critical devices.

#### MAC address pitfalls

- **Duplicate MAC addresses** (cloned images, virtualization, misprogrammed devices) cause unstable switch forwarding and intermittent connectivity.
- **MAC flapping**: a MAC address learned alternately on two ports points to a loop or a duplicate address.
- **Redundant devices** sometimes take over a partner's MAC address or use a virtual MAC (for example, VRRP uses `00:00:5E:00:01:xx`). The switch relearns the location on the next frame.
- **Spoofable**: MAC addresses are changeable in software, so they are not an authentication mechanism.

---

### IP Addresses

#### IPv4

An IPv4 address is 32 bits, written in dotted-decimal notation (`192.168.10.20`). It contains a network portion and a host portion, separated by the **subnet mask** or the CIDR prefix length (`/24`).

$$\text{network address} = \text{IP} \;\wedge\; \text{mask}, \qquad
\text{usable hosts} = 2^{32 - p} - 2$$

where $p$ is the prefix length (the subtraction removes the network and directed-broadcast addresses). Special cases are `/31` (point-to-point links, RFC 3021, two usable addresses) and `/32` (single host).

**Example**

Host `192.168.10.20/26`:

- Mask = `255.255.255.192`, block size 64.
- Network address = `192.168.10.0` (since $20 \bmod 64 = 20$, so the block starts at 0).
- Directed broadcast = `192.168.10.63`.
- Usable range = `192.168.10.1` to `192.168.10.62`, so $2^{6} - 2 = 62$ hosts.

#### Special and private IPv4 ranges

| Range | Purpose |
| --- | --- |
| `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16` | Private addresses (RFC 1918), widely used inside plants |
| `127.0.0.0/8` | Loopback |
| `169.254.0.0/16` | Link-local (automatic private addressing when no DHCP answers) |
| `224.0.0.0/4` | Multicast (`224.0.0.0/24` is link-local control, `239.0.0.0/8` is administratively scoped) |
| `100.64.0.0/10` | Carrier-grade NAT shared space |
| `0.0.0.0` | "This host" or unspecified (used as source by DHCP clients) |
| `255.255.255.255` | Limited broadcast |

A common practice in industrial and OT networks is to give each production cell or function its own subnet inside a private range, which keeps broadcast domains small and makes it easy to write firewall rules per zone. Industrial devices often have factory default IP addresses (for example `192.168.0.x`) that must be changed during commissioning to avoid duplicates.

#### IPv6

An IPv6 address is 128 bits, written as eight groups of four hex digits with zero compression (`2001:db8:10::20`). Typical hosts use a `/64` subnet prefix.

| Type | Prefix | Notes |
| --- | --- | --- |
| Global unicast | `2000::/3` | Routable |
| Unique local (ULA) | `fc00::/7` (in practice `fd00::/8`) | Private-style, not globally routed |
| Link-local | `fe80::/10` | Automatically configured, valid on one link only, always present on an IPv6 interface |
| Multicast | `ff00::/8` | Replaces broadcast |
| Loopback | `::1` |  |

Interface identifiers can be derived from the MAC address (modified EUI-64: split the MAC, insert `FF:FE`, flip the U/L bit), but privacy extensions and stable-opaque identifiers are common, and many stacks no longer use EUI-64 by default. Adoption of IPv6 in factory floors is increasing, but IPv4 remains dominant in current industrial protocol stacks, and individual devices differ in IPv6 support.

#### IP address assignment methods

| Method | How it works | Typical industrial use and caveats |
| --- | --- | --- |
| **Static (manual)** | Configured on the device | Most common for PLCs and drives. Requires an addressing plan and documentation. |
| **DHCP** | Server leases an address (and gateway, DNS) | Used for HMIs, laptops, some I/O. Leases should be reserved by MAC for devices that must keep a fixed address. |
| **BOOTP** | Predecessor of DHCP, still supported by some devices | Used by EtherNet/IP devices configured with BOOTP/DHCP tools. |
| **PROFINET DCP** | Layer 2 protocol that identifies devices and sets IP address, subnet mask, gateway and station name | The IO-controller or engineering tool assigns the IP address from the configured device name at startup. Works without IP. |
| **EtherNet/IP** | Rotary switches, BOOTP/DHCP or software | Many adapters use rotary switches for the last octet. |
| **Link-local (APIPA)** | Self-assigned `169.254.x.y` | A symptom of a failed DHCP request. It is not meant for production control. |
| **SLAAC (IPv6)** | Host builds an address from the router-advertised prefix | Requires router advertisements. |

#### NAT and addressing across zones

**Network Address Translation** rewrites IP (and sometimes port) fields at a gateway. In industrial settings, one-to-one NAT is used to connect identical machine cells (every cell uses the same internal addresses) to the plant network without renumbering. Caveats: protocols that carry IP addresses inside the payload can break (for example, some EtherNet/IP and OPC UA configurations), multicast and Layer 2 protocols (PROFINET RT, GOOSE) do not cross routers or NAT at all, and logs show translated addresses, which complicates troubleshooting.

#### Routing decision for a host

```mermaid
flowchart TD
    A["Application sends to destination IP"] --> B{"Destination in same subnet as local IP and mask?"}
    B -->|yes| C["ARP for destination MAC"]
    B -->|no| D["ARP for default gateway MAC"]
    C --> E["Send frame to destination MAC"]
    D --> F["Send frame to gateway MAC, IP destination unchanged"]
    F --> G["Router forwards by routing table and rewrites MAC addresses per hop"]
```

---

### Transport Addresses: Ports as SAPs

TCP and UDP use a 16-bit **port number** to identify the service access point inside a host. The full address of a communication endpoint is the pair `(IP address, port)`, and a TCP connection is identified by the 4-tuple `(source IP, source port, destination IP, destination port)`.

| Range | Name | Use |
| --- | --- | --- |
| 0 to 1023 | Well-known (system) ports | Assigned by IANA, for standard services |
| 1024 to 49151 | Registered ports | Assigned to specific applications |
| 49152 to 65535 | Dynamic / ephemeral | Chosen by clients for outgoing connections (the range varies per operating system) |

| Protocol | Port(s) |
| --- | --- |
| Modbus TCP | TCP 502 |
| OPC UA binary | TCP 4840 |
| EtherNet/IP explicit messaging | TCP and UDP 44818 |
| EtherNet/IP implicit I/O | UDP 2222 |
| MMS / ISO-on-TCP, S7comm | TCP 102 |
| DNP3 | TCP and UDP 20000 |
| IEC 60870-5-104 | TCP 2404 |
| BACnet/IP | UDP 47808 (`0xBAC0`) |
| SNMP | UDP 161, 162 |
| PROFINET DCE/RPC endpoint mapper | UDP 34964 |
| PTP | UDP 319, 320 |
| NTP | UDP 123 |
| MQTT | TCP 1883, 8883 (TLS) |
| Allen-Bradley/other vendor ports | Vendor specific, check documentation |

Port numbers are the basis for firewall rules in industrial network segmentation: "allow client X to server Y on TCP 502" is a typical rule.

---

### Fieldbus Node and Station Addresses

Fieldbuses identify devices with short addresses, which keep frames small and processing simple on low-cost hardware.

| Protocol | Address name | Size / range | Assignment | Special addresses |
| --- | --- | --- | --- | --- |
| **PROFIBUS (DP/PA)** | Station address | 7 bits, 0 to 127 (0 to 125 for stations) | Switch, software, or `Set_Slave_Add` service | 126 = default for unconfigured slaves, 127 = global broadcast |
| **Modbus serial (RTU/ASCII)** | Slave address (unit ID) | 1 byte: 1 to 247 for devices | Device configuration | 0 = broadcast (no response), 248 to 255 reserved |
| **Modbus TCP** | Unit Identifier | 1 byte in MBAP header | Mostly ignored by direct devices. Used by gateways to select a serial slave behind them | `0xFF` commonly used when not relevant (device specific) |
| **CAN (base format)** | Identifier | 11 bits (2048 values) | Protocol-defined | Identifies the **message** and its priority, not the node |
| **CAN (extended format)** | Identifier | 29 bits | Protocol-defined (J1939 embeds a source address) |  |
| **CANopen** | Node-ID | 7 bits, 1 to 127 | DIP switch, LSS (Layer Setting Services) | 0 = broadcast (NMT) |
| **DeviceNet** | MAC ID | 6 bits, 0 to 63 | DIP switches or software | Often 63 is the factory default for "unaddressed" devices, 62 is commonly used by a configuration tool |
| **SAE J1939** | Source address | 8 bits, 0 to 255 | Address claim procedure | 254 = null address, 255 = global |
| **ASi (AS-Interface)** | Slave address | 5 bits (31 slaves) or 6 bits with A/B slaves (62) | Handheld or master | 0 = unaddressed default |
| **IO-Link** | Port number at the master | By port | Not addressed per device on the wire |  |
| **HART** | Polling address | 0 to 15 (0 to 63 in HART 7) | Device setting | 0 = point-to-point with 4-20 mA analog signal |
| **DNP3** | Link-layer address | 16 bits, 0 to 65535 | Configuration | 0xFFF0 to 0xFFFB reserved for self-address and special use, 0xFFFD to 0xFFFF broadcast variants (verify against the standard) |
| **IEC 60870-5-101/104** | Common Address of ASDU, Information Object Address | 1 or 2 bytes (CA), 1 to 3 bytes (IOA) | Configuration | CA = 255 or 65535 for broadcast (depends on field size) |
| **EtherCAT** | Configured station address, auto-increment address | 16 bits each | Master assigns at startup | Broadcast uses all slaves in one datagram |
| **BACnet** | MAC address (MS/TP: 0 to 127) plus network number and device instance | Instance up to 22 bits | Configuration |  |
| **LonWorks** | Domain / Subnet / Node | 8 + 8 (bits) | Commissioning tool | Neuron ID is the unique 48-bit hardware ID |

#### CANopen: identifiers derived from the Node-ID

CAN has no node addresses in the frame. Node addressing is added by the **predefined connection set** of CANopen, which builds an 11-bit identifier (COB-ID) from a 4-bit function code and the 7-bit Node-ID:

$$\text{COB-ID} = \text{function code base} + \text{Node-ID}$$

| Object | Base COB-ID | Example for Node-ID 5 |
| --- | --- | --- |
| NMT command | `0x000` | Broadcast |
| SYNC | `0x080` | `0x080` |
| Emergency (EMCY) | `0x080` + Node-ID | `0x085` |
| TPDO1 | `0x180` + Node-ID | `0x185` |
| RPDO1 | `0x200` + Node-ID | `0x205` |
| SDO response (server to client) | `0x580` + Node-ID | `0x585` |
| SDO request (client to server) | `0x600` + Node-ID | `0x605` |
| Heartbeat / Node guarding | `0x700` + Node-ID | `0x705` |

Because the identifier doubles as priority during bus arbitration (lower value wins), the function code ordering gives NMT, SYNC and emergencies precedence over process data and SDO traffic.

#### PROFIBUS station address example

A PROFIBUS DP network can hold up to 126 addressed stations in total (addresses 0 to 125). A single segment is limited to 32 devices (including repeaters), and repeaters extend the segment count. Typical convention: master at a low address (for example 1), slaves from address 3 upward, 0 for a programming device, and no use of 126 or 127 in operation. Duplicate addresses cause token and response collisions, because two stations answer the same request.

**Example**: with a DP master at address 2 and slaves at 3 to 8, the master sends a request telegram with destination address 5 and source address 2. Only the slave configured to 5 responds. A freshly delivered slave defaults to address 126, and the master or tool uses `Set_Slave_Add` (DSAP 55) to change it, which is accepted only while the slave is not already assigned (device-dependent behavior, check the device manual).

#### Modbus unit ID behind a gateway

```mermaid
flowchart LR
    C["Modbus TCP client"] -->|"TCP 502, Unit ID 3"| G["Gateway 192.168.10.30"]
    G -->|"RTU frame, slave address 3"| S3["Serial slave 3"]
    G -->|"RTU frame, slave address 4"| S4["Serial slave 4"]
    C -->|"TCP 502, Unit ID 4"| G
```

The IP address and port identify the **gateway**, and the Unit ID selects the **serial slave** behind it. The gateway translates the MBAP header to an RTU address and CRC.

#### Modbus data addresses

The Modbus data model has four tables: coils (read/write bits), discrete inputs (read-only bits), input registers (read-only 16-bit words) and holding registers (read/write 16-bit words). Request PDUs carry a **zero-based** 16-bit address (0 to 65535), whereas documentation and some tools use the traditional **one-based reference numbers** with a table prefix (for example 40001 = holding register at PDU address 0). Mixing the two conventions is a common off-by-one error.

| Documentation reference | Table | PDU address |
| --- | --- | --- |
| 00001 | Coil | 0 |
| 10001 | Discrete input | 0 |
| 30001 | Input register | 0 |
| 40001 | Holding register | 0 |
| 40108 | Holding register | 107 (`0x006B`) |

---

### Name-Based and Object-Based Addressing

#### PROFINET

A PROFINET IO device has several identifiers:

- **MAC address** (burned in, and per port for Ethernet ports),
- **IP address, subnet mask, gateway** (assigned by the IO controller using DCP at startup, or configured),
- **Device name** (NameOfStation): a string of limited length following DNS-like rules (lowercase letters, digits, hyphens and dots).

The **device name is the primary identity** in the engineering project. At startup, the IO controller uses DCP (a Layer 2 multicast service, EtherType `0x8892`) to find the device with the configured name and then assigns its IP address. A device with the wrong name (or none) is not found, so the controller cannot start the connection. Replacing a failed device with the same name (and optionally using topology information with LLDP neighbor data) allows **device replacement without an engineering tool**.

A PROFINET data item inside a device is addressed by a **slot / subslot / index** triple for acyclic record data access, and by the position in the cyclic frame for process data (defined by the configured I/O data objects).

#### EtherNet/IP and CIP

CIP addresses information through an **object model**:

- A device has **objects**, each belonging to a **class** (Identity = `0x01`, Message Router = `0x02`, Assembly = `0x04`, TCP/IP Interface = `0xF5`, Ethernet Link = `0xF6`).
- An object has one or more **instances** (instance 0 refers to the class itself) and each instance has **attributes**.
- A data item is therefore addressed by the path **class / instance / attribute**, written in the CIP **EPATH** encoding, for example class `0x01`, instance `1`, attribute `1` for the vendor ID.
- Routing across networks uses a **connection path** made of port/link-address segments (for example, backplane slot number or an IP address on another link).

#### OPC UA

OPC UA addresses all data and functions as **nodes** in an address space. A **NodeId** has a namespace index and an identifier (numeric, string, GUID or opaque), for example `ns=2;s=Line1.Motor3.Speed`. The server endpoint is a URL such as `opc.tcp://192.168.10.50:4840`. Browse paths and BrowseNames provide a symbolic route through the node hierarchy. The same naming works regardless of the underlying transport, so one node address stays valid when the server moves to another IP address, provided the client knows the new endpoint.

#### Symbolic addressing in PLCs

Many PLC platforms support **absolute addresses** (for example `%IW64`, `%QX0.1`, `DB1.DBW10`) and **symbolic tags** (`Motor3.Speed`). Symbolic addressing improves readability and survives memory layout changes but depends on the controller's tag database being available to the client. Absolute addressing is compact and is what the underlying protocols (S7comm, Modbus) use on the wire.

---

### Name Resolution and Discovery

| Mechanism | Maps | Scope | Industrial relevance |
| --- | --- | --- | --- |
| **ARP** | IPv4 to MAC | Link | Always present in Ethernet/IP networks |
| **Neighbor Discovery** | IPv6 to MAC | Link | IPv6 networks |
| **DNS** | Name to IP | Network-wide | HMIs, OPC UA discovery, cloud connections. Rarely used for the real-time control path |
| **mDNS / DNS-SD** | Name to IP, service discovery | Link | Some OPC UA and device discovery use |
| **LLDP** | Neighbor identification | Link | PROFINET topology detection, switch neighbor tables |
| **PROFINET DCP** | Name to MAC, set IP | Link (Layer 2) | Commissioning and device replacement |
| **EtherNet/IP ListIdentity** | Broadcast discovery | Subnet | Finds adapters on the subnet |
| **BACnet Who-Is / I-Am** | Device instance to network address | BACnet internetwork | Building automation |
| **OPC UA Discovery** | Endpoint lookup (LDS, GDS) | Network | Finding servers |
| **CANopen LSS** | Assign node ID by identity | Bus | Commissioning devices with identical default Node-IDs |
| **J1939 Address Claim** | Dynamic source address negotiation | Bus | Devices with competing addresses resolve by NAME priority |

---

### Address Planning and Management

A systematic addressing plan avoids duplicate addresses, simplifies firewalls and supports maintenance.

**Practical guidelines**

1. **Document an address table** per device: name, MAC, IP, subnet mask, gateway, VLAN, fieldbus address, function, location. Keep it under change control.
2. **Use a consistent IP scheme.** One example scheme gives each zone a subnet and maps the last octet to a device class (for example `.1` gateway, `.2` to `.9` infrastructure, `.10` to `.99` controllers, `.100` to `.199` I/O, `.200` to `.249` HMIs and engineering). The scheme itself is a design choice.
3. **Separate zones by VLAN and subnet** (production cell, SCADA, DMZ, enterprise) and permit traffic between them only through firewalls or routers, in line with IEC 62443 zone and conduit concepts.
4. **Reserve address ranges** for growth and for temporary engineering access.
5. **Avoid factory defaults** and give each device a unique address before connecting it to the production network.
6. **Pair DHCP with reservations** for devices that must keep the same address, and keep the DHCP server out of segments that use static plans, or exclude the static range from the pool.
7. **Plan multicast** ranges (IPv4 `239.x.x.x` administratively scoped, avoiding the `x.0.0.x` and `x.128.0.x` overlaps with link-local control multicast), and enable IGMP snooping with a querier on managed switches.
8. **Standardize device names** (PROFINET NameOfStation) so they encode location and function, within the allowed character set.
9. **Isolate identical machine cells** with NAT or by using unique addressing at design time when many identical machines connect to one plant network.

**Example**

A plant uses `10.20.0.0/16`, with the third octet as the zone number:

| Zone | Subnet | VLAN | Gateway | Contents |
| --- | --- | --- | --- | --- |
| Cell 1 control | `10.20.1.0/24` | 101 | `10.20.1.1` | PLC `.10`, drives `.101` to `.108`, remote I/O `.111` to `.120` |
| Cell 2 control | `10.20.2.0/24` | 102 | `10.20.2.1` | Same layout as Cell 1 |
| SCADA | `10.20.50.0/24` | 150 | `10.20.50.1` | Servers, historian, HMIs |
| DMZ | `10.20.90.0/24` | 190 | `10.20.90.1` | Jump host, patch servers |

Using the same host numbers in every cell makes devices easy to locate (the drive at `10.20.2.103` is the third drive in cell 2), and a firewall rule can allow SCADA to reach `10.20.0.0/16` TCP 502 only where needed. The scheme is illustrative.

---

### Implementation Example

The Python program below works with several of the address types covered above. It decodes MAC addresses (I/G and U/L bits, OUI), maps IPv4 multicast to MAC, performs subnet calculations with the standard `ipaddress` module, builds CANopen COB-IDs, and translates Modbus reference numbers to zero-based PDU addresses.

**Example**

```python
"""Address handling helpers for industrial networks."""
import ipaddress
import re


def decode_mac(mac: str) -> dict:
    octets = [int(x, 16) for x in re.split(r"[:\-]", mac)]
    if len(octets) != 6:
        raise ValueError("MAC must have 6 octets")
    first = octets[0]
    return {
        "mac": ":".join(f"{o:02X}" for o in octets),
        "type": "group (multicast/broadcast)" if first & 0x01 else "individual (unicast)",
        "administration": "locally administered" if first & 0x02 else "universally administered",
        "oui": ":".join(f"{o:02X}" for o in octets[:3]),
        "broadcast": all(o == 0xFF for o in octets),
    }


def ipv4_multicast_to_mac(group: str) -> str:
    ip = ipaddress.IPv4Address(group)
    if not ip.is_multicast:
        raise ValueError("not a multicast address")
    low23 = int(ip) & 0x7FFFFF
    return "01:00:5E:{:02X}:{:02X}:{:02X}".format(
        (low23 >> 16) & 0x7F, (low23 >> 8) & 0xFF, low23 & 0xFF)


def subnet_info(cidr: str) -> dict:
    net = ipaddress.ip_network(cidr, strict=False)
    hosts = list(net.hosts())
    return {
        "network": str(net.network_address),
        "mask": str(net.netmask),
        "broadcast": str(net.broadcast_address),
        "first_host": str(hosts[0]),
        "last_host": str(hosts[-1]),
        "usable_hosts": len(hosts),
    }


def canopen_cob_ids(node_id: int) -> dict:
    if not 1 <= node_id <= 127:
        raise ValueError("CANopen Node-ID must be 1..127")
    bases = {"EMCY": 0x080, "TPDO1": 0x180, "RPDO1": 0x200,
             "SDO response": 0x580, "SDO request": 0x600, "Heartbeat": 0x700}
    return {name: f"0x{base + node_id:03X}" for name, base in bases.items()}


def modbus_reference_to_pdu(ref: int) -> tuple[str, int]:
    tables = {0: "coil", 1: "discrete input", 3: "input register", 4: "holding register"}
    digits = f"{ref:05d}"
    table = tables.get(int(digits[0]))
    offset = int(digits[1:])
    if table is None or offset < 1:
        raise ValueError("invalid Modbus reference number")
    return table, offset - 1


print(decode_mac("3C:97:0E:11:22:33"))
print(decode_mac("02:AB:CD:00:00:01"))
print(decode_mac("01:00:5E:7F:00:01"))
print("239.1.1.1   ->", ipv4_multicast_to_mac("239.1.1.1"))
print("239.129.1.1 ->", ipv4_multicast_to_mac("239.129.1.1"))
print(subnet_info("192.168.10.20/26"))
print(canopen_cob_ids(5))
print("40108 ->", modbus_reference_to_pdu(40108))
```

**Output**

```text
{'mac': '3C:97:0E:11:22:33', 'type': 'individual (unicast)', 'administration': 'universally administered', 'oui': '3C:97:0E', 'broadcast': False}
{'mac': '02:AB:CD:00:00:01', 'type': 'individual (unicast)', 'administration': 'locally administered', 'oui': '02:AB:CD', 'broadcast': False}
{'mac': '01:00:5E:7F:00:01', 'type': 'group (multicast/broadcast)', 'administration': 'universally administered', 'oui': '01:00:5E', 'broadcast': False}
239.1.1.1   -> 01:00:5E:01:01:01
239.129.1.1 -> 01:00:5E:01:01:01
{'network': '192.168.10.0', 'mask': '255.255.255.192', 'broadcast': '192.168.10.63', 'first_host': '192.168.10.1', 'last_host': '192.168.10.62', 'usable_hosts': 62}
{'EMCY': '0x085', 'TPDO1': '0x185', 'RPDO1': '0x205', 'SDO response': '0x585', 'SDO request': '0x605', 'Heartbeat': '0x705'}
40108 -> ('holding register', 107)
```

**Key Points (code)**

- The I/G and U/L bits are read from the **first octet** only.
- Two different multicast groups produce the same MAC address, which demonstrates the 32-to-1 mapping.
- Python's `ipaddress.hosts()` excludes network and broadcast addresses, matching the $2^{32-p} - 2$ formula for prefixes shorter than `/31`.
- The Modbus helper handles only the five-digit reference format. Six-digit references (for example 400001) exist in some tools and need a different parse.

---

### Common Addressing Faults and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Intermittent loss of a device, flapping connection | Duplicate IP address (two devices answering ARP) | ARP table, switch MAC table, "duplicate IP" log messages, gratuitous ARP behavior |
| Device unreachable after replacement | Stale ARP cache or switch MAC table entry, or PROFINET name mismatch | Flush ARP, compare device name and IP assignment |
| Device reachable locally, not from another subnet | Wrong or missing default gateway, wrong subnet mask | Mask and gateway configuration, routing table |
| Device has a `169.254.x.x` address | DHCP request failed | DHCP server reachability, VLAN, lease pool |
| PROFIBUS bus fault, slaves answering unpredictably | Duplicate station address or address 126 left in operation | Live list in the engineering tool |
| CAN bus errors with two nodes of the same ID | Duplicate Node-ID, giving duplicate COB-IDs | Bus trace, LSS or switch settings |
| Modbus read returns the wrong register | Off-by-one between reference numbers and PDU addresses, or wrong word order for 32-bit values | Device manual addressing convention |
| Modbus gateway returns exception 0x0B (gateway target device failed to respond) | Wrong Unit ID or serial slave offline | Unit ID and serial wiring |
| Multicast traffic floods all switch ports | Missing IGMP snooping or querier | Switch multicast configuration |
| Multicast works on one switch and not across another | MAC mapping, VLAN or IGMP querier issue | Multicast group membership tables |
| Layer 2 protocol (PROFINET RT, GOOSE) does not cross a link | The path contains a router or NAT | Protocols using EtherType-based delivery only work inside one Layer 2 domain unless bridged or tunneled |

Behavior and diagnostic messages differ between vendors and operating systems, so verify with the specific device documentation.

---

### Security Considerations

- **Spoofing**: MAC and IP source addresses can be forged. Address-based filtering is a weak control on its own and should be combined with authentication and encryption where available (for example, OPC UA security modes, TLS-secured protocol variants, IEC 62351).
- **ARP and NDP poisoning**: protect with port security, DHCP snooping, Dynamic ARP Inspection and segmentation.
- **MAC flooding**: filling a switch's MAC table can force unicast flooding. Limit learned MAC addresses per port.
- **Address-based discovery exposure**: broadcast discovery (EtherNet/IP ListIdentity, BACnet Who-Is, DCP) reveals device inventory to anyone on the segment.
- **Default and unused addresses**: Modbus, DNP3 and BACnet devices respond to requests based on address and port alone in many deployments, so network access control and zone segmentation matter.
- **Segmentation via addressing**: subnets and VLANs aligned with zones support IEC 62443 zone-and-conduit designs and let firewall rules stay short and auditable.

---

### Practice Problems

1. **MAC decoding.** Identify the cast type and administration of `01:80:C2:00:00:0E`, `A4:5E:60:12:34:56`, and `06:11:22:33:44:55`.

   *Answer:* `01:80:C2:00:00:0E` has first octet `0x01` (I/G = 1, U/L = 0): a universally administered group address (the LLDP/bridge group). `A4:5E:60:12:34:56` has `0xA4` = `10100100` (I/G = 0, U/L = 0): a universally administered unicast. `06:11:22:33:44:55` has `0x06` = `00000110` (I/G = 0, U/L = 1): a locally administered unicast.
2. **Subnet.** For `10.20.5.77/27`, give the network address, broadcast address, first and last usable host, and number of usable hosts.

   *Answer:* Mask `255.255.255.224`, block size 32. $77 = 2 \times 32 + 13$, so the network is `10.20.5.64`, broadcast `10.20.5.95`, usable range `10.20.5.65` to `10.20.5.94`, and $2^{5} - 2 = 30$ hosts.
3. **Multicast mapping.** What MAC address does `239.130.5.9` map to, and which other `239.x.x.x` groups share it?

   *Answer:* Low 23 bits: second octet $130 = 0x82$ loses its top bit, giving `0x02`, then `05` and `09`. The MAC is `01:00:5E:02:05:09`. The other groups with the same low 23 bits are `239.2.5.9` and, for each value of the 5 lost bits, groups such as `224.2.5.9` through `239.2.5.9` and `224.130.5.9` through `239.130.5.9`, 32 in total.
4. **CANopen.** For Node-ID 17, give the COB-IDs of TPDO1, RPDO1, the SDO request and SDO response, and the heartbeat message.

   *Answer:* $17 = \text{0x11}$. TPDO1 = `0x191`, RPDO1 = `0x211`, SDO request = `0x611`, SDO response = `0x591`, heartbeat = `0x711`.
5. **Modbus.** A device manual lists a temperature at register 40022 and a setpoint at 40023 (one-based references). Give the zero-based PDU addresses, and the number of requests needed to read both with a single Read Holding Registers call.

   *Answer:* PDU addresses 21 and 22. Both are adjacent, so one request with start address 21 and quantity 2 suffices.
6. **PROFIBUS.** A new slave is installed with the factory default address. Which address is that and what must be done before the master can use it?

   *Answer:* Address 126. It must be assigned a unique operational address (0 to 125, not already used on the bus), by switches, the engineering tool, or the `Set_Slave_Add` service, before it can join cyclic data exchange.
7. **Layered addressing.** A SCADA client at `10.20.50.15` reads a serial meter with slave address 4 through a Modbus TCP gateway at `10.20.2.30`. List the addresses that appear in the request, and what changes at each router hop.

   *Answer:* Destination IP `10.20.2.30`, destination TCP port 502, Unit ID 4, plus a function code and register address in the PDU. The Ethernet source and destination MAC addresses are rewritten at every router hop. The IP addresses, ports and Unit ID are unchanged until the gateway converts the Unit ID into a serial slave address.

---

**Conclusion**

Industrial communication relies on layered addressing. MAC addresses identify interfaces on one link, IP addresses provide routable host identity, ports act as service access points inside a host, and fieldbus node, station and unit addresses identify devices on compact buses. At the application level, name-based and object-based addresses (PROFINET device names, CIP paths, OPC UA NodeIds, Modbus register numbers) identify the actual data or function. Each scheme has its own address space, scope, assignment method and failure modes, so reliable systems document every address, avoid duplicates and factory defaults, align subnets and VLANs with security zones, and understand which addresses are rewritten, translated or lost as a message crosses gateways and routers.

**Related Topics**

- Ethernet frame structure, VLAN tagging (IEEE 802.1Q) and switch forwarding behavior
- DHCP, BOOTP, DNS and PROFINET DCP in commissioning workflows
- Subnetting, CIDR and VLSM design for plant networks
- NAT, port forwarding and one-to-one NAT for machine builders
- Multicast management: IGMP snooping, IGMP querier and GOOSE/PROFINET multicast filtering
- Protocol gateways and Modbus TCP-to-RTU translation
- CANopen LSS and J1939 address claiming
- Network segmentation and zone-and-conduit design (IEC 62443)
- IPv6 deployment in industrial networks
- ARP security and Layer 2 attack mitigation
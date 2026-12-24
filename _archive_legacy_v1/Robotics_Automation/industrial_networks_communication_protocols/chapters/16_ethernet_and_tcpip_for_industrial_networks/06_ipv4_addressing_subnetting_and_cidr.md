## IPv4 Addressing, Subnetting, and CIDR


### Overview

The Internet Protocol version 4 (IPv4, RFC 791) provides Layer 3 logical addressing and routing for most industrial Ethernet networks. Every IP-based industrial protocol (EtherNet/IP, Modbus TCP, PROFINET non-real-time services, OPC UA, MQTT, HTTP/HTTPS, SNMP) depends on correct IPv4 addressing. Sound address planning, subnet sizing, and routing boundaries determine broadcast domain size, segmentation, security zoning, maintainability, and the ability to integrate plant networks with enterprise IT networks.

A brief refresher on the layer below: Ethernet delivers frames between devices in one broadcast domain using 48-bit MAC addresses, and a VLAN (IEEE 802.1Q) is a separate Layer 2 broadcast domain. IPv4 addresses are the Layer 3 identifiers that let traffic cross from one such domain to another through routers.

**Key Points**

- An IPv4 address is a 32-bit number, written as four decimal octets (dotted-decimal), split into a **network portion** and a **host portion** by a subnet mask or prefix length.
- **Classful addressing** (Classes A, B, C) is historical; modern networks use **CIDR** (Classless Inter-Domain Routing, RFC 4632) with variable-length prefixes.
- Usable hosts in a subnet equal $2^{h} - 2$, where $h$ is the number of host bits (the network and broadcast addresses are reserved), with special cases for /31 and /32.
- Private address ranges (RFC 1918) are used inside plants; public addresses are assigned by registries and should not be used on control networks.
- Typical industrial practice maps one VLAN to one subnet, keeps real-time Layer 2 traffic inside one subnet, and routes or firewalls traffic between subnets.
- Values such as default behaviors and vendor limits vary; verify against current RFCs and device documentation.

### Address Structure

An IPv4 address has 32 bits, giving $2^{32} \approx 4.29 \times 10^{9}$ possible addresses.

```plaintext
Dotted decimal :  192    .  168    .  10     .  25
Binary         :  11000000 10101000 00001010 00011001
Hex            :  C0       A8       0A       19
32-bit integer :  3232238105
```

$$\text{Address value} = o_1 \cdot 2^{24} + o_2 \cdot 2^{16} + o_3 \cdot 2^{8} + o_4$$

**Network and host portions**

The **subnet mask** has contiguous 1 bits for the network portion and 0 bits for the host portion. The equivalent **prefix length** (CIDR notation) counts the 1 bits.

```plaintext
Address      : 192.168.10.25
Mask         : 255.255.255.0      (/24)
Binary mask  : 11111111.11111111.11111111.00000000
Network ID   : 192.168.10.0       (address AND mask)
Broadcast    : 192.168.10.255     (network ID with all host bits set to 1)
Host range   : 192.168.10.1 to 192.168.10.254
```

$$\text{Network ID} = \text{IP} \ \&\ \text{Mask}, \qquad \text{Broadcast} = \text{Network ID} \ |\ \lnot\text{Mask}$$

**Reserved addresses within a subnet**

| Address | Meaning |
| --- | --- |
| All host bits 0 | Network address (identifies the subnet) |
| All host bits 1 | Directed broadcast address |
| Everything in between | Usable host addresses |

### Classful Addressing (Historical)

| Class | First octet range | Default mask | Default prefix | Typical use (historical) |
| --- | --- | --- | --- | --- |
| A | 1 to 126 | 255.0.0.0 | /8 | Very large networks |
| B | 128 to 191 | 255.255.0.0 | /16 | Medium networks |
| C | 192 to 223 | 255.255.255.0 | /24 | Small networks |
| D | 224 to 239 | n/a | n/a | Multicast |
| E | 240 to 255 | n/a | n/a | Reserved/experimental |

Classful boundaries are no longer used for routing decisions, but many industrial devices and engineering tools still assume a default mask based on the first octet when the mask is not set explicitly. Always configure the mask explicitly on every device [Inference: behavior depends on the device firmware].

### Special-Purpose Address Ranges

| Range | Purpose | Reference |
| --- | --- | --- |
| 10.0.0.0/8 | Private | RFC 1918 |
| 172.16.0.0/12 | Private (172.16.0.0 to 172.31.255.255) | RFC 1918 |
| 192.168.0.0/16 | Private | RFC 1918 |
| 127.0.0.0/8 | Loopback | RFC 1122 |
| 169.254.0.0/16 | Link-local (automatic private addressing when no DHCP answer) | RFC 3927 |
| 100.64.0.0/10 | Shared address space (carrier-grade NAT) | RFC 6598 |
| 224.0.0.0/4 | Multicast | RFC 5771 |
| 0.0.0.0/8 | "This network"; 0.0.0.0 is also used as the unspecified address | RFC 1122 |
| 255.255.255.255 | Limited broadcast | RFC 919 |
| 192.0.2.0/24, 198.51.100.0/24, 203.0.113.0/24 | Documentation examples | RFC 5737 |

- Industrial control networks normally use RFC 1918 private addresses and reach other networks through firewalls, routers, or NAT gateways.
- Some vendor defaults use fixed subnets (for example, 192.168.0.x or 192.168.1.x for out-of-the-box devices); reusing them across many machines leads to address conflicts, so plan for re-addressing or NAT per machine [Inference: defaults differ by vendor].
- Link-local 169.254.x.x addresses on a device typically indicate that a DHCP request failed.

### Subnet Masks and CIDR Notation

**CIDR** replaces class boundaries with an arbitrary prefix length, written as `address/prefix`.

| Prefix | Mask | Host bits | Total addresses | Usable hosts |
| --- | --- | --- | --- | --- |
| /8 | 255.0.0.0 | 24 | 16,777,216 | 16,777,214 |
| /16 | 255.255.0.0 | 16 | 65,536 | 65,534 |
| /20 | 255.255.240.0 | 12 | 4,096 | 4,094 |
| /22 | 255.255.252.0 | 10 | 1,024 | 1,022 |
| /23 | 255.255.254.0 | 9 | 512 | 510 |
| /24 | 255.255.255.0 | 8 | 256 | 254 |
| /25 | 255.255.255.128 | 7 | 128 | 126 |
| /26 | 255.255.255.192 | 6 | 64 | 62 |
| /27 | 255.255.255.224 | 5 | 32 | 30 |
| /28 | 255.255.255.240 | 4 | 16 | 14 |
| /29 | 255.255.255.248 | 3 | 8 | 6 |
| /30 | 255.255.255.252 | 2 | 4 | 2 |
| /31 | 255.255.255.254 | 1 | 2 | 2 (point-to-point, RFC 3021) |
| /32 | 255.255.255.255 | 0 | 1 | 1 (single host route) |

$$N_{\text{addresses}} = 2^{32-p}, \qquad N_{\text{hosts}} = 2^{32-p} - 2 \quad (p \leq 30)$$

where $p$ is the prefix length. For /31 (RFC 3021), both addresses are usable on a point-to-point link, and a /32 identifies a single host or loopback.

**Converting a prefix to a mask**

$$\text{Mask} = \left(2^{32} - 2^{32-p}\right)$$

Example: $p = 26$ gives $2^{32} - 2^{6} = 4{,}294{,}967{,}232$, which is `255.255.255.192`.

**Interesting octet method (quick calculation)**

For a prefix that falls inside an octet, the **block size** (increment) is $256 - \text{mask octet}$. For `/26` the interesting octet is the fourth (mask 192), so the block size is $256 - 192 = 64$. Subnets start at 0, 64, 128, and 192.

### Subnet Calculation Procedure

1. Write the IP address and mask in binary (or use the block-size method).
2. Compute the network ID with a bitwise AND of address and mask.
3. Compute the broadcast address by setting all host bits to 1.
4. The usable range runs from network ID + 1 to broadcast - 1.

**Example: 172.16.45.133/21**

```plaintext
Prefix /21  -> mask 255.255.248.0, block size in third octet = 256 - 248 = 8
Third octet 45: multiples of 8 -> 40 (40, 48, ...)
Network ID  : 172.16.40.0
Broadcast   : 172.16.47.255    (next network 172.16.48.0 minus 1)
Usable range: 172.16.40.1 to 172.16.47.254
Hosts       : 2^11 - 2 = 2046
```

### Subnetting: Dividing a Network

**Fixed-length subnetting** divides a block into equal-size subnets by borrowing host bits.

$$N_{\text{subnets}} = 2^{b}, \qquad p_{\text{new}} = p_{\text{old}} + b$$

where $b$ is the number of borrowed bits.

**Example: Dividing 192.168.10.0/24 into 4 equal subnets**

```plaintext
Borrowed bits b = 2 -> new prefix /26, 64 addresses each (62 hosts)

Subnet 1: 192.168.10.0/26    hosts .1   to .62    broadcast .63
Subnet 2: 192.168.10.64/26   hosts .65  to .126   broadcast .127
Subnet 3: 192.168.10.128/26  hosts .129 to .190   broadcast .191
Subnet 4: 192.168.10.192/26  hosts .193 to .254   broadcast .255
```

**Variable-Length Subnet Masking (VLSM)** assigns different prefix lengths to subnets of different sizes from one parent block, which reduces waste.

**VLSM procedure**

1. List the required host counts per subnet (include growth margin).
2. Sort from largest to smallest.
3. Allocate each subnet the smallest block that fits $2^{h} - 2 \geq N_{\text{required}}$, starting at the lowest unused address and aligned on the block boundary.
4. Reserve blocks for point-to-point links (/30 or /31) last.

**Host bits required**

$$h = \left\lceil \log_2 \left( N_{\text{required}} + 2 \right) \right\rceil$$

**Example: VLSM plan for a plant from 10.20.0.0/16 allocation (first part)**

```plaintext
Requirements (with 30% growth included):
  Control VLAN 10      : 100 hosts -> h = 7 (126 usable)  -> /25
  Vision VLAN 40       :  40 hosts -> h = 6 (62 usable)   -> /26
  Engineering VLAN 50  :  25 hosts -> h = 5 (30 usable)   -> /27
  Management VLAN 99   :  20 hosts -> h = 5 (30 usable)   -> /27
  Firewall link        :   2 hosts -> h = 2 (/30) or /31

Allocation from 10.20.1.0/24:
  Control      : 10.20.1.0/25     (hosts .1   to .126, broadcast .127)
  Vision       : 10.20.1.128/26   (hosts .129 to .190, broadcast .191)
  Engineering  : 10.20.1.192/27   (hosts .193 to .222, broadcast .223)
  Management   : 10.20.1.224/27   (hosts .225 to .254, broadcast .255)
  Firewall link: allocated from a separate link block, e.g. 10.20.0.0/30
```

### Supernetting and Route Aggregation

CIDR allows several contiguous networks to be combined into one shorter-prefix route (**summarization**), reducing routing table size.

$$p_{\text{summary}} = 32 - \left\lceil \log_2 N_{\text{total addresses}} \right\rceil \quad \text{(when blocks are contiguous and aligned)}$$

**Example:** 192.168.4.0/24, 192.168.5.0/24, 192.168.6.0/24, and 192.168.7.0/24 aggregate to 192.168.4.0/22, because the four blocks are contiguous and the start address is aligned to a multiple of four /24 blocks (third octet 4 is a multiple of 4).

Aggregation requires (1) contiguous blocks and (2) a starting address aligned to the summary block size. Planning address blocks per plant, per building, or per cell with this alignment makes firewall rules and routes compact.

### Routing Decisions and the Default Gateway

A host decides whether a destination is on the local subnet by comparing network portions:

```plaintext
Host A: 192.168.10.25/24     Destination B: 192.168.10.80
  A AND mask = 192.168.10.0 ; B AND mask = 192.168.10.0 -> same subnet
  -> A resolves B's MAC with ARP and sends directly.

Destination C: 192.168.50.7
  C AND mask = 192.168.50.0 -> different subnet
  -> A sends the packet to the default gateway (router), after ARP for the gateway's MAC.
```

```mermaid
flowchart TD
    A["Host prepares packet to destination IP"] --> B{"Destination IP AND mask equals own network ID?"}
    B -- "Yes (same subnet)" --> C["ARP for destination MAC, deliver directly"]
    B -- "No (other subnet)" --> D{"More specific route than default in host table?"}
    D -- "Yes" --> E["ARP for next-hop MAC, send to that router"]
    D -- "No" --> F["ARP for default gateway MAC, send to gateway"]
    F --> G["Router looks up longest-prefix match and forwards"]
```

- **Default gateway**: the router interface on the local subnet, which must have an address inside the subnet.
- **Longest-prefix match**: routers choose the route with the most specific (longest) matching prefix, so a /26 route overrides a /24 route for addresses it covers.
- A **default route** is `0.0.0.0/0`.
- A wrong mask on a host causes partial connectivity: the host misjudges which addresses are local, producing one-way or intermittent communication. For example, a device with `192.168.10.25/25` considers 192.168.10.200 remote and sends it to the gateway, although the other device, configured as /24, may consider the sender local and reply directly. Such asymmetric paths are common configuration faults.

**Example: routing table (conceptual)**

```plaintext
Destination        Next hop         Interface   Note
10.20.1.0/25       connected        VLAN10      Control
10.20.1.128/26     connected        VLAN40      Vision
10.20.1.192/27     connected        VLAN50      Engineering
10.20.1.224/27     connected        VLAN99      Management
10.20.2.0/23       10.20.0.2        FW-uplink   Other plants (summarized)
0.0.0.0/0          10.20.0.2        FW-uplink   Default to firewall
```

### ARP and Address Resolution

- **ARP** (RFC 826, EtherType `0x0806`) maps an IPv4 address to a MAC address inside one broadcast domain: the sender broadcasts "who has X", and the owner replies by unicast.
- ARP entries are cached for a limited time (commonly minutes, vendor-dependent).
- **Gratuitous ARP** (a device announcing its own mapping) is used for duplicate address detection and failover; many IP stacks send one at startup.
- **Duplicate IP addresses** cause intermittent connectivity as ARP caches flip between two MAC addresses; typical symptoms are connections that work for seconds and then fail, and switch MAC-table flapping on the affected VLAN.
- ARP is unauthenticated, so ARP spoofing is a known attack on flat networks; see the security section.

### Address Assignment Methods

| Method | Description | Industrial notes |
| --- | --- | --- |
| Static configuration | Address set manually on the device | Predictable, preferred for controllers and infrastructure; requires documentation |
| DHCP (RFC 2131) | Server leases address, mask, gateway, options | Convenient for engineering PCs and non-critical devices; add DHCP reservations for devices needing stable addresses |
| DHCP with reservations | Server maps MAC (or client ID) to a fixed address | Stable addresses with central management |
| BOOTP | Legacy predecessor of DHCP | Still used by some device tools to assign an initial address |
| PROFINET DCP | Layer 2 discovery and assignment of device name and IP | Controller assigns IP from the engineering configuration based on the device name |
| EtherNet/IP address tools | BOOTP/DHCP or vendor tools, rotary switches, DLR-aware tools | Some devices support switch-based addressing for the last octet |
| Link-local (APIPA) | Automatic 169.254.0.0/16 address if no DHCP reply | Indicates a configuration problem in production networks |

- **Rotary switches or address DIP switches** on some devices set the last octet (for example, 192.168.1.x where x is the switch setting), which makes replacement simple but limits addressing to one subnet [Inference: availability is vendor-specific].
- **DHCP options** of interest: option 3 (router), option 6 (DNS), option 42 (NTP), option 66/67 (boot server or file, used by some devices for configuration download), and option 82 (relay agent information, allowing port-based address assignment where switches support it) [Inference: support varies].
- **DHCP relay** (IP helper) forwards broadcast DHCP requests across subnets to a central server.

**Example: DHCP server reservation (ISC dhcpd style, conceptual)**

```plaintext
subnet 10.20.1.0 netmask 255.255.255.128 {
  range 10.20.1.100 10.20.1.120;      # dynamic pool for service laptops
  option routers 10.20.1.1;
  option ntp-servers 10.20.1.5;
}

host plc-01 {
  hardware ethernet 00:1B:1B:12:34:56;
  fixed-address 10.20.1.10;           # reserved address for a controller
}
```

### Multicast and Broadcast Addressing

- **Limited broadcast** `255.255.255.255`: delivered to all hosts on the local segment, never routed.
- **Directed broadcast** (for example, `192.168.10.255` for 192.168.10.0/24): addressed to all hosts of a specific subnet; routers should normally not forward directed broadcasts (they can be used for amplification attacks) [Inference: default behavior differs per router].
- **Multicast** `224.0.0.0/4`: delivered to a group of interested receivers. The IPv4 multicast address maps to an Ethernet multicast MAC by placing the low-order 23 bits into `01:00:5E:xx:xx:xx`.

$$\text{MAC}_{\text{multicast}} = \texttt{01:00:5E} \,\|\, (\text{low-order 23 bits of group address})$$

Because five bits of the group address are discarded, 32 different IP groups map to the same MAC, which can cause unintended delivery; choose group addresses to avoid overlap where this matters.

- EtherNet/IP implicit (I/O) messaging commonly uses multicast groups in the `239.192.0.0/16` range derived from the device address [Inference: confirm the algorithm in the ODVA CIP specification].
- Use **IGMP snooping with a querier** on managed switches so multicast does not flood all ports in a VLAN.
- **TTL** (Time To Live): IP packets carry an 8-bit TTL decremented at each router; multicast I/O traffic with TTL 1 will not cross routers, which is sometimes the desired containment. Some EtherNet/IP devices use a TTL of 1 by default [Unverified: verify per device and firmware].

### NAT in Industrial Networks

**Network Address Translation (NAT)** rewrites IP addresses (and possibly ports) as packets cross a boundary.

| Type | Behavior | Industrial use |
| --- | --- | --- |
| Static NAT (1:1) | One inside address maps to one outside address | Make identical machine networks reachable from the plant network |
| Port address translation (PAT) | Many inside addresses share one outside address with different ports | Outbound connections from a cell to plant services |
| Dynamic NAT | Pool of outside addresses assigned on demand | Less common |

- **Machine builder pattern**: every machine uses the same internal subnet (for example, 192.168.0.0/24), and a NAT router (often called a machine gateway) presents a unique plant-side address and maps selected internal devices 1:1. This avoids re-addressing but complicates protocols that embed IP addresses in payloads or rely on multicast and Layer 2 discovery across the boundary.
- NAT is not a security mechanism by itself; combine it with firewall rules.
- Protocols such as PROFINET RT and multicast-based EtherNet/IP I/O do not traverse NAT boundaries transparently [Inference: keep controllers and devices of one machine inside the same internal network].

### Address Planning for Industrial Networks

**Planning principles**

1. **Hierarchical blocks**: allocate a large aligned block per site or plant (for example, /16 per plant), a block per area or line (for example, /20 or /22), and a subnet per VLAN or cell.
2. **Coordinate with IT**: avoid overlap with enterprise, VPN, and cloud address ranges, because overlaps block routing and remote access later.
3. **Reserve space**: size subnets with at least 30% to 50% growth headroom, and leave unallocated blocks between areas for expansion.
4. **Pattern the addresses**: for example, a fixed convention for gateway (`.1`), controllers (`.10` to `.19`), drives (`.20` to `.99`), HMIs (`.100` to `.119`), and a DHCP pool for service laptops.
5. **One VLAN, one subnet**: mapping is simple to document and troubleshoot.
6. **Document centrally**: maintain an IP address management (IPAM) table with address, device name, MAC, VLAN, location, function, and owner.
7. **Keep Layer 2 real-time domains small**: PROFINET RT and similar traffic stay inside one subnet and VLAN.

**Illustrative hierarchical plan**

```plaintext
10.0.0.0/8 plant-wide private space (coordinated with enterprise IT)
  10.20.0.0/16   Plant 20
    10.20.0.0/24   Infrastructure (firewall links, loopbacks)
    10.20.1.0/24   Hall 1 cell block A
      10.20.1.0/25     Control VLAN 10
      10.20.1.128/26   Vision VLAN 40
      10.20.1.192/27   Engineering VLAN 50
      10.20.1.224/27   Management VLAN 99
    10.20.2.0/23   Hall 1 cell block B (reserved for growth)
    10.20.4.0/22   Hall 2
    10.20.8.0/21   Future expansion
```

**Example: Host count and subnet sizing in Python**

```python
import ipaddress
import math

def required_prefix(hosts_needed: int) -> int:
    host_bits = math.ceil(math.log2(hosts_needed + 2))
    return 32 - host_bits

plan = {"CONTROL": 100, "VISION": 40, "ENGINEERING": 25, "MANAGEMENT": 20}

parent = ipaddress.ip_network("10.20.1.0/24")
cursor = parent.network_address
for name, hosts in sorted(plan.items(), key=lambda kv: kv[1], reverse=True):
    prefix = required_prefix(hosts)
    net = ipaddress.ip_network((cursor, prefix))
    print(f"{name:12s} {str(net):18s} usable={net.num_addresses - 2:4d} "
          f"range={net[1]} - {net[-2]}")
    cursor = net.broadcast_address + 1

print()
net = ipaddress.ip_network("172.16.45.133/21", strict=False)
print("Network :", net.network_address, "Broadcast:", net.broadcast_address,
      "Mask:", net.netmask, "Hosts:", net.num_addresses - 2)
```

**Output**

```plaintext
CONTROL      10.20.1.0/25       usable= 126 range=10.20.1.1 - 10.20.1.126
VISION       10.20.1.128/26     usable=  62 range=10.20.1.129 - 10.20.1.190
ENGINEERING  10.20.1.192/27     usable=  30 range=10.20.1.193 - 10.20.1.222
MANAGEMENT   10.20.1.224/27     usable=  30 range=10.20.1.225 - 10.20.1.254

Network : 172.16.40.0 Broadcast: 172.16.47.255 Mask: 255.255.248.0 Hosts: 2046
```

The allocation loop assumes the subnets are processed in descending size so that each block remains aligned; smaller blocks placed after larger ones stay on their natural boundaries.

### IPv4 Header Fields Relevant to Industrial Networks

```plaintext
 0                   1                   2                   3
 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1
+-------+-------+---------------+-------------------------------+
|Version|  IHL  |DSCP     | ECN |         Total Length          |
+-------+-------+---------------+-------------------------------+
|        Identification         |Flags|     Fragment Offset     |
+---------------+---------------+-------------------------------+
|      TTL      |   Protocol    |        Header Checksum        |
+---------------+---------------+-------------------------------+
|                       Source Address                          |
+---------------------------------------------------------------+
|                    Destination Address                        |
+---------------------------------------------------------------+
|                    Options (if IHL > 5)                       |
+---------------------------------------------------------------+
```

| Field | Size | Notes |
| --- | --- | --- |
| Version | 4 bits | 4 for IPv4 |
| IHL | 4 bits | Header length in 32-bit words (5 to 15) |
| DSCP | 6 bits | Differentiated Services Code Point for QoS marking |
| ECN | 2 bits | Explicit congestion notification |
| Total Length | 16 bits | Header plus payload, up to 65,535 bytes |
| Flags / Fragment Offset | 3 + 13 bits | Fragmentation control (DF bit prevents fragmentation) |
| TTL | 8 bits | Hop limit, decremented by each router |
| Protocol | 8 bits | 6 = TCP, 17 = UDP, 1 = ICMP, 2 = IGMP |
| Header Checksum | 16 bits | Recomputed at each hop because TTL changes |

The minimum IPv4 header is 20 bytes; with Ethernet's 1500-byte MTU, the maximum IP payload is 1480 bytes for a 20-byte header, and maximum TCP payload (MSS) is typically 1460 bytes.

$$\text{MSS} = \text{MTU} - 20\ (\text{IP}) - 20\ (\text{TCP}) = 1460\ \text{bytes}$$

### ICMP and Diagnostics

- **ICMP** (RFC 792) carries error and diagnostic messages: Echo (ping), Destination Unreachable, Time Exceeded (used by traceroute), and Fragmentation Needed.
- Blocking all ICMP can break path MTU discovery, so allow at least the required message types between zones [Inference: adjust per security policy].

**Example: diagnostic commands**

```plaintext
$ ping 10.20.1.10
Reply from 10.20.1.10: bytes=32 time=1ms TTL=64

$ arp -a
10.20.1.10     00-1b-1b-12-34-56   dynamic
10.20.1.1      00-0e-8c-aa-bb-cc   dynamic

$ traceroute 10.20.4.15
 1  10.20.1.1   0.4 ms
 2  10.20.0.2   0.9 ms
 3  10.20.4.15  1.3 ms

$ ip route get 10.20.4.15
10.20.4.15 via 10.20.1.1 dev eth0 src 10.20.1.50
```

Command output formats differ between operating systems.

### Security Considerations

| Threat | Mechanism | Mitigation |
| --- | --- | --- |
| IP address spoofing | Forged source address | Anti-spoofing ACLs, reverse-path filtering at routers, 802.1X, segmentation |
| ARP spoofing / poisoning | Forged ARP replies redirect traffic | Dynamic ARP inspection, static ARP for critical devices, segmentation |
| Rogue DHCP server | Attacker hands out wrong gateway or DNS | DHCP snooping with trusted ports |
| Duplicate IP address (accidental or malicious) | Disrupts communication | Gratuitous ARP detection, IPAM, port security |
| Directed broadcast amplification | Broadcast reflected into subnet | Disable directed broadcast forwarding on routers |
| Network scanning and unauthorized discovery | Enumerating live hosts | Segmentation, firewall default-deny, monitoring |
| Flat address space | Lateral movement | Zone-based subnets with firewall rules (IEC 62443 zones and conduits) |
| Overly permissive routing | Unintended paths between zones | Explicit routes, ACLs, route filtering |

- Subnetting provides segmentation only when a firewall or ACL actually enforces policy at the routing boundary.
- Private addressing and NAT do not replace authentication, encryption, or firewall rules.

### Commissioning Workflow

1. **Collect requirements**: device counts per zone, growth, protocols, redundancy, remote access needs.
2. **Coordinate the address plan** with enterprise IT to avoid overlaps.
3. **Design the hierarchy**: blocks per site, area, VLAN; choose masks; define the address convention.
4. **Configure infrastructure** first: router/SVI interfaces, DHCP scopes, DHCP relay, firewall rules.
5. **Configure devices**: address, mask, gateway, and (where relevant) DNS and NTP; verify masks explicitly.
6. **Verify connectivity**: ping within the subnet, to the gateway, and across subnets; check ARP tables for duplicates.
7. **Validate protocols**: confirm that controller-to-device communication works (PROFINET name assignment, EtherNet/IP connections, Modbus TCP polling).
8. **Test failure and replacement**: replace a device and confirm it receives the correct address (DCP name, DHCP reservation, or switch settings).
9. **Document**: store the IPAM table, subnet map, routing table, and firewall rule set.

**Common symptoms and causes**

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Device reachable from some hosts but not others | Wrong mask or gateway on one side | Verify mask and gateway on both devices |
| Intermittent connectivity that flips every few seconds | Duplicate IP address | Check ARP tables and switch MAC table for flapping; locate the duplicates |
| Device shows 169.254.x.x address | DHCP failure | Check DHCP server, relay, VLAN, and link |
| Cross-subnet traffic fails, local works | Missing or wrong default gateway, firewall rule, or route | Test with traceroute, check gateway interface and ACLs |
| Discovery tool cannot find a device | Device in another subnet or VLAN, Layer 2 discovery does not cross routers | Use a host in the same VLAN or a vendor tool with directed addressing |
| Large transfers fail, pings pass | MTU or path MTU discovery blocked | Allow ICMP fragmentation-needed messages, check MTU settings |
| Multicast I/O fails across a router | TTL 1 or no multicast routing | Keep producers and consumers in one subnet or configure multicast routing with correct TTL |
| Machine cannot be added to plant network | Identical subnet on several machines | Use NAT gateway or re-address |

### Design Guidelines

- Use RFC 1918 private space for control networks and coordinate blocks with enterprise IT from the beginning.
- Map one subnet to one VLAN, and size subnets for growth with aligned, hierarchical blocks that allow route summarization.
- Choose prefix lengths deliberately: /24 is convenient but not mandatory, and smaller subnets (for example /26 or /27) limit broadcast domains and blast radius.
- Keep cyclic real-time traffic and its Layer 2 discovery inside a single subnet; route only non-real-time or IP-based traffic.
- Assign static addresses or DHCP reservations to controllers, infrastructure, and other critical devices; use pools only for service devices.
- Always configure mask and gateway explicitly; never rely on classful defaults.
- Maintain an IPAM register and keep it synchronized with the network configuration.
- Use /30 or /31 for point-to-point router links, and /32 for loopback or management addresses.
- Avoid public address space on control networks, and prevent accidental overlap with remote-access VPN pools.
- Enforce zone boundaries with firewalls, disable directed-broadcast forwarding, and apply anti-spoofing filters.
- For identical machine builds, plan a NAT gateway or a per-machine address scheme before delivery.
- Plan for IPv6 coexistence where enterprise policy requires it, without assuming control devices support it.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Identical default subnets on many machines | Address conflicts on integration | NAT gateway or re-addressing plan |
| Subnets too small with no growth reserve | Re-addressing projects | Size with 30% to 50% headroom |
| Non-aligned or scattered blocks | No summarization, long routing tables and firewall lists | Hierarchical, aligned allocation |
| Mask mismatch between devices | Asymmetric or partial connectivity | Verify masks and use configuration templates |
| Forgetting the gateway or using the wrong one | No cross-subnet communication | Check gateway within the subnet and its reachability |
| Duplicate IPs from DHCP pool overlapping static addresses | Intermittent failures | Exclude static ranges from pools, use reservations |
| Expecting Layer 2 discovery across routers | Tools cannot find devices | Discover from the same VLAN or use directed addressing |
| Routing PROFINET RT or other Layer 2 real-time traffic | Communication failure | Keep controller and devices in one VLAN |
| Overlap with enterprise or VPN ranges | Routing conflicts, remote access failure | Coordinate and register address space with IT |
| Treating NAT as security | False sense of protection | Combine with firewall policy and IEC 62443 zoning |

### Limitations and Caveats

- Device behavior (default masks, DHCP and BOOTP options, rotary-switch addressing, TTL defaults, multicast group derivation) is vendor- and protocol-specific; confirm in device documentation and protocol specifications.
- Address examples and block plans are illustrative; real plans depend on plant size, enterprise constraints, and organizational policy.
- The IPv4 address space is exhausted publicly, but private space is ample for plants; IPv6 adoption in control networks is gradual and depends on device support.
- Timing, latency, and throughput effects of routing (for example, Layer 3 switching versus firewall inspection) depend on equipment and configuration.

**Key Points (Summary)**

- An IPv4 address is 32 bits split by a mask or CIDR prefix into network and host parts; network ID = address AND mask; broadcast = all host bits set.
- Usable hosts per subnet equal $2^{32-p} - 2$ (with /31 and /32 special cases); subnetting borrows host bits, and VLSM sizes each subnet to its need.
- CIDR enables route summarization when blocks are contiguous and aligned, simplifying routing and firewall rules.
- Hosts compare the destination against their own network to decide between direct delivery (ARP) and the default gateway; routers use longest-prefix matching.
- Static addressing, DHCP reservations, PROFINET DCP, and device-switch addressing are common industrial assignment methods; duplicate addresses and mask mismatches are frequent faults.
- Private RFC 1918 space, hierarchical planning, one subnet per VLAN, and firewall-enforced zone boundaries form the basis of secure, maintainable industrial addressing.

**Conclusion**

IPv4 addressing, subnetting, and CIDR give industrial networks the structure needed to size broadcast domains, route between zones, summarize routes, and enforce security policy. Reliable designs use aligned, hierarchical private address blocks coordinated with IT, one subnet per VLAN, explicit masks and gateways, documented assignment methods, and verification by ping, ARP, and traceroute during commissioning, while keeping real-time Layer 2 traffic inside a single subnet.

**Related Topics**

- IPv6 addressing and coexistence in industrial networks
- VLANs and 802.1Q tagging
- Routing fundamentals: static routes, OSPF, and Layer 3 switching
- DHCP, BOOTP, and PROFINET DCP address assignment
- NAT and machine gateway design
- IGMP, multicast routing, and EtherNet/IP multicast behavior
- Firewall rule design and IEC 62443 zones and conduits
- IP address management (IPAM) and network documentation
## IPv4 Addressing, Subnetting, and CIDR


### Introduction and Scope

IPv4 addressing is the Layer 3 identification scheme that lets industrial devices such as PLCs, drives, HMIs, I/O blocks, cameras, historians, and engineering stations find each other across switched and routed networks. **Subnetting** divides an address block into smaller networks. **CIDR (Classless Inter-Domain Routing)** replaced the original class-based scheme with variable-length prefixes, which allows flexible allocation and route aggregation.

This topic covers:

- **Address structure**: 32-bit addresses, dotted-decimal notation, network and host portions.
- **Classful addressing** (historical) and **CIDR** (current practice).
- **Subnet masks, prefix lengths, and wildcard masks.**
- **Subnetting procedures**: fixed-length subnetting, Variable-Length Subnet Masking (VLSM), and supernetting (route aggregation).
- **Special-purpose address ranges**: private (RFC 1918), loopback, link-local, multicast, shared address space, and documentation ranges.
- **Address planning for industrial networks**: cell/area zones, device-type ranges, IEC 62443 zone and conduit alignment, and NAT for machine builders.
- **Industrial protocol considerations**: EtherNet/IP, PROFINET, Modbus/TCP, and multicast I/O.
- **Tooling, automation, verification, and troubleshooting.**

Command examples use Linux `ip`/`ipcalc`-style tools, Cisco IOS-style CLI, and Python's `ipaddress` module. Syntax and defaults vary by vendor, platform, and software release, so verify against the documentation for the specific device.

### Industrial Context: Why Addressing Design Matters

Industrial networks tend to live for decades, are changed incrementally, and are maintained by mixed OT and IT teams. Poor addressing decisions are expensive to correct because device IP addresses are often hard-coded in PLC programs, drive parameters, HMI tag databases, and historian configurations.

| Concern | Relevance to IPv4 addressing |
| --- | --- |
| Long lifecycle | Addresses assigned at commissioning may stay in place for 20 years or more. Plan for growth. |
| Static addressing | PLCs, drives, and remote I/O are mostly statically addressed. Changing a subnet may mean reprogramming and revalidating. |
| Duplicate machines | OEMs ship identical machines, each using the same internal addresses (for example `192.168.1.x`). Integrating several machines into one plant causes conflicts unless NAT or re-addressing is planned. |
| Segmentation | IEC 62443 zones and conduits map naturally onto subnets, which are then enforced by routers, Layer 3 switches, and firewalls. |
| Broadcast domain size | ARP, DHCP, and discovery protocols (such as EtherNet/IP ListIdentity and PROFINET DCP, which is Layer 2) consume bandwidth and CPU in large flat networks. |
| Troubleshooting | A readable, structured plan lets a technician identify the device type and location from the address alone. |
| Security | Address plans determine firewall rule granularity, ACL size, and how easily a compromise can spread. |
| Mergers and IT/OT convergence | Overlap with enterprise IT ranges is a frequent integration problem. |

### Address Structure

An IPv4 address is a 32-bit unsigned integer, written as four 8-bit **octets** in decimal, separated by dots:

$$192.168.10.25 = 11000000.10101000.00001010.00011001_2$$

As a single integer:

$$192 \times 2^{24} + 168 \times 2^{16} + 10 \times 2^{8} + 25 = 3{,}232{,}238{,}617$$

An address has two logical parts:

| Part | Purpose |
| --- | --- |
| **Network prefix** | Identifies the subnet. All hosts in the same subnet share it. |
| **Host identifier** | Identifies a device within that subnet. |

The boundary between the two is defined by the **subnet mask** or the **prefix length**.

### Classful Addressing (Historical Context)

Before CIDR (RFC 1519, 1993), addresses were divided into fixed classes by their leading bits.

| Class | Leading bits | First octet range | Default mask | Networks | Hosts per network |
| --- | --- | --- | --- | --- | --- |
| A | `0` | 1 to 126 | /8 (255.0.0.0) | 126 | 16,777,214 |
| B | `10` | 128 to 191 | /16 (255.255.0.0) | 16,384 | 65,534 |
| C | `110` | 192 to 223 | /24 (255.255.255.0) | 2,097,152 | 254 |
| D | `1110` | 224 to 239 | n/a | Multicast | n/a |
| E | `1111` | 240 to 255 | n/a | Reserved/experimental | n/a |

The first-octet value 127 is reserved for loopback.

Classful addressing wasted address space, because organizations received blocks that were too large (Class B) or too small (Class C). Modern equipment does not use classes for forwarding. However, class terminology survives in legacy documentation, some industrial device configuration tools that default to a class-based mask (for example `255.255.255.0` for any `192.168.x.x` address), and in conversation. Treat "Class C" as shorthand for "a /24", and do not rely on it for forwarding behavior.

### Subnet Masks and Prefix Length

A **subnet mask** is a 32-bit value with contiguous 1 bits for the network portion and 0 bits for the host portion. The **prefix length** (CIDR notation) is the number of 1 bits, written after a slash.

| Prefix | Subnet mask | Binary (last significant octet shown) |
| --- | --- | --- |
| /8 | 255.0.0.0 | `11111111.00000000.00000000.00000000` |
| /16 | 255.255.0.0 | `11111111.11111111.00000000.00000000` |
| /24 | 255.255.255.0 | `11111111.11111111.11111111.00000000` |
| /25 | 255.255.255.128 | `...10000000` |
| /26 | 255.255.255.192 | `...11000000` |
| /27 | 255.255.255.224 | `...11100000` |
| /28 | 255.255.255.240 | `...11110000` |
| /29 | 255.255.255.248 | `...11111000` |
| /30 | 255.255.255.252 | `...11111100` |
| /31 | 255.255.255.254 | `...11111110` |
| /32 | 255.255.255.255 | `...11111111` |

Masks must be **contiguous**. A mask such as `255.0.255.0` is not valid under CIDR, and most modern equipment rejects it.

#### Wildcard Masks

A **wildcard mask** is the bitwise inverse of the subnet mask. Cisco-style ACLs and some routing protocol configurations use wildcard masks, where a 0 bit means "must match" and a 1 bit means "ignore".

$$\text{wildcard} = 255.255.255.255 - \text{subnet mask}$$

For /26 (`255.255.255.192`), the wildcard mask is `0.0.0.63`.

#### Core Calculations

For a subnet with prefix length $p$:

$$\text{Total addresses} = 2^{32-p}$$



$$\text{Usable host addresses} = 2^{32-p} - 2 \quad (p \le 30)$$

The two reserved addresses are the **network address** (all host bits 0) and the **directed broadcast address** (all host bits 1).

$$\text{Network address} = \text{IP} \ \&\ \text{mask}$$



$$\text{Broadcast address} = \text{network address} \ |\ \text{wildcard}$$



$$\text{Block size (increment) in the interesting octet} = 256 - \text{mask value in that octet}$$

| Prefix | Total addresses | Usable hosts | Typical industrial use |
| --- | --- | --- | --- |
| /24 | 256 | 254 | A cell or area network |
| /25 | 128 | 126 | Medium cell |
| /26 | 64 | 62 | Small line or cell |
| /27 | 32 | 30 | Machine network |
| /28 | 16 | 14 | Small machine or skid |
| /29 | 8 | 6 | Very small machine, DMZ segment |
| /30 | 4 | 2 | Point-to-point router link |
| /31 | 2 | 2 (RFC 3021) | Point-to-point link, where supported |
| /32 | 1 | 1 | Loopback or host route |

A /31 has no network or broadcast address and carries two usable addresses on point-to-point links (RFC 3021). Support varies by device, so verify it before use.

**Example: Network, Broadcast, and Host Range**

Given host `10.20.35.77/26`:

1. Mask: `255.255.255.192`. The interesting octet is the fourth, with block size $256 - 192 = 64$.
2. Subnet boundaries in the fourth octet are 0, 64, 128, 192. The value 77 falls in the block starting at 64.
3. Network address: `10.20.35.64`
4. Broadcast address: `10.20.35.127` ($64 + 63$)
5. Usable range: `10.20.35.65` to `10.20.35.126` (62 hosts)

### CIDR (Classless Inter-Domain Routing)

CIDR (RFC 4632) removes class boundaries and allows any prefix length from /0 to /32. Two benefits follow:

- **Efficient allocation**: a block can match actual need (for example a /28 for 14 hosts instead of a full /24).
- **Route aggregation (supernetting)**: contiguous blocks can be advertised as one summary route, which shrinks routing tables.

#### Route Aggregation

Several contiguous, power-of-two-aligned subnets can be summarized into one prefix when they share the same leading bits.

**Example**

Four /24 networks: `10.10.4.0/24`, `10.10.5.0/24`, `10.10.6.0/24`, `10.10.7.0/24`.

Third octet in binary:

| Network | Third octet (binary) |
| --- | --- |
| 10.10.4.0/24 | `00000100` |
| 10.10.5.0/24 | `00000101` |
| 10.10.6.0/24 | `00000110` |
| 10.10.7.0/24 | `00000111` |

The first 6 bits of the third octet (`000001`) are common. The summary prefix length is $8 + 8 + 6 = 22$, so the summary is `10.10.4.0/22`.

A block can only be summarized exactly when the number of networks is a power of two and the first network address is aligned on that block boundary. For instance, `10.10.5.0/24` through `10.10.8.0/24` cannot be expressed as one /22, because `10.10.5.0` is not on a /22 boundary.

**Longest prefix match.** When a router has several routes that match a destination, it chooses the route with the **longest prefix**, meaning the most specific match. A host route (/32) overrides a /24, which overrides a default route (`0.0.0.0/0`).

### Subnetting Procedures

#### Fixed-Length Subnetting

To divide a block into $N$ equal subnets, borrow $b$ host bits where:

$$b = \lceil \log_2 N \rceil$$

The new prefix length is $p_{new} = p_{old} + b$, and each subnet contains $2^{32-p_{new}}$ addresses.

**Example**

Divide `172.16.0.0/16` into at least 20 subnets.

- $b = \lceil \log_2 20 \rceil = 5$, giving $2^5 = 32$ subnets.
- New prefix: $16 + 5 = /21$... which is incorrect for this calculation. The correct new prefix is $16 + 5 = /21$ only when borrowing 5 bits from the host portion: $p_{new} = 16 + 5 = 21$. Each subnet has $2^{32-21} = 2048$ addresses (2046 usable).
- Subnet increment in the third octet: $256 - 248 = 8$, so subnets are `172.16.0.0/21`, `172.16.8.0/21`, `172.16.16.0/21`, and so on up to `172.16.248.0/21`.

#### Variable-Length Subnet Masking (VLSM)

VLSM assigns **different prefix lengths** to different subnets within the same parent block, matching size to need. The standard procedure:

1. List every subnet and its required host count (include growth, router/gateway interfaces, and any virtual or redundant addresses).
2. Compute the smallest prefix that fits each: the smallest $h$ such that $2^h - 2 \ge \text{hosts}$, then $p = 32 - h$.
3. **Sort from largest to smallest.**
4. Allocate sequentially from the start of the parent block, aligning each subnet on its own size boundary.
5. Record the remaining free space for future use.

**Example: Plant Addressing from `10.50.0.0/22`**

Requirements:

| Subnet | Hosts needed | Prefix required |
| --- | --- | --- |
| Line 1 control (PLCs, drives, I/O) | 100 | /25 ($2^7 - 2 = 126$) |
| Line 2 control | 60 | /26 ($2^6 - 2 = 62$) |
| SCADA servers and historians | 30 | /27 ($2^5 - 2 = 30$) |
| HMI and operator stations | 25 | /27 |
| Management (switches, firewalls) | 12 | /28 ($2^4 - 2 = 14$) |
| Router point-to-point links (3) | 2 each | /30 each |

Allocation, largest to smallest:

| Subnet | Network | Mask | Usable range | Broadcast |
| --- | --- | --- | --- | --- |
| Line 1 control | 10.50.0.0/25 | 255.255.255.128 | .0.1 to .0.126 | 10.50.0.127 |
| Line 2 control | 10.50.0.128/26 | 255.255.255.192 | .0.129 to .0.190 | 10.50.0.191 |
| SCADA servers | 10.50.0.192/27 | 255.255.255.224 | .0.193 to .0.222 | 10.50.0.223 |
| HMI stations | 10.50.0.224/27 | 255.255.255.224 | .0.225 to .0.254 | 10.50.0.255 |
| Management | 10.50.1.0/28 | 255.255.255.240 | .1.1 to .1.14 | 10.50.1.15 |
| Link A | 10.50.1.16/30 | 255.255.255.252 | .1.17 to .1.18 | 10.50.1.19 |
| Link B | 10.50.1.20/30 | 255.255.255.252 | .1.21 to .1.22 | 10.50.1.23 |
| Link C | 10.50.1.24/30 | 255.255.255.252 | .1.25 to .1.26 | 10.50.1.27 |

The block from `10.50.1.28` through `10.50.3.255` remains free, which is well over half of the parent /22 and can absorb future lines.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="100%" role="img" font-family="Arial, Helvetica, sans-serif">
<title>VLSM Allocation of 10.50.0.0/22 (svg_diagram)</title>
<rect x="0" y="0" width="780" height="330" fill="#ffffff" stroke="#999999" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">VLSM Allocation of 10.50.0.0/22 (svg_diagram)</text>

<text x="20" y="62" font-size="12" fill="`#111111`">First /24 (10.50.0.0/24): 256 addresses</text>

<rect x="20" y="70" width="368" height="44" fill="`#2b5cab`" stroke="`#111111`" />

<text x="204" y="97" text-anchor="middle" font-size="12" fill="`#ffffff`">Line 1 control /25 (128)</text>

<rect x="388" y="70" width="184" height="44" fill="`#2e8b3d`" stroke="`#111111`" />

<text x="480" y="97" text-anchor="middle" font-size="12" fill="`#ffffff`">Line 2 /26 (64)</text>

<rect x="572" y="70" width="92" height="44" fill="`#a87400`" stroke="`#111111`" />

<text x="618" y="97" text-anchor="middle" font-size="11" fill="`#ffffff`">SCADA /27</text>

<rect x="664" y="70" width="92" height="44" fill="`#7a3fa0`" stroke="`#111111`" />

<text x="710" y="97" text-anchor="middle" font-size="11" fill="`#ffffff`">HMI /27</text>

<text x="20" y="152" font-size="12" fill="`#111111`">Second /24 (10.50.1.0/24): management and links, then free space</text>

<rect x="20" y="160" width="46" height="44" fill="`#b03030`" stroke="`#111111`" />

<text x="43" y="187" text-anchor="middle" font-size="10" fill="`#ffffff`">Mgmt</text>

<rect x="66" y="160" width="12" height="44" fill="`#444444`" stroke="`#111111`" />

<rect x="78" y="160" width="12" height="44" fill="`#444444`" stroke="`#111111`" />

<rect x="90" y="160" width="12" height="44" fill="`#444444`" stroke="`#111111`" />

<rect x="102" y="160" width="654" height="44" fill="`#eeeeee`" stroke="`#111111`" stroke-dasharray="5,3" />

<text x="430" y="187" text-anchor="middle" font-size="12" fill="`#111111`">Free for growth (10.50.1.28 to 10.50.1.255)</text>

<rect x="20" y="228" width="736" height="44" fill="#eeeeee" stroke="#111111" stroke-dasharray="5,3" />
<text x="388" y="255" text-anchor="middle" font-size="12" fill="#111111">10.50.2.0/24 and 10.50.3.0/24 entirely free (512 addresses)</text>

<text x="20" y="300" font-size="11" fill="`#111111`">Dark grey slivers: three /30 point-to-point links. Widths are approximate and not strictly to scale.</text>

</svg>

#### Address Allocation Flow

```mermaid
flowchart TD
    A["Collect subnet requirements and growth"] --> B["Compute smallest prefix per subnet"]
    B --> C["Sort subnets largest to smallest"]
    C --> D["Allocate sequentially, aligned to block size"]
    D --> E{"Fits inside parent block?"}
    E -- No --> F["Request larger parent block or reduce growth margin"]
    F --> B
    E -- Yes --> G["Reserve gateways, virtual IPs, and spare ranges"]
    G --> H["Document in IPAM and asset inventory"]
```

### Special-Purpose Address Ranges

| Range | CIDR | Purpose | Notes |
| --- | --- | --- | --- |
| `10.0.0.0` to `10.255.255.255` | 10.0.0.0/8 | Private (RFC 1918) | 16.7 million addresses |
| `172.16.0.0` to `172.31.255.255` | 172.16.0.0/12 | Private (RFC 1918) | 1 million addresses |
| `192.168.0.0` to `192.168.255.255` | 192.168.0.0/16 | Private (RFC 1918) | 65,536 addresses. Very common default for machine builders. |
| `100.64.0.0` to `100.127.255.255` | 100.64.0.0/10 | Shared address space for carrier-grade NAT (RFC 6598) | Appears on some cellular and ISP links |
| `127.0.0.0` to `127.255.255.255` | 127.0.0.0/8 | Loopback | Host-internal only |
| `169.254.0.0` to `169.254.255.255` | 169.254.0.0/16 | Link-local (RFC 3927) | Self-assigned when DHCP is unavailable. Seeing this on a device usually indicates a failed DHCP lease. |
| `224.0.0.0` to `239.255.255.255` | 224.0.0.0/4 | Multicast | See below |
| `240.0.0.0` to `255.255.255.254` | 240.0.0.0/4 | Reserved | Not for general use |
| `255.255.255.255` | /32 | Limited broadcast | Not forwarded by routers |
| `0.0.0.0` | /32 or /8 | "This host" or unspecified | Used as a source during DHCP and as the default route |
| `192.0.2.0/24`, `198.51.100.0/24`, `203.0.113.0/24` |  | Documentation (RFC 5737) | Use in examples and labs |
| `198.18.0.0/15` |  | Benchmarking (RFC 2544) | Used in test labs |

Addresses outside these reserved ranges are **public** and globally routable. Industrial devices should not be assigned public addresses unless a deliberate, firewalled design requires it.

#### Multicast Addressing

Multicast addresses (`224.0.0.0/4`) identify groups of receivers and are significant in industrial networks.

| Range | Purpose |
| --- | --- |
| `224.0.0.0/24` | Local network control block, never forwarded by routers (for example `224.0.0.1` all hosts, `224.0.0.2` all routers, `224.0.0.251` mDNS) |
| `224.0.1.0` to `238.255.255.255` | Globally scoped and other assignments |
| `239.0.0.0/8` | Administratively scoped (RFC 2365), analogous to private addressing |

EtherNet/IP implicit (I/O) messaging commonly uses multicast for produced data. The group address is derived by the device from its IP address in a range defined by the CIP specification, within `239.192.0.0/14` by default, and can be configured. [Verify the default multicast allocation algorithm in the current ODVA specification.] Multicast frames map to Layer 2 addresses as `01:00:5E` plus the low 23 bits of the group address, so 32 IP multicast addresses share each MAC address:

$$\text{MAC} = 01{:}00{:}5E{:}\text{(low 23 bits of group IP)}$$

Without IGMP snooping and an IGMP querier, multicast I/O traffic is flooded to all ports in the VLAN, which can overload low-speed device ports.

#### Directed and Limited Broadcast

- **Limited broadcast** (`255.255.255.255`) reaches all hosts on the local segment and is not routed.
- **Directed broadcast** (the subnet's broadcast address, such as `10.50.0.127` for `10.50.0.64/26`) can in principle be forwarded by routers into the target subnet. Routers typically disable this by default for security (`no ip directed-broadcast` on Cisco IOS), because it enables amplification attacks.

### Industrial Address Planning

#### Principles

1. **Use private address space** from RFC 1918 and avoid overlapping with the enterprise IT, partner, or VPN ranges the plant must connect to.
2. **Make the plan hierarchical.** Encode site, area, and function in the address so that routes aggregate and firewall rules are short.
3. **Size subnets for growth** (commonly 25 to 50 percent spare capacity), but do not oversize broadcast domains.
4. **Align subnets to zones.** Each IEC 62443 security zone gets its own subnet or set of subnets, and conduits cross a router or firewall.
5. **Reserve ranges by device role** (for example, controllers at low host numbers, I/O at mid-range, spares at the high end).
6. **Reserve fixed addresses** for the default gateway (commonly the first or last usable address, applied consistently), virtual IPs, and redundant controller pairs.
7. **Document everything** in an IP address management (IPAM) tool or an authoritative asset inventory.

#### Hierarchical Plan Example

An illustrative encoding in the 10.0.0.0/8 range, using the second octet for the site and the third octet for the area and function:

| Octet | Meaning | Example |
| --- | --- | --- |
| 1st | `10` (private) | 10 |
| 2nd | Site or plant ID | 50 |
| 3rd | Area/line and function | 0 to 255 |
| 4th | Device | 1 to 254 |

[Inference] This is one common pattern, not a standard. Choose a scheme that matches the organization's size and tooling.

| Third-octet range | Function (example) |
| --- | --- |
| 0 to 9 | Infrastructure and management |
| 10 to 49 | Level 0/1 control networks (one /24 per cell) |
| 50 to 79 | Level 2 supervisory (SCADA, HMI) |
| 80 to 99 | Level 3 operations (historians, MES) |
| 100 to 119 | DMZ (industrial demilitarized zone) |
| 120 to 139 | Safety systems |
| 140 to 159 | Vendor remote access and maintenance |
| 200 to 255 | Spare and future |

Aligning functions to bit boundaries (for example, giving each range a power-of-two number of /24s) allows each category to be summarized with a single route or firewall object.

#### Host Address Conventions Within a Cell

| Host range (last octet) | Typical assignment |
| --- | --- |
| .1 | Default gateway (router or Layer 3 switch SVI) |
| .2 to .9 | Network infrastructure (switches, redundant gateways) |
| .10 to .49 | Controllers (PLC, motion controllers) |
| .50 to .149 | Field devices (I/O blocks, drives, sensors) |
| .150 to .199 | HMIs and engineering access points |
| .200 to .249 | Reserved for growth |
| .250 to .254 | Temporary commissioning and service laptops |

Consistent conventions allow a technician to infer a device's role from its address and to write compact ACLs.

#### Purdue Model Alignment

```mermaid
flowchart TB
    L4["Level 4/5: Enterprise IT (existing IT address space)"]
    DMZ["Level 3.5: Industrial DMZ (10.50.100.0/24 range)"]
    L3["Level 3: Site operations (10.50.80.0/22)"]
    L2["Level 2: Supervisory (10.50.50.0/22)"]
    L1["Level 1/0: Cell control networks (10.50.10.0/24 per cell)"]
    L4 -- "Firewall" --> DMZ
    DMZ -- "Firewall" --> L3
    L3 --> L2
    L2 -- "Router or L3 switch" --> L1
```

Each boundary between levels is a conduit where routing and filtering are applied, and a clear subnet per level keeps the filter rules short.

#### Avoiding the Common Collision: `192.168.1.0/24` and `192.168.0.0/24`

Many OEM machines ship with a default internal network such as `192.168.0.0/24` or `192.168.1.0/24`. Connecting ten identical machines to a plant network gives ten identical networks. Options:

| Approach | Description | Trade-off |
| --- | --- | --- |
| **Re-address** each machine | Change each machine's IP plan to unique plant subnets | Cleanest, but requires program and configuration changes, vendor cooperation, and possibly revalidation |
| **1:1 NAT** (static NAT) | A boundary router or firewall translates each machine's internal addresses to unique plant addresses | Keeps the machine unchanged. Adds a device and complexity. Some protocols that embed IP addresses in payloads (including some CIP and PROFINET behaviors) may not tolerate NAT. [Verify per protocol and vendor.] |
| **NAT with a dedicated machine-level router** | A small router or "machine gateway" per machine presents one plant-side address | Common in OEM and skid design. Check that the controller-to-controller protocols are supported across the NAT. |
| **Separate VLANs and routing domains** | Isolate identical subnets in different VRFs or VLANs | Requires Layer 3 capability and careful routing |

Ask machine suppliers for addressing flexibility **at order time**, and specify the plant address plan as part of the contract.

### Industrial Protocol Considerations

| Protocol | Addressing behavior |
| --- | --- |
| **EtherNet/IP (CIP)** | Devices are addressed by IP. TCP/UDP port 44818 carries explicit messaging and UDP 2222 carries implicit I/O. Devices may be assigned an address by BOOTP, DHCP, or static configuration through a tool. Implicit I/O often uses multicast, so IGMP snooping and querier configuration is needed. Time-to-live (TTL) of CIP multicast packets may be set to 1 by default on some devices, which prevents them from crossing a router. [Verify device-specific default and configure TTL where Layer 3 crossing is required.] |
| **PROFINET** | Device identity is the **station name**, and the IP address is assigned through DCP (Layer 2) or configured in the controller. Real-time cyclic data (PROFINET RT) is Layer 2 (EtherType `0x8892`) and **does not cross routers**. Only acyclic and engineering traffic (such as RPC over UDP) uses IP. Controllers and devices therefore normally share one subnet. |
| **Modbus/TCP** | TCP port 502. Standard unicast IP, and fully routable. Often used between subnets with a gateway. |
| **OPC UA** | TCP port 4840 by default (configurable). Routable, and the standard security modes work across subnets. |
| **IEC 61850 MMS** | TCP port 102. Routable. |
| **IEC 61850 GOOSE and Sampled Values** | Layer 2 multicast (EtherTypes `0x88B8` and `0x88BA`). Not routable by default, so they stay within a VLAN unless a specific routable variant (R-GOOSE) is used. |
| **S7comm / S7CommPlus** | TCP port 102 (S7comm), and routable. |
| **SNMP, syslog, NTP, SSH, HTTPS** | Standard routable IP services. |

Protocols that are Layer 2 only (PROFINET RT, GOOSE, SV, EtherCAT) determine **where the subnet and VLAN boundaries may fall**. Cyclic peers must share a broadcast domain, so the subnet design must keep them together.

### Default Gateway and Routing Basics

A host decides how to send a packet by comparing the destination to its own subnet:

```mermaid
flowchart TD
    A["Host wants to send to destination IP"] --> B{"(dest AND mask) equals (own network)?"}
    B -- Yes --> C["Destination is on-link: ARP for destination, deliver directly"]
    B -- No --> D{"Default gateway configured?"}
    D -- Yes --> E["ARP for gateway, send frame to gateway MAC"]
    D -- No --> F["No route: packet dropped, error returned"]
```

Consequences for industrial devices:

- A device with **no default gateway** can communicate only within its own subnet. This is often intentional and safe for cell-level devices that should not be reachable from outside.
- A **wrong subnet mask** causes devices to misjudge which addresses are local. A PLC configured as `/24` while the gateway believes the segment is `/25` may attempt to ARP for addresses that are actually remote, and conversely.
- Many industrial devices do not support multiple gateways, secondary addresses, or static routes. Plan the topology so that a single default gateway suffices, or use a router or gateway in the cell.

### Address Assignment Methods

| Method | Description | Industrial use |
| --- | --- | --- |
| **Static (manual)** | Address configured on the device | Dominant for PLCs, drives, I/O, and other fixed assets |
| **DHCP** | Server leases addresses, with options for gateway, DNS, NTP | Common for HMIs, laptops, cameras, and wireless clients |
| **DHCP reservation** | Server always assigns the same address to a MAC address or client identifier | Combines central management with stable addresses |
| **BOOTP** | Older protocol, a precursor to DHCP | Still used by some EtherNet/IP and legacy devices for initial commissioning |
| **DCP (PROFINET)** | Layer 2 protocol that sets the station name and IP | The engineering tool or controller assigns the IP |
| **DHCP Option 82 / port-based** | The switch inserts the port identity, so the server assigns the address based on the physical port | Allows swap-and-go replacement without reprogramming. Requires infrastructure support. |
| **Link-local (169.254.0.0/16)** | Automatic fallback | Usually a sign of a missing DHCP server |

[Inference] A common pattern is static addressing for all control-layer devices, with DHCP reservations (or static) for supervisory devices and a dynamic pool only for transient laptops and guests, in a separate subnet.

### Configuration Examples

#### Cisco-Style Layer 3 Switch: SVIs for Cell Subnets



```
ip routing

vlan 10
 name CELL1-CONTROL
vlan 50
 name SUPERVISORY

interface Vlan10
 description Cell 1 control network
 ip address 10.50.10.1 255.255.255.0
 no ip directed-broadcast
 no ip proxy-arp
 no shutdown

interface Vlan50
 description Supervisory network
 ip address 10.50.50.1 255.255.255.0
 no ip directed-broadcast
 no ip proxy-arp
 no shutdown

! Summary route toward the core for all cell networks
ip route 10.50.0.0 255.255.0.0 10.50.0.2
```

#### Linux Host Addressing

```bash
# Assign an address with a prefix length
sudo ip addr add 10.50.10.25/24 dev eth0
sudo ip link set eth0 up

# Default gateway
sudo ip route add default via 10.50.10.1

# Verify
ip -4 addr show dev eth0
ip route show
```

**Output**



```
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
    inet 10.50.10.25/24 scope global eth0
       valid_lft forever preferred_lft forever

default via 10.50.10.1 dev eth0
10.50.10.0/24 dev eth0 proto kernel scope link src 10.50.10.25
```

#### Static Route for an Aggregated Block



```
! Route four contiguous cell networks (10.50.12.0/24 through 10.50.15.0/24)
! with a single /22 summary
ip route 10.50.12.0 255.255.252.0 10.50.0.5
```

The summary is valid because `10.50.12.0` lies on a /22 boundary: $12 = 4 \times 3$, and the block spans 4 values in the third octet.

### Automation with Python

The standard library `ipaddress` module handles parsing, subnet calculation, and aggregation.

```python
import ipaddress
import math


def describe(cidr: str) -> dict:
    """Return key facts about an interface or network in CIDR notation."""
    iface = ipaddress.ip_interface(cidr)
    net = iface.network
    hosts = net.num_addresses - 2 if net.prefixlen <= 30 else net.num_addresses
    return {
        "address": str(iface.ip),
        "network": str(net.network_address),
        "mask": str(net.netmask),
        "wildcard": str(net.hostmask),
        "broadcast": str(net.broadcast_address),
        "prefix": net.prefixlen,
        "usable_hosts": hosts,
        "first_host": str(net.network_address + 1) if net.prefixlen <= 30 else "n/a",
        "last_host": str(net.broadcast_address - 1) if net.prefixlen <= 30 else "n/a",
        "is_private": net.is_private,
    }


def prefix_for_hosts(hosts: int) -> int:
    """Smallest prefix length that supports the given number of usable hosts."""
    host_bits = math.ceil(math.log2(hosts + 2))
    return 32 - host_bits


def vlsm_plan(parent: str, requirements: dict[str, int]) -> list[tuple[str, str, int]]:
    """Allocate subnets largest-first from a parent block."""
    parent_net = ipaddress.ip_network(parent)
    sized = sorted(((name, prefix_for_hosts(n)) for name, n in requirements.items()),
                   key=lambda item: item[1])  # smaller prefix number = larger subnet
    plan = []
    cursor = int(parent_net.network_address)
    parent_end = int(parent_net.broadcast_address)
    for name, prefix in sized:
        size = 2 ** (32 - prefix)
        if cursor % size:                      # align on block boundary
            cursor += size - (cursor % size)
        if cursor + size - 1 > parent_end:
            raise ValueError(f"Parent block {parent} exhausted while placing {name}")
        net = ipaddress.ip_network((cursor, prefix))
        plan.append((name, str(net), net.num_addresses - 2))
        cursor += size
    return plan


if __name__ == "__main__":
    for key, value in describe("10.20.35.77/26").items():
        print(f"{key:>12}: {value}")

    print()
    reqs = {
        "Line1-Control": 100, "Line2-Control": 60, "SCADA": 30,
        "HMI": 25, "Mgmt": 12, "LinkA": 2, "LinkB": 2, "LinkC": 2,
    }
    for name, net, usable in vlsm_plan("10.50.0.0/22", reqs):
        print(f"{name:<14} {net:<18} usable={usable}")

    print()
    nets = [ipaddress.ip_network(f"10.10.{i}.0/24") for i in range(4, 8)]
    print("Summary:", list(ipaddress.collapse_addresses(nets)))
```

**Output**



```
     address: 10.20.35.77
     network: 10.20.35.64
        mask: 255.255.255.192
    wildcard: 0.0.0.63
   broadcast: 10.20.35.127
      prefix: 26
 usable_hosts: 62
  first_host: 10.20.35.65
   last_host: 10.20.35.126
  is_private: True

Line1-Control  10.50.0.0/25       usable=126
Line2-Control  10.50.0.128/26     usable=62
SCADA          10.50.0.192/27     usable=30
HMI            10.50.0.224/27     usable=30
Mgmt           10.50.1.0/28       usable=14
LinkA          10.50.1.16/30      usable=2
LinkB          10.50.1.20/30      usable=2
LinkC          10.50.1.24/30      usable=2

Summary: [IPv4Network('10.10.4.0/22')]
```

### Overlap Detection and Plan Validation

Before deploying a plan, verify that no two subnets overlap and that every subnet sits inside its parent. Overlaps are a frequent cause of unexplained, intermittent communication failures.

```python
import ipaddress
from itertools import combinations


def find_overlaps(cidrs: list[str]) -> list[tuple[str, str]]:
    nets = [ipaddress.ip_network(c) for c in cidrs]
    return [(str(a), str(b)) for a, b in combinations(nets, 2) if a.overlaps(b)]


plan = ["10.50.10.0/24", "10.50.11.0/24", "10.50.10.128/25", "192.168.1.0/24"]
print(find_overlaps(plan))
```

**Output**



```
[('10.50.10.0/24', '10.50.10.128/25')]
```

### Verification and Monitoring

```bash
# Linux
ip -4 addr
ip route get 10.50.50.20
arping -I eth0 -c 3 10.50.10.1
ipcalc 10.50.10.0/24            # where ipcalc is installed
nmap -sn 10.50.10.0/24          # ping sweep, authorized networks only
```



```
! Cisco-style
show ip interface brief
show ip route
show ip route 10.50.50.20
show arp
show ip arp inspection
```

**Output**



```
Switch# show ip interface brief
Interface              IP-Address      OK? Method Status                Protocol
Vlan10                 10.50.10.1      YES manual up                    up
Vlan50                 10.50.50.1      YES manual up                    up
```

Output formats vary by platform and release.

Useful checks after deployment:

- Confirm that every host is configured with the **correct mask** for its subnet.
- Confirm there are **no duplicate addresses**. Duplicate IP detection through gratuitous ARP appears in logs on many operating systems and on devices that implement RFC 5227 Address Conflict Detection.
- Track free address space in an IPAM tool, and alert on subnets exceeding a utilization threshold such as 80 percent.
- Scan only networks and devices you are authorized to test, and use low-rate scans on fragile industrial gear.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Device cannot reach anything outside its subnet | No or wrong default gateway | Check the gateway address and that it lies inside the device's own subnet |
| Device reaches some hosts on the subnet but not others | Subnet mask mismatch on one side, so one host thinks the other is remote | Compare masks on both hosts and on the gateway interface |
| Intermittent connectivity and ARP flapping | **Duplicate IP address** | Check ARP tables for two MACs sharing one IP, review logs, and locate by switch port |
| Address `169.254.x.x` on a device | DHCP failure, or no DHCP server reachable | Verify the DHCP server, relay (`ip helper-address`), and VLAN |
| New device cannot communicate across a router | The gateway is not set, the device does not support routing, or Layer 2-only protocols (PROFINET RT, GOOSE) are being expected across the router | Place cyclic peers in the same subnet, or use a protocol designed for routed operation |
| EtherNet/IP implicit I/O works in one subnet but fails across a router | Multicast TTL set to 1, no multicast routing (PIM), or IGMP not configured | Use unicast connections, raise the multicast TTL if the device allows it, or enable multicast routing |
| Two identical machines conflict when connected | Same default internal address ranges | Re-address, or use 1:1 NAT or a machine-level router |
| Cannot reach the plant from a VPN or the IT network | Overlapping address ranges with the remote side | Renumber one side or apply NAT |
| Route summary advertises addresses that do not exist | Summarized a block that is not aligned or not fully owned | Verify the alignment and ownership of the summary range |
| Directed broadcast storms or amplification | `ip directed-broadcast` enabled | Disable directed broadcast on routed interfaces |
| Subnet is out of addresses | Undersized plan | Migrate to a larger prefix, add a secondary subnet, or move device groups to spare ranges |
| Wake-on-LAN or discovery tools fail across subnets | Limited broadcast is not routed | Use directed broadcast with care, a helper, or a tool that supports unicast discovery |

### Limitations

- IPv4 has about 4.3 billion addresses in total. Private ranges are sufficient for virtually all plant networks, but exhaustion of public IPv4 space affects remote access and cloud connectivity design.
- Industrial devices vary widely in IP stack capability. Many lack support for multiple gateways, secondary addresses, DHCP, static routes, and /31 point-to-point links. Check each device's capabilities before relying on them.
- NAT breaks end-to-end addressing and can interfere with protocols that carry IP addresses in their payloads. [Verify per protocol and vendor.]
- Subnet boundaries determine reachability for Layer 2-only protocols, so the addressing design must follow the protocol requirements and not just IP best practice.
- Address plans are only as good as their documentation. Without an IPAM or inventory, the plan degrades over time.
- IPv6 is not covered here. Industrial deployments commonly remain IPv4 for control-level devices, and IPv6 support in field devices varies. [Unverified] for any specific model.
- Behavior may vary by vendor, platform, and software version.

### Lab Validation Plan

Test in an isolated lab with authorized equipment only.

1. Configure two hosts in the same /24 and verify direct communication without a gateway.
2. Configure one host with a mismatched mask (for example /25 versus /24) and observe which destinations fail, to learn the symptom.
3. Create two VLANs with SVIs on a Layer 3 switch, set default gateways on hosts, and confirm inter-VLAN routing.
4. Apply a VLSM plan to a test block, configure each subnet, and verify that no overlaps occur using the Python validation script.
5. Advertise or configure a /22 summary and confirm reachability to all four member /24 networks, then test an unaligned summary and observe the effect.
6. Assign a duplicate IP address deliberately on two hosts and observe ARP, logs, and the connectivity symptoms.
7. Connect two copies of a device with identical default addresses behind a 1:1 NAT or a gateway, and test the intended protocol across it.
8. Test multicast I/O traffic across a router boundary with and without IGMP snooping and multicast routing, and record the behavior.
9. Verify that a PROFINET or GOOSE-type Layer 2 protocol does not cross the router, to confirm the subnet-boundary constraint.
10. Test DHCP assignment with a reservation, and with Option 82 port-based assignment if supported, to simulate device replacement.

**Key Points**

- An IPv4 address is 32 bits, split into a network prefix and a host identifier by the prefix length (CIDR) or subnet mask.
- A subnet with prefix length $p$ has $2^{32-p}$ addresses and $2^{32-p}-2$ usable hosts (for $p \le 30$), after excluding the network and broadcast addresses.
- Network address = IP AND mask. Broadcast = network OR wildcard. Block size = $256 -$ the mask value in the interesting octet.
- CIDR allows flexible allocation (VLSM) and aggregation (supernetting), but exact summarization requires a power-of-two number of aligned, contiguous blocks.
- Allocate VLSM subnets from largest to smallest, aligned on their own block boundaries, and keep spare space for growth.
- Use RFC 1918 private space, avoid overlap with IT and partner networks, and plan hierarchically so that zones summarize into single routes and short firewall rules.
- Layer 2-only industrial protocols (PROFINET RT, GOOSE, Sampled Values) keep cyclic peers in one subnet and VLAN, so the subnet design must respect them.
- OEM default addressing is a frequent collision source. Resolve it through contract requirements, re-addressing, or NAT.
- Document every allocation in an IPAM or asset inventory, validate for overlaps, and monitor utilization.

**Conclusion**

IPv4 addressing, subnetting, and CIDR give industrial network designers the tools to turn a plant's physical and security structure into a logical, scalable, and maintainable IP plan. The essential skills are binary and prefix arithmetic, VLSM allocation and aggregation, awareness of special-purpose ranges, and an understanding of how industrial protocols constrain subnet boundaries. A hierarchical plan aligned with zones and conduits, sized with growth margin, documented in an authoritative inventory, and validated for overlaps will remain workable for the long lifecycle of industrial assets and will make routing, filtering, troubleshooting, and IT/OT integration substantially easier.

**Related Topics**

- Default Gateways, Static Routing, and Inter-VLAN Routing
- DHCP, BOOTP, and Option 82 for Industrial Devices
- Network Address Translation (NAT and 1:1 NAT) for Machine Builders
- ARP, Duplicate Address Detection, and Address Conflict Detection (RFC 5227)
- IP Multicast, IGMP Snooping, and IGMP Querier
- IP Address Management (IPAM) and Asset Inventory for OT
- IEC 62443 Zones, Conduits, and Subnet Design
- Purdue Model and Industrial DMZ Architecture
- IPv6 Addressing for Industrial Networks
- Dynamic Routing Protocols (OSPF) in Plant Networks
- VRFs and Overlapping Address Space
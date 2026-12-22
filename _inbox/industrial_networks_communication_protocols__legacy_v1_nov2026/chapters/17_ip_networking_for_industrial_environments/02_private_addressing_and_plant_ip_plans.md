## Private Addressing and Plant IP Plans

<syllabot_broad_topic/>

### Introduction and Scope

Private addressing is the use of IP address ranges that are reserved for internal networks and are not routed on the public Internet. A **plant IP plan** is the documented, hierarchical scheme that assigns those private ranges to sites, areas, zones, device roles, and services across an industrial facility or an enterprise of facilities.

This topic covers:

- **Private and special-purpose IPv4 ranges**: RFC 1918, RFC 6598, link-local, and related reserved blocks.
- **Unique local IPv6 addresses (ULA)** as the IPv6 analogue.
- **Why plant networks use private space**, and what private space does and does not provide in terms of security.
- **Plan design principles**: hierarchy, summarization, growth, zone alignment, and role-based host ranges.
- **Reference plan patterns** for a single plant, a multi-site enterprise, and a machine-builder (OEM) environment.
- **Overlap problems**: duplicate OEM defaults, IT/OT merges, partner and VPN connectivity.
- **NAT strategies**: 1:1 NAT, NAT at the machine boundary, and the constraints of NAT on industrial protocols.
- **IPAM, documentation, validation, change control, and migration.**
- **Verification, automation, troubleshooting, and lab validation.**

Examples use Cisco IOS-style CLI, Linux tooling, and Python's `ipaddress` module. Syntax, defaults, and feature availability vary by vendor, platform, and software release, so verify against the documentation for the specific device.

### Industrial Context: Why Plant IP Plans Matter

Industrial IP addresses are often embedded in PLC programs, drive parameters, HMI tag databases, historian configurations, firewall rules, and safety documentation. Renumbering a running plant is a high-risk project, so the original plan must be sound.

| Concern | Relevance to private addressing and the plant plan |
| --- | --- |
| Asset lifetime | Devices stay in service for 15 to 25 years. The plan must outlast several generations of IT and OT staff. |
| Hard-coded addresses | Changing an address may require program edits, downloads, and revalidation, which may need a production outage. |
| Identical machines | OEMs ship copies of the same machine with the same internal addresses. Integrating them creates overlaps. |
| Zone and conduit security | IEC 62443 zones map to subnets, and a clean plan makes firewall and ACL rules short and auditable. |
| IT/OT convergence | Enterprise IT already uses large parts of RFC 1918 space. Overlap prevents routing between IT and OT. |
| Mergers, acquisitions, and plant additions | Combining networks exposes overlaps between independently designed plans. |
| Remote access and vendor connectivity | VPN-connected vendor and partner networks use private ranges that may collide with the plant's. |
| Operations and troubleshooting | A readable address reveals a device's site, area, and role, which speeds up fault finding. |
| Auditability | Regulators and auditors expect an accurate inventory that ties addresses to assets and zones. |

### Private and Special-Purpose IPv4 Address Space

#### RFC 1918 Private Ranges

| Block | Range | Addresses | Typical use |
| --- | --- | --- | --- |
| 10.0.0.0/8 | 10.0.0.0 to 10.255.255.255 | 16,777,216 | Large enterprise and multi-site plans |
| 172.16.0.0/12 | 172.16.0.0 to 172.31.255.255 | 1,048,576 | Medium plans, and often less used by IT, so useful for OT |
| 192.168.0.0/16 | 192.168.0.0 to 192.168.255.255 | 65,536 | Small networks, and the default for many OEM machines and consumer-grade equipment |

Packets with RFC 1918 source or destination addresses are not routable on the public Internet, and Internet service providers are expected to filter them. Reaching the Internet from a private network requires NAT or a proxy at the boundary.

#### Other Reserved Ranges Relevant to Plants

| Block | Purpose | Plant relevance |
| --- | --- | --- |
| 100.64.0.0/10 | Shared address space for carrier-grade NAT (RFC 6598) | Appears on some cellular, satellite, and ISP-provided links. Avoid using it internally, because it can collide with a provider's side of a remote-access link. |
| 169.254.0.0/16 | Link-local (RFC 3927) | A device that shows this address usually did not receive a DHCP lease. Not suitable for planned addressing. |
| 127.0.0.0/8 | Loopback | Host-internal only |
| 192.0.2.0/24, 198.51.100.0/24, 203.0.113.0/24 | Documentation (RFC 5737) | Use in documents, training material, and lab examples so that examples never collide with real addressing |
| 198.18.0.0/15 | Benchmarking (RFC 2544) | Use in test labs and traffic-generator setups |
| 224.0.0.0/4 | Multicast | `239.0.0.0/8` is administratively scoped (RFC 2365) and is the multicast equivalent of private space |
| 240.0.0.0/4 | Reserved | Do not use |

#### Private Does Not Mean Secure

Private addressing hides nothing from an attacker who is already inside the network or who reaches it through a VPN, a compromised jump host, or a remote-access product. It reduces exposure to **direct, unsolicited Internet traffic** only if the boundary device does not forward inbound connections. Security comes from segmentation, firewall policy, authentication, and monitoring. Treat private addressing as an address-management tool, not a security control.

#### Public Addresses in Plants

Industrial devices should not hold public IPv4 addresses unless a documented, firewalled design requires it. Internet-exposed industrial devices are routinely found by Internet-wide scanning services, and exposure of protocols such as Modbus/TCP or EtherNet/IP on public addresses is a recognized risk. [Inference] Where an external party must reach a plant system, an industrial DMZ with a brokered or proxied connection is the more defensible pattern than a public address on a controller.

### IPv6 Private Addressing (Unique Local Addresses)

IPv6 has no NAT-dependent private space in the RFC 1918 sense, but it defines **Unique Local Addresses (ULA)** in `fc00::/7` (RFC 4193). In practice, the locally assigned half `fd00::/8` is used.

| Field | Bits | Content |
| --- | --- | --- |
| Prefix | 8 | `fd` (locally assigned) |
| Global ID | 40 | Pseudo-random value generated for the site |
| Subnet ID | 16 | 65,536 subnets per site |
| Interface ID | 64 | Host portion |

The random 40-bit global ID makes collisions between independently built networks very unlikely, which is an advantage over IPv4 private space when merging networks. A ULA is typically written like `fd12:3456:789a:0010::/64`, where `fd12:3456:789a` is the global ID and `0010` is the subnet ID.

$$\text{Number of /64 subnets per ULA site} = 2^{16} = 65{,}536$$

Industrial support for IPv6 varies, and many controllers and I/O devices remain IPv4-only. [Unverified] for any specific device model. IPv6 is mentioned here for planning awareness, and the remainder of this topic focuses on IPv4.

### Design Principles for a Plant IP Plan

#### Principle 1: Choose a Block That Will Not Collide

Select the parent block after surveying every network the plant must connect to now or in the future.

| Network to check | Why |
| --- | --- |
| Enterprise IT ranges | Required for routing between IT and the industrial DMZ |
| Cloud and data-center ranges | For historians, analytics, and remote monitoring |
| VPN and remote-access pools | Vendor and employee remote access |
| Partner, supplier, and customer networks | Supplier-managed equipment and shared services |
| Other plants and acquired companies | Future consolidation |
| OEM machine defaults | `192.168.0.0/24`, `192.168.1.0/24`, `192.168.0.x`, `10.0.0.0/24`, and similar |
| Carrier-provided addresses | Cellular routers and WAN links using `100.64.0.0/10` or `192.168.x.x` |

A common outcome is that the enterprise IT team uses part of `10.0.0.0/8`, so the OT team selects a non-overlapping `10.x` sub-block assigned by the central IPAM authority, or uses `172.16.0.0/12`. The deciding factor is coordination, not the particular block.

#### Principle 2: Make the Plan Hierarchical

A hierarchy lets each level be summarized by a single prefix, which shortens routing tables and firewall rules and lets the address itself carry meaning.

$$\text{Prefix length of a level} = \text{prefix of parent} + \text{bits allocated to that level}$$

For example, in `10.0.0.0/8`, allocating the second octet to site and the third octet to area gives:

| Level | Prefix | Count | Addresses each |
| --- | --- | --- | --- |
| Enterprise | 10.0.0.0/8 | 1 | 16,777,216 |
| Site | /16 | 256 | 65,536 |
| Area/function | /24 | 256 per site | 256 |
| Device | /32 | 254 per area | 1 |

#### Principle 3: Align Subnets with Zones and Conduits

Each IEC 62443 security zone should map to one subnet or a small, summarizable group of subnets. A conduit is then a routed, filtered path between two prefixes, and the firewall policy can name whole zones instead of individual hosts.

#### Principle 4: Size for Growth, but Keep Broadcast Domains Reasonable

Plan 25 to 50 percent spare capacity per subnet, and leave whole unallocated blocks for new lines. [Inference] A /24 per cell is a common and manageable size. Very large flat subnets increase broadcast and multicast load and enlarge the failure domain, and very small subnets create routing and rule overhead.

Required prefix for $H$ hosts including growth:

$$h = \lceil \log_2 (H + 2) \rceil, \qquad p = 32 - h$$

**Example**

A cell with 70 devices today and 40 percent growth needs $H = 70 \times 1.4 = 98$ hosts. Then $h = \lceil \log_2 100 \rceil = 7$, so $p = 25$, a /25 with 126 usable addresses.

#### Principle 5: Align on Power-of-Two Boundaries

Allocate blocks that start on their own size boundary so that groups of subnets can be summarized exactly. Four /24s summarize to one /22 only if the first begins on a /22 boundary. For example, `10.50.8.0/24` through `10.50.11.0/24` summarize to `10.50.8.0/22` because $8$ is a multiple of $4$.

#### Principle 6: Reserve Space by Function

Leave gaps between functional groups so that each group can grow without colliding with the next one.

#### Principle 7: Standardize Host Conventions

Define one convention for host numbers and apply it everywhere.

| Host range (last octet of a /24) | Typical assignment |
| --- | --- |
| .1 | Default gateway |
| .2 to .9 | Network infrastructure (switches, redundant gateway addresses) |
| .10 to .49 | Controllers |
| .50 to .149 | Field devices (I/O, drives, sensors) |
| .150 to .199 | HMIs, panels, engineering access |
| .200 to .249 | Spare |
| .250 to .254 | Commissioning and service access |

The specific ranges are a convention and not a standard. Consistency matters more than the particular choice.

#### Principle 8: Separate Management from Production

Place switch, firewall, and controller management interfaces on a dedicated management subnet, reachable only from authorized management hosts.

#### Principle 9: Document Before Deploying

Record every allocation in an IPAM tool or a version-controlled inventory before configuring a device, including owner, purpose, zone, VLAN, and date.

### Reference Plan: Single Plant

An illustrative plan within a site block of `10.50.0.0/16`. [Inference] The ranges below are an example pattern and not a standard.

| Function | Third-octet range | Prefix | Notes |
| --- | --- | --- | --- |
| Infrastructure and management | 0 to 7 | 10.50.0.0/21 | Switch, firewall, and controller management, plus point-to-point links |
| Cell/line control networks (Level 0/1) | 16 to 63 | 10.50.16.0/20 and 10.50.32.0/19 | One /24 per cell, with space for 48 cells |
| Supervisory (Level 2) | 64 to 79 | 10.50.64.0/20 | HMIs, SCADA servers |
| Operations (Level 3) | 80 to 95 | 10.50.80.0/20 | Historians, MES, application servers |
| Industrial DMZ (Level 3.5) | 96 to 99 | 10.50.96.0/22 | Jump hosts, patch and file transfer servers, replicated historians |
| Safety systems | 100 to 103 | 10.50.100.0/22 | Isolated safety networks |
| Vendor and remote maintenance | 104 to 111 | 10.50.104.0/21 | Vendor access terminations, quarantine |
| Wireless and mobile | 112 to 119 | 10.50.112.0/21 | Handhelds, AGVs, wireless clients |
| Guest and contractor | 120 to 127 | 10.50.120.0/21 | Untrusted devices, internet-only |
| Spare and future | 128 to 255 | 10.50.128.0/17 | Unallocated reserve |

Every functional group begins on a power-of-two boundary matching its size, so each group summarizes to a single prefix.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="100%" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Plant IP Plan Hierarchy for 10.50.0.0/16 (svg_diagram)</title>
<rect x="0" y="0" width="800" height="420" fill="#ffffff" stroke="#999999" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Plant IP Plan Hierarchy for 10.50.0.0/16 (svg_diagram)</text>
<rect x="300" y="44" width="200" height="40" rx="6" fill="#2b5cab" stroke="#111111" />
<text x="400" y="69" text-anchor="middle" font-size="13" fill="#ffffff">Site block 10.50.0.0/16</text>
<line x1="400" y1="84" x2="400" y2="104" stroke="#111111" />
<line x1="90" y1="104" x2="710" y2="104" stroke="#111111" />
<line x1="90" y1="104" x2="90" y2="124" stroke="#111111" />
<line x1="240" y1="104" x2="240" y2="124" stroke="#111111" />
<line x1="400" y1="104" x2="400" y2="124" stroke="#111111" />
<line x1="560" y1="104" x2="560" y2="124" stroke="#111111" />
<line x1="710" y1="104" x2="710" y2="124" stroke="#111111" />
<rect x="20" y="124" width="140" height="64" rx="6" fill="#b03030" stroke="#111111" />
<text x="90" y="150" text-anchor="middle" font-size="12" fill="#ffffff">Infrastructure</text>
<text x="90" y="170" text-anchor="middle" font-size="11" fill="#ffffff">10.50.0.0/21</text>
<rect x="170" y="124" width="140" height="64" rx="6" fill="#2e8b3d" stroke="#111111" />
<text x="240" y="150" text-anchor="middle" font-size="12" fill="#ffffff">Cell control L0/1</text>
<text x="240" y="170" text-anchor="middle" font-size="11" fill="#ffffff">10.50.16.0/20 and up</text>
<rect x="330" y="124" width="140" height="64" rx="6" fill="#a87400" stroke="#111111" />
<text x="400" y="150" text-anchor="middle" font-size="12" fill="#ffffff">Supervisory L2</text>
<text x="400" y="170" text-anchor="middle" font-size="11" fill="#ffffff">10.50.64.0/20</text>
<rect x="490" y="124" width="140" height="64" rx="6" fill="#7a3fa0" stroke="#111111" />
<text x="560" y="150" text-anchor="middle" font-size="12" fill="#ffffff">Operations L3</text>
<text x="560" y="170" text-anchor="middle" font-size="11" fill="#ffffff">10.50.80.0/20</text>
<rect x="640" y="124" width="140" height="64" rx="6" fill="#444444" stroke="#111111" />
<text x="710" y="150" text-anchor="middle" font-size="12" fill="#ffffff">Industrial DMZ</text>
<text x="710" y="170" text-anchor="middle" font-size="11" fill="#ffffff">10.50.96.0/22</text>
<rect x="20" y="214" width="140" height="64" rx="6" fill="#d9822b" stroke="#111111" />
<text x="90" y="240" text-anchor="middle" font-size="12" fill="#ffffff">Safety</text>
<text x="90" y="260" text-anchor="middle" font-size="11" fill="#ffffff">10.50.100.0/22</text>
<rect x="170" y="214" width="140" height="64" rx="6" fill="#1f7a8c" stroke="#111111" />
<text x="240" y="240" text-anchor="middle" font-size="12" fill="#ffffff">Vendor access</text>
<text x="240" y="260" text-anchor="middle" font-size="11" fill="#ffffff">10.50.104.0/21</text>
<rect x="330" y="214" width="140" height="64" rx="6" fill="#5b6c2f" stroke="#111111" />
<text x="400" y="240" text-anchor="middle" font-size="12" fill="#ffffff">Wireless / mobile</text>
<text x="400" y="260" text-anchor="middle" font-size="11" fill="#ffffff">10.50.112.0/21</text>
<rect x="490" y="214" width="140" height="64" rx="6" fill="#8a4b4b" stroke="#111111" />
<text x="560" y="240" text-anchor="middle" font-size="12" fill="#ffffff">Guest / contractor</text>
<text x="560" y="260" text-anchor="middle" font-size="11" fill="#ffffff">10.50.120.0/21</text>
<rect x="640" y="214" width="140" height="64" rx="6" fill="#eeeeee" stroke="#111111" stroke-dasharray="5,3" />
<text x="710" y="240" text-anchor="middle" font-size="12" fill="#111111">Spare / future</text>
<text x="710" y="260" text-anchor="middle" font-size="11" fill="#111111">10.50.128.0/17</text>

<text x="20" y="320" font-size="12" fill="`#111111`">Each functional block begins on a boundary equal to its own size, so it can be summarized by one route or one firewall object.</text>

<text x="20" y="342" font-size="12" fill="`#111111`">Cell networks are individual /24 subnets carved from the cell block, one per cell or line.</text>

<text x="20" y="364" font-size="12" fill="`#111111`">Large unallocated space at the top of the block (/17) remains available for future needs.</text>

</svg>

### Reference Plan: Multi-Site Enterprise

For several plants, add a site level above the area/function level. One pattern uses a regional or site allocation from the enterprise IPAM authority.

| Level | Example | Notes |
| --- | --- | --- |
| Enterprise OT block | `10.64.0.0/10` (illustrative) | A large, contiguous block that the IT team reserves exclusively for OT, so that one summary route covers all OT networks |
| Site | `/16` from the OT block, for example `10.64.0.0/16` for Plant A | Up to $2^{(16-10)} = 64$ sites in a /10 |
| Function | /20 or /21 groups inside the site | Same layout in every site |
| Cell | /24 | Same numbering in every site |

$$\text{Sites available} = 2^{(p_{site} - p_{enterprise})}$$

With a /10 enterprise OT block and /16 sites, $2^{6} = 64$ sites are possible.

Using the **same internal layout at every site** (only the site prefix changes) lets the same firewall templates, ACLs, and operator knowledge apply everywhere. The block `10.64.0.0/10` here is illustrative, and the real value depends on what the enterprise IT team has already allocated.

```mermaid
flowchart TD
    E["Enterprise OT block, for example 10.64.0.0/10"] --> A["Plant A 10.64.0.0/16"]
    E --> B["Plant B 10.65.0.0/16"]
    E --> C["Plant C 10.66.0.0/16"]
    E --> R["Reserved for future plants 10.67.0.0/16 and up"]
    A --> A1["Cell control 10.64.16.0/20"]
    A --> A2["Supervisory 10.64.64.0/20"]
    A --> A3["Industrial DMZ 10.64.96.0/22"]
    B --> B1["Cell control 10.65.16.0/20"]
    B --> B2["Supervisory 10.65.64.0/20"]
    B --> B3["Industrial DMZ 10.65.96.0/22"]
```

### Reference Plan: Machine Builder (OEM) and Skid Equipment

OEM machines are frequently delivered as self-contained systems with their own internal network, PLC, drives, HMI, and sometimes a camera system.

| Option | Approach | Considerations |
| --- | --- | --- |
| **Re-address into the plant plan** | The machine's internal network takes a plant-assigned subnet | Simplest operation, but the OEM must support the change and the controller programs must be updated and validated |
| **Machine-internal network behind a gateway** | The machine keeps a private internal subnet, and a router or Layer 3 gateway presents one plant-side address | Works well when only a few connections cross the boundary |
| **Machine-internal network with 1:1 NAT** | A NAT device maps each internal address to a unique plant address | Keeps the machine unchanged, but requires protocol compatibility testing |
| **VRF or isolated routing domain** | Identical subnets are kept in separate routing domains and reached through controlled interfaces | Requires Layer 3 capability and careful design |

Many OEM equipment manuals give a **default network** such as `192.168.0.0/24`. Include the following in the purchase specification:

- The plant's addressing plan, or a requirement that every device's address, mask, and gateway be configurable.
- A list of all IP-capable devices in the machine and the protocols they use.
- Statement of which connections must cross the machine boundary and in which direction.
- Requirements for DHCP, BOOTP, or static assignment behavior.
- Documentation of address settings in a machine-readable format for the IPAM or inventory.

### Handling Overlapping Address Space

Overlap occurs when two connected networks use the same or intersecting prefixes. Routers cannot distinguish them, so traffic to the overlapping range goes to only one of them.

#### Detecting Overlap

Two prefixes overlap if one contains the other. For prefixes $A$ and $B$ with the shorter prefix length $p_{min}$:

$$A \text{ overlaps } B \iff (A \,\&\, \text{mask}_{p_{min}}) = (B \,\&\, \text{mask}_{p_{min}})$$

#### Resolution Options

| Option | Description | Trade-off |
| --- | --- | --- |
| **Renumber** | Change one network's addressing | Permanent and cleanest, but costly and risky in a running plant |
| **Static NAT (1:1)** | Translate one side's addresses into a non-overlapping range | Fast to deploy. Adds a device, an extra address map, and potential protocol problems. |
| **Overlapping NAT (twice NAT)** | Translate both source and destination addresses | Needed when both sides overlap and cannot be changed. Complex to operate. |
| **VRF separation** | Keep each overlapping network in its own routing instance | Requires Layer 3 devices that support VRFs |
| **Proxy or application gateway** | Terminate sessions at a gateway that has addresses in both networks | Works for specific protocols, and needs protocol awareness |

#### IT/OT and Merger Scenarios

When a company acquires another, or when IT and OT plans collide:

1. **Inventory** every prefix in use on both sides, including those buried inside machines.
2. **Overlay** the prefixes using an overlap-detection tool.
3. **Prioritize** which overlaps matter, meaning which networks must communicate.
4. Use a **temporary NAT** to enable connectivity quickly, and plan a staged renumbering for the long term.

### NAT in Industrial Networks

#### NAT Types

| Type | Behavior | Typical use |
| --- | --- | --- |
| **Static NAT (1:1)** | Fixed mapping of one inside address to one outside address | Presenting identical machines with unique plant addresses |
| **Dynamic NAT** | Pool of outside addresses assigned on demand | Rare in OT |
| **PAT / NAPT** | Many inside addresses share one outside address, distinguished by port | Outbound-only access from a machine network to a server |
| **Port forwarding (static PAT)** | A specific outside port maps to an inside address and port | Single-service inbound access |

#### Constraints for Industrial Protocols

| Protocol or feature | NAT consideration |
| --- | --- |
| Modbus/TCP, OPC UA (with proper endpoint URL configuration), IEC 61850 MMS | Generally workable with 1:1 NAT or port mapping. OPC UA endpoint URLs and certificates reference host names or addresses, so the translated address must match the server's configured endpoint and certificate. [Verify per product.] |
| EtherNet/IP | Explicit messaging over TCP works across 1:1 NAT in many cases. Implicit I/O uses UDP and often multicast, and devices may embed their own IP address in connection parameters. [Verify per vendor and device.] |
| PROFINET | Cyclic real-time traffic is Layer 2 and does not traverse NAT or routers. Only acyclic RPC and engineering access cross a routed boundary, and behavior across NAT is device-dependent. [Verify per vendor.] |
| Multicast protocols | NAT devices rarely translate multicast, and multicast routing is a separate topic |
| SNMP, syslog, NTP | Source address changes affect ACLs and log attribution |
| Protocols with embedded addresses | Payload-embedded IP addresses are not rewritten by simple NAT, which causes connection failures |

Design rules:

- Prefer **no NAT** inside the plant. Use NAT only at defined boundaries.
- Keep a **translation table** in the IPAM so that every translated address is recorded.
- Test every protocol, including failover and reconnection, **across the NAT** before production use.
- Remember that NAT adds a stateful device whose failure, table limits, and timeouts can cause outages.

#### Cisco-Style Static NAT Example



```
interface GigabitEthernet0/1
 description Machine side (inside)
 ip address 192.168.1.254 255.255.255.0
 ip nat inside

interface GigabitEthernet0/2
 description Plant side (outside)
 ip address 10.50.20.5 255.255.255.0
 ip nat outside

! Map machine PLC 192.168.1.10 to plant address 10.50.20.110
ip nat inside source static 192.168.1.10 10.50.20.110
! Map machine HMI 192.168.1.20 to plant address 10.50.20.120
ip nat inside source static 192.168.1.20 10.50.20.120
```

NAT command forms, supported features, and hardware acceleration differ across platforms, and many industrial machine-gateway products provide NAT through a web interface rather than a CLI.

#### Linux Static 1:1 NAT Example

```bash
# Enable forwarding
sudo sysctl -w net.ipv4.ip_forward=1

# Inbound: plant-side 10.50.20.110 reaches machine PLC 192.168.1.10
sudo iptables -t nat -A PREROUTING -d 10.50.20.110 -j DNAT --to-destination 192.168.1.10

# Outbound: machine PLC traffic appears as 10.50.20.110
sudo iptables -t nat -A POSTROUTING -s 192.168.1.10 -j SNAT --to-source 10.50.20.110

# Verify
sudo iptables -t nat -L -n -v
```

The `iptables` syntax is shown for illustration. Many current distributions use `nftables`, and the `iptables` command may be a compatibility layer.

### Address Assignment and Reservation Strategy

| Device type | Recommended method | Reason |
| --- | --- | --- |
| PLCs, drives, remote I/O | Static, configured and recorded at commissioning | Stable addresses referenced by programs |
| Network infrastructure | Static | Predictable management access |
| HMIs, panels | Static or DHCP reservation | Stable references in SCADA configurations |
| Engineering laptops, service tools | DHCP from a dedicated pool, or a commissioning VLAN | Transient devices |
| Cameras and IP peripherals | DHCP reservation | Central administration with stable addresses |
| Wireless clients, AGVs, handhelds | DHCP pool in a wireless subnet | High mobility |
| Guest and contractor devices | DHCP pool on an isolated, internet-only subnet | Keeps untrusted devices away from control networks |

Where devices may be swapped in the field by technicians, DHCP Option 82 with port-based assignment, or vendor-specific name-based provisioning (for example PROFINET DCP with a station name), allows a replacement device to receive the previous device's configuration without manual entry. This requires support in both infrastructure and devices.

### IPAM, Documentation, and Change Control

#### What to Record

| Field | Purpose |
| --- | --- |
| Prefix, mask, gateway | Core allocation data |
| VLAN ID and name | Ties Layer 2 to Layer 3 |
| Zone and conduit | Security mapping (for example IEC 62443 zone) |
| Site, area, cell | Location mapping |
| Owner and contact | Who to ask about the allocation |
| Purpose and device roles | Meaning of the subnet |
| DHCP scope, reservations, and exclusions | Dynamic range management |
| NAT mappings | Translated addresses and the rule that maps them |
| Date allocated, status, review date | Lifecycle tracking |
| Per-host: IP, MAC, hostname, asset ID, firmware | Asset inventory linkage |

#### Tools

| Approach | Notes |
| --- | --- |
| Dedicated IPAM (for example open-source or commercial IPAM products) | Overlap checks, API access, and DHCP/DNS integration |
| Asset inventory or CMDB with network fields | Integrates addresses with asset records |
| Version-controlled spreadsheets or YAML/CSV files | Lightweight, with change history, but needs validation scripts |

#### Change Control

- Every allocation, change, and release goes through a ticket linked to the record.
- Validate proposed changes against overlap and alignment rules **before** approval.
- Reconcile the documented plan against **discovered** reality regularly (passive discovery, ARP tables, DHCP leases), and investigate every mismatch.
- Keep decommissioned addresses quarantined for a period before reuse, so that stale references in programs or firewall rules do not silently hit a new device.

### Automation: Validating and Generating a Plant Plan

The following Python module checks a proposed plan against several rules: containment in the parent block, overlap, alignment, and utilization.

```python
import ipaddress
from itertools import combinations


def load_plan(entries: dict[str, str], parent: str):
    """entries maps a label to a CIDR string. Returns validated networks."""
    parent_net = ipaddress.ip_network(parent)
    nets = {label: ipaddress.ip_network(cidr) for label, cidr in entries.items()}
    problems = []

    for label, net in nets.items():
        if not net.subnet_of(parent_net):
            problems.append(f"{label}: {net} is outside parent {parent_net}")
        if not net.is_private:
            problems.append(f"{label}: {net} is not private address space")

    for (la, a), (lb, b) in combinations(nets.items(), 2):
        if a.overlaps(b):
            problems.append(f"Overlap: {la} {a} and {lb} {b}")

    return nets, problems


def free_blocks(parent: str, nets) -> list[ipaddress.IPv4Network]:
    """Return the unallocated address space inside the parent block."""
    remaining = [ipaddress.ip_network(parent)]
    for net in nets.values():
        next_remaining = []
        for block in remaining:
            if net.subnet_of(block):
                next_remaining.extend(block.address_exclude(net))
            elif block.subnet_of(net):
                continue
            else:
                next_remaining.append(block)
        remaining = next_remaining
    return sorted(ipaddress.collapse_addresses(remaining))


def utilization(parent: str, nets) -> float:
    total = ipaddress.ip_network(parent).num_addresses
    used = sum(n.num_addresses for n in nets.values())
    return used / total * 100


def can_summarize(cidrs: list[str]):
    """Return the exact summary if the networks collapse to one prefix, else None."""
    collapsed = list(ipaddress.collapse_addresses(ipaddress.ip_network(c) for c in cidrs))
    return collapsed[0] if len(collapsed) == 1 else None


if __name__ == "__main__":
    parent = "10.50.0.0/16"
    plan = {
        "mgmt": "10.50.0.0/21",
        "cells-a": "10.50.16.0/20",
        "supervisory": "10.50.64.0/20",
        "operations": "10.50.80.0/20",
        "dmz": "10.50.96.0/22",
    }
    nets, problems = load_plan(plan, parent)
    print("Problems:", problems or "none")
    print(f"Utilization: {utilization(parent, nets):.2f}%")
    print("Largest free blocks:", [str(b) for b in free_blocks(parent, nets)][:3])

    print("Summary of 10.50.8.0/24..10.50.11.0/24:",
          can_summarize([f"10.50.{i}.0/24" for i in range(8, 12)]))
    print("Summary of 10.50.9.0/24..10.50.12.0/24:",
          can_summarize([f"10.50.{i}.0/24" for i in range(9, 13)]))
```

**Output**



```
Problems: none
Utilization: 15.62%
Largest free blocks: ['10.50.8.0/21', '10.50.24.0/21', '10.50.32.0/19']
Summary of 10.50.8.0/24..10.50.11.0/24: 10.50.8.0/22
Summary of 10.50.9.0/24..10.50.12.0/24: None
```

The utilization figure counts allocated address space against the /16, and it is a planning indicator and not a host-level measure.

#### Generating Per-Cell Subnets from a Template

```python
import ipaddress


def cell_subnets(cell_block: str, count: int, prefix: int = 24):
    """Yield consecutive /24 subnets for cells inside a cell block."""
    block = ipaddress.ip_network(cell_block)
    subnets = list(block.subnets(new_prefix=prefix))
    if count > len(subnets):
        raise ValueError(f"Block {block} holds only {len(subnets)} /{prefix} subnets")
    for index, net in enumerate(subnets[:count], start=1):
        gateway = net.network_address + 1
        yield {
            "cell": f"CELL{index:02d}",
            "subnet": str(net),
            "gateway": str(gateway),
            "controllers": f"{net.network_address + 10}-{net.network_address + 49}",
            "field_devices": f"{net.network_address + 50}-{net.network_address + 149}",
        }


for row in cell_subnets("10.50.16.0/20", 3):
    print(row)
```

**Output**



```
{'cell': 'CELL01', 'subnet': '10.50.16.0/24', 'gateway': '10.50.16.1', 'controllers': '10.50.16.10-10.50.16.49', 'field_devices': '10.50.16.50-10.50.16.149'}
{'cell': 'CELL02', 'subnet': '10.50.17.0/24', 'gateway': '10.50.17.1', 'controllers': '10.50.17.10-10.50.17.49', 'field_devices': '10.50.17.50-10.50.17.149'}
{'cell': 'CELL03', 'subnet': '10.50.18.0/24', 'gateway': '10.50.18.1', 'controllers': '10.50.18.10-10.50.18.49', 'field_devices': '10.50.18.50-10.50.18.149'}
```

### Layer 3 Implementation of the Plan

#### Cisco-Style SVIs and a Summary Route



```
ip routing

vlan 16
 name CELL01-CONTROL
vlan 17
 name CELL02-CONTROL
vlan 64
 name SUPERVISORY

interface Vlan16
 description Cell 01 control (zone Z-CELL01)
 ip address 10.50.16.1 255.255.255.0
 no ip directed-broadcast
 no ip proxy-arp
 no shutdown

interface Vlan17
 description Cell 02 control (zone Z-CELL02)
 ip address 10.50.17.1 255.255.255.0
 no ip directed-broadcast
 no ip proxy-arp
 no shutdown

interface Vlan64
 description Supervisory (zone Z-L2)
 ip address 10.50.64.1 255.255.255.0
 no ip directed-broadcast
 no ip proxy-arp
 no shutdown

! Summary toward the core covering all cell networks
ip route 10.50.16.0 255.255.240.0 10.50.0.2
```

The summary `10.50.16.0/20` covers third-octet values 16 through 31, and the starting value 16 is a multiple of 16, which satisfies the alignment requirement.

#### Zone-Based Filtering With Summarized Prefixes

A hierarchical plan lets one access-list entry stand for an entire zone:



```
ip access-list extended L2-TO-L1
 remark Supervisory zone may reach controllers on EtherNet/IP and Modbus/TCP
 permit tcp 10.50.64.0 0.0.15.255 10.50.16.0 0.0.15.255 eq 44818
 permit udp 10.50.64.0 0.0.15.255 10.50.16.0 0.0.15.255 eq 2222
 permit tcp 10.50.64.0 0.0.15.255 10.50.16.0 0.0.15.255 eq 502
 deny   ip any any log
```

The wildcard `0.0.15.255` matches a /20, since $255.255.240.0$ inverted is $0.0.15.255$. Without a hierarchical plan the same intent would require many individual host entries.

### Purdue and Zone Alignment

```mermaid
flowchart TB
    IT["Enterprise IT (existing IT ranges, managed by IT IPAM)"]
    DMZ["Industrial DMZ 10.50.96.0/22"]
    OPS["Operations L3 10.50.80.0/20"]
    SUP["Supervisory L2 10.50.64.0/20"]
    CELL["Cell control L0/1 10.50.16.0/20 and up"]
    SAF["Safety 10.50.100.0/22"]
    VEN["Vendor access 10.50.104.0/21"]
    IT -- "Firewall A" --> DMZ
    DMZ -- "Firewall B" --> OPS
    OPS --> SUP
    SUP -- "Router or L3 switch with ACL" --> CELL
    CELL -. "Restricted conduit" .-> SAF
    VEN -- "Brokered access via DMZ" --> DMZ
```

Each arrow is a conduit, and the policy for it is written against a small number of summarized prefixes.

### Migration and Renumbering

Renumbering a live plant should be treated as a project, not a configuration change.

| Phase | Activities |
| --- | --- |
| **Discover** | Inventory all IP-addressed devices, protocols, and hard-coded references (PLC programs, HMI configs, historian tags, firewall rules, DNS records, scripts) |
| **Design** | Create the target plan, a mapping from old to new addresses, and a rollback plan |
| **Prepare** | Stage new subnets and gateways in parallel, update DHCP and DNS, and prepare configuration changes |
| **Bridge** | Use secondary addresses (where devices and routers support them) or temporary NAT to keep old and new reachable simultaneously |
| **Migrate** | Move devices in small groups during planned outages, verify each, and update documentation |
| **Retire** | Remove old subnets, routes, NAT rules, and rules referencing old addresses after a quarantine period |

[Inference] Many industrial controllers do not support multiple IP addresses per interface, so the parallel-addressing step is often impossible at the device level and must be handled by gateway-side secondary addresses or NAT. Verify each device's capabilities.

Alternatives to full renumbering that reduce risk:

- Insert **1:1 NAT** at the boundary of the problematic network, and defer renumbering.
- Put the problem network in its own **VRF**.
- Renumber only the part that **must** communicate across the boundary, and leave isolated cell internals unchanged.

### Verification and Monitoring

```bash
# Confirm interface addressing and routes (Linux)
ip -4 addr show
ip route show
ip route get 10.50.64.20

# Passive and active discovery (authorized networks only)
sudo arp-scan --interface=eth0 10.50.16.0/24
nmap -sn 10.50.16.0/24

# Check for duplicate addresses
sudo arping -D -I eth0 -c 3 10.50.16.25
```



```
! Cisco-style
show ip interface brief
show ip route summary
show ip route 10.50.16.0
show ip nat translations
show ip nat statistics
show ip dhcp binding
show ip dhcp conflict
show arp
```

**Output**



```
Switch# show ip dhcp conflict
IP address        Detection method   Detection time          VRF
10.50.16.25       Gratuitous ARP     Nov 09 2026 08:14 AM
```

Output formats vary by platform and release.

Recurring checks:

- Compare the IPAM against **discovered** addresses and report unknown devices.
- Alert on DHCP conflicts, duplicate-address logs, and `169.254.x.x` appearances.
- Track utilization per subnet and per functional block, and flag anything above a threshold such as 80 percent.
- Scan only networks and devices you are authorized to test, and use low-rate scans on fragile industrial equipment.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Plant cannot reach an acquired or partner network | Overlapping private ranges | Compare prefixes, then renumber, NAT, or isolate in a VRF |
| Remote-access VPN users cannot reach plant hosts | VPN client or remote site uses the same private range as the plant | Change the VPN pool, or NAT the VPN side |
| Two identical machines conflict on the plant network | Same OEM default addressing | Re-address one, or place each behind a 1:1 NAT gateway |
| Device uses `169.254.x.x` | No DHCP response | Check the DHCP server, relay configuration, scope exhaustion, and VLAN |
| Intermittent connectivity for one device | Duplicate IP address | Check ARP tables for two MACs on one IP, and look at DHCP conflict logs |
| Firewall rule matches too much or too little | Plan not aligned to zones, or a wrong wildcard or prefix length | Verify the prefix arithmetic and rule order |
| Summary route attracts traffic for non-existent networks | Summarized an unaligned or partially owned block | Check the alignment, and replace the summary with exact prefixes if needed |
| Protocol works inside the machine but not through NAT | Embedded addresses or multicast, or application-level endpoint checks | Capture traffic, and review the protocol's NAT guidance. Consider a gateway or re-addressing. |
| NAT table exhaustion or timeouts drop long-lived connections | State limits or idle timeouts on the NAT device | Increase limits, adjust timeouts, or use static mappings |
| Device unreachable after a "temporary" address was reused | Address was not quarantined and the old record was still referenced | Enforce a quarantine period and update references |
| DHCP scope runs out | Pool too small, or leases too long for transient devices | Resize the scope, shorten leases for mobile clients, or add reservations |
| Address plan documentation is wrong | No reconciliation process | Reconcile IPAM against discovery on a schedule |

### Limitations

- Private addressing provides address independence, not security. Security requires segmentation, filtering, authentication, and monitoring.
- RFC 1918 space is finite and shared among all organizations, so overlap is common when networks interconnect. Coordination with the central IP authority is required.
- NAT is a workaround and a source of complexity. Not all industrial protocols and devices are compatible with it, and [Unverified] compatibility for any specific product must be tested.
- Many field devices lack features that make migration easier (multiple addresses, routes, DHCP, `/31` support). Plans should assume the least capable devices.
- Hierarchical plans trade some address efficiency for summarization and readability, and unused space inside blocks is intentional.
- Layer 2-only protocols (for example PROFINET RT, EtherCAT, GOOSE, and Sampled Values) constrain subnet and VLAN boundaries regardless of the IP plan.
- IPv6 and ULA support in industrial devices is uneven. [Unverified] for any specific model.
- Behavior may vary by vendor, platform, and software version.

### Lab Validation Plan

Test in an isolated lab with authorized equipment only.

1. Build the reference plan in a Layer 3 switch or router lab with at least three SVIs, and verify inter-subnet routing and the summary route.
2. Run the Python validator against the plan and confirm that it reports no overlap, then add a deliberately overlapping subnet and confirm that it is detected.
3. Test an aligned and an unaligned summary, and observe the behavior of traffic to a prefix that is inside the summary but not actually owned.
4. Write and test zone-based ACLs using the summarized wildcard, and confirm that a host outside the permitted /20 is blocked.
5. Create two copies of an emulated "machine" with the same internal subnet, connect each through its own 1:1 NAT gateway, and confirm that the plant side reaches both with unique addresses.
6. Test the intended industrial protocols through the NAT (for example Modbus/TCP and an EtherNet/IP explicit session), and record which functions fail.
7. Simulate an overlap with a "partner" network over a VPN, and resolve it first with NAT and then with renumbering, comparing the effort and the results.
8. Configure DHCP with a pool, a reservation, and an exclusion range, create a duplicate-address condition, and observe the conflict logs.
9. Reconcile a deliberately inaccurate IPAM export against a discovery scan and list the discrepancies.
10. Rehearse a renumbering of one cell with rollback, and measure the outage time.

**Key Points**

- Private ranges (`10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`) are free to use internally, but they are shared by everyone, so the real design task is avoiding collisions with IT, partner, VPN, OEM, and acquired networks.
- Private addressing is not a security control. Zones, conduits, and firewall policy provide the security.
- A good plant plan is **hierarchical**, **aligned on power-of-two boundaries**, **sized with growth**, **aligned to IEC 62443 zones**, and **documented** in an authoritative IPAM or inventory.
- Hierarchy makes summarization and short firewall rules possible. One summary or wildcard can represent a whole zone only when blocks are aligned and contiguous.
- Standardize host-number conventions and the layout of each site, so that templates, ACLs, and operator knowledge are reusable.
- OEM default addresses are a frequent source of overlap. Put addressing requirements in the purchase specification, and use re-addressing, a machine gateway, or 1:1 NAT.
- NAT should be limited to defined boundaries, fully documented, and tested with every protocol that crosses it. Layer 2 protocols do not cross routers or NAT at all.
- Treat renumbering as a project with discovery, mapping, staging, and rollback, and quarantine retired addresses before reuse.
- Validate the plan with scripts, and reconcile the documentation against discovered reality on a schedule.

**Conclusion**

Private addressing gives plants an unconstrained internal address space, and the plant IP plan turns that freedom into a durable structure. A plan that coordinates its block selection with IT and partner networks, follows a hierarchy aligned with security zones, reserves growth space, standardizes host conventions, and is validated and documented in an inventory will stay workable across decades of equipment changes. Overlap and NAT problems are most cheaply avoided at design and procurement time, and when they cannot be avoided, well-documented 1:1 NAT, VRF separation, or staged renumbering gives controlled paths to resolve them. The result is a network that is easier to secure, to troubleshoot, to expand, and to integrate with enterprise systems.

**Related Topics**

- IPv4 Addressing, Subnetting, and CIDR
- Network Address Translation (NAT, 1:1 NAT, and Twice NAT) for Machine Builders
- DHCP, BOOTP, and Option 82 for Industrial Devices
- VRF and Overlapping Address Space Design
- IEC 62443 Zones, Conduits, and Subnet Design
- Purdue Model and Industrial DMZ Architecture
- IP Address Management (IPAM) and Asset Inventory for OT
- IPv6 Unique Local Addresses and Dual-Stack Industrial Networks
- Inter-VLAN Routing and Layer 3 Switching
- Remote Access and VPN Address Planning for Vendors
- IP Multicast and IGMP Snooping Across Subnets
## IP Addressing Plans for Industrial Sites


### Purpose and Scope

An IP addressing plan for an industrial site is the documented scheme that allocates address space to every network segment, device class, and service across a plant or multi-site operational technology (OT) estate. A good plan gives each device a predictable address, keeps zones summarizable for routing and firewall rules, avoids overlaps between sites and with the corporate IT network, and survives decades of expansion, vendor changes, and equipment replacement.

Industrial networks differ from office networks in ways that shape the plan:

- Devices (PLCs, drives, I/O blocks, HMIs, robots) are often configured with static addresses or by device name.
- Equipment lifecycles are 15 to 30 years, so the plan must outlive several generations of switches and servers.
- Some protocols are Layer 2 only, and others depend on multicast.
- Machine builders (OEMs) often ship skids and machines with factory-default addresses, frequently in `192.168.0.0/24` or `192.168.1.0/24`.
- Availability requirements make renumbering a live plant expensive and risky.
- Security zoning under IEC 62443 and the Purdue reference model requires clean boundaries for firewall rules.

**Key Points**

- Treat addressing as a hierarchy: enterprise, site, function/zone, cell, device.
- Align subnets 1:1 with VLANs and with security zones.
- Use contiguous, power-of-two-aligned blocks so routes and ACLs summarize.
- Reserve growth space at every level of the hierarchy.
- Plan for the OEM machine-replication problem (identical machines with identical addresses) from day one.
- Document the plan in an IP address management (IPAM) system, not just a spreadsheet.

---

### Design Drivers

| Driver | Impact on the addressing plan |
| --- | --- |
| Purdue model / ISA-95 levels | Subnets are grouped by level (0/1 cell, 2 supervisory, 3 site operations, 3.5 DMZ, 4/5 enterprise). |
| IEC 62443 zones and conduits | Each zone gets its own subnet or block so that conduits (firewalls, ACLs) can reference a contiguous range. |
| Protocol behavior | Layer 2-only protocols force devices into the same subnet; multicast protocols affect VLAN/subnet sizing and routing. |
| Device capability | Many field devices support only IPv4, static or DHCP/BOOTP assignment, and limited routing configuration. |
| Operations workflow | Technicians must be able to infer a device's role and location from its address. |
| Merger, acquisition, and multi-site growth | Address space must not overlap between sites or with IT. |
| Redundancy | Gateways need virtual addresses (HSRP/VRRP); some redundancy protocols use identical addresses on both ports (PRP). |

---

### Selecting Address Space

#### Private IPv4 Ranges

RFC 1918 defines three private blocks:

| Block | CIDR | Addresses |
| --- | --- | --- |
| Class A private | `10.0.0.0/8` | 16,777,216 |
| Class B private | `172.16.0.0/12` | 1,048,576 |
| Class C private | `192.168.0.0/16` | 65,536 |

Other relevant ranges:

- `100.64.0.0/10` (RFC 6598, shared address space intended for carrier-grade NAT). Some organizations use it as an additional private range, but it can conflict with service-provider or cellular uplinks.
- `169.254.0.0/16` (link-local). Devices fall back to it when DHCP fails. Never plan to use it.
- Public addresses should not be assigned to control devices. Exposure of PLCs to the internet is a recurring security failure.

#### Choosing Between Them

- `10.0.0.0/8` is generally preferred for multi-site OT because it has enough bits to encode site, function, and cell.
- `192.168.0.0/16` is crowded by consumer equipment and OEM defaults. Reserve `192.168.0.0/24` and `192.168.1.0/24` as the "machine-internal" ranges used behind NAT (see the NAT section).
- Whether OT and IT share the same supernet is a policy decision. Using separate, non-overlapping supernets for IT and OT makes firewall rules at the IT/OT boundary shorter and easier to audit.

#### Address Capacity Arithmetic

For a subnet with prefix length $p$, the number of usable host addresses is:

$$H = 2^{32-p} - 2$$

(subtracting the network and broadcast addresses; point-to-point `/31` links per RFC 3021 are an exception and use both addresses).

To size a subnet for $N$ required addresses (including gateways) and a growth factor $g$:

$$p = 32 - \left\lceil \log_2\left(\lceil N(1+g) \rceil + 2\right) \right\rceil$$

**Example**

A cell needs $N = 40$ addresses today and the plan allows 50% growth ($g = 0.5$):

- $\lceil 40 \times 1.5 \rceil = 60$ addresses needed.
- $60 + 2 = 62$, and $\log_2 62 \approx 5.95$, so the ceiling is 6 host bits.
- $p = 32 - 6 = 26$, which gives a `/26` with 62 usable addresses.

---

### Hierarchical Addressing Model

A hierarchical plan embeds meaning in the address bits. Each bit field represents a level of the hierarchy, so route summaries and firewall rules can match whole branches with a single prefix.

#### Reference Scheme: `10.S.F.H`

This worked scheme splits the `10.0.0.0/8` block as follows:

- **Octet 1:** `10` (fixed).
- **Octet 2:** Site ID. Values 1 to 127 identify OT sites, so `10.0.0.0/9` is the OT supernet. `10.0.0.0/16` is reserved for enterprise-level OT shared services, and `10.128.0.0/9` is left for corporate IT.
- **Octet 3:** Upper 4 bits are the function/zone block (16 possible), and lower 4 bits are the cell/area index within the block (16 possible).
- **Octet 4:** Host address.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 250" width="820" height="250" role="img">
<title>(svg_diagram) Hierarchical IPv4 Bit Allocation 10.S.F.H</title>
<rect x="0" y="0" width="820" height="250" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">(svg_diagram) Hierarchical IPv4 Bit Allocation: 10.S.F.H</text>
<rect x="20" y="50" width="180" height="70" fill="#d9d9d9" stroke="#333" />
<text x="110" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14">Octet 1</text>
<text x="110" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">10 (fixed)</text>
<rect x="200" y="50" width="180" height="70" fill="#a8d0f0" stroke="#333" />
<text x="290" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14">Octet 2</text>
<text x="290" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Site ID (S), 8 bits</text>
<rect x="380" y="50" width="90" height="70" fill="#f4c27a" stroke="#333" />
<text x="425" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14">Octet 3 hi</text>
<text x="425" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Function, 4 bits</text>
<rect x="470" y="50" width="90" height="70" fill="#f0e07a" stroke="#333" />
<text x="515" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14">Octet 3 lo</text>
<text x="515" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Cell, 4 bits</text>
<rect x="560" y="50" width="180" height="70" fill="#b5e0b0" stroke="#333" />
<text x="650" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14">Octet 4</text>
<text x="650" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Host, 8 bits</text>
<line x1="20" y1="150" x2="380" y2="150" stroke="#333" />
<text x="200" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">/16 = one site (10.S.0.0/16)</text>
<line x1="380" y1="190" x2="470" y2="190" stroke="#333" />
<text x="425" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">/20 = one function</text>
<line x1="380" y1="225" x2="740" y2="225" stroke="#333" />
<text x="560" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">/24 = one cell subnet (10.S.F.0/24)</text>
</svg>

#### Function Blocks (Third-Octet Upper Nibble)

Each function block is a `/20` containing 16 `/24` subnets.

| Nibble | Third-octet range | Block (per site) | Purpose |
| --- | --- | --- | --- |
| `0x0` | 0 to 15 | `10.S.0.0/20` | Network infrastructure and device management |
| `0x1` | 16 to 31 | `10.S.16.0/20` | Level 3 site operations (historians, MES connectors, application servers, domain controllers) |
| `0x2` | 32 to 47 | `10.S.32.0/20` | Level 2 supervisory (SCADA servers, HMIs, engineering workstations) |
| `0x3` | 48 to 63 | `10.S.48.0/20` | Level 3.5 industrial DMZ (patch, jump, and data-replication servers) |
| `0x4` to `0x9` | 64 to 159 | `10.S.64.0/20` to `10.S.144.0/20` | Level 0/1 cell/area zones (up to 96 cell subnets) |
| `0xA` | 160 to 175 | `10.S.160.0/20` | Safety-instrumented and dedicated process-control networks |
| `0xB` | 176 to 191 | `10.S.176.0/20` | Physical security and building systems (CCTV, access control, BMS) |
| `0xC` | 192 to 207 | `10.S.192.0/20` | Wireless, mobile, and AGV networks |
| `0xD` | 208 to 223 | `10.S.208.0/20` | Remote access, vendor, and contractor segments |
| `0xE` | 224 to 239 | `10.S.224.0/20` | Reserved for growth |
| `0xF` | 240 to 255 | `10.S.240.0/20` | Lab, test, and commissioning |

The block assignments above are one reasonable allocation. The principle (one aligned block per function, spare blocks held in reserve) matters more than the specific numbers.

#### Worked Example

Site 12 ("Plant 12") uses `10.12.0.0/16`. Cell 3 in the first cell block (`0x4`) is therefore:

- Third octet: `0x40 + 3 = 67`.
- Subnet: `10.12.67.0/24`.
- VLAN: 67 (see below).

The Level 3 historian subnet is block `0x1`, index 0: third octet 16, so `10.12.16.0/24`.

#### VLAN-to-Subnet Convention

Mapping the VLAN ID to the third octet (VLAN 67 corresponds to `10.12.67.0/24`) lets operators convert between the two mentally. Caveats:

- VLAN 0 is reserved by IEEE 802.1Q, and VLAN 1 is the default VLAN and should be avoided for production traffic. Start the infrastructure block at third octet 2.
- VLAN IDs can be reused across sites because VLANs are locally significant within a routed design. The IP subnet stays globally unique because of the site octet.
- Keep one subnet per VLAN and one VLAN per zone, so zone membership is unambiguous.

---

### Purdue Model Mapping

```mermaid
flowchart TD
    subgraph L5[Level 4/5 Enterprise - IT supernet 10.128.0.0/9]
        ERP[ERP, Email, Business Systems]
    end
    subgraph DMZ[Level 3.5 Industrial DMZ - 10.12.48.0/20]
        JUMP[Jump Host 10.12.48.10]
        PATCH[Patch Server 10.12.48.20]
        REPL[Data Replication 10.12.48.30]
    end
    subgraph L3[Level 3 Site Operations - 10.12.16.0/20]
        HIST[Historian 10.12.16.10]
        DC[Domain Controller 10.12.16.5]
    end
    subgraph L2[Level 2 Supervisory - 10.12.32.0/20]
        SCADA[SCADA Server 10.12.32.10]
        HMI[HMI Stations 10.12.33.0/24]
    end
    subgraph L1[Level 0-1 Cell Zones - 10.12.64.0/20 and up]
        CELL3[Cell 3 PLCs and I/O 10.12.67.0/24]
        CELL4[Cell 4 PLCs and I/O 10.12.68.0/24]
    end
    ERP -->|Firewall conduit| DMZ
    DMZ -->|Firewall conduit| L3
    L3 --> L2
    L2 --> L1
```

Each arrow between zones is a conduit where a firewall or ACL applies. Because each level occupies a single aligned block, a rule such as "allow supervisory subnets to reach the historian" is expressed with one source prefix and one destination prefix.

---

### Subnet Sizing and Host-Octet Conventions

#### Subnet Size by Zone Type

| Zone type | Typical prefix | Notes |
| --- | --- | --- |
| Large cell or area with many I/O points | `/24` | Standard unit in the reference scheme; 254 hosts. |
| Small machine cell | `/26` to `/27` | Choose from the sizing formula; keep power-of-two alignment. |
| Server and infrastructure subnets | `/24` | Often larger if virtualized. |
| Router-to-router links | `/31` (or `/30`) | `/31` per RFC 3021 conserves addresses; verify device support. |
| Loopback / router ID | `/32` | One per router or Layer 3 switch, taken from the infrastructure block. |

Industrial devices are numerous but rarely numerous enough to justify very large broadcast domains. Keeping subnets at `/24` or smaller limits broadcast and multicast scope, which matters for protocols that flood.

#### Host-Octet Allocation Within a `/24`

A consistent host-octet convention lets technicians recognize device roles at a glance. One common pattern (a recommended practice rather than a standard):

| Host range | Role |
| --- | --- |
| `.1` | Default gateway (virtual IP when HSRP/VRRP is used) |
| `.2` to `.3` | Physical gateway interfaces (redundant pair) |
| `.4` to `.19` | Network infrastructure (access switches, wireless access points) |
| `.20` to `.49` | Controllers (PLCs, safety controllers, motion controllers) |
| `.50` to `.99` | I/O adapters, drives, and field devices |
| `.100` to `.149` | HMIs, operator panels |
| `.150` to `.199` | Vision systems, robots, specialty devices |
| `.200` to `.239` | DHCP pool for replaceable and temporary devices |
| `.240` to `.254` | Reserved: engineering laptop and diagnostic port access |

Treat these ranges as policy to be adjusted per site. The value is in having any consistent policy.

---

### Static, DHCP, and Name-Based Assignment

Industrial devices acquire addresses in several ways, and the plan must accommodate each.

| Method | Description | Planning implication |
| --- | --- | --- |
| Static configuration | Address typed into the device or its project. | Highest predictability; requires careful IPAM records. Replacement requires manual reconfiguration. |
| DHCP reservation | DHCP server hands a fixed address per MAC address. | Replacement device needs MAC update in the server. |
| DHCP with Option 82 | The switch (relay agent) inserts circuit and remote identifiers; the server assigns by switch port. | A replacement device on the same port inherits the same address with no per-device configuration. Requires switch and server support. |
| BOOTP | Legacy predecessor of DHCP used by some devices. | Supported by some controllers and drives. Verify server support. |
| PROFINET DCP | IP address and device name assigned via Layer 2 Discovery and Configuration Protocol by the IO controller or engineering tool. | Addressing follows the device name in the engineering project. |
| Dynamic with DNS | Name-based access. | Uncommon below Level 3. |

**Example**

A Layer 3 switch acting as the gateway and DHCP relay for Cell 3 (syntax is Cisco IOS-style and varies by platform and software version):



```
vlan 67
 name CELL03_PRESS_LINE
!
interface Vlan67
 description Cell 03 - Press Line
 ip address 10.12.67.2 255.255.255.0
 standby 67 ip 10.12.67.1
 standby 67 priority 110
 standby 67 preempt
 ip helper-address 10.12.16.10
!
ip dhcp excluded-address 10.12.67.1 10.12.67.199
```

The helper address points at the DHCP server in the Level 3 block. Excluding `.1` to `.199` from dynamic assignment leaves `.200` to `.239` as the pool, consistent with the host-octet table above (`.240` to `.254` should also be excluded or sized out of the scope on the server).

---

### Handling Identical Machines: NAT and Cell/Area Zones

#### The Problem

A machine builder delivers 20 identical packaging machines, each with internal devices at `192.168.1.10` (PLC), `192.168.1.20` (HMI), and so on. Renumbering every machine breaks vendor support, tested configurations, and project files. Simply connecting them all to the plant network would create 20 conflicting address sets.

#### The Solution: 1:1 NAT at the Cell Boundary

A NAT-capable router or firewall at the machine boundary maps each machine's internal (inside) subnet to a unique plant-routable (outside) subnet. Each machine keeps its factory addressing, while the plant sees unique addresses.

| Machine | Inside (machine-internal) | Outside (plant-visible) |
| --- | --- | --- |
| Machine A | `192.168.1.0/24` | `10.12.67.0/24` |
| Machine B | `192.168.1.0/24` | `10.12.68.0/24` |
| Machine C | `192.168.1.0/24` | `10.12.69.0/24` |

Because the translation is 1:1 and static, the host octet is preserved: inside `192.168.1.10` appears as `10.12.67.10` for Machine A.



```
! Cisco IOS-style example, platform syntax varies
interface GigabitEthernet1/1
 description Machine side (inside)
 ip address 192.168.1.1 255.255.255.0
 ip nat inside
!
interface GigabitEthernet1/2
 description Plant uplink (outside)
 ip address 10.12.67.253 255.255.255.0
 ip nat outside
!
ip nat inside source static network 192.168.1.0 10.12.67.0 /24
```

Reserve the outside interface's host address (here `.253`) so that it does not collide with a translated device address.

#### Limitations and Cautions

- Protocols that embed IP addresses in their payload (some legacy and vendor-specific protocols) can break under NAT unless the device provides an application-layer gateway.
- Implicit multicast I/O between a plant-level controller and a device behind NAT needs specific testing; behavior varies by vendor and software version.
- Layer 2 protocols (see below) do not traverse a routed or NAT boundary at all.
- NAT hides the true machine address from diagnostics, so IPAM must record both inside and outside addresses.
- Troubleshooting is harder. Document the mapping on the machine's label and in the IPAM.

---

### Protocol-Specific Addressing Considerations

| Protocol | Transport behavior | Addressing implication |
| --- | --- | --- |
| EtherNet/IP (CIP) explicit messaging | TCP port 44818, unicast, routable | Works across subnets. |
| EtherNet/IP implicit I/O | UDP port 2222, unicast or multicast | Multicast traffic uses the `239.192.0.0/16` administratively scoped range under ODVA's allocation method. Crossing a router requires multicast routing and a TTL greater than 1, and the default TTL on some devices is 1. |
| PROFINET RT / IRT | Layer 2 Ethernet (EtherType `0x8892`), not routable | The IO controller and its IO devices must share a subnet and broadcast domain. PROFINET DCP assigns names and addresses. |
| Modbus TCP | TCP port 502 | Routable; add firewall rules by subnet and device class. |
| OPC UA | TCP port 4840 (default) | Routable; often crosses the DMZ with fixed server addresses. |
| IEC 61850 GOOSE / Sampled Values | Layer 2 multicast | Same Layer 2 domain; no routing. |
| IEC 61850 MMS | TCP port 102 | Routable. |
| EtherCAT | Layer 2 (or UDP-tunneled variants) | Native EtherCAT is typically confined to a machine segment. |
| PTP (IEEE 1588) | Layer 2 or UDP multicast (`224.0.1.129` and others) | Needs consistent multicast treatment; time-sensitive domains are often separate VLANs. |

Practical consequences:

- If a vendor requires a Layer 2 adjacency (PROFINET, GOOSE), the plan must allocate a subnet large enough for the entire adjacency group and avoid splitting it across routed boundaries.
- For multicast-heavy cells, configure IGMP snooping and an IGMP querier per VLAN, and size subnets to bound multicast scope.
- Verify the multicast TTL and address derivation on each controller vendor's platform before routing implicit I/O between cells [Unverified for specific firmware versions].

---

### Redundancy and Addressing

- **Gateway redundancy:** Use HSRP, VRRP, or a vendor equivalent. The virtual IP is `.1` and the physical interfaces are `.2` and `.3`, matching the host-octet convention.
- **Parallel Redundancy Protocol (PRP, IEC 62439-3):** A device connects to two independent LANs, using the same IP address on both interfaces. Plan two parallel, topologically identical subnet sets (LAN A and LAN B), which may use the same addressing in each if they are never bridged.
- **Ring protocols:** Device Level Ring (DLR), Media Redundancy Protocol (MRP), and resilient Ethernet rings generally do not change IP addressing. Ring supervisor devices still need addresses from the infrastructure range.
- **Controller redundancy pairs:** Redundant PLC and server pairs commonly need additional addresses (a primary, a secondary, and sometimes a virtual or synchronization address). Reserve contiguous blocks, for example four addresses per redundant pair.

---

### Infrastructure, Management, and Routing Addressing

#### Dedicated Management Network

Place switch, firewall, and router management interfaces in the infrastructure block (`10.S.0.0/20`), on VLANs separate from process traffic. This allows management access to be restricted to a hardened jump host.

#### Loopbacks and Router IDs

Assign every Layer 3 device a `/32` loopback from a dedicated range in the infrastructure block, for example `10.12.1.0/24` for site 12's loopbacks (note that third octet 1 is reserved from VLAN use in this scheme, which makes it convenient for non-VLAN allocations such as loopbacks). Routing protocol router IDs, management sessions, and syslog/SNMP source addresses are anchored to these.

#### Point-to-Point Links

Use `/31` (or `/30` where `/31` is unsupported) taken from a dedicated range, for example `10.12.4.0/24` reserved for inter-switch links.

#### Route Summarization

With the hierarchy above, a site announces one summary, `10.12.0.0/16`, to the enterprise. Within the site, each function block is a single `/20` summary. If OSPF is used, a common design is one area per site or per major zone block, with area border routers summarizing the `/20` function blocks [design choice, not a standard requirement].

---

### Security and Firewall Policy Benefits

Contiguous hierarchical blocks make policy compact. Using Cisco-style wildcard masks, one ACL line matches the Level 3 historian block at every site:



```
! Matches 10.[0-127].[16-31].[0-255]
permit tcp 10.0.16.0 0.127.15.255 host 10.0.48.30 eq 443
```

Here the wildcard `0.127.15.255` leaves site ID bits 0 to 127 free and the lower four bits of the third octet free, so a single entry covers the `0x1` function block across every OT site. A site-by-site spreadsheet scheme would need one entry per site.

Further guidance:

- Align IEC 62443 zones with function blocks so one zone equals one prefix wherever possible.
- Keep vendor and remote-access segments in their own block (`0xD`) so that a deny rule or quarantine is a single prefix.
- Do not rely on IP addressing as a security control. Addressing supports policy; authentication, segmentation, and monitoring provide the actual enforcement.

---

### IPv6 Considerations

IPv6 support among industrial endpoints (PLCs, drives, I/O modules, legacy HMIs) is uneven and varies by vendor and firmware. A typical approach is:

- Run IPv4 as the primary protocol for Levels 0 to 2.
- Enable dual stack on Level 3, DMZ, and enterprise-facing infrastructure only where needed and where security tooling supports it.
- If IPv6 is deployed internally, use Unique Local Addresses (`fd00::/8`, within `fc00::/7`) with a 40-bit random Global ID, and keep a site, function, and cell structure within the 16-bit subnet field, for example `fdXX:XXXX:XXXX:SSFC::/64`.
- Disable IPv6 on devices and switches where it is unused, to reduce unmanaged attack surface.

---

### Documentation and IPAM

A plan that exists only as a diagram or a spreadsheet drifts out of date. Use an IP address management system (for example NetBox, phpIPAM, or Infoblox) or at least a version-controlled structured data file.

Minimum records per allocation:

- Prefix, VLAN ID, site, zone, Purdue level, and purpose.
- Gateway address and redundancy pair addresses.
- Responsible owner (operations, controls engineering, or the machine builder).
- Device inventory: hostname or device name, host address, MAC address, role, vendor, and switch port (valuable for Option 82 and troubleshooting).
- NAT mapping (inside and outside) where applicable.
- DHCP scopes, exclusions, and reservations.
- Status (planned, active, deprecated) and change history.

Operational practices:

- Require a change request to allocate or alter addresses.
- Print or label the address and gateway on each cell cabinet.
- Include IPAM export in the site's disaster-recovery documentation.
- Verify the plan against live discovery periodically (passive network monitoring is preferred in OT to avoid disturbing fragile devices).

---

### Brownfield Migration and Renumbering

Existing plants rarely start from a clean plan. Common strategies:

1. **Discover first.** Capture the actual state using passive monitoring, switch ARP/MAC tables, and controller project files. Do not trust old drawings.
2. **Define the target plan** and map every existing subnet to a target block.
3. **Overlay and NAT** as a bridge where renumbering is too risky, using the cell-boundary NAT pattern described above.
4. **Use secondary addressing temporarily** on Layer 3 interfaces (a second IP on the same VLAN interface) so old and new subnets coexist during cutover.
5. **Renumber during planned downtime,** cell by cell, starting with the least critical.
6. **Update dependent systems** that reference addresses: historians, OPC connections, firewall rules, HMI tag sources, SCADA configurations, and vendor remote-access whitelists.
7. **Decommission** old subnets and ACL entries only after verifying that no traffic uses them.

Typical failure points include hard-coded IP addresses in PLC programs and HMI projects, undocumented serial-to-Ethernet gateways, and vendor support tools that assume fixed addresses.

---

### Common Pitfalls

- Allocating by "next free subnet" instead of by hierarchy, which destroys summarization.
- Using `192.168.0.0/24` or `192.168.1.0/24` on the plant network, colliding with OEM defaults and consumer equipment.
- Giving every cell a `/16` or `/20` "to be safe", exhausting the space and enlarging broadcast domains.
- Splitting a PROFINET controller and its IO devices across routed subnets.
- Forgetting multicast TTL and IGMP querier requirements when routing EtherNet/IP implicit I/O.
- Letting vendors and contractors choose their own addresses on the production network.
- Leaving no reserved growth blocks.
- Overlapping address space with IT or with a recently acquired site.
- Using VLAN 1 or relying on the default VLAN for control traffic.
- Letting IPAM go stale after the first few changes.

---

### Planning Checklist

1. Inventory sites, zones, device counts per cell, and growth forecasts.
2. Decide the IT/OT supernet split and verify it against all connected organizations and service providers.
3. Define the hierarchy (site, function, cell, host) and its bit allocation.
4. Define function blocks aligned with the Purdue model and IEC 62443 zones.
5. Size subnets with the formula $p = 32 - \lceil \log_2(\lceil N(1+g) \rceil + 2) \rceil$.
6. Adopt a host-octet convention and a VLAN-to-subnet mapping rule.
7. Choose the assignment method per device class (static, DHCP reservation, Option 82, DCP).
8. Define the NAT pattern for OEM machines and standardize the inside range.
9. Allocate management, loopback, and point-to-point ranges.
10. Verify protocol constraints (Layer 2 adjacency, multicast routing).
11. Model firewall rules against the plan to confirm summarization.
12. Record everything in IPAM and place it under change control.

---

**Conclusion**

A sound industrial addressing plan is hierarchical, summarizable, and aligned with security zones, with explicit provisions for OEM equipment, Layer 2 protocols, multicast, redundancy, and growth. The up-front effort of defining bit fields and conventions pays back in simpler routing, smaller firewall rulebases, faster troubleshooting, and the ability to add sites or cells without renumbering.

**Related Topics**

- Purdue Model and ISA-95 Reference Architecture
- IEC 62443 Zones and Conduits
- VLAN Design and Segmentation for OT
- Industrial DMZ Design
- Network Address Translation for Machine Builders
- DHCP Option 82 and Port-Based Address Assignment
- Multicast and IGMP Snooping for EtherNet/IP
- PROFINET Device Naming and DCP
- Layer 3 Redundancy (HSRP, VRRP)
- OSPF Design for Industrial Sites
- PRP and HSR Redundancy
- IPv6 Adoption in Industrial Networks
- IP Address Management and Network Documentation
- Brownfield Network Migration Strategies
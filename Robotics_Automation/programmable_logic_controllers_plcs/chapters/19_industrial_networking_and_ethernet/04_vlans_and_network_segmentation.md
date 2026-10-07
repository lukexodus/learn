## VLANs and Network Segmentation


### Overview

**Network segmentation** is the practice of dividing a network into smaller, isolated parts (segments or zones) so that traffic, faults, and security threats are contained. In PLC-based automation, segmentation limits broadcast domains, protects real-time control traffic from interference, separates safety, vision, engineering, and IT traffic, and enforces security boundaries between operational technology (OT) and information technology (IT).

A **VLAN (Virtual Local Area Network)**, defined by IEEE 802.1Q, is the primary Layer 2 mechanism for segmentation. It creates logically separate broadcast domains on shared physical switch infrastructure. Segmentation can also be achieved with physical separation (dedicated switches and cabling), IP subnets and routing (Layer 3), firewalls, and industrial demilitarized zones (DMZs).

**Key Points**

- A VLAN is a logical Layer 2 broadcast domain; devices in different VLANs cannot communicate at Layer 2, and need a router or Layer 3 switch (or firewall) to exchange traffic.
- Segmentation improves **performance** (smaller broadcast domains), **determinism** (traffic isolation and prioritization), **availability** (fault containment), and **security** (zones and conduits per IEC 62443).
- VLANs by themselves are **not a strong security boundary**; combine them with access control lists (ACLs), firewalls, and hardened switch configuration.
- Layer 2 real-time protocols (for example PROFINET RT and IRT, EtherCAT) are **not routable**, so a controller and its devices must share one Layer 2 domain.
- VLAN configuration requires managed switches.

### Why Segment Industrial Networks

| Driver | Explanation |
| --- | --- |
| **Broadcast containment** | ARP, DHCP, discovery (for example PROFINET DCP, EtherNet/IP ListIdentity), and multicast traffic reach every device in a domain; smaller domains reduce load on end devices |
| **Traffic isolation** | High-bandwidth flows (vision cameras, file transfers) stay away from cyclic control traffic |
| **Fault containment** | A broadcast storm, misconfigured device, or duplicate IP address affects one segment rather than the whole plant |
| **Security** | Limits lateral movement of malware and unauthorized access; supports least-privilege communication |
| **Multi-vendor coexistence** | Different systems (line A, line B, third-party skids) stay independent |
| **Regulatory and standards alignment** | IEC 62443 zones and conduits, NIST SP 800-82, and the Purdue model rely on segmentation |
| **Simplified troubleshooting** | Problems are localized to a defined segment |

### Broadcast Domains and Collision Domains

| Concept | Definition | Effect of Switches, VLANs, Routers |
| --- | --- | --- |
| **Collision domain** | Set of devices that can collide on a shared medium | Each switch port is its own collision domain in full-duplex operation |
| **Broadcast domain** | Set of devices that receive a broadcast frame | A plain switch forms one broadcast domain; each VLAN forms a separate one; routers separate them |

The number of broadcast domains equals the number of VLANs (assuming one subnet per VLAN). Smaller domains limit the impact of broadcast traffic. The load imposed on each device by broadcasts is roughly:

$$L_{bcast} = \frac{N_{hosts} \times R_{bcast} \times S_{frame} \times 8}{1}\ \text{bit/s (aggregate seen by every host)}$$

where $N_{hosts}$ is the number of hosts in the domain, $R_{bcast}$ is the average broadcasts per second per host, and $S_{frame}$ is the average broadcast frame size in bytes. This is an illustrative estimate; real load depends on the protocols and devices in use.

### IEEE 802.1Q VLAN Fundamentals

#### The 802.1Q Tag

802.1Q inserts a 4-byte tag into the Ethernet frame between the source MAC address and the EtherType field.

| Field | Size | Purpose |
| --- | --- | --- |
| **TPID** (Tag Protocol Identifier) | 16 bits | Value `0x8100` identifies a tagged frame |
| **PCP** (Priority Code Point) | 3 bits | IEEE 802.1p priority, values 0 to 7 |
| **DEI** (Drop Eligible Indicator) | 1 bit | Marks frames that may be dropped under congestion |
| **VID** (VLAN Identifier) | 12 bits | VLAN number |

The 12-bit VID gives 4096 values, of which `0` (priority-tagged, no VLAN) and `4095` (reserved) are not usable as normal VLANs; the range is therefore 1 to 4094. VLAN 1 is the default VLAN on most switches.

The tag increases the maximum frame size from 1518 to 1522 bytes.

```mermaid
flowchart LR
    A[Dest MAC 6B] --> B[Source MAC 6B] --> C[802.1Q Tag 4B: TPID 0x8100 + PCP 3b + DEI 1b + VID 12b] --> D[EtherType 2B] --> E[Payload 46-1500B] --> F[FCS 4B]
```

#### Port Types

| Port Mode | Behavior | Typical Connection |
| --- | --- | --- |
| **Access port** | Belongs to a single VLAN; frames are untagged on the wire and the switch adds/removes the tag internally | PLCs, I/O, drives, HMIs, cameras |
| **Trunk port** | Carries frames of multiple VLANs, tagged (optionally one untagged native VLAN) | Switch-to-switch, switch-to-router, switch-to-firewall links |
| **Hybrid port** | Mix of tagged and untagged VLANs (terminology varies by vendor) | Devices that need both, for example a PLC with a VLAN-aware interface plus untagged traffic |

**Native VLAN:** The VLAN whose frames cross a trunk untagged. A mismatch in native VLAN settings between two trunk ends can cause traffic leaking and connectivity problems, so keep it consistent (and preferably unused for production traffic).

**Tagged vs. untagged:** End devices such as I/O blocks generally send untagged frames, and the access port assigns them to a VLAN. Some industrial devices and controllers can send tagged frames themselves (needed for PROFINET priority tagging on certain implementations).

```mermaid
flowchart TD
    SW1[Switch A] -- Trunk: VLANs 10, 20, 99 tagged --> SW2[Switch B]
    PLC[PLC] -- Access VLAN 10 untagged --> SW1
    CAM[Camera] -- Access VLAN 20 untagged --> SW1
    IO[Remote I/O] -- Access VLAN 10 untagged --> SW2
    ENG[Engineering PC] -- Access VLAN 99 untagged --> SW2
```

#### Frame Handling Rules

1. A frame arriving on an access port is assigned to that port's VLAN.
2. The switch forwards it only to ports that are members of the same VLAN (unicast learned by MAC address per VLAN, broadcast and unknown-unicast flooded within the VLAN).
3. On a trunk, the switch adds the 802.1Q tag with the VLAN ID; the receiving switch reads the tag to select the VLAN.
4. On egress to an access port, the tag is removed.
5. Frames tagged with a VLAN not allowed on the trunk are dropped.

### VLAN Design Approaches

| Approach | Description | Notes |
| --- | --- | --- |
| **Port-based VLAN** | Membership determined by the switch port | Most common and simplest in industrial use |
| **Tag-based (802.1Q)** | Membership carried in the frame tag | Standard for trunks |
| **MAC-based VLAN** | Membership determined by source MAC | Flexible but harder to manage (model dependent) |
| **Protocol-based VLAN** | Membership determined by EtherType/protocol | Rarely used in modern designs |
| **Private VLAN (PVLAN)** | Isolates ports within one VLAN (isolated/community ports with a promiscuous port to the gateway) | Useful for isolating identical machines that share a subnet (model dependent) |
| **Voice/auxiliary VLAN** | Dedicated VLAN for a device class | Occasionally used for cameras or telephony |

### VLAN Planning for Industrial Networks

#### Typical VLAN Categories

| VLAN Purpose | Example ID | Contents |
| --- | --- | --- |
| **Control (cell/area)** | 10, 11, 12… | PLC, remote I/O, drives, HMI for one cell |
| **Safety** | 30 | Safety controllers and devices (where a separate segment is required by the safety concept) |
| **Vision / high-bandwidth** | 20 | Cameras and image servers |
| **Engineering / maintenance** | 40 | Engineering stations, laptops (access controlled) |
| **SCADA / supervisory** | 50 | HMI servers, SCADA clients, historians |
| **Management** | 99 | Switch, router, and device management interfaces |
| **Guest / vendor remote access** | 200 | Third-party support (strongly restricted) |
| **Unused ports (parking)** | 999 | Disabled or isolated placeholder VLAN with no routing |

The VLAN IDs are illustrative. Choose a consistent numbering scheme and document it.

#### Sizing Subnets and Addressing

Each VLAN normally maps to one IP subnet. The number of usable host addresses for a prefix length $p$ is:

$$N_{hosts} = 2^{(32-p)} - 2$$

| Prefix | Subnet Mask | Usable Hosts |
| --- | --- | --- |
| /24 | 255.255.255.0 | 254 |
| /25 | 255.255.255.128 | 126 |
| /26 | 255.255.255.192 | 62 |
| /27 | 255.255.255.224 | 30 |
| /28 | 255.255.255.240 | 14 |

**Example: Address plan**

| VLAN | Name | Subnet | Gateway |
| --- | --- | --- | --- |
| 10 | CELL1_CONTROL | 192.168.10.0/24 | 192.168.10.1 |
| 20 | CELL1_VISION | 192.168.20.0/24 | 192.168.20.1 |
| 40 | ENGINEERING | 192.168.40.0/24 | 192.168.40.1 |
| 50 | SCADA | 192.168.50.0/24 | 192.168.50.1 |
| 99 | MANAGEMENT | 192.168.99.0/24 | 192.168.99.1 |

Size subnets for growth (a common guideline is to reserve 20 to 30 percent spare addresses), and keep addressing hierarchical so that firewall and routing rules are simple.

### Inter-VLAN Routing

Devices in different VLANs communicate only through a Layer 3 device.

| Method | Description | Comment |
| --- | --- | --- |
| **Router-on-a-stick** | One router interface with sub-interfaces per VLAN over a trunk | Simple; the single link can become a bottleneck |
| **Layer 3 switch (SVI)** | Switch provides a routed VLAN interface (Switch Virtual Interface) per VLAN | Wire-speed routing; common in distribution/core layers |
| **Firewall between VLANs** | Firewall interfaces or zones route and filter inter-VLAN traffic | Best for security-critical boundaries (for example OT to DMZ) |
| **Industrial router/firewall per machine** | NAT or routed boundary at each machine | Helps standardized machines share addressing (1:1 NAT) |

```mermaid
flowchart TD
    FW[Firewall / Layer 3 Switch] -- Trunk --> DS[Distribution Switch]
    DS -- Trunk VLAN 10,20 --> CS1[Cell Switch 1]
    DS -- Trunk VLAN 11,21 --> CS2[Cell Switch 2]
    CS1 --> PLC1[PLC 1 - VLAN 10]
    CS1 --> CAM1[Camera 1 - VLAN 20]
    CS2 --> PLC2[PLC 2 - VLAN 11]
    CS2 --> CAM2[Camera 2 - VLAN 21]
```

**Design considerations for routed traffic:**

- Routing adds latency and is unsuitable for Layer 2 real-time protocols, so keep controller and I/O devices in the same VLAN.
- Only specific traffic (for example OPC UA, Modbus TCP, or HMI connections to the PLC) should be routed between VLANs, and it should be permitted by explicit rules.
- Multicast routing (for example EtherNet/IP I/O across subnets) requires multicast routing support and appropriate time-to-live settings [Inference: behavior depends on the device and switch configuration]. Prefer keeping producers and consumers in one VLAN.

### Protocol Considerations

| Protocol | Segmentation Consideration |
| --- | --- |
| **PROFINET RT / IRT** | Layer 2 (EtherType `0x8892`); not routable. Controller and devices must share one Layer 2 domain. DCP discovery and LLDP topology use Layer 2 multicast and must not be blocked by VLAN boundaries. VLAN priority tagging (PCP) must be preserved end to end. |
| **EtherNet/IP** | CIP over TCP/UDP/IP (ports 44818 and 2222); routable. I/O multicast requires IGMP snooping and a querier per VLAN; multicast TTL may be 1 by default in some devices, which stops routing across subnets [Inference: device dependent]. |
| **EtherCAT** | Layer 2 (EtherType `0x88A4`); typically runs on a dedicated port or segment of the master, isolated from other networks. |
| **Modbus TCP** | TCP port 502; routable; commonly filtered by firewalls between zones. |
| **OPC UA** | TCP (default 4840, configurable); routable; suitable for crossing zone boundaries with security modes enabled. |
| **MQTT** | TCP 1883 (plain) or 8883 (TLS); typically through a broker in the DMZ. |
| **PTP (IEEE 1588 / 802.1AS)** | Time synchronization messages are Layer 2 or UDP multicast; keep time-critical devices in one domain and use PTP-aware switches. |

### Multicast and Broadcast Management within VLANs

VLANs contain multicast but do not filter it inside a VLAN. Combine VLANs with:

| Mechanism | Function |
| --- | --- |
| **IGMP snooping** | Forward multicast only to ports with subscribers |
| **IGMP querier** | One per VLAN, polling group membership so snooping tables age correctly |
| **Storm control** | Rate limiting of broadcast, multicast, and unknown-unicast traffic per port |
| **Static multicast filtering** | Explicit group-to-port mapping for known groups |

### Quality of Service with VLANs

The 802.1p PCP field within the VLAN tag carries priority through the network. A managed switch maps PCP (Layer 2) or DSCP (Layer 3) to egress queues.

| Traffic | Typical PCP (illustrative) |
| --- | --- |
| PTP / time synchronization | 7 |
| PROFINET RT cyclic | 6 |
| EtherNet/IP scheduled I/O | 4 to 5 |
| SCADA and explicit messaging | 3 |
| Engineering, HTTP, FTP | 0 to 1 |

Always follow the protocol vendor's QoS recommendation. Tagged frames from a device with PCP set will be handled by queues only if the switch is configured to trust the PCP field.

### Security Aspects of VLANs

VLANs provide logical separation but are not, by themselves, a robust security control.

#### Known Weaknesses and Mitigations

| Threat | Description | Mitigation |
| --- | --- | --- |
| **VLAN hopping via switch spoofing** | A device negotiates a trunk (for example through dynamic trunking protocols) and gains access to all VLANs | Disable dynamic trunk negotiation; set access ports explicitly to access mode |
| **VLAN hopping via double tagging** | Attacker sends frames with two tags; the native VLAN tag is stripped and the inner tag is forwarded | Do not use the native VLAN for production traffic; set the native VLAN to an unused ID; tag the native VLAN where supported |
| **Unused ports** | Open ports allow unauthorized connections | Shut down unused ports and/or assign them to an isolated parking VLAN |
| **MAC flooding / CAM overflow** | Overflows the MAC table, causing the switch to flood traffic | Port security (MAC limits), storm control |
| **Spanning-tree manipulation** | Rogue switch changes the root bridge | BPDU guard, root guard on access ports |
| **DHCP and ARP spoofing** | Rogue DHCP server or ARP poisoning | DHCP snooping, dynamic ARP inspection (model dependent) |
| **Default VLAN misuse** | Management or device traffic left in VLAN 1 | Move management to a dedicated VLAN; do not use VLAN 1 for production |
| **Management plane exposure** | Switch reachable from all VLANs | Restrict management access to a management VLAN with ACLs and secure protocols (SSH, HTTPS, SNMPv3) |

#### Access Control Between Segments

- **ACLs on Layer 3 switches:** Permit only required source, destination, and port combinations between VLANs.
- **Stateful firewalls:** Inspect and control inter-zone traffic, and provide logging. Industrial firewalls with deep packet inspection for protocols such as Modbus and CIP can restrict function codes or services [Inference: feature availability varies by product].
- **Port-based authentication (IEEE 802.1X):** Assign VLANs dynamically based on device or user identity where supported.
- **Default deny:** Block all inter-zone traffic and allow only documented flows.

### Zones, Conduits, and the Purdue Model

**IEC 62443** describes segmentation through **zones** (groups of assets with common security requirements) and **conduits** (controlled communication paths between zones). VLANs, firewalls, and DMZs implement these constructs.

| Purdue Level | Function | Segmentation Practice |
| --- | --- | --- |
| **Level 0** | Sensors and actuators | Local device-level networks |
| **Level 1** | Basic control (PLCs, drives) | Cell/area VLANs with real-time traffic |
| **Level 2** | Supervisory (HMI, SCADA) | Separate VLAN/zone; controlled access to Level 1 |
| **Level 3** | Site operations (MES, historian) | Separate zone; controlled access to Level 2 |
| **Level 3.5** | Industrial DMZ | Firewalled zone hosting brokers, jump servers, patch and antivirus servers |
| **Level 4 to 5** | Enterprise and cloud | IT network; no direct path to control levels |

```mermaid
flowchart TD
    ENT[Enterprise IT - Levels 4/5] --> FW1[Enterprise Firewall]
    FW1 --> DMZ[Industrial DMZ - Level 3.5: broker, jump host, patch server]
    DMZ --> FW2[OT Firewall]
    FW2 --> OPS[Site Operations - Level 3: MES, historian]
    OPS --> SUP[Supervisory - Level 2: SCADA, HMI - VLAN 50]
    SUP --> L3[Core / Distribution Layer 3 Switch]
    L3 --> C1[Cell 1 Control - VLAN 10]
    L3 --> C2[Cell 2 Control - VLAN 11]
    L3 --> ENG[Engineering - VLAN 40]
```

**Zone design principles:**

- Group assets with similar criticality and trust level.
- Define conduits explicitly, and allow only necessary protocols and directions.
- Do not allow direct connections from the enterprise network to control levels; use the DMZ and brokered or proxied protocols.
- Consider separate zones for safety instrumented systems, according to the risk assessment and standards (IEC 61511, IEC 62443).
- Treat remote access as a separate, tightly controlled conduit with multi-factor authentication.

### Physical vs. Logical Segmentation

| Approach | Advantages | Disadvantages |
| --- | --- | --- |
| **Physical separation (dedicated switches and cabling)** | Strongest isolation; no shared failure or configuration mode; simple to reason about | Higher cost, more cabling and cabinet space |
| **VLAN (logical) separation** | Flexible, cost-effective, reuses infrastructure | Depends on correct switch configuration; shared hardware means shared failures |
| **Firewall / router boundary** | Enforces policy and logging between segments | Adds latency and cost; needs rule management |
| **Air gap** | Highest isolation | Difficult operationally (data transfer, updates); often only virtually true in practice |

A common pattern is to use VLANs within the plant and physical or firewall separation at critical boundaries (for example safety networks, or the OT/IT boundary).

### Configuration Examples

#### Example 1: Access and Trunk Ports (Generic Syntax)

```text
! Illustrative, vendor-neutral syntax; commands differ per manufacturer

vlan 10  name CELL1_CONTROL
vlan 20  name CELL1_VISION
vlan 40  name ENGINEERING
vlan 99  name MANAGEMENT
vlan 999 name PARKING

! End-device access ports
interface port1            ! PLC
  switchport mode access
  switchport access vlan 10
interface port2            ! Vision camera
  switchport mode access
  switchport access vlan 20
interface port3            ! Engineering laptop port
  switchport mode access
  switchport access vlan 40

! Trunk uplink to distribution switch
interface uplink1
  switchport mode trunk
  switchport trunk native vlan 999
  switchport trunk allowed vlan 10,20,40,99

! Unused ports
interface range port6-port12
  switchport mode access
  switchport access vlan 999
  shutdown
```

Using an unused VLAN (999) as native VLAN on trunks and for parked ports reduces the risk of double-tagging attacks. The syntax is illustrative; consult the manufacturer's documentation.

#### Example 2: Inter-VLAN ACL on a Layer 3 Switch (Generic)

```text
! Allow SCADA (VLAN 50) to reach the PLC (192.168.10.10) via OPC UA only
ip access-list SCADA_TO_CELL1
  permit tcp 192.168.50.0/24 host 192.168.10.10 eq 4840
  permit icmp 192.168.50.0/24 host 192.168.10.10 echo
  deny   ip any any log

interface vlan 50
  ip access-group SCADA_TO_CELL1 out
```

Verify the direction (in or out) and rule order for the platform in use. In a stateful firewall, return traffic is handled automatically; a stateless ACL requires explicit return rules.

#### Example 3: Verification Commands (Generic)

```text
show vlan brief                     ! VLAN membership per port
show interfaces trunk               ! Allowed VLANs, native VLAN
show mac address-table vlan 10      ! MAC learning within VLAN 10
show ip route                       ! Routed paths
show igmp snooping                  ! Snooping and querier state
ping 192.168.10.10 source vlan 50   ! Test routed reachability
```

### Worked Example: Segmenting a Production Line

**Situation:** A production line has one PLC (PROFINET), 12 remote I/O blocks, 4 drives, 1 HMI, 2 vision cameras (about 80 Mbit/s each), an engineering station, and a SCADA connection to a plant network.

**Design:**

1. **VLAN 10 (Control):** PLC, remote I/O, drives, and HMI in one Layer 2 domain so PROFINET RT and DCP work without routing.
2. **VLAN 20 (Vision):** Both cameras and the image server, on gigabit ports and uplinks, isolated from control traffic.
3. **VLAN 40 (Engineering):** Engineering station reachable to the PLC through an ACL or firewall rule for programming ports only.
4. **VLAN 99 (Management):** Switch management interfaces.
5. **Inter-VLAN policy:** The vision server may send results to the PLC over one defined TCP port; SCADA reads data via OPC UA on port 4840; everything else is denied.
6. **Boundary:** A firewall between the line network and the plant network, allowing only OPC UA from the SCADA server.

**Bandwidth check on the vision uplink:** Two cameras at 80 Mbit/s each give 160 Mbit/s.

$$U_{1G} = \frac{160}{1000} \times 100\% = 16\%$$

This is well within a 1 Gbit/s link (a design guideline is to keep sustained load under about 30 to 50 percent [Inference: guideline, not a fixed limit]). On a 100 Mbit/s link, the same load would exceed capacity, which demonstrates why the vision VLAN needs gigabit uplinks and why isolating it protects the 100 Mbit/s control network.

**Result:** Control traffic remains unaffected by camera bursts, broadcasts stay within VLAN boundaries, and only defined flows cross zones.

### Interaction With Redundancy Protocols

| Protocol | VLAN Consideration |
| --- | --- |
| **RSTP / MSTP** | RSTP runs one spanning-tree instance for all VLANs (or per-VLAN variants on some platforms); MSTP maps groups of VLANs to instances so different VLANs can use different active links |
| **MRP** | Ring protocol frames use dedicated Layer 2 addressing; ensure ring ports carry all necessary VLANs and that the ring domain is consistent |
| **DLR** | Ring frames are handled at Layer 2; VLANs must be allowed on both ring ports |
| **Link aggregation (LACP)** | Trunk over an aggregated bundle; allowed VLAN lists must match on all members and both ends |
| **HSR / PRP** | Frames are duplicated across paths; VLAN tags travel with them, so both networks must carry the same VLAN set |

Apply the same allowed-VLAN list on ring and redundant links; an omitted VLAN on one path breaks connectivity only after a failover, a hidden fault that is discovered late unless tested.

### Commissioning and Documentation

1. **Create the VLAN plan:** IDs, names, subnets, gateways, purposes, and owners.
2. **Document port assignments:** For every switch port, record VLAN, connected device, and mode (access, trunk).
3. **Define conduits:** List every permitted inter-zone flow (source, destination, protocol, port, direction, justification).
4. **Configure switches from a template:** Use a standard baseline (management VLAN, secure protocols, disabled unused ports, native VLAN, storm control).
5. **Verify:** Confirm VLAN membership, trunk allowed lists, IGMP querier presence, and ACL behavior.
6. **Test failure scenarios:** Ring breaks, uplink loss, and switch replacement; confirm all required VLANs still pass.
7. **Back up configurations** and track changes under a documented change management process.
8. **Audit periodically:** Review unused ports, stale rules, and unexpected devices (MAC tables, network scans, passive monitoring).

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Devices in the same VLAN cannot communicate across switches | VLAN missing or not allowed on the trunk, or trunk not established | Check `allowed vlan` lists and VLAN existence on both switches |
| Device unreachable after moving to another port | Port in the wrong VLAN | Verify the port's access VLAN and the device's IP subnet |
| Controller cannot find PROFINET devices | Devices in different VLANs, DCP/LLDP blocked, or VLAN tag mismatch | Place controller and devices in the same VLAN; ensure Layer 2 multicast is not filtered |
| Inter-VLAN traffic fails | No gateway configured, ACL or firewall block, missing SVI | Check default gateway on devices, routing table, and ACL/firewall logs |
| Multicast I/O connection drops | IGMP snooping without a querier, or TTL limit on routed multicast | Enable one querier per VLAN; keep producer and consumer in one VLAN |
| Broadcast storm | Loop, or missing loop protection between VLAN segments | Enable RSTP/MRP correctly; use storm control; find the looped cable |
| Native VLAN mismatch warnings | Different native VLAN settings on trunk ends | Align native VLAN settings |
| Devices lose real-time connection during failover | Redundant path does not carry the VLAN, or watchdog shorter than recovery time | Align allowed VLANs on all paths; increase watchdog or use faster redundancy |
| Priority not respected | Switch does not trust PCP, or PCP remapped/cleared | Configure trust mode and queue mapping consistently |
| Management access lost after VLAN change | Management VLAN altered or removed from the trunk | Use console access; plan management VLAN changes carefully with rollback |
| Duplicate IP address alarms | Same subnet reused in different VLANs bridged by mistake, or a static IP conflict | Check MAC and ARP tables per VLAN; verify no VLAN bridging |

**Diagnostic tools:**

- Switch CLI or web pages showing VLAN membership, trunk status, and MAC tables.
- **Port mirroring plus Wireshark** to inspect tags (Wireshark displays 802.1Q VID and PCP); note that some network adapters strip VLAN tags in captures unless configured otherwise.
- `ping`, `traceroute`, and ARP tables to test reachability and gateways.
- Network scanners and passive monitoring to inventory devices per segment.

Behavior varies by vendor, firmware, and installation; consult manufacturer documentation.

### Best Practices Summary

- Segment by **function and criticality**: control, safety, vision, engineering, SCADA, management, and guest/remote access.
- Keep **Layer 2 real-time protocol devices** (PROFINET, EtherCAT) and their controller in one Layer 2 domain.
- Use **managed switches** and configure ports explicitly (access or trunk); **disable dynamic trunk negotiation**.
- **Do not use VLAN 1** for production or management; use an unused VLAN as native VLAN on trunks.
- **Shut down or park unused ports.**
- Apply **default-deny** policies between zones, and allow only documented flows through ACLs or firewalls.
- Enable **IGMP snooping with a querier** in VLANs carrying multicast I/O.
- Preserve **QoS markings** (PCP/DSCP) and configure queue mapping consistently.
- Ensure **redundant paths** carry the same VLANs and test failover.
- Place an **industrial DMZ** between IT and OT, with no direct enterprise-to-control paths.
- **Document** the VLAN plan, addressing, conduits, and port maps, and keep configuration backups.
- Combine VLANs with **firewalls, port security, and monitoring**, since VLANs alone are not a sufficient security boundary.
- **Test** segmentation with real traffic and failure scenarios before production.

### Conclusion

VLANs and network segmentation are foundational for reliable and secure PLC networks. IEEE 802.1Q VLANs partition a shared switching infrastructure into isolated broadcast domains, while Layer 3 routing, ACLs, firewalls, and industrial DMZs control the conduits between zones. Effective designs keep real-time Layer 2 traffic within a single VLAN, separate high-bandwidth and engineering traffic, preserve priority markings, manage multicast with IGMP snooping, and harden switches against VLAN-based attacks. Because VLANs are a logical rather than absolute security boundary, they should be combined with physical separation where appropriate, strict access control, monitoring, and tested failover behavior, and documented as part of an IEC 62443 zones-and-conduits strategy.

**Related Topics**

- IEEE 802.1Q trunking, native VLANs, and MSTP
- Layer 3 switching, inter-VLAN routing, and industrial firewalls
- IGMP snooping and multicast management for EtherNet/IP
- IEC 62443 zones and conduits and the industrial DMZ
- Port security, 802.1X, and dynamic VLAN assignment
- Quality of Service (802.1p PCP, DSCP) for real-time traffic
- Redundancy protocols (RSTP, MRP, DLR, HSR, PRP) and VLAN interaction
- Network Address Translation (NAT) for machine builders and standardized machines
- Secure remote access and jump hosts for OT networks
- Network monitoring, asset discovery, and Wireshark analysis of tagged traffic
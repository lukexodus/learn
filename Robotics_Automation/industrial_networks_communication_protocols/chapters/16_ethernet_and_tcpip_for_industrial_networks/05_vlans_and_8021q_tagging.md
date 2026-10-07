## VLANs and 802.1Q Tagging


### Overview

A **Virtual LAN (VLAN)** partitions a physical switched Ethernet infrastructure into multiple logical Layer 2 networks, each forming a separate **broadcast domain**. **IEEE 802.1Q** is the standard that defines VLAN bridging, including the 4-byte tag inserted into Ethernet frames so that VLAN membership and priority can be carried across links shared by multiple VLANs (trunks). In industrial networks, VLANs separate control, motion, safety, vision, engineering, and management traffic, limit the reach of broadcast and multicast frames, support quality-of-service (QoS) prioritization, and form one building block of the zone-and-conduit model of IEC 62443.

A brief refresher on two prerequisite concepts: a **broadcast domain** is the set of devices that receive a frame sent to `FF:FF:FF:FF:FF:FF`, and a switch normally **learns** source MAC addresses per port and **floods** broadcast, multicast (without snooping), and unknown-unicast frames within that domain. Without VLANs, every port on an interconnected switch network belongs to one broadcast domain.

**Key Points**

- Each VLAN is identified by a 12-bit **VLAN ID (VID)**; usable values are 1 to 4094 (0 and 4095 are reserved).
- The 802.1Q tag adds 4 bytes: a 16-bit TPID (`0x8100`) and a 16-bit TCI containing PCP (3 bits), DEI (1 bit), and VID (12 bits).
- **Access ports** carry one VLAN untagged to end devices; **trunk ports** carry multiple VLANs tagged between switches.
- Traffic between VLANs must pass through a Layer 3 device (router, Layer 3 switch, or firewall).
- VLANs provide segmentation, not a complete security boundary; firewalls and ACLs must enforce policy between zones.
- Defaults, table sizes, and feature limits (for example, number of VLANs supported) differ by vendor and firmware; verify against device datasheets and the current IEEE 802.1Q edition.

### Why VLANs in Industrial Networks

| Problem without VLANs | VLAN benefit |
| --- | --- |
| Broadcasts (ARP, DCP, DHCP) reach every device | Broadcast traffic confined to the VLAN |
| Multicast flooding of low-speed device ports | Smaller flood domain, combined with IGMP snooping |
| Office and control traffic share one domain | Logical separation of traffic classes |
| Hard to prioritize real-time traffic | 802.1p priority carried in the tag across switches |
| Physical rewiring to move a device to another network | Reassign the port to another VLAN in configuration |
| Flat network, lateral movement for attackers | Segmentation as one layer of defense in depth |

**Typical industrial VLAN plan (illustrative)**

| VLAN ID | Name | Purpose | Notes |
| --- | --- | --- | --- |
| 10 | CONTROL | PLC to I/O and drives (PROFINET, EtherNet/IP) | Real-time traffic, high priority |
| 20 | MOTION | Synchronized drives | Separate to protect timing |
| 30 | SAFETY | Safety protocol traffic (PROFIsafe, CIP Safety) | Availability-sensitive |
| 40 | VISION | Cameras, image streams | High-bandwidth, isolated |
| 50 | ENGINEERING | Laptops, engineering stations, HMIs | Restricted access |
| 99 | MANAGEMENT | Switch and device management interfaces | ACL-protected |
| 999 | UNUSED/NATIVE | Unused native VLAN and quarantine | No devices assigned |

VLAN IDs and names are plant-specific design choices, not standardized values.

### 802.1Q Frame Format

The tag is inserted between the source MAC address and the original EtherType/length field.

```plaintext
Untagged:  | Dest MAC 6 | Src MAC 6 | EtherType 2 | Payload 46-1500 | FCS 4 |

Tagged:    | Dest MAC 6 | Src MAC 6 | TPID 0x8100 (2) | TCI (2) | EtherType 2 | Payload 42-1500 | FCS 4 |
                                      \_______ 802.1Q tag: 4 bytes _______/
```

**Tag fields**

| Field | Size | Description |
| --- | --- | --- |
| TPID (Tag Protocol Identifier) | 16 bits | `0x8100` for a customer VLAN tag (C-tag) |
| PCP (Priority Code Point) | 3 bits | Priority 0 to 7 (IEEE 802.1p) |
| DEI (Drop Eligible Indicator) | 1 bit | Marks frames that may be discarded first under congestion (formerly CFI) |
| VID (VLAN Identifier) | 12 bits | VLAN number, 0 to 4095 |

$$\text{TCI} = (\text{PCP} \ll 13) \mid (\text{DEI} \ll 12) \mid \text{VID}$$

**Reserved VIDs**

| VID | Meaning |
| --- | --- |
| 0 | Priority-tagged frame: carries PCP only, no VLAN membership (receiver assigns the port's VLAN) |
| 1 | Default VLAN on most switches (factory default membership of all ports) |
| 4095 | Reserved, must not be used |

**Frame size effects**

- The tag adds 4 bytes: the maximum tagged frame is 1522 bytes (1518 + 4), and the minimum frame remains 64 bytes, so the minimum payload before padding becomes 42 bytes.
- The FCS is recomputed whenever a switch adds or removes a tag.
- Devices and links that enforce a 1518-byte limit may drop maximum-size tagged frames ("giants"); the payload MTU of 1500 bytes is unaffected.
- Number of possible VLANs:

$$N_{\text{VLAN}} = 2^{12} - 2 = 4094$$

**Example: decoding a TCI value**

```plaintext
Raw bytes after the source MAC:  81 00 C0 0A  88 92
TPID      : 0x8100                     -> 802.1Q tagged frame
TCI       : 0xC00A = 1100 0000 0000 1010 (binary)
  PCP     : 110b = 6                   -> high priority (commonly real-time cyclic traffic)
  DEI     : 0
  VID     : 0000 0000 1010b = 10       -> VLAN 10 (CONTROL)
EtherType : 0x8892                     -> PROFINET real-time
```

### Port Types and Frame Handling

```mermaid
flowchart TD
    PLC["PLC (untagged)"] --> SWA["Switch A: access port VLAN 10"]
    IO["I/O device (untagged)"] --> SWA
    ENG["Engineering PC (untagged)"] --> SWA2["Switch A: access port VLAN 50"]
    SWA --> TR["Trunk link: tagged VLANs 10, 50, 99"]
    SWA2 --> TR
    TR --> SWB["Switch B"]
    SWB --> D1["Drive (access VLAN 10)"]
    SWB --> MGMT["Management interface (VLAN 99)"]
```

**Access port**

- Belongs to exactly one VLAN, the **Port VLAN ID (PVID)**.
- Ingress: untagged frames are classified into the PVID; frames with a tag are typically dropped or, if the tag VID equals the PVID, accepted depending on the implementation [Inference: behavior varies by vendor].
- Egress: frames leave untagged.
- End devices (PLCs, I/O modules, drives, HMIs) are usually unaware of VLANs.

**Trunk port (tagged port)**

- Carries multiple VLANs, each frame with its 802.1Q tag.
- An **allowed VLAN list** restricts which VLANs may cross the link.
- **Native VLAN** (vendor term) or **untagged VLAN** (IEEE term, the port's PVID on a trunk): frames belonging to this VLAN cross the trunk without a tag. A native VLAN mismatch between two ends leaks traffic between VLANs and should be avoided.

**Hybrid port**

- Some vendors allow a port to carry certain VLANs tagged and others untagged (for example, a device port carrying VLAN 10 untagged and VLAN 99 tagged). Terminology (hybrid, general) differs by vendor.

**VLAN-aware end devices**

- Some industrial devices, IP phones, and servers send and receive tagged frames themselves (for example, a device that marks its real-time traffic with PCP 6 and VID 10). Switch port configuration must then permit the tag, typically as a trunk or hybrid port.

**Ingress and egress decision process**

```mermaid
flowchart TD
    A["Frame arrives on port"] --> B{"Tagged with VID?"}
    B -- "Yes" --> C{"VID in port's allowed list?"}
    C -- "No" --> X["Discard (ingress filtering)"]
    C -- "Yes" --> D["Classify frame into VID"]
    B -- "No" --> E["Classify frame into port PVID"]
    D --> F["Forwarding lookup in VLAN's MAC table"]
    E --> F
    F --> G{"Egress port is member of VLAN?"}
    G -- "No" --> Y["Do not forward"]
    G -- "Yes" --> H{"Egress port tags this VLAN?"}
    H -- "Yes" --> I["Send with 802.1Q tag"]
    H -- "No" --> J["Send untagged"]
```

### VLAN-Aware Forwarding

- Switches keep a MAC table keyed by **(VID, MAC)**, known as independent VLAN learning (IVL). Some devices use shared VLAN learning (SVL) with a single table [Inference: IVL is typical in modern switches].
- Unknown-unicast, broadcast, and multicast frames are flooded only to ports that are members of the frame's VLAN.
- **VLAN membership tables** define, per VLAN, which ports are members and whether each transmits tagged or untagged.
- **Ingress filtering** drops frames whose VID is not allowed on the ingress port; this is a first line of defense against VLAN misconfiguration and some VLAN hopping attempts.
- Spanning tree modes: per-VLAN variants (vendor-specific, such as PVST+) and **MSTP** (IEEE 802.1s), which maps groups of VLANs to a limited number of spanning-tree instances, exist alongside single-instance RSTP. All VLANs share one topology under single-instance RSTP, which can leave some links blocked for all VLANs.

### Priority Tagging (IEEE 802.1p)

The PCP field provides eight priority levels used by switches to select an egress queue.

| PCP | Traffic class name (IEEE 802.1Q recommendation) | Typical industrial use |
| --- | --- | --- |
| 7 | Network control | Protocol control traffic |
| 6 | Voice / Internetwork control | Commonly used for real-time cyclic I/O (for example PROFINET RT) |
| 5 | Video | Streaming, vision |
| 4 | Controlled load | Important data |
| 3 | Excellent effort | Business-critical |
| 2 | Spare | Alarms, diagnostics [Inference: profile-dependent] |
| 1 | Background | Bulk transfers |
| 0 | Best effort | Default traffic |

- Actual default PCP values depend on the protocol profile and vendor configuration; PROFINET RT commonly uses PCP 6, and PTP and other time-critical traffic may use other classes [Inference: verify in the relevant profile specification].
- Switches typically provide 4 to 8 egress queues; a PCP-to-queue mapping table (configurable on managed switches) assigns each priority value to a queue. With fewer queues than priorities, several PCP values share a queue.
- Scheduling options include strict priority, weighted round robin, and weighted fair queuing. Strict priority can starve low-priority traffic if high-priority load is not bounded.
- Priority is preserved only if every switch on the path trusts and maps the PCP consistently; an untrusted port rewrites or ignores the value.
- Layer 3 marking (**DSCP**) is separate: a trust setting determines whether a switch uses PCP, DSCP, or port-based classification, and a mapping between DSCP and PCP may be needed at Layer 3 boundaries.

**Blocking time on a shared link (non-preemptive)**

$$T_{\text{block}} = \frac{8 \cdot L_{\max}}{R}$$

For $L_{\max} = 1538$ bytes (maximum frame including preamble and interframe gap) at 100 Mbit/s, $T_{\text{block}} \approx 123\ \mu\text{s}$ per hop. Even a high-priority VLAN frame may wait this long behind a large best-effort frame already being transmitted, unless frame preemption (IEEE 802.1Qbu / 802.3br) is available.

### Inter-VLAN Communication

VLANs are separate Layer 2 domains, so each typically maps to its own IP subnet, and communication between VLANs requires routing.

| Method | Description | Notes |
| --- | --- | --- |
| Router on a stick | One router interface as a trunk with subinterfaces per VLAN | Simple, limited throughput |
| Layer 3 switch (SVI) | Switch virtual interfaces route between VLANs in hardware | Common in plant distribution and core layers |
| Firewall | Routing with stateful filtering between VLANs | Preferred for zone boundaries under IEC 62443 |

**Example: subnet plan**

```plaintext
VLAN 10  CONTROL      192.168.10.0/24   gateway 192.168.10.1 (SVI on L3 switch)
VLAN 50  ENGINEERING  192.168.50.0/24   gateway 192.168.50.1
VLAN 99  MANAGEMENT   192.168.99.0/24   gateway 192.168.99.1

Policy (enforced by ACL or firewall):
  ENGINEERING -> CONTROL : permit specific engineering protocols only
  CONTROL -> ENGINEERING : deny (except return traffic)
  Any -> MANAGEMENT      : permit only from jump host
```

- Real-time protocols that run directly on Ethernet without IP (for example PROFINET RT, EtherCAT, POWERLINK) cannot be routed between VLANs and remain within one Layer 2 domain. Devices and controllers exchanging such traffic must reside in the same VLAN [Inference: verify per protocol specification].
- Multicast and broadcast discovery protocols (PROFINET DCP, EtherNet/IP list identity, vendor discovery tools) work only inside one VLAN unless relayed.
- Routing adds latency and a potential bottleneck; keep cyclic real-time traffic inside a VLAN whenever possible.

### VLAN Configuration Examples

**Switch configuration (Cisco IOS style, conceptual)**

```plaintext
vlan 10
 name CONTROL
vlan 50
 name ENGINEERING
vlan 99
 name MANAGEMENT
!
interface GigabitEthernet1/0/1
 description PLC-01
 switchport mode access
 switchport access vlan 10
 spanning-tree portfast
!
interface GigabitEthernet1/0/24
 description Uplink to distribution
 switchport mode trunk
 switchport trunk encapsulation dot1q
 switchport trunk native vlan 999
 switchport trunk allowed vlan 10,50,99
 switchport nonegotiate
!
interface Vlan99
 ip address 192.168.99.11 255.255.255.0
```

**Linux VLAN sub-interface (for a gateway or edge device)**

```plaintext
# Create a VLAN 10 sub-interface on eth0
ip link add link eth0 name eth0.10 type vlan id 10
ip addr add 192.168.10.50/24 dev eth0.10
ip link set dev eth0.10 up

# Set egress priority mapping: Linux socket priority 0..7 -> PCP 0..7 (identity)
ip link set dev eth0.10 type vlan egress-qos-map 0:0 1:1 2:2 3:3 4:4 5:5 6:6 7:7

# Verify
ip -d link show eth0.10
```

Command syntax varies between vendors and operating systems; the examples illustrate concepts only.

**Example: building a tagged frame in Python**

```python
import struct

def mac_to_bytes(mac: str) -> bytes:
    return bytes(int(b, 16) for b in mac.replace("-", ":").split(":"))

def vlan_tag(pcp: int, dei: int, vid: int) -> bytes:
    assert 0 <= pcp <= 7 and dei in (0, 1) and 0 <= vid <= 4095
    tci = (pcp << 13) | (dei << 12) | vid
    return struct.pack("!HH", 0x8100, tci)

def build_tagged_header(dst, src, pcp, dei, vid, ethertype):
    return (mac_to_bytes(dst) + mac_to_bytes(src)
            + vlan_tag(pcp, dei, vid) + struct.pack("!H", ethertype))

hdr = build_tagged_header("01:0E:CF:00:00:00", "00:1B:1B:12:34:56",
                          pcp=6, dei=0, vid=10, ethertype=0x8892)
print(hdr.hex(" "))
```

**Output**

```plaintext
01 0e cf 00 00 00 00 1b 1b 12 34 56 81 00 c0 0a 88 92
```

The output confirms TPID `8100`, TCI `c00a` (PCP 6, DEI 0, VID 10), and EtherType `8892`. Payload and FCS are omitted; real systems generate the FCS in NIC hardware.

### Advanced VLAN Features

**Private VLANs (PVLAN) and port isolation**

- Restrict communication between ports within one VLAN. In a typical PVLAN design, **isolated** ports talk only to **promiscuous** ports (for example, the gateway), while **community** ports also talk to ports of the same community.
- Useful for identical machines or cells that must reach a shared server or gateway but not each other.
- Not all industrial switches support PVLANs; simple **port isolation** or protected-port features may be available instead.

**Voice/auxiliary and management VLANs**

- A dedicated management VLAN isolates switch and device management interfaces and is reachable only from defined hosts.

**MAC-based, protocol-based, and dynamic VLAN assignment**

- Some switches assign VLANs by source MAC address or protocol type, and **IEEE 802.1X with RADIUS** can assign a VLAN dynamically after authentication. Many field devices lack an 802.1X supplicant, so MAC authentication bypass or static assignment is used for them [Inference: depends on device capabilities].

**VLAN registration (GVRP/MVRP)**

- **MVRP** (IEEE 802.1ak, part of 802.1Q) propagates VLAN membership between switches automatically. It is rarely used in industrial plants, where static configuration is preferred for predictability and security.

**Q-in-Q (IEEE 802.1ad, provider bridging)**

- Adds a second tag: an outer S-tag (TPID `0x88A8`) over the inner C-tag (`0x8100`). Used by service providers to transport customer VLANs, and occasionally in large industrial or utility networks that carry many site VLANs over a shared backbone. Each extra tag adds 4 bytes to the frame.

**Per-stream and TSN-related VLAN use**

- Time-Sensitive Networking profiles use VLAN tags, particularly the PCP field, to identify traffic classes and streams for features such as scheduled gates (IEEE 802.1Qbv) and per-stream filtering (802.1Qci). Device and profile support is still evolving [Unverified: confirm per vendor and profile, for example IEC/IEEE 60802].

### Industrial Protocol Considerations

| Protocol | VLAN-related behavior |
| --- | --- |
| PROFINET RT | Layer 2 frames with VLAN tag and PCP 6 by default in typical profiles; controller and devices must be in one VLAN |
| PROFINET DCP | Layer 2 multicast discovery; works only within the VLAN |
| EtherNet/IP | IP-based, routable between VLANs; implicit I/O uses multicast (needs IGMP snooping and TTL considerations), DSCP marking used for priority |
| Modbus TCP | IP/TCP unicast; routable between VLANs |
| EtherCAT | Layer 2 real-time frames; generally direct device-to-device connections, not VLAN-based in the real-time segment |
| OPC UA | IP-based; routable, security handled at application layer |
| PTP (IEEE 1588) | Layer 2 or UDP transport; PTP-aware switches and consistent priority are important |

VLAN handling of tagged real-time frames depends on each device's implementation; consult PROFINET, ODVA, and vendor documents for the exact priority and tagging behavior.

### Security Considerations

| Attack / weakness | Mechanism | Mitigation |
| --- | --- | --- |
| VLAN hopping via switch spoofing | Attacker negotiates a trunk using dynamic trunking protocols | Set access ports explicitly, disable dynamic trunk negotiation |
| VLAN hopping via double tagging | Attacker sends frames with two tags; the first (native VLAN) tag is stripped, exposing the inner tag | Use an unused native VLAN, tag the native VLAN where supported, prune allowed VLANs |
| Native VLAN mismatch | Different native VLANs on the two ends leak traffic between VLANs | Standardize native VLAN settings, monitor for mismatch warnings |
| Overly broad trunks | Every VLAN crosses every link | Prune allowed VLAN lists per trunk |
| Unused ports in default VLAN | Open ports grant access to the default VLAN | Disable unused ports or assign them to a quarantine VLAN |
| Management VLAN exposure | Weak ACLs, open VLAN 1 management | Dedicated management VLAN, ACLs, SSH/HTTPS, SNMPv3 |
| Reliance on VLANs as a security boundary | Misconfiguration or exploit allows crossing | Add firewalls, ACLs, and IEC 62443 zone-and-conduit design |
| MAC flooding and spoofing within a VLAN | Table overflow, impersonation | Port security, storm control, 802.1X where supported |

- VLAN separation reduces exposure but does not provide confidentiality or authentication by itself; traffic within a VLAN is visible to all members.
- Inter-VLAN policy belongs at a Layer 3 enforcement point (firewall or ACL-capable Layer 3 switch) under a default-deny approach.

### Design Guidelines

- Derive VLANs from functional and security zones (control, motion, safety, vision, engineering, management), not from physical location alone.
- Keep real-time Layer 2 traffic (for example, PROFINET RT between controller and devices) within a single VLAN, and avoid routing cyclic I/O where possible.
- Use one IP subnet per VLAN and document the VLAN ID, name, subnet, gateway, and purpose in a central plan.
- Do not use VLAN 1 for user or management traffic; move management to a dedicated VLAN and assign unused ports to a quarantine VLAN.
- Set the native (untagged) VLAN on trunks to an unused VLAN, and keep it consistent on both ends.
- Explicitly configure port modes (access or trunk) and disable dynamic trunk negotiation.
- Prune the allowed VLAN list on every trunk to the VLANs actually needed.
- Apply QoS consistently: trust boundaries, PCP-to-queue mapping, and scheduling identical across switches on the path.
- Combine VLANs with IGMP snooping and storm control to limit multicast and broadcast impact.
- Limit the number of devices per VLAN so broadcast load remains small; monitor broadcast rates.
- Verify that all switches and devices on a path support the tag and maximum frame size (1522 bytes), especially media converters, firewalls, and wireless bridges.
- Enforce inter-VLAN policy with firewalls or ACLs, and log denied traffic.
- Standardize configuration templates, back them up, and validate VLAN and trunk settings during commissioning.

### Commissioning and Diagnostics

1. **Plan**: create the VLAN table (ID, name, subnet, gateway, purpose) and the trunk map (which VLANs on which links).
2. **Configure**: define VLANs, set access ports, trunks, allowed lists, native VLAN, QoS trust, and management VLAN.
3. **Verify membership**: check per-port VLAN assignment and the VLAN database on every switch.
4. **Test connectivity**: confirm communication inside each VLAN and verify that inter-VLAN policy blocks or permits traffic as designed.
5. **Capture traffic**: use port mirroring on a trunk and a protocol analyzer to confirm the tag, VID, and PCP (for example, the Wireshark display filter `vlan.id == 10` or `vlan.priority == 6`).
6. **Check priority end to end**: generate background load and confirm real-time traffic keeps its queue and latency.
7. **Verify frame size**: test with maximum-size tagged frames across all links.
8. **Review logs and counters**: native VLAN mismatch, STP events, discarded frames, and CRC errors.
9. **Document and back up** the configuration and as-built VLAN plan.

**Common symptoms and causes**

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Device cannot reach its controller | Wrong access VLAN, VLAN missing from a trunk allowed list | Check port VLAN and trunk allowed lists on the whole path |
| Large frames dropped, small ones pass | Switch or device not supporting 1522-byte frames | Enable tagged-frame size support, align MTU settings |
| Traffic appears in the wrong VLAN | Native VLAN mismatch | Align native VLAN on both ends |
| Discovery works, routed access fails | Missing gateway, SVI down, or ACL blocking | Check Layer 3 interface and policy |
| Priority not honored | Untrusted port, PCP mapping missing, tag stripped | Enable trust, verify queue mapping, inspect capture |
| Device loses link after VLAN change | Port mode changed to trunk while device is untagged | Restore access mode and correct PVID |
| Unexpected broadcast reach | VLAN merged by trunk misconfiguration | Prune VLANs, inspect VLAN membership tables |
| Multicast reaches unrelated ports in VLAN | IGMP snooping off or no querier | Enable snooping and configure a querier |

### Example

**Example: VLAN design for a production hall**

Requirements:

```plaintext
- 6 industrial managed switches in an MRP ring (hall network)
- PROFINET RT (4 ms) between 2 PLCs and 60 I/O and drive devices
- 10 cameras streaming to a vision server (about 40 Mbit/s each at peak)
- Engineering stations and HMIs with restricted access to control devices
- Switch management isolated; plant uplink through a firewall
```

Proposed design:

```plaintext
VLAN 10  CONTROL      PLCs, I/O, drives           PCP 6 for PROFINET RT, real-time Layer 2
VLAN 40  VISION       cameras, vision server      rate limited, mapped to a mid-priority queue
VLAN 50  ENGINEERING  engineering PCs, HMIs       access via firewall rules to VLAN 10
VLAN 99  MANAGEMENT   switch management IPs       ACL: jump host only
VLAN 999 UNUSED       native VLAN on all trunks; unused ports shut down or placed here

Trunks (ring links): allowed VLANs 10,40,50,99; native VLAN 999
Uplink to firewall : allowed VLANs 10,50,99 (vision stays local unless required)
```

Bandwidth check for the vision VLAN on a 1 Gbit/s ring link:

$$B_{\text{vision}} = 10 \cdot 40\ \text{Mbit/s} = 400\ \text{Mbit/s}, \qquad U = \frac{400}{1000} = 40\%$$

The vision traffic occupies about 40% of a ring link at peak, and the ring carries the same load in a failure scenario on fewer links; queue separation and rate limiting keep it from delaying VLAN 10 traffic.

**Output**

```plaintext
Verification summary (illustrative)
  VLAN database identical on all 6 switches             -> PASS
  Trunk allowed lists and native VLAN consistent        -> PASS
  Capture on ring link: PROFINET RT shows VID 10, PCP 6 -> PASS
  Vision peak load on ring link                         : about 40%  -> verify ring-failure case
  Inter-VLAN policy: ENGINEERING -> CONTROL limited     -> PASS
  Management reachable only from jump host              -> PASS
```

The figures are illustrative; real bandwidth, priority defaults, and recovery behavior must be validated on the actual equipment and protocol profile.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using VLAN 1 for everything | Large flat domain, weak security | Move traffic to dedicated VLANs, avoid VLAN 1 for users and management |
| Native VLAN mismatch | Traffic leaks between VLANs | Consistent, unused native VLAN, monitoring |
| Forgetting to add a VLAN to a trunk | Devices isolated from their controller | Validate VLAN lists on every link in the path |
| Routing real-time Layer 2 traffic | PROFINET RT or EtherCAT fails across VLANs | Keep controller and devices in one VLAN |
| Expecting VLANs to provide security alone | Lateral movement if misconfigured | Combine with firewalls, ACLs, and IEC 62443 |
| Inconsistent QoS trust and mapping | Priority lost mid-path | Standardize QoS configuration on all switches |
| Ignoring frame size with tags | Drops of large frames | Verify 1522-byte support end to end |
| Too many devices per VLAN | Broadcast overload | Segment further, enable storm control |
| Dynamic trunk negotiation left on | VLAN hopping risk | Disable and set ports explicitly |
| Undocumented VLAN plan | Troubleshooting delays, misconfiguration | Maintain a central VLAN and trunk map |

### Limitations and Caveats

- VLAN IDs, names, QoS defaults, and protocol priority settings are design or vendor choices; confirm against current IEEE 802.1Q, protocol specifications, and device documentation.
- The maximum number of active VLANs, MAC table size, MSTP instances, and PVLAN support differ by switch model and firmware.
- Behavior of tagged frames on end devices, wireless bridges, media converters, and firewalls varies by implementation; test each element in the path.
- TSN-related VLAN and priority usage, and dynamic VLAN features such as 802.1X assignment, depend on specific hardware and profile support [Unverified].
- Timing figures (blocking times, recovery) are idealized and exclude queueing from concurrent traffic and device processing.

**Key Points (Summary)**

- VLANs create separate Layer 2 broadcast domains on shared switches; IEEE 802.1Q adds a 4-byte tag with TPID `0x8100`, PCP, DEI, and a 12-bit VID.
- Access ports carry one untagged VLAN; trunk ports carry multiple tagged VLANs, with an allowed list and an unused native VLAN.
- PCP provides eight priority levels mapped to egress queues; consistent trust and mapping are needed end to end.
- Inter-VLAN traffic requires routing at a Layer 3 switch or firewall; Layer 2 real-time protocols stay within one VLAN.
- VLANs segment but do not secure; combine with ACLs, firewalls, port security, and hardened trunking under IEC 62443.
- Planning, consistent configuration, documentation, and commissioning tests (traffic captures, frame-size checks, priority verification) determine reliability.

**Conclusion**

VLANs and 802.1Q tagging give industrial networks a practical way to separate control, motion, safety, vision, engineering, and management traffic on shared infrastructure while carrying priority information across switches. Reliable deployments depend on clear zone-based design, consistent trunk and QoS configuration, keeping real-time Layer 2 traffic within one VLAN, enforcing inter-VLAN policy with firewalls, and verifying tags, priorities, and frame sizes by measurement during commissioning.

**Related Topics**

- Hubs, Switches, and Bridging
- Unmanaged versus Managed Industrial Switches
- Spanning Tree (RSTP/MSTP) and VLAN-to-instance mapping
- IGMP snooping and multicast management in VLANs
- Quality of Service: 802.1p, DSCP, and queue scheduling
- Time-Sensitive Networking (802.1Qbv, 802.1Qbu, 802.1CB, 802.1Qci)
- IEC 62443 zones and conduits, and firewall policy between VLANs
- 802.1X port-based authentication and dynamic VLAN assignment
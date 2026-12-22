## VLANs and Network Segmentation


### Introduction and Industrial Context

A flat network, where every PLC, drive, HMI, server, camera, and laptop shares one broadcast domain, is simple to build but fragile and hard to secure. Broadcast traffic reaches every device, a fault in one area can affect the whole plant, and any compromised device can reach every other device. **Network segmentation** divides a network into smaller, isolated parts. The most common tool for doing so at Layer 2 is the **Virtual LAN (VLAN)**.

Two concepts this topic builds on:

- A **broadcast domain** is the set of devices that receive a Layer 2 broadcast frame sent by any member. Without VLANs, all ports on a switch (and all switches connected by simple links) form one broadcast domain.
- A **subnet** is a range of IP addresses defined by an address and a subnet mask. Devices in the same subnet communicate directly, while devices in different subnets need a router or other Layer 3 device (the default gateway).

A VLAN splits one physical switch infrastructure into several logical Layer 2 networks. Each VLAN is its own broadcast domain and, by convention, maps to one IP subnet. Traffic between VLANs must pass through a Layer 3 device, and that device is a natural point to apply routing and security rules.

In PLC systems, VLANs and segmentation are used to separate production cells, isolate safety and motion traffic, keep IT and OT traffic apart, protect critical controllers, limit multicast, and contain faults and cyber incidents.

> Features, defaults, command syntax, and menu names vary by vendor, model, and firmware. Confirm details in the manufacturer's documentation for the exact equipment in use.

**Key Points**

- A VLAN is a logical Layer 2 broadcast domain created on managed switches. Unmanaged switches do not support VLANs.
- One VLAN normally corresponds to one IP subnet.
- Devices in different VLANs communicate only through a Layer 3 device (router, firewall, or Layer 3 switch).
- VLANs provide logical separation, not strong security by themselves. Pair them with access control lists or firewalls, and follow a segmentation model such as IEC 62443 zones and conduits.
- Some industrial protocols operate only at Layer 2 (for example, PROFINET RT) and cannot be routed between VLANs.

---

### Why Segment an Industrial Network

| Goal | How segmentation helps |
| --- | --- |
| Limit broadcast traffic | Each VLAN has its own, smaller broadcast domain, so ARP, DHCP, and discovery broadcasts reach fewer devices |
| Contain faults | A loop, broadcast storm, or misbehaving device is confined to its VLAN (though a shared physical link or switch can still be affected) |
| Improve security | Limits lateral movement. Traffic crossing VLANs can be inspected and filtered |
| Control multicast | Multicast I/O stays within the cell that needs it |
| Isolate traffic types | Control, safety, motion, vision, voice, and guest traffic can be separated and prioritized differently |
| Simplify management | Logical groupings do not depend on physical location |
| Support IT/OT separation | Plant and enterprise traffic are kept apart and connected through controlled boundaries |
| Support compliance | Aligns with zone-based models such as IEC 62443 and the Purdue reference model |

---

### VLAN Fundamentals

#### Port Types

| Port type | Behavior | Typical connection |
| --- | --- | --- |
| Access port | Belongs to one VLAN. Frames leave and enter untagged | PLC, remote I/O, drive, HMI, laptop |
| Trunk port | Carries multiple VLANs. Frames carry an 802.1Q tag identifying the VLAN | Switch-to-switch uplink, link to a router, firewall, or server hosting virtual machines |
| Hybrid port | Carries some VLANs tagged and some untagged (terminology and support vary by vendor) | Special cases, such as a device that sends both tagged and untagged traffic |

The **native VLAN** (called the **PVID** or port VLAN ID on many switches) is the VLAN assigned to untagged frames arriving on a trunk. Both ends of a trunk should agree on it, and unused VLANs are often chosen as native for security reasons.

#### The IEEE 802.1Q Tag

IEEE 802.1Q inserts a 4-byte tag into the Ethernet frame after the source MAC address.

| Field | Size | Description |
| --- | --- | --- |
| TPID (Tag Protocol Identifier) | 16 bits | Value `0x8100`, identifies a tagged frame |
| PCP (Priority Code Point) | 3 bits | Priority 0–7 (IEEE 802.1p) |
| DEI (Drop Eligible Indicator) | 1 bit | Marks frames that may be dropped under congestion |
| VID (VLAN Identifier) | 12 bits | VLAN number |

The 12-bit VID gives $2^{12} = 4096$ values. VID 0 and 4095 are reserved, so usable VLAN IDs run from 1 to 4094. The normal range on most switches is 1–1005 and the extended range is 1006–4094, though details depend on the vendor. VLAN 1 is the default VLAN on many switches. Best practice is to avoid using it for production traffic.

The tag adds 4 bytes, so the maximum tagged frame is 1522 bytes instead of 1518.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 210" width="800" height="210" font-family="monospace">
<rect x="0" y="0" width="800" height="210" fill="#ffffff" />
<text x="400" y="24" font-size="16" text-anchor="middle" fill="#111111" font-weight="bold">802.1Q Tagged Ethernet Frame (svg_diagram)</text>
<rect x="10" y="45" width="110" height="50" fill="#e6e6e6" stroke="#111111" />
<rect x="120" y="45" width="110" height="50" fill="#e6e6e6" stroke="#111111" />
<rect x="230" y="45" width="150" height="50" fill="#ffd9b3" stroke="#111111" />
<rect x="380" y="45" width="90" height="50" fill="#e6e6e6" stroke="#111111" />
<rect x="470" y="45" width="200" height="50" fill="#cfe3ff" stroke="#111111" />
<rect x="670" y="45" width="120" height="50" fill="#e6e6e6" stroke="#111111" />
<text x="65" y="75" font-size="13" text-anchor="middle" fill="#111111">Dest MAC</text>
<text x="175" y="75" font-size="13" text-anchor="middle" fill="#111111">Source MAC</text>
<text x="305" y="75" font-size="13" text-anchor="middle" fill="#111111">802.1Q tag (4 B)</text>
<text x="425" y="75" font-size="13" text-anchor="middle" fill="#111111">EtherType</text>
<text x="570" y="75" font-size="13" text-anchor="middle" fill="#111111">Payload</text>
<text x="730" y="75" font-size="13" text-anchor="middle" fill="#111111">FCS</text>
<rect x="230" y="120" width="60" height="40" fill="#ffbf80" stroke="#111111" />
<rect x="290" y="120" width="30" height="40" fill="#ffbf80" stroke="#111111" />
<rect x="320" y="120" width="12" height="40" fill="#ffbf80" stroke="#111111" />
<rect x="332" y="120" width="48" height="40" fill="#ffbf80" stroke="#111111" />
<text x="260" y="145" font-size="11" text-anchor="middle" fill="#111111">TPID 16b</text>
<text x="305" y="145" font-size="11" text-anchor="middle" fill="#111111">PCP 3b</text>
<text x="356" y="190" font-size="11" text-anchor="middle" fill="#111111">DEI 1b, VID 12b</text>
<text x="20" y="190" font-size="12" fill="#111111">Valid VID range: 1-4094</text>
</svg>

#### Static and Dynamic VLAN Assignment

| Method | Description | Industrial use |
| --- | --- | --- |
| Static port-based | An administrator assigns each switch port to a VLAN | Most common and most predictable for PLC networks |
| MAC-based | VLAN depends on the connected device's MAC address | Niche cases |
| 802.1X dynamic | An authentication server assigns the VLAN when a device logs in | Used for laptops, contractors, and managed access |
| Protocol-based or voice VLAN | VLAN depends on protocol or detected device type | IP phones and special devices |

---

### Inter-VLAN Routing

Devices in different VLANs cannot communicate at Layer 2. A Layer 3 device performs the routing.

| Method | Description |
| --- | --- |
| Router-on-a-stick | One trunk link to a router, with a logical subinterface per VLAN. Simple, but the single link is a bottleneck |
| Layer 3 switch (SVI) | The switch has a Switch Virtual Interface (VLAN interface with an IP address) per VLAN and routes at hardware speed. Common for plant networks |
| Firewall | The firewall holds the VLAN interfaces and applies security policy to every inter-VLAN flow. Preferred at zone boundaries |
| Separate physical links | One router or firewall port per VLAN. Simple but uses many ports |

Each VLAN's **default gateway** is typically the SVI or router subinterface address for that subnet. A common convention places it at the first usable host address of the subnet.

**Example**

| VLAN | Name | Subnet | Gateway |
| --- | --- | --- | --- |
| 10 | Management | 10.20.10.0/24 | 10.20.10.1 |
| 30 | Operations | 10.20.30.0/24 | 10.20.30.1 |
| 31 | Cell1_Control | 10.20.31.0/24 | 10.20.31.1 |
| 32 | Cell2_Control | 10.20.32.0/24 | 10.20.32.1 |

```mermaid
flowchart TB
    FW["Layer 3 switch or firewall - holds VLAN gateways"]
    FW -- "VLAN 30 gateway 10.20.30.1" --> OPS["Operations VLAN 30"]
    FW -- "VLAN 31 gateway 10.20.31.1" --> C1["Cell 1 VLAN 31"]
    FW -- "VLAN 32 gateway 10.20.32.1" --> C2["Cell 2 VLAN 32"]
    FW -- "VLAN 10 gateway 10.20.10.1" --> MG["Management VLAN 10"]
    OPS -.- X1["Traffic between VLANs must pass through FW"]
```

**Example: conceptual Layer 3 switch configuration (Cisco IOS style)**

Syntax differs across vendors. The example shows the logic only.



```
vlan 31
 name Cell1_Control
vlan 32
 name Cell2_Control

interface Vlan31
 ip address 10.20.31.1 255.255.255.0
interface Vlan32
 ip address 10.20.32.1 255.255.255.0

ip routing

interface GigabitEthernet1/0/1
 description PLC Cell 1
 switchport mode access
 switchport access vlan 31
 spanning-tree portfast

interface GigabitEthernet1/0/48
 description Trunk to Access Switch A
 switchport mode trunk
 switchport trunk native vlan 999
 switchport trunk allowed vlan 10,31,32
```

---

### VLAN Design for Industrial Networks

#### Common Segmentation Criteria

| Criterion | Example VLANs |
| --- | --- |
| By function | Control, HMI/SCADA, engineering, safety, motion, vision, diagnostics, management |
| By production area | Cell 1, Cell 2, Packaging, Utilities |
| By security zone | Enterprise, DMZ, Supervisory, Control, Safety |
| By device type | PLCs, drives, I/O, cameras, wireless, guest |
| By ownership | Machine builder or contractor networks kept apart from plant networks |

#### Example Plant VLAN Plan

| VLAN | Purpose | Subnet | Notes |
| --- | --- | --- | --- |
| 10 | Network management | 10.20.10.0/24 | Switch, firewall, and server management interfaces only |
| 20 | Engineering | 10.20.20.0/24 | Engineering workstations and programming laptops |
| 30 | Supervisory (SCADA, historian) | 10.20.30.0/24 | Servers and operator stations |
| 31 | Cell 1 control | 10.20.31.0/24 | PLC, I/O, drives, HMI for Cell 1 |
| 32 | Cell 2 control | 10.20.32.0/24 | PLC, I/O, drives, HMI for Cell 2 |
| 40 | Safety | 10.20.40.0/24 | Safety controllers and safety I/O, if separated by design |
| 50 | Motion | 10.20.50.0/24 | Servo drives and motion controllers where deterministic timing is required |
| 60 | Vision and cameras | 10.20.60.0/24 | High-bandwidth traffic isolated from control |
| 70 | Wireless and mobile | 10.20.70.0/24 | Access points and handheld devices |
| 99 | Unused ports (parking) | none | Unused ports placed here and shut down |
| 999 | Native VLAN on trunks | none | Unused, avoids untagged traffic on trunks |

The plan above is an illustrative example, not a standard.

#### Design Guidelines

- Keep **time-critical Layer 2 traffic** (such as PROFINET RT I/O, or any protocol that is not routable) inside one VLAN. Place the controller and the devices it controls in the same VLAN.
- Keep **real-time and cyclic I/O traffic** off links shared with bulk traffic (video, file transfer), or use QoS.
- Use **one VLAN per subnet**, and keep subnet sizes matched to device counts with room for growth.
- Avoid **VLAN 1** for production, change the native VLAN on trunks, and restrict allowed VLANs per trunk to those needed.
- Use a **dedicated management VLAN** and restrict who can reach it.
- Use consistent **VLAN numbering and naming** across sites, and document the scheme.
- Plan **multicast** per VLAN: enable IGMP snooping and a querier in each VLAN carrying multicast I/O.
- Avoid unnecessarily **stretching VLANs** across the whole plant. Large Layer 2 domains increase the blast radius of loops and broadcasts.
- Place **inter-VLAN routing at deliberate boundaries** where policy can be enforced.
- Consider **protocol routability** before moving devices into separate VLANs.

---

### Protocol Considerations Across VLAN Boundaries

| Protocol or function | Behavior across a routed VLAN boundary |
| --- | --- |
| PROFINET RT / IRT I/O | Layer 2 only (EtherType `0x8892`), cannot be routed. Controller and IO devices must be in the same VLAN and broadcast domain |
| PROFINET DCP (discovery and naming) | Layer 2 multicast, same VLAN only |
| EtherNet/IP explicit messaging | TCP/IP, can be routed |
| EtherNet/IP implicit I/O | UDP, can be routed, but multicast I/O needs multicast routing (or a design that keeps it in one VLAN) and attention to the multicast TTL value on some devices. Verify device settings and vendor guidance |
| Modbus TCP | TCP/IP, can be routed |
| OPC UA | TCP/IP, can be routed |
| S7 communication (ISO-on-TCP) | TCP/IP, can be routed |
| BOOTP/DHCP | Broadcast. Needs a DHCP relay (IP helper) to cross VLANs |
| ARP | Layer 2 broadcast, never crosses a VLAN boundary |
| LLDP | Layer 2, link-local, does not cross a VLAN or a switch hop |

[Inference: Time-critical routed traffic adds latency and a possible jitter source at the Layer 3 device. Many designs keep tightly coupled controller-to-I/O traffic inside one VLAN and route only supervisory and peer-to-peer data.]

---

### Voice of Real-Time Traffic: QoS and VLANs

The 802.1Q tag carries the 3-bit PCP priority field. Switches can place frames into priority queues based on it, so time-critical frames are served first under congestion.

- PROFINET commonly marks real-time cyclic frames with a high VLAN priority, and EtherNet/IP uses DSCP values at Layer 3. [Unverified: confirm the exact recommended markings in the current protocol and vendor guidelines before configuring.]
- Trunks must preserve the tags for priority to be honored end to end.
- Strict priority queuing can starve lower queues if the high-priority load is excessive, so keep high-priority traffic modest.

---

### Segmentation Models: Purdue Model, Zones, and Conduits

VLANs are a mechanism. A **segmentation model** decides what to separate and how the segments connect.

#### Purdue Reference Model

The Purdue model (and its ISA-95 relatives) arranges industrial systems in levels.

| Level | Name | Typical systems |
| --- | --- | --- |
| 5 | Enterprise network | Corporate IT, ERP |
| 4 | Site business planning and logistics | Plant business systems |
| 3.5 | Industrial DMZ | Jump servers, historian replicas, patch servers, remote access brokers |
| 3 | Site operations | Historians, MES, operations servers |
| 2 | Area supervisory control | HMI, SCADA, engineering workstations |
| 1 | Basic control | PLCs, DCS controllers, safety controllers |
| 0 | Process | Sensors, actuators, drives, field devices |

```mermaid
flowchart TB
    L5["Level 4-5: Enterprise and business network"]
    FW1["Firewall"]
    DMZ["Level 3.5: Industrial DMZ"]
    FW2["Firewall"]
    L3["Level 3: Site operations"]
    L2["Level 2: Supervisory - HMI, SCADA, engineering"]
    L1["Level 1: Basic control - PLCs"]
    L0["Level 0: Field devices and I/O"]
    L5 --- FW1
    FW1 --- DMZ
    DMZ --- FW2
    FW2 --- L3
    L3 --- L2
    L2 --- L1
    L1 --- L0
```

#### IEC 62443 Zones and Conduits

IEC 62443 defines a **zone** as a grouping of assets that share common security requirements, and a **conduit** as a controlled communication path between zones.

- Each zone gets a target security level based on risk.
- Conduits carry only the traffic that is needed, and are protected by firewalls, access lists, or other controls.
- VLANs can implement zones at Layer 2, while firewalls and access lists implement conduit control between them.

[Inference: A VLAN alone rarely satisfies a conduit's security requirement. Traffic between VLANs on a Layer 3 switch with no filtering flows freely, so add explicit access rules.]

#### Controlling Traffic Between VLANs

| Control | Description |
| --- | --- |
| Access control lists (ACLs) | Permit or deny by source, destination, protocol, and port on the Layer 3 device. Fast, but stateless in many switches |
| Stateful firewall | Tracks connections, supports application awareness and logging. Recommended at zone boundaries |
| Deny by default | Block everything between zones, then permit only documented flows |
| Industrial DMZ | Terminates connections between IT and OT, so no direct session crosses from the enterprise into the control network |
| Private VLANs | Isolate hosts within the same VLAN from each other (switch support varies) |
| Logging and monitoring | Record permitted and denied flows for review |

**Example ACL logic (conceptual, vendor syntax varies)**

Permit the SCADA server in VLAN 30 to reach the PLC in VLAN 31 over EtherNet/IP and deny everything else toward the control VLAN.



```
ip access-list extended TO-CELL1
 permit tcp host 10.20.30.11 host 10.20.31.10 eq 44818
 permit udp host 10.20.30.11 host 10.20.31.10 eq 2222
 deny   ip any 10.20.31.0 0.0.0.255 log
 permit ip any any

interface Vlan31
 ip access-group TO-CELL1 out
```

Review any rule list for return traffic, protocols the application needs (such as ICMP for diagnostics), and ordering, since rules are evaluated top to bottom.

---

### Security Considerations for VLANs

VLANs are not a security boundary on their own. Known weaknesses and mitigations:

| Risk | Description | Mitigation |
| --- | --- | --- |
| VLAN hopping (switch spoofing) | A device negotiates a trunk with a switch port and gains access to other VLANs | Set access ports explicitly to access mode, and disable dynamic trunk negotiation |
| VLAN hopping (double tagging) | A frame with two tags exploits native VLAN handling to reach another VLAN | Do not use the native VLAN for user traffic, use an unused native VLAN on trunks, and tag the native VLAN where supported |
| Unused ports | An unauthorized device plugs in | Shut down unused ports and place them in an unused VLAN |
| Overly broad trunks | All VLANs allowed on every trunk widens exposure | Prune trunks to the required VLANs |
| Management plane exposure | Switch management reachable from every VLAN | Dedicated management VLAN, ACLs, SSH, HTTPS, SNMPv3 |
| Unfiltered inter-VLAN routing | A Layer 3 switch routes freely | Add ACLs or a firewall at boundaries |
| MAC flooding and ARP spoofing | Attacks on switch tables and address resolution | Port security, Dynamic ARP Inspection, DHCP snooping |
| VLAN misassignment | A device placed in the wrong VLAN by mistake | Documentation, change control, 802.1X where practical |

Related protective features include port security, 802.1X, DHCP snooping, Dynamic ARP Inspection, and storm control.

---

### Redundancy and VLANs

- **Spanning tree** (RSTP and MSTP) works with VLANs. With RSTP on a common instance, all VLANs share one logical topology. **MSTP** allows different VLANs to use different forwarding paths, which can spread load across redundant links. Behavior and defaults vary between vendors, and some vendors run a separate instance per VLAN by default.
- **Ring protocols** such as MRP and DLR operate on a ring of switches and devices. The VLANs that need protection must be carried on the ring links.
- Make sure every VLAN needed on the far side of a trunk is **allowed on both redundant paths**. A VLAN missing from a backup trunk causes an outage only when the primary path fails, which is easy to miss during commissioning.
- **Link aggregation** can combine links into one logical trunk that carries multiple VLANs.

---

### Industrial Implementation Patterns

#### Pattern 1: One VLAN per Machine or Cell

Each machine or cell has its own VLAN and subnet. A single uplink connects to the plant core through a Layer 3 boundary.

```mermaid
flowchart LR
    CORE["Plant core - Layer 3"]
    CORE -- "VLAN 31" --> M1["Machine 1 switch - PLC, I/O, drives"]
    CORE -- "VLAN 32" --> M2["Machine 2 switch - PLC, I/O, drives"]
    CORE -- "VLAN 33" --> M3["Machine 3 switch - PLC, I/O, drives"]
    CORE -- "VLAN 30" --> SCADA["SCADA servers"]
```

Benefits: strong fault containment and simple security rules. Cost: more subnets to route and document. Identical machines from an OEM often share internal addressing, which is commonly handled with NAT at the machine boundary (see the Network Address Translation topic for details).

#### Pattern 2: Shared Backbone With Several Functional VLANs

Several VLANs share the same physical switches, separated by function (control, safety, vision, management). Trunks carry the VLANs, and a firewall or Layer 3 switch routes between them.

#### Pattern 3: Industrial DMZ

All traffic between the enterprise and plant networks terminates in a DMZ, so no direct session crosses the boundary. Remote access, patching, and data replication use brokers or servers in the DMZ.

#### Pattern 4: Machine-Builder Cell With Embedded Switches

A machine contains devices with embedded two-port switches in a line or ring, all within one VLAN. The machine's uplink port connects to a managed switch port assigned to that VLAN or to a firewall at the machine boundary.

---

### Commissioning and Verification Workflow

1. **Document the design:** VLAN IDs, names, subnets, gateways, port assignments, trunk allowed lists, native VLANs, and allowed inter-VLAN flows.
2. **Create VLANs** on every switch that carries them, using identical IDs and names.
3. **Assign access ports** to the correct VLANs and set the port mode explicitly.
4. **Configure trunks:** allowed VLAN list, native VLAN, and tagging on both ends.
5. **Configure Layer 3 interfaces** (SVIs or firewall interfaces) and gateways.
6. **Apply ACLs or firewall rules** with deny by default between zones.
7. **Configure DHCP relay** where DHCP serves several VLANs, and verify reservations.
8. **Enable multicast control** (IGMP snooping and querier) in VLANs that carry multicast I/O.
9. **Verify redundancy:** confirm every VLAN passes on backup paths and test failover.
10. **Test connectivity:** ping within each VLAN, test the gateway, test permitted cross-VLAN flows, and confirm that blocked flows are blocked.
11. **Test application behavior:** I/O connection status, SCADA tags, and engineering tool access.
12. **Back up and record:** save switch and firewall configurations with the PLC project backups.

---

### Code Examples

#### Python: Validating a VLAN Plan

```python
import ipaddress

vlans = {
    10: ("Management", "10.20.10.0/24", "10.20.10.1"),
    30: ("Operations", "10.20.30.0/24", "10.20.30.1"),
    31: ("Cell1_Control", "10.20.31.0/24", "10.20.31.1"),
    32: ("Cell2_Control", "10.20.32.0/24", "10.20.31.1"),
}

nets = {}
for vid, (name, cidr, gw) in vlans.items():
    if not 1 <= vid <= 4094:
        print(f"VLAN {vid}: invalid ID")
    net = ipaddress.ip_network(cidr)
    if ipaddress.ip_address(gw) not in net:
        print(f"VLAN {vid} {name}: gateway {gw} is outside {net}")
    for other_id, other in nets.items():
        if net.overlaps(other):
            print(f"VLAN {vid} {name}: subnet overlaps VLAN {other_id}")
    nets[vid] = net
print("Check complete")
```

**Output**



```
VLAN 32 Cell2_Control: gateway 10.20.31.1 is outside 10.20.32.0/24
Check complete
```

#### Python: Building an 802.1Q Tag

```python
def dot1q_tag(vid: int, pcp: int = 0, dei: int = 0) -> bytes:
    if not 1 <= vid <= 4094:
        raise ValueError("VID must be 1-4094")
    if not 0 <= pcp <= 7:
        raise ValueError("PCP must be 0-7")
    tci = (pcp << 13) | (dei << 12) | vid
    return (0x8100).to_bytes(2, "big") + tci.to_bytes(2, "big")

tag = dot1q_tag(vid=31, pcp=6)
print(tag.hex())
```

**Output**



```
8100c01f
```

The first two bytes are the TPID `0x8100`. The next two bytes are the TCI: PCP 6 is `110`, DEI is `0`, and VID 31 is `000000011111`, giving binary `1100 0000 0001 1111` = `0xC01F`.

#### Python: Checking Trunk VLAN Coverage on Redundant Paths

```python
primary = {10, 31, 32}
backup = {10, 31}
required = {10, 31, 32}

for name, allowed in (("primary", primary), ("backup", backup)):
    missing = required - allowed
    if missing:
        print(f"{name} trunk is missing VLANs: {sorted(missing)}")
    else:
        print(f"{name} trunk carries all required VLANs")
```

**Output**



```
primary trunk carries all required VLANs
backup trunk is missing VLANs: [32]
```

#### Python: Mapping Devices to Their VLANs by Subnet

```python
import ipaddress

vlan_nets = {
    31: ipaddress.ip_network("10.20.31.0/24"),
    32: ipaddress.ip_network("10.20.32.0/24"),
}
devices = {
    "PLC-01": "10.20.31.10",
    "VFD-01": "10.20.31.100",
    "PLC-02": "10.20.32.10",
    "HMI-09": "10.20.45.5",
}

for name, ip in devices.items():
    addr = ipaddress.ip_address(ip)
    match = [v for v, n in vlan_nets.items() if addr in n]
    print(f"{name:7} {ip:13} -> VLAN {match[0] if match else 'none (check plan)'}")
```

**Output**



```
PLC-01  10.20.31.10   -> VLAN 31
VFD-01  10.20.31.100  -> VLAN 31
PLC-02  10.20.32.10   -> VLAN 32
HMI-09  10.20.45.5    -> VLAN none (check plan)
```

---

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Device cannot reach any other device | Port in the wrong VLAN, or port shut down | Check the access VLAN on the switch port and the link state |
| Devices in the same VLAN on different switches cannot communicate | VLAN missing on one switch, or not allowed on the trunk | Confirm VLAN exists on both switches and is in the trunk allowed list |
| Same-VLAN devices work, cross-VLAN fails | No gateway, wrong gateway, routing disabled, or ACL block | Verify gateway on each host, SVI state, `ip routing`, and ACLs |
| Native VLAN mismatch warnings or odd behavior on a trunk | Different native VLANs on the two ends | Make both ends agree and use an unused native VLAN |
| Works on the primary path, fails after failover | VLAN not allowed on the backup trunk | Compare allowed VLAN lists on every redundant path |
| PROFINET device not found from another VLAN | Layer 2 discovery and I/O cannot be routed | Put the controller and its devices in the same VLAN |
| DHCP clients in a VLAN get no lease | Missing DHCP relay, or no scope for that subnet | Configure the helper address and a matching scope |
| Multicast I/O not reaching consumers in another VLAN | Multicast not routed | Keep multicast I/O in one VLAN, or configure multicast routing per vendor guidance |
| Intermittent loss after adding a switch | Loop or spanning tree change | Check topology, spanning tree state, and port roles |
| Unexpected device appears in a VLAN | Port left in the wrong VLAN, or unauthorized connection | Review the MAC address table, shut unused ports, apply port security |
| Switch management lost after VLAN change | Management VLAN removed from the trunk | Use the console, restore the VLAN on the trunk |

**Diagnostic commands (Windows engineering workstation and typical switch CLI)**



```
ipconfig /all
ping 10.20.31.1
tracert 10.20.30.11
```



```
show vlan brief
show interfaces trunk
show mac address-table
show ip interface brief
```

The switch commands above follow Cisco IOS naming. Other vendors use different commands for the same information.

**Capture tips:** Use port mirroring and a packet analyzer such as Wireshark to see whether frames carry the expected 802.1Q tags (display filter `vlan`, or `vlan.id == 31`) and whether ARP requests get replies. The capture port must be configured to pass tags, otherwise the analyzer may not display them.

---

### Best Practices

- Segment by function, area, and risk, and map segments to security zones.
- Use one VLAN per IP subnet, with documented IDs, names, and ranges.
- Keep tightly coupled Layer 2 traffic, such as PROFINET RT between a controller and its I/O, in the same VLAN.
- Place routing and filtering at deliberate boundaries, and use deny-by-default rules between zones.
- Do not use VLAN 1 for production traffic, and use an unused native VLAN on trunks.
- Set port modes explicitly, disable dynamic trunk negotiation, and prune trunks to the VLANs needed.
- Shut down unused ports and place them in an unused VLAN.
- Dedicate a management VLAN and limit access to it.
- Enable IGMP snooping and a querier in each VLAN that carries multicast I/O.
- Verify that all required VLANs exist on backup and redundant paths, and test failover.
- Use an industrial DMZ between enterprise and control networks.
- Keep VLANs from sprawling across the plant. Smaller Layer 2 domains limit the effect of faults.
- Document the design and keep switch and firewall configuration backups with the PLC project backups.
- Review rule sets and VLAN assignments periodically, and apply changes under change control.
- Treat VLANs as one layer of defense in depth, not as a replacement for firewalls and access control.

---

**Conclusion**

VLANs divide a physical industrial network into separate logical broadcast domains, and segmentation uses them, together with routing, access lists, and firewalls, to contain faults, reduce unnecessary traffic, and limit the spread of cyber incidents. Effective designs align VLANs with functions and security zones, keep non-routable Layer 2 traffic inside a single VLAN, enforce policy at routed boundaries, and verify every VLAN across redundant paths. A documented plan, hardened switch configuration, and tested failover turn a flat, fragile network into a structured, diagnosable, and secure control network.

**Related Topics**

- Managed and unmanaged switches
- IP addressing and subnetting
- Layer 3 switching and inter-VLAN routing
- Industrial firewalls and access control lists
- Industrial DMZ design
- IEC 62443 zones and conduits
- Purdue model and ISA-95 network architecture
- Spanning tree (RSTP, MSTP) and ring redundancy (MRP, DLR)
- IGMP snooping and multicast for EtherNet/IP implicit I/O
- Quality of Service for real-time industrial traffic
- Network Address Translation for machine builders
- Port security, 802.1X, and DHCP snooping
- Remote access and VPN for OT networks
- Network diagnostics with Wireshark
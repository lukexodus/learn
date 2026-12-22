## Access, Trunk, and Hybrid Ports

### Overview

In a VLAN-aware Ethernet switch (an IEEE 802.1Q bridge), every port carries a small set of VLAN attributes that decide how received frames are classified, which VLANs the port may take part in, and whether outgoing frames carry an **802.1Q tag**. The familiar port types, **access**, **trunk**, and **hybrid**, are named presets of those attributes:

- An **access port** belongs to one VLAN and exchanges **untagged** frames with an end device.
- A **trunk port** carries **multiple VLANs** between network devices by inserting tags, with at most one VLAN (the native VLAN) usually sent untagged.
- A **hybrid port** has per-VLAN control: some VLANs are sent tagged and others untagged on the same port.

In industrial networks, these port types are used to:

- Attach **PLCs, drives, remote I/O, HMIs, cameras, and sensors**, most of which send and receive untagged frames, through access ports.
- Interconnect **cell switches, distribution switches, firewalls, and wireless controllers** through trunks that carry several zones at once.
- Serve devices that need **both untagged and tagged traffic** on one cable (for example, a machine with a control interface and a tagged management or diagnostics VLAN, or a VoIP phone with a PC behind it) through hybrid ports.
- Implement the **zones and conduits** model of IEC 62443 by restricting which VLANs may appear on each physical link.

**Key Points**

- All three port types are special cases of the same model: **PVID**, **member set**, **untagged set**, **acceptable frame types**, and **ingress filtering**.
- Vendor terminology differs. "Trunk", "access", and "hybrid" are common in Cisco-style, Huawei, H3C, and many industrial switches. Other vendors use "tagged/untagged membership", "general", "C-port", or "VLAN port mode". Map the vendor's terms to the IEEE model before configuring.
- Defaults (default VLAN, native VLAN, allowed VLAN list, treatment of tagged frames on access ports, dynamic trunk negotiation) are **vendor-specific** and vary by model and firmware.
- Mismatched port modes or native VLANs at the two ends of a link are among the most common causes of silent Layer 2 faults.

### Terminology

| Term | Definition |
| --- | --- |
| VID | VLAN Identifier, 12 bits. Usable values are 1 to 4094. |
| PVID | Port VLAN ID: the VLAN assigned to untagged and priority-tagged frames received on a port |
| Native VLAN | Vendor term for the VLAN carried untagged on a trunk. It is equivalent to the PVID of the trunk port when that VLAN is also in the untagged set. |
| Member set | The set of VLANs a port participates in (it may receive and transmit frames for them) |
| Untagged set | The subset of the member set whose frames leave the port without a tag |
| Tagged set | The member VLANs not in the untagged set, whose frames leave with an 802.1Q tag |
| Acceptable frame types | Whether the port admits all frames, only tagged frames, or only untagged and priority-tagged frames |
| Ingress filtering | Discarding received frames whose VID is not in the port's member set |
| Priority-tagged frame | A frame with an 802.1Q tag whose VID is 0, carrying only priority (PCP) |
| Allowed VLAN list | Vendor term for the member set of a trunk |
| VLAN pruning | Limiting the VLANs permitted on a trunk to only those needed |
| DTP | Dynamic Trunking Protocol, a Cisco-proprietary protocol that negotiates trunking |
| TPID | Tag Protocol Identifier, `0x8100` for a customer VLAN tag |
| Baby giant | A frame slightly larger than 1518 bytes (1522 bytes with one VLAN tag) |

### The Port VLAN Model

IEEE 802.1Q describes each port by these attributes:

| Attribute | Purpose |
| --- | --- |
| PVID | VLAN given to frames that arrive without a VLAN assignment (untagged or VID 0) |
| Member set | VLANs the port may receive and send |
| Untagged set | VLANs sent without a tag on egress |
| Acceptable frame types | Admit all, or admit only VLAN-tagged frames |
| Ingress filtering | Enable or disable the member-set check on receive |

The three port types map to this model as follows.

| Port type | PVID | Member set | Untagged set | Typical frames received |
| --- | --- | --- | --- | --- |
| Access (VLAN 20) | 20 | {20} | {20} | Untagged |
| Trunk (native VLAN 999) | 999 | e.g. {10, 20, 40, 999} | {999} | Tagged, plus untagged for the native VLAN |
| Trunk with tagged native VLAN | any | e.g. {10, 20, 40} | empty | Tagged only |
| Hybrid | per port | per port | any subset of the member set | Both untagged and tagged |

#### Ingress and Egress Rules

**Ingress** (frame received):

1. If the frame is untagged or priority-tagged (VID 0), classify it into the port's **PVID**.
2. Otherwise classify it into the VID carried in the tag.
3. If ingress filtering is enabled and the VID is not in the member set, **discard** the frame.
4. If acceptable frame types is "tagged only" and the frame is untagged, discard it.

**Egress** (frame transmitted):

1. Forward only if the port is a member of the frame's VLAN (and is in the spanning tree forwarding state).
2. If the VLAN is in the **untagged set**, strip the tag and send untagged.
3. Otherwise send with an 802.1Q tag carrying the VID and the frame's priority.

```mermaid
flowchart TD
    A["Frame arrives on port"] --> B{"Tagged with VID 1 to 4094?"}
    B -- No --> C{"Port accepts untagged frames?"}
    C -- No --> X["Discard"]
    C -- Yes --> D["Assign VLAN = port PVID"]
    B -- Yes --> E["Assign VLAN = VID in tag"]
    D --> F{"Ingress filtering: VLAN in member set?"}
    E --> F
    F -- No --> X
    F -- Yes --> G["Forward within VLAN"]
    G --> H{"Egress port: VLAN in untagged set?"}
    H -- Yes --> I["Send untagged"]
    H -- No --> J["Send with 802.1Q tag"]
```

### Access Ports

#### Definition and Behavior

An **access port** belongs to exactly **one VLAN**, the *access VLAN*. The end device is unaware of VLANs.

| Aspect | Behavior |
| --- | --- |
| Frames received | Untagged frames are assigned to the access VLAN |
| Frames sent | Frames of the access VLAN leave **untagged** |
| Tagged frames received | Usually dropped if the VID differs from the access VLAN. Many platforms accept frames tagged with the access VID itself or with VID 0. This varies by vendor. |
| Member set | {access VLAN} |
| Dynamic negotiation | Should be disabled (`nonegotiate`, explicit access mode) |

#### Typical Industrial Uses

- PLCs and controllers
- Remote I/O blocks, drives, and servo controllers
- HMIs, engineering workstations, and panel PCs
- Industrial cameras, barcode readers, and RFID readers
- Sensors and actuators with Ethernet interfaces

#### Priority-Tagged Frames

[Inference] Some real-time industrial devices (including certain PROFINET devices) send cyclic frames as **priority-tagged** frames: an 802.1Q tag with VID 0 and a non-zero PCP. The switch classifies them into the access port's PVID. If the port, a port-security feature, or an ingress ACL discards frames that carry any tag, the cyclic traffic can fail while untagged acyclic traffic still works. Check the device documentation and the switch's treatment of VID 0 frames.

#### Voice VLAN and Auxiliary VLAN

Some switches allow an access port to carry a second VLAN for a specific device class (for example, an IP phone with a PC attached). The phone's frames are tagged with the voice VLAN, and the PC's frames are untagged in the data VLAN. Functionally, this port behaves as a **hybrid** port. The feature name and its behavior vary by vendor.

#### Access Port Security Practices

- Set the port mode explicitly to access, so it cannot be turned into a trunk by negotiation.
- Enable **port security** or **802.1X/MAC authentication** where device replacement procedures are defined.
- Apply **storm control** and **BPDU guard** (with edge-port fast transition) on ports that connect to end devices.
- Shut down unused ports and place them in an isolated, unrouted VLAN.

### Trunk Ports

#### Definition and Behavior

A **trunk port** carries traffic of **multiple VLANs** over one link by inserting an 802.1Q tag that identifies each frame's VLAN.

| Aspect | Behavior |
| --- | --- |
| Frames sent | Tagged for every VLAN except the native VLAN, which is untagged by default |
| Frames received | Tagged frames are assigned by VID. Untagged frames are assigned to the **native VLAN** (the PVID). |
| Allowed VLAN list | Restricts which VLANs may traverse the trunk |
| Native VLAN | Must match at both ends |
| MTU | Must permit 1522-byte frames (1518 + 4-byte tag) |

#### Where Trunks Are Used

- Between access (cell) switches and distribution or core switches
- Between a Layer 3 switch or router and a firewall, with one sub-interface per VLAN
- To wireless controllers and access points that map SSIDs to VLANs
- To virtualization hosts and industrial edge servers whose virtual machines belong to different VLANs
- Between redundant devices, including inter-switch links in ring and mesh topologies

```mermaid
flowchart LR
    PLC["PLC<br/>access VLAN 20"] --- SW1["Cell Switch 1"]
    IO["Remote I/O<br/>access VLAN 20"] --- SW1
    HMI["HMI<br/>access VLAN 40"] --- SW1
    CAM["Camera<br/>access VLAN 50"] --- SW2["Cell Switch 2"]
    SW1 === |"Trunk: 20, 40, 50<br/>native 999"| DIST["Distribution Layer 3 Switch"]
    SW2 === |"Trunk: 20, 40, 50<br/>native 999"| DIST
    DIST === |"Trunk: 20, 40, 50<br/>native 999"| FW["Plant Firewall"]
```

#### Native VLAN

The **native VLAN** is the VLAN whose frames cross the trunk untagged and to which untagged received frames are assigned.

Consequences:

- If the two ends of a trunk use **different** native VLANs, untagged frames sent by one end are placed into a different VLAN at the other end. This causes VLAN leakage and spanning tree anomalies. Many vendors log a native VLAN mismatch.
- Using a **production VLAN** as native VLAN lets any untagged frame (including one injected by an attacker) enter that VLAN.

Recommended practice:

- Use a **dedicated, unused VLAN** (for example 999) as the native VLAN on every trunk, with no devices and no Layer 3 interface.
- Where the platform supports it, **tag the native VLAN** (for example Cisco `vlan dot1q tag native`), so that the trunk carries no untagged data frames.
- Do not use VLAN 1 as the native VLAN.

[Inference] Control-plane protocols may still be sent untagged or on the native VLAN even when data frames are tagged. For instance, spanning tree BPDUs under the common spanning tree are sent untagged to the reserved address `01:80:C2:00:00:00`, and per-VLAN spanning tree variants use vendor-specific multicast addresses and may send on each VLAN. Check how your platform handles control frames on tagged-native trunks.

#### Allowed VLAN List and Pruning

A trunk's allowed list should contain **only the VLANs required** across that link. Benefits:

- Limits the **broadcast and flooding domain** of every VLAN.
- Reduces the **attack surface** (an attacker who reaches the trunk cannot inject into unlisted VLANs).
- Reduces **spanning tree** workload in per-VLAN spanning tree.
- Prevents accidental extension of VLANs into unintended areas.

Many platforms default to allowing all VLANs (2 to 4094 or 1 to 4094). Review the allowed list on every trunk.

#### Trunk Encapsulation and Negotiation

Modern switches use IEEE 802.1Q. Older Cisco platforms also support the proprietary **ISL** encapsulation (obsolete), and some platforms require an explicit `switchport trunk encapsulation dot1q` command.

| Mode (Cisco-style names) | Behavior |
| --- | --- |
| `switchport mode access` | Always access, no negotiation |
| `switchport mode trunk` | Always trunk, still sends DTP frames unless `nonegotiate` is set |
| `switchport mode dynamic desirable` | Actively tries to form a trunk |
| `switchport mode dynamic auto` | Becomes a trunk if the peer asks |
| `switchport nonegotiate` | Disables DTP frames |

Dynamic modes are convenient but risky: an attacker's device that speaks DTP can negotiate a trunk and gain access to all allowed VLANs (**switch spoofing**). Use explicit static modes with `nonegotiate` in industrial networks.

#### Trunk Capacity and Link Aggregation

Several trunk links between two switches can be bundled by IEEE 802.1AX (LACP) into a single logical port. VLAN settings (mode, allowed list, native VLAN) are applied to the **aggregate**, and must match on both ends. Spanning tree or a ring protocol then sees one logical link.

### Hybrid Ports

#### Definition and Behavior

A **hybrid port** lets the administrator specify, **per VLAN**, whether frames leave the port tagged or untagged. It can combine the roles of access and trunk on a single cable.

| Aspect | Behavior |
| --- | --- |
| PVID | Configurable, determines the VLAN of received untagged frames |
| Untagged VLAN list | Frames of these VLANs leave without a tag (can contain more than one VLAN) |
| Tagged VLAN list | Frames of these VLANs leave with a tag |
| Received frames | Untagged frames are classified to the PVID, tagged frames to their VID |

Hybrid is the native model in Huawei and H3C platforms (`port link-type hybrid`) and is how many industrial and unmanaged-to-managed hybrid devices express VLAN membership. In IEEE-style or "general" modes on other vendors, each VLAN is configured as "tagged" or "untagged" on the port, which is functionally the same.

#### Example Port Behaviors

| Scenario | PVID | Untagged | Tagged | Result |
| --- | --- | --- | --- | --- |
| PLC (untagged) plus a tagged diagnostics agent on the same device | 20 | 20 | 10 | VLAN 20 frames untagged for the PLC, VLAN 10 frames tagged for the agent |
| Uplink to a legacy device that only understands VLAN 30 untagged, and also forwards VLAN 40 to a smart switch | 30 | 30 | 40 | Mixed link |
| Port carrying several VLANs untagged (for example, a unidirectional egress to a legacy segment) | 20 | 20, 30 | none | Frames leave untagged, so the receiving side cannot distinguish them. Uncommon and risky |
| IP phone with a PC behind it | 20 (data) | 20 | 100 (voice) | Phone tagged, PC untagged |

#### Cautions with Hybrid Ports

- **Several untagged VLANs on one port**: frames from different VLANs leave without any marker, so the receiving device cannot separate them. Ingress classification of replies relies on the PVID only. Use this only for deliberate, unidirectional designs.
- **Device capability**: most field devices cannot generate tagged frames. A device attached to a hybrid port that expects only untagged traffic should have its VLAN as the only untagged entry, and any tagged VLANs should be present only when the device actually uses them.
- **Mixed vendor terminology**: confirm what "hybrid" means on the specific platform before copying configurations between devices.

### Comparison of Port Types

| Property | Access | Trunk | Hybrid |
| --- | --- | --- | --- |
| VLANs carried | One | Many | Many |
| Tagging on egress | Never | All except native VLAN | Per VLAN |
| Tagged frames accepted | Generally no (platform-dependent) | Yes | Yes |
| Untagged frames accepted | Yes, to access VLAN | Yes, to native VLAN | Yes, to PVID |
| Typical peer | End device | Switch, router, firewall, server | Mixed-capability device |
| Number of untagged VLANs | 1 | 0 or 1 | 0 or more |
| Dynamic negotiation | Disabled | Disable (`nonegotiate`) | Not applicable |
| Main risk | Rogue device on open port | Native VLAN mismatch, VLAN hopping, wide allowed list | Ambiguous untagged VLANs, misconfiguration |

### Frame-Level View

An access port receives an untagged frame, and the switch internally holds the frame with its VLAN association. On the trunk, the switch inserts a 4-byte tag between the source MAC address and the original EtherType.

| Bytes (hex) | Meaning |
| --- | --- |
| `02 00 00 00 00 02` | Destination MAC |
| `02 00 00 00 00 01` | Source MAC |
| `81 00` | TPID, an 802.1Q tag follows |
| `A0 14` | TCI: PCP 5, DEI 0, VID 20 |
| `08 00` | Original EtherType (IPv4) |
| payload | Original payload |
| FCS | Recomputed over the tagged frame |

The TCI is composed as:

$$TCI = (PCP \ll 13) \,|\, (DEI \ll 12) \,|\, VID$$

For PCP 5 and VID 20: $(5 \ll 13) \,|\, 20 = \texttt{0xA000} \,|\, \texttt{0x0014} = \texttt{0xA014}$.

The tag lengthens the frame by 4 bytes. For a frame of $L$ bytes (header through FCS), the relative wire overhead of one tag, counting the 8-byte preamble and SFD and the 12-byte inter-frame gap, is:

$$\delta = \frac{4}{L + 20}$$

For a 64-byte frame, $\delta \approx 4.8\%$. For a 1518-byte frame, $\delta \approx 0.26\%$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="760" height="270" fill="#ffffff" />
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Tagging Across Access and Trunk Ports (svg_diagram)</text>
<rect x="20" y="70" width="110" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="75" y="91" text-anchor="middle" fill="#111111">PLC</text>
<text x="75" y="107" text-anchor="middle" fill="#111111" font-size="10">no VLAN awareness</text>
<rect x="220" y="60" width="120" height="70" fill="#dcfce7" stroke="#166534" />
<text x="280" y="82" text-anchor="middle" fill="#111111">Switch A</text>
<text x="280" y="98" text-anchor="middle" fill="#111111" font-size="10">access port: PVID 20</text>
<text x="280" y="112" text-anchor="middle" fill="#111111" font-size="10">trunk port: 20, 40</text>
<rect x="470" y="60" width="120" height="70" fill="#dcfce7" stroke="#166534" />
<text x="530" y="82" text-anchor="middle" fill="#111111">Switch B</text>
<text x="530" y="98" text-anchor="middle" fill="#111111" font-size="10">trunk port: 20, 40</text>
<text x="530" y="112" text-anchor="middle" fill="#111111" font-size="10">access port: PVID 20</text>
<rect x="640" y="70" width="100" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="690" y="91" text-anchor="middle" fill="#111111">I/O Block</text>
<text x="690" y="107" text-anchor="middle" fill="#111111" font-size="10">no VLAN awareness</text>
<line x1="130" y1="95" x2="220" y2="95" stroke="#111111" stroke-width="2" />
<line x1="340" y1="95" x2="470" y2="95" stroke="#9a3412" stroke-width="4" />
<line x1="590" y1="95" x2="640" y2="95" stroke="#111111" stroke-width="2" />
<text x="175" y="145" text-anchor="middle" fill="#111111" font-size="11">untagged</text>
<text x="405" y="145" text-anchor="middle" fill="#9a3412" font-size="11">802.1Q tagged (VID 20)</text>
<text x="615" y="145" text-anchor="middle" fill="#111111" font-size="11">untagged</text>
<rect x="150" y="175" width="460" height="60" fill="#f3f4f6" stroke="#6b7280" />
<text x="380" y="196" text-anchor="middle" fill="#111111" font-size="11">Frame on trunk: Dest MAC | Src MAC | 0x8100 | PCP+DEI+VID | EtherType | Payload | FCS</text>
<text x="380" y="214" text-anchor="middle" fill="#111111" font-size="11">Switch A inserts the tag on egress, Switch B removes it on the access port</text>
<text x="380" y="256" text-anchor="middle" fill="#111111" font-size="11">End devices never see the tag when connected to access ports</text>
</svg>

### Python Model of Port Types

The following program models access, trunk, and hybrid ports using the PVID, member set, and untagged set attributes. It uses only the standard library.

**Example**

```python
from dataclasses import dataclass, field


@dataclass
class Port:
    name: str
    pvid: int
    members: set
    untagged: set
    accept_tagged: bool = True
    ingress_filtering: bool = True


def access(name, vid):
    return Port(name, pvid=vid, members={vid}, untagged={vid},
                accept_tagged=False)


def trunk(name, allowed, native):
    return Port(name, pvid=native, members=set(allowed) | {native},
                untagged={native})


def hybrid(name, pvid, untagged, tagged):
    return Port(name, pvid=pvid, members=set(untagged) | set(tagged),
                untagged=set(untagged))


PORTS = {
    "A1": access("A1", 20),                                  # PLC
    "A2": access("A2", 40),                                  # HMI
    "T1": trunk("T1", allowed={20, 40, 50}, native=999),     # uplink
    "H1": hybrid("H1", pvid=20, untagged={20}, tagged={10}), # PLC + tagged diag
}


def ingress(port_name, vid_in):
    """vid_in: None = untagged, 0 = priority-tagged, otherwise a VID."""
    p = PORTS[port_name]
    if vid_in in (None, 0):
        vid = p.pvid
    else:
        if not p.accept_tagged and vid_in != p.pvid:
            return None, "DROP (tagged frame not accepted)"
        vid = vid_in
    if p.ingress_filtering and vid not in p.members:
        return vid, "DROP (VLAN not in member set)"
    return vid, "ACCEPT"


def egress(vid, ingress_port):
    out = []
    for name, p in PORTS.items():
        if name == ingress_port or vid not in p.members:
            continue
        out.append(f"{name}:{'untagged' if vid in p.untagged else 'tagged'}")
    return out


tests = [
    ("A1", None, "untagged from PLC"),
    ("A1", 0,    "priority-tagged (VID 0) from PLC"),
    ("A1", 40,   "tagged VID 40 on access port"),
    ("T1", 20,   "tagged VID 20 on trunk"),
    ("T1", 30,   "tagged VID 30 on trunk (not allowed)"),
    ("T1", None, "untagged on trunk (native VLAN)"),
    ("H1", 10,   "tagged VID 10 on hybrid"),
    ("H1", None, "untagged on hybrid"),
]

for port, vid_in, label in tests:
    vid, verdict = ingress(port, vid_in)
    if verdict == "ACCEPT":
        print(f"{port} {label:<38} VLAN {vid:>3}  -> {', '.join(egress(vid, port)) or 'no egress'}")
    else:
        print(f"{port} {label:<38} {verdict}")
```

**Output**



```
A1 untagged from PLC                      VLAN  20  -> T1:tagged, H1:untagged
A1 priority-tagged (VID 0) from PLC       VLAN  20  -> T1:tagged, H1:untagged
A1 tagged VID 40 on access port           DROP (tagged frame not accepted)
T1 tagged VID 20 on trunk                 VLAN  20  -> A1:untagged, H1:untagged
T1 tagged VID 30 on trunk (not allowed)   VLAN  30  DROP (VLAN not in member set)
T1 untagged on trunk (native VLAN)        VLAN 999  no egress
H1 tagged VID 10 on hybrid                VLAN  10  -> no egress
H1 untagged on hybrid                     VLAN  20  -> A1:untagged, T1:tagged
```

The output shows that access ports never emit tags, the trunk tags every VLAN except its native VLAN, a VLAN absent from the allowed list is filtered, and the hybrid port sends VLAN 20 untagged and VLAN 10 tagged. In the model, VLAN 10 is not in the trunk's allowed list, so frames received on H1 for VLAN 10 have no egress port. VLAN 999 has no other member, so native-VLAN frames go nowhere, which is the intended behavior for an unused native VLAN.

### Configuration Examples

**Example** (Cisco IOS / IOS-XE style syntax, which varies by platform)



```
! Access port for a PLC
interface GigabitEthernet1/0/5
 description PLC-01
 switchport mode access
 switchport access vlan 20
 switchport nonegotiate
 spanning-tree portfast
 spanning-tree bpduguard enable

! Trunk to the distribution switch
interface GigabitEthernet1/0/48
 description Trunk to DIST-01
 switchport trunk encapsulation dot1q
 switchport mode trunk
 switchport trunk native vlan 999
 switchport trunk allowed vlan 20,40,50
 switchport nonegotiate

! Access port with an additional voice VLAN (hybrid-like behavior)
interface GigabitEthernet1/0/12
 switchport mode access
 switchport access vlan 40
 switchport voice vlan 100

! Tag the native VLAN on all trunks (global, platform-dependent)
vlan dot1q tag native

! Park unused ports
interface range GigabitEthernet1/0/20 - 24
 switchport mode access
 switchport access vlan 998
 shutdown

! Verification
show interfaces trunk
show interfaces GigabitEthernet1/0/48 switchport
show vlan brief
show running-config interface GigabitEthernet1/0/48
```

**Example** (Huawei / H3C Comware style hybrid port)



```
interface GigabitEthernet0/0/5
 port link-type hybrid
 port hybrid pvid vlan 20
 port hybrid untagged vlan 20
 port hybrid tagged vlan 10

interface GigabitEthernet0/0/24
 port link-type trunk
 port trunk pvid vlan 999
 port trunk allow-pass vlan 20 40 50
```

**Example** (Linux VLAN-aware bridge)



```
ip link add br0 type bridge vlan_filtering 1
ip link set eth1 master br0     # access port, VLAN 20
ip link set eth2 master br0     # trunk, VLANs 20, 40, 50
ip link set eth3 master br0     # hybrid: VLAN 20 untagged, VLAN 10 tagged
ip link set br0 up

# Access port: PVID 20, untagged
bridge vlan del dev eth1 vid 1
bridge vlan add dev eth1 vid 20 pvid untagged

# Trunk: tagged VLANs only
bridge vlan del dev eth2 vid 1
bridge vlan add dev eth2 vid 20
bridge vlan add dev eth2 vid 40
bridge vlan add dev eth2 vid 50

# Hybrid: one untagged (with PVID) and one tagged
bridge vlan del dev eth3 vid 1
bridge vlan add dev eth3 vid 20 pvid untagged
bridge vlan add dev eth3 vid 10

bridge vlan show
```

**Key Points**

- Option names and availability depend on the software version and platform. Check the vendor documentation.
- Some industrial switches configure VLANs per VLAN rather than per port. In that case, set each VLAN's membership on a port to "tagged" or "untagged" and set the PVID separately.
- Changing the native VLAN or the allowed list on a live trunk can interrupt traffic. Apply changes during a maintenance window and keep out-of-band management access.

### Interaction with Other Layer 2 Features

| Feature | Interaction with port type |
| --- | --- |
| Spanning tree (RSTP, MSTP, PVST+) | Trunks carry BPDUs for the spanning tree instances. Access ports with end devices should be edge ports (PortFast) with BPDU guard. |
| Ring protocols (MRP, DLR, vendor rings) | Ring ports are typically configured as trunk or tagged members, and VLAN handling of ring control frames is protocol- and vendor-specific. Verify ring rules for each product. |
| Link aggregation (LACP) | VLAN configuration is applied to the aggregate. Member ports must have identical settings. |
| IGMP snooping | Operates per VLAN. A querier is required in each VLAN that carries multicast. |
| Port security | Applies mostly to access ports (maximum MAC count). Behavior on trunks is limited and platform-specific. |
| 802.1X / MAB with dynamic VLAN | The authentication server can assign the access VLAN of a port per device. |
| QoS | Trust of PCP on trunks and hybrid ports lets priority carry across switches. Access ports receive no tag from most field devices, so priority is usually assigned or remarked by the switch. |
| Storm control | Applied per port, typically on access ports and on trunks to limit propagation of loop traffic. |
| MAC learning | MAC addresses are learned per (VLAN, MAC). On a trunk, many MACs are learned on one port. |
| Port mirroring (SPAN) | Mirroring an access port may not copy tags. Mirroring a trunk can preserve tags, depending on the platform setting. |
| Q-in-Q | Tunnel ports (a provider-facing access-like port) add an outer tag to every received frame. This is a distinct port type in some platforms. |

### Inter-Switch Link Design Patterns

| Pattern | Description | Notes |
| --- | --- | --- |
| Star of trunks | Cell switches each trunk to a distribution switch | Simple, common |
| Ring of trunks | Switches form a ring, the ring protocol blocks one link | The VLAN set must be identical on all ring ports |
| Daisy chain | Switches in a line, each link a trunk | A single failure splits the network, so use a ring if redundancy is needed |
| Aggregated trunk | LACP bundle between two switches | Provides bandwidth and link redundancy |
| Router/firewall on a stick | Single trunk to a Layer 3 device with sub-interfaces | Bandwidth limited by that link, with inter-VLAN traffic hairpinning |

Consistency checks on every trunk:

1. Same **native VLAN** and tagging policy on both ends.
2. Same **allowed VLAN list** on both ends (or a deliberate difference).
3. Every allowed VLAN **exists** in the VLAN database of both switches.
4. **MTU** accepts 1522-byte frames.
5. Spanning tree or ring protocol parameters are compatible.

### Security Considerations

| Risk | Mechanism | Mitigation |
| --- | --- | --- |
| Switch spoofing | A host negotiates a trunk by speaking DTP and then receives all allowed VLANs | Static access mode on edge ports and `nonegotiate` |
| Double tagging (VLAN hopping) | A host in the native VLAN sends a frame with two tags. The first switch removes the outer tag as native, and the second switch forwards the frame in the inner VLAN. Works for unidirectional injection only | Unused native VLAN, tagged native VLAN, no hosts in the native VLAN |
| Overly broad trunk | All VLANs allowed on every trunk | Prune the allowed list |
| Unused ports | Rogue device connection | Shut down, isolate in a parking VLAN, enable 802.1X |
| Native VLAN mismatch | Frames leak into the wrong VLAN | Standardize the native VLAN and monitor warnings |
| Rogue DHCP or ARP spoofing within an access VLAN | An attacker on an access port affects the VLAN | DHCP snooping, dynamic ARP inspection, port security |
| Management exposure | Management interface reachable from user VLANs | Separate management VLAN, ACLs, out-of-band access |
| Hybrid port misuse | Multiple untagged VLANs on a port | Allow only one untagged VLAN per port unless specifically justified |

VLAN separation is **not a replacement** for firewalls and authentication. For IEC 62443 conformance, the conduits between zones should be enforced by routers or firewalls with explicit policy.

### Troubleshooting

| Symptom | Likely cause | Diagnostic action |
| --- | --- | --- |
| Device on an access port has no connectivity | Wrong access VLAN, port shut down, or VLAN missing from the VLAN database | `show vlan brief`, verify the port assignment and VLAN existence |
| Devices on two switches cannot communicate | VLAN missing from a trunk's allowed list, or the VLAN does not exist on the remote switch | `show interfaces trunk`, compare allowed, active, and forwarding lists |
| Native VLAN mismatch warnings or spanning tree inconsistency | Different native VLANs at the two ends | Align the native VLAN on both ends |
| Traffic leaks between VLANs | Native VLAN mismatch, wrong untagged membership on a hybrid port, or double tagging | Review the PVID and untagged set per port, review the capture |
| Port will not become a trunk | Mode mismatch (one side access), encapsulation not set, or negotiation disabled on one side | Set both ends explicitly to trunk |
| Large frames fail on trunks | The device does not support the 4-byte tag in its maximum frame size | Enable baby giant support, set MTU or maximum frame size to at least 1522 bytes |
| PROFINET device not recognized or cyclic data fails | Controller and device in different VLANs, or the port drops priority-tagged frames | Place them in the same VLAN, permit VID 0 frames |
| Hybrid port: device cannot see replies | Reply VLAN sent tagged but the device expects untagged (or the reverse) | Compare the tagged and untagged lists with the device capability |
| Unexpected QoS behavior | PCP not trusted on the trunk or remapped | Check the trust setting and the PCP-to-queue map on each hop |
| Tags not visible in a capture | NIC VLAN offload, capture on an access port, or SPAN configuration strips tags | Disable offload (`ethtool -K eth0 rxvlan off`), capture on the trunk, check SPAN options |

Useful capture filters:



```
# tcpdump
sudo tcpdump -i eth0 -e -nn vlan
sudo tcpdump -i eth0 -e -nn 'vlan and not vlan 20'

# Wireshark display filters
vlan
vlan.id == 20
vlan.id == 0
vlan.priority >= 5
```

### Best Practices

- Set **every port mode explicitly** (access or trunk) and disable dynamic negotiation.
- Use a **dedicated unused native VLAN** on every trunk, tag it where supported, and keep it identical at both ends.
- **Prune** the allowed VLAN list on every trunk to the minimum required.
- Keep **real-time controller-to-I/O communication within one VLAN**, since Layer 2-only protocols such as PROFINET RT do not cross VLAN boundaries.
- Use **hybrid or multi-VLAN access** features only when a device truly needs both tagged and untagged traffic, and document the reason.
- **Verify device tagging capability** (untagged, tagged, priority-tagged) before choosing the port type.
- Ensure all links carry **1522-byte frames** or larger.
- Enable **edge-port, BPDU guard, and storm control** on access ports.
- **Shut down and isolate unused ports.**
- Apply **consistent PCP and DSCP policy** across trunks and verify queue mapping on each hop.
- **Document every trunk** (allowed VLANs, native VLAN, tagging) and every non-standard port.
- Include port-mode and trunk consistency checks in **commissioning and audit procedures**.

**Conclusion**

Access, trunk, and hybrid ports are three presets of the same 802.1Q port model, defined by the PVID, the member set, and the untagged set. Access ports serve VLAN-unaware field devices with untagged frames, trunks carry many VLANs between network devices by inserting tags, and hybrid ports offer per-VLAN tagging control for devices with mixed needs. In industrial networks, reliable operation depends on matching port modes and native VLANs at both ends of every link, pruning allowed VLAN lists, disabling dynamic negotiation, accounting for priority-tagged and tagged-frame handling by real-time devices, and configuring the maximum frame size to accommodate the tag.

**Related Topics**

- VLANs and 802.1Q tagging, including TCI and PCP encoding
- Inter-VLAN routing with Layer 3 switches and SVIs
- Q-in-Q (IEEE 802.1ad) tunnel ports and provider bridging
- Private VLANs and port isolation
- Rapid Spanning Tree Protocol, MSTP, and edge-port protection
- Link aggregation (IEEE 802.1AX) and LACP configuration
- 802.1X and MAC authentication with dynamic VLAN assignment
- DHCP snooping and dynamic ARP inspection
- Port security and storm control
- PROFINET and EtherNet/IP VLAN and priority handling
- MRP and DLR ring protocols and their VLAN handling
- IEC 62443 zones and conduits and VLAN-based segmentation
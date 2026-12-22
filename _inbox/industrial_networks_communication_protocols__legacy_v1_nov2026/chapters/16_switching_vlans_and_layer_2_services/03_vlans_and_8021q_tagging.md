## VLANs and 802.1Q Tagging


### Overview

A **Virtual LAN (VLAN)** is a logical partition of a switched Layer 2 network into separate **broadcast domains**. Ports and traffic are assigned to VLANs by configuration instead of by physical wiring, so devices on different VLANs cannot exchange Ethernet frames directly even when they share the same switch. Moving traffic between VLANs requires a Layer 3 function (a router, a Layer 3 switch, or a firewall).

**IEEE 802.1Q** defines how VLANs operate in a bridged network. It specifies:

- The **VLAN tag**, a 4-byte header inserted into an Ethernet frame that carries a 12-bit **VLAN Identifier (VID)** and a 3-bit **Priority Code Point (PCP)**.
- The **VLAN-aware bridge** behavior: ingress classification, ingress filtering, VLAN-scoped forwarding, and egress tagging rules.
- Related protocols for VLAN registration, per-VLAN spanning tree mapping, and provider (stacked) tagging.

In industrial networks, VLANs are used to:

- **Segment** control, I/O, supervisory, safety, vision, motion, wireless, and management traffic.
- **Limit broadcast and multicast domains**, such as ARP, PROFINET DCP discovery, and EtherNet/IP implicit multicast.
- **Implement zones and conduits** in line with IEC 62443 security architecture.
- **Carry multiple logical networks over one physical trunk** between cell switches and a distribution layer.
- **Mark traffic priority** (PCP) so switches can queue time-critical frames ahead of bulk traffic.
- **Share infrastructure** among machine builders, integrators, and plant IT without merging address spaces.

**Key Points**

- A VLAN is a **broadcast domain**; typically one VLAN maps to one IP subnet.
- The VLAN tag is inserted **after the source MAC address** and **before the original EtherType**. It changes the frame length (+4 bytes) and requires the FCS to be recomputed.
- Only VIDs **1 to 4094** are usable. VID 0 and VID 4095 are reserved.
- A VLAN is **not a security boundary by itself**. Misconfiguration (native VLAN, DTP, permissive trunks) can allow traffic to cross VLANs.
- Many field devices (drives, I/O blocks, sensors) send and receive **untagged** frames and connect to **access ports**. Switch-to-switch and switch-to-router links normally use **trunk ports**.
- Defaults such as VLAN 1 usage, allowed VLAN lists, native VLAN behavior, and tag handling are **vendor-specific** and vary by model and firmware.

### Standards and Terminology

| Item | Description |
| --- | --- |
| IEEE 802.1Q | Bridges and Bridged Networks, the base VLAN standard. Consolidated revisions include 802.1Q-2014, 802.1Q-2018, and 802.1Q-2022 (verify the current edition). |
| IEEE 802.1p | Traffic class and priority specification, now merged into 802.1D and 802.1Q |
| IEEE 802.3ac | Extended the maximum Ethernet frame size to 1522 bytes to accommodate the VLAN tag |
| IEEE 802.1ad | Provider Bridges (Q-in-Q, stacked VLAN tags), now merged into 802.1Q |
| IEEE 802.1ak / MVRP | Multiple VLAN Registration Protocol, dynamic VLAN membership propagation (replaces GVRP) |
| IEEE 802.1v | VLAN classification by protocol and port (protocol-based VLANs) |
| IEEE 802.1s / MSTP | Multiple Spanning Tree Protocol, maps groups of VLANs to spanning tree instances |
| TPID | Tag Protocol Identifier, the first 16 bits of the tag, `0x8100` for a C-tag |
| TCI | Tag Control Information, the second 16 bits, containing PCP, DEI, and VID |
| PCP | Priority Code Point, 3 bits, values 0 to 7 |
| DEI | Drop Eligible Indicator, 1 bit (formerly the CFI bit) |
| VID | VLAN Identifier, 12 bits |
| PVID | Port VLAN ID, the VLAN assigned to untagged frames received on a port |
| Native VLAN | Cisco and common vendor term for the VLAN carried untagged on a trunk, equivalent to the PVID of the trunk port |
| Access port | Port that belongs to one VLAN and sends and receives untagged frames |
| Trunk port | Port that carries multiple VLANs using tags |
| Hybrid port | Port with both tagged and untagged VLAN memberships (common in IEEE-style configuration) |
| Member set | The VLANs a port is configured to participate in |
| Untagged set | The VLANs whose frames are sent untagged on a given egress port |
| Ingress filtering | Discarding a received frame whose VID is not in the member set of the receiving port |
| IVL | Independent VLAN Learning, one MAC address table per VLAN (the practical default) |
| SVI | Switch Virtual Interface, a Layer 3 interface for a VLAN on a Layer 3 switch |
| Q-in-Q | Stacking a second VLAN tag on a frame, defined by IEEE 802.1ad |
| Baby giant | A frame slightly larger than 1518 bytes, such as 1522 bytes with a VLAN tag |

### VLAN Fundamentals

#### Why Broadcast Domains Matter

A switch floods broadcast and unknown-unicast frames to all ports of a VLAN. In a flat network of $N$ hosts, each host receives the broadcasts of all others. If each host generates $r_b$ broadcast or flooded frames per second, a host receives:

$$B_{rx} = (N-1) \times r_b$$

If the network is split into $k$ equally sized VLANs, each host receives:

$$B_{rx,k} \approx \left(\frac{N}{k} - 1\right) \times r_b$$

**Example**

With $N = 300$ devices and $r_b = 0.5$ frames per second per device, a flat network delivers about $299 \times 0.5 \approx 150$ frames per second to every port. Splitting into $k = 6$ VLANs of 50 devices reduces this to $49 \times 0.5 = 24.5$ frames per second. Frames in a VLAN are still flooded to every port in that VLAN, so the reduction applies to each device's receive load and to link utilization, not just to CPU load.

This is a simplified model. It ignores multicast, unknown unicast, protocol-specific bursts, and differences in frame size.

#### VLAN Membership Methods

| Method | How a frame is assigned to a VLAN | Typical use |
| --- | --- | --- |
| Port-based (static) | By the ingress port's PVID | Most common in industrial networks |
| Tag-based | By the VID in the 802.1Q tag | Trunk links and tagged end devices |
| MAC-based | By source MAC address | Dynamic assignment with authentication (vendor feature) |
| Protocol-based (802.1v) | By EtherType or protocol on the port | Rare, mostly legacy |
| Subnet-based | By source IP subnet | Vendor feature, uncommon |
| Dynamic (802.1X / RADIUS) | Assigned at authentication time | Enterprise and some plant access control |

#### VLAN ID Ranges

| VID | Meaning |
| --- | --- |
| 0 | Priority-tagged frame: the tag carries only priority, no VLAN. The receiving bridge treats the frame as belonging to the port's PVID |
| 1 | Default VLAN (default PVID on most devices) |
| 2 to 4094 | Usable VLANs |
| 4095 (`0xFFF`) | Reserved, must not be used |

The number of usable VIDs follows from the 12-bit field:

$$N_{VID} = 2^{12} - 2 = 4094$$

Vendors may reserve additional ranges internally. For example, some platforms treat 1002 to 1005 as legacy-reserved and 1006 to 4094 as "extended range", and some devices reserve VIDs for internal routed ports. These limits are **vendor-specific**.

### The 802.1Q Tag Format

#### Frame Layout

An 802.1Q C-tag is inserted between the source MAC address and the original EtherType/Length field. The original EtherType moves 4 bytes later in the frame.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="760" height="250" fill="#ffffff" />
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">802.1Q Tagged Frame and TCI Layout (svg_diagram)</text>
<text x="20" y="44" fill="#111111" font-weight="bold">Untagged frame</text>
<rect x="20" y="50" width="100" height="34" fill="#dbeafe" stroke="#1e40af" />
<text x="70" y="71" text-anchor="middle" fill="#111111">Dest MAC (6)</text>
<rect x="120" y="50" width="100" height="34" fill="#dbeafe" stroke="#1e40af" />
<text x="170" y="71" text-anchor="middle" fill="#111111">Src MAC (6)</text>
<rect x="220" y="50" width="80" height="34" fill="#dbeafe" stroke="#1e40af" />
<text x="260" y="71" text-anchor="middle" fill="#111111">Type (2)</text>
<rect x="300" y="50" width="340" height="34" fill="#e9d5ff" stroke="#6b21a8" />
<text x="470" y="71" text-anchor="middle" fill="#111111">Payload (46 to 1500)</text>
<rect x="640" y="50" width="100" height="34" fill="#dbeafe" stroke="#1e40af" />
<text x="690" y="71" text-anchor="middle" fill="#111111">FCS (4)</text>
<text x="20" y="112" fill="#111111" font-weight="bold">Tagged frame (+4 bytes, FCS recomputed)</text>
<rect x="20" y="118" width="100" height="34" fill="#dbeafe" stroke="#1e40af" />
<text x="70" y="139" text-anchor="middle" fill="#111111">Dest MAC (6)</text>
<rect x="120" y="118" width="100" height="34" fill="#dbeafe" stroke="#1e40af" />
<text x="170" y="139" text-anchor="middle" fill="#111111">Src MAC (6)</text>
<rect x="220" y="118" width="70" height="34" fill="#fed7aa" stroke="#9a3412" />
<text x="255" y="134" text-anchor="middle" fill="#111111">TPID (2)</text>
<text x="255" y="147" text-anchor="middle" fill="#111111" font-size="10">0x8100</text>
<rect x="290" y="118" width="70" height="34" fill="#fed7aa" stroke="#9a3412" />
<text x="325" y="134" text-anchor="middle" fill="#111111">TCI (2)</text>
<text x="325" y="147" text-anchor="middle" fill="#111111" font-size="10">PCP DEI VID</text>
<rect x="360" y="118" width="80" height="34" fill="#dbeafe" stroke="#1e40af" />
<text x="400" y="139" text-anchor="middle" fill="#111111">Type (2)</text>
<rect x="440" y="118" width="200" height="34" fill="#e9d5ff" stroke="#6b21a8" />
<text x="540" y="139" text-anchor="middle" fill="#111111">Payload (42 to 1500)</text>
<rect x="640" y="118" width="100" height="34" fill="#dbeafe" stroke="#1e40af" />
<text x="690" y="139" text-anchor="middle" fill="#111111">FCS (4)</text>
<text x="20" y="188" fill="#111111" font-weight="bold">TCI field (16 bits)</text>
<rect x="20" y="194" width="140" height="34" fill="#dcfce7" stroke="#166534" />
<text x="90" y="210" text-anchor="middle" fill="#111111">PCP</text>
<text x="90" y="223" text-anchor="middle" fill="#111111" font-size="10">3 bits (priority 0 to 7)</text>
<rect x="160" y="194" width="100" height="34" fill="#fef9c3" stroke="#854d0e" />
<text x="210" y="210" text-anchor="middle" fill="#111111">DEI</text>
<text x="210" y="223" text-anchor="middle" fill="#111111" font-size="10">1 bit</text>
<rect x="260" y="194" width="400" height="34" fill="#e0f2fe" stroke="#075985" />
<text x="460" y="210" text-anchor="middle" fill="#111111">VID</text>
<text x="460" y="223" text-anchor="middle" fill="#111111" font-size="10">12 bits (1 to 4094 usable)</text>
</svg>

#### Field Definitions

| Field | Size | Details |
| --- | --- | --- |
| TPID | 16 bits | `0x8100` for a customer tag (C-tag). `0x88A8` identifies a service tag (S-tag, 802.1ad). Some legacy equipment uses `0x9100` or `0x9200` for outer tags. |
| PCP | 3 bits | Priority 0 to 7, mapped to traffic classes in the bridge |
| DEI | 1 bit | Marks a frame as eligible to be dropped first under congestion. In legacy tags this bit was the CFI and is 0 for Ethernet. |
| VID | 12 bits | VLAN identifier |

The TCI is composed as:

$$TCI = (PCP \ll 13) \,|\, (DEI \ll 12) \,|\, VID$$

**Example**

PCP 5, DEI 0, VID 100 gives $(5 \ll 13) \,|\, 100 = \texttt{0xA000} \,|\, \texttt{0x0064} = \texttt{0xA064}$. The four tag bytes on the wire are `81 00 A0 64`.

A priority-tagged frame with PCP 6 and VID 0 has $TCI = (6 \ll 13) = \texttt{0xC000}$, giving tag bytes `81 00 C0 00`.

#### Frame Size and Overhead

| Frame type | Minimum size | Maximum size |
| --- | --- | --- |
| Untagged | 64 bytes | 1518 bytes |
| Single-tagged (C-tag) | 64 bytes (68 bytes if a tag is inserted into an already minimum-size padded frame) | 1522 bytes |
| Double-tagged (Q-in-Q) | 68 bytes | 1526 bytes |

Sizes include the 14-byte header and 4-byte FCS but exclude the 8-byte preamble and SFD and the 12-byte inter-frame gap. A bridge that inserts a tag into a 64-byte padded frame commonly produces a 68-byte frame. Size handling at the minimum boundary varies by implementation.

The relative wire overhead of one tag for a frame of $L$ bytes is:

$$\delta = \frac{4}{L + 20}$$

where 20 bytes accounts for the preamble, SFD, and inter-frame gap. For $L = 64$, $\delta = 4/84 \approx 4.8\%$. For $L = 1518$, $\delta = 4/1538 \approx 0.26\%$.

#### Byte-Level Walkthrough

A frame from `02:00:00:00:00:01` to `02:00:00:00:00:02` carrying IPv4 (EtherType `0x0800`) is sent on VLAN 100 with priority 5.

| Bytes (hex) | Meaning |
| --- | --- |
| `02 00 00 00 00 02` | Destination MAC |
| `02 00 00 00 00 01` | Source MAC |
| `81 00` | TPID, indicates an 802.1Q tag follows |
| `A0 64` | TCI: PCP 5, DEI 0, VID 100 |
| `08 00` | Original EtherType (IPv4) |
| payload | Original payload |
| FCS | Recomputed over the whole tagged frame |

#### PCP Priority and Traffic Types

IEEE 802.1Q recommends the following default interpretation of PCP values. Note that PCP 0 (best effort) is **higher** than PCP 1 (background).

| PCP | Acronym | Traffic type |
| --- | --- | --- |
| 1 | BK | Background (lowest) |
| 0 | BE | Best effort (default) |
| 2 | EE | Excellent effort |
| 3 | CA | Critical applications |
| 4 | VI | Video (latency under 100 ms) |
| 5 | VO | Voice (latency under 10 ms) |
| 6 | IC | Internetwork control |
| 7 | NC | Network control (highest) |

Industrial protocols assign their own priorities. [Inference] PROFINET cyclic real-time frames are commonly sent with PCP 6, and many devices send them as priority-tagged frames with VID 0. Verify the exact values in the device documentation and the PROFINET specification for the relevant conformance class. EtherNet/IP typically relies on **DSCP** at Layer 3 and may also set PCP, depending on the device. The mapping from PCP to switch queues is **vendor-specific** and should be checked on every switch in the path.

### VLAN-Aware Bridge Processing

#### Port VLAN Configuration Model

IEEE 802.1Q describes each bridge port with a small set of attributes:

| Attribute | Purpose |
| --- | --- |
| PVID | VLAN assigned to untagged and priority-tagged frames received on the port |
| Member set | VLANs for which the port may receive and transmit frames |
| Untagged set | VLANs whose frames leave this port without a tag |
| Acceptable frame types | Admit all frames, or admit only tagged frames |
| Ingress filtering | Enable or disable discard of frames whose VID is not in the member set |

Common port types are special cases of this model:

| Port type | PVID | Member set | Untagged set |
| --- | --- | --- | --- |
| Access (VLAN 20) | 20 | {20} | {20} |
| Trunk (native VLAN 99) | 99 | e.g. {10, 20, 30, 99} | {99} |
| Trunk with tagged native VLAN | any | e.g. {10, 20, 30} | empty |
| Hybrid | per port | per port | any subset of the member set |

#### Processing Steps

1. **Classification**: if the frame is untagged or priority-tagged (VID 0), assign the port's PVID. Otherwise use the VID in the tag.
2. **Ingress filtering**: if enabled and the VID is not in the port's member set, discard the frame.
3. **Learning**: record (VID, source MAC) against the ingress port. In Independent VLAN Learning (IVL), each VLAN has its own MAC table, so the same MAC address can exist in different VLANs.
4. **Forwarding**: look up (VID, destination MAC). Unknown unicast, broadcast, and multicast are flooded only to ports that are members of that VLAN and in the spanning tree forwarding state.
5. **Egress tagging**: on each egress port, send the frame untagged if the VID is in the port's untagged set, otherwise send it tagged.

```mermaid
flowchart TD
    A["Frame received on port"] --> B{"Frame tagged with VID 1 to 4094?"}
    B -- No --> C["Classify as port PVID"]
    B -- Yes --> D["Classify as VID in tag"]
    C --> E{"Ingress filtering on and VID in port member set?"}
    D --> E
    E -- No --> X["Discard frame"]
    E -- Yes --> F["Learn: VID, source MAC, ingress port"]
    F --> G{"Destination known in VID table?"}
    G -- Yes --> H["Select single egress port"]
    G -- No --> I["Flood to all other member ports of VID in forwarding state"]
    H --> J{"VID in egress port untagged set?"}
    I --> J
    J -- Yes --> K["Transmit without tag"]
    J -- No --> L["Transmit with 802.1Q tag"]
```

#### Python Model of VLAN Classification and Egress Tagging

The following program implements the tag construction and parsing, plus the classification, ingress filtering, and egress tagging described above. It uses only the standard library.

**Example**

```python
import struct
from dataclasses import dataclass

TPID_CTAG = 0x8100
TPID_STAG = 0x88A8


def build_tci(pcp: int, dei: int, vid: int) -> int:
    if not 0 <= pcp <= 7:
        raise ValueError("PCP must be 0..7")
    if dei not in (0, 1):
        raise ValueError("DEI must be 0 or 1")
    if not 0 <= vid <= 4095:
        raise ValueError("VID must be 0..4095")
    return (pcp \<\< 13) | (dei << 12) | vid


def parse_tci(tci: int):
    return (tci \>\> 13) & 0x7, (tci >> 12) & 0x1, tci & 0x0FFF


def mac_bytes(mac: str) -> bytes:
    return bytes(int(x, 16) for x in mac.split(":"))


def tag_frame(frame: bytes, pcp: int, vid: int, dei: int = 0,
              tpid: int = TPID_CTAG) -> bytes:
    """Insert an 802.1Q tag after the source MAC (frame has no FCS)."""
    tag = struct.pack("!HH", tpid, build_tci(pcp, dei, vid))
    return frame[:12] + tag + frame[12:]


def untag_frame(frame: bytes):
    """Return (untagged_frame, (pcp, dei, vid)) or (frame, None)."""
    (tpid,) = struct.unpack_from("!H", frame, 12)
    if tpid not in (TPID_CTAG, TPID_STAG):
        return frame, None
    (tci,) = struct.unpack_from("!H", frame, 14)
    return frame[:12] + frame[16:], parse_tci(tci)


# ---- Tag insertion and removal ----
untagged = (mac_bytes("02:00:00:00:00:02") + mac_bytes("02:00:00:00:00:01")
            + struct.pack("!H", 0x0800) + bytes(46))
tagged = tag_frame(untagged, pcp=5, vid=100)
restored, fields = untag_frame(tagged)
pcp, dei, vid = fields

print(f"Untagged length : {len(untagged)} bytes (without FCS)")
print(f"Tagged length   : {len(tagged)} bytes (without FCS)")
print(f"Tag bytes       : {tagged[12:16].hex()}")
print(f"TCI             : 0x{build_tci(pcp, dei, vid):04x}  PCP={pcp} DEI={dei} VID={vid}")
print(f"Round trip OK   : {restored == untagged}")
print()


# ---- VLAN-aware bridge model ----
@dataclass
class Port:
    name: str
    pvid: int
    members: set
    untagged: set
    ingress_filtering: bool = True


PORTS = {
    "P1": Port("P1", 10, {10}, {10}),               # access, VLAN 10
    "P2": Port("P2", 20, {20}, {20}),               # access, VLAN 20
    "P3": Port("P3", 99, {10, 20, 99}, {99}),       # trunk, native VLAN 99
}


def process(ingress: str, vid_in):
    """vid_in is None for untagged, or the VID value in the tag."""
    port = PORTS[ingress]
    vid = port.pvid if vid_in in (None, 0) else vid_in
    if port.ingress_filtering and vid not in port.members:
        return vid, "DROP (ingress filter)"
    out = []
    for name, p in PORTS.items():
        if name == ingress or vid not in p.members:
            continue
        mode = "untagged" if vid in p.untagged else "tagged"
        out.append(f"{name}:{mode}")
    return vid, ", ".join(out) if out else "no egress ports"


cases = [
    ("P1", None, "untagged"),
    ("P3", 20,   "tagged VID 20"),
    ("P3", 30,   "tagged VID 30"),
    ("P1", 20,   "tagged VID 20"),
    ("P3", None, "untagged"),
    ("P2", 0,    "priority-tagged VID 0"),
]
for ingress, vid_in, label in cases:
    vid, result = process(ingress, vid_in)
    print(f"{ingress}  {label:<22} VLAN {vid:>3}  {result}")
```

**Output**



```
Untagged length : 60 bytes (without FCS)
Tagged length   : 64 bytes (without FCS)
Tag bytes       : 8100a064
TCI             : 0xa064  PCP=5 DEI=0 VID=100
Round trip OK   : True

P1  untagged               VLAN  10  P3:tagged
P3  tagged VID 20          VLAN  20  P2:untagged
P3  tagged VID 30          VLAN  30  DROP (ingress filter)
P1  tagged VID 20          VLAN  20  DROP (ingress filter)
P3  untagged               VLAN  99  no egress ports
P2  priority-tagged VID 0  VLAN  20  P3:tagged
```

The program shows four behaviors. Untagged frames take the port PVID. Frames carrying a VID outside the port's member set are dropped by ingress filtering. Frames leave a member port untagged only if the VID is in its untagged set. Priority-tagged frames (VID 0) are classified to the PVID.

### Access, Trunk, and Hybrid Ports

#### Access Ports

An access port belongs to **one** VLAN. It:

- Accepts untagged frames and classifies them to the access VLAN.
- Sends frames of the access VLAN untagged.
- Normally discards tagged frames with a different VID (behavior varies, some platforms accept frames tagged with the access VID or priority-tagged frames).

Controllers, drives, I/O modules, HMIs, and cameras generally connect to access ports.

[Inference] Devices that send priority-tagged frames (VID 0) may require the switch port to **accept priority-tagged frames**. Some PROFINET devices behave this way. If a port or a security feature drops them, cyclic traffic can fail while untagged traffic still works. Check the device and switch documentation.

#### Trunk Ports

A trunk carries multiple VLANs between switches, or between a switch and a router, a firewall, a hypervisor, or a tag-capable server. Properties:

- Frames are sent **tagged**, except those of the native VLAN, which are untagged by default.
- The **allowed VLAN list** restricts which VLANs may use the link.
- Both ends must agree on the native VLAN and on which VLANs are tagged.

```mermaid
flowchart LR
    PLC["PLC<br/>access VLAN 20"] --- SW1["Cell Switch 1"]
    IO["Remote I/O<br/>access VLAN 20"] --- SW1
    HMI["HMI<br/>access VLAN 40"] --- SW1
    SW1 === |"Trunk: VLANs 10, 20, 40<br/>native VLAN 999"| SW2["Distribution<br/>Layer 3 switch"]
    SW2 === |"Trunk: VLANs 10, 20, 40"| FW["Plant firewall<br/>inter-VLAN policy"]
    SW2 --- MGMT["Engineering<br/>access VLAN 10"]
```

#### Hybrid Ports

A hybrid port, common in non-Cisco switches, has a separate tagged and untagged membership per VLAN. For example, a single port might carry VLAN 20 untagged for a PLC, plus VLAN 10 tagged for a management agent on the same device. Not every field device supports tagged traffic, so verify capability first.

#### Native VLAN and PVID

The **native VLAN** of a trunk is the VLAN whose frames are sent untagged and to which received untagged frames are assigned. A mismatch between the two ends of a trunk causes traffic to leak between VLANs or be dropped, and most vendors log a warning (Cisco switches report a native VLAN mismatch through CDP and spanning tree messages).

Best practices:

- Use a **dedicated, unused VLAN** (for example 999) as the native VLAN on all trunks.
- Consider **tagging the native VLAN** (platform option) so that no untagged data frames traverse trunks.
- Do not use VLAN 1 for production traffic, and do not use it as the native VLAN.

### Inter-VLAN Communication

Devices in different VLANs normally sit in different IP subnets and communicate through a Layer 3 device.

| Method | Description | Industrial considerations |
| --- | --- | --- |
| Router-on-a-stick | One trunk to a router with a sub-interface per VLAN | Simple, limited by one link's bandwidth |
| Layer 3 switch with SVIs | Switch routes between its VLAN interfaces in hardware | Most common at the distribution layer |
| Firewall between VLANs | Routing plus stateful inspection | Used at zone boundaries (IEC 62443 conduits) |
| Routed access | Layer 3 down to the access switch | Reduces the Layer 2 footprint |

Considerations for control traffic:

- **Layer 2-only protocols do not cross VLANs.** PROFINET RT uses its own EtherType (`0x8892`) and is not routable, so a PROFINET controller and its IO devices must share a VLAN. PROFINET DCP discovery (multicast) is also confined to a VLAN.
- **EtherNet/IP** explicit messaging uses TCP/UDP and can be routed. Implicit I/O (UDP multicast) can be routed if multicast routing is configured, but device default multicast TTL values are often 1 and must be raised for routed paths. Verify the device setting.
- **Latency and jitter** increase when cyclic I/O traffic is routed through a firewall or a Layer 3 switch. Keep controller-to-I/O traffic inside one VLAN when possible.
- **Addressing**: Plan one IP subnet per VLAN, and document gateway addresses.

### Spanning Tree and VLANs

| Protocol | Behavior with VLANs |
| --- | --- |
| STP/RSTP (802.1D) | One spanning tree for all VLANs (Common Spanning Tree). All VLANs share the same blocked ports. |
| PVST+ / Rapid PVST+ (Cisco) | One spanning tree instance per VLAN, which allows load balancing |
| MSTP (802.1s) | Groups of VLANs mapped to a small number of instances (MSTI) |
| MRP, DLR, and vendor ring protocols | Ring-specific redundancy mechanisms that operate with defined VLAN handling. Verify the ring protocol's rules for VLAN tagging and the ring ports on each product. |

Spanning tree BPDUs use link-local reserved addresses (`01:80:C2:00:00:00` for STP/RSTP/MSTP) and are sent untagged (in the CST case), which is why the native VLAN setting influences spanning tree on some platforms. Behavior of per-VLAN protocols (PVST+) on non-Cisco devices is **vendor-specific**.

### VLAN Registration Protocols

| Protocol | Standard | Function | Industrial note |
| --- | --- | --- | --- |
| MVRP | IEEE 802.1ak (now in 802.1Q) | Propagates VLAN membership between bridges | Rarely used in plants, adds a dynamic element that can enlarge VLAN scope unexpectedly |
| GVRP | IEEE 802.1Q-2005 (obsolete) | Predecessor of MVRP | Legacy only |
| VTP | Cisco proprietary | Propagates the VLAN database across trunks | A switch with a higher revision number can overwrite the VLAN database of an entire domain. Many designs use VTP transparent or off mode. |

Static VLAN configuration is generally preferred in automation networks for predictability.

### Q-in-Q (IEEE 802.1ad)

Q-in-Q **stacks** two tags so that a provider can carry a customer's VLANs transparently over one service VLAN.

| Element | Meaning |
| --- | --- |
| C-tag | Customer VLAN tag, TPID `0x8100` |
| S-tag | Service (provider) VLAN tag, TPID `0x88A8` |

```mermaid
flowchart LR
    A["Dest MAC"] --> B["Src MAC"]
    B --> C["S-tag<br/>TPID 0x88A8<br/>S-VID"]
    C --> D["C-tag<br/>TPID 0x8100<br/>C-VID"]
    D --> E["EtherType"]
    E --> F["Payload"]
    F --> G["FCS"]
```

Uses in industrial settings include a machine builder delivering a machine with its own internal VLANs through a plant network that tunnels them, and multi-tenant production sites. The extra tag increases the maximum frame size to 1526 bytes, so every device in the path must support the larger MTU. Q-in-Q behavior (tunnel ports, TPID configuration, Layer 2 protocol tunneling) is **vendor-specific**.

### VLANs and Time-Sensitive Networking

In TSN, the 802.1Q VLAN tag carries the priority that selects the egress queue and gate in the **time-aware shaper (IEEE 802.1Qbv)**. Stream identification and reservation functions use VID and PCP values in the configuration. [Inference] In a TSN deployment, VLAN planning (VID assignment and PCP-to-queue mapping) is therefore part of the real-time configuration, and the network configuration entity must agree with the end devices on tagging.

### Industrial VLAN Design

#### Segmentation Principles

- Group devices by **function and trust level**, not only by location.
- Use the **zones and conduits** model from IEC 62443: each zone maps to one or more VLANs, and conduits are controlled by routers or firewalls.
- Keep **real-time controller-to-I/O communication** inside one VLAN (Layer 2).
- Isolate **safety** and **motion** networks if the architecture requires it, per the vendor's reference design.
- Place **management** interfaces in a dedicated management VLAN.
- Keep **wireless**, **guest or vendor remote access**, and **IT systems** in separate VLANs.

#### Illustrative VLAN Plan

The VIDs and names below are an illustrative example, not a standard.

| VID | Name | Contents | Notes |
| --- | --- | --- | --- |
| 10 | MGMT | Switch, firewall, and UPS management | Restricted access, ACLs |
| 20 | CELL1-IO | Cell 1 PLC and remote I/O | Layer 2 only, no routing for RT traffic |
| 21 | CELL2-IO | Cell 2 PLC and remote I/O | Same pattern per cell |
| 30 | MOTION | Drives and servo controllers | Isolated for jitter control |
| 40 | HMI-SCADA | HMIs, SCADA servers, historians | Routed to IT through a firewall |
| 50 | VISION | Cameras and image processing | High bandwidth, isolated |
| 60 | WLAN | Access points and mobile clients | Treated as less trusted |
| 90 | DMZ | Data exchange with the enterprise network | Firewall-controlled |
| 999 | NATIVE | Native VLAN on trunks, no devices | Unused |
| 998 | PARKING | Unused ports, shut down | No routing, no SVI |

#### Design Rules

1. Keep the **number of VLANs per access switch** small, and allow only needed VLANs on each trunk (**VLAN pruning**).
2. Use **consistent VID numbering** across the plant so that documentation and troubleshooting are straightforward.
3. Assign **one IP subnet per VLAN**, and size subnets for growth.
4. Place **unused ports** in an isolated VLAN and administratively shut them down.
5. Plan **IGMP snooping and a querier per VLAN** where multicast I/O is used, since multicast is scoped by VLAN.
6. Document each **trunk** (allowed VLANs, native VLAN, tagged or untagged).
7. Account for **MTU** (1522 bytes for tagged frames, 1526 for Q-in-Q) on all links.

### Configuration Examples

**Example** (Cisco IOS or IOS-XE style syntax, which varies by platform)



```
! Create VLANs
vlan 10
 name MGMT
vlan 20
 name CELL1-IO
vlan 40
 name HMI-SCADA
vlan 999
 name NATIVE

! Access port for a PLC
interface GigabitEthernet1/0/5
 description PLC-01
 switchport mode access
 switchport access vlan 20
 spanning-tree portfast

! Trunk to the distribution switch
interface GigabitEthernet1/0/48
 description Trunk to DIST-01
 switchport trunk encapsulation dot1q
 switchport mode trunk
 switchport trunk native vlan 999
 switchport trunk allowed vlan 10,20,40
 switchport nonegotiate

! Tag the native VLAN on all trunks (global, platform-dependent)
vlan dot1q tag native

! Layer 3 interface (SVI) on the distribution switch
ip routing
interface Vlan20
 description CELL1-IO gateway
 ip address 192.168.20.1 255.255.255.0

! Router-on-a-stick sub-interface (router)
interface GigabitEthernet0/0.40
 encapsulation dot1Q 40
 ip address 192.168.40.1 255.255.255.0

! Verification
show vlan brief
show interfaces trunk
show interfaces GigabitEthernet1/0/48 switchport
show mac address-table vlan 20
show spanning-tree vlan 20
```

**Example** (Linux VLAN sub-interface on a host)



```
# Create a tagged sub-interface for VLAN 100
ip link add link eth0 name eth0.100 type vlan id 100
ip addr add 192.168.100.10/24 dev eth0.100
ip link set eth0.100 up

# Inspect VLAN details
ip -d link show eth0.100

# Map outgoing socket priority 0 to PCP 5 on this sub-interface
ip link set eth0.100 type vlan egress-qos-map 0:5

# Remove
ip link del eth0.100
```

**Example** (Linux VLAN-aware bridge)



```
ip link add br0 type bridge vlan_filtering 1
ip link set eth1 master br0
ip link set eth2 master br0
ip link set br0 up

# eth1 is an access port in VLAN 10 (PVID, untagged)
bridge vlan del dev eth1 vid 1
bridge vlan add dev eth1 vid 10 pvid untagged

# eth2 is a trunk carrying VLANs 10 and 20 tagged
bridge vlan del dev eth2 vid 1
bridge vlan add dev eth2 vid 10
bridge vlan add dev eth2 vid 20

# Show membership
bridge vlan show
```

**Key Points**

- Linux **VLAN offload** on NICs may strip the tag before a packet capture sees it. Disable with `ethtool -K eth0 rxvlan off` when you need to see tags in a capture. Support depends on the driver.
- The Linux bridge `vlan_filtering` option and available `bridge vlan` flags depend on kernel and iproute2 versions.
- Industrial managed switches from different vendors use different terminology (for example "tagged/untagged membership", "hybrid", "trunk", "general"). Map them to the PVID, member set, and untagged set model before configuring.

### Capturing and Analyzing Tagged Traffic



```
# tcpdump
sudo tcpdump -i eth0 -e -nn vlan
sudo tcpdump -i eth0 -e -nn vlan 100
sudo tcpdump -i eth0 -e -nn 'ether[12:2] == 0x8100'

# Wireshark display filters
vlan
vlan.id == 100
vlan.priority == 5
vlan.id == 0
eth.type == 0x8100
```

Capture on the right point of the path: the capture point must see the tag. A capture taken on an access port, or on a host with VLAN offload, may not show tags. A SPAN or mirror session may or may not preserve tags (platform setting). Checks on a capture:

1. TPID is `0x8100` (or `0x88A8` for an outer provider tag).
2. The VID matches the planned VLAN.
3. The PCP value matches the intended priority.
4. The frame length does not exceed 1522 bytes for a single-tagged frame.
5. On trunk links, untagged frames belong to the native VLAN only.

### Security Considerations

| Attack or risk | Mechanism | Mitigation |
| --- | --- | --- |
| Switch spoofing | A host negotiates a trunk (for example via Cisco DTP) and receives all VLANs | Set access ports explicitly with `switchport mode access`, disable dynamic negotiation (`nonegotiate`) |
| Double tagging (VLAN hopping) | An attacker on the native VLAN sends a frame with two tags. The first switch strips the outer tag (native VLAN), and the next switch forwards the frame in the inner VLAN | Use an unused native VLAN, tag the native VLAN, never place hosts in the trunk native VLAN |
| Trunk allowed-list too broad | Unneeded VLANs reachable across the network | Prune allowed VLANs on every trunk |
| Unused ports | Rogue devices plugged into an open port | Shut down unused ports, place them in an isolated VLAN, apply port security or 802.1X |
| VTP/MVRP injection | A rogue switch advertises VLAN changes | Use VTP transparent or off mode, authentication, disable dynamic registration |
| MAC flooding | Table exhaustion floods traffic within the VLAN | Port security, MAC limits, storm control |
| Inter-VLAN routing bypass | Over-permissive routing or ACLs | Firewall policy per zone, deny by default |
| Management VLAN exposure | Management reachable from the OT or IT network | Dedicated management VLAN, ACLs, out-of-band access |

A VLAN separates broadcast domains but does not authenticate devices or encrypt traffic. For IEC 62443 conformance, combine VLAN segmentation with access control, firewalls, authentication (802.1X or MAC-based policy), and monitoring.

### Troubleshooting

| Symptom | Likely cause | Diagnostic action |
| --- | --- | --- |
| Two devices on the same switch cannot communicate | Different VLANs or wrong access VLAN on a port | `show vlan brief`, check the port's VLAN assignment |
| Devices on different switches cannot communicate | VLAN missing from the trunk's allowed list or from the remote switch's VLAN database | `show interfaces trunk`, compare allowed and active VLANs |
| Native VLAN mismatch warnings | Trunk ends configured with different native VLANs | Align native VLANs and tagging policy on both ends |
| One direction works, the other does not | Asymmetric tagged/untagged membership, or ingress filtering drop | Compare member and untagged sets, check the PVID |
| PROFINET device not found or its cyclic traffic fails | Controller and device in different VLANs, or port drops priority-tagged frames | Put them in one VLAN, accept priority-tagged frames |
| Large frames dropped on a trunk | MTU or maximum frame size does not allow the 4-byte tag | Enable baby giant support (1522 bytes), or Q-in-Q (1526 bytes) |
| Hosts in different VLANs cannot reach each other | Missing SVI, routing disabled, wrong default gateway, or firewall policy | Check Layer 3 interface status, routing table, ACLs |
| Network-wide outage after adding a switch | VTP database overwrite or spanning tree root change | Check VTP mode and revision, spanning tree root |
| Tags not visible in capture | NIC VLAN offload or a capture on an access port | Disable offload, capture on a trunk or a mirror port that preserves tags |
| QoS not working | PCP not trusted, remarked, or mapped to the same queue | Check the trust setting, the PCP-to-queue map, and the egress queue statistics |
| Intermittent loss on a trunk | Spanning tree per-VLAN inconsistencies or errors on the link | Check spanning tree state per VLAN and the CRC and error counters |

### Best Practices

- Keep VLAN IDs, names, and purposes **documented** in one plan.
- Use **static VLAN configuration** and disable dynamic trunking and registration on industrial networks.
- Set a **dedicated unused native VLAN** on all trunks and tag it where possible.
- **Prune** trunks to the VLANs actually required.
- Keep real-time controller-to-I/O traffic **within one VLAN**.
- **Verify device tagging capability** (tagged, priority-tagged, untagged) before choosing the port type.
- Set the **maximum frame size** to carry tagged frames on every device in the path.
- Define a **consistent PCP and DSCP policy** end to end, and check queue mapping on every switch.
- Place **unused ports** in an isolated VLAN and disable them.
- Test **failover and redundancy behavior** (rings, spanning tree) per VLAN.
- Treat VLANs as **one layer** of defense and combine them with firewalls, authentication, and monitoring.

**Conclusion**

VLANs divide a physical switched network into logical broadcast domains, and IEEE 802.1Q provides the tag format and the bridge rules that make this work across multiple switches. The 4-byte tag carries a 12-bit VID for segmentation and a 3-bit PCP for priority. Port configuration (PVID, member set, and untagged set) determines how frames are classified, filtered, and tagged. In industrial networks, VLANs enable zone-based segmentation, limit broadcast and multicast scope, and carry priority information for real-time traffic. Reliable operation depends on consistent trunk configuration, a deliberate native VLAN policy, awareness of Layer 2-only protocols that cannot cross VLANs, correct MTU settings, and security hardening against VLAN hopping and dynamic negotiation.

**Related Topics**

- Inter-VLAN routing with Layer 3 switches and SVIs
- Rapid Spanning Tree Protocol, MSTP, and per-VLAN spanning tree
- IGMP snooping and querier operation per VLAN
- Q-in-Q (IEEE 802.1ad) and provider bridging
- QoS: PCP, DSCP mapping, queue scheduling, and trust boundaries
- Private VLANs and port isolation
- IEC 62443 zones and conduits and network segmentation design
- 802.1X port authentication and dynamic VLAN assignment
- PROFINET VLAN and priority handling, and EtherNet/IP network design
- TSN stream identification, 802.1Qbv scheduling, and VLAN usage
- MVRP and dynamic VLAN registration
- Link aggregation (IEEE 802.1AX) with trunk ports
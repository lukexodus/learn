## Priority Code Point and 802.1p Class of Service

### Overview

The **Priority Code Point (PCP)** is a 3-bit field in the IEEE 802.1Q VLAN tag. It lets an Ethernet frame carry a Layer 2 priority value, which switches use to classify, queue, and schedule the frame. **IEEE 802.1p** was originally a separate amendment defining this priority mechanism. It has since been merged into IEEE 802.1D and IEEE 802.1Q, so "802.1p" is now mostly an informal name for the PCP field and the behavior built around it. **Class of Service (CoS)** is the common vendor term for the PCP value used as a QoS marker.

In industrial networks, PCP separates deterministic control traffic (cyclic I/O, motion, safety, time synchronization) from best-effort traffic (engineering, diagnostics, IT, video). It is the base mechanism on which Time-Sensitive Networking (TSN) schedulers such as IEEE 802.1Qbv build.

**Key Points**

- PCP is 3 bits wide, giving $2^3 = 8$ priority levels (0–7).
- PCP exists only inside a VLAN tag, so untagged frames carry no Layer 2 priority.
- PCP is hop-by-hop. Each switch maps PCP to an internal traffic class and queue according to local configuration.
- PCP is a marking, not a guarantee. Latency and loss behavior depend on queue configuration, scheduling, and link load.
- The default priority ordering has one quirk: PCP 1 (Background) is lower than PCP 0 (Best Effort).

### The 802.1Q Tag and the TCI Field

An 802.1Q tag adds 4 bytes to the Ethernet header, between the source MAC address and the original EtherType or length field.

| Field | Size | Description |
| --- | --- | --- |
| TPID (Tag Protocol Identifier) | 16 bits | `0x8100` for a C-tag (customer VLAN tag). `0x88A8` identifies an S-tag (802.1ad provider tag). |
| PCP | 3 bits | Priority Code Point, values 0–7 |
| DEI (Drop Eligible Indicator) | 1 bit | Marks frames that may be dropped first under congestion (formerly CFI) |
| VID (VLAN Identifier) | 12 bits | VLAN ID 0–4095. 0 means priority-tagged only, 4095 is reserved. |

The PCP, DEI, and VID fields together form the 16-bit **Tag Control Information (TCI)**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="Arial, Helvetica, sans-serif">
<title>IEEE 802.1Q Tagged Frame and TCI Layout (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#000000">IEEE 802.1Q Tagged Frame and TCI Layout (svg_diagram)</text>
<rect x="20" y="50" width="90" height="46" fill="#e3f2fd" stroke="#1565c0" />
<text x="65" y="70" text-anchor="middle" font-size="12" fill="#000000">Dest MAC</text>
<text x="65" y="86" text-anchor="middle" font-size="11" fill="#000000">6 B</text>
<rect x="110" y="50" width="90" height="46" fill="#e3f2fd" stroke="#1565c0" />
<text x="155" y="70" text-anchor="middle" font-size="12" fill="#000000">Src MAC</text>
<text x="155" y="86" text-anchor="middle" font-size="11" fill="#000000">6 B</text>
<rect x="200" y="50" width="90" height="46" fill="#fff3e0" stroke="#e65100" />
<text x="245" y="70" text-anchor="middle" font-size="12" fill="#000000">TPID 0x8100</text>
<text x="245" y="86" text-anchor="middle" font-size="11" fill="#000000">2 B</text>
<rect x="290" y="50" width="90" height="46" fill="#fff3e0" stroke="#e65100" />
<text x="335" y="70" text-anchor="middle" font-size="12" fill="#000000">TCI</text>
<text x="335" y="86" text-anchor="middle" font-size="11" fill="#000000">2 B</text>
<rect x="380" y="50" width="110" height="46" fill="#e3f2fd" stroke="#1565c0" />
<text x="435" y="70" text-anchor="middle" font-size="12" fill="#000000">EtherType</text>
<text x="435" y="86" text-anchor="middle" font-size="11" fill="#000000">2 B</text>
<rect x="490" y="50" width="170" height="46" fill="#e8f5e9" stroke="#2e7d32" />
<text x="575" y="70" text-anchor="middle" font-size="12" fill="#000000">Payload</text>
<text x="575" y="86" text-anchor="middle" font-size="11" fill="#000000">42/46 to 1500 B</text>
<rect x="660" y="50" width="80" height="46" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="700" y="70" text-anchor="middle" font-size="12" fill="#000000">FCS</text>
<text x="700" y="86" text-anchor="middle" font-size="11" fill="#000000">4 B</text>
<line x1="335" y1="96" x2="335" y2="140" stroke="#e65100" stroke-dasharray="4,3" />
<line x1="245" y1="96" x2="60" y2="140" stroke="#e65100" stroke-dasharray="4,3" />

<text x="380" y="132" text-anchor="middle" font-size="13" font-weight="bold" fill="`#000000`">TCI (16 bits) expanded</text>

<rect x="60" y="150" width="150" height="56" fill="#ffcdd2" stroke="#b71c1c" />
<text x="135" y="174" text-anchor="middle" font-size="13" font-weight="bold" fill="#000000">PCP</text>
<text x="135" y="193" text-anchor="middle" font-size="11" fill="#000000">3 bits (bits 15-13)</text>
<rect x="210" y="150" width="70" height="56" fill="#ffe0b2" stroke="#e65100" />
<text x="245" y="174" text-anchor="middle" font-size="13" font-weight="bold" fill="#000000">DEI</text>
<text x="245" y="193" text-anchor="middle" font-size="11" fill="#000000">1 bit (bit 12)</text>
<rect x="280" y="150" width="420" height="56" fill="#bbdefb" stroke="#0d47a1" />
<text x="490" y="174" text-anchor="middle" font-size="13" font-weight="bold" fill="#000000">VID</text>
<text x="490" y="193" text-anchor="middle" font-size="11" fill="#000000">12 bits (bits 11-0)</text>

<text x="380" y="240" text-anchor="middle" font-size="12" fill="`#000000`">Tagged frame grows by 4 bytes: maximum untagged frame 1518 B, tagged 1522 B (IEEE 802.3ac)</text>

<text x="380" y="262" text-anchor="middle" font-size="12" fill="`#000000`">FCS is recomputed whenever a tag is inserted, removed, or modified</text>

</svg>

### PCP Values and Recommended Traffic Types

IEEE 802.1Q (informative annex on traffic type to priority mapping) recommends the following traffic types. The vendor labels in the last column are typical, not standardized.

| PCP | Acronym | Traffic Type | Typical Vendor Label |
| --- | --- | --- | --- |
| 1 | BK | Background | Lowest priority bulk transfers |
| 0 | BE | Best Effort (default) | Default / untagged equivalent |
| 2 | EE | Excellent Effort | Business-important data |
| 3 | CA | Critical Applications | Signaling, call control |
| 4 | VI | Video (< 100 ms latency and jitter) | Streaming video |
| 5 | VO | Voice (< 10 ms latency and jitter) | Real-time voice |
| 6 | IC | Internetwork Control | Routing / control protocols |
| 7 | NC | Network Control | Highest priority, network management |

**Key Points**

- PCP 0 is the default priority for untagged frames, but PCP 1 is *lower* than PCP 0. This historical ordering exists so that traffic can be explicitly marked as "less than best effort."
- Many vendors and industrial profiles treat the numeric order 0 < 1 < 2 < … < 7 as the effective priority. Check platform documentation to confirm how PCP 1 is queued.

### Priority Tagged Frames, Untagged Frames, and Default Priority

- **VLAN-tagged frame:** carries both a VID and a PCP.
- **Priority-tagged frame:** carries a tag with VID = 0. It conveys only priority and belongs to the port's native/untagged VLAN. Some industrial end devices use this to request QoS without joining a specific VLAN.
- **Untagged frame:** carries no PCP. On ingress the switch assigns it the **port default priority**, which is 0 unless configured otherwise.

This distinction matters on access ports. A frame arriving untagged from a PLC or drive cannot carry a PCP. The switch must classify it from the ingress port, from a MAC/IP/port ACL, or from the DSCP in the IP header, and then assign an internal priority.

### Priority Regeneration and Traffic Class Mapping

The standard defines a two-stage mapping inside a bridge:

1. **Priority regeneration (ingress):** the received PCP can be remapped to a different priority through a per-port *priority regeneration table*. The default is identity (0→0 … 7→7).
2. **Traffic class mapping (queue selection):** the priority is mapped to a **traffic class**, which corresponds to an egress queue. The mapping depends on the number of queues the port supports.

The recommended default mapping for common queue counts (listed by PCP 0 through 7, giving the traffic class index, where a higher class means higher priority) is:

| Traffic classes available | PCP 0 | PCP 1 | PCP 2 | PCP 3 | PCP 4 | PCP 5 | PCP 6 | PCP 7 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 2 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 |
| 3 | 0 | 0 | 0 | 0 | 1 | 1 | 2 | 2 |
| 4 | 0 | 0 | 1 | 1 | 2 | 2 | 3 | 3 |
| 8 | 1 | 0 | 2 | 3 | 4 | 5 | 6 | 7 |

Mappings for 5, 6, and 7 classes exist in the standard. Confirm them against the edition you implement, since defaults can differ between editions. Vendors may also allow arbitrary custom mappings.

**Key Points**

- With 8 queues, PCP 1 maps to a lower traffic class than PCP 0, preserving the "Background < Best Effort" ordering.
- Industrial switches often expose only 4 queues. Plan your PCP assignments so that critical classes do not collapse into the same queue.

### Classification, Marking, and Trust Boundaries

QoS in a switched network follows a pipeline: **classify → mark → queue → schedule → shape/police**.

```mermaid
flowchart LR
    A[Frame arrives at ingress port] --> B{Tagged frame?}
    B -- Yes --> C{Port trust CoS?}
    B -- No --> D[Classify by port, ACL, MAC, or DSCP]
    C -- Yes --> E[Use received PCP]
    C -- No --> D
    D --> F[Assign internal priority]
    E --> G[Priority regeneration table]
    F --> G
    G --> H[Map to traffic class and egress queue]
    H --> I{Scheduler}
    I --> J[Strict priority queue]
    I --> K[Weighted queues: WRR / DWRR]
    I --> L[Time-aware gates: 802.1Qbv]
    J --> M[Egress: tag rewritten or stripped]
    K --> M
    L --> M
```

**Trust boundary.** A port is *trusted* when the switch accepts the PCP in received frames, and *untrusted* when the switch overrides or ignores it. In industrial cells:

- **Trusted:** inter-switch trunks and uplinks between managed infrastructure switches, and ports facing controllers known to tag correctly.
- **Untrusted or re-marked:** ports facing unmanaged devices, engineering laptops, vendor remote access, or any endpoint that could mark traffic at PCP 7 and starve control traffic.

### Mapping Between Layer 2 CoS and Layer 3 DSCP

PCP exists only on tagged Layer 2 segments. When traffic crosses a router or a VLAN trunk boundary where tags are removed, QoS must be carried in the IP header as a **DSCP**. The 3-bit PCP aligns with the 3-bit *Class Selector* portion of DSCP:

$$\text{DSCP}_{CS} = \text{CoS} \times 8$$

| CoS (PCP) | Default DSCP (Class Selector) | Notes |
| --- | --- | --- |
| 0 | 0 (CS0) | Best effort |
| 1 | 8 (CS1) | Scavenger / background |
| 2 | 16 (CS2) | Operations / management |
| 3 | 24 (CS3) | Signaling / critical |
| 4 | 32 (CS4) | Real-time interactive / video |
| 5 | 40 (CS5), or 46 (EF) | Voice / time-sensitive |
| 6 | 48 (CS6) | Network control |
| 7 | 56 (CS7) | Network control |

Many Cisco-style platforms default to this CoS-to-DSCP map, but exact defaults vary by platform and software version.

### Queue Scheduling and Its Effect on Industrial Traffic

PCP only selects the queue. The **scheduler** determines how queues are served:

- **Strict Priority (SP):** a higher queue is always served first. This gives minimum latency to the top class but can starve lower classes under heavy load.
- **Weighted Round Robin (WRR) / Deficit WRR (DWRR):** each queue gets a share of bandwidth proportional to its weight $w_i$:

$$B_i = R \cdot \frac{w_i}{\sum_j w_j}$$

where $R$ is the link rate and $B_i$ is the guaranteed minimum bandwidth for queue $i$ when all queues are backlogged.

- **Hybrid:** one or two strict-priority queues for time-critical classes and WRR for the rest.
- **Time-Aware Shaper (IEEE 802.1Qbv):** transmission gates open and close on a cyclic schedule per traffic class, which allows bounded, deterministic latency.

#### Worst-Case Blocking Delay (Non-Preemptive)

Ethernet transmission is non-preemptive by default. A high-priority frame can wait for one maximum-size lower-priority frame that has already started transmitting. The serialization time for a frame of $L$ bytes on a link of rate $R$ bits/s, including 8 bytes of preamble/SFD and 12 bytes of inter-frame gap (20 bytes of overhead), is:

$$t_{ser} = \frac{(L + 20) \cdot 8}{R}$$

For a maximum tagged frame ($L = 1522$) at 100 Mbit/s:

$$t_{ser} = \frac{1542 \cdot 8}{100 \times 10^{6}} = 123.36\ \mu s$$

At 1 Gbit/s this is $12.336\ \mu s$ per hop.

For a path of $n$ hops, a rough worst-case blocking contribution is $n \cdot t_{ser}$, in addition to queuing behind other frames of the same or higher priority, store-and-forward delay, and switch fabric latency. For tight cycle times (for example 250 µs to 1 ms), this is why PCP alone may be insufficient. Frame preemption (IEEE 802.1Qbu / 802.3br) and scheduled traffic (802.1Qbv) are used to shrink the blocking term.

### Industrial Protocol Usage

| Protocol / Technology | PCP/CoS Relevance |
| --- | --- |
| **PROFINET RT / IRT** | RT frames use EtherType `0x8892` and are normally sent with a VLAN tag whose PCP is high (commonly 6 for cyclic RT data). Exact priorities for alarms and other frame classes are defined in the PROFINET specification (IEC 61158 / IEC 61784) and may differ by frame type. |
| **EtherNet/IP (CIP)** | ODVA's Quality of Service object lets a device set DSCP values per CIP traffic class (for example Urgent, Scheduled, High, Low, Explicit) and enable 802.1Q tagging. Many installations rely on DSCP-to-CoS mapping at the switch. |
| **Modbus TCP** | Uses IP/TCP with no native QoS marking. Marking is typically applied by the switch based on port, VLAN, or IP/TCP port 502. |
| **EtherCAT** | Operates at Layer 2 with its own frame processing and is usually isolated on a dedicated segment. PCP is generally not the mechanism for protecting it. |
| **TSN (IEEE 802.1Q family)** | PCP is the standard handle for mapping streams to traffic classes. 802.1Qbv gates, 802.1Qbu preemption, 802.1Qci policing, and 802.1CB redundancy all use priority/stream identification built on these fields. |
| **IEEE 1588 PTP / 802.1AS** | gPTP frames are link-local and are not forwarded by bridges, while PTP over UDP is marked with high DSCP/PCP in many profiles. Check the applicable profile (for example IEC 61850-9-3, IEC/IEEE 60802) for required marking. |

### Example Industrial PCP Assignment Plan

This table is a **design example**, not a normative standard. Align it with the vendor and protocol documentation for your devices.

| PCP | Traffic Class | Example Traffic | Suggested Scheduling |
| --- | --- | --- | --- |
| 7 | Network control | Reserved for infrastructure control | Strict priority, tightly policed |
| 6 | Time-critical cyclic | Cyclic I/O (for example PROFINET RT), motion control | Strict priority or scheduled gate |
| 5 | Alarms / isochronous-related | Alarms, high-priority events | Strict priority or high-weight DWRR |
| 4 | Soft real-time | Safety-related acyclic, interlocks | High-weight DWRR |
| 3 | Acyclic control | Explicit messaging, parameterization | Medium-weight DWRR |
| 2 | Supervisory | SCADA/HMI polling | Medium-weight DWRR |
| 1 | Background | Backups, firmware transfers | Low-weight DWRR |
| 0 | Best effort | General IT, diagnostics | Low-weight DWRR |

**Key Points**

- Keep the number of distinct priorities in use small and matched to the number of hardware queues.
- Reserve the highest priorities for traffic that is rate-limited by design (cyclic traffic with known size and period). Unbounded traffic at a high priority can starve everything else.
- Police ingress rates on high-priority classes to protect against misconfigured or compromised devices.

### Configuration Examples

#### Linux: Setting PCP on a VLAN Sub-Interface

Linux maps the socket/skb priority (`SO_PRIORITY`) to the 802.1p PCP through the VLAN device's egress QoS map.

```bash
# Create VLAN 100 on eth0 and map skb priority 5 -> PCP 6, priority 4 -> PCP 5
ip link add link eth0 name eth0.100 type vlan id 100 \
    egress-qos-map 5:6 4:5 \
    ingress-qos-map 6:5 5:4
ip link set eth0.100 up
ip addr add 192.168.100.10/24 dev eth0.100

# Verify mapping
ip -d link show eth0.100
```

An application selects the skb priority with `SO_PRIORITY`:

```python
import socket

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
# skb priority 5 -> mapped to PCP 6 by the egress-qos-map above
sock.setsockopt(socket.SOL_SOCKET, socket.SO_PRIORITY, 5)
sock.sendto(b"cyclic-data", ("192.168.100.20", 34964))
```

#### Python (Scapy): Crafting a Tagged Frame with a Specific PCP

```python
from scapy.all import Ether, Dot1Q, Raw, sendp

frame = (
    Ether(dst="01:0e:cf:00:00:00", src="00:11:22:33:44:55")
    / Dot1Q(prio=6, id=0, vlan=100, type=0x8892)   # prio = PCP, id = DEI
    / Raw(load=b"\x00" * 46)
)
sendp(frame, iface="eth0", verbose=False)
```

#### Generic Managed Switch (Cisco-style CLI Illustration)

Syntax differs significantly between platforms and software releases. Treat this as an illustration of the *intent* only.

```text
! Trunk to another switch: trust the received CoS
interface GigabitEthernet1/0/24
 switchport mode trunk
 trust cos            ! or: mls qos trust cos (older platforms)

! Access port to an unmanaged device: ignore its marking, assign CoS 2
interface GigabitEthernet1/0/5
 switchport mode access
 switchport access vlan 100
 ! platform-specific: set default CoS 2 or apply a policy-map that sets CoS 2

! Classify cyclic traffic by EtherType using a MAC ACL and set CoS 6
mac access-list extended ACL-PROFINET
 permit any any 0x8892
class-map match-all CM-PROFINET
 match access-group name ACL-PROFINET
policy-map PM-INGRESS
 class CM-PROFINET
  set cos 6
```

### Verification and Troubleshooting

#### Capturing and Reading PCP

```bash
# tcpdump: show link-level header including VLAN ID and priority
sudo tcpdump -nn -e -i eth0 vlan
```

**Output** (illustrative):

```text
12:00:00.000123 00:11:22:33:44:55 > 01:0e:cf:00:00:00, ethertype 802.1Q (0x8100), length 64: vlan 100, p 6, ethertype Unknown (0x8892), ...
```

In this output, `p 6` is the PCP value. In Wireshark, use the display filter `vlan.priority == 6` to isolate frames with PCP 6.

#### Common Problems

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| PCP always 0 at the receiver | The sending NIC/driver does not insert a tag, or an untrusted port rewrote PCP | Check the sender VLAN/priority settings and switch trust mode |
| Captures show no VLAN tag | NIC hardware offload strips the tag before capture | On Linux, disable VLAN RX offload with `ethtool -K eth0 rxvlan off` (behavior varies by driver) |
| PCP lost after a router | Tags are removed at the Layer 3 boundary | Mark and map DSCP end to end, and re-derive PCP at the next Layer 2 hop |
| High-priority traffic delayed despite PCP 6 | PCP 6 and lower classes share one queue because of the PCP-to-queue map | Review the traffic class mapping table and the queue count |
| Lower-priority traffic starved | Strict priority with unpoliced high-priority sources | Add ingress policing or shaping and switch to hybrid scheduling |
| Control frames on the native VLAN lose priority | Native VLAN frames are sent untagged on the trunk | Use tagged native VLAN or priority-tagged frames (VID 0) where supported |

### Related Mechanisms and Edge Cases

- **Q-in-Q (IEEE 802.1ad):** the provider S-tag also carries a PCP and DEI. The PCP is often copied from the customer C-tag. PCP encoding schemes such as 8P0D (eight priorities, no drop-eligible) and 7P1D (seven priorities, one with a drop-eligible variant) define how PCP and DEI combine.
- **DEI:** when set, the frame is the preferred candidate to be discarded during congestion. Not all industrial switches honor DEI.
- **Frame size impact:** adding a tag increases the frame by 4 bytes, so maximum frame size must be configured consistently (1522 bytes for tagged standard frames).
- **Security:** a malicious or faulty node can mark traffic with PCP 7 to gain unfair priority. Combine port trust policy, ingress policing, and 802.1Qci (per-stream filtering and policing) where available.
- **Behavior variability:** queue counts, default maps, trust defaults, scheduler options, and CLI syntax differ across vendors, models, and firmware versions. Always verify against the device documentation and test with captured traffic.

**Conclusion**

PCP is a compact but central QoS tool in switched industrial networks. A 3-bit marking in the 802.1Q tag selects the traffic class, and the traffic class selects an egress queue. Correct operation requires consistent classification at the network edge, deliberate trust boundaries, an appropriate PCP-to-queue mapping, sensible scheduling, and rate policing of high-priority classes. When cycle times are tight, PCP is combined with TSN mechanisms such as scheduled traffic and frame preemption.

**Related Topics**

- IEEE 802.1Q VLAN tagging and trunk/access port behavior
- IEEE 802.1ad (Q-in-Q) and PCP/DEI encoding
- DSCP, DiffServ per-hop behaviors, and CoS-to-DSCP mapping
- Queue scheduling algorithms: strict priority, WRR, DWRR, weighted fair queuing
- Traffic policing and shaping (token bucket, rate limiting)
- TSN: 802.1Qbv time-aware shaper, 802.1Qbu/802.3br frame preemption, 802.1Qci per-stream filtering
- IEC/IEEE 60802 TSN profile for industrial automation
- PROFINET RT/IRT traffic classes and EtherNet/IP QoS object configuration
- Network monitoring and latency measurement for QoS validation
## Multicast Domain Design


### Purpose and Scope

A multicast domain is the set of network segments, switches, routers, and end devices across which a given multicast group's traffic is forwarded. Multicast domain design is the engineering practice of deciding where multicast traffic originates, which devices may receive it, how far it travels, and which mechanisms (IGMP snooping, IGMP queriers, multicast routing, VLAN boundaries, TTL limits, filtering) confine it to those limits.

Multicast is central to industrial Ethernet because several widely used protocols depend on it:

- **EtherNet/IP (CIP) implicit I/O** commonly uses UDP multicast for producer/consumer connections, with group addresses derived from the device IP address.
- **PROFINET** uses Layer 2 multicast for discovery (DCP) and, in some cases, for RT communication relationships.
- **IEC 61850 GOOSE and Sampled Values** use Layer 2 multicast with dedicated EtherTypes and priority tagging.
- **IEEE 1588 PTP and IEEE 802.1AS gPTP** use multicast for Sync, Announce, and related messages.
- **OPC UA PubSub** can use UDP multicast (and Layer 2 multicast over Ethernet with TSN).
- **Discovery and management protocols** (LLDP, mDNS, SSDP, WS-Discovery, CIP list-identity broadcasts) generate multicast or broadcast background traffic.

Without design discipline, a Layer 2 switch treats multicast like broadcast and floods it to every port in the VLAN. Every device then receives and must process every stream, even those it did not request. Low-end I/O modules and drives can fail or lose connections from frame-rate load alone, even when bit-rate utilization appears low.

**Key Points**

- A multicast domain should be small, deliberate, and aligned with VLAN and cell boundaries.
- IGMP snooping with an IGMP querier on every multicast VLAN is the baseline mechanism for confining IPv4 multicast at Layer 2.
- Layer 2-only multicast (PROFINET RT, GOOSE, DCP) is not controlled by IGMP and needs VLAN scoping, MAC-based filtering, or protocol-specific mechanisms.
- Routing multicast between VLANs requires multicast routing (PIM) and a TTL greater than 1 on the sender, and should be avoided wherever the architecture allows.
- Reserved and link-local multicast ranges are always flooded, so their load must be budgeted separately.
- Design for the failure case: if snooping or the querier fails, the VLAN degrades to flooding, and the design must still survive.
- Validate with snooping table inspection and packet capture, not only with configuration review.

---

### Multicast Fundamentals

#### IPv4 Multicast Address Space

IPv4 multicast uses the Class D range `224.0.0.0/4` (`224.0.0.0` to `239.255.255.255`).

| Range | CIDR | Purpose |
| --- | --- | --- |
| Local network control block | `224.0.0.0/24` | Link-local protocols (routing protocols, IGMP, VRRP, etc.). Never forwarded by routers. Flooded by most snooping switches. |
| Internetwork control block | `224.0.1.0/24` | Protocols such as NTP (`224.0.1.1`) and PTP (`224.0.1.129` and others). |
| Globally scoped (various) | `224.0.2.0` to `238.255.255.255` | Assigned by IANA for various uses. |
| GLOP | `233.0.0.0/8` | Allocation tied to autonomous system numbers. |
| Source-specific multicast (SSM) | `232.0.0.0/8` | Used with IGMPv3 source filtering. |
| Administratively scoped (RFC 2365) | `239.0.0.0/8` | Private multicast space, analogous to RFC 1918. |
| Organization-local scope | `239.192.0.0/14` | Commonly recommended for site-wide private use. |

EtherNet/IP multicast addresses for implicit I/O are allocated from the administratively scoped range, with the ODVA allocation algorithm producing addresses within `239.192.1.0` to `239.192.255.255`, derived from the producer's IP address and a connection offset. Verify against the current ODVA specification and device documentation for the exact derivation.

#### Layer 2 Multicast MAC Mapping

An IPv4 multicast group maps to an Ethernet MAC address by placing the low-order 23 bits of the IP address into the fixed prefix `01:00:5E`:

$$\text{MAC} = \texttt{01:00:5E} \,\|\, (\text{IP} \;\&\; \texttt{0x007FFFFF})$$

Because only 23 of the 28 variable group bits are copied, $2^{5} = 32$ different IP multicast groups map to each MAC address. Two streams whose groups differ only in those 5 ignored bits share a MAC address, and a switch that forwards by MAC cannot distinguish them.

**Example**

- `239.192.1.10` maps to `01:00:5E:40:01:0A`.
- `239.64.1.10` also maps to `01:00:5E:40:01:0A`, because bits 24 to 28 (the 5 ignored bits) differ while the lower 23 bits are identical.

Design implications: allocate group addresses so that distinct, high-rate streams do not collide in MAC space. Where possible, keep sets of groups that share a MAC address on the same set of receivers.

#### Other Layer 2 Multicast Addresses

| Address | Protocol |
| --- | --- |
| `01:80:C2:00:00:00` | STP BPDUs (bridge group address, not forwarded by bridges) |
| `01:80:C2:00:00:0E` | LLDP and PTP peer-delay (IEEE 802.1AS gPTP) |
| `01:0E:CF:00:00:00` | PROFINET DCP identify requests (range `01:0E:CF:00:00:xx`) |
| `01:0E:CF:00:02:00` | PROFINET MRP |
| `01:0C:CD:01:00:00` to `01:0C:CD:01:01:FF` | IEC 61850 GOOSE (typical range) |
| `01:0C:CD:04:00:00` to `01:0C:CD:04:01:FF` | IEC 61850 Sampled Values (typical range) |
| `01:1B:19:00:00:00` | PTP over Ethernet (primary) |
| `01:00:5E:xx:xx:xx` | IPv4 multicast MAC range |
| `33:33:xx:xx:xx:xx` | IPv6 multicast MAC range |

Layer 2 multicast addresses outside the IPv4 mapping are not managed by IGMP. Many switches flood them within the VLAN unless static multicast MAC entries or protocol-specific features are configured [behavior varies by switch vendor and model].

---

### IGMP and Multicast Group Management

#### IGMP Versions

| Version | Capability |
| --- | --- |
| IGMPv1 (RFC 1112) | Basic join; no explicit leave. |
| IGMPv2 (RFC 2236) | Adds Leave Group message and querier election. Most widely supported in industrial devices. |
| IGMPv3 (RFC 3376) | Adds source filtering (include/exclude lists), enabling SSM. |

Industrial end devices commonly support IGMPv2 and, in some cases, IGMPv3. Mixed-version networks fall back to the lowest version present on the segment, so confirm device support before enabling v3-only features.

#### IGMP Message Flow

1. A **querier** periodically sends General Queries (to `224.0.0.1`) asking which groups have members on the segment.
2. A receiver that wants a group responds with a **Membership Report** for that group.
3. A receiver leaving a group sends a **Leave** (IGMPv2) or a state-change report (IGMPv3), and the querier issues a Group-Specific Query to check for remaining members.
4. If no report arrives before the membership timeout, the group entry expires.

Key timers (defaults per RFC 2236, adjustable on most switches):

| Timer | Default |
| --- | --- |
| Query interval | 125 s |
| Query response interval | 10 s |
| Group membership interval | $2 \times 125 + 10 = 260$ s |
| Last-member query interval | 1 s |

The group membership interval is computed as:

$$T_{membership} = (\text{Robustness} \times T_{query}) + T_{response}$$

With robustness = 2, query interval 125 s, and response interval 10 s, this gives 260 s. Shortening the query interval (for example, to 30 s) speeds recovery after topology changes at the cost of slightly more control traffic.

#### IGMP Snooping

An IGMP-snooping switch inspects IGMP messages and builds a table mapping each multicast group to the ports where receivers exist, plus the port(s) facing a querier (the multicast router port). It then forwards each multicast frame only to the member ports and router ports.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" role="img">
<title>(svg_diagram) IGMP Snooping Forwarding Behavior</title>
<rect x="0" y="0" width="900" height="300" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">(svg_diagram) IGMP Snooping Forwarding Behavior</text>
<rect x="30" y="110" width="120" height="60" fill="#a8d0f0" stroke="#333" />
<text x="90" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Producer</text>
<text x="90" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">sends to 239.192.1.10</text>
<rect x="330" y="100" width="150" height="80" fill="#f4c27a" stroke="#333" />
<text x="405" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Switch</text>
<text x="405" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">IGMP snooping table</text>
<text x="405" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">group to member ports</text>
<rect x="680" y="50" width="150" height="55" fill="#b5e0b0" stroke="#333" />
<text x="755" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Consumer A</text>
<text x="755" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">joined: receives</text>
<rect x="680" y="125" width="150" height="55" fill="#b5e0b0" stroke="#333" />
<text x="755" y="149" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Consumer B</text>
<text x="755" y="167" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">joined: receives</text>
<rect x="680" y="200" width="150" height="55" fill="#e8b0b0" stroke="#333" />
<text x="755" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Device C</text>
<text x="755" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">not joined: no traffic</text>
<line x1="150" y1="140" x2="330" y2="140" stroke="#333" />
<line x1="480" y1="125" x2="680" y2="78" stroke="#333" />
<line x1="480" y1="140" x2="680" y2="152" stroke="#333" />
<line x1="480" y1="165" x2="680" y2="227" stroke="#999" stroke-dasharray="6,4" />
<text x="450" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Dashed path: traffic is blocked for non-members. Without snooping, all ports receive the stream.</text>
</svg>

Snooping requires a querier to function. Without periodic queries, receivers do not refresh their reports in a predictable way, entries age out, and the switch either floods or drops multicast depending on the implementation.

#### IGMP Querier Placement

Exactly one querier is elected per VLAN (the device with the lowest IP address wins in IGMPv2). Options:

| Placement | Notes |
| --- | --- |
| Layer 3 switch or router interface for the VLAN | Natural choice where the VLAN is routed. Querier runs with the SVI. |
| Dedicated Layer 2 switch with snooping querier enabled | Used in cell VLANs that have no Layer 3 interface (isolated Layer 2 cells). |
| Redundant queriers | Two queriers are allowed. The one with the lowest IP wins election, and the other takes over on failure after the other-querier-present timeout. |

**Example**

A Layer 2 cell VLAN 67 with no routed interface: enable the IGMP snooping querier on the cell's distribution switch, source it from a reserved address in the VLAN's subnet (for example `.2`), and configure a second querier on the redundant switch with a higher address (for example `.3`).



```
! Cisco IOS-style, syntax varies by platform and version
ip igmp snooping
ip igmp snooping vlan 67
ip igmp snooping querier
ip igmp snooping querier address 10.12.67.2
ip igmp snooping querier query-interval 30
```

The IGMP version used by the querier must be understood by all receivers. Mixed IGMPv2/v3 receivers generally require running the querier at the lowest common version.

---

### Layer 2 Multicast Domain Boundaries

#### VLAN as the Primary Boundary

Because IGMP snooping operates per VLAN and Layer 2 flooding stops at the VLAN edge, **the VLAN is the fundamental multicast domain boundary**. Design rules:

- One multicast domain per control cell or line. Keep producers and consumers of a stream in the same VLAN wherever possible.
- Avoid routing multicast between cells unless a documented requirement exists (for example, a shared controller producing to consumers in multiple VLANs).
- Do not stretch multicast VLANs across WAN links or between sites.
- Isolate high-rate multicast (video, Sampled Values, large PTP domains) in separate VLANs from low-rate I/O.

#### Domain Sizing

Estimate the worst-case flooded load per port assuming snooping fails, as a sensitivity check:

$$B_{flood} = \sum_{g=1}^{G} B_g, \qquad R_{flood} = \sum_{g=1}^{G} f_g$$

where $G$ is the number of multicast groups in the VLAN, $B_g$ the bit rate of group $g$, and $f_g$ its frame rate. The **frame rate** $R_{flood}$ is often the limiting factor for low-end devices, not the bit rate.

**Example**

A cell VLAN has 40 EtherNet/IP adapters, each producing one multicast stream of 100 frames per second (10 ms RPI) at about 0.1 Mbit/s:

- $B_{flood} = 40 \times 0.1 = 4$ Mbit/s on every port.
- $R_{flood} = 40 \times 100 = 4{,}000$ frames per second delivered to every device in the VLAN.

A small I/O adapter whose Ethernet stack handles a few thousand frames per second may slow down or drop its own connections at this load. Capping the VLAN at a size where $R_{flood}$ stays below a conservative per-device limit, taken from the vendor's published specification, is a sound design rule [vendor-specific; verify per device].

A practical planning heuristic is to size multicast VLANs so that the **no-snooping** worst case still leaves the weakest device with comfortable headroom, because snooping failures do occur during misconfiguration, switch replacement, and firmware changes [design practice, not a standard].

#### Unregistered and Reserved Multicast

| Category | Behavior | Design response |
| --- | --- | --- |
| `224.0.0.0/24` link-local groups | Always flooded by most snooping implementations (not tracked by IGMP) | Budget their load. Most are low rate. |
| Unregistered IP multicast (stream with no known receivers) | May be flooded or dropped depending on switch setting | Prefer a "drop unregistered multicast" setting where supported, but verify that producers' own required groups are not affected, since a producer sending before any consumer joins may have traffic dropped (which is correct behavior). |
| Layer 2 non-IP multicast (PROFINET DCP, GOOSE, LLDP) | Flooded within the VLAN | Control by VLAN scoping and port-level filtering. |

---

### Multicast Routing Between Domains

#### When Routing Is Needed

Multicast routing is needed when a producer and its consumers lie in different IP subnets or VLANs. Typical cases:

- A plant-level controller consuming I/O data from adapters in several cell VLANs.
- A historian or analytics system subscribed to PTP or telemetry streams.
- OPC UA PubSub streams crossing from a machine VLAN to a supervisory VLAN.

Avoid it where the architecture can instead use unicast connections or collocate producer and consumer. Multicast routing adds configuration, state, and failure modes.

#### TTL Considerations

IP multicast datagrams carry a time-to-live. A router decrements TTL when forwarding, and discards the packet when TTL would reach zero. If a sender transmits multicast with TTL = 1, no router will forward the packet beyond the local segment.

| Device behavior | Consequence |
| --- | --- |
| EtherNet/IP devices with a configurable multicast TTL | Set TTL to at least the number of router hops plus one when routing between subnets. |
| Devices with a fixed TTL of 1 | Cannot be routed. Use unicast connections, or place the consumer in the same VLAN. |

The default TTL for CIP multicast is configured in the device's TCP/IP interface object and varies by vendor and firmware. Check the setting before designing routed multicast [varies by vendor and firmware].

#### PIM and Rendezvous Points

Protocol Independent Multicast (PIM) builds distribution trees between routers.

| Mode | Description | Fit for industrial networks |
| --- | --- | --- |
| PIM Sparse Mode (PIM-SM) | Receivers join via a rendezvous point (RP); traffic flows on a shared tree and then optionally a source tree | Common choice for general multicast routing. |
| PIM Dense Mode (PIM-DM) | Floods and prunes | Not recommended. Floods initially and scales poorly. |
| PIM Source-Specific Multicast (PIM-SSM) | Receivers join specific (source, group) pairs using IGMPv3 | Simplest and most predictable when end devices support IGMPv3 and the `232.0.0.0/8` range. |
| Bidirectional PIM | Shared tree with no source-specific state | Useful for many-to-many with many small sources. |

Design considerations for PIM-SM:

- Choose a **rendezvous point** that is stable and reachable, typically a loopback address on a distribution or core Layer 3 switch.
- Provide **RP redundancy** (Anycast RP with MSDP, or a static RP with a redundant failover mechanism, or Bootstrap Router and candidate RPs).
- Keep the number of multicast routers in a site small, and keep sources and receivers topologically close to the RP.
- Consider the failure convergence time of the unicast routing protocol, since PIM depends on the underlying unicast routing and Reverse Path Forwarding (RPF) checks.

**Example**

Static RP configuration for a site with the RP on the distribution switch loopback `10.12.1.1` (Cisco IOS-style, syntax varies):



```
ip multicast-routing
ip pim rp-address 10.12.1.1
!
interface Vlan67
 ip pim sparse-mode
!
interface Vlan32
 ip pim sparse-mode
```

#### Reverse Path Forwarding

PIM accepts a multicast packet only if it arrives on the interface the router would use to reach the packet's source. A multicast routing design must make sure the unicast routing table gives a consistent, loop-free path to every source, or traffic is silently dropped by the RPF check. Asymmetric routing, equal-cost multipath, and redundant uplinks are common causes of RPF failures.

#### Multicast Boundary and Scope Control

Use administrative scoping to keep industrial multicast from leaking.



```
! Block administratively scoped industrial range at the IT/OT boundary
ip access-list standard NO-OT-MCAST
 deny 239.192.0.0 0.0.255.255
 permit any
!
interface GigabitEthernet0/1
 description Uplink to IDMZ
 ip multicast boundary NO-OT-MCAST
```

At the IT/OT boundary, multicast should normally be blocked in both directions unless a specific, documented conduit needs it.

---

### Protocol-Specific Multicast Design

#### EtherNet/IP and CIP

| Aspect | Guidance |
| --- | --- |
| Implicit I/O transport | UDP port 2222. Producers may use multicast or unicast, depending on the connection configuration and the number of consumers. |
| Group address | Derived from the producer's IP address using the ODVA algorithm, within `239.192.0.0/16` administratively scoped space. Because the group address depends on the device IP address, IP addressing and multicast MAC collisions interact. |
| Unicast option | Where a single consumer exists (the common case for a controller and its adapter), configuring the connection as unicast removes multicast flooding and snooping dependency for that stream. Many I/O adapters can be configured for unicast or multicast per connection. |
| TTL | Configurable in the TCP/IP interface object. Must be greater than 1 to route. |
| IGMP | Devices send IGMP membership reports when they consume multicast. Enable snooping and a querier on the VLAN. |
| Listen-only and input-only connections | Allow additional consumers to receive existing multicast I/O data without owning the connection. Raises the consumer count and favors multicast. |

**Example**

For a connection from one controller to a drive using exclusive-owner with an RPI of 4 ms, the traffic is point-to-point. Configure the drive's input data as **unicast**. For an I/O adapter whose input data is also consumed by a second controller (listen-only) and a data logger, configure **multicast** and verify that snooping contains the stream to the three consumers.

#### PROFINET

PROFINET RT cyclic data between an IO controller and IO devices is carried at Layer 2, and in standard configurations uses unicast MAC addressing for IO data frames. Multicast and broadcast appear mainly in:

- **DCP** discovery (Identify requests are multicast to `01:0E:CF:00:00:00`).
- **LLDP** neighbor detection (`01:80:C2:00:00:0E`).
- **MRP** ring management (`01:15:4E:00:01:01` and `01:15:4E:00:01:02`).
- **PTCP** time and delay measurement for IRT.

PROFINET IO controller and devices must share a Layer 2 domain for RT. Design guidance:

- Keep each PROFINET IO system inside a single VLAN sized for the DCP and LLDP overhead.
- Because DCP identify is a multicast flood to all devices in the VLAN, very large VLANs increase discovery bursts during commissioning.
- Do not rely on IGMP snooping to control PROFINET Layer 2 multicast, since these frames are not IP multicast. Verify that the switch passes the required MAC ranges, and treat any "drop unknown multicast" feature carefully so that required PROFINET multicast addresses are still forwarded.

#### IEC 61850 GOOSE and Sampled Values

GOOSE and SV are Layer 2 multicast (EtherTypes `0x88B8` and `0x88BA`) and are not managed by IGMP.

| Mechanism | Purpose |
| --- | --- |
| Dedicated VLANs with priority tagging (typically PCP 4 for GOOSE and SV in common substation practice, as recommended by IEC 61850-90-4 and utility guidance [verify against site standards]) | Isolates traffic and prioritizes it. |
| VLAN pruning on trunks | Restricts which switches carry which GOOSE VLANs. |
| Static multicast MAC filtering or GMRP/MMRP | Restricts forwarding of a given multicast MAC to only the ports with subscribers. |
| Per-VLAN or per-bay segmentation | Limits the number of subscribers and the flooding scope. |

Sampled Values streams can reach on the order of several Mbit/s each at typical rates (for example, 4,000 or 4,800 samples per second per merging unit), so unrestricted flooding of SV across a station network quickly saturates 100 Mbit/s ports. Design SV domains as tightly as possible, use 1 Gbit/s links on SV paths, and use static filtering or MMRP.

#### PTP and gPTP

PTP event and general messages are multicast (UDP `224.0.1.129` on ports 319 and 320 for IEEE 1588 over UDP/IPv4, or Layer 2 multicast `01:1B:19:00:00:00` for PTP over Ethernet, and `01:80:C2:00:00:0E` for gPTP).

- Use **transparent clocks or boundary clocks** in the switches in the time domain so multicast PTP messages are handled by PTP logic and not just flooded.
- Place the grandmaster close to the core of the time domain.
- Keep PTP traffic in a VLAN or priority class that is protected from bulk traffic.
- IGMP snooping applies to PTP over UDP (IPv4 multicast) and must keep group `224.0.1.129` forwarding to PTP-aware devices [behavior depends on the switch; the group falls outside `224.0.0.0/24` and is generally subject to snooping].

#### OPC UA PubSub

| Transport | Multicast behavior |
| --- | --- |
| UDP multicast (UADP) | Uses IP multicast groups from the administratively scoped range, controlled by IGMP snooping and PIM if routed. |
| Ethernet (Layer 2) with TSN | Uses Layer 2 multicast MAC addresses and VLAN tagging, scheduled via IEEE 802.1Qbv. |
| Brokered (MQTT, AMQP) | Uses unicast TCP to a broker, so no multicast domain is required. |

For supervisory data crossing zones, a broker-based design generally avoids multicast routing entirely.

---

### Multicast Group Address Planning

A structured address plan prevents collisions and makes policy simple.

| Block | Example allocation | Purpose |
| --- | --- | --- |
| `239.192.0.0/16` | ODVA-derived addresses for EtherNet/IP implicit I/O (automatic) | Reserve the whole block for CIP. |
| `239.193.0.0/16` | Site-defined OPC UA PubSub groups | Assign by site and function. |
| `239.194.0.0/16` | Video and CCTV streams | Isolated for high-rate traffic. |
| `239.195.0.0/16` | Vendor- and application-specific groups | Documented per project. |
| `232.0.0.0/8` | SSM groups where used | Per source-specific design. |

Planning rules:

1. **Document every group** in the IPAM or network documentation: owner, producer, consumers, bit rate, frame rate, TTL, and whether it is routed.
2. **Check MAC aliasing.** Convert each group to its Layer 2 MAC and confirm that no two high-rate groups share a MAC address, nor share one with a link-local group in `224.0.0.0/24` or `224.128.0.0/24` ranges that map to flooded MAC addresses. Because the mapping ignores the top bits, groups in `x.0.0.y` and `x.128.0.y` forms (where $x$ spans 224 to 239) alias to the same MAC as `224.0.0.y`, which many switches flood.
3. **Avoid `x.0.0.y` and `x.128.0.y` endings** for the second and third octets in site-defined groups, to prevent aliasing with reserved flooded addresses.
4. **Scope by TTL and boundary.** Apply multicast boundaries so groups do not cross the IT/OT interface.

**Example**

The group `239.0.0.5` maps to MAC `01:00:5E:00:00:05`, the same MAC as the link-local group `224.0.0.5` (OSPF). Many switches flood frames to `01:00:5E:00:00:xx` addresses regardless of snooping. A stream assigned to `239.0.0.5` would therefore be flooded to the entire VLAN. Choose groups such as `239.192.x.y` with a non-zero third octet to avoid this.

---

### Redundancy and Failure Behavior

| Event | Effect on multicast | Design response |
| --- | --- | --- |
| Querier failure | Entries age out and snooping may flood or drop streams | Configure redundant queriers and test failover. |
| Topology change (STP/RSTP/MRP) | Switches flush or flush-and-relearn snooping tables | Enable fast leave and tune query interval so receivers re-report quickly. Some switches send a general query upon topology change. |
| Ring break and recovery | Multicast forwarding tables must reconverge along the new path | Verify that multicast recovery time stays within connection timeouts. |
| Switch replacement | New switch lacks snooping state | Pre-stage configuration, and verify querier and router-port detection. |
| Device reboot | Device re-sends join reports | Normally recovers within one query cycle, or immediately if the device sends an unsolicited report. |
| Loss of unicast route (routed multicast) | RPF failures drop traffic | Confirm unicast convergence. Test PIM and RP failover. |

Router port detection: snooping switches learn which ports lead to the querier (router ports) by receiving IGMP queries or PIM hellos. In ring topologies, the router port can move after a topology change, and it must update promptly or multicast to the routed portion of the network will be interrupted.

**Design rule:** the time to restore multicast forwarding after a failure must be shorter than the consuming connection's timeout, so the connection survives:

$$t_{mcast,recovery} < RPI \times M - RPI$$

where $M$ is the connection timeout multiplier. For RPI = 10 ms and $M = 4$, recovery must complete in under 30 ms, which is unachievable by waiting for an IGMP query cycle. Short-timeout connections therefore need static multicast configuration or flooding-tolerant designs, or should use unicast.

---

### Static and Alternative Multicast Control Methods

When IGMP-based dynamic control is unsuitable, other methods exist.

| Method | Description | Use case |
| --- | --- | --- |
| Static multicast MAC table entries | Administrator binds a multicast MAC to a fixed list of ports | Layer 2 multicast such as GOOSE or SV, or high-availability streams that must not depend on dynamic joins. |
| Static IGMP groups per port | Port is configured as a permanent member of a group | Ensures forwarding even if the receiver does not send reports. |
| MMRP (IEEE 802.1ak) / GMRP | Registration protocols for Layer 2 multicast addresses | Dynamic Layer 2 multicast control for non-IP groups. Support is limited in industrial equipment. |
| IGMP filtering and profiles | Restrict which groups a port may join or how many | Policy enforcement, protection against rogue joins. |
| Multicast storm control | Rate-limits multicast per port | Protects devices from runaway multicast sources. Thresholds must exceed the legitimate multicast load. |
| Private VLANs or port isolation | Restrict peer-to-peer communication | Limits where a multicast producer's traffic can go. |
| Unicast conversion | Configure producers for unicast delivery | Eliminates multicast dependency for point-to-point connections. |
| Multicast-to-unicast gateways | Convert traffic at a boundary | Used across WAN links and between zones. |

**Example**

Static multicast MAC entry binding a GOOSE multicast address to specific ports (Cisco IOS-style, syntax varies by platform):



```
mac address-table static 010c.cd01.0001 vlan 400 interface GigabitEthernet1/0/5 GigabitEthernet1/0/6
```

---

### Security Considerations

- **Rogue sources and receivers:** an unauthorized device can join groups to eavesdrop or send into groups to disrupt consumers. Use port security, 802.1X or MAB, and IGMP filtering to constrain which ports may join or source specific groups.
- **Multicast flooding as denial of service:** a faulty or malicious producer can saturate a VLAN. Apply storm control and per-port rate limiting.
- **Rogue queriers:** a device sending IGMP queries with a low source IP can win querier election and disrupt group state. Restrict query reception to trusted ports where the switch supports querier guarding, and set the elected querier address to a low, reserved value.
- **Leakage across zones:** a missing multicast boundary can expose OT multicast to the enterprise. Apply boundaries and ACLs at zone conduits.
- **Information exposure:** multicast streams are unauthenticated and usually unencrypted unless the protocol applies its own security (for example, OPC UA PubSub security, CIP Security). Treat group membership as a visibility issue, not a confidentiality control.

---

### Design Methodology

```mermaid
flowchart TD
    A[Inventory multicast producers, consumers, and protocols] --> B[Classify traffic: IP multicast, Layer 2 multicast, link-local]
    B --> C[Choose unicast where only one consumer exists]
    C --> D[Define one multicast domain per cell or function]
    D --> E[Plan group addresses and check MAC aliasing]
    E --> F[Place IGMP queriers and enable snooping on each VLAN]
    F --> G{Producer and consumers in different VLANs?}
    G -- Yes --> H[Design multicast routing: PIM mode, RP, TTL, RPF]
    G -- No --> I[Keep traffic Layer 2 within the VLAN]
    H --> J[Apply boundaries at IT/OT and site edges]
    I --> J
    J --> K[Size flooding worst case and set storm control]
    K --> L[Verify recovery times against connection timeouts]
    L --> M[Validate with snooping tables and packet captures]
    M --> N[Document groups, queriers, and policy]
```

Procedure:

1. **Inventory.** List every multicast producer and consumer, the protocol, group addresses, rates, TTL settings, and VLAN. Use passive captures to discover undocumented multicast.
2. **Classify.** Separate IP multicast (IGMP-controlled), Layer 2 multicast (not IGMP-controlled), and link-local multicast (always flooded).
3. **Prefer unicast** where there is a single consumer, and reserve multicast for true one-to-many exchanges.
4. **Define domains.** Draw domain boundaries around cells and functions. Keep producers and their consumers together.
5. **Plan group addresses** with documented blocks and MAC alias checks.
6. **Place queriers** with redundancy, and enable snooping on every VLAN that carries IP multicast.
7. **Decide on routing.** If streams must cross VLANs, select PIM mode, RP placement, and TTL values, and confirm RPF and unicast routing.
8. **Apply boundaries and filters** at zone conduits, and configure IGMP filters and storm control.
9. **Check capacity and failure modes** using the flooding calculation and the recovery-time rule.
10. **Validate** in factory acceptance and site acceptance testing.
11. **Document** groups, owners, rates, domains, queriers, RPs, and exceptions.

---

### Worked Example: Packaging Line with Shared Controller

A packaging line has a line controller in VLAN 67 (`10.12.67.0/24`) with 30 I/O adapters and 8 drives. A plant-level data logger in VLAN 32 (`10.12.32.0/24`) needs the controller's produced data. A CCTV camera group runs in a separate VLAN 500.

**Step 1: Classify traffic.**

| Stream | Producer | Consumers | Choice |
| --- | --- | --- | --- |
| Adapter inputs (30 streams) | I/O adapters | Line controller only | Configure unicast |
| Drive feedback (8 streams) | Drives | Line controller only | Configure unicast |
| Controller produced tag to logger | Line controller | Data logger (VLAN 32) and a second line controller | Multicast, or move to a unicast or OPC UA brokered exchange |
| PTP | Grandmaster | All devices in VLAN 67 | Transparent clock switches, VLAN-scoped |
| CCTV | Cameras | Recorder | Separate VLAN 500, own querier, high-rate isolation |

**Step 2: Remove unnecessary multicast.** With all 38 device streams set to unicast, VLAN 67 carries almost no IP multicast other than the controller's produced tag, PTP, and discovery. The flooding worst case drops from $38 \times 100 = 3{,}800$ frames per second to roughly the controller tag rate (for example, 100 frames per second).

**Step 3: Handle the cross-VLAN stream.** The produced tag must reach VLAN 32. Two options:

- **Routed multicast:** enable PIM-SM on SVIs for VLAN 67 and VLAN 32, set the RP on the distribution switch loopback, set the controller's multicast TTL to at least 2, and verify RPF.
- **Avoid multicast routing:** have the data logger read the tag through explicit messaging or an OPC UA server in the controller. This uses unicast TCP, so no routed multicast is required.

The second option is chosen, because the logger polls at 1 second and does not need cyclic real-time delivery. This eliminates PIM from the design entirely.

**Step 4: Configure the querier.** VLAN 67 still carries a few multicast groups (the controller tag and PTP). Enable snooping with a querier on the distribution switch SVI (`10.12.67.2`) and a backup on the second switch (`10.12.67.3`).

**Step 5: Verify failure behavior.** The controller's connections to its adapters are unicast, so they are independent of IGMP. The remaining multicast (listen-only consumers, PTP) tolerates a querier failover of a few seconds because it carries no short-timeout I/O. The design therefore has no multicast-dependent control path.

**Step 6: Boundaries.** Apply an `ip multicast boundary` ACL on the IDMZ uplink to block `239.192.0.0/16`, so no OT multicast leaks to the enterprise.

**Conclusion of the example:** the best multicast design was mostly **eliminating multicast** from control paths by using unicast for single-consumer connections and brokered or explicit unicast exchanges for supervisory data, then containing what remained with snooping, a redundant querier, and boundaries.

---

### Verification and Monitoring

| Check | Method |
| --- | --- |
| Snooping enabled per VLAN | Review `show ip igmp snooping vlan <id>` or equivalent output on every switch. |
| Querier elected and stable | Confirm exactly one active querier per VLAN and its address. |
| Group membership correct | Review the snooping group table. Each active group should list only the expected ports. |
| Router ports identified | Confirm that ports toward the querier or multicast router appear as router ports. |
| Multicast containment | From a non-member port, capture traffic and confirm the group's frames are absent. |
| Frame rate at weakest device | Capture or read device diagnostics for received multicast frames per second. |
| Routed multicast state | Review `show ip mroute`, `show ip pim neighbor`, and RPF information. |
| Failover behavior | Fail the querier, break rings, and reboot devices while monitoring connection status. |
| Drift detection | Compare running snooping and PIM configuration with a version-controlled baseline. |
| Continuous monitoring | Track multicast packet counters, storm-control events, and IGMP anomalies in network monitoring. |

Test using real device behavior. Some devices send only periodic reports and never an unsolicited join, so a snooping table can appear empty until the next query cycle even when the configuration is correct.

---

### Common Pitfalls

- Enabling IGMP snooping without a querier, causing group entries to expire and traffic to be flooded or dropped.
- Assuming IGMP snooping controls PROFINET, GOOSE, or other Layer 2 multicast.
- Large flat VLANs where a snooping failure exposes every device to every stream.
- Group addresses that alias to link-local MAC addresses (`01:00:5E:00:00:xx`), which are flooded regardless of snooping.
- Multicast TTL left at 1, so routed multicast silently fails.
- Routing multicast when unicast or a brokered design would satisfy the requirement.
- Missing RPF-compatible unicast routes, causing PIM to drop streams.
- No multicast boundary at the IT/OT edge.
- Mixed IGMP versions on one segment with no consideration of version fallback.
- Storm-control thresholds set below legitimate multicast rates, dropping valid I/O or PTP traffic.
- Querier on a device that restarts frequently, or without a redundant partner.
- Slow redundancy convergence (spanning tree, snooping re-learning) against short connection timeouts.
- Configuring all adapter connections as multicast by default when each has a single consumer.
- Failing to document groups and queriers, so later changes break undocumented dependencies.

---

### Design Checklist

1. Inventory all multicast and broadcast sources, protocols, groups, rates, and TTLs, using passive capture.
2. Convert single-consumer connections to unicast wherever the devices support it.
3. Define VLAN-bounded multicast domains aligned with cells and functions, and size them for the no-snooping worst case.
4. Enable IGMP snooping and a redundant querier on every VLAN that carries IP multicast.
5. Plan group address blocks, check MAC aliasing, and avoid addresses that map to flooded MACs.
6. Handle Layer 2 multicast (PROFINET, GOOSE, SV) with VLAN scoping, static MAC entries, or MMRP.
7. Route multicast only where required, choosing PIM mode, RP placement and redundancy, TTL, and RPF-consistent routing.
8. Apply multicast boundaries and ACLs at zone and site edges.
9. Configure storm control and IGMP filtering with thresholds validated against legitimate load.
10. Verify recovery times for querier failure, ring breaks, and device reboots against connection timeouts.
11. Validate with snooping tables, router-port checks, captures at non-member ports, and device diagnostics.
12. Document groups, queriers, RPs, boundaries, and exceptions under change control.

---

**Conclusion**

Multicast domain design for industrial networks aims to deliver one-to-many data efficiently while confining each stream to the devices that need it. The most reliable designs minimize multicast use (preferring unicast for single-consumer connections and brokered exchanges across zones), bound the remaining multicast with VLANs and IGMP snooping backed by redundant queriers, and treat Layer 2 multicast, link-local ranges, and routed multicast as separate problems with their own controls. Because snooping and querier failures degrade a VLAN to flooding, the domain must be sized to survive that condition, and recovery behavior must be tested against connection timeouts before commissioning.

**Related Topics**

- IGMP Snooping and Querier Configuration
- PIM Sparse Mode and Rendezvous Point Design
- EtherNet/IP Unicast vs Multicast Connection Configuration
- PROFINET Discovery, DCP, and Layer 2 Domain Design
- IEC 61850 GOOSE and Sampled Values Network Design
- Precision Time Protocol (IEEE 1588) and gPTP Deployment
- OPC UA PubSub Transport Options
- MMRP and Static Multicast MAC Filtering
- Multicast Storm Control and Rate Limiting
- Bandwidth and Traffic Load Estimation
- Latency Budget and Update Rate Calculation
- VLAN and Segmentation Strategies
- Ring Redundancy: MRP, DLR, RSTP, PRP, and HSR
- Passive OT Network Monitoring and Multicast Discovery
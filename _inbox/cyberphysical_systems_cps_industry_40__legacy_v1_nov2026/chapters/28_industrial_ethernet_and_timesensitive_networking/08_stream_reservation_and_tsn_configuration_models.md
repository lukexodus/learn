## Stream Reservation and TSN Configuration Models


### Overview

A **stream** is a unidirectional flow of frames from one **talker** to one or more **listeners**, with known timing and size. TSN mechanisms such as shaping, scheduling, policing, and redundancy can only provide guarantees if every bridge on the path is configured consistently for that stream. **Stream reservation** is the process of declaring a stream's requirements, checking whether the network can honor them, and then configuring the resources along the path. **TSN configuration models** define who performs those steps and which protocols carry the information.

Two families of standards cover this area:

- **IEEE 802.1Qat, the Stream Reservation Protocol (SRP)**, is a hop-by-hop, fully distributed reservation protocol, originally designed for Audio Video Bridging (AVB). It was published in 2010 and is now Clause 35 of IEEE 802.1Q.
- **IEEE 802.1Qcc, Stream Reservation Protocol Enhancements and Performance Improvements**, adds SRP enhancements and defines three configuration models, from fully distributed to fully centralized. It introduces the **Centralized User Configuration (CUC)**, the **Centralized Network Configuration (CNC)**, and the **User/Network Interface (UNI)** between them. It was published in 2018 and is part of IEEE 802.1Q-2018 and later revisions.

In industrial automation, the fully centralized model dominates because a network-wide time-aware schedule has to be computed with global knowledge of topology, streams, and device capabilities.

**Key Points**

- Reservation answers two questions: *can the network carry this stream with the requested guarantees?* and *how must each device be set up to do so?*
- SRP reserves bandwidth for credit-based shaping. It does not compute time-aware (Qbv) schedules.
- The CNC computes paths and schedules and pushes configuration to bridges, typically with NETCONF or RESTCONF and YANG models.
- The CUC translates application-level communication requirements into UNI requests and configures end stations.
- A reservation succeeds or fails as a whole. A failed request returns a status with a failure code identifying the cause.
- Reservations only protect traffic that is also policed and shaped. An unreserved or misbehaving sender can still disturb reserved streams unless filtering and policing are deployed.

---

### Why Reservation Is Needed

Shaping and scheduling mechanisms hold no guarantees by themselves. Without reservation, a network can be oversubscribed in ways no single device can detect locally.

| Problem | Consequence without reservation | Reservation mechanism |
| --- | --- | --- |
| Oversubscribed link | Queues overflow and critical frames are dropped or delayed | Admission control against link capacity |
| Inconsistent shaper settings | One bridge starves a class that the next bridge assumes is protected | Per-class bandwidth parameters derived from accepted streams |
| Unaligned schedules | Windows on consecutive hops do not line up, so frames wait a full cycle | Network-wide computation of per-link offsets |
| Missing forwarding state | Stream frames are flooded or dropped | Per-stream forwarding entries installed along the path |
| Unknown end-to-end latency | No proof that a deadline is met | Latency accumulation or computation and comparison with the requirement |

---

### Stream Concepts

| Concept | Meaning |
| --- | --- |
| Talker | Source end station of a stream |
| Listener | Destination end station. A stream may have several (multicast) |
| StreamID | 8-octet identifier made of the talker's 6-octet MAC address and a 2-octet unique ID |
| Stream destination address | Typically a multicast MAC address, for example allocated with the Multicast Address Allocation Protocol (MAAP) from IEEE 1722 |
| Stream VLAN and priority | The VLAN ID and Priority Code Point (PCP) that classify the stream into a traffic class |
| TSpec (traffic specification) | Maximum frame size and number of frames per interval, plus, in 802.1Qcc, optional time-aware transmit-offset information |
| Rank | Importance of the stream. When resources are short, a higher-ranked stream can displace a lower-ranked one |
| Accumulated latency | Worst-case latency from the talker up to a given point, summed over hops |
| Stream handle | Internal integer identifying a stream inside a device, used by other mechanisms such as per-stream filtering |

Four neighboring mechanisms appear throughout reservation and configuration. Each is refreshed here because the models below configure them:

| Mechanism | One-line refresher |
| --- | --- |
| IEEE 802.1Qav, Credit-Based Shaper (CBS) | Limits a class's transmit rate using a credit counter with an `idleSlope` and a `sendSlope` |
| IEEE 802.1Qbv, Time-Aware Shaper (TAS) | Opens and closes per-queue transmission gates according to a repeating Gate Control List (GCL) driven by synchronized time |
| IEEE 802.1Qci, Per-Stream Filtering and Policing (PSFP) | Filters, meters, and gates individual streams on ingress |
| IEEE 802.1CB, Frame Replication and Elimination for Reliability (FRER) | Sends duplicate frames over disjoint paths and eliminates duplicates at the receiver |

---

### Stream Reservation Protocol (SRP)

#### Protocol Stack

SRP is a set of registration protocols built on the **Multiple Registration Protocol (MRP)**, a generic framework in which end stations and bridges *declare* attributes and bridges *propagate* those declarations hop by hop, using Applicant and Registrar state machines per port.

| Protocol | Role |
| --- | --- |
| MSRP (Multiple Stream Registration Protocol) | Declares streams and listeners, performs admission control, and accumulates latency |
| MVRP (Multiple VLAN Registration Protocol) | Registers the VLAN used by SR classes on the ports that need it |
| MMRP (Multiple MAC Registration Protocol) | Registers multicast destination addresses so stream frames are forwarded only along the reserved tree |

MSRP uses EtherType `0x22EA` and the group address `01-80-C2-00-00-0E`. MRP defaults to a 200 ms Join timer, a 1 s Leave timer, and a LeaveAll timer on the order of 10 s [Unverified: confirm the defaults and randomization in the current IEEE 802.1Q text].

#### MSRP Attributes

| Attribute | Direction | Content |
| --- | --- | --- |
| Talker Advertise | Talker toward listeners | StreamID, destination address, VLAN ID, TSpec, priority and rank, accumulated latency. Declares that the stream can be carried so far |
| Talker Failed | Talker toward listeners | Same content plus the identity of the bridge where the stream could not be accommodated and a failure code |
| Listener | Listeners toward the talker | One of four declaration types: Ready, Ready Failed, Asking Failed, Ignore |
| Domain | Port to neighbor | SR class ID, SR class priority, and SR class VLAN ID, so neighbors agree on class parameters |

| Field | Size | Notes |
| --- | --- | --- |
| StreamID | 8 octets | MAC address (6) plus unique ID (2) |
| Stream destination address | 6 octets | Multicast MAC |
| VLAN ID | 12 bits | In a 2-octet field |
| MaxFrameSize | 2 octets | Excludes preamble, header, VLAN tag, FCS, and inter-frame gap |
| MaxIntervalFrames | 2 octets | Maximum frames per class measurement interval |
| Data frame priority | 3 bits | Must map to an SR class priority |
| Rank | 1 bit | 0 means emergency, 1 means non-emergency |
| Accumulated latency | 4 octets | Nanoseconds |

#### SR Classes

| SR class | Default priority | Default VLAN | Class measurement interval | Latency target (AVB profile) |
| --- | --- | --- | --- | --- |
| Class A | 3 | 2 | 125 µs | 2 ms over 7 hops |
| Class B | 2 | 2 | 250 µs | 50 ms over 7 hops |

The latency targets come from the IEEE 802.1BA AVB profile rather than from the SRP protocol itself. By default, SR classes may use at most 75% of a link, which leaves capacity for other traffic.

#### Reservation Flow

```mermaid
sequenceDiagram
    participant T as Talker
    participant B1 as Bridge 1
    participant B2 as Bridge 2
    participant L as Listener
    T->>B1: Talker Advertise with StreamID, DA, VLAN, TSpec, latency
    B1->>B2: Talker Advertise with latency updated
    B2->>L: Talker Advertise with latency updated
    L-->>B2: Listener Ready
    Note over B2: Reserve bandwidth, install forwarding entry, set idleSlope
    B2-->>B1: Listener Ready
    Note over B1: Reserve bandwidth, install forwarding entry, set idleSlope
    B1-->>T: Listener Ready
    Note over T: Start transmitting
    T->>L: Stream frames at SR class priority and VLAN
```

1. The talker declares **Talker Advertise**. Each bridge checks whether it can accommodate the stream on the egress ports that lead toward registered listeners. If the check fails, the bridge converts the declaration to **Talker Failed** and records its own bridge ID and a failure code.
2. At each hop, the bridge adds its worst-case port latency to the accumulated latency before propagating the declaration.
3. A listener that wants the stream declares **Listener Ready**. If the listener only saw Talker Failed, it declares Asking Failed.
4. As the Listener declaration propagates back, each bridge **commits** the reservation: it adds the stream's bandwidth to the SR class on that egress port, installs a forwarding entry for the destination address, and updates the shaper parameters.
5. When the talker receives Listener Ready, it may transmit. If different listeners see different outcomes, the talker sees Ready Failed (partial success), and the application decides how to proceed.

Reservations are *soft state*. Declarations are periodically refreshed and age out via the Leave and LeaveAll timers if the talker or listener disappears.

#### Selected Failure Codes

| Code | Meaning |
| --- | --- |
| 1 | Insufficient bandwidth |
| 2 | Insufficient bridge resources |
| 3 | Insufficient bandwidth for the traffic class |
| 4 | StreamID already in use by another talker |
| 5 | Stream destination address already in use |
| 6 | Stream preempted by a higher-ranked stream |
| 7 | Reported latency has changed |

The standard defines further codes, including ones for non-AVB egress ports, VLAN problems, and oversize frames. See IEEE 802.1Q Clause 35 for the full list.

#### Bandwidth Calculation

Each frame occupies its payload plus 42 octets of overhead: 8 preamble and SFD, 12 for two MAC addresses, 4 VLAN tag, 2 EtherType, 4 FCS, and 12 inter-frame gap. A stream with `MaxFrameSize` $S$ octets and `MaxIntervalFrames` $n$ in a class interval $T_c$ reserves:

$$b=\frac{n\,(S+42)\cdot 8}{T_c}$$

On egress port $p$ with line rate $R_p$ and reservable fraction $\alpha$ (0.75 by default), admission requires:

$$\sum_{s\in\mathcal{S}_p} b_s\ \le\ \alpha\,R_p$$

The reservation sets the Credit-Based Shaper parameters of the class on that port:

$$\mathrm{idleSlope}_c=\sum_{s\in c} b_s\qquad \mathrm{sendSlope}_c=\mathrm{idleSlope}_c-R_p$$

The accumulated latency is updated at each hop with the port's worst-case traffic-class latency $D_{port}$:

$$AL_{out}=AL_{in}+D_{port}$$

**Example**

The following Python code applies admission control to a 100 Mbit/s port with the default 75% cap.

```python
OVERHEAD = 42  # 8 preamble/SFD + 12 MACs + 4 VLAN + 2 EtherType + 4 FCS + 12 IFG
CLASS_INTERVAL_US = {"A": 125, "B": 250}

def stream_bw_bps(max_frame, max_interval_frames, sr_class):
    bits = (max_frame + OVERHEAD) * 8 * max_interval_frames
    return bits / (CLASS_INTERVAL_US[sr_class] * 1e-6)

class Port:
    def __init__(self, rate_bps, cap=0.75):
        self.rate, self.cap = rate_bps, cap
        self.reserved = {"A": 0.0, "B": 0.0}

    def total(self):
        return sum(self.reserved.values())

    def admit(self, max_frame, n, cls):
        bw = stream_bw_bps(max_frame, n, cls)
        if self.total() + bw > self.cap * self.rate:
            return False, bw
        self.reserved[cls] += bw
        return True, bw

    def idle_slope(self, cls):
        return self.reserved[cls]

    def send_slope(self, cls):
        return self.reserved[cls] - self.rate

port = Port(100e6)
requests = [("s1", 256, 1, "A"), ("s2", 128, 2, "A"),
            ("s3", 1000, 1, "B"), ("s4", 512, 1, "A")]
for sid, size, n, cls in requests:
    ok, bw = port.admit(size, n, cls)
    verdict = "ACCEPT" if ok else "REJECT (insufficient bandwidth)"
    print(f"{sid}: class {cls}, {bw/1e6:.3f} Mbit/s -> {verdict}, "
          f"reserved {port.total()/1e6:.3f} Mbit/s")
for c in "AB":
    print(f"class {c}: idleSlope = {port.idle_slope(c)/1e6:.3f} Mbit/s, "
          f"sendSlope = {port.send_slope(c)/1e6:.3f} Mbit/s")
```

**Output**



```
s1: class A, 19.072 Mbit/s -> ACCEPT, reserved 19.072 Mbit/s
s2: class A, 21.760 Mbit/s -> ACCEPT, reserved 40.832 Mbit/s
s3: class B, 33.344 Mbit/s -> ACCEPT, reserved 74.176 Mbit/s
s4: class A, 35.456 Mbit/s -> REJECT (insufficient bandwidth), reserved 74.176 Mbit/s
class A: idleSlope = 40.832 Mbit/s, sendSlope = -59.168 Mbit/s
class B: idleSlope = 33.344 Mbit/s, sendSlope = -66.656 Mbit/s
```

The fourth request would exceed the 75 Mbit/s cap. In a real network, the bridge would declare Talker Failed with a bandwidth failure code, and the listeners would see Asking Failed.

#### Limitations of SRP

- Admission is local and hop by hop, so no node has a global view for optimizing paths or schedules.
- It reserves rates for credit-based shaping. It has no mechanism to compute network-wide Time-Aware Shaper (Qbv) windows or transmit offsets [Inference].
- Setup time grows with hop count and MRP timer values, and refresh traffic grows with the number of streams.
- The MSRP protocol has no authentication, so a rogue station can occupy reservations.
- Redundancy (FRER) and per-stream policing configuration are outside its scope.

Open-source implementations include the `mrpd` daemon from the OpenAvnu project, which provides MRP, MSRP, MVRP, and MMRP on Linux.

---

### The Three IEEE 802.1Qcc Configuration Models

IEEE 802.1Qcc defines the architecture through the roles of the participants:

| Entity | Role |
| --- | --- |
| Talker and Listener | End stations that source and sink streams |
| Bridge | TSN-capable switch that forwards, shapes, schedules, and filters |
| CUC (Centralized User Configuration) | Collects stream requirements from users or applications, configures end stations, and talks to the CNC |
| CNC (Centralized Network Configuration) | Discovers topology, computes paths and schedules, configures bridges, and reports status |
| UNI (User/Network Interface) | The data model and protocol through which user-side entities and the network exchange requirements and results |

| Aspect | Fully distributed | Centralized network, distributed user | Fully centralized |
| --- | --- | --- | --- |
| Central entities | None | CNC | CUC and CNC |
| End stations signal with | SRP (MSRP) to the first bridge | SRP (MSRP) to the first bridge | A vendor or application protocol to the CUC |
| Bridge admission decision | Each bridge, locally | CNC | CNC |
| Network-wide schedule | Not computed | Computed by CNC | Computed by CNC |
| Bridge configuration | Local, by SRP outcomes | CNC through management protocols | CNC through management protocols |
| Legacy AVB end stations | Supported | Supported | Need a CUC that represents them |
| Typical use | Plug-and-play AV networks | Mixed environments, gradual migration | Industrial automation, automotive, deterministic control |

#### Fully Distributed Model

Talkers and listeners use MSRP exactly as described in the SRP section. Bridges decide independently and configure themselves. 802.1Qcc enhances SRP in this model so that more TSN parameters can be conveyed [Unverified: confirm the exact set of MSRP extensions, such as time-aware talker information, in the current IEEE 802.1Q Clause 35 text]. It suits networks without a central authority, but the absence of global knowledge limits what can be guaranteed.

#### Centralized Network, Distributed User Model

End stations still declare streams with MSRP to the first-hop bridge, but the bridges forward those requests to the CNC instead of acting on them. The CNC performs admission control, computes the configuration, and configures all bridges. The result flows back to the end stations through MSRP. This lets unmodified SRP end stations use central scheduling and path computation.

#### Fully Centralized Model

Users communicate stream requirements to the CUC, for example through an engineering tool, a controller's configuration data, or an application protocol. The CUC converts them into UNI requests and sends them to the CNC. The CNC returns the outcome, and the CUC configures the end stations, for example with transmit offsets, VLAN IDs, priority, and destination addresses.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" font-family="sans-serif" font-size="12">
<rect width="900" height="340" fill="#ffffff" />
<text x="450" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Fully Centralized Configuration Model (svg_diagram)</text>
<rect x="60" y="40" width="180" height="60" rx="6" fill="#7a5fb0" />
<text x="150" y="66" text-anchor="middle" font-size="14" font-weight="bold" fill="#ffffff">CUC</text>
<text x="150" y="86" text-anchor="middle" font-size="11" fill="#ffffff">Centralized User Configuration</text>
<rect x="550" y="40" width="200" height="60" rx="6" fill="#e07b39" />
<text x="650" y="66" text-anchor="middle" font-size="14" font-weight="bold" fill="#ffffff">CNC</text>
<text x="650" y="86" text-anchor="middle" font-size="11" fill="#ffffff">Centralized Network Configuration</text>
<line x1="240" y1="70" x2="550" y2="70" stroke="#222222" stroke-width="2" />
<text x="395" y="62" text-anchor="middle" font-size="11" fill="#222222">UNI: Talker, Listener, Status groups</text>
<line x1="95" y1="100" x2="95" y2="230" stroke="#7a5fb0" stroke-width="1.5" stroke-dasharray="5 4" />
<line x1="95" y1="145" x2="805" y2="145" stroke="#7a5fb0" stroke-width="1.5" stroke-dasharray="5 4" />
<line x1="805" y1="145" x2="805" y2="230" stroke="#7a5fb0" stroke-width="1.5" stroke-dasharray="5 4" />
<text x="400" y="138" text-anchor="middle" font-size="11" fill="#555555">CUC to end stations: vendor-specific protocol</text>
<line x1="650" y1="100" x2="650" y2="190" stroke="#e07b39" stroke-width="1.5" stroke-dasharray="5 4" />
<line x1="265" y1="190" x2="650" y2="190" stroke="#e07b39" stroke-width="1.5" stroke-dasharray="5 4" />
<line x1="265" y1="190" x2="265" y2="230" stroke="#e07b39" stroke-width="1.5" stroke-dasharray="5 4" />
<line x1="435" y1="190" x2="435" y2="230" stroke="#e07b39" stroke-width="1.5" stroke-dasharray="5 4" />
<line x1="605" y1="190" x2="605" y2="230" stroke="#e07b39" stroke-width="1.5" stroke-dasharray="5 4" />
<text x="450" y="182" text-anchor="middle" font-size="11" fill="#555555">CNC to bridges: NETCONF or RESTCONF with YANG</text>
<rect x="40" y="230" width="110" height="50" rx="4" fill="#4f9d73" />
<text x="95" y="260" text-anchor="middle" fill="#ffffff">Talker</text>
<rect x="210" y="230" width="110" height="50" rx="4" fill="#4a7fd4" />
<text x="265" y="260" text-anchor="middle" fill="#ffffff">Bridge S1</text>
<rect x="380" y="230" width="110" height="50" rx="4" fill="#4a7fd4" />
<text x="435" y="260" text-anchor="middle" fill="#ffffff">Bridge S2</text>
<rect x="550" y="230" width="110" height="50" rx="4" fill="#4a7fd4" />
<text x="605" y="260" text-anchor="middle" fill="#ffffff">Bridge S3</text>
<rect x="750" y="230" width="110" height="50" rx="4" fill="#4f9d73" />
<text x="805" y="260" text-anchor="middle" fill="#ffffff">Listener</text>
<line x1="150" y1="255" x2="210" y2="255" stroke="#222222" stroke-width="2" />
<line x1="320" y1="255" x2="380" y2="255" stroke="#222222" stroke-width="2" />
<line x1="490" y1="255" x2="550" y2="255" stroke="#222222" stroke-width="2" />
<line x1="660" y1="255" x2="750" y2="255" stroke="#222222" stroke-width="2" />
<text x="450" y="320" text-anchor="middle" font-size="11" fill="#555555">Solid lines: data plane links. Dashed lines: control plane.</text>
</svg>

---

### User/Network Interface (UNI) Data Model

The UNI exchanges three groups of information between the CUC and the CNC.

| Group | Direction | Contents |
| --- | --- | --- |
| Talker | CUC to CNC | StreamID, stream rank, end-station interfaces (MAC address, interface name), data frame specification, traffic specification, user-to-network requirements, interface capabilities |
| Listener | CUC to CNC | StreamID, end-station interfaces, user-to-network requirements, interface capabilities |
| Status | CNC to CUC | StreamID, talker and listener status, accumulated latency, interface configuration (what each end station must apply), failed interfaces, failure code |

| Element | Content |
| --- | --- |
| Data frame specification | How frames are identified: destination and source MAC addresses, VLAN tag (VLAN ID and PCP), or IPv4 and IPv6 tuples |
| Traffic specification | Interval (a rational number), maximum frames per interval, maximum frame size, transmission selection, and an optional time-aware block with earliest transmit offset, latest transmit offset, and jitter |
| User-to-network requirements | Number of seamless trees (FRER paths) and maximum latency |
| Interface capabilities | Whether the interface can tag VLANs and which FRER stream identification and sequence types it supports |
| Talker status | None, ready, or failed |
| Listener status | None, ready, partial failed, or failed |

The CNC's reply gives the CUC the values that the end stations must apply. These include the VLAN and priority to use and, for scheduled traffic, the **time-aware offset** within the interval at which the talker must transmit. The standard also provides YANG definitions of the UNI [Unverified: module names such as `ieee802-dot1q-tsn-config-uni` and exact node names may differ across revisions].

**Example**

The following JSON is an illustrative UNI request for a 250 µs cyclic control stream. Node names and nesting vary by revision, so check the module on the target system.

```json
{
  "ieee802-dot1q-tsn-config-uni:tsn-uni": {
    "stream-list": [{
      "stream-id": "00-11-22-33-44-55:00-01",
      "request": {
        "talker": {
          "stream-rank": { "rank": 0 },
          "end-station-interfaces": [
            { "mac-address": "00-11-22-33-44-55", "interface-name": "eth0" }
          ],
          "data-frame-specification": [
            { "index": 0,
              "ieee802-mac-addresses": { "destination-mac-address": "91-E0-F0-00-FE-01" } },
            { "index": 1,
              "ieee802-vlan-tag": { "priority-code-point": 6, "vlan-id": 100 } }
          ],
          "traffic-specification": {
            "interval": { "numerator": 250, "denominator": 1000000 },
            "max-frames-per-interval": 1,
            "max-frame-size": 128,
            "transmission-selection": 0,
            "time-aware": {
              "earliest-transmit-offset": 0,
              "latest-transmit-offset": 100000,
              "jitter": 0
            }
          },
          "user-to-network-requirements": {
            "num-seamless-trees": 2,
            "max-latency": 50000
          }
        },
        "listener-list": [{
          "index": 0,
          "end-station-interfaces": [
            { "mac-address": "AA-BB-CC-DD-EE-01", "interface-name": "eth0" }
          ],
          "user-to-network-requirements": { "num-seamless-trees": 2, "max-latency": 50000 }
        }]
      }
    }]
  }
}
```

Here the interval is 250 µs, expressed as 250/1 000 000 s. The latency value is in nanoseconds. A rank of 0 is used for the most important streams [Unverified: confirm rank ordering in the UNI definition].

---

### CNC Functions

| Function | Description | Typical inputs |
| --- | --- | --- |
| Topology discovery | Builds the bridge and link graph, using LLDP neighbor information and management reads | LLDP, device configuration |
| Capability discovery | Learns per-port queue counts, supported gate-control-list length, timer granularity, bridge delays, and which TSN features are present | YANG operational data |
| Path computation | Selects routes and, for redundancy, disjoint paths for each member stream | Topology, constraints, seamless-tree count |
| Admission and resource allocation | Checks link capacity and reserves bandwidth | Traffic specifications |
| Schedule computation | Computes transmit offsets and gate windows so frames arrive without queuing | Stream periods and sizes, delays, clock error |
| Configuration | Writes gate schedules, forwarding entries, stream filters, FRER settings, and class mappings to bridges | YANG models |
| Monitoring and status | Detects failures and returns status to the CUC | Counters, notifications |

#### Delay Model Used for Scheduling

Qcc-style bridge delay objects express how long a frame stays inside a bridge as a part independent of frame length and a part dependent on it. For a frame of length $L$ octets:

$$d_{bridge}=d_{ind}+L\cdot d_{dep}$$

The per-hop delay then combines bridge delay, transmission time, and propagation:

$$d_{hop}=d_{bridge}+\frac{(L+42)\cdot 8}{R}+t_{prop}$$

The offset of a stream's window on consecutive links must satisfy, with $\epsilon$ the synchronization error:

$$o^{(k+1)}\ \ge\ o^{(k)}+d_{hop}^{(k)}+\epsilon$$

If the winning schedule meets $o^{(last)}+t_{tx}-o^{(first)}\le D_{max}$ for each stream, the CNC reports success. Otherwise it reports a failure with the relevant code.

#### Simplified CNC Example

The following Python code is a toy CNC for streams that share one period. It finds a shortest path and assigns first-fit transmit offsets on each link. It deliberately ignores multiple periods and hyperperiods, guard bands, redundancy, and gate-list generation.

```python
from collections import deque

RATE = 1e9
PROP_NS, PROC_NS, EPS_NS = 500, 2000, 200

def tx_ns(payload):
    return round((payload + 42) * 8 / RATE * 1e9)

LINKS = [("T1", "SW1"), ("T2", "SW1"), ("SW1", "SW2"),
         ("SW1", "SW3"), ("SW3", "SW2"), ("SW2", "L1")]
adj = {}
for a, b in LINKS:
    adj.setdefault(a, []).append(b)

busy = {}  # link -> list of (start_ns, end_ns) within the common period

def shortest_path(src, dst):
    q, prev = deque([src]), {src: None}
    while q:
        u = q.popleft()
        if u == dst:
            break
        for v in adj.get(u, []):
            if v not in prev:
                prev[v] = u
                q.append(v)
    path, n = [], dst
    while n is not None:
        path.append(n)
        n = prev[n]
    return path[::-1]

def first_fit(link, earliest, dur, period):
    start = earliest
    for s, e in sorted(busy.get(link, [])):
        if start + dur <= s:
            break
        if start < e:
            start = e
    return start if start + dur <= period else None

def schedule(src, dst, payload, period):
    path, d = shortest_path(src, dst), tx_ns(payload)
    offsets, earliest = [], 0
    for a, b in zip(path, path[1:]):
        start = first_fit((a, b), earliest, d, period)
        if start is None:
            return None
        busy.setdefault((a, b), []).append((start, start + d))
        offsets.append(((a, b), start))
        earliest = start + d + PROP_NS + PROC_NS + EPS_NS
    return path, offsets, offsets[-1][1] + d - offsets[0][1]

for sid, src in [("s1", "T1"), ("s2", "T2")]:
    path, offsets, latency = schedule(src, "L1", 128, 250_000)
    print(sid, " -> ".join(path))
    for (a, b), off in offsets:
        print(f"   {a}->{b}: offset {off} ns")
    print(f"   worst-case latency {latency} ns")
```

**Output**



```
s1 T1 -> SW1 -> SW2 -> L1
   T1->SW1: offset 0 ns
   SW1->SW2: offset 4060 ns
   SW2->L1: offset 8120 ns
   worst-case latency 9480 ns
s2 T2 -> SW1 -> SW2 -> L1
   T2->SW1: offset 0 ns
   SW1->SW2: offset 5420 ns
   SW2->L1: offset 9480 ns
   worst-case latency 10840 ns
```

The second stream is pushed back by one frame time on the shared link, and its later offsets follow. A production CNC additionally generates a gate control list from these windows, adds guard bands or relies on frame preemption, and handles different periods through a hyperperiod.

---

### Configuration Protocols and Data Models

The CNC configures bridges through standard management interfaces:

| Protocol | Use |
| --- | --- |
| NETCONF (RFC 6241) over SSH (RFC 6242) or TLS (RFC 7589) | Transactional configuration with candidate datastores and commit, typically on TCP port 830 |
| RESTCONF (RFC 8040) | HTTP-based access to the same YANG data |
| YANG (RFC 7950) | Data modeling language for configuration and operational state |
| LLDP (IEEE 802.1AB) | Neighbor discovery for topology |
| SNMP | Legacy management, with MIBs for some features |

| YANG module (name as commonly cited) | Source standard | Purpose |
| --- | --- | --- |
| `ietf-interfaces` | RFC 8343 | Interface tree to which TSN data is attached |
| `ieee802-dot1q-bridge` | IEEE 802.1Qcp | Bridge, VLAN, and filtering database configuration |
| `ieee802-dot1q-sched` | IEEE 802.1Qcw | Time-Aware Shaper gate parameters |
| `ieee802-dot1q-preemption` | IEEE 802.1Qcw | Frame preemption |
| `ieee802-dot1q-psfp` | IEEE 802.1Qcw | Per-stream filtering and policing |
| `ieee802-dot1cb-frer`, `ieee802-dot1cb-stream-identification` | IEEE 802.1CBcv | Redundancy and stream identification |
| `ieee802-dot1ab-lldp` | IEEE 802.1ABcu | LLDP management |
| `ieee802-dot1q-tsn-config-uni` | IEEE 802.1Qcc | UNI between CUC and CNC |

[Unverified: module names, namespaces, and revision dates should be checked against the YANG catalog and the device's advertised capabilities.]

**Example**

The following Python code uses `ncclient` (`pip install ncclient`) to push a 1 ms Time-Aware Shaper schedule to one bridge port. The XML follows the general structure of the Qbv YANG module. Node names, namespaces, and identity names vary by revision and vendor, so confirm them against the device.

```python
from ncclient import manager

CONFIG = """
<config xmlns="urn:ietf:params:xml:ns:netconf:base:1.0">
  <interfaces xmlns="urn:ietf:params:xml:ns:yang:ietf-interfaces">
    <interface>
      <name>swp1</name>
      <bridge-port xmlns="urn:ieee:std:802.1Q:yang:ieee802-dot1q-bridge">
        <gate-parameter-table xmlns="urn:ieee:std:802.1Q:yang:ieee802-dot1q-sched">
          <gate-enabled>true</gate-enabled>
          <admin-gate-states>255</admin-gate-states>
          <admin-base-time>
            <seconds>1791200000</seconds>
            <nanoseconds>0</nanoseconds>
          </admin-base-time>
          <admin-cycle-time>
            <numerator>1000000</numerator>
            <denominator>1000000000</denominator>
          </admin-cycle-time>
          <admin-control-list>
            <gate-control-entry>
              <index>0</index>
              <operation-name>set-gate-states</operation-name>
              <time-interval-value>100000</time-interval-value>
              <gate-states-value>128</gate-states-value>
            </gate-control-entry>
            <gate-control-entry>
              <index>1</index>
              <operation-name>set-gate-states</operation-name>
              <time-interval-value>887000</time-interval-value>
              <gate-states-value>127</gate-states-value>
            </gate-control-entry>
            <gate-control-entry>
              <index>2</index>
              <operation-name>set-gate-states</operation-name>
              <time-interval-value>13000</time-interval-value>
              <gate-states-value>0</gate-states-value>
            </gate-control-entry>
          </admin-control-list>
          <config-change>true</config-change>
        </gate-parameter-table>
      </bridge-port>
    </interface>
  </interfaces>
</config>
"""

with manager.connect(host="192.0.2.11", port=830, username="cnc",
                     key_filename="/etc/cnc/id_ed25519",
                     hostkey_verify=True) as m:
    if not any("ieee802-dot1q-sched" in c for c in m.server_capabilities):
        raise SystemExit("device does not advertise the Time-Aware Shaper YANG module")
    m.edit_config(target="running", config=CONFIG)
```

The three entries sum to 1 000 000 ns, matching the cycle time. The base time is a placeholder, and in practice the CNC computes a future instant common to all bridges.

---

### End-to-End Workflow (Fully Centralized)

```mermaid
sequenceDiagram
    participant T as Talker
    participant L as Listener
    participant U as CUC
    participant C as CNC
    participant B as Bridges
    C->>B: Discover topology and capabilities (LLDP, YANG reads)
    T->>U: Application requirements for a stream
    L->>U: Application requirements to receive the stream
    U->>C: UNI request with Talker and Listener groups
    C->>C: Compute paths, admission, schedule
    C->>B: Configure gates, forwarding, filters, FRER (NETCONF)
    B-->>C: Configuration accepted, activation time
    C-->>U: Status group with offsets, VLAN, accumulated latency
    U->>T: Apply transmit offset, VLAN, priority, DA
    U->>L: Apply receive configuration
    Note over T,L: Streams run according to the schedule
```

1. **Discovery.** The CNC builds a model of topology and per-device capabilities before any request arrives.
2. **Request.** The CUC translates application needs into Talker and Listener groups. Requests are often batched during engineering so the schedule can be optimized globally.
3. **Computation.** The CNC allocates paths and bandwidth and computes schedules and filter and FRER settings. It rejects requests it cannot satisfy and returns failure information.
4. **Bridge configuration.** The CNC writes configuration to all affected bridges. NETCONF candidate datastores and *confirmed commit* (a commit that rolls back unless confirmed within a timeout) reduce the risk of leaving the network half configured [Unverified: confirm that the target devices support these NETCONF capabilities].
5. **Activation.** Time-aware schedules take effect at an administrative base time that is the same on all devices, so every hop changes at the same instant. The previous cycle may be extended to avoid a truncated cycle.
6. **End-station configuration.** The CUC applies the returned parameters, and the talker starts transmitting at its assigned offset.
7. **Monitoring.** Status and counters are monitored, and any change in topology or streams triggers recomputation.

---

### Static and Dynamic Reservation

| Aspect | Engineering-time (planned) | Run-time (dynamic) |
| --- | --- | --- |
| When streams are defined | During system design or commissioning | While the system is operating |
| Typical model | Fully centralized, batch computation | Fully distributed, or centralized with incremental updates |
| Strengths | Global optimization, predictable schedules | Flexibility, plug-and-play |
| Weaknesses | Changes require recomputation and coordinated activation | Hard to keep a global schedule consistent. Soft state causes refresh traffic |
| Typical domain | Factory automation, motion control | Audio and video production, ad-hoc connections |

Incremental changes to a scheduled network are tricky. Adding one stream may force other streams to move, and moving an active stream requires coordination between bridge activation and end-station behavior. Many designs reserve spare windows or recompute and activate in a maintenance window.

---

### Interaction with Other TSN Mechanisms

| Mechanism | Relationship to reservation and configuration |
| --- | --- |
| IEEE 802.1AS (gPTP) | Supplies the common time base that scheduled configurations depend on. The CNC must know its achievable accuracy as the term $\epsilon$ in schedule computation |
| IEEE 802.1Qbv (Time-Aware Shaper) | The CNC writes gate control lists, base time, and cycle time per port |
| IEEE 802.1Qbu and IEEE 802.3br (frame preemption) | The CNC marks classes as express or preemptable and accounts for the smaller guard bands |
| IEEE 802.1Qci (per-stream filtering and policing) | The CNC creates stream filters, stream gates, and meters so each stream stays within its declared traffic specification |
| IEEE 802.1CB (FRER) | The CNC computes disjoint paths according to the requested number of seamless trees and configures splitting and recovery |
| IEEE 802.1Qav (Credit-Based Shaper) | SRP and the centralized models derive idle slopes from reserved bandwidth |

---

### Industrial Context and Evolution

The IEC/IEEE 60802 TSN profile for industrial automation specifies how TSN features, including a centralized configuration approach with CUC and CNC, are used in factory networks [Unverified: check the current publication status and revision]. Industrial protocol ecosystems, such as OPC UA FX and PROFINET, define how controllers and engineering tools provide the CUC role and how they exchange stream information [Inference: the exact mapping differs between protocols].

Newer work addresses the limits of SRP and the original configuration model:

- **IEEE 802.1CS (Link-local Registration Protocol, LRP)** is a registration protocol intended to scale better than MRP [Unverified: confirm the publication year].
- **IEEE 802.1Qdd (Resource Allocation Protocol, RAP)** is a distributed reservation protocol based on LRP, intended to succeed MSRP [Unverified: confirm the status].
- **IEEE 802.1Qdj (Configuration Enhancements for TSN)** extends the configuration models [Unverified: confirm the status and content].

---

### Security Considerations

- **Authenticate and encrypt management traffic.** Use NETCONF over SSH or TLS, and restrict who may write configuration with the NETCONF Access Control Model (NACM, RFC 8341).
- **Protect the CUC and CNC.** A compromised CNC can reconfigure the whole network, so isolate and monitor it.
- **MSRP is unauthenticated.** A rogue talker can claim reservations. Use port-level controls and policing, and prefer centralized models where the CNC validates requests.
- **Enforce traffic contracts.** Per-stream policing prevents an authorized stream from exceeding its declared specification and affecting others.
- **Align with security standards.** Industrial deployments typically map these controls onto IEC 62443 zones and conduits.

---

### Verification and Troubleshooting

1. **Compare declared and configured values.** Check that the bandwidth, VLAN, priority, and offsets returned in the Status group match what is on the devices.
2. **Inspect Talker Failed and Status failure codes.** They name the failing bridge or interface and the cause.
3. **Check time synchronization.** A schedule is only valid if clock error stays within the assumed bound.
4. **Verify capability limits.** Gate-list length, number of queues, and number of stream filters differ between devices, and a schedule may exceed them.
5. **Confirm activation.** Check that the operational parameters equal the administrative parameters on every device after the base time passes.
6. **Check end-station behavior.** Frames sent outside their transmit window wait for the next cycle, which appears as periodic latency steps.
7. **Test failure scenarios.** Remove a path or a bridge and confirm that redundancy works and that status reporting reflects the loss.
8. **Look for missing or stale state.** In SRP, forwarding and shaper state disappears when declarations age out, for example after a brief link loss.

---

### Limitations and Trade-offs

- **Central points of failure.** The CNC and CUC are control-plane dependencies. Running traffic continues without them, but changes and recovery from some faults do not.
- **Computation cost.** Schedule synthesis is NP-hard in general, so large networks rely on heuristics or accept sub-optimal results.
- **Interoperability.** Support for the YANG modules and the UNI varies between vendors and device generations.
- **Capacity headroom.** Reservation cannot create bandwidth. Guard bands, windows, and redundancy consume capacity.
- **Delay model accuracy.** Schedules are only as safe as the bridge delay data they use, so verify with measurement.
- **Change management.** Moving a running scheduled stream needs coordinated activation across many devices.

**Conclusion**

Stream reservation connects application requirements to network resources. SRP provides a distributed, bandwidth-oriented mechanism suited to plug-and-play networks, while IEEE 802.1Qcc generalizes the idea with three configuration models: fully distributed, centralized network with distributed user, and fully centralized. In industrial cyber-physical systems the fully centralized model prevails, because a CUC and CNC with the UNI, NETCONF or RESTCONF, and YANG can compute paths and schedules with global knowledge. They then configure shapers, filters, and redundancy consistently across all devices. The guarantees depend on accurate device capability and delay data, tight time synchronization, coordinated activation, and secured management interfaces.

**Related Topics**

- IEEE 802.1Qbv Time-Aware Shaper scheduling and gate control lists
- Schedule synthesis with SMT, ILP, and heuristic algorithms
- IEEE 802.1Qci Per-Stream Filtering and Policing configuration
- IEEE 802.1CB FRER and seamless tree computation
- IEEE 802.1AS (gPTP) time synchronization and its error budget
- NETCONF, RESTCONF, and YANG for bridge management
- LLDP-based topology discovery
- MRP, MSRP, MVRP, and MMRP internals
- IEEE 802.1CS (LRP) and IEEE 802.1Qdd (RAP)
- IEC/IEEE 60802 TSN profile and OPC UA FX configuration
- Security of TSN management planes with NACM and IEC 62443
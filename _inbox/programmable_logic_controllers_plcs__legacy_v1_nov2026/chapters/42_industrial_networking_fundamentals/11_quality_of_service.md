## Quality of Service


### Introduction and Industrial Context

An Ethernet network carries many kinds of traffic over the same links and switches: cyclic I/O between PLCs and field devices, motion control, safety data, alarms, HMI and SCADA polling, video, engineering downloads, backups, and management traffic. When a link or switch queue is lightly loaded, all of it passes without trouble. When a link becomes **congested**, frames queue up, wait, and eventually get dropped. A firmware download can then delay a time-critical I/O frame, and the controller may report a connection timeout.

**Quality of Service (QoS)** is the set of mechanisms that decide which traffic gets served first, how much bandwidth each class receives, and which frames are dropped when queues overflow. QoS does not create bandwidth. It decides who waits when there is not enough bandwidth at that moment.

Concepts this topic builds on:

- An **802.1Q VLAN tag** is a 4-byte field inserted into an Ethernet frame. It carries a 12-bit VLAN ID and a 3-bit **Priority Code Point (PCP)**, which holds a priority value from 0 to 7 (IEEE 802.1p).
- The **IPv4 header** has an 8-bit Type of Service byte, now called the **Differentiated Services (DS) field**. Its upper 6 bits are the **Differentiated Services Code Point (DSCP)**, and its lower 2 bits are used for Explicit Congestion Notification (ECN).
- A **switch egress queue** holds frames waiting to leave a port. Switches typically offer between 2 and 8 queues per port, and a scheduler chooses which queue to serve next.

QoS questions appear in many PLC projects: an I/O connection that times out only while a laptop transfers a project file, a drive that faults when a camera stream starts, or a SCADA system that slows down during backups.

> Features, queue counts, default behavior, command syntax, and menu names vary by vendor, model, and firmware. Confirm details in the manufacturer's documentation for the exact equipment in use.

**Key Points**

- QoS only matters when congestion occurs. On an uncongested link, it has no visible effect.
- QoS cannot fix an undersized network. Plan bandwidth first, then use QoS to protect critical traffic during bursts.
- The usual sequence is classify, mark, police, queue, schedule, and shape.
- Layer 2 priority (PCP) exists only in tagged frames and is lost when a packet is routed. Layer 3 priority (DSCP) travels end to end unless a device rewrites it.
- Marking is only a request. A switch must be configured to honor the markings and to map them to queues.
- Time-critical applications that cannot tolerate queuing delay may need deterministic mechanisms, such as PROFINET IRT or Time-Sensitive Networking (TSN), rather than priority queuing alone.

---

### QoS Metrics

| Metric | Definition | Industrial relevance |
| --- | --- | --- |
| Bandwidth (throughput) | Data rate available to a flow or class | Must cover the sum of cyclic and bulk traffic with headroom |
| Latency (delay) | Time for a frame to travel from sender to receiver | Affects control loop response and motion synchronization |
| Jitter | Variation in latency between successive frames | Cyclic I/O and motion need steady arrival times |
| Packet loss | Fraction of frames discarded | Consecutive losses can exceed the connection timeout and trip a fault |

The end-to-end delay of a frame is the sum of the delays at each hop:

$$D_{e2e} = \sum_{i=1}^{N}\left(d_{ser,i} + d_{queue,i} + d_{proc,i} + d_{prop,i}\right)$$

| Term | Meaning |
| --- | --- |
| $d_{ser}$ | Serialization delay, the time to clock the frame onto the wire |
| $d_{queue}$ | Time spent waiting in an egress queue (the only term QoS controls) |
| $d_{proc}$ | Switch processing and forwarding time |
| $d_{prop}$ | Propagation delay, roughly $5\,\mu s$ per km in copper or fiber |

On short plant links, propagation is negligible. Serialization and queuing dominate.

**Example: serialization delay**

A maximum-size tagged frame is 1522 bytes. On the wire it also needs an 8-byte preamble and a 12-byte interframe gap, so it occupies 1542 byte times:

$$d_{ser} = \frac{(1522 + 20) \times 8}{R}$$

At $R = 100\ \text{Mbit/s}$:

$$d_{ser} = \frac{12336}{100 \times 10^{6}} \approx 123.4\ \mu s$$

At $R = 1\ \text{Gbit/s}$ it is about $12.3\ \mu s$.

**Why this matters even with priority queuing:** standard Ethernet transmission is **non-preemptive**. If a large low-priority frame has already started transmitting when a high-priority frame arrives, the high-priority frame must wait for the large frame to finish. At each 100 Mbit/s hop, this adds up to about $123\ \mu s$ of blocking. Across 5 such hops the worst-case blocking from this effect alone is about $617\ \mu s$. This is why very tight timing requirements lead to frame preemption (IEEE 802.1Qbu with IEEE 802.3br) or scheduled transmission (IEEE 802.1Qbv), which are described later.

**Relationship to connection timeouts**

Cyclic I/O connections are supervised by a watchdog. The tolerated silence is typically the update interval multiplied by a configurable factor. For example, an update interval of 10 ms with a timeout multiplier of 4 tolerates 40 ms without data before the connection faults. Short congestion bursts that drop several consecutive frames can exceed this window, which is exactly what QoS aims to prevent.

---

### Industrial Traffic Classes

| Traffic class | Typical examples | Sensitivity |
| --- | --- | --- |
| Network control | Spanning tree BPDUs, link aggregation, ring protocol frames, routing protocol hellos | Loss can destabilize the whole network |
| Time synchronization | IEEE 1588 PTP and IEEE 802.1AS (gPTP) messages | Extremely sensitive to jitter |
| Real-time cyclic I/O | PROFINET RT, EtherNet/IP implicit I/O, other cyclic protocols | Low latency, low jitter, low loss |
| Motion control | Servo synchronization and drive setpoints | Very low jitter, often scheduled |
| Safety | Safety protocols running over standard Ethernet transport | Treated like real-time traffic, with detection of delay and loss at the protocol level |
| Alarms and events | PROFINET alarms, controller-to-HMI alarm messages | Moderate delay tolerance, must not be lost |
| Interactive supervisory | HMI and SCADA polling, explicit messaging, OPC UA client sessions | Tolerates delay in the order of tens to hundreds of ms |
| Streaming video | Camera and vision streams | High bandwidth, moderately loss and jitter sensitive |
| Best effort | General IT traffic, web browsing, laptops | Elastic |
| Bulk and background | Backups, firmware downloads, project transfers, logging uploads | Throughput matters, delay does not |

---

### QoS Models

| Model | Description | Industrial use |
| --- | --- | --- |
| Best effort | All frames treated equally, first in first out | Default, adequate on lightly loaded networks |
| Integrated Services (IntServ, RSVP) | Per-flow reservations signaled end to end | Rare in plants, poor scalability |
| Differentiated Services (DiffServ) | Traffic is grouped into a few classes, marked, and given per-hop treatment | Dominant model for routed networks |
| IEEE 802.1p class of service | Priority in the VLAN tag drives queue selection at Layer 2 | Standard on managed industrial switches |
| Deterministic scheduling (TSN, PROFINET IRT) | Time slots or guaranteed bandwidth reserved for critical streams | Used where priority queuing cannot meet the timing needs |

---

### Classification and Marking

**Classification** identifies which class a frame belongs to, using fields such as the incoming port, VLAN, PCP, DSCP, source and destination address, protocol, and port number. **Marking** writes the class into the frame, either as PCP (Layer 2) or DSCP (Layer 3), so downstream devices can act without repeating the classification.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" font-family="monospace">
<rect x="0" y="0" width="800" height="300" fill="#ffffff" />
<text x="400" y="24" font-size="16" text-anchor="middle" fill="#111111" font-weight="bold">QoS Marking Fields: DS Field and 802.1Q TCI (svg_diagram)</text>
<text x="20" y="54" font-size="13" fill="#111111">IPv4 DS field (8 bits, 80 px per bit)</text>
<rect x="20" y="62" width="480" height="44" fill="#cfe3ff" stroke="#111111" />
<rect x="500" y="62" width="160" height="44" fill="#e6e6e6" stroke="#111111" />
<text x="260" y="90" font-size="15" text-anchor="middle" fill="#111111">DSCP (6 bits)</text>
<text x="580" y="90" font-size="15" text-anchor="middle" fill="#111111">ECN (2 bits)</text>
<text x="20" y="130" font-size="13" fill="#111111">Example: DSCP 46 (EF) = 101110, DS byte = 10111000 = 0xB8</text>
<text x="20" y="170" font-size="13" fill="#111111">802.1Q Tag Control Information (16 bits, 40 px per bit)</text>
<rect x="20" y="178" width="120" height="44" fill="#ffd9b3" stroke="#111111" />
<rect x="140" y="178" width="40" height="44" fill="#e6e6e6" stroke="#111111" />
<rect x="180" y="178" width="480" height="44" fill="#9cc2ff" stroke="#111111" />
<text x="80" y="206" font-size="15" text-anchor="middle" fill="#111111">PCP (3)</text>
<text x="160" y="206" font-size="13" text-anchor="middle" fill="#111111">DEI</text>
<text x="420" y="206" font-size="15" text-anchor="middle" fill="#111111">VLAN ID (12 bits)</text>
<text x="20" y="250" font-size="13" fill="#111111">PCP: Layer 2 priority, exists only in tagged frames, lost when a packet is routed.</text>
<text x="20" y="272" font-size="13" fill="#111111">DSCP: Layer 3 priority, carried end to end unless a device rewrites it.</text>
</svg>

#### Layer 2: 802.1p Priority Code Point

The PCP has 8 values. The IEEE 802.1Q standard recommends the following traffic type names. Note that PCP 1 is treated as lower priority than PCP 0.

| PCP | Recommended traffic type (IEEE 802.1Q) | Relative priority |
| --- | --- | --- |
| 1 | Background | Lowest |
| 0 | Best effort (default) | Low |
| 2 | Excellent effort |  |
| 3 | Critical applications |  |
| 4 | Video |  |
| 5 | Voice |  |
| 6 | Internetwork control |  |
| 7 | Network control | Highest |

Industrial protocols reuse these values for their own purposes. PROFINET real-time cyclic frames, for example, are normally sent with VLAN priority 6.

**Limits of PCP:**

- PCP is carried only in **tagged** frames. A frame leaving a switch on an untagged access port has no PCP, so the priority is lost on that final hop unless the switch maps it to the egress queue first.
- A **priority-tagged frame** is a frame with VLAN ID 0 and a nonzero PCP. It carries priority without belonging to a specific VLAN. Support for priority-tagged frames varies by device. [Unverified: confirm with the vendor how each switch and end device handle VID 0 frames.]
- PCP does not survive routing, because the router builds a new Layer 2 header for each hop.

#### Layer 3: DSCP

The DS field gives 64 possible DSCP values. The standard defines the following groups of per-hop behaviors (PHB).

| PHB group | DSCP values | Meaning |
| --- | --- | --- |
| Default (best effort) | 0 | No special treatment |
| Class Selector (CS0 to CS7) | $8n$, so 0, 8, 16, 24, 32, 40, 48, 56 | Backward compatible with the older 3-bit IP Precedence. The upper 3 bits equal $n$ |
| Expedited Forwarding (EF) | 46 | Low loss, low latency, low jitter. Intended for the most delay-sensitive traffic |
| Assured Forwarding (AFxy) | $8x + 2y$ | Four classes ($x = 1$ to $4$), each with three drop precedences ($y = 1$ to $3$) |

$$DSCP_{AFxy} = 8x + 2y$$

| Class | Low drop (y=1) | Medium drop (y=2) | High drop (y=3) |
| --- | --- | --- | --- |
| AF1x | AF11 = 10 | AF12 = 12 | AF13 = 14 |
| AF2x | AF21 = 18 | AF22 = 20 | AF23 = 22 |
| AF3x | AF31 = 26 | AF32 = 28 | AF33 = 30 |
| AF4x | AF41 = 34 | AF42 = 36 | AF43 = 38 |

Within an AF class, higher drop precedence means that frames are discarded sooner under congestion.

**Example**

For DSCP 34 (AF41): $8 \times 4 + 2 \times 1 = 34$. In binary, $34 = 100010$, and the DS byte is $100010\,00 = 0x88$.

#### Relationship Between PCP and DSCP

Many switches translate between the two. The most common default mapping copies the upper 3 bits of DSCP (the class selector value) to PCP, and vice versa. DSCP 46 maps to PCP 5, and DSCP 48 maps to PCP 6. The mapping is configurable on most managed switches, and defaults differ between vendors.

#### Industrial Protocol Markings

| Protocol | Marking behavior | Notes |
| --- | --- | --- |
| PROFINET RT (cyclic) | VLAN priority 6 | Layer 2 only, no DSCP. The switches in the path must honor PCP |
| PROFINET alarms | Commonly a lower VLAN priority than cyclic data, often 5 | [Unverified: confirm the exact values in the PROFINET specification and the vendor guide] |
| PROFINET non-real-time (TCP/IP) | Best effort, priority 0 | Standard IP traffic |
| PROFINET IRT | Scheduled time slots | Needs IRT-capable switches, with reserved bandwidth, not simple priority queuing |
| EtherNet/IP I/O and messaging | DSCP values set through the CIP QoS object, with documented default values for each traffic type | [Unverified: ODVA publishes recommended defaults, commonly cited as 59 for PTP event messages, 47 for PTP general and scheduled I/O, 55 for urgent I/O, 43 for high-priority I/O, 31 for low-priority I/O, and 27 for explicit messages. Confirm against the current CIP specification and device documentation] |
| Modbus TCP | Usually unmarked | The sender needs to be configured, or the edge switch must classify by port 502 |
| OPC UA | Unmarked by default in most stacks | Classify by address, port, or application if prioritization is needed |
| IEEE 1588 PTP | Profile dependent | Time sync messages generally receive the highest priority. Follow the PTP profile in use |

[Inference: because marks are applied by the end device, a device that does not support marking relies on the edge switch to classify and mark its traffic by port, address, or protocol.]

#### Trust Boundaries

A **trust boundary** is the point in the network where markings begin to be believed. Without one, any device could mark its traffic as high priority and starve legitimate traffic.

| Port type | Typical policy |
| --- | --- |
| Port to a controlled industrial device (PLC, drive, I/O) that marks correctly | Trust the incoming marking (trust DSCP or trust CoS) |
| Port to a device that does not mark, or marks unpredictably | Do not trust. Classify by port, address, or protocol, and set the marking at the switch |
| Port to a laptop, camera, or any user device | Do not trust. Reset to best effort, or mark as appropriate |
| Inter-switch trunk inside the plant | Trust, so markings continue across the network |
| Boundary between zones, or between the plant and the enterprise network | Re-mark at the boundary, and map to the neighbor's policy |

```mermaid
flowchart LR
    PLC["PLC - marks I/O traffic"] -->|"Trusted port - keep marking"| ACC["Access switch"]
    LAP["Engineering laptop"] -->|"Untrusted port - reset to best effort"| ACC
    CAM["Camera"] -->|"Untrusted port - mark as video class"| ACC
    ACC -->|"Trusted trunk"| CORE["Core Layer 3 switch"]
    CORE -->|"Boundary - re-mark per policy"| FW["Firewall to enterprise network"]
```

Firewalls and NAT devices may preserve, rewrite, or clear DSCP values depending on configuration. Verify behavior at every boundary.

---

### The QoS Pipeline

```mermaid
flowchart LR
    A["Frame arrives at ingress port"] --> B["Classify - port, PCP, DSCP, ACL"]
    B --> C["Mark or re-mark - PCP and DSCP"]
    C --> D["Police - limit rate, drop or re-mark excess"]
    D --> E["Map to egress queue"]
    E --> F["Congestion control - tail drop or WRED"]
    F --> G["Scheduler - strict priority, WRR, or DWRR"]
    G --> H["Shaper - optional rate limit on egress"]
    H --> I["Frame transmitted"]
```

Each stage has a distinct job:

| Stage | Purpose |
| --- | --- |
| Classification | Decide which class the frame belongs to |
| Marking | Record the class in PCP or DSCP so later hops can use it |
| Policing | Enforce a maximum rate on a class, dropping or re-marking excess traffic |
| Queue mapping | Select an egress queue based on the marking |
| Congestion control | Decide which frames to discard when a queue fills |
| Scheduling | Decide which queue to serve next |
| Shaping | Smooth traffic to a configured rate by delaying excess frames |

---

### Queuing and Scheduling

Each egress port has several queues. The scheduler decides which one transmits next.

| Scheduler | Behavior | Strengths | Risks |
| --- | --- | --- | --- |
| FIFO | One queue, first in first out | Simple | No differentiation |
| Strict priority (SP) | A higher queue is always served before a lower queue | Lowest latency for the top class | Can starve lower queues if the top class carries too much traffic |
| Weighted Round Robin (WRR) | Queues are served in turn, with a number of frames per turn proportional to the weight | Guarantees a share to each queue | Share is by frame count, so it is unfair with mixed frame sizes |
| Deficit Weighted Round Robin (DWRR) | Like WRR but accounts for bytes using a deficit counter | Fair with mixed frame sizes | Slightly more complex |
| Weighted Fair Queuing (WFQ) | Per-flow fairness with weights | Fine granularity | Often found on routers, less on industrial switches |
| SP plus WRR/DWRR hybrid | The top queue is strict priority, the rest share bandwidth by weight | Common design: protects real-time traffic while preventing starvation of other classes | The strict priority queue still needs a rate limit |

```mermaid
flowchart TB
    subgraph IN["Frames classified by PCP"]
        P7["PCP 6 and 7"]
        P5["PCP 4 and 5"]
        P0["PCP 0, 2, and 3"]
        P1["PCP 1"]
    end
    P7 --> Q3["Queue 3 - strict priority"]
    P5 --> Q2["Queue 2 - weight 50"]
    P0 --> Q1["Queue 1 - weight 40"]
    P1 --> Q0["Queue 0 - weight 10"]
    Q3 --> S["Scheduler: Queue 3 first, then Q2, Q1, Q0 by weight"]
    Q2 --> S
    Q1 --> S
    Q0 --> S
    S --> OUT["Egress port"]
```

**Example: four-queue plan (illustrative, not a standard)**

| Queue | PCP values | Traffic | Scheduling |
| --- | --- | --- | --- |
| 3 | 6, 7 | Real-time control and network control | Strict priority, with a limit on its rate |
| 2 | 4, 5 | HMI alarms, video, interactive supervisory | Weighted, 50 percent of the remaining bandwidth |
| 1 | 0, 2, 3 | Best effort and general traffic | Weighted, 40 percent of the remaining bandwidth |
| 0 | 1 | Bulk and background | Weighted, 10 percent of the remaining bandwidth |

#### Queue Count Mismatch

If a switch has fewer queues than the 8 PCP values, several PCP values share a queue. Two switches from different vendors, or different models from one vendor, may map the same PCP to different queues. Always check the PCP-to-queue map on every switch in the path, because a mismatch breaks end-to-end behavior.

#### Starvation and the Strict Priority Queue

If everything is marked high priority, strict priority gives no benefit, and it can starve all other queues. Keep the strict priority class small in volume, and limit its rate with a policer or shaper. Cyclic I/O is a good fit because its bandwidth is small and predictable.

---

### Congestion Management

When a queue fills, the switch must drop frames. The behavior depends on the policy.

| Policy | Behavior | Notes |
| --- | --- | --- |
| Tail drop | Drops arriving frames once the queue is full | Simple. Can cause TCP flows to back off simultaneously (global synchronization) |
| Weighted Random Early Detection (WRED) | Begins dropping random frames before the queue is full, with a higher probability for higher drop precedence (such as AF13 before AF11) | Smooths TCP behavior and enforces drop precedence. Mostly on routers and Layer 3 switches |
| Per-queue buffer limits | Each queue gets a limited share of the buffer | Prevents bulk traffic from consuming the whole buffer |

**Where congestion typically starts in a plant:**

- **Speed mismatch:** traffic entering from a 1 Gbit/s uplink and leaving on a 100 Mbit/s device port.
- **Many-to-one:** many producers sending to one consumer or one uplink at the same time.
- **Microbursts:** short bursts at line rate that fill a small buffer, even though average utilization is low.
- **Multicast flooding:** multicast frames copied to many ports when multicast is not controlled.
- **Loops and storms:** broadcast storms saturate every link.

---

### Policing and Shaping

Both mechanisms limit the rate of a class. They differ in how they treat excess traffic.

| Feature | Policing | Shaping |
| --- | --- | --- |
| Action on excess | Drops the frame, or re-marks it to a lower class | Buffers the frame and releases it later |
| Effect on delay | None added | Adds delay |
| Effect on traffic pattern | Bursts are cut off | Output is smoothed |
| Typical location | Ingress | Egress |
| Typical use | Protect the network from an excessive source, limit a strict priority class | Match the rate of a slower link or a contracted rate |

Both are usually built on a **token bucket**.

| Parameter | Meaning |
| --- | --- |
| CIR (committed information rate) | The rate at which tokens are added, in bit/s |
| CBS (committed burst size) | The bucket depth, in bytes. It sets how large a burst is tolerated |

The token count at time $t$ is:

$$b(t) = \min\left(B,\ b(t_0) + R\,(t - t_0)\right)$$

Here $B$ is the bucket depth (CBS) and $R$ is the fill rate (CIR). A frame of length $L$ **conforms** if $b \geq L$, and the tokens are then reduced by $L$. Otherwise the frame **exceeds** and is dropped, re-marked, or delayed.

**Example**

Police a stream with $R = 1$ Mbit/s ($125$ bytes per millisecond) and $B = 3000$ bytes. A source sends one 1000-byte frame every 4 ms, an offered rate of 2 Mbit/s. Tokens arrive at 500 bytes per 4 ms interval. The first five frames drain the initial 3000-byte burst allowance. After that, the bucket refills only 500 bytes per interval, so about half the remaining frames are dropped. Sustained throughput settles at the 1 Mbit/s committed rate.

---

### Time-Sensitive Networking and Deterministic Mechanisms

When even a few hundred microseconds of jitter is unacceptable, priority queuing alone may not suffice, because of non-preemptive blocking and shared queues. A family of IEEE standards, together called **Time-Sensitive Networking (TSN)**, adds deterministic behavior to standard Ethernet.

| Standard | Name | Purpose |
| --- | --- | --- |
| IEEE 802.1AS | Timing and synchronization (gPTP) | Shared network time that other TSN features rely on |
| IEEE 802.1Qbv | Time-Aware Shaper | Opens and closes queue gates on a repeating schedule, so critical frames travel in reserved time windows |
| IEEE 802.1Qbu with IEEE 802.3br | Frame preemption | A high-priority frame can interrupt a low-priority frame in progress, which removes the large-frame blocking delay |
| IEEE 802.1Qav | Credit-Based Shaper | Bandwidth reservation for audio and video style streams |
| IEEE 802.1CB | Frame Replication and Elimination for Reliability | Sends duplicate frames over disjoint paths to avoid loss |
| IEEE 802.1Qcc | Stream reservation and configuration | Central configuration of stream paths and schedules |
| IEC/IEEE 60802 | TSN profile for industrial automation | Selects and constrains TSN features for industrial use. [Unverified: confirm the current publication status and the feature set in the standard] |

**Comparison with legacy deterministic approaches**

| Approach | Method | Limitation |
| --- | --- | --- |
| PROFINET IRT | Reserved isochronous time slots, requires IRT-capable switch hardware | Proprietary scheduling in the switches, planned by the engineering tool |
| EtherCAT | A single frame passes through every device on the line, with processing on the fly | Dedicated topology and hardware |
| Priority queuing with strict priority | Standard queue behavior | Subject to the blocking delay of one maximum-size frame per hop |
| TSN | Standardized scheduling, preemption, and synchronization | Requires TSN-capable switches and end devices, and careful configuration |

[Inference: most existing plants run on priority-based QoS today, and TSN features appear mainly in newer product generations. Verify each device and switch for the specific TSN features it supports before designing around them.]

---

### Design Procedure

1. **Inventory the traffic.** List every flow, its source and destination, protocol, packet size, update rate, and the delay and loss it tolerates.
2. **Estimate the load.** Compute per-flow and aggregate bandwidth for each link, especially uplinks and links to slower devices.
3. **Define a small number of classes.** Four to six classes are usually enough. More classes add complexity without benefit.
4. **Choose markings.** Pick PCP and DSCP values for each class. Use the protocol's own defaults where it defines them, so that devices and switches agree.
5. **Define trust boundaries.** Decide where markings are trusted, reset, or re-marked.
6. **Map markings to queues.** Use the same mapping on every switch, adjusting for queue count differences.
7. **Select schedulers and limits.** Use strict priority (with a rate limit) for real-time traffic, and weights for the rest.
8. **Configure endpoints.** Enable and set DSCP or priority on the devices that support it.
9. **Test under load.** Generate bulk traffic while monitoring cyclic connections and jitter.
10. **Document and back up.** Record the class table, marks, queue maps, and switch settings with the project files.

#### Bandwidth Estimate for Cyclic I/O

The load of one cyclic stream is:

$$R = f_{pps} \times L_{wire} \times 8$$

Here $f_{pps}$ is the packets per second (the reciprocal of the update interval) and $L_{wire}$ is the frame size in bytes including preamble, FCS, and gap.

**Example**

Twenty remote I/O devices each exchange a 250-byte on-the-wire frame with the controller every 10 ms, in each direction.

- $f_{pps} = 1/0.010 = 100$ packets per second.
- Each stream: $100 \times 250 \times 8 = 200\,000$ bit/s $= 0.2$ Mbit/s per direction.
- At the controller port: $20 \times 0.2 = 4$ Mbit/s in each direction.
- Utilization: 4 percent of a 100 Mbit/s port, or 0.4 percent of a 1 Gbit/s port.

The average load is small. The real risk is a burst of other traffic filling the queue ahead of these frames, which is what QoS addresses.

---

### Configuration Examples

#### Endpoint Configuration

| Device type | Typical approach |
| --- | --- |
| PROFINET controllers and devices | Priority 6 for real-time cyclic frames is applied by the protocol stack. No marking configuration is usually needed, but the switches must preserve and honor PCP |
| EtherNet/IP devices | Many support the CIP QoS object (class code 0x48), which holds the DSCP values for each traffic type, and a setting that enables DSCP marking. [Unverified: confirm class code, attributes, and tool access for each device in its documentation] |
| Devices that cannot mark | Classify and mark at the edge switch port |
| Engineering laptops and user PCs | Do not trust their markings. Reset at the switch |

#### Conceptual Switch Policy (Cisco IOS XE MQC Style)

Syntax and available features differ across vendors and platforms. The example shows the logic only. It marks EtherNet/IP I/O at the edge and gives it strict priority on the uplink.



```
ip access-list extended ACL-ENIP-IO
 permit udp any eq 2222 any eq 2222

class-map match-all CM-ENIP-IO
 match access-group name ACL-ENIP-IO

policy-map PM-EDGE-IN
 class CM-ENIP-IO
  set dscp 47
 class class-default
  set dscp default

class-map match-any CM-REALTIME
 match dscp 47 55 46

policy-map PM-UPLINK-OUT
 class CM-REALTIME
  priority percent 20
 class class-default
  bandwidth remaining percent 100

interface GigabitEthernet1/0/3
 description Edge port - device that does not mark traffic
 service-policy input PM-EDGE-IN

interface GigabitEthernet1/0/48
 description Uplink to core
 service-policy output PM-UPLINK-OUT
```

Typical verification commands in the same style:



```
show policy-map interface GigabitEthernet1/0/48
show class-map
show queueing interface GigabitEthernet1/0/48
```

#### Conceptual Linux Marking and Counters



```
nft add table ip qos
nft add chain ip qos post '{ type filter hook postrouting priority mangle; }'
nft add rule ip qos post udp dport 2222 ip dscp set 0x2f

tc -s qdisc show dev eth1
```

The first rule sets DSCP 47 (hex `0x2f`) on outgoing UDP traffic to port 2222. The `tc` command shows queue statistics, including drops, for an interface.

---

### Code Examples

#### Python: Decoding DSCP Values

```python
DSCP_NAMES = {
    0: "BE (default)", 8: "CS1", 16: "CS2", 24: "CS3", 32: "CS4",
    40: "CS5", 46: "EF", 48: "CS6", 56: "CS7",
    10: "AF11", 12: "AF12", 14: "AF13", 18: "AF21", 20: "AF22", 22: "AF23",
    26: "AF31", 28: "AF32", 30: "AF33", 34: "AF41", 36: "AF42", 38: "AF43",
}

def dscp_info(d: int) -> str:
    name = DSCP_NAMES.get(d, "(no standard name)")
    tos = d << 2
    return f"DSCP {d:>2}  {name:<18} TOS=0x{tos:02X} ({tos:>3})  top-3-bits={d >> 3}"

for d in [0, 46, 55, 47, 43, 31, 27, 59]:
    print(dscp_info(d))
```

**Output**



```
DSCP  0  BE (default)       TOS=0x00 (  0)  top-3-bits=0
DSCP 46  EF                 TOS=0xB8 (184)  top-3-bits=5
DSCP 55  (no standard name) TOS=0xDC (220)  top-3-bits=6
DSCP 47  (no standard name) TOS=0xBC (188)  top-3-bits=5
DSCP 43  (no standard name) TOS=0xAC (172)  top-3-bits=5
DSCP 31  (no standard name) TOS=0x7C (124)  top-3-bits=3
DSCP 27  (no standard name) TOS=0x6C (108)  top-3-bits=3
DSCP 59  (no standard name) TOS=0xEC (236)  top-3-bits=7
```

The `top-3-bits` column shows the common default PCP that a switch derives from the DSCP when it maps the upper bits.

#### Python: Decoding Assured Forwarding Names

```python
def af_name(dscp: int):
    cls, rest = divmod(dscp, 8)
    if cls in (1, 2, 3, 4) and rest in (2, 4, 6):
        return f"AF{cls}{rest // 2}"
    return None

for d in [10, 18, 26, 34, 38, 46, 47]:
    print(f"{d:>2} -> {af_name(d)}")
```

**Output**



```
10 -> AF11
18 -> AF21
26 -> AF31
34 -> AF41
38 -> AF43
46 -> None
47 -> None
```

#### Python: Token Bucket Policer

```python
def police(cir_bps: int, cbs_bytes: int, packets):
    rate_per_ms = cir_bps / 8000
    tokens = cbs_bytes
    last = 0
    results = []
    for t_ms, size in packets:
        tokens = min(cbs_bytes, tokens + (t_ms - last) * rate_per_ms)
        last = t_ms
        if tokens >= size:
            tokens -= size
            results.append((t_ms, size, "conform"))
        else:
            results.append((t_ms, size, "exceed"))
    return results

packets = [(i * 4, 1000) for i in range(10)]
results = police(cir_bps=1_000_000, cbs_bytes=3000, packets=packets)
for t, size, verdict in results:
    print(f"t={t:>2} ms  {size} B  {verdict}")
ok = sum(1 for r in results if r[2] == "conform")
print(f"Conforming: {ok}, exceeding: {len(results) - ok}")
```

**Output**



```
t= 0 ms  1000 B  conform
t= 4 ms  1000 B  conform
t= 8 ms  1000 B  conform
t=12 ms  1000 B  conform
t=16 ms  1000 B  conform
t=20 ms  1000 B  exceed
t=24 ms  1000 B  conform
t=28 ms  1000 B  exceed
t=32 ms  1000 B  conform
t=36 ms  1000 B  exceed
```



```
Conforming: 7, exceeding: 3
```

#### Python: Serialization Delay and Worst-Case Blocking

```python
def serialization_us(frame_bytes: int, rate_mbps: float) -> float:
    return (frame_bytes + 20) * 8 / rate_mbps

max_frame = 1522
print(f"Max tagged frame at 100 Mbit/s: {serialization_us(max_frame, 100):.1f} us")
print(f"Max tagged frame at 1000 Mbit/s: {serialization_us(max_frame, 1000):.1f} us")
print(f"Worst-case blocking, 5 hops at 100 Mbit/s: {5 * serialization_us(max_frame, 100):.1f} us")
print(f"128-byte I/O frame serialization at 100 Mbit/s: {serialization_us(128, 100):.1f} us")
```

**Output**



```
Max tagged frame at 100 Mbit/s: 123.4 us
Max tagged frame at 1000 Mbit/s: 12.3 us
Worst-case blocking, 5 hops at 100 Mbit/s: 616.8 us
128-byte I/O frame serialization at 100 Mbit/s: 11.8 us
```

The 128-byte value is the minimum time the frame occupies the wire at each store-and-forward hop. The 616.8 µs figure is the extra waiting time that one maximum-size lower-priority frame in progress can add at each of 5 hops. It ignores other frames in the same priority class.

#### Python: Cyclic I/O Load Estimate

```python
def stream_mbps(update_ms: float, wire_bytes: int) -> float:
    pps = 1000 / update_ms
    return pps * wire_bytes * 8 / 1_000_000

devices = 20
per_stream = stream_mbps(update_ms=10, wire_bytes=250)
total = devices * per_stream
print(f"Per device, per direction: {per_stream:.1f} Mbit/s")
print(f"Controller port, per direction: {total:.1f} Mbit/s")
print(f"Share of 100 Mbit/s: {total / 100:.1%}")
print(f"Share of 1 Gbit/s: {total / 1000:.1%}")
```

**Output**



```
Per device, per direction: 0.2 Mbit/s
Controller port, per direction: 4.0 Mbit/s
Share of 100 Mbit/s: 4.0%
Share of 1 Gbit/s: 0.4%
```

---

### Verification and Measurement

#### Test Method

1. **Baseline:** record I/O connection health, update-time statistics, and error counters with the network at normal load.
2. **Generate load:** run a bulk transfer or traffic generator (for example, `iperf3`) on a path that shares an uplink with the control traffic, and push it close to line rate.
3. **Observe the critical traffic:** watch connection status, diagnostic counters on the controller, and packet loss or latency on a capture.
4. **Compare queue statistics:** the switch should show the bulk traffic filling its own queue while the real-time queue stays near empty with no drops.
5. **Repeat with failover:** unplug a redundant link, and repeat the test with the reduced capacity.
6. **Record the results** with the commissioning documents.

#### Wireshark Display Filters

| Goal | Filter |
| --- | --- |
| Frames with a specific DSCP | `ip.dsfield.dscp == 46` |
| All frames with DSCP at or above a value | `ip.dsfield.dscp >= 32` |
| Frames with a given VLAN priority | `vlan.priority == 6` |
| EtherNet/IP I/O traffic | `udp.port == 2222` |
| Verify a mark is preserved across a device | Capture on both sides of the device and compare the `ip.dsfield.dscp` field |
| PROFINET real-time frames | `pn_rt` |

A capture must be taken from a mirror port that passes VLAN tags, or the PCP field will not appear.

#### Useful Switch Counters

| Counter | What it tells you |
| --- | --- |
| Per-queue transmitted frames | Whether traffic lands in the expected queue |
| Per-queue drops | Which class is losing frames, and therefore which queue is congested |
| Policer conform and exceed counters | Whether a rate limit is cutting traffic |
| Port utilization and peak rate | Whether a link is near capacity |
| CRC and error counters | Physical problems, separate from congestion |

---

### Troubleshooting

```mermaid
flowchart TD
    A["I/O timeouts or jitter under load"] --> B{"Is a link near full utilization or are queues dropping?"}
    B -- "No" --> C["Check cabling, errors, duplex, and device load - not a QoS issue"]
    B -- "Yes" --> D{"Are critical frames marked correctly at the source?"}
    D -- "No" --> E["Enable marking on the device or classify at the edge switch"]
    D -- "Yes" --> F{"Are marks preserved across every hop?"}
    F -- "No" --> G["Fix trust settings, firewall or router re-marking, or untagged ports"]
    F -- "Yes" --> H{"Do the queue maps and schedulers match on all switches?"}
    H -- "No" --> I["Align the PCP-to-queue maps and scheduler settings"]
    H -- "Yes" --> J["Check strict priority limit, buffer limits, and whether the load needs more bandwidth"]
```

| Symptom | Likely cause | Action |
| --- | --- | --- |
| I/O timeouts only while bulk transfers run | Critical frames sharing a queue with bulk traffic | Mark real-time traffic, map it to a high-priority queue, and rate-limit or deprioritize bulk traffic |
| Marks seen at the source but missing downstream | Switch resets markings on an untrusted port, or a firewall or router rewrites DSCP | Set the trust mode on the port, and check the policy of the intermediate device |
| PCP lost after a router | PCP lives in the Layer 2 header, which is rebuilt at every Layer 3 hop | Use DSCP across routed boundaries, and map DSCP to PCP on the far side |
| Priority works on some switches but not others | Different queue counts or default PCP-to-queue maps | Document and align the maps on every switch |
| Everything is slow after enabling QoS | Most traffic marked into the strict priority queue, or a misconfigured policy | Reduce the real-time class, set a rate limit, and review classification rules |
| Low-priority traffic gets almost nothing | Strict priority queue starving the others | Cap the strict priority class, and use weighted queues for the rest |
| Device ignores configured QoS | Device or port not set to use the marking, or the switch honors CoS but the device sets only DSCP | Check the trust mode (CoS or DSCP) and the mapping between them |
| Drops with low average utilization | Microbursts, or a speed mismatch from a fast uplink to a slow device port | Increase buffer allocation for the class, shape on the uplink, or use a faster device port |
| Multicast I/O disturbs devices that are not receivers | Multicast flooding because snooping is off | Enable IGMP snooping with a querier, or move the streams to their own VLAN |
| Video stream degrades control traffic | Shared link without separation | Place video in its own VLAN or queue, and police its rate |
| Jitter remains high despite correct priority | Non-preemptive blocking by large frames at each hop, or a path with too many hops | Reduce hops, limit frame sizes of other traffic where possible, or use preemption or scheduled traffic |
| Different results in each direction | QoS applied on one egress port only | Apply policies on the egress side of every congested port, in both directions |

---

### Common Pitfalls

- **Treating QoS as a substitute for bandwidth.** When the average load exceeds capacity, every class eventually suffers.
- **Marking everything as high priority.** This cancels the benefit and can overwhelm the strict priority queue.
- **Trusting marks from every port.** A single misconfigured laptop can flood the priority queue.
- **Configuring QoS on only some switches.** The weakest hop sets the behavior of the whole path.
- **Forgetting the return direction.** Congestion can occur in either direction.
- **Ignoring embedded switches.** Devices with built-in two-port switches in a line or ring may have simple queues with little or no priority handling. [Inference: in a long line of such devices, accumulated delay and shared queues can limit what priority settings achieve. Check each device's documentation.]
- **Assuming defaults match.** Default trust modes and queue maps differ across vendors.
- **Forgetting that PCP needs a tag.** On untagged access ports, the priority is lost after the egress queue decision.
- **Over-complicating the class model.** A few well-understood classes are easier to document, verify, and maintain.
- **Skipping load tests.** A QoS policy that has never been tested under congestion has not been verified.

---

### Best Practices

- Plan bandwidth first, then use QoS to protect critical traffic during bursts.
- Keep the class model small, typically four to six classes, and document each class with its markings, queue, and scheduler.
- Use the markings that each industrial protocol defines, and make sure every switch in the path honors them.
- Define trust boundaries explicitly. Trust markings only from controlled devices, and reset or re-mark everything else.
- Use DSCP across routed boundaries and map it to PCP at Layer 2 boundaries.
- Use strict priority only for small, predictable, rate-limited traffic such as cyclic control and network control.
- Use weighted scheduling for the remaining classes, so no class is starved.
- Keep large streams, such as video and bulk transfers, in their own VLANs or queues, and police their rates.
- Align the PCP-to-queue map, trust settings, and scheduler settings on every switch.
- Use IGMP snooping with a querier to keep multicast traffic from flooding field devices.
- Keep the number of switch hops small on time-critical paths.
- Consider scheduled or preemptive mechanisms, such as PROFINET IRT or TSN, when timing requirements exceed what priority queuing can deliver.
- Test under realistic congestion during commissioning, including link failover, and record the results.
- Back up the QoS configuration together with the switch configuration and the PLC project files.

---

**Conclusion**

Quality of Service gives an industrial Ethernet network predictable behavior under load. By classifying traffic, marking it consistently with PCP and DSCP, honoring those marks at trust boundaries, and scheduling queues so that cyclic control traffic is served ahead of bulk transfers, a network protects I/O connections from the congestion that would otherwise cause timeouts and faults. Effective QoS depends on adequate bandwidth, consistent configuration on every hop, and testing under load. Where timing needs go beyond what priority queuing can offer, deterministic mechanisms such as PROFINET IRT and Time-Sensitive Networking provide scheduled delivery and frame preemption.

**Related Topics**

- VLANs and network segmentation
- Managed and unmanaged switches
- Multicast and IGMP snooping
- IEEE 1588 PTP and IEEE 802.1AS time synchronization
- Time-Sensitive Networking (TSN) standards
- PROFINET RT and IRT communication
- EtherNet/IP implicit I/O and the CIP QoS object
- Ring redundancy protocols (RSTP, MRP, DLR)
- Industrial firewalls and DSCP handling
- Bandwidth planning and network sizing for I/O
- Network monitoring with SNMP and Wireshark
- OPC UA PubSub over TSN
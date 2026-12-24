## ControlNet Overview and Scheduled Access


### Overview

ControlNet is the CIP adaptation for a deterministic, redundant-capable control network. It is specified by ODVA in the ControlNet volume of the CIP specification (Volume 4) and standardized as a fieldbus type in IEC 61158 (Type 2, shared with DeviceNet and EtherNet/IP). Volume and standard numbering can change between editions, so verify against the current publications.

ControlNet differs from its CIP siblings in the data link layer. It does not use CAN arbitration (as DeviceNet does) or Ethernet CSMA/CD contention. It uses **Concurrent Time Domain Multiple Access (CTDMA)**, a time-slotted, token-less scheme in which every node knows when it may transmit, so the worst-case access delay is bounded by design.

| OSI Layer | ControlNet Realization |
| --- | --- |
| Application | CIP objects, services, device profiles |
| Session/Transport | CIP connections, transport classes, connection management |
| Data Link | CTDMA with the Network Update Time (NUT) cycle, MAC frames with Lpackets, CRC-16 |
| Physical | 5 Mbit/s Manchester-encoded signaling over RG-6 coax (or fiber), with taps, terminators, and optional redundant media |

**Refresher, CIP messaging:** CIP distinguishes *implicit* messaging (cyclic I/O whose meaning is fixed when a connection is opened) from *explicit* messaging (request/response with a service code and object path in each message). ControlNet maps implicit traffic to its **scheduled** portion and explicit traffic to its **unscheduled** portion.

**Key Points**

- ControlNet provides deterministic and repeatable delivery for scheduled (implicit) data, independent of unscheduled traffic load.
- One physical medium carries I/O, controller-to-controller interlocking, and programming/configuration traffic without one class starving the other.
- Media redundancy (dual channels A and B) is part of the standard design.
- The network is configured with a **schedule** that is created and stored by a scheduling tool and distributed by the network keeper.

### Physical Layer

#### Media and Signaling

| Parameter | Typical Value |
| --- | --- |
| Data rate | 5 Mbit/s (fixed) |
| Encoding | Manchester |
| Primary medium | RG-6 quad-shield 75 Ω coaxial cable |
| Alternative media | Fiber optic (with repeaters/adapters), and other media through repeaters |
| Connector | BNC at taps (cable side connectors on the tap) |
| Redundancy | Two independent channels (Channel A and Channel B) |
| Maximum nodes | 99 addresses per network (node addresses 1 to 99; address 0 is reserved for programming tools and unscheduled use) |
| Maximum nodes per segment | 48 with coax taps (segment length limits apply) |

Values are commonly published; confirm against the specification and vendor planning guides. [Unverified: node-per-segment count and address ranges vary with the reference edition]

#### Topology

ControlNet supports **trunk-line/drop-line, tree, and star topologies**, built from coax segments, taps, and repeaters. Terminators (75 Ω) are placed at both ends of each coax segment.

```mermaid
flowchart LR
    T1[75 ohm Terminator] --- S1[Coax Segment 1] --- T2[75 ohm Terminator]
    S1 --- TAP1[Tap] --- N1[Node 1]
    S1 --- TAP2[Tap] --- N2[Node 2]
    S1 --- TAP3[Tap] --- N3[Node 3]
    S1 --- R1[Repeater Adapter]
    R1 --- S2[Coax Segment 2]
    S2 --- TAP4[Tap] --- N4[Node 4]
    R1 --- FIB[Fiber Link] --- R2[Repeater Adapter] --- S3[Coax Segment 3]
```

| Element | Role |
| --- | --- |
| Tap | Passive (or active) connection point with a short drop cable (about 1 m) to the node; taps present a defined impedance so the trunk remains matched |
| Terminator | 75 Ω resistor at each segment end |
| Repeater | Regenerates the signal to extend length and node count, and allows tree/star topologies; adds delay that counts against the network budget |
| Fiber adapter | Extends distance and provides electrical isolation and noise immunity |

#### Segment Length and Tap Budget

The maximum coax segment length depends on the number of taps:

$$L_{max} \approx 1000\ \text{m} - 16.3\ \text{m} \times N_{taps}$$

For example, a segment with 2 taps (the minimum) allows about 1000 m, and a segment with 48 taps allows about 250 m. [Unverified: the coefficient is cited from commonly published planning guides; confirm in the ControlNet planning and installation documentation]

Overall network length is also limited by the propagation delay through repeaters and media, because every node must hear every transmission within its assigned time slot.

#### Media Redundancy

A redundant ControlNet installation uses two separate cable systems (Channel A and Channel B). Each node transmits on both channels simultaneously and receives on both. The receiver selects the better channel per frame, based on signal quality.

| Aspect | Behavior |
| --- | --- |
| Transmission | The same frame is sent on both channels at once |
| Reception | Node monitors both channels and uses the channel with the better signal |
| Fault handling | A cable break, bad tap, or missing terminator on one channel causes no interruption of communication, and the fault is reported through diagnostics |
| Maintenance | Diagnostics flag the degraded channel so it can be repaired before the second channel fails |

**Key Points**

- Redundant media protects against cable faults but does not provide controller redundancy, which is a separate system feature.
- Route Channel A and Channel B along physically separate paths where practical, so a single mechanical event cannot damage both.
- Both channels must use identical topology parameters (lengths within budget), because the receive timing window must fit both.

### Data Link Layer: CTDMA

#### Network Update Time (NUT)

Communication is organized into repeating cycles called the **Network Update Time (NUT)**. The NUT is configurable, and typical values range from about 2 ms to 100 ms.

| Parameter | Value |
| --- | --- |
| Minimum NUT | 2 ms |
| Maximum NUT | 100 ms |
| Default | 5 ms (commonly shipped default) |
| Configuration | Set by the scheduling tool (RSNetWorx for ControlNet is the widely used tool) and stored in the keeper |

[Unverified: range and default are commonly cited; check the specification and the product manual]

Each NUT is divided into three intervals:

```plaintext
|<------------------------------ NUT ------------------------------>|
| Scheduled Interval | Unscheduled Interval | Guardband           |
| (implicit I/O)     | (explicit, program)  | (moderator sync)    |
```

| Interval | Traffic | Access rule |
| --- | --- | --- |
| **Scheduled** | Time-critical I/O and interlocking (implicit) | Each node transmits in its pre-assigned slot in every NUT cycle |
| **Unscheduled** | Explicit messages, programming, HMI, configuration | Nodes take turns in a rotating sequence; each may send at most one frame per cycle when its turn arrives |
| **Guardband** | Network maintenance | The moderator (lowest-addressed node) transmits a maintenance frame that synchronizes all nodes and carries schedule and time information |

The essential property: the scheduled interval is reserved first and has the same content every NUT, so unscheduled activity can never delay scheduled data.

```mermaid
sequenceDiagram
    participant M as Moderator (lowest MAC)
    participant A as Node A (scheduled)
    participant B as Node B (scheduled)
    participant C as Node C (unscheduled)
    participant D as Node D (unscheduled)
    Note over M,D: Start of NUT n
    M->>A: Moderator frame (sync, NUT start)
    A->>B: Node A scheduled frame (its slot)
    B->>C: Node B scheduled frame (its slot)
    Note over M,D: Unscheduled interval begins
    C->>D: Node C unscheduled frame (turn at MAC ID pointer)
    D->>M: Node D unscheduled frame (next turn)
    Note over M,D: Guardband, then NUT n+1
```

(The diagram is conceptual: on a broadcast medium, every node hears every frame.)

#### Concurrent Time Domain Multiple Access

"Concurrent" refers to the fact that each node independently calculates when to transmit using the same time base, and the schedule determines this without a token being passed. All nodes track the current position in the NUT from the moderator's frame and from the observed frames of other nodes.

| Concept | Description |
| --- | --- |
| Implicit token | Each node determines its turn from the previous node's frame (MAC ID sequence) rather than from an explicit token frame |
| Slot timing | Every node monitors the medium; when the frame from the node with the next-lower address ends, and a defined delay elapses, the next node transmits. If a node does not transmit, its slot is skipped after a short timeout |
| Moderator | The node with the lowest MAC ID on the network sends the moderator frame at the start of each NUT and provides synchronization. If it fails, the next-lowest node takes over |
| Time base | Nodes maintain synchronized time from the moderator frame; CIP Sync can additionally use it as a coordination base [Inference: usage depends on the product] |

#### Scheduled Access

Scheduled access is the deterministic core of ControlNet.

1. The scheduling tool computes, for each scheduled connection, how many bytes each producer sends per NUT and in which position.
2. The schedule assigns each producing node a fixed **slot** within the scheduled interval. Consumers know which slot to listen to.
3. Each producer transmits in its slot every NUT, **or at a rate that is an integer multiple of the NUT** (the *Requested Packet Interval (RPI)* is rounded to a power-of-two multiple of the NUT).
4. Because the sequence and timing are fixed, the maximum latency from data production to availability is bounded.

The scheduled interval length required for the whole network follows from the frame sizes:

$$T_{sched} = \sum_{i=1}^{N} \left( T_{overhead} + \frac{8 \cdot (P_i + H)}{5 \times 10^{6}} \right) + T_{gap} \cdot N$$

where $P_i$ is the payload of node $i$'s scheduled frame in bytes, $H$ is the per-frame header and CRC overhead in bytes, $T_{overhead}$ covers preamble and start delimiters, and $T_{gap}$ is the inter-node delay. Values are specific to the data link definition. [Inference: formula structure is illustrative; the tool and specification define exact frame overhead and gap values]

The NUT must be long enough to contain $T_{sched}$, an unscheduled interval large enough for normal explicit traffic, and the guardband:

$$NUT \ge T_{sched} + T_{unsched,min} + T_{guardband}$$

#### RPI and NUT Relationship

For a scheduled connection, the achievable update rate is tied to the NUT.

| Requirement | Rule |
| --- | --- |
| RPI value | Must be a **power-of-two multiple of the NUT** ($NUT \times 2^{k}$, with $k \ge 0$); the scheduler rounds the requested RPI down to the nearest allowed value |
| Fastest update | Once per NUT ($k = 0$) |
| Slower rates | Every 2nd, 4th, 8th, 16th NUT and so on |

$$RPI_{actual} = NUT \times 2^{k}, \quad k \in \{0, 1, 2, \dots\}$$

**Example.** With NUT = 5 ms, allowed scheduled update periods are 5, 10, 20, 40, 80 ms and so on. A requested RPI of 30 ms yields an actual update period of 20 ms (rounded down to the nearest allowed value). [Inference: rounding direction as commonly implemented by the scheduling tool; confirm for the tool in use]

The latency from an input change to its availability in the consumer is bounded by the sum of the sampling delay at the producer, up to one production period, network transit within the slot, and consumer processing:

$$L_{max} \approx T_{sample} + RPI_{actual} + T_{transit} + T_{process}$$

#### Unscheduled Access

The unscheduled interval carries explicit messages (Forward_Open requests, parameter reads/writes, tag messaging with MSG instructions, program uploads and downloads, and peer-to-peer messages that are not in the schedule).

| Rule | Detail |
| --- | --- |
| Turn order | Nodes take turns in ascending MAC ID order, starting after the last node to have transmitted in the previous NUT (a rotating pointer) |
| Per-turn limit | A node may send at most **one frame** during its turn, up to the maximum frame size |
| Time-limited | If the unscheduled interval expires before every node has had a turn, the remaining nodes continue in the next NUT starting from where the pointer stopped |
| Throughput | Depends on the NUT, the size of the scheduled interval, and the number of active unscheduled talkers |

Because the unscheduled interval is what remains after the scheduled interval and guardband, a network scheduled at a high fill ratio leaves little unscheduled bandwidth, and explicit traffic slows. This is the main trade-off in NUT planning.

**Key Points**

- Unscheduled messaging is not deterministic in delay, and it is not guaranteed to progress at a fixed rate.
- Keep explicit traffic (HMI polling, MSG instructions, historians) modest and prefer scheduled connections for time-critical data.
- Size the NUT so that unscheduled capacity remains adequate for programming and diagnostics.

### Frame Format

ControlNet MAC frames use a compact format built for 5 Mbit/s Manchester-coded transmission.

| Field | Purpose |
| --- | --- |
| Preamble | Bit synchronization |
| Start delimiter | Frame start marker |
| Source MAC ID | Address of the transmitting node (1 byte) |
| Lpackets | One or more **link packets**, each carrying a size, a control field, a destination or connection identifier, and data |
| CRC-16 | Frame check sequence, computed over the frame |
| End delimiter | Frame end marker |

A single MAC frame can carry multiple Lpackets, which lets a node send several connections' data in one transmission during its slot. The Lpacket has these fields:

| Lpacket Field | Purpose |
| --- | --- |
| Size | Length of the Lpacket in words |
| Control | Type, such as fixed tag or generic tag |
| Tag / Connection ID | Identifies the data (connection ID for connected messages, or a fixed tag for special services) |
| Data | Payload |

[Unverified: exact field widths, delimiter patterns, and the number of Lpacket types are defined in the specification; the layout above is conceptual]

The maximum data per frame on the medium is on the order of 500 bytes, a much larger payload than a classical CAN frame, which is why ControlNet suits controller-to-controller data exchange. [Unverified: maximum frame size varies by reference; confirm in the specification]

### Moderator and Network Keeper

| Role | Function |
| --- | --- |
| **Moderator** | The lowest-addressed active node. Sends the moderator frame at the start of each NUT, keeps timing synchronized, and distributes the NUT and node-count parameters needed to maintain the cycle. Selected automatically. |
| **Keeper** | A node (typically a PLC or a dedicated module) that stores the network's **keeper attributes**: NUT, scheduled maximum node address, unscheduled maximum node address, slot time, and the schedule itself. Keepers distribute this configuration to nodes as they join. |
| **Backup keepers** | Multiple keepers can be present. The one with the lowest address is the active keeper, and the others act as backups. |

Keeper attributes are held in the **ControlNet Object** (class 0xF0) and the **Keeper Object** (class 0xF1), and the Scheduling Object (class 0xF2) holds schedule data. [Unverified: class code assignments should be confirmed in the specification]

If no keeper exists, the network still operates with default parameters for unscheduled traffic, but no scheduled connections can be established because no schedule is present.

```mermaid
stateDiagram-v2
    [*] --> ListenOnly: Power up
    ListenOnly --> Joining: Observe moderator frames
    Joining --> Online: Keeper attributes match, node admitted
    Joining --> Faulted: Duplicate address or attribute mismatch
    Online --> Moderator: Lowest MAC ID on the network
    Moderator --> Online: Lower-address node appears
    Online --> ListenOnly: Repeated errors or bus fault
    Faulted --> [*]
```

The state names are conceptual and simplify the link-level state machine. The node first listens for moderator frames, compares its configured parameters with the network's, and joins only if consistent.

### Scheduling Process

Scheduled connections require that the network's schedule be built and saved to the keeper.

```mermaid
flowchart TD
    A[Define network: nodes, addresses, media] --> B[Add scheduled connections in controller projects]
    B --> C[Scheduling tool reads RPIs, sizes, producers, consumers]
    C --> D[Compute slots, choose NUT, check bandwidth]
    D --> E{Schedule fits within NUT?}
    E -- No --> F[Increase NUT, reduce data, remove connections, or split network]
    F --> C
    E -- Yes --> G[Save schedule to keeper]
    G --> H[Keeper distributes attributes to nodes]
    H --> I[Controllers open scheduled connections via Forward_Open]
```

| Step | Detail |
| --- | --- |
| Network definition | The tool discovers or accepts the list of nodes and their addresses |
| Connection collection | Each controller project supplies its scheduled I/O and peer-to-peer connections: producer, consumers, size, and RPI |
| Optimization | The tool assigns slots and selects a NUT that meets the fastest RPI request while fitting all scheduled data and leaving an unscheduled interval |
| Utilization report | The tool reports the fraction of the NUT used by scheduled data and the remaining unscheduled capacity |
| Save | The schedule is saved to the keeper. The **schedule signature** (a checksum-like identifier) is stored in the keeper and referenced by connections |
| Connection open | Controllers open connections whose Forward_Open includes the schedule signature. A mismatch is rejected |

The Forward_Open extended status codes commonly seen in scheduled ControlNet setups:

| Code | Meaning |
| --- | --- |
| 0x0302 | Network bandwidth not available for data |
| 0x0303 | No consumed connection ID filter available |
| 0x0304 | Not configured to send scheduled priority data |
| 0x0305 | Schedule signature mismatch |
| 0x0317 | Scheduling not specified |
| 0x0812 | Node address has changed since the network was scheduled |

Any change to node addresses, added or removed scheduled connections, or changed RPIs generally means the schedule must be recomputed and saved. Unscheduled-only changes (such as adding a node that only uses explicit messaging) may not require rescheduling, subject to the maximum unscheduled node address. [Inference: behavior depends on the tool and keeper settings]

**Key Points**

- Set **SMAX** (scheduled maximum node address) and **UMAX** (unscheduled maximum node address) to the highest addresses actually needed, because the network reserves slot time for every address up to those values whether or not a node is present.
- Assign the lowest addresses to nodes that must be scheduled or that act as keepers and moderators, and keep addresses compact.
- Save the schedule after every scheduled-connection change, and back up the keeper contents with the project.

#### SMAX, UMAX, and Slot Time

| Parameter | Meaning | Effect |
| --- | --- | --- |
| SMAX | Highest node address allowed to transmit in the scheduled interval | Nodes above SMAX cannot take scheduled slots |
| UMAX | Highest node address allowed to transmit in the unscheduled interval | Each unscheduled turn among addresses up to UMAX costs at least a small turn-skip time even if the node is absent |
| Slot time | Time allotted per node position for detecting a missing transmitter and moving on | Set to fit the propagation delay of the largest network |

The turn-skip cost of absent addresses is why UMAX should not be left at 99 on small networks.

$$T_{skip} = (UMAX - N_{present}) \times T_{slot}$$

is the worst-case time spent moving past absent addresses when no node transmits. [Inference: simplified relation; the real cycle accounting is in the specification]

### Timing Example

Consider a network with NUT = 5 ms and 6 scheduled producers, each sending 32 bytes per NUT.

1. Assume a per-frame overhead of about 12 bytes and a 5 Mbit/s rate. Each frame carries $(32 + 12) \times 8 = 352$ bits, or about 70 µs on the wire.
2. Assume about 10 µs of inter-node gap and detection time per frame, for roughly 80 µs per node.
3. The scheduled interval is then about $6 \times 80\ \mu s = 480\ \mu s$, which is roughly 10% of the 5 ms NUT.
4. The guardband and moderator frame take on the order of a few hundred microseconds.
5. The remaining time, roughly 4 ms, is available for unscheduled traffic.

The numbers are illustrative and are not taken from a device datasheet. The scheduling tool provides the authoritative utilization figures. [Inference: illustrative values only]

### CIP Mapping on ControlNet

| CIP Element | ControlNet Realization |
| --- | --- |
| Implicit messaging | Scheduled connections in the scheduled interval; also supported as unscheduled connected messaging when bandwidth guarantee is not needed |
| Explicit messaging | Unscheduled interval; connected (Class 3) or unconnected (UCMM) |
| Connection Manager | Forward_Open with the network connection parameters set to *scheduled* priority and the schedule signature in the path |
| Producer/consumer | A producer transmits once in its slot and all consumers on the broadcast medium receive the frame, which makes multicast delivery natural |
| Routing | Bridges and routers (for example, a controller chassis with a ControlNet module) forward CIP messages to other networks using port segments |
| Transport class | Class 0 and Class 1 for I/O, Class 3 for explicit connections |

Network connection parameter *priority* field values (from the standard connection parameters word): 00 low, 01 high, 10 **scheduled**, 11 urgent. On ControlNet, scheduled priority selects the scheduled interval.

**Refresher, Forward_Open:** the Connection Manager service that establishes a connection, carrying the connection path, RPIs, network connection parameters, and electronic key. On ControlNet it is delivered as an unscheduled explicit message and then activates the scheduled slots for the connection.

### Comparison with DeviceNet and EtherNet/IP

| Aspect | ControlNet | DeviceNet | EtherNet/IP |
| --- | --- | --- | --- |
| Data link access | CTDMA time slots (NUT) | CAN bitwise arbitration | Ethernet with switched full-duplex |
| Data rate | 5 Mbit/s | 125, 250, 500 kbit/s | 10/100/1000 Mbit/s and higher |
| Determinism | Built in (scheduled interval) | Priority-based, bounded by load | Depends on network engineering (QoS, switches) |
| Media | RG-6 coax, fiber | Five-conductor cable with bus power | Twisted pair, fiber |
| Bus power | No | Yes (24 V) | Optional (PoE for some devices) |
| Node limit | 99 | 64 | Limited by IP addressing |
| Redundancy | Dual media (A/B) | None | Ring (DLR), PRP, and others |
| Scheduling tool | Required for scheduled connections | Not required | Not required |
| Typical use | Controller interlocking, deterministic I/O in legacy and installed base systems | Sensor/actuator level | Plant-wide control and information |

ControlNet is largely an installed-base technology in current designs, with new deployments commonly using EtherNet/IP. [Inference: market observation, not a specification statement]

### Diagnostics and Troubleshooting

#### Diagnostic Objects and Indicators

| Source | Information |
| --- | --- |
| ControlNet Object (class 0xF0) | Counters for buffer errors, media errors (A and B), CRC errors, nonzero-slot skips, and channel status |
| Module status indicators | Per-channel (A and B) LEDs showing state: off, steady green (normal), flashing green/off (temporary error or node configured incorrectly), flashing red/off (media fault, no other nodes present, or incorrect node configuration), alternating red/green (self-test) |
| Scheduling tool | Utilization, NUT, SMAX, UMAX, schedule signature |
| Controller software | Connection status and fault codes |

LED patterns vary by product family, so confirm in the module's user manual. [Unverified: pattern definitions]

#### Symptom Table

| Symptom | Probable Causes | Actions |
| --- | --- | --- |
| Node does not join the network | Address above UMAX, duplicate address, keeper attribute mismatch, cable fault | Verify address against SMAX/UMAX, check for duplicates, compare NUT and attributes with the keeper |
| Scheduled connection rejected with 0x0305 | Schedule signature mismatch after a change | Reschedule and save, then reopen connections |
| Rejected with 0x0302 | Schedule saturated, no room in scheduled interval | Lengthen the NUT, reduce data size or connection count, or split networks |
| Rejected with 0x0812 | Node address changed after scheduling | Reschedule with the current addresses |
| Slow HMI or programming response | Unscheduled interval starved by heavy scheduled load or many active talkers | Increase the NUT, reduce explicit polling, prune UMAX |
| Intermittent connection timeouts | Marginal cable, tap, or terminator; noise; repeater faults | Check media error counters per channel, inspect tap and terminator connections |
| One channel shows errors, network still works | Redundant media absorbing a fault | Repair the degraded channel promptly to restore redundancy |
| Moderator changes repeatedly | Lowest-address node unstable or intermittently faulted | Check the lowest-address node's power, cabling, and firmware |
| Errors grow after adding a node | Segment length or tap count exceeded, or added repeater delay | Recompute segment length budget; verify slot time and network delay |
| Performance changes after changing NUT | RPIs re-rounded to new multiples | Review the actual update periods reported by the scheduling tool |

#### Physical Checks

1. With power off, verify each coax segment has 75 Ω terminators at both ends and no extra terminators (measure resistance at a tap or with a terminator-aware tester).
2. Inspect BNC connectors and taps for corrosion, poor crimps, and shield continuity.
3. Confirm tap-to-node drop lengths are within limits and that taps are of the correct type for the segment.
4. Check that segment lengths respect the tap-count budget, and that overall repeater delay is within the network limit.
5. Use a ControlNet-capable analyzer or the device's media counters to isolate which channel and segment is degraded.

**Key Points**

- Read the per-channel media counters before and after any physical change, so improvement or regression is measurable.
- Treat any single-channel fault on a redundant network as urgent maintenance, because a second fault on the other channel interrupts communication.
- Keep a saved copy of the schedule and keeper configuration, and record NUT, SMAX, UMAX, and the schedule signature in the commissioning documentation.

### Design Guidelines

**Key Points**

- Choose the NUT from the fastest required scheduled update, but leave a healthy unscheduled interval (a common rule of thumb is to keep scheduled utilization well below the NUT). [Inference: design practice; not a specification limit]
- Keep RPIs at power-of-two multiples of the NUT to avoid unintended rounding.
- Set SMAX and UMAX no higher than necessary, and assign compact, sequential addresses starting from 1.
- Place the keeper and the most reliable node at the lowest addresses, as the lowest address becomes the moderator.
- Use scheduled connections for interlocking and cyclic I/O, and use unscheduled messaging for configuration, HMI, and infrequent data.
- Use redundant media for critical networks and keep Channel A and Channel B physically separate.
- Recompute and save the schedule after every change to scheduled connections, node addresses, or RPIs.
- Plan segment lengths using the tap-count relation and account for repeater and fiber delay.
- Document the schedule, keeper configuration, cable lengths, and address plan, and back up the project and keeper contents.
- For new installations, evaluate EtherNet/IP as the forward path, and plan gateways or bridges for migrations that must preserve existing ControlNet devices.

### Conclusion

ControlNet delivers deterministic CIP communication through CTDMA. Each Network Update Time is divided into a reserved scheduled interval for implicit I/O, an unscheduled interval for explicit traffic, and a guardband in which the moderator synchronizes the network. Scheduled access assigns each producer a fixed slot whose timing does not depend on other traffic, and RPIs are tied to power-of-two multiples of the NUT, so data latency is bounded and repeatable. A scheduling tool computes slots and stores the schedule in the keeper, and the schedule signature ties connections to that configuration. The physical layer uses 5 Mbit/s Manchester signaling over 75 Ω coax with optional redundant channels. Successful ControlNet systems rely on careful NUT, SMAX, and UMAX selection, disciplined rescheduling after changes, sound coax installation, and monitoring of per-channel media counters.

**Related Topics**

- ControlNet Unscheduled Access, Moderator Frame, and Network Keeper Objects
- ControlNet Scheduling Tools and Schedule Signature Management
- ControlNet Object (class 0xF0), Keeper Object, and Scheduling Object attributes
- ControlNet Media Planning: Taps, Repeaters, Fiber, and Segment Budgets
- Connection Manager Extended Status Codes for Scheduled Connections
- Producer/Consumer Peer-to-Peer Messaging on ControlNet
- Migrating ControlNet Systems to EtherNet/IP
- CIP Sync and Time Distribution Across Networks
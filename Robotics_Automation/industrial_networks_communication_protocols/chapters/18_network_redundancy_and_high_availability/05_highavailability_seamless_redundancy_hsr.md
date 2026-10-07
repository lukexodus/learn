## High-availability Seamless Redundancy (HSR)


### Overview

**High-availability Seamless Redundancy (HSR)** is a Layer 2 redundancy protocol standardized in **IEC 62439-3 (Clause 5)**. It provides **zero-recovery-time** fault tolerance for Ethernet networks by sending every frame simultaneously in both directions around a ring and discarding the duplicate at the receiver. Because a copy of every frame always travels the surviving path, a single link or node failure causes no frame loss and no reconfiguration delay.

HSR is most closely associated with **IEC 61850** substation automation, where protection signals such as GOOSE and Sampled Values cannot tolerate even millisecond-scale outages. It is also used in motion control and other applications requiring bumpless redundancy.

**Key Points**

- Standard: IEC 62439-3 Clause 5 (HSR); its sibling protocol PRP is defined in Clause 4 of the same part.
- Topology: ring (or ring-of-rings, coupled rings) of **DANH** nodes (Doubly Attached Nodes running HSR).
- Recovery time: **zero**, since there is no failover or reconvergence.
- Mechanism: frame duplication at the source, duplicate discard at the destination, no blocked ports.
- EtherType: `0x892F` for the HSR tag (HSR EtherType).
- Fault tolerance: one link or node failure in the ring, with no loss of frames.
- Cost: roughly doubles the load on each ring link, and ring throughput is limited accordingly.
- Requires HSR-capable hardware or firmware in every ring node.

### Design Principle

Unlike ring protocols that block a port (MRP, DLR, RSTP), HSR keeps **all links active**. A source node with two ring ports creates two copies of each frame, inserts an **HSR tag** into each, and sends one copy out of each port. Every node forwards frames it receives from one port onward out of the other port, unless it is the destination or has already forwarded that frame. The destination receives two copies, one per direction, and passes only the **first** to the upper layers while dropping the second.

| Concept | Description |
| --- | --- |
| **DANH** | Doubly Attached Node with HSR. Has two ring ports and contains an embedded switching function. |
| **RedBox** | Redundancy Box. Connects a Singly Attached Node (SAN) or a non-HSR network to the HSR ring on behalf of those devices. |
| **QuadBox** | A device with four ports that couples two HSR rings together. |
| **SAN** | Singly Attached Node without redundancy support, attached through a RedBox. |
| **VDAN** | Virtual Doubly Attached Node. A SAN behind a RedBox that appears on the ring as if it were a DANH. |

```mermaid
flowchart LR
    A["DANH A (source)"] -- "copy 1 (clockwise)" --> B["DANH B"]
    B --> C["DANH C (destination)"]
    A -- "copy 2 (counter-clockwise)" --> D["DANH D"]
    D --> C
    C -. "accepts first copy, discards duplicate" .- C
```

### HSR Frame Format

HSR inserts a 6-byte **HSR tag** immediately after the source MAC address, in the position where a VLAN tag would otherwise appear. The tag is identified by EtherType `0x892F`.

| Field | Size | Description |
| --- | --- | --- |
| Destination MAC | 6 bytes | Original destination address (unicast, multicast, or broadcast) |
| Source MAC | 6 bytes | Original source address |
| HSR EtherType | 2 bytes | `0x892F` |
| Path (Path Id) | 4 bits | Identifies the ring direction / port the frame was sent on |
| LSDU size | 12 bits | Length of the payload frame, used for consistency and for padding checks |
| Sequence number | 16 bits | Per-source incrementing counter, used for duplicate detection |
| Original EtherType | 2 bytes | EtherType of the encapsulated payload (for example `0x88B8` for GOOSE) |
| Payload | variable | Original frame data |
| FCS | 4 bytes | Frame check sequence recalculated after tagging |

The tag adds a small overhead, so the maximum Ethernet frame payload may need to account for it. Implementations handle this differently, and behavior may vary by vendor.

### Node Operation

#### Sending (Source DANH)

1. The upper layer passes a frame to the HSR link redundancy entity (LRE).
2. The LRE inserts the HSR tag, assigning the next sequence number for that source.
3. It sends **one copy out each ring port**, with a different Path Id per direction.

#### Forwarding (Intermediate DANH)

1. A frame arrives on one ring port.
2. The node checks whether the frame was originated by itself. If so, it removes it from the ring and does not forward it (this prevents infinite circulation).
3. It checks a **duplicate-discard table** keyed on source MAC and sequence number. If this is the first copy seen for a frame addressed to it, it is delivered to the upper layer.
4. Unless the frame is unicast to this node only, it is **forwarded out the opposite ring port**. Unicast frames destined for the node itself are consumed and not forwarded.

#### Receiving (Destination DANH)

The destination gets two copies. The first is delivered and recorded in the duplicate table, and the second, arriving later, matches the table entry and is dropped.

**Key Points**

- Multicast and broadcast frames circulate the whole ring and are removed by the source when they return, so every node receives them.
- Unicast frames are consumed by the destination, which reduces load on the far half of the ring for each direction.

### Duplicate Detection

Each receiving node maintains a **duplicate discard list** with entries of the form (source MAC, sequence number) and a timer that expires entries after a short retention time, so the table stays bounded. The retention time must exceed the maximum difference in arrival time between the two copies.

$$t_{retain} > t_{path,max} - t_{path,min}$$

In a ring of $N$ nodes, where per-hop latency (store-and-forward) is $t_{hop}$, the two copies of a frame between neighbors on opposite sides of the ring can differ in arrival time by up to roughly $(N-2)\,t_{hop}$, plus queuing delays. Exact table sizing and timing are implementation-specific.

### Fault Behavior

```mermaid
sequenceDiagram
    participant A as DANH A (source)
    participant B as DANH B
    participant C as DANH C
    participant D as DANH D (destination)
    Note over A,D: Link B-C fails
    A->>B: copy 1 (clockwise)
    B--xC: lost (link failure)
    A->>D: copy 2 (counter-clockwise, via other path)
    Note over D: Accepts copy 2, no gap in delivery
```

When a link or node fails, the copy on the failed path is lost, but the other copy still arrives. The destination delivers it as if nothing happened. There is no supervision-dependent switchover, so recovery time is zero for the affected traffic.

Failures are detected for **maintenance purposes** through supervision frames rather than for traffic recovery.

#### Supervision Frames

Each DANH periodically sends **HSR supervision frames** (every 2 s by default), using EtherType `0x88FB` (the same supervision EtherType family as PRP) to a reserved multicast address (`01-15-4E-00-01-XX`). These frames let nodes:

- Build a **node table** of every DANH on the ring (the node table also records the ring ports and detects lost supervision frames).
- Detect ring faults, missing nodes, or one-directional failures by observing which port receives supervision frames.
- Report diagnostics to network management tools.

If a node stops receiving supervision frames from another node on one port, it flags a fault for that path, and this information is available through management interfaces.

### Topologies

#### Single Ring

The basic HSR topology: all DANHs connected in a closed ring, with each node's two ring ports connected to its two neighbors.

#### RedBox Attachment

A **RedBox** has two ring ports and one or more interlink ports for SANs or another LAN. It acts on behalf of attached devices: tags frames from the SAN, sends both copies, and strips tags for frames going to the SAN. It also generates supervision frames on behalf of the VDANs behind it.

```mermaid
flowchart LR
    R1["DANH 1"] --- R2["DANH 2"]
    R2 --- RB["RedBox"]
    RB --- R3["DANH 3"]
    R3 --- R1
    RB --- SAN1["SAN (laptop)"]
    RB --- SAN2["SAN (legacy IED)"]
```

#### Coupled Rings (QuadBox)

Two HSR rings can be coupled by **QuadBoxes**, which forward frames between rings while preserving the seamless property. Coupling nodes must filter and forward traffic carefully to avoid loops and to prevent duplicate frames from being amplified.

#### HSR-PRP Coupling

An HSR ring can be attached to two independent PRP LANs (LAN A and LAN B) through RedBoxes acting as HSR-PRP couplers. Such a design lets substations use HSR locally and PRP for a redundant backbone, and it retains zero recovery time end to end.

```mermaid
flowchart TB
    LANA["PRP LAN A"]
    LANB["PRP LAN B"]
    subgraph HSR["HSR Ring"]
        Q1["Coupling RedBox 1"] --- H1["DANH 1"]
        H1 --- H2["DANH 2"]
        H2 --- Q2["Coupling RedBox 2"]
        Q2 --- Q1
    end
    Q1 --- LANA
    Q1 --- LANB
    Q2 --- LANA
    Q2 --- LANB
```

### Bandwidth and Latency Considerations

Because every frame is duplicated, HSR effectively loads each ring link with traffic from all nodes. The worst case for multicast or broadcast traffic is that each frame traverses every link once in each direction.

For a ring where each of $N$ nodes originates traffic at $B_{node}$, the load on a link in the worst case (all multicast or broadcast) is approximately:

$$B_{link} \approx N \times B_{node}$$

This value does not need to double compared with a non-redundant ring because each link only carries a given source's frame in one direction (each copy goes a different way), but multicast traffic saturates the ring faster than in a switched star. Unicast traffic between neighbors, by contrast, may travel only the short path in one direction plus the long path of the other copy until it reaches the destination, so a unicast frame is still emitted twice from the source.

Latency depends on hop count and per-node forwarding mode. HSR nodes commonly use **cut-through** forwarding where supported, which lowers per-hop delay, and store-and-forward implementations add delay proportional to frame length:

$$t_{e2e} \approx k \times (t_{hop} + t_{frame})$$

where $k$ is the number of hops and $t_{frame}$ is the transmission time of the frame at the link speed (for store-and-forward only). Real ring latency figures are hardware-dependent [Unverified].

### Configuration and Deployment

#### Typical Device Parameters

| Parameter | Description |
| --- | --- |
| Redundancy mode | HSR (as opposed to PRP or non-redundant) |
| Ring port A / B | Physical ports assigned to the ring |
| Interlink port | RedBox port toward SAN or non-HSR LAN |
| Supervision interval | Default 2 s (`LifeCheckInterval`) |
| Node forget time | Time before a silent node is removed from the node table (default 60 s) |
| Entry forget time | Duplicate table retention (implementation-specific) |
| Multicast filtering | Optional filtering to limit multicast propagation |

The names above follow the IEC 62439-3 MIB terminology, and exact parameter names vary by vendor.

**Example (generic device configuration pseudocode)**

```plaintext
redundancy mode hsr
  ring-port 1 ethernet 1/1
  ring-port 2 ethernet 1/2
  supervision-interval 2s
  node-forget-time 60s
  no shutdown
!
! RedBox function
redundancy hsr redbox
  interlink-port ethernet 1/3
```

This syntax is illustrative and not any specific vendor's command set.

#### Deployment Guidelines

1. **Use HSR-capable nodes on the ring only:** a standard switch or non-HSR end device cannot forward or tag HSR frames, so attach such devices through a RedBox.
2. **Keep ring size moderate:** ring bandwidth and end-to-end latency grow with node count. Practical ring sizes are commonly kept to a few tens of nodes, depending on traffic [Inference].
3. **Choose link speed carefully:** because ring links carry the aggregate of all traffic, 1 Gbit/s links are common in IEC 61850 substations, while 100 Mbit/s rings need traffic engineering.
4. **Do not run STP, RSTP, or MRP on HSR ring ports:** these protocols conflict with the HSR forwarding logic.
5. **Limit multicast traffic:** GOOSE and Sampled Values use multicast, so filtering or VLAN segmentation reduces ring load. Sampled Values traffic in particular can be bandwidth-intensive.
6. **Synchronize time deliberately:** IEEE 1588 PTP on HSR rings requires HSR-aware transparent or boundary clocks, and IEC 62439-3 references PTP integration with an HSR profile. Timing accuracy depends on hardware support.
7. **Plan for unidirectional faults:** monitoring supervision frames on both ports reveals faults that traffic alone would not, because a single failure is masked by design.

### Comparison with Other Redundancy Protocols

| Feature | HSR | PRP | MRP | DLR | RSTP |
| --- | --- | --- | --- | --- | --- |
| Standard | IEC 62439-3 Cl. 5 | IEC 62439-3 Cl. 4 | IEC 62439-2 | ODVA | IEEE 802.1w |
| Topology | Ring (and rings coupled) | Two parallel LANs | Ring | Ring | Any mesh |
| Recovery time | Zero | Zero | 10-500 ms profiles | Few ms typical [Unverified] | Hundreds of ms to seconds [Inference] |
| Mechanism | Frame duplication in both ring directions | Frame duplication across two LANs | Manager blocks a port | Supervisor blocks a port | Root election, blocked ports |
| Extra infrastructure | None beyond ring nodes | Two complete networks | None | None | None |
| Node hardware | HSR-capable ports | Two ports, PRP LRE | MRP client | DLR-capable ports | Standard switch |
| Typical use | Substations, motion control | Substations, backbones | PROFINET | EtherNet/IP | General IT/OT |

**Key Points**

- HSR needs no second network, unlike PRP, but each node must understand HSR tagging.
- Compared with MRP and DLR, HSR eliminates the recovery interval entirely at the cost of tagged frames and higher link load.
- PRP tolerates any topology per LAN, while HSR is bound to ring-like structures.

### Security and Safety Considerations

- **Frame tagging is unauthenticated:** an attacker with ring access can inject frames with valid sequence numbers, or exhaust duplicate tables. Physical access control and port security are relevant, and IEC 62351 addresses IEC 61850 security separately.
- **Duplicate-discard table exhaustion** is a potential attack surface, and implementations should bound the table.
- **Supervision frame spoofing** can pollute node tables and mislead diagnostics.
- **Single point of failure at RedBoxes:** a SAN behind a RedBox loses redundancy if the RedBox fails, so critical devices should be DANH or dual-attached to separate RedBoxes.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Ring saturation or packet loss | Excess multicast (for example Sampled Values) | Apply multicast filtering, VLANs, or upgrade link speed |
| Devices missing from the node table | Supervision frames lost or filtered | Check ring port faults, supervision interval, and forwarding |
| One ring port receiving no frames | Single-direction fault masked by redundancy | Inspect cable, SFP, and port counters on the affected link |
| Duplicate frames delivered to application | Duplicate discard disabled or table too small | Verify HSR mode and table size on the node |
| Traffic circulating endlessly | A node not removing its own frames | Check firmware, or a non-HSR device on the ring |
| Non-HSR device cannot communicate | Attached directly to ring | Connect through a RedBox |
| Timing errors with PTP | Non-HSR-aware clocks in the ring | Use HSR-aware transparent or boundary clocks |

**Diagnostic Steps**

1. Read the node table and per-port counters from the device management interface or the IEC 62439-3 MIB, where supported.
2. Verify that supervision frames are received on **both** ring ports for every node.
3. Capture traffic with a packet analyzer, filtering on the HSR EtherType.

**Example (Wireshark display filters)**

```plaintext
hsr
```

or by EtherType:

```plaintext
eth.type == 0x892f
```

4. Compare frame counts on port A versus port B to detect asymmetric loss.

### Limitations

- Ring topology (and coupled rings) only, with no general mesh support.
- Every node in the ring must implement HSR, so legacy devices depend on RedBoxes.
- Ring capacity is shared, and worst-case multicast load limits scalability.
- Redundancy covers single failures. Multiple simultaneous faults can partition the ring.
- Protects only the network path. It does not protect against a failed end device or against application-level failures.
- Behavior, table sizes, and forwarding modes vary by vendor and firmware.

**Conclusion**

High-availability Seamless Redundancy achieves zero recovery time by duplicating each frame across both directions of a ring and discarding the second copy at the receiver, so no port blocking or reconvergence is needed. This makes it well suited to IEC 61850 protection and control traffic, at the price of HSR-capable nodes, RedBoxes for legacy devices, and a ring whose links carry the aggregate traffic of all participants. Successful deployment depends on sizing link speeds for multicast load, keeping other redundancy protocols off ring ports, monitoring supervision frames to reveal masked faults, and using RedBoxes or HSR-PRP couplers deliberately at the network edges.

**Related Topics**

- Parallel Redundancy Protocol (PRP) and HSR-PRP coupling
- IEC 62439 series overview (parts 1 to 7)
- IEC 61850 GOOSE and Sampled Values traffic engineering
- RedBox and QuadBox design patterns
- IEEE 1588 PTP with HSR (power profile)
- Media Redundancy Protocol (MRP) and Device Level Ring (DLR)
- Rapid Spanning Tree Protocol (RSTP) in industrial networks
- IEC 62351 security for substation networks
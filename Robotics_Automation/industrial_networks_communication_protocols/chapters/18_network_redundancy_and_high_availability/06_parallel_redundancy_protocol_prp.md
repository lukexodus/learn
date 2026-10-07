## Parallel Redundancy Protocol (PRP)


### Overview

**Parallel Redundancy Protocol (PRP)** is a Layer 2 redundancy protocol standardized in **IEC 62439-3 (Clause 4)**. It achieves **zero recovery time** by attaching each critical node to **two independent, parallel Ethernet networks** (LAN A and LAN B). The source sends every frame on both LANs simultaneously, and the receiver accepts the first copy that arrives and discards the duplicate. Because a copy travels each LAN independently, the failure of any single component in one LAN causes no frame loss and no reconfiguration delay.

PRP is widely used in **IEC 61850** substation automation (station bus and process bus), and also in other applications requiring bumpless redundancy, such as rail, marine, and high-availability industrial control. PRP is defined so that the two LANs are completely independent: they may have different topologies, different speeds, and different switch vendors, and PRP itself requires no switch support.

**Key Points**

- Standard: IEC 62439-3 Clause 4 (PRP); the sibling protocol HSR is defined in Clause 5 of the same part.
- Topology: two disjoint LANs (LAN A and LAN B), each of arbitrary topology (star, tree, or ring), with **DANP** nodes attached to both.
- Recovery time: **zero**, since there is no failover, reconvergence, or blocked-port logic.
- Mechanism: frame duplication at the source, duplicate discard at the destination.
- Redundancy Control Trailer (RCT): a 6-byte trailer appended to the frame, with suffix `0x88FB`; no EtherType change is required for the frame itself.
- Network infrastructure: **standard Ethernet switches** can be used, because the PRP logic resides only in the end nodes and RedBoxes.
- Cost: two complete networks, and each node needs two ports and a Link Redundancy Entity (LRE).

### Design Principle

A PRP node has two Ethernet ports, one per LAN, and presents a **single MAC and IP address** to the upper layers. A **Link Redundancy Entity (LRE)** sits between the network layer and the two ports, handling duplication on transmit and duplicate discard on receive.

| Concept | Description |
| --- | --- |
| **DANP** | Doubly Attached Node running PRP. Two ports (one per LAN) and an LRE. |
| **SAN** | Singly Attached Node. Connected to only one LAN, with no redundancy of its own. |
| **VDAN** | Virtual Doubly Attached Node. A SAN behind a RedBox that appears on the network as a DANP. |
| **RedBox** | Redundancy Box. Connects a SAN or non-PRP network to both LANs, performing the LRE function on the SAN's behalf. |
| **LRE** | Link Redundancy Entity. Performs duplication, tagging, duplicate detection, and supervision. |

```mermaid
flowchart LR
    subgraph NODEA["DANP A (source)"]
        A_UP["Upper layers"] --> A_LRE["LRE"]
    end
    subgraph NODEB["DANP B (destination)"]
        B_LRE["LRE"] --> B_UP["Upper layers"]
    end
    A_LRE -- "copy 1 (RCT, LAN A)" --> SWA["LAN A switches"]
    A_LRE -- "copy 2 (RCT, LAN B)" --> SWB["LAN B switches"]
    SWA --> B_LRE
    SWB --> B_LRE
```

### Frame Format and the Redundancy Control Trailer

PRP does not modify the frame header. Instead, it appends a **Redundancy Control Trailer (RCT)** just before the Ethernet FCS. This design keeps PRP frames readable by ordinary switches and SAN devices, which simply treat the trailer as padding or ignore it.

| Field | Size | Description |
| --- | --- | --- |
| Destination MAC | 6 bytes | Original destination address |
| Source MAC | 6 bytes | Original source address |
| (VLAN tag, optional) | 4 bytes | Standard IEEE 802.1Q tag if used |
| EtherType | 2 bytes | Original EtherType of the payload |
| Payload | variable | Original data (padded to minimum size if needed) |
| **Sequence number** | 16 bits | Per-source incrementing counter, used for duplicate detection |
| **LanId** | 4 bits | `0xA` for LAN A, `0xB` for LAN B |
| **LSDU size** | 12 bits | Size of the payload, allowing the receiver to recognize a valid RCT |
| **PRP suffix** | 16 bits | `0x88FB`, identifying the frame as PRP-tagged |
| FCS | 4 bytes | Frame check sequence recalculated with the trailer |

The RCT adds 6 bytes, so a maximum-size frame may need to fit within the network's maximum frame length. Nodes and switches that do not support frames of this size can drop them, and this is a known deployment consideration. Behavior may vary by vendor.

**Key Points**

- The **LanId** field lets the receiver know which LAN a copy came from, supporting per-LAN diagnostics.
- A SAN receiving a PRP-tagged frame ignores the trailer, because the original frame content is unchanged.
- The **LSDU size** field enables detection of an RCT even when padding or a legacy trailer is present.

### Node Operation

#### Sending (Source DANP)

1. The upper layer hands a frame to the LRE with a single MAC address and IP address.
2. The LRE appends an RCT with the next sequence number for that source (the counter is kept per destination or per source, depending on the implementation, and PRP-1 uses a single per-source counter).
3. It transmits **one copy on each port**, setting LanId to `0xA` on LAN A and `0xB` on LAN B.

#### Receiving (Destination DANP)

1. Copies arrive on both ports, typically at slightly different times.
2. The LRE checks a **duplicate discard table** keyed on source MAC and sequence number.
3. The **first** copy is delivered to the upper layer (with the RCT removed) and recorded. The **second** copy matches the table entry and is dropped.
4. If only one copy ever arrives, it is delivered normally, and the missing copy is counted as an error on the LAN that failed to deliver it.

#### Duplicate Handling Modes

| Mode | Behavior |
| --- | --- |
| **Duplicate Discard** | Standard mode: only the first copy reaches the upper layer. |
| **Duplicate Accept** | Both copies are delivered, used for testing or when the upper layer performs its own detection. |

### Duplicate Detection

Each receiver maintains a **duplicate discard list** per source, with a retention time so the table remains bounded. The retention time must exceed the maximum difference in transit time between the two LANs.

$$t_{retain} > \left| t_{LAN\,A} - t_{LAN\,B} \right|_{max}$$

The standard defines the default **EntryForgetTime** as 400 ms, chosen to cover typical differences between LAN paths. Sequence numbers are 16 bits, so the counter wraps around after 65,536 frames, and the receiver window logic must handle wraparound correctly. If the two LANs have very different latencies (for example, one includes a slow WAN link), the retention time and the drop window must be tuned accordingly [Inference].

$$\Delta t_{skew} = t_{LAN\,B} - t_{LAN\,A}$$

Latency skew that is larger than the retention time causes the second copy to be treated as a new frame, and a duplicate is then delivered to the application.

### Fault Behavior

```mermaid
sequenceDiagram
    participant S as DANP Source
    participant A as LAN A
    participant B as LAN B
    participant D as DANP Destination
    S->>A: copy 1 (LanId A)
    S->>B: copy 2 (LanId B)
    A--xD: lost (switch or cable failure in LAN A)
    B->>D: copy 2 arrives
    Note over D: Accepts copy 2, no interruption
    Note over D: LAN A error counter increments
```

When a component in one LAN fails, the copy on that LAN is lost while the other copy arrives. The destination delivers it without delay, so applications observe no interruption. This masking also means that a failure can go unnoticed unless it is actively monitored, so **supervision** is essential.

#### Supervision Frames

Every DANP periodically sends **PRP_Supervision frames** on both LANs (default interval **LifeCheckInterval = 2 s**), to a reserved multicast address (`01-15-4E-00-01-00` to `01-15-4E-00-01-FF` range, with `01-15-4E-00-01-00` as the default) using EtherType `0x88FB`. Supervision frames carry the node's MAC address and operating mode (whether it is a DANP or acting for a VDAN via a RedBox).

Receivers use them to:

- Build a **node table** of all PRP nodes and the state of each LAN as seen from that node.
- Detect a LAN fault when supervision frames from a peer stop arriving on one port.
- Remove nodes from the table after **NodeForgetTime** (default 60 s) without supervision frames.

### Topologies

#### Basic PRP Network

Two fully separate networks, each with its own switches and cabling, and DANPs connected to both. LAN A and LAN B must have **no interconnection** between them, since a cross-connection would break independence and could produce loops.

#### RedBox Attachment

A **RedBox** connects SANs to both LANs. It has two PRP-side ports and an interlink port toward the SAN or a non-redundant LAN. It performs duplication, tagging, and discard for the devices behind it, and it sends supervision frames on their behalf.

```mermaid
flowchart LR
    subgraph LANA["LAN A"]
        SWA1["Switch A1"] --- SWA2["Switch A2"]
    end
    subgraph LANB["LAN B"]
        SWB1["Switch B1"] --- SWB2["Switch B2"]
    end
    D1["DANP 1"] --- SWA1
    D1 --- SWB1
    D2["DANP 2"] --- SWA2
    D2 --- SWB2
    RB["RedBox"] --- SWA2
    RB --- SWB2
    RB --- SAN["SAN (legacy device)"]
```

#### Connecting SANs Directly

A SAN can be connected to only one LAN. It communicates with any node on that LAN, but it loses redundancy, and it cannot reach nodes on the other LAN unless they are DANPs. This is generally acceptable for non-critical devices.

#### PRP with Ring Topologies Inside a LAN

Each LAN may itself use a ring with **RSTP** or **MRP** internally, giving layered protection: the PRP layer provides seamless redundancy while the ring protocol repairs the failed LAN in the background. This maintains dual-LAN protection soon after a fault, since a second failure in the already-degraded LAN would otherwise remove redundancy.

#### HSR-PRP Coupling

PRP LANs can be coupled to an **HSR** ring through RedBoxes, giving end-to-end zero-recovery-time redundancy. The HSR ring carries traffic between the two PRP LANs, with coupling nodes acting as HSR-PRP RedBoxes.

### PRP-0 and PRP-1

The 2010 edition of IEC 62439-3 defined **PRP-0**, and the 2012 edition introduced **PRP-1** (also called PRP version 1), which changed the tagging to the RCT-based format described above and altered supervision frame handling.

| Aspect | PRP-0 | PRP-1 |
| --- | --- | --- |
| Standard edition | IEC 62439-3:2010 (Ed. 1) | IEC 62439-3:2012 (Ed. 2) and later |
| Frame tagging | Different trailer and supervision definition | RCT with `0x88FB` suffix |
| Interoperability | **Not** interoperable with PRP-1 | Current standard |
| Deployment | Legacy | Used in current products |

Devices implementing only PRP-0 cannot interwork with PRP-1 devices on the same network. Verify the version supported by each device during procurement.

### Bandwidth, Latency, and Load

PRP duplicates every frame, so each LAN carries the **full traffic load** of the network. Unlike HSR, ring links do not carry the sum of all traffic; each LAN is a normal switched network whose capacity is planned independently.

$$B_{LAN\,A} \approx B_{LAN\,B} \approx B_{total}$$

The total capacity used across both LANs is twice the application traffic, but each individual LAN's utilization is unchanged compared with a non-redundant network. Latency is determined by the path through each LAN, and the receiver gets the frame at the time of the **faster** copy:

$$t_{delivery} = \min(t_{LAN\,A},\, t_{LAN\,B})$$

Because delivery follows the faster copy, PRP can slightly reduce average latency when the two LANs have different loads, although jitter characteristics depend on the implementation [Inference].

### Configuration and Deployment

#### Typical Device Parameters

| Parameter | Description | Typical default |
| --- | --- | --- |
| Redundancy mode | PRP (as opposed to HSR or non-redundant) | Device-specific |
| Port A / Port B | Physical ports assigned to LAN A and LAN B | n/a |
| Interlink port | RedBox port toward SAN or non-PRP LAN | n/a |
| LifeCheckInterval | Supervision frame interval | 2 s |
| NodeForgetTime | Time before a silent node is removed from the node table | 60 s |
| EntryForgetTime | Duplicate table entry retention | 400 ms |
| NodeResetTime | Time before an inactive node counter is reset | 60 s (approximately) |
| Duplicate mode | Discard or accept | Discard |

The parameter names follow IEC 62439-3 terminology, and exact names and defaults vary by vendor.

**Example (generic device configuration pseudocode)**

```plaintext
redundancy mode prp
  lan-a-port ethernet 1/1
  lan-b-port ethernet 1/2
  life-check-interval 2s
  node-forget-time 60s
  entry-forget-time 400ms
  duplicate-mode discard
  no shutdown
!
! RedBox function
redundancy prp redbox
  interlink-port ethernet 1/3
```

This syntax is illustrative and not any specific vendor's command set.

#### Deployment Guidelines

1. **Keep LAN A and LAN B physically and logically separate:** no shared switches, no cross-links, and ideally separate power sources and cable routes so that a single event cannot disable both LANs.
2. **Use consistent addressing:** a DANP uses the **same MAC and IP address** on both ports, so both LANs typically use the same IP subnet and VLAN design. Assign VLANs identically on both LANs where VLANs are used.
3. **Limit skew between LANs:** similar path lengths and switch counts keep latency skew below the duplicate-discard window.
4. **Account for the RCT size:** ensure switches accept frames up to the maximum size plus 6 bytes, so full-size frames are not dropped.
5. **Monitor both LANs actively:** because failures are masked, use supervision frames, SNMP, and the IEC 62439-3 MIB to detect degraded redundancy before a second failure occurs.
6. **Attach SANs deliberately:** connect only non-critical devices as SANs, and use RedBoxes with dual attachment for critical legacy devices.
7. **Do not bridge LAN A and LAN B through a SAN or an unmanaged device:** a device with two connections to different LANs can form an unintended path between them.
8. **Synchronize time with a PRP-aware profile:** IEEE 1588 with the power profile (IEEE C37.238 / IEC 61850-9-3) supports PRP with clocks on each LAN, and timing accuracy depends on hardware support.
9. **Isolate management traffic:** manage LANs independently so that an operational error on one does not propagate to the other.

### Comparison with Other Redundancy Protocols

| Feature | PRP | HSR | MRP | DLR | RSTP |
| --- | --- | --- | --- | --- | --- |
| Standard | IEC 62439-3 Cl. 4 | IEC 62439-3 Cl. 5 | IEC 62439-2 | ODVA | IEEE 802.1w |
| Topology | Two parallel LANs of any topology | Ring (and coupled rings) | Ring | Ring | Any mesh |
| Recovery time | Zero | Zero | 10-500 ms profiles | Few ms typical [Unverified] | Hundreds of ms to seconds [Inference] |
| Mechanism | Duplication across two LANs | Duplication in both ring directions | Manager blocks a port | Supervisor blocks a port | Root election, blocked ports |
| Infrastructure | Two complete networks, standard switches | Ring of HSR-capable nodes | Ring of MRP nodes | Ring of DLR nodes | Standard managed switches |
| Frame modification | Trailer (RCT) appended | Tag inserted after source MAC | None | DLR frames | None |
| Switch support required | None | HSR in every node | MRP client | DLR-capable ports | RSTP |
| Typical use | Substations, rail, backbones | Substations, motion control | PROFINET | EtherNet/IP | General IT/OT |

**Key Points**

- PRP needs **no special switches**, which allows reuse of standard infrastructure, but it requires two complete networks.
- HSR avoids the second network but requires every ring node to support HSR.
- PRP tolerates any single failure in one LAN, including switches, cables, and ports, and a second failure in the *other* LAN is what breaks connectivity.

### Security and Safety Considerations

- **RCT and sequence numbers are unauthenticated:** an attacker with network access can inject frames with forged sequence numbers or LanId values, and it can exhaust duplicate tables. Port security and physical access control apply, and IEC 62351 addresses IEC 61850 security separately.
- **Supervision frame spoofing** can pollute node tables and hide or fake faults.
- **Common-cause failures:** shared power, shared cable trays, or a shared management system can defeat the independence that PRP relies on.
- **RedBox as a single point of failure:** a SAN behind a single RedBox loses connectivity if that RedBox fails, so critical devices should be DANPs.
- **Silent degradation:** because a single-LAN fault does not disturb traffic, operators can miss it, and a later second fault then produces an outage.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Duplicate frames reach the application | Duplicate discard disabled, or latency skew above EntryForgetTime | Verify duplicate-discard mode, compare LAN path delays, and tune retention |
| Traffic only reaches SANs on one LAN | SAN attached to a single LAN | Reconnect through a RedBox, or replace with a DANP |
| Full-size frames dropped | Switches reject frames larger than the standard maximum because of the RCT | Enable jumbo or baby-giant frame support (about 1522 to 1530 bytes) |
| Node missing from the node table | Supervision frames filtered or lost | Check supervision interval, multicast filtering, and per-LAN connectivity |
| Errors counted on one LAN only | Degraded LAN (cable, SFP, or switch fault) | Inspect the affected LAN's links and port counters |
| Communication fails between nodes on different LANs | LANs cross-connected, or a PRP-0 and PRP-1 mismatch | Remove the cross-link, and verify the PRP version on each device |
| Broadcast storm | LAN A and LAN B accidentally bridged | Locate the bridging device, and restore separation |

**Diagnostic Steps**

1. Read the node table and per-LAN counters from the device management interface or the IEC 62439-3 MIB, where supported.
2. Verify that supervision frames from each peer arrive on **both** ports.
3. Capture traffic on each LAN separately with a packet analyzer, and compare sequence numbers to find where copies disappear.

**Example (Wireshark display filters)**

```plaintext
prp
```

or for supervision frames:

```plaintext
eth.type == 0x88fb
```

4. Compare per-port received-frame counts (LAN A versus LAN B) to detect asymmetric loss.

### Limitations

- Requires two complete parallel networks, which raises cabling, switch, and maintenance cost.
- Each DANP requires two ports and PRP-capable firmware or hardware, and legacy devices need RedBoxes.
- Duplicated traffic doubles total network load, though each LAN is loaded as a single network would be.
- Protects only the network path. It does not protect against a failed end device or an application-level fault.
- A single fault is masked, so degraded redundancy can persist unnoticed without active supervision.
- PRP-0 and PRP-1 are not interoperable.
- Behavior, table sizes, and defaults vary by vendor and firmware.

**Conclusion**

Parallel Redundancy Protocol delivers zero recovery time by transmitting every frame over two fully independent LANs and discarding the second copy at the receiver, using a trailer-based Redundancy Control Trailer that keeps frames compatible with standard switches. This makes PRP well suited to IEC 61850 substation networks and other applications where even millisecond outages are unacceptable, at the cost of building and maintaining two complete networks. Successful deployment depends on keeping the LANs truly independent, controlling latency skew relative to the duplicate-discard window, accommodating the 6-byte trailer in frame size limits, verifying PRP version compatibility, and monitoring supervision frames so that masked single-LAN faults are repaired before a second failure occurs.

**Related Topics**

- High-availability Seamless Redundancy (HSR) and HSR-PRP coupling
- IEC 62439 series overview (parts 1 to 7)
- RedBox design patterns and SAN attachment
- IEC 61850 GOOSE and Sampled Values traffic engineering
- IEEE 1588 PTP power profile with PRP
- Media Redundancy Protocol (MRP) and Device Level Ring (DLR)
- Rapid Spanning Tree Protocol (RSTP) in industrial networks
- IEC 62351 security for substation networks
## IEEE 802.1CB Frame Replication and Elimination


### Overview

**IEEE 802.1CB, Frame Replication and Elimination for Reliability (FRER)**, provides seamless redundancy for TSN streams. A source or bridge **replicates** each frame of a stream and sends the copies over two or more disjoint paths. A downstream bridge or end station **eliminates** duplicates and delivers a single copy to the application. If one path fails, the copy on the surviving path still arrives, so recovery time is zero: there is no reconvergence, no retransmission, and no dependence on failure detection.

This differs from protocols such as RSTP or MRP, which detect a failure and then reconfigure. Those protocols lose frames during recovery, typically for milliseconds to seconds, which is too long for many control applications. FRER trades bandwidth (each protected stream consumes capacity on every path) for zero-loss recovery from a single failure.

The standard defines functions that can be combined in a bridge or end system:

- **Stream identification:** classifying frames into streams.
- **Sequence generation and encoding:** adding a sequence number to each frame.
- **Stream splitting:** replicating a stream onto multiple member streams.
- **Individual recovery and sequence recovery:** discarding duplicates and detecting lost frames.
- **Stream merging:** combining member streams at a recovery point.

**Key Points**

- FRER protects against **loss** (link or node failure, or random frame loss), not against corrupted content that passes the FCS or against failures affecting all paths.
- It requires **disjoint paths** through the topology. Shared links or nodes create common failure points.
- Behavior of details such as history-window sizes, reset timing, and supported identification types varies by device. Verify against the vendor conformance statement.

### Concepts and Terminology

| Term | Meaning |
| --- | --- |
| **Stream** | A unidirectional flow of frames from one talker to one or more listeners, identified by a stream handle |
| **Compound stream** | The complete protected stream as seen by talker and listener |
| **Member stream** | One of the replicated copies, following one path |
| **Stream handle** | An integer identifying a stream within a system, used to select FRER and PSFP processing |
| **Sequence number** | A 16-bit counter carried in the frame's R-TAG, incremented for each frame of a compound stream |
| **Split point** | The device where a compound stream is replicated into member streams |
| **Merge (recovery) point** | The device where duplicates are eliminated |
| **Relay system** | A bridge or router that forwards member streams |
| **End system** | A talker or listener |

Replication and elimination can be done in an end system or in a bridge. When done in bridges, legacy end stations get protection without modification, at the cost of an unprotected last segment between the end station and the first FRER bridge.

### Network Model

```mermaid
flowchart LR
    T["Talker"] --> S["Split point (sequence generation + replication)"]
    S -->|"Member stream A (seq n)"| A1["Bridge A1"]
    S -->|"Member stream B (seq n)"| B1["Bridge B1"]
    A1 --> A2["Bridge A2"]
    B1 --> B2["Bridge B2"]
    A2 --> M["Merge point (sequence recovery + elimination)"]
    B2 --> M
    M --> L["Listener"]
```

Both member streams carry the same sequence number for a given frame. The merge point accepts the first copy that arrives and discards the later one.

### Stream Identification

Before FRER acts on a frame, the device must associate the frame with a stream. IEEE 802.1CB defines a **stream identification function** with several identification types, and IEEE 802.1Qci (per-stream filtering and policing) reuses it.

| Method | Fields matched | Notes |
| --- | --- | --- |
| Null stream identification | Destination MAC and VLAN ID | Simplest, for streams with unique destination addresses |
| Source MAC and VLAN stream identification | Source MAC and VLAN ID | Useful when many talkers share a destination |
| Active destination MAC and VLAN stream identification | Destination MAC, VLAN ID, and priority, with rewriting on output | Can change destination address or VLAN, allowing a stream to look different on each path |
| IP stream identification | Source and destination IP, DSCP, next protocol, and port range | For IP-based streams |

Identification is performed at ingress and can also be applied at egress (the "in-facing" and "out-facing" sides), which is how a system maps between the stream identifiers used on different links.

### The R-TAG and Sequence Numbers

Each replicated frame carries a **Redundancy Tag (R-TAG)**, a 6-byte field inserted after the source address and VLAN tag, using EtherType `0xF1C1`.

| Field | Size | Meaning |
| --- | --- | --- |
| EtherType | 2 bytes | `0xF1C1` |
| Reserved | 2 bytes | Set to zero |
| Sequence number | 2 bytes | 16-bit value, wraps from 65535 to 0 |

The **sequence generation function** at the split point increments the counter once per frame of the compound stream. Both copies of a frame carry the same value, which lets the merge point identify duplicates. The R-TAG adds 6 bytes to each frame, so link MTU and maximum SDU settings must account for it.

Sequence numbers are compared with modular arithmetic. For a received number $s$ and the last accepted number $r$:

$$\Delta = (s - r) \bmod 2^{16}$$

The frame is treated as newer when $\Delta$ falls in the lower half of the number space, and as older or duplicate when it falls in the upper half. This lets recovery work across the wrap from 65535 to 0.

### Replication (Stream Splitting)

The **stream splitting function** takes frames of one stream and forwards copies on several output ports. In a bridge this is often expressed as a forwarding rule that maps one stream handle to multiple egress ports, each of which may apply its own VLAN, priority, or destination address rewriting through active stream identification.

Considerations:

- **Path disjointness** must be designed into the topology and the VLAN or forwarding configuration. FRER cannot make two paths independent if they share a link.
- **Bandwidth** is multiplied: a stream that needs $B$ bits per second on one path consumes $B$ on every member path, so the network-wide cost is $N_p \times B$ for $N_p$ paths.
- **Per-path timing:** the copies traverse different paths and arrive with different delays. This is expected, and the recovery function tolerates it within the configured window.

### Elimination (Sequence Recovery and Individual Recovery)

Two recovery functions exist, and both discard duplicates by sequence number.

#### Sequence Recovery Function

Sequence recovery operates on a **compound stream** at the merge point, using a **history** of recently accepted sequence numbers. It has two algorithms:

**Vector Recovery Algorithm**

The device keeps `RecovSeqNum` (the highest accepted sequence number) and a bit vector of size `frerSeqRcvyHistoryLength` that records which numbers within the recent window have been received.

For each arriving frame with sequence number $s$:

1. Compute $\Delta = (s - \text{RecovSeqNum}) \bmod 2^{16}$, interpreted as signed.
2. If $s$ is outside the window (too old or too far ahead), the frame is treated as **rogue** and discarded, and a counter increments. A far-ahead value can also indicate a talker restart.
3. If $s$ falls inside the window and its bit is already set, the frame is a **duplicate** and is discarded.
4. If it is inside the window and its bit is clear, the frame is **accepted**, and the bit is set.
5. If $s$ is newer than `RecovSeqNum`, the window slides forward. Skipped positions with no bit set count as **lost frames** on that path.

The history length must cover the maximum skew in arrival time between paths:

$$H \ge \left\lceil \frac{\Delta t_{skew}}{T_{period}} \right\rceil + 1$$

where $\Delta t_{skew}$ is the worst-case difference in path delay and $T_{period}$ is the stream's frame period. A window that is too short discards valid late copies, and one that is too long delays detection of a restarted talker.

**Match Recovery Algorithm**

Match recovery keeps only the last accepted sequence number. A frame is accepted if its number differs from the last accepted, and rejected if equal. It is simpler and needs less state, but it assumes in-order arrival and cannot handle reordering between paths. It suits cases where the two paths preserve order and the skew is below one frame period.

#### Individual Recovery Function

Individual recovery applies the same algorithms to a **single member stream** (per path) instead of the compound stream. It is used to remove duplicates that arise within one path, for example when the topology contains a ring, and to keep the ring-internal sequence consistent before merging. It has its own history and counters per member stream.

#### Recovery Timing and Reset

- **`frerSeqRcvyTakeNoSequence`:** whether frames without an R-TAG are passed or discarded.
- **`frerSeqRcvyResetTimeout`:** if no frame is received for this period, the recovery state resets, so a restarted talker (whose sequence numbers restart) is accepted rather than dropped as rogue. The timeout should exceed the maximum expected gap in the stream and the longest path delay.
- **`frerSeqRcvyInvalidSequenceValue`:** a reserved value some implementations use to mark the recovery state as uninitialized.

### Latency and Delay Analysis

Because the merge point accepts the first copy to arrive, the delivered latency is the minimum of the path latencies, not the maximum:

$$D_{deliver} = \min(D_A, D_B)$$

Each path latency is the sum over its hops:

$$D_p = \sum_{h \in p}\left(d_{proc,h} + d_{queue,h} + \frac{L}{R_h} + d_{prop,h}\right)$$

The worst-case latency guarantee of the protected stream is therefore the worst-case latency of the **best surviving path** at any instant. After a failure of one path, latency becomes that of the remaining path alone.

**Example**

A 200-byte frame crosses two paths at 1 Gbit/s. Path A has 3 hops and path B has 5 hops. Assume 3 µs processing, 1 µs queuing, and 0.5 µs propagation per hop, and a frame time of $\frac{(200+20)\times 8}{10^9} = 1.76\ \mu s$.

$$D_A = 3 \times (3 + 1 + 1.76 + 0.5) = 18.8\ \mu s$$



$$D_B = 5 \times (3 + 1 + 1.76 + 0.5) = 31.3\ \mu s$$

The listener sees the copy from path A at about 18.8 µs. The copy from path B arrives about 12.5 µs later and is discarded. The skew is 12.5 µs, so the history only needs to span a period long enough to cover it. If the frame period is 1 ms, $H \ge 2$ suffices, and larger values add margin. The processing and queuing figures are device-dependent [Inference].

If path A fails, delivery continues with $D_B = 31.3\ \mu s$ and no frame is lost.

### Reliability Analysis

For independent paths with per-path failure probability $p_i$ over a given interval, the probability that a frame is lost is the probability that all paths fail:

$$P_{loss} = \prod_{i=1}^{N_p} p_i$$

For two paths with $p = 10^{-4}$ each, $P_{loss} = 10^{-8}$. This assumes independence. Shared risk, such as a common cable duct, a shared power supply, a shared switch, or a common-mode software fault, breaks the assumption and can dominate the real failure rate. Correlated failures should be assessed explicitly in the design.

The talker, the split point, the merge point and the listener remain single points of failure unless they are themselves duplicated or arranged so that the split and merge functions live inside the end systems.

### Protected Topologies

| Topology | How FRER is applied | Notes |
| --- | --- | --- |
| Ring | Split at the ingress bridge, replicate in both directions around the ring, merge at the egress bridge | Protects against a single link or node failure in the ring. Common in industrial networks |
| Dual-path (ladder) | Two parallel bridge chains from the talker to the listener | Simple to reason about, fully disjoint paths |
| Mesh with disjoint routes | CNC computes two or more disjoint paths per stream | Flexible, needs path computation |
| Dual-attached end systems | Talker and listener each have two ports and perform split and merge themselves | Removes the end-system attachment as a single failure point |
| Mixed with legacy end stations | Edge bridges perform split and merge for single-attached devices | The link between the device and its bridge is unprotected |

### Interaction with Other TSN Mechanisms

| Mechanism | Standard | Interaction with FRER |
| --- | --- | --- |
| Time synchronization | IEEE 802.1AS | Not needed by FRER itself, but needed by scheduled shapers used on member paths. Redundant time domains are often paired with FRER |
| Time-Aware Shaper | IEEE 802.1Qbv | Each member stream needs gate windows on its own path, so schedules are computed per path |
| Frame preemption | IEEE 802.1Qbu / 802.3br | Independent. It reduces blocking on each path |
| Per-stream filtering and policing | IEEE 802.1Qci | Shares stream identification. PSFP can police each member stream, and a fault on one path can then be contained without affecting the other |
| Credit-Based Shaper | IEEE 802.1Qav | Reserved bandwidth is needed on every member path |
| Stream reservation and configuration | IEEE 802.1Qcc | The CNC selects the paths, computes schedules, and configures split and merge points |
| Cyclic Queuing and Forwarding | IEEE 802.1Qch | Cycle alignment must be maintained on all paths, or the skew must be absorbed by the history window |
| Path control and reservation | IEEE 802.1Qca | Provides explicit path control, useful for creating disjoint routes |
| YANG models | IEEE 802.1CBcv | Standard data model for FRER configuration and counters |
| Enhancements | IEEE 802.1CBdb | Extended stream identification and MIB/YANG additions |

### Configuration Examples

#### Linux Concepts

Mainline Linux does not provide a complete, general FRER implementation as of the knowledge available here. Some switch drivers and vendor SDKs offer offloaded FRER, and open-source or vendor-specific extensions exist [Unverified: check your kernel version and platform]. The illustration below is therefore vendor-neutral pseudo-configuration showing the parameters involved.

**Example**



```
# Vendor-neutral pseudo-configuration (not a real CLI)

stream-identification 1
    type            null-stream
    destination-mac 01:00:5e:00:10:01
    vlan            100
    stream-handle   10

frer sequence-generation
    stream-handle   10
    direction       out-facing
    r-tag           enabled

frer stream-split
    stream-handle   10
    egress-port     1 vlan 101
    egress-port     2 vlan 102

frer sequence-recovery
    stream-handle       10
    algorithm           vector
    history-length      16
    reset-timeout-ms    100
    take-no-sequence    false
    latent-error-detection  enabled
```

#### YANG Model

The standard YANG module for FRER is `ieee802-dot1cb-frer`, with stream identification in `ieee802-dot1cb-stream-identification`. A simplified illustrative fragment:

**Example**

```xml
<frer xmlns="urn:ieee:std:802.1CB:yang:ieee802-dot1cb-frer">
  <sequence-recovery>
    <index>1</index>
    <stream-handle>10</stream-handle>
    <algorithm>vector</algorithm>
    <history-length>16</history-length>
    <reset-timeout>100</reset-timeout>
    <take-no-sequence>false</take-no-sequence>
  </sequence-recovery>
</frer>
```

Module names, leaf names, and structure depend on the revision and vendor implementation. Check the modules the device advertises.

### Counters and Latent Error Detection

FRER exposes counters that make hidden degradation visible:

| Counter | Meaning |
| --- | --- |
| `frerCpsSeqRcvyPassedPackets` | Frames accepted by sequence recovery |
| `frerCpsSeqRcvyDiscardedPackets` | Duplicates discarded |
| `frerCpsSeqRcvyOutOfOrderPackets` | Frames accepted out of order (within the window) |
| `frerCpsSeqRcvyRoguePackets` | Frames outside the window, indicating a misconfigured or restarted source |
| `frerCpsSeqRcvyLostPackets` | Sequence positions skipped, meaning a copy did not arrive on any path |
| `frerCpsSeqRcvyTaglessPackets` | Frames without an R-TAG |
| `frerCpsSeqRcvyResets` | Recovery state resets |

**Latent error detection** addresses a key weakness of redundancy: a path can fail silently while the other path keeps the application working, leaving the system one failure away from an outage. The **latent error detection function** compares the rate of discarded duplicates against expected values. It periodically evaluates $\text{LatentErrorRate} = \frac{\text{Discarded}}{\text{Passed}}$. In a healthy dual-path system, the discard rate is roughly equal to the pass rate (one duplicate per delivered frame). A falling discard rate means one path has stopped delivering, and the function raises an alarm. Parameters include `frerSeqRcvyLatentErrorDifference`, `frerSeqRcvyLatentErrorPeriod`, and `frerSeqRcvyLatentErrorResetPeriod`.

**Key Points**

- Without latent error detection or monitoring, a first failure can go unnoticed. The stream keeps arriving, and the redundancy is gone.
- Monitoring lost-packet and discard counters per path should be part of operations, with alarms on any sustained change.

### Design Considerations

- **Disjointness first:** verify with a topology tool that the member paths share no links, bridges, or power domains.
- **Bandwidth budget:** account for the R-TAG overhead of 6 bytes per frame and for the full stream rate on every path.
- **MTU:** raise the maximum frame size where necessary so that the R-TAG does not push maximum-size frames over the limit.
- **History length and reset timeout:** size from measured path skew and stream period, as in the earlier relation, and validate by simulating talker restarts.
- **Where to split and merge:** doing so in the end systems gives the most complete protection. Doing it in bridges suits legacy devices.
- **Combine with PSFP:** per-member-stream policing prevents a fault on one path (for example a babbling bridge) from consuming resources needed by the other.
- **Combine with scheduling:** compute one schedule per path and check that windows are consistent with each path's delay.
- **Failure of the recovery point:** the merge point is a single point of failure unless the listener is dual-attached or the merge is repeated at multiple points.
- **Security:** an attacker who can inject frames with valid sequence numbers can cause legitimate frames to be dropped as duplicates. Port security, VLAN isolation, and filtering of R-TAG frames at the network edge reduce this exposure.

### Comparison with Other Redundancy Approaches

| Aspect | RSTP / MSTP | MRP (IEC 62439-2) | PRP (IEC 62439-3) | HSR (IEC 62439-3) | FRER (802.1CB) |
| --- | --- | --- | --- | --- | --- |
| Recovery mechanism | Reconvergence | Ring manager reconfigures | Duplicate on two LANs | Duplicate around a ring | Duplicate on any disjoint paths |
| Recovery time | Milliseconds to seconds | Tens of milliseconds | Zero | Zero | Zero |
| Topology | Any | Ring | Two independent LANs | Ring | Any (rings, meshes, ladders) |
| Granularity | Whole network | Whole ring | All traffic | All traffic | Per stream |
| Bandwidth cost | Low | Low | Double | Roughly double on the ring | Only for protected streams |
| Tag | None | None | Trailer (RCT) | Header tag | R-TAG |
| Requires special end-node support | No | Ring nodes | Yes (DANP) or redundancy box | Yes (DANH) or redundancy box | Optional, per design |

FRER's per-stream selectivity is its main advantage, since only critical streams pay the bandwidth cost. PRP and HSR predate FRER, and their frame formats are not interoperable with it. Interworking requires a gateway.

### Worked Design Example

A safety-related I/O stream must survive any single link or bridge failure. The stream carries 128-byte frames every 2 ms from a PLC to a drive, across a ring of six bridges.

**Example**

1. **Topology:** the PLC attaches to bridge S1 and the drive attaches to bridge S4. The ring runs S1, S2, S3, S4, S5, S6 and back to S1. The clockwise path is S1, S2, S3, S4 (3 links between bridges). The counter-clockwise path is S1, S6, S5, S4 (3 links between bridges). The paths are disjoint apart from the end bridges.
2. **Split:** S1 identifies the stream, adds the R-TAG with a sequence number, and replicates it on both ring directions, using different VLANs for the two member streams.
3. **Merge:** S4 runs sequence recovery on the compound stream using the vector algorithm.
4. **Frame size:** 128 + 6 (R-TAG) = 134 bytes payload area, and the on-wire size is about 172 bytes, so the frame time at 1 Gbit/s is $\frac{172 \times 8}{10^9} = 1.38\ \mu s$.
5. **Skew:** both paths have 3 ring hops plus the end bridges, so the skew is small, on the order of a few microseconds, far below the 2 ms period. A history length of 8 gives ample margin, and a reset timeout of 10 ms (five periods) allows a restarted PLC to be accepted [Inference: choose based on the plant's restart behavior].
6. **Policing:** PSFP at S1 checks the incoming stream (maximum frame size and time window), and PSFP on each ring port polices each member stream separately.
7. **Monitoring:** latent error detection at S4 raises an alarm if the discard rate drops, meaning one ring direction has stopped delivering.
8. **Result:** a single link or bridge failure in the ring leaves the stream flowing with no loss. Note that S1, S4 and the end-device attachment links remain single points of failure unless the PLC and drive are dual-attached.

### Troubleshooting

| Symptom | Likely cause |
| --- | --- |
| Duplicates reach the application | Recovery not configured at the merge point, or the frames were not identified as one compound stream |
| Frames dropped as rogue | History window too short for the path skew, or reset timeout too long after a talker restart |
| Frames lost even though one path is healthy | Member stream mapped to the wrong VLAN or port, or a shared link fault affecting both paths |
| Oversize frame drops after enabling FRER | R-TAG pushes frames over the MTU or `MaxSDUSize` |
| Low discard counter with no alarm | Latent error detection not enabled, and one path already failed silently |
| Listener sees out-of-order frames | Match recovery used where the paths reorder frames, so switch to vector recovery |
| Talker restart causes a stall | Reset timeout longer than the restart gap, so the new low sequence numbers look old |
| Interoperability failure with PRP or HSR devices | Different tag formats, so a gateway is needed |

**Conclusion**

IEEE 802.1CB gives TSN networks zero-recovery-time redundancy by sending numbered copies of a stream over disjoint paths and eliminating duplicates by sequence number at a recovery point. Its strengths are per-stream selectivity, topology flexibility, and compatibility with scheduled and policed TSN traffic. Its costs are extra bandwidth on every path, the 6-byte R-TAG, and a need for careful path disjointness, window sizing, and configuration through a central controller. Latent error detection and counter monitoring are essential operational companions, since redundancy that has silently degraded provides no protection at all.

**Related Topics**

- IEEE 802.1Qci per-stream filtering and policing on member streams
- IEEE 802.1Qbv Time-Aware Shaper and per-path schedule synthesis
- IEEE 802.1Qca path control and disjoint path computation
- IEEE 802.1Qcc centralized configuration (CUC/CNC) for redundancy
- IEEE 802.1CBcv and 802.1CBdb YANG and MIB extensions
- IEC 62439-3 PRP and HSR, and gateways between PRP/HSR and FRER
- IEC/IEEE 60802 TSN profile for industrial automation and its redundancy requirements
- Redundant time synchronization with multiple gPTP domains
- Reliability modeling and common-cause failure analysis for redundant networks
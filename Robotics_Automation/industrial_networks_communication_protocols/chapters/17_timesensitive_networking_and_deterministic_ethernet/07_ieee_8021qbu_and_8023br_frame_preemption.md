## IEEE 802.1Qbu and 802.3br Frame Preemption


### Overview

**Frame preemption** lets a high-priority ("express") frame interrupt the transmission of a lower-priority ("preemptable") frame on a point-to-point full-duplex Ethernet link. The preemptable frame is split into fragments. The express frame is sent between fragments, and the remaining fragments follow afterward. The receiver reassembles the original frame.

Two standards cooperate:

- **IEEE 802.3br (Interspersing Express Traffic, IET):** defines the MAC-level mechanism: the MAC Merge sublayer, fragment formats, verification handshake, and the additional frame-size and timing rules. It is now part of IEEE 802.3 (Clause 99).
- **IEEE 802.1Qbu (Frame Preemption):** defines the bridge-level management: which traffic classes are express or preemptable, and the per-port control parameters. It is now part of IEEE 802.1Q (Clause 6.7.2, Clause 12.30, and related annexes).

Without preemption, a frame that has started transmission must finish. A maximum-size best-effort frame can therefore block an urgent frame for up to about 12.3 µs at 1 Gbit/s or about 123 µs at 100 Mbit/s. Preemption reduces this blocking to the time of the largest non-preemptable fragment.

**Key Points**

- Preemption is **link-local**. Each link negotiates it independently through the verification handshake.
- Only two MAC service interfaces exist: the **express MAC (eMAC)** and the **preemptable MAC (pMAC)**, combined under one MAC Merge sublayer.
- Preemption does not change the frame format seen by higher layers. The reassembled frame is the original Ethernet frame.
- Details such as minimum fragment size support, additional fragment size, and verification timing can vary by device and implementation. Verify against the vendor conformance statement.

### Why Preemption Matters: Blocking Time

Consider an express frame arriving just after a preemptable frame has started. Without preemption, the worst-case blocking delay is the entire remaining frame:

$$T_{block,np} = \frac{(L_{max} + L_{ovh})}{R}$$

where $L_{max}$ is the maximum frame length in bits, $L_{ovh}$ is preamble, SFD, and interframe gap overhead, and $R$ is the link rate.

**Example**

A 1500-byte payload frame carries 1518 bytes with Ethernet header and FCS, plus 20 bytes of preamble/SFD and interframe gap, giving 1538 bytes or 12,304 bits.

| Link rate | Blocking without preemption | Blocking with preemption (approx.) |
| --- | --- | --- |
| 100 Mbit/s | about 123 µs | about 12 to 15 µs |
| 1 Gbit/s | about 12.3 µs | about 1.2 to 1.5 µs |
| 10 Gbit/s | about 1.23 µs | about 0.12 to 0.15 µs |

The preemption values are approximate and assume the smallest fragment configuration described later. The exact figure depends on the minimum non-final fragment size and the interframe gap handling.

### Architecture

The MAC Merge sublayer sits between the MAC Control layer above and the PHY (through the reconciliation sublayer) below. It exposes two MACs to the upper layers and merges them into one stream on the wire.

```mermaid
flowchart TB
    subgraph "Bridge / End Station"
        Q7["Express queues (e.g. TC7, TC6)"] --> EM["eMAC service interface"]
        Q0["Preemptable queues (TC0 to TC5)"] --> PM["pMAC service interface"]
    end
    EM --> MM["MAC Merge sublayer (802.3br)"]
    PM --> MM
    MM --> RS["Reconciliation sublayer"]
    RS --> PHY["PHY / Wire"]
    MM -.verification and SMD control.-> V["Verify / Respond handshake"]
```

Within the MAC Merge sublayer:

- The **transmit processing** decides when to interrupt a preemptable frame, inserts fragment headers, and ensures the express frame goes out cleanly.
- The **receive processing** uses the SMD (Start MPacket Delimiter) to route received data to the eMAC or pMAC and to reassemble fragments.
- The **verification function** confirms the link partner supports preemption before it is enabled.

### mPackets, SMD and Fragment Framing

On the wire, each piece is an **mPacket**. A normal Ethernet frame begins with a preamble and SFD. With preemption, the SFD position is replaced by an **SMD** (Start MPacket Delimiter) that identifies the type of mPacket, and preemptable fragments after the first carry a **frame count** and use an **FCS variant** to mark whether the fragment is final.

| Element | Purpose |
| --- | --- |
| **SMD-E** | Start of an express frame |
| **SMD-S0 to SMD-S3** | Start of the first fragment of a preemptable frame (S0 to S3 are equivalent starts, used with different frame-count values for the next fragment) |
| **SMD-C0 to SMD-C3** | Start of a continuation fragment. The chosen value must match the expected frame count |
| **SMD-V / SMD-R** | Verify and Respond mPackets used in the verification handshake |
| **Frame count (FRAG_COUNT)** | 8-bit value in continuation fragments that increments (modulo 4 in the SMD-C encoding) so that a lost fragment is detected |
| **mCRC** | The 4-byte CRC at the end of a non-final fragment. It is the FCS value XORed with `0x0000FFFF` so a receiver can tell a non-final fragment (mCRC) from a final one (normal FCS) |

The frame count in the SMD-C values (0 to 3, cycling) lets the receiver detect a missing fragment, since the sequence number must advance by one for each continuation.

Simplified sequence:

```plaintext
Time -->
[pkt A start: SMD-Sx | payload part 1 | mCRC]     <- preemptable fragment 1
[express frame: SMD-E | full frame | FCS]         <- express frame, sent whole
[pkt A cont: SMD-Cx | payload part 2 | FCS]       <- final fragment, normal FCS
```

### Fragment Size Rules

Fragmentation is constrained so that fragments are not too short to process and so that the smallest fragments do not waste bandwidth.

- **Minimum fragment size:** every fragment except possibly the last must carry at least 60 bytes of frame data in its payload region (the first fragment counts from the start of the destination address). The standard defines this minimum through the *additional fragment size* mechanism.
- **Additional fragment size (addFragSize):** a 2-bit value (0 to 3) that raises the minimum non-final fragment size to $64\,(1 + \text{addFragSize})$ bytes. So the possible minimums are 64, 128, 192, and 256 bytes. A larger value reduces overhead and fragment processing load but increases the worst-case wait before an express frame can preempt.
- **Remaining size rule:** a frame is only preempted if the remaining part would itself be at least 60 bytes, so the tail fragment is not too short. A frame shorter than roughly 124 bytes (two minimum fragments) is effectively not preemptable [Unverified: exact threshold depends on the addFragSize setting and implementation].

The worst-case time an express frame waits for a preemption opportunity can be written as:

$$T_{block,p} \approx \frac{L_{frag,min} + L_{ovh,frag}}{R}$$

where $L_{frag,min}$ is the minimum non-final fragment size in bits (based on the addFragSize setting) plus fragment framing overhead ($L_{ovh,frag}$, including mCRC and interframe gap). At 1 Gbit/s with the 64-byte minimum, this is roughly a few hundred nanoseconds of fragment time plus the gap, which is the source of the roughly 1 µs figures in the table.

**Key Points**

- Smaller addFragSize gives lower latency for express traffic but more fragment overhead. Larger values give the reverse.
- Each fragment adds overhead: a new SMD, mCRC/FCS (4 bytes), and interframe gap. Fragmenting a frame into $n$ pieces adds about $(n-1)\times 4$ bytes of CRC plus a delimiter and gap per extra fragment.

### Verification Handshake

Before a port may preempt, the link partner must be shown to support it. This avoids sending mPackets that a non-supporting device would treat as errors.

1. **Verification disabled:** if verification is off (`verifyDisableTx` set), preemption can be enabled by configuration when both sides are known to support it. This is useful for controlled deployments.
2. **Verification enabled (default):** the local MAC sends a **Verify mPacket** (SMD-V). The peer replies with a **Respond mPacket** (SMD-R). If the response arrives, the link state becomes verified and the local transmit side may preempt.
3. **Retry and failure:** the verification runs with a timer (`verifyTime`, configurable, typically 10 ms by default in a range of 1 to 128 ms). After a limited number of failed attempts, the state becomes *failed* and preemption stays disabled.
4. **Re-verification** happens on link up or when the MAC Merge is re-enabled.

State summary:

| State | Meaning |
| --- | --- |
| INIT_VERIFICATION | Starting verification |
| VERIFYING | Verify sent, waiting for response |
| SUCCEEDED | Peer verified. Preemption can be active |
| FAILED | Peer did not respond. Preemption remains off |
| DISABLED | Verification disabled by configuration |

Preemption is only active when three conditions hold: the local `preemptionEnabled` (administrative) is true, the local verification state is SUCCEEDED or DISABLED, and the link is full duplex. This is the *preemption active* condition.

### Express vs. Preemptable Classification

At the bridge level (802.1Qbu), each traffic class on an egress port is assigned an **admin status** of `express` or `preemptable`, held in the `framePreemptionStatusTable`.

- Assignment is per priority (or per traffic class after priority mapping). A common design puts the highest one or two classes (for example TC7 and TC6, carrying scheduled control traffic) in express, and everything else in preemptable.
- Express frames are never preempted and always take priority over preemptable frames when an interruption is possible.
- Control frames critical to the link (including PTP event messages and some protocols) are often assigned to the express class to reduce timestamp jitter, depending on system design.

The classification interacts with queue ordering. Express classes should sit above preemptable classes in strict priority terms, so the transmit selection function serves express queues first.

### Interaction with the Time-Aware Shaper

Preemption complements IEEE 802.1Qbv Time-Aware Shaper (TAS), a gate-based scheduler that opens and closes per-queue transmission gates on a cyclic schedule.

- **Guard band reduction:** without preemption, TAS needs a guard band before each protected window that covers a maximum-size interfering frame (about 12.3 µs at 1 Gbit/s). With preemption, a preemptable frame can be cut off when the gate closes, so the guard band shrinks to roughly the largest non-preemptable fragment time.
- **Hold and Release operations:** the Gate Control List can use `Set-And-Hold-MAC` and `Set-And-Release-MAC` operations. *Hold* signals the MAC Merge to stop preemptable transmission at the next legal fragment boundary so the express window is clear. *Release* lets the preemptable MAC resume. This gives the schedule direct control over the preemption boundaries.
- **Bandwidth efficiency:** guard bands waste the time in which no new transmission can start. Preemption converts most of that wasted time back into usable transmission time for best-effort traffic, at the cost of fragment overhead.

**Example**

At 100 Mbit/s with a 500 µs cycle, a 123 µs guard band wastes about 25% of each cycle. With preemption and a 64-byte minimum fragment, the guard band drops to roughly 10 to 15 µs, or about 2 to 3% of the cycle.

### Latency Analysis

For an express frame of length $L_e$ waiting at one hop, the worst-case per-hop queuing and blocking delay without other express traffic queued ahead is:

$$D_{hop,e} = T_{block,p} + \frac{L_e + L_{ovh}}{R} + d_{proc} + d_{prop}$$

For $n$ hops:

$$D_{e2e} = \sum_{h=1}^{n} D_{hop,e,h}$$

If several express frames can contend at the same port, add the transmission time of the express frames ahead of it. Express frames are not preempted by each other, so they queue in order.

**Example**

A 100-byte express frame over three 1 Gbit/s hops. On-wire size is 120 bytes (960 bits), giving 0.96 µs transmission per hop. Assume worst-case blocking of 1.5 µs per hop, 3 µs processing, and 0.5 µs propagation:

$$D_{hop,e} \approx 1.5 + 0.96 + 3 + 0.5 = 5.96\ \mu s$$



$$D_{e2e} \approx 3 \times 5.96 \approx 17.9\ \mu s$$

Processing delay is device-dependent [Inference]. Without preemption, the blocking term becomes about 12.3 µs per hop, increasing the total by roughly 32 µs.

### Cost and Overhead

Preemption is not free:

- **Fragment overhead:** each additional fragment costs an extra CRC (4 bytes), an SMD, and an interframe gap. Frequently preempting large frames reduces goodput slightly.
- **Minimum size constraints:** short frames cannot be preempted, so a burst of short preemptable frames still creates blocking of one whole short frame.
- **Complexity:** both link partners must support the feature and be verified. Some silicon has limited support (for example a subset of the addFragSize values or fewer preemptable queues) [Unverified: varies by device].
- **Interoperability:** because the mechanism is link-by-link, a path through a device without preemption gets no benefit on that hop, and its blocking cost returns.

### Configuration and Management

#### Linux `ethtool` MAC Merge Configuration

Recent Linux kernels expose IET through ethtool netlink for supported drivers. Availability depends on kernel version and driver.

**Example**

```bash
# Show MAC Merge state
ethtool --show-mm eth0

# Enable preemption, verification, and set additional fragment size
ethtool --set-mm eth0 pmac-enabled on tx-enabled on \
        verify-enabled on verify-time 10 tx-min-frag-size 60
```

**Output** (illustrative)



```
MAC Merge layer state for eth0:
pMAC enabled: on
TX enabled: on
TX active: on
TX minimum fragment size: 60
RX minimum fragment size: 60
Verify enabled: on
Verify time: 10
Max verify time: 128
Verification status: SUCCEEDED
```

Field names, defaults and supported values depend on the ethtool and kernel versions [Unverified].

#### Linux `tc` with `taprio` and Frame Preemption

The `taprio` qdisc can mark traffic classes as preemptable in recent kernels through the `fp` parameter when hardware and driver support it.

**Example**

```bash
tc qdisc replace dev eth0 parent root handle 100 taprio \
    num_tc 4 \
    map 3 3 2 1 0 0 0 0 0 0 0 0 0 0 0 0 \
    queues 1@0 1@1 1@2 1@3 \
    base-time 1700000000000000000 \
    sched-entry S 08 200000 \
    sched-entry S 07 800000 \
    fp E E P P \
    clockid CLOCK_TAI \
    flags 0x2
```

Here `fp E E P P` is intended to mark the first two traffic classes express (`E`) and the last two preemptable (`P`); check the ordering and syntax against your `tc` version [Unverified]. Some hardware requires enabling MAC Merge with `ethtool` first.

#### YANG and SNMP Models

IEEE 802.1Q defines management objects in the `ieee802-dot1q-preemption` YANG module (and corresponding MIB). Typical leaves:

| Object | Meaning |
| --- | --- |
| `frame-preemption-status-table` | Per-priority express/preemptable status |
| `hold-advance` / `release-advance` | Hardware-reported advance times for hold and release |
| `preemption-active` | Whether preemption is currently operating on the port |
| `hold-request` | Current hold/release state requested by the schedule |

The 802.3 side is modeled with the MAC Merge registers (`aMACMergeVerifyTime`, `aMACMergeEnableTx`, `aMACMergeAddFragSize`, and related). Module and leaf naming may vary by revision and vendor.

### Fragment Reception and Error Handling

The receiver reassembles frames using the SMD and the frame count.

- **Continuation matching:** an SMD-C is accepted only if its frame count matches the expected value for the frame in progress. A mismatch means a fragment was lost, and the partially received frame is discarded.
- **Timeout of incomplete frames:** if the final fragment never arrives (for example, after a link glitch), the partial frame is discarded and an error counter increments.
- **mCRC verification:** every non-final fragment's mCRC is checked. A bad mCRC discards the frame in progress and increments an error counter.
- **Statistics counters:** the MAC Merge MIB defines counters such as assembly errors, SMD errors, assembly OK, fragment count RX, and fragment count TX. Persistent nonzero assembly or SMD error counters indicate link quality or configuration issues.
- **Express frame errors:** an express frame has its own normal FCS check and is handled by the eMAC as usual.

### Deployment Considerations

- **Full-duplex, point-to-point only:** preemption is not defined for half-duplex or shared media.
- **PHY and speed support:** IET applies to the full-duplex speeds specified in IEEE 802.3, and support at each rate is silicon-dependent.
- **Time synchronization:** preemption itself does not require synchronized time, but its combination with TAS does. If used with TAS, gPTP (IEEE 802.1AS) provides the common time base.
- **Uniform configuration:** both ends of each link must agree on addFragSize and enable states. Mismatched settings can leave preemption disabled on that link, or reduce the benefit, without an obvious error.
- **Non-supporting devices in the path:** each hop is independent, so a mixed path works but only the hops with active preemption gain the reduced blocking.
- **Security and PTP:** placing PTP event messages in express reduces timestamp variation. Confirm that your hardware timestamps at the correct point in the merged datapath.

### Troubleshooting

| Symptom | Likely cause |
| --- | --- |
| Preemption never becomes active | Verification failed, peer does not support IET, or link is not full duplex |
| Verification succeeds but no latency improvement | Traffic classes not marked express, or express traffic is scheduled behind other express traffic |
| Rising assembly or SMD error counters | Link errors, mismatched addFragSize handling, or a peer that resets mid-frame |
| Throughput lower than expected | Excessive fragmentation overhead, especially with small addFragSize and heavy express traffic |
| Frames dropped during schedule changes | Hold/Release timing not matched to the gate schedule, or advance times not accounted for |
| Verification flaps after link renegotiation | Verify timer too short for the peer's response time |

**Key Points for Design**

- Mark only the truly time-critical classes as express. Marking too many classes as express removes the benefit, because express frames cannot preempt each other.
- Choose addFragSize by balancing overhead against the express-latency target. The default minimum (64 bytes) is best for the lowest latency.
- Use preemption together with TAS when guard bands consume too much of a short cycle.
- Re-verify after link changes, and monitor MAC Merge counters as part of network health checks.

### Comparison: With and Without Preemption

| Aspect | Without preemption | With 802.1Qbu / 802.3br |
| --- | --- | --- |
| Worst-case express blocking | One full maximum-size frame | One minimum-size fragment plus gap |
| TAS guard band | Sized for the maximum frame | Sized for a small fragment |
| Overhead | None | Extra CRC, delimiter and gap per fragment |
| Requirements | None | Full duplex, verified peer, MAC Merge hardware |
| Effect on short frames | Not applicable | Short frames cannot be preempted |

**Conclusion**

Frame preemption addresses the last major source of unavoidable delay on a TSN egress port: a large frame already in progress. IEEE 802.3br supplies the MAC Merge sublayer, fragment framing, and verification. IEEE 802.1Qbu supplies the bridge-level classification and management. Together with the Time-Aware Shaper, preemption cuts guard bands and worst-case latency by roughly an order of magnitude on slower links, with a modest cost in fragment overhead and a requirement for compatible, verified hardware at both ends of every link that uses it.

**Related Topics**

- IEEE 802.1Qbv Time-Aware Shaper and the Hold/Release gate operations
- IEEE 802.3 Clause 99 MAC Merge sublayer and SMD encodings
- IEEE 802.1Qci per-stream filtering and policing
- IEEE 802.1AS gPTP and timestamping in a merged datapath
- Worst-case latency analysis with network calculus for TSN
- Linux `ethtool` MAC Merge and `taprio` offload internals
- IEC/IEEE 60802 TSN profile for industrial automation
- Preemption-aware schedule synthesis
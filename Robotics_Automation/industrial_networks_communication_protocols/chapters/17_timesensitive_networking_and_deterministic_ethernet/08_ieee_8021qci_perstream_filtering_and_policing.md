## IEEE 802.1Qci Per-Stream Filtering and Policing


### Overview

**IEEE 802.1Qci (Per-Stream Filtering and Policing, PSFP)** defines ingress-side traffic control for TSN bridges and end stations. It is now part of IEEE 802.1Q (Clause 8.6.5 and Clause 8.6.5.x, with management in Clause 12.31). PSFP inspects each frame as it arrives at a port, associates it with a **stream**, and decides whether the frame is forwarded, dropped, or marked, based on three cooperating functions:

1. **Stream filters** identify a stream and check each frame against per-stream rules (for example, a maximum frame size).
2. **Stream gates** open and close on a synchronized schedule, so a frame is admitted only during its allowed time window.
3. **Flow meters** enforce rate limits using a two-bucket token algorithm and can mark or drop non-conforming frames.

PSFP protects scheduled and reserved traffic from faults. A babbling talker, a misconfigured device, or a malicious node can send too much traffic, send at the wrong time, or send oversized frames. Without ingress policing, such traffic can consume queue space and egress windows reserved for other streams, breaking the latency guarantees that IEEE 802.1Qbv Time-Aware Shaper (TAS) and other TSN shapers provide.

**Key Points**

- PSFP operates at **ingress**, before frames reach egress queues. Egress shaping (TAS, Credit-Based Shaper) and ingress policing are complementary.
- PSFP is a per-stream mechanism. Its granularity is finer than per-class or per-port policing.
- Time-based stream gates depend on synchronized time, typically provided by IEEE 802.1AS (gPTP).
- Table sizes, counters, supported meter modes and gate-list length differ by silicon. Verify against the device conformance statement.

### Position in the Bridge Ingress Pipeline

Ingress processing in a PSFP-capable bridge is ordered as follows:

```mermaid
flowchart LR
    A["Frame received"] --> B["Stream identification (802.1CB Clause 6)"]
    B --> C["Stream handle and priority (IPV)"]
    C --> D["Stream Filter Instance (SFI)"]
    D --> E["Stream Gate Instance (SGI)"]
    E --> F["Flow Meter Instance (FMI)"]
    F --> G["Forwarding decision and queue mapping"]
    D -.fail.-> X["Drop and count"]
    E -.gate closed.-> X
    F -.red.-> X
```

Frames that do not match any stream filter follow a default path (often a best-effort or wildcard filter, which can itself be rate limited). Frames that pass the whole chain proceed to the forwarding process and to the egress queues, where the TAS and other shapers apply.

### Stream Identification

PSFP relies on the **stream identification** function defined in IEEE 802.1CB (Frame Replication and Elimination for Reliability). It assigns a **stream_handle**, an integer that identifies the stream inside the bridge, to each received frame. Identification methods (identification types) include:

| Method | Fields matched |
| --- | --- |
| Null stream identification | Destination MAC address and VLAN ID |
| Source MAC and VLAN stream identification | Source MAC address and VLAN ID |
| Active stream identification | Destination MAC, VLAN ID, and priority, with rewriting of address and VLAN on output |
| IP stream identification | Destination and source IP, DSCP, next protocol, and L4 port range |

A frame can be identified as belonging to no stream. In that case, a stream filter that specifies a *wildcard* stream handle can still act on it.

### The Three PSFP Tables

PSFP is configured through three tables that reference each other by identifier.

```plaintext
Stream Filter Table   ->  references a Stream Gate ID and zero or more Flow Meter IDs
Stream Gate Table     ->  holds the gate control list (schedule)
Flow Meter Table      ->  holds rate parameters (CIR, CBS, EIR, EBS)
```

#### Stream Filter Instance (SFI)

Each entry of the **Stream Filter Table** is matched by:

- **stream_handle:** the identified stream (or a wildcard).
- **priority specification:** a specific priority value, or a wildcard, to be matched against the frame's priority.

An entry that matches supplies the following parameters:

| Parameter | Meaning |
| --- | --- |
| `StreamFilterInstanceID` | Table index |
| `MaxSDUSize` | Maximum accepted frame size, with the exact counting rule (which bytes are included) defined by the standard. A larger frame is dropped |
| `StreamBlockedDueToOversizeFrameEnable` | If true, an oversize frame blocks the stream entirely until administratively cleared |
| `StreamGateInstanceID` | The stream gate that applies |
| `FlowMeterInstanceID` | The flow meter that applies (optional) |
| `GateClosedDueToInvalidRxEnable` | When the gate sees an invalid reception (for example, wrong time), it can close itself |
| `GateClosedDueToOctetsExceededEnable` | The gate closes when the octet budget of an interval is exceeded |

The blocked-stream option is a strong protection. A single oversize frame from a talker that violates its traffic specification stops the stream, and the fault is visible to management.

**Counters** per filter instance include matching frames, passing frames, not-passing frames, and separate counts for failures due to gate, oversize, and meter. These counters are the primary evidence during fault diagnosis.

#### Stream Gate Instance (SGI)

The stream gate applies **time-based admission**. It is conceptually similar to the TAS transmission gate but applies at ingress, and it also determines the frame's **internal priority value (IPV)**.

Parameters:

| Parameter | Meaning |
| --- | --- |
| `GateEnable` | Enables the schedule |
| `AdminBaseTime` / `OperBaseTime` | The PTP time at which the cycle begins |
| `AdminCycleTime` / `OperCycleTime` | The period of the schedule, as a rational number of seconds |
| `AdminCycleTimeExtension` | Time added on schedule changeover |
| `AdminControlList` / `OperControlList` | The stream gate control list |
| `AdminGateStates` / `OperGateStates` | The initial open or closed state |
| `AdminIPV` / `OperIPV` | The default internal priority value |
| `GateClosedDueToInvalidRx` | Whether a closed gate was caused by an invalid reception |
| `GateClosedDueToOctetsExceeded` | Whether the gate was closed by an octet overrun |

Each **gate control entry** contains:

- **GateState:** open or closed.
- **IPV specification:** an internal priority to assign, or "null" to keep the frame's original priority.
- **TimeInterval:** the duration of the entry, in nanoseconds.
- **IntervalOctetMax:** the maximum number of octets accepted during this interval (or unlimited).

The schedule repeats with cycle time $T_c$, and the entries fill the cycle:

$$T_c \ge \sum_{i=1}^{N} T_i$$

The active entry at time $t$ is found from the base time $t_0$:

$$\tau = (t - t_0) \bmod T_c$$

An entry $k$ is active when $\sum_{i<k} T_i \le \tau < \sum_{i\le k} T_i$.

A frame arriving while the gate is closed is dropped (in the standard model, the frame is discarded and counted). A frame arriving while the gate is open is passed on, and its IPV may be rewritten, which allows the bridge to steer the frame into a specific egress queue independent of its original PCP.

**Key Points**

- The **IPV** decouples egress queue selection from the PCP carried in the frame. A stream can be forced into the correct traffic class even if the talker marked the priority incorrectly.
- `IntervalOctetMax` gives a per-interval byte budget, adding a volume limit on top of the time window.
- Gate schedules at ingress must be aligned with the egress TAS schedule of the same stream. A frame admitted at ingress must arrive early enough (and not too early) to meet its egress window.

#### Flow Meter Instance (FMI)

Flow meters implement a **two-rate, two-bucket** policer in the style of MEF 10.3 and the IETF two-rate three-color marker. The meter classifies frames as **green**, **yellow**, or **red**.

Parameters:

| Parameter | Meaning |
| --- | --- |
| `CIR` | Committed information rate (bits per second or bytes per second) |
| `CBS` | Committed burst size (committed bucket depth) |
| `EIR` | Excess information rate |
| `EBS` | Excess burst size (excess bucket depth) |
| `CF` | Coupling flag: when set, overflow tokens from the committed bucket can fill the excess bucket |
| `CM` | Color mode: color-blind or color-aware |
| `DropOnYellow` | If true, yellow frames are dropped |
| `MarkAllFramesRedEnable` | If true, a red frame turns the meter permanently red until cleared |

Token buckets refill at their configured rates. A frame of length $L$ is evaluated in order:

1. If the committed bucket has at least $L$ tokens, the frame is **green** and $L$ tokens are removed.
2. Else, if the excess bucket has at least $L$ tokens, the frame is **yellow** and $L$ tokens are removed from the excess bucket.
3. Else, the frame is **red** and dropped.

Bucket levels evolve as:

$$B_c(t) = \min\left(CBS,\; B_c(t_{prev}) + CIR\cdot (t - t_{prev})\right)$$



$$B_e(t) = \min\left(EBS,\; B_e(t_{prev}) + EIR\cdot (t - t_{prev})\right)$$

With the coupling flag set, tokens that would overflow $B_c$ are added to $B_e$ instead, so unused committed capacity becomes available as excess capacity.

In **color-aware** mode, frames arrive with a drop-eligible indicator (DEI) or other marking. Frames already marked yellow cannot consume committed tokens, and frames marked red are dropped.

**Marking use:** a yellow frame may be forwarded with DEI set, so downstream congestion handling drops it first, while red frames are discarded at ingress.

### Frame Processing Flow

The full decision procedure for an incoming frame:

1. Identify the stream and obtain the `stream_handle`.
2. Find the matching stream filter by stream handle and priority. If none matches, apply the default treatment (forward unpoliced, or drop, depending on configuration).
3. Check `MaxSDUSize`. An oversize frame is dropped. If `StreamBlockedDueToOversizeFrameEnable` is set, the stream becomes blocked.
4. Pass the frame through the stream gate. A closed gate drops it. The `IntervalOctetMax` budget is decremented, and exceeding it can close the gate for the interval or block the stream.
5. Apply the IPV from the active gate entry.
6. Pass the frame through the flow meter (if one is referenced). Red frames are dropped, and yellow frames are dropped or marked according to configuration.
7. Forward the surviving frame to the forwarding process.

### Dimensioning Example

A motion controller sends a 100-byte payload frame every 1 ms (cycle time 1 ms) toward a drive.

**Example**

- **Frame size:** 100 bytes payload plus 18 bytes header and FCS plus a 4-byte VLAN tag = 122 bytes. The on-wire size including preamble and interframe gap is 142 bytes. Whether policing uses the L2 frame size or on-wire size depends on the device's counting rule [Unverified: implementation-specific].
- **MaxSDUSize:** set to about 128 bytes, with a small allowance for tag variations.
- **Stream gate window:** the talker transmits at a known offset in the cycle. The gate is open for 50 µs around the expected arrival time, and closed for the remaining 950 µs. The window width covers talker jitter, propagation delay variation, and the synchronization error $\epsilon_{sync}$ between the talker's and the bridge's clocks.
- **IntervalOctetMax:** 128 bytes for the open window, so a second frame in the same window is rejected.
- **Flow meter:** the average rate is $\frac{122 \times 8\ \text{bits}}{1\ \text{ms}} = 976\ \text{kbit/s}$. Set CIR slightly higher (about 1.1 Mbit/s), CBS to two frame lengths (about 244 bytes), and EIR to 0.

Gate schedule:

| Entry | Gate | IPV | Interval (ns) | IntervalOctetMax |
| --- | --- | --- | --- | --- |
| 0 | Closed | null | 475000 | 0 |
| 1 | Open | 7 | 50000 | 128 |
| 2 | Closed | null | 475000 | 0 |

The intervals sum to 1,000,000 ns, matching the 1 ms cycle. The IPV of 7 places admitted frames in the highest traffic class, whichever PCP the talker set.

#### Window Sizing

The window must cover the worst-case arrival uncertainty:

$$W_{gate} \ge J_{talker} + J_{net} + 2\epsilon_{sync}$$

where $J_{talker}$ is transmit-time jitter at the talker, $J_{net}$ is variation accumulated on upstream hops, and $\epsilon_{sync}$ is the time error between neighbors. A window that is too narrow drops legitimate frames, and one that is too wide weakens protection.

### Fault Scenarios and Protection

| Fault | PSFP response |
| --- | --- |
| Babbling talker sends far above its rate | Flow meter marks red and drops excess frames. Gate `IntervalOctetMax` also limits volume |
| Talker transmits at the wrong time | Stream gate is closed at that time, so the frame is dropped |
| Oversized frame | `MaxSDUSize` drops it, and blocking (if enabled) stops the stream |
| Wrong PCP marking | IPV override places the frame in the correct internal class, or an unmatched priority is rejected by the filter |
| Unknown stream sends into a protected VLAN | No matching filter, so the default rule (drop or rate-limit) applies |
| Denial-of-service from a compromised end device | Per-stream limits contain damage to that stream, protecting other streams |
| Time synchronization loss at the bridge | Gate schedule may no longer align. Behavior is device-dependent, so define a safe fallback [Inference] |

**Key Points**

- Protection is most effective when the bridge closest to the end device (the edge bridge) applies PSFP, so a fault is contained at its source.
- PSFP does not detect a fault that stays within the declared traffic envelope. A stream that sends valid frames at the wrong content level is a higher-layer concern.

### Configuration Examples

#### Linux `tc` with `gate` and `police` Actions

Linux implements PSFP concepts with the `gate` action (time-based stream gate) and the `police` action (metering), used together with the `flower` classifier. Support requires kernel and hardware or driver offload, and semantic details vary by version.

**Example**

```bash
# Ingress qdisc
tc qdisc add dev eth0 clsact

# Match the stream (destination MAC and VLAN), apply gate and policer
tc filter add dev eth0 ingress protocol 802.1Q flower skip_sw \
    dst_mac 01:00:5e:00:00:10 vlan_id 100 vlan_prio 3 \
    action gate base-time 1700000000000000000 \
        sched-entry close 475000 -1 -1 \
        sched-entry open  50000  7 128 \
        sched-entry close 475000 -1 -1 \
        clockid CLOCK_TAI \
    action police rate 1100kbit burst 244 conform-exceed drop
```

In the `sched-entry` lines, the fields are gate state, interval in nanoseconds, internal priority value (`-1` meaning no change), and maximum octets (`-1` meaning unlimited) [Unverified: confirm syntax against your iproute2 version].

**Output** (illustrative)



```
$ tc -s filter show dev eth0 ingress
filter protocol 802.1Q pref 49152 flower chain 0 handle 0x1
  dst_mac 01:00:5e:00:00:10 vlan_id 100 vlan_prio 3
  in_hw in_hw_count 1
        action order 1: gate index 1 clockid TAI
        base-time 1700000000000000000 cycle-time 1000000
        index 0 gate state: close interval 475000 ipv -1 max-octets -1
        index 1 gate state: open  interval 50000  ipv 7  max-octets 128
        index 2 gate state: close interval 475000 ipv -1 max-octets -1
        Sent 61000 bytes 500 pkt (dropped 3, overlimits 3)
```

The `in_hw` flag indicates the rule is offloaded to hardware. Software fallback processes frames on the CPU and cannot provide deterministic timing.

#### YANG Model

IEEE 802.1Qci is modeled in `ieee802-dot1q-psfp`. A simplified illustrative fragment:

**Example**

```xml
<stream-filters xmlns="urn:ieee:std:802.1Q:yang:ieee802-dot1q-psfp">
  <stream-filter-instance-table>
    <stream-filter-instance-id>1</stream-filter-instance-id>
    <stream-handle>10</stream-handle>
    <priority-spec>3</priority-spec>
    <max-sdu-size>128</max-sdu-size>
    <stream-blocked-due-to-oversize-frame-enable>true</stream-blocked-due-to-oversize-frame-enable>
    <stream-gate-ref>1</stream-gate-ref>
    <flow-meter-ref>1</flow-meter-ref>
  </stream-filter-instance-table>
</stream-filters>
```

Leaf names and structure depend on the revision and the vendor implementation. Check the modules the device advertises.

### Interaction with Other TSN Mechanisms

| Mechanism | Standard | Relationship to PSFP |
| --- | --- | --- |
| Time synchronization | IEEE 802.1AS | Provides the time base for stream gate schedules |
| Time-Aware Shaper | IEEE 802.1Qbv | Egress counterpart. PSFP ingress gates should align with the egress gate windows of the same stream |
| Frame replication and elimination | IEEE 802.1CB | Shares the stream identification function. Redundant copies of a stream may need separate filter entries per path |
| Frame preemption | IEEE 802.1Qbu / 802.3br | Independent of PSFP, though both contribute to protecting express traffic |
| Credit-Based Shaper | IEEE 802.1Qav | PSFP can police reserved streams that CBS then shapes |
| Asynchronous Traffic Shaping | IEEE 802.1Qcr | ATS uses per-flow token-bucket-style regulation and can be seen as an alternative that avoids network-wide time |
| Stream reservation and configuration | IEEE 802.1Qcc | The CNC computes and distributes PSFP parameters together with schedules |
| Cyclic Queuing and Forwarding | IEEE 802.1Qch | PSFP can enforce per-cycle volume limits on streams that use CQF |

### Interaction with the Time-Aware Shaper: Alignment

If a stream's ingress gate opens at time $t_{in}$ and the frame is forwarded to an egress port whose TAS window for the corresponding class opens at $t_{out}$, the frame waits in the queue for at most

$$d_{wait} = t_{out} - (t_{in} + d_{fwd})$$

where $d_{fwd}$ is the bridge forwarding delay. The design requirement is $d_{wait} \ge 0$ for the earliest possible arrival, and the window must still be open when the latest possible frame is ready. If ingress gates admit frames earlier than the egress window, the frames simply queue. If they arrive later, the frame misses its window and waits a full egress cycle, which the ingress design should prevent.

### Scale, Limits and Resource Considerations

- **Table sizes:** hardware supports a limited number of stream filters, gates and meters (commonly tens to a few hundred each) [Unverified: varies by silicon]. Multiple filters can share one gate or one meter, which reduces resource use.
- **Gate control list length:** the number of entries per gate is limited, which bounds the schedule complexity. Streams with different periods can produce long lists over a hyperperiod.
- **Meter granularity:** rate and burst values are quantized by hardware, and small rates may round up or down.
- **Counters:** per-stream counters consume memory. Some devices offer only a subset.
- **Update behavior:** the admin and oper dual structure allows staging of a new schedule, with a future `ConfigChange` time. Devices vary in how they handle in-flight frames at changeover.

### Verification and Monitoring

- **Counters first:** compare matching, passing, and not-passing counts per filter instance. A steadily rising gate-drop counter indicates a timing misalignment, and a rising meter-drop counter indicates a rate violation.
- **Time error:** track the gPTP offset at each bridge. Sustained error near the gate window margin causes intermittent drops.
- **Blocked-stream state:** monitor the oversize-blocked and meter-red states, which stay set until cleared administratively.
- **Test injection:** use a traffic generator to send frames outside the window, above the rate, and above `MaxSDUSize`, and confirm each is dropped and counted.
- **Schedule audit:** after a `ConfigChange`, confirm the oper base time, cycle time and control list match the intended design on every bridge.

### Troubleshooting

| Symptom | Likely cause |
| --- | --- |
| Legitimate frames dropped periodically | Gate window too narrow, or synchronization error larger than the margin |
| All frames of a stream dropped after one bad frame | Stream blocked due to oversize or meter set to permanent red |
| No frames match the filter | Stream identification mismatch (MAC, VLAN or priority differs from the configuration) |
| Frames pass but arrive in the wrong queue | IPV not set, or the egress mapping does not match the IPV |
| Meter drops at expected rate | CIR or CBS set too low for the burst pattern, or the frame-size counting rule differs from assumptions |
| Behavior changes after a grandmaster change | Temporary time error moves the gate relative to the traffic |
| Policer works in software but not in hardware | Rule not offloaded because the NIC or driver lacks support for the selected match or action |

### Design Guidance

- Apply PSFP at the **edge** of the TSN domain, where end devices attach, so faults are contained early.
- Define an explicit **default rule** for unmatched streams in protected VLANs, rather than allowing unpoliced traffic.
- Size gate windows from measured jitter and the actual synchronization error, then add margin. Revisit the values after topology changes.
- Use `MaxSDUSize` together with the stream-blocked option for streams that must never exceed a fixed frame size.
- Use meters to protect bandwidth reserved for scheduled and stream-reserved traffic, and monitor them as a safety signal.
- Keep ingress and egress schedules generated from one authoritative source (a CNC or a versioned tool), so they stay consistent.
- Plan the response to a policing event (alarm, stream shutdown, failover to a redundant path) at the application level, since PSFP only drops and counts.

### Comparison with Related Ingress Control

| Aspect | Per-port storm control | Class-based policing | PSFP (802.1Qci) |
| --- | --- | --- | --- |
| Granularity | Port or broadcast class | Traffic class | Individual stream |
| Time awareness | None | None | Yes (stream gates) |
| Frame size check | Rarely | Rarely | Yes (`MaxSDUSize`) |
| Rate control | Simple threshold | Single token bucket | Two-rate, two-bucket meter with color |
| Priority rewrite | No | Sometimes | Yes (IPV) |
| Fault containment | Coarse | Moderate | Precise, per stream |

**Conclusion**

IEEE 802.1Qci gives a TSN bridge the ability to enforce, per stream and at ingress, that traffic conforms to its declared envelope in size, time, and rate. Stream filters select and bound the stream, stream gates admit frames only in synchronized windows and set the internal priority, and flow meters police the rate. Combined with the Time-Aware Shaper at egress and gPTP time synchronization, PSFP turns an engineered schedule into an enforced one, so a single faulty or malicious device cannot break the latency guarantees of other streams. The cost is configuration complexity and dependence on accurate time, which makes centralized configuration and careful window sizing essential.

**Related Topics**

- IEEE 802.1CB stream identification and Frame Replication and Elimination for Reliability
- IEEE 802.1Qbv Time-Aware Shaper and ingress/egress schedule alignment
- IEEE 802.1Qcr Asynchronous Traffic Shaping and its per-flow regulation
- IEEE 802.1Qcc centralized configuration (CUC/CNC) and stream reservation
- IEEE 802.1Qcp and 802.1Qcw YANG data models for TSN
- Two-rate three-color marker and MEF 10.3 bandwidth profiles
- Linux TSN stack: `tc` gate and police actions, hardware offload
- Security aspects of TSN: fault containment and denial-of-service resilience
- IEC/IEEE 60802 TSN profile for industrial automation
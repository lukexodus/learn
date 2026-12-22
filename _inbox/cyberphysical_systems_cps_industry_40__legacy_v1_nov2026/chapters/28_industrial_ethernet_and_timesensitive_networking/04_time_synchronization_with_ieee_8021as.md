## Time Synchronization with IEEE 802.1AS


### Overview

**IEEE 802.1AS** defines the **generalized Precision Time Protocol (gPTP)**. It is a profile of IEEE 1588 (Precision Time Protocol, PTP) that lets every device in a bridged Ethernet network share a common, hardware-timestamped notion of time. It is the foundation of **Time-Sensitive Networking (TSN)**, the set of IEEE 802.1 and 802.3 standards that add bounded latency and reliability to Ethernet. Scheduled traffic mechanisms such as the time-aware shaper (IEEE 802.1Qbv) open and close egress queue gates at specific instants. Those instants only mean the same thing on every bridge if all clocks agree.

gPTP differs from a general-purpose PTP deployment in that it is tightly constrained:

- It runs **only at Layer 2**, using EtherType 0x88F7 and the link-local multicast address 01-80-C2-00-00-0E, which bridges do not forward.
- It measures link delay with the **peer-to-peer (peer delay) mechanism** on every link, independent of the grandmaster.
- Every bridge in the path must be a **time-aware system**. A non-gPTP bridge cannot relay the protocol and breaks the synchronization chain.
- Time information is relayed **hop by hop**, with each bridge correcting for its own residence time and the upstream link delay.
- A **grandmaster (GM)** is selected automatically by a gPTP-specific best master clock algorithm (BMCA), or fixed by management using External Port Configuration in the 2020 revision.

**Key Points**

- gPTP gives sub-microsecond synchronization across multiple hops when hardware timestamping is used. [Unverified] The exact guaranteed figure depends on the standard revision, the profile (for example IEC/IEEE 60802), and the implementation.
- Accuracy comes from three ingredients: hardware timestamps at the PHY/MAC boundary, accurate per-link delay measurement, and accurate residence-time and rate-ratio correction in every bridge.
- Time distribution is **syntonization plus synchronization**. Frequency alignment (rate ratio) keeps clocks from drifting between messages, and offset correction removes phase error.
- The two dominant systematic error sources are link delay asymmetry and timestamp inaccuracy. The dominant random error sources are timestamp quantization and oscillator wander between messages.
- Behavior, defaults, and feature availability vary by revision (2011 versus 2020), vendor, and profile. Verify against the device documentation and the standard text.

---

### Why Time Synchronization Matters in CPS and Industry 4.0

Cyber-Physical Systems (CPS) couple computation with physical processes, so distributed controllers, drives, sensors, and cameras must act on a shared time base.

| Use case | Role of the common time base | Indicative accuracy need |
| --- | --- | --- |
| TSN scheduled traffic (802.1Qbv gate control) | All bridges and talkers open gates for a stream at the same instant | Sub-microsecond; error directly consumes window margin |
| Motion control and multi-axis drives | Coordinated setpoint application and measurement sampling | 1 µs or better; high-end systems hundreds of nanoseconds |
| Synchronized I/O and sampling | Time-aligned sensor acquisition across nodes | Microsecond range |
| Sensor fusion, vision, and machine learning pipelines | Correct ordering and alignment of timestamps from different sensors | Microsecond to millisecond |
| Audio/video bridging | Lip sync and media clock recovery | About 1 µs across a reference network |
| Event logging and root-cause analysis | Cross-device ordering of alarms and events | Millisecond or better |

[Unverified] These figures are indicative design targets, not requirements from a single standard. Applications and profiles state their own limits.

A direct consequence for TSN design is that the maximum time error between two nodes must be covered by margin in the schedule. As a heuristic:

$$T_{window} \gtrsim T_{tx} + 2\,\varepsilon_{max}$$

where $T_{window}$ is the gate-open window for a stream, $T_{tx}$ is the frame transmission time, and $\varepsilon_{max}$ is the worst-case time error between adjacent devices. [Inference] This is a design heuristic rather than a normative formula.

---

### Standards Landscape

| Standard | Role |
| --- | --- |
| IEEE 1588-2008 (PTPv2) | Base protocol: messages, clock model, BMCA, peer-to-peer and end-to-end delay mechanisms, transparent clocks |
| IEEE 1588-2019 (PTPv2.1) | Revision with additional features, including External Port Configuration and an experimental security annex |
| IEEE 802.1AS-2011 | First gPTP standard, derived from the Audio Video Bridging (AVB) effort. Covers IEEE 802.3 full-duplex links and other media (such as IEEE 802.11) |
| IEEE 802.1AS-2020 | Revision adding multiple time domains, optional one-step operation, External Port Configuration, a common mean link delay service, and more media support |
| IEEE 802.1ASdm and related amendments | Hot-standby and clock redundancy work. [Unverified] Check current publication status |
| IEC/IEEE 60802 | TSN profile for industrial automation, selecting gPTP options such as multiple domains (a working clock domain and a global time domain) |
| IEEE 802.1BA | AVB profile that uses gPTP |
| IEEE C37.238 and IEC/IEEE 61850-9-3 | Power utility PTP profiles. They are based on IEEE 1588 but are **not** interchangeable with gPTP |

gPTP is a dependency of several TSN mechanisms: the time-aware shaper (802.1Qbv), cyclic queuing and forwarding (802.1Qch), per-stream gating in per-stream filtering and policing (802.1Qci), and scheduled stream timing in AVB.

---

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| Time-aware system | A device (bridge or end station) that implements gPTP. 802.1AS-2020 uses the terms **PTP Instance**, **PTP Relay Instance** (a bridge function), and **PTP End Instance** (an end station function) |
| Grandmaster (GM) | The clock that is the root time source of a gPTP domain |
| gPTP domain | The set of time-aware systems synchronized to one GM. Identified by a domain number in each message |
| PTP port / time-aware port | A port participating in gPTP, with a role (master, slave, passive, or disabled) |
| asCapable | A port state meaning the link partner is a working gPTP peer (peer delay is being measured successfully). A port that is not asCapable does not take part in time distribution |
| Peer delay | The mean propagation delay of a link, measured by each port exchanging Pdelay messages with its neighbor |
| Residence time | The time a Sync message spends inside a bridge, from ingress to egress timestamp |
| Rate ratio | Ratio of two clock frequencies (neighbor to local, or GM to local). Used for syntonization and for scaling time intervals |
| PTP timescale | A TAI-based timescale (epoch 1 January 1970, 00:00:00 TAI) traceable to a primary time source |
| ARB timescale | An arbitrary timescale, for example a free-running or plant-local clock. Used for a "working clock" where traceability to UTC is not required |
| PHC | PTP Hardware Clock, the clock in a NIC or switch that is timestamped and disciplined by gPTP |
| Reference plane | The point on the signal path where timestamps are defined, effectively the boundary between the node and the medium. PHY and MAC latencies between the timestamp unit and this plane must be known or calibrated |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" font-family="Arial, sans-serif" font-size="12">
<text x="450" y="22" text-anchor="middle" font-weight="bold" font-size="15">gPTP Time Distribution Tree (svg_diagram)</text>
<rect x="350" y="45" width="200" height="54" rx="6" fill="#fff3e0" stroke="#e65100" />
<text x="450" y="68" text-anchor="middle" font-weight="bold">Grandmaster (GM)</text>
<text x="450" y="86" text-anchor="middle" fill="#555">root time source</text>
<rect x="160" y="180" width="200" height="54" rx="6" fill="#e3f2fd" stroke="#0d47a1" />
<text x="260" y="203" text-anchor="middle" font-weight="bold">Time-aware bridge A</text>
<text x="260" y="221" text-anchor="middle" fill="#555">PTP Relay Instance</text>
<rect x="540" y="180" width="200" height="54" rx="6" fill="#e3f2fd" stroke="#0d47a1" />
<text x="640" y="203" text-anchor="middle" font-weight="bold">Time-aware bridge B</text>
<text x="640" y="221" text-anchor="middle" fill="#555">PTP Relay Instance</text>
<rect x="40" y="320" width="170" height="50" rx="6" fill="#e8f5e9" stroke="#1b5e20" />
<text x="125" y="342" text-anchor="middle" font-weight="bold">End station 1</text>
<text x="125" y="359" text-anchor="middle" fill="#555">PTP End Instance</text>
<rect x="250" y="320" width="170" height="50" rx="6" fill="#e8f5e9" stroke="#1b5e20" />
<text x="335" y="342" text-anchor="middle" font-weight="bold">End station 2</text>
<text x="335" y="359" text-anchor="middle" fill="#555">PTP End Instance</text>
<rect x="480" y="320" width="170" height="50" rx="6" fill="#e8f5e9" stroke="#1b5e20" />
<text x="565" y="342" text-anchor="middle" font-weight="bold">End station 3</text>
<text x="565" y="359" text-anchor="middle" fill="#555">PTP End Instance</text>
<rect x="700" y="320" width="170" height="50" rx="6" fill="#e8f5e9" stroke="#1b5e20" />
<text x="785" y="342" text-anchor="middle" font-weight="bold">End station 4</text>
<text x="785" y="359" text-anchor="middle" fill="#555">PTP End Instance</text>
<line x1="450" y1="99" x2="260" y2="180" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="450" y1="99" x2="640" y2="180" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="260" y1="234" x2="125" y2="320" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="260" y1="234" x2="335" y2="320" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="640" y1="234" x2="565" y2="320" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="640" y1="234" x2="785" y2="320" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="466" y1="99" x2="276" y2="180" stroke="#0d47a1" stroke-width="1.5" stroke-dasharray="5,4" marker-start="url(#arr2)" marker-end="url(#arr2)" />
<line x1="466" y1="99" x2="656" y2="180" stroke="#0d47a1" stroke-width="1.5" stroke-dasharray="5,4" marker-start="url(#arr2)" marker-end="url(#arr2)" />
<line x1="276" y1="234" x2="141" y2="320" stroke="#0d47a1" stroke-width="1.5" stroke-dasharray="5,4" marker-start="url(#arr2)" marker-end="url(#arr2)" />
<line x1="276" y1="234" x2="351" y2="320" stroke="#0d47a1" stroke-width="1.5" stroke-dasharray="5,4" marker-start="url(#arr2)" marker-end="url(#arr2)" />
<line x1="656" y1="234" x2="581" y2="320" stroke="#0d47a1" stroke-width="1.5" stroke-dasharray="5,4" marker-start="url(#arr2)" marker-end="url(#arr2)" />
<line x1="656" y1="234" x2="801" y2="320" stroke="#0d47a1" stroke-width="1.5" stroke-dasharray="5,4" marker-start="url(#arr2)" marker-end="url(#arr2)" />
<line x1="60" y1="410" x2="110" y2="410" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="120" y="414">Sync and Follow_Up (downstream, one direction)</text>
<line x1="470" y1="410" x2="520" y2="410" stroke="#0d47a1" stroke-width="1.5" stroke-dasharray="5,4" marker-start="url(#arr2)" marker-end="url(#arr2)" />
<text x="530" y="414">Peer delay measurement (both directions, every link)</text>
</svg>

In this tree, time flows from the GM downward. Every link, including links between bridges and end stations, runs its own peer delay measurement. The relay function in each bridge is functionally between a peer-to-peer transparent clock and a boundary clock: the bridge corrects the correction field for residence time and link delay, and it also maintains and disciplines its own local clock for use by its TSN features.

---

### gPTP Versus the IEEE 1588 Default Profile

| Aspect | gPTP (IEEE 802.1AS) | IEEE 1588-2008 default profile |
| --- | --- | --- |
| Transport | Layer 2 Ethernet only (EtherType 0x88F7) | UDP over IPv4/IPv6, or Layer 2 |
| Destination address | 01-80-C2-00-00-0E (link-local, not forwarded by bridges) | 01-1B-19-00-00-00 for Layer 2, or IP multicast groups |
| Delay mechanism | Peer-to-peer only | End-to-end or peer-to-peer |
| Sync operation | Two-step required. One-step optional in 802.1AS-2020 | One-step or two-step |
| Bridge model | Every bridge must be time-aware and relays time with its own clock | Transparent clocks, boundary clocks, or ordinary non-PTP bridges allowed |
| BMCA | gPTP-specific, with path trace and optional External Port Configuration | Standard IEEE 1588 BMCA |
| Management | Managed objects and a YANG model | PTP management messages |
| Default Sync interval | 125 ms on full-duplex Ethernet | 1 s |
| Link qualification | Port is usable only when asCapable (peer delay succeeds and is within bounds) | Not required |
| Interoperability | Not directly interoperable with default profile or power profile devices without a gateway or boundary clock |  |

Mixing profiles on one network requires a device that terminates one profile and generates the other, such as a boundary clock with two profile instances. A plain gPTP bridge does not forward default-profile traffic as time-aware relay.

---

### Message Types and Frame Format

gPTP uses the IEEE 1588 message set with restrictions. All messages carry a common 34-byte header.

| Message | Type value | Purpose | Notes |
| --- | --- | --- | --- |
| Sync | 0x0 | Starts a time transfer. In two-step mode it carries no precise time | Sent on master ports periodically |
| Follow_Up | 0x8 | Carries the precise origin timestamp, the correction field, and a TLV with the cumulative rate offset | Follows each Sync |
| Pdelay_Req | 0x2 | Initiates a peer delay measurement | Sent by every port |
| Pdelay_Resp | 0x3 | Returns the request-receipt timestamp |  |
| Pdelay_Resp_Follow_Up | 0xA | Returns the response transmit timestamp | Two-step peer delay |
| Announce | 0xB | Carries the GM priority vector and path trace for BMCA | Sent on master ports |
| Signaling | 0xC | Negotiates intervals and other parameters | Used for message interval requests |

Common header fields:

| Field | Size | Description |
| --- | --- | --- |
| transportSpecific / majorSdoId | 4 bits | 0x1 identifies gPTP |
| messageType | 4 bits | Value from the table |
| versionPTP | 1 byte | 2 for PTPv2 |
| messageLength | 2 bytes | Total length |
| domainNumber | 1 byte | gPTP domain |
| flags | 2 bytes | Includes the two-step flag, timescale flag (PTP timescale or not), and UTC offset validity |
| correctionField | 8 bytes | Accumulated corrections, in units of 2^-16 ns |
| sourcePortIdentity | 10 bytes | Clock identity plus port number |
| sequenceId | 2 bytes | Matches related messages |
| logMessageInterval | 1 byte | Base-2 logarithm of the message interval in seconds |

The Follow_Up message includes a **Follow_Up information TLV** with, among others, these fields: `cumulativeScaledRateOffset`, `gmTimeBaseIndicator`, `lastGmPhaseChange`, and `scaledLastGmFreqChange`. Typical frame sizes are 44 bytes for a Sync and 54 bytes for peer delay messages (excluding preamble, FCS, and inter-frame gap). Follow_Up is larger because of the TLV. [Unverified] Confirm exact lengths in the standard.

Timestamps are captured at the **timestamp point** of each message, typically when the start of the frame crosses the reference plane. [Unverified] The exact definition and the compensation for PHY latency depend on the medium and the implementation.

---

### Peer Delay Mechanism

Every port measures the delay to its neighbor, independent of the grandmaster. Both link partners run it in both directions. The initiator records two timestamps and the responder reports two others:

- $t_1$: egress of Pdelay_Req at the initiator
- $t_2$: ingress of Pdelay_Req at the responder
- $t_3$: egress of Pdelay_Resp at the responder
- $t_4$: ingress of Pdelay_Resp at the initiator

```mermaid
sequenceDiagram
    participant I as Initiator (local port)
    participant R as Responder (neighbor port)
    I->>R: Pdelay_Req
    Note over I: t1 = egress timestamp of Pdelay_Req
    Note over R: t2 = ingress timestamp of Pdelay_Req
    R->>I: Pdelay_Resp (requestReceiptTimestamp = t2)
    Note over R: t3 = egress timestamp of Pdelay_Resp
    Note over I: t4 = ingress timestamp of Pdelay_Resp
    R->>I: Pdelay_Resp_Follow_Up (responseOriginTimestamp = t3)
    Note over I: Compute meanLinkDelay and neighborRateRatio
```

With equal clock rates and a symmetric link, the mean link delay is:

$$D = \frac{(t_4 - t_1) - (t_3 - t_2)}{2}$$

The initiator interval $t_4 - t_1$ is measured on the initiator clock, and the responder turnaround $t_3 - t_2$ on the responder clock. If the clocks differ in rate, the two intervals are in different units. gPTP therefore uses the **neighbor rate ratio** $r$ (neighbor frequency divided by local frequency):

$$D = \frac{r\,(t_4 - t_1) - (t_3 - t_2)}{2}$$

The result is expressed in the responder's time units. The neighbor rate ratio is estimated from successive exchanges $0$ and $N$ as:

$$r = \frac{t_{3,N} - t_{3,0}}{t_{4,N} - t_{4,0}}$$

Estimation over longer intervals reduces timestamp quantization noise but responds more slowly to frequency changes.

**Example**

The script models an initiator and a responder whose clock runs 20 ppm faster. The responder deliberately takes 1 ms to answer, as a software responder might. It compares the delay computed with and without the rate ratio.

```python
EPS = 20e-6            # responder clock runs 20 ppm faster than initiator
OFFSET_B = 5_000_000   # responder clock offset (ns), irrelevant to the result
D_TRUE = 500.0         # true one-way delay (ns), symmetric
TURN = 1_000_000.0     # responder turnaround (ns), deliberately long

def exchange(t_send):
    t1 = t_send
    t2 = OFFSET_B + (1 + EPS) * (t_send + D_TRUE)
    t3 = OFFSET_B + (1 + EPS) * (t_send + D_TRUE + TURN)
    t4 = t_send + D_TRUE + TURN + D_TRUE
    return t1, t2, t3, t4

t1, t2, t3, t4 = exchange(0.0)
_, _, t3p, t4p = exchange(1e9)          # next exchange one second later

r = (t3p - t3) / (t4p - t4)             # neighborRateRatio estimate
naive = ((t4 - t1) - (t3 - t2)) / 2
comp = (r * (t4 - t1) - (t3 - t2)) / 2

print(f"neighborRateRatio estimate : {r:.8f} ({(r - 1) * 1e6:+.2f} ppm)")
print(f"uncompensated delay        : {naive:.2f} ns")
print(f"compensated delay          : {comp:.2f} ns (responder time units; true {D_TRUE:.2f} ns)")
```

**Output**



```
neighborRateRatio estimate : 1.00002000 (+20.00 ppm)
uncompensated delay        : 490.00 ns
compensated delay          : 500.01 ns (responder time units; true 500.00 ns)
```

**Conclusion**

Ignoring the rate ratio produced a 10 ns error here, which follows $(r-1)(t_3-t_2)/2 = 20\times10^{-6}\times 10^{6}/2$. With hardware responders whose turnaround is a few microseconds, this particular error is a fraction of a nanosecond. The rate ratio is still essential in gPTP because it also scales residence times and link delays into grandmaster time units and lets each node syntonize its clock.

A port becomes **asCapable** only if peer delay succeeds repeatedly and the measured delay stays below a configured threshold (`neighborPropDelayThresh`). It stops being asCapable after a number of lost responses or too many faults. This is how gPTP detects links with a non-gPTP partner, an unsupported medium, or excessive delay.

---

### Time Distribution: Sync, Follow_Up, and Residence Time

#### Message Flow

```mermaid
sequenceDiagram
    participant GM as Grandmaster
    participant BR as Time-aware bridge
    participant ES as End station
    GM->>BR: Sync (two-step, no precise time inside)
    GM->>BR: Follow_Up (preciseOriginTimestamp, correctionField, rate offset TLV)
    Note over BR: Measures residence time, adds upstream link delay and residence to correctionField
    BR->>ES: Sync
    BR->>ES: Follow_Up (updated correctionField and cumulativeScaledRateOffset)
    Note over ES: Computes GM time at Sync reception and disciplines the local clock
```

In two-step operation, the hardware timestamp of the Sync is not known until after it has been transmitted. The precise value is therefore sent in the Follow_Up. Each bridge:

1. Timestamps the ingress of the Sync and the egress of the Sync it forwards, giving the residence time $t_{res}$ in its local time.
2. Converts $t_{res}$ and the upstream link delay to GM time units using the rate ratios.
3. Adds the result to the `correctionField` of the outgoing Follow_Up, and updates `cumulativeScaledRateOffset`.

At an end station, the grandmaster time corresponding to the Sync reception timestamp $t_{rx}$ is:

$$T_{GM}(t_{rx}) = T_{origin} + C + D_{up}\,R_{up}$$

where $T_{origin}$ is the precise origin timestamp, $C$ is the accumulated correction field (all upstream residence times and link delays, in GM time), $D_{up}$ is the mean link delay of the final link, and $R_{up}$ converts it to GM time units. The local offset is then $\text{offset} = t_{rx} - T_{GM}(t_{rx})$, which feeds a servo that adjusts the local clock frequency and, if needed, steps its phase.

**Example**

The script reconstructs the offset for a Sync that crosses 3 bridges and 4 links. One link is asymmetric: its forward delay is 550 ns and its reverse delay is 450 ns, while peer delay can only measure the mean. The simplified model ignores rate scaling.

```python
T0 = 1_000_000_000_000                       # preciseOriginTimestamp (GM time, ns)
links = [(500, 500), (500, 500), (550, 450), (500, 500)]   # (forward, reverse) true delay per link, ns
residence = [4000, 5000, 6000]                # residence time in each bridge, ns
TRUE_OFFSET = 250                             # end-station clock is 250 ns ahead of GM

measured = [(fwd + rev) / 2 for fwd, rev in links]    # what peer-delay measurement reports
correction = sum(measured) + sum(residence)            # accumulated correctionField
travel = sum(fwd for fwd, _ in links) + sum(residence) # true travel time of the Sync

rx_local = T0 + travel + TRUE_OFFSET          # local timestamp at Sync reception
est_offset = rx_local - (T0 + correction)

print(f"correctionField (accumulated) : {correction:.0f} ns")
print(f"true one-way travel time      : {travel} ns")
print(f"estimated offset              : {est_offset:.0f} ns (true {TRUE_OFFSET} ns)")
print(f"error from link asymmetry     : {est_offset - TRUE_OFFSET:.0f} ns")
```

**Output**



```
correctionField (accumulated) : 17000 ns
true one-way travel time      : 17050 ns
estimated offset              : 300 ns (true 250 ns)
error from link asymmetry     : 50 ns
```

**Conclusion**

The error is half the link's asymmetry ($(550-450)/2 = 50$ ns). Systematic asymmetries on different links accumulate linearly along the path, because each hop contributes its own bias in the same direction. Calibration of PHY latency differences, or an explicit per-port asymmetry setting in the device's management model, is the only remedy. Peer delay measurement cannot detect asymmetry.

---

### Rate Ratio and Syntonization

Between Sync messages, a local clock free-runs on its own oscillator, so any frequency error becomes phase error. gPTP therefore propagates the **rate ratio of the GM to the local clock** through the `cumulativeScaledRateOffset` field of the Follow_Up TLV. Each hop multiplies its incoming value by its own neighbor rate ratio, so the cumulative ratio is the product of the per-hop ratios:

$$R_{GM} = \prod_{k=1}^{N} r_k$$

The field encodes the deviation from 1 as a signed integer in units of $2^{-41}$:

$$\text{cumulativeScaledRateOffset} = (R_{GM} - 1)\times 2^{41}$$

**Example**

```python
TWO41 = 2**41

def encode(ppm):
    return round(ppm * 1e-6 * TWO41)

def decode(v):
    return v / TWO41 * 1e6   # back to ppm

for ppm in (20.0, -50.0, 0.1):
    v = encode(ppm)
    print(f"{ppm:7.1f} ppm -> cumulativeScaledRateOffset {v:12d} -> {decode(v):9.4f} ppm")
```

**Output**



```
   20.0 ppm -> cumulativeScaledRateOffset     43980465 ->   20.0000 ppm
  -50.0 ppm -> cumulativeScaledRateOffset  -109951163 ->  -50.0000 ppm
    0.1 ppm -> cumulativeScaledRateOffset       219902 ->    0.1000 ppm
```

**Conclusion**

The $2^{-41}$ scale gives a resolution of about $4.5\times10^{-13}$, which is far finer than any practical oscillator offset, so encoding itself contributes negligible error. The achievable rate-ratio accuracy is limited by timestamp noise in the Pdelay and Sync measurements, not by the field format.

The local oscillator drift between Sync messages is the main reason rate compensation matters. The offset growth over a Sync interval $T$ with a residual fractional frequency error $y$ is:

$$\Delta\varepsilon = y\,T$$



---

### Best Master Clock Algorithm, Domains, and Timescales

#### Priority Vector and Port Roles

Each potential grandmaster advertises a **system identity** in Announce messages. The vector is compared in order, and the lower value wins at each step:

| Order | Field | Notes |
| --- | --- | --- |
| 1 | priority1 | Administrative priority. Devices that must never be a GM are normally configured with the highest numeric value (255) |
| 2 | clockClass | For example 6 = locked to a primary reference, 7 = holdover within specification, 248 = default for free-running |
| 3 | clockAccuracy | Encoded accuracy of the clock |
| 4 | offsetScaledLogVariance | Encoded stability estimate |
| 5 | priority2 | Secondary administrative priority |
| 6 | clockIdentity | Final tie-breaker (EUI-64 derived from a MAC address) |

If two paths lead to the same GM, the comparison continues with `stepsRemoved` (the hop count), then the source port identity, then the receiving port number. Announce messages also carry a **path trace** TLV (the list of clock identities traversed) to prevent loops.

Each port takes one of four roles:

| Role | Behavior |
| --- | --- |
| MasterPort | Sends Sync and Announce toward the leaves |
| SlavePort | Receives Sync from the better direction. Exactly one per time-aware system (none on the GM) |
| PassivePort | Neither sends nor receives time. Used to break loops |
| DisabledPort | Not asCapable or administratively disabled |

```mermaid
flowchart TD
    A["Receive Announce on port"] --> B{"Announce valid and port asCapable?"}
    B -- "No" --> C["Ignore message"]
    B -- "Yes" --> D["Compare priority vector with stored and local vectors"]
    D --> E{"Received vector better than best known?"}
    E -- "Yes" --> F["Port becomes SlavePort, other ports MasterPort or PassivePort"]
    E -- "No" --> G["Port role MasterPort or PassivePort"]
    F --> H["Propagate Announce downstream with stepsRemoved plus 1 and path trace"]
    G --> I["Continue sending own Announce if grandmaster-capable"]
```

**Example**

```python
cands = {
    "GM-A (GPS-locked)": (246, 6,   0x21, 0x4E5D, 246, "00:11:22:ff:fe:00:00:01"),
    "GM-B (holdover)":   (246, 7,   0x21, 0x4E5D, 246, "00:11:22:ff:fe:00:00:02"),
    "GM-C (free-run)":   (248, 248, 0xFE, 0xFFFF, 248, "00:11:22:ff:fe:00:00:03"),
    "Bridge (not GM)":   (255, 255, 0xFE, 0xFFFF, 255, "00:11:22:ff:fe:00:00:04"),
}
for rank, (name, vec) in enumerate(sorted(cands.items(), key=lambda kv: kv[1]), 1):
    print(rank, name)
```

**Output**



```
1 GM-A (GPS-locked)
2 GM-B (holdover)
3 GM-C (free-run)
4 Bridge (not GM)
```

**Conclusion**

Lexicographic tuple comparison reproduces the first six steps of the priority comparison. GM-A and GM-B tie on `priority1`, so `clockClass` decides: class 6 (locked) beats class 7 (holdover). The bridge, configured as not grandmaster-capable, can never win while any capable device is present. A real implementation also compares `stepsRemoved` and port identities as described above.

#### External Port Configuration

IEEE 802.1AS-2020 allows **External Port Configuration (ePC)**. The BMCA and Announce processing are disabled, and a management system explicitly sets each port's role and the GM. This gives a deterministic, predictable tree, avoids re-election transients, and removes an attack surface (rogue Announce messages). It requires careful engineering and loop-free configuration, since no protocol detects wrong roles.

#### Timescales

| Timescale | Description | Typical use |
| --- | --- | --- |
| PTP timescale | TAI-based, traceable to UTC through a configured offset | "Global time" traceable to a primary reference |
| ARB timescale | Arbitrary epoch, not traceable | "Working clock" for machine synchronization where relative accuracy matters |

At the time of writing the TAI-UTC offset is 37 seconds. [Unverified] Confirm the current value, since future leap seconds change it. Systems that mix a TAI-based PTP clock with a UTC system clock must apply this offset. A mismatch produces errors of exactly 37 seconds.

#### Multiple Domains

IEEE 802.1AS-2020 supports **multiple gPTP domains** in the same network. Each domain has its own domain number, GM, and tree, and a device can participate in several at once. The typical industrial arrangement (as in IEC/IEEE 60802) uses:

- A **working clock domain** on an ARB timescale for synchronizing machine and TSN schedules.
- A **global time domain** on the PTP timescale for traceable absolute time.

A second domain with a different GM can also provide **hot-standby redundancy**: end stations track both domains and switch to the backup without waiting for a BMCA re-election. A **common mean link delay service (CMLDS)** lets all domains share one peer delay measurement per link, rather than running separate Pdelay exchanges per domain.

---

### Timing Parameters and Defaults

| Parameter | Typical default | Meaning |
| --- | --- | --- |
| logAnnounceInterval | 0 (1 s) | Announce interval |
| logSyncInterval | −3 (125 ms) | Sync interval on full-duplex Ethernet |
| logPdelayReqInterval | 0 (1 s) | Peer delay request interval |
| announceReceiptTimeout | 3 | Announce intervals without reception before a GM is considered lost |
| syncReceiptTimeout | 3 | Sync intervals without reception before timeout |
| allowedLostResponses | 3 | Missing Pdelay responses before the port ceases to be asCapable |
| allowedFaults | 3 | Pdelay measurement faults tolerated |
| neighborPropDelayThresh | About 800 ns for common Ethernet profiles | Maximum acceptable link delay for asCapable |

[Unverified] Defaults depend on the revision, the medium, and the profile. Industrial profiles often require shorter Sync intervals, such as 31.25 ms or 125 ms. The 800 ns threshold corresponds to roughly 160 m of copper at about 5 ns per metre, ignoring PHY latency, which is why media converters or long fiber links can make a port non-asCapable if not configured.

---

### Accuracy, Error Sources, and Budgeting

#### Time Error Metrics

For a clock under test compared with a reference, the time error at time $t$ is:

$$TE(t) = T_{clock}(t) - T_{ref}(t)$$

Common derived metrics are the **constant time error** (mean of $TE$), the **dynamic time error** (variation about the mean), the **maximum absolute time error** $\max|TE|$, and **MTIE** (Maximum Time Interval Error) over an observation window $\tau$:

$$MTIE(\tau) = \max_{t_0}\left(\max_{t\in[t_0,\,t_0+\tau]} TE(t) - \min_{t\in[t_0,\,t_0+\tau]} TE(t)\right)$$

Time deviation (TDEV) characterizes noise versus averaging time.

#### Error Sources

| Source | Behavior | Mitigation |
| --- | --- | --- |
| Timestamp resolution | Random, uniform quantization error | Finer clock tick, hardware timestamping at the PHY |
| Link delay asymmetry | Systematic, accumulates linearly with hops | Calibrate PHY and cable asymmetry, use symmetric media, avoid media converters with unknown latencies |
| PHY latency variation | Random or temperature dependent | PHYs with defined, stable latency and compensation |
| Oscillator wander between Syncs | Grows with Sync interval and frequency error | Shorter Sync interval, rate ratio compensation, better oscillators |
| Rate ratio estimation noise | Random, affects residence time scaling and servo | Longer averaging in Pdelay, filtering |
| Residence time measurement | Random, per bridge | Hardware timestamps at ingress and egress |
| Servo noise and step handling | Depends on loop bandwidth | Tuned PI servo, step limits |
| GM clock quality and holdover | Slow drift or jump on GM changes | High-quality GM with a primary reference, hot-standby domains |

Independent random contributions combine as root-sum-square, while systematic contributions add linearly:

$$\varepsilon_{total} \approx \sqrt{\sum_i \varepsilon_i^{2}} + \sum_{k=1}^{N}\frac{\Delta_k}{2}$$

where $\varepsilon_i$ are the random contributions and $\Delta_k$ is the asymmetry of link $k$. [Inference] In practice, worst-case guarantees come from device conformance testing and measured results.

**Example**

The script computes offset growth between Syncs for uncompensated and compensated frequency errors, and RMS quantization error for two timestamp resolutions.

```python
import math

print("Offset growth between Syncs = fractional_freq_error * interval")
print("residual     31.25 ms     125 ms         1 s")
for label, ppm in (("20 ppm", 20.0), ("0.1 ppm", 0.1)):
    row = [ppm * 1e-6 * t * 1e9 for t in (0.03125, 0.125, 1.0)]
    print(f"{label:9s}" + "".join(f"{v:10.3f} ns" for v in row))

for res_ns in (1, 8):
    print(f"timestamp resolution {res_ns} ns -> RMS quantization error {res_ns / math.sqrt(12):.3f} ns")
```

**Output**



```
Offset growth between Syncs = fractional_freq_error * interval
residual     31.25 ms     125 ms         1 s
20 ppm      625.000 ns  2500.000 ns 20000.000 ns
0.1 ppm       3.125 ns    12.500 ns   100.000 ns
timestamp resolution 1 ns -> RMS quantization error 0.289 ns
timestamp resolution 8 ns -> RMS quantization error 2.309 ns
```

**Conclusion**

An uncompensated 20 ppm oscillator drifts by 2.5 µs within one 125 ms Sync interval, which would violate a sub-microsecond budget, whereas a rate-compensated residual of 0.1 ppm contributes only 12.5 ns. Quantization error from an 8 ns timestamp tick (a 125 MHz counter) is small per sample, but it repeats at every hop and enters the rate ratio estimate, so finer timestamp resolution in PHY-level hardware helps with multi-hop accuracy.

#### Holdover

If the GM is lost and nothing replaces it, a node's time error grows as $\varepsilon(t) \approx y\,t$ for a constant residual fractional frequency offset $y$ (ignoring drift acceleration). The time to reach a 1 µs error is $t = 1\,\mu s / y$:

| Residual frequency offset | Time to reach 1 µs error |
| --- | --- |
| 1 ppm | 1 s |
| 100 ppb | 10 s |
| 10 ppb | 100 s |
| 1 ppb | 1000 s (about 17 minutes) |
| 0.1 ppb | 10,000 s (about 2.8 hours) |

Temperature changes and aging make the real behavior worse than this constant-offset model. The values show why high-quality oscillators in the GM and in holdover-critical nodes are used.

---

### IEEE 802.1AS-2020 Enhancements

| Feature | Purpose |
| --- | --- |
| Multiple gPTP domains | Separate working-clock and global-time domains. Enables hot-standby GM redundancy |
| Common Mean Link Delay Service (CMLDS) | One shared peer delay measurement per link, used by all domains |
| External Port Configuration (ePC) | Static, management-defined port roles. No BMCA convergence time |
| Optional one-step operation | Timestamp inserted on the fly, so no Follow_Up. Lower message overhead and latency. Requires hardware support |
| Additional media | Alignment with IEEE 802.3 full-duplex, IEEE 802.11 (timing measurement and fine timing measurement), EPON, and coordinated shared network media |
| Management | A managed object set and YANG model for configuration and monitoring |
| Asymmetry handling | Per-port delay asymmetry attributes to compensate known asymmetry |
| Terminology updates | Time-aware systems described as PTP Instances, PTP Relay Instances, and PTP End Instances |

[Unverified] The exact optional/mandatory status of each feature, and its implementation availability, differ between standards revisions and profiles such as IEC/IEEE 60802.

---

### Redundancy and Failover

| Approach | Mechanism | Failover behavior |
| --- | --- | --- |
| BMCA re-election | Backup GM-capable devices take over when Announce messages stop | Detection takes announce receipt timeout × announce interval (3 s with defaults), plus convergence. Time may step or drift in holdover meanwhile |
| Multiple domains (hot standby) | Two or more GMs in separate domains. End stations follow both | No re-election delay. The application or time-consuming function switches domain on failure |
| ePC with a static tree | Operator-defined tree and backup tree | Switchover under management control |
| Redundant paths (ring or mesh) | Bridges hold alternate paths, with passive ports | Convergence depends on the network redundancy protocol and BMCA reaction |
| Frame replication (802.1CB) for gPTP traffic | Not generally applied to link-local gPTP messages | [Unverified] Time distribution over seamless redundancy paths is not standard practice |

A GM change causes a **phase or frequency step** that downstream clocks must handle. The Follow_Up TLV carries `gmTimeBaseIndicator`, `lastGmPhaseChange`, and `scaledLastGmFreqChange` so that nodes can detect a GM change and apply an appropriate servo reaction.

---

### Media and PHY Considerations

- **Full-duplex point-to-point Ethernet** is the primary supported link type. Half-duplex and shared media (hubs, 10BASE-T1S multidrop) are not suitable for the peer delay model.
- **Energy-Efficient Ethernet (EEE)** and other low-power modes change PHY latency and can break peer delay. Disable them on gPTP links unless the device vendor states support.
- **Media converters and unmanaged switches** add unknown, possibly asymmetric delay and do not relay gPTP. Using one in a gPTP path usually leaves the port non-asCapable or invalidates the accuracy.
- **Fiber** links with different wavelengths per direction (single-fibre bidirectional optics) have asymmetric propagation delay and require calibration. Cable length differences between the two fibres of a pair also create asymmetry.
- **1000BASE-T** has PHY master/slave roles that can add direction-dependent latency. Prefer PHYs documented for IEEE 1588 or gPTP use.
- **PHY-level timestamping** (timestamps taken in the PHY) removes MAC-to-PHY jitter and is the main enabler of nanosecond-class accuracy. MAC-level timestamping adds uncertainty.
- **Wireless**: IEEE 802.11 uses a timing measurement procedure instead of Pdelay exchanges, with larger errors. Cellular systems (5G) can behave as a time-aware relay in TSN integration. [Unverified] Accuracy depends on the implementation.
- **Single Pair Ethernet** (such as 10BASE-T1L) follows the same full-duplex model. PHY latency characterization is again required.

---

### Implementation on Linux

On Linux, the `linuxptp` project provides `ptp4l` (the protocol daemon), `phc2sys` (PHC to system clock), and `pmc` (management client). Behavior depends on the kernel, the NIC driver, and the `linuxptp` version.

Check hardware timestamping support first:

```bash
ethtool -T eth0
# Look for: hardware-transmit, hardware-receive, hardware-raw-clock
# and a "PTP Hardware Clock" index
```

Illustrative gPTP configuration, modeled on the structure of the sample file shipped with `linuxptp` (values vary by version and deployment):



```
[global]
gmCapable               1
priority1               248
priority2               248
logAnnounceInterval     0
logSyncInterval         -3
syncReceiptTimeout      3
neighborPropDelayThresh 800
min_neighbor_prop_delay -20000000
assume_two_step         1
path_trace_enabled      1
follow_up_info          1
transportSpecific       0x1
ptp_dst_mac             01:80:C2:00:00:0E
network_transport       L2
delay_mechanism         P2P
```

For a device that must never become the grandmaster, set `gmCapable` to 0 (and a `priority1` of 255).

Run and observe:

```bash
# Run ptp4l with hardware timestamping on one interface, logging to stdout
sudo ptp4l -i eth0 -f gptp-example.cfg -m

# Discipline the system clock from the PHC (the PHC follows the PTP/TAI timescale,
# so a TAI-UTC offset applies when setting CLOCK_REALTIME)
sudo phc2sys -s eth0 -c CLOCK_REALTIME -w -m

# Query state using the gPTP transportSpecific value (-t 1)
sudo pmc -u -b 0 -t 1 "GET CURRENT_DATA_SET"
sudo pmc -u -b 0 -t 1 "GET PARENT_DATA_SET"
sudo pmc -u -b 0 -t 1 "GET PORT_DATA_SET"
sudo pmc -u -b 0 -t 1 "GET TIME_STATUS_NP"
```

Illustrative log output (numbers are examples):



```
ptp4l[1204.512]: port 1: LISTENING to UNCALIBRATED on RS_SLAVE
ptp4l[1205.011]: selected best master clock 001122.fffe.000001
ptp4l[1205.512]: port 1: UNCALIBRATED to SLAVE on MASTER_CLOCK_SELECTED
ptp4l[1206.512]: master offset        -37 s2 freq   +5120 path delay       512
```

In the log, `s0` means unlocked, `s1` means a clock step is being applied, and `s2` means the servo is locked. `master offset` is the measured offset in nanoseconds and `path delay` is the measured link delay. Linux hosts are end stations. A full gPTP **time-aware bridge** function (relaying with residence-time correction) is normally implemented in switch silicon or dedicated firmware, not in the Linux bridge.

Illustrative bridge configuration in a generic CLI style (command names differ per vendor):



```
ptp profile gptp
ptp domain 0
ptp priority1 255          ! non-GM device
!
interface ethernet 1/1
 ptp enable
 ptp announce-interval 0
 ptp sync-interval -3
 ptp pdelay-interval 0
```

---

### Integration with TSN and Industrial Protocols

| Technology | Use of gPTP time |
| --- | --- |
| IEEE 802.1Qbv time-aware shaper | Gate control list base time and cycle are expressed in PTP time. All bridges follow the same schedule |
| IEEE 802.1Qch cyclic queuing and forwarding | Queue swap boundaries aligned to synchronized time |
| IEEE 802.1Qci per-stream filtering and policing | Stream gates operate in synchronized time |
| IEEE 802.1Qcc configuration | CNC computes schedules in the network time base and distributes them through NETCONF/YANG |
| OPC UA PubSub over TSN | Publishers and subscribers use network time for scheduled publishing and sampling alignment |
| PROFINET | Classic PROFINET uses its own PTCP clock synchronization. PROFINET over TSN uses gPTP. [Unverified] Check the current PI specifications |
| EtherNet/IP (CIP Sync) | Uses IEEE 1588 and CIP Sync. TSN-based CIP specifications use gPTP. [Unverified] Check ODVA publications |
| EtherCAT | Distributed Clocks synchronize slaves with their own mechanism. Linking to gPTP requires a gateway or master that bridges the time bases |
| IEC 61850 (power utility) | Uses the IEC/IEEE 61850-9-3 power profile, which is a different profile from gPTP |

Linux example of aligning a time-aware shaper schedule to PTP time using the `taprio` qdisc, where `clockid CLOCK_TAI` ties the schedule to the TAI-based PHC time (behavior depends on kernel and NIC):

```bash
tc qdisc replace dev eth0 parent root handle 100 taprio \
    num_tc 2 \
    map 1 1 1 1 1 1 1 1 0 0 0 0 0 0 0 0 \
    queues 1@0 1@1 \
    base-time 1000000000 \
    sched-entry S 02 100000 \
    sched-entry S 01 900000 \
    clockid CLOCK_TAI
```

For this to be meaningful, the PHC must be disciplined by gPTP and the system `CLOCK_TAI` must be aligned to the PHC, which is done with `phc2sys` configured for TAI.

---

### Monitoring and Verification

| What to measure | How | Healthy indicator |
| --- | --- | --- |
| Offset from master | `ptp4l` logs, `pmc GET CURRENT_DATA_SET`, device MIB/YANG counters | Small and stable (within the profile's limit) |
| Mean link delay per port | Port data set, switch diagnostics | Stable, consistent with cable length, below the threshold |
| asCapable state | Port status | True on all links in the tree |
| Neighbor rate ratio | Port statistics | Plausible and stable (within a few tens of ppm) |
| Grandmaster identity and `stepsRemoved` | Parent data set | Expected GM, expected hop count |
| Message loss and timeouts | Port counters | Zero or rare |
| GM changes and time steps | Event logs | None except by design |
| End-to-end time error | Pulse-per-second (PPS) outputs compared with an oscilloscope or time interval counter, or a calibrated test instrument | Within the application budget, including worst-case conditions |

Validation practice:

1. Verify with an independent reference. Compare PPS signals from the GM and from end stations across the maximum hop count.
2. Test under load, including line-rate best-effort traffic, to catch timestamp jitter that appears under congestion.
3. Test failure scenarios: link failure, GM failure, power cycle of bridges, and cable length changes.
4. Record baseline values (link delay, rate ratio, offset statistics) at commissioning and compare later during troubleshooting.

---

### Security Considerations

gPTP provides no authentication or integrity protection in its base form. [Unverified] Security extensions exist in IEEE 1588-2019 as an experimental annex, and their availability in gPTP products is limited. Time is a control input, so attacks have physical consequences.

| Threat | Effect | Mitigation |
| --- | --- | --- |
| Rogue grandmaster (spoofed Announce) | Network adopts a false time source | Configure `priority1` 255 on non-GM devices, use ePC, restrict ports that can send Announce, port security |
| Delay or asymmetry injection (man in the middle) | Systematic offset | Physical protection, link encryption (MACsec, IEEE 802.1AE) where it fits the timing model, monitoring of link delay and offset |
| Sync spoofing or replay | Wrong time at victims | Isolation of the time distribution network, hardware ACLs, monitoring |
| Denial of service (flooding) | Loss of synchronization, TSN schedule failures | Storm control, policing, protection of the control plane |
| Compromise of management (NETCONF, CLI) | Reconfiguration of domains or GM | Strong authentication, role-based access, logging |

Defense in depth for industrial networks follows IEC 62443 zone and conduit principles. Multiple domains with independent GMs allow cross-checking, since an end station can compare two time sources and flag a discrepancy. MACsec can add latency and has implications for timestamping, so check device support before combining it with gPTP.

---

### Troubleshooting

| Symptom | Likely causes | Approach |
| --- | --- | --- |
| Port never becomes asCapable | Non-gPTP device on the link, EEE enabled, half-duplex, Pdelay disabled, link delay above threshold | Verify both ends support gPTP, disable EEE, check duplex, review measured delay and threshold |
| No time propagation past a device | Non-time-aware bridge or unmanaged switch in path | Replace with a gPTP-capable bridge, check each hop's gPTP state |
| Large, noisy offset | Software timestamps, CPU load, wrong timestamping mode | Enable hardware timestamping, check `ethtool -T`, verify PHC |
| Offset grows with hop count | Oscillator quality, timestamp noise, rate ratio instability, accumulated asymmetry | Shorten the Sync interval, check rate ratio statistics, calibrate asymmetry |
| Constant offset (not noise) | Link delay asymmetry, wrong PHY latency compensation, fiber length imbalance | Measure with a reference, apply asymmetry correction |
| Frequent GM changes | Competing GM-capable devices with equal priority, unstable Announce reception, loops | Set explicit priorities, use ePC, inspect topology and Announce counters |
| Time jumps by about 37 s | TAI/UTC offset mismatch between PHC and system clock | Align the UTC offset setting in the synchronization chain |
| Multiple devices believe they are GM | Network partition, domain mismatch, different domain numbers | Check domain numbers, link states, and connectivity |
| TSN schedule violations after synchronization appears fine | Residual time error larger than window margins, GCL base time mismatch | Measure end-to-end error, increase margins, verify gate schedules |
| Servo repeatedly steps the clock | Large initial offset, step threshold, intermittent timestamps | Check step settings, stabilize the link, investigate timestamp reliability |

---

### Design Guidelines

1. **Define the accuracy budget** from the application (scheduled window margins, control cycle, sampling skew), then allocate it to GM quality, hops, and oscillators.
2. **Require hardware timestamping** at the PHY or MAC on every node on a time-critical path. Use documented PHY latencies.
3. **Keep every bridge on the path time-aware.** Inventory unmanaged switches and media converters and remove them from gPTP paths.
4. **Place the grandmaster centrally** to reduce hop count, with a high-quality oscillator or a GNSS/primary reference, and plan the holdover time.
5. **Choose between BMCA and ePC.** Use ePC for fixed, engineered topologies and BMCA where automatic reconfiguration is wanted.
6. **Plan redundancy.** Use a second domain with a separate GM and, where possible, physically diverse paths for hot-standby operation.
7. **Select Sync and Pdelay intervals** to match drift and noise requirements. Shorter Sync intervals reduce drift but raise load slightly.
8. **Control asymmetry.** Use symmetric media, calibrate cable and fiber differences, and avoid single-fibre bidirectional links on time-critical paths unless calibrated.
9. **Disable power-saving PHY features** that alter latency on gPTP links.
10. **Document and monitor** the tree, parameters, and baseline values. Alert on GM changes, asCapable loss, offset limits, and link delay changes.
11. **Secure the time plane** with port-level controls, restricted Announce, management hardening, and cross-checking between domains.
12. **Validate with independent measurement** under load and failure conditions before production.

### Common Pitfalls

- Assuming "PTP support" on a switch means gPTP support. Profiles differ and are not interoperable by default.
- Placing a non-time-aware bridge, an unmanaged switch, or a media converter in a gPTP path.
- Using software timestamps for accuracy requirements below tens of microseconds.
- Ignoring link delay asymmetry, which no measurement within gPTP can detect.
- Leaving Energy-Efficient Ethernet enabled on timing links.
- Allowing several devices with default priorities to compete for grandmaster, causing unexpected GM changes.
- Confusing PTP/TAI and UTC timescales, producing a 37-second discrepancy.
- Making TSN schedule windows so tight that normal time error causes frame misses.
- Treating synchronization as a one-time commissioning check instead of a monitored service.
- Assuming time distribution is secure by default.

**Conclusion**

IEEE 802.1AS (gPTP) provides the common time base on which deterministic Ethernet depends. It constrains PTP to Layer 2, peer-to-peer delay measurement, two-step (and optionally one-step) operation, and mandatory time-aware bridges, so that time information can be relayed hop by hop with residence-time and rate-ratio correction. Accuracy is determined by hardware timestamps, link delay symmetry, oscillator quality, and message intervals. The 2020 revision adds multiple domains, External Port Configuration, a common link delay service, and better support for redundancy, which are important for industrial profiles such as IEC/IEEE 60802. Reliable deployments define an explicit accuracy budget, avoid non-time-aware equipment on the path, calibrate asymmetry, plan redundancy and holdover, secure and monitor the time plane, and validate with independent measurement.

**Related Topics**

- IEEE 1588 PTP clock model, profiles, transparent and boundary clocks
- IEEE 802.1Qbv time-aware shaper and gate control list scheduling
- IEEE 802.1Qcc centralized configuration (CUC and CNC) and YANG models
- IEC/IEEE 60802 working clock and global time domains
- Hot-standby grandmaster redundancy and IEEE 802.1ASdm
- PHY timestamping, latency calibration, and asymmetry measurement
- Clock servo design (PI controllers), oscillator stability, MTIE, and TDEV
- GNSS-disciplined grandmasters, holdover oscillators (TCXO, OCXO, rubidium)
- OPC UA PubSub over TSN and OPC UA FX timing
- Time synchronization over 5G and wireless TSN integration
- IEC 62443 security for time distribution, MACsec, and secure PTP
- IEC/IEEE 61850-9-3 power utility profile and the differences from gPTP
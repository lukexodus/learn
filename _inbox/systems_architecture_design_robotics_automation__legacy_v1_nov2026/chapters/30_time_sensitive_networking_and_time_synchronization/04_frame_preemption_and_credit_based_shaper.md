## Frame Preemption and Credit Based Shaper

**Time Sensitive Networking (TSN)** is a family of IEEE 802.1 and IEEE 802.3 standards that adds bounded latency, bounded jitter, and reserved bandwidth to standard switched Ethernet. This item covers two complementary data-plane mechanisms:

- **Credit Based Shaper (CBS)**, standardized as IEEE 802.1Qav (now merged into IEEE 802.1Q, "Forwarding and Queuing Enhancements for Time-Sensitive Streams"). It smooths bursty reserved-stream traffic so that lower-priority traffic is not starved and downstream buffers stay bounded.
- **Frame Preemption**, standardized as IEEE 802.1Qbu (bridge-side configuration and classification) together with IEEE 802.3br (Interspersing Express Traffic, IET, which defines the MAC Merge sublayer). It lets a high-priority "express" frame interrupt a lower-priority "preemptable" frame that is already on the wire.

### Overview and Positioning

| Aspect | Credit Based Shaper | Frame Preemption |
| --- | --- | --- |
| Standard | IEEE 802.1Qav (in IEEE 802.1Q) | IEEE 802.1Qbu + IEEE 802.3br (IET) |
| Layer | Bridge/end-station egress queue, transmission selection | MAC/PHY boundary (MAC Merge sublayer) |
| Primary goal | Rate-limit and smooth reserved streams, protect lower classes | Cut blocking delay caused by large lower-priority frames |
| Main knobs | `idleSlope`, `sendSlope`, `hiCredit`, `loCredit` | Express/preemptable class map, minimum fragment size, verification |
| Needs peer support | No (purely local egress behavior) | Yes (both link partners must implement and verify IET) |
| Typical users | Audio/video, sensor streams, AVB-style traffic | Cyclic control traffic competing with bulk or best-effort traffic |

### Motivation: Latency Sources in Standard Ethernet Bridges

In a conventional strict-priority bridge, a frame that has begun transmission cannot be interrupted. If a high-priority frame arrives just after a maximum-size best-effort frame started, it waits for that entire frame. This is **head-of-line blocking** (also called priority inversion at the link level).

The maximum frame occupancy on the wire for a VLAN-tagged frame is the 1522-byte frame, an 8-byte preamble/SFD, and a 12-byte inter-frame gap (IFG), totaling 1542 byte-times (12336 bits).

$$t_{block} = \frac{(1522 + 8 + 12)\cdot 8}{R}$$

| Link rate $R$ | Blocking per hop | Over 7 hops |
| --- | --- | --- |
| 10 Mbit/s | 1233.6 µs | 8635.2 µs |
| 100 Mbit/s | 123.36 µs | 863.52 µs |
| 1 Gbit/s | 12.336 µs | 86.352 µs |
| 10 Gbit/s | 1.2336 µs | 8.6352 µs |

For motion control loops with cycle times of 31.25 µs to 1 ms, accumulated blocking of this magnitude is unacceptable on 100 Mbit/s industrial links. Frame preemption attacks this blocking term directly. CBS attacks a different problem: bursts from reserved streams that, under plain strict priority, can monopolize the link and starve lower classes.

### Credit Based Shaper (IEEE 802.1Qav)

#### Origin and Traffic Classes

CBS originated in **Audio Video Bridging (AVB)**. AVB streams are admitted through the **Stream Reservation Protocol (SRP, IEEE 802.1Qat, now in IEEE 802.1Q clause 35)**, which reserves bandwidth hop by hop and tells each bridge how to configure its shaper. Two **Stream Reservation (SR) classes** are defined:

| Class | Default PCP | Observation interval | Target max latency (7 hops) |
| --- | --- | --- | --- |
| SR Class A | 3 | 125 µs | 2 ms |
| SR Class B | 2 | 250 µs | 50 ms |

By default SRP allows at most 75% of a port's bandwidth to be reserved for SR classes, leaving the remainder for best-effort and control traffic.

CBS is one **transmission selection algorithm** in IEEE 802.1Q. Others include strict priority and Enhanced Transmission Selection (ETS, IEEE 802.1Qaz). Each traffic class (queue) on an egress port is assigned one algorithm.

#### Algorithm

Each CBS-shaped queue maintains a **credit counter** (in bits). Let $R$ be the port transmit rate.

**Key Points**

- A queue may begin transmitting a frame only if its credit is $\ge 0$ (and no higher-priority traffic is eligible and the port is idle).
- While the queue is transmitting, credit decreases at $sendSlope$ (a negative rate).
- While the queue has frames waiting but is not transmitting (blocked by other traffic or recovering negative credit), credit increases at $idleSlope$.
- If the queue is empty and credit is positive, credit is reset to zero. Burst allowance is not hoarded.
- If the queue is empty and credit is negative, credit keeps increasing at $idleSlope$ until it reaches zero.

The two slopes are related by the port rate:

$$sendSlope = idleSlope - R$$

The fraction of link bandwidth reserved for the queue is:

$$\text{reserved fraction} = \frac{idleSlope}{R}$$

In steady state, a queue that always has traffic transmits at exactly $idleSlope$ on average, regardless of its frame sizes.

(svg_diagram) Credit evolution of a CBS queue is illustrated below:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 290" width="680" height="290" font-family="sans-serif" font-size="12">
<title>CBS Credit Evolution (svg_diagram)</title>
<text x="340" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">CBS Credit Evolution (svg_diagram)</text>
<line x1="60" y1="40" x2="60" y2="240" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="130" x2="640" y2="130" stroke="currentColor" stroke-width="1.5" />
<text x="14" y="134" fill="currentColor">credit 0</text>
<line x1="60" y1="90" x2="640" y2="90" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<text x="14" y="86" fill="currentColor">hiCredit</text>
<line x1="60" y1="180" x2="640" y2="180" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<text x="10" y="196" fill="currentColor">loCredit</text>
<rect x="60" y="244" width="100" height="16" fill="#888" opacity="0.35" stroke="currentColor" />
<text x="110" y="256" text-anchor="middle" fill="currentColor">other traffic TX</text>
<rect x="160" y="244" width="70" height="16" fill="#e8742a" opacity="0.6" stroke="currentColor" />
<text x="195" y="256" text-anchor="middle" fill="currentColor">CBS TX</text>
<polyline points="60,130 160,90 230,174 340,130 560,130" fill="none" stroke="#1f77b4" stroke-width="2.5" />
<text x="110" y="70" text-anchor="middle" fill="currentColor">+idleSlope</text>
<text x="224" y="124" text-anchor="middle" fill="currentColor">sendSlope</text>
<text x="300" y="168" text-anchor="middle" fill="currentColor">+idleSlope (recovery)</text>
<text x="450" y="120" text-anchor="middle" fill="currentColor">queue empty, credit = 0</text>
<line x1="160" y1="40" x2="160" y2="244" stroke="currentColor" stroke-dasharray="2 4" opacity="0.4" />
<line x1="230" y1="40" x2="230" y2="244" stroke="currentColor" stroke-dasharray="2 4" opacity="0.4" />
<text x="340" y="278" text-anchor="middle" fill="currentColor">time</text>
</svg>

The transmission decision for a CBS queue can be summarized as follows:

```mermaid
flowchart TD
    A[Frame enqueued in CBS queue] --> B{Higher-priority queue eligible?}
    B -- yes --> W[Wait: credit accrues at idleSlope]
    B -- no --> C{Port currently transmitting?}
    C -- yes --> W
    C -- no --> D{credit >= 0?}
    D -- no --> W
    D -- yes --> E[Transmit frame: credit falls at sendSlope]
    W --> B
    E --> F{Queue empty?}
    F -- no --> B
    F -- yes --> G{credit > 0?}
    G -- yes --> H[Reset credit to 0]
    G -- no --> I[Credit rises at idleSlope until 0]
```

#### Parameter Derivation

The bounds on credit are:

$$hiCredit = maxInterferenceSize \cdot \frac{idleSlope}{R}$$



$$loCredit = maxFrameSize \cdot \frac{sendSlope}{R}$$

- $maxInterferenceSize$ is the largest amount of other traffic (for example one maximum-size lower-priority frame, plus any interfering higher-priority or same-class frames in the analysis) that can delay the queue while it has a frame waiting.
- $maxFrameSize$ is the largest frame the queue can send. Because $sendSlope < 0$, $loCredit$ is negative.
- Bandwidth for a single stream, given its maximum frame size on the wire (including preamble, header, VLAN tag, FCS, and IFG) and the maximum number of frames per class observation interval $T_{class}$:

$$B_{stream} = \frac{maxIntervalFrames \cdot (maxFrameSize_{wire}) \cdot 8}{T_{class}}$$

- The class `idleSlope` at a port is the sum of $B_{stream}$ over all admitted streams of that class traversing that port.

#### Worked Example

**Example**

A Class A audio/sensor stream sends one frame per 125 µs. Payload is 192 bytes. Wire overhead: 8 (preamble/SFD) + 14 (Ethernet header) + 4 (VLAN tag) + 4 (FCS) + 12 (IFG) = 42 bytes. The link is 100 Mbit/s.

- Wire size: $192 + 42 = 234$ bytes $= 1872$ bits
- Stream bandwidth: $1872 / 125\,\mu s = 14.976$ Mbit/s
- $idleSlope = 14.976$ Mbit/s (single stream on this port)
- $sendSlope = 14.976 - 100 = -85.024$ Mbit/s
- Frame transmit time: $1872 / 100\,\text{Mbit/s} = 18.72\,\mu s$
- Credit consumed per frame: $85.024 \times 18.72 = 1591.6$ bits
- Recovery time to zero credit: $1591.6 / 14.976 = 106.28\,\mu s$
- Cycle time: $18.72 + 106.28 = 125.0\,\mu s$, matching the stream period and confirming the 14.976% duty cycle.

A parameter calculator:

```python
def cbs_params(link_bps, reserved_bps, max_frame_bytes, max_interference_bytes):
    """Return (idleSlope, sendSlope) in bit/s and (hiCredit, loCredit) in bytes."""
    idle = reserved_bps
    send = idle - link_bps                              # negative
    hi = max_interference_bytes * idle / link_bps       # bytes
    lo = max_frame_bytes * send / link_bps              # bytes (negative)
    return idle, send, hi, lo

idle, send, hi, lo = cbs_params(
    link_bps=100e6,
    reserved_bps=14.976e6,
    max_frame_bytes=234,
    max_interference_bytes=1542,   # one max-size lower-priority frame on the wire
)
print(f"idleSlope = {idle/1e3:.0f} kbit/s")
print(f"sendSlope = {send/1e3:.0f} kbit/s")
print(f"hiCredit  = {hi:.1f} bytes")
print(f"loCredit  = {lo:.1f} bytes")
```

**Output**

```plaintext
idleSlope = 14976 kbit/s
sendSlope = -85024 kbit/s
hiCredit  = 230.9 bytes
loCredit  = -199.0 bytes
```

#### Latency Analysis

Per-hop latency of a CBS-shaped frame has three contributors:

1. **Blocking** by one maximum-size frame of lower priority already in transmission, $M_{lp}/R$.
2. **Interference** from other frames of the same or higher priority queued ahead of it.
3. **Credit deficit** if earlier frames of the same class drove credit negative and the queue must wait for recovery.

For a single compliant stream that never exceeds its reservation, and ignoring bursts from other streams of the same class, a simplified per-hop estimate is:

$$D_{hop} \approx \frac{M_{lp} + M_{A}}{R}$$

With $M_{lp} = 1542$ bytes and $M_{A} = 234$ bytes at 100 Mbit/s, this is $(1542+234)\cdot 8 / 10^8 = 142.08\,\mu s$ per hop, or about 994.6 µs over 7 hops, within the 2 ms Class A target. [Inference] This is a simplified estimate; rigorous worst-case bounds with many competing streams require network calculus or response-time analysis, and results depend on topology and stream mix.

#### Coexistence with Other Mechanisms

- **Strict priority:** CBS queues usually sit above best-effort queues, so reserved streams are served first until their credit is exhausted, after which lower classes get the link. This guarantees non-SR traffic receives at least the unreserved portion of the bandwidth.
- **Time-Aware Shaper (TAS, IEEE 802.1Qbv):** TAS opens and closes per-queue transmission gates on a repeating schedule. CBS can be applied to queues whose gate opens only in certain windows. How credit behaves while a gate is closed is defined by the standard but implementation details vary, so verify against the target hardware's documentation.
- **Frame Preemption:** CBS-shaped queues are commonly designated express when they carry latency-critical streams, or preemptable when the frames are large and the deadlines loose.
- **Successor:** Asynchronous Traffic Shaping (ATS, IEEE 802.1Qcr) provides per-stream shaping without network-wide time synchronization and addresses CBS limitations such as class-level (rather than per-stream) shaping.

#### Linux Configuration

On Linux, CBS is provided by the `cbs` queueing discipline, typically attached below an `mqprio` multi-queue root. The following sketch follows the pattern in the kernel documentation; queue-to-hardware mapping is driver-specific and behavior may vary across kernel versions and NICs.

```bash
# 3 traffic classes: TC0 = Class A (skb priority 3), TC1 = Class B (priority 2), TC2 = rest
tc qdisc add dev eth0 parent root handle 100 mqprio \
    num_tc 3 \
    map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2 \
    queues 1@0 1@1 2@2 \
    hw 0

# Class A shaper (units: slopes in kbit/s, credits in bytes)
tc qdisc replace dev eth0 parent 100:1 cbs \
    idleslope 14976 sendslope -85024 \
    hicredit 231 locredit -199 \
    offload 1
```

With `offload 1` the NIC hardware performs shaping (requires driver support, for example Intel i210-class controllers); `hicredit` and `locredit` are then largely informational. With `offload 0`, the software implementation uses all four values and its precision is limited by scheduler timing.

#### Limitations of CBS

- Shapes per **class**, not per stream, so one misbehaving stream can consume the class reservation of well-behaved streams. Stream-level policing requires additional mechanisms (for example per-stream filtering and policing, IEEE 802.1Qci).
- Bursts accumulate along the path (burstiness grows hop by hop), which loosens latency bounds on long paths.
- Worst-case latency depends on the whole stream mix, so admission control must be coordinated (SRP or a centralized configuration entity such as a CNC).
- It still suffers blocking by one maximum-size lower-priority frame per hop, which is the problem frame preemption addresses.

### Frame Preemption (IEEE 802.1Qbu and IEEE 802.3br)

#### Concept

Frame preemption lets the transmitter suspend a **preemptable** frame at a fragment boundary, send one or more **express** frames, and then resume the preemptable frame. The suspended frame is split into **fragments** that the receiver reassembles into the original frame. Express frames are never preempted and never fragmented.

**Key Points**

- Both link partners must support IET and must **verify** the link before preemption is enabled.
- Only two classes exist at the MAC Merge level: express and preemptable. Each of the eight priorities (traffic classes) is assigned to one of them.
- Only one preemptable frame can be in a partially transmitted state at a time.
- Preemption is transparent to higher layers; the reassembled frame is a normal Ethernet frame.

(svg_diagram) Timeline comparison of non-preemptive and preemptive transmission:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 270" width="700" height="270" font-family="sans-serif" font-size="12">
<title>Preemptive vs Non-Preemptive Transmission (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Preemptive vs Non-Preemptive Transmission (svg_diagram)</text>
<text x="20" y="58" font-weight="bold" fill="currentColor">Without preemption</text>
<rect x="60" y="68" width="420" height="30" fill="#888" opacity="0.4" stroke="currentColor" />
<text x="270" y="88" text-anchor="middle" fill="currentColor">Best-effort frame (1542 byte-times)</text>
<rect x="480" y="68" width="60" height="30" fill="#e8742a" opacity="0.7" stroke="currentColor" />
<text x="510" y="88" text-anchor="middle" fill="currentColor">Express</text>
<line x1="100" y1="50" x2="100" y2="68" stroke="#d62728" stroke-width="2" />
<text x="100" y="46" text-anchor="middle" fill="currentColor">express arrives</text>
<line x1="100" y1="112" x2="480" y2="112" stroke="#d62728" stroke-width="2" />
<text x="290" y="128" text-anchor="middle" fill="currentColor">express waits ~ full frame time</text>
<text x="20" y="160" font-weight="bold" fill="currentColor">With preemption</text>
<rect x="60" y="170" width="90" height="30" fill="#888" opacity="0.4" stroke="currentColor" />
<text x="105" y="190" text-anchor="middle" fill="currentColor">Frag 1+mCRC</text>
<rect x="160" y="170" width="60" height="30" fill="#e8742a" opacity="0.7" stroke="currentColor" />
<text x="190" y="190" text-anchor="middle" fill="currentColor">Express</text>
<rect x="230" y="170" width="260" height="30" fill="#888" opacity="0.4" stroke="currentColor" />
<text x="360" y="190" text-anchor="middle" fill="currentColor">Frag 2 (continuation, final FCS)</text>
<line x1="100" y1="152" x2="100" y2="170" stroke="#d62728" stroke-width="2" />
<text x="100" y="148" text-anchor="middle" fill="currentColor">express arrives</text>
<line x1="100" y1="214" x2="160" y2="214" stroke="#d62728" stroke-width="2" />
<text x="130" y="230" text-anchor="middle" fill="currentColor">short wait</text>
<text x="350" y="256" text-anchor="middle" fill="currentColor">Gaps between segments represent mCRC, IFG, and the continuation preamble/SMD overhead</text>
</svg>

#### Architecture: The MAC Merge Sublayer

IEEE 802.3br inserts a **MAC Merge sublayer** between two MAC instances and the PHY's Reconciliation Sublayer (RS). It is defined in IEEE 802.3 (clause 99).

```mermaid
flowchart TD
    subgraph Bridge_Port["Bridge / End Station Port"]
        Q["Traffic class queues<br/>(express TCs + preemptable TCs)"]
        EM["eMAC<br/>express MAC"]
        PM["pMAC<br/>preemptable MAC"]
        MM["MAC Merge sublayer<br/>(fragmenting TX, reassembling RX,<br/>verification)"]
        RS["Reconciliation Sublayer (RS)"]
        PHY["PHY"]
    end
    Q -->|"express TCs"| EM
    Q -->|"preemptable TCs"| PM
    EM --> MM
    PM --> MM
    MM --> RS
    RS --> PHY
    PHY --> LINK["Single physical link"]
```

- The **eMAC** and **pMAC** are standard MACs with their own addressing/statistics paths.
- The MAC Merge sublayer arbitrates: when the eMAC has a frame and the pMAC is mid-frame, the sublayer ends the current pMAC fragment (appending an mCRC) and sends the express frame.
- On receive, the sublayer distinguishes express frames from fragments using the start delimiters and routes each to the eMAC or pMAC, reassembling fragments before the pMAC sees the complete frame.

#### mPacket Format and Fragmentation Rules

Each transmission unit on the wire is an **mPacket**. The standard Ethernet preamble is retained, but the Start Frame Delimiter byte is replaced by a **Start mPacket Delimiter (SMD)** that identifies the mPacket type.

| mPacket type | Delimiter | Purpose |
| --- | --- | --- |
| Express frame | SMD-E (the legacy 0xD5 SFD value) | Complete express frame |
| First fragment of a preemptable frame | SMD-S0 .. SMD-S3 | Start of a preemptable frame |
| Continuation fragment | SMD-C0 .. SMD-C3, followed by a FRAG_COUNT byte | Subsequent fragment of a preempted frame |
| Verify | SMD-V | Capability verification request |
| Respond | SMD-R | Verification response |

[Unverified] Exact delimiter byte values should be confirmed against IEEE 802.3 clause 99 before implementing a decoder; the commonly cited values are SMD-S0..S3 = 0xE6, 0x4C, 0x7F, 0xB3; SMD-C0..C3 = 0x61, 0x52, 0x9E, 0x2A; SMD-V = 0x07; SMD-R = 0x19.

Key rules:

- **Fragment counter:** The 2-bit fragment count (modulo 4) lets the receiver detect missing or out-of-order fragments.
- **mCRC:** Every non-final fragment ends with a 4-byte **mCRC** in place of the FCS. The mCRC is distinguishable from a final FCS so the receiver knows another fragment follows. The final fragment ends with the normal frame FCS.
- **Minimum fragment size:** A fragment must be at least 64 bytes including its CRC. Because the first fragment needs at least 60 data bytes plus a 4-byte mCRC, and the remainder needs at least 64 bytes including the FCS, the smallest preemptable frame is **124 bytes**; shorter frames are sent whole.
- **addFragSize:** The receiver can require larger fragments through the `addFragSize` parameter (values 0 to 3), advertised in the LLDP Additional Ethernet Capabilities TLV. The minimum non-final fragment size is $64 \cdot (1 + addFragSize)$ bytes including the mCRC, which corresponds to 60, 124, 188, or 252 data bytes before the mCRC.

#### Verification Handshake

Before enabling preemption, a node confirms that its link partner can reassemble fragments; otherwise a legacy receiver would see corrupted frames.

1. The local MAC Merge sublayer transmits an mPacket with SMD-V (Verify) on the pMAC path.
2. A capable peer answers with an mPacket carrying SMD-R (Respond).
3. A `verifyTime` timer (default 10 ms, configurable from 1 to 128 ms) bounds the wait for each attempt, and a limited number of retries (commonly 3) is allowed.
4. On success the transmit side enables preemption (`tx-active`); on failure preemption stays disabled and the link operates as normal Ethernet.

Verification may be disabled by management when both ends are known to be capable. The peer also advertises its capability through LLDP.

#### Blocking Analysis

When an express frame becomes ready, the transmitter can interrupt the current preemptable frame only if at least 60 bytes have already been sent and at least 64 bytes (including FCS) remain. In the worst case the express frame waits for one of these scenarios:

- **Early arrival:** The express frame arrives just before the 60th byte of a preemptable frame has been sent. The wait is the preamble/SMD (8), the 60 data bytes, the 4-byte mCRC, and the IFG (12), about 84 byte-times.
- **Unpreemptable short frame:** The preemptable frame is 123 bytes (too short to preempt). The wait is $8 + 123 + 12 = 143$ byte-times.

$$t_{block,pre} \approx \frac{143 \cdot 8}{R}$$

[Inference] The 143 byte-time worst case is derived here from the fragment-size rules with $addFragSize = 0$; larger `addFragSize` values increase it proportionally, and vendor implementations may add small latencies in the MAC/PHY pipeline.

| Link rate | No preemption (1542 B) | With preemption (143 B) | Reduction |
| --- | --- | --- | --- |
| 100 Mbit/s | 123.36 µs | 11.44 µs | about 10.8x |
| 1 Gbit/s | 12.336 µs | 1.144 µs | about 10.8x |

**Example**

A four-hop line topology at 100 Mbit/s carrying cyclic control frames:

- Without preemption, worst-case blocking by best-effort traffic: $4 \times 123.36 = 493.44\,\mu s$
- With preemption: $4 \times 11.44 = 45.76\,\mu s$

#### Overhead

Each preemption event costs bandwidth: a 4-byte mCRC, a 12-byte IFG after the interrupted fragment, and an 8-byte preamble/SMD/FRAG_COUNT header on the continuation fragment.

$$overhead_{per\ preemption} \approx 4 + 12 + 8 = 24\ \text{bytes}$$

This is small compared with a 1542-byte frame, but a link carrying many tiny express frames over large preemptable frames can see noticeable overhead and increased fragment counts.

#### Configuration

Management is defined through IEEE 802.1Qbu objects (a per-priority express/preemptable status table) and the YANG model for frame preemption. On recent Linux kernels with matching `ethtool` and `iproute2` versions (support is version-dependent), the configuration looks like this:

```bash
# Enable the MAC Merge layer, verification, and minimum fragment size
ethtool --set-mm eth0 pmac-enabled on tx-enabled on \
        verify-enabled on verify-time 10 tx-min-frag-size 60

# Inspect state, including whether verification succeeded and tx is active
ethtool --show-mm eth0

# Mark traffic classes: E = express, P = preemptable
tc qdisc replace dev eth0 handle 100: parent root mqprio \
    num_tc 4 map 0 1 2 3 0 0 0 0 0 0 0 0 0 0 0 0 \
    queues 1@0 1@1 1@2 1@3 \
    fp P P E E hw 1
```

Statistics defined by IEEE 802.3 include the counts of reassembly errors, SMD errors, successful reassemblies, transmitted and received fragments, and hold requests (for example `aMACMergeFrameAssErrorCount` and `aMACMergeFragCountTx`). A rising assembly-error count usually indicates an incompatible or faulty partner or a physical-layer problem.

#### Interaction with the Time-Aware Shaper

**Time-Aware Shaper (TAS, IEEE 802.1Qbv)** opens and closes per-queue gates on a cyclic schedule. To guarantee that the link is idle when a scheduled express window begins, a conventional TAS schedule inserts a **guard band** at least as long as the largest frame, wasting up to 123 µs per window at 100 Mbit/s.

With preemption, the guard band shrinks to roughly the preemption blocking time. The TAS gate control list adds the operations `SetAndHoldMAC` and `SetAndReleaseMAC`, which signal the MAC Merge sublayer to hold preemptable traffic just before an express window and release it afterward. This is the main reason TAS and preemption are usually deployed together in cyclic industrial control.

#### Limitations and Design Considerations

- Both ends of **every** link on the path must support and verify IET; a single non-capable hop reverts that hop to non-preemptive behavior.
- Only two levels exist (express and preemptable); fine-grained priority among express frames is still determined by the queue selection logic above the MAC.
- Express traffic should be kept short and bounded, since long express frames reintroduce blocking for other express traffic.
- Switch silicon support, supported rates, and feature interactions with cut-through forwarding and other shapers vary by vendor and part; consult the device documentation.
- Timestamping of time-synchronization messages (for example IEEE 802.1AS, gPTP) must be performed on the correct MAC path; some implementations restrict which class carries PTP traffic.

### Combined Design in Robotics and Automation

A robot cell typically mixes cyclic motion control, camera or lidar streams, diagnostics, and bulk traffic such as logging or firmware uploads on one converged network. A representative class assignment:

| Traffic | Example requirement | Suggested mechanisms |
| --- | --- | --- |
| Time synchronization and network control | Low jitter, small frames | Highest-priority express class |
| Cyclic motion control (servo setpoints/feedback) | Cycle 250 µs to 2 ms, bounded jitter | Express class with TAS windows |
| Camera/sensor streams | Hundreds of kbit/s to tens of Mbit/s, bounded latency | CBS-shaped SR-style class, express or preemptable depending on frame size |
| Diagnostics, HMI | Soft real-time | Lower CBS class or best-effort |
| Bulk transfers (logs, updates) | Throughput only | Best-effort, preemptable |

Design flow:

1. Enumerate streams with period, frame size, deadline, and jitter bound.
2. Assign each to a class and decide express or preemptable per class.
3. Compute CBS `idleSlope` per port from the admitted streams (keep the total reserved bandwidth within the configured limit, typically 75% by default).
4. Compute worst-case latency per hop (blocking by preemptable frames, interference, credit recovery) and sum along the path.
5. If TAS is used, size guard bands using the preemption blocking time and configure hold/release.
6. Validate with hardware timestamping and a traffic generator, measuring maximum latency rather than the average.

### Troubleshooting

- **Preemption never becomes active:** Check that verification is enabled on both ends, the partner is capable (LLDP or `ethtool --show-mm`), and the link was renegotiated after the MAC Merge layer was enabled.
- **Frame assembly errors or CRC counters rising:** Look for a partner with a different minimum fragment size, a damaged link, or an incompatible PHY.
- **Express traffic still delayed:** Confirm the priority-to-class map is identical on both sides and the traffic is actually mapped to an express queue.
- **CBS stream starved or over-limit:** Verify the slope units (kbit/s in `tc`), that `sendSlope = idleSlope - R`, and that the sum of reservations on the port does not exceed the limit.
- **Software CBS jitter:** Use hardware offload where available; software scheduling jitter can exceed the shaper granularity.
- Behavior differs across drivers and kernel versions, so validate configuration with measurements on the target platform.

**Conclusion**

Credit Based Shaper and Frame Preemption address different parts of the latency budget in a converged real-time Ethernet network. CBS bounds the burstiness and bandwidth of reserved streams so that lower-priority traffic is not starved and queues stay predictable. Frame Preemption removes most of the head-of-line blocking caused by large frames, reducing per-hop blocking from about 123 µs to about 11 µs at 100 Mbit/s and shrinking TAS guard bands. In robotics and automation architectures, they are combined with scheduled traffic and time synchronization to deliver deterministic behavior alongside best-effort traffic.

**Related Topics**

- Time-Aware Shaper (IEEE 802.1Qbv) gate control lists and guard bands
- Asynchronous Traffic Shaping (IEEE 802.1Qcr) and per-stream filtering and policing (IEEE 802.1Qci)
- Stream Reservation Protocol (SRP) and centralized configuration (CNC/CUC, IEEE 802.1Qcc)
- Network calculus and worst-case latency analysis for TSN
- gPTP time synchronization (IEEE 802.1AS) and hardware timestamping
- Frame Replication and Elimination for Reliability (IEEE 802.1CB)
- TSN scheduling and traffic-class mapping for industrial protocols (OPC UA over TSN, PROFINET, EtherCAT gateways)
- Linux TSN stack: `taprio`, `etf`, `cbs`, `mqprio`, `ethtool` MAC merge
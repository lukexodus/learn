## CAN and CAN FD


### Introduction

**Controller Area Network (CAN)** is a multi-master, message-oriented serial bus designed by Bosch in the 1980s for in-vehicle networking. It is standardized in ISO 11898 and is now used in mobile robots, robotic joints and grippers, drives, battery management systems, agricultural and construction machinery, medical equipment, and factory automation.

- **Classical CAN** carries up to 8 data bytes per frame at up to 1 Mbit/s.
- **CAN FD (Flexible Data-rate)** extends the data field to 64 bytes and lets the data phase of a frame run at a higher bit rate than the arbitration phase. It was introduced by Bosch in 2012 and integrated into ISO 11898-1:2015.
- **CAN XL** is a newer extension for larger payloads and higher rates (see Related Topics).

CAN defines the lower two layers (physical and data link). Addressing conventions, node management, and payload semantics come from higher-layer protocols such as CANopen, SAE J1939, and ISO-TP (ISO 15765-2).

> Parameters, timing recommendations, and tool behavior vary by transceiver, controller, cable, standard edition, vendor, and OS version. Values such as maximum bus length and bit rate are guidelines that depend on installation quality. Validate against datasheets and measurements on the real system. Nothing here replaces a safety assessment.

**Key Points**

- CAN is **broadcast and identifier-based**. The identifier names the *content* and sets its *priority*. It is not a node address.
- **Non-destructive bitwise arbitration** lets the lowest identifier win without corrupting the winning frame.
- Strong built-in error detection (five mechanisms), automatic retransmission, and fault confinement make CAN robust in noisy environments.
- CAN FD raises throughput through a faster data phase and larger payloads, but it is not interoperable with classical-only controllers on the same bus when FD frames are sent.
- CAN provides no authentication, encryption, or hard-real-time guarantee beyond what priority-based scheduling and analysis give you.

---

### Core Principles

| Principle | Description |
| --- | --- |
| Multi-master | Any node may transmit when the bus is idle |
| Broadcast | Every node receives every frame, and acceptance filters decide what is processed |
| Message-oriented | Frames carry an identifier plus data, with no source or destination address in the protocol |
| CSMA/CR | Carrier Sense Multiple Access with Collision Resolution (arbitration without data loss) |
| Priority by identifier | Lower numeric identifier means higher priority |
| Wired-AND bus | A dominant bit (logic 0) overrides a recessive bit (logic 1) |
| Error confinement | Faulty nodes disconnect themselves (error-passive, then bus-off) |
| Automatic retransmission | Frames that lose arbitration or are corrupted are retransmitted by the controller (can often be disabled for time-triggered use) |

**Dominant and recessive.** On the bus, one logic level is *dominant* (0) and the other *recessive* (1). If two nodes transmit simultaneously, the bus carries the dominant level. A transmitting node that sends recessive but reads dominant knows another node is transmitting with a higher-priority bit.

---

### Physical Layer (ISO 11898-2)

#### Signaling

High-speed CAN uses a **differential twisted pair**, CAN_H and CAN_L.

| State | CAN_H (nominal) | CAN_L (nominal) | Differential voltage |
| --- | --- | --- | --- |
| Recessive (1) | about 2.5 V | about 2.5 V | about 0 V |
| Dominant (0) | about 3.5 V | about 1.5 V | about 2 V |

Receivers typically treat a differential voltage above roughly 0.9 V as dominant and below roughly 0.5 V as recessive (exact thresholds are in the transceiver datasheet). The bus is driven actively only for the dominant state, and recessive relies on the termination network.

#### Topology and Termination

CAN is designed as a **linear bus** with a **120 Ω termination resistor at each of the two physical ends**, and nowhere else. The two terminators in parallel present about 60 Ω across the pair when the bus is unpowered.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320" width="900" height="320" font-family="sans-serif" font-size="13">
<title>CAN Bus Topology (svg_diagram)</title>
<rect x="0" y="0" width="900" height="320" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">CAN Bus Topology (svg_diagram)</text>
<line x1="60" y1="90" x2="840" y2="90" stroke="#b91c1c" stroke-width="3" />
<line x1="60" y1="130" x2="840" y2="130" stroke="#1d4ed8" stroke-width="3" />
<text x="30" y="95" text-anchor="middle" fill="#b91c1c">CAN_H</text>
<text x="30" y="135" text-anchor="middle" fill="#1d4ed8">CAN_L</text>
<rect x="52" y="97" width="16" height="26" fill="#fde68a" stroke="#b45309" stroke-width="2" />
<rect x="832" y="97" width="16" height="26" fill="#fde68a" stroke="#b45309" stroke-width="2" />
<text x="60" y="160" text-anchor="middle" fill="#111111">120 Ω</text>
<text x="840" y="160" text-anchor="middle" fill="#111111">120 Ω</text>
<g stroke="#555555" stroke-width="2">
<line x1="210" y1="90" x2="210" y2="200" />
<line x1="230" y1="130" x2="230" y2="200" />
<line x1="390" y1="90" x2="390" y2="200" />
<line x1="410" y1="130" x2="410" y2="200" />
<line x1="570" y1="90" x2="570" y2="200" />
<line x1="590" y1="130" x2="590" y2="200" />
<line x1="750" y1="90" x2="750" y2="200" />
<line x1="770" y1="130" x2="770" y2="200" />
</g>
<g fill="#dbeafe" stroke="#1d4ed8" stroke-width="2">
<rect x="170" y="200" width="100" height="50" rx="6" />
<rect x="350" y="200" width="100" height="50" rx="6" />
<rect x="530" y="200" width="100" height="50" rx="6" />
<rect x="710" y="200" width="100" height="50" rx="6" />
</g>
<g fill="#111111" text-anchor="middle">
<text x="220" y="222">Node 1</text>
<text x="220" y="240" font-size="11">controller</text>
<text x="400" y="222">Node 2</text>
<text x="400" y="240" font-size="11">joint drive</text>
<text x="580" y="222">Node 3</text>
<text x="580" y="240" font-size="11">sensor</text>
<text x="760" y="222">Node 4</text>
<text x="760" y="240" font-size="11">gripper</text>
<text x="450" y="290" font-weight="bold">Linear bus, termination only at the two ends, short stubs</text>
</g>
</svg>

**Rules of thumb**

| Practice | Rationale |
| --- | --- |
| Terminate only at the two bus ends (120 Ω, matching cable impedance) | Prevents reflections, and extra terminators overload the drivers |
| Keep stubs as short as possible (guideline: well under 0.3 m at 1 Mbit/s, longer allowed at lower rates) | Stub reflections corrupt bit sampling at higher speeds |
| Use shielded twisted pair with about 120 Ω characteristic impedance | Noise immunity and impedance match |
| Prefer daisy-chaining through connectors to star wiring | Maintains a linear bus |
| Optional **split termination** (two 60 Ω resistors with a capacitor, commonly 4.7 nF, from the midpoint to ground) | Filters common-mode noise and improves EMC |
| Route CAN cables away from motor leads and drive outputs | Reduces coupled interference |
| Use isolated transceivers where node grounds can differ | Protects against ground potential differences and surges |
| Use flexible, drag-chain rated cable across moving robot axes | Conductor fatigue is a leading cause of intermittent bus faults |

**Quick measurement check.** With the bus **unpowered**, measure resistance between CAN_H and CAN_L: about 60 Ω indicates two terminators, about 120 Ω indicates one missing terminator, and a very high reading indicates none or an open conductor. [Inference: nodes with built-in terminators or unusual transceiver leakage can shift readings.]

#### Bit Rate versus Bus Length

The signal must propagate to the farthest node and back within the propagation segment of a bit, so the maximum length falls as bit rate rises. The propagation delay in typical cable is about 5 ns/m. The values below are common guidelines. ISO 11898-2 quotes about 40 m at 1 Mbit/s, while CiA-style recommendations are more conservative.

| Bit Rate | Typical Guideline Maximum Length |
| --- | --- |
| 1 Mbit/s | about 25 to 40 m |
| 500 kbit/s | about 100 m |
| 250 kbit/s | about 250 m |
| 125 kbit/s | about 500 m |
| 50 kbit/s | about 1000 m |
| 10 kbit/s | about 5000 m |

[Unverified: exact limits depend on transceiver delays, topology, stubs, and the sample point. Confirm per installation.]

#### Physical Layer Variants

| Standard / Variant | Bit rate | Notes |
| --- | --- | --- |
| ISO 11898-2 (High-speed CAN) | up to 1 Mbit/s | Dominant physical layer for industrial and automotive use |
| ISO 11898-2:2016 with FD support | data phase commonly up to 5 Mbit/s | FD-capable transceivers with tighter timing symmetry |
| CAN SIC (Signal Improvement Capability, CiA 601-4) | data phase up to 8 Mbit/s reported | Reduces ringing for faster bit rates [Unverified: confirm support level per product] |
| ISO 11898-3 (Low-speed fault-tolerant) | up to 125 kbit/s | Continues on one wire in some wiring faults, largely legacy |
| ISO 11898-2 with selective wake-up | same as HS-CAN | Partial networking with frame-based wake-up |

Modern transceivers also provide silent/listen-only modes, standby and sleep with remote wake-up patterns, a TXD dominant-timeout protection against a stuck controller, and bus fault protection against shorts and over-voltage.

#### Node Count

The number of nodes is limited by transceiver input resistance and loading rather than by the protocol. Dozens of nodes are routine, and many transceivers are specified for up to about 110 nodes. [Unverified: check the specific transceiver datasheet.]

---

### Bit Timing

Each bit is divided into **time quanta** ($t_q$), derived from the controller clock by a prescaler (BRP).

$$t_q = \frac{BRP}{f_{clk}}, \qquad t_{bit} = (1 + TSEG1 + TSEG2)\cdot t_q, \qquad f_{bit} = \frac{f_{clk}}{BRP\,(1 + TSEG1 + TSEG2)}$$

| Segment | Purpose |
| --- | --- |
| Sync_Seg (1 $t_q$) | Edges are expected here, so nodes hard-synchronize on the start-of-frame edge |
| Prop_Seg | Compensates physical propagation delay (round trip across bus plus transceiver delays) |
| Phase_Seg1 | Can be lengthened during resynchronization |
| Phase_Seg2 | Can be shortened during resynchronization |

Controllers often combine Prop_Seg and Phase_Seg1 into a single **TSEG1**. The **sample point** is where the bit value is read:

$$SP = \frac{1 + TSEG1}{1 + TSEG1 + TSEG2}$$

The **Synchronization Jump Width (SJW)** is the maximum amount a node may lengthen or shorten a bit during resynchronization. Typical sample points are in the range of about 75 to 87.5 percent, and later sample points tolerate longer buses while earlier ones leave more room for resynchronization. [Unverified: consult the higher-layer profile, for example CiA 301, for recommended values.]

**Oscillator tolerance.** Classical CAN supports a clock tolerance of up to about 1.58 percent in the best case with ideal settings, but practical designs use crystal or ceramic resonators with much tighter tolerance and avoid internal RC oscillators at higher bit rates. [Inference: the usable tolerance shrinks with larger tolerance consumption by SJW and bit-timing choices.]

**All nodes on a segment must use the same bit rate and compatible bit-timing parameters.** A node with the wrong bit rate produces error frames that disrupt the whole bus.

#### Bit-Timing Calculator

```python
def find_bit_timing(f_clk, bitrate, sample_point, min_tq=8, max_tq=25, max_brp=512):
    """Search BRP/TSEG1/TSEG2 for a target bit rate and sample point.
    Register encodings (value or value-1), SJW limits, and TSEG range limits
    differ per controller, so verify against the device reference manual."""
    best = None
    for brp in range(1, max_brp + 1):
        if f_clk % (bitrate * brp):
            continue
        tq = f_clk // (bitrate * brp)          # time quanta per bit
        if not (min_tq <= tq <= max_tq):
            continue
        tseg1 = round(tq * sample_point) - 1
        tseg2 = tq - 1 - tseg1
        if tseg1 < 1 or tseg2 < 2:
            continue
        sp = (1 + tseg1) / tq
        cand = (abs(sp - sample_point), -tq, brp, tseg1, tseg2, sp)
        if best is None or cand < best:
            best = cand
    if best is None:
        raise ValueError("no exact solution, change the clock or relax constraints")
    _, _, brp, tseg1, tseg2, sp = best
    return dict(brp=brp, tseg1=tseg1, tseg2=tseg2,
                tq_ns=brp / f_clk * 1e9, sample_point=sp)

print(find_bit_timing(80_000_000, 500_000, 0.875))    # nominal phase
print(find_bit_timing(80_000_000, 2_000_000, 0.80))   # CAN FD data phase
```

**Output**



```
{'brp': 10, 'tseg1': 13, 'tseg2': 2, 'tq_ns': 125.0, 'sample_point': 0.875}
{'brp': 2, 'tseg1': 15, 'tseg2': 4, 'tq_ns': 25.0, 'sample_point': 0.8}
```

The search prefers an exact sample point and then more time quanta per bit, which gives finer resynchronization resolution.

---

### Classical CAN Frames

#### Frame Types

| Frame | Purpose |
| --- | --- |
| Data frame | Carries 0 to 8 data bytes |
| Remote frame | Requests a data frame with the same identifier (carries no data, rarely used in modern designs) |
| Error frame | Signals a detected error and destroys the current frame |
| Overload frame | Requests extra delay between frames (rarely generated by modern controllers) |

#### Identifier Formats

| Format | Identifier | Name |
| --- | --- | --- |
| Standard (base) | 11 bits | CAN 2.0A |
| Extended | 29 bits (11 base plus 18 extension) | CAN 2.0B |

Standard and extended frames can coexist on the same bus. A standard frame wins arbitration over an extended frame with the same 11-bit base identifier because the IDE bit is dominant in standard frames.

#### Data Frame Fields (Standard Format)

```mermaid
flowchart LR
    SOF[SOF 1 dominant] --> ID[Identifier 11 bits]
    ID --> RTR[RTR 1 bit]
    RTR --> IDE[IDE 1 bit]
    IDE --> R0[r0 1 bit]
    R0 --> DLC[DLC 4 bits]
    DLC --> DATA[Data 0 to 8 bytes]
    DATA --> CRC[CRC 15 bits]
    CRC --> CD[CRC delimiter 1 recessive]
    CD --> ACK[ACK slot 1]
    ACK --> AD[ACK delimiter 1 recessive]
    AD --> EOF[EOF 7 recessive]
    EOF --> IFS[Intermission 3 recessive]
```

| Field | Bits | Description |
| --- | --- | --- |
| SOF | 1 | Start of frame (dominant), used for hard synchronization |
| Identifier | 11 | Priority and message identity |
| RTR | 1 | Remote transmission request (dominant for data frames) |
| IDE | 1 | Identifier extension (dominant for standard format) |
| r0 | 1 | Reserved |
| DLC | 4 | Data length code, 0 to 8 (values 9 to 15 are interpreted as 8 in classical CAN) |
| Data | 0 to 64 | Payload |
| CRC | 15 | CRC-15 over SOF through data |
| CRC delimiter | 1 | Recessive |
| ACK slot | 1 | Transmitter sends recessive, **any receiver that got a valid frame overwrites it with dominant** |
| ACK delimiter | 1 | Recessive |
| EOF | 7 | Seven recessive bits |
| Intermission (IFS) | 3 | Minimum idle gap between frames |

In the extended format, the arbitration field becomes: base ID (11), SRR (1, recessive), IDE (1, recessive), extended ID (18), RTR (1).

**Important:** the ACK bit only confirms that *at least one* node received the frame correctly. It does not confirm delivery to every node, or to a particular node.

#### Bit Stuffing

To guarantee enough edges for resynchronization, the transmitter inserts a **complementary bit after five consecutive bits of the same polarity**, from SOF through the CRC sequence. Receivers remove the stuff bits. Six identical consecutive bits in the stuffed region are a **stuff error**. Stuffing makes frame length data-dependent, which matters for timing analysis.

#### Frame Length

For $s$ data bytes, the frame length in bits (including 3-bit intermission, with no stuff bits) is:

$$L_{nominal} = g + 8s + 13, \qquad g = 34\ (\text{standard}),\ 54\ (\text{extended})$$

The **worst-case** length adds the maximum number of stuff bits:

$$L_{worst} = g + 8s + 13 + \left\lfloor \frac{g + 8s - 1}{4} \right\rfloor$$

| Format, 8 data bytes | Nominal bits | Worst-case bits | Time at 500 kbit/s (nominal / worst) | Time at 1 Mbit/s (nominal / worst) |
| --- | --- | --- | --- | --- |
| Standard | 111 | 135 | 222 µs / 270 µs | 111 µs / 135 µs |
| Extended | 131 | 160 | 262 µs / 320 µs | 131 µs / 160 µs |

The **payload efficiency** of a standard 8-byte frame is $64/111 \approx 58\%$ without stuffing, or $64/135 \approx 47\%$ in the worst case. Smaller payloads are less efficient.

#### Error and Overload Frames

- **Active error flag:** 6 consecutive dominant bits (violates the stuffing rule so every node notices), followed by an **error delimiter** of 8 recessive bits.
- **Passive error flag:** 6 consecutive recessive bits, which other nodes may not notice.
- **Overload frame:** 6 dominant bits plus 8 recessive bits, the same shape as an active error frame but sent during intermission.
- An **error-passive transmitter** must wait an extra **suspend transmission** period of 8 bits after a frame before sending again.

---

### Arbitration and Identifier Design

#### How Arbitration Works

All nodes that start transmitting at the same time (synchronized by the SOF edge) send their identifiers MSB first while **monitoring the bus**. If a node sends recessive but reads dominant, it has lost, stops transmitting, and becomes a receiver. The winner continues without any corrupted bits.

**Worked example (11-bit identifiers):**

| Node | Identifier | Bits (MSB first) |
| --- | --- | --- |
| A | `0x123` | 0 0 1 0 0 1 0 0 0 1 1 |
| B | `0x124` | 0 0 1 0 0 1 0 0 1 0 0 |
| C | `0x1A0` | 0 0 1 1 0 1 0 0 0 0 0 |
| **Bus (wired-AND)** |  | **0 0 1 0 0 1 0 0 0 1 1** |

- At the 4th identifier bit, node C sends 1 (recessive) but reads 0 (dominant), so **C loses**.
- At the 9th identifier bit, node B sends 1 but reads 0, so **B loses**.
- Node A completes its frame. B and C automatically retry when the bus is idle.

#### Identifier Allocation Guidelines

1. **Lower ID means higher priority.** Assign by urgency and deadline (for example emergency stop, then control setpoints, then feedback, then diagnostics, then bulk or configuration). A deadline-monotonic assignment is a well-known good policy in CAN scheduling. [Inference: optimal assignment can depend on jitter and blocking.]
2. **Each identifier must have exactly one sender** in a message-oriented design. If two nodes send the same ID with different data, they cause bit errors during the data field.
3. **Reserve ranges** per function and document them in a message catalog (a DBC file or equivalent).
4. **Leave gaps** between ranges so new messages can be added without renumbering.
5. Higher-layer protocols may mandate structure (CANopen function codes, J1939 priority/PGN/source address).

#### Acceptance Filtering

Controllers have hardware **acceptance filters** (ID plus mask) so the CPU only sees relevant frames:

$$\text{accept} \iff (\text{ID}_{rx}\ \&\ \text{mask}) = (\text{ID}_{filter}\ \&\ \text{mask})$$

Filters reduce CPU load on busy buses, and the number of filters differs per controller. Software filters (for example SocketCAN `can_filter`) behave similarly at a higher cost.

---

### Error Handling and Fault Confinement

#### Error Detection Mechanisms

| Mechanism | Detected By | Detects |
| --- | --- | --- |
| Bit monitoring | Transmitter | Transmitted bit differs from bus level (outside arbitration and ACK) |
| Bit stuffing check | Receivers | Six consecutive equal bits |
| CRC check | Receivers | Corrupted bits (CRC-15, Hamming distance 6, so up to 5 randomly distributed bit errors are detected) |
| Form check | Receivers | Fixed-format field violated (delimiters, EOF) |
| ACK check | Transmitter | No receiver acknowledged (no dominant ACK slot) |

The combination gives a very low residual (undetected) error rate under typical conditions. [Unverified: quoted residual-error probabilities depend on assumed bit error rates and are model dependent.]

The classical CAN CRC polynomial is $x^{15}+x^{14}+x^{10}+x^{8}+x^{7}+x^{4}+x^{3}+1$ (`0x4599`).

#### Error Counters and States

Each controller maintains a **Transmit Error Counter (TEC)** and **Receive Error Counter (REC)**. In simplified terms:

| Event | Counter change |
| --- | --- |
| Transmitter detects an error while sending | TEC + 8 |
| Receiver detects an error | REC + 1 (some cases + 8) |
| Successful transmission | TEC − 1 (floor at 0) |
| Successful reception | REC − 1 (floor at 0) |

The full rule set in ISO 11898-1 has additional exceptions, so implement counting by relying on the hardware controller rather than reimplementing it.

```mermaid
stateDiagram-v2
    [*] --> ErrorActive
    ErrorActive --> ErrorPassive: TEC or REC above 127
    ErrorPassive --> ErrorActive: TEC and REC at or below 127
    ErrorPassive --> BusOff: TEC above 255
    ErrorActive --> BusOff: TEC above 255
    BusOff --> ErrorActive: recovery after 128 occurrences of 11 recessive bits
    note right of ErrorActive
        Sends active error flags, full participation
    end note
    note right of ErrorPassive
        Sends passive error flags, waits suspend transmission time
    end note
    note right of BusOff
        Node disconnected from the bus, no transmission
    end note
```

- **Error-active:** normal state, sends active error flags that destroy bad frames.
- **Error-passive:** the node has been involved in many errors, so it signals with passive flags and delays its transmissions.
- **Bus-off:** the node stops participating entirely. Recovery requires observing 128 occurrences of 11 consecutive recessive bits, either automatically (controller or driver restart timer) or via software command.

**Robotics design note.** An automatic bus-off restart can silently re-enable a faulty node, and a restart loop can disturb the bus repeatedly. Choose a restart policy deliberately: log every bus-off, rate-limit restarts, escalate to a safe state after repeated events, and do not resume motion automatically without verification.

---

### Timing and Schedulability Analysis

CAN is **non-preemptive** and priority based, so worst-case latency can be analyzed.

#### Bus Utilization

$$U = \sum_i \frac{C_i}{T_i}$$

where $C_i$ is the worst-case transmission time of message $i$ (using $L_{worst}$) and $T_i$ is its period. Systems with event-driven traffic are commonly kept well below full load. [Inference: many designs target utilization around 30 to 50 percent for periodic traffic to retain margin for bursts, retransmissions, and growth. The right figure depends on the analysis results.]

#### Worst-Case Response Time

For message $i$ (messages sorted by identifier, so $hp(i)$ are higher-priority messages and $lp(i)$ lower-priority ones), the queuing delay $w_i$ solves the fixed-point equation:

$$w_i = B_i + \sum_{j \in hp(i)} \left\lceil \frac{w_i + J_j + \tau_{bit}}{T_j} \right\rceil C_j, \qquad B_i = \max_{k \in lp(i)} C_k$$

and the worst-case response time is:

$$R_i = J_i + w_i + C_i$$

where $J$ is queuing jitter, $\tau_{bit}$ is one bit time, and $B_i$ is **blocking** by one already-started lower-priority frame (non-preemption). This simple form is valid when the deadline does not exceed the period. The refined analysis (Davis, Burns, Bril, and Lukkien, 2007) corrects an earlier flaw for cases where the busy period spans multiple instances. [Unverified: confirm applicability conditions in the published analysis for deadlines greater than periods or for controllers with FIFO transmit queues.]

```python
from dataclasses import dataclass
from math import ceil

@dataclass
class Msg:
    can_id: int
    period_us: float
    payload: int
    jitter_us: float = 0.0
    deadline_us: float = None
    ext: bool = False

def frame_bits_worst(payload, ext=False):
    g = 54 if ext else 34
    return g + 8 * payload + 13 + (g + 8 * payload - 1) // 4

def analyze(msgs, bitrate):
    tau = 1e6 / bitrate                         # one bit time in microseconds
    msgs = sorted(msgs, key=lambda m: m.can_id)  # lower ID = higher priority
    C = [frame_bits_worst(m.payload, m.ext) * tau for m in msgs]
    util = sum(c / m.period_us for c, m in zip(C, msgs))
    print(f"worst-case bus utilization: {util * 100:.2f} %")
    for i, m in enumerate(msgs):
        B = max(C[i + 1:], default=0.0)          # blocking by lower priority
        w = B
        while True:
            w_new = B + sum(
                ceil((w + h.jitter_us + tau) / h.period_us) * C[j]
                for j, h in enumerate(msgs[:i])
            )
            if w_new == w:
                break
            w = w_new
            if w + C[i] > 10 * m.period_us:      # diverging, stop iterating
                break
        R = m.jitter_us + w + C[i]
        D = m.deadline_us or m.period_us
        print(f"0x{m.can_id:03X}: R = {R:7.0f} us, deadline = {D:7.0f} us -> "
              f"{'OK' if R <= D else 'MISS'}")

analyze([
    Msg(0x100, 10_000, 8),
    Msg(0x200, 20_000, 8),
    Msg(0x300, 50_000, 8),
], bitrate=500_000)
```

**Output**



```
worst-case bus utilization: 4.59 %
0x100: R =     540 us, deadline =   10000 us -> OK
0x200: R =     810 us, deadline =   10000 us -> OK
```

Wait, the third message must also appear. The complete output is:



```
worst-case bus utilization: 4.59 %
0x100: R =     540 us, deadline =   10000 us -> OK
0x200: R =     810 us, deadline =   20000 us -> OK
0x300: R =     810 us, deadline =   50000 us -> OK
```

(The deadline defaults to each message's own period.) Even the highest-priority message can wait for one in-flight lower-priority frame, so its response time is $B + C = 270 + 270 = 540\ \mu s$.

#### Why This Matters for Robot Joint Buses

Consider a 6-joint arm on a single classical CAN bus at 1 Mbit/s, where each joint receives one 8-byte command frame and sends one 8-byte feedback frame per control cycle. That is 12 frames per cycle:

- Without stuffing: $12 \times 111\ \mu s = 1.33\ \text{ms}$ per cycle.
- With worst-case stuffing: $12 \times 135\ \mu s = 1.62\ \text{ms}$ per cycle.

A 1 kHz control loop would need more than 100 percent of the bus, so it is infeasible. A 500 Hz loop uses roughly 67 to 81 percent, which leaves very little margin. Options include splitting joints across multiple CAN buses, aggregating data, lowering rates for non-critical signals, moving to CAN FD, or choosing a deterministic fieldbus.

---

### CAN FD

#### Motivation and Key Changes

Classical CAN is limited by (1) 8-byte payloads, giving poor payload efficiency, and (2) a single bit rate capped by propagation delay across the whole bus during arbitration. CAN FD addresses both by observing that **arbitration needs the whole bus to agree on each bit, but the data phase has only one transmitter**, so the data phase can be shortened.

| Feature | Classical CAN | CAN FD |
| --- | --- | --- |
| Max payload | 8 bytes | 64 bytes |
| Bit rate | One rate for the whole frame, up to 1 Mbit/s | Nominal rate for arbitration (up to 1 Mbit/s typical), faster data rate (commonly 2 to 5 Mbit/s) |
| Remote frames | Supported | **Not supported** in FD format (RRS bit replaces RTR) |
| CRC | CRC-15 | CRC-17 (up to 16 bytes), CRC-21 (more than 16 bytes) |
| Stuffing in CRC field | Dynamic stuffing continues through CRC | **Fixed stuff bits** in the CRC field plus a stuff-count field (ISO CAN FD) |
| Frame control bits | IDE, r0, DLC | IDE, **FDF (EDL)**, res, **BRS**, **ESI**, DLC |
| Identifier formats | 11 / 29 bits | 11 / 29 bits |
| Compatibility | N/A | Classical frames and FD frames can be mixed on an FD-capable bus |

#### FD Frame Format

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 230" width="900" height="230" font-family="sans-serif" font-size="13">
<title>CAN FD Frame Phases (svg_diagram)</title>
<rect x="0" y="0" width="900" height="230" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">CAN FD Frame Phases (svg_diagram)</text>
<rect x="40" y="70" width="230" height="60" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<rect x="270" y="70" width="430" height="60" fill="#bbf7d0" stroke="#15803d" stroke-width="2" />
<rect x="700" y="70" width="160" height="60" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<g fill="#111111" text-anchor="middle">
<text x="155" y="95">Arbitration phase</text>
<text x="155" y="115" font-size="11">SOF, ID, RRS, IDE, FDF, res, BRS</text>
<text x="485" y="95">Data phase (fast bit rate)</text>
<text x="485" y="115" font-size="11">ESI, DLC, data (up to 64 B), stuff count, CRC</text>
<text x="780" y="95">Tail</text>
<text x="780" y="115" font-size="11">CRC delim, ACK, EOF, IFS</text>
<text x="155" y="160" font-weight="bold">Nominal bit rate</text>
<text x="485" y="160" font-weight="bold">Data bit rate (BRS recessive)</text>
<text x="780" y="160" font-weight="bold">Nominal bit rate</text>
<text x="270" y="190" font-size="11">switch at sample point of BRS</text>
<text x="700" y="190" font-size="11">switch back at sample point of CRC delimiter</text>
</g>
<g stroke="#b45309" stroke-width="2" stroke-dasharray="5,4">
<line x1="270" y1="55" x2="270" y2="175" />
<line x1="700" y1="55" x2="700" y2="175" />
</g>
</svg>

| Field | Description |
| --- | --- |
| SOF, Identifier | Same as classical CAN, sent at the nominal bit rate |
| RRS | Replaces RTR, always dominant in FD frames |
| IDE | Selects 11-bit or 29-bit identifier |
| **FDF** (also called EDL) | Recessive indicates an FD frame (dominant means a classical frame) |
| res | Reserved bit, dominant |
| **BRS** (Bit Rate Switch) | Recessive means the data phase uses the faster rate, dominant keeps the nominal rate |
| **ESI** (Error State Indicator) | Sent by the transmitter: dominant means error-active, recessive means error-passive |
| DLC | 4-bit code mapped to 0 to 64 bytes (table below) |
| Data | 0 to 64 bytes |
| Stuff count | 3-bit Gray-coded count of dynamic stuff bits plus an even parity bit (ISO CAN FD) |
| CRC | 17 or 21 bits |
| CRC delimiter, ACK, EOF, IFS | As in classical CAN, sent at the nominal bit rate |

The bit rate **switches at the sample point of the BRS bit** and **switches back at the sample point of the CRC delimiter**.

#### DLC to Payload Length

| DLC | Data bytes |
| --- | --- |
| 0 to 8 | 0 to 8 (same value) |
| 9 | 12 |
| 10 | 16 |
| 11 | 20 |
| 12 | 24 |
| 13 | 32 |
| 14 | 48 |
| 15 | 64 |

Payloads between the steps must be **padded** to the next valid length. Application protocols typically define a padding value and carry a separate length field when needed.

```python
FD_LENGTHS = (0, 1, 2, 3, 4, 5, 6, 7, 8, 12, 16, 20, 24, 32, 48, 64)

def dlc_to_len(dlc: int) -> int:
    return FD_LENGTHS[dlc]

def len_to_dlc(n: int) -> int:
    """Smallest DLC whose payload length can hold n bytes."""
    for dlc, length in enumerate(FD_LENGTHS):
        if length >= n:
            return dlc
    raise ValueError("payload exceeds 64 bytes")

print(len_to_dlc(10), dlc_to_len(len_to_dlc(10)))   # needs padding to 12 bytes
```

**Output**



```
9 12
```

#### CRC and Stuff Count in ISO CAN FD

- Two CRC polynomials are used: CRC-17 for payloads up to 16 bytes and CRC-21 above 16 bytes. The exact polynomials are given in ISO 11898-1.
- The **stuff count** and **fixed stuff bits** added by ISO CAN FD improve robustness against undetected stuffing errors. The original Bosch CAN FD specification (**non-ISO CAN FD**) lacks them, so **ISO CAN FD and non-ISO CAN FD controllers are not interoperable**. Use ISO-compliant controllers for new designs, and verify compliance when mixing silicon generations.

#### Bit Timing for the Data Phase and Transceiver Delay Compensation

CAN FD uses **two sets of bit-timing parameters**: nominal (arbitration) and data. At higher data rates, a bit can become shorter than the delay through the transmitter, transceiver, and bus, so the transmitter's own received signal arrives noticeably after it sent the bit. **Transceiver Delay Compensation (TDC)** compensates for this:

- The controller measures the delay from TXD edge to RXD edge (**transceiver delay**).
- A **secondary sample point (SSP)** is placed at the measured delay plus a configurable offset:

$$SSP = t_{TDC,measured} + t_{offset}$$

- TDC is typically required above about 1 to 2 Mbit/s data rates. [Unverified: threshold depends on transceiver and topology, so follow your controller manual.]

Practical consequences: more consistent topology is needed at high data rates (short stubs, good termination), and ringing from stubs and connectors is a common limiter. FD-optimized or SIC transceivers help.

#### Mixed Classical and FD Nodes

| Scenario | Result |
| --- | --- |
| All FD-capable nodes, classical and FD frames mixed | Works, FD frames used where needed |
| A **classical-only** controller on a bus that carries FD frames | The classical node sees the FDF bit as a format violation and **raises error frames**, which disrupts the bus |
| FD-tolerant classical controllers (with protocol exception handling) | Ignore FD frames without raising errors, but cannot receive them |
| Non-ISO FD node with ISO FD node | Incompatible, errors on FD frames |

Migration strategies include segmenting classical devices behind a gateway, upgrading controllers in the same step, or running FD only on dedicated segments.

#### Throughput Estimation

A rough frame-time estimator (the data phase runs at the data rate, and the rest at the nominal rate). It is an approximation of the ISO frame structure, so use a protocol analyzer or vendor tool for sign-off.

```python
def classic_bits(payload, ext=False, worst=False):
    g = 54 if ext else 34
    bits = g + 8 * payload + 13
    if worst:
        bits += (g + 8 * payload - 1) // 4
    return bits

def fd_time_us(payload, nom_bps, data_bps, ext=False, worst=False):
    """Approximate CAN FD frame time. Assumes valid FD length, treats the
    CRC delimiter at the nominal rate, and spreads worst-case stuff bits
    across phases. [Inference: approximation only]."""
    crc = 17 if payload <= 16 else 21
    pre = 36 if ext else 17            # bits before ESI, nominal rate (incl. BRS)
    nom = pre + 13                     # plus CRC delim, ACK, ACK delim, EOF, IFS
    fixed = 1 + (4 + crc - 1) // 4     # fixed stuff bits in stuff-count + CRC field
    dat = 1 + 4 + 8 * payload + 4 + crc + fixed
    if worst:
        region = pre + 1 + 4 + 8 * payload
        total_stuff = (region - 1) // 4
        s_nom = (pre - 1) // 4
        nom += s_nom
        dat += total_stuff - s_nom
    return nom / nom_bps * 1e6 + dat / data_bps * 1e6

nb, db = 500_000, 2_000_000
print(f"classic 8 B @500k : best {classic_bits(8)/nb*1e6:.1f} us, worst {classic_bits(8, worst=True)/nb*1e6:.1f} us")
print(f"FD 8 B @500k/2M   : best {fd_time_us(8, nb, db):.1f} us, worst {fd_time_us(8, nb, db, worst=True):.1f} us")
print(f"FD 64 B @500k/2M  : best {fd_time_us(64, nb, db):.1f} us, worst {fd_time_us(64, nb, db, worst=True):.1f} us")
```

**Output**



```
classic 8 B @500k : best 222.0 us, worst 270.0 us
FD 8 B @500k/2M   : best 108.0 us, worst 124.5 us
FD 64 B @500k/2M  : best 334.5 us, worst 407.0 us
```

Transferring 64 bytes with classical CAN needs 8 frames, about $8 \times 222 = 1776\ \mu s$ without stuffing, versus about 335 µs with one FD frame at 500 kbit/s / 2 Mbit/s, roughly a **5x** improvement. Gains are smaller for short payloads because the arbitration-phase overhead stays at the nominal rate.

#### CAN FD Error Behavior

Error detection, error frames, error counters, and bus-off behavior are conceptually the same as in classical CAN. The ESI bit lets receivers see whether a transmitter is error-passive. Higher bit rates in the data phase make the system more sensitive to ringing, ground offsets, and stub reflections, so signal-quality problems that were invisible at 500 kbit/s can appear at 5 Mbit/s.

---

### Higher-Layer Protocols

CAN specifies only identifiers and data bytes. Applications need a higher-layer protocol to define identifier allocation, node states, data types, and diagnostics.

| Protocol | Domain | Key Characteristics |
| --- | --- | --- |
| **CANopen** (CiA 301, profiles such as CiA 402 for drives) | Industrial automation, robotics, medical | Object dictionary, NMT, PDO/SDO, heartbeat, SYNC |
| **CANopen FD** (CiA 1301) | Industrial automation with CAN FD | CANopen extended to FD frames and larger PDOs |
| **SAE J1939** | Heavy vehicles, agricultural and off-road machinery | 29-bit IDs encoding priority, parameter group number (PGN), source address, and address claiming |
| **ISO-TP (ISO 15765-2)** | Diagnostics and bulk transfer (UDS) | Segmentation of messages up to 4095 bytes (larger with extended addressing in newer editions) |
| **DeviceNet** (CIP over CAN) | Factory automation | Connection-based, master/slave and peer messaging |
| **NMEA 2000, ISOBUS** | Marine, agriculture | J1939-derived profiles |
| **Proprietary / DBC-defined** | Robot subsystems | Message catalog with signals, scaling, and cycle times |

#### CANopen Essentials

CANopen divides the 11-bit identifier into a 4-bit **function code** and a 7-bit **node ID** (1 to 127), so function code also encodes priority. The **predefined connection set** assigns default **COB-IDs** (communication object identifiers):

| Object | COB-ID (hex) | Purpose |
| --- | --- | --- |
| NMT | `0x000` | Network management commands (start, stop, reset nodes) |
| SYNC | `0x080` | Synchronization trigger for coordinated sampling and actuation |
| EMCY | `0x080 + node ID` | Emergency messages |
| TIME | `0x100` | Time stamp |
| TPDO1 / RPDO1 | `0x180 + id` / `0x200 + id` | Process data (fast cyclic I/O) |
| TPDO2 / RPDO2 | `0x280 + id` / `0x300 + id` | Process data |
| TPDO3 / RPDO3 | `0x380 + id` / `0x400 + id` | Process data |
| TPDO4 / RPDO4 | `0x480 + id` / `0x500 + id` | Process data |
| SDO (server to client) | `0x580 + id` | Parameter access responses |
| SDO (client to server) | `0x600 + id` | Parameter access requests |
| Heartbeat / boot-up | `0x700 + id` | Node state, liveness supervision |

Core concepts:

- **Object dictionary:** each node exposes parameters addressed by 16-bit index and 8-bit sub-index.
- **PDO** (Process Data Object): small, unconfirmed, real-time messages mapping object-dictionary entries to frame bytes, with configurable triggering (event, cyclic, or on SYNC).
- **SDO** (Service Data Object): confirmed, slower access for configuration, supporting expedited (up to 4 bytes) and segmented or block transfers.
- **NMT states:** Initialization, Pre-operational, Operational, and Stopped. PDOs flow only in Operational.
- **Heartbeat:** nodes publish their state periodically, and a consumer detects failure on timeout.

#### ISO-TP Segmentation

ISO-TP lets applications send messages longer than one frame over CAN.

| Frame type | Purpose |
| --- | --- |
| Single Frame (SF) | Message fits in one frame |
| First Frame (FF) | Starts a segmented message, carries total length |
| Consecutive Frame (CF) | Subsequent segments with sequence numbers |
| Flow Control (FC) | Receiver tells the sender to continue, wait, or abort, and sets block size and minimum separation time |

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: First Frame, total length, first bytes
    R-->>S: Flow Control, clear to send, block size, separation time
    S->>R: Consecutive Frame 1
    S->>R: Consecutive Frame 2
    S->>R: Consecutive Frame n
    R-->>S: Flow Control, continue
    S->>R: Remaining Consecutive Frames
```

Use ISO-TP for diagnostics, firmware download, and configuration, but not for time-critical control data.

---

### Practical Implementation

#### Linux SocketCAN Setup

SocketCAN exposes CAN controllers as network interfaces.

```bash
# Classical CAN at 500 kbit/s
sudo ip link set can0 down
sudo ip link set can0 up type can bitrate 500000 restart-ms 100

# CAN FD: 500 kbit/s nominal, 2 Mbit/s data, with sample points and error reporting
sudo ip link set can0 down
sudo ip link set can0 up type can \
    bitrate 500000 sample-point 0.875 \
    dbitrate 2000000 dsample-point 0.8 \
    fd on berr-reporting on restart-ms 100

# Inspect state, bit timing, error counters, and statistics
ip -details -statistics link show can0

# Virtual interface for development without hardware (FD frames need MTU 72)
sudo modprobe vcan
sudo ip link add dev vcan0 type vcan
sudo ip link set vcan0 mtu 72
sudo ip link set up vcan0
```

**Output** (excerpt, illustrative)



```
can0: <NOARP,UP,LOWER_UP,ECHO> mtu 72 qdisc pfifo_fast state UP
    can <FD> state ERROR-ACTIVE (berr-counter tx 0 rx 0) restart-ms 100
          bitrate 500000 sample-point 0.875
          dbitrate 2000000 dsample-point 0.800
    RX: bytes packets errors dropped missed mcast
    TX: bytes packets errors dropped carrier collsns
```

Driver support for options (`restart-ms`, `berr-reporting`, `tdc` settings, listen-only, one-shot) depends on the controller driver and kernel version.

#### can-utils

```bash
# Capture with timestamps (delta), log to file, replay
candump -td can0
candump -l can0
canplayer -I candump-2026-10-05_120000.log

# Send classical and FD frames (FD syntax uses '##' and a flags nibble: 1 = BRS, 2 = ESI)
cansend can0 123#11223344
cansend can0 123##1AABBCCDDEEFF00112233445566778899

# Generate load, measure bus load, interactive change view
cangen can0 -g 10 -I 100 -L 8
canbusload can0@500000
cansniffer can0

# ISO-TP (kernel module can-isotp required)
isotpsend -s 7e0 -d 7e8 can0
isotprecv -s 7e0 -d 7e8 can0
```

Tool options and kernel module availability differ between distributions, so check each tool's `--help`.

#### Python with python-can

```python
# pip install python-can
# Parameter names changed between versions (older releases used 'bustype' instead of 'interface').
import can

# Hardware acceptance-style filters: accept IDs 0x100 to 0x10F
filters = [{"can_id": 0x100, "can_mask": 0x7F0, "extended": False}]

with can.Bus(interface="socketcan", channel="can0", fd=True,
             can_filters=filters) as bus:

    # Send a CAN FD frame, 12 data bytes with bit-rate switching
    msg = can.Message(
        arbitration_id=0x123,
        data=bytes(range(12)),
        is_extended_id=False,
        is_fd=True,
        bitrate_switch=True,
    )
    bus.send(msg)

    # Receive with timeout
    rx = bus.recv(timeout=1.0)
    if rx is None:
        print("timeout: no frame within 1 s")
    else:
        print(f"id=0x{rx.arbitration_id:X} fd={rx.is_fd} brs={rx.bitrate_switch} "
              f"len={len(rx.data)} data={rx.data.hex(' ')}")
```

**Output** (illustrative, with another node sending ID 0x101)



```
id=0x101 fd=True brs=True len=12 data=00 01 02 03 04 05 06 07 08 09 0a 0b
```

Payload lengths must be valid FD lengths (see the DLC table), otherwise the driver or library rejects or pads the frame.

#### C with SocketCAN (Raw Socket, Classical and FD)

```c
#include <linux/can.h>
#include <linux/can/raw.h>
#include <net/if.h>
#include <string.h>
#include <stdio.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <unistd.h>

int main(void) {
    int s = socket(PF_CAN, SOCK_RAW, CAN_RAW);
    if (s < 0) { perror("socket"); return 1; }

    /* Allow CAN FD frames on this socket */
    int enable_fd = 1;
    setsockopt(s, SOL_CAN_RAW, CAN_RAW_FD_FRAMES, &enable_fd, sizeof enable_fd);

    struct ifreq ifr;
    memset(&ifr, 0, sizeof ifr);
    strncpy(ifr.ifr_name, "can0", IFNAMSIZ - 1);
    if (ioctl(s, SIOCGIFINDEX, &ifr) < 0) { perror("ioctl"); return 1; }

    struct sockaddr_can addr = { .can_family = AF_CAN, .can_ifindex = ifr.ifr_ifindex };
    if (bind(s, (struct sockaddr *)&addr, sizeof addr) < 0) { perror("bind"); return 1; }

    /* Send one FD frame: 12 bytes, bit rate switch on */
    struct canfd_frame tx = { .can_id = 0x123, .len = 12, .flags = CANFD_BRS };
    memset(tx.data, 0xA5, tx.len);
    if (write(s, &tx, CANFD_MTU) != CANFD_MTU) { perror("write"); return 1; }

    /* Receive: the returned size tells classical (CAN_MTU) from FD (CANFD_MTU) */
    struct canfd_frame rx;
    ssize_t n = read(s, &rx, sizeof rx);
    if (n == CAN_MTU)        printf("classical frame, id=0x%X len=%u\n", rx.can_id, rx.len);
    else if (n == CANFD_MTU) printf("FD frame, id=0x%X len=%u flags=0x%X\n", rx.can_id, rx.len, rx.flags);
    else                     perror("read");

    close(s);
    return 0;
}
```

A classical frame is sent with `struct can_frame` and size `CAN_MTU`. Error frames can be received by enabling the matching error mask (`CAN_RAW_ERR_FILTER`).

#### Signal Definitions with DBC and cantools

A **DBC file** describes messages and signals (bit positions, scaling, units), so tools and applications share one definition.

```python
# pip install cantools
import cantools

DBC = '''
VERSION ""

NS_ :

BS_:

BU_: Controller Drive

BO_ 256 JointCmd: 8 Controller
 SG_ Torque : 0|16@1- (0.01,0) [-300|300] "Nm" Drive
 SG_ Enable : 16|1@1+ (1,0) [0|1] "" Drive
'''

db = cantools.database.load_string(DBC, database_format="dbc")
msg = db.get_message_by_name("JointCmd")

data = msg.encode({"Torque": 1.5, "Enable": 1})
print(data)                                  # raw bytes for the CAN payload
print(db.decode_message(msg.frame_id, data)) # decode back to signals
```

**Output**



```
b'\x96\x00\x01\x00\x00\x00\x00\x00'
{'Torque': 1.5, 'Enable': 1}
```

The raw torque value is $1.5 / 0.01 = 150 = \texttt{0x0096}$, stored little-endian in bytes 0 and 1 (`@1` means Intel byte order, `-` means signed). The enable bit is bit 16, which sets byte 2 to `0x01`.

#### ROS 2 Integration Pattern

A common pattern is to keep CAN access in one bridge node and expose decoded signals as ROS 2 topics. The `ros2_socketcan` package provides sender and receiver nodes that bridge SocketCAN to topics carrying `can_msgs/msg/Frame` (typically `from_can_bus` and `to_can_bus`). [Unverified: package, topic, and message definitions vary by distribution and package version, so check the installed package.] The `ros2_canopen` stack provides CANopen device support for ROS 2.

```python
import rclpy
from rclpy.node import Node
from can_msgs.msg import Frame
from std_msgs.msg import Float32
import cantools

class JointCmdDecoder(Node):
    """Decodes a DBC-defined CAN frame from the bridge topic into a ROS 2 topic."""
    def __init__(self, dbc_path: str):
        super().__init__("joint_cmd_decoder")
        self.db = cantools.database.load_file(dbc_path)
        self.msg_def = self.db.get_message_by_name("JointCmd")
        self.pub = self.create_publisher(Float32, "torque_nm", 10)
        self.create_subscription(Frame, "from_can_bus", self.on_frame, 50)

    def on_frame(self, frame: Frame):
        if frame.id != self.msg_def.frame_id:
            return
        try:
            signals = self.msg_def.decode(bytes(frame.data[:frame.dlc]))
        except Exception as exc:   # malformed length or content
            self.get_logger().warn(f"decode failed: {exc}")
            return
        self.pub.publish(Float32(data=float(signals["Torque"])))

def main():
    rclpy.init()
    rclpy.spin(JointCmdDecoder("robot.dbc"))

if __name__ == "__main__":
    main()
```

The `can_msgs/Frame` message models classical frames (up to 8 bytes). FD support requires an FD-capable message type or bridge. Keep time-critical control loops off general-purpose Python nodes where deterministic timing is required.

---

### Architecture Patterns for Robotics

| Pattern | Description | Benefit | Consideration |
| --- | --- | --- | --- |
| Single bus per robot | All modules on one bus | Simple wiring | Bandwidth and fault coupling |
| Bus per limb or subsystem | Separate CAN segments (arm, gripper, mobile base, battery) joined by a gateway or the main controller | Isolates faults, increases aggregate bandwidth | More controllers, gateway latency |
| Redundant buses | Two independent CAN buses for critical devices | Tolerates bus failure | Doubles wiring, needs arbitration of which to trust |
| Gateway to Ethernet / ROS 2 | CAN to higher-level network bridging | Integrates with planning and fleet systems | Rate limiting, translation, time-stamping |
| Periodic plus event-driven mix | Cyclic control frames at fixed rates and event frames for alarms | Predictable load | Analyze worst case with both |
| SYNC-triggered sampling | A SYNC message triggers coordinated sampling and actuation across joints | Time-coherent data | Jitter of SYNC reception |

**Supervision and degradation patterns**

- **Heartbeat and timeout supervision:** each critical node publishes a heartbeat at a defined period and consumers declare it lost after a defined timeout.
- **Alive counters and data integrity checks:** include a small rolling counter and optional CRC in application payloads (for example a 4-bit counter plus 8-bit CRC) to detect frozen senders and corrupted application data that still pass the link-layer CRC. [Inference: this end-to-end protection style is common practice, and the specific profile depends on your safety concept.]
- **Fail-safe actuators:** drives should enforce their own command timeout and enter a safe state when command frames stop arriving, independent of the master.
- **Bus-off policy:** log, rate-limit, and escalate (see the error handling section).
- **Load shedding:** reduce non-critical traffic (diagnostics, logging) when bus load rises, and keep low-priority traffic at high IDs.

**Wiring through moving joints.** Cables across robot joints flex repeatedly. Intermittent errors correlated with pose often indicate conductor or connector fatigue, so use drag-chain cable, strain relief, and connector locking.

---

### Security and Safety

#### Security

CAN has **no sender authentication, no encryption, and no access control**. Any node can transmit any identifier, and any node can read all traffic.

| Threat | Description | Mitigation |
| --- | --- | --- |
| Spoofing / injection | A rogue or compromised node sends valid-looking frames | Physical access control, gateway filtering, message authentication (for example AUTOSAR SecOC with truncated MAC and freshness values) |
| Denial of service | Flooding with highest-priority frames | Gateway rate limiting, bus monitoring, intrusion detection |
| Forced bus-off | Attacker induces errors to push a victim node into bus-off | Monitoring, restart policy, segmentation |
| Eavesdropping | Passive capture of all traffic | Segmentation, physical protection, application-level encryption where needed |
| Diagnostic access abuse | Unauthorized UDS or configuration commands | Authenticated diagnostic sessions, disabling ports in production |

CAN FD's larger payload makes it easier to fit a message authentication code plus freshness value in a frame than classical CAN's 8 bytes does. [Inference: practical adoption depends on the overall system architecture and resource budgets.]

#### Functional Safety

CAN's link layer is not a safety protocol by itself. Safety-related communication over CAN generally uses a **black channel** approach: the safety layer adds sequence counters, time monitoring, identifier checks, and a stronger CRC at the endpoints, regardless of what the underlying bus does. CANopen Safety (EN 50325-5) is an example. [Unverified: certification claims and residual-error rates are protocol and version specific, so consult the specification and your assessor.]

---

### Troubleshooting

#### Systematic Approach

1. **Physical layer first:** power, ground, termination (60 Ω unpowered check), cable continuity, shield, connector condition.
2. **Bit rate and format:** all nodes on the same nominal bit rate, same data bit rate (FD), compatible sample points, ISO versus non-ISO FD.
3. **Bus state:** check error counters and bus-off events.
4. **Traffic analysis:** capture and decode frames, look for duplicate IDs, missing heartbeats, and unusual rates.
5. **Signal quality:** use an oscilloscope with differential probing or a CAN-specific analyzer to inspect dominant and recessive levels, ringing, and bit timing.

#### Symptom Table

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Constant error frames | Bit-rate mismatch, wrong sample point, classical-only node seeing FD frames | Confirm every node's bit timing and FD capability |
| No traffic, nodes bus-off | Missing termination, open or shorted wiring, no other node to acknowledge | Measure 60 Ω unpowered, check ACK by adding a known-good node |
| Bus-off events under load | Noise, bad cable, marginal bit timing, ground offset | Scope the signal, check shield and grounding, reduce bit rate to test |
| Intermittent errors tied to robot motion | Cable fatigue, connector fatigue, EMI from drives | Wiggle test, reroute cables, replace with drag-chain cable |
| Works at 500 kbit/s, fails at higher FD data rates | Stubs, reflections, insufficient TDC, transceiver unsuitable | Shorten stubs, verify TDC and SSP, use FD or SIC transceivers |
| Garbled data in some frames | Two nodes sending the same ID, EMI, wrong byte order or scaling in decoder | Check ID uniqueness, verify DBC byte order |
| Messages delayed or lost on low priority IDs | Bus overloaded by higher-priority traffic, full transmit queue | Compute utilization and response times, use `canbusload` |
| ACK errors on transmit | No other node powered or receiving, wrong bit rate | Confirm at least one other healthy node on the bus |
| Missing heartbeats from one node | Node reset, bus-off, wiring fault | Check node state, error counters, EMCY frames |
| Frames received with wrong timing | Software timestamps and scheduling jitter | Use hardware timestamps where available |
| FD frames not seen | Interface not in FD mode, MTU of 16 instead of 72, socket not FD-enabled | `ip -details link show`, enable `fd on`, set the socket option |

#### Measurement Tips

- Measure with the bus powered and active: recessive about 2.5 V on both lines, dominant about 3.5 V (CAN_H) and 1.5 V (CAN_L). Large offsets suggest grounding or loading problems.
- Look at the differential signal for ringing and slow edges, and observe the sample-point location relative to the data-phase bit edges in CAN FD.
- Use a **protocol analyzer** with CAN FD support when debugging FD, because not every tool decodes bit-rate switching correctly.

---

### Comparison with Related Technologies

| Feature | Classical CAN | CAN FD | CAN XL | RS-485 / Modbus RTU | EtherCAT |
| --- | --- | --- | --- | --- | --- |
| Max payload per frame | 8 B | 64 B | up to 2048 B [Unverified] | up to 252 B | up to about 1486 B per frame (multiple datagrams) |
| Typical bit rate | up to 1 Mbit/s | 1 Mbit/s arbitration, 2 to 5 Mbit/s data (up to 8 with SIC) | around 10 Mbit/s data phase [Unverified] | 9.6 to 115.2 kbit/s typical | 100 Mbit/s |
| Access method | Multi-master, arbitration | Multi-master, arbitration | Multi-master, arbitration | Single master polling | Master with on-the-fly processing |
| Determinism | Bounded by analysis (priority-based) | Bounded by analysis | Bounded by analysis | Low (polled) | Very high |
| Built-in error handling | Strong (CRC, ACK, confinement) | Strong (improved CRC and stuffing) | Strong | CRC-16 per frame, no confinement | CRC plus working counter |
| Typical robotics use | Joint drives, sensors, grippers, BMS | Higher-rate joint buses, sensor aggregation | Emerging high-throughput embedded | Low-rate peripherals | Real-time servo control |

CAN and CAN FD offer a good balance of robustness, cost, and prioritized, analyzable latency for distributed embedded nodes. For tightly synchronized multi-axis servo control at high rates, a deterministic industrial Ethernet is generally chosen.

---

### Design Guidelines and Anti-Patterns

**Guidelines**

1. **Define a message catalog** (DBC or equivalent) with identifiers, cycle times, payload layouts, scaling, owners, and priorities, and keep it under version control.
2. **Assign priorities deliberately:** safety and control traffic at the lowest IDs, diagnostics and bulk transfers at the highest.
3. **Analyze worst-case latency and utilization** at design time, including worst-case stuffing, jitter, and retransmissions, and re-check whenever messages change.
4. **Install correctly:** linear topology, two terminators, short stubs, quality shielded twisted pair, consistent connectors, and isolation where grounds differ.
5. **Match bit timing everywhere:** same bit rate and compatible sample points on all nodes, and verify with a scope or analyzer at the final bit rates.
6. **For CAN FD**, use ISO-compliant controllers and FD-capable transceivers, configure TDC and SSP, and keep topology tight at high data rates.
7. **Supervise liveness** with heartbeats and timeouts, add alive counters and integrity checks to critical payloads, and let actuators enforce their own timeouts.
8. **Plan bus-off behavior** with logging, restart limits, and escalation to a safe state.
9. **Segment** the network (per limb or subsystem) when bandwidth, fault isolation, or security require it.
10. **Add security controls** where the threat model demands them: gateway filtering, rate limiting, authentication of critical messages, and protected diagnostic ports.
11. **Test faults deliberately:** unplug nodes, short the bus, inject noise, and drop a terminator, and confirm the system detects and handles each.

**Anti-Patterns**

- Star or tree wiring with long stubs, or terminators at every node.
- Identical IDs sent by multiple nodes.
- Using identifiers as destination addresses, which conflicts with the message-oriented design.
- Mixing classical-only controllers onto a bus that carries FD frames.
- Mixing ISO and non-ISO CAN FD controllers.
- Running at the maximum bit rate with unvalidated cable and topology.
- Sizing the bus by nominal frame length and ignoring bit stuffing and retransmissions.
- Relying on the ACK bit as proof of delivery to a particular node.
- Automatic, unlimited bus-off restart that re-enables a faulty node without any safety check.
- Putting bulk transfers (firmware, logs) at high priority and starving control traffic.
- Assuming CAN traffic is trustworthy without authentication.
- Treating a software-timestamped Linux capture as a precise latency measurement.

---

**Conclusion**

CAN is a robust, priority-arbitrated, broadcast bus whose combination of differential signaling, non-destructive arbitration, rich error detection, and fault confinement has made it a staple of vehicles, machinery, and robots. Its analyzable timing lets designers bound worst-case latency from identifiers, periods, and frame lengths. CAN FD keeps the same arbitration mechanism and error philosophy while allowing 64-byte payloads and a faster data phase, which raises throughput several-fold for larger messages. It demands careful bit timing, transceiver delay compensation, ISO-compliant silicon, and disciplined topology. Reliable systems pair a correctly terminated physical installation with a well-governed message catalog, quantitative schedulability analysis, supervision and safe-state design, a deliberate bus-off policy, and security controls appropriate to the threat model.

**Related Topics**

- CANopen and CANopen FD object dictionaries, PDO mapping, and device profiles (CiA 402 drives)
- SAE J1939 and J1939-22 (CAN FD) for mobile machinery
- CAN XL (CiA 610-1, ISO 11898-1:2024 [Unverified: confirm edition]) and CAN SIC transceivers
- ISO-TP (ISO 15765-2) and UDS diagnostics (ISO 14229)
- Real-time scheduling theory for CAN (response-time analysis, offsets, and time-triggered CAN)
- AUTOSAR SecOC, E2E protection, and CAN intrusion detection
- EMC, grounding, and surge protection for CAN installations
- SocketCAN internals, hardware timestamping, and PREEMPT_RT latency tuning
- Functional safety communication (CANopen Safety, black channel principle)
- Gateways and bridging between CAN, Ethernet, and ROS 2
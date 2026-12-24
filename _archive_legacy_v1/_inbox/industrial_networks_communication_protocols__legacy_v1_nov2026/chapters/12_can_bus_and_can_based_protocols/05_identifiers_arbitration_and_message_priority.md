## Identifiers, Arbitration, and Message Priority

### Overview

CAN (Controller Area Network) is a multi-master, broadcast serial bus. Any node may start transmitting when the bus is idle, and no node has a fixed address on the wire. Instead, every frame carries an **identifier** (ID) that labels the *content* of the message (for example "engine speed" or "brake pressure"), not a destination node. The same identifier also determines **message priority**. When several nodes start transmitting at the same moment, the bus resolves the contention with **bitwise, non-destructive arbitration**. This mechanism is called CSMA/CD+AMP (Carrier Sense Multiple Access with Collision Detection and Arbitration on Message Priority).

The practical consequences are:

- The numerically **lowest** identifier always wins the bus.
- The winner is not delayed and its frame is not corrupted.
- Losing nodes retry automatically.
- Latency for each message is determined by its ID relative to the other IDs on the network.

**Key Points**

- The identifier is a content label and a priority value at the same time.
- Lower numeric ID means higher priority.
- Arbitration happens bit by bit during the arbitration field, and it is lossless for the winner.
- Identifiers must be unique per transmitting source, or the bus will produce bit errors.
- Arbitration places a physical limit on bus length for a given bit rate.
- Priority is assigned at design time through ID allocation, so ID planning is a real-time scheduling decision.

### Prerequisite Refresher: Dominant and Recessive Levels

CAN transceivers drive the bus to one of two logical states. A **dominant** bit (logical 0) is actively driven by at least one node. A **recessive** bit (logical 1) is the idle state, which occurs when no node drives dominant. The bus therefore behaves as a **wired-AND**: if any node drives dominant, the bus is dominant.

$$b_{bus} = b_1 \land b_2 \land \dots \land b_n$$

Every transmitter also **monitors** (reads back) the bus while sending. Comparing the transmitted bit with the observed bit is the basis of arbitration, and of bit-error detection outside the arbitration field.

### Identifier Fundamentals

#### Identifier Formats

| Property | Base Frame Format (CAN 2.0A) | Extended Frame Format (CAN 2.0B) |
| --- | --- | --- |
| Identifier length | 11 bits | 29 bits (11-bit ID-A + 18-bit ID-B) |
| Number of IDs | 2048 (2032 usable) | $2^{29} = 536{,}870{,}912$ |
| Range | `0x000`–`0x7EF` usable | `0x00000000`–`0x1FFFFFFF` |
| Format selector | IDE bit dominant | IDE bit recessive |
| Substitute bit | none | SRR (recessive) occupies the RTR position of the base format |
| Typical users | CANopen, DeviceNet, OBD-II, most body/powertrain networks | SAE J1939, NMEA 2000, ISOBUS |

Both formats coexist on one bus. A controller that supports 2.0B handles both. A legacy 2.0A-only controller treats extended frames as errors.

#### Rules for Identifiers

1. **Transmission order:** The ID is sent most significant bit (MSB) first. This is what makes numeric comparison equivalent to bitwise arbitration.
2. **Reserved range (base format):** The seven most significant bits must not all be recessive, so `0x7F0`–`0x7FF` are prohibited. This is commonly explained as keeping the pattern distinct from the 7-bit End-of-Frame field.
3. **Uniqueness:** Each ID must be sent by only one node. Two nodes sending the same ID with different data would not lose arbitration against each other, and they would then collide in the data or CRC field, causing bit errors and error frames. Remote-frame requests for the same ID, or identical frames, are the only exceptions in practice.
4. **Receivers filter on the ID:** Since there are no node addresses, each receiver applies acceptance filters (ID + mask) to decide which frames to keep.

#### Arbitration Field Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 270" width="840" height="270" font-family="monospace">
<title>CAN 2.0 Arbitration Field Layout (svg_diagram)</title>
<text x="10" y="30" font-size="14" font-weight="bold" fill="currentColor">CAN 2.0 Arbitration Field Layout (svg_diagram)</text>
<text x="10" y="82" font-size="11" fill="currentColor">Base (11-bit)</text>
<rect x="110" y="60" width="18" height="36" fill="none" stroke="currentColor" />
<text x="119" y="82" font-size="7" text-anchor="middle" fill="currentColor">SOF</text>
<rect x="128" y="60" width="198" height="36" fill="currentColor" fill-opacity="0.1" stroke="currentColor" />
<text x="227" y="82" font-size="11" text-anchor="middle" fill="currentColor">Identifier [10:0] (11 bits)</text>
<rect x="326" y="60" width="18" height="36" fill="none" stroke="currentColor" />
<text x="335" y="82" font-size="7" text-anchor="middle" fill="currentColor">RTR</text>
<rect x="344" y="60" width="18" height="36" fill="none" stroke="currentColor" />
<text x="353" y="82" font-size="7" text-anchor="middle" fill="currentColor">IDE</text>
<rect x="362" y="60" width="18" height="36" fill="none" stroke="currentColor" />
<text x="371" y="82" font-size="7" text-anchor="middle" fill="currentColor">r0</text>
<rect x="380" y="60" width="72" height="36" fill="none" stroke="currentColor" />
<text x="416" y="82" font-size="11" text-anchor="middle" fill="currentColor">DLC (4)</text>
<path d="M128 104 V110 H344 V104" fill="none" stroke="currentColor" />
<text x="236" y="126" font-size="11" text-anchor="middle" fill="currentColor">Arbitration field: ID + RTR (12 bits)</text>
<text x="10" y="162" font-size="11" fill="currentColor">Extended (29-bit)</text>
<rect x="110" y="140" width="18" height="36" fill="none" stroke="currentColor" />
<text x="119" y="162" font-size="7" text-anchor="middle" fill="currentColor">SOF</text>
<rect x="128" y="140" width="198" height="36" fill="currentColor" fill-opacity="0.1" stroke="currentColor" />
<text x="227" y="162" font-size="11" text-anchor="middle" fill="currentColor">ID-A [28:18] (11 bits)</text>
<rect x="326" y="140" width="18" height="36" fill="none" stroke="currentColor" />
<text x="335" y="162" font-size="7" text-anchor="middle" fill="currentColor">SRR</text>
<rect x="344" y="140" width="18" height="36" fill="none" stroke="currentColor" />
<text x="353" y="162" font-size="7" text-anchor="middle" fill="currentColor">IDE</text>
<rect x="362" y="140" width="324" height="36" fill="currentColor" fill-opacity="0.1" stroke="currentColor" />
<text x="524" y="162" font-size="11" text-anchor="middle" fill="currentColor">ID-B [17:0] (18 bits)</text>
<rect x="686" y="140" width="18" height="36" fill="none" stroke="currentColor" />
<text x="695" y="162" font-size="7" text-anchor="middle" fill="currentColor">RTR</text>
<rect x="704" y="140" width="18" height="36" fill="none" stroke="currentColor" />
<text x="713" y="162" font-size="7" text-anchor="middle" fill="currentColor">r1</text>
<rect x="722" y="140" width="18" height="36" fill="none" stroke="currentColor" />
<text x="731" y="162" font-size="7" text-anchor="middle" fill="currentColor">r0</text>
<rect x="740" y="140" width="72" height="36" fill="none" stroke="currentColor" />
<text x="776" y="162" font-size="11" text-anchor="middle" fill="currentColor">DLC (4)</text>
<path d="M128 184 V190 H704 V184" fill="none" stroke="currentColor" />
<text x="416" y="206" font-size="11" text-anchor="middle" fill="currentColor">Arbitration field: ID-A + SRR + IDE + ID-B + RTR (32 bits)</text>
<text x="10" y="238" font-size="11" fill="currentColor">Transmission order is left to right, identifier MSB first.</text>
<text x="10" y="254" font-size="11" fill="currentColor">Same 11 ID bits: the base-format frame always wins against the extended-format frame (SRR and IDE are recessive).</text>
</svg>

### Bitwise Non-Destructive Arbitration

#### Mechanism

1. **Bus idle detection:** A node with a pending frame waits until the bus has been idle for the 3-bit **intermission** (interframe space) that follows every frame. A dominant level sampled at the third intermission bit is also interpreted as a Start of Frame (SOF) by nodes that have a message pending.
2. **Synchronized start:** The SOF is a single dominant bit. All nodes that begin transmitting at this point **hard-synchronize** their bit timing to the SOF falling edge. This synchronization is what makes bit-accurate contention possible, because all contenders send each bit within the same bit time.
3. **Send and monitor:** Each contending node transmits its ID bit by bit, MSB first, and reads the bus at the sample point of each bit.
4. **Decision rule:** If a node sends **recessive** but reads **dominant**, another contender has a lower ID bit at that position. The node has lost arbitration. It stops transmitting immediately, becomes a receiver for the rest of the frame, and requeues its message.
5. **Winner:** The node that sends all arbitration bits without a mismatch wins. The bus contains exactly the winner's bits, so the frame is not corrupted and the winner is not aware a contest took place.
6. **Retry:** Losers retransmit automatically at the next bus-idle opportunity (unless the controller is in single-shot mode).

Arbitration loss is normal operation. It is not an error and does not change the transmit or receive error counters.

```mermaid
flowchart TD
    A[Frame pending in TX buffer] --> B{Bus idle after 3-bit intermission?}
    B -- No --> B
    B -- Yes --> C[Send SOF and hard synchronize]
    C --> D[Send next ID bit and sample bus]
    D --> E{Bus bit equals sent bit?}
    E -- Yes --> F{All arbitration bits sent?}
    F -- No --> D
    F -- Yes --> G[Arbitration won: send control, data, CRC]
    E -- No --> H{Sent recessive and read dominant?}
    H -- Yes --> I[Arbitration lost: switch to receiver]
    H -- No --> J[Bit error: signal error frame]
    I --> K[Receive winning frame and apply acceptance filter]
    K --> L[Requeue own frame]
    L --> B
```

#### Priority Relationship

For frames of the same format, the arbitration winner is the minimum numeric ID.

$$\text{winner} = \arg\min_i \, ID_i$$

This works because at the first bit position where two IDs differ, the lower ID has a 0 (dominant) and the higher ID has a 1 (recessive), and dominant overrides recessive on the bus.

#### Worked Arbitration Example

Three nodes start transmitting simultaneously with 11-bit IDs:

| Node | ID (hex) | ID (binary, bit 10 → bit 0) |
| --- | --- | --- |
| A | `0x123` | `001 0010 0011` |
| B | `0x120` | `001 0010 0000` |
| C | `0x1F0` | `001 1111 0000` |

| ID bit | A | B | C | Bus | Event |
| --- | --- | --- | --- | --- | --- |
| 10 | 0 | 0 | 0 | 0 |  |
| 9 | 0 | 0 | 0 | 0 |  |
| 8 | 1 | 1 | 1 | 1 |  |
| 7 | 0 | 0 | 1 | 0 | C sent recessive, read dominant: C loses |
| 6 | 0 | 0 | – | 0 |  |
| 5 | 1 | 1 | – | 1 |  |
| 4 | 0 | 0 | – | 0 |  |
| 3 | 0 | 0 | – | 0 |  |
| 2 | 0 | 0 | – | 0 |  |
| 1 | 1 | 0 | – | 0 | A sent recessive, read dominant: A loses |
| 0 | – | 0 | – | 0 | B continues alone |

B wins with `0x120`, which is the numerically lowest ID. The bus carried B's bits unchanged, so the frame arrived intact.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="monospace" font-size="12">
<title>Wired-AND Arbitration Timing (svg_diagram)</title>
<text x="10" y="20" font-size="14" font-weight="bold" fill="currentColor">Wired-AND Arbitration Timing: 0x123, 0x120, 0x1F0 (svg_diagram)</text>
<text x="10" y="58" fill="currentColor">Slot</text>
<text x="125" y="58" text-anchor="middle" fill="currentColor">SOF</text>
<text x="175" y="58" text-anchor="middle" fill="currentColor">10</text>
<text x="225" y="58" text-anchor="middle" fill="currentColor">9</text>
<text x="275" y="58" text-anchor="middle" fill="currentColor">8</text>
<text x="325" y="58" text-anchor="middle" fill="currentColor">7</text>
<text x="375" y="58" text-anchor="middle" fill="currentColor">6</text>
<text x="425" y="58" text-anchor="middle" fill="currentColor">5</text>
<text x="475" y="58" text-anchor="middle" fill="currentColor">4</text>
<text x="525" y="58" text-anchor="middle" fill="currentColor">3</text>
<text x="575" y="58" text-anchor="middle" fill="currentColor">2</text>
<text x="625" y="58" text-anchor="middle" fill="currentColor">1</text>
<text x="675" y="58" text-anchor="middle" fill="currentColor">0</text>
<path d="M100 65 V290 M150 65 V290 M200 65 V290 M250 65 V290 M300 65 V290 M350 65 V290 M400 65 V290 M450 65 V290 M500 65 V290 M550 65 V290 M600 65 V290 M650 65 V290 M700 65 V290" fill="none" stroke="currentColor" stroke-opacity="0.2" />
<text x="10" y="94" fill="currentColor">Node A 0x123</text>
<text x="10" y="149" fill="currentColor">Node B 0x120</text>
<text x="10" y="204" fill="currentColor">Node C 0x1F0</text>
<text x="10" y="269" fill="currentColor">Bus (AND)</text>
<path d="M100 105 H250 V75 H300 V105 H400 V75 H450 V105 H600 V75 H700" fill="none" stroke="currentColor" stroke-width="2.5" />
<path d="M100 160 H250 V130 H300 V160 H400 V130 H450 V160 H700" fill="none" stroke="currentColor" stroke-width="2.5" />
<path d="M100 215 H250 V185 H700" fill="none" stroke="currentColor" stroke-width="2.5" />
<path d="M100 280 H250 V250 H300 V280 H400 V250 H450 V280 H700" fill="none" stroke="currentColor" stroke-width="3" />
<text x="500" y="178" font-size="11" font-style="italic" fill="currentColor">C is passive (receiver)</text>
<path d="M325 65 V290 M625 65 V290" fill="none" stroke="#e5534b" stroke-width="1.5" stroke-dasharray="4 3" />
<text x="325" y="308" font-size="11" text-anchor="middle" fill="#e5534b">C loses: sends 1, reads 0</text>
<text x="625" y="308" font-size="11" text-anchor="middle" fill="#e5534b">A loses: sends 1, reads 0</text>
<text x="10" y="332" font-size="11" fill="currentColor">High = recessive (1), low = dominant (0). Bus level = AND of all driven levels.</text>
<text x="10" y="348" font-size="11" fill="currentColor">After both losers drop out, B's ID bits appear on the bus unchanged and B continues.</text>
</svg>

#### Python Simulation of Arbitration

**Example**

```python
def arbitrate(nodes, width=11):
    """Simulate wired-AND bitwise arbitration. nodes: {name: can_id}."""
    contenders = dict(nodes)
    log = []
    for pos in range(width):
        bit = width - 1 - pos
        sent = {n: (i >> bit) & 1 for n, i in contenders.items()}
        bus = min(sent.values())  # dominant (0) overrides recessive (1)
        losers = [n for n, b in sent.items() if b == 1 and bus == 0]
        log.append((bit, sent, bus, losers))
        for n in losers:
            del contenders[n]
    return contenders, log


nodes = {"A": 0x123, "B": 0x120, "C": 0x1F0}
winner, log = arbitrate(nodes)

print("bit  A  B  C  bus  event")
for bit, sent, bus, losers in log:
    cells = "  ".join(str(sent.get(n, "-")) for n in "ABC")
    event = ", ".join(f"{n} loses arbitration" for n in losers)
    print(f"{bit:>3}  {cells}  {bus:>3}  {event}".rstrip())

w = next(iter(winner))
print(f"Winner: {w} (ID 0x{nodes[w]:03X})")
```

**Output**

```text
bit  A  B  C  bus  event
 10  0  0  0    0
  9  0  0  0    0
  8  1  1  1    1
  7  0  0  1    0  C loses arbitration
  6  0  0  -    0
  5  1  1  -    1
  4  0  0  -    0
  3  0  0  -    0
  2  0  0  -    0
  1  1  0  -    0  A loses arbitration
  0  -  0  -    0
Winner: B (ID 0x120)
```

Calling `arbitrate(nodes, width=29)` models extended identifiers.

### Priority Rules for Special Cases

Arbitration continues past the identifier bits into the control bits that follow them, so frames with identical identifiers can still be ordered.

| Contending frames | Deciding bits | Winner |
| --- | --- | --- |
| Base data frame vs base remote frame, same ID | RTR (data = dominant, remote = recessive) | Data frame |
| Base frame vs extended frame, same 11 leading ID bits | RTR vs SRR; if the base frame is a remote frame, IDE decides | Base frame |
| Two extended frames, same ID-A | ID-B bits | Lower ID-B |
| Classical CAN data frame vs CAN FD frame, same ID and format | r0 (dominant) vs FDF (recessive) | Classical frame |
| Classical remote frame vs CAN FD frame, same ID | RTR (recessive) vs RRS (dominant) | CAN FD frame |

A base-format frame can be treated as a 29-bit priority value of $ID \ll 18$, with ties resolved in favor of the base frame. Sharing an ID across formats is an anti-pattern, and the table is a worst-case reference for gateways and mixed networks.

CAN FD frames arbitrate at the **nominal** (slower) bit rate. The controller switches to the faster data bit rate only after the arbitration phase, when the BRS (Bit Rate Switch) bit is recessive. CAN FD removes remote frames. CAN XL, specified by CiA 610-1 and standardized in ISO 11898-1, separates the 11-bit priority identifier from a distinct acceptance field, so priority and content addressing are decoupled. Implementation details vary by version and controller.

### Timing Constraints of Arbitration

For arbitration to work, a transmitter must read back the correct bus level at its sample point. This requires the signal to propagate to the farthest node and back within the bit time, so bus length is limited by bit rate:

$$t_{PROP\_SEG} \ge 2\,(t_{bus} + t_{drv} + t_{cmp})$$

Here $t_{bus}$ is the one-way bus propagation delay (roughly 5 ns/m for typical twisted pair), and $t_{drv}$ and $t_{cmp}$ are the output driver and input comparator delays (transceiver and controller).

$$L_{max} \approx \frac{t_{PROP\_SEG}/2 - t_{drv} - t_{cmp}}{t_{pd}}$$

For example, if $t_{PROP\_SEG} = 1000$ ns, $t_{drv}+t_{cmp} = 250$ ns, and $t_{pd} = 5$ ns/m, then $L_{max} \approx (500 - 250)/5 = 50$ m (illustrative values only).

Commonly cited guideline lengths for classical CAN (for example, in CANopen CiA 301):

| Bit rate | Typical maximum bus length |
| --- | --- |
| 1 Mbit/s | 25 m |
| 800 kbit/s | 50 m |
| 500 kbit/s | 100 m |
| 250 kbit/s | 250 m |
| 125 kbit/s | 500 m |
| 50 kbit/s | 1000 m |
| 20 kbit/s | 2500 m |
| 10 kbit/s | 5000 m |

Actual limits vary with transceiver delay, cable quality, topology (stub lengths), and bit timing configuration. In CAN FD the data phase has no arbitration, so it can run faster than the arbitration phase and uses transmitter delay compensation (TDC) to sample correctly.

### Interaction with Bit Stuffing

CAN inserts a complement **stuff bit** after five consecutive bits of the same polarity, from SOF through the CRC sequence. Stuffing interacts with arbitration in two ways:

- **Consistency:** All nodes still contending have transmitted and observed the same bit sequence, so they insert identical stuff bits. Stuffing therefore never causes a false arbitration result.
- **Timing:** Priority compares the unstuffed ID value, but the physical frame length includes stuff bits. This affects latency calculations.

### Worst-Case Latency and Schedulability

Because arbitration is non-preemptive, a high-priority message that becomes ready just after a lower-priority frame begins must wait for that frame to finish. This is called **blocking**. The worst-case transmission time of a frame with $s_m$ payload bytes, including the 3-bit interframe space and worst-case stuffing, is:

$$C_m = \left(g + 8 s_m + 13 + \left\lfloor \frac{g + 8 s_m - 1}{4} \right\rfloor\right)\tau_{bit}$$

where $g = 34$ for base frames and $g = 54$ for extended frames. An 8-byte base frame is 135 bit times, and an 8-byte extended frame is 160 bit times.

The response-time analysis from Tindell, Burns, and Wellings, as revised by Davis, Burns, Bril, and Lukkien, uses:

$$B_m = \max_{k \in lp(m)} C_k$$



$$w_m = B_m + \sum_{k \in hp(m)} \left\lceil \frac{w_m + J_k + \tau_{bit}}{T_k} \right\rceil C_k$$



$$R_m = J_m + w_m + C_m$$

Here $hp(m)$ and $lp(m)$ are the sets of higher- and lower-priority messages, $T_k$ is the period (or minimum inter-arrival time), $J_k$ is the queuing jitter, $w_m$ is the queuing delay, and $R_m$ is the worst-case response time. The equation for $w_m$ is solved by fixed-point iteration starting from $w_m^{(0)} = B_m$. Bus utilization is $U = \sum_i C_i / T_i$.

This single-instance form assumes deadline $\le$ period and a busy period shorter than the period. The general analysis iterates over multiple instances. It also assumes ideal priority-ordered transmit queues and no errors. Error recovery adds up to 31 bit times of error-frame overhead plus a retransmission per error.

**Example**

Four periodic messages at 500 kbit/s (bit time 2 µs), deadlines equal to periods, zero jitter:

```python
import math

TAU_US = 2.0  # one bit time at 500 kbit/s, in microseconds


def frame_bits(payload, extended=False):
    g = 54 if extended else 34
    return g + 8 * payload + 13 + (g + 8 * payload - 1) // 4


raw = [
    # name, CAN ID, payload bytes, period in bits
    ("Engine_Ctrl", 0x100, 8, 5000),    # 10 ms
    ("Brake_Status", 0x200, 2, 10000),  # 20 ms
    ("Body_Status", 0x300, 6, 25000),   # 50 ms
    ("Diag_Log", 0x400, 4, 50000),      # 100 ms
]

msgs = sorted(
    ({"name": n, "id": i, "c": frame_bits(p), "t": t} for n, i, p, t in raw),
    key=lambda m: m["id"],
)

for idx, m in enumerate(msgs):
    hp, lp = msgs[:idx], msgs[idx + 1:]
    b = max((x["c"] for x in lp), default=0)
    w = b
    while True:
        w_next = b + sum(math.ceil((w + 1) / k["t"]) * k["c"] for k in hp)
        if w_next == w or w_next + m["c"] > m["t"]:
            w = w_next
            break
        w = w_next
    r = (w + m["c"]) * TAU_US
    d = m["t"] * TAU_US
    status = "OK" if r <= d else "MISS"
    print(f"{m['name']} | 0x{m['id']:03X} | C={m['c']} | B={b} | w={w} | "
          f"R={r:.1f} us | D={d:.1f} us | {status}")

u = sum(m["c"] / m["t"] for m in msgs)
print(f"Bus utilization: {u * 100:.2f} %")
```

**Output**

```text
Engine_Ctrl | 0x100 | C=135 | B=115 | w=115 | R=500.0 us | D=10000.0 us | OK
Brake_Status | 0x200 | C=75 | B=115 | w=250 | R=650.0 us | D=20000.0 us | OK
Body_Status | 0x300 | C=115 | B=95 | w=305 | R=840.0 us | D=50000.0 us | OK
Diag_Log | 0x400 | C=95 | B=0 | w=325 | R=840.0 us | D=100000.0 us | OK
Bus utilization: 4.10 %
```

Even the highest-priority message has a worst-case response of 500 µs rather than its bare 270 µs frame time, because of the 115-bit blocking by a lower-priority frame already on the wire. The two lowest-priority messages have the same worst-case response because both complete at the end of the same worst-case busy period.

### Identifier Allocation Strategies

Since the ID is the priority, ID assignment is the main real-time design lever in CAN.

1. **Deadline-monotonic assignment:** Give shorter relative deadlines lower IDs. This is the standard fixed-priority approach and is optimal for the non-preemptive case only under restricted assumptions, so verify with response-time analysis.
2. **Criticality bands:** Reserve ranges for network management and safety messages, then control loops, then status, then diagnostics and bulk data.
3. **Leave gaps:** Spacing IDs (for example in steps of 8 or 16) allows later messages to be inserted without renumbering.
4. **Embed the source:** Including a node or source identifier in the low bits guarantees uniqueness and gives deterministic tie-breaking between nodes sending the same message type.
5. **Avoid remote frames:** They create ID and response ambiguity and are absent in CAN FD.

#### CANopen COB-IDs (Base Format)

CANopen uses a 4-bit function code in the upper bits and a 7-bit node-ID in the lower bits, so function type determines priority, then node number.

| Object | Default COB-ID |
| --- | --- |
| NMT (network management) | `0x000` |
| SYNC | `0x080` |
| Emergency (EMCY) | `0x080` + node-ID |
| Time stamp | `0x100` |
| TPDO1 / RPDO1 | `0x180` / `0x200` + node-ID |
| TPDO2 / RPDO2 | `0x280` / `0x300` + node-ID |
| TPDO3 / RPDO3 | `0x380` / `0x400` + node-ID |
| TPDO4 / RPDO4 | `0x480` / `0x500` + node-ID |
| SDO response / request | `0x580` / `0x600` + node-ID |
| Heartbeat / node guarding | `0x700` + node-ID |

A heartbeat from node 5 (`0x705`) contending with a TPDO1 from node 1 (`0x181`) loses to the TPDO1.

#### SAE J1939 (Extended Format)

J1939 places a 3-bit priority in the most significant bits of the 29-bit ID, so it dominates arbitration regardless of the rest of the ID.

| Bits | Field | Width |
| --- | --- | --- |
| 28–26 | Priority (0 = highest) | 3 |
| 25 | Reserved / Extended Data Page | 1 |
| 24 | Data Page | 1 |
| 23–16 | PDU Format (PF) | 8 |
| 15–8 | PDU Specific (PS: destination address or group extension) | 8 |
| 7–0 | Source Address (SA) | 8 |

Examples:

- Engine Controller EEC1 (PGN `0xF004`), priority 3, source address `0x00`: ID = `0x0CF00400`.
- Address Claimed (PGN `0xEE00`), priority 6, destination `0xFF`, source `0x80`: ID = `0x18EEFF80`.
- The same PGN and source address at priority 3 (`0x0CF00400`) beats priority 6 (`0x18F00400`), because the priority bits come first.

J1939 also uses arbitration for address claiming. When two nodes claim the same source address, the node whose 64-bit NAME is numerically lower keeps the address.

#### Other Conventions

- **ISO 15765-4 (OBD-II on 11-bit CAN):** `0x7DF` is the functional (broadcast) request, `0x7E0`–`0x7E7` are physical requests to specific ECUs, and `0x7E8`–`0x7EF` are the responses. These are deliberately near the bottom of the priority range, so diagnostics yield to control traffic.
- **DeviceNet:** The 11-bit ID encodes a message group. Group 1 (`0x000`–`0x3FF`) has the highest priority, then Group 2 (`0x400`–`0x5FF`), Group 3 (`0x600`–`0x7BF`), and Group 4 (`0x7C0`–`0x7EF`). Within a group, message ID and MAC ID refine the order.

### Acceptance Filtering

Receivers use the identifier to decide whether to keep a frame. A typical mask filter accepts a frame when:

$$\text{accept} \iff (ID_{rx} \oplus F) \land M = 0$$

where $F$ is the filter value and $M$ is the mask (1-bits are compared, 0-bits are "don't care").

**Example**

A filter $F = \texttt{0x180}$ with mask $M = \texttt{0x780}$ compares only the upper four bits of the ID, so it accepts `0x180`–`0x1FF`. In CANopen terms, that is every TPDO1 from any node.

```c
#include <linux/can.h>
#include <linux/can/raw.h>
#include <sys/socket.h>

struct can_filter rfilter[1];
rfilter[0].can_id   = 0x180;
rfilter[0].can_mask = 0x780;   /* accept if (rx_id & mask) == (can_id & mask) */
setsockopt(sock, SOL_CAN_RAW, CAN_RAW_FILTER, &rfilter, sizeof(rfilter));
```

### Controller-Level Considerations

- **Internal arbitration among transmit mailboxes:** When several frames are queued in one controller, the controller selects which to offer to the bus. Many controllers allow either ID order or request (FIFO) order. For example, the STM32 bxCAN has a TXFP bit for this. If the controller uses FIFO order, a low-priority frame can block a high-priority frame inside the node, which is **priority inversion** that the bus arbitration cannot fix.
- **Software queues:** Operating-system and driver queues (for example, a Linux network queue discipline in front of a SocketCAN driver) can also reorder or delay frames. Verify behavior with the specific driver and queue configuration.
- **Transmit abort and single-shot mode:** Some controllers can abort a pending frame so a newly queued higher-priority frame can take its place. Single-shot mode disables automatic retransmission after arbitration loss or errors.
- **Error-passive suspend:** A node in the error-passive state must wait an additional 8 recessive bits ("suspend transmission") after sending a frame. This lowers its effective priority against other nodes that are waiting.
- **Behavior varies by silicon vendor.** Consult the controller datasheet and reference manual for mailbox priority rules, abort semantics, and retransmission settings.

### Practical Tools with Linux SocketCAN

**Example**

```bash
# Bring up a physical interface at 500 kbit/s
sudo ip link set can0 up type can bitrate 500000

# Virtual bus for testing (does not model physical arbitration)
sudo modprobe vcan
sudo ip link add dev vcan0 type vcan
sudo ip link set up vcan0

# Send a base-format frame (ID 0x123) and an extended-format frame (ID 0x18EEFF80)
cansend can0 123#DEADBEEF
cansend can0 18EEFF80#0102030405060708

# Monitor only IDs matching 0x180/0x780 (TPDO1 range)
candump can0,180:780

# Measure bus load
canbusload can0@500000
```

Use a real transceiver and bus when observing arbitration behavior, because `vcan` delivers frames in software order and does not reproduce wired-AND contention. In `cansend`, an ID written with eight hex digits is sent as extended format, and three digits are sent as base format.

### Failure Modes and Pitfalls

| Problem | Cause | Mitigation |
| --- | --- | --- |
| Duplicate IDs from two nodes | Poor ID planning, copy-pasted configurations | Maintain a central ID database (for example, DBC or EDS files) and verify uniqueness automatically |
| Starvation of low-priority messages | A high-priority node ("babbling idiot") floods the bus | Rate limiting, bus guardians, bus-load monitoring, watchdogs |
| Priority inversion inside a node | FIFO transmit queues, driver queues | Configure ID-ordered mailboxes, keep queues short |
| Unexpected latency spikes | Blocking by 135-bit frames, error retransmissions | Include blocking and error terms in the response-time analysis |
| Bus too long for bit rate | Violated propagation constraint | Reduce the bit rate or length, check transceiver delay |
| Filters accept too much or too little | Wrong mask logic | Test filters against the full ID plan |
| Mixed 11-bit and 29-bit IDs on one bus | Ambiguous priority between formats | Keep an explicit priority mapping, avoid shared base IDs across formats |

Many OEM guidelines cap sustained bus load somewhere between roughly 30% and 70% depending on the network type. This is a rule of thumb that varies by organization [Inference].

### Best Practices

- Treat ID allocation as a scheduling decision and document it in a single authoritative database.
- Assign shorter-deadline and more safety-critical messages lower IDs, then verify with response-time analysis.
- Include blocking (largest lower-priority frame), jitter, and error overhead in latency budgets.
- Keep diagnostics and bulk transfer at the lowest priorities.
- Use acceptance filters aligned with ID bands to reduce CPU load.
- Configure transmit buffers so that the controller selects by ID, not by arrival order.
- Match bit rate and bus length to the propagation constraint, and use CAN FD bit-rate switching only for the data phase.
- Keep spare ID ranges for future messages.

**Conclusion**

In CAN, the identifier does double duty: it names the content of a message and fixes its priority. Arbitration is a lossless, bit-by-bit contest on a wired-AND bus in which the lowest ID wins and the losers back off and retry. This yields deterministic access for the highest-priority traffic, but it also means latency for every message depends on ID assignment, frame length (including stuff bits), non-preemptive blocking, and bus load. The same mechanism limits bus length for a given bit rate, so priority design and physical design must be considered together.

**Related Topics**

- CAN frame types: data, remote, error, and overload frames
- Bit timing, synchronization, and sample point configuration
- Error detection, fault confinement, and error counters (TEC and REC)
- CAN FD arbitration phase, data phase, and transmitter delay compensation
- CAN XL priority ID and acceptance field
- CANopen communication objects and COB-ID assignment
- SAE J1939 PGNs, address claiming, and transport protocols
- ISO 15765-2 (ISO-TP) transport layer and UDS diagnostics addressing
- Time-Triggered CAN (TTCAN) and arbitrating versus exclusive windows
- Response-time analysis tools and bus-load measurement
- Gateway design and ID remapping between CAN segments
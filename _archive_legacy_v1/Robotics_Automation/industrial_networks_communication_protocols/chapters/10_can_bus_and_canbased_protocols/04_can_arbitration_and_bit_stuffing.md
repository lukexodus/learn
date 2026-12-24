## CAN Arbitration and Bit Stuffing


### Overview

Controller Area Network (CAN) is a multi-master, message-oriented serial bus defined by ISO 11898. Two mechanisms are central to how it works reliably on a shared two-wire medium:

- **Arbitration**: a non-destructive, bitwise contention-resolution process that lets multiple nodes start transmitting simultaneously while guaranteeing that the highest-priority message wins without corruption or loss of bandwidth.
- **Bit stuffing**: a line-coding rule that inserts complementary bits into the transmitted stream to guarantee enough signal edges for receiver resynchronization and to support error detection.

Both depend on the physical-layer property that the bus has a **dominant** state (logical 0) and a **recessive** state (logical 1).

**Key Points**

- Dominant (0) always overwrites recessive (1) on the bus (wired-AND behavior).
- Arbitration is performed on the identifier field (and related bits) at the start of the frame.
- The lowest numerical identifier has the highest priority.
- Bit stuffing inserts one bit of opposite polarity after five consecutive identical bits.
- Stuffing applies from Start of Frame (SOF) through the CRC sequence, but not to the CRC delimiter, ACK field, EOF, or intermission.

---

### Physical-Layer Foundation: Dominant and Recessive Bits

On a high-speed CAN (ISO 11898-2) transceiver, the differential voltage between CAN_H and CAN_L represents the bit state.

| Bus State | Logical Value | CAN_H (typical) | CAN_L (typical) | Differential ($V_{diff}$) |
| --- | --- | --- | --- | --- |
| Recessive | 1 | ~2.5 V | ~2.5 V | ~0 V |
| Dominant | 0 | ~3.5 V | ~1.5 V | ~2 V |

If any node drives dominant, the bus is dominant regardless of what other nodes drive. This is equivalent to a logical AND of all transmitted bits:

$$\text{Bus} = \text{Node}_1 \land \text{Node}_2 \land \dots \land \text{Node}_n$$

This wired-AND property is what makes non-destructive arbitration possible: a node sending recessive can detect that another node is sending dominant simply by reading back the bus.

---

### CAN Frame Context

Arbitration operates on the leading fields of a data frame. A refresher of the relevant layout follows.

**Classical CAN Base Frame (11-bit identifier)**

| Field | Length (bits) | Notes |
| --- | --- | --- |
| SOF | 1 | Dominant; hard synchronization edge |
| Identifier | 11 | Priority and message identity |
| RTR | 1 | Dominant = data frame, recessive = remote frame |
| IDE | 1 | Dominant = base frame, recessive = extended |
| r0 (reserved) | 1 | Dominant |
| DLC | 4 | Data length code |
| Data | 0–64 | 0–8 bytes |
| CRC sequence | 15 | Calculated over SOF through Data |
| CRC delimiter | 1 | Recessive, not stuffed |
| ACK slot | 1 | Transmitter sends recessive; receivers overwrite with dominant |
| ACK delimiter | 1 | Recessive |
| EOF | 7 | Recessive, not stuffed |
| Intermission | 3 | Recessive |

**Extended Frame (29-bit identifier)** replaces the single RTR position with SRR (Substitute Remote Request, recessive) and IDE (recessive), followed by an 18-bit identifier extension and then the true RTR bit.

---

### Arbitration

#### Principle

Any node may begin transmitting when it detects the bus idle (after the intermission period). If two or more nodes begin simultaneously, all send SOF together and then continue sending their identifiers bit by bit, MSB first. Each transmitter monitors the bus while it transmits:

1. If a node sends a **recessive** bit but reads **dominant**, it has lost arbitration.
2. A node that loses arbitration immediately stops transmitting and becomes a receiver of the winning frame.
3. It automatically retries when the bus becomes idle again.
4. The winning node never notices the contention; its frame continues intact and no bandwidth is wasted.

This scheme is often described as **CSMA/CR** (Carrier Sense Multiple Access with Collision Resolution), in contrast to Ethernet's CSMA/CD (Collision Detection), where colliding frames are destroyed.

#### Priority Rule

Because dominant (0) beats recessive (1) and the identifier is sent MSB first, the identifier with the smaller numeric value has higher priority.

$$\text{Priority}(ID_A) > \text{Priority}(ID_B) \iff ID_A < ID_B$$

**Example: Three-Node Arbitration**

Three nodes start transmitting simultaneously with these 11-bit identifiers:

| Node | Identifier (hex) | Identifier (binary) |
| --- | --- | --- |
| A | 0x2A5 | 010 1010 0101 |
| B | 0x2A1 | 010 1010 0001 |
| C | 0x3F0 | 011 1111 0000 |

Bit-by-bit evaluation (bit 10 is the MSB):

| Bit position | A sends | B sends | C sends | Bus | Result |
| --- | --- | --- | --- | --- | --- |
| 10 | 0 | 0 | 0 | 0 | All continue |
| 9 | 1 | 1 | 1 | 1 | All continue |
| 8 | 0 | 0 | 1 | 0 | C sent 1, read 0: **C loses** |
| 7 | 1 | 1 | – | 1 | A, B continue |
| 6 | 0 | 0 | – | 0 | A, B continue |
| 5 | 1 | 1 | – | 1 | A, B continue |
| 4 | 0 | 0 | – | 0 | A, B continue |
| 3 | 0 | 0 | – | 0 | A, B continue |
| 2 | 1 | 0 | – | 0 | A sent 1, read 0: **A loses** |
| 1, 0 | – | 0, 1 | – | 0, 1 | B continues alone |

**Output**: Node B (0x2A1, the lowest ID) wins and completes its frame. Nodes A and C receive B's frame and retry afterward; A then wins the next contention against C.

#### Sequence Diagram

```mermaid
sequenceDiagram
    participant A as Node A (0x2A5)
    participant B as Node B (0x2A1)
    participant C as Node C (0x3F0)
    participant Bus
    A->>Bus: SOF + ID bits (simultaneous)
    B->>Bus: SOF + ID bits (simultaneous)
    C->>Bus: SOF + ID bits (simultaneous)
    Note over C,Bus: Bit 8: C sends 1, reads 0
    C--xBus: Loses arbitration, becomes receiver
    Note over A,Bus: Bit 2: A sends 1, reads 0
    A--xBus: Loses arbitration, becomes receiver
    B->>Bus: Continues RTR, IDE, DLC, Data, CRC
    Bus-->>A: Receives B's frame
    Bus-->>C: Receives B's frame
    Note over A,C: Both retry after intermission
```

#### Arbitration Across Frame Types

Arbitration extends beyond the identifier into the control bits that follow it.

**Data frame vs. remote frame with the same ID (base format)**

- The RTR bit follows the identifier. A data frame sends RTR = dominant (0); a remote frame sends RTR = recessive (1).
- With identical IDs, the data frame wins. This is by design: a remote request for a given ID loses to the actual data for that ID.

**Base frame vs. extended frame with the same first 11 ID bits**

- In a base frame, the bit after the identifier is RTR; in an extended frame it is SRR (recessive), followed by IDE (recessive).
- Following the 11-bit identifier, the base frame's IDE bit is dominant, while the extended frame's IDE is recessive.
- A base-format frame therefore wins over an extended-format frame that shares the same 11 most significant identifier bits, because the base frame's RTR/IDE is dominant (for a data frame) at the position where the extended frame's SRR/IDE is recessive.

**Example: Base vs. extended**

| Frame | ID bits sent | Next bits (RTR/SRR, IDE) |
| --- | --- | --- |
| Base data frame, ID = 0x100 | 0x100 (11 bits) | RTR = 0, IDE = 0 |
| Extended frame, base part = 0x100 | 0x100 (11 bits) | SRR = 1, IDE = 1 |

At the RTR/SRR position, the base frame sends dominant and the extended frame sends recessive, so the extended frame loses.

#### Rules That Arbitration Imposes on System Design

1. **Unique identifiers per transmitter**: two nodes must never transmit different frames with the identical identifier and control field, because both would pass arbitration and then collide in the data field, producing bit errors.
2. **Identifier equals priority**: message priorities must be assigned at design time through ID allocation. Identifiers are not addresses; they label message content (in most higher-layer protocols).
3. **Arbitration works only within a bit time**: all nodes must be synchronized so that the bus value at the sample point reflects contributions from every node. This limits maximum bus length for a given bit rate.

#### Bus Length and Bit Rate Constraint

Because a transmitter must see a remote node's dominant bit within the same bit time, the round trip signal propagation delay must fit within the propagation segment of the bit time.

$$t_{prop\_seg} \geq 2\,(t_{bus} + t_{transceiver} + t_{node})$$

where $t_{bus}$ is the propagation delay along the cable (about 5 ns/m is a typical figure), $t_{transceiver}$ is the transceiver loop delay, and $t_{node}$ is the controller's internal delay. This is why classical CAN at 1 Mbit/s is typically limited to about 40 m, while 125 kbit/s can reach on the order of 500 m (values vary with cable, transceiver, and topology).

Note that CAN FD (Flexible Data-rate) relaxes this only in its data phase: arbitration still occurs at the slower nominal bit rate, and the faster data-phase rate begins after the BRS bit.

#### Worst-Case Latency and Priority Inversion

Because arbitration is non-preemptive (a frame in progress is never interrupted), a high-priority message can be delayed by:

- **Blocking**: at most one lower-priority frame that already started transmitting.
- **Interference**: higher-priority frames that queue up ahead of it.

A commonly used schedulability formulation for the worst-case response time $R_m$ of message $m$ is:

$$R_m = J_m + w_m + C_m$$



$$w_m = B_m + \sum_{k \in hp(m)} \left\lceil \frac{w_m + J_k + \tau_{bit}}{T_k} \right\rceil C_k$$

where $J$ is queuing jitter, $C$ is worst-case frame transmission time (including stuff bits), $B_m$ is the blocking time, $T_k$ is the period of message $k$, $hp(m)$ is the set of higher-priority messages, and $\tau_{bit}$ is one bit time. This is an iterative fixed-point equation. Note that $C$ depends directly on bit stuffing, discussed below.

A related hardware cause of priority inversion arises when a controller has multiple transmit buffers but selects the next frame in buffer-index order rather than by lowest ID; such behavior is controller-specific, so check the datasheet.

---

### Bit Stuffing

#### Purpose

CAN uses **NRZ (Non-Return-to-Zero)** coding, meaning the bit level stays constant for the entire bit time, with no guaranteed transition per bit. A long run of identical bits would produce no edges, and receivers would drift out of sync. Bit stuffing forces edges into the stream.

Benefits:

- **Resynchronization**: guarantees an edge at least every 6 bit times so receiver oscillators can resynchronize (edges are the basis for hard synchronization and resynchronization).
- **Error detection**: six consecutive identical bits within the stuffed region cannot occur legitimately, so they signal a **stuff error**.
- **Frame-structure signaling**: the error and overload flags use six dominant bits, deliberately violating the stuffing rule so they are unambiguous.

#### The Rule

After **five consecutive bits of the same polarity** in the stuffed region, the transmitter inserts **one bit of the opposite polarity**. The receiver removes (destuffs) it.

- The rule applies to the stuff bit itself as well: a stuff bit counts as the first bit of the next run.
- The stuffed region is **SOF, arbitration field, control field, data field, and CRC sequence**.
- The **CRC delimiter, ACK field, EOF, and intermission** are not stuffed (they are fixed-form fields).
- The CRC is calculated over the **unstuffed** bit stream. Stuff bits are not included in the CRC computation.

**Example: Stuffing a bit sequence**

Unstuffed data (region to be stuffed):



```
0 0 0 0 0 0 1 1 1 1 1 1 0 1
```

Stuffing process:

| Step | Bits transmitted so far | Action |
| --- | --- | --- |
| 1 | `0 0 0 0 0` | Five consecutive 0s reached, insert `1` |
| 2 | `0 0 0 0 0 [1]` | Stuff bit `1` starts a new run of 1s (count = 1) |
| 3 | Next original bit is `0` | Original 6th `0` follows the stuff bit; run of 1s (length 1) ends |
| 4 | `... 0 1 1 1 1 1` | The next five 1s: after five 1s, insert `0` |
| 5 | `... [0]` | Stuff bit `0` inserted |
| 6 | Remaining `1 0 1` sent normally |  |

Carefully tracing the original sequence `0 0 0 0 0 0 1 1 1 1 1 1 0 1`:

| Original bit | Run state | Transmitted |
| --- | --- | --- |
| 0 | 0 x1 | 0 |
| 0 | 0 x2 | 0 |
| 0 | 0 x3 | 0 |
| 0 | 0 x4 | 0 |
| 0 | 0 x5 | 0, then stuff **1** |
| (stuff 1) | 1 x1 | 1 |
| 0 (6th original zero) | 0 x1 | 0 |
| 1 | 1 x1 | 1 |
| 1 | 1 x2 | 1 |
| 1 | 1 x3 | 1 |
| 1 | 1 x4 | 1 |
| 1 | 1 x5 | 1, then stuff **0** |
| (stuff 0) | 0 x1 | 0 |
| 1 (6th original one) | 1 x1 | 1 |
| 0 | 0 x1 | 0 |
| 1 | 1 x1 | 1 |

**Output** (transmitted stream, stuff bits in brackets):



```
0 0 0 0 0 [1] 0 1 1 1 1 1 [0] 1 0 1
```

Wait: the sixth original `0` in the source sequence was consumed before the first `1`-run began, so the correct stuffed output is derived directly from the table above: `0 0 0 0 0 [1] 0 1 1 1 1 1 [0] 1 0 1` (16 bits transmitted for 14 original bits, 2 stuff bits).

#### Stuffing Flow Diagram

```mermaid
flowchart TD
    A[Next bit to transmit in stuffed region] --> B{Same polarity as previous bit?}
    B -- Yes --> C[Increment run counter]
    B -- No --> D[Reset run counter to 1]
    C --> E{Counter == 5?}
    D --> F[Transmit bit]
    E -- No --> F
    E -- Yes --> G[Transmit bit]
    G --> H[Insert opposite-polarity stuff bit]
    H --> I[Stuff bit becomes new run, counter = 1]
    F --> J{More bits in stuffed region?}
    I --> J
    J -- Yes --> A
    J -- No --> K[Transmit CRC delimiter, ACK, EOF unstuffed]
```

#### Receiver Behavior (Destuffing)

- The receiver counts consecutive identical bits in the stuffed region.
- After five identical bits, the next bit is expected to be the complement and is discarded as a stuff bit.
- If the next bit is **not** complementary (six identical bits in a row), the receiver flags a **stuff error** and transmits an error frame.

#### Frame Length with Stuffing

Stuff bits enlarge the frame on the bus. The worst case for a classical CAN base data frame with $s$ data bytes has a widely cited bound (from schedulability literature such as Davis et al.):

$$C_m = \left(g + 8s + 13 + \left\lfloor \frac{g + 8s - 1}{4} \right\rfloor\right)\tau_{bit}$$

where $g = 34$ for the base (11-bit) format and $g = 54$ for the extended (29-bit) format. The 13 accounts for the trailing unstuffed fields (CRC delimiter, ACK, EOF, and intermission), and the floor term is the worst-case number of stuff bits, since in the worst case a stuff bit can itself contribute to the next run (giving one stuff bit per four original bits after the first five).

**Example: Worst-case 8-byte base frame**

$$C_m = \left(34 + 64 + 13 + \left\lfloor \frac{34 + 64 - 1}{4} \right\rfloor\right)\tau_{bit} = (111 + 24)\,\tau_{bit} = 135\,\tau_{bit}$$

At 500 kbit/s ($\tau_{bit} = 2\,\mu s$):

$$C_m = 135 \times 2\,\mu s = 270\,\mu s$$

Without any stuff bits the same frame would be 111 bit times (222 µs), so worst-case stuffing adds roughly 22% overhead. Actual overhead depends on payload content; random data averages considerably less, and the exact figure varies with data.

**Worst-case stuffing pattern illustration**

A sequence such as `00000 1111 0000 1111 ...` (after the initial run of five) forces a stuff bit every four original bits, because each inserted stuff bit is the first bit of the next run.

#### Bit-Stuffing Implementation Example

**Example: Python reference implementation (stuffing and destuffing)**

```python
def stuff(bits):
    """Apply CAN bit stuffing to a list of 0/1 ints."""
    out = []
    run_val = None
    run_len = 0
    for b in bits:
        out.append(b)
        if b == run_val:
            run_len += 1
        else:
            run_val, run_len = b, 1
        if run_len == 5:
            stuff_bit = 1 - b
            out.append(stuff_bit)
            run_val, run_len = stuff_bit, 1   # stuff bit starts new run
    return out


def destuff(bits):
    """Remove CAN stuff bits; raise on stuff error."""
    out = []
    run_val = None
    run_len = 0
    i = 0
    while i < len(bits):
        b = bits[i]
        out.append(b)
        if b == run_val:
            run_len += 1
        else:
            run_val, run_len = b, 1
        i += 1
        if run_len == 5 and i < len(bits):
            nxt = bits[i]
            if nxt == b:
                raise ValueError("Stuff error: six identical bits")
            # discard stuff bit; it begins a new run
            run_val, run_len = nxt, 1
            i += 1
    return out


if __name__ == "__main__":
    src = [0,0,0,0,0,0,1,1,1,1,1,1,0,1]
    s = stuff(src)
    print("Stuffed:  ", s)
    assert destuff(s) == src
```

**Output**



```
Stuffed:   [0, 0, 0, 0, 0, 1, 0, 1, 1, 1, 1, 1, 0, 1, 0, 1]
```

This matches the manual trace above: 14 original bits become 16 bits with two stuff bits. (A stuff bit at the very end of the stuffed region is still transmitted; a production implementation must handle this edge case, including when the stuffed region ends exactly on a run of five.)

---

### Stuff Errors and Error Signaling

| Condition | Detected by | Result |
| --- | --- | --- |
| Six consecutive identical bits in stuffed region | Any receiver, or the transmitter monitoring the bus | Stuff error; node transmits error frame |
| Transmitter reads a different value than it sent (outside arbitration and ACK slot) | Transmitter | Bit error |
| Recessive bit sent during arbitration but dominant read | Transmitter | Not an error; arbitration lost |
| Recessive ACK slot read as dominant | Transmitter | Normal; frame acknowledged |

Important distinction: a bit mismatch during the **arbitration field** is not an error (it means arbitration was lost), while a mismatch in the data or control fields is a bit error. Similarly, the transmitter sending recessive in the **ACK slot** and reading dominant is the expected acknowledgment.

An **active error flag** consists of six consecutive dominant bits, deliberately violating the stuffing rule so that all nodes detect it. Because stuff error detection applies within the stuffed region, errors are globally signaled and the frame is destroyed and automatically retransmitted.

---

### Interaction Between Arbitration and Bit Stuffing

Both mechanisms operate on the same bit stream at the same time, and their interplay has several consequences:

- **Stuff bits during arbitration**: stuff bits can be inserted within the arbitration field. All contending nodes see the same bus levels, so stuffing stays consistent for those nodes that are still in the race. A node that has lost arbitration continues to receive and destuff based on the bus signal.
- **Stuff bit as arbitration bit**: a stuff bit is not part of the identifier, but arbitration comparison still applies to it in the sense that all remaining transmitters send the same stuff bits (they have matched all previous bits), so it cannot cause a loss on its own.
- **Effective frame time**: the stuff-bit count is data-dependent, so real transmission time varies between frames with equal length. Schedulability analysis must use the worst-case figure $C_m$.
- **Identifiers with long runs**: IDs such as 0x000 (eleven dominant bits) create stuff bits in the arbitration field itself; this is legitimate but adds bits to the arbitration phase.

---

### Complete Example: Stuffed Frame Walk-Through

**Example: Base data frame, ID = 0x000, DLC = 0 (illustrative start of the bit stream)**

Fields before stuffing (SOF, ID, RTR, IDE, r0, DLC):



```
SOF  ID (11 bits)     RTR IDE r0  DLC
0    00000000000      0   0   0   0000
```

This is 19 consecutive dominant (0) bits from SOF through DLC. With stuffing, after every five identical bits a recessive stuff bit is inserted, and because each stuff bit begins a new run, the pattern becomes:



```
00000 [1] 00000 [1] 00000 [1] 0000
```

Tracing: 5 zeros, stuff 1; the next 5 zeros (each run restarts after the stuff bit), stuff 1; the next 5 zeros, stuff 1; and the last 4 zeros complete the 19 original bits. That produces 3 stuff bits.

**Output**: 19 original bits become 22 transmitted bits. [Inference] The exact position of the stuff bits in a real frame also depends on the CRC field content that follows, which is not shown here.

---

### Comparison with Other Approaches

| Aspect | CAN | Ethernet (CSMA/CD) | Token-based (e.g., PROFIBUS) |
| --- | --- | --- | --- |
| Medium access | CSMA/CR bitwise arbitration | Random backoff after collision | Token passing |
| Collision outcome | Highest priority survives intact | Both frames destroyed | Collisions avoided by design |
| Priority mechanism | Identifier value | None (native) | Token schedule |
| Line coding | NRZ with bit stuffing | Manchester (10BASE-T) / block codes | Typically NRZ with UART framing |
| Determinism | High for top priorities | Low (in classic shared form) | High |

---

### CAN FD Differences

CAN FD retains arbitration but changes stuffing:

- **Arbitration phase** runs at the nominal bit rate with classical stuffing rules.
- **Data phase** may run at a higher bit rate after the BRS bit.
- **Stuff bits in CRC field**: CAN FD replaces the stuffed CRC with **fixed stuff bits**, where a stuff bit is inserted at fixed positions (before the first CRC bit and after every fourth CRC bit) regardless of the data. It also adds a 3-bit stuff-bit count field (a gray-coded count modulo 8 plus a parity bit) to protect against undetected stuffing errors.
- CRC polynomials differ (17-bit for up to 16 data bytes, 21-bit for larger payloads), and the CRC is computed over the stuffed stream up to the CRC field, unlike classical CAN.

Details vary by ISO 11898-1 revision; consult the standard for exact field definitions.

---

### Practical Guidance

1. **Assign IDs by priority**: give safety-critical and low-latency messages the lowest IDs, and non-critical diagnostics the highest.
2. **Never share an ID between transmitters** unless the frames are guaranteed identical.
3. **Budget for stuffing**: use worst-case frame length when computing bus load and latency, not the nominal length.
4. **Oscilloscope/analyzer checks**: verify that the sample point (typically 75–87.5% of bit time) is correctly configured so that arbitration is evaluated after propagation delay has settled.
5. **Watch for stuff errors** in logs: they often indicate baud rate mismatch, noise, poor termination, or a faulty transceiver.
6. **Keep bus load moderate**: many designs target below about 30–50% average load for real-time margins, though the acceptable figure depends on the application.
7. **Check controller behavior**: transmit buffer priority selection (by ID versus by buffer index) varies between controllers and affects effective arbitration order.

---

### Troubleshooting Matrix

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Frequent stuff errors on all nodes | Bit timing mismatch, noise, bad termination | Verify baud rate and sample point; check 120 Ω termination at both ends |
| One node repeatedly loses arbitration | Its ID is numerically high relative to traffic | Reassign IDs or reduce competing traffic |
| Bit errors in data field, both nodes transmitting | Duplicate IDs from two transmitters | Enforce unique IDs per message |
| Arbitration failures at long cable length | Propagation delay exceeds propagation segment | Lower bit rate or shorten bus |
| Priority inversion with multiple TX buffers | Controller sends by buffer index | Configure ID-ordered arbitration or use a single priority queue |

---

**Conclusion**

CAN arbitration and bit stuffing work together to give CAN its defining properties: deterministic, priority-based, lossless access on a shared bus, and dependable synchronization over an NRZ-coded channel. Arbitration resolves contention using the wired-AND behavior of dominant and recessive bits, so the lowest identifier always survives. Bit stuffing keeps receivers synchronized and provides a built-in error-detection hook, at the cost of a variable, data-dependent frame length that must be accounted for in worst-case timing analysis.

**Related Topics**

- CAN frame formats (data, remote, error, overload)
- CAN error detection, error counters, and fault confinement (error-active, error-passive, bus-off)
- CAN bit timing: segments, sample point, and synchronization (SJW)
- CAN FD frame format and fixed stuffing
- CAN XL and its arbitration approach
- Worst-case response-time analysis for CAN messages
- Higher-layer protocols: CANopen, J1939, DeviceNet, NMEA 2000
- Identifier allocation strategies and bus-load calculation
- CAN physical layer: transceivers, termination, and topology
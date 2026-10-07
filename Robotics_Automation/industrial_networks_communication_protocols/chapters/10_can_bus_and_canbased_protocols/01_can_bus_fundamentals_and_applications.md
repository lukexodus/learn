## CAN Bus Fundamentals and Applications


### Overview

The **Controller Area Network (CAN)** is a multi-master, message-oriented serial bus, developed by Bosch in the 1980s and standardized as ISO 11898. It was designed to connect electronic control units in vehicles with few wires, high noise immunity and predictable behavior. It is now used throughout industrial automation, heavy machinery, medical devices, marine and aerospace systems, and building technology.

CAN differs from address-based networks in three ways:

- **Content-addressed messaging.** A frame carries an *identifier* that labels what the data means (for example "engine speed"), not which node it is for. Any node can receive any frame, and each node decides through acceptance filtering whether to use it.
- **Non-destructive bitwise arbitration.** When several nodes start transmitting at once, the frame with the numerically lowest identifier wins and continues without any loss of time or data. The other nodes back off and retry.
- **Built-in error handling.** Every frame is checked by five independent mechanisms. Faulty nodes are automatically restricted and can disconnect themselves from the bus.

**Key Points**

- CAN defines the **physical layer** (ISO 11898-2 and -3) and the **data link layer** (ISO 11898-1). Everything above, such as addressing conventions, transport of long messages, network management and application semantics, is defined by higher-layer protocols like CANopen, SAE J1939, DeviceNet and UDS.
- Classical CAN carries up to **8 data bytes** per frame at up to **1 Mbit/s**. CAN FD carries up to **64 bytes** and switches to a faster bit rate during the data phase. CAN XL extends this further.
- The bus uses **differential signaling** on a twisted pair (CAN_H and CAN_L), a **linear topology** with a **120 Ω termination at both ends**, and a **wired-AND** bus level scheme (dominant bit overrides recessive bit).
- Bus length and bit rate trade off directly, because a bit must propagate to the farthest node and back within the bit time for arbitration to work.
- CAN provides no authentication or encryption. Security must be added at higher layers or by network architecture.

---

### Standards and Variants

| Standard or specification | Scope |
| --- | --- |
| ISO 11898-1 | Data link layer and physical signaling. Covers classical CAN and CAN FD, and in newer editions CAN XL [Unverified edition details, verify against the current standard] |
| ISO 11898-2 | High-speed physical layer (medium access unit), up to 1 Mbit/s for classical CAN, with newer editions covering CAN FD data rates |
| ISO 11898-3 | Low-speed, fault-tolerant physical layer (typically up to 125 kbit/s), which keeps working with one wire broken |
| ISO 11898-4 | Time-triggered CAN (TTCAN) |
| ISO 11992 | CAN between towing and towed vehicles |
| ISO 15765-2 (ISO-TP) | Transport protocol for segmenting messages longer than one frame |
| ISO 16845 | Conformance test plan for CAN controllers and transceivers |
| CAN 2.0A / 2.0B (Bosch) | Original specification. 2.0A uses 11-bit identifiers, 2.0B adds 29-bit identifiers |
| CiA 601 series | CAN in Automation recommendations for CAN FD node and network design [Unverified, check the current documents] |

Two frame formats coexist on the same bus. **Base frame format** uses an 11-bit identifier and **extended frame format** uses a 29-bit identifier.

---

### Physical Layer

#### Bus Topology and Termination



```
     120 Ω                                                      120 Ω
   ┌──/\/\──┐                                                ┌──/\/\──┐
CAN_H ──┴────┬──────────────┬──────────────┬──────────────┬───┴── CAN_H
             │ stub         │ stub         │ stub         │ stub
CAN_L ──┬────┼──────────────┼──────────────┼──────────────┼───┬── CAN_L
        └────┘              │              │              │   └────┘
          Node A         Node B         Node C         Node D
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="sans-serif" font-size="12">
<title>CAN Bus Linear Topology (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold">CAN Bus Linear Topology (svg_diagram)</text>
<line x1="60" y1="80" x2="700" y2="80" stroke="#c0392b" stroke-width="2" />
<line x1="60" y1="110" x2="700" y2="110" stroke="#2c6fbb" stroke-width="2" />
<text x="400" y="70" text-anchor="middle" fill="#c0392b">CAN_H</text>
<text x="400" y="128" text-anchor="middle" fill="#2c6fbb">CAN_L</text>
<line x1="60" y1="80" x2="60" y2="88" stroke="#333" />
<rect x="52" y="88" width="16" height="14" fill="#fff4e0" stroke="#333" />
<line x1="60" y1="102" x2="60" y2="110" stroke="#333" />
<text x="60" y="130" text-anchor="middle" font-size="11">120 Ω</text>
<line x1="700" y1="80" x2="700" y2="88" stroke="#333" />
<rect x="692" y="88" width="16" height="14" fill="#fff4e0" stroke="#333" />
<line x1="700" y1="102" x2="700" y2="110" stroke="#333" />
<text x="700" y="130" text-anchor="middle" font-size="11">120 Ω</text>
<line x1="160" y1="80" x2="160" y2="195" stroke="#c0392b" />
<line x1="180" y1="110" x2="180" y2="195" stroke="#2c6fbb" />
<circle cx="160" cy="80" r="3" fill="#c0392b" />
<circle cx="180" cy="110" r="3" fill="#2c6fbb" />
<rect x="115" y="195" width="110" height="65" rx="8" fill="#e8f0fe" stroke="#333" />
<text x="170" y="215" text-anchor="middle" font-weight="bold">Node A</text>
<text x="170" y="232" text-anchor="middle" font-size="11">CAN controller</text>
<text x="170" y="248" text-anchor="middle" font-size="11">+ transceiver</text>
<line x1="310" y1="80" x2="310" y2="195" stroke="#c0392b" />
<line x1="330" y1="110" x2="330" y2="195" stroke="#2c6fbb" />
<circle cx="310" cy="80" r="3" fill="#c0392b" />
<circle cx="330" cy="110" r="3" fill="#2c6fbb" />
<rect x="265" y="195" width="110" height="65" rx="8" fill="#e8f0fe" stroke="#333" />
<text x="320" y="215" text-anchor="middle" font-weight="bold">Node B</text>
<text x="320" y="232" text-anchor="middle" font-size="11">CAN controller</text>
<text x="320" y="248" text-anchor="middle" font-size="11">+ transceiver</text>
<line x1="460" y1="80" x2="460" y2="195" stroke="#c0392b" />
<line x1="480" y1="110" x2="480" y2="195" stroke="#2c6fbb" />
<circle cx="460" cy="80" r="3" fill="#c0392b" />
<circle cx="480" cy="110" r="3" fill="#2c6fbb" />
<rect x="415" y="195" width="110" height="65" rx="8" fill="#e8f0fe" stroke="#333" />
<text x="470" y="215" text-anchor="middle" font-weight="bold">Node C</text>
<text x="470" y="232" text-anchor="middle" font-size="11">CAN controller</text>
<text x="470" y="248" text-anchor="middle" font-size="11">+ transceiver</text>
<line x1="610" y1="80" x2="610" y2="195" stroke="#c0392b" />
<line x1="630" y1="110" x2="630" y2="195" stroke="#2c6fbb" />
<circle cx="610" cy="80" r="3" fill="#c0392b" />
<circle cx="630" cy="110" r="3" fill="#2c6fbb" />
<rect x="565" y="195" width="110" height="65" rx="8" fill="#e8f0fe" stroke="#333" />
<text x="620" y="215" text-anchor="middle" font-weight="bold">Node D</text>
<text x="620" y="232" text-anchor="middle" font-size="11">CAN controller</text>
<text x="620" y="248" text-anchor="middle" font-size="11">+ transceiver</text>
<text x="380" y="288" text-anchor="middle" font-size="11">Linear bus, 120 Ω termination at both ends only, short stubs to nodes</text>
</svg>

Topology rules:

- The bus is a **line** (trunk) with exactly **two terminators**, one at each physical end. Terminators are not placed in the middle, and a star topology with a single termination violates the transmission-line assumptions.
- Nodes attach through **short stubs**. Long stubs cause reflections that corrupt bits at higher bit rates. A commonly used rule of thumb is to keep stubs as short as practical, on the order of tens of centimeters at 1 Mbit/s [Unverified, project-specific, check the transceiver and network guidelines].
- With power off, measuring between CAN_H and CAN_L should show about **60 Ω**, which is two 120 Ω resistors in parallel. About 120 Ω suggests only one terminator, and a very low value suggests a short.
- Some designs use **split termination** (two 60 Ω resistors with a capacitor to ground in the middle) to improve common-mode noise behavior.

#### Signal Levels

CAN uses two logical states with different physical strength:

| State | Logic value | Bus behavior |
| --- | --- | --- |
| **Dominant** | 0 | Transceivers actively drive CAN_H high and CAN_L low. Differential voltage is about 2 V (typical high-speed values: CAN_H near 3.5 V, CAN_L near 1.5 V) |
| **Recessive** | 1 | No transceiver drives the bus, and both lines settle near 2.5 V through the termination and bias network, so the differential voltage is about 0 V |

If one node sends dominant and another sends recessive at the same time, the bus is dominant. This is the **wired-AND** behavior that makes non-destructive arbitration possible. Receivers decide by the differential voltage, so common-mode disturbances that shift both wires equally are rejected.

Typical high-speed transceivers accept a common-mode range of roughly −2 V to +7 V, and they tolerate faults such as shorts to battery or ground to varying degrees depending on the part [Unverified, values are transceiver-specific and must be taken from the data sheet].

#### Cable and Connectors

| Item | Typical practice |
| --- | --- |
| Cable | Twisted pair with a characteristic impedance of about 120 Ω, shielded or unshielded depending on the EMC environment |
| Conductor count | Two signal wires, optionally a ground reference, and optionally power lines in industrial cables |
| Connectors | DB9 (CiA 303-1 pinout: pin 2 CAN_L, pin 7 CAN_H, pin 3 GND), M12 (DeviceNet, CANopen, ISOBUS), automotive sealed connectors, and OBD-II (pins 6 and 14) |
| Number of nodes | Limited by transceiver input impedance and bus loading, commonly up to about 110 nodes for high-speed CAN [Unverified, depends on the transceiver] |
| Isolation | Galvanic isolation between node and bus is common in industrial installations to break ground loops |

#### Bit Rate versus Bus Length

A signal must travel to the far end and back within a fraction of a bit time, so maximum bus length falls as the bit rate rises. Values quoted in the CANopen recommendations are often used for planning:

| Bit rate | Approximate maximum bus length |
| --- | --- |
| 1 Mbit/s | 25 m |
| 500 kbit/s | 100 m |
| 250 kbit/s | 250 m |
| 125 kbit/s | 500 m |
| 50 kbit/s | 1000 m |
| 20 kbit/s | 2500 m |
| 10 kbit/s | 5000 m |

Other sources publish somewhat different figures, for example 40 m at 1 Mbit/s, because the limit depends on the transceiver delay, cable and sample point [Unverified, treat these as planning values and confirm by calculation].

In CAN FD, the *arbitration phase* runs at the nominal rate (which limits length), while the *data phase* runs faster, and its signal quality depends on topology, stub length and ringing, more than on total length.

---

### Bit Timing and Synchronization

CAN has no separate clock line. Every node samples the bus with its own oscillator and resynchronizes to the edges it sees.

#### Bit Segments

A nominal bit is divided into **time quanta ($t_q$)**:

$$t_q = \frac{BRP}{f_{clk}}$$



$$T_{bit} = t_q \times \left(1 + T_{Seg1} + T_{Seg2}\right) \qquad \text{bit rate} = \frac{1}{T_{bit}}$$

where $BRP$ is the baud rate prescaler, $f_{clk}$ is the CAN controller clock, and $T_{Seg1}$ is the sum of the propagation segment and phase segment 1.

| Segment | Length | Purpose |
| --- | --- | --- |
| Sync_Seg | 1 $t_q$ | Expected position of edges |
| Prop_Seg | 1 to 8 $t_q$ (typical controller range) | Compensates physical propagation and transceiver delays |
| Phase_Seg1 | 1 to 8 $t_q$ | Can be lengthened during resynchronization |
| Phase_Seg2 | 1 to 8 $t_q$, at least the information processing time | Can be shortened during resynchronization |

The **sample point** is the end of Phase_Seg1:

$$SP = \frac{1 + T_{Seg1}}{1 + T_{Seg1} + T_{Seg2}}$$

Commonly recommended sample points are 75 % to 87.5 %, and a higher sample point gives more time for propagation.

**Synchronization:**

- **Hard synchronization** happens at the falling edge of the start of frame, which restarts the bit time in all nodes.
- **Resynchronization** happens on later recessive-to-dominant edges. The controller lengthens Phase_Seg1 or shortens Phase_Seg2 by up to the **Synchronization Jump Width (SJW)** to track oscillator drift.
- Bit stuffing guarantees an edge at least every 5 bit times so resynchronization has material to work with.

**Propagation constraint.** For arbitration to work, a bit sent by one node must reach every other node, and their responses must return before the sample point:

$$T_{PropSeg} \ge 2\left(t_{bus} + t_{tx} + t_{rx}\right)$$

where $t_{bus}$ is the signal delay on the cable (approximately 5 ns per meter), and $t_{tx}$ and $t_{rx}$ are the transmit and receive delays of transceiver and controller.

**Example**

Target: 500 kbit/s, controller clock 40 MHz, bus length 40 m, transceiver and controller loop delay about 300 ns.

1. Choose $BRP = 5$, so $t_q = 125\ ns$.
2. Total quanta per bit: $\dfrac{2\ \mu s}{125\ ns} = 16$, and $\dfrac{40\ MHz}{5 \times 16} = 500\ kbit/s$.
3. Required propagation: $2\,(40 \times 5\ ns + 300\ ns) = 1\ \mu s = 8\ t_q$.
4. Choose $T_{Seg1} = 13$ (Prop_Seg 8, Phase_Seg1 5) and $T_{Seg2} = 2$ with $SJW = 2$.
5. Sample point: $\dfrac{1 + 13}{16} = 87.5\ \%$.

All nodes on a bus must use the same bit rate and nearly the same sample point. A node with a wrong bit rate produces error frames, and it may disrupt the whole bus.

#### Oscillator Tolerance

The permissible oscillator deviation depends on SJW and Phase_Seg segments. Ceramic resonators can suffice at low speeds, while quartz crystals are typical at higher speeds, and the CAN specification gives the exact tolerance calculation [Unverified for specific values].

---

### Frame Formats

CAN defines four frame types:

| Frame | Purpose |
| --- | --- |
| **Data frame** | Carries data from a producer |
| **Remote frame** | Requests a data frame with the same identifier. Classical CAN only, and rarely used in new designs |
| **Error frame** | Signals a detected error and destroys the frame in progress |
| **Overload frame** | Requests an extra delay between frames (rare in modern controllers) |

#### Classical Data Frame, Base Format

| Field | Bits | Notes |
| --- | --- | --- |
| Start of Frame (SOF) | 1 | Dominant. Hard synchronization |
| Identifier | 11 | Arbitration and content label, transmitted MSB first |
| RTR | 1 | Dominant in data frames, recessive in remote frames |
| IDE | 1 | Dominant for the base format |
| r0 | 1 | Reserved, sent dominant |
| DLC | 4 | Data length code, 0 to 8 (9 to 15 mean 8 in classical CAN) |
| Data | 0 to 64 | 0 to 8 bytes |
| CRC sequence | 15 | Cyclic redundancy check |
| CRC delimiter | 1 | Recessive |
| ACK slot | 1 | Transmitter sends recessive, receivers that got a valid frame drive dominant |
| ACK delimiter | 1 | Recessive |
| End of Frame (EOF) | 7 | Recessive |
| Intermission (IFS) | 3 | Recessive, minimum spacing between frames |

#### Extended Format

The 29-bit identifier is split into an 11-bit base part and an 18-bit extension:

| Field | Bits | Notes |
| --- | --- | --- |
| SOF | 1 | Dominant |
| Base identifier | 11 | Most significant part |
| SRR | 1 | Substitute remote request, recessive |
| IDE | 1 | Recessive, marks the extended format |
| Identifier extension | 18 | Least significant part |
| RTR | 1 | As above |
| r1, r0 | 2 | Reserved |
| DLC, Data, CRC, ACK, EOF, IFS | as base format |  |

If a base frame and an extended frame share the same first 11 identifier bits, the base frame wins, since the base frame's RTR or IDE bit is dominant where the extended frame sends a recessive SRR or IDE.

#### Example Frame on a Linux Monitor



```
can0  123   [8]  11 22 33 44 55 66 77 88        (base frame, ID 0x123, 8 bytes)
can0  18FEF100   [8]  FF FF FF FF FF FF FF FF    (extended frame, 29-bit ID)
```

---

### Arbitration

All nodes with a pending message start transmitting when the bus is idle. Each transmitter also reads the bus while it sends. If a node sends a **recessive** bit but reads **dominant**, it has lost arbitration, stops transmitting, and becomes a receiver of the winning frame. It retries later.

**Example**

Two nodes transmit at the same time. Node A uses identifier `0x100` and Node B uses `0x0F0`. The 11-bit identifiers, MSB first:

| Bit position | 10 | 9 | 8 | 7 | 6 | 5 | 4 | 3 | 2 | 1 | 0 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Node A (`0x100`) | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Node B (`0x0F0`) | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 |
| Bus level | 0 | 0 | 0 |  |  |  |  |  |  |  |  |

At bit 8, Node A sends recessive (1) but the bus shows dominant (0) because Node B sends 0. Node A loses and stops. Node B continues and completes its frame without knowing there was a conflict.

Consequences:

- **The identifier is also the priority.** A lower numeric value means higher priority, so priorities must be planned deliberately across the system.
- **No bandwidth is wasted on collisions**, and the highest-priority message always gets through with bounded delay.
- **Identifiers must be unique per transmitter.** Two nodes sending frames with the same identifier and different data can both win arbitration until their data fields diverge, which causes bit errors.
- **Low-priority messages can be delayed** without limit if high-priority traffic saturates the bus, so bus load management matters.

```mermaid
flowchart TD
    A[Application queues message] --> B[Controller waits for bus idle: 11 recessive bits]
    B --> C[Send SOF and identifier bits, monitor bus]
    C --> D{Sent recessive but read dominant?}
    D -- Yes --> E[Arbitration lost: switch to receiver, keep message queued]
    E --> B
    D -- No --> F[Send control, data and CRC fields]
    F --> G{Any error detected?}
    G -- Yes --> H[Send error flag, increment error counter, retransmit later]
    H --> B
    G -- No --> I{ACK slot dominant?}
    I -- No --> H
    I -- Yes --> J[Send EOF and intermission: transmission complete]
```

---

### Bit Stuffing and Frame Length

To guarantee edges for synchronization, the transmitter inserts a **complementary bit after five consecutive bits of the same value**. This applies from SOF through the end of the CRC sequence. Receivers remove the stuff bits. A sixth equal bit in a row is a **stuff error**.

Frame length in bits, including the 3-bit intermission, for $n$ data bytes:

$$L_{unstuffed} = g + 8n + 13 \qquad L_{worst} = g + 8n + 13 + \left\lfloor \frac{g + 8n - 1}{4} \right\rfloor$$

where $g = 34$ for base frames and $g = 54$ for extended frames, and the constant 13 covers the CRC delimiter, ACK field, EOF and intermission.

| Frame | Data bytes | Unstuffed bits | Worst-case bits | Worst-case time at 500 kbit/s |
| --- | --- | --- | --- | --- |
| Base | 8 | 111 | 135 | 270 µs |
| Base | 0 | 47 | 55 | 110 µs |
| Extended | 8 | 131 | 160 | 320 µs |

Efficiency is low for small payloads. A base frame with 8 data bytes carries 64 payload bits in up to 135 bit times, or about 47 % efficiency at worst.

---

### Error Detection and Fault Confinement

#### Five Error Detection Mechanisms

| Mechanism | Detected by | Condition |
| --- | --- | --- |
| **Bit error** | Transmitter | Bit read from the bus differs from the bit sent (outside arbitration and ACK slot) |
| **Stuff error** | Any node | Six consecutive bits of equal value |
| **CRC error** | Receivers | Computed CRC differs from the received CRC sequence |
| **Form error** | Any node | A fixed-format field (delimiter, EOF) contains an illegal bit |
| **Acknowledgment error** | Transmitter | No dominant bit in the ACK slot |

The 15-bit CRC uses the generator polynomial $x^{15} + x^{14} + x^{10} + x^8 + x^7 + x^4 + x^3 + 1$ (hexadecimal `0x4599`) and gives a Hamming distance of 6 for classical frame lengths, so up to 5 randomly distributed bit errors are detected. The combination of all mechanisms yields a very low residual error probability, and figures quoted in the literature depend on assumptions about the error model [Unverified for specific numbers].

#### Error Frames

A node that detects an error transmits an **error flag**:

- **Active error flag:** 6 dominant bits, which deliberately violates the stuffing rule so every node sees an error and discards the frame.
- **Passive error flag:** 6 recessive bits, used by nodes in the error-passive state.

The error flag is followed by an error delimiter of 8 recessive bits. The transmitter then retransmits the frame automatically, so corrupted frames are repaired without application involvement, and the delay is bounded.

#### Fault Confinement

Each node maintains a **Transmit Error Counter (TEC)** and a **Receive Error Counter (REC)**. In simplified terms, a transmitter's TEC rises by 8 for an error it detects and falls by 1 for each successful transmission, and REC rises by 1 for a detected error (more in specific cases) and falls by 1 for each successful reception. The full rule set is in the ISO 11898-1 standard.

| State | Condition | Behavior |
| --- | --- | --- |
| **Error active** | TEC and REC below 128 | Normal operation, sends active error flags |
| **Error passive** | TEC or REC of 128 or more | Sends passive error flags, waits an additional 8 bit times (suspend transmission) after its own transmissions |
| **Bus off** | TEC above 255 | The node disconnects from the bus |

```mermaid
stateDiagram-v2
    [*] --> ErrorActive
    ErrorActive --> ErrorPassive: TEC or REC reaches 128
    ErrorPassive --> ErrorActive: TEC and REC fall below 128
    ErrorPassive --> BusOff: TEC exceeds 255
    BusOff --> ErrorActive: 128 occurrences of 11 consecutive recessive bits (automatic or on request)
```

The design goal is that a defective node cannot block the bus indefinitely. It first becomes quiet (passive) and finally disconnects (bus off). Recovery from bus off is either automatic after the standard recovery sequence or triggered by software, depending on the controller and application policy. Applications should log bus-off events and avoid restarting a faulty node in a tight loop.

A node alone on a bus (or with a wrong bit rate) receives no acknowledgment, so it keeps retransmitting and its error counter grows until it reaches error passive, where the counter stops growing for ACK errors in many implementations [Unverified, controller-specific].

---

### Message Filtering and Identifier Design

CAN controllers implement **acceptance filters** in hardware so software only sees relevant frames. A typical filter uses a *code* and a *mask*:

$$\text{accept} \iff (ID \;\&\; mask) = (code \;\&\; mask)$$

A mask bit of 1 means the corresponding identifier bit must match the code, and a 0 means don't care.

```python
def accept(can_id: int, code: int, mask: int) -> bool:
    return (can_id & mask) == (code & mask)

# Accept all IDs 0x120..0x12F (upper 7 bits of an 11-bit ID must equal 0x12)
print(accept(0x123, code=0x120, mask=0x7F0))  # True
print(accept(0x130, code=0x120, mask=0x7F0))  # False
```

Design guidance for identifiers:

1. **Encode priority.** Give safety-critical and short-deadline messages the lowest identifiers.
2. **Encode function groups** so that a few mask filters can select a whole group (for example, all messages from one subsystem).
3. **Keep identifiers unique** per message type, and never let two nodes transmit the same identifier.
4. **Reserve ranges** for network management, diagnostics and bootloaders, according to the higher-layer protocol in use.
5. **Document everything** in a communication matrix or a database file (for example DBC, ARXML or EDS).

---

### Timing Analysis and Bus Load

#### Bus Load

For periodic messages $k$ with worst-case frame duration $C_k$ and period $T_k$:

$$U = \sum_{k} \frac{C_k}{T_k}$$

**Example**

10 messages, each a base frame with 8 data bytes (135 bits worst case), each sent every 10 ms on a 500 kbit/s bus:

$$C = 135 \times 2\ \mu s = 270\ \mu s \qquad U = 10 \times \frac{270\ \mu s}{10\ ms} = 0.27 = 27\ \%$$

Practical planning uses limits below 100 %. Many automotive networks target about 30 % to 50 % average load, so bursts and retransmissions still meet deadlines [Unverified, project-specific guideline].

#### Worst-Case Response Time

For fixed-priority, non-preemptive frame scheduling on CAN, the worst-case response time of message $m$ is:

$$R_m = J_m + w_m + C_m$$



$$w_m^{(i+1)} = B_m + \sum_{k \in hp(m)} \left\lceil \frac{w_m^{(i)} + J_k + \tau_{bit}}{T_k} \right\rceil C_k$$

where $J$ is queuing jitter, $B_m$ is blocking by one lower-priority frame that has already started, $hp(m)$ is the set of higher-priority messages, and $\tau_{bit}$ is one bit time. The iteration starts with $w_m^{(0)} = B_m$ and stops when $w$ converges, or when the deadline is exceeded. This is the revised analysis of the original CAN scheduling work. Extensions add an error-recovery term to model retransmissions [Unverified for the exact form of the error term].

The following script computes frame lengths, bus utilization and response times.

```python
#!/usr/bin/env python3
"""CAN worst-case frame length, utilization and response-time analysis (classical CAN)."""
from dataclasses import dataclass
from math import ceil


def frame_bits(n_bytes: int, extended: bool = False) -> int:
    g = 54 if extended else 34
    return g + 8 * n_bytes + 13 + (g + 8 * n_bytes - 1) // 4


@dataclass
class Msg:
    name: str
    can_id: int
    n_bytes: int
    period_us: float
    jitter_us: float = 0.0
    extended: bool = False


def analyze(msgs, bitrate):
    tau = 1e6 / bitrate                                  # bit time in microseconds
    msgs = sorted(msgs, key=lambda m: m.can_id)          # lower ID = higher priority
    C = {m.name: frame_bits(m.n_bytes, m.extended) * tau for m in msgs}
    util = sum(C[m.name] / m.period_us for m in msgs)
    print(f"Worst-case bus utilization: {util * 100:.2f} %")

    for i, m in enumerate(msgs):
        hp, lp = msgs[:i], msgs[i + 1:]
        B = max((C[k.name] for k in lp), default=0.0)    # blocking by one lower-priority frame
        w = B
        while True:
            w_next = B + sum(ceil((w + k.jitter_us + tau) / k.period_us) * C[k.name] for k in hp)
            if w_next == w:
                break
            w = w_next
            if w + C[m.name] > m.period_us:              # deadline assumed equal to period
                print(f"0x{m.can_id:03X} {m.name}: NOT schedulable")
                break
        else:
            pass
        R = m.jitter_us + w + C[m.name]
        print(f"0x{m.can_id:03X} {m.name}: C = {C[m.name]:.1f} us, R = {R:.1f} us")


if __name__ == "__main__":
    analyze([
        Msg("speed",    0x100, 8, 10_000),
        Msg("torque",   0x200, 8, 20_000),
        Msg("status",   0x300, 4, 50_000),
    ], bitrate=500_000)
```

**Output**



```
Worst-case bus utilization: 4.43 %
0x100 speed: C = 270.0 us, R = 540.0 us
0x200 torque: C = 270.0 us, R = 730.0 us
0x300 status: C = 190.0 us, R = 730.0 us
```

The highest-priority message still has $R > C$ because a lower-priority frame may already be on the bus when it becomes ready (blocking, $B_m$). CAN never preempts a frame in progress.

---

### CAN FD

**CAN FD (Flexible Data-rate)** keeps the arbitration mechanism but changes the frame so it carries more data, faster. It is standardized in ISO 11898-1 (from the 2015 edition) and is backward incompatible with classical-only controllers, which treat FD frames as errors.

| Feature | Classical CAN | CAN FD |
| --- | --- | --- |
| Maximum payload | 8 bytes | 64 bytes |
| Bit rate | One rate for the whole frame | Nominal rate for arbitration, faster **data-phase rate** |
| Additional control bits | none | FDF (marks an FD frame), BRS (bit rate switch), ESI (error state indicator) |
| CRC | 15 bit | 17 bit (up to 16 data bytes) or 21 bit (longer payloads), with a stuff-bit counter |
| Remote frames | Yes | No |
| Typical data-phase rate | n/a | 2 to 5 Mbit/s in practice, higher with improved transceivers [Unverified, depends on topology and transceiver] |

The DLC codes above 8 select larger payloads:

| DLC | 0 to 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Data bytes | 0 to 8 | 12 | 16 | 20 | 24 | 32 | 48 | 64 |

Effects on design:

- **Throughput improves** through both the larger payload (lower header overhead) and the faster data phase.
- **Transceiver delay compensation (TDC)** is needed in controllers at higher data rates, because the loop delay can exceed a data bit time, and the sample point in the data phase is measured relative to the transmitted bit.
- **Topology matters more.** Stubs, ringing and reflections limit the usable data rate, and star-like structures with active stars are sometimes used.
- **Mixed networks** need care: classical-only nodes cannot share a bus with active FD traffic. Some transceivers and controllers support **FD-tolerant** operation, where classical nodes ignore FD frames without raising errors [Unverified, check the exact feature name and behavior for the parts in use].

#### CAN XL

**CAN XL** extends the family for higher bit rates and larger payloads (up to 2048 bytes per frame), with a priority-based arbitration phase followed by a high-speed data phase and additional fields for protocol multiplexing and integrity. It targets bridging the gap toward Ethernet-class payloads while keeping CAN-style arbitration [Unverified for detailed parameters, consult ISO 11898-1 and the CiA specifications].

---

### Higher-Layer Protocols

CAN defines only the lowest two layers, so applications use a higher-layer protocol to give identifiers and data their meaning.

| Protocol | Domain | Key characteristics |
| --- | --- | --- |
| **CANopen** (EN 50325-4, CiA 301) | Industrial automation, medical, motion | Object dictionary, PDOs (real-time process data), SDOs (configuration), NMT (network management), heartbeat, device profiles (CiA 401, 402 for drives) |
| **DeviceNet** (ODVA) | Factory automation | CIP over CAN, 125, 250 and 500 kbit/s, power and signals in one cable |
| **SAE J1939** | Heavy-duty vehicles, engines, generators | 29-bit identifier with priority, parameter group number (PGN) and source address, address claiming, 250 kbit/s typical, transport protocol for up to 1785 bytes |
| **ISOBUS (ISO 11783)** | Agriculture and forestry | Built on J1939, virtual terminal, task controller |
| **NMEA 2000** | Marine | Built on J1939 concepts, 250 kbit/s |
| **ISO-TP (ISO 15765-2) and UDS (ISO 14229)** | Vehicle diagnostics and flashing | Segmentation of long messages, request and response services, OBD-II uses ISO 15765-4 |
| **ARINC 825, CANaerospace, MilCAN** | Aerospace and defense | Aircraft and vehicle networks with defined identifier assignments |
| **AUTOSAR COM / CAN stack** | Automotive software | Signal-based configuration of CAN messages in ECUs |
| **Time-triggered CAN (ISO 11898-4)** | Deterministic scheduling | Adds a time-triggered schedule on top of CAN [Unverified market adoption] |

#### Example: J1939 Identifier Structure

The 29-bit identifier is divided as:

| Field | Bits | Meaning |
| --- | --- | --- |
| Priority | 3 | 0 is highest |
| Reserved and data page | 2 | Extends the PGN space |
| PDU format | 8 | Selects message type and whether it is peer-to-peer or broadcast |
| PDU specific | 8 | Destination address or group extension |
| Source address | 8 | Address of the sending node |

Address-based communication is therefore layered on top of CAN's content-based identifiers in this protocol.

#### Long Messages with ISO-TP

A classical CAN frame holds 8 bytes, so a diagnostic message such as 100 bytes is split:

1. **Single frame:** payload up to 7 bytes (first byte holds type and length).
2. **First frame:** starts a longer message and announces its total length.
3. **Flow control frame:** the receiver states how many consecutive frames it can accept (block size) and the minimum spacing.
4. **Consecutive frames:** carry the rest, numbered with a rolling sequence counter.

---

### Software and Tools

#### Linux SocketCAN

SocketCAN exposes CAN interfaces as network devices.

```bash
# Bring up a physical interface at 500 kbit/s
sudo ip link set can0 up type can bitrate 500000

# CAN FD: 500 kbit/s nominal, 2 Mbit/s data phase
sudo ip link set can0 up type can bitrate 500000 dbitrate 2000000 fd on

# Virtual interface for testing without hardware
sudo modprobe vcan
sudo ip link add dev vcan0 type vcan
sudo ip link set up vcan0

# can-utils
candump can0                     # print all frames
cansend can0 123#1122334455667788   # send a base frame with ID 0x123
cangen vcan0 -g 10 -I 100 -L 8   # generate traffic
cansniffer can0                  # show changing bytes per ID
```

#### Python with python-can

```python
import can

# Older python-can versions use bustype="socketcan" instead of interface="socketcan"
bus = can.Bus(
    channel="can0",
    interface="socketcan",
    can_filters=[{"can_id": 0x120, "can_mask": 0x7F0, "extended": False}],
)

bus.send(can.Message(arbitration_id=0x123, data=[0x11, 0x22, 0x33], is_extended_id=False))

for msg in bus:                      # blocking iterator over accepted frames
    print(f"{msg.timestamp:.6f}  0x{msg.arbitration_id:X}  {msg.data.hex(' ')}")
    break

bus.shutdown()
```

#### Signal Databases

A **DBC** file describes how bytes inside a frame map to physical signals:



```
BO_ 256 EngineData: 8 ECU1
 SG_ EngineSpeed : 0|16@1+ (0.25,0) [0|16383.75] "rpm" Dash
 SG_ CoolantTemp : 16|8@1+ (1,-40) [-40|215] "degC" Dash
```

`0|16@1+` means start bit 0, length 16 bits, `@1` little-endian (Intel byte order), `+` unsigned. The physical value is $raw \times factor + offset$. Libraries such as `cantools` decode frames using DBC files.

#### Hardware Tools

| Tool | Use |
| --- | --- |
| USB-CAN or PCIe CAN interface | PC connection for logging and simulation |
| Oscilloscope with CAN decode | Physical layer analysis, edge quality, ringing, sample-point checks |
| Bus analyzer with error injection | Robustness and conformance testing |
| Multimeter | Termination check (about 60 Ω between CAN_H and CAN_L, power off) and DC levels (about 2.5 V each line at idle) |
| Break-out cables and terminator plugs | Field diagnostics |

---

### Applications

| Sector | Typical use | Typical protocols and bit rates |
| --- | --- | --- |
| **Passenger vehicles** | Powertrain, chassis, body and comfort control, gateways between domains | Proprietary matrices on AUTOSAR stacks, 500 kbit/s for high-speed domains, 125 kbit/s for body networks, CAN FD for newer platforms [Unverified, varies by manufacturer] |
| **Vehicle diagnostics** | On-board diagnostics and service tools | ISO 15765-4 (OBD-II) at 500 kbit/s or 250 kbit/s, UDS |
| **Commercial vehicles and off-highway** | Engines, transmissions, braking, implements | SAE J1939 at 250 or 500 kbit/s, ISO 11992 between tractor and trailer |
| **Agriculture** | Tractor and implement communication | ISOBUS |
| **Industrial automation** | Drives, I/O modules, sensors, encoders, valve terminals | CANopen (10 kbit/s to 1 Mbit/s), DeviceNet |
| **Machine building and robotics** | Motion control, joint controllers | CANopen CiA 402 drive profile |
| **Medical equipment** | Imaging tables, ventilators, surgical tools, modular instruments | CANopen and proprietary protocols |
| **Rail** | Train subsystems and door, HVAC and brake control | CANopen and vendor protocols [Unverified, several other train buses are also used] |
| **Marine** | Engine data and navigation instruments | NMEA 2000 |
| **Aerospace and defense** | Avionics subsystems, unmanned vehicles, military vehicles | ARINC 825, CANaerospace, MilCAN |
| **Building and elevators** | Lift controllers, building subsystems | CANopen Lift (CiA 417) |
| **Light electric vehicles and batteries** | Battery management systems, chargers, motor controllers | CANopen, J1939-based and proprietary profiles |
| **Embedded and hobby systems** | Microcontroller networks, test rigs | Raw CAN with simple protocols |

**Why CAN suits these applications:** low cost per node, robust behavior in electrically noisy environments, small message sizes with strict priority, automatic error handling and easy multi-master operation. **Where it struggles:** high bandwidth needs (cameras, large data transfers), strict time-triggered determinism without extra layers, and cybersecurity requirements.

---

### Comparison with Other Networks

| Property | CAN | LIN | FlexRay | Automotive Ethernet | RS-485 (e.g. Modbus RTU) |
| --- | --- | --- | --- | --- | --- |
| Access method | Priority arbitration, multi-master | Master-slave schedule | Time-triggered (static and dynamic segments) | Switched, full duplex | Master-slave polling |
| Bit rate | Up to 1 Mbit/s (classical), several Mbit/s (FD) | Up to about 20 kbit/s | 10 Mbit/s | 100 Mbit/s and up | Up to about 10 Mbit/s (short lines) |
| Payload per frame | 8 or 64 bytes (FD) | 8 bytes | Up to 254 bytes | Up to about 1500 bytes | Protocol-dependent |
| Determinism | Priority-based, bounded delay with analysis | High (schedule) | Very high | With TSN | Polling-cycle dependent |
| Error handling | Extensive built-in | Basic | Extensive | Standard Ethernet mechanisms | Protocol-dependent |
| Cost | Low | Very low | High | Moderate | Low |
| Typical role | General control backbone | Simple sensors and actuators | Safety-critical chassis (legacy) | High-bandwidth backbone | Simple industrial serial links |

---

### Security Considerations

CAN was designed for closed networks, and the protocol itself offers no protection against malicious participants.

| Weakness | Consequence |
| --- | --- |
| No sender authentication | Any node can send any identifier, and spoofing is trivial |
| Broadcast medium, no confidentiality | Any node can read all traffic |
| Priority arbitration | A node that sends high-priority frames continuously can starve the bus (denial of service) |
| Error handling can be abused | Deliberately induced errors can push a victim node into error passive or bus-off state |
| Diagnostic access | Reflashing and diagnostic services can be reached through gateways and OBD ports |

Typical mitigations, from network design to protocol level:

- **Network segmentation** with gateways and firewalls between domains, and controlled access to diagnostic ports.
- **Message authentication** at the application layer (for example the AUTOSAR Secure Onboard Communication approach, using truncated message authentication codes and freshness values).
- **Intrusion detection** by monitoring frame rates, identifiers and payload plausibility.
- **Secure boot and secure flashing** in ECUs.
- Newer link-layer security work for CAN XL and related specifications [Unverified, check the current status of CiA and ISO documents].

Functional safety and cybersecurity are separate concerns: black-channel safety protocols detect communication faults, while security protects against intentional attacks.

---

### Design Guidelines

1. **Choose the bit rate** from the required bus length, latency and load. Use the lowest rate that meets the requirements, since lower rates tolerate longer buses and sloppier wiring.
2. **Plan the physical layer:** terminated linear topology, 120 Ω twisted-pair cable, short stubs, consistent connector wiring, proper shielding and grounding practice, and transceivers with suitable fault tolerance and ESD protection.
3. **Assign identifiers** by priority and function, keep them unique, and document them in a communication matrix.
4. **Calculate bus load and worst-case latencies** for all messages, including error retransmissions, and keep reserve for future extensions.
5. **Define periodic versus event-driven messages** and limit event bursts, because uncontrolled bursts delay low-priority traffic.
6. **Add liveness and freshness monitoring** at the application layer (message counters, timeouts, heartbeat), because CAN only guarantees delivery within the acknowledgment rules of the link layer, not that a specific receiver got the message.
7. **Handle bus-off** deliberately: log it, apply a backoff policy, and define a safe state for outputs.
8. **Standardize bit timing** parameters across all nodes and verify sample points on the real bus with an oscilloscope.
9. **Test for robustness:** unplug nodes, short a line, power cycle nodes during traffic, and inject errors.
10. **Keep security in scope** from the start, including diagnostic access and gateway design.

---

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| No communication at all | Wrong or missing termination, swapped CAN_H and CAN_L, wrong bit rate, no power to transceiver | Measure about 60 Ω across the pair with power off, check wiring and bit rate |
| Termination reads about 120 Ω | Only one terminator present | Add a terminator at the other end |
| Termination reads much less than 60 Ω | Extra terminators (three or more) or a short | Remove extra resistors, inspect for short circuits |
| Many error frames, node goes bus-off | Bit rate or sample point mismatch, bad cable, reflections, missing acknowledgment | Compare bit timing on all nodes, check with an oscilloscope |
| Single node transmits but nobody acknowledges | Node is alone on the bus or receivers have a different bit rate | Add a second node or a listening analyzer and compare bit rates |
| Works at low speed, fails at high speed | Stubs too long, poor termination, cable too long | Shorten stubs, verify termination, lower the rate |
| Intermittent errors near motors or contactors | EMC coupling, poor shield or ground | Improve shielding, add common-mode choke, separate cables |
| Recessive level is not near 2.5 V on both lines | Wire break, short to supply or ground, transceiver fault | Measure each line to ground with the bus idle |
| CAN_H and CAN_L waveforms show ringing | Reflections, unterminated stubs | Improve topology and terminators |
| Specific messages missing | Filter misconfiguration, identifier clash, low priority starved by heavy traffic | Check acceptance filters and the load per priority |
| Bus load higher than expected | Chatty nodes, retransmissions, wrong periods | Log with a bus analyzer and compute load per identifier |

**Oscilloscope check:** at idle, both CAN_H and CAN_L sit near 2.5 V. During a dominant bit, CAN_H rises to about 3.5 V and CAN_L falls to about 1.5 V. Edges should be clean and symmetric, and the sample point of the analyzer should fall on the stable part of the bit.

---

### Design Checklist

- All nodes share one bit rate and compatible bit timing with a sample point in the planned range.
- Exactly two 120 Ω terminators at the trunk ends, and about 60 Ω measured with power off.
- Cable, connector and stub lengths comply with the chosen bit rate.
- Identifiers are unique per transmitter, priorities reflect timing needs, and the communication matrix is documented.
- Worst-case bus load and response times are calculated, with margin for errors.
- Acceptance filters are configured, and all necessary messages pass them.
- Bus-off, timeout and heartbeat handling are implemented and tested.
- Transceivers have the required fault tolerance and EMC protection, and grounding and shielding follow a defined concept.
- Classical CAN and CAN FD nodes are not mixed unintentionally.
- Security measures for gateways, diagnostic access and message authentication are defined.

---

### Conclusion

CAN is a compact, robust, priority-driven broadcast bus. Its main ideas are differential signaling on a terminated line, dominant and recessive bus levels that allow non-destructive bitwise arbitration, content-based identifiers that double as priorities, and a comprehensive error handling scheme with automatic retransmission and fault confinement. Reliable systems depend on correct physical layer design and bit timing, deliberate identifier assignment, load and latency analysis, and clear handling of error states. CAN FD and CAN XL extend payload size and speed while keeping the same arbitration principle, and higher-layer protocols such as CANopen, J1939 and UDS provide the addressing, transport and application semantics that make CAN suitable for vehicles, machines, medical devices and many other embedded applications. Security and functional safety are not part of the base protocol and must be added at higher layers and through network architecture.

**Related Topics**

- CAN Physical Layer Design, Transceivers and EMC
- CAN Bit Timing Calculation and Sample Point Optimization
- CAN FD Data Phase Timing and Transceiver Delay Compensation
- CAN XL Protocol
- CANopen Object Dictionary, PDO and SDO
- SAE J1939 and ISOBUS
- ISO-TP and UDS Diagnostics over CAN
- CAN Bus Load Analysis and Schedulability
- CAN Security: SecOC, Intrusion Detection and Gateways
- Functional Safety over CAN (Black Channel Safety Protocols)
- Time-Triggered CAN and Deterministic Scheduling
- CAN Conformance Testing (ISO 16845) and Network Simulation
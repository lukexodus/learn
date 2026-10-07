## CAN Frame Formats (Standard and Extended)


### Overview

A **CAN frame** is the unit of data on a Controller Area Network. Classical CAN (CAN 2.0, ISO 11898-1) defines two data-frame layouts that differ only in identifier length. The **standard (base) frame format** carries an **11-bit identifier**. The **extended frame format** carries a **29-bit identifier**, built from the 11-bit base part plus an 18-bit extension. Both share the same control, data, CRC, acknowledgment and end-of-frame structure, and both can coexist on one bus.

The identifier does not name a destination node. It labels the *content* of the message and doubles as its **arbitration priority**: when several nodes transmit at once, the frame with the numerically lowest identifier wins bit by bit, without loss of time or data. A frame is therefore best understood as a self-checking, content-addressed packet whose fields are designed around arbitration, synchronization and error detection.

**Key Points**

- Classical CAN has **four frame types**: data frame, remote frame, error frame and overload frame. Only data and remote frames carry an identifier.
- Base format: 11-bit ID (CAN 2.0A). Extended format: 29-bit ID (CAN 2.0B). Historically, CAN 2.0A-only controllers treat extended frames as errors, while CAN 2.0B controllers handle both formats.
- The **IDE bit** tells receivers which format is arriving. It is dominant in base frames and recessive in extended frames.
- A data frame carries **0 to 8 data bytes** in classical CAN. The 4-bit DLC field encodes the length.
- A **15-bit CRC** protects the frame from SOF through the last data bit. **Bit stuffing** inserts a complementary bit after five equal bits so that receivers keep synchronization.
- Frame length on the wire varies with the data because of stuffing. A base frame with 8 data bytes is 111 bits without stuffing and at most 135 bits with worst-case stuffing (including the 3-bit intermission).
- Fields such as the CRC delimiter, ACK delimiter and EOF have a fixed recessive form and are checked for **form errors**.

---

### Terminology and Specification Background

| Term | Meaning |
| --- | --- |
| **CAN 2.0A** | Original Bosch specification with 11-bit identifiers only |
| **CAN 2.0B** | Extension that adds 29-bit identifiers. Controllers are either *active* (handle both formats) or *passive* (tolerate extended frames without generating errors, but ignore them) [Unverified, historical distinction, most modern controllers are fully 2.0B compliant] |
| **Base frame format** | ISO 11898-1 term for the 11-bit identifier format (often called "standard") |
| **Extended frame format** | ISO 11898-1 term for the 29-bit identifier format |
| **Dominant / recessive** | Bus states for logical 0 and 1. A dominant bit overrides a recessive bit when both are transmitted simultaneously |
| **Arbitration field** | Fields that decide bus access: identifier plus RTR (and SRR and IDE in the extended format) |
| **Control field** | IDE, reserved bit(s) and the data length code |
| **DLC** | Data length code, a 4-bit field |
| **Bit stuffing** | Insertion of a complementary bit after five consecutive identical bits |
| **Intermission (IFS)** | Three recessive bits that separate consecutive frames |

ISO 11898-1 also specifies CAN FD frames, which reuse the base and extended identifier layouts but change the control field, data length and CRC (see the CAN FD section below).

---

### The Four Frame Types

| Frame type | Purpose | Carries identifier | Who sends it |
| --- | --- | --- | --- |
| **Data frame** | Transports 0 to 8 bytes of data (classical CAN) | Yes | Producer node |
| **Remote frame** | Requests transmission of the data frame with the same identifier | Yes | Any node that wants the data |
| **Error frame** | Signals a detected error and destroys the frame in progress | No | Any node that detects an error |
| **Overload frame** | Requests additional delay before the next frame | No | A node that needs more processing time |

Data and remote frames are separated from the preceding frame by the 3-bit **intermission**. Error and overload frames may occur inside the normal frame sequence.

---

### Base (Standard) Data Frame

#### Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 290" width="900" height="290" font-family="sans-serif" font-size="11">
<title>CAN Base and Extended Data Frame Layout (svg_diagram)</title>
<text x="450" y="20" text-anchor="middle" font-size="15" font-weight="bold">CAN Base and Extended Data Frame Layout (svg_diagram)</text>
<text x="30" y="44" font-weight="bold">Base format (11-bit identifier)</text>
<rect x="30" y="52" width="34" height="44" fill="#eee" stroke="#333" /><text x="47" y="78" text-anchor="middle">SOF</text><text x="47" y="110" text-anchor="middle" font-size="10">1</text>
<rect x="64" y="52" width="90" height="44" fill="#cfe2ff" stroke="#333" /><text x="109" y="78" text-anchor="middle">Identifier</text><text x="109" y="110" text-anchor="middle" font-size="10">11</text>
<rect x="154" y="52" width="34" height="44" fill="#cfe2ff" stroke="#333" /><text x="171" y="78" text-anchor="middle">RTR</text><text x="171" y="110" text-anchor="middle" font-size="10">1</text>
<rect x="188" y="52" width="34" height="44" fill="#ffe5b4" stroke="#333" /><text x="205" y="78" text-anchor="middle">IDE</text><text x="205" y="110" text-anchor="middle" font-size="10">1</text>
<rect x="222" y="52" width="30" height="44" fill="#ffe5b4" stroke="#333" /><text x="237" y="78" text-anchor="middle">r0</text><text x="237" y="110" text-anchor="middle" font-size="10">1</text>
<rect x="252" y="52" width="50" height="44" fill="#ffe5b4" stroke="#333" /><text x="277" y="78" text-anchor="middle">DLC</text><text x="277" y="110" text-anchor="middle" font-size="10">4</text>
<rect x="302" y="52" width="110" height="44" fill="#fff9c4" stroke="#333" /><text x="357" y="78" text-anchor="middle">Data</text><text x="357" y="110" text-anchor="middle" font-size="10">0 to 64</text>
<rect x="412" y="52" width="80" height="44" fill="#d4edda" stroke="#333" /><text x="452" y="78" text-anchor="middle">CRC</text><text x="452" y="110" text-anchor="middle" font-size="10">15</text>
<rect x="492" y="52" width="30" height="44" fill="#eee" stroke="#333" /><text x="507" y="78" text-anchor="middle">CD</text><text x="507" y="110" text-anchor="middle" font-size="10">1</text>
<rect x="522" y="52" width="40" height="44" fill="#e2d5f5" stroke="#333" /><text x="542" y="78" text-anchor="middle">ACK</text><text x="542" y="110" text-anchor="middle" font-size="10">2</text>
<rect x="562" y="52" width="60" height="44" fill="#eee" stroke="#333" /><text x="592" y="78" text-anchor="middle">EOF</text><text x="592" y="110" text-anchor="middle" font-size="10">7</text>
<rect x="622" y="52" width="40" height="44" fill="#f8f8f8" stroke="#333" /><text x="642" y="78" text-anchor="middle">IFS</text><text x="642" y="110" text-anchor="middle" font-size="10">3</text>
<text x="30" y="150" font-weight="bold">Extended format (29-bit identifier)</text>
<rect x="30" y="158" width="34" height="44" fill="#eee" stroke="#333" /><text x="47" y="184" text-anchor="middle">SOF</text><text x="47" y="216" text-anchor="middle" font-size="10">1</text>
<rect x="64" y="158" width="90" height="44" fill="#cfe2ff" stroke="#333" /><text x="109" y="184" text-anchor="middle">ID A (base)</text><text x="109" y="216" text-anchor="middle" font-size="10">11</text>
<rect x="154" y="158" width="34" height="44" fill="#cfe2ff" stroke="#333" /><text x="171" y="184" text-anchor="middle">SRR</text><text x="171" y="216" text-anchor="middle" font-size="10">1</text>
<rect x="188" y="158" width="34" height="44" fill="#cfe2ff" stroke="#333" /><text x="205" y="184" text-anchor="middle">IDE</text><text x="205" y="216" text-anchor="middle" font-size="10">1</text>
<rect x="222" y="158" width="130" height="44" fill="#cfe2ff" stroke="#333" /><text x="287" y="184" text-anchor="middle">ID B (extension)</text><text x="287" y="216" text-anchor="middle" font-size="10">18</text>
<rect x="352" y="158" width="34" height="44" fill="#cfe2ff" stroke="#333" /><text x="369" y="184" text-anchor="middle">RTR</text><text x="369" y="216" text-anchor="middle" font-size="10">1</text>
<rect x="386" y="158" width="40" height="44" fill="#ffe5b4" stroke="#333" /><text x="406" y="184" text-anchor="middle">r1 r0</text><text x="406" y="216" text-anchor="middle" font-size="10">2</text>
<rect x="426" y="158" width="50" height="44" fill="#ffe5b4" stroke="#333" /><text x="451" y="184" text-anchor="middle">DLC</text><text x="451" y="216" text-anchor="middle" font-size="10">4</text>
<rect x="476" y="158" width="110" height="44" fill="#fff9c4" stroke="#333" /><text x="531" y="184" text-anchor="middle">Data</text><text x="531" y="216" text-anchor="middle" font-size="10">0 to 64</text>
<rect x="586" y="158" width="80" height="44" fill="#d4edda" stroke="#333" /><text x="626" y="184" text-anchor="middle">CRC</text><text x="626" y="216" text-anchor="middle" font-size="10">15</text>
<rect x="666" y="158" width="30" height="44" fill="#eee" stroke="#333" /><text x="681" y="184" text-anchor="middle">CD</text><text x="681" y="216" text-anchor="middle" font-size="10">1</text>
<rect x="696" y="158" width="40" height="44" fill="#e2d5f5" stroke="#333" /><text x="716" y="184" text-anchor="middle">ACK</text><text x="716" y="216" text-anchor="middle" font-size="10">2</text>
<rect x="736" y="158" width="60" height="44" fill="#eee" stroke="#333" /><text x="766" y="184" text-anchor="middle">EOF</text><text x="766" y="216" text-anchor="middle" font-size="10">7</text>
<rect x="796" y="158" width="40" height="44" fill="#f8f8f8" stroke="#333" /><text x="816" y="184" text-anchor="middle">IFS</text><text x="816" y="216" text-anchor="middle" font-size="10">3</text>
<text x="30" y="248" font-size="10">Legend: blue = arbitration field, orange = control field, yellow = data, green = CRC, purple = ACK, grey = fixed recessive delimiters and end fields. Numbers are bit counts (CD = CRC delimiter).</text>
<text x="30" y="266" font-size="10">Bit stuffing applies from SOF to the end of the CRC sequence only. Field widths are not drawn to scale.</text>
</svg>

#### Field-by-Field Description (Base Frame)

| # | Field | Bits | Transmitted value | Purpose |
| --- | --- | --- | --- | --- |
| 1 | **SOF** (Start of Frame) | 1 | Dominant (0) | Marks the beginning. Every idle node hard-synchronizes its bit timing on this falling edge |
| 2 | **Identifier** | 11 | Any, MSB first | Labels the message content. Decides arbitration. Bits ID10 to ID0 |
| 3 | **RTR** (Remote Transmission Request) | 1 | Dominant for data frames, recessive for remote frames | Distinguishes data frame from remote frame |
| 4 | **IDE** (Identifier Extension) | 1 | Dominant (0) | Signals base format |
| 5 | **r0** (reserved) | 1 | Dominant | Reserved for future use. Transmitted dominant, receivers do not check its value in classical CAN 2.0 |
| 6 | **DLC** (Data Length Code) | 4 | 0 to 8 | Number of data bytes (see DLC table) |
| 7 | **Data** | 0 to 64 | Any | 0 to 8 bytes, MSB of each byte first, byte 0 first |
| 8 | **CRC sequence** | 15 | Computed | Error detection over SOF, arbitration, control and data fields |
| 9 | **CRC delimiter** | 1 | Recessive | Fixed form. Separates CRC from ACK |
| 10 | **ACK slot** | 1 | Transmitter sends recessive. Receivers that got the frame correctly overwrite it with dominant | Acknowledges error-free reception by at least one node |
| 11 | **ACK delimiter** | 1 | Recessive | Fixed form |
| 12 | **EOF** (End of Frame) | 7 | Recessive | Fixed form, terminates the frame |
| 13 | **IFS / intermission** | 3 | Recessive | Minimum spacing before the next frame may start |

The *arbitration field* of a base frame is the identifier plus the RTR bit (12 bits). The *control field* is IDE, r0 and DLC (6 bits).

---

### Extended Data Frame

The extended format keeps the same overall structure, but the identifier is split so that an extended frame starts exactly like a base frame for its first 11 identifier bits. That property makes mixed-format arbitration well defined.

| # | Field | Bits | Transmitted value | Purpose |
| --- | --- | --- | --- | --- |
| 1 | **SOF** | 1 | Dominant | Start of frame |
| 2 | **Base identifier (ID A)** | 11 | Any | Most significant 11 bits of the 29-bit identifier |
| 3 | **SRR** (Substitute Remote Request) | 1 | Recessive | Takes the place of the RTR bit of the base format, so an extended frame loses to a base frame with the same first 11 bits |
| 4 | **IDE** | 1 | Recessive (1) | Signals extended format |
| 5 | **Identifier extension (ID B)** | 18 | Any | Least significant 18 bits of the 29-bit identifier |
| 6 | **RTR** | 1 | Dominant for data frames, recessive for remote frames | Distinguishes data from remote frame |
| 7 | **r1, r0** (reserved) | 2 | Dominant | Reserved for future use |
| 8 | **DLC** | 4 | 0 to 8 | Data length code |
| 9 | **Data** | 0 to 64 | Any | 0 to 8 bytes |
| 10 | **CRC sequence** | 15 | Computed | Same polynomial as the base format |
| 11 | **CRC delimiter, ACK slot, ACK delimiter, EOF, IFS** | 1, 1, 1, 7, 3 | As in the base format | Same as the base format |

The 29-bit identifier is composed as:

$$ID_{29} = \left(ID_{A} \ll 18\right) \; | \; ID_{B}$$

where $ID_A$ is the 11-bit base identifier and $ID_B$ is the 18-bit extension. The *arbitration field* of an extended frame is ID A, SRR, IDE, ID B and RTR (32 bits). The *control field* is r1, r0 and DLC (6 bits).

---

### Base versus Extended: Side by Side

| Property | Base (standard) | Extended |
| --- | --- | --- |
| Identifier length | 11 bits | 29 bits (11 + 18) |
| Number of distinct identifiers | 2048 ($2^{11}$) | 536,870,912 ($2^{29}$) |
| IDE bit | Dominant (0) | Recessive (1) |
| Bit after ID A | RTR | SRR (fixed recessive) |
| Reserved bits | r0 | r1 and r0 |
| Arbitration field length | 12 bits | 32 bits |
| Control field length | 6 bits (IDE, r0, DLC) | 6 bits (r1, r0, DLC) |
| Bits from SOF through CRC (no data) | 34 | 54 |
| Overhead compared with the other format | Lower (shorter frame) | 20 bits longer |
| Typical use | Small networks, CANopen, simple embedded systems | Large systems with structured IDs: SAE J1939, ISOBUS, NMEA 2000 |

**Frame overhead constant.** Counting all bits from SOF through the end of the intermission, a frame with $n$ data bytes has $g + 8n + 13$ bits before stuffing. Here $g = 34$ for base frames and $g = 54$ for extended frames, and the constant 13 covers CRC delimiter (1), ACK slot and delimiter (2), EOF (7) and intermission (3).

---

### Identifier and Arbitration

#### How Arbitration Works

All nodes with a pending message start transmitting when the bus is idle. Each transmitter reads the bus while it sends. A node that transmits a **recessive** bit but reads **dominant** has lost arbitration. It stops transmitting and becomes a receiver of the winning frame. The winner never notices the conflict. Because the dominant bit (0) wins, the **lowest numeric identifier has the highest priority**.

#### Mixed Base and Extended Arbitration

Base and extended frames on the same bus compete correctly because of the frame layout:

1. Both frames send SOF, then the first 11 identifier bits. If those bits differ, the lower value wins regardless of format.
2. If the first 11 bits are equal, the next bit decides. The base frame sends RTR (dominant for a data frame), while the extended frame sends SRR (recessive). **The base frame wins.**
3. If the base frame is a remote frame (RTR recessive), both send recessive at that bit. The following IDE bit then decides: the base frame sends dominant, the extended frame sends recessive, so the **base remote frame still wins**.

So the effective priority of a base frame with identifier $X$ corresponds to the 29-bit value $X \ll 18$, and it beats every extended frame that shares those 11 leading bits.

```mermaid
flowchart TD
    A[Both nodes send SOF and 11 identifier bits] --> B{Bits equal for all 11?}
    B -- No --> C[Lower value wins arbitration, regardless of format]
    B -- Yes --> D[Next bit: base sends RTR, extended sends SRR = recessive]
    D --> E{Base frame is a data frame?}
    E -- Yes --> F[RTR dominant vs SRR recessive: base data frame wins]
    E -- No, remote frame --> G[Both recessive, IDE decides]
    G --> H[Base IDE dominant vs extended IDE recessive: base remote frame wins]
```

**Example**

A base data frame with ID `0x123` and an extended frame whose 29-bit ID begins with the same 11 bits (`0x123 << 18 | 0x00001 = 0x048C0001`) start together. The 11 identifier bits match. At the twelfth bit after SOF, the base frame sends a dominant RTR and the extended frame sends a recessive SRR, so the base frame wins and the extended frame is retransmitted later.

Two design rules follow:

- An identifier value is only unique **together with the IDE bit**. A base ID `0x123` and an extended ID `0x123` are different messages, and software must carry the format flag.
- Two nodes must never transmit frames with the same identifier and format but different data, because they can both keep winning arbitration and then cause bit errors in the data field.

---

### DLC and Data Field

The 4-bit DLC encodes the number of data bytes. Bits are transmitted MSB first.

| DLC (decimal) | Data bytes in classical CAN |
| --- | --- |
| 0 to 8 | Equal to the DLC value |
| 9 to 15 | 8 bytes (ISO 11898-1 permits values above 8 to mean 8 bytes, and controllers differ in whether they transmit them) [Unverified, controller-specific] |

Data field rules:

- Bytes are sent in order (byte 0 first), and each byte is sent MSB first. How multi-byte signals are laid out across bytes (little-endian "Intel" or big-endian "Motorola" order) is decided by the higher-layer protocol or signal database, not by the CAN frame format.
- A frame with DLC = 0 has no data field, and the CRC directly follows the DLC.
- The data field content is not interpreted by the data link layer.

---

### Remote Frames

A **remote frame** has the same layout as a data frame with two differences: the **RTR bit is recessive** and there is **no data field**. Its DLC field carries the length of the data frame being requested (the length is not enforced by the bus).

- A remote frame and a data frame with the same identifier and format compete on the bus. At the RTR bit the data frame sends dominant and the remote frame sends recessive, so the data frame wins. This lets a producer answer a request even when it collides with it.
- Remote frames have drawbacks: they cannot be filtered by data content, the responder must be configured to answer them, and they are prohibited in CAN FD. Most modern protocols avoid them, including CANopen, which deprecated RTR-based communication for new designs [Unverified, consult CiA 301 for the exact status].

---

### CRC Sequence

The 15-bit CRC uses the generator polynomial:

$$G(x) = x^{15} + x^{14} + x^{10} + x^{8} + x^{7} + x^{4} + x^{3} + 1 \qquad (\text{hex } \texttt{0x4599})$$

- **Coverage:** SOF, arbitration field, control field and data field (if present), taken from the **destuffed** bit stream. Stuff bits are not included in the CRC calculation.
- **Result:** a shift register that starts at zero and processes each bit. After the last data bit, its 15-bit content is transmitted as the CRC sequence, MSB first.
- **Detection capability:** the code has a Hamming distance of 6 for the frame lengths of classical CAN, so up to five randomly distributed bit errors in a frame are detected, together with burst errors up to 15 bits long [Unverified for specific residual error probabilities, which depend on the error model].
- **Receiver check:** the receiver computes the CRC over the received bits and compares it with the received sequence. If the sequences differ, it reports a CRC error after the ACK delimiter and sends an error frame (it does not send the ACK, so the transmitter also notices).

The shift-register procedure, for each incoming bit `b`:



```
crcnxt = b XOR crc[14]
crc    = (crc << 1) AND 0x7FFF
if crcnxt = 1: crc = crc XOR 0x4599
```

A useful property: if the transmitted CRC bits are fed through the same register after the message bits, the register ends at zero.

---

### Bit Stuffing

The CAN bit stream uses NRZ coding, which has no edges during long runs of equal bits. To keep every node synchronized, the transmitter inserts a **stuff bit of opposite polarity after five consecutive bits of equal value**.

- Stuffing applies from **SOF through the end of the CRC sequence**. The CRC delimiter, ACK field, EOF and intermission are not stuffed.
- Stuff bits **count toward the next run**. After the stuff bit, the run counter restarts at 1 with the stuff bit's value.
- If the last five CRC bits are equal, a stuff bit is inserted after them, before the CRC delimiter.
- A receiver removes the stuff bits. Six consecutive equal bits inside the stuffed region are a **stuff error**.

**Example**

A raw sequence `0 0 0 0 0 0 1 1 1 1 1 1` becomes `0 0 0 0 0 [1] 0 1 1 1 1 1 [0] 1`, where the bracketed bits are inserted. After five zeros a 1 is stuffed. That stuff bit starts a new run of length one, followed by a real 0 and so on.

**Frame length with stuffing.** Let $g + 8n$ be the number of bits from SOF through the CRC, then the worst case (a pattern that forces a stuff bit as often as possible, once per four original bits after the first five) is:

$$N_{stuff,max} = \left\lfloor \frac{g + 8n - 1}{4} \right\rfloor$$



$$L_{unstuffed} = g + 8n + 13 \qquad L_{worst} = g + 8n + 13 + \left\lfloor \frac{g + 8n - 1}{4} \right\rfloor$$



---

### ACK Field, Frame End and Interframe Space

**ACK slot.** The transmitter sends a recessive bit. Every receiving node that received the frame **without error up to the CRC delimiter** (including a matching CRC) drives the ACK slot dominant. The transmitter then reads a dominant bit. If the slot stays recessive, the transmitter signals an **acknowledgment error**. The ACK means "at least one node received the frame correctly". It does not tell the sender that a particular receiver got the message, so applications that need that guarantee add their own confirmation mechanism.

**End of Frame.** Seven recessive bits terminate the frame. A dominant bit inside the EOF field is a form error, with a special case at the last EOF bit: a receiver that sees a dominant seventh bit does not treat it as an error and reacts with an overload frame, while the transmitter treats it as an error [Unverified, check ISO 11898-1 for the exact rule set].

**Interframe space.**

| Part | Length | Content |
| --- | --- | --- |
| Intermission | 3 bits | Recessive. No node may start a data or remote frame. A dominant bit at the third intermission bit is interpreted as SOF by nodes with pending messages |
| Suspend transmission | 8 bits | Recessive. Added only for **error passive** nodes that were the transmitter of the previous frame, giving other nodes priority access |
| Bus idle | Any length | Recessive. Any node may begin transmission |

---

### Error Frames and Overload Frames

**Error frame.** A node that detects an error transmits an error frame, which consists of an **error flag** and an **error delimiter**:

| Part | Length | Description |
| --- | --- | --- |
| Error flag (active) | 6 dominant bits | Deliberately violates the stuffing rule, so every node notices the error and discards the frame |
| Error flag (passive) | 6 recessive bits | Sent by error-passive nodes, which cannot force other nodes to discard a frame |
| Superposition of flags | Up to 6 more bits | Other nodes that detect the error respond with their own error flags, so the total dominant sequence can reach 12 bits |
| Error delimiter | 8 recessive bits | Ends the error frame |

The transmitter automatically retransmits the frame after the error frame and intermission.

**Overload frame.** It has the same structure as an error frame (6 dominant flag bits followed by an 8-bit recessive delimiter) but is generated when a node needs more time between frames, or when it detects a dominant bit in the intermission or at the last bit of EOF. A limited number of consecutive overload frames is permitted. Overload frames are rare in modern controllers.

**Error checking by field:**

| Error type | Where it is detected |
| --- | --- |
| Bit error | Any transmitted bit outside arbitration and the ACK slot, when the bus level differs from the transmitted level |
| Stuff error | SOF through CRC sequence, six equal consecutive bits |
| CRC error | Compared after the CRC delimiter |
| Form error | CRC delimiter, ACK delimiter, EOF, and error or overload delimiters contain an illegal bit |
| Acknowledgment error | Transmitter reads a recessive ACK slot |

---

### Frame Length, Duration and Efficiency

The tables count bits from SOF through the end of the 3-bit intermission, using the formulas above.

#### Bit Counts

| Data bytes $n$ | Base, no stuffing | Base, worst case | Extended, no stuffing | Extended, worst case |
| --- | --- | --- | --- | --- |
| 0 | 47 | 55 | 67 | 80 |
| 1 | 55 | 65 | 75 | 90 |
| 2 | 63 | 75 | 83 | 100 |
| 3 | 71 | 85 | 91 | 110 |
| 4 | 79 | 95 | 99 | 120 |
| 5 | 87 | 105 | 107 | 130 |
| 6 | 95 | 115 | 115 | 140 |
| 7 | 103 | 125 | 123 | 150 |
| 8 | 111 | 135 | 131 | 160 |

#### Worst-Case Duration

Duration is $t = L_{worst} \cdot T_{bit}$. Some examples:

| Frame | Worst-case bits | At 1 Mbit/s | At 500 kbit/s | At 250 kbit/s |
| --- | --- | --- | --- | --- |
| Base, 0 bytes | 55 | 55 µs | 110 µs | 220 µs |
| Base, 2 bytes | 75 | 75 µs | 150 µs | 300 µs |
| Base, 8 bytes | 135 | 135 µs | 270 µs | 540 µs |
| Extended, 0 bytes | 80 | 80 µs | 160 µs | 320 µs |
| Extended, 8 bytes | 160 | 160 µs | 320 µs | 640 µs |

#### Efficiency

Protocol efficiency is the payload bit count divided by the total bits on the bus:

$$\eta = \frac{8n}{L}$$

For $n = 8$: base frames reach $\dfrac{64}{111} \approx 57.7\ \%$ without stuffing and $\dfrac{64}{135} \approx 47.4\ \%$ in the worst case. Extended frames reach $\dfrac{64}{131} \approx 48.9\ \%$ and $\dfrac{64}{160} = 40\ \%$. Small payloads are much less efficient, and a 1-byte payload in a base frame is only about 12 % efficient without stuffing ($\dfrac{8}{55}$ is $14.5\ \%$ when computed from the 55 bits above).

These figures are inputs to bus load and response-time analysis. Real average lengths are between the unstuffed and worst-case values because typical data do not produce worst-case stuffing.

---

### How a Receiver Recognizes the Format

```mermaid
flowchart TD
    A[Bus idle, dominant edge] --> B[SOF: hard synchronization]
    B --> C[Read 11 identifier bits, destuffing]
    C --> D[Read next bit: RTR or SRR]
    D --> E[Read IDE bit]
    E --> F{IDE dominant?}
    F -- Yes, base format --> G[Previous bit was RTR: data or remote frame]
    G --> H[Read r0, DLC, data if RTR dominant]
    F -- No, extended format --> I[Previous bit was SRR]
    I --> J[Read 18 identifier extension bits, then RTR]
    J --> K[Read r1, r0, DLC, data if RTR dominant]
    H --> L[Read 15 CRC bits, check CRC]
    K --> L
    L --> M[Check CRC delimiter, drive ACK if valid, check ACK delimiter and EOF]
```

The receiver cannot know whether the bit after the base identifier is RTR or SRR until it has read the IDE bit that follows. This is why the extended format keeps SRR recessive and IDE recessive, so it stays consistent with the base layout up to that point.

---

### Worked Bit-Level Example

**Example**

Build a base data frame with identifier `0x123`, two data bytes `0x11 0x22`.

Field by field, before stuffing:

| Field | Bits |
| --- | --- |
| SOF | `0` |
| Identifier `0x123` | `00100100011` |
| RTR, IDE, r0 | `0 0 0` |
| DLC = 2 | `0010` |
| Data byte `0x11` | `00010001` |
| Data byte `0x22` | `00100010` |
| CRC-15 over the 35 preceding bits | `000010010110111` (`0x04B7`) |

That is 50 bits from SOF through the CRC. Stuffing inserts a `1` after the five zeros at the end of the r0/DLC region (RTR, IDE, r0, DLC3, DLC2 are all zero), and another `1` after five zeros that span the end of the second data byte and the start of the CRC. The result is 52 bits, followed by the 13-bit tail (CRC delimiter, ACK slot, ACK delimiter, EOF, intermission) for a total of 65 bits.

The script below reproduces the calculation, and it also splits a 29-bit identifier into its base and extension parts.

```python
#!/usr/bin/env python3
"""Build classical CAN frame bit streams: CRC-15, bit stuffing, frame length."""

CRC15_POLY = 0x4599


def int_to_bits(value, width):
    return [(value >> i) & 1 for i in range(width - 1, -1, -1)]


def crc15(bits):
    crc = 0
    for b in bits:
        crcnxt = b ^ ((crc >> 14) & 1)
        crc = (crc \<\< 1) & 0x7FFF
        if crcnxt:
            crc ^= CRC15_POLY
    return crc


def stuff(bits):
    """Insert a complementary bit after five equal bits (stuff bits count in later runs)."""
    out, run_val, run_len = [], None, 0
    for b in bits:
        out.append(b)
        if b == run_val:
            run_len += 1
        else:
            run_val, run_len = b, 1
        if run_len == 5:
            s = 1 - b
            out.append(s)
            run_val, run_len = s, 1
    return out


def build_base_frame(can_id, data, rtr=False):
    bits = [0]                                     # SOF
    bits += int_to_bits(can_id, 11)                # identifier
    bits += [1 if rtr else 0, 0, 0]                # RTR, IDE (base = dominant), r0
    bits += int_to_bits(len(data), 4)              # DLC
    for byte in data:
        bits += int_to_bits(byte, 8)
    crc = crc15(bits)
    return bits + int_to_bits(crc, 15), crc


def build_extended_frame(can_id29, data, rtr=False):
    bits = [0]                                     # SOF
    bits += int_to_bits(can_id29 \>\> 18, 11)        # base identifier (ID A)
    bits += [1, 1]                                 # SRR (recessive), IDE (recessive)
    bits += int_to_bits(can_id29 & 0x3FFFF, 18)    # identifier extension (ID B)
    bits += [1 if rtr else 0, 0, 0]                # RTR, r1, r0
    bits += int_to_bits(len(data), 4)
    for byte in data:
        bits += int_to_bits(byte, 8)
    crc = crc15(bits)
    return bits + int_to_bits(crc, 15), crc


def split_extended(can_id29):
    return can_id29 >> 18, can_id29 & 0x3FFFF


def decode_j1939(can_id29):
    prio = (can_id29 >> 26) & 0x7
    dp = (can_id29 >> 24) & 0x1
    pf = (can_id29 >> 16) & 0xFF
    ps = (can_id29 >> 8) & 0xFF
    sa = can_id29 & 0xFF
    pgn = (dp << 16) | (pf << 8) | (ps if pf >= 240 else 0)
    return prio, pgn, sa


if __name__ == "__main__":
    can_id, data = 0x123, [0x11, 0x22]
    bits, crc = build_base_frame(can_id, data)
    stuffed = stuff(bits)
    tail = 1 + 2 + 7 + 3        # CRC delimiter, ACK slot + delimiter, EOF, intermission
    total = len(stuffed) + tail

    print(f"CAN base frame: ID=0x{can_id:03X} DLC={len(data)} data={' '.join(f'{b:02X}' for b in data)}")
    print(f"CRC-15 over SOF..data  : 0x{crc:04X}")
    print(f"CRC self-check (0 = OK): 0x{crc15(bits):04X}")
    print(f"Bits before stuffing   : {len(bits)} (SOF..CRC)")
    print(f"Stuff bits inserted    : {len(stuffed) - len(bits)}")
    print(f"Bits after stuffing    : {len(stuffed)}")
    print(f"Total incl. tail + IFS : {total} bits")
    print(f"Duration at 500 kbit/s : {total * 2.0:.1f} us")
    print("Stuffed SOF..CRC       : " + "".join(map(str, stuffed)))

    ext_id = 0x18FEF100
    base_part, ext_part = split_extended(ext_id)
    prio, pgn, sa = decode_j1939(ext_id)
    print(f"Extended ID 0x{ext_id:08X} -> base part 0x{base_part:03X}, extension 0x{ext_part:05X}")
    print(f"J1939: priority {prio}, PGN 0x{pgn:04X} ({pgn}), source address 0x{sa:02X}")
```

**Output**



```
CAN base frame: ID=0x123 DLC=2 data=11 22
CRC-15 over SOF..data  : 0x04B7
CRC self-check (0 = OK): 0x0000
Bits before stuffing   : 50 (SOF..CRC)
Stuff bits inserted    : 2
Bits after stuffing    : 52
Total incl. tail + IFS : 65 bits
Duration at 500 kbit/s : 130.0 us
Stuffed SOF..CRC       : 0001001000110000011000010001001000100000110010110111
Extended ID 0x18FEF100 -> base part 0x63F, extension 0x2F100
J1939: priority 6, PGN 0xFEF1 (65265), source address 0x00
```

The unstuffed length matches the formula $g + 8n + 13 = 34 + 16 + 13 = 63$ bits, and the two stuff bits raise it to 65. The worst-case bound for this frame is 75 bits, so the actual frame is well below it.

---

### Identifier Assignment Conventions

The frame format only defines the identifier size. Meaning is assigned by higher-layer protocols or by the system designer.

#### CANopen COB-ID (11-bit)

CANopen splits the base identifier into a **function code** (4 bits) and a **node ID** (7 bits). Lower function codes mean higher priority.

| Object | COB-ID (hex) | Notes |
| --- | --- | --- |
| NMT command | `000` | Network management, highest priority |
| SYNC | `080` | Synchronization message |
| EMERGENCY | `080 + node ID` | Error reports |
| TPDO1 / RPDO1 | `180 + node ID` / `200 + node ID` | Process data (defaults) |
| SDO response (server to client) | `580 + node ID` | Configuration |
| SDO request (client to server) | `600 + node ID` | Configuration |
| Heartbeat / node guarding | `700 + node ID` | Liveness monitoring |

#### SAE J1939 (29-bit)

| Field | Bits | Meaning |
| --- | --- | --- |
| Priority | 3 (bits 28 to 26) | 0 highest, 7 lowest |
| Reserved / extended data page | 1 | Set to 0 in typical use |
| Data page | 1 | Extends the PGN space |
| PDU format (PF) | 8 | Below 240: peer-to-peer (PS is the destination address). 240 and above: broadcast (PS is a group extension) |
| PDU specific (PS) | 8 | Destination address or group extension |
| Source address (SA) | 8 | Address of the sending node |

The decoded example `0x18FEF100` has priority 6, PF `0xFE`, PS `0xF1` and source address `0x00`, so its parameter group number (PGN) is `0xFEF1`, which is a broadcast PGN.

Design rules for identifier planning:

1. Place time-critical or safety-relevant messages at low identifier values.
2. Group related messages so that a mask filter can select them with one filter entry.
3. Assign each identifier to exactly one transmitter.
4. Reserve ranges for network management, diagnostics and bootloaders.
5. Document every identifier, format and cycle time in a communication matrix or signal database.

---

### Acceptance Filtering and Software Representation

CAN controllers reduce CPU load by filtering frames in hardware. A filter entry has a **code** and a **mask**, and the format bit is part of the match:

$$\text{accept} \iff \left(ID \mathbin{\&} mask\right) = \left(code \mathbin{\&} mask\right) \;\wedge\; IDE = IDE_{filter}$$

A mask bit of 1 means the identifier bit must match the code, and a 0 means "don't care". Configure separate filters for base and extended frames, since a base ID and an extended ID with the same numeric value are different messages.

#### Linux SocketCAN Representation

SocketCAN carries the format and frame type inside the 32-bit `can_id` field of `struct can_frame`:

```c
#define CAN_EFF_FLAG 0x80000000U   /* extended frame format (29-bit ID) */
#define CAN_RTR_FLAG 0x40000000U   /* remote transmission request */
#define CAN_ERR_FLAG 0x20000000U   /* error message frame */
#define CAN_SFF_MASK 0x000007FFU   /* base frame: 11-bit ID mask */
#define CAN_EFF_MASK 0x1FFFFFFFU   /* extended frame: 29-bit ID mask */

struct can_frame {
    canid_t can_id;   /* ID plus EFF, RTR and ERR flags */
    __u8    len;      /* payload length 0..8 (older kernels: can_dlc) */
    __u8    __pad;
    __u8    __res0;
    __u8    len8_dlc; /* optional DLC for length 8 frames */
    __u8    data[8] __attribute__((aligned(8)));
};
```

#### Command Line and Python

```bash
# Base frame: 3 hex digits for the ID
cansend can0 123#1122
# Extended frame: 8 hex digits for the ID
cansend can0 18FEF100#FFFFFFFFFFFFFFFF
# Remote frame
cansend can0 123#R
candump can0                    # example line: can0  123   [2]  11 22
```

```python
import can

bus = can.Bus(channel="can0", interface="socketcan")   # older versions use bustype="socketcan"

base = can.Message(arbitration_id=0x123, is_extended_id=False, data=[0x11, 0x22])
ext = can.Message(arbitration_id=0x18FEF100, is_extended_id=True, data=[0xFF] * 8)
remote = can.Message(arbitration_id=0x123, is_extended_id=False, is_remote_frame=True, dlc=2)

for m in (base, ext, remote):
    bus.send(m)

# Filter: accept only base frames 0x120..0x12F
bus.set_filters([{"can_id": 0x120, "can_mask": 0x7F0, "extended": False}])
bus.shutdown()
```

---

### CAN FD Frame Differences

CAN FD reuses the base and extended identifier layouts but redefines the control field, the data length and the CRC. It keeps arbitration at the nominal bit rate and can switch to a faster bit rate for the data phase.

| Field | Classical CAN | CAN FD |
| --- | --- | --- |
| Position of the former reserved bit | r0 (base) / r1 (extended) | **FDF** (also called EDL): recessive marks an FD frame |
| Next reserved bit | r0 | **res** (reserved, dominant) |
| Bit rate switch | None | **BRS**: recessive switches to the data bit rate |
| Error state | None | **ESI**: transmitter reports its error state |
| RTR and SRR | Present | Replaced by dominant **RRS** bits, so remote frames do not exist |
| DLC codes 9 to 15 | Mean 8 bytes | 12, 16, 20, 24, 32, 48, 64 bytes |
| Maximum data | 8 bytes | 64 bytes |
| CRC | 15 bits | 17 bits (payload up to 16 bytes) or 21 bits (longer payloads), with fixed stuff bits in the CRC field and a stuff count |
| Bit stuffing | Dynamic in the frame | Dynamic up to the CRC field, then fixed stuff bits inside the CRC sequence |

Both FD frame variants keep the IDE bit convention (dominant for base, recessive for extended). A controller that supports only classical CAN treats an FD frame as an error unless it is FD-tolerant. CAN XL uses a further different frame layout for payloads up to 2048 bytes [Unverified, details in ISO 11898-1 and the CiA CAN XL specifications].

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Ignoring the format flag when handling identifiers | Base ID `0x123` and extended ID `0x123` are confused | Store the IDE flag with every ID, use the flag bits of the API |
| Two nodes transmitting the same identifier | Bit errors in the data field, error frames | Assign each ID to one transmitter |
| Assuming a fixed frame length | Bus load and latency computed too low | Use worst-case stuffing lengths in timing analysis |
| Treating the ACK as delivery confirmation | Data loss undetected when the intended receiver is off | Add application-level acknowledgment or heartbeat monitoring |
| Mixing 2.0A-only controllers with extended traffic | Error frames on every extended message | Use 2.0B-capable controllers on the whole bus |
| Mixing classical-only and FD frames | Classical nodes generate errors on FD frames | Use FD-tolerant or FD-capable transceivers and controllers |
| Using DLC above 8 in classical CAN without checking the controller | Unexpected behavior between different controllers | Keep DLC at 8 for full-length frames |
| Overusing remote frames | Extra bus load and data consistency problems | Use cyclic or event-triggered data frames instead |
| Poorly chosen priorities | Low-priority messages starved during bursts | Plan identifiers by deadline, and analyze worst-case response times |
| Ignoring stuffing in a frame decoder | Misaligned fields when analyzing raw bits | Destuff SOF through CRC before parsing |

---

### Conclusion

CAN's frame formats are compact and tightly engineered. The base format uses an 11-bit identifier and the extended format a 29-bit identifier assembled from an 11-bit base and an 18-bit extension, and both share the same control, data, CRC, acknowledgment and end fields. Arbitration works because the identifier is transmitted first, MSB first, on a bus where dominant overrides recessive, and the SRR and IDE bits make mixed-format arbitration consistent. The 15-bit CRC, bit stuffing, fixed-form delimiters and the ACK slot give the frame its error detection and synchronization properties, while stuffing makes the real frame length data-dependent. Understanding the exact field layout allows correct filter configuration, accurate bus-load and latency analysis, reliable identifier design and effective troubleshooting with raw captures. CAN FD and CAN XL keep the identifier concepts and change the control field, payload and CRC to reach higher throughput.

**Related Topics**

- CAN Arbitration and Message Priority Analysis
- CAN Bit Timing, Bit Stuffing and Synchronization
- CAN Error Handling, Error Counters and Bus-Off
- CAN CRC Polynomials and Error Detection Capability
- CAN FD Frame Format, Bit Rate Switching and CRC
- CAN XL Frame Format
- CAN Acceptance Filtering and Mailbox Design
- CANopen COB-ID Assignment and Object Dictionary
- SAE J1939 Parameter Group Numbers and Address Claiming
- ISO-TP (ISO 15765-2) Segmentation over CAN Frames
- CAN Bus Load and Worst-Case Response Time Analysis
- CAN Signal Databases (DBC, ARXML) and Byte Order
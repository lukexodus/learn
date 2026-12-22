## CAN Frame Types


### Overview

The Controller Area Network (CAN) data link layer (ISO 11898-1) defines four frame types. Each serves a distinct purpose on the shared bus:

| Frame type | Purpose | Sent by |
| --- | --- | --- |
| **Data frame** | Carries application data (0 to 8 bytes in classical CAN) from a transmitter to all nodes | Any node that has data to send |
| **Remote frame** | Requests transmission of a data frame with the same identifier | Any node that wants data |
| **Error frame** | Signals that a node has detected an error, destroying the current frame so it can be retransmitted | Any node that detects an error |
| **Overload frame** | Requests an additional delay between frames | A node that is not yet ready to receive the next frame |

CAN is a broadcast, message-oriented protocol. A frame carries an **identifier** that names the content (for example "engine speed") and sets the priority, rather than a destination address. All nodes receive every frame, and acceptance filters select the relevant ones.

**Key Points**

- Data and remote frames exist in two formats: **base** (11-bit identifier, CAN 2.0A) and **extended** (29-bit identifier, CAN 2.0B). The two coexist on one bus.
- Data frames and remote frames start with a Start of Frame bit and end with a 7-bit End of Frame. Error and overload frames use a special flag-plus-delimiter structure that deliberately violates the bit-stuffing rule.
- Bit stuffing (a complementary bit inserted after five identical bits) applies from SOF to the end of the CRC sequence. It does not apply to the CRC delimiter, ACK field, EOF, intermission, or error and overload frames.
- Remote frames are seldom used in modern designs. CAN FD removes them entirely.
- Field widths and behaviours below follow ISO 11898-1 and the Bosch CAN 2.0 specification. Confirm against the current standard and the controller reference manual.

### Bus Fundamentals Used by the Frames

#### Dominant and Recessive Levels

The bus has two logical states. **Dominant** (logical 0) overrides **recessive** (logical 1), so a dominant bit from any node makes the bus dominant. This wired-AND behaviour supports arbitration and acknowledgement, and it is what allows an error flag to destroy any other transmission in progress.

#### Bus Idle and Intermission

After every frame, the bus carries a 3-bit recessive **intermission** (IFS). After intermission, a node with pending data may start a new frame, and the bus is considered idle until a dominant bit (SOF) appears.

```mermaid
flowchart LR
    A["Bus idle"] --> B["Data or remote frame"]
    B --> C["Intermission, 3 bits"]
    C --> A
    B -- "Error detected" --> D["Error frame"]
    D --> C
    B -- "Overload condition" --> E["Overload frame"]
    E --> C
```

### Data Frame

The data frame is the workhorse of CAN. It carries up to 8 data bytes in classical CAN.

#### Base Format Layout (11-bit Identifier)

| Field | Length (bits) | Value or function |
| --- | --- | --- |
| Start of Frame (SOF) | 1 | Dominant. Hard-synchronizes all nodes |
| Identifier (ID) | 11 | Message name and priority, sent MSB first |
| RTR | 1 | Remote Transmission Request. **Dominant** in a data frame |
| IDE | 1 | Identifier Extension. **Dominant** for base format |
| r0 | 1 | Reserved, transmitted dominant |
| DLC | 4 | Data Length Code, 0 to 8 bytes |
| Data field | 0 to 64 | 0 to 8 bytes, MSB first within each byte |
| CRC sequence | 15 | Cyclic redundancy check |
| CRC delimiter | 1 | Recessive |
| ACK slot | 1 | Transmitter sends recessive. Receivers that got the frame correctly overwrite with dominant |
| ACK delimiter | 1 | Recessive |
| End of Frame (EOF) | 7 | Seven recessive bits |
| Intermission (IFS) | 3 | Three recessive bits |

The control field consists of IDE, r0, and DLC (6 bits in the base format).

#### Extended Format Layout (29-bit Identifier)

| Field | Length (bits) | Value or function |
| --- | --- | --- |
| SOF | 1 | Dominant |
| Base ID | 11 | The 11 most significant identifier bits |
| SRR | 1 | Substitute Remote Request, **recessive**. Takes the place of the RTR bit position |
| IDE | 1 | **Recessive** for extended format |
| Extended ID | 18 | The 18 least significant identifier bits |
| RTR | 1 | Dominant in a data frame |
| r1, r0 | 2 | Reserved, transmitted dominant |
| DLC | 4 | Data length code |
| Data field | 0 to 64 | Payload |
| CRC, delimiter, ACK, EOF, IFS | 15 + 1 + 2 + 7 + 3 | As in the base format |

Because SRR and IDE are recessive in the extended format, a base frame beats an extended frame that shares the same first 11 identifier bits: at the IDE position the base frame sends dominant and wins arbitration.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" role="img">
<title>CAN Base Data Frame Layout (svg_diagram)</title>
<rect x="0" y="0" width="900" height="330" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">CAN Base Data Frame Layout (svg_diagram)</text>
<rect x="20" y="70" width="36" height="60" fill="#fdecea" stroke="#333333" stroke-width="2" />
<text x="38" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SOF</text>
<text x="38" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">1</text>
<rect x="56" y="70" width="110" height="60" fill="#e8f2ff" stroke="#333333" stroke-width="2" />
<text x="111" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Identifier</text>
<text x="111" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">11</text>
<rect x="166" y="70" width="34" height="60" fill="#fff6cf" stroke="#333333" stroke-width="2" />
<text x="183" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">RTR</text>
<text x="183" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">1</text>
<rect x="200" y="70" width="60" height="60" fill="#fff6cf" stroke="#333333" stroke-width="2" />
<text x="230" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">IDE, r0</text>
<text x="230" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">2</text>
<rect x="260" y="70" width="44" height="60" fill="#fff6cf" stroke="#333333" stroke-width="2" />
<text x="282" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">DLC</text>
<text x="282" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">4</text>
<rect x="304" y="70" width="230" height="60" fill="#e6f4e6" stroke="#333333" stroke-width="2" />
<text x="419" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Data field</text>
<text x="419" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">0 to 64 bits</text>
<rect x="534" y="70" width="110" height="60" fill="#f3e5f5" stroke="#333333" stroke-width="2" />
<text x="589" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CRC sequence</text>
<text x="589" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">15</text>
<rect x="644" y="70" width="30" height="60" fill="#f3e5f5" stroke="#333333" stroke-width="2" />
<text x="659" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">CD</text>
<rect x="674" y="70" width="44" height="60" fill="#ffe0b2" stroke="#333333" stroke-width="2" />
<text x="696" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ACK</text>
<text x="696" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">slot + del</text>
<rect x="718" y="70" width="90" height="60" fill="#e0e0e0" stroke="#333333" stroke-width="2" />
<text x="763" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">EOF</text>
<text x="763" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">7 recessive</text>
<rect x="808" y="70" width="72" height="60" fill="#f5f5f5" stroke="#333333" stroke-width="2" />
<text x="844" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IFS</text>
<text x="844" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">3</text>
<line x1="20" y1="160" x2="644" y2="160" stroke="#c0392b" stroke-width="3" />
<line x1="20" y1="154" x2="20" y2="166" stroke="#c0392b" stroke-width="3" />
<line x1="644" y1="154" x2="644" y2="166" stroke="#c0392b" stroke-width="3" />
<text x="332" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">Bit-stuffed region: SOF to end of CRC sequence</text>
<line x1="200" y1="215" x2="304" y2="215" stroke="#333333" stroke-width="2" />
<text x="252" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Control field (6 bits)</text>
<line x1="56" y1="262" x2="200" y2="262" stroke="#333333" stroke-width="2" />
<text x="128" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Arbitration field (12 bits: ID + RTR)</text>
<text x="650" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">CD = CRC delimiter. ACK slot sent recessive by the transmitter,</text>
<text x="650" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">overwritten dominant by every receiver that got the frame correctly.</text>
</svg>

#### Field-by-Field Details

**Arbitration field.** The identifier (plus RTR, or SRR and IDE in the extended format) decides which node wins when several start at once. A node that sends recessive but reads dominant stops transmitting and becomes a receiver. The lowest numerical identifier wins, without any delay or corruption of the winning frame.

**Control field.** The DLC encodes the number of data bytes. In classical CAN, DLC values 0 to 8 give that number of bytes, and values 9 to 15 are interpreted as 8 bytes (a transmitter should not send them, but receivers accept them).

**Data field.** Contains 0 to 8 bytes, each sent MSB first. Byte order inside multi-byte signals is a convention of the higher-layer protocol, not of CAN.

**CRC field.** A 15-bit CRC computed over SOF, arbitration field, control field, and data field (before stuffing) using the generator polynomial:

$$G(x)=x^{15}+x^{14}+x^{10}+x^{8}+x^{7}+x^{4}+x^{3}+1$$

The code has a Hamming distance of 6 for frames up to the maximum classical length, so up to five randomly distributed bit errors are detected. The CRC delimiter that follows is a single recessive bit.

**ACK field.** The transmitter sends the ACK slot recessive. Every receiver that has received the frame without a CRC or format error drives the slot dominant. The transmitter therefore knows that *at least one* node received the frame correctly. It does not learn whether *all* intended receivers got it. If the slot stays recessive, the transmitter treats it as an **ACK error**.

**End of Frame.** Seven recessive bits. The last bit of the EOF has special handling (see Error Handling below).

#### Worked Example: Building a Data Frame

**Example**

Transmit a base-format data frame with identifier 0x123 and two data bytes 0xA5 0x5A, and compute the CRC.

| Field | Value |
| --- | --- |
| ID (11 bits) | 0x123 = 001 0010 0011 |
| RTR | 0 (dominant, data frame) |
| IDE | 0 (base format) |
| r0 | 0 |
| DLC | 2 = 0010 |
| Data | 0xA5, 0x5A |

The Python script below computes the 15-bit CRC over the unstuffed bit stream (SOF through the data field), then applies bit stuffing to the stuffed region and reports the resulting lengths.

```python
def crc15(bits):
    crc = 0
    for b in bits:
        crcnxt = b ^ ((crc >> 14) & 1)
        crc = (crc \<\< 1) & 0x7FFF
        if crcnxt:
            crc ^= 0x4599
    return crc

def to_bits(value, width):
    return [(value \>\> i) & 1 for i in range(width - 1, -1, -1)]

def stuff(bits):
    out, run, last = [], 0, None
    for b in bits:
        out.append(b)
        if b == last:
            run += 1
        else:
            run, last = 1, b
        if run == 5:
            out.append(1 - b)       # stuff bit of opposite polarity
            last, run = 1 - b, 1    # stuff bit counts toward next run
    return out

ident, dlc, data = 0x123, 2, [0xA5, 0x5A]

bits = [0]                          # SOF
bits += to_bits(ident, 11)          # identifier
bits += [0, 0, 0]                   # RTR, IDE, r0
bits += to_bits(dlc, 4)             # DLC
for byte in data:
    bits += to_bits(byte, 8)        # data

crc = crc15(bits)
bits_crc = bits + to_bits(crc, 15)
stuffed = stuff(bits_crc)

print(f"CRC-15            : 0x{crc:04X}")
print(f"Unstuffed region  : {len(bits_crc)} bits")
print(f"Stuffed region    : {len(stuffed)} bits ({len(stuffed) - len(bits_crc)} stuff bits)")
tail = 1 + 1 + 1 + 1 + 7 + 3        # CRC delim, ACK slot, ACK delim... see note
print(f"Frame incl. CRC delim, ACK (2), EOF (7), IFS (3): {len(stuffed) + 1 + 2 + 7 + 3} bits")
```

The script prints the CRC value, the number of stuff bits inserted, and the total on-wire length. The CRC value and stuff-bit count depend on the exact bit pattern, so run the script to obtain them. The unstuffed total for this frame, including the fixed fields after the CRC sequence, is $44+8n=44+16=60$ bits (excluding the 3-bit intermission, which is counted separately), plus any stuff bits.

#### Frame Length Bounds

For a base-format data frame with $n$ data bytes:

$$L_{unstuffed}=44+8n\ \text{bits (up to and including EOF, excluding IFS)}$$



$$L_{worst}=8n+44+\left\lfloor\frac{34+8n-1}{4}\right\rfloor\ \text{bits}$$

For $n=8$ this is 108 bits unstuffed and 132 bits worst case. For an extended frame the corresponding constants are $64+8n$ and $54+8n$ in the stuffed-region term, so $n=8$ gives 128 bits unstuffed and 160 bits worst case. These are the commonly cited design bounds. Whether the 3-bit intermission is included in a stated "frame length" differs between sources.

### Remote Frame

A remote frame asks the node that produces a given identifier to transmit the corresponding data. Its structure is identical to a data frame except for two points:

| Difference | Data frame | Remote frame |
| --- | --- | --- |
| RTR bit | Dominant | **Recessive** |
| Data field | 0 to 8 bytes | **Absent** (length zero) |
| DLC | Number of bytes sent | Number of bytes *expected* in the response. It is not a payload length, and a value that differs from the response's DLC is a protocol design issue |

#### Arbitration Between Data and Remote Frames

If a data frame and a remote frame with the **same identifier** start at the same time, the data frame wins, because its dominant RTR bit overrides the recessive RTR of the remote frame. A requested response therefore takes precedence over the request itself.

#### Operation

```mermaid
sequenceDiagram
    participant R as Requesting node
    participant Bus as CAN bus
    participant P as Producer node
    R->>Bus: Remote frame, ID 0x123, RTR recessive, DLC 2
    Bus-->>P: Receives remote frame, ID matches its produced message
    P->>Bus: Data frame, ID 0x123, 2 data bytes
    Bus-->>R: Receives the requested data
```

#### Practical Notes

- Remote frames are **optional** in controllers and in higher-layer protocols. Many designs avoid them because response timing is not deterministic, two nodes might answer, and the request consumes bus bandwidth without carrying data.
- A controller may automatically answer remote frames (hardware remote-frame handling in message objects), or leave them to software. Behaviour varies by controller.
- **CAN FD does not support remote frames.** The RTR position is replaced by the reserved RRS bit, and an FD frame cannot be a remote request.
- CANopen restricts their use (for example, RTR is used for node guarding in older profiles and is discouraged in newer ones), and SAE J1939 defines a *Request* parameter group carried in an ordinary data frame instead of a remote frame.
- A remote frame must never be sent with an identifier that more than one node produces, because the resulting data frames would collide with different data.

### Error Frame

An error frame is the mechanism by which any node that detects an error announces it to the whole network, so that every node discards the corrupted frame and the transmitter can retry. It is the only frame that can be sent in the middle of another frame.

#### Structure

An error frame has two parts:

| Part | Length (bits) | Content |
| --- | --- | --- |
| Error flag | 6 | **Active** error flag: 6 dominant bits. **Passive** error flag: 6 recessive bits |
| Error flag superposition | 0 to 6 | Flags from other nodes that detect the error later, overlapping the first flag (this makes the visible dominant sequence between 6 and 12 bits) |
| Error delimiter | 8 | 8 recessive bits |

After the error delimiter, a 3-bit intermission follows and the bus returns to idle (or the next frame starts).

The active error flag deliberately **violates the bit-stuffing rule** (six consecutive dominant bits). Every other node therefore detects a stuff error and also starts its own error flag, within a few bit times. The flag superposition explains why a destroyed frame is followed by 6 to 12 dominant bits.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 330" width="860" height="330" role="img">
<title>CAN Active Error Frame Structure (svg_diagram)</title>
<rect x="0" y="0" width="860" height="330" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">CAN Active Error Frame Structure (svg_diagram)</text>
<rect x="30" y="70" width="170" height="60" fill="#e8f2ff" stroke="#333333" stroke-width="2" />
<text x="115" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Normal frame in progress</text>
<text x="115" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">error detected here</text>
<rect x="200" y="70" width="120" height="60" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<text x="260" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Error flag</text>
<text x="260" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">6 dominant bits</text>
<rect x="320" y="70" width="120" height="60" fill="#f8c9c4" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" />
<text x="380" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Superposition</text>
<text x="380" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">0 to 6 dominant bits</text>
<rect x="440" y="70" width="160" height="60" fill="#e6f4e6" stroke="#333333" stroke-width="2" />
<text x="520" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Error delimiter</text>
<text x="520" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">8 recessive bits</text>
<rect x="600" y="70" width="70" height="60" fill="#f5f5f5" stroke="#333333" stroke-width="2" />
<text x="635" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IFS</text>
<text x="635" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">3 bits</text>
<rect x="670" y="70" width="160" height="60" fill="#e8f2ff" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" />
<text x="750" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Retransmission</text>
<text x="750" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">after arbitration</text>
<polyline points="30,230 200,230 200,200 440,200 440,230 600,230" fill="none" stroke="#333333" stroke-width="2.5" />
<text x="20" y="234" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">Rec.</text>
<text x="20" y="204" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">Dom.</text>
<text x="430" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">The dominant run of 6 to 12 bits breaks the stuffing rule, so every node sees an error and discards the frame.</text>
</svg>

#### The Five Error Types

| Error | Detected by | Condition |
| --- | --- | --- |
| **Bit error** | Transmitter | The level read back differs from the level sent. Exceptions: a recessive bit sent during arbitration or in the ACK slot and read dominant is not an error (arbitration loss, or a valid ACK). A passive error flag read back as dominant is also not an error |
| **Stuff error** | Any node | Six consecutive bits of the same polarity in the stuffed region |
| **CRC error** | Receiver | The calculated CRC differs from the received CRC sequence |
| **Form error** | Any node | A fixed-format bit (CRC delimiter, ACK delimiter, EOF, or the reserved bits as defined) has an illegal value |
| **ACK error** | Transmitter | The ACK slot was read recessive, so no receiver acknowledged |

Each node checks continuously. The 15-bit CRC combined with the other four mechanisms gives a very low residual undetected error rate.

#### When the Error Frame Starts

| Error type | Error flag starts |
| --- | --- |
| Bit error, stuff error, form error | At the bit **following** the one where the error was detected |
| CRC error | After the **ACK delimiter** (so the ACK slot is still sent, and the frame is flagged at the next bit following the delimiter), not immediately after the CRC delimiter |
| ACK error | At the bit following the ACK delimiter |

Starting a CRC error flag after the ACK delimiter lets a receiver that found a CRC error leave the ACK slot recessive, and it means other receivers that accepted the frame may still acknowledge it. The CRC-error flag then destroys the frame for everyone afterward.

#### Active and Passive Error Frames

Every controller maintains a **Transmit Error Counter (TEC)** and a **Receive Error Counter (REC)**, and its state decides the type of flag it sends:

| State | Condition | Error flag sent | Other restrictions |
| --- | --- | --- | --- |
| **Error active** | TEC and REC both below 128 | Active (6 dominant bits) | None |
| **Error passive** | TEC or REC at or above 128 | Passive (6 recessive bits) | After transmitting, must wait an extra 8 bit times (**suspend transmission**) before starting a new transmission |
| **Bus off** | TEC above 255 | None, the node is disconnected from the bus | Recovers after a defined sequence (128 occurrences of 11 consecutive recessive bits), or by application request |

A passive error flag does not disturb the bus, because recessive bits are overridden by whatever other nodes send. A node that is itself the transmitter and sends a passive flag may still cause others to detect an error indirectly (the transmitted frame is not acknowledged or is overwritten), but an error-passive node cannot destroy a frame that other nodes consider valid.

In simplified form, the counters follow these rules:

| Event | Counter change |
| --- | --- |
| Transmitter detects an error | TEC + 8 |
| Receiver detects an error | REC + 1 (or + 8 if it detected the error while sending the flag as the first node to do so, or sees a dominant bit after its own error flag) |
| Successful transmission | TEC − 1 (if above 0) |
| Successful reception | REC − 1 (if between 1 and 127), or set to a value between 119 and 127 if above 127 |
| Exceptions for the transmitter | An ACK error while error passive, with no dominant bit during the passive flag, does not increase the TEC; a stuff error during arbitration when sending recessive stuff bit does not either |

The exact rules for the counters are defined in ISO 11898-1 and contain several exceptions. Controllers implement them in hardware.

#### Detection Flow

```mermaid
flowchart TD
    A["Node monitors every bit of a frame"] --> B{"Error detected?"}
    B -- "No" --> A
    B -- "Yes" --> C{"Node state"}
    C -- "Error active" --> D["Send 6 dominant bits, active error flag"]
    C -- "Error passive" --> E["Send 6 recessive bits, passive error flag"]
    D --> F["Other nodes detect stuff error and send their own flags"]
    E --> G["Wait for the dominant bits of others, if any"]
    F --> H["Send recessive bits until the bus reads recessive, then 8 recessive delimiter bits"]
    G --> H
    H --> I["3-bit intermission"]
    I --> J["Transmitter retries the frame, arbitration restarts"]
    D --> K["Update TEC or REC"]
    E --> K
```

#### Retransmission Behaviour

After an error frame, the original transmitter automatically retries the frame once the bus is idle. All nodes that had a message pending (including the one whose frame was destroyed) take part in arbitration again. Some controllers can disable automatic retransmission (one-shot or time-triggered operation), which is needed for time-triggered CAN schemes and certain safety designs.

#### Error Frame Example and Counter Behaviour

**Example**

Node A transmits a frame, and a noise burst causes a bit error that only Node A sees.

1. Node A reads back a different level than it sent, so it detects a **bit error** and starts an active error flag at the next bit (TEC + 8).
2. The six dominant bits violate the stuffing rule. Nodes B and C detect a **stuff error**, start their own error flags (each REC + 1), and the flags superpose into a dominant run of 6 to 12 bits.
3. All three nodes release the bus, wait for it to read recessive, and send recessive bits until 8 recessive bits have passed (the delimiter).
4. After 3 bits of intermission, Node A retries.

A short simulation of how repeated errors move a transmitter through the states:

```python
def simulate(errors_in_a_row, successes_after=0):
    tec, state = 0, "error-active"
    log = []
    for i in range(1, errors_in_a_row + 1):
        tec += 8
        if tec > 255:
            state = "bus-off"
        elif tec >= 128:
            state = "error-passive"
        log.append((i, tec, state))
        if state == "bus-off":
            break
    if state != "bus-off":
        for j in range(successes_after):
            tec = max(tec - 1, 0)
            state = "error-active" if tec < 128 and state == "error-passive" else state
    return log, tec, state

log, tec, state = simulate(40)
for i, t, s in log:
    if i in (1, 15, 16, 31, 32):
        print(f"error {i:2d}: TEC={t:3d} state={s}")
print("Final:", tec, state)
```

**Output**



```
error  1: TEC=8 state=error-active
error 15: TEC=120 state=error-active
error 16: TEC=128 state=error-passive
error 31: TEC=248 state=error-passive
error 32: TEC=256 state=bus-off
Final: 256 state=bus-off
```

A transmitter with an unrecoverable fault therefore reaches error-passive after 16 consecutive failed transmissions and bus-off after 32. This simplified model ignores receive errors and the exceptions listed above.

#### Special Case: Last Bits of the Frame

- A dominant bit in the **last bit of EOF** seen by a receiver is not treated as a form error. The receiver has already accepted the frame, and the dominant bit is interpreted as the start of an overload frame.
- A transmitter that sees a dominant bit in the last bit of EOF treats it as a form error and retransmits.
- A dominant bit in the **last bit of the error delimiter or overload delimiter** triggers an overload frame at receivers rather than an error.

This asymmetry means that a receiver may accept a frame the transmitter will retransmit, which can create duplicate reception at the application level. Higher-layer protocols should tolerate duplicates where required.

### Overload Frame

An overload frame requests an extra delay between two frames. Its structure resembles an error frame:

| Part | Length (bits) | Content |
| --- | --- | --- |
| Overload flag | 6 | Dominant |
| Overload flag superposition | 0 to 6 | Flags from other nodes, overlapping |
| Overload delimiter | 8 | Recessive |

An overload frame can only start **in the intermission field**, never in the middle of another frame. That is the difference from an error frame.

#### Causes

Two conditions generate an overload frame:

1. A receiver's internal conditions require a delay before it can accept the next frame (for example, it has not yet processed the previous message). This type is rarely needed in modern controllers.
2. A node detects a **dominant bit in the first or second bit of the intermission**, or in the last bit of the EOF as seen by a receiver, or in the last bit of an error or overload delimiter.

#### Rules

- A node may send at most **two successive overload frames** to delay the next frame. This limits the delay a single node can impose.
- An overload frame does not cause retransmission, since no frame content was damaged.
- Overload frames do not change the error counters, except for dominant bits detected after the flag as defined in the standard.
- A dominant bit detected in the third intermission bit is interpreted as a SOF, not an overload condition.

```mermaid
stateDiagram-v2
    [*] --> Intermission
    Intermission --> Idle: 3 recessive bits
    Intermission --> OverloadFlag: Dominant in bit 1 or 2, or node needs delay
    Intermission --> StartOfFrame: Dominant in bit 3
    OverloadFlag --> OverloadDelimiter: Flags end and bus reads recessive
    OverloadDelimiter --> Intermission: 8 recessive bits
    Idle --> StartOfFrame: Node starts transmission
```

### Comparison of the Four Frame Types

| Property | Data frame | Remote frame | Error frame | Overload frame |
| --- | --- | --- | --- | --- |
| Purpose | Transfer data | Request data | Signal an error | Delay the next frame |
| Starts with SOF | Yes | Yes | No | No |
| Has identifier | Yes | Yes | No | No |
| Has data field | Yes (0 to 8 bytes) | No | No | No |
| Has CRC and ACK | Yes | Yes | No | No |
| Bit stuffing applied | SOF to CRC sequence | SOF to CRC sequence | No (violates it deliberately) | No |
| Can start in the middle of a frame | No | No | **Yes** | No (only in intermission) |
| Triggers retransmission | No | No | Yes (of the destroyed frame) | No |
| Affects error counters | Success decrements | Success decrements | Increments | Generally no |
| Supported in CAN FD | Yes (up to 64 bytes) | **No** | Yes | Yes |
| Typical use today | Nearly all traffic | Rare | Automatic | Rare |

### Frame Types in CAN FD

CAN FD keeps the four-frame model but changes the data and control structure:

| Aspect | Classical CAN | CAN FD |
| --- | --- | --- |
| Remote frame | Supported | Not supported. The RTR position is replaced by RRS (always dominant in FD frames) |
| Data length | 0 to 8 bytes | 0 to 64 bytes (DLC 9 to 15 map to 12, 16, 20, 24, 32, 48, 64 bytes) |
| New control bits | Not applicable | FDF (recessive for FD format), BRS (bit rate switch), ESI (error state indicator, recessive if the transmitter is error passive) |
| CRC | 15 bits | 17 bits (payload up to 16 bytes) or 21 bits (more than 16 bytes) |
| Stuffing in CRC field | Dynamic stuffing | Fixed stuff bits at defined positions, preceded by a stuff-bit count field |
| Error and overload frames | As described | Same structure, sent at the nominal bit rate |

An error frame sent during the CAN FD data phase is transmitted at the data bit rate until the bus returns to the nominal rate after the error delimiter, and controllers handle the bit rate switch back as part of error handling. Controller implementations differ in details, so consult the controller manual for corner cases.

### Practical Use and Diagnostics

#### Observing the Frames

- **Bus analyzers and loggers** (for example SocketCAN `candump`, vendor interfaces) usually show only successfully received data and remote frames. Error frames are reported only if the interface and driver are configured to deliver them.
- On Linux SocketCAN, error frame reporting is enabled with an error mask. A representative setup:

```bash
# Enable error frame reporting on a raw socket interface
ip link set can0 type can bitrate 500000 berr-reporting on restart-ms 100
ip link set can0 up

# Show data, remote and error frames (the -e flag requests error frames)
candump -e can0
```

The `restart-ms` option makes the controller leave bus-off automatically after the given time, and `berr-reporting` reports individual bus errors. Option names and availability depend on the driver and kernel version.

- Oscilloscopes with CAN decoding show the dominant run of an error flag as 6 to 12 consecutive dominant bits.

#### Typical Error Frame Patterns

| Observation | Likely cause |
| --- | --- |
| Error frames right after the start of each frame | Bit-rate or sample-point mismatch between nodes |
| Error frames only after the arbitration field | A node with a different identifier length setting, or an FD frame reaching a classical-only node |
| Repeated ACK errors from one transmitter | It is the only node on the bus, a cable break, or missing termination |
| CRC errors on certain frames only | Noise coupled during particular bit patterns, marginal signal integrity |
| Bursts of error frames during machinery operation | EMI, grounding or shielding problems |
| Node enters bus-off repeatedly | Wiring fault, transceiver fault, or bit timing error on that node |
| Overload frames seen on the bus | Slow receiver, or noise creating dominant bits in intermission |

#### Frame Design Guidelines

1. Use **data frames** for all periodic and event-driven signals. Avoid remote frames, and use higher-layer request messages if a polled pattern is needed.
2. Give each identifier exactly one producer. Two nodes sending data frames with the same identifier and different data will corrupt each other during the data field, which produces bit errors rather than arbitration.
3. Treat error frames as normal diagnostic information. A small number during start-up or hot-plugging is expected, and a sustained rate indicates a physical-layer or timing problem.
4. Monitor the TEC and REC values where the controller exposes them, and supervise bus-off events with a defined recovery strategy at the application level.
5. When a safety function depends on message delivery, add application-layer protection (counters, checksums, timeouts), since CAN's acknowledgement confirms only that some node received the frame.

### Common Pitfalls

- Assuming the ACK slot proves that the intended receiver got the frame. It shows only that at least one node received it correctly.
- Believing remote frames carry data, or that the DLC of a remote frame states a payload length.
- Forgetting that stuffing applies only from SOF to the CRC sequence, which leads to wrong frame length calculations.
- Overlooking duplicated messages caused by the last-bit-of-EOF rule when different nodes see the frame differently.
- Mixing CAN FD and classical-only controllers on one bus, which produces constant error frames when an FD frame is sent.
- Ignoring that an error-passive node is slowed down by the suspend-transmission delay, which raises its latency under fault conditions.
- Disabling automatic retransmission without compensating at the application layer.

**Conclusion**

CAN's four frame types divide the work of the data link layer. Data frames carry the application payload, remote frames (rarely used) request it, error frames guarantee that any detected corruption is flagged to every node and the damaged frame retransmitted, and overload frames let a node briefly delay the next frame. The format rules (dominant and recessive RTR, stuffed and unstuffed regions, 6 to 12 dominant bits in an error flag, 8-bit delimiters, and the 3-bit intermission) are what make arbitration, acknowledgement, synchronization, and error confinement work together. CAN FD retains this model while removing remote frames and extending the data field and CRC. Exact counter rules, special cases in the last bits of a frame, and CAN FD details should be confirmed against ISO 11898-1 and the controller documentation.

**Related Topics**

- CAN arbitration and identifier priority assignment
- CAN bit stuffing and CRC calculation in detail
- CAN error counters, error confinement, and bus-off recovery
- CAN FD frame format, BRS, ESI, and stuff-bit counting
- CAN controller message objects, acceptance filters, and mailboxes
- Remote transmission request handling in CANopen and J1939
- Bus load and worst-case latency analysis
- CAN bit timing, sample point, and synchronization
- SocketCAN error frame reporting and diagnostics
- Time-triggered CAN and disabling automatic retransmission
- CAN XL frame format
- CAN bus troubleshooting with oscilloscopes and protocol analyzers
## Framing and Delimiting Techniques


### Overview

**Framing** is the process of organizing a continuous stream of bits or bytes into discrete, self-contained units called **frames**, so that a receiver can tell where one message begins, where it ends, and which bits are payload and which are control information. **Delimiting** is the specific mechanism used to mark those boundaries. A physical link only carries a stream of signal levels. It has no built-in notion of "message". Framing is what turns that stream into messages that error checks, addressing, and protocol logic can be applied to.

In industrial networks, framing decisions affect robustness, latency, and cost. A Modbus RTU master relies on silence on the line to find the end of a frame. A PROFIBUS node relies on start and end delimiters and a length field. A PPP link relies on flag bytes and byte stuffing. An Ethernet-based fieldbus relies on a preamble, a start frame delimiter, and a length or type field. A technician who can identify the framing method can read a protocol analyzer capture, explain "frame error" counters, and diagnose why a gateway splits or merges messages.

**Learning Path**

1. We need the prerequisites first because framing only makes sense once you know what a bit stream, a byte, and a frame are, and what problem a receiver faces when it joins a stream in the middle.
2. We learn the **framing problem** first, using a concrete picture, because every technique below is an answer to the same three questions: where does a frame start, where does it end, and what if the data looks like a delimiter?
3. We learn the simpler techniques first (time gaps, character counts, special start and end characters) because each adds one idea at a time.
4. We learn **stuffing** (byte stuffing and bit stuffing) after delimiters because stuffing exists only to repair the weakness of delimiter-based framing.
5. We then learn physical-layer framing (coding violations, preambles) and **resynchronization**, and finish with a comparison, industrial examples, and troubleshooting.

**Prerequisites**

| Concept | Refresher |
| --- | --- |
| Bit stream | A continuous sequence of bits arriving one after another, with no inherent grouping. |
| Byte (octet) | A group of 8 bits. Many protocols frame at the byte level. |
| Frame | A unit of data with a defined start and end, usually containing a header, a payload, and a check value (such as a CRC). |
| Header, payload, trailer | The header carries control information (addresses, type, length). The payload carries the data. The trailer typically carries a check value. |
| Synchronization | Agreement between sender and receiver about timing (bit synchronization) and about boundaries (frame synchronization). |
| Error-detecting check value | A CRC, checksum, or LRC that lets the receiver decide whether a frame was corrupted. |
| Idle line | The state of the medium when nobody is transmitting. Its signal level or pattern depends on the physical layer. |
| Transparency | The property that a protocol can carry **any** payload bit pattern without the payload being mistaken for control information. |

**Checkpoint (Prerequisites).**

1. What is the difference between bit synchronization and frame synchronization? Answer: bit synchronization tells the receiver when to sample each bit, and frame synchronization tells it where a frame starts and ends.
2. Why is a check value usually placed at the end of a frame? Answer: it is computed over the preceding fields, so it can only be known after they are assembled.
3. What does "transparency" mean for a protocol? Answer: any data pattern can appear in the payload without being confused with delimiters or control codes.

---

### The Framing Problem

#### A Concrete Picture

Imagine a conveyor belt carrying a long, unbroken line of letters: `HELLOWORLDTHISISATEST`. A worker at the end must split it into messages. Without markers, no one can say whether the messages are `HELLO`, `WORLD`, `THIS`, and so on, or something else entirely. There are only a few ways to solve this:

1. **Put gaps between messages** (time or space gaps).
2. **Tell the worker the length first** ("the next 5 letters are one message").
3. **Put special markers around each message** (`~HELLO~ ~WORLD~`).
4. **Use a unique physical signal** that never occurs in normal letters (a colored tile).

Each solution has a weakness. Gaps can be disturbed by delays. A length number can itself be damaged. A marker can accidentally appear inside the message (what if the message is `A~B`?). A colored tile needs extra signal states the line may not offer. Real framing techniques are combinations of these four ideas, plus recovery rules for when something goes wrong.

#### Technical Statement

A framing method must solve three problems:

| Problem | Question |
| --- | --- |
| **Frame start detection** | How does the receiver know a new frame is beginning? |
| **Frame end detection** | How does the receiver know the frame is complete? |
| **Transparency** | How can arbitrary payload data be carried without being mistaken for framing information? |

In addition, a good method supports **resynchronization**: after an error, a lost byte, or a receiver that joins mid-stream, it can find the next valid frame boundary quickly, without human intervention.

```mermaid
flowchart TD
    FR["Framing and delimiting"] --> T1["Time-based"]
    FR --> T2["Length-based"]
    FR --> T3["Delimiter-based"]
    FR --> T4["Physical-layer signaling"]
    FR --> T5["Self-delimiting structure"]
    T1 --> T1A["Inter-character or inter-frame gap (Modbus RTU)"]
    T2 --> T2A["Character count (DDCMP)"]
    T2 --> T2B["Length field in header (Ethernet, PROFIBUS, DNP3)"]
    T3 --> T3A["Start and end characters (STX, ETX, Modbus ASCII colon and CR LF)"]
    T3 --> T3B["Flag bytes with byte stuffing (PPP, SLIP)"]
    T3 --> T3C["Flag bits with bit stuffing (HDLC)"]
    T4 --> T4A["Coding violations (Manchester, 4B/5B)"]
    T4 --> T4B["Preamble and start delimiter (Ethernet, fieldbus)"]
    T5 --> T5A["Fixed-size frames or slots (ATM cells, TDM frames)"]
    T5 --> T5B["Encapsulating protocols (COBS)"]
```

---

### Technique 1: Time-Based Framing (Gaps)

#### Principle

The frame ends when the line stays silent for longer than a defined interval. No end marker is needed. The receiver treats a silent gap as the delimiter and the first character after the gap as the start of a new frame.

#### Modbus RTU Example

Modbus RTU frames are made of asynchronous characters sent back to back. The rules are:

- Characters within a frame must be separated by no more than **1.5 character times** ($t_{1.5}$).
- A frame is delimited by a silent interval of at least **3.5 character times** ($t_{3.5}$) before and after it.
- If a gap longer than $t_{1.5}$ appears inside a frame, the receiver should discard the incomplete frame.

For baud rates up to 19 200 bit/s, the times are computed from the character time. For higher rates, the specification recommends fixed values (750 µs for $t_{1.5}$ and 1.75 ms for $t_{3.5}$), because short timers are hard to guarantee in software.

**Example.** At 9600 bit/s with 11-bit characters:

$$T_{char} = \frac{11}{9600} \approx 1.146 \text{ ms}$$



$$t_{1.5} = 1.5 \times 1.146 \approx 1.72 \text{ ms}, \qquad t_{3.5} = 3.5 \times 1.146 \approx 4.01 \text{ ms}$$

```text
Silent >= 3.5 chars | ADDR | FUNC | DATA ... | CRC LO | CRC HI | Silent >= 3.5 chars
                      <-- chars at most 1.5 char-times apart -->
```

#### Strengths and Limitations

- **Strengths:** no framing overhead bytes (no start or end markers), fully transparent (any byte value is allowed in the payload), and simple for a transmitter.
- **Limitations:**
  - **Timing-sensitive:** the receiver and transmitter must meet strict timing. A UART interrupt delayed by a busy microcontroller can create a false gap and split a frame. A USB-to-serial adapter that buffers data and releases it in bursts can merge frames or insert gaps.
  - **Gateways and operating systems** are poor at guaranteeing millisecond timing, which is a common cause of intermittent Modbus RTU problems.
  - **Latency:** the receiver cannot be sure a frame is complete until the gap has elapsed, which adds at least $t_{3.5}$ before processing in a naive implementation. (A receiver may shorten this by using the expected length derived from the function code, but that depends on the implementation.)
  - **Resynchronization** relies on the gap, so a single stray noise character in a gap can corrupt the start of the next frame.

---

### Technique 2: Length-Based Framing

#### Character Count

The frame begins with a field that gives the **number of characters or bytes** in the frame (or in the payload). The receiver reads the length, then counts that many bytes to find the end.

Example protocol: DDCMP (Digital Data Communications Message Protocol), which has a header with a count field. Many modern industrial protocols use a length field inside a more complex header.

#### Worked Example: Length-Prefixed Frame Parser

A frame has this layout:

| Field | Size | Meaning |
| --- | --- | --- |
| Sync | 1 byte | Fixed value `0xAA`, marks a candidate frame start |
| Length | 1 byte | Number of payload bytes $N$ (0 to 255) |
| Payload | $N$ bytes | Data |
| Check | 1 byte | 8-bit two's complement checksum of Length and Payload |

```python
def build_frame(payload: bytes) -> bytes:
    assert len(payload) <= 255
    body = bytes([len(payload)]) + payload
    chk = (-sum(body)) & 0xFF
    return b"\xAA" + body + bytes([chk])

def parse_stream(stream: bytes):
    """Extract valid frames from a byte stream, resynchronizing on errors."""
    frames, i = [], 0
    while i < len(stream):
        if stream[i] != 0xAA:
            i += 1                        # not a candidate start: skip a byte
            continue
        if i + 2 > len(stream):
            break                         # not enough data for length yet
        n = stream[i + 1]
        end = i + 2 + n + 1
        if end > len(stream):
            break                         # incomplete frame: wait for more bytes
        body = stream[i + 1:end - 1]
        if (sum(body) + stream[end - 1]) & 0xFF == 0:
            frames.append(bytes(body[1:]))
            i = end                       # accept frame, continue after it
        else:
            i += 1                        # bad check: resume searching after the sync byte
    return frames

f1 = build_frame(b"HELLO")
f2 = build_frame(b"\xAA\xAA")            # payload contains the sync value
noise = b"\x00\x13"
stream = noise + f1 + f2

print("Frame 1:", f1.hex(" ").upper())
print("Frame 2:", f2.hex(" ").upper())
print("Parsed :", parse_stream(stream))

# Corrupt the length byte of frame 1: the parser must resynchronize
bad = bytearray(f1); bad[1] = 0x09
print("Parsed with damaged length:", parse_stream(bytes(bad) + f2))
```

**Output**

```text
Frame 1: AA 05 48 45 4C 4C 4F 55
Frame 2: AA 02 AA AA A8
Parsed : [b'HELLO', b'\xaa\xaa']
Parsed with damaged length: [b'\xaa\xaa']
```

Observations:

- The payload of frame 2 contains the sync value `0xAA` twice, yet it parses correctly, because the length field tells the parser to skip over those bytes. Length-based framing is **transparent** without any stuffing.
- When the length byte of frame 1 is damaged, the parser either waits for bytes that never come or computes a wrong end and fails the check. It then resumes scanning after the sync byte and finds frame 2. The damaged frame is lost, but the stream recovers. Without a check value and a rule to resume scanning, one corrupted length could swallow the following frames.

#### Strengths and Limitations

- **Strengths:** transparent, efficient (no extra bytes inside the payload), easy to buffer (the receiver knows the size in advance and can allocate memory), and fast to parse.
- **Limitations:**
  - **A corrupted length field** is dangerous: the receiver loses its place and may swallow the next frames. A length field should therefore be protected by its own check (a header CRC) or the frame should include a sync pattern to help resynchronization.
  - **Maximum frame size** is limited by the width of the length field.
  - **A receiver that joins mid-stream** cannot tell where a frame starts unless a sync marker is also present.
  - **Variable length is awkward for hardware** that streams bits without buffering the whole frame.

#### Length Fields in Industrial Protocols

| Protocol | Length mechanism |
| --- | --- |
| IEEE 802.3 Ethernet (length interpretation) | A 2-byte field gives the payload length when its value is 1500 or less. Values of 1536 or more are interpreted as an EtherType identifier (Ethernet II). |
| Modbus TCP (MBAP header) | A 2-byte Length field gives the number of following bytes (unit identifier plus the PDU). This is needed because TCP is a byte stream and does not preserve message boundaries. |
| PROFIBUS (SD2 telegram) | Start delimiter `0x68`, then a length byte (LE) repeated (LEr), then a second start delimiter `0x68`, then the data, a frame check sequence, and the end delimiter `0x16`. |
| DNP3 data link | Start bytes `0x05 0x64`, a length byte, control, destination and source addresses, then a CRC over the header. User data is split into blocks of up to 16 bytes, each followed by a 2-byte CRC. |
| CIP over EtherNet/IP | The encapsulation header carries a Length field giving the size of the data portion. |
| OPC UA binary (TCP transport) | The message header holds a 3-byte message type and a 4-byte message size. |

**Example (why TCP-based protocols still need framing).** TCP delivers a *stream* of bytes. Two writes of 10 bytes each by a sender may arrive as one read of 20 bytes, or as reads of 7, 9, and 4 bytes. The application must therefore re-establish message boundaries itself. Modbus TCP does this with the MBAP length field. A receiver reads the 7-byte MBAP header, extracts the length, then reads exactly that many more bytes.

```python
import socket

def recv_exact(sock: socket.socket, n: int) -> bytes:
    """Read exactly n bytes from a TCP stream (may take several recv calls)."""
    buf = bytearray()
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("connection closed before frame complete")
        buf += chunk
    return bytes(buf)

def recv_modbus_tcp_frame(sock: socket.socket) -> bytes:
    header = recv_exact(sock, 6)                       # transaction id, protocol id, length
    length = int.from_bytes(header[4:6], "big")        # bytes remaining (unit id + PDU)
    body = recv_exact(sock, length)
    return header + body
```

The key idea is `recv_exact`: a single `recv` call is never assumed to return a whole frame.

---

### Technique 3: Delimiter-Based Framing

#### Start and End Characters

Special **control characters** mark the boundaries. Classic character-oriented protocols use ASCII control codes such as:

| Code | ASCII value | Meaning |
| --- | --- | --- |
| SYN | 0x16 | Synchronous idle (used for character synchronization) |
| SOH | 0x01 | Start of heading |
| STX | 0x02 | Start of text |
| ETX | 0x03 | End of text |
| EOT | 0x04 | End of transmission |
| DLE | 0x10 | Data link escape (modifies the meaning of the next character) |

Example: a typical frame in IBM BISYNC is `SYN SYN SOH header STX text ETX BCC`.

**Example (Modbus ASCII).** A Modbus ASCII frame starts with the colon character `:` (0x3A), carries all fields as pairs of ASCII hexadecimal characters, and ends with a carriage return and line feed (CR LF, 0x0D 0x0A). The choice of delimiters is safe because the hex-encoded content only uses the characters `0` to `9` and `A` to `F`, which can never equal `:`, CR, or LF. This is **transparency by encoding**: each byte is expanded into two printable characters, which doubles the size of the data but guarantees that delimiters never occur inside it.

```text
:   01 03 00 00 00 0A  F2   CR LF
|   |                  |    |
|   message bytes      LRC  end delimiter
start delimiter (ASCII hex pairs, e.g. "01" "03" "00")
```

Modbus ASCII also tolerates gaps of up to one second between characters, which is why it suits slow or unreliable links.

#### Transparency Problem

If a payload byte happens to equal a delimiter, the receiver would think the frame ended early. For a binary payload this is likely: for example, a 16-bit register value of `0x0300` contains the byte `0x03`, which equals ETX.

Three standard remedies exist: **encode the data** (Modbus ASCII approach), **count the length** (Technique 2), or **stuff** the data to hide delimiters (Technique 4).

---

### Technique 4: Stuffing

#### Byte Stuffing (Character Stuffing)

In **byte stuffing**, a reserved **escape byte** is placed before any data byte that could be mistaken for a delimiter or for the escape byte itself. The receiver removes the escape bytes and restores the original data.

**Example (DLE stuffing in BISYNC-style transparent mode).** Frame delimiters are `DLE STX` and `DLE ETX`. If the data contains `DLE`, the sender transmits `DLE DLE` (the receiver discards one). Then a `DLE` in the data can never be confused with the start of a control sequence.

**Example (SLIP, RFC 1055).** SLIP (Serial Line Internet Protocol) uses:

| Byte | Value | Role |
| --- | --- | --- |
| END | 0xC0 | Frame delimiter |
| ESC | 0xDB | Escape byte |
| ESC_END | 0xDC | Replacement code for an END in the data |
| ESC_ESC | 0xDD | Replacement code for an ESC in the data |

Rules: an `0xC0` in the data is sent as `0xDB 0xDC`, and an `0xDB` in the data is sent as `0xDB 0xDD`. The frame is terminated by `0xC0` (and, by common practice, also started by `0xC0` to flush line noise).

**Example (PPP in HDLC-like framing, RFC 1662).** PPP uses a flag byte `0x7E`, an escape byte `0x7D`, and the rule: any byte that needs escaping is transmitted as `0x7D` followed by the original byte with **bit 5 inverted** (XOR with `0x20`). PPP escapes `0x7E` and `0x7D` always, and (depending on the negotiated Async-Control-Character-Map) also control characters below `0x20`, such as XON and XOFF used for software flow control.

```python
FLAG, ESC = 0x7E, 0x7D

def ppp_stuff(data: bytes) -> bytes:
    out = bytearray([FLAG])
    for b in data:
        if b in (FLAG, ESC):
            out += bytes([ESC, b ^ 0x20])
        else:
            out.append(b)
    out.append(FLAG)
    return bytes(out)

def ppp_unstuff(frame: bytes) -> bytes:
    assert frame[0] == FLAG and frame[-1] == FLAG
    out, i = bytearray(), 1
    while i < len(frame) - 1:
        if frame[i] == ESC:
            i += 1
            out.append(frame[i] ^ 0x20)
        else:
            out.append(frame[i])
        i += 1
    return bytes(out)

payload = bytes([0x01, 0x7E, 0x02, 0x7D, 0x03])
tx = ppp_stuff(payload)
print("Payload  :", payload.hex(" ").upper())
print("On the wire:", tx.hex(" ").upper())
print("Recovered:", ppp_unstuff(tx).hex(" ").upper())
print("Round trip OK:", ppp_unstuff(tx) == payload)
```

**Output**

```text
Payload  : 01 7E 02 7D 03
On the wire: 7E 01 7D 5E 02 7D 5D 03 7E
Recovered: 01 7E 02 7D 03
Round trip OK: True
```

The two problematic bytes in the payload (`7E` and `7D`) became `7D 5E` and `7D 5D`. The data grew from 5 to 7 bytes (plus 2 flag bytes).

**Overhead of byte stuffing.** For random data where each byte value is equally likely, and with two byte values requiring escapes, the probability that a given byte needs escaping is $2/256$. The expected expansion is:

$$\text{expansion} = \frac{2}{256} = 0.78\%$$

In the worst case (every byte is a flag or an escape), the frame doubles in size. Real data is not random. Streams with many zeros, a particular byte value, or repeated patterns can expand more or less.

#### Bit Stuffing

**Bit stuffing** works at the bit level and is used by bit-oriented protocols (HDLC, SDLC, LAPB, and, in a modified form, CAN and USB). The frame is delimited by a special **flag** pattern, `01111110` (0x7E). To prevent this pattern from appearing inside the data:

- **Transmitter:** after any run of **five consecutive 1 bits** in the data (including the address, control, payload, and check fields), insert a **0 bit**.
- **Receiver:** after five consecutive 1 bits, look at the next bit:
  - If it is **0**, discard it (it was stuffed).
  - If it is **1** and the next bit is **0**, the pattern is the flag `01111110` (end or start of frame).
  - If six or more consecutive 1s followed by something other than a flag arrive, the receiver treats it as an **abort** or **idle** (HDLC defines seven 1s as an abort and fifteen or more 1s as idle).

**Example.** Data bits: `0111111011111100`

1. The first run of ones is `111111` (six ones). After the first five ones, insert a 0.
2. The second run is also six ones. After the first five, insert a 0.
3. Result: `01111101` `0` `1111101` `00`, which is `011111010111110100` (18 bits, 2 inserted).

```python
def bit_stuff(bits: str) -> str:
    out, ones = [], 0
    for b in bits:
        out.append(b)
        ones = ones + 1 if b == "1" else 0
        if ones == 5:
            out.append("0")
            ones = 0
    return "".join(out)

def bit_unstuff(bits: str) -> str:
    out, ones, i = [], 0, 0
    while i < len(bits):
        b = bits[i]
        out.append(b)
        ones = ones + 1 if b == "1" else 0
        if ones == 5:
            i += 1                 # skip the stuffed 0 that must follow
            ones = 0
        i += 1
    return "".join(out)

FLAG = "01111110"
data = "0111111011111100"
stuffed = bit_stuff(data)
frame = FLAG + stuffed + FLAG
print("Data    :", data)
print("Stuffed :", stuffed)
print("Frame   :", frame)
print("Flag appears inside stuffed data?", FLAG in stuffed)
print("Round trip OK:", bit_unstuff(stuffed) == data)
```

**Output**

```text
Data    : 0111111011111100
Stuffed : 011111010111110100
Frame   : 01111110011111010111110100 01111110
Round trip OK: True
```

Note: the `Frame` line is printed without the space in actual output (the flag, stuffed data, and flag are concatenated); the space is shown here only to make the three parts visible. The check `FLAG in stuffed` prints `False`.

**Overhead of bit stuffing.** For random data, a 0 is inserted after each occurrence of five consecutive 1s. A run of exactly five 1s occurs, on average, once per roughly 62 bits (the expected insertion rate is about $1/62 \approx 1.6\%$, a standard textbook figure). [Unverified] Different textbooks derive slightly different values depending on whether overlapping runs are counted, so treat this as an approximation. The worst case (all ones) is one inserted bit per five data bits, a 20% expansion.

**Why the flag stays unique.** Inside stuffed data, no run of six 1s can ever occur, since a 0 is inserted after every five. The flag contains six consecutive 1s, so it cannot appear in the payload. This is why the receiver can search the incoming bits for six 1s to find frame boundaries.

#### Byte Stuffing vs Bit Stuffing

| Aspect | Byte stuffing | Bit stuffing |
| --- | --- | --- |
| Works at | Byte (octet) boundaries | Bit level (no byte alignment needed) |
| Typical protocols | PPP (async HDLC-like), SLIP, BISYNC transparent mode | HDLC, SDLC, LAPB, synchronous PPP, CAN (modified) |
| Typical overhead (random data) | About 0.8% (two escaped values) | About 1.6% |
| Worst-case overhead | 100% (all bytes escaped) | 20% |
| Frame size after stuffing | Multiple of 8 bits | Not necessarily a multiple of 8 bits (padding rules apply) |
| Good fit | Asynchronous byte links (UART) | Synchronous bit-stream links and hardware framers |
| Variable and unpredictable frame size | Yes | Yes |

Because the stuffed size depends on the payload, both methods make the frame length **data-dependent**, which complicates timing guarantees. A hard real-time system must budget for the worst case.

#### Consistent Overhead Byte Stuffing (COBS)

**COBS** is a modern byte-stuffing algorithm that removes all `0x00` bytes from the data, so `0x00` can be used as an unambiguous delimiter, with a **bounded** worst-case overhead of at most one byte per 254 data bytes (plus one). Instead of inserting escape sequences, COBS replaces each zero with a **pointer** to the next zero (a "distance" code). The overhead is small and predictable, which suits constrained embedded links.

**Example (concept).** Data `11 22 00 33` becomes `03 11 22 02 33`, then a `00` delimiter follows. The first byte `03` says "the next zero would appear after 2 non-zero bytes" (a distance of 3). The `00` that was in the data is replaced by the distance code `02` for the next block. [Inference] Details of the end-of-block handling differ slightly between implementations. A reference implementation should be used rather than this sketch.

```python
def cobs_encode(data: bytes) -> bytes:
    out = bytearray()
    block = bytearray()
    for b in data:
        if b == 0:
            out.append(len(block) + 1)
            out += block
            block.clear()
        else:
            block.append(b)
            if len(block) == 254:
                out.append(0xFF)
                out += block
                block.clear()
    out.append(len(block) + 1)
    out += block
    return bytes(out)

def cobs_decode(enc: bytes) -> bytes:
    out, i = bytearray(), 0
    while i < len(enc):
        code = enc[i]
        out += enc[i + 1:i + code]
        i += code
        if code < 0xFF and i < len(enc):
            out.append(0)
    return bytes(out)

msg = bytes([0x11, 0x22, 0x00, 0x33])
enc = cobs_encode(msg)
print("Data   :", msg.hex(" ").upper())
print("Encoded:", enc.hex(" ").upper(), "(append 00 as frame delimiter)")
print("Decoded:", cobs_decode(enc).hex(" ").upper())
print("No zero inside encoded data:", 0 not in enc)
```

**Output**

```text
Data   : 11 22 00 33
Encoded: 03 11 22 02 33 (append 00 as frame delimiter)
Decoded: 11 22 00 33
No zero inside encoded data: True
```

---

### Technique 5: Physical-Layer Framing

#### Coding Violations

Some line codes have **invalid symbols** that never occur in valid data. A transmitter can send one of these on purpose to mark a boundary. The receiver recognizes the violation as a delimiter. This approach does **not** consume any data values, so no stuffing is needed.

**Example (4B/5B).** In 4B/5B coding (used in 100BASE-TX and 100BASE-FX Ethernet), 16 five-bit code groups carry the 16 possible 4-bit data values. Of the remaining 16 code groups, some are used as control symbols:

| Symbol | Name | Purpose |
| --- | --- | --- |
| `11000` and `10001` | J and K | Start-of-stream delimiter (sent as a J/K pair) |
| `01101` and `00111` | T and R | End-of-stream delimiter (sent as a T/R pair) |
| `11111` | I (Idle) | Idle line |
| `00100` | H (Halt) | Signaling error |

Because the data can only use the 16 data groups, `J K` and `T R` can never appear inside a frame's data, so frame boundaries are unambiguous.

**Example (Manchester with violations).** In Manchester coding every bit has a transition in the middle of the bit time. A delimiter can be formed by deliberately **omitting** the mid-bit transition for one or more bit times. Such violation symbols are used in IEC 61158 Type 1 and Type 3 fieldbus physical layers (FOUNDATION Fieldbus H1 and PROFIBUS PA at 31.25 kbit/s), where the start delimiter and end delimiter each contain non-data symbols (often written N+ and N-). The valid data symbols (0 and 1) can never be confused with them.

**Example (8b/10b).** In 8b/10b coding (Gigabit Ethernet 1000BASE-X, and many serial links), 12 special **K-characters** such as K28.5 (the "comma" character) are not valid data. K28.5 contains a bit pattern that cannot occur across any combination of ordinary data characters, so it is used for byte alignment and frame delimiting.

[Inference] Based on the coding-theory design described in the standards above, line codes with spare symbols provide delimiters at zero payload cost, but only for the physical layer that defines them, so they do not help when a frame must be carried over a different medium.

#### Preamble and Start Frame Delimiter

A **preamble** is a fixed, regular bit pattern sent before the frame. Its purpose is mostly **bit synchronization** (letting the receiver's clock recovery lock on), and a final **start frame delimiter (SFD)** marks the exact boundary where real data begins.

**Example (IEEE 802.3 Ethernet).**

| Field | Size | Value | Purpose |
| --- | --- | --- | --- |
| Preamble | 7 bytes | `10101010` repeated | Alternating pattern for clock recovery |
| SFD | 1 byte | `10101011` | The last two bits `11` signal "the frame starts now" |
| Frame | 64 to 1518 bytes (1522 with a VLAN tag) | Destination, source, type/length, payload, FCS | Data |
| Interframe gap | 12 bytes of idle time (96 bit times) | Idle | Separation and receiver recovery time |

The frame **end** in Ethernet is detected differently depending on the physical layer. In 10 Mbit/s Manchester-coded Ethernet, the end is signaled by the loss of carrier (the transitions stop). In 100BASE-TX, the end uses the T/R delimiter. In Gigabit Ethernet (8b/10b), special ordered sets mark start and end. The length or type field and the FCS then work with this physical-layer signaling to identify the frame boundaries and validate the frame.

#### Industrial Fieldbus Frame Delimiters

**Example (PROFIBUS DP telegram, SD2 format).**

```text
SD2  LE  LEr  SD2  DA  SA  FC  DATA_UNIT ...  FCS  ED
0x68  n   n   0x68  .   .   .   (n-3 bytes)    sum  0x16
```

- `SD2` (0x68) is the start delimiter, sent twice.
- `LE` (length) is sent twice (`LE` and `LEr`) so the receiver can check that they match, which protects the length field.
- `FCS` is an 8-bit arithmetic checksum over the address, control, and data fields.
- `ED` (0x16) is the end delimiter.

Other PROFIBUS frame types use start delimiters `0x10` (SD1, fixed length with no data), `0x68` (SD2, variable length), `0xA2` (SD3, fixed length with 8 data bytes), and `0xDC` (SD4, token frame), with a single byte `0xE5` (SC) as a short acknowledgement. The type of the start delimiter tells the receiver what length and layout to expect.

PROFIBUS also requires a minimum **idle time** (synchronization time, typically 33 bit times) before each request telegram, which combines a time-based gap with the delimiters above. [Unverified] Exact timing parameters are configurable and are defined in the standard, so confirm them in the device documentation.

**Example (DNP3 link layer frame).**

| Field | Size | Notes |
| --- | --- | --- |
| Start | 2 bytes | `0x05 0x64` |
| Length | 1 byte | Counts control, addresses, and user data (not CRC bytes) |
| Control | 1 byte | Direction, function code |
| Destination | 2 bytes | Address |
| Source | 2 bytes | Address |
| Header CRC | 2 bytes | CRC-16/DNP over the first 8 bytes |
| Data blocks | Up to 16 bytes each | Each followed by its own 2-byte CRC |

The two-byte start pattern and the early header CRC let a receiver confirm a frame boundary before trusting the length, which improves resynchronization.

**Example (CAN frame).** CAN is a bit-oriented protocol with no flags in the data. A frame begins with a **start-of-frame (SOF)** dominant bit and ends with a fixed pattern of recessive bits (CRC delimiter, ACK delimiter, 7-bit end-of-frame, then 3-bit intermission). **Bit stuffing** after five consecutive identical bits (inserting a bit of the opposite value) keeps edges available for resynchronization, and a run of six identical bits inside the stuffed region is a stuff error. The end-of-frame field of seven recessive bits is a **stuffing violation** by design, so it is recognizable as a delimiter. This is a combination of bit stuffing, fixed-format fields, and a deliberate rule violation.

**Example (EtherCAT).** EtherCAT places multiple "datagrams" inside one Ethernet frame. Each datagram header has a length field, a flag indicating whether another datagram follows, and a working counter. The Ethernet frame itself is delimited by the Ethernet physical layer, and the datagrams inside it are delimited by their length fields. This is **nested framing**: one framing method carries another.

---

### Technique 6: Fixed-Size and Slot-Based Framing

In **fixed-length framing**, every frame has exactly the same size, so the receiver simply counts. In **time-slot framing**, frames occupy fixed positions in a repeating cycle.

**Example (T1/E1).** A T1 frame is always 193 bits (1 framing bit plus 24 timeslots of 8 bits), repeated every 125 µs. The framing bits across successive frames form a recognizable repeating pattern, which the receiver searches for to find frame alignment. After alignment is found, no delimiters or length fields are needed.

**Example (ATM, historical).** ATM cells are always 53 bytes (5-byte header, 48-byte payload). The receiver finds cell boundaries by testing whether the header error check (an HEC byte) is consistent at 53-byte spacing, a technique called **HEC-based cell delineation**.

**Example (cyclic industrial Ethernet).** PROFINET RT sends fixed-size cyclic frames at a configured period, and EtherCAT sends frames on a fixed cycle. The cycle schedule itself provides timing structure, while Ethernet framing provides the individual frame boundaries.

#### Strengths and Limitations

- **Strengths:** extremely simple parsing, deterministic timing, and no stuffing or escaping.
- **Limitations:** wasted capacity when messages are shorter than the fixed size (padding), the need for an alignment-finding procedure at startup, and inflexibility for large messages (they must be segmented and reassembled).

---

### Frame Synchronization and Resynchronization

#### Acquiring Synchronization

A receiver that has just powered up, or lost lock, must find a frame boundary. Typical procedures:

1. **Hunt state.** The receiver scans the incoming stream for a delimiter, flag, or sync pattern.
2. **Candidate validation.** Once a candidate start is found, the receiver reads the length (if any) and the check value. If the check passes, the frame is accepted and the receiver is "in sync".
3. **Confirmation (optional).** Some systems require several consecutive valid frames or consistent patterns before declaring lock, to avoid false locks on data that looks like a delimiter. T1 and SDH framing use this approach.
4. **Loss of sync.** If several frames in a row fail validation, the receiver returns to the hunt state.

```mermaid
stateDiagram-v2
    [*] --> Hunt
    Hunt --> Candidate: delimiter or sync pattern seen
    Candidate --> InSync: length and check value valid
    Candidate --> Hunt: check failed, resume scanning after the sync byte
    InSync --> InSync: next frame valid
    InSync --> Hunt: several consecutive invalid frames or timeout
```

#### False Sync Probability

A random bit stream can imitate a sync pattern. For a sync pattern of $L$ bits and equiprobable random data, the chance that any given bit position looks like a sync pattern is:

$$P_{false} = 2^{-L}$$

**Example.** A 8-bit flag `01111110` matches a random position with probability $2^{-8} = 1/256$. In a stream of 1000 positions, about 3.9 false matches are expected. This is acceptable only because stuffing prevents the pattern from appearing inside frames, and because a frame check sequence rejects accidental starts. A 16-bit start pattern (DNP3's `0x0564`) gives $2^{-16} \approx 1.5 \times 10^{-5}$ per position, which is much lower. Longer sync words reduce false locks but add overhead.

#### Frame Errors and Their Causes

| Error | What the receiver saw | Typical cause |
| --- | --- | --- |
| **Framing error (UART)** | A stop bit read as 0 where 1 was expected | Wrong baud rate or character format, noise, line break |
| **Frame too short (runt)** | Fewer bytes than the minimum | Collision, truncation, premature gap |
| **Frame too long (giant, oversize)** | More bytes than the maximum | Missing end delimiter, babbling node |
| **Alignment error** | Bit count not a multiple of 8 (Ethernet) | Collision, bad cable, duplex mismatch |
| **Length mismatch** | Declared length disagrees with the actual size | Corrupted length field, truncated frame |
| **Abort** | Seven or more 1 bits in a row in an HDLC frame | Sender cancelled the frame on purpose |
| **Stuff error (CAN)** | Six consecutive bits of the same value | Noise, a node with the wrong bit timing |
| **Gap violation (Modbus RTU)** | Silence longer than $t_{1.5}$ within a frame | Delayed UART service, buffering gateway, slow slave |

---

### Comparison of Framing Methods

| Method | Start detection | End detection | Transparency | Overhead | Resynchronization | Typical use |
| --- | --- | --- | --- | --- | --- | --- |
| Time gap | Silence, then first character | Silence of at least $t_{3.5}$ | Full (no reserved values) | None in bytes, but idle time | Wait for the next gap | Modbus RTU |
| Character count | Known position after previous frame | Count of bytes | Full | Length field | Poor (corrupted count loses sync) | DDCMP |
| Length field with sync pattern | Sync byte(s) | Length | Full | Sync plus length plus check | Good | DNP3, PROFIBUS, MBAP over TCP |
| Start and end characters (encoded data) | Start character | End characters | By encoding (data limited to a safe alphabet) | Doubles data size | Good | Modbus ASCII |
| Flag bytes with byte stuffing | Flag byte | Flag byte | By escaping | About 0.8% on random data, up to 100% worst case | Very good | PPP (async), SLIP |
| Flag bits with bit stuffing | Flag pattern `01111110` | Flag pattern | By stuffing | About 1.6% on random data, 20% worst case | Very good | HDLC, SDLC, LAPB |
| Coding violation | Violation or special symbol | Special symbol | Full | Small (a few symbols) | Very good | Manchester fieldbus, 4B/5B, 8b/10b |
| Preamble plus SFD | Pattern then SFD | Carrier loss, control symbols, or length | Full | Preamble and SFD (8 bytes in Ethernet) | Good | Ethernet |
| Fixed-size or slot | Alignment pattern, then counting | Counting | Full | Padding, framing bits | Needs an alignment search | T1/E1, ATM, TDM |
| COBS plus zero delimiter | Zero byte | Zero byte | By encoding | At most 1 byte per 254, plus 1 | Excellent | Embedded serial links |

**Key Points**

- Every framing method answers **where a frame starts, where it ends, and how to stay transparent**.
- **Delimiters are cheap but need transparency measures** (stuffing, escaping, or an encoded alphabet).
- **Length fields are transparent but fragile**: protect them with a check, or combine them with a sync pattern.
- **Time gaps need no overhead bytes but depend on timing accuracy**, which makes them weak in software-driven and buffered environments.
- **Physical-layer violations and preambles are efficient, but they are tied to one layer's coding**, so higher layers still define their own framing.
- Layers **nest**: a PPP frame may sit inside an Ethernet frame, which sits inside a gateway's TCP stream. Each layer applies its own framing, and each uses its own error check.
- A frame is only trustworthy after its **check value passes**. Framing finds the boundaries. Error detection decides whether the contents are acceptable.

#### Choosing a Framing Method

[Inference] The decision flow below is a simplified design heuristic, not a standard procedure.

```mermaid
flowchart TD
    Start["Choose a framing method"] --> Q1{"Does the physical layer offer spare symbols or a preamble?"}
    Q1 -- "Yes" --> PHY["Use physical-layer delimiters plus a frame check"]
    Q1 -- "No" --> Q2{"Is the medium a byte stream such as UART or TCP?"}
    Q2 -- "Yes" --> Q3{"Is timing accuracy guaranteed, such as dedicated hardware timers?"}
    Q3 -- "Yes, and simplicity matters" --> GAP["Time-gap framing (Modbus RTU style)"]
    Q3 -- "No" --> Q4{"Is a bounded, predictable overhead required?"}
    Q4 -- "Yes" --> COBS["COBS with a zero delimiter, or length field plus sync and CRC"]
    Q4 -- "No" --> BYTE["Flag byte with byte stuffing, or length field plus CRC"]
    Q2 -- "No (bit stream)" --> BIT["Flag bits with bit stuffing (HDLC style)"]
```

---

### Efficiency Calculations

#### Framing Overhead

For a frame with $H$ bits of framing overhead (delimiters, header, length, check) and $L$ payload bits, the efficiency is:

$$\eta = \frac{L}{L + H}$$

When stuffing adds an expected $S(L)$ extra bits that depend on the payload:

$$\eta = \frac{L}{L + H + S(L)}$$

**Example (byte-stuffed frame).** A PPP-like frame has 2 flag bytes, a 2-byte address and control, a 2-byte protocol field, and a 2-byte FCS, so $H = 8$ bytes. The payload is 100 bytes. With the expected stuffing expansion of 0.78% on random data, $S \approx 0.78$ bytes of the payload plus a small amount on the headers.

$$\eta \approx \frac{100}{100 + 8 + 0.8} \approx 91.9\%$$

In the worst case (every payload byte requires escaping), $S = 100$ bytes:

$$\eta = \frac{100}{100 + 8 + 100} \approx 48.1\%$$

The worst case matters for timing budgets: a link must be able to carry the largest possible stuffed frame within its deadline.

**Example (gap overhead in Modbus RTU).** A 8-byte request at 9600 bit/s with 11-bit characters takes $8 \times 1.146 = 9.17$ ms. The mandatory $t_{3.5}$ silence of about 4.01 ms between frames reduces the line utilization to:

$$\frac{9.17}{9.17 + 4.01} \approx 69.6\%$$

This is the cost of time-gap framing, expressed as idle time instead of overhead bytes.

#### Worst-Case Stuffed Length

For bit stuffing, the longest stuffed length of $N$ data bits is reached when the data is all ones, giving:

$$N_{max} = N + \left\lfloor \frac{N}{5} \right\rfloor$$

**Example.** A 1000-bit payload of all ones becomes $1000 + 200 = 1200$ bits, which takes 20% longer on the wire.

---

### Layered Framing Example: Modbus TCP Through a Serial Gateway

A SCADA host sends a Modbus request that passes through a serial gateway to an RS-485 device. Several framing methods appear in one transaction:

1. **Ethernet** frames the packet: preamble and SFD, destination and source MAC, EtherType, payload, FCS, and an interframe gap.
2. **IP and TCP** add their own headers with lengths (the IPv4 total length field, the TCP data offset).
3. **MBAP header** inside the TCP stream: transaction ID, protocol ID, length, and unit ID. The length field lets the gateway find the boundary of each Modbus message in the TCP byte stream.
4. **Gateway conversion**: the gateway removes the MBAP header, builds a Modbus RTU frame (address, function, data, CRC-16), and transmits it on RS-485 with a $t_{3.5}$ silent interval before and after it.
5. **Slave response**: the slave replies using RTU time-gap framing. The gateway detects the end of the reply by silence, validates the CRC, rebuilds an MBAP header with the original transaction ID, and sends it over TCP.

Each hop uses a different framing method. Failure modes therefore differ by hop: a missing end gap on the serial side, a wrong MBAP length on the TCP side, or an Ethernet FCS error on the LAN.

---

### Practical Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Modbus RTU replies split in two or merged with the next frame | Inter-character gap exceeded $t_{1.5}$, or the gap before the next request was shorter than $t_{3.5}$ | USB-serial adapter buffering, OS scheduling latency, gateway timing settings, baud rate and fixed-timing rules above 19 200 bit/s |
| Receiver reports many framing errors on a UART link | Baud rate, data bits, parity, or stop bits mismatch | Serial settings at both ends, crystal accuracy, cable quality |
| PPP or SLIP link works for text but fails on binary files | Escaping of flag or control characters not handled, or ACCM mismatch | Escape-map negotiation, transparent mode, software flow control (XON/XOFF) interfering with data |
| HDLC link reports aborts or frequent CRC errors | Noise producing runs of 1s, clock slips, or a transmitter underrun | Clock source, bit error rate, driver configuration |
| TCP-based protocol works with small messages but fails with large ones | Code assumes one `recv` call equals one message | Use of a read-exact loop and length-field parsing |
| After one corrupted frame, the receiver keeps failing for a long time | Length-based parser lost synchronization and does not rescan | Resynchronization logic, sync pattern search, header CRC |
| Ethernet port counters show runts, giants, or alignment errors | Collisions, duplex mismatch, bad cable, or faulty NIC | Duplex and speed settings, cable test, port statistics |
| CAN controller reports stuff errors | Wrong bit timing, noisy bus, or poor termination | Bit rate and sample point settings, termination resistors, cabling |
| PROFIBUS stations report invalid telegrams | Wrong baud rate, missing termination, or repeated length bytes disagree | Baud rate, bus termination, cable shielding, telegram capture |
| Gateway truncates or merges frames | Timeout-based frame detection tuned for the wrong baud rate | Gateway frame-timeout setting versus character time and slave response time |

Observed symptoms vary by device and implementation, so these are starting points rather than definitive diagnoses.

---

### Practice Problems

1. **Bit stuffing.** Apply HDLC bit stuffing to the data `1111101111110111`. Give the stuffed bit string and the number of bits added. Then show that the receiver recovers the original data.
2. **Byte stuffing.** Using PPP escaping (flag `0x7E`, escape `0x7D`, XOR `0x20`), encode the payload `7E 7D 41 7E`. Give the transmitted bytes, including the leading and trailing flags.
3. **Modbus RTU timing.** At 19 200 bit/s with 11-bit characters, compute the character time, $t_{1.5}$, and $t_{3.5}$ using the character-time formulas. What does the specification recommend instead above 19 200 bit/s?
4. **Length-based framing.** A frame is `AA 03 10 20 30 9D`, where `AA` is sync, `03` is the length, `10 20 30` is the payload, and the last byte is the two's complement checksum of the length and payload bytes. Verify that the checksum is correct.
5. **False sync.** A system uses a 12-bit sync pattern in a random bit stream. What is the probability that a given bit position matches it, and how many false matches are expected in 100 000 positions?
6. **Efficiency.** A frame has 10 bytes of framing overhead and carries a 200-byte payload. Compute the efficiency without stuffing, and the efficiency in the worst case if byte stuffing doubles the payload.
7. **Worst-case bit stuffing.** What is the longest stuffed length for a 500-bit payload, and what is the percentage increase?
8. **Concept.** Why does a length field need its own protection (or a sync pattern) for reliable resynchronization?

**Answers**

1. Data `1111101111110111`. Scan: the first five 1s (`11111`) are followed by 0, but a 0 is inserted after any five 1s anyway, giving `11111` `0` then the original `0` follows. After the original `0`, the next run `111111` (six 1s): insert a 0 after the first five, giving `11111` `0` `1`. Then the original `0`, then `111`. Stuffed result: `11111` `0` `0` `11111` `0` `1` `0` `111` = `1111100111110101​0111`. To avoid hand-error, count by program: the first run of five 1s needs one inserted 0, the run of six needs one inserted 0, so 2 bits are added and the stuffed string is `111110011111010111` (18 bits from 16). The receiver removes the 0 that follows every five consecutive 1s and gets back `1111101111110111`.
2. `7E` becomes `7D 5E`, `7D` becomes `7D 5D`, `41` stays `41`, and `7E` becomes `7D 5E`. Transmitted: `7E 7D 5E 7D 5D 41 7D 5E 7E`.
3. Character time $= 11/19200 = 0.573$ ms. $t_{1.5} = 0.859$ ms. $t_{3.5} = 2.005$ ms. Above 19 200 bit/s the specification recommends fixed values of 750 µs for $t_{1.5}$ and 1.75 ms for $t_{3.5}$.
4. Sum of length and payload: $0x03 + 0x10 + 0x20 + 0x30 = 0x63$. The two's complement checksum is $256 - 99 = 157 = 0x9D$. The given checksum `9D` matches, so the frame is valid.
5. $2^{-12} = 1/4096 \approx 2.44 \times 10^{-4}$. In 100 000 positions: about $100\,000/4096 \approx 24.4$ false matches.
6. Without stuffing: $200/210 \approx 95.2\%$. In the worst case, the payload becomes 400 bytes: $200/(400 + 10) \approx$ useful fraction of the original 200 bytes over the total 410 bytes sent, which is $200/410 \approx 48.8\%$.
7. $500 + \lfloor 500/5 \rfloor = 600$ bits. The increase is $100/500 = 20\%$.
8. If the length field is corrupted, the receiver computes a wrong frame end and may swallow part of the next frame, losing track of boundaries. A header check (or a repeated length, as in PROFIBUS) detects the corruption, and a sync pattern gives a place to resume scanning.

**Conclusion**

Framing turns an undifferentiated stream into discrete messages by answering three questions: where a frame starts, where it ends, and how arbitrary data can be carried without confusing the receiver. Time-gap framing costs no bytes but depends on timing. Length-based framing is transparent but fragile if the length is damaged. Delimiters with byte or bit stuffing are robust and self-resynchronizing at the price of data-dependent overhead. Physical-layer coding violations, preambles, and fixed slots are efficient but tied to a specific transmission layer. Real industrial systems stack these methods, so one transaction may cross several framing layers, each with its own failure modes. Reliable designs combine a clear boundary rule, a protected length or sync pattern, a frame check value, and explicit resynchronization logic.

**Related Topics**

- Error detection: parity, checksum, LRC, and CRC
- Error correction: FEC and ARQ
- Synchronous vs asynchronous transmission
- Line coding: Manchester, NRZI, 4B/5B, and 8b/10b
- HDLC, PPP, and SLIP protocol details
- Modbus RTU, ASCII, and TCP framing
- PROFIBUS, DNP3, and CAN frame formats
- Ethernet frame format and interframe gap
- TCP stream segmentation and message boundary handling
- Packet capture and protocol analyzer techniques
- Time-Sensitive Networking and cyclic frame scheduling
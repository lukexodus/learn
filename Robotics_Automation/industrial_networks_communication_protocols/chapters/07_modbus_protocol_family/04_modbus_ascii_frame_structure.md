## Modbus ASCII Frame Structure

### Introduction

Modbus ASCII is the human-readable serial transmission mode defined in the *Modbus over Serial Line Specification and Implementation Guide (V1.02)*. It carries the same transport-independent Modbus Protocol Data Unit (PDU), a one-byte function code followed by function-specific data, as Modbus RTU and Modbus TCP, but every byte of the message is encoded as two ASCII hexadecimal characters. Frames are explicitly delimited by a leading colon (`:`) and a trailing carriage return/line feed pair (CR LF), and integrity is protected by an 8-bit Longitudinal Redundancy Check (LRC) instead of a CRC-16. Because delimiters rather than silent intervals mark frame boundaries, ASCII mode tolerates gaps of up to one second between characters, which makes it suitable for slow links, radio modems, dial-up lines, and software stacks with poor timer resolution.

**Key Points**

- Frame = `:` + Address (2 chars) + Function Code (2 chars) + Data (2n chars) + LRC (2 chars) + CR + LF.
- Each binary byte is transmitted as two ASCII characters from the set `0`–`9` and `A`–`F` (uppercase).
- Error check is an 8-bit LRC: the two's complement of the 8-bit sum of the binary message bytes.
- Default character format is 10 bits: 1 start, 7 data (LSB first), 1 parity (even), 1 stop.
- The maximum frame is 513 characters: 1 (colon) + 2 (address) + 2 (function) + 504 (data) + 2 (LRC) + 2 (CR LF).
- Inter-character timeout is 1 second by default; there is no 3.5-character silence requirement.
- Throughput is roughly half that of RTU at the same baud rate because each data byte takes two characters.

### Frame Structure

```plaintext
+-------+---------+---------------+-------------------+---------+-------+
| Start | Address | Function Code | Data              | LRC     | End   |
| ':'   | 2 chars | 2 chars       | 0 to 2 x 252 chars| 2 chars | CR LF |
| 1 chr |         |               |                   |         | 2 chr |
+-------+---------+---------------+-------------------+---------+-------+
|<------------ hex-encoded PDU + address ---->|
```

#### Field Definitions

| Field | Size (characters) | Description |
| --- | --- | --- |
| Start | 1 | ASCII colon `:` (0x3A) marks the beginning of a frame |
| Address | 2 | Server address as two hex characters; 01–F7 (1–247) for unicast, 00 for broadcast |
| Function Code | 2 | Operation code as two hex characters; in an exception response the high bit is set (FC + 0x80) |
| Data | 0 to 504 | Function-specific bytes, each encoded as two hex characters |
| LRC | 2 | 8-bit checksum of Address + Function Code + Data, encoded as two hex characters |
| End | 2 | Carriage return (0x0D) followed by line feed (0x0A) |

The CR LF terminator is the default; the specification allows the end-of-frame character (the LF) to be configured to a different value on some devices, but CR LF is the interoperable default.

$$N_{chars,max} = 1 + 2 + 2 + 2\cdot 252 + 2 + 2 = 513$$

#### Character Encoding

Only the following characters are valid within the body of a frame (between the colon and CR):

| Character Set | ASCII Codes |
| --- | --- |
| `0`–`9` | 0x30–0x39 |
| `A`–`F` (uppercase) | 0x41–0x46 |

A byte with binary value `0x5B` is transmitted as the two characters `5` (0x35) and `B` (0x42). The most significant nibble is sent first. Lowercase hexadecimal letters are not permitted by the specification, although some receivers tolerate them; senders should always use uppercase.

**Example: Encoding a Byte**

$$\text{byte} = 0xC5 \;\Rightarrow\; \text{chars} = \text{'C'}(0x43),\ \text{'5'}(0x35)$$

On the wire, the two ASCII characters are sent as 0x43 followed by 0x35, each in its own serial character frame.

### Character Format

Each ASCII character is a 7-bit value, so only 7 data bits are transmitted.

| Configuration | Start | Data | Parity | Stop | Total Bits |
| --- | --- | --- | --- | --- | --- |
| Default (mandatory to support) | 1 | 7 | Even | 1 | 10 |
| Optional | 1 | 7 | Odd | 1 | 10 |
| Optional | 1 | 7 | None | 2 | 10 |

Data bits are sent least significant bit first. Some devices also support 8-bit configurations (for example 8N1); both ends must use identical settings, and any timing calculation must use the actual bit count.

$$t_{char} = \frac{N_{bits}}{\text{baud}} = \frac{10}{\text{baud}}$$

### LRC Error Check

The Longitudinal Redundancy Check is computed over the **binary** values of the Address, Function Code, and Data fields. The start colon, the LRC itself, and the CR LF terminator are excluded. The characters are not summed as ASCII codes; the pairs are first converted back to bytes.

#### Calculation

1. Convert each ASCII character pair in the message (excluding colon, LRC, and CR LF) into a binary byte.
2. Add all bytes together, discarding carries beyond 8 bits (sum modulo 256).
3. Take the two's complement of the result: subtract it from 0x100.
4. Encode the resulting byte as two uppercase ASCII hex characters.

$$\text{LRC} = \left(256 - \left(\sum_{i} b_i \bmod 256\right)\right) \bmod 256 = \left(-\sum_{i} b_i\right) \bmod 256$$

#### Verification Property

The receiver may recompute the LRC and compare it with the received value, or add all the message bytes including the LRC and confirm the 8-bit sum is 0x00.

$$\left(\sum_{i} b_i + \text{LRC}\right) \bmod 256 = 0$$

**Example: LRC Calculation**

Message to read 2 holding registers starting at PDU address 0 from server 1: bytes `01 03 00 00 00 02`.

| Step | Value |
| --- | --- |
| Sum | 0x01 + 0x03 + 0x00 + 0x00 + 0x00 + 0x02 = 0x06 |
| Two's complement | 0x100 − 0x06 = 0xFA |
| LRC | 0xFA |
| Transmitted characters | `F`, `A` |

Complete frame as ASCII text:

```plaintext
:010300000002FA<CR><LF>
```

Verification: 0x06 + 0xFA = 0x100, which truncates to 0x00 in 8 bits, so the frame is valid.

**Example: Python Implementation**

```python
def lrc(data: bytes) -> int:
    return (-sum(data)) & 0xFF

def build_ascii_frame(pdu_with_addr: bytes) -> bytes:
    body = pdu_with_addr.hex().upper()
    check = f"{lrc(pdu_with_addr):02X}"
    return b":" + (body + check).encode("ascii") + b"\r\n"

def parse_ascii_frame(frame: bytes) -> bytes:
    if not (frame.startswith(b":") and frame.endswith(b"\r\n")):
        raise ValueError("bad delimiters")
    hex_part = frame[1:-2].decode("ascii")
    if len(hex_part) % 2 or len(hex_part) < 6:
        raise ValueError("bad length")
    raw = bytes.fromhex(hex_part)
    if sum(raw) & 0xFF:
        raise ValueError("LRC mismatch")
    return raw[:-1]   # address + PDU without LRC

req = bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x02])
print(build_ascii_frame(req))
```

**Output**

```plaintext
b':010300000002FA\r\n'
```

**Example: C Implementation**

```c
uint8_t modbus_lrc(const uint8_t *buf, size_t len) {
    uint8_t sum = 0;
    while (len--) {
        sum += *buf++;      /* 8-bit wrap-around discards carries */
    }
    return (uint8_t)(-(int8_t)sum);
}
```

#### Error Detection Capability

The LRC is a simple additive checksum. It detects all single-bit errors and many multi-bit errors, but it is considerably weaker than CRC-16. It cannot detect errors that cancel in the sum (for example, two bytes in the frame swapped in position, or compensating bit flips in the same bit position of different bytes). The probability of an undetected random error is roughly $2^{-8}$ (about 0.4 %) for random corruption, compared with about $2^{-16}$ for CRC-16. The per-character parity bit provides an additional layer of detection.

### Message Examples

#### Read Holding Registers (FC 03)

Read 3 registers starting at PDU address 107 (0x006B) from server 17 (0x11).

| Component | Binary | ASCII Characters |
| --- | --- | --- |
| Start | n/a | `:` |
| Address | 0x11 | `11` |
| Function | 0x03 | `03` |
| Start address | 0x006B | `006B` |
| Quantity | 0x0003 | `0003` |
| LRC | computed | `7E` |
| End | CR LF | `<CR><LF>` |

LRC: 0x11 + 0x03 + 0x00 + 0x6B + 0x00 + 0x03 = 0x82; two's complement = 0x100 − 0x82 = 0x7E.

```plaintext
Request:  :11030 06B00037E<CR><LF>
```

Written without the illustrative space:

```plaintext
Request:  :1103006B00037E<CR><LF>
```

A response returning register values 0x022B, 0x0000, 0x0064:

| Component | ASCII Characters |
| --- | --- |
| Start | `:` |
| Address | `11` |
| Function | `03` |
| Byte count | `06` |
| Register 1 | `022B` |
| Register 2 | `0000` |
| Register 3 | `0064` |
| LRC | `55` |
| End | `<CR><LF>` |

LRC: 0x11 + 0x03 + 0x06 + 0x02 + 0x2B + 0x00 + 0x00 + 0x00 + 0x64 = 0xAB; two's complement = 0x100 − 0xAB = 0x55.

```plaintext
Response: :110306022B0000006455<CR><LF>
```

#### Write Single Coil (FC 05)

Turn coil 172 (PDU address 0x00AC) ON on server 17. ON is encoded as 0xFF00.

Sum: 0x11 + 0x05 + 0x00 + 0xAC + 0xFF + 0x00 = 0x1BC, truncated to 8 bits = 0xBC; two's complement = 0x100 − 0xBC = 0x44.

```plaintext
Request:  :110500ACFF0044<CR><LF>
Response: :110500ACFF0044<CR><LF>   (echo of the request)
```

#### Exception Response

Reading an invalid address returns FC 0x83 (FC 03 + 0x80) with exception code 02 (Illegal Data Address).

Sum: 0x11 + 0x83 + 0x02 = 0x96; two's complement = 0x100 − 0x96 = 0x6A.

```plaintext
Response: :11830 26A<CR><LF>
```

Written without the illustrative space:

```plaintext
Response: :1183026A<CR><LF>
```

#### Broadcast (Address 00)

Write register 1 = 5 on all servers.

Sum: 0x00 + 0x06 + 0x00 + 0x01 + 0x00 + 0x05 = 0x0C; two's complement = 0xF4.

```plaintext
Request:  :000600010005F4<CR><LF>
Response: none
```

### Receiver State Machine

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Reception: ':' received
    Reception --> Reception: valid hex character received (within 1 s)
    Reception --> Reception: ':' received (restart frame)
    Reception --> Discard: invalid character or timeout exceeded
    Reception --> Validate: CR then LF received
    Discard --> Idle: next ':' or line reset
    Validate --> Processing: length OK, LRC OK, address matches
    Validate --> Idle: LRC error or address mismatch
    Processing --> Emission: unicast response required
    Processing --> Idle: broadcast (no response)
    Emission --> Idle: response sent
```

#### Receiver Rules

1. The receiver ignores all characters until a colon (`:`) is received.
2. After the colon, it accumulates hex characters. A colon received mid-frame restarts reception, which allows quick resynchronization after corruption.
3. Reception completes on receipt of CR followed by LF. The LF is the actual end-of-frame trigger.
4. The receiver checks that the character count is even and at least six characters (address, function, LRC), converts pairs to bytes, and verifies the LRC.
5. A time gap of more than 1 second between two characters in a frame causes the frame to be discarded (the specification's default, configurable on many devices).
6. Frames with an invalid character, bad parity, framing error, or LRC mismatch are silently discarded; the client detects the failure through its response timeout.
7. A server whose address does not match ignores the frame.

#### Transmitter Rules

- Characters are sent contiguously, colon first, CR LF last.
- Because framing does not depend on silence, there is no minimum inter-frame gap requirement equivalent to RTU's $t_{3.5}$; in practice a short delay lets half-duplex RS-485 transceivers switch direction.
- On RS-485 half-duplex, the driver must remain enabled until the final stop bit of the LF has been shifted out.

### Timing and Throughput

Timing sensitivity in ASCII mode is low. The main timers are:

| Timer | Typical Value | Notes |
| --- | --- | --- |
| Inter-character timeout | 1 s (default) | Maximum gap between characters within a frame |
| Response timeout | 100 ms to several seconds | Application and link dependent |
| Turnaround delay (after broadcast) | 100–200 ms typical | Time for servers to complete broadcast writes |

#### Transaction Duration

$$T_{transaction} = \frac{(C_{req} + C_{resp}) \cdot N_{bits}}{\text{baud}} + t_{server}$$

where $C_{req}$ and $C_{resp}$ are the request and response frame lengths in characters.

**Example**

Reading 10 holding registers (FC 03) at 19200 baud with 10-bit characters:

- Request: 1 + 2 + 2 + 4 + 4 + 2 + 2 = 17 characters
- Response: 1 + 2 + 2 + 2 + 40 + 2 + 2 = 51 characters

$$T \approx \frac{(17 + 51)\cdot 10}{19200} = \frac{680}{19200} \approx 35.4\ \text{ms} + t_{server}$$

The same transaction in RTU mode at 19200 baud with 11-bit characters takes about 18.9 ms of wire time, so ASCII is roughly 1.9 times slower.

#### Efficiency Comparison

For a message containing $n$ PDU-plus-address bytes, ASCII transmits $2n + 5$ characters (colon, LRC pair, CR LF) while RTU transmits $n + 2$ characters.

$$\text{Overhead ratio} = \frac{2n + 5}{n + 2} \cdot \frac{10}{11}$$

For $n = 6$: $\frac{17}{8}\cdot\frac{10}{11} \approx 1.93$; for large $n$ the ratio approaches $2\cdot\frac{10}{11} \approx 1.82$.

### Maximum Frame Sizes per Function

The PDU limits are identical to those of RTU, since only the encoding differs.

| Function | Max Quantity | Request Characters | Response Characters |
| --- | --- | --- | --- |
| FC 01 Read Coils | 2000 | 17 | 9 + 500 |
| FC 02 Read Discrete Inputs | 2000 | 17 | 9 + 500 |
| FC 03 Read Holding Registers | 125 | 17 | 9 + 500 |
| FC 04 Read Input Registers | 125 | 17 | 9 + 500 |
| FC 05 Write Single Coil | 1 | 17 | 17 (echo) |
| FC 06 Write Single Register | 1 | 17 | 17 (echo) |
| FC 15 Write Multiple Coils | 1968 | up to 19 + 492 | 17 |
| FC 16 Write Multiple Registers | 123 | up to 19 + 492 | 17 |

Response length for a register read of $N$ registers is $1 + 2 + 2 + 2 + 4N + 2 + 2 = 4N + 11$ characters.

### Implementation Considerations

- **Buffering:** Store the received characters in a buffer of at least 513 bytes; convert pairs to binary after CR LF, or on the fly with a nibble accumulator.
- **Nibble conversion:** Reject any character outside `0`–`9` and `A`–`F`. A lookup table or arithmetic (`c - '0'` for digits, `c - 'A' + 10` for letters) suffices.
- **Text-based tooling:** Because frames are printable ASCII, they can be inspected in a terminal, generated by scripts, and logged as plain text.
- **Resynchronization:** Because the colon is a unique start marker, a receiver can recover from noise on the next frame boundary without timing assumptions.
- **Parity and 7-bit data:** With 7 data bits plus parity the UART hardware detects single-bit errors per character, complementing the LRC. If a device is configured for 8 data bits, ensure that the ASCII values still stay within the 7-bit range.
- **Interoperability:** Not every Modbus device supports ASCII mode; RTU is much more common. Check the device documentation and DIP-switch or configuration options.

### Physical Layer Notes

ASCII mode uses the same physical layers as RTU: RS-485 two-wire (most common), RS-232 point-to-point, or RS-422 four-wire. Termination (120 Ω at both trunk ends), bias resistors at one point, daisy-chain topology, and shielded twisted-pair cable apply equally. The relaxed timing makes ASCII mode more forgiving when the link includes:

- USB-to-serial adapters that buffer characters.
- Serial-over-IP servers or terminal servers.
- Radio modems or other store-and-forward devices that introduce jitter.
- Non-real-time operating systems where timers are coarse.

### Comparison with RTU and TCP

| Feature | Modbus ASCII | Modbus RTU | Modbus TCP |
| --- | --- | --- | --- |
| Start delimiter | `:` | ≥ 3.5 char silence | None (MBAP header) |
| End delimiter | CR LF | ≥ 3.5 char silence | Length field in MBAP |
| Encoding | 2 hex chars per byte | Binary | Binary |
| Error check | LRC (8-bit) | CRC-16 | TCP checksum / Ethernet FCS |
| Character format | 10 bits (7E1 default) | 11 bits (8E1 default) | Not applicable |
| Inter-character tolerance | Up to 1 s | 1.5 char times | Not applicable |
| Maximum frame | 513 characters | 256 bytes | 260 bytes |
| Relative wire efficiency | About 0.5× RTU | Baseline | Depends on network |
| Human readable | Yes | No | No |
| Timing sensitivity | Low | High | Low |

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| No response | Wrong baud rate, parity, or data bits (7 vs 8); mode set to RTU on the server | Match the serial settings and confirm ASCII mode on both ends |
| LRC errors | Computing LRC over ASCII codes instead of binary values, or including the colon or CR LF | Convert pairs to bytes first; exclude delimiters |
| Frames ignored | Lowercase hex, missing CR LF, or a non-standard end character | Send uppercase hex with CR LF; check the configured end-of-frame character |
| Intermittent errors | Noise, missing termination, floating idle line | Add terminators and bias, use shielded cable |
| Timeouts on slow links | Response timeout shorter than link latency | Increase the response timeout; ASCII frames are about twice as long |
| Odd character count | Dropped or extra character | Verify the cabling and UART settings; check for buffer overflow |
| Garbled data after broadcast | Next request sent too soon | Add a turnaround delay of 100–200 ms |

A serial terminal or protocol analyzer is especially effective for ASCII mode: frames are readable as text, so a misplaced colon, missing terminator, or wrong LRC is visible at a glance.

### Design Guidelines

1. Use ASCII mode when link latency or timer resolution rules out RTU, or when human-readable diagnostics are valuable; otherwise prefer RTU for efficiency.
2. Always transmit uppercase hexadecimal characters and the standard CR LF terminator.
3. Compute the LRC over the binary bytes of Address, Function, and Data only.
4. Validate character set, even length, minimum length, and LRC before processing a frame.
5. Configure the same data bits, parity, and stop bits on every device on the segment.
6. Size buffers for the full 513-character frame and reject anything longer.
7. Treat the 1-second inter-character timeout as a default; tune it to the link where the device allows.

**Conclusion**

The Modbus ASCII frame wraps the standard Modbus address and PDU in a printable, delimiter-based envelope: a leading colon, hex-encoded bytes, an 8-bit LRC, and a trailing CR LF. This trades roughly half of RTU's throughput and a weaker error check for tolerance of large inter-character gaps, simple frame recovery, and easy human inspection. Correct implementation hinges on encoding each byte as two uppercase hex characters, computing the LRC as the two's complement of the 8-bit binary sum, and applying the correct 7-bit (or configured) character format at both ends. Defaults, terminator options, and timeout tolerances vary by vendor, so device documentation should always be consulted.

**Related Topics**

- Modbus RTU Frame Structure and Timing
- Modbus TCP and the MBAP Header
- LRC and CRC Error Detection Compared
- Modbus Function Codes and Exception Responses
- Modbus Data Model (Coils, Discrete Inputs, Input Registers, Holding Registers)
- Serial Character Formats: Parity, Data Bits, and Stop Bits
- RS-485 Physical Layer, Termination, and Biasing
- Modbus Serial Diagnostics (FC 08) and Counters
- Modbus Gateways and Serial-to-Ethernet Conversion
- Protocol Analyzers and Serial Capture Techniques
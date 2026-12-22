## Modbus ASCII Framing and LRC

### Overview

Modbus ASCII is the optional, human-readable transmission mode of the Modbus serial line profile. Instead of sending each byte as a single 8-bit character (as Modbus RTU does), it sends every byte as **two ASCII hexadecimal characters**, and it delimits frames with explicit characters instead of silent line intervals. The error check is an 8-bit **LRC (Longitudinal Redundancy Check)** instead of the 16-bit CRC used by RTU. The payload is the same **Protocol Data Unit (PDU)**, a function code plus data, that is also carried by RTU and Modbus/TCP, preceded by a one-byte device address.

**Key Points**

- ASCII frame layout: `':' (0x3A) | Address (2 chars) | Function (2 chars) | Data (2n chars) | LRC (2 chars) | CR LF (0x0D 0x0A)`.
- Characters are **7 data bits** (ASCII), so each character is **10 bits** on the line (start + 7 data + parity + stop, or 7N2 with no parity).
- The LRC is the **two's complement of the 8-bit sum of the binary bytes** (address, function code, data), computed **before** hex encoding and excluding the colon and CR LF.
- The line can stay idle between characters for up to about **1 second** without invalidating the frame, which makes ASCII tolerant of poor timing.
- The price is throughput: about **1.8–1.9 times** the line time of RTU for the same message, and a weaker error check (LRC versus CRC-16).
- ASCII support is optional in the specification, while RTU is mandatory.

---

### Frame Structure

| Field | Size (characters) | Content |
| --- | --- | --- |
| Start | 1 | Colon `:` (0x3A) |
| Address | 2 | Hex of the server address byte (00 = broadcast, 01–F7 = servers 1–247) |
| Function Code | 2 | Hex of the function code byte |
| Data | 0 to 504 | Hex of 0–252 data bytes |
| LRC | 2 | Hex of the 8-bit LRC |
| End | 2 | Carriage return (0x0D), line feed (0x0A) |

For a PDU of $n$ bytes (function code plus data), the number of characters in the frame is:

$$N_{\text{chars}} = 1_{\text{start}} + 2_{\text{address}} + 2n_{\text{PDU}} + 2_{\text{LRC}} + 2_{\text{CR LF}} = 2n + 7$$

The maximum PDU is 253 bytes, so the maximum frame is $2 \times 253 + 7 = 513$ characters. The shortest frame (an exception response with $n = 2$) has 11 characters.

#### Character Rules

- Valid hex digits are `0`–`9` and **uppercase** `A`–`F`. Transmitters should emit uppercase. Some receivers also accept lowercase [Inference: behavior varies by device, so do not rely on it].
- Each frame carries an **even number** of characters between the colon and CR LF, since every byte is two characters.
- Any character other than a hex digit between the start and end delimiters invalidates the frame (except a new `:`, which restarts reception).

#### Serial Character Format

| Property | Specification |
| --- | --- |
| Data bits | 7 (ASCII), least significant bit first |
| Parity | **Even** (default). Odd and none are allowed |
| Stop bits | 1 with parity, **2 with no parity**, so that each character is 10 bits |
| Mandatory baud rates | 9600 and 19200 bit/s (19200 is the default) |

#### Frame Layout Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 310" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>(svg_diagram) Modbus ASCII Frame Layout</title>
<rect x="0" y="0" width="800" height="310" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">(svg_diagram) Modbus ASCII Frame Layout</text>
<rect x="20" y="60" width="70" height="60" fill="#f3f4f6" stroke="#6b7280" />
<text x="55" y="86" text-anchor="middle" font-weight="bold" fill="#111111">Start</text>
<text x="55" y="106" text-anchor="middle" fill="#111111">':' 1 char</text>
<rect x="90" y="60" width="90" height="60" fill="#dbeafe" stroke="#1d4ed8" />
<text x="135" y="86" text-anchor="middle" font-weight="bold" fill="#111111">Address</text>
<text x="135" y="106" text-anchor="middle" fill="#111111">2 chars</text>
<rect x="180" y="60" width="90" height="60" fill="#dcfce7" stroke="#15803d" />
<text x="225" y="86" text-anchor="middle" font-weight="bold" fill="#111111">Function</text>
<text x="225" y="106" text-anchor="middle" fill="#111111">2 chars</text>
<rect x="270" y="60" width="290" height="60" fill="#fef9c3" stroke="#a16207" />
<text x="415" y="86" text-anchor="middle" font-weight="bold" fill="#111111">Data</text>
<text x="415" y="106" text-anchor="middle" fill="#111111">0 to 504 chars (2 per byte)</text>
<rect x="560" y="60" width="90" height="60" fill="#fee2e2" stroke="#b91c1c" />
<text x="605" y="86" text-anchor="middle" font-weight="bold" fill="#111111">LRC</text>
<text x="605" y="106" text-anchor="middle" fill="#111111">2 chars</text>
<rect x="650" y="60" width="130" height="60" fill="#f3f4f6" stroke="#6b7280" />
<text x="715" y="86" text-anchor="middle" font-weight="bold" fill="#111111">End</text>
<text x="715" y="106" text-anchor="middle" fill="#111111">CR LF, 2 chars</text>
<line x1="90" y1="140" x2="650" y2="140" stroke="#444444" stroke-width="2" />
<line x1="90" y1="134" x2="90" y2="146" stroke="#444444" stroke-width="2" />
<line x1="650" y1="134" x2="650" y2="146" stroke="#444444" stroke-width="2" />
<text x="370" y="162" text-anchor="middle" fill="#111111">Each pair of hex characters encodes one binary byte</text>
<line x1="90" y1="178" x2="560" y2="178" stroke="#b91c1c" stroke-width="2" />
<line x1="90" y1="172" x2="90" y2="184" stroke="#b91c1c" stroke-width="2" />
<line x1="560" y1="172" x2="560" y2="184" stroke="#b91c1c" stroke-width="2" />
<text x="325" y="200" text-anchor="middle" fill="#111111">LRC is calculated over the binary bytes of this span only</text>
<rect x="20" y="220" width="760" height="76" fill="#f3f4f6" stroke="#6b7280" />
<text x="400" y="244" text-anchor="middle" font-weight="bold" fill="#111111">Example request on the wire (17 characters)</text>
<text x="400" y="266" text-anchor="middle" font-family="monospace" fill="#111111">: 11 03 00 6B 00 03 7E CR LF</text>
<text x="400" y="286" text-anchor="middle" font-family="monospace" fill="#111111">3A 31 31 30 33 30 30 36 42 30 30 30 33 37 45 0D 0A</text>
</svg>

---

### LRC (Longitudinal Redundancy Check)

#### Definition

The LRC is an 8-bit field containing the **two's complement of the 8-bit sum** of all message bytes from the address through the end of the data field. Carries beyond 8 bits are discarded.

$$\text{LRC} = \left(-\sum_{i=1}^{m} b_i\right) \bmod 256$$

where $b_1 \dots b_m$ are the binary bytes of Address + Function Code + Data. Equivalent forms: $\text{LRC} = (256 - (\text{sum} \bmod 256)) \bmod 256$, or $\text{LRC} = ((\sim\text{sum}) + 1) \,\&\, 0\text{xFF}$.

#### Algorithm

1. Convert the ASCII character pairs of Address, Function Code and Data into **binary bytes**.
2. Add all the bytes into an 8-bit accumulator, discarding carries.
3. Take the two's complement of the accumulator: invert all bits and add 1 (equivalently, subtract the sum from 256).
4. Convert the resulting byte to two uppercase hex characters and append it before the CR LF.

#### Verification at the Receiver

The receiver decodes the hex pairs back to bytes (excluding colon and CR LF) and adds **all** bytes **including the received LRC byte**. A correct frame yields:

$$\left(\sum_{i=1}^{m} b_i + \text{LRC}\right) \bmod 256 = 0$$

#### Step-by-Step Example

Request: server 0x11, function 0x03, data `00 6B 00 03`.

| Step | Calculation | Result |
| --- | --- | --- |
| Sum of bytes | $0\text{x}11 + 0\text{x}03 + 0\text{x}00 + 0\text{x}6\text{B} + 0\text{x}00 + 0\text{x}03$ | 0x82 |
| Invert bits | $\sim 0\text{x}82$ | 0x7D |
| Add 1 | $0\text{x}7\text{D} + 1$ | **0x7E** |
| Check | $0\text{x}82 + 0\text{x}7\text{E} = 0\text{x}100 \to 0\text{x}00$ | Valid |

The frame is `:1103006B00037E` followed by CR LF.

#### Error Detection Properties

- **Every single-bit error** is detected: flipping one bit changes one byte by $\pm 2^k$, which changes the sum modulo 256 by a nonzero amount.
- Errors that alter several bytes can **cancel each other** in the sum and go undetected. Examples are an increment in one byte offset by a decrement in another, or **swapped bytes**, because addition is order-insensitive.
- For random corruption, the chance that a corrupted frame passes is roughly $1/256 \approx 0.4\%$ [Inference: assumes uniformly distributed random errors], versus about $1/65536$ for the 16-bit CRC used by RTU.
- The LRC is complemented by the **per-character parity bit** (when parity is enabled), which catches single-bit errors within each 7-bit character.
- Like any checksum, the LRC provides no authentication and no protection against deliberate tampering.

#### Common LRC Mistakes

| Mistake | Effect | Correct Practice |
| --- | --- | --- |
| Summing the **ASCII characters** (for example the byte 0x31 for the character `1`) instead of the decoded binary bytes | Wrong LRC (for the example above, 0xA0 instead of 0x7E) | Convert hex pairs to bytes first |
| Including `:` or CR LF in the sum | Wrong LRC | Exclude the delimiters |
| Using the ones' complement without adding 1 | LRC off by one (0x7D instead of 0x7E) | Use the two's complement |
| Sending lowercase hex | Rejected by strict receivers | Send uppercase |
| Omitting the LRC byte when verifying | Cannot use the zero-sum check | Sum **all** bytes, including the LRC |

---

### Worked Frame Examples

| Frame | Binary body (Address + PDU) | LRC | ASCII frame (before CR LF) | Characters |
| --- | --- | --- | --- | --- |
| FC 03 request: read 3 holding registers from 0x006B | `11 03 00 6B 00 03` | 0x7E | `:1103006B00037E` | 17 |
| FC 03 response with 3 registers | `11 03 06 AE 41 56 52 43 40` | 0xCC | `:110306AE4156524340CC` | 23 |
| FC 06 request: write 0x0003 to register 0x0001 | `11 06 00 01 00 03` | 0xE5 | `:110600010003E5` | 17 |
| FC 05 request: coil 0x00AC ON | `11 05 00 AC FF 00` | 0x3F | `:110500ACFF003F` | 17 |
| FC 16 request: write 2 registers from 0x0001 | `11 10 00 01 00 02 04 00 0A 01 02` | 0xCB | `:11100001000204000A0102CB` | 27 |
| Exception response (illegal data address) | `11 83 02` | 0x6A | `:1183026A` | 11 |
| FC 06 broadcast | `00 06 00 01 00 03` | 0xF6 | `:000600010003F6` | 17 |

Each frame is terminated by CR LF (0x0D 0x0A), which is included in the character counts above. The FC 03 response `11 03 06 AE 41 56 52 43 40` carries the same register values as the corresponding RTU example (`AE41`, `5652`, `4340`), so the **same PDU** appears in both modes, and only the surrounding encoding and check differ.

#### Request Annotated Character by Character

```text
:  1 1  0 3  0 0 6 B  0 0 0 3  7 E  CR LF
|  | |  | |  |_____|  |_____|  |_|  |___|
|  | |  | |     |        |      |     End delimiter (0x0D 0x0A)
|  | |  | |     |        |      LRC = 0x7E
|  | |  | |     |        Quantity of registers = 3
|  | |  | |     Starting address = 0x006B
|  | |  | Function code 0x03
|  | |  Server address 0x11
|  Start delimiter ':' (0x3A)
```

---

### Timing and Frame Delimiting

ASCII mode needs no silent-interval timing rules such as RTU's t1.5 and t3.5. Frame boundaries come from the characters themselves.

| Aspect | Behavior |
| --- | --- |
| Frame start | A colon `:` always starts a frame. A colon received **inside** a partial frame **discards the partial frame and starts a new one** |
| Frame end | CR LF. Some devices allow the end character (LF) to be changed [Inference: product-specific feature] |
| Inter-character delay | Up to **1 second** may elapse between two characters before the receiver declares the frame invalid |
| Characters before the colon | Ignored |
| Maximum frame length | 513 characters |
| Response timeout | Application-dependent. It must account for the slower frame time and processing time |

Because delimiting does not depend on precise timing, ASCII mode works over links where jitter is hard to control, such as modems, radio links, terminal servers, and software serial implementations. The transmission time of a frame of $N$ characters is:

$$t_{\text{frame}} = \frac{10\,N}{\text{baud}}$$

The maximum 513-character frame takes about 534.4 ms at 9600 baud.

#### Receiver State Machine

```mermaid
flowchart TD
    IDLE["Idle<br/>discard any character except ':'"] -->|"':' received"| RX["Reception<br/>accumulate characters"]
    RX -->|"':' received again"| RX
    RX -->|"hex digit"| RX
    RX -->|"non-hex character, parity error,<br/>or length over 513"| DROP["Discard frame"]
    RX -->|"inter-character gap over 1 s"| DROP
    RX -->|"CR LF received"| CHK["Validate: even length, minimum length,<br/>hex digits, LRC, address"]
    CHK -->|"any check fails"| DROP
    CHK -->|"valid, other address"| IDLE
    CHK -->|"valid, this server"| PROC["Process request"]
    PROC -->|"unicast"| TX["Send response frame"]
    PROC -->|"broadcast: no reply"| IDLE
    TX --> IDLE
    DROP --> IDLE
```

---

### ASCII versus RTU

| Property | Modbus ASCII | Modbus RTU |
| --- | --- | --- |
| Support in specification | Optional | Mandatory |
| Character encoding | 2 ASCII hex characters per byte | 1 binary byte per character |
| Bits per character on the line | 10 (7 data + parity/stop framing) | 11 (8 data + parity/stop framing) |
| Frame delimiters | `:` start, CR LF end | Silent intervals of at least 3.5 character times |
| Inter-character tolerance | Up to about 1 s | At most 1.5 character times |
| Error check | LRC, 8 bits | CRC-16, 16 bits |
| Maximum frame | 513 characters | 256 bytes |
| Line time for the same message | About 1.8–1.9 times RTU | Baseline |
| Human readability | Readable on a terminal or logged as text | Binary, requires a protocol analyzer |
| Typical use | Modems, radios, legacy systems, software with poor timing control, debugging | Most wired RS-485 installations |

#### Efficiency Comparison

Each data byte costs 20 bits in ASCII mode ($2 \times 10$) versus 11 bits in RTU, a ratio of $20/11 \approx 1.82$ for long frames. The fixed delimiters (colon, LRC, CR LF) raise the ratio for short frames. For the 5-byte-PDU FC 03 request:

| Baud Rate | ASCII (17 chars × 10 bits) | RTU (8 bytes × 11 bits) | Ratio |
| --- | --- | --- | --- |
| 9600 | 17.71 ms | 9.17 ms | 1.93 |
| 19200 | 8.85 ms | 4.58 ms | 1.93 |

These figures count line time only. RTU additionally needs the inter-frame silent intervals, and processing time and master latency apply in both modes.

#### Gateways Between Modes

A gateway converting between ASCII and RTU does more than re-encode: it must decode or encode the hex characters, **discard the incoming check and recompute the outgoing check** (LRC for ASCII, CRC-16 for RTU), and adapt character format (7E1 versus 8E1) and timing rules on each side.

---

### Reference Implementation

**Example: ASCII frame encoder, validator, and streaming receiver**

```python
HEX = set("0123456789ABCDEF")

def lrc(data: bytes) -> int:
    """Two's complement of the 8-bit sum of the BINARY bytes (address + PDU)."""
    return (-sum(data)) & 0xFF

def encode(body: bytes) -> bytes:
    """body = address + PDU (binary). Returns ':' + hex(body + LRC) + CR LF."""
    return b":" + (body + bytes([lrc(body)])).hex().upper().encode("ascii") + b"\r\n"

def decode(frame: bytes):
    """Validate one complete ASCII frame; return (address, pdu) or raise ValueError."""
    if not (frame.startswith(b":") and frame.endswith(b"\r\n")):
        raise ValueError("missing ':' start or CR LF end")
    text = frame[1:-2].decode("ascii", errors="replace")
    if len(text) % 2 or len(text) < 6:
        raise ValueError("odd length or too short")
    if any(c not in HEX for c in text):
        raise ValueError("non-hex character")
    raw = bytes.fromhex(text)
    if sum(raw) & 0xFF != 0:                       # sum including LRC must be 0 mod 256
        raise ValueError(f"LRC error (expected {lrc(raw[:-1]):02X}, got {raw[-1]:02X})")
    return raw[0], raw[1:-1]

class AsciiParser:
    """Character-at-a-time receiver: ':' starts (or restarts) a frame, CR LF ends it."""
    MAX_CHARS = 513
    def __init__(self):
        self.buf = None
    def feed(self, b: int):
        c = bytes([b])
        if c == b":":
            self.buf = bytearray(c)
            return None                              # (re)start frame
        if self.buf is None:
            return None                              # ignore characters before ':'
        self.buf += c
        if len(self.buf) > self.MAX_CHARS:
            self.buf = None
            return "ERR  frame too long"
        if self.buf.endswith(b"\r\n"):
            frame, self.buf = bytes(self.buf), None
            try:
                addr, pdu = decode(frame)
                return f"OK   addr={addr:02X} pdu={pdu.hex(' ').upper()}"
            except ValueError as e:
                return f"ERR  {e}"
        return None

# ---- encode examples ----
examples = {
    "FC03 request":   "11 03 00 6B 00 03",
    "FC03 response":  "11 03 06 AE 41 56 52 43 40",
    "FC06 request":   "11 06 00 01 00 03",
    "FC05 request":   "11 05 00 AC FF 00",
    "FC16 request":   "11 10 00 01 00 02 04 00 0A 01 02",
    "Exception 02":   "11 83 02",
    "Broadcast FC06": "00 06 00 01 00 03",
}
for name, hexstr in examples.items():
    body = bytes.fromhex(hexstr)
    f = encode(body)
    print(f"{name:14s} LRC={lrc(body):02X}  {f.decode().strip()}  ({len(f)} chars)")

# ---- receiver test on a noisy stream ----
stream = (b"noise"
          + encode(bytes.fromhex("11 03 00 6B 00 03"))
          + b":1103006B000" + encode(bytes.fromhex("11 06 00 01 00 03"))   # truncated frame, then a new ':'
          + b":1103006B000300\r\n"                                          # wrong LRC
          + b":11G3006B00037E\r\n")                                         # non-hex character
parser = AsciiParser()
print()
for ch in stream:
    result = parser.feed(ch)
    if result:
        print(result)

# ---- LRC pitfalls ----
body = bytes.fromhex("11 03 00 6B 00 03")
print()
print("correct LRC (binary bytes)      :", f"{lrc(body):02X}")
print("wrong: LRC over ASCII characters:", f"{lrc(b'1103006B0003'):02X}")
print("swapped bytes, same LRC         :", f"{lrc(bytes.fromhex('11 03 6B 00 00 03')):02X}")

# ---- efficiency vs RTU for the same 5-byte PDU ----
n_pdu = 5
chars = 2 * n_pdu + 7
print()
for baud in (9600, 19200):
    a = chars * 10 / baud * 1000
    r = (n_pdu + 3) * 11 / baud * 1000
    print(f"{baud:6d} baud: ASCII {a:5.2f} ms ({chars} chars x 10 bits)  RTU {r:5.2f} ms ({n_pdu+3} bytes x 11 bits)  ratio {a/r:.2f}")
print("max ASCII frame:", 2 * 253 + 7, "chars =", 513 * 10 / 9600 * 1000, "ms at 9600 baud")
```

**Output**

```text
FC03 request   LRC=7E  :1103006B00037E  (17 chars)
FC03 response  LRC=CC  :110306AE4156524340CC  (23 chars)
FC06 request   LRC=E5  :110600010003E5  (17 chars)
FC05 request   LRC=3F  :110500ACFF003F  (17 chars)
FC16 request   LRC=CB  :11100001000204000A0102CB  (27 chars)
Exception 02   LRC=6A  :1183026A  (11 chars)
Broadcast FC06 LRC=F6  :000600010003F6  (17 chars)

OK   addr=11 pdu=03 00 6B 00 03
OK   addr=11 pdu=06 00 01 00 03
ERR  LRC error (expected 7E, got 00)
ERR  non-hex character

correct LRC (binary bytes)      : 7E
wrong: LRC over ASCII characters: A0
swapped bytes, same LRC         : 7E

  9600 baud: ASCII 17.71 ms (17 chars x 10 bits)  RTU  9.17 ms (8 bytes x 11 bits)  ratio 1.93
 19200 baud: ASCII  8.85 ms (17 chars x 10 bits)  RTU  4.58 ms (8 bytes x 11 bits)  ratio 1.93
max ASCII frame: 513 chars = 534.375 ms at 9600 baud
```

The truncated frame `:1103006B000` is silently abandoned when the next colon arrives, and the following complete frame is accepted. The swapped-byte case shows the LRC's blind spot: `11 03 00 6B 00 03` and `11 03 6B 00 00 03` produce the same LRC (0x7E), so a reordering error would pass the check.

---

### Receiver Rules Summary

| Condition | Receiver Action |
| --- | --- |
| Characters before the first `:` | Ignore |
| `:` received during a frame | Discard the partial frame and restart |
| Non-hex character, parity error, or framing error inside the frame | Discard the frame |
| Odd number of hex characters, or frame too short | Discard |
| Frame longer than 513 characters | Discard |
| Gap between characters over about 1 s | Discard the partial frame |
| LRC mismatch | Discard the frame, **send no response** |
| Valid frame addressed to another server | Ignore |
| Valid frame, broadcast address (0) | Execute, **never reply** |
| Valid frame, unacceptable function, address or value | Reply with an **exception response** (function code + 0x80 and an exception code) |

---

### Troubleshooting Guide

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| No response from a device configured for ASCII | The master is in RTU mode (or the reverse), or the character format is wrong | Confirm the same mode on both ends, and the 7E1 / 7N2 / 7O1 setting |
| Frames always rejected for LRC | LRC computed over ASCII characters, delimiters included, or ones' complement used | Compute over decoded binary bytes only, and use the two's complement |
| Frame rejected with correct LRC | Lowercase hex, missing CR LF, or extra characters | Send uppercase hex and exactly `:` ... CR LF |
| Parity errors on every character | Master uses 8-bit characters (8E1) while the device expects 7-bit | Set 7 data bits |
| Intermittent timeouts over a radio or modem link | Frame time longer than expected, or response timeout too short | Include ASCII's longer frame time (roughly 1.9 times RTU) in the timeout |
| Occasional undetected corruption | LRC blind spots (swapped or compensating byte errors) | Use even parity on characters, improve the link quality, or use RTU with CRC-16 if the device allows |
| Two frames run together | Missing CR LF, or a transmitter that does not send the LF | Verify the end delimiter configuration |
| Device ignores frames after a noise burst | Partial frame held until a new `:` arrives | Send a fresh frame beginning with `:`, since the colon restarts reception |

Behavior in several of these cases (lowercase hex tolerance, configurable end character, handling of garbage) is not mandated precisely and varies by vendor and firmware, so confirm with the device documentation and verify with a serial line monitor.

---

**Conclusion**

Modbus ASCII trades speed for robustness and readability. It sends each byte as two uppercase hex characters, frames messages with a leading colon and trailing CR LF, tolerates gaps of up to about a second between characters, and protects the message with an 8-bit LRC computed as the two's complement of the sum of the **binary** bytes. The correct implementation points are easy to state: decode the hex pairs before computing the check, exclude the delimiters, restart on every colon, and discard silently on any validation failure. Its LRC is weaker than the CRC-16 of RTU, and its line time is nearly double, so it is chosen for links with unreliable timing and for easy debugging, not for performance.

---

**Related Topics**

- Modbus RTU Framing, CRC, and Timing
- Modbus over Serial Line Physical Layer (RS-485 and RS-232)
- Serial Character Formats and Parity (7E1, 7N2, 8E1, 8N1)
- Modbus Exception Responses and Error Handling
- Modbus Gateways and RTU/ASCII Conversion
- Modbus Function Codes in Detail
- Modbus TCP and the MBAP Header
- Checksum and Error-Detection Codes in Industrial Protocols
- Modbus Over Modems and Radio Links
- Protocol Analysis and Troubleshooting with Serial Sniffers
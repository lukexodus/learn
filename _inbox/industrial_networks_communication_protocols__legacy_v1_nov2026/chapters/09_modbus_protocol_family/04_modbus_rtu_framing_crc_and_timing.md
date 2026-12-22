## Modbus RTU Framing, CRC, and Timing

### Overview

Modbus RTU (Remote Terminal Unit) is the compact binary transmission mode of the Modbus serial line profile, and it is the mandatory mode for conformant serial devices. A request or response is sent as a single **Application Data Unit (ADU)**: a one-byte device address, the **Protocol Data Unit (PDU)** (function code plus data), and a 16-bit **CRC**. The PDU is the transport-independent part of Modbus, and it is also carried unchanged inside Modbus/TCP. RTU has no start or end delimiter characters. Frames are separated by **silent intervals on the line**, which makes timing part of the protocol itself.

**Key Points**

- RTU ADU layout: `Address (1) | Function Code (1) | Data (0–252) | CRC-16 (2, low byte first)`, with a maximum of 256 bytes.
- Each character is **11 bits** on the line (start + 8 data bits + parity + stop, or start + 8 data bits + 2 stop bits when no parity is used).
- A frame starts after a silent interval of **at least 3.5 character times (t3.5)** and ends with another such interval. A gap greater than **1.5 character times (t1.5)** inside a frame makes the receiver discard the frame.
- The error check is **CRC-16/MODBUS**: polynomial 0x8005 (reflected form 0xA001), initial value 0xFFFF, transmitted low byte first.
- Above 19200 bit/s, the specification recommends **fixed** values: t1.5 = 750 µs and t3.5 = 1750 µs.

---

### RTU Frame Structure

| Field | Size | Description |
| --- | --- | --- |
| Address | 1 byte | 0 = broadcast (writes only, no response); 1–247 = individual server; 248–255 = reserved |
| Function Code | 1 byte | 1–127 for a normal request or response; the value plus 0x80 flags an exception response |
| Data | 0–252 bytes | Function-dependent parameters (starting address, quantity, byte count, values) |
| CRC | 2 bytes | CRC-16 over Address + Function Code + Data, sent **low byte first** |

Size arithmetic:

$$256_{\text{max ADU}} = 1_{\text{address}} + 253_{\text{max PDU}} + 2_{\text{CRC}}$$

The smallest legal frame has **4 bytes** (address, function code, CRC, with no data). A typical exception response is 5 bytes (address, function code with high bit set, exception code, CRC).

#### Serial Character Format

| Property | Specification |
| --- | --- |
| Data bits | 8 (transmitted least significant bit first) |
| Parity | **Even** (default). Odd and none are allowed |
| Stop bits | 1 with parity, **2 with no parity** (keeps 11 bits per character) |
| Mandatory baud rates | 9600 and 19200 bit/s (19200 is the default) |
| Other baud rates | 1200 to 115200 bit/s and higher are permitted as options |

Many field devices use 8N1 (10-bit characters) for convenience, which deviates from the recommended 11-bit format. Timing computations should use the **actual** character length on the wire, and interoperability depends on the device manual [Inference: behavior varies by vendor].

#### Frame Timing Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>(svg_diagram) Modbus RTU Frame and Silent Intervals</title>
<rect x="0" y="0" width="800" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">(svg_diagram) Modbus RTU Frame and Silent Intervals</text>
<rect x="20" y="70" width="110" height="60" fill="#f3f4f6" stroke="#6b7280" stroke-dasharray="6 4" />
<text x="75" y="96" text-anchor="middle" fill="#111111">Silent</text>
<text x="75" y="116" text-anchor="middle" fill="#111111">&gt;= t3.5</text>
<rect x="130" y="70" width="80" height="60" fill="#dbeafe" stroke="#1d4ed8" />
<text x="170" y="96" text-anchor="middle" font-weight="bold" fill="#111111">Address</text>
<text x="170" y="116" text-anchor="middle" fill="#111111">1 byte</text>
<rect x="210" y="70" width="80" height="60" fill="#dcfce7" stroke="#15803d" />
<text x="250" y="96" text-anchor="middle" font-weight="bold" fill="#111111">Function</text>
<text x="250" y="116" text-anchor="middle" fill="#111111">1 byte</text>
<rect x="290" y="70" width="260" height="60" fill="#fef9c3" stroke="#a16207" />
<text x="420" y="96" text-anchor="middle" font-weight="bold" fill="#111111">Data</text>
<text x="420" y="116" text-anchor="middle" fill="#111111">0 to 252 bytes</text>
<rect x="550" y="70" width="60" height="60" fill="#fee2e2" stroke="#b91c1c" />
<text x="580" y="96" text-anchor="middle" font-weight="bold" fill="#111111">CRC Lo</text>
<text x="580" y="116" text-anchor="middle" fill="#111111">1 byte</text>
<rect x="610" y="70" width="60" height="60" fill="#fee2e2" stroke="#b91c1c" />
<text x="640" y="96" text-anchor="middle" font-weight="bold" fill="#111111">CRC Hi</text>
<text x="640" y="116" text-anchor="middle" fill="#111111">1 byte</text>
<rect x="670" y="70" width="110" height="60" fill="#f3f4f6" stroke="#6b7280" stroke-dasharray="6 4" />
<text x="725" y="96" text-anchor="middle" fill="#111111">Silent</text>
<text x="725" y="116" text-anchor="middle" fill="#111111">&gt;= t3.5</text>
<line x1="130" y1="150" x2="670" y2="150" stroke="#444444" stroke-width="2" />
<line x1="130" y1="144" x2="130" y2="156" stroke="#444444" stroke-width="2" />
<line x1="670" y1="144" x2="670" y2="156" stroke="#444444" stroke-width="2" />
<text x="400" y="172" text-anchor="middle" fill="#111111">Frame: characters must be contiguous, with no gap larger than t1.5</text>
<rect x="20" y="196" width="760" height="86" fill="#f3f4f6" stroke="#6b7280" />
<text x="400" y="220" text-anchor="middle" font-weight="bold" fill="#111111">Receiver rules</text>
<text x="400" y="242" text-anchor="middle" fill="#111111">Gap between characters below t1.5: same frame</text>
<text x="400" y="260" text-anchor="middle" fill="#111111">Gap between t1.5 and t3.5: frame is incomplete, discard it</text>
<text x="400" y="278" text-anchor="middle" fill="#111111">Gap of t3.5 or more: previous frame ended, next byte starts a new frame</text>
</svg>

---

### Timing

#### Character Time and Inter-Frame Intervals

With 11 bits per character, one character time is:

$$t_{\text{char}} = \frac{11}{\text{baud}}$$

For baud rates up to 19200 bit/s:

$$t_{1.5} = 1.5 \times \frac{11}{\text{baud}}, \qquad t_{3.5} = 3.5 \times \frac{11}{\text{baud}}$$

For baud rates **above 19200 bit/s**, the fixed values $t_{1.5} = 750\ \mu\text{s}$ and $t_{3.5} = 1750\ \mu\text{s}$ are recommended, because computed times become shorter than most software and hardware can measure reliably.

| Baud Rate | Character Time | t1.5 | t3.5 |
| --- | --- | --- | --- |
| 1200 | 9.167 ms | 13.750 ms | 32.083 ms |
| 2400 | 4.583 ms | 6.875 ms | 16.042 ms |
| 4800 | 2.292 ms | 3.438 ms | 8.021 ms |
| 9600 | 1.146 ms | 1.719 ms | 4.010 ms |
| 19200 | 0.573 ms | 0.859 ms | 2.005 ms |
| 38400 | 0.286 ms | 0.750 ms (fixed) | 1.750 ms (fixed) |
| 57600 | 0.191 ms | 0.750 ms (fixed) | 1.750 ms (fixed) |
| 115200 | 0.095 ms | 0.750 ms (fixed) | 1.750 ms (fixed) |

#### Frame Transmission Time

A frame of $n$ bytes occupies the line for:

$$t_{\text{frame}} = \frac{11\,n}{\text{baud}}$$

The maximum 256-byte ADU takes $256 \times 11 / 9600 \approx 293.3$ ms at 9600 baud.

#### Master and Server Timing Parameters

| Parameter | Meaning | Typical Value |
| --- | --- | --- |
| Inter-frame delay | Minimum silence before and after a frame | $\ge t_{3.5}$ |
| Inter-character timeout | Maximum gap between two bytes of one frame | $\le t_{1.5}$ |
| Turnaround delay | Wait after a **broadcast** request before sending the next request, so servers can finish processing | Commonly 100–200 ms |
| Response timeout | Time the master waits for a response before declaring a failure | Application-dependent: tens of milliseconds to several seconds [Inference: tune per device and baud rate] |
| Server processing time | Time between receiving a request and starting the reply | Device-dependent (sub-millisecond to hundreds of ms) |

#### Transaction Time Estimate

A complete unicast transaction takes approximately:

$$T_{\text{transaction}} \approx t_{\text{req}} + t_{\text{server}} + t_{\text{resp}} + t_{3.5}$$

Example: reading 10 holding registers (FC 03). The request is 8 bytes, and the response is $1 + 1 + 1 + 20 + 2 = 25$ bytes. Assuming 5 ms of server processing time:

| Baud Rate | Request | Response | Total (incl. 5 ms server, t3.5) | Approx. Transactions/s |
| --- | --- | --- | --- | --- |
| 9600 | 9.17 ms | 28.65 ms | 46.82 ms | 21.4 |
| 19200 | 4.58 ms | 14.32 ms | 25.91 ms | 38.6 |
| 115200 | 0.76 ms | 2.39 ms | 9.90 ms | 101.0 |

For a polling master serving $N$ servers sequentially, the cycle time is approximately the sum of the individual transaction times (plus any retries and timeouts for non-responding devices). Actual figures depend on device processing time and master software latency.

#### Receiver State Machine

The serial line specification describes the receiver behavior with a state machine. A simplified server-side version:

```mermaid
flowchart TD
    INIT["Initial State<br/>wait t3.5 of silence after power-up"] --> IDLE["Idle<br/>no pending request"]
    IDLE -->|"character received"| RX["Reception<br/>accumulate bytes<br/>restart t1.5 / t3.5 timers"]
    RX -->|"next character before t1.5"| RX
    RX -->|"gap between t1.5 and t3.5"| BAD["Frame incomplete<br/>discard and wait for t3.5 silence"]
    RX -->|"t3.5 of silence elapsed"| CTRL["Control and Waiting<br/>check length, address, CRC"]
    BAD --> IDLE
    CTRL -->|"CRC error, bad length, or other address"| IDLE
    CTRL -->|"valid frame, addressed to this server"| PROC["Processing the request"]
    PROC -->|"unicast"| TX["Emission of the response"]
    PROC -->|"broadcast: no reply"| IDLE
    TX --> IDLE
```

---

### CRC-16/MODBUS

#### Parameters

| Parameter | Value |
| --- | --- |
| Width | 16 bits |
| Polynomial | 0x8005, that is $x^{16} + x^{15} + x^{2} + 1$ |
| Reflected polynomial (used in bitwise shift-right form) | 0xA001 |
| Initial value | 0xFFFF |
| Input / output reflection | Yes / Yes |
| Final XOR | 0x0000 |
| Check value for ASCII `123456789` | **0x4B37** |
| Appended to frame | Low byte first, then high byte |

#### Algorithm

1. Initialize a 16-bit register to 0xFFFF.
2. XOR the next message byte into the **low byte** of the register.
3. Repeat 8 times: if the least significant bit is 1, shift right one bit and XOR with 0xA001. Otherwise, shift right one bit.
4. Repeat steps 2–3 for every byte of Address + Function Code + Data.
5. Append the 16-bit result to the frame, **low byte first**.

A receiver can run the same calculation over the **entire received frame, including the CRC bytes**. For a correct frame the result is 0x0000, because the CRC bytes are appended low byte first.

#### Error Detection Properties

- The polynomial has an even number of terms (it is divisible by $x + 1$), so every error that flips an **odd number of bits** is detected.
- All **single-bit and double-bit** errors within the frame length limits are detected [Inference: for frames within the 256-byte maximum, which is well inside the polynomial's range].
- All **burst errors of 16 bits or fewer** are detected.
- For random corruption, the probability that an erroneous frame passes the check is approximately $2^{-16} \approx 1.5 \times 10^{-5}$.
- CRC detects accidental corruption only. It provides **no authentication or protection** against deliberate modification.

#### Table-Driven Implementation

A 256-entry lookup table processes one byte per step instead of eight bit-shifts. The table value for index $i$ is the bitwise CRC of byte $i$ with zero initial value:

```text
TABLE[0]   = 0x0000
TABLE[1]   = 0xC0C1
TABLE[2]   = 0xC181
TABLE[3]   = 0x0140
...
TABLE[255] = 0x4040
```

The update step is $\text{crc} \leftarrow (\text{crc} \gg 8) \oplus \text{TABLE}[(\text{crc} \oplus b) \& \text{0xFF}]$.

---

### Worked Frame Examples

All frames below use the CRC computed with the algorithm above, shown low byte first.

| Frame | Bytes (hex) | Notes |
| --- | --- | --- |
| FC 03 request: read 3 holding registers from address 0x006B, server 0x11 | `11 03 00 6B 00 03 76 87` | CRC = 0x8776 |
| FC 03 response with 3 registers | `11 03 06 AE 41 56 52 43 40 49 AD` | CRC = 0xAD49; byte count 6 |
| FC 06 request: write 0x0003 to register address 0x0001 | `11 06 00 01 00 03 9A 9B` | CRC = 0x9B9A; response echoes the request |
| FC 05 request: coil at address 0x00AC ON | `11 05 00 AC FF 00 4E 8B` | CRC = 0x8B4E; response echoes the request |
| FC 16 request: write 2 registers (0x000A, 0x0102) from address 0x0001 | `11 10 00 01 00 02 04 00 0A 01 02 C6 F0` | CRC = 0xF0C6 |
| FC 16 response | `11 10 00 01 00 02 12 98` | CRC = 0x9812 |
| Exception response: illegal data address | `11 83 02 C1 34` | Function 0x03 + 0x80, exception code 0x02; CRC = 0x34C1 |
| FC 06 broadcast (address 0) | `00 06 00 01 00 03 99 DA` | CRC = 0xDA99; **no response** is returned |

#### Annotated Frame

```text
11 03 00 6B 00 03 76 87
|  |  |____| |____| |____|
|  |    |      |      CRC-16 (0x8776, low byte first)
|  |    |      Quantity of registers = 3
|  |    Starting address = 0x006B
|  Function code 0x03 = Read Holding Registers
Server address 0x11 (17)
```

---

### Frame Reception and Error Handling

#### Receiver Rules

| Condition | Receiver Action |
| --- | --- |
| Valid CRC, matching address | Process the request, then reply (unless broadcast) |
| Valid CRC, address belongs to another server | Ignore silently |
| CRC mismatch | Discard the frame, **send no response** |
| Parity or framing error on any character | Discard the frame (the check applies to the whole frame) |
| Gap between t1.5 and t3.5 inside a frame | Discard the frame as incomplete |
| Frame shorter than 4 bytes | Discard |
| Valid frame but invalid function, address, or value | Respond with an **exception response** (CRC is valid, content is not acceptable) |
| Broadcast request | Execute, never reply |

#### Master Handling

When a response is lost or corrupted, the master sees a **timeout**. Typical strategy:

1. Wait up to the response timeout.
2. Retry the same request a configured number of times (for example 1–3).
3. Mark the server as failed and continue polling others, with periodic retries at a reduced rate.

A master that receives a frame with a CRC error should treat it like a missing reply. The error is attributable to noise, wiring, termination, or timing issues.

---

### Reference Implementation

**Example: CRC calculation, timing, and silent-interval framing**

```python
import struct

# ---------- CRC-16/MODBUS ----------
def crc16(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc

def build_table():
    table = []
    for i in range(256):
        c = i
        for _ in range(8):
            c = (c >> 1) ^ 0xA001 if c & 1 else c >> 1
        table.append(c)
    return table

TABLE = build_table()

def crc16_table(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc = (crc >> 8) ^ TABLE[(crc ^ b) & 0xFF]
    return crc

def add_crc(body: bytes) -> bytes:
    return body + struct.pack("<H", crc16(body))      # low byte first

# ---------- timing ----------
def char_time(baud):            # 11 bits per character
    return 11 / baud

def t15_t35(baud):              # seconds
    if baud > 19200:
        return 750e-6, 1750e-6  # fixed values recommended above 19200 bit/s
    return 1.5 * char_time(baud), 3.5 * char_time(baud)

# ---------- stream framer ----------
def split_frames(stream, baud):
    """stream: list of (timestamp_s, byte). Returns list of (bytes, broken_flag)."""
    t15, t35 = t15_t35(baud)
    frames, cur, broken, last = [], bytearray(), False, None
    for ts, b in stream:
        if last is not None and cur:
            gap = ts - last
            if gap >= t35:
                frames.append((bytes(cur), broken)); cur, broken = bytearray(), False
            elif gap > t15:
                broken = True            # silence between t1.5 and t3.5 inside a frame
        cur.append(b); last = ts
    if cur:
        frames.append((bytes(cur), broken))
    return frames

def classify(frame, broken):
    if broken:             return "REJECT (inter-character gap > t1.5)"
    if len(frame) < 4:     return "REJECT (shorter than 4 bytes)"
    if crc16(frame) != 0:  return "REJECT (CRC error)"
    return "OK"

# ---------- demonstration ----------
print("CRC check '123456789':", hex(crc16(b"123456789")), hex(crc16_table(b"123456789")))

req  = add_crc(bytes.fromhex("11 03 00 6B 00 03"))
resp = add_crc(bytes.fromhex("11 03 06 AE 41 56 52 43 40"))
exc  = add_crc(bytes.fromhex("11 83 02"))
print("request :", req.hex(" ").upper())
print("response:", resp.hex(" ").upper())
print("exception:", exc.hex(" ").upper())
print("CRC residual over a valid frame:", hex(crc16(resp)))

baud, ch = 9600, char_time(9600)
def send(data, t0):
    return [(t0 + i * ch, b) for i, b in enumerate(data)]

corrupt = bytearray(resp); corrupt[4] ^= 0x01
stream = send(req, 0.0)
stream += send(resp, stream[-1][0] + 0.020)                 # 20 ms turnaround
stream += send(bytes(corrupt), stream[-1][0] + 0.020)
stalled = send(req, stream[-1][0] + 0.020)
stalled = stalled[:4] + [(ts + 0.002, b) for ts, b in stalled[4:]]   # 2 ms stall mid-frame
stream += stalled

for frame, broken in split_frames(stream, baud):
    print(frame.hex(" ").upper(), "->", classify(frame, broken))

print()
for b in (1200, 9600, 19200, 38400, 115200):
    t15, t35 = t15_t35(b)
    print(f"{b:6d} baud: char={char_time(b)*1000:7.3f} ms  t1.5={t15*1000:6.3f} ms  t3.5={t35*1000:6.3f} ms")
```

**Output**

```text
CRC check '123456789': 0x4b37 0x4b37
request : 11 03 00 6B 00 03 76 87
response: 11 03 06 AE 41 56 52 43 40 49 AD
exception: 11 83 02 C1 34
CRC residual over a valid frame: 0x0
11 03 00 6B 00 03 76 87 -> OK
11 03 06 AE 41 56 52 43 40 49 AD -> OK
11 03 06 AE 40 56 52 43 40 49 AD -> REJECT (CRC error)
11 03 00 6B 00 03 76 87 -> REJECT (inter-character gap > t1.5)

  1200 baud: char=  9.167 ms  t1.5=13.750 ms  t3.5= 32.083 ms
  9600 baud: char=  1.146 ms  t1.5= 1.719 ms  t3.5= 4.010 ms
 19200 baud: char=  0.573 ms  t1.5=  0.859 ms  t3.5=  2.005 ms
 38400 baud: char=  0.286 ms  t1.5=  0.750 ms  t3.5=  1.750 ms
115200 baud: char=  0.095 ms  t1.5=  0.750 ms  t3.5=  1.750 ms
```

The corrupted response differs from the valid one by a single bit (0x41 became 0x40), and the CRC check rejects it. The last frame has valid content and a valid CRC, but a 2 ms stall mid-frame exceeds the 9600 baud t1.5 of 1.719 ms, so it is rejected as incomplete.

---

### Practical Implementation Issues

| Issue | Explanation | Mitigation |
| --- | --- | --- |
| Timing resolution in software | General-purpose operating systems cannot reliably measure sub-millisecond gaps. This is the reason for the fixed 1.75 ms and 750 µs values above 19200 baud | Use UART hardware features (idle-line detection, receive timeout, DMA) or microcontroller timers, and rely on conservative values |
| USB-to-serial adapters | Adapter buffering and USB polling can insert gaps inside a frame or merge frames | Choose adapters with small latency settings, and tune driver latency timers [Inference: parameters differ by chipset and OS] |
| RS-485 direction control | A half-duplex transceiver must switch from transmit to receive quickly enough to catch the first response byte, and the driver release time adds to the silent interval | Release the driver immediately after the last stop bit. Hardware auto-direction transceivers avoid software delay |
| Character-length mismatch | Mixing 8N1 devices (10-bit) and 8E1 / 8N2 devices (11-bit) on one bus without checking the configuration causes framing or parity errors | Configure all devices identically |
| Master inter-frame gap too short | A new request sent less than t3.5 after a response can be merged with the previous frame by slow servers | Enforce at least t3.5 between frames, and more for slow devices |
| Echo on two-wire links | Some converters echo transmitted bytes back to the receiver | Disable echo, or discard the echoed request |
| Noise and cabling | Poor termination, missing bias, ground potential differences, and long stubs cause CRC errors | Follow RS-485 wiring practice (daisy chain, termination at both ends, shield and reference conductor) |
| Slow servers | Some devices take hundreds of milliseconds to respond or need pauses between requests | Increase the response timeout and inter-request delay for those devices |

Behavior in these areas varies by hardware, driver, and firmware, so validate with a protocol analyzer or oscilloscope when diagnosing intermittent CRC errors.

---

### Troubleshooting Guide

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Constant timeouts, no response | Wrong server address, baud rate, parity or stop bits, swapped RS-485 A/B lines | Verify settings on both ends, and swap A/B |
| Intermittent CRC errors | Noise, missing termination, ground loop, poor cabling | Inspect wiring and termination, and reduce baud rate as a test |
| Response arrives but master reports garbage | Parity or stop-bit mismatch (for example 8N1 versus 8E1) | Match the exact serial format |
| Works at 9600 baud, fails at 115200 | Cable length, USB adapter latency, or timing mismatch | Lower the baud rate, and check adapter and driver latency settings |
| Two devices respond at once | Duplicate server address | Ensure unique addresses 1–247 |
| First request after idle fails | Slow wake-up or auto-baud logic in the server | Add a retry, or a dummy request |
| Frames merge or split in capture | Master gap shorter than t3.5, or stalls greater than t1.5 | Increase inter-frame delay, and reduce OS and driver jitter |

---

**Conclusion**

Modbus RTU packs a PDU into a minimal frame (address, function code, data, CRC-16) and delimits frames purely by line silence. Correct operation therefore depends on three tightly coupled elements: the 11-bit character format, the t1.5 / t3.5 timing rules, and the CRC-16/MODBUS check (polynomial 0xA001 in reflected form, initial value 0xFFFF, low byte first). Receivers silently discard frames that fail the length, timing, parity or CRC checks, and masters infer failures from timeouts, so careful timeout, retry, and wiring practices are as important as the framing rules themselves.

---

**Related Topics**

- Modbus ASCII Framing and LRC
- Modbus over Serial Line Physical Layer (RS-485 and RS-232)
- RS-485 Wiring, Termination, and Biasing
- Modbus TCP and the MBAP Header
- Modbus Exception Responses and Error Handling
- Modbus Function Codes in Detail
- Polling Strategies and Scan-Rate Optimization
- Modbus Gateways (Serial-to-Ethernet Bridging)
- CRC Theory and Other Industrial Error-Detection Codes
- Protocol Analysis and Troubleshooting with Serial Sniffers
- Modbus Diagnostics Function (FC 08) and Communication Counters
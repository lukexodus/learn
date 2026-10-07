## Modbus RTU Frame Structure and Timing


### Introduction

Modbus RTU (Remote Terminal Unit) is the compact binary serial transmission mode defined in the *Modbus over Serial Line Specification and Implementation Guide (V1.02)*. It carries the transport-independent Modbus Protocol Data Unit (PDU), a one-byte function code followed by function-specific data, inside a serial Application Data Unit (ADU) that adds a server address and a CRC-16 error check. Unlike Modbus ASCII, RTU has no start or end delimiter characters. Frame boundaries are detected purely by **silent intervals** on the line, which makes timing a core part of the protocol rather than an implementation detail.

**Key Points**

- ADU = Address (1 byte) + PDU (function code + data, up to 253 bytes) + CRC-16 (2 bytes); maximum 256 bytes.
- Frames are delimited by a silent interval of at least 3.5 character times between frames.
- A gap longer than 1.5 character times inside a frame marks the frame as incomplete and it must be discarded.
- Default character format is 11 bits: 1 start, 8 data (LSB first), 1 parity (even), 1 stop.
- CRC-16 uses reflected polynomial 0xA001 with initial value 0xFFFF; the low byte is transmitted first.
- Above 19200 baud, fixed timer values are used: 750 µs (t1.5) and 1750 µs (t3.5).
- Only one transaction is outstanding at a time on a serial line: one client, up to 247 servers.

### Frame Structure

```plaintext
+-------------+---------------+------------------------+------------+
| Address     | Function Code | Data                   | CRC-16     |
| 1 byte      | 1 byte        | 0 to 252 bytes         | 2 bytes    |
+-------------+---------------+------------------------+------------+
|<------------------------ ADU (max 256 bytes) ------------------->|
|<------ PDU (max 253 bytes) ------->|
```

#### Field Definitions

| Field | Size | Description |
| --- | --- | --- |
| Address | 1 byte | Server address 1–247 for unicast; 0 for broadcast (no response); 248–255 reserved |
| Function Code | 1 byte | Operation to perform (1–127); in an exception response the high bit is set (FC + 0x80) |
| Data | 0–252 bytes | Function-specific: starting address, quantity, byte count, register or bit values |
| CRC | 2 bytes | CRC-16 over Address + Function Code + Data; low byte transmitted first |

$$\text{ADU}_{max} = 1 + 253 + 2 = 256\ \text{bytes}$$

#### Field Order and Endianness

- Multi-byte fields inside the PDU (addresses, quantities, register values) are transmitted **big-endian** (most significant byte first).
- The CRC is the exception: it is transmitted **low byte first**.

### Character Format

Each byte is transmitted as one serial character. The specification requires 11 bits per character in RTU mode for interoperability.

| Configuration | Start | Data | Parity | Stop | Total Bits |
| --- | --- | --- | --- | --- | --- |
| Default (mandatory to support) | 1 | 8 | Even | 1 | 11 |
| Optional | 1 | 8 | Odd | 1 | 11 |
| Optional | 1 | 8 | None | 2 | 11 |
| Commonly seen (non-conformant) | 1 | 8 | None | 1 | 10 |

Data bits are sent least significant bit first. The "None parity, 1 stop bit" (8N1) setting is widespread in practice but yields 10-bit characters and deviates from the specification; both ends must use identical settings, and timing calculations must use the actual bit count.

**Typical serial settings**

- Baud rates: 1200, 2400, 4800, 9600, 19200 (mandatory default), 38400, 57600, 115200 and higher.
- Physical layers: RS-485 two-wire (most common), RS-232 point-to-point, RS-422 four-wire.

### Timing Model

#### Character Time

$$t_{char} = \frac{N_{bits}}{\text{baud rate}}$$

With $N_{bits} = 11$:

$$t_{char} = \frac{11}{\text{baud}}$$

#### Inter-Character and Inter-Frame Timeouts

| Timer | Definition | Purpose |
| --- | --- | --- |
| $t_{1.5}$ | 1.5 × character time | Maximum allowed gap between characters within a frame |
| $t_{3.5}$ | 3.5 × character time | Minimum silent interval separating frames |

$$t_{1.5} = 1.5 \cdot t_{char}, \qquad t_{3.5} = 3.5 \cdot t_{char}$$

For baud rates greater than 19200, the specification recommends fixed values because very short timer intervals are difficult to achieve on general-purpose operating systems and UARTs:

$$t_{1.5} = 750\ \mu s, \qquad t_{3.5} = 1750\ \mu s$$

#### Timing Table (11-bit characters)

| Baud Rate | $t_{char}$ | $t_{1.5}$ | $t_{3.5}$ |
| --- | --- | --- | --- |
| 1200 | 9.167 ms | 13.75 ms | 32.08 ms |
| 2400 | 4.583 ms | 6.875 ms | 16.04 ms |
| 4800 | 2.292 ms | 3.438 ms | 8.021 ms |
| 9600 | 1.146 ms | 1.719 ms | 4.010 ms |
| 19200 | 573 µs | 859 µs | 2.005 ms |
| 38400 | (fixed) | 750 µs | 1.750 ms |
| 57600 | (fixed) | 750 µs | 1.750 ms |
| 115200 | (fixed) | 750 µs | 1.750 ms |

**Example**

At 9600 baud with 11-bit characters:

$$t_{char} = \frac{11}{9600} = 1.146\ \text{ms}, \qquad t_{3.5} = 3.5 \times 1.146 = 4.01\ \text{ms}$$

### Frame Delimiting and the Receiver State Machine

A conforming receiver treats silence as the frame delimiter.

```plaintext
Time -->
 [silence >= t3.5] [Addr][FC][Data...][CRC-L][CRC-H] [silence >= t3.5] [next frame]
|<-- each gap between chars must be <= t1.5 -->|
```

```mermaid
stateDiagram-v2
    [*] --> Initial
    Initial --> Idle: t3.5 elapsed with no activity
    Idle --> Reception: character received
    Reception --> Reception: next character within t1.5
    Reception --> ControlAndWaiting: t3.5 silence detected
    Reception --> Error: gap between t1.5 and t3.5 (frame flagged invalid)
    Error --> Idle: t3.5 silence detected (frame discarded)
    ControlAndWaiting --> Processing: CRC valid and address matches
    ControlAndWaiting --> Idle: CRC invalid or address mismatch (discard)
    Processing --> Emission: build response (unicast only)
    Processing --> Idle: broadcast (no response)
    Emission --> Idle: response sent
```

#### Receiver Rules

1. After power-up the receiver waits for a silent interval of $t_{3.5}$ before accepting frames (the Initial state).
2. The first character received starts a frame; each following character must arrive within $t_{1.5}$ of the previous one.
3. If the gap exceeds $t_{1.5}$, the frame is considered incomplete and must be discarded; the receiver then waits for a $t_{3.5}$ silence before accepting a new frame.
4. When $t_{3.5}$ of silence follows the last character, the frame is complete and is validated: address match, CRC check, and function-code/data checks.
5. Frames failing the CRC check are silently discarded (no response is sent); the client detects the failure through its response timeout.
6. A server that is not addressed by the frame ignores it, though it must still track frame boundaries.

#### Transmitter Rules

- A device must not begin transmitting until at least $t_{3.5}$ of silence has elapsed since the last character on the line.
- Characters within a frame must be sent continuously with no gap greater than $t_{1.5}$; on systems with interrupt or buffering latency, the whole frame should be loaded into a transmit buffer or sent via DMA.
- On RS-485 half-duplex, the driver must be enabled before the first start bit and disabled only after the last stop bit has been fully shifted out (not merely when the UART buffer is empty).

### CRC-16 Error Check

The CRC covers every byte of the frame except the CRC itself.

| Parameter | Value |
| --- | --- |
| Width | 16 bits |
| Polynomial | $x^{16} + x^{15} + x^{2} + 1$ (0x8005; reflected form 0xA001) |
| Initial value | 0xFFFF |
| Input/Output reflection | Yes |
| Final XOR | 0x0000 |
| Transmission order | Low byte first, then high byte |

#### Bitwise Algorithm

1. Load a 16-bit register with 0xFFFF.
2. XOR the next message byte into the low byte of the register.
3. Repeat 8 times: if the least significant bit is 1, shift right by one and XOR with 0xA001; otherwise shift right by one.
4. Repeat steps 2–3 for every byte.
5. The final register value is the CRC; append the low byte, then the high byte.

**Example: Python (bitwise)**

```python
def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            if crc & 0x0001:
                crc = (crc >> 1) ^ 0xA001
            else:
                crc >>= 1
    return crc

def append_crc(frame: bytes) -> bytes:
    crc = crc16_modbus(frame)
    return frame + bytes([crc & 0xFF, (crc >> 8) & 0xFF])  # low byte first

req = bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x0A])
print(append_crc(req).hex(" "))   # 01 03 00 00 00 0a c5 cd
```

**Output**

```plaintext
01 03 00 00 00 0a c5 cd
```

The CRC value is 0xCDC5, transmitted as `C5 CD`.

#### Verification Property

If a receiver computes the CRC over the entire received frame, including the two CRC bytes, the result is 0x0000 for an error-free frame. Implementations may use either method (compare, or check for zero).

**Example: Table-driven variant (C)**

```c
uint16_t crc16_modbus_table(const uint8_t *buf, size_t len, const uint16_t table[256]) {
    uint16_t crc = 0xFFFF;
    while (len--) {
        crc = (crc >> 8) ^ table[(crc ^ *buf++) & 0xFF];
    }
    return crc;
}
```

The 256-entry table is generated from polynomial 0xA001; it trades 512 bytes of memory for a large speed gain, which suits small microcontrollers with tight timing budgets.

**Error Detection Capability**

CRC-16 detects all single-bit and double-bit errors, all odd numbers of bit errors for polynomials containing the factor $(x+1)$, all burst errors up to 16 bits, and the large majority of longer bursts. The probability of an undetected random error is roughly $2^{-16}$ (about 0.0015 %). Parity per character provides an additional, weaker layer.

### Message Examples

#### Read Holding Registers (FC 03)

Read 3 registers starting at PDU address 107 (0x006B) from server 17 (0x11).

```plaintext
Request  (8 bytes):
11 03 00 6B 00 03 76 87

Response (11 bytes):
11 03 06 AE 41 56 52 43 40 49 AD
```

| Byte(s) | Meaning |
| --- | --- |
| 11 | Server address 17 |
| 03 | Function code |
| 06 | Byte count (3 registers × 2) |
| AE 41 / 56 52 / 43 40 | Register values 0xAE41, 0x5652, 0x4340 |
| 49 AD | CRC (0xAD49, low byte first) |

The CRC bytes shown are illustrative; recompute them with the algorithm above when building real frames.

#### Write Single Register (FC 06)

Set holding register 1 to 3 on server 17.

```plaintext
Request:  11 06 00 01 00 03 (CRC)
Response: 11 06 00 01 00 03 (CRC)     (echo of request)
```

#### Exception Response

```plaintext
Request:  11 03 FF FF 00 01 (CRC)
Response: 11 83 02 (CRC)
```

FC 0x83 is FC 03 with the high bit set; exception code 02 is Illegal Data Address.

#### Broadcast (Address 0)

```plaintext
Request:  00 06 00 01 00 05 (CRC)     (write register 1 = 5 on all servers)
Response: none
```

The client must wait a **turnaround delay** before issuing the next request.

### Transaction Timing

#### Sequence and Timeouts

```plaintext
Client:   [Request] ---- t3.5 ----
Server:                              [processing] [Response]
Client:                                          |<-- response timeout -->|
```

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: Request frame (Addr, FC, Data, CRC)
    Note over C,S: t3.5 silence marks end of request
    S->>S: Validate CRC and address, execute
    S-->>C: Response frame (or exception)
    Note over C: Response timeout runs from end of request
    C->>C: t3.5 silence before next request
```

| Timer | Typical Value | Notes |
| --- | --- | --- |
| Response timeout (unicast) | Order of 100 ms to a few seconds | Must exceed the slowest server processing time plus transmission time; device and application dependent |
| Turnaround delay (after broadcast) | 100–200 ms typical | Gives servers time to finish executing the broadcast write |
| Inter-frame delay | ≥ $t_{3.5}$ | Between any two frames on the line |
| Retries | 0–3 typical | Client policy; not defined by the frame format |

#### Transaction Duration

$$T_{transaction} = \frac{(N_{req} + N_{resp}) \cdot N_{bits}}{\text{baud}} + t_{server} + 2\,t_{3.5}$$

where $N_{req}$ and $N_{resp}$ are the request and response ADU sizes in bytes, $N_{bits}$ is bits per character, and $t_{server}$ is the server's processing time.

**Example**

Reading 10 holding registers (FC 03) at 19200 baud with 11-bit characters:

- Request: 8 bytes
- Response: 1 + 1 + 1 + 20 + 2 = 25 bytes

$$T \approx \frac{33 \times 11}{19200} + 2(2.005\ \text{ms}) = 18.9\ \text{ms} + 4.0\ \text{ms} \approx 22.9\ \text{ms} + t_{server}$$

Polling 30 servers sequentially therefore takes roughly 0.69 s plus the accumulated server processing time.

#### Scan Time Estimation

$$T_{scan} = \sum_{i=1}^{n} T_{transaction,i}$$

Serial Modbus scan time grows linearly with the number of transactions because only one request can be outstanding at a time. Reducing scan time means increasing the baud rate, grouping registers into larger reads, and polling slowly changing data less often.

**Throughput Efficiency**

Useful payload as a fraction of transmitted bytes when reading $N$ registers:

$$\eta = \frac{2N}{8 + (5 + 2N)}$$

For $N = 125$: $\eta = 250/263 \approx 95\%$ of bytes; for $N = 1$: $\eta = 2/15 \approx 13\%$. Larger blocks are far more efficient, though the idle time and per-request overhead (turnaround and $t_{3.5}$) further penalize small reads.

### Frame Size Limits per Function

| Function | Maximum Quantity | Request ADU | Response ADU |
| --- | --- | --- | --- |
| FC 01 Read Coils | 2000 | 8 bytes | 5 + 250 bytes |
| FC 02 Read Discrete Inputs | 2000 | 8 bytes | 5 + 250 bytes |
| FC 03 Read Holding Registers | 125 | 8 bytes | 5 + 250 bytes |
| FC 04 Read Input Registers | 125 | 8 bytes | 5 + 250 bytes |
| FC 05 Write Single Coil | 1 | 8 bytes | 8 bytes (echo) |
| FC 06 Write Single Register | 1 | 8 bytes | 8 bytes (echo) |
| FC 15 Write Multiple Coils | 1968 | up to 9 + 246 bytes | 8 bytes |
| FC 16 Write Multiple Registers | 123 | up to 9 + 246 bytes | 8 bytes |

The 256-byte ADU ceiling follows from the RS-485 heritage of the original implementation.

### Implementation Considerations

#### Software Timers and Operating Systems

- On general-purpose operating systems, sub-millisecond timers and gap-free transmission are hard to guarantee; the fixed 1.75 ms $t_{3.5}$ above 19200 baud reflects that.
- USB-to-serial adapters buffer data in packets, which can insert gaps within a frame or blur inter-frame silence. Symptoms include sporadic CRC errors and timeouts at high baud rates. Behavior varies by adapter chipset and driver.
- Clients often add a safety margin: an inter-frame delay well above $t_{3.5}$ improves interoperability with slow servers.

#### Microcontroller Firmware Pattern

A typical bare-metal implementation uses a UART receive interrupt and a hardware timer:

```plaintext
on UART RX interrupt:
    read byte into buffer
    restart timer (period = t3.5)          // a new character resets the timer
    if state == IDLE: state = RECEPTION

on timer expiry:
    if state == RECEPTION:
        validate frame (length >= 4, address, CRC)
        if valid and addressed: state = PROCESSING
        else: discard, state = IDLE
```

Many embedded stacks use a single $t_{3.5}$ timer for both delimiting and gap detection, since the strict $t_{1.5}$ check is difficult on constrained hardware. A device relying solely on $t_{3.5}$ still frames correctly in normal operation but is less strict about intra-frame gaps.

#### RS-485 Direction Control

| Step | Action |
| --- | --- |
| 1 | Wait until $t_{3.5}$ of bus silence |
| 2 | Enable driver (DE high) |
| 3 | Transmit the full frame |
| 4 | Wait for the transmit-complete flag (shift register empty) |
| 5 | Disable driver (DE low) and return to receive |

Releasing the driver too early truncates the CRC; releasing too late blocks the server's reply or the client's next frame. Automatic-direction transceivers and UARTs with hardware RS-485 mode remove this timing burden.

### Physical-Layer Effects on Timing

- **Termination and biasing:** 120 Ω terminators at both trunk ends and a single bias network keep the idle line in a defined state. Floating idle lines produce spurious characters that corrupt framing.
- **Cable length vs. baud rate:** Longer cables and higher baud rates increase reflections and edge distortion; RS-485 supports up to about 1200 m at low speeds and progressively less at high speed (typical guidance, dependent on cable quality).
- **Loading:** Classic transceivers allow 32 unit loads per segment; low-load parts allow more, and repeaters extend the limit.
- **Turnaround on repeaters:** Repeaters with automatic direction detection add propagation delay that should be included in response timeout calculations.

### Error Handling and Diagnostics

| Condition | Receiver Behavior | Client Observation |
| --- | --- | --- |
| CRC mismatch | Frame discarded silently | Response timeout |
| Gap > $t_{1.5}$ inside frame | Frame flagged invalid and discarded | Response timeout |
| Parity/framing error on a character | Frame discarded | Response timeout |
| Frame shorter than 4 bytes | Discarded | Response timeout |
| Address not matching | Ignored | No reply from the server |
| Unsupported function | Exception 01 returned | Exception response |
| Bad address/quantity/value | Exception 02/03 returned | Exception response |

The serial-line Diagnostics function (FC 08) provides counters that help isolate faults: bus message count, bus communication error (CRC) count, bus exception error count, server message count, server no-response count, and character overrun count. Comparing these counters at both ends distinguishes noise problems from configuration errors.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| All requests time out | Wrong baud/parity/stop bits, swapped A/B lines, wrong address | Match settings, swap A/B, verify address |
| Intermittent CRC errors | Noise, missing termination, poor grounding, floating bias | Add terminators and bias, shield and ground correctly |
| Errors only at higher baud rates | Cable too long, USB adapter latency, timer resolution | Lower the baud rate, use a native UART or a better adapter |
| Garbled responses after a broadcast | Client sent the next request too soon | Add a turnaround delay of 100–200 ms |
| Server replies get truncated | RS-485 driver released too early | Use the transmit-complete flag or hardware direction control |
| Two devices answer simultaneously | Duplicate server addresses | Assign unique addresses 1–247 |
| Works with one device, fails with many | Overloaded bus, missing termination, excess stub length | Check unit loads, topology (daisy-chain), and repeaters |

A protocol analyzer or a logic-level serial capture with timestamps is the most effective way to measure real gaps between characters and frames.

### Comparison with Related Modes

| Feature | Modbus RTU | Modbus ASCII | Modbus TCP |
| --- | --- | --- | --- |
| Frame delimiter | ≥ 3.5 char silence | `:` start, CR LF end | MBAP Length field |
| Encoding | Binary | 2 ASCII hex chars per byte | Binary |
| Error check | CRC-16 | LRC | TCP checksum / Ethernet FCS |
| Inter-character tolerance | 1.5 char times | Up to 1 s | Not applicable |
| Bytes per data byte | 1 | 2 | 1 |
| Timing sensitivity | High | Low | Low |

**Conclusion**

Modbus RTU frames are minimal by design: address, function code, data, and a CRC-16 sent low byte first. The absence of explicit delimiters shifts frame recognition to timing, with a 3.5-character silence between frames and a 1.5-character maximum gap inside them, replaced by fixed 1.75 ms and 750 µs values above 19200 baud. Reliable implementations therefore depend on correct character format, accurate timers or hardware framing support, careful RS-485 direction control, and sound physical-layer practice. Actual timeouts, turnaround delays, and tolerance of timing deviations vary by device and vendor, so device documentation and field measurements should guide final settings.

**Related Topics**

- Modbus ASCII Frame Structure and LRC
- Modbus TCP and the MBAP Header
- Modbus Function Codes and Exception Responses
- Modbus Data Model (Coils, Discrete Inputs, Input Registers, Holding Registers)
- CRC Algorithms and Error Detection Theory
- RS-485 Physical Layer, Termination, and Biasing
- Modbus Serial Diagnostics (FC 08) and Counters
- Modbus Gateways and Serial-to-Ethernet Conversion
- Polling Strategies and Scan-Time Optimization
- Embedded UART and Timer Design for Modbus Stacks
## Serial Framing, Handshaking, and Flow Control


### Overview

Serial communication moves data one bit at a time over a channel. Because the receiver has no inherent knowledge of where one unit of data ends and the next begins, three cooperating mechanisms are needed:

- **Framing** defines how bits on the wire are grouped into recognizable units (characters or packets).
- **Handshaking** coordinates readiness between two endpoints (is the peer present, powered, and able to receive?).
- **Flow control** prevents a fast sender from overrunning a slow receiver's buffer.

These mechanisms underpin RS-232, RS-422, RS-485, UART-based fieldbus links, Modbus RTU/ASCII, and many proprietary industrial device interfaces.

**Key Points**

- Framing answers "where do the data units start and stop?"
- Handshaking answers "is the other side ready and connected?"
- Flow control answers "how fast may I send, and when must I pause?"
- Errors in any of the three commonly appear as garbled characters, framing errors, overruns, or silent data loss.

---

### Part 1: Serial Framing

#### Asynchronous vs. Synchronous Transmission

| Aspect | Asynchronous | Synchronous |
| --- | --- | --- |
| Clock | No shared clock; each side uses its own baud generator | Shared clock line or clock recovered from data |
| Unit of framing | Per character (start/stop bits) | Per block or frame (sync patterns, flags) |
| Overhead | High per character (2 to 3 bits of every 10 to 12) | Low per block |
| Typical use | UART, RS-232, RS-485 Modbus RTU | HDLC, SDLC, SPI, USB, Ethernet |
| Timing tolerance | About ±2 to 5% baud mismatch | Requires clock sync or recovery |

#### The Asynchronous Character Frame

A UART frame consists of:

1. **Idle state**: line held at logic 1 (MARK).
2. **Start bit**: one bit period at logic 0 (SPACE). The falling edge triggers receiver synchronization.
3. **Data bits**: 5, 6, 7, or 8 bits (sometimes 9), transmitted **least significant bit first**.
4. **Parity bit** (optional): even, odd, mark, space, or none.
5. **Stop bit(s)**: 1, 1.5, or 2 bit periods at logic 1, returning the line to idle.

The common shorthand **8N1** means 8 data bits, No parity, 1 stop bit. Others include **7E1**, **8E1**, and **8N2**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 240" width="760" height="240" font-family="monospace" font-size="13">
<rect x="0" y="0" width="760" height="240" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="24" text-anchor="middle" font-weight="bold">UART Frame 8E1, byte 0x41 (svg_diagram)</text>
<g stroke="#000000" stroke-width="2" fill="none">
<polyline points="30,60 90,60 90,150 150,150 150,60 210,60 210,150 270,150 270,150 330,150 330,150 390,150 390,150 450,150 450,60 510,60 510,60 570,60 570,150 630,150 630,60 730,60" />
</g>
<g stroke="#999999" stroke-dasharray="4,4">
<line x1="90" y1="45" x2="90" y2="175" />
<line x1="150" y1="45" x2="150" y2="175" />
<line x1="210" y1="45" x2="210" y2="175" />
<line x1="270" y1="45" x2="270" y2="175" />
<line x1="330" y1="45" x2="330" y2="175" />
<line x1="390" y1="45" x2="390" y2="175" />
<line x1="450" y1="45" x2="450" y2="175" />
<line x1="510" y1="45" x2="510" y2="175" />
<line x1="570" y1="45" x2="570" y2="175" />
<line x1="630" y1="45" x2="630" y2="175" />
</g>
<g text-anchor="middle">
<text x="60" y="195">Idle</text>
<text x="120" y="195">Start</text>
<text x="180" y="195">D0=1</text>
<text x="240" y="195">D1=0</text>
<text x="300" y="195">D2=0</text>
<text x="360" y="195">D3=0</text>
<text x="420" y="195">D4=0</text>
<text x="480" y="195">D5=0</text>
<text x="540" y="195">D6=1</text>
<text x="600" y="195">D7=0</text>
<text x="660" y="195">P / Stop</text>
</g>
<text x="380" y="225" text-anchor="middle" fill="#555555">LSB first; 0x41 = 0b01000001; even parity bit = 0 (two 1s in data); then stop bit = 1</text>
</svg>

The diagram is schematic. Bit-cell boundaries are simplified, and the exact parity and stop bit levels follow the rules described in this section.

**Frame efficiency**

The fraction of line time carrying payload data is:

$$\eta = \frac{N_{data}}{1 + N_{data} + N_{parity} + N_{stop}}$$

For 8N1: $\eta = 8/10 = 80\%$. For 8E2: $\eta = 8/12 \approx 66.7\%$.

**Effective throughput** in characters per second is:

$$R_{char} = \frac{f_{baud}}{1 + N_{data} + N_{parity} + N_{stop}}$$

At 9600 baud with 8N1, $R_{char} = 9600/10 = 960$ characters per second.

#### Baud Rate vs. Bit Rate

**Baud rate** is the number of signal symbols per second. For binary (two-level) signaling as used in UART, baud rate equals bit rate. Do not confuse either with the character rate above.

#### Receiver Sampling and Timing Tolerance

Receivers typically oversample the line at 16x the baud rate (some use 8x). Procedure:

1. Detect a falling edge (candidate start bit).
2. Wait 8 oversample ticks (half a bit period) and re-check that the line is still low (rejects glitches).
3. Sample every 16 ticks thereafter, near the middle of each bit cell.

Cumulative timing error grows across the frame. For a frame of $N$ bits sampled at the bit centre, the last bit must be sampled within half a bit period, giving an approximate limit:

$$\left|\Delta f\right| < \frac{0.5}{N}$$

For a 10-bit frame this gives about 5% combined transmitter and receiver error as a theoretical bound. In practice, designers budget for roughly 2 to 3% total to allow for edge distortion and sampling jitter. [Inference] Exact limits depend on the UART implementation and line quality.

#### Parity

Parity provides single-bit error detection.

| Mode | Rule |
| --- | --- |
| Even | Parity bit set so total count of 1s (data + parity) is even |
| Odd | Parity bit set so total count of 1s is odd |
| Mark | Parity bit always 1 |
| Space | Parity bit always 0 |
| None | No parity bit |

Parity detects any odd number of flipped bits but cannot detect an even number of flipped bits and cannot correct errors. Mark and space parity are sometimes used in 9-bit multidrop addressing schemes, where the parity or ninth bit distinguishes address bytes from data bytes.

**Example: computing even parity for 0x41**

```python
def even_parity_bit(byte: int) -> int:
    ones = bin(byte & 0xFF).count("1")
    return ones % 2  # 1 if odd count, making the total even

print(even_parity_bit(0x41))  # 0x41 = 0b01000001 -> two 1s -> 0
print(even_parity_bit(0x43))  # 0x43 = 0b01000011 -> three 1s -> 1
```

**Output**



```
0
1
```

#### Framing Errors, Break, and Overrun Conditions

UART hardware typically reports these status conditions:

- **Framing error**: the stop bit was sampled as 0 instead of 1. Common causes are baud rate mismatch, wrong data-bit or stop-bit configuration, or line noise.
- **Parity error**: the received parity bit did not match the computed value.
- **Overrun error**: a new character arrived before software or DMA read the previous one from the receive register or FIFO.
- **Break condition**: the line is held at SPACE (0) for longer than a full frame time. This is deliberately used as a signal in some protocols (for example, LIN bus synchronization, and DMX512 frame start).

Note that a break is detected as an all-zero character with a framing error. Some UARTs report it separately.

#### Message-Level Framing (Above the Character Layer)

Character framing only delimits individual bytes. Protocols must additionally delimit **messages**. Common strategies:

| Strategy | Description | Example |
| --- | --- | --- |
| Idle-time gap | A silent interval marks message boundaries | Modbus RTU (3.5 character times between frames) |
| Start/end delimiters | Special characters mark start and end | Modbus ASCII (`:` start, CR LF end), NMEA 0183 (`$` start, CR LF end) |
| Length prefix | A header field states payload length | Many proprietary binary protocols |
| Byte stuffing (escaping) | Reserved delimiter bytes inside payload are escaped | SLIP, PPP async HDLC (flag 0x7E, escape 0x7D) |
| Bit stuffing | A 0 is inserted after five consecutive 1s so a flag never appears in data | HDLC synchronous |
| Consistent Overhead Byte Stuffing (COBS) | Removes a chosen byte value from payload with bounded overhead | Embedded binary protocols |
| Checksum / CRC trailer | Detects payload corruption | Modbus RTU CRC-16, XMODEM |

**Modbus RTU frame layout**



```
| Address (1 B) | Function (1 B) | Data (N B) | CRC-16 (2 B, low byte first) |
|<-------- silent >=3.5 char times before and after each frame -------->|
```

Within a frame, gaps between characters must not exceed 1.5 character times, or the frame is considered incomplete. For baud rates above 19200, the Modbus specification recommends fixed timings of 750 µs (inter-character) and 1.75 ms (inter-frame) rather than scaling with baud rate.

**Example: byte-stuffed framing (SLIP-style)**

```python
END, ESC, ESC_END, ESC_ESC = 0xC0, 0xDB, 0xDC, 0xDD

def slip_encode(payload: bytes) -> bytes:
    out = bytearray([END])           # optional leading END flushes line noise
    for b in payload:
        if b == END:
            out += bytes([ESC, ESC_END])
        elif b == ESC:
            out += bytes([ESC, ESC_ESC])
        else:
            out.append(b)
    out.append(END)
    return bytes(out)

def slip_decode(stream: bytes) -> list[bytes]:
    frames, cur, esc = [], bytearray(), False
    for b in stream:
        if esc:
            cur.append(END if b == ESC_END else ESC if b == ESC_ESC else b)
            esc = False
        elif b == ESC:
            esc = True
        elif b == END:
            if cur:
                frames.append(bytes(cur))
                cur = bytearray()
        else:
            cur.append(b)
    return frames

msg = bytes([0x01, 0xC0, 0x02, 0xDB, 0x03])
enc = slip_encode(msg)
print(enc.hex())
print(slip_decode(enc)[0] == msg)
```

**Output**



```
c001dbdc02dbdd03c0
True
```

**Example: CRC-16/MODBUS**

```python
def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc

frame = bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x0A])
crc = crc16_modbus(frame)
print(f"CRC = 0x{crc:04X}, wire bytes: {crc & 0xFF:02X} {crc >> 8:02X}")
```

**Output**



```
CRC = 0xCDC5, wire bytes: C5 CD
```

The low byte (0xC5) is transmitted first, which matches the standard Modbus RTU example for reading 10 holding registers from slave 1.

#### Synchronous Framing: HDLC

HDLC-style frames use a flag byte `0x7E` (01111110) at both ends:



```
| Flag 7E | Address | Control | Information (payload) | FCS (CRC-16/32) | Flag 7E |
```

**Bit stuffing** ensures the flag pattern cannot appear in payload. After any run of five consecutive 1s in the transmitted bit stream, the transmitter inserts a 0. The receiver removes a 0 that follows five 1s.

---

### Part 2: Handshaking

Handshaking is the exchange of control signals or messages that establishes and maintains readiness between two endpoints. It comes in two families:

- **Hardware handshaking**: dedicated control wires.
- **Software handshaking**: in-band control characters or protocol messages.

#### RS-232 Control Signals

The RS-232 standard (TIA/EIA-232-F) defines a DTE (Data Terminal Equipment, such as a PC) and a DCE (Data Circuit-terminating Equipment, such as a modem). On the common DB-9 connector:

| Pin | Signal | Direction (from DTE view) | Meaning |
| --- | --- | --- | --- |
| 1 | DCD (Data Carrier Detect) | In | DCE sees a valid carrier or link |
| 2 | RXD (Receive Data) | In | Incoming data |
| 3 | TXD (Transmit Data) | Out | Outgoing data |
| 4 | DTR (Data Terminal Ready) | Out | DTE is powered and ready |
| 5 | GND (Signal Ground) | n/a | Common reference |
| 6 | DSR (Data Set Ready) | In | DCE is powered and ready |
| 7 | RTS (Request To Send) | Out | DTE requests permission to send (or, in RTS/CTS flow control, "I can receive") |
| 8 | CTS (Clear To Send) | In | DCE permits DTE to send |
| 9 | RI (Ring Indicator) | In | Incoming call signaled |

**RS-232 voltage levels**

- Logic 1 (MARK, also "OFF" for control lines): −3 V to −15 V
- Logic 0 (SPACE, also "ON" for control lines): +3 V to +15 V
- Undefined region: between −3 V and +3 V

Note the inversion: data lines use negative voltage for a logical 1, while control lines are asserted with positive voltage.

#### Classic Modem-Style Handshake Sequence

```mermaid
sequenceDiagram
    participant DTE as DTE (PC)
    participant DCE as DCE (Modem)
    DTE->>DCE: Assert DTR (terminal ready)
    DCE->>DTE: Assert DSR (modem ready)
    DTE->>DCE: Assert RTS (request to send)
    DCE->>DTE: Assert CTS (clear to send)
    DTE->>DCE: TXD data bytes
    DCE->>DTE: RXD data bytes
    Note over DCE,DTE: DCD asserted while carrier is present
    DTE->>DCE: Drop RTS (done transmitting)
    DCE->>DTE: Drop CTS
    DTE->>DCE: Drop DTR (hang up)
```

#### Null-Modem Wiring

Connecting two DTE devices directly requires a **null-modem** cable that crosses TXD and RXD. Common variants:

| Variant | Wiring |
| --- | --- |
| 3-wire (minimal) | TXD↔RXD, RXD↔TXD, GND↔GND. No hardware handshake. |
| Loopback handshake | Each side loops RTS→CTS and DTR→DSR/DCD locally so the port sees itself as always ready |
| Full handshake | TXD↔RXD, RTS↔CTS, DTR↔DSR (and DCD) crossed between the two ends |

**Example: full-handshake DB-9 null-modem pin map**



```
Side A pin        Side B pin
2 (RXD)   <--->   3 (TXD)
3 (TXD)   <--->   2 (RXD)
4 (DTR)   <--->   6 (DSR) and 1 (DCD)
6 (DSR)   <--->   4 (DTR)
1 (DCD)   <--->   4 (DTR)   [via the same DTR line]
7 (RTS)   <--->   8 (CTS)
8 (CTS)   <--->   7 (RTS)
5 (GND)   <--->   5 (GND)
```

#### RS-485 and RS-422 Handshaking Considerations

- **RS-422** is full duplex over two differential pairs (one per direction), point-to-multipoint with a single driver and up to 10 receivers. There are no standard handshake lines, so flow control is usually software-based or handled by the protocol.
- **RS-485** is typically half-duplex on one differential pair with multiple drivers and receivers (up to 32 unit loads in the original standard; more with high-impedance receivers). Because only one node may drive the bus at a time, **direction control** acts as a form of handshake: a driver-enable (DE) pin must be asserted just before transmission and released just after the last stop bit.
- Direction control methods: RTS-driven DE, GPIO-driven DE controlled by software, hardware auto-direction transceivers, or UART hardware RS-485 mode (found on many microcontrollers and USB adapters).

**Turnaround timing pitfall**

If DE is released before the last stop bit finishes shifting out, the final character is truncated. If DE stays asserted too long after transmission, the driver collides with the reply from the peer. Release DE only after the transmit shift register is empty (not merely when the transmit buffer is empty).

**Example: RS-485 direction control on Linux with pyserial**

```python
import serial
import serial.rs485

ser = serial.Serial("/dev/ttyUSB0", baudrate=19200, bytesize=8,
                    parity=serial.PARITY_EVEN, stopbits=1, timeout=0.5)

# Kernel-level RS-485 mode: the driver toggles RTS around transmissions
ser.rs485_mode = serial.rs485.RS485Settings(
    rts_level_for_tx=True,
    rts_level_for_rx=False,
    delay_before_tx=0.0,
    delay_before_rx=0.0,
)

ser.write(bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x0A, 0xC5, 0xCD]))
reply = ser.read(25)
print(reply.hex())
```

Support for `rs485_mode` depends on the operating system, the serial driver, and the adapter hardware. Behavior may vary, and some USB-serial adapters do not implement kernel RS-485 support.

#### Software Handshaking in Application Protocols

Beyond flow control characters, higher-level protocols implement handshakes with messages:

- **ENQ/ACK/NAK** style line-discipline protocols (used in older instrument and PLC links) where a sender asks (ENQ), the receiver acknowledges (ACK), and errors are reported (NAK).
- **Command/response polling** in master/slave protocols such as Modbus: the master transmits a request and waits for a response or timeout, which is an implicit application-level handshake.
- **Stop-and-wait ARQ** (Automatic Repeat reQuest): send a frame, wait for acknowledgment, retransmit on timeout or NAK.

---

### Part 3: Flow Control

Flow control regulates the data rate so that the receiver's buffer does not overflow. Without it, a receiver that cannot process bytes as fast as they arrive drops data and raises overrun errors.

#### Why Flow Control Is Needed

Consider a sender at 115200 baud (about 11520 characters per second with 8N1) feeding a device whose software drains its receive buffer at only 2000 characters per second. Without flow control, a 256-byte buffer fills in roughly:

$$t_{fill} = \frac{B}{R_{in} - R_{out}} = \frac{256}{11520 - 2000} \approx 26.9\ \text{ms}$$

After that, bytes are lost.

#### Flow Control Methods Compared

| Method | Type | Extra wires | Binary-safe | Reaction latency | Typical use |
| --- | --- | --- | --- | --- | --- |
| None | n/a | 0 | Yes | n/a | Short bursts, known-slow senders, request/response protocols |
| XON/XOFF | Software, in-band | 0 | No, unless escaped | Higher (data path delay) | Terminals, text devices, 3-wire links |
| RTS/CTS | Hardware | 2 | Yes | Lowest | Modems, high-speed links, binary transfer |
| DTR/DSR | Hardware | 2 | Yes | Low | Some printers, legacy equipment |
| Protocol-level (window/ACK) | Application | 0 | Yes | Depends on protocol | Modbus, XMODEM/YMODEM/ZMODEM, custom protocols |

#### XON/XOFF (Software Flow Control)

- **XOFF** (ASCII DC3, 0x13, Ctrl-S): receiver tells the sender to pause.
- **XON** (ASCII DC1, 0x11, Ctrl-Q): receiver tells the sender to resume.

The receiver transmits XOFF when its buffer reaches a **high-water mark** and XON when it drains to a **low-water mark**.

Limitations:

- Bytes 0x11 and 0x13 cannot appear in payload data unless escaped, so this method is unsuitable for raw binary streams.
- Control characters travel through the same channel as data, so they may be delayed behind other traffic in the transmit path. The sender may transmit several more characters before it reacts.
- The high-water threshold must leave enough headroom for characters already in flight.

**Headroom calculation**

$$B_{headroom} \geq R_{char} \cdot (t_{react,rx} + t_{xoff,tx} + t_{react,tx})$$

where $t_{react,rx}$ is the receiver's latency to decide to send XOFF, $t_{xoff,tx}$ is the time to transmit the XOFF character itself (one character time), and $t_{react,tx}$ is the sender's latency to honor it (including any characters already queued in its UART FIFO).

Worked example: 115200 baud 8N1 gives $R_{char} = 11520$ chars/s. Assume a 1 ms receiver reaction, one character time of about 87 µs for XOFF, and a sender that may still push out 16 FIFO bytes (about 1.39 ms). The in-flight data is about $11520 \times (0.001 + 0.000087) + 16 \approx 12.5 + 16 = 28.5$ bytes, so the headroom should be at least 29 bytes, and a margin above that is prudent.

**Example: XON/XOFF receive logic (C-style pseudocode)**

```c
#define BUF_SIZE   256
#define HIGH_WATER 192   // send XOFF at 75% full
#define LOW_WATER   64   // send XON at 25% full
#define XON        0x11
#define XOFF       0x13

static uint8_t buf[BUF_SIZE];
static volatile uint16_t head, tail, count;
static bool xoff_sent = false;

void uart_rx_isr(void) {
    uint8_t b = UART_DATA;
    if (count < BUF_SIZE) {
        buf[head] = b;
        head = (head + 1) % BUF_SIZE;
        count++;
    } else {
        overrun_counter++;
    }
    if (!xoff_sent && count >= HIGH_WATER) {
        uart_send_urgent(XOFF);   // must bypass queued transmit data
        xoff_sent = true;
    }
}

int uart_read_byte(void) {
    if (count == 0) return -1;
    uint8_t b = buf[tail];
    tail = (tail + 1) % BUF_SIZE;
    count--;                      // in real code, guard with a critical section
    if (xoff_sent && count <= LOW_WATER) {
        uart_send_urgent(XON);
        xoff_sent = false;
    }
    return b;
}
```

`uart_send_urgent` stands for a routine that places the flow control character ahead of any pending transmit data. Access to `count` shared between the ISR and the main context requires atomic handling on most platforms.

The sender-side rule: on receiving XOFF, stop transmitting new characters; on XON, resume. Many implementations also add a timeout to resume automatically if an XON is lost.

#### RTS/CTS (Hardware Flow Control)

Modern usage of RTS/CTS differs from the original half-duplex modem meaning:

- **RTS** (output from the receiver's perspective) is de-asserted by a device when its receive buffer is nearly full ("do not send me more").
- **CTS** (input) is monitored by the transmitter: it transmits only while CTS is asserted.

In a null-modem link, one device's RTS is wired to the other device's CTS, so each side effectively controls the other's transmission.

Behavior notes:

- Flow control is checked at character boundaries; a UART that has begun shifting out a character finishes it before pausing. The receiver must therefore reserve buffer room for at least one character plus any FIFO contents already in flight.
- Many UARTs with hardware auto-flow-control gate the transmitter directly from CTS with no software latency, which is why RTS/CTS is preferred for high baud rates.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    R->>S: RTS asserted (CTS high at sender)
    S->>R: Data bytes streaming
    Note over R: Buffer reaches high-water mark
    R->>S: RTS de-asserted (CTS low at sender)
    Note over S: Finishes current character, then pauses
    Note over R: Software drains buffer
    R->>S: RTS re-asserted
    S->>R: Data resumes
```

**Example: enabling flow control with pyserial**

```python
import serial

# Hardware flow control (RTS/CTS)
hw = serial.Serial("/dev/ttyUSB0", 115200, bytesize=8,
                   parity=serial.PARITY_NONE, stopbits=1,
                   rtscts=True, timeout=1)

# Software flow control (XON/XOFF)
sw = serial.Serial("/dev/ttyUSB1", 9600, bytesize=8,
                   parity=serial.PARITY_NONE, stopbits=1,
                   xonxoff=True, timeout=1)

# DTR/DSR flow control
dd = serial.Serial("/dev/ttyUSB2", 9600, dsrdtr=True, timeout=1)
```

**Example: inspecting and setting flow control on Linux with stty**

```bash
# Enable RTS/CTS hardware flow control
stty -F /dev/ttyUSB0 115200 cs8 -parenb -cstopb crtscts

# Enable XON/XOFF on output and input
stty -F /dev/ttyUSB1 9600 cs8 -parenb -cstopb ixon ixoff

# Disable all flow control
stty -F /dev/ttyUSB0 -crtscts -ixon -ixoff

# Show current settings
stty -F /dev/ttyUSB0 -a
```

The `crtscts` flag depends on driver support. Some USB-serial chipsets or virtual ports ignore it, so behavior may vary.

#### Typical Wiring Considerations for Hardware Flow Control

- If a peer does not drive CTS, a port configured for RTS/CTS may never transmit. Verify by measuring the line or by temporarily strapping RTS to CTS on the local connector.
- When flow control is unused, leave the setting at "none" and ensure unused inputs are tied to a defined level.
- On USB-serial adapters, the flow control signals are implemented by the bridge chip, and latency between the chip's FIFO and the host may lead to additional buffered bytes after CTS drops. [Inference] Size buffers with margin for this.

#### Protocol-Level Flow Control

Some protocols do not rely on UART-level signals:

- **Master/slave polling** (Modbus RTU/ASCII, many fieldbuses): the slave never transmits unless polled, so the master controls the pace inherently. Overrun is avoided by choosing poll intervals and response timeouts appropriate to the slowest slave.
- **Stop-and-wait**: one outstanding frame at a time; simple but limits throughput to roughly $\frac{L}{T_{frame} + T_{ack} + 2\,t_{prop}}$ for frame length $L$.
- **Sliding window**: multiple outstanding frames up to a window size $W$, with cumulative or selective acknowledgments (HDLC, some proprietary industrial protocols).
- **File-transfer protocols** such as XMODEM, YMODEM, and ZMODEM include block-level ACK/NAK and CRC, giving reliability even without UART flow control.

**Stop-and-wait efficiency**

$$U = \frac{T_{frame}}{T_{frame} + 2\,t_{prop} + T_{ack}}$$

On short serial links propagation delay is negligible, so efficiency is dominated by acknowledgment and turnaround time.

---

### Part 4: Choosing and Configuring Settings

**Decision guide**

| Situation | Recommended approach |
| --- | --- |
| Master/slave protocol with request/response (Modbus RTU) | No UART flow control; rely on polling and timeouts |
| Binary data at high baud rate | RTS/CTS hardware flow control |
| Text terminal, 3-wire cable only | XON/XOFF |
| Multidrop RS-485 | No flow control lines; handle DE direction control and turnaround timing |
| Long noisy industrial run | Differential signaling (RS-422/485), add CRC at message level |
| Older equipment with DTR/DSR handshake | Match the device's documented handshake |

**Checklist for interoperable links**

1. Match baud rate, data bits, parity, and stop bits on both ends.
2. Verify signal levels and connector gender or pinout (DTE vs DCE, straight vs null-modem).
3. Select exactly one flow control scheme (mixing schemes often causes stalls).
4. Size receive buffers with headroom for in-flight characters.
5. Define message framing (delimiters, length, idle gap, or CRC) at the protocol layer.
6. Implement timeouts and retry logic for lost handshakes or frames.

---

### Part 5: Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Garbage characters | Baud rate or frame format mismatch | Compare both configurations; try a common rate such as 9600 8N1 |
| Framing errors in a steady stream | Baud mismatch beyond tolerance, wrong stop bit count, noise | Measure bit period with a scope; verify clock accuracy |
| Occasional parity errors | Noise, ground offset, long unshielded cable | Add shielding, verify common ground, consider RS-422/485 |
| Overrun errors | Receiver too slow, no flow control, ISR latency | Enable hardware flow control, enlarge buffer, use DMA or FIFO thresholds |
| Transmission hangs | CTS never asserted, XOFF received but XON lost, DSR missing | Check control line states, add XON timeout, strap lines |
| Last byte truncated on RS-485 | DE released too early | Wait for transmit-shift-register-empty before releasing DE |
| Reply collides with request on RS-485 | DE released too late, or slave answers too fast | Tune turnaround delays |
| Binary file corrupted with XON/XOFF | 0x11 or 0x13 in payload intercepted | Switch to RTS/CTS or escape those bytes |
| Modbus frames rejected | Inter-frame gap violated, wrong CRC byte order | Verify 3.5 character silence and low-byte-first CRC |

**Example: checking modem control line states on Linux**

```python
import serial

ser = serial.Serial("/dev/ttyUSB0", 9600)
print("CTS:", ser.cts)
print("DSR:", ser.dsr)
print("RI :", ser.ri)
print("CD :", ser.cd)

ser.rts = True
ser.dtr = True
```

---

### Conclusion

Reliable serial links depend on three layers working together. Framing gives the receiver bit-level and message-level boundaries. Handshaking establishes and maintains mutual readiness, through RS-232 control lines, RS-485 direction control, or application-level acknowledgments. Flow control keeps a fast transmitter from overwhelming a slow receiver, using XON/XOFF, RTS/CTS, DTR/DSR, or protocol-level windows. Matching these configurations end to end, and sizing buffers for in-flight data, prevents most field failures in industrial serial deployments.

**Related Topics**

- RS-232, RS-422, and RS-485 electrical characteristics and termination
- UART hardware internals: FIFOs, oversampling, and DMA-driven reception
- Modbus RTU and Modbus ASCII protocol timing
- CRC and checksum algorithm selection (CRC-16, CRC-32, LRC)
- HDLC, SDLC, and PPP framing
- COBS and SLIP framing for embedded links
- Serial-to-Ethernet gateways and device servers
- Multidrop addressing, bus arbitration, and turnaround timing
- Noise immunity, grounding, and shielding in industrial serial cabling
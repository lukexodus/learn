## Modbus RTU to TCP Gateways

### Purpose and Role

A **Modbus RTU to TCP gateway** connects Ethernet-based Modbus TCP clients (SCADA, PLCs, historians, HMIs) to serial Modbus RTU devices (meters, drives, sensors, controllers) on an RS-485 or RS-232 line. The gateway converts between the two framing formats while leaving the application-layer request and response (the Modbus PDU) unchanged.

Typical reasons to deploy one:

- **Legacy integration**: serial devices stay in service while supervisory systems move to Ethernet.
- **Distance and topology**: Ethernet carries data between buildings, and short RS-485 segments stay local to each machine or panel.
- **Multi-client access**: several TCP clients can reach a bus that, by design, has only one serial master.
- **Protocol standardization**: upper-level software needs only a Modbus TCP driver.

**Key Points**

- The gateway is a **protocol converter**, not a router. It maps one layer's framing to another and enforces serial single-master discipline.
- Only the *framing* changes: MBAP header (TCP) versus slave address and CRC (RTU). The function code and data are copied unchanged.
- The serial line is the bottleneck. Performance, timeouts, and failure behavior are dominated by serial timing, not Ethernet.

### Protocol Refresher

**Modbus RTU** is a binary serial framing for a half-duplex, single-master, multi-drop bus. A frame is delimited by silent intervals of at least 3.5 character times, and integrity is protected by a 16-bit CRC.

**Modbus TCP** carries the same PDU inside a TCP stream, prefixed by a 7-byte **MBAP** (Modbus Application Protocol) header. TCP and the Ethernet frame check sequence provide integrity, so there is no CRC. The standard server port is 502.

| Field | Modbus RTU | Modbus TCP |
| --- | --- | --- |
| Addressing | 1 byte slave address (1–247, 0 = broadcast) | 1 byte Unit Identifier in the MBAP header, plus the IP address and port |
| PDU | Function code + data (max 253 bytes) | Same |
| Integrity | CRC-16 (polynomial `0xA001` reflected, init `0xFFFF`), transmitted low byte first | None at the Modbus layer |
| Frame delimiting | Silent interval ≥ 3.5 character times | MBAP Length field |
| Transaction matching | Implicit (one request outstanding) | 2-byte Transaction Identifier |
| Maximum ADU | 256 bytes | 260 bytes |
| Concurrency | One transaction at a time | Multiple outstanding transactions per connection |

#### MBAP Header Layout

| Offset | Size | Field | Value |
| --- | --- | --- | --- |
| 0 | 2 | Transaction Identifier | Echoed by the server |
| 2 | 2 | Protocol Identifier | `0x0000` for Modbus |
| 4 | 2 | Length | Number of following bytes (Unit ID + PDU) |
| 6 | 1 | Unit Identifier | Target device (gateway-specific meaning) |

The frame length relationships are:

$$L_{RTU} = 1 + L_{PDU} + 2 \qquad L_{TCP} = 7 + L_{PDU} \qquad Length_{MBAP} = 1 + L_{PDU}$$

where $L_{PDU} \le 253$.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 360" width="800" height="360" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Modbus TCP to RTU Gateway Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="360" fill="#ffffff" stroke="#999999" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Modbus TCP to RTU Gateway Architecture (svg_diagram)</text>
<rect x="20" y="60" width="150" height="50" rx="6" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="2" />
<text x="95" y="90" text-anchor="middle" font-size="13" fill="#111111">SCADA (TCP client)</text>
<rect x="20" y="130" width="150" height="50" rx="6" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="2" />
<text x="95" y="160" text-anchor="middle" font-size="13" fill="#111111">PLC (TCP client)</text>
<rect x="20" y="200" width="150" height="50" rx="6" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="2" />
<text x="95" y="230" text-anchor="middle" font-size="13" fill="#111111">Historian (TCP client)</text>
<line x1="170" y1="85" x2="250" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="170" y1="155" x2="250" y2="155" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="170" y1="225" x2="250" y2="170" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="210" y="270" text-anchor="middle" font-size="11" fill="#111111">Ethernet</text>
<text x="210" y="285" text-anchor="middle" font-size="11" fill="#111111">TCP port 502</text>
<rect x="250" y="70" width="260" height="190" rx="8" fill="#fff4d6" stroke="#b07400" stroke-width="2" />
<text x="380" y="93" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Gateway</text>
<rect x="265" y="105" width="230" height="30" rx="4" fill="#ffffff" stroke="#b07400" />
<text x="380" y="125" text-anchor="middle" font-size="12" fill="#111111">TCP server + MBAP parser</text>
<rect x="265" y="143" width="230" height="30" rx="4" fill="#ffffff" stroke="#b07400" />
<text x="380" y="163" text-anchor="middle" font-size="12" fill="#111111">Request queue + Unit ID routing table</text>
<rect x="265" y="181" width="230" height="30" rx="4" fill="#ffffff" stroke="#b07400" />
<text x="380" y="201" text-anchor="middle" font-size="12" fill="#111111">RTU framer (CRC, timers, retries)</text>
<rect x="265" y="219" width="230" height="30" rx="4" fill="#ffffff" stroke="#b07400" />
<text x="380" y="239" text-anchor="middle" font-size="12" fill="#111111">Serial port (RS-485 / RS-232)</text>
<line x1="510" y1="165" x2="580" y2="165" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="580" y1="185" x2="510" y2="185" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="545" y="150" text-anchor="middle" font-size="11" fill="#111111">RTU bus</text>
<line x1="580" y1="170" x2="580" y2="300" stroke="#1d7a3a" stroke-width="3" />
<line x1="580" y1="215" x2="620" y2="215" stroke="#1d7a3a" stroke-width="2" />
<line x1="580" y1="255" x2="620" y2="255" stroke="#1d7a3a" stroke-width="2" />
<line x1="580" y1="295" x2="620" y2="295" stroke="#1d7a3a" stroke-width="2" />
<rect x="620" y="195" width="160" height="40" rx="6" fill="#e6f6ea" stroke="#1d7a3a" stroke-width="2" />
<text x="700" y="220" text-anchor="middle" font-size="12" fill="#111111">Slave 1 (energy meter)</text>
<rect x="620" y="235" width="160" height="40" rx="6" fill="#e6f6ea" stroke="#1d7a3a" stroke-width="2" />
<text x="700" y="260" text-anchor="middle" font-size="12" fill="#111111">Slave 2 (drive)</text>
<rect x="620" y="275" width="160" height="40" rx="6" fill="#e6f6ea" stroke="#1d7a3a" stroke-width="2" />
<text x="700" y="300" text-anchor="middle" font-size="12" fill="#111111">Slave 3 (sensor)</text>
<text x="400" y="345" text-anchor="middle" font-size="12" fill="#111111">Many TCP clients, one serial master (the gateway): requests are serialized on the bus</text>
</svg>

#### Internal Functions

| Function | Responsibility |
| --- | --- |
| TCP server | Accepts connections on port 502 (or configured ports), parses MBAP frames from the byte stream |
| Request queue | Holds incoming requests from all clients and releases them one at a time to the serial side |
| Routing | Maps Unit ID (and possibly TCP port) to a serial port and slave address |
| RTU framer | Builds the RTU frame, computes and verifies CRC, enforces inter-frame silence |
| Serial transceiver | Handles baud rate, parity, stop bits, and RS-485 driver direction |
| Timers | Response timeout, inter-request delay, retry counters |
| Diagnostics | Per-slave counters for requests, timeouts, CRC errors, exceptions |

### Transaction Flow

```mermaid
sequenceDiagram
    participant C as TCP Client
    participant G as Gateway
    participant S as RTU Slave 0x11
    C->>G: MBAP(TID=1, Unit=0x11) + PDU (FC 03)
    G->>G: Validate MBAP, look up route, queue request
    G->>G: Strip MBAP, prepend slave address, append CRC
    G->>S: RTU frame (serial bus)
    S-->>G: RTU response + CRC
    G->>G: Verify CRC, strip CRC
    G-->>C: MBAP(TID=1, Unit=0x11) + PDU
    Note over G,S: If no valid response before timeout, retry, then return exception 0x0B
```

#### Conversion Steps (TCP request to RTU request)

1. Read the 7-byte MBAP header, check Protocol ID = 0 and a valid Length.
2. Read `Length - 1` further bytes (the PDU), keeping the Transaction ID for the reply.
3. Look up the Unit ID in the routing table to find the serial port and slave address.
4. Build the RTU body: `slave address || PDU`.
5. Compute the CRC-16 over the body and append it low byte first.
6. Wait for the required inter-frame silence on the serial line, then transmit.

#### Conversion Steps (RTU response to TCP response)

1. Receive the RTU frame (using timing, or by predicting length from the function code).
2. Check the address matches the one requested, then verify the CRC.
3. Remove the address and CRC.
4. Build a new MBAP header: the saved Transaction ID, Protocol ID 0, `Length = 1 + L_PDU`, and the original Unit ID.
5. Send header and PDU to the originating client.

**Example**

A read of 3 holding registers starting at address 107 (`0x006B`) from slave 17 (`0x11`), using function code `0x03`:

| Stage | Bytes |
| --- | --- |
| Modbus TCP request | `00 01 00 00 00 06 11 03 00 6B 00 03` |
| RTU request on the serial bus | `11 03 00 6B 00 03 76 87` |
| RTU response from the slave | `11 03 06 AE 41 56 52 43 40 49 AD` |
| Modbus TCP response to the client | `00 01 00 00 00 09 11 03 06 AE 41 56 52 43 40` |

The CRC `0x8776` is sent as `76 87` (low byte first). The response CRC `0xAD49` is sent as `49 AD`. The TCP response length field is `0x0009` (Unit ID + 8 PDU bytes). These values were checked with the reference implementation shown later in this section.

### Gateway Types and Operating Modes

| Mode | Description | Typical Use |
| --- | --- | --- |
| **TCP client to RTU slaves** (standard gateway) | Gateway is a TCP server and a serial master | SCADA reaching serial meters or drives |
| **Serial master to TCP servers** (reverse gateway) | Gateway is a serial slave (or several virtual slaves) and a TCP client | Legacy serial-only master controlling Ethernet devices |
| **Caching or polling gateway** | Gateway polls slaves on its own schedule and answers clients from a local register image | Many clients, slow serial bus, or need for fast, predictable replies |
| **Transparent "RTU over TCP" tunnel** | RTU frames, including CRC, are carried inside TCP with no MBAP header | Virtual COM port drivers, serial device servers |
| **Modbus ASCII to TCP** | Same as the standard gateway, but the serial side uses ASCII framing with LRC | Older equipment |

#### Gateway versus RTU-over-TCP Tunnel

These are frequently confused, and a mismatch is a common cause of failed commissioning.

| Aspect | Modbus TCP gateway | "RTU over TCP" tunnel |
| --- | --- | --- |
| TCP payload | MBAP + PDU | Address + PDU + CRC |
| CRC in the TCP stream | No | Yes |
| Transaction ID | Yes | No |
| Frame boundary on TCP | Length field | Silence or function-code length prediction (fragile, since TCP is a byte stream) |
| Multiple outstanding requests | Possible (matched by Transaction ID) | Not safely |
| Client driver setting | "Modbus TCP" | "RTU over TCP" or "Modbus RTU encapsulated" |
| Standardization | Modbus Messaging on TCP/IP Implementation Guide | De facto, vendor-specific |

**Key Points**

- A client configured for plain Modbus TCP cannot talk to a tunnel-mode port, and the reverse is also true.
- Tunnel mode leaves all timing and serialization problems to the client.

### Addressing and Routing

The serial side supports slave addresses 1–247, with 0 as broadcast and 248–255 reserved. The TCP side adds an IP address, a TCP port, and the Unit ID. Gateways combine these in different ways.

| Strategy | How the Route Is Chosen | Notes |
| --- | --- | --- |
| **Direct Unit ID mapping** | Unit ID equals the RTU slave address | Simplest, and the most common default |
| **Offset or table mapping** | Unit ID is translated through a table (for example, 101 maps to slave 1) | Avoids address clashes between several buses behind one IP |
| **Port-per-bus mapping** | Each TCP port is bound to one serial port | Multi-port gateways (for example, 502 maps to serial port 1, 503 to port 2) |
| **Port-per-slave mapping** | Each TCP port is bound to one slave | Lets drivers that ignore Unit ID address several devices |
| **Fixed Unit ID** | Gateway ignores the client Unit ID and uses a configured slave address | Single-device bridging |

#### Routing Table Example

| Unit ID (TCP) | Serial Port | Slave Address (RTU) | Device |
| --- | --- | --- | --- |
| 1–10 | Port 1 | 1–10 | Energy meters |
| 21–30 | Port 2 | 1–10 | Drives (addresses reused on a separate bus) |
| 255 | Gateway itself | n/a | Gateway diagnostic registers (if offered) |

**Key Points**

- Slave addresses must be unique *within one serial bus*, not across the whole system, so a second serial port allows address reuse.
- Unit ID 0 on TCP is treated by many gateways as a broadcast and forwarded to the serial bus as a no-response message. Behavior varies by product, so consult the gateway documentation.
- Unit ID 255 (`0xFF`) is conventionally used when the target is a TCP device addressed purely by IP. A gateway may use it for its own registers.

### Function Code Handling

Because the PDU is unchanged, ordinary data-access function codes pass through transparently:

| Function Code | Name | Limit per Request |
| --- | --- | --- |
| `0x01` / `0x02` | Read Coils / Discrete Inputs | 2000 bits |
| `0x03` / `0x04` | Read Holding / Input Registers | 125 registers |
| `0x05` / `0x06` | Write Single Coil / Register | 1 |
| `0x0F` | Write Multiple Coils | 1968 bits |
| `0x10` | Write Multiple Registers | 123 registers |
| `0x16` | Mask Write Register | 1 |
| `0x17` | Read/Write Multiple Registers | 125 read, 121 write |
| `0x2B` (MEI `0x0E`) | Read Device Identification | Device-specific |

Function codes `0x07`, `0x08`, `0x0B`, `0x0C`, and `0x11` are defined for serial lines (exception status, diagnostics, event counters and logs, server ID). Gateways may pass them, translate them, or reject them. [Inference: support varies by gateway vendor.]

The 125-register read limit follows from the PDU size: a read response PDU is $1 + 1 + 2N$ bytes, which must be at most 253, so $N \le 126$, and the specification sets 125.

### Timing and Throughput

#### Character and Frame Timing

An RTU character is 11 bits (start, 8 data bits, parity or second stop bit, stop):

$$T_{char} = \frac{11}{baud}$$

The silent interval between frames is:

$$t_{3.5} = 3.5 \times T_{char}$$

For baud rates above 19200, the specification fixes the intervals at 1.750 ms (inter-frame) and 750 µs (inter-character) instead of scaling them.

The time to send an $N$-byte frame is:

$$T_{frame} = N \times T_{char} + t_{3.5}$$

#### Transaction Time

For one serial transaction:

$$T_{trans} = T_{frame,req} + T_{slave} + T_{frame,resp} + T_{gw}$$

where $T_{slave}$ is the slave's processing and turnaround time and $T_{gw}$ is the gateway's internal and Ethernet latency (typically small compared with serial times).

**Example**

Read 10 holding registers (function code `0x03`) at 9600 baud:

- Request: 8 bytes (address, function, start 2, quantity 2, CRC 2).
- Response: 25 bytes (address, function, byte count, 20 data, CRC 2).
- $T_{char} = 11/9600 = 1.146$ ms, and $t_{3.5} = 4.01$ ms.
- Request time: $8 \times 1.146 = 9.17$ ms. Response time: $25 \times 1.146 = 28.65$ ms.
- Assuming 5 ms slave turnaround (an assumption, since it is device-specific) and ignoring gateway latency:

$$T_{trans} \approx 9.17 + 4.01 + 5 + 28.65 + 4.01 \approx 50.8\ \text{ms}$$

This gives about 19.7 transactions per second on that bus, shared by all clients. Increasing baud rate or reading more registers per request improves throughput.

#### Timeout Budgeting

With $Q$ requests already queued, $R$ retries, and a serial response timeout $T_{to}$, the worst-case delay before a client receives an answer when a slave is dead is approximately:

$$T_{wc} \approx (Q + 1) \times (R + 1) \times T_{to}$$

The client's own response timeout should exceed the worst realistic $T_{wc}$, or clients will time out and retransmit, adding load to an already stressed bus.

**Key Points**

- Reading many registers in a single request is far more efficient than many small requests, because the fixed overhead (address, function, CRC, silent intervals, turnaround) is paid once.
- Mixing one slow device with fast ones forces a long response timeout, which penalizes the whole bus when the slow device fails.

### Serial Side Configuration

| Parameter | Guidance |
| --- | --- |
| Baud rate | Common values 9600, 19200, 38400, 57600, 115200. All devices on a bus must agree. |
| Parity / stop bits | The Modbus serial specification's default is even parity with 1 stop bit (8E1). With no parity, 2 stop bits (8N2) is specified, but 8N1 is common in practice. Match every slave. |
| Physical layer | RS-485 two-wire half-duplex is typical. RS-232 only supports a single point-to-point device. |
| Topology | Linear daisy chain, with short stubs |
| Termination | 120 Ω at both physical ends of the bus; biasing resistors at one point |
| Node count | Up to 32 standard unit loads per segment, more with low-load transceivers |
| Direction control | Automatic (hardware) or RTS-controlled; wrong turnaround timing truncates frames |
| Grounding and isolation | Common reference wire and galvanic isolation reduce noise-related CRC errors |
| Cable length | Up to about 1200 m at low baud rates; shorter at high speeds |

### TCP Side Configuration

| Parameter | Guidance |
| --- | --- |
| Listening port | 502 by default. Use other ports for port-per-bus or port-per-slave mapping. |
| Maximum connections | Limit to what the serial bus can usefully serve. Extra clients only lengthen the queue. |
| Idle timeout | Close dead connections, but keep it longer than the slowest client's polling period. |
| Queue depth | Bound it. When full, the gateway should return exception `0x06` (Server Device Busy) or refuse new connections. [Inference: behavior varies by product.] |
| TCP keepalive | Helps detect half-open connections after a client power loss |
| TCP_NODELAY | Avoids Nagle-induced delays on small request and response frames |
| Access control | IP allowlist, read-only mode, function-code filtering |

### Error Handling and Exception Mapping

| Situation | Typical Gateway Behavior |
| --- | --- |
| Slave returns a valid exception (function code + `0x80`, code) | Forward as a normal exception response with the MBAP header |
| No valid response before timeout, after retries | Return exception `0x0B` (Gateway Target Device Failed to Respond) |
| Unit ID not in the routing table or serial port unavailable | Return exception `0x0A` (Gateway Path Unavailable) |
| Invalid MBAP (Protocol ID not 0, bad length) | Close the connection (no valid transaction to answer) |
| CRC error on the serial response | Retry; after retries, treat as no response |
| Broadcast (Unit 0) | Forward to the bus and normally return no reply, or an immediate synthetic reply (varies) |
| Queue full or serial port busy | Return `0x06`, or delay |

Gateway exception frames, as sent to the client (Transaction ID 1, Unit 0x11, function 3):

- Path unavailable: `00 01 00 00 00 03 11 83 0A`
- Target failed to respond: `00 01 00 00 00 03 11 83 0B`

On the serial side, an exception response from a slave is, for example, `11 83 02 C1 34` (illegal data address, with CRC bytes in wire order).

### Reference Implementation (Python)

The following skeleton shows the core conversion and queueing logic: CRC, MBAP/RTU framing, request serialization with a lock, retries, and gateway exceptions. It is a teaching sketch. It omits idle timeouts, limits on simultaneous connections, logging, and RS-485 direction control.

**Example**

```python
import asyncio
import struct
import time


def crc16(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc


def tcp_to_rtu(adu: bytes, unit_map: dict):
    """Return (tid, unit, rtu_frame) or raise ValueError / KeyError."""
    tid, pid, length, unit = struct.unpack(">HHHB", adu[:7])
    if pid != 0 or length != len(adu) - 6:
        raise ValueError("bad MBAP")
    body = bytes([unit_map[unit]]) + adu[7:]          # KeyError -> path unavailable
    return tid, unit, body + struct.pack("<H", crc16(body))


def rtu_to_tcp(tid: int, unit: int, rtu: bytes) -> bytes:
    body, crc = rtu[:-2], struct.unpack("<H", rtu[-2:])[0]
    if crc16(body) != crc:
        raise ValueError("CRC error")
    pdu = body[1:]
    return struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit) + pdu


def exception_adu(tid, unit, fc, code):
    return struct.pack(">HHHBBB", tid, 0, 3, unit, fc | 0x80, code)


def read_rtu_response(ser) -> bytes:
    hdr = ser.read(3)                                  # address, function, next byte
    if len(hdr) < 3:
        raise TimeoutError
    fc = hdr[1]
    if fc & 0x80:
        rest = 2                                       # CRC only
    elif fc in (1, 2, 3, 4, 23):
        rest = hdr[2] + 2                              # byte count + CRC
    elif fc in (5, 6, 15, 16):
        rest = 5
    elif fc == 22:
        rest = 7
    else:
        raise ValueError("unsupported function code")
    tail = ser.read(rest)
    if len(tail) < rest:
        raise TimeoutError
    return hdr + tail


class Gateway:
    def __init__(self, ser, unit_map, retries=2, t35=0.004):
        self.ser, self.unit_map = ser, unit_map
        self.retries, self.t35 = retries, t35
        self.lock = asyncio.Lock()                     # one outstanding serial transaction

    def _txrx(self, rtu_req: bytes) -> bytes:
        self.ser.reset_input_buffer()
        time.sleep(self.t35)                           # inter-frame silence
        self.ser.write(rtu_req)
        resp = read_rtu_response(self.ser)
        if resp[0] != rtu_req[0]:
            raise ValueError("unexpected address")
        return resp

    async def transact(self, adu: bytes) -> bytes:
        tid, pid, length, unit = struct.unpack(">HHHB", adu[:7])
        fc = adu[7]
        try:
            _, _, rtu_req = tcp_to_rtu(adu, self.unit_map)
        except KeyError:
            return exception_adu(tid, unit, fc, 0x0A)  # gateway path unavailable
        loop = asyncio.get_running_loop()
        async with self.lock:
            for _ in range(self.retries + 1):
                try:
                    resp = await loop.run_in_executor(None, self._txrx, rtu_req)
                    return rtu_to_tcp(tid, unit, resp)
                except (TimeoutError, ValueError):
                    continue
        return exception_adu(tid, unit, fc, 0x0B)      # target failed to respond

    async def handle_client(self, reader, writer):
        try:
            while True:
                hdr = await reader.readexactly(7)
                _, pid, length, _ = struct.unpack(">HHHB", hdr)
                if pid != 0 or not 2 <= length <= 254:
                    break
                pdu = await reader.readexactly(length - 1)
                writer.write(await self.transact(hdr + pdu))
                await writer.drain()
        except (asyncio.IncompleteReadError, ConnectionError):
            pass
        finally:
            writer.close()
```

With a pyserial `serial.Serial` object (configured for the bus's baud rate, parity, stop bits, and a read timeout), the server would be started with `asyncio.start_server(gw.handle_client, "0.0.0.0", 502)`.

**Output**

A test of this code against a simulated serial port (no hardware) produced:



```
TCP->RTU : 11 03 00 6B 00 03 76 87
RTU->TCP : 00 01 00 00 00 09 11 03 06 AE 41 56 52 43 40
Unit 0x22 (not in table) : 00 02 00 00 00 03 22 83 0A
Slave silent             : 00 03 00 00 00 03 11 83 0B
```

**Key Points**

- The single `asyncio.Lock` is what enforces the "one serial master, one transaction at a time" rule across all TCP clients.
- Predicting the response length from the function code is more robust than waiting for a 3.5-character gap in a general-purpose operating system, where timing jitter is common.
- Real gateways run the serial timing in firmware or dedicated hardware.

### Using an Off-the-Shelf Gateway

#### Typical Configuration Checklist

1. Set the gateway's **IP address**, subnet mask, and gateway (static addressing is typical for industrial devices).
2. Set the **serial parameters** (baud rate, parity, stop bits, RS-485 mode) to match every slave.
3. Choose the **operating mode**: Modbus TCP to RTU gateway (not tunnel or raw serial mode, unless a tunnel is intended).
4. Set the **response timeout** to slightly above the slowest slave's response, and the **retry count** (commonly 1–3).
5. Configure **Unit ID routing** (direct, offset, or port-based).
6. Set the **maximum client connections** and any **IP allowlist** or **write protection**.
7. Wire RS-485 (A/B polarity, termination, ground reference), then verify with a single-register read.

#### Open-Source Option

The `mbusd` project is an open-source Modbus TCP to RTU gateway for Linux. Typical options set the serial device, speed, mode, TCP port, retries, and timeouts. For example:



```
mbusd -d -p /dev/ttyUSB0 -s 9600 -m 8n1 -P 502
```

Exact option letters, defaults, and supported features differ between versions, so check the installed version's help output.

#### Testing Commands

Reading the three registers from the earlier example with the `mbpoll` command-line tool (option syntax may vary by version; by default it uses 1-based register numbering, so address 107 is register 108):



```
mbpoll -m tcp -a 17 -r 108 -c 3 -t 4 -1 192.168.1.50
```

Other useful tools include Modbus Poll, QModMaster, and pymodbus for scripting, and Wireshark's Modbus/TCP dissector for the Ethernet side. Serial-side faults call for an RS-485 line analyzer or a serial sniffer.

### Data Representation Pitfalls

The gateway passes register data through unchanged, so representation problems appear unchanged to the client:

| Issue | Detail |
| --- | --- |
| Register numbering | Protocol addresses are zero-based. Documentation using 40001-style numbering is one-based, producing off-by-one errors. |
| 32-bit and floating-point values | Devices differ in word order (high word first or low word first) and sometimes byte order. |
| Scaling | Many devices transmit scaled integers (for example, tenths of a unit). |
| Signed values | 16-bit registers are raw words, and signedness is interpreted by the client. |

Some gateways offer optional **byte swap**, **word swap**, or **register remapping** features to normalize these. These features change the data and should be documented in the project.

### Security Considerations

- Neither Modbus RTU nor standard Modbus TCP provides authentication, authorization, or encryption. Anyone who can reach the gateway's port can read and *write* any device behind it.
- A gateway therefore extends the reach of an unauthenticated serial bus onto the IP network. Treat it as a security boundary component.
- Mitigations include network segmentation (zones and conduits in the IEC 62443 model), firewall rules limiting source addresses, VPN or secure tunnels for remote access, read-only or function-code filtering where the gateway supports it, and disabling unused services (web UI, Telnet, SNMP) on the gateway.
- A secured variant, **Modbus/TCP Security** (TLS-based, conventionally on port 802), exists, but support in gateways is not universal. [Unverified for any given product.]
- Change default credentials and keep gateway firmware updated.

### Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| No response at all, client times out | Wrong IP or port, firewall, gateway in tunnel or raw mode | Verify connectivity, port, and operating mode |
| Exception `0x0A` | Unit ID not routed, or serial port disabled | Fix routing table or Unit ID |
| Exception `0x0B` | Slave silent: wrong address, baud, parity, A/B polarity swap, power off | Verify slave settings and wiring with a local serial master |
| Intermittent `0x0B` or CRC errors | Missing termination, noise, long stubs, ground loops, excessive timeout pressure | Add termination, shorten stubs, add isolation, lower baud rate |
| Works with one client, fails with several | Queue overflow or client timeouts shorter than queue delay | Reduce polling rate, enlarge timeouts, use a caching gateway |
| Slow updates | Many small requests, low baud rate | Batch registers, raise baud rate, add a serial port |
| Garbled or wrong values | Word or byte order, scaling, off-by-one register address | Check the device register map and client data type settings |
| Truncated frames, device ignores requests | RS-485 direction turnaround too slow | Use automatic direction control or adjust turnaround delay |
| Client connects but gets no valid replies | Client set to "RTU over TCP" while the gateway expects Modbus TCP (or the reverse) | Match the framing mode on both ends |
| Works for a while, then stops | Half-open TCP connections exhausting the gateway's connection limit | Enable TCP keepalive and idle timeouts |

### Design Guidelines and Best Practices

- Use **one gateway serial port per bus segment**. Splitting devices over several ports multiplies throughput.
- Keep **serial parameters identical** across all slaves, and document them.
- Choose a **response timeout** per bus and group slow devices separately.
- Prefer **block reads** and fewer, larger transactions to many small ones.
- Limit the number of simultaneous TCP clients, or place a **caching gateway or data concentrator** between many consumers and the bus.
- Treat a caching gateway's data as potentially **stale**, and expose or monitor data age and communication status.
- Monitor **per-slave diagnostics** (timeouts, CRC errors, retries) to find degrading devices or wiring.
- Restrict **write access** to the minimum needed and segment the network.
- Record the routing table, serial settings, and firmware versions as part of the system documentation.

**Conclusion**

A Modbus RTU to TCP gateway lets multiple Ethernet clients share a single-master serial bus by converting MBAP-framed requests into CRC-protected RTU frames and back, while serializing access to the bus. The conversion itself is simple, since the PDU is unchanged. The engineering effort lies in routing (Unit ID mapping), serial timing and wiring, timeout and retry budgeting, correct gateway exception handling, and securing a protocol that has no built-in protection. Understanding the difference between a true Modbus TCP gateway and a raw RTU-over-TCP tunnel, and sizing the serial bus for the combined demand of all clients, prevents most commissioning problems.

**Related Topics**

- Modbus RTU framing, CRC calculation, and the 3.5-character timing rules
- Modbus TCP MBAP header and Transaction ID handling
- Modbus ASCII framing and LRC
- RS-485 physical layer design: termination, biasing, grounding, and isolation
- Serial device servers and virtual COM ports
- Caching gateways and Modbus data concentrators
- Modbus exception codes and diagnostic functions
- Modbus/TCP Security (TLS, role-based authorization)
- Network segmentation for industrial gateways (IEC 62443)
- Modbus protocol analysis with Wireshark and serial line analyzers
- Gateways to other protocols (OPC UA, EtherNet/IP, PROFINET)
## Modbus TCP

### Overview and Historical Context

Modbus is an application-layer messaging protocol that Modicon (now part of Schneider Electric) introduced in 1979 for its PLCs. The original transports were serial lines: **Modbus RTU** (binary framing with a CRC-16 over RS-232/RS-485) and **Modbus ASCII**. **Modbus TCP** carries the same Modbus application protocol (the function codes, data model and PDU) inside TCP/IP segments over Ethernet. Its specifications are published openly by the Modbus Organization, and it was also published as IEC PAS 62030. The two reference documents are:

- *Modbus Application Protocol Specification* (V1.1b3), which defines the PDU, data model and function codes.
- *Modbus Messaging on TCP/IP Implementation Guide* (V1.0b), which defines the MBAP header, connection behavior and port 502.

Modbus TCP uses a **client/server** model. Older documents call the roles master/slave. The client initiates requests, and the server (a PLC, drive, meter, sensor gateway and so on) holds the data and answers.

Modbus TCP is still widely deployed in Industry 4.0 and CPS architectures because it is simple, royalty-free and supported by a very large installed base of field devices. It carries no semantics, timestamps, discovery or security of its own, so it is usually paired with an edge gateway that adds those layers.

**Key Points**

- Modbus TCP = Modbus application layer (function code + data) + a 7-byte MBAP header, carried over TCP port 502.
- It is a synchronous request/response protocol (poll-based), not publish/subscribe.
- There is no CRC at the Modbus layer, because TCP and the Ethernet FCS provide integrity checking.
- There is no authentication, encryption or authorization in the base protocol.

### Position in the Protocol Stack

| Layer | Modbus TCP Stack |
| --- | --- |
| Application | Modbus PDU (function code + data) with MBAP header |
| Transport | TCP, server listens on port 502 (IANA-registered `mbap`) |
| Network | IPv4 / IPv6 |
| Data Link / Physical | Ethernet (IEEE 802.3), or Wi-Fi/cellular when bridged |

Modbus RTU relies on 3.5-character silent intervals for framing. TCP is a byte stream, so Modbus TCP frames messages with the **Length** field of the MBAP header, and the receiver must reassemble messages from that field. A single `recv()` may return a partial message or several messages.

### Data Model

Modbus models a device as four **primary tables**:

| Primary Table | Element Size | Access | Legacy Reference Range |
| --- | --- | --- | --- |
| Discrete Inputs | 1 bit | Read-only | 10001–19999 |
| Coils | 1 bit | Read/Write | 00001–09999 |
| Input Registers | 16 bit | Read-only | 30001–39999 |
| Holding Registers | 16 bit | Read/Write | 40001–49999 |

**Addressing.** On the wire, the PDU uses **zero-based** addresses (0–65535). Vendor documentation often uses the legacy **one-based reference** numbers (for example `40108`). The conversion is:

$$addr_{PDU} = ref - base - 1$$

For example, holding register `40108` has PDU address $40108-40001=107=\text{0x006B}$. Mixing up the two conventions is the most common cause of off-by-one errors, where you read the neighboring register.

**Byte order.** Within one 16-bit register, Modbus is **big-endian**: the high byte is sent first. For values spanning several registers (32-bit integers, 32-bit floats, 64-bit values), the specification does not define the word order, so vendors differ:

| Name | Register Order for 0x42F6E666 (float32 123.45) |
| --- | --- |
| ABCD (big-endian) | `0x42F6`, `0xE666` |
| CDAB (word-swapped) | `0xE666`, `0x42F6` |
| BADC / DCBA | byte-swapped variants, less common |

Always confirm word order against the device manual, or against a known test value.

### ADU Frame Format

The Modbus TCP **Application Data Unit (ADU)** is the MBAP header followed by the PDU.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 240" width="740" height="240" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Modbus TCP ADU Frame Layout (svg_diagram)</title>
<rect x="0" y="0" width="740" height="240" fill="#ffffff" />
<text x="370" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Modbus TCP ADU Frame Layout (svg_diagram)</text>
<path d="M20,60 L20,54 L420,54 L420,60" fill="none" stroke="#1e3a8a" stroke-width="2" />
<text x="220" y="46" text-anchor="middle" font-size="13" fill="#1e3a8a">MBAP Header (7 bytes)</text>
<path d="M424,60 L424,54 L700,54 L700,60" fill="none" stroke="#166534" stroke-width="2" />
<text x="562" y="46" text-anchor="middle" font-size="13" fill="#166534">PDU (max 253 bytes)</text>
<rect x="20" y="64" width="110" height="56" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="75" y="88" text-anchor="middle" font-size="13" fill="#111111">Transaction ID</text>
<text x="75" y="106" text-anchor="middle" font-size="12" fill="#333333">2 bytes</text>
<rect x="130" y="64" width="110" height="56" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="185" y="88" text-anchor="middle" font-size="13" fill="#111111">Protocol ID</text>
<text x="185" y="106" text-anchor="middle" font-size="12" fill="#333333">2 bytes (0x0000)</text>
<rect x="240" y="64" width="110" height="56" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="295" y="88" text-anchor="middle" font-size="13" fill="#111111">Length</text>
<text x="295" y="106" text-anchor="middle" font-size="12" fill="#333333">2 bytes</text>
<rect x="350" y="64" width="70" height="56" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="385" y="88" text-anchor="middle" font-size="13" fill="#111111">Unit ID</text>
<text x="385" y="106" text-anchor="middle" font-size="12" fill="#333333">1 byte</text>
<rect x="424" y="64" width="86" height="56" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="467" y="88" text-anchor="middle" font-size="13" fill="#111111">Function</text>
<text x="467" y="106" text-anchor="middle" font-size="12" fill="#333333">1 byte</text>
<rect x="510" y="64" width="190" height="56" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="605" y="88" text-anchor="middle" font-size="13" fill="#111111">Data</text>
<text x="605" y="106" text-anchor="middle" font-size="12" fill="#333333">0–252 bytes</text>
<text x="75" y="140" text-anchor="middle" font-size="11" fill="#444444">byte 0–1</text>
<text x="185" y="140" text-anchor="middle" font-size="11" fill="#444444">byte 2–3</text>
<text x="295" y="140" text-anchor="middle" font-size="11" fill="#444444">byte 4–5</text>
<text x="385" y="140" text-anchor="middle" font-size="11" fill="#444444">byte 6</text>
<text x="467" y="140" text-anchor="middle" font-size="11" fill="#444444">byte 7</text>
<text x="605" y="140" text-anchor="middle" font-size="11" fill="#444444">byte 8 ...</text>
<text x="370" y="176" text-anchor="middle" font-size="12" fill="#111111">Length field = 1 (Unit ID) + PDU length in bytes</text>
<text x="370" y="196" text-anchor="middle" font-size="12" fill="#111111">Maximum ADU = 7 + 253 = 260 bytes, sent as the TCP payload to port 502</text>
<text x="370" y="216" text-anchor="middle" font-size="12" fill="#111111">All multi-byte fields are big-endian; no CRC at the Modbus layer</text>
</svg>

| Field | Size | Description |
| --- | --- | --- |
| Transaction ID | 2 B | Chosen by the client and echoed by the server, used to match responses to requests |
| Protocol ID | 2 B | Always `0x0000` for Modbus |
| Length | 2 B | Number of following bytes (Unit ID + PDU), so valid values are 2–254 |
| Unit ID | 1 B | Addresses a downstream serial device behind a gateway; see below |
| Function Code | 1 B | Operation to perform (1–127; the high bit is set in exception responses) |
| Data | 0–252 B | Function-specific parameters or results |

**Unit ID.** On a direct TCP connection to a native Modbus TCP device, the Unit ID is often ignored, but some devices require a specific value (commonly `0x01` or `0xFF`). Behind a **Modbus TCP-to-RTU gateway**, the Unit ID selects the serial slave address (1–247) on the downstream RS-485 bus.

**PDU limit.** The 253-byte PDU limit is inherited from the 256-byte RS-485 serial ADU (1 byte address + 253 bytes PDU + 2 bytes CRC). It also determines the maximum quantity per request, as shown in the next section.

### Function Codes

**Commonly used function codes:**

| Code | Hex | Name | Max Quantity per Request |
| --- | --- | --- | --- |
| 1 | 0x01 | Read Coils | 2000 bits |
| 2 | 0x02 | Read Discrete Inputs | 2000 bits |
| 3 | 0x03 | Read Holding Registers | 125 registers |
| 4 | 0x04 | Read Input Registers | 125 registers |
| 5 | 0x05 | Write Single Coil (`0xFF00` = ON, `0x0000` = OFF) | 1 |
| 6 | 0x06 | Write Single Register | 1 |
| 15 | 0x0F | Write Multiple Coils | 1968 bits |
| 16 | 0x10 | Write Multiple Registers | 123 registers |
| 22 | 0x16 | Mask Write Register (AND/OR mask) | 1 |
| 23 | 0x17 | Read/Write Multiple Registers | read 125 / write 121 |
| 24 | 0x18 | Read FIFO Queue | up to 31 registers |
| 43 | 0x2B | Encapsulated Interface Transport (MEI type `0x0E` = Read Device Identification) | n/a |

Function codes 7, 8, 11, 12 and 17 are mostly serial-line oriented, and support over TCP varies by device.

**Deriving the limits.** The limits follow from the 253-byte PDU:

- **Read response:** 1 byte function + 1 byte count + $2N$ data bytes $\le 253$, so $N \le 125$.
- **Write Multiple Registers request:** 1 function + 2 address + 2 quantity + 1 byte count + $2N$ data bytes $\le 253$, so $N \le 123$.

**Exception responses.** If a server cannot execute a valid request, it replies with the function code OR'ed with `0x80` followed by an exception code:

| Exception Code | Name | Typical Cause |
| --- | --- | --- |
| 0x01 | Illegal Function | Function code not supported by the device |
| 0x02 | Illegal Data Address | Address or address+quantity outside the device's map |
| 0x03 | Illegal Data Value | Invalid quantity or value |
| 0x04 | Server Device Failure | Unrecoverable error while executing |
| 0x05 | Acknowledge | Long-running command accepted, still processing |
| 0x06 | Server Device Busy | Busy with a long-running command, retry later |
| 0x08 | Memory Parity Error | Extended-memory read failure |
| 0x0A | Gateway Path Unavailable | Gateway cannot route to the target |
| 0x0B | Gateway Target Device Failed to Respond | Downstream serial device did not answer |

### Transaction Flow

```mermaid
sequenceDiagram
    participant C as Modbus TCP Client
    participant S as Modbus TCP Server (port 502)
    C->>S: TCP three-way handshake
    S-->>C: Connection established
    C->>S: Request MBAP(TID=1) + FC 0x03 Read Holding Registers
    S-->>C: Response MBAP(TID=1) + FC 0x03 + byte count + data
    C->>S: Request MBAP(TID=2) + FC 0x03 (invalid address)
    S-->>C: Exception MBAP(TID=2) + FC 0x83 + code 0x02
    Note over C,S: Connection stays open for subsequent polls
    C->>S: TCP FIN (on shutdown)
```

### Byte-Level Worked Examples

**Read 3 holding registers starting at PDU address 107 (reference 40108), Unit ID 1.**

Request (12 bytes):

```plaintext
00 01   Transaction ID = 1
00 00   Protocol ID = 0
00 06   Length = 6 (Unit ID + FC + 2 + 2)
01      Unit ID = 1
03      Function = Read Holding Registers
00 6B   Starting address = 107
00 03   Quantity = 3
```

Response (15 bytes):

```plaintext
00 01   Transaction ID = 1 (echoed)
00 00   Protocol ID = 0
00 09   Length = 9 (Unit ID + FC + byte count + 6 data bytes)
01      Unit ID = 1
03      Function = 3
06      Byte count = 6
02 2B   Register 107 = 555
00 00   Register 108 = 0
00 64   Register 109 = 100
```

**Write Single Coil: set coil at address 172 ON.**

```plaintext
00 03 00 00 00 06 01 05 00 AC FF 00
```

The server echoes the request as its response.

**Write Multiple Registers: write `0x000A` and `0x0102` starting at address 1.**

```plaintext
Request:  00 04 00 00 00 0B 01 10 00 01 00 02 04 00 0A 01 02
Response: 00 04 00 00 00 06 01 10 00 01 00 02
```

The request Length is $11 = 1+1+2+2+1+4$. The response echoes the function code, starting address and quantity.

**Exception response: read 1 register at address 10000 on a device with only 100 registers.**

```plaintext
Request:  00 02 00 00 00 06 01 03 27 10 00 01
Response: 00 02 00 00 00 03 01 83 02
```

The response has function `0x83` (`0x03 | 0x80`) and exception code `0x02` (Illegal Data Address).

### Connection and Session Management

- **Server port:** servers listen on TCP **502**. Ports below 1024 need elevated privileges on Linux, so test servers often use 5020.
- **Persistent connections:** clients should keep one connection open per server and reuse it for every poll. Opening a new TCP connection per request adds handshake latency and exhausts server connection slots.
- **Multiple clients:** many devices accept only a small number of simultaneous connections (often single digits, device-specific). Extra clients are refused or reset, so check the device datasheet.
- **Pipelining:** a client may send several requests before receiving responses, matching them by Transaction ID. Many embedded servers process requests strictly one at a time, so aggressive pipelining may yield no benefit or may be rejected.
- **Stream framing:** read the 7-byte MBAP header, extract the Length, validate that $2 \le Length \le 254$, then read exactly $Length-1$ more bytes. If the header is invalid (for example Protocol ID is not 0), the stream cannot be resynchronized reliably, so close the connection and reconnect.
- **Nagle and delayed ACK:** send the MBAP header and PDU in a **single** `send()` call, and set `TCP_NODELAY`. Splitting the write can interact with Nagle's algorithm and delayed ACKs and add tens of milliseconds of latency [behavior varies by TCP stack].
- **Timeouts and stale replies:** use a response timeout sized to the device (commonly hundreds of milliseconds to a few seconds). If a response arrives after a timeout, the Transaction ID lets the client discard it, but the simplest robust policy is to close and reconnect after a timeout.
- **Keep-alive:** enabling TCP keep-alive helps detect half-open connections after a device power cycle or cable pull.

### Modbus TCP-to-RTU Gateways

A gateway converts between Modbus TCP and a serial Modbus RTU bus. It strips the MBAP header, uses the Unit ID as the RTU slave address, appends a CRC-16, and forwards the frame on RS-485. The reverse happens for the response.

```mermaid
flowchart LR
    subgraph IT[Supervisory / Edge Level]
        SCADA["SCADA / Historian<br/>Modbus TCP Client"]
        EDGE["Edge Gateway<br/>Modbus to OPC UA / MQTT"]
    end
    subgraph NET[Plant Ethernet]
        SW["Managed Switch<br/>VLAN / ACLs"]
    end
    subgraph FIELD[Field Level]
        PLC["PLC<br/>Native Modbus TCP Server"]
        GW["Modbus TCP-to-RTU Gateway"]
        M1["Power Meter<br/>RTU address 1"]
        M2["Drive<br/>RTU address 2"]
    end
    SCADA --> SW
    EDGE --> SW
    SW --> PLC
    SW --> GW
    GW -- RS-485 RTU --> M1
    GW -- RS-485 RTU --> M2
```

**Gateway behavior and pitfalls**

- The serial bus is half-duplex and carries one transaction at a time, so the gateway **serializes** requests from all TCP clients. Aggregate polling load is limited by the serial bus.
- A downstream device that does not answer produces exception `0x0B`, or a TCP-level timeout on gateways that do not generate the exception.
- Mixed baud rates, parity or termination problems on the RS-485 side appear as gateway timeouts, even though the Ethernet side is healthy.

**Serial latency estimate.** An RTU character is 11 bits (start + 8 data + parity + stop). The time to transmit an $N$-byte frame at baud rate $B$ is:

$$t_{frame}=\frac{11N}{B}$$

For a 10-register read at 9600 baud, the request is 8 bytes (address, function, 4 bytes, 2 CRC) and the response is $1+1+1+20+2=25$ bytes, so:

$$t_{serial}=\frac{11\cdot(8+25)}{9600}\approx 37.8\ \text{ms}$$

Add two inter-frame silent intervals of 3.5 characters each ($\approx 4.0$ ms each at 9600 baud), plus the device's turnaround time. The total is roughly 46 ms or more per transaction.

### Throughput and Efficiency

A read-registers request has a 12-byte ADU, and the response has $9+2N$ bytes for $N$ registers. Protocol efficiency, counting Ethernet (14 B header + 4 B FCS), IP (20 B) and TCP (20 B, no options) overhead and ignoring preamble and inter-frame gap, is:

$$\eta=\frac{2N}{14+20+20+(9+2N)+4}=\frac{2N}{67+2N}$$

- $N=1$: $\eta=2/69\approx 2.9\%$
- $N=125$: $\eta=250/317\approx 78.9\%$

**Polling cycle time.** For one client polling $M$ requests sequentially over a single connection:

$$T_{cycle}=\sum_{i=1}^{M}\left(t_{net,i}+t_{srv,i}\right)$$

Here $t_{net,i}$ is the network round trip and $t_{srv,i}$ is the server's processing time. Opening one connection per device, with polling in parallel, reduces the cycle time toward the slowest device's sequence.

**Design implications**

- Group tags into **contiguous blocks** and use one multi-register read instead of many single-register reads.
- Merge two reads when the gap between them is small, because reading a few unused registers is usually cheaper than another round trip.
- Poll fast-changing tags (such as process values) more often than slow ones (such as configuration or diagnostics).

**Determinism.** Modbus TCP is **not** deterministic. Latency depends on switch queuing, TCP retransmission timers and server load. TCP retransmission can add hundreds of milliseconds after packet loss (the Linux minimum retransmission timeout is 200 ms by default) [varies by OS and configuration]. Typical LAN round trips for lightly loaded devices are in the low-millisecond range [Unverified, device-dependent]. Use Modbus TCP for monitoring and slow supervisory control, and use deterministic fieldbuses or Time-Sensitive Networking for hard real-time loops.

### Data Type Handling

| Type | Registers | Notes |
| --- | --- | --- |
| uint16 | 1 | Raw value |
| int16 | 1 | Two's complement; `0xFFFE` = −2 |
| uint32 / int32 | 2 | Word order is device-specific |
| float32 (IEEE 754) | 2 | Word order is device-specific |
| float64 | 4 | Rare; word order is device-specific |
| Bit-packed status word | 1 | Individual bits indexed by mask |
| ASCII string | N | Usually 2 characters per register, high byte first |

Many devices store scaled integers to avoid floats, so the engineering value is derived as:

$$x_{eng}=x_{raw}\cdot k+b$$

Here $k$ is the scale factor (for example 0.1 for a temperature stored in tenths of a degree) and $b$ is the offset.

### Implementation Examples

#### Python: Minimal Test Server

This is a single-process teaching server that supports function codes 3, 6 and 16, and answers everything else with exception `0x01`. It has no locking and no security, so use it for lab work only.

```python
import socketserver
import struct

HOLDING = [0] * 100  # holding register table, addresses 0..99


def exc(fc, code):
    return bytes([fc | 0x80, code])


class Handler(socketserver.BaseRequestHandler):
    def recv_exact(self, n):
        buf = bytearray()
        while len(buf) < n:
            chunk = self.request.recv(n - len(buf))
            if not chunk:
                raise ConnectionError("client closed")
            buf.extend(chunk)
        return bytes(buf)

    def handle(self):
        while True:
            try:
                hdr = self.recv_exact(7)
                tid, pid, length, uid = struct.unpack(">HHHB", hdr)
                if pid != 0 or not 2 <= length <= 254:
                    return  # protocol violation: drop connection
                pdu = self.recv_exact(length - 1)
            except ConnectionError:
                return

            fc = pdu[0]
            if fc == 0x03:
                if len(pdu) != 5:
                    resp = exc(fc, 0x03)
                else:
                    addr, qty = struct.unpack(">HH", pdu[1:5])
                    if not 1 <= qty <= 125:
                        resp = exc(fc, 0x03)
                    elif addr + qty > len(HOLDING):
                        resp = exc(fc, 0x02)
                    else:
                        data = struct.pack(">%dH" % qty, *HOLDING[addr:addr + qty])
                        resp = bytes([fc, len(data)]) + data
            elif fc == 0x06:
                if len(pdu) != 5:
                    resp = exc(fc, 0x03)
                else:
                    addr, val = struct.unpack(">HH", pdu[1:5])
                    if addr >= len(HOLDING):
                        resp = exc(fc, 0x02)
                    else:
                        HOLDING[addr] = val
                        resp = pdu[:5]  # echo
            elif fc == 0x10:
                if len(pdu) < 6:
                    resp = exc(fc, 0x03)
                else:
                    addr, qty, bc = struct.unpack(">HHB", pdu[1:6])
                    if not (1 <= qty <= 123 and bc == 2 * qty and len(pdu) == 6 + bc):
                        resp = exc(fc, 0x03)
                    elif addr + qty > len(HOLDING):
                        resp = exc(fc, 0x02)
                    else:
                        HOLDING[addr:addr + qty] = struct.unpack(">%dH" % qty, pdu[6:6 + bc])
                        resp = pdu[:5]  # function + address + quantity
            else:
                resp = exc(fc, 0x01)

            out = struct.pack(">HHHB", tid, 0, len(resp) + 1, uid) + resp
            self.request.sendall(out)  # single send


if __name__ == "__main__":
    socketserver.ThreadingTCPServer.allow_reuse_address = True
    with socketserver.ThreadingTCPServer(("0.0.0.0", 5020), Handler) as srv:
        srv.serve_forever()
```

#### Python: Raw-Socket Client

This client depends on no third-party library, so its behavior does not change with library versions.

```python
import socket
import struct


class ModbusError(Exception):
    def __init__(self, code):
        super().__init__("Modbus exception 0x%02X" % code)
        self.code = code


class ModbusTcpClient:
    def __init__(self, host, port=502, unit_id=1, timeout=2.0):
        self.unit_id = unit_id
        self._tid = 0
        self._sock = socket.create_connection((host, port), timeout=timeout)
        self._sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)

    def close(self):
        self._sock.close()

    def _recv_exact(self, n):
        buf = bytearray()
        while len(buf) < n:
            chunk = self._sock.recv(n - len(buf))
            if not chunk:
                raise ConnectionError("server closed connection")
            buf.extend(chunk)
        return bytes(buf)

    def _transact(self, pdu):
        self._tid = (self._tid + 1) & 0xFFFF
        mbap = struct.pack(">HHHB", self._tid, 0, len(pdu) + 1, self.unit_id)
        self._sock.sendall(mbap + pdu)  # header + PDU in one send

        tid, pid, length, _uid = struct.unpack(">HHHB", self._recv_exact(7))
        if pid != 0 or tid != self._tid or not 2 <= length <= 254:
            raise ConnectionError("protocol violation, reconnect required")
        body = self._recv_exact(length - 1)
        if body[0] & 0x80:
            raise ModbusError(body[1])
        if body[0] != pdu[0]:
            raise ConnectionError("unexpected function code in response")
        return body

    def read_holding_registers(self, addr, count):
        if not 1 <= count <= 125:
            raise ValueError("count must be 1..125")
        body = self._transact(struct.pack(">BHH", 0x03, addr, count))
        if body[1] != 2 * count:
            raise ConnectionError("byte count mismatch")
        return list(struct.unpack(">%dH" % count, body[2:2 + body[1]]))

    def write_single_register(self, addr, value):
        self._transact(struct.pack(">BHH", 0x06, addr, value & 0xFFFF))

    def write_multiple_registers(self, addr, values):
        if not 1 <= len(values) <= 123:
            raise ValueError("1..123 registers")
        data = struct.pack(">%dH" % len(values), *values)
        self._transact(struct.pack(">BHHB", 0x10, addr, len(values), len(data)) + data)


def regs_to_float32(regs, word_swap=False):
    r0, r1 = regs
    if word_swap:  # CDAB devices send the low word first
        r0, r1 = r1, r0
    return struct.unpack(">f", struct.pack(">HH", r0, r1))[0]


if __name__ == "__main__":
    c = ModbusTcpClient("127.0.0.1", 5020, unit_id=1)
    c.write_multiple_registers(0, [0x42F6, 0xE666, 555])
    regs = c.read_holding_registers(0, 3)
    print("registers:", regs)
    print("float32  :", regs_to_float32(regs[:2]))
    try:
        c.read_holding_registers(10000, 1)
    except ModbusError as e:
        print("error    :", e)
    c.close()
```

**Output**

```plaintext
registers: [17142, 58982, 555]
float32  : 123.44999694824219
error    : Modbus exception 0x02
```

#### Python: pymodbus

```python
from pymodbus.client import ModbusTcpClient

client = ModbusTcpClient("192.168.1.10", port=502)
if client.connect():
    rr = client.read_holding_registers(0, count=10, slave=1)
    if not rr.isError():
        print(rr.registers)
    client.close()
```

Library APIs change between releases. In particular, the keyword used for the Unit ID (`slave` in many 3.x releases, newer releases use a different name) has been renamed, so check the documentation of your installed version.

#### C: libmodbus

```c
#include <modbus.h>
#include <stdio.h>
#include <errno.h>

int main(void) {
    modbus_t *ctx = modbus_new_tcp("192.168.1.10", 502);
    if (ctx == NULL) { fprintf(stderr, "alloc failed\n"); return 1; }
    modbus_set_slave(ctx, 1);                 /* Unit ID */
    modbus_set_response_timeout(ctx, 1, 0);   /* 1 s */

    if (modbus_connect(ctx) == -1) {
        fprintf(stderr, "connect: %s\n", modbus_strerror(errno));
        modbus_free(ctx);
        return 1;
    }

    uint16_t regs[10];
    int rc = modbus_read_registers(ctx, 0, 10, regs); /* FC 0x03 */
    if (rc == -1) {
        fprintf(stderr, "read: %s\n", modbus_strerror(errno));
    } else {
        for (int i = 0; i < rc; i++) printf("reg[%d] = %u\n", i, regs[i]);
    }

    modbus_close(ctx);
    modbus_free(ctx);
    return 0;
}
```

#### Command-Line and Analysis Tools

- `mbpoll` and `modpoll`: command-line clients for quick register reads and writes.
- Wireshark: the Modbus/TCP dissector is selected by the display filter `mbtcp`, and the function-level filter is `modbus.func_code == 3`.
- `tcpdump`: use the capture filter `tcp port 502`.

### Industry 4.0 and CPS Integration

Modbus TCP provides raw register access, so Industry 4.0 architectures typically wrap it with an **edge gateway** that supplies the missing capabilities.

| Gap in Modbus TCP | Typical Edge Gateway Solution |
| --- | --- |
| No semantics (only addresses) | Tag map with names, units, data types |
| No timestamps | Gateway timestamps each sample at read time |
| Poll-only, no subscriptions | Gateway polls, then publishes changes over OPC UA subscriptions or MQTT |
| No discovery | Static configuration or asset registry |
| No security | Network segmentation, VPN/TLS tunnel, or Modbus/TCP Security |

**Example tag map for an edge gateway**

```yaml
device: press-01
endpoint: tcp://192.168.10.21:502
unit_id: 1
poll_interval_ms: 500
tags:
  - name: hydraulic_pressure_bar
    function: holding        # FC 0x03
    address: 100             # PDU (zero-based) address
    type: float32
    word_order: CDAB
    scale: 1.0
    unit: bar
  - name: cycle_count
    function: holding
    address: 110
    type: uint32
    word_order: ABCD
  - name: door_closed
    function: discrete_input # FC 0x02
    address: 4
    type: bool
```

The gateway can then expose these tags as OPC UA nodes, publish them as MQTT topics (for example with a Sparkplug-style payload), or forward them to a historian or a digital-twin platform. Adding units, quality flags and timestamps at this boundary is what turns raw registers into usable CPS data.

### Security Considerations

The base Modbus TCP protocol was designed for trusted, isolated networks and has these properties:

- **No authentication:** any host that can reach port 502 can issue any function code, including writes.
- **No encryption:** register values and commands are visible to anyone who can capture traffic.
- **No message integrity beyond TCP:** an on-path attacker can alter or inject messages, and a spoofed or hijacked connection can send forged commands.
- **No authorization model:** there is no per-function or per-address access control in the base protocol.
- **Reconnaissance is easy:** scanning Unit IDs and using function code `0x2B/0x0E` (Read Device Identification) can fingerprint devices.
- **Denial of service:** a device with a small connection table can be locked out by a client that holds connections open.

**Mitigations**

1. **Network segmentation:** place devices in dedicated zones, and allow access only through controlled conduits, following the zone-and-conduit model of IEC 62443.
2. **Firewall allow-listing:** restrict by source IP, and where an industrial firewall supports deep packet inspection, restrict by function code (for example, permit only read functions from monitoring systems).
3. **Read-only enforcement:** use gateways or firewalls that block write function codes (5, 6, 15, 16, 22, 23) from hosts that only need telemetry.
4. **Encrypted tunnels:** use IPsec or VPN links when Modbus TCP crosses untrusted segments.
5. **Modbus/TCP Security:** the Modbus Organization's security specification wraps Modbus in TLS with mutual certificate authentication (using TCP port 802) and an optional role-based authorization extension. Field-device support is still limited [Unverified].
6. **Monitoring:** passive network monitoring (for example Zeek or Suricata with Modbus parsers) can detect unexpected clients, unusual function codes, and write bursts.
7. **Safety by design:** do not rely on Modbus writes alone for safety functions. Keep safety interlocks in dedicated safety hardware.

### Troubleshooting Guide

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Connection refused | Wrong IP or port, server not running, or connection limit reached | `telnet host 502`, device connection count |
| Timeout, no response | Firewall drop, wrong Unit ID on a strict device, gateway not forwarding | Packet capture; try Unit ID 1 and 255 |
| Exception 0x01 | Function code unsupported | Device manual's supported-function table |
| Exception 0x02 | Wrong address, off-by-one, or range exceeds map | Zero-based vs one-based convention, address + quantity |
| Exception 0x03 | Quantity exceeds limit or invalid value | Respect 125/123/2000 limits and device-specific limits |
| Exception 0x0A / 0x0B | Gateway cannot route or serial device silent | Serial wiring, baud rate, parity, slave address |
| Values off by one register | Reference vs PDU addressing | Subtract the base and 1 |
| Float values look random | Word order mismatch | Try ABCD vs CDAB against a known value |
| Intermittent stale data | Late response after timeout, no TID matching | Match Transaction IDs, reconnect after timeout |
| Slow polling | Many single-register reads, Nagle interaction | Batch reads, set `TCP_NODELAY`, single `send()` |
| Works then drops | Half-open connection after device reboot | Enable TCP keep-alive, auto-reconnect |

### Comparison with Related Industrial Protocols

| Property | Modbus TCP | EtherNet/IP | PROFINET | OPC UA |
| --- | --- | --- | --- | --- |
| Transport | TCP 502 | TCP/UDP (CIP) | Ethernet (RT/IRT classes) | TCP / UDP / pub-sub |
| Model | Registers and coils | CIP objects | GSD/GSDML device model | Information model, nodes |
| Discovery | None | CIP browse | DCP discovery | Built-in discovery |
| Real-time | No | Implicit I/O messaging (UDP) | RT and IRT | Optional via TSN / pub-sub |
| Security | None (optional TLS spec) | CIP Security option | Security classes in specification | Built-in (certificates, encryption) |
| Complexity | Very low | Medium | Medium | High |

### Design Best Practices

- **Document the register map:** keep a single authoritative table of address, type, scale, unit, word order, and access mode for every device.
- **Reuse connections:** one persistent connection per server, with automatic reconnect and exponential backoff.
- **Batch reads:** use contiguous block reads sized to the device's limit, and merge nearby blocks.
- **Tier poll rates:** assign different intervals to fast, medium and slow data.
- **Idempotent writes:** write absolute setpoints rather than relative increments, and read back critical values to verify. Be careful when retrying commands that trigger an action (for example pulse coils or counter resets).
- **Heartbeat and watchdog:** use a counter register that the client increments, so the device can detect a lost supervisor and move to a safe state.
- **Validate responses:** check Protocol ID, Transaction ID, Length bounds, byte count and function code on every response.
- **Test with a simulator** before connecting to production devices, and mind side effects of writes on live equipment.

**Conclusion**

Modbus TCP puts the long-standing Modbus register model on Ethernet with a thin 7-byte header and a 253-byte PDU. Its strengths are simplicity, universal device support and easy debugging. Its limits are the lack of real-time guarantees, semantics, timestamps and built-in security. In Industry 4.0 and CPS deployments, it works best as a field-level access protocol, kept on segmented networks and bridged through edge gateways to richer protocols such as OPC UA and MQTT.

**Related Topics**

- Modbus RTU and Modbus ASCII (serial framing, CRC-16, RS-485 physical layer)
- Modbus/TCP Security (TLS, mutual authentication, role-based authorization)
- OPC UA information modeling and pub/sub
- MQTT and Sparkplug B for edge-to-cloud telemetry
- EtherNet/IP and CIP
- PROFINET and PROFIBUS
- EtherCAT and Time-Sensitive Networking (TSN) for deterministic communication
- IEC 62443 zones, conduits and ICS network segmentation
- Industrial protocol gateways and protocol translation design
- Passive ICS network monitoring and anomaly detection for Modbus traffic
## Building a Modbus Client and Server in Software


### Overview

**Modbus** is a request/response application-layer protocol (client/server model, formerly master/slave) defined by the Modbus Organization in the *Modbus Application Protocol Specification V1.1b3*. It is transport-independent: the same **Protocol Data Unit (PDU)** is carried over serial lines (RTU, ASCII) or TCP/IP (Modbus TCP, default port 502).

Building a Modbus **client** (initiates requests) and **server** (owns the data model and answers requests) in software involves four separable concerns:

1. **Data model**: four tables of addressable items.
2. **PDU codec**: function code plus data, independent of transport.
3. **Transport framing**: MBAP header (TCP) or Address + CRC (RTU).
4. **Application logic**: polling, timeouts, retries, exception handling, and concurrency.

**Key Points**

- The PDU is at most **253 bytes**; the RTU ADU is at most **256 bytes** (1 address + 253 PDU + 2 CRC); the TCP ADU is at most **260 bytes** (7 MBAP + 253 PDU).
- Modbus multi-byte fields are **big-endian** (most significant byte first), except the RTU CRC-16, which is transmitted low byte first.
- Modbus TCP runs over a TCP byte stream, so the implementation must **reassemble frames** using the MBAP length field.
- Protocol addresses are **0-based** on the wire, while documentation often uses 1-based reference numbers (for example `40001`). Off-by-one errors are the most common integration bug.

### Data Model

| Table | Access | Element Size | Read Function Codes | Write Function Codes | Documentation Range (convention) |
| --- | --- | --- | --- | --- | --- |
| Coils | Read/Write | 1 bit | `0x01` | `0x05`, `0x0F` | 00001–09999 |
| Discrete Inputs | Read-only | 1 bit | `0x02` | none | 10001–19999 |
| Input Registers | Read-only | 16 bits | `0x04` | none | 30001–39999 |
| Holding Registers | Read/Write | 16 bits | `0x03` | `0x06`, `0x10`, `0x16`, `0x17` | 40001–49999 |

The convention ranges are a documentation aid only. The wire address for holding register `40001` is `0x0000`.

**Register encoding of larger types** is not defined by Modbus. Common choices:

| Type | Registers | Notes |
| --- | --- | --- |
| INT16 / UINT16 | 1 | Native |
| INT32 / UINT32 | 2 | Word order varies by device (high word first is "big-endian", low word first is "word-swapped") |
| FLOAT32 (IEEE 754) | 2 | Byte and word order must be taken from the device manual |
| FLOAT64 | 4 | As above |
| ASCII string | N/2 | Two characters per register, high byte first |

### Architecture

```mermaid
flowchart TB
    subgraph Client
        CA[Application: polling, scaling, alarms]
        CP[PDU builder / parser]
        CT[Transport: TCP socket or serial port]
        CA --> CP --> CT
    end
    subgraph Server
        ST[Transport: listener or serial port]
        SP[PDU dispatcher: function code handlers]
        SD[Data model: coils, discrete inputs, input regs, holding regs]
        ST --> SP --> SD
    end
    CT <--> ST
```

A layered design lets the same PDU code serve TCP and RTU by swapping only the framing layer.

### Protocol Data Unit and Function Codes

#### Common Function Codes

| Code | Name | Request PDU | Response PDU |
| --- | --- | --- | --- |
| `0x01` | Read Coils | FC, start addr (2), quantity (2) | FC, byte count, coil bytes |
| `0x02` | Read Discrete Inputs | FC, start addr (2), quantity (2) | FC, byte count, input bytes |
| `0x03` | Read Holding Registers | FC, start addr (2), quantity (2) | FC, byte count, register bytes |
| `0x04` | Read Input Registers | FC, start addr (2), quantity (2) | FC, byte count, register bytes |
| `0x05` | Write Single Coil | FC, addr (2), value (2: `0xFF00` = ON, `0x0000` = OFF) | Echo of request |
| `0x06` | Write Single Register | FC, addr (2), value (2) | Echo of request |
| `0x0F` | Write Multiple Coils | FC, start (2), qty (2), byte count, values | FC, start (2), qty (2) |
| `0x10` | Write Multiple Registers | FC, start (2), qty (2), byte count, values | FC, start (2), qty (2) |
| `0x16` | Mask Write Register | FC, addr (2), AND mask (2), OR mask (2) | Echo of request |
| `0x17` | Read/Write Multiple Registers | FC, read start/qty, write start/qty, byte count, values | FC, byte count, read values |
| `0x2B/0x0E` | Read Device Identification | FC, MEI type, read code, object ID | Device identity objects |

#### Quantity Limits

| Function | Maximum quantity per request |
| --- | --- |
| Read Coils / Discrete Inputs | 2000 bits |
| Read Holding / Input Registers | 125 registers |
| Write Multiple Coils | 1968 bits |
| Write Multiple Registers | 123 registers |
| Read/Write Multiple (read part / write part) | 125 / 121 registers |

Bit-packing rule: coil 0 of the response is the **least significant bit of the first data byte**; unused high bits in the last byte are zero.

Register-response size check:

$$N_{bytes} = 2 \cdot Q, \qquad L_{PDU} = 2 + 2Q \le 253 \;\Rightarrow\; Q \le 125$$

Bit-response size check:

$$N_{bytes} = \left\lceil \frac{Q}{8} \right\rceil$$

**Example:** Reading 10 coils returns $\lceil 10/8 \rceil = 2$ data bytes.

#### Exception Responses

If a request cannot be executed, the server returns the function code with the high bit set (FC + `0x80`) followed by one exception code:

| Code | Name | Typical Cause |
| --- | --- | --- |
| `0x01` | Illegal Function | Function code unsupported |
| `0x02` | Illegal Data Address | Any address in the range does not exist |
| `0x03` | Illegal Data Value | Quantity out of range, inconsistent byte count |
| `0x04` | Server Device Failure | Unrecoverable error while executing |
| `0x05` | Acknowledge | Long-running operation accepted |
| `0x06` | Server Device Busy | Retry later |
| `0x0A` | Gateway Path Unavailable | Gateway cannot route |
| `0x0B` | Gateway Target Failed to Respond | No response from the target behind the gateway |

**Example:** Request `03 00 6B 00 03` (read 3 holding registers at address 107) is answered by `03 06 02 2B 00 00 00 64` (values 555, 0, 100). An out-of-range request would yield `83 02`.

### Transport Framing

#### Modbus TCP (MBAP Header)

| Field | Size | Description |
| --- | --- | --- |
| Transaction Identifier | 2 bytes | Chosen by the client and echoed by the server; matches responses to requests |
| Protocol Identifier | 2 bytes | Always `0x0000` |
| Length | 2 bytes | Number of following bytes (Unit ID + PDU) |
| Unit Identifier | 1 byte | Slave address for gateways to serial lines; typically `0xFF` or `0x00` for direct TCP devices |
| PDU | 1–253 bytes | Function code and data |

Example ADU for "read 3 holding registers at 107, unit 1, transaction 1":

```text
00 01 | 00 00 | 00 06 | 01 | 03 00 6B 00 03
 TID    PID     LEN    UID   PDU
```

$$Length = 1 + L_{PDU}$$

Because TCP is a stream, the receiver first reads 7 header bytes, then reads exactly `Length - 1` further bytes.

#### Modbus RTU (Serial)

| Field | Size | Description |
| --- | --- | --- |
| Address | 1 byte | 1–247 for slaves, 0 for broadcast (no response), 248–255 reserved |
| PDU | 1–253 bytes | Function code and data |
| CRC-16 | 2 bytes | CRC-16/MODBUS, low byte transmitted first |

- **Frame delimiting** uses silence: at least **3.5 character times** between frames, and no gap larger than **1.5 character times** inside a frame. At baud rates above 19200 bit/s, fixed values of 1.75 ms (inter-frame) and 0.75 ms (inter-character) are recommended.
- Character time for 8E1 or 8N2 framing is 11 bits:

$$t_{char} = \frac{11}{f_{baud}}, \qquad t_{3.5} = 3.5 \cdot t_{char}$$

**Example:** At 9600 baud, $t_{char} = 1.146$ ms, so $t_{3.5} \approx 4.01$ ms.

- **CRC-16/MODBUS**: polynomial `0xA001` (reflected form of `0x8005`), initial value `0xFFFF`, no final XOR.

```python
def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc  # append as crc & 0xFF, then crc >> 8

# Known check: crc16_modbus(bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x0A])) == 0xCDC5
# wire order: C5 CD
```

Modbus ASCII uses `:` start, hex-ASCII payload, LRC checksum, and CR LF terminator. It is rarely used in new designs.

### Software Design

#### Layered Codec (Transport-Independent)

```python
import struct

class ModbusException(Exception):
    def __init__(self, function, code):
        super().__init__(f"FC 0x{function:02X} exception 0x{code:02X}")
        self.function, self.code = function, code

# ---------- Request builders (PDU only) ----------
def req_read_registers(fc, addr, qty):
    if fc not in (0x03, 0x04) or not (1 <= qty <= 125):
        raise ValueError("invalid read request")
    return struct.pack(">BHH", fc, addr, qty)

def req_write_single_register(addr, value):
    return struct.pack(">BHH", 0x06, addr, value & 0xFFFF)

def req_write_multiple_registers(addr, values):
    if not (1 <= len(values) <= 123):
        raise ValueError("invalid quantity")
    return struct.pack(">BHHB", 0x10, addr, len(values), 2 * len(values)) + \
           struct.pack(f">{len(values)}H", *values)

# ---------- Response parser ----------
def parse_read_registers_response(pdu, expected_fc, qty):
    fc = pdu[0]
    if fc == expected_fc | 0x80:
        raise ModbusException(expected_fc, pdu[1])
    if fc != expected_fc:
        raise ValueError("unexpected function code")
    byte_count = pdu[1]
    if byte_count != 2 * qty or len(pdu) != 2 + byte_count:
        raise ValueError("malformed response length")
    return list(struct.unpack(f">{qty}H", pdu[2:]))
```

#### TCP Client (Framing and Transaction Matching)

```python
import socket, struct, threading

class ModbusTcpClient:
    def __init__(self, host, port=502, unit=1, timeout=1.0):
        self.unit, self._tid, self._lock = unit, 0, threading.Lock()
        self.sock = socket.create_connection((host, port), timeout=timeout)
        self.sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
        self.sock.settimeout(timeout)

    def _recv_exact(self, n):
        buf = b""
        while len(buf) < n:
            chunk = self.sock.recv(n - len(buf))
            if not chunk:
                raise ConnectionError("connection closed by peer")
            buf += chunk
        return buf

    def transact(self, pdu: bytes) -> bytes:
        with self._lock:                       # one outstanding request per connection
            self._tid = (self._tid + 1) & 0xFFFF
            adu = struct.pack(">HHHB", self._tid, 0, len(pdu) + 1, self.unit) + pdu
            self.sock.sendall(adu)
            tid, pid, length, uid = struct.unpack(">HHHB", self._recv_exact(7))
            if pid != 0 or tid != self._tid or not (2 <= length <= 254):
                raise ValueError("invalid or mismatched MBAP header")
            return self._recv_exact(length - 1)

    def read_holding(self, addr, qty):
        pdu = self.transact(req_read_registers(0x03, addr, qty))
        return parse_read_registers_response(pdu, 0x03, qty)
```

#### Threaded TCP Server with a Data Model

```python
import socketserver, struct, threading

class DataModel:
    def __init__(self, n_coils=1000, n_regs=1000):
        self.lock = threading.RLock()
        self.coils = [False] * n_coils
        self.discrete = [False] * n_coils
        self.holding = [0] * n_regs
        self.inputs = [0] * n_regs

def handle_pdu(model: DataModel, pdu: bytes) -> bytes:
    fc = pdu[0]
    def exc(code): return bytes([fc | 0x80, code])
    try:
        if fc in (0x03, 0x04):
            if len(pdu) != 5: return exc(0x03)
            addr, qty = struct.unpack(">HH", pdu[1:5])
            table = model.holding if fc == 0x03 else model.inputs
            if not (1 <= qty <= 125): return exc(0x03)
            if addr + qty > len(table): return exc(0x02)
            with model.lock:
                vals = table[addr:addr + qty]
            return struct.pack(f">BB{qty}H", fc, 2 * qty, *vals)
        if fc == 0x06:
            if len(pdu) != 5: return exc(0x03)
            addr, val = struct.unpack(">HH", pdu[1:5])
            if addr >= len(model.holding): return exc(0x02)
            with model.lock:
                model.holding[addr] = val
            return pdu                                  # echo
        if fc == 0x10:
            if len(pdu) < 6: return exc(0x03)
            addr, qty, bc = struct.unpack(">HHB", pdu[1:6])
            if not (1 <= qty <= 123) or bc != 2 * qty or len(pdu) != 6 + bc:
                return exc(0x03)
            if addr + qty > len(model.holding): return exc(0x02)
            vals = struct.unpack(f">{qty}H", pdu[6:])
            with model.lock:                            # atomic multi-register write
                model.holding[addr:addr + qty] = vals
            return struct.pack(">BHH", fc, addr, qty)
        return exc(0x01)                                # unsupported function
    except Exception:
        return exc(0x04)

class Handler(socketserver.BaseRequestHandler):
    def _recv_exact(self, n):
        buf = b""
        while len(buf) < n:
            chunk = self.request.recv(n - len(buf))
            if not chunk: raise ConnectionError
            buf += chunk
        return buf

    def handle(self):
        model = self.server.model
        try:
            while True:
                tid, pid, length, uid = struct.unpack(">HHHB", self._recv_exact(7))
                if pid != 0 or not (2 <= length <= 254):
                    return                              # protocol violation: drop the connection
                pdu = self._recv_exact(length - 1)
                resp = handle_pdu(model, pdu)
                self.request.sendall(struct.pack(">HHHB", tid, 0, len(resp) + 1, uid) + resp)
        except (ConnectionError, OSError):
            pass

class Server(socketserver.ThreadingTCPServer):
    allow_reuse_address = True
    daemon_threads = True

# srv = Server(("0.0.0.0", 5020), Handler); srv.model = DataModel(); srv.serve_forever()
# (port 502 requires elevated privileges on most operating systems; use 5020 for development)
```

#### Server Request Processing Flow

```mermaid
flowchart TD
    A[Receive bytes] --> B{Complete frame? MBAP length or RTU silence}
    B -- No --> A
    B -- Yes --> C{CRC / protocol id valid?}
    C -- No --> D[Discard silently RTU, or close TCP connection]
    C -- Yes --> E{Address / unit id matches?}
    E -- No --> D
    E -- Yes --> F{Function supported?}
    F -- No --> G[Exception 0x01]
    F -- Yes --> H{Quantity valid?}
    H -- No --> I[Exception 0x03]
    H -- Yes --> J{Address range valid?}
    J -- No --> K[Exception 0x02]
    J -- Yes --> L[Execute on data model, lock held]
    L --> M{Success?}
    M -- No --> N[Exception 0x04]
    M -- Yes --> O[Send normal response, none if broadcast]
```

**Validation order** matters for interoperability: function code (0x01), then quantity and byte count (0x03), then address range (0x02), then execution (0x04).

### Client Behavior

#### Timeouts, Retries, and Transaction Handling

- **Response timeout**: choose from the worst-case server processing time plus network delay. For RTU, include the request transmission time and the 3.5-character gaps:

$$T_{RTU\,txn} \approx \frac{11\,(L_{req} + L_{resp})}{f_{baud}} + 2 \cdot t_{3.5} + T_{server}$$

**Example:** Reading 10 holding registers at 9600 baud: request = 8 bytes, response = 25 bytes. $\dfrac{11 \times 33}{9600} \approx 37.8$ ms, plus about 8 ms of gaps, plus server time (say 10 ms) gives roughly 56 ms per transaction. Polling 20 devices sequentially therefore needs roughly 1.1 s per scan.

- **Retries**: retry read requests a small number of times (for example 2–3). Retry writes with care: a repeated `0x06`/`0x10` write is idempotent, but a write that triggers an action (for example a command coil pulse) may not be.
- **Serial line**: exactly one request may be outstanding on an RTU bus; wait for the response or timeout before sending the next.
- **TCP pipelining**: the transaction identifier permits several outstanding requests, but many devices process only one at a time. Use a single outstanding request per connection unless the device is documented to support more, and match responses by transaction ID.
- **Stale responses**: after a timeout on TCP, a late response may arrive later. Match on the transaction ID and discard mismatches, or close and reopen the connection.
- **Connection management**: use TCP keep-alive or periodic requests to detect dead peers, reconnect with exponential backoff, and respect device connection limits (often 3–16 simultaneous clients).

#### Polling Optimization

Merge adjacent or nearly adjacent addresses into one block read, since per-request overhead dominates small reads:

$$\text{efficiency} = \frac{2Q}{L_{PDU} + \text{framing overhead}}$$

- Group registers by update rate (fast, medium, slow polling lists).
- Read holding and input registers in blocks up to 125 registers, but avoid spanning **address gaps** that the device rejects with exception `0x02`.
- Prefer `0x17` (read/write multiple) when a write and a read must be applied and sampled together.

**Example scaling and decoding a FLOAT32 across two registers:**

```python
import struct
def regs_to_float32(hi, lo, word_swap=False):
    words = (lo, hi) if word_swap else (hi, lo)
    return struct.unpack(">f", struct.pack(">HH", *words))[0]

# regs [0x41C8, 0x0000] -> 25.0 (high word first)
```

### Server Design Considerations

- **Concurrency and atomicity**: guard the data model with a lock so a multi-register write (`0x10`) is seen atomically by concurrent readers. Values that span two registers (FLOAT32, UINT32) can otherwise be read half-updated ("torn reads").
- **Process integration**: the data model is usually a mirror of process variables, updated by the control application, with writes from clients delivered through validated callbacks. Never let a client write directly into safety-critical state.
- **Write protection**: enforce per-address permissions and range limits, and return `0x02` or `0x03` for disallowed writes.
- **Connection limits**: cap simultaneous connections and idle time, and close misbehaving peers to prevent resource exhaustion.
- **Unit ID handling**: a direct TCP server typically ignores the unit ID or accepts `0xFF`/`0x00`. A gateway routes by unit ID to serial slaves.
- **Serial server**: an RTU server must answer only when its address matches, stay silent on CRC errors, and never respond to broadcast (address 0).
- **Determinism**: keep handler execution short. Long operations should return exception `0x06` (busy) or be handled asynchronously.

### Asynchronous and Embedded Implementation

| Approach | Description | Suitable For |
| --- | --- | --- |
| Blocking, thread per connection | Simplest; one thread per client | PC/edge gateways with few clients |
| Event-driven (`select`/`epoll`, `asyncio`) | Single thread multiplexes sockets | Many connections, low overhead |
| Non-blocking state machine | Explicit states for framing and dispatch, no dynamic allocation | Microcontrollers and RTOS targets |
| Interrupt/DMA-based RTU | UART idle-line interrupt or hardware timer detects the 3.5-character silence | Embedded serial servers |

A minimal RTU receive state machine:

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Reception: first character received
    Reception --> Reception: character received, gap under 1.5 t_char
    Reception --> FrameComplete: silence of 3.5 t_char
    Reception --> Idle: gap between 1.5 and 3.5 t_char, discard as corrupt
    FrameComplete --> Processing: CRC and address valid
    FrameComplete --> Idle: CRC or address invalid, discard
    Processing --> Transmit: build response
    Transmit --> Idle: transmission done, after t_3.5
```

On embedded targets, use a static buffer of 256 bytes, verify buffer bounds before every write, and enable RS-485 driver direction control (DE/RE) with a turnaround delay so the transceiver releases the bus after the last stop bit is sent.

### Using Existing Libraries

| Library | Language | Notes |
| --- | --- | --- |
| pymodbus | Python | Client and server, RTU/TCP/ASCII, sync and asyncio APIs |
| libmodbus | C | Widely used RTU and TCP client/server |
| modbus-serial, jsmodbus | Node.js | Client and server implementations |
| NModbus | C# / .NET | Client and server |
| j2mod, jamod | Java | Client and server |
| Modbus PLC/RTU simulators | Various | Useful as test servers and clients |

**Example using pymodbus** (API details differ between major versions, so check the installed version's documentation):

```python
from pymodbus.client import ModbusTcpClient

client = ModbusTcpClient("192.168.10.20", port=502)
client.connect()
rr = client.read_holding_registers(address=0, count=10, slave=1)   # parameter name varies by version (slave/unit/device_id)
if rr.isError():
    print("Modbus error:", rr)
else:
    print(rr.registers)
client.write_register(address=5, value=1234, slave=1)
client.close()
```

[Unverified: the unit-identifier keyword argument name and import paths have changed across pymodbus releases.]

### Testing and Validation

1. **Unit tests for the codec**: use fixed vectors from the specification, such as the request `03 00 6B 00 03` and its CRC.
2. **Boundary tests**: quantity 0, 1, maximum, and maximum + 1; address at the last valid element; address wrapping past `0xFFFF`.
3. **Malformed input tests**: wrong byte count, truncated frames, wrong protocol ID, oversize length field. The server must not crash, hang, or read past buffers.
4. **Fragmentation tests**: send one frame split into many TCP segments and several frames in one segment.
5. **Interoperability tests**: run the client against commercial devices or simulators, and the server against a reference client such as `mbpoll` or a SCADA package.
6. **Fault injection**: drop, delay, and duplicate frames, and inject CRC errors.
7. **Soak and load tests**: many clients, long duration, reconnect storms.

```bash
# Command-line checks with mbpoll (read 5 holding registers from address 1, unit 1)
mbpoll -m tcp -a 1 -r 1 -c 5 -t 4 192.168.10.20
# Wireshark filter
#   mbtcp                      # Modbus TCP frames
#   mbtcp.trans_id == 7        # one transaction
#   modbus.exception_code      # exception responses
```

### Security Considerations

Modbus has **no built-in authentication, authorization, or encryption**. Any host that reaches port 502 can read or write the data model.

| Measure | Purpose |
| --- | --- |
| Network segmentation (IEC 62443 zones and conduits) | Restrict which hosts can reach Modbus devices |
| Firewall allow-lists on port 502 | Permit only known clients |
| **Modbus/TCP Security** (TLS, default port 802, mutual authentication with X.509 certificates, role extension) | Adds confidentiality, integrity, and authorization |
| VPN or industrial secure gateway | Protects legacy devices that cannot run TLS |
| Function-code filtering in a deep-packet-inspection firewall | Block write and diagnostic functions from untrusted zones |
| Input validation, connection caps, and logging in the server | Reduce denial-of-service and audit risk |

### Diagnostics and Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Exception `0x02` | Address off by one, wrong table, or unmapped range | Verify 0-based versus 1-based addressing and device register map |
| Exception `0x03` | Quantity above limit or wrong byte count | Check quantity limits and request encoding |
| Exception `0x01` | Function unsupported by the device | Use another function code (for example `0x10` instead of `0x17`) |
| Timeouts on TCP | Wrong IP/port, firewall, device connection limit reached | Test with `nc`/Wireshark; close idle connections |
| Timeouts on RTU | Wrong slave address, baud rate, parity, or A/B polarity swapped | Check serial settings and wiring |
| CRC errors | Noise, missing termination or biasing, baud mismatch | Add 120 Ω termination at both ends, verify shield and grounding |
| Wrong numeric values | Word or byte order, scaling, or signedness mismatch | Compare with a known value; adjust word swap and type |
| Intermittent stale data | Response mismatch on TCP after a timeout | Verify transaction ID matching; flush or reconnect |
| Half-updated 32-bit values | Non-atomic access | Read both registers in one request; lock on the server side |
| Server stops responding under load | Blocking handler, thread exhaustion | Add timeouts, connection caps, and asynchronous I/O |

### Best Practices

**Key Points**

- Separate the PDU codec from the framing layer, so the same code serves TCP and RTU and can be unit-tested without I/O.
- Always use `recv_exact`-style reads on TCP and validate the MBAP length field (2–254) before allocating or reading.
- Match responses by transaction ID (TCP) and by address plus function (RTU); allow one outstanding request on a serial bus.
- Validate every field on the server in the specified order and return standard exceptions instead of closing the connection when a request is merely invalid.
- Guard shared data with locks so multi-register writes and 32-bit values remain consistent.
- Document the register map explicitly (address base, type, word order, scaling, units, access), because Modbus itself carries no metadata.
- Use block reads, tiered polling rates, and sensible timeouts and retries to keep bus utilization predictable.
- Apply network segmentation and, where possible, Modbus/TCP Security; do not expose port 502 to untrusted networks.
- Timing values, limits, and device behaviors differ between vendors; verify against the device manual and the Modbus specification, and test on the real installation.

**Conclusion**

A Modbus client and server can be built compactly from a few well-defined parts: a data model of four tables, a transport-independent PDU codec, a framing layer (MBAP for TCP, address plus CRC-16 with silence delimiting for RTU), and application logic for polling, timeouts, and concurrency. Correct behavior depends on careful handling of stream reassembly, 0-based addressing, quantity limits, exception ordering, and atomic data access. Because Modbus lacks built-in security, robust deployments add validation, network segmentation, and secure transports around an otherwise simple protocol.

**Related Topics**

- Modbus RTU framing, CRC computation, and RS-485 physical layer design
- Modbus TCP gateways and unit-ID routing to serial slaves
- Modbus/TCP Security (TLS) and certificate management
- Register map design, data typing, and endianness conventions
- Asynchronous I/O architectures for protocol servers (asyncio, epoll, RTOS)
- Modbus simulators, test benches, and conformance testing
- Polling scheduler design and bus utilization analysis
- Function code 0x2B/0x0E device identification and diagnostics functions (0x08)
- Integrating Modbus with OPC UA and MQTT gateways
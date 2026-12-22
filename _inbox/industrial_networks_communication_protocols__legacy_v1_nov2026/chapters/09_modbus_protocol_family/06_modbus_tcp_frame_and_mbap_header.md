## Modbus TCP Frame and MBAP Header

### Overview

Modbus TCP carries the standard Modbus **Protocol Data Unit (PDU)**, a function code plus function data, inside a TCP byte stream. Each message is prefixed with a 7-byte **MBAP header (Modbus Application Protocol header)**. The header plus the PDU form the Modbus TCP **Application Data Unit (ADU)**. Because TCP provides ordered, checked delivery, Modbus TCP drops the serial-line address-plus-CRC wrapper and replaces it with the MBAP header, which adds a transaction identifier, a protocol identifier, an explicit length, and a unit identifier. Servers listen on **TCP port 502** by default.

**Key Points**

- ADU layout: `Transaction ID (2) | Protocol ID (2) | Length (2) | Unit ID (1) | PDU (1–253)`.
- All MBAP fields are **big-endian**.
- The **Length** field counts the bytes that follow it: the Unit ID plus the PDU. Its maximum is 254, so the maximum ADU is 260 bytes.
- **No CRC or LRC** is used, since integrity is provided by TCP and the underlying link layer. There are also **no silent-interval timing rules**, because the explicit Length field delimits messages.
- The **Transaction ID** lets a client match responses to requests and keep several requests outstanding at once (pipelining).
- The **Unit ID** identifies a downstream device when a TCP-to-serial gateway is used, and is often ignored by native TCP devices.
- TCP is a byte stream, not a message stream, so receivers must reassemble frames using the Length field.

---

### ADU Structure

| Offset (bytes) | Field | Size | Value / Meaning |
| --- | --- | --- | --- |
| 0–1 | Transaction Identifier | 2 | Chosen by the client, copied unchanged by the server into the response |
| 2–3 | Protocol Identifier | 2 | `0x0000` for the Modbus protocol |
| 4–5 | Length | 2 | Number of following bytes (Unit ID + PDU) |
| 6 | Unit Identifier | 1 | Target device on the far side of a gateway, or a fixed value for native devices |
| 7 | Function Code | 1 | First byte of the PDU |
| 8 … | Function Data | 0–252 | Function-dependent parameters or results |

Size relationships:

$$\text{Length} = 1_{\text{Unit ID}} + |\text{PDU}|, \qquad \text{ADU size} = 6 + \text{Length} = 7 + |\text{PDU}|$$

The maximum PDU is 253 bytes (a limit inherited from the 256-byte RS-485 ADU), hence:

$$\text{Length}_{\max} = 1 + 253 = 254, \qquad \text{ADU}_{\max} = 7 + 253 = 260$$

The smallest legal message has a one-byte function code and no data. Its Length is 2 and its ADU is 8 bytes, although most requests and every exception response carry at least one data byte.

#### Frame Layout Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>(svg_diagram) Modbus TCP ADU and MBAP Header Layout</title>
<rect x="0" y="0" width="800" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">(svg_diagram) Modbus TCP ADU and MBAP Header Layout</text>
<text x="20" y="62" fill="#111111" font-weight="bold">Byte offset</text>
<text x="115" y="62" text-anchor="middle" fill="#444444">0-1</text>
<text x="235" y="62" text-anchor="middle" fill="#444444">2-3</text>
<text x="355" y="62" text-anchor="middle" fill="#444444">4-5</text>
<text x="445" y="62" text-anchor="middle" fill="#444444">6</text>
<text x="520" y="62" text-anchor="middle" fill="#444444">7</text>
<text x="680" y="62" text-anchor="middle" fill="#444444">8 ...</text>
<rect x="55" y="72" width="120" height="70" fill="#dbeafe" stroke="#1d4ed8" />
<text x="115" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Transaction ID</text>
<text x="115" y="118" text-anchor="middle" fill="#111111">2 bytes</text>
<rect x="175" y="72" width="120" height="70" fill="#dbeafe" stroke="#1d4ed8" />
<text x="235" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Protocol ID</text>
<text x="235" y="118" text-anchor="middle" fill="#111111">2 bytes (0x0000)</text>
<rect x="295" y="72" width="120" height="70" fill="#dbeafe" stroke="#1d4ed8" />
<text x="355" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Length</text>
<text x="355" y="118" text-anchor="middle" fill="#111111">2 bytes</text>
<rect x="415" y="72" width="60" height="70" fill="#dbeafe" stroke="#1d4ed8" />
<text x="445" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Unit ID</text>
<text x="445" y="118" text-anchor="middle" fill="#111111">1 byte</text>
<rect x="475" y="72" width="90" height="70" fill="#dcfce7" stroke="#15803d" />
<text x="520" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Function</text>
<text x="520" y="118" text-anchor="middle" fill="#111111">1 byte</text>
<rect x="565" y="72" width="215" height="70" fill="#fef9c3" stroke="#a16207" />
<text x="672" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Function data</text>
<text x="672" y="118" text-anchor="middle" fill="#111111">0 to 252 bytes</text>
<line x1="55" y1="162" x2="475" y2="162" stroke="#1d4ed8" stroke-width="2" />
<line x1="55" y1="156" x2="55" y2="168" stroke="#1d4ed8" stroke-width="2" />
<line x1="475" y1="156" x2="475" y2="168" stroke="#1d4ed8" stroke-width="2" />
<text x="265" y="184" text-anchor="middle" fill="#111111">MBAP header: 7 bytes</text>
<line x1="475" y1="162" x2="780" y2="162" stroke="#15803d" stroke-width="2" />
<line x1="780" y1="156" x2="780" y2="168" stroke="#15803d" stroke-width="2" />
<text x="627" y="184" text-anchor="middle" fill="#111111">PDU: 1 to 253 bytes</text>
<line x1="415" y1="202" x2="780" y2="202" stroke="#b91c1c" stroke-width="2" />
<line x1="415" y1="196" x2="415" y2="208" stroke="#b91c1c" stroke-width="2" />
<line x1="780" y1="196" x2="780" y2="208" stroke="#b91c1c" stroke-width="2" />
<text x="597" y="226" text-anchor="middle" fill="#111111">Counted by the Length field: Unit ID + PDU (2 to 254)</text>
<rect x="20" y="248" width="760" height="66" fill="#f3f4f6" stroke="#6b7280" />
<text x="400" y="272" text-anchor="middle" font-weight="bold" fill="#111111">Example request (12 bytes)</text>
<text x="400" y="296" text-anchor="middle" font-family="monospace" fill="#111111">00 01 00 00 00 06 11 03 00 6B 00 03</text>
</svg>

---

### MBAP Header Fields in Detail

#### Transaction Identifier (2 bytes)

- Chosen by the **client** for each request. The server copies it unchanged into the matching response.
- Its purpose is **request/response pairing**. A client with several outstanding requests on one connection uses it to identify which response answers which request.
- The specification does not mandate a numbering scheme. Common client practice is an incrementing counter that wraps at 65535, or a fixed value of zero when only one request is ever outstanding [Inference: widespread implementation practice, not a specification requirement].
- A client should not reuse an identifier while a request with the same identifier is still outstanding.

#### Protocol Identifier (2 bytes)

- **0x0000** identifies the Modbus protocol. Other values are reserved for future extensions.
- Receivers should reject frames with a non-zero value, since they cannot be parsed according to the Modbus rules. Common practice is to drop the frame or close the connection [Inference: the exact reaction varies by implementation].

#### Length (2 bytes)

- Counts the **bytes that follow the Length field**: the Unit ID (1 byte) plus the PDU.
- It is what lets the receiver find message boundaries in the TCP byte stream.
- Valid values range from 2 to 254. A value outside this range, or one inconsistent with the function code (for example a byte count that does not match), indicates a malformed frame.

#### Unit Identifier (1 byte)

The Unit ID plays the role of the **serial slave address** in a TCP context:

| Scenario | Use of Unit ID |
| --- | --- |
| TCP-to-serial gateway | Selects the downstream serial server. A gateway typically maps Unit ID $n$ to serial address $n$ |
| Native Modbus TCP device | Often **ignored**. The device is already addressed by IP address and port |
| Native device that checks it | Must match a configured value, commonly `0xFF` (the value recommended when the field is not significant), `0x00`, or `0x01` [Inference: the required value is device-specific, so consult the manual] |
| Multiple logical devices behind one IP address | May select the logical device (virtual units) |

Addresses 1–247 are normal serial server addresses. The serial broadcast address 0 has no standard meaning on TCP, and behavior varies by device.

---

### Comparison with Modbus RTU Framing

| Aspect | Modbus RTU | Modbus TCP |
| --- | --- | --- |
| Frame envelope | Address (1) + PDU + CRC (2) | MBAP (7) + PDU |
| Maximum ADU | 256 bytes | 260 bytes |
| Error check | CRC-16 in the frame | None in the frame (TCP checksum and link-layer FCS) |
| Frame delimiting | Silent intervals (3.5 character times) | Explicit Length field |
| Request matching | One request at a time on the bus | Transaction ID, several requests may be outstanding |
| Device addressing | Address byte on a shared bus | IP address and port, plus Unit ID for gateways |
| Concurrency | Single master | Multiple client connections per server |
| Timing sensitivity | High | Low (TCP handles timing) |

---

### TCP Stream Framing and Reassembly

TCP delivers a **byte stream** with no message boundaries. One `recv()` call may return a partial frame, exactly one frame, or several frames glued together. A correct receiver therefore:

1. Accumulates bytes in a buffer.
2. Waits until at least 7 bytes (the MBAP header) are available.
3. Validates the header: Protocol ID is 0, and Length is in the range 2 to 254.
4. Computes the total frame size as $6 + \text{Length}$ and waits until that many bytes are buffered.
5. Extracts the complete frame, removes it from the buffer, and repeats from step 2.

If validation fails, the stream cannot be trusted to be in sync, because there is no resynchronization marker as in Modbus ASCII. The usual response is to **close the TCP connection** so that the peer reconnects with a clean stream [Inference: common practice].

```mermaid
flowchart TD
    A["Bytes arrive from TCP"] --> B["Append to receive buffer"]
    B --> C{"Buffer holds 7 or more bytes?"}
    C -->|No| A
    C -->|Yes| D["Read MBAP header"]
    D --> E{"Protocol ID = 0 and<br/>Length between 2 and 254?"}
    E -->|No| F["Invalid header:<br/>discard and close connection"]
    E -->|Yes| G{"Buffer holds 6 + Length bytes?"}
    G -->|No| A
    G -->|Yes| H["Extract ADU, remove from buffer"]
    H --> I["Deliver Transaction ID, Unit ID, PDU"]
    I --> C
```

---

### Transactions, Pipelining, and Connections

#### Request/Response Model

1. The client opens a TCP connection to the server's port 502.
2. The client sends a request ADU with a Transaction ID.
3. The server processes the request and returns a response ADU with the **same Transaction ID** and Unit ID.
4. The response PDU either repeats the request's function code (success) or carries the function code plus 0x80 followed by an exception code (error).

#### Pipelining

A client may send several requests without waiting for earlier responses, using distinct Transaction IDs. Practical considerations:

- Many simple devices support only **one outstanding request per connection**, or only a small number. Always check the device limits [Inference: device-specific].
- Servers typically answer in the order received, but a robust client should match by Transaction ID and not assume ordering.
- Gateways must serialize requests onto the serial side (a serial bus carries one request at a time), so deep pipelining does not speed up access to serial devices behind a gateway.

#### Connection Management

- Servers limit the number of simultaneous client connections, and the maximum varies widely between devices (some allow only a few). Exceeding it can cause connection refusals or the oldest connection to be dropped [Inference: behavior is product-specific].
- Long-lived connections avoid repeated TCP handshake costs and are the common practice for cyclic polling.
- A client should detect dead connections (response timeouts, TCP keep-alive) and reconnect.
- Clients should use a **response timeout** appropriate to the device, and on timeout close and reopen the connection rather than reuse a stream in an unknown state.

---

### Gateways and the Unit Identifier

A Modbus TCP-to-serial gateway forwards a TCP request to a serial server and returns the serial reply as a TCP response.

```mermaid
sequenceDiagram
    participant C as TCP client
    participant G as Gateway
    participant S as Serial server (address 5)
    C->>G: MBAP(tid=7, unit=5) + PDU
    Note over G: Remember tid=7, build RTU frame:<br/>address 5 + PDU + CRC-16
    G->>S: RTU request
    S-->>G: RTU response (CRC checked)
    Note over G: Drop address and CRC,<br/>wrap PDU in MBAP(tid=7, unit=5)
    G-->>C: MBAP(tid=7, unit=5) + response PDU
```

Gateway-specific exception codes:

| Exception Code | Name | Meaning |
| --- | --- | --- |
| 0x0A | Gateway Path Unavailable | The gateway cannot allocate a path to the target (for example misconfiguration or overload) |
| 0x0B | Gateway Target Device Failed to Respond | No response arrived from the device behind the gateway |

---

### Worked Frame Examples

Length is always the PDU size plus 1.

| Frame | ADU bytes (hex) | Length field |
| --- | --- | --- |
| FC 03 request: read 3 holding registers from 0x006B, unit 0x11, transaction 1 | `00 01 00 00 00 06 11 03 00 6B 00 03` | 6 (1 + 5) |
| FC 03 response with 3 registers | `00 01 00 00 00 09 11 03 06 AE 41 56 52 43 40` | 9 (1 + 8) |
| Exception response (illegal data address) | `00 01 00 00 00 03 11 83 02` | 3 (1 + 2) |
| FC 06 request: write 0x0003 to register 0x0001, transaction 2 | `00 02 00 00 00 06 11 06 00 01 00 03` | 6 (1 + 5) |
| FC 05 request: coil 0x00AC ON, transaction 4 | `00 04 00 00 00 06 11 05 00 AC FF 00` | 6 (1 + 5) |
| FC 16 request: write 2 registers from 0x0001, transaction 3 | `00 03 00 00 00 0B 11 10 00 01 00 02 04 00 0A 01 02` | 11 (1 + 10) |

The FC 06, FC 05, and FC 16 responses repeat the leading PDU fields (FC 06 and FC 05 echo the whole request; FC 16 returns the function code, starting address, and quantity).

#### Annotated Request

```text
00 01  00 00  00 06  11  03  00 6B 00 03
|___|  |___|  |___|  |   |   |___| |___|
|      |      |    |   |     |     Quantity of registers = 3
|      |      |    |   |     Starting address = 0x006B
|      |      |    |   Function code 0x03 = Read Holding Registers
|      |      |    Unit ID = 0x11
|      |      Length = 6 (Unit ID + 5 PDU bytes)
|      Protocol ID = 0 (Modbus)
  Transaction ID = 1
```

---

### Encapsulation and On-the-Wire Size

A Modbus TCP ADU is carried as the payload of a TCP segment inside an IP packet inside an Ethernet frame. Assuming IPv4 and TCP without options:

| Layer | Bytes |
| --- | --- |
| Ethernet header | 14 |
| IPv4 header | 20 |
| TCP header | 20 |
| Modbus TCP ADU | 7 + PDU |
| Ethernet FCS | 4 |

For the FC 03 request above (12-byte ADU), the Ethernet frame is $14 + 20 + 20 + 12 + 4 = 70$ bytes, taking 5.6 µs at 100 Mbit/s. The 15-byte response gives a 73-byte frame (5.84 µs). The preamble and inter-frame gap are additional line overhead.

Largest messages:

- A request or response PDU is at most 253 bytes, so the maximum ADU is 260 bytes.
- A response reading 125 registers carries $7 + 1 + 1 + 250 = 259$ bytes of ADU.

Compared with the transmission time, **network latency, server processing time, and TCP behavior** dominate the transaction time. A typical transaction is therefore measured in milliseconds, far below the tens of milliseconds of a comparable serial RTU exchange at 9600 baud.

#### TCP Behavior Affecting Latency

- **Nagle's algorithm and delayed ACK** can add tens to hundreds of milliseconds when small request frames are sent in several writes. Sending each ADU in a **single write** and enabling `TCP_NODELAY` is common practice [Inference: effect depends on the operating system and stack].
- Write the header and PDU together. Splitting them into two `send()` calls invites exactly this interaction.
- A server that closes idle connections will force the client to reconnect, adding a handshake delay.

---

### Modbus/TCP Security

The **Modbus/TCP Security** profile wraps the same MBAP + PDU frames inside **TLS** on TCP port **802**. It adds server and client authentication (X.509 certificates) and confidentiality and integrity protection, and it can carry a role identifier in the client certificate for authorization. The frame format inside the TLS stream is unchanged, so the MBAP parsing logic in this item still applies after TLS decryption. Plain Modbus TCP on port 502 has **no authentication, encryption, or authorization**, so any host with network access can issue requests.

---

### Variants and Non-Standard Encapsulations

| Variant | Frame | Standard? |
| --- | --- | --- |
| Modbus TCP | MBAP + PDU on port 502 | Yes |
| Modbus/TCP Security | Same, inside TLS on port 802 | Yes |
| "RTU over TCP" | Serial RTU frame (address + PDU + CRC) sent over a TCP connection, with no MBAP header | No (de facto, common in serial-to-Ethernet converters) |
| Modbus over UDP | MBAP + PDU (or RTU frame) in UDP datagrams | No (implementation-specific) |

An RTU-over-TCP device cannot be reached with a standard Modbus TCP client, and vice versa. If a device answers with frames that lack the 7-byte header and end in a CRC, it is using RTU encapsulation.

---

### Reference Implementation

**Example: MBAP builder, stream reassembler, and loopback server with pipelined requests**

```python
import socket, struct, threading

MBAP = struct.Struct(">HHHB")          # transaction id, protocol id, length, unit id

def build_adu(tid: int, unit: int, pdu: bytes) -> bytes:
    """MBAP header (7 bytes) + PDU. Length counts Unit ID + PDU."""
    return MBAP.pack(tid, 0, len(pdu) + 1, unit) + pdu

class MbapStream:
    """Reassembles Modbus/TCP ADUs from an arbitrary TCP byte stream."""
    def __init__(self):
        self.buf = bytearray()
    def feed(self, data: bytes):
        self.buf += data
        frames = []
        while len(self.buf) >= 7:
            tid, pid, length, unit = MBAP.unpack_from(self.buf)
            if pid != 0 or not (2 <= length <= 254):
                raise ValueError(f"invalid MBAP header: protocol_id={pid} length={length}")
            total = 6 + length                      # 6 header bytes before and including Length
            if len(self.buf) < total:
                break                               # wait for the rest of the frame
            frames.append((tid, unit, bytes(self.buf[7:total])))
            del self.buf[:total]
        return frames

def hx(b): return b.hex(" ").upper()

# ---- 1. build frames ----
req  = build_adu(1, 0x11, bytes.fromhex("03 00 6B 00 03"))
resp = build_adu(1, 0x11, bytes.fromhex("03 06 AE 41 56 52 43 40"))
exc  = build_adu(1, 0x11, bytes.fromhex("83 02"))
wr16 = build_adu(3, 0x11, bytes.fromhex("10 00 01 00 02 04 00 0A 01 02"))
print("request  :", hx(req), f"(len field={struct.unpack('>H', req[4:6])[0]}, ADU={len(req)} B)")
print("response :", hx(resp), f"(len field={struct.unpack('>H', resp[4:6])[0]}, ADU={len(resp)} B)")
print("exception:", hx(exc), f"(len field={struct.unpack('>H', exc[4:6])[0]}, ADU={len(exc)} B)")
print("FC16 req :", hx(wr16), f"(len field={struct.unpack('>H', wr16[4:6])[0]}, ADU={len(wr16)} B)")

# ---- 2. stream reassembly: two frames glued together, delivered in 5-byte chunks ----
blob = req + resp
s = MbapStream()
got = []
for i in range(0, len(blob), 5):
    got += s.feed(blob[i:i + 5])
print()
for tid, unit, pdu in got:
    print(f"reassembled: tid={tid} unit={unit:02X} pdu={hx(pdu)}")

# ---- 3. invalid header ----
try:
    MbapStream().feed(bytes.fromhex("00 01 00 05 00 06 11 03 00 6B 00 03"))
except ValueError as e:
    print("rejected:", e)

# ---- 4. loopback server with pipelined requests ----
REGS = [0] * 200
REGS[107:110] = [0xAE41, 0x5652, 0x4340]

def handle(conn):
    s = MbapStream()
    with conn:
        while True:
            data = conn.recv(4096)
            if not data:
                return
            for tid, unit, pdu in s.feed(data):
                fc = pdu[0]
                if fc == 0x03:
                    start, qty = struct.unpack(">HH", pdu[1:5])
                    if not 1 <= qty <= 125:
                        out = bytes([0x83, 0x03])
                    elif start + qty > len(REGS):
                        out = bytes([0x83, 0x02])
                    else:
                        out = bytes([0x03, 2 * qty]) + struct.pack(f">{qty}H", *REGS[start:start + qty])
                else:
                    out = bytes([fc | 0x80, 0x01])
                conn.sendall(build_adu(tid, unit, out))

srv = socket.socket()
srv.bind(("127.0.0.1", 0)); srv.listen(1)
port = srv.getsockname()[1]
threading.Thread(target=lambda: handle(srv.accept()[0]), daemon=True).start()

cli = socket.create_connection(("127.0.0.1", port))
cli.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
pending = {
    1: bytes.fromhex("03 00 6B 00 03"),     # valid read
    2: bytes.fromhex("03 01 F4 00 01"),     # address 500 is outside the table
    3: bytes.fromhex("06 00 01 00 03"),     # FC 06 not implemented by this toy server
}
cli.sendall(b"".join(build_adu(t, 0x11, p) for t, p in pending.items()))   # pipelined
print()
rs, done = MbapStream(), 0
while done < len(pending):
    for tid, unit, pdu in rs.feed(cli.recv(4096)):
        done += 1
        if pdu[0] & 0x80:
            print(f"tid={tid}: exception, function {pdu[0] & 0x7F:#04x}, code {pdu[1]:#04x}")
        else:
            regs = struct.unpack(f">{pdu[1] // 2}H", pdu[2:])
            print(f"tid={tid}: registers {[hex(r) for r in regs]}")
cli.close()

# ---- 5. on-the-wire size ----
print()
for name, adu in (("request", req), ("response", resp)):
    frame = 14 + 20 + 20 + len(adu) + 4           # Ethernet header + IPv4 + TCP (no options) + ADU + FCS
    print(f"{name}: ADU {len(adu)} B -> Ethernet frame {max(frame, 64)} B (incl. FCS), "
          f"{max(frame, 64) * 8 / 100e6 * 1e6:.2f} us at 100 Mbit/s")
print("max ADU:", 7 + 253, "bytes; max Length field:", 1 + 253)
print("max read response ADU (125 regs):", 7 + 1 + 1 + 250)
```

**Output**

```text
request  : 00 01 00 00 00 06 11 03 00 6B 00 03 (len field=6, ADU=12 B)
response : 00 01 00 00 00 09 11 03 06 AE 41 56 52 43 40 (len field=9, ADU=15 B)
exception: 00 01 00 00 00 03 11 83 02 (len field=3, ADU=9 B)
FC16 req : 00 03 00 00 00 0B 11 10 00 01 00 02 04 00 0A 01 02 (len field=11, ADU=17 B)

reassembled: tid=1 unit=11 pdu=03 00 6B 00 03
reassembled: tid=1 unit=11 pdu=03 06 AE 41 56 52 43 40
rejected: invalid MBAP header: protocol_id=5 length=6

tid=1: registers ['0xae41', '0x5652', '0x4340']
tid=2: exception, function 0x03, code 0x02
tid=3: exception, function 0x06, code 0x01

request: ADU 12 B -> Ethernet frame 70 B (incl. FCS), 5.60 us at 100 Mbit/s
response: ADU 15 B -> Ethernet frame 73 B (incl. FCS), 5.84 us at 100 Mbit/s
max ADU: 260 bytes; max Length field: 254
max read response ADU (125 regs): 259
```

The 27 bytes of two glued frames were fed in 5-byte chunks, and the reassembler still produced exactly two complete ADUs. The loopback demo sends three requests in a single write and matches the three responses by Transaction ID, including two exception responses (illegal data address 0x02, illegal function 0x01).

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Connection refused or reset | Wrong IP or port, firewall, or the server's connection limit is reached | Verify port 502 reachability and the maximum number of simultaneous connections |
| Connection opens but no response | Wrong Unit ID (device or gateway checks it), or the device is RTU-over-TCP | Try the documented Unit ID (0xFF, 0x00, or 0x01) and examine the response framing |
| Responses lack the MBAP header, or end with two extra bytes | Device uses RTU encapsulation over TCP | Switch the client to the RTU-over-TCP mode |
| Response with a different Transaction ID | The server does not echo it, or the client matched out of order | Compare request and response IDs in a capture |
| Frame parsing breaks after a few messages | Receiver assumes one `recv()` equals one frame | Implement Length-based reassembly |
| Sporadic 40–200 ms delays | Nagle's algorithm with delayed ACK, header and PDU sent separately | Send each ADU in a single write, enable `TCP_NODELAY` |
| Exception 0x0B from a gateway | Serial target not responding (wrong serial address, baud rate, wiring) | Test the serial device directly, and check the gateway's timeout |
| Exception 0x0A | Gateway cannot map the Unit ID or is overloaded | Check the gateway's unit-to-port routing table |
| Throughput does not improve with pipelining | Server or gateway processes requests serially | Reduce request count with larger block reads, and respect device limits |
| Protocol ID is non-zero in captures | Not Modbus, or corrupted stream | Verify that the port carries Modbus, and capture from the start of the connection |

Behavior in several of these cases (Unit ID handling, connection limits, response ordering, reaction to malformed frames) is not fully mandated and varies by vendor and firmware. Verify with the device documentation and confirm with a packet capture (for example, Wireshark's Modbus/TCP dissector).

---

**Conclusion**

Modbus TCP reuses the Modbus PDU unchanged and wraps it in a compact 7-byte MBAP header: a Transaction ID for pairing and pipelining, a Protocol ID fixed at 0, a Length that delimits messages in the TCP stream, and a Unit ID for gateway routing. Integrity checks and silent-interval timing disappear because TCP and the link layer provide them. The practical engineering points are to reassemble frames using the Length field, validate headers and close the connection on desynchronization, match responses by Transaction ID, set the Unit ID as the device or gateway requires, and write each ADU in one TCP send to avoid latency artifacts.

---

**Related Topics**

- Modbus TCP Connection Management and Port 502
- Modbus/TCP Security (TLS, Certificates, Roles, Port 802)
- Modbus RTU Framing, CRC, and Timing
- Modbus Gateways and Unit Identifier Mapping
- Modbus Exception Responses and Error Handling
- Modbus Function Codes in Detail
- Pipelining and Concurrency in Modbus TCP Clients
- RTU over TCP and Other Non-Standard Encapsulations
- Analyzing Modbus TCP Traffic with Wireshark
- TCP Tuning for Industrial Protocols (Nagle, Delayed ACK, Keep-Alive)
- Polling Strategies and Scan-Rate Optimization
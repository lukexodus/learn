## Modbus TCP Frame Structure and MBAP Header

### Introduction

Modbus TCP carries the transport-independent Modbus Protocol Data Unit (PDU), a one-byte function code followed by function-specific data, over a TCP/IP connection. Because TCP already provides reliable, ordered, checksummed delivery, Modbus TCP drops the serial-line address and CRC/LRC fields and instead prefixes the PDU with a 7-byte **MBAP header** (Modbus Application Protocol header). The resulting Application Data Unit (ADU) is written directly into the TCP byte stream, with no additional start or end delimiters. The format is defined in the *Modbus Messaging on TCP/IP Implementation Guide (V1.0b)* and is standardized in the IEC 61158 / IEC 61784 family (CPF 15). The registered TCP port is **502**.

**Key Points**

- ADU = MBAP header (7 bytes) + PDU (function code + data, up to 253 bytes); maximum 260 bytes.
- The MBAP header has four fields: Transaction Identifier (2 bytes), Protocol Identifier (2 bytes), Length (2 bytes), Unit Identifier (1 byte).
- All multi-byte fields are transmitted **big-endian** (most significant byte first).
- Protocol Identifier is always `0x0000` for Modbus.
- The Length field counts the bytes that follow it: Unit Identifier + PDU.
- There is no CRC or LRC; error detection is delegated to the TCP checksum and Ethernet FCS.
- Framing is length-based, because TCP is a byte stream with no message boundaries.
- The Transaction Identifier lets a client pipeline several outstanding requests and match responses.

### Frame Structure

```plaintext
+----------------+-------------+--------+---------+---------------+-----------------+
| Transaction ID | Protocol ID | Length | Unit ID | Function Code | Data            |
| 2 bytes        | 2 bytes     | 2 B    | 1 byte  | 1 byte        | 0 to 252 bytes  |
+----------------+-------------+--------+---------+---------------+-----------------+
|<------------ MBAP header (7 bytes) ----------->|<------- PDU (max 253 bytes) ---->|
|<-------------------------- ADU (max 260 bytes) ---------------------------------->|
```

$$\text{ADU}_{max} = 7 + 253 = 260\ \text{bytes}$$

The 253-byte PDU limit is inherited from the 256-byte RS-485 serial ADU (1 address + 253 PDU + 2 CRC), so a serial-to-TCP gateway never has to fragment a PDU.

### MBAP Header Fields

| Field | Offset | Size | Set By | Description |
| --- | --- | --- | --- | --- |
| Transaction Identifier | 0 | 2 bytes | Client | Value chosen by the client; the server copies it unchanged into the response |
| Protocol Identifier | 2 | 2 bytes | Client | `0x0000` = Modbus protocol; other values are reserved for future extension |
| Length | 4 | 2 bytes | Client / Server | Number of following bytes: Unit Identifier (1) + PDU length |
| Unit Identifier | 6 | 1 byte | Client | Identifies a remote server behind a gateway; copied unchanged into the response |

#### Transaction Identifier

The Transaction Identifier is used for **transaction pairing**. The client assigns a value to each request, and the server echoes it in the response, so the client can match replies to outstanding requests. Common practice is a counter that increments per request and wraps at 65535. Servers must not interpret the value. It is essential when a client pipelines multiple requests on one connection, since responses could otherwise be ambiguous.

#### Protocol Identifier

Always `0x0000` for Modbus. A server receiving any other value should discard the frame or close the connection, since it is not a Modbus message. Some implementations respond leniently, and behavior varies by vendor.

#### Length

The Length field is the byte count of everything after the Length field itself:

$$\text{Length} = 1 + N_{PDU} = 1 + (1 + N_{data})$$

where the leading 1 accounts for the Unit Identifier and $N_{data}$ is the number of data bytes after the function code. Valid values lie between 2 (Unit ID + function code) and 254 (Unit ID + 253-byte PDU). The receiver uses this field to know where the current frame ends and the next one begins.

$$\text{Total ADU length} = 6 + \text{Length}$$

**Example**

A Read Holding Registers request has a 5-byte PDU (function code + 2-byte start address + 2-byte quantity), so:

$$\text{Length} = 1 + 5 = 6 = \text{0x0006}$$

#### Unit Identifier

The Unit Identifier is a one-byte field that plays the role the serial "slave address" plays on a serial line.

| Scenario | Typical Unit ID |
| --- | --- |
| Native Modbus TCP server (no serial bridge behind it) | `0xFF` (recommended) or `0x00`; many devices accept any value |
| TCP-to-serial gateway | The target serial server address (1–247) |
| Multi-unit device (several logical servers behind one IP) | Selects the logical unit |

The specification recommends `0xFF` when the destination is identified by IP address alone, and notes that a device receiving `0x00` should accept it as well. In practice, many devices ignore the field, while others reject unexpected values, so the device manual should be consulted. [Inference] Devices that validate the Unit ID typically return a gateway or illegal-address style exception, or simply drop the request.

### PDU Contents

The PDU is identical to the PDU used in RTU and ASCII modes.

```plaintext
+---------------+---------------------------+
| Function Code | Data                      |
| 1 byte        | 0 to 252 bytes            |
+---------------+---------------------------+
```

In an exception response, the function code has its high bit set (function code + `0x80`) and the data field is a single exception code byte.

### Message Examples

#### Read Holding Registers (FC 03)

Read 3 registers starting at PDU address 107 (0x006B) from unit 17 (0x11).

**Request (12 bytes)**

```plaintext
00 01  00 00  00 06  11  03  00 6B  00 03
```

| Bytes | Field | Value |
| --- | --- | --- |
| `00 01` | Transaction ID | 1 |
| `00 00` | Protocol ID | 0 (Modbus) |
| `00 06` | Length | 6 (Unit ID + 5-byte PDU) |
| `11` | Unit ID | 17 |
| `03` | Function code | Read Holding Registers |
| `00 6B` | Starting address | 107 |
| `00 03` | Quantity | 3 registers |

**Response (15 bytes)**

```plaintext
00 01  00 00  00 09  11  03  06  02 2B  00 00  00 64
```

| Bytes | Field | Value |
| --- | --- | --- |
| `00 01` | Transaction ID | 1 (echoed) |
| `00 00` | Protocol ID | 0 |
| `00 09` | Length | 9 (Unit ID + FC + byte count + 6 data bytes) |
| `11` | Unit ID | 17 (echoed) |
| `03` | Function code | 3 |
| `06` | Byte count | 6 |
| `02 2B` | Register 107 | 555 |
| `00 00` | Register 108 | 0 |
| `00 64` | Register 109 | 100 |

Note that no CRC is present. Compared with the RTU form of the same transaction, the TCP request is 12 bytes instead of 8, and the response is 15 bytes instead of 11.

#### Write Single Coil (FC 05)

Set coil 172 (0x00AC) ON on unit 1. ON is encoded as `0xFF00`.

```plaintext
Request:  00 02  00 00  00 06  01  05  00 AC  FF 00
Response: 00 02  00 00  00 06  01  05  00 AC  FF 00   (echo)
```

#### Write Multiple Registers (FC 16)

Write the values 10 and 258 to registers starting at address 1 on unit 1.

```plaintext
Request:  00 03  00 00  00 0B  01  10  00 01  00 02  04  00 0A  01 02
Response: 00 03  00 00  00 06  01  10  00 01  00 02
```

The request Length is $1 + 1 + 2 + 2 + 1 + 4 = 11 = \text{0x000B}$.

#### Exception Response

Reading an invalid address returns the function code with the high bit set and exception code 02.

```plaintext
Request:  00 04  00 00  00 06  01  03  FF FF  00 01
Response: 00 04  00 00  00 03  01  83  02
```

The response Length is 3 (Unit ID + `0x83` + exception code).

### Python Frame Construction and Parsing

```python
import struct

def build_request(tid: int, unit: int, pdu: bytes) -> bytes:
    length = 1 + len(pdu)                      # Unit ID + PDU
    mbap = struct.pack(">HHHB", tid, 0x0000, length, unit)
    return mbap + pdu

def parse_mbap(data: bytes):
    tid, pid, length, unit = struct.unpack(">HHHB", data[:7])
    if pid != 0:
        raise ValueError("not a Modbus frame")
    if not 2 <= length <= 254:
        raise ValueError("invalid length")
    pdu = data[7:6 + length]
    return tid, unit, pdu

pdu = struct.pack(">BHH", 0x03, 107, 3)        # FC 03, start 107, qty 3
frame = build_request(tid=1, unit=17, pdu=pdu)
print(frame.hex(" "))
```

**Output**

```plaintext
00 01 00 00 00 06 11 03 00 6b 00 03
```

### Stream Framing and Receiving

TCP delivers a byte stream, not discrete messages. A single `recv()` may return a partial frame, or several frames concatenated. A correct receiver therefore reads in two stages:

1. Read exactly 6 bytes (Transaction ID, Protocol ID, Length).
2. Read exactly `Length` more bytes (Unit ID and PDU).

```python
import socket, struct

def recv_exact(sock: socket.socket, n: int) -> bytes:
    buf = b""
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("connection closed")
        buf += chunk
    return buf

def recv_adu(sock: socket.socket) -> bytes:
    head = recv_exact(sock, 6)
    tid, pid, length = struct.unpack(">HHH", head)
    if pid != 0 or not 2 <= length <= 254:
        raise ValueError("malformed MBAP header")
    return head + recv_exact(sock, length)
```

If the header is malformed, the recommended behavior is to close the connection, because the receiver can no longer locate frame boundaries in the stream.

### Client/Server Communication Model

#### Connection Handling

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server (port 502)
    C->>S: TCP SYN
    S-->>C: SYN/ACK
    C->>S: ACK (connection established)
    C->>S: Request (TID=1, FC 03)
    C->>S: Request (TID=2, FC 04)
    S-->>C: Response (TID=1)
    S-->>C: Response (TID=2)
    C->>S: FIN (close when finished or idle policy)
```

- The client opens a TCP connection to port 502 on the server and may keep it open for many transactions, which avoids repeated handshake cost.
- A server typically supports several simultaneous client connections; the maximum is device dependent, often between 1 and a few dozen on embedded hardware.
- Any device may act as a client, a server, or both.

#### Pipelining and Transaction Pairing

The specification allows a client to have multiple requests outstanding on a connection, using different Transaction Identifiers. Servers generally answer in order, and the identifier lets the client verify the match. Many low-end devices support only one outstanding request per connection, and some silently drop or delay additional requests. Support and permitted depth vary by device (often documented as "max concurrent requests").

#### Timeouts and Keep-Alive

| Concern | Typical Practice |
| --- | --- |
| Response timeout | Hundreds of milliseconds to a few seconds; must exceed network round-trip plus server processing |
| Idle connection | Servers may close idle connections after a configurable timeout (commonly tens of seconds to minutes) |
| TCP keep-alive | Optional; helps detect half-open connections after cable or power loss |
| Reconnect | Client reopens the connection and resets its Transaction ID counter policy as needed |

### Error Detection and Reliability

Modbus TCP carries no application-level checksum. Integrity relies on:

- Ethernet Frame Check Sequence (32-bit CRC) at the data link layer.
- TCP checksum (16-bit ones' complement) over the segment and pseudo-header.
- TCP sequence numbers and acknowledgements for ordered, retransmitted delivery.

Because TCP retransmits lost segments, a missing response is more often caused by a stalled server, a congested network, or a dropped connection than by bit corruption. Application-level checks remain the client's job: match Transaction ID, Unit ID, and function code between request and response, and confirm that the response byte count matches the expected quantity.

### Timing and Throughput

Serial Modbus is dominated by character time; Modbus TCP is dominated by network latency and server processing.

$$T_{transaction} \approx RTT + t_{server} + \frac{(N_{req} + N_{resp}) \cdot 8}{\text{link rate}}$$

**Example**

Reading 10 registers over 100 Mbit/s Ethernet:

- Request ADU: 12 bytes; response ADU: 7 + 1 + 1 + 20 = 29 bytes (7 MBAP + FC + byte count + 20 data bytes).
- Serialization time is roughly $\frac{41 \times 8}{100\times10^{6}} \approx 3.3\ \mu\text{s}$ of payload, negligible next to typical network round-trip times of 0.2 to a few milliseconds and server processing of 1–20 ms on embedded devices.

Real response times are usually dominated by the server's internal scan or stack latency rather than by the wire.

**Efficiency**

For a register read of $N$ registers, the response contains $2N$ payload bytes inside a $9 + 2N$-byte ADU:

$$\eta_{ADU} = \frac{2N}{9 + 2N}$$

For $N = 125$, $\eta_{ADU} = 250/259 \approx 96.5\%$. Including TCP/IP/Ethernet headers (roughly 54 bytes plus preamble and inter-frame gap), small reads are far less efficient at the wire level, so grouping registers still pays off.

### Frame Size Limits per Function

| Function | Max Quantity | Request ADU | Response ADU |
| --- | --- | --- | --- |
| FC 01 Read Coils | 2000 | 12 bytes | 9 + 250 bytes |
| FC 02 Read Discrete Inputs | 2000 | 12 bytes | 9 + 250 bytes |
| FC 03 Read Holding Registers | 125 | 12 bytes | 9 + 250 bytes |
| FC 04 Read Input Registers | 125 | 12 bytes | 9 + 250 bytes |
| FC 05 Write Single Coil | 1 | 12 bytes | 12 bytes (echo) |
| FC 06 Write Single Register | 1 | 12 bytes | 12 bytes (echo) |
| FC 15 Write Multiple Coils | 1968 | up to 13 + 246 bytes | 12 bytes |
| FC 16 Write Multiple Registers | 123 | up to 13 + 246 bytes | 12 bytes |

### Gateway Operation (TCP to Serial)

A Modbus TCP-to-RTU gateway uses the Unit Identifier to route requests to serial servers.

```mermaid
flowchart LR
    CL["Modbus TCP Client"] -- "MBAP + PDU (Unit ID = 5)" --> GW["Gateway"]
    GW -- "Addr 5 + PDU + CRC (RTU)" --> S5["Serial Server 5"]
    S5 -- "Addr 5 + PDU + CRC" --> GW
    GW -- "MBAP (same TID, Unit ID = 5) + PDU" --> CL
```

**Gateway Conversion Steps**

1. Receive the MBAP header and PDU from the TCP client.
2. Take the Unit Identifier as the serial server address.
3. Build an RTU frame: address + PDU + CRC-16 (low byte first).
4. Wait for the serial response, respecting the RTU response timeout and inter-frame timing.
5. Validate the response CRC and strip the address and CRC.
6. Wrap the PDU in an MBAP header that carries the original Transaction ID and Unit ID.

Since the serial line handles only one transaction at a time, the gateway queues requests from multiple TCP clients. Failure conditions map to gateway exceptions:

| Exception | Meaning |
| --- | --- |
| `0x0A` Gateway Path Unavailable | Gateway cannot allocate a route or is overloaded |
| `0x0B` Gateway Target Device Failed to Respond | The serial server did not reply before the timeout |

### Related Encapsulations and Variants

| Variant | Description | Status |
| --- | --- | --- |
| Modbus TCP | MBAP + PDU on TCP port 502 | Official |
| Modbus/TCP Security | Modbus TCP wrapped in TLS with mutual authentication, typically on TCP port 802 | Official specification |
| Modbus RTU over TCP | Serial RTU frame (address, PDU, CRC) tunneled in a TCP stream, with no MBAP | Unofficial; common in cheap serial servers |
| Modbus UDP | MBAP + PDU in UDP datagrams | Unofficial; occasional use |

Mixing up Modbus TCP and RTU-over-TCP is a frequent integration error. The first bytes reveal the difference: a Modbus TCP frame starts with a Transaction ID and `00 00`, while an RTU-over-TCP frame starts with the server address and function code.

### Security Considerations

The base protocol includes no authentication, authorization, or encryption, so any host that can reach port 502 can typically read or write data.

- Restrict access with firewalls and network segmentation (IEC 62443 zones and conduits).
- Use industrial firewalls or deep-packet inspection that filters by function code, for example blocking write functions from untrusted hosts.
- Use Modbus/TCP Security (TLS) or a VPN where supported.
- Limit the number of concurrent connections and watch for unexpected scanning of Unit IDs and address ranges.
- Enable device write protection where available.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Connection refused | Wrong IP or port, Modbus service disabled, connection limit reached | Verify address and port 502; check the maximum connections setting |
| Timeout with connection up | Wrong Unit ID (gateway or strict device), server busy, firewall dropping packets | Try `0xFF`, `0x00`, or `0x01`; inspect traffic with a packet capture |
| Response with wrong Transaction ID | Late or duplicate response after a client timeout | Discard mismatched responses; close and reopen the connection after repeated mismatches |
| Immediate disconnect | Malformed MBAP (nonzero Protocol ID, invalid Length) or RTU-over-TCP framing sent to a TCP server | Confirm the framing variant expected by the device |
| Exception 0B | Serial device behind the gateway is not responding | Check serial wiring, baud rate, address, and gateway timeout |
| Exception 0A | Gateway overloaded or misconfigured | Reduce request rate and check gateway configuration |
| Garbage values in floats | Word-order mismatch | Try alternate word or byte swaps |
| Intermittent slowness | Multiple clients contending, poll rate too high | Reduce polling frequency; group registers into larger reads |

Wireshark decodes Modbus TCP natively on port 502 (display filter `mbtcp`) and shows each MBAP field, making it the most effective diagnostic tool. Use the `modbus` filter to inspect the PDU details.

### Comparison with RTU and ASCII

| Feature | Modbus TCP | Modbus RTU | Modbus ASCII |
| --- | --- | --- | --- |
| Header/addressing | MBAP (7 bytes) with Unit ID | 1-byte address | 2-char address |
| Frame delimiting | Length field | ≥ 3.5 character silence | `:` and CR LF |
| Error check | TCP checksum / Ethernet FCS | CRC-16 | LRC |
| Maximum ADU | 260 bytes | 256 bytes | 513 characters |
| Concurrency | Multiple clients and pipelined transactions | One outstanding request | One outstanding request |
| Response matching | Transaction Identifier | Strict request/response order | Strict request/response order |
| Broadcast | Not natively supported | Address 0 | Address 00 |
| Timing sensitivity | Low | High | Low |

### Design Guidelines

1. Always set the Protocol Identifier to `0x0000` and compute the Length field as Unit ID plus PDU length.
2. Use an incrementing Transaction Identifier and verify it on every response.
3. Read frames with a length-aware, two-stage receive loop; never assume one `recv()` equals one frame.
4. Close the connection on a malformed MBAP header, since frame boundaries can no longer be trusted.
5. Reuse persistent connections for polling rather than reconnecting for every request.
6. Use `0xFF` (or the value documented by the vendor) as the Unit ID for direct TCP servers, and the serial address when targeting a gateway.
7. Respect each device's concurrent connection and outstanding-request limits.
8. Apply network segmentation, firewall rules, and TLS or VPN where devices support them.

**Conclusion**

The Modbus TCP frame replaces the serial address and CRC with a compact 7-byte MBAP header: Transaction Identifier for request/response pairing, Protocol Identifier fixed at zero, a Length field that provides stream framing, and a Unit Identifier for gateway routing. The PDU itself is unchanged from the serial modes, which is what makes gateways between Ethernet and RS-485 straightforward. Correct implementations handle TCP as a byte stream, validate the header fields, and treat the Transaction ID and Unit ID as part of every response check. Support for pipelining, Unit ID validation, connection limits, and timeout behavior varies by device and vendor, so the device documentation and packet captures should guide final configuration.

**Related Topics**

- Modbus RTU Frame Structure and Timing
- Modbus ASCII Frame Structure
- Modbus Function Codes and Exception Responses
- Modbus Data Model (Coils, Discrete Inputs, Input Registers, Holding Registers)
- Modbus Gateways and Serial-to-Ethernet Conversion
- Modbus/TCP Security (TLS)
- TCP Stream Handling and Socket Programming
- Wireshark Analysis of Industrial Protocols
- Polling Strategies and Connection Management
- Mapping Modbus Data to OPC UA and MQTT
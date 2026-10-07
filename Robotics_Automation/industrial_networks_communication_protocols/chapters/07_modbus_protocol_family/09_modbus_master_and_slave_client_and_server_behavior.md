## Modbus Master and Slave (Client and Server) Behavior


### Introduction

Modbus is a request/response protocol. One device initiates a transaction and another answers it. The initiating role was historically called **master** and the answering role **slave**. The current Modbus Organization specifications use **client** and **server** respectively, and this document uses both pairs of terms interchangeably. The behavior of each role differs between the serial-line mappings (Modbus RTU and Modbus ASCII, defined in the *Modbus over Serial Line Specification and Implementation Guide V1.02*) and the TCP mapping (defined in the *Modbus Messaging on TCP/IP Implementation Guide V1.0b*). The transport-independent PDU (function code plus data) is defined in the *Modbus Application Protocol Specification V1.1b3*.

**Key Points**

- The client initiates every transaction; a server never transmits unsolicited data.
- On a serial line there is exactly one client and up to 247 servers on a segment; only one transaction is outstanding at a time.
- On Modbus TCP, any device may act as a client, a server, or both, and several clients may connect to one server simultaneously.
- A server responds only to frames that are intact, addressed to it, and (for unicast) never responds to a broadcast.
- Server outcomes are one of three: a normal response, an exception response, or silence (invalid frame, address mismatch, broadcast, listen-only mode).
- The client is responsible for timeouts, retries, transaction matching, and scheduling; the protocol does not define these policies beyond a few recommended timers.
- Modbus has no native event reporting: change detection is achieved only by polling.

### Roles and Terminology

| Term (Legacy) | Term (Current) | Behavior |
| --- | --- | --- |
| Master | Client | Initiates requests, owns the transaction schedule, interprets responses |
| Slave | Server | Waits for requests, executes them against its data model, returns a response |

The role is defined per transaction, not per device. A PLC may act as a server toward a SCADA system and as a client toward a set of field devices at the same time.

```mermaid
flowchart LR
    SCADA["SCADA (Client)"] -->|"Modbus TCP requests"| PLC["PLC (Server toward SCADA, Client toward drives)"]
    PLC -->|"Modbus RTU requests"| D1["Drive (Server, addr 1)"]
    PLC -->|"Modbus RTU requests"| D2["Meter (Server, addr 2)"]
    PLC -->|"Modbus RTU requests"| D3["Sensor (Server, addr 3)"]
```

### Transaction Model

A Modbus transaction has four possible steps.

1. The client builds a request PDU and wraps it in the transport ADU.
2. The server receives and validates the frame.
3. The server performs the action on its data model.
4. The server returns a normal response, or an exception response if it cannot perform the action.

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: Request (FC + data)
    alt Valid, executable
        S-->>C: Normal response (FC + data)
    else Valid frame, cannot execute
        S-->>C: Exception (FC + 0x80, code)
    else Invalid frame / not addressed / broadcast
        Note over S: No response
        Note over C: Response timeout expires
    end
```

The client cannot distinguish "server never received the frame," "server rejected the frame silently," and "response was lost" from silence alone. All three surface as a response timeout.

### Server (Slave) Behavior

#### Server Processing Sequence

1. **Frame reception and validation.** On serial lines, the server checks framing, character parity, and CRC-16 (RTU) or LRC (ASCII). On TCP, it validates the MBAP header (Protocol Identifier `0x0000`, plausible Length).
2. **Address check.** A serial server accepts frames whose address equals its own or is `0` (broadcast). A TCP server accepts frames on its connection and, depending on the device, checks the Unit Identifier.
3. **Function support check.** Unsupported function codes yield exception 01.
4. **Data address check.** The whole range is validated; failures yield exception 02.
5. **Data value check.** Quantity, byte count, and value ranges are validated; failures yield exception 03.
6. **Execution.** The server reads or writes its data; internal failures yield exception 04.
7. **Response.** The server sends the normal or exception response, except for broadcasts.

A frame that fails validation in step 1 is discarded silently. No exception is generated, because the server cannot trust any field in the frame.

#### Server Rules

- **Never initiates.** A server transmits only in response to a request addressed to it.
- **Unique address.** On a serial segment each server has an address in 1–247. Duplicate addresses cause collisions on the bus.
- **Broadcast silence.** For address 0 the server executes write functions and stays silent. Read functions have no meaning in broadcast.
- **Response fidelity.** The response repeats the function code (and, on TCP, echoes the Transaction Identifier and Unit Identifier).
- **Response timing.** On serial lines the server must observe the inter-frame silence (3.5 character times in RTU) before replying, and should reply quickly enough that the client's timeout is not exceeded.
- **Stateless request handling.** Each request stands alone. The base protocol has no sessions, subscriptions, or server-side memory of previous requests, apart from device-specific conditions such as listen-only mode or event counters.

#### Server Response Outcomes

| Condition | Server Action |
| --- | --- |
| Valid request, executable | Normal response |
| Valid request, unsupported function | Exception 01 |
| Valid request, address out of range | Exception 02 |
| Valid request, bad quantity or value | Exception 03 |
| Valid request, execution failure | Exception 04 |
| Long-duration command accepted | Exception 05 (Acknowledge) |
| Server busy with long command | Exception 06 (Busy) |
| CRC, LRC, parity, or framing error | Discard, no response |
| Address does not match | Ignore |
| Broadcast (address 0) | Execute, no response |
| Listen-only mode (FC 08 sub-function 0x0004) | Execute or observe, no response |

#### Server State: Listen-Only Mode

The serial Diagnostics function (FC 08) sub-function `0x0004` places a server in **Listen Only Mode**. The server continues to monitor the bus and update counters but sends no responses until it receives sub-function `0x0001` (Restart Communications Option) or is power-cycled. This mode is intended for isolating a faulty device. It is serial-only.

#### Data Model Consistency

A server's four tables (coils, discrete inputs, input registers, holding registers) are updated by two independent activities: the device's own logic (scanning inputs, computing values) and client writes. Behavior when they overlap is implementation dependent.

- A multi-register read is normally answered from one consistent internal view, but a server may update values between two requests, so a value spanning two requests can be read torn. [Inference] Whether a single request returns an atomic snapshot depends on the server's implementation.
- A value written by a client may be overwritten by device logic on the next scan (for example, an output forced by a client but controlled by a program).
- A written value may be clamped, rejected, or stored in volatile versus non-volatile memory, depending on the register map.

### Client (Master) Behavior

#### Client Responsibilities

The specification leaves most operational policy to the client. A conforming and robust client manages:

- **Scheduling:** deciding which requests to send and when.
- **Framing and addressing:** building correct ADUs for the chosen transport.
- **Timeouts:** deciding how long to wait for a response.
- **Retries:** deciding whether and how often to repeat a request.
- **Response validation:** checking the address or Unit ID, function code, Transaction ID, byte counts, and CRC/LRC.
- **Exception handling:** distinguishing exceptions from timeouts and reacting appropriately.
- **Data interpretation:** applying address base, scaling, signedness, and word order from the register map.

#### Client State Machine (Serial)

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Sending: request ready and t3.5 silence elapsed
    Sending --> WaitingReply: unicast frame sent
    Sending --> TurnaroundDelay: broadcast frame sent
    TurnaroundDelay --> Idle: turnaround delay expired
    WaitingReply --> Processing: complete valid frame received
    WaitingReply --> Retry: response timeout or invalid frame
    Retry --> Sending: retries remaining
    Retry --> Failed: retries exhausted
    Processing --> Idle: normal response or exception handled
    Failed --> Idle: error reported to application
```

#### Timers

| Timer | Applies To | Typical Value | Purpose |
| --- | --- | --- | --- |
| Response timeout | Serial and TCP | Tens of ms to several seconds, device and link dependent | Time to wait for a reply before declaring failure |
| Turnaround delay | Serial (after broadcast) | 100–200 ms | Allows servers to finish executing a broadcast write |
| Inter-frame delay | Serial RTU | At least 3.5 character times (fixed 1.75 ms above 19200 baud) | Frame delimiting |
| Connection timeout | TCP | Seconds | Time to establish the TCP connection |
| Keep-alive / idle | TCP | Tens of seconds to minutes | Detect dead or idle connections |

The response timeout should exceed the sum of request transmission time, server processing time, response transmission time, and any gateway or repeater delay. A timeout set too low causes false failures and, on serial lines, can lead to a late reply colliding with the next request.

The minimum sensible response timeout on a serial line can be estimated as:

$$T_{timeout} \ge \frac{(N_{req} + N_{resp}) \cdot N_{bits}}{\text{baud}} + t_{server,max} + \text{margin}$$

**Example**

A client reads 20 holding registers from a slow meter at 9600 baud, with 11-bit characters. The request is 8 bytes and the response is 45 bytes (1 + 1 + 1 + 40 + 2). The meter's worst-case processing time is 50 ms.

$$T_{wire} = \frac{53 \times 11}{9600} \approx 60.7\ \text{ms}$$



$$T_{timeout} \ge 60.7 + 50 + \text{margin} \approx 111\ \text{ms} + \text{margin}$$

A timeout of 250–500 ms would be a typical choice.

#### Retry Policy

| Failure | Retry Guidance |
| --- | --- |
| Timeout / CRC error | Retry, typically 1–3 times; count consecutive failures per device |
| Exception 01, 02, 03 | Do not retry; the same request will fail again |
| Exception 04 | Retry limited times, then alarm |
| Exception 06 (Busy) | Retry after a back-off delay |
| Exception 05 (Acknowledge) | Do not resend; poll for completion |
| TCP connection reset | Reconnect with back-off, then resume |

Retrying a **write** requires care. A timeout on a write does not tell the client whether the server executed it. Writes such as "set register to value X" are idempotent and safe to repeat; writes such as "increment" or a pulse command may not be. Where possible, the client reads back the value before repeating a non-idempotent write.

#### Polling Design

Modbus has no unsolicited messages, no subscriptions, and no timestamps, so a client obtains changing data by **polling**. Effective polling balances freshness, bus load, and server capacity.

**Scan time (serial, sequential polling):**

$$T_{scan} = \sum_{i=1}^{n} T_{transaction,i}, \qquad T_{transaction} \approx \frac{(N_{req} + N_{resp}) \cdot N_{bits}}{\text{baud}} + 2\,t_{3.5} + t_{server}$$

**Example**

Polling 30 servers, each with one 10-register read, at 19200 baud, 11-bit characters: request 8 bytes, response 25 bytes.

$$T_{transaction} \approx \frac{33 \times 11}{19200} + 2(2.0\ \text{ms}) + t_{server} \approx 22.9\ \text{ms} + t_{server}$$



$$T_{scan} \approx 30 \times 22.9 \approx 0.69\ \text{s} + \sum t_{server}$$

**Polling Strategies**

| Strategy | Description | Use When |
| --- | --- | --- |
| Fixed cyclic | Poll every point every cycle | Small systems, uniform update needs |
| Tiered rates | Fast for critical points, slow for configuration | Mixed criticality |
| Block reads | Merge contiguous registers into one request (up to 125) | Almost always |
| Report by exception (emulated) | Poll a change-counter or status flag, read data only when it changes | Slow-changing data with many points |
| Adaptive back-off | Poll failed or offline devices less often | Networks with intermittent devices |

A single offline serial server that forces a full response timeout on every scan can dominate the scan time. Skipping or slowing the polling of failed devices, then probing them periodically, prevents one fault from degrading the whole bus.

**Example: Simple Tiered Poller (Python)**

```python
import time

class Poll:
    def __init__(self, name, period_s, read_fn):
        self.name, self.period, self.read_fn = name, period_s, read_fn
        self.next_due = 0.0
        self.fail_count = 0

def run(polls, now=time.monotonic, sleep=time.sleep, max_backoff=30.0):
    while True:
        t = now()
        due = [p for p in polls if p.next_due <= t]
        for p in sorted(due, key=lambda x: x.next_due):
            try:
                p.read_fn()
                p.fail_count = 0
                p.next_due = t + p.period
            except TimeoutError:
                p.fail_count += 1
                backoff = min(max_backoff, p.period * (2 ** p.fail_count))
                p.next_due = t + backoff
        sleep(0.005)
```

### Serial-Line Behavior

#### One Client, Many Servers

On RS-485 multidrop, the physical medium is shared and half-duplex. Collisions are avoided by protocol design rather than arbitration: only the client initiates, and only the addressed server responds.

- Only **one transaction is outstanding** at any time. The client must receive the response (or time out) before sending the next request.
- Multi-master operation on a serial bus is not defined by the specification. Systems with two clients on one RS-485 segment require external arbitration, token passing, or a separate gateway, and without it, collisions corrupt frames.
- Redundant clients (hot standby) typically ensure that only the active client transmits.

#### Addressing on Serial

| Address | Meaning |
| --- | --- |
| 0 | Broadcast (write only, no response) |
| 1–247 | Unicast server address |
| 248–255 | Reserved |

#### Broadcast Behavior

The client sends a write request to address 0. Every server executes it and none respond. The client cannot verify success from the transaction itself and must wait the turnaround delay before the next request. Broadcast is useful for synchronized actions (such as setting a common time or clearing a counter) but provides no delivery confirmation. Because no server can report an error, verification requires a subsequent read from each server.

#### RS-485 Direction Control

Half-duplex drivers add a timing responsibility to both roles.

| Step | Client and Server Action |
| --- | --- |
| 1 | Wait for bus silence of at least $t_{3.5}$ (RTU) |
| 2 | Enable the driver |
| 3 | Transmit the complete frame |
| 4 | Wait for the transmit-complete flag (last stop bit sent) |
| 5 | Disable the driver and return to receive |

A server that releases the driver too early truncates its own CRC. A server that holds it too long blocks the client's next frame.

### Modbus TCP Behavior

#### Connection Model

A Modbus TCP server listens on port 502 (by default). A client opens a TCP connection, exchanges any number of transactions, and closes it. Persistent connections are strongly preferred for polling, because repeated connection setup adds latency and consumes server resources.

```mermaid
sequenceDiagram
    participant C1 as Client 1
    participant C2 as Client 2
    participant S as Server (port 502)
    C1->>S: TCP connect
    C2->>S: TCP connect
    C1->>S: Request TID=1
    C2->>S: Request TID=1
    S-->>C1: Response TID=1
    S-->>C2: Response TID=1
    Note over S: Each connection is independent; server answers on the connection the request arrived on
```

#### Multiple Clients

A TCP server can accept multiple simultaneous connections, limited by the device's resources (embedded devices commonly support between 1 and about 16, some more). Considerations:

- Each connection has its own stream and its own Transaction ID sequence.
- Concurrent writes from different clients are applied in arrival order (last write wins). The protocol provides no locking, so clients must coordinate through application design.
- When the connection limit is reached, the server may refuse new connections or, on some implementations, close the oldest idle connection. Behavior varies by vendor.

#### Pipelining

The specification allows a client to send several requests on one connection without waiting for each response, using distinct Transaction Identifiers. Servers generally answer in order. Many embedded servers support only one outstanding request per connection, and some silently drop or delay extra requests. A client should therefore start conservatively with a single outstanding request and increase the depth only when the device's documentation confirms support.

#### Transaction Matching

The client must verify each response against its request:

- Transaction Identifier equals the value sent.
- Unit Identifier equals the value sent.
- Function code equals the request code (or the request code with bit 7 set for an exception).
- Byte count matches the requested quantity.

After a timeout, a late response may arrive later carrying the old Transaction ID. The client must discard it rather than pair it with a newer request. A repeated pattern of mismatches suggests closing and reopening the connection.

#### Unit Identifier

The Unit Identifier is echoed by the server. Direct Modbus TCP servers typically ignore it or expect `0xFF` or `0x00`; gateways use it to select the downstream serial address.

#### Stream Framing

TCP is a byte stream. A client and a server must read exactly 6 bytes of MBAP prefix, then exactly `Length` more bytes, and not assume one `recv()` returns one frame. A malformed header (nonzero Protocol ID, invalid Length) should cause the connection to be closed, since frame boundaries can no longer be located.

#### Server as Simultaneous Client

Because roles are per transaction on TCP, a device can hold a server socket on port 502 and simultaneously open client connections to other devices. Examples include a PLC that serves a SCADA system while polling remote I/O, or an IoT gateway that polls field devices and republishes values over MQTT or OPC UA.

### Gateway Behavior

A TCP-to-serial gateway is a server toward its TCP clients and a client toward its serial servers.

```mermaid
flowchart LR
    C1["TCP Client 1"] --> GW["Gateway (server on TCP, client on serial)"]
    C2["TCP Client 2"] --> GW
    GW -->|"Addr 1"| S1["Serial Server 1"]
    GW -->|"Addr 2"| S2["Serial Server 2"]
    GW -->|"Addr 3"| S3["Serial Server 3"]
```

| Gateway Function | Behavior |
| --- | --- |
| Address routing | Unit ID from the MBAP header becomes the serial address |
| Framing conversion | Strips the MBAP header and adds a CRC (or converts to ASCII/LRC), then reverses for the response |
| Serialization | Queues requests from several TCP clients because the serial line permits one transaction at a time |
| Timeout handling | Applies its own serial response timeout; returns exception 0B if the target does not answer |
| Path failure | Returns exception 0A if it cannot route the request |
| Transaction ID | Preserved for the TCP client; not visible to the serial side |

Because the gateway queues requests, the effective response time seen by a TCP client is the sum of the queue delay and the serial transaction time. Several clients each polling aggressively can saturate the serial side. The TCP client's response timeout must be longer than the gateway's serial timeout multiplied by its retry count, or the client will time out before the gateway can report exception 0B.

### Multi-Client and Redundancy Scenarios

| Scenario | Consideration |
| --- | --- |
| Two TCP clients reading the same server | Generally safe for reads; limited by the server's connection count and processing rate |
| Two TCP clients writing the same register | No locking; last write wins; design an ownership scheme |
| Redundant serial clients | Only one may transmit; an active/standby scheme with fail-over detection is required |
| Client fail-over on TCP | Standby client keeps its connection idle or reconnects on takeover; the server must have spare connection slots |
| Read-modify-write on shared bit fields | Race conditions between clients; use FC 22 (Mask Write) where supported |
| Duplicate responses after retry | The server may have executed the first request; ensure idempotent writes |

### Timing Parameters Summary

| Parameter | Owner | Serial RTU | Serial ASCII | TCP |
| --- | --- | --- | --- | --- |
| Frame delimiter | Both | 3.5 char silence | `:` and CR LF | MBAP Length |
| Inter-character gap | Receiver | 1.5 char times max | 1 s default | Not applicable |
| Response timeout | Client | Policy | Policy | Policy |
| Turnaround after broadcast | Client | 100–200 ms typical | 100–200 ms typical | Not applicable |
| Server processing time | Server | Device dependent | Device dependent | Device dependent |
| Connection management | Both | Not applicable | Not applicable | Client opens, server limits and closes |

### Security and Safety Behavior

- A Modbus server performs no authentication or authorization in the base protocol. Any client that can reach it may issue any function it supports.
- A client writing to a server assumes no confirmation of intent: a mistaken write executes exactly like a legitimate one.
- Recommended controls include network segmentation (IEC 62443 zones and conduits), industrial firewalls that filter by function code and source address, write protection on devices, TLS through Modbus/TCP Security or VPN tunnels, and monitoring for unexpected clients.
- Safety-relevant commands should not rely on a single Modbus write. Devices typically implement interlocks, range limits, and communication-loss timeouts (fail-safe states) in the server itself.

**Communication Watchdog Pattern**

A server can detect client failure with a watchdog register.

1. The client writes an incrementing counter to a watchdog holding register at a fixed interval.
2. The server expects a change within a timeout $T_{wd}$.
3. If the counter does not change, the server enters a defined safe state (stop, hold last value, or set outputs to fail-safe).

$$T_{wd} \ge k \cdot T_{write}, \qquad k \approx 3\text{ to }5$$

where $T_{write}$ is the client's write period. Implementation details are vendor specific.

### Implementation Skeletons

#### Minimal Server Handler (Python)

```python
def handle_pdu(pdu: bytes, hr: list[int]) -> bytes | None:
    """Process one request PDU against a holding register array."""
    fc = pdu[0]
    if fc == 0x03:                                  # Read Holding Registers
        if len(pdu) != 5:
            return bytes([fc | 0x80, 0x03])
        start = int.from_bytes(pdu[1:3], "big")
        qty = int.from_bytes(pdu[3:5], "big")
        if not 1 <= qty <= 125:
            return bytes([fc | 0x80, 0x03])
        if start + qty > len(hr):
            return bytes([fc | 0x80, 0x02])
        data = b"".join(v.to_bytes(2, "big") for v in hr[start:start + qty])
        return bytes([fc, len(data)]) + data
    if fc == 0x06:                                  # Write Single Register
        if len(pdu) != 5:
            return bytes([fc | 0x80, 0x03])
        addr = int.from_bytes(pdu[1:3], "big")
        val = int.from_bytes(pdu[3:5], "big")
        if addr >= len(hr):
            return bytes([fc | 0x80, 0x02])
        hr[addr] = val
        return pdu                                  # echo
    return bytes([fc | 0x80, 0x01])                 # Illegal Function
```

#### Minimal TCP Client Transaction (Python)

```python
import socket, struct

def transact(sock, tid, unit, pdu, timeout=1.0):
    sock.settimeout(timeout)
    sock.sendall(struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit) + pdu)
    head = _recv_exact(sock, 6)
    r_tid, r_pid, length = struct.unpack(">HHH", head)
    body = _recv_exact(sock, length)
    if r_pid != 0 or r_tid != tid or body[0] != unit:
        raise ValueError("response does not match request")
    resp = body[1:]
    if resp[0] & 0x80:
        raise RuntimeError(f"exception 0x{resp[1]:02X}")
    return resp

def _recv_exact(sock, n):
    buf = b""
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("closed")
        buf += chunk
    return buf
```

Both listings are illustrative skeletons. Production code needs concurrency handling, complete function support, and logging.

### Comparison of Serial and TCP Role Behavior

| Aspect | Serial (RTU/ASCII) | Modbus TCP |
| --- | --- | --- |
| Clients per network | One | Many |
| Servers per network | Up to 247 | Limited by IP network |
| Role assignment | Fixed by wiring and configuration | Per connection, per transaction |
| Outstanding requests | One | One or several (device dependent) |
| Broadcast | Address 0, no response | Not natively supported |
| Response matching | Strict order | Transaction Identifier |
| Failure detection | Timeout, CRC/LRC | Timeout, TCP connection state |
| Concurrency control | Bus arbitration by single client | None; application-level ownership |
| Diagnostics functions | FC 07, 08, 11, 12, 17 | Generally unavailable |

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| No response from one server | Wrong address, wiring, serial settings, listen-only mode | Verify address and settings; send FC 08 sub-function `0x0001` to exit listen-only |
| Responses from two devices at once | Duplicate server addresses | Assign unique addresses |
| Garbled frames after a broadcast | Next request sent before the turnaround delay | Add a 100–200 ms delay |
| Random timeouts at high polling rates | Response timeout too short or scan too fast | Increase the timeout; reduce poll rate; group registers |
| One dead device slows all polling | Full timeout on every scan | Back off polling of failed devices |
| TCP connection refused | Server connection limit reached | Reduce clients; reuse connections |
| Mismatched Transaction ID | Late reply after client timeout | Discard; close and reopen after repeated mismatches |
| Written value reverts | Device logic overrides the register | Check control mode and register ownership |
| Duplicate command execution | Retry after a write timeout | Use idempotent writes or read-back verification |
| Exception 0B behind a gateway | Serial target not responding | Check the serial side |
| Client times out before gateway exception | Client timeout shorter than gateway timeout × retries | Lengthen the client timeout |

### Best Practices

1. Treat the client as the owner of scheduling, timeouts, retries, and validation, and design them explicitly.
2. Use a single client per serial segment, and a defined redundancy scheme when fail-over is needed.
3. Size the response timeout from the computed transaction time plus the worst-case server processing time.
4. Do not retry permanent exceptions (01, 02, 03); back off on busy and transient conditions.
5. Make writes idempotent, or verify by read-back before repeating.
6. Merge contiguous registers into block reads, and separate fast and slow data.
7. Reuse persistent TCP connections, respect each server's connection and pipelining limits, and validate the Transaction ID on every response.
8. Back off polling of devices that are offline.
9. Implement a communication watchdog in servers that control physical outputs.
10. Restrict who may act as a client with network segmentation, firewalls, and TLS or VPN where supported.

**Conclusion**

Modbus behavior is defined by a strict division of labor: the client initiates and manages all timing and policy, while the server passively validates, executes, and answers, or stays silent when a frame is invalid, unaddressed, or broadcast. Serial lines enforce one client and one outstanding transaction, which makes scan time a direct function of baud rate, message size, and device count. Modbus TCP relaxes those limits by allowing multiple clients, multiple connections, and pipelined transactions matched by Transaction Identifier, but adds responsibilities for connection management and stream framing, and it provides no locking between competing clients. Since the base protocol has no unsolicited messages, authentication, or delivery guarantees for writes, dependable systems rely on well-chosen timeouts, sensible retry policies, idempotent commands, and network-level controls. Specific limits such as connection counts, pipelining depth, response times, and treatment of the Unit Identifier vary by device and vendor, so device documentation should guide the final configuration.

**Related Topics**

- Modbus RTU Frame Structure and Timing
- Modbus TCP Frame Structure and MBAP Header
- Modbus Exception Responses
- Modbus Function Codes
- Modbus Addressing and Register Mapping Conventions
- Modbus Gateways and Serial-to-Ethernet Conversion
- Polling Strategies and Scan-Time Optimization
- Client Retry, Timeout, and Back-Off Strategies
- Redundant Client Architectures for Modbus
- Modbus/TCP Security (TLS)
- Watchdog and Fail-Safe Design in Industrial Communications
## Multi Client Considerations in Modbus TCP


### Overview

Modbus TCP is a client/server protocol (historically *master/slave*). A **client** opens a TCP connection to a **server**, normally on port 502, and sends request ADUs. Each ADU is a 7-byte MBAP header (transaction ID, protocol ID, length, unit ID) followed by the PDU, which is the function code plus data. The maximum ADU is 260 bytes. The server answers each request on the same connection.

Unlike Modbus RTU, which has exactly one master per serial bus, Modbus TCP has no built-in limit of one client. Several clients (a SCADA server, a historian, an engineering laptop, a gateway, a redundant partner) can connect to one server at the same time. The protocol gives no coordination between them:

- No locking, ownership, or session concept exists at the application layer.
- No access control exists in the base protocol.
- The connection count, request queueing, and fairness are implementation-defined and vary by vendor and firmware.

Multi-client design is therefore about managing shared, scarce, uncoordinated resources: server connection slots, server CPU time, the register map, and (behind a gateway) a serial bus.

**Key Points**

- Each client has its own TCP connection, and **transaction IDs are scoped per connection**. Clients do not need to coordinate them.
- Embedded servers usually support **only a small number of simultaneous connections**. Exceeding it produces refusals, evictions, or hangs, depending on the device.
- Servers typically process requests **one at a time**, so every client's latency grows with the aggregate load.
- Modbus has **no transactional guarantees across requests**. Read-modify-write sequences from different clients race, and last-writer-wins applies.
- Behind a TCP-to-RTU gateway, all clients share **one serial bus**, so the serial side sets total throughput.
- The most robust pattern is usually a **single polling service with a cache** that fans data out to many consumers.
- Half-open connections (client crash, power loss, cable pull) can **leak server connection slots** until keepalive or idle timeouts reclaim them.
- Base Modbus TCP is unauthenticated. Access control comes from network design, firewalls, or Modbus/TCP Security (TLS).

---

### Connection Model

A TCP connection is identified by its 4-tuple (client IP, client port, server IP, server port). A server listens on one port (502) and creates one connection entry per accepted client. Two clients behind one NAT address are still distinct because their source ports differ.

The server's register map (coils, discrete inputs, input registers, holding registers) is **shared by all connections**. Connections are isolated at the transport level but not at the data level.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="100%" role="img" aria-label="Multiple clients connected to one Modbus TCP server (svg_diagram)" font-family="sans-serif">
<title>Multiple Clients Sharing One Server (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Multiple Clients Sharing One Server (svg_diagram)</text>
<rect x="30" y="60" width="170" height="56" rx="6" fill="#3b82f6" fill-opacity="0.25" stroke="currentColor" />
<text x="115" y="84" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Client A: SCADA</text>
<text x="115" y="102" text-anchor="middle" font-size="11" fill="currentColor">10.0.0.10:49152</text>
<rect x="30" y="140" width="170" height="56" rx="6" fill="#3b82f6" fill-opacity="0.25" stroke="currentColor" />
<text x="115" y="164" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Client B: Historian</text>
<text x="115" y="182" text-anchor="middle" font-size="11" fill="currentColor">10.0.0.11:50311</text>
<rect x="30" y="220" width="170" height="56" rx="6" fill="#3b82f6" fill-opacity="0.25" stroke="currentColor" />
<text x="115" y="244" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Client C: Engineering</text>
<text x="115" y="262" text-anchor="middle" font-size="11" fill="currentColor">10.0.0.12:51077</text>
<line x1="200" y1="88" x2="470" y2="108" stroke="currentColor" stroke-width="1.5" />
<line x1="200" y1="168" x2="470" y2="148" stroke="currentColor" stroke-width="1.5" />
<line x1="200" y1="248" x2="470" y2="188" stroke="currentColor" stroke-width="1.5" />
<text x="335" y="82" text-anchor="middle" font-size="11" fill="currentColor">TCP connection 1</text>
<text x="335" y="228" text-anchor="middle" font-size="11" fill="currentColor">TCP connection 3</text>
<text x="335" y="150" text-anchor="middle" font-size="11" fill="currentColor">TCP connection 2</text>
<rect x="470" y="50" width="260" height="250" rx="8" fill="#22c55e" fill-opacity="0.15" stroke="currentColor" />
<text x="600" y="72" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Modbus TCP server, port 502</text>
<text x="600" y="94" text-anchor="middle" font-size="11" fill="currentColor">Connection table (max 4 in this example)</text>
<text x="490" y="114" font-size="11" fill="currentColor">Slot 1: Client A (TID counter A)</text>
<text x="490" y="134" font-size="11" fill="currentColor">Slot 2: Client B (TID counter B)</text>
<text x="490" y="154" font-size="11" fill="currentColor">Slot 3: Client C (TID counter C)</text>
<text x="490" y="174" font-size="11" fill="currentColor">Slot 4: free</text>
<rect x="490" y="196" width="220" height="86" rx="6" fill="#f59e0b" fill-opacity="0.3" stroke="currentColor" stroke-dasharray="4 3" />
<text x="600" y="218" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Shared register map</text>
<text x="600" y="238" text-anchor="middle" font-size="11" fill="currentColor">Coils, discrete inputs,</text>
<text x="600" y="254" text-anchor="middle" font-size="11" fill="currentColor">input and holding registers</text>
<text x="600" y="272" text-anchor="middle" font-size="11" fill="currentColor">No locking between connections</text>
<text x="380" y="318" text-anchor="middle" font-size="11" fill="currentColor">Transport state is per connection; application data is shared by all clients</text>
</svg>

---

### Server Connection Limits and Slot Management

#### Why Limits Exist

Embedded Modbus servers (PLCs, drives, meters, I/O modules, protocol gateways) allocate fixed memory per TCP connection. Typical limits are small, often in the range of about 1 to 16 connections [Inference: vendor-specific, so consult the device manual]. Some devices allow only a single client. The Modbus TCP implementation guidance recognizes that servers manage multiple connections and should limit them, but the actual number, the policy when the limit is reached, and the idle behavior are all implementation choices.

#### Behavior When the Limit Is Reached

Behavior varies, and a client must be tested against each device model:

| Server behavior at limit | What the client observes | Client handling |
| --- | --- | --- |
| Refuses the connection (RST) | Immediate "connection refused" | Back off with jitter and retry |
| Accepts then closes immediately | Connect succeeds, first request fails or the socket closes | Treat as a failed connect and back off |
| Silently drops the SYN | Connect timeout | Use a bounded connect timeout and back off |
| Evicts the oldest or least-recently-used connection | An *existing* client is dropped | Existing clients see unexpected resets and reconnect, which can cause eviction ping-pong |
| Queues in the listen backlog | Connect succeeds but no replies arrive until a slot frees | Use a response timeout and back off |

Eviction policies are the most dangerous. Two clients that each reconnect immediately after being evicted can continuously kick each other out. This is another reason to bound the number of clients and to use jittered reconnection.

#### Slot Budgeting

Let $C_{max}$ be the server's connection limit, $c_k$ the connections that client $k$ holds in steady state, and $h_k$ the transient extra (half-open or lingering) connections client $k$ may leave behind during a reconnect. The server needs:

$$C_{max} \ge \sum_{k=1}^{K} \left(c_k + h_k\right)$$

If each client keeps one connection and may briefly have one stale entry on the server, then $h_k = 1$ and the budget is $2K$. Reserve at least one slot for temporary engineering or maintenance access.

**Example**

A device with $C_{max}=4$ and three permanent clients (SCADA, historian, gateway) leaves one slot for an engineer. If any permanent client crashes and reboots while its old connection is still half-open, the budget of $2 \cdot 3 = 6$ exceeds 4. Reconnect may then fail until the stale entry is reclaimed. The fixes are to enable keepalive on the server where configurable, to reduce the number of permanent clients through a polling service, or to use a device with more slots.

#### Half-Open Connections

If a client loses power or its cable is unplugged, no FIN or RST reaches the server. From the server's perspective the connection stays `ESTABLISHED` until a timeout fires. Without server-side keepalive or an application idle timeout, a connection can persist indefinitely and consume a slot.

```mermaid
sequenceDiagram
    participant A as Client A
    participant S as Server with 2 slots
    participant B as Client B
    A->>S: Connect, slot 1 used
    B->>S: Connect, slot 2 used
    Note over A: Power loss, no FIN or RST sent
    Note over S: Slot 1 stays ESTABLISHED, half-open
    A->>S: Reconnect after reboot
    S--xA: Refused or closed, no free slot
    Note over S: Idle timeout or keepalive frees slot 1
    A->>S: Retry after backoff succeeds
```

Mitigations:

- **Server side:** enable TCP keepalive or an idle-connection timeout, if the device exposes one.
- **Client side:** if the client cleanly shuts down, close the socket explicitly so the server receives a FIN.
- **Application level:** a periodic cheap request keeps healthy connections active and exposes dead ones quickly, because a failed write or timeout tells the client to reconnect. If the server enforces an idle timeout, the client must issue traffic more often than that interval or be ready to reconnect transparently.
- **Network level:** a stateful firewall in the path may also drop idle flows. Align its idle timeout with the polling and keepalive intervals.

#### More Connections Per Client Rarely Help

Opening several connections from one client to the same server to "parallelize" requests usually does not increase throughput, because the server typically processes requests one at a time. It does consume extra slots and can starve other clients. Prefer one persistent connection per client-server pair unless the device documentation explicitly supports and recommends concurrency.

---

### Transaction Identifiers and Request Matching

The transaction ID (TID) is a 2-byte field chosen by the client and echoed unchanged by the server. Its scope is **one TCP connection**. Consequences:

- Two clients may use the same TID values at the same time with no conflict, since the server tracks them per connection.
- A client matches responses to requests using the TID on that connection. A mismatch (for example a late response to a request that already timed out) must not be accepted as the answer to the current request.
- A common safe policy is to **close and reopen the connection after a response timeout**. A late reply on a reused connection could otherwise be mistaken for the response to the next request, which is especially risky if the client uses a constant or reused TID.

**Pipelining.** The TID permits several outstanding requests on one connection. Many embedded servers process strictly one request at a time, some tolerate queued requests, and some mishandle them [Inference: device-dependent]. Default to one in-flight request per connection and enable pipelining only after testing against the specific device.

**Shared connections (proxies and polling services).** If several upstream consumers share one downstream connection, the intermediary must allocate its own unique TID per downstream request and keep a map:

$$(\text{consumer connection},\ \text{consumer TID}) \rightarrow \text{downstream TID}$$

When the response arrives, it restores the consumer's original TID before replying. Without this remapping, two consumers using the same TID would be indistinguishable.

**Unit identifier.** When a client addresses a server directly, the unit ID is typically ignored or fixed (commonly 0xFF, and 0x00 on some devices). Through a TCP-to-serial gateway, the unit ID selects the downstream device (1–247) and is essential. A single connection to a gateway can carry requests for many downstream unit IDs.

---

### Server Processing Model and Latency

Most embedded servers service requests sequentially, round-robin across ready connections [Inference: typical, but implementation-specific]. From a client's perspective, every other client's traffic adds queueing delay.

#### Queueing Model

Model the server as a single-server queue with deterministic service time $S$ (seconds per request) and aggregate arrival rate $\lambda=\sum_k \lambda_k$. Utilization is:

$$\rho = \lambda S$$

Under the M/D/1 approximation (Poisson arrivals, deterministic service), the mean queueing delay is:

$$W_q = \frac{\rho\, S}{2\,(1-\rho)}$$

and the mean response time is $R = W_q + S$. Real clients poll periodically rather than randomly, and real servers have variable service time, so treat this as a planning model rather than a prediction [Inference].

**Example**

Compute the model for $S=8$ ms, with each client sending 10 requests per second:

```python
S = 8.0e-3       # service time per request, seconds
rate = 10.0      # requests per second per client

print(f"{'K':>3} {'rho':>6} {'Wq(ms)':>8} {'R(ms)':>8}")
for k in (1, 2, 4, 8, 10, 12):
    rho = k * rate * S
    if rho >= 1.0:
        print(f"{k:>3} {rho:>6.2f}  unstable")
        continue
    wq = rho * S / (2 * (1 - rho))
    print(f"{k:>3} {rho:>6.2f} {wq * 1e3:>8.2f} {(wq + S) * 1e3:>8.2f}")
```

**Output**

```text
  K    rho   Wq(ms)    R(ms)
  1   0.08     0.35     8.35
  2   0.16     0.76     8.76
  4   0.32     1.88     9.88
  8   0.64     7.11    15.11
 10   0.80    16.00    24.00
 12   0.96    96.00   104.00
```

Delay is nearly flat at low utilization and rises sharply as $\rho \to 1$. Adding the 11th or 12th client to this device costs far more than adding the 2nd. Keep aggregate utilization well below saturation (a planning margin of $\rho \le 0.5$–$0.7$ is a conservative rule of thumb [Inference]).

#### Fairness and Starvation

- A chatty client issuing large reads back to back can monopolize a server that does not schedule fairly.
- Large block reads (up to 125 registers) lengthen $S$ for everyone. Cap block sizes when latency-sensitive clients share the device.
- Rate-limit low-priority consumers such as engineering tools and trend viewers, since their poll rates are often set by a human and can exceed what the device sustains.

#### Flow Control

TCP provides backpressure. If a client stops reading responses, the server's send buffer fills and a poorly written server may block while others wait [Inference: implementation-specific]. Clients should always drain responses promptly, and monitoring tools should be run with the same discipline.

---

### Data Consistency and Write Arbitration

Modbus defines each request as an independent operation. There are no transactions, locks, or leases across requests or across clients.

#### Read Consistency

- A single multi-register read normally returns a consistent snapshot of that range **if the device implements it that way** [Inference: device-dependent].
- Reads split across several requests can return values from different instants, producing **torn** multi-word quantities (32-bit or 64-bit values, or related measurements). Read related values in one request.
- Different clients reading at different times see different snapshots, so cross-client timestamps are only approximately comparable.

#### Write Races

Two clients writing the same point race, and the last write wins. A classic hazard is a **read-modify-write** on a register that packs several independent bits or fields:

1. Client A reads register $R$ (value `0x0012`).
2. Client B reads register $R$ (value `0x0012`).
3. Client A writes `0x0013` (sets bit 0).
4. Client B writes `0x0016` (sets bit 2). It overwrites A's change, so bit 0 is lost.

**Function 0x16 (Mask Write Register)** performs the modification **inside the server** in one request, which avoids the client-side race for that register:

$$\text{Result} = (\text{Current} \wedge \text{And\_Mask}) \vee (\text{Or\_Mask} \wedge \neg \text{And\_Mask})$$

**Example**

Reference address 4, And_Mask `0x00F2`, Or_Mask `0x0025`, current value `0x0012`:

- $\text{Current} \wedge \text{And\_Mask} = \texttt{0x12}$
- $\text{Or\_Mask} \wedge \neg \text{And\_Mask} = \texttt{0x25} \wedge \texttt{0x0D} = \texttt{0x05}$
- Result $=\texttt{0x12} \vee \texttt{0x05} = \texttt{0x0017}$

```text
Request : 00 07  00 00  00 08  01  16  00 04  00 F2  00 25
          TID    PID    LEN    UID FC  ref    AND    OR
Response: echo of the request
```

Atomicity of FC 0x16 depends on the server implementation, and not every device supports the function [Inference: device-dependent]. Where it is unsupported, use separate coils (FC 0x05 writes one coil per request) or designate a single writer for the register.

For single-bit control, prefer **one coil per command** over bits packed in a register, because writing a coil does not touch neighboring points.

#### Arbitration Patterns

| Pattern | Description | Notes |
| --- | --- | --- |
| Single-writer principle | Exactly one client (or the polling service) is authorized to write each point. Others are read-only | Simplest and most robust. Enforce with firewall function-code filtering or application policy |
| Command mailbox | Clients write to a command register. Device logic validates it and clears it | Requires device-side logic |
| Sequence and echo | Client writes a command plus a sequence number. The device echoes the sequence number in a status register when it has acted | Lets a client confirm that *its* command was applied. Needs device support |
| Ownership register | Device logic grants control to one client ID at a time, and others' commands are ignored | Modbus has no compare-and-swap, so arbitration must live in the device or an external coordinator [Inference] |
| Write-through service | All clients send requests to a service that serializes, validates, and audits writes | Central point for authorization and logging |

#### Safety-Relevant Writes

For commands that affect safety or equipment (start/stop, setpoints, mode changes):

- Prefer one authorized writer and a clear operating-mode concept (for example local, remote, maintenance).
- Use heartbeat or watchdog registers where the device supports them, so that loss of the controlling client leads to a defined safe state. Behavior is device-specific.
- Do not periodically re-write unchanged setpoints from several clients. Redundant writes add load and can overwrite changes made by an operator.
- Treat Modbus as unsafe for safety functions by itself. Safety interlocks belong in dedicated, certified safety systems.

---

### Gateways and Multi-Client Fan-In

A TCP-to-RTU gateway acts as the **single serial master** for the downstream bus and as a TCP server for any number of upstream clients. It converts each TCP request into an RTU request, waits for the downstream reply, and converts it back.

Key properties:

- The serial bus handles one transaction at a time, so concurrent TCP clients are **serialized** at the gateway.
- Gateways typically limit upstream connections to a small number and may maintain an internal request queue [Inference: vendor-specific].
- Some gateways offer optional response caching, preloaded mapping, or "poll and serve" modes in which the gateway polls the serial devices itself and answers TCP clients from its cache. These behave like the polling-service pattern described below, but implementation details differ by vendor.
- The gateway must route by unit ID, so clients need to use the correct unit IDs for downstream devices.
- Gateways report problems with exception 0x0A (Gateway Path Unavailable) and 0x0B (Gateway Target Device Failed to Respond).

#### Timeout Sizing

If $K$ clients each have one request outstanding and the gateway queues them FIFO, the worst-case wait for the last client in the queue is approximately:

$$W_{max} \approx K \cdot T_{serial,max}$$

where $T_{serial,max}$ is the longest serial transaction time including downstream timeouts. A client's response timeout must exceed this, plus margin.

**Example**

Five clients, a 60 ms worst-case serial transaction, and a client response timeout of 250 ms: the fifth queued request can wait about $5 \times 60 = 300$ ms, exceeding the timeout. The client logs a failure, may reconnect, and adds more load. The result is a feedback loop. Set client timeouts above $W_{max}$, or reduce the number of upstream clients.

A single dead downstream device is worse. If it consumes a full serial timeout (say 1000 ms) on every request, every client's queue grows by that amount per request to the dead unit. Gateways and clients should apply **per-device backoff** so a dead unit costs a timeout only occasionally rather than on every poll.

#### Capacity Sharing

Total serial throughput is fixed by baud rate, frame format, device turnaround times, and block sizes. Adding TCP clients does not add serial capacity. If the sum of all clients' requested rates exceeds the serial bus capacity, requests queue and latency grows until timeouts occur. Aggregate demand across all clients is what must fit, so budget it centrally.

---

### Architecture Patterns

#### Direct Multi-Client

Each consumer connects directly to the device.

- Pros: no extra component, lowest latency at low load.
- Cons: connection slots and server CPU shared uncontrolled, duplicated polling traffic, inconsistent snapshots between clients, no central policy.
- Use when: the device supports enough connections, the number of clients is small and fixed, and load is well within capacity.

#### Polling Service with Cache (Fan-Out)

One service owns the connection (or one connection per device) and polls on a schedule. It stores the latest value, quality, and timestamp. Consumers read from the cache through a protocol designed for many readers (for example a Modbus TCP server presented by the service, OPC UA, MQTT, or a REST/database interface).

```mermaid
flowchart LR
    D["Field device<br/>limited connections"] --- P["Polling service<br/>one connection"]
    P --> C[("Cache<br/>value, quality, timestamp")]
    C --> H[HMI]
    C --> HI[Historian]
    C --> G[Gateway or cloud]
    W[Authorized writers] --> P
```

- Pros: device load is independent of the number of consumers, one snapshot semantics, central write policy and audit, one place to implement backoff and quality.
- Cons: extra hop adds latency (up to one poll period of staleness), the service is a single point of failure unless made redundant.

#### Modbus Proxy or Multiplexer

A proxy accepts many client connections and forwards requests over one (or a few) downstream connections, remapping TIDs and optionally caching read responses for a short time.

- Pros: transparent to existing clients, reduces device connections.
- Cons: must serialize or carefully pipeline downstream requests, must handle timeouts and late responses correctly, and cache lifetimes introduce staleness [Inference: depends on configuration].

#### Pattern Selection

| Situation | Suggested pattern |
| --- | --- |
| 1–2 stable clients and a capable device | Direct |
| Device allows few connections, many consumers | Polling service with cache |
| Legacy clients that cannot change | Proxy with TID remapping |
| Serial devices behind a gateway | Polling service (or gateway cache mode) so that serial load does not scale with clients |
| Safety-critical writes | Single authorized writer, with a write-through service if multiple operators exist |

---

### Redundancy and Failover

Redundant SCADA or controller pairs are a common reason for multiple clients. Modbus defines no redundancy mechanism, so it is built outside the protocol.

- **Hot standby, connected:** The standby also holds a connection and polls (often at a reduced rate). Failover is fast, but the standby consumes a slot and server capacity.
- **Warm or cold standby, connect on takeover:** The standby connects only when it takes over. This saves slots but delays failover by the connect time, and risks stale-slot problems if the failed primary left a half-open connection.
- **Standby read-only:** Only the active node issues writes, and the standby just reads. This removes dual-writer risk.
- **Split-brain:** If both nodes believe they are active, both may write conflicting commands. Prevent it with an independent arbitration mechanism (heartbeat link, quorum, or external coordinator), and with a hold-off before a standby starts writing.
- **IP takeover:** Some systems move a virtual IP to the active node. Existing server-side connections tied to the old node may remain half-open until reclaimed, so budget slots accordingly.
- **Network redundancy** (ring or parallel network protocols) protects the path but does not change the client count or the server's connection limits.

Include the standby node in the slot budget $C_{max} \ge \sum (c_k + h_k)$.

---

### Connection Lifecycle: Keepalive, Reconnect, Jitter

#### Socket Options

Disable Nagle's algorithm so small requests are sent immediately, enable keepalive so dead peers are detected, and optionally set a user timeout so unacknowledged data fails in bounded time (Linux-specific options shown):

```python
import socket

def tune(sock: socket.socket) -> None:
    sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
    sock.setsockopt(socket.SOL_SOCKET, socket.SO_KEEPALIVE, 1)
    if hasattr(socket, "TCP_KEEPIDLE"):            # Linux
        sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPIDLE, 30)    # idle seconds before probes
        sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPINTVL, 10)   # seconds between probes
        sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPCNT, 3)      # failed probes before drop
    if hasattr(socket, "TCP_USER_TIMEOUT"):        # Linux
        sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_USER_TIMEOUT, 10000)  # milliseconds
```

Option names and availability differ by operating system.

#### Reconnect with Jittered Backoff

After a power outage or network event, every client tries to reconnect at once, which can exceed the server's connection limit and trigger the refusal and eviction behaviors described earlier. Spread reconnect attempts with exponential backoff and **full jitter**:

$$d_n = \text{random}\left(0,\ \min\left(d_{cap},\ d_{base} \cdot 2^{n}\right)\right)$$

where $n$ is the consecutive failure count, $d_{base}$ the initial delay, and $d_{cap}$ the maximum delay.

**Example**

A single-connection client with one request in flight, TID matching, and jittered reconnect:

```python
import asyncio
import random
import socket
import struct


def tune(sock):
    sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
    sock.setsockopt(socket.SOL_SOCKET, socket.SO_KEEPALIVE, 1)


class ModbusLink:
    def __init__(self, host, port=502, timeout=1.0, connect_timeout=2.0):
        self.host, self.port = host, port
        self.timeout, self.connect_timeout = timeout, connect_timeout
        self._reader = self._writer = None
        self._tid = 0
        self._fails = 0
        self._lock = asyncio.Lock()          # one request in flight per connection

    async def _ensure(self):
        if self._writer is not None:
            return
        if self._fails:
            cap = min(30.0, 0.5 * 2 ** self._fails)
            await asyncio.sleep(random.uniform(0, cap))      # full jitter
        try:
            self._reader, self._writer = await asyncio.wait_for(
                asyncio.open_connection(self.host, self.port), self.connect_timeout)
            tune(self._writer.get_extra_info("socket"))
            self._fails = 0
        except (asyncio.TimeoutError, OSError):
            self._fails += 1
            raise

    def _drop(self):
        if self._writer is not None:
            self._writer.close()
        self._reader = self._writer = None
        self._fails += 1

    async def transact(self, unit, pdu):
        async with self._lock:
            await self._ensure()
            self._tid = (self._tid + 1) & 0xFFFF
            adu = struct.pack(">HHHB", self._tid, 0, len(pdu) + 1, unit) + pdu
            try:
                self._writer.write(adu)
                await self._writer.drain()
                hdr = await asyncio.wait_for(self._reader.readexactly(7), self.timeout)
                tid, pid, length, _uid = struct.unpack(">HHHB", hdr)
                body = await asyncio.wait_for(self._reader.readexactly(length - 1), self.timeout)
            except (asyncio.TimeoutError, OSError, asyncio.IncompleteReadError):
                self._drop()      # a late reply must never be matched to a later request
                raise
            if tid != self._tid or pid != 0:
                self._drop()
                raise ConnectionError("transaction ID or protocol ID mismatch")
            return body

    async def read_holding(self, unit, start, count):
        body = await self.transact(unit, struct.pack(">BHH", 0x03, start, count))
        if body[0] & 0x80:
            raise RuntimeError(f"Modbus exception 0x{body[1]:02X}")
        return list(struct.unpack(f">{body[1] // 2}H", body[2:2 + body[1]]))
```

Design notes:

- The lock ensures a single in-flight request per connection, which is the safest default.
- Any timeout closes the connection, which prevents a late reply from being matched to the wrong request.
- Backoff state is per link, so a server that is down does not receive a connection attempt every poll interval from every client.
- Per-unit backoff (for gateway scenarios) should be layered on top, so one dead downstream device does not stall requests to healthy ones.

---

### Security and Access Control

Base Modbus TCP has no authentication, authorization, or encryption. Any host that can reach port 502 can read and, by default, write. With several clients, access control is a deliberate design task:

- **Network segmentation:** place devices on a control network and expose only the polling service or a controlled zone boundary to other networks.
- **Allowlists:** permit only known client addresses to reach port 502.
- **Function-code filtering:** industrial firewalls and deep-packet-inspection devices can allow read functions (0x01–0x04) from monitoring clients and permit write functions (0x05, 0x06, 0x0F, 0x10, 0x16, 0x17) only from authorized clients.
- **Connection limiting:** a Linux-based firewall or gateway in the path can cap simultaneous connections per source address, preventing one host from consuming all slots (unauthorized access or a misbehaving client):

```text
  iptables -A FORWARD -p tcp -d 192.168.10.20 --dport 502 \
    -m connlimit --connlimit-above 2 --connlimit-mask 32 \
    -j REJECT --reject-with tcp-reset
```

The address is an example, and the rule applies to new connections traversing the firewall.

- **Rate limiting:** limit request rates from low-priority clients so they cannot degrade critical polling.
- **Modbus/TCP Security:** wraps Modbus in TLS (TLS 1.2 or later), typically on port 802, with mutual authentication using X.509 certificates and optional role-based authorization carried in the client certificate. Each client then has an identity the server can authorize. It requires server and client support, certificate lifecycle management, and extra handshake cost, which persistent connections amortize. Many existing devices do not support it, in which case a TLS-terminating proxy or gateway in front of the device is a common alternative [Inference: deployment-specific].
- **Denial of service:** connection exhaustion is trivial against devices with few slots. A single unauthorized or malfunctioning client can lock out legitimate ones, so protect the segment.

---

### Diagnostics and Validation

#### Observing Connections and Traffic

- **Server-side or gateway-side socket state** (Linux example): list established connections to port 502 and count them.

```text
  ss -tn state established '( sport = :502 )'
```

- **Wireshark:** use the display filter `mbtcp` for Modbus TCP, `tcp.port == 502` for all traffic, and compare `mbtcp.trans_id` values to match requests and responses. Look for TCP resets, retransmissions, zero-window conditions, and long gaps between request and response.
- **Device diagnostics:** many devices expose connection counts, rejected-connection counters, and error counters through a web page, SNMP, or vendor registers. Check the manual.
- **Client-side metrics:** per-connection response times (P50/P95/P99), timeout and reconnect counts, and the age of data in the cache.

#### Test Plan

1. **Connection limit:** connect clients one by one until the device refuses. Record the limit, the failure mode, and whether existing connections are affected.
2. **Eviction behavior:** open connection $C_{max}+1$ and check whether an existing client is dropped.
3. **Half-open recovery:** disconnect a client by pulling its cable or cutting power (rather than closing cleanly), then measure how long the server takes to free the slot.
4. **Load scaling:** run $K=1,2,4,8,\ldots$ clients at production poll rates and record latency against the queueing model.
5. **Reconnect storm:** restart all clients simultaneously and check that jittered backoff recovers without prolonged lockout.
6. **Write races:** write the same register from two clients under load and verify the intended arbitration (single-writer enforcement, FC 0x16 behavior where supported).
7. **Gateway timeouts:** with $K$ clients, take a downstream serial device offline and verify that healthy devices keep their expected latency.

---

### Design Checklist

1. Obtain the device's maximum connection count, behavior at the limit, idle timeout, and keepalive settings from documentation and testing.
2. Count every client, including redundant partners and maintenance access, and budget slots using $C_{max} \ge \sum (c_k + h_k)$.
3. Prefer a polling service with a cache whenever more than a few consumers need the same data.
4. Use one persistent connection per client-server pair, one request in flight by default.
5. Enable TCP_NODELAY and keepalive, and close connections cleanly on shutdown.
6. Reconnect with exponential backoff and full jitter.
7. Set response timeouts above the worst-case queueing delay, and close the connection after a timeout.
8. Cap block sizes and request rates so aggregate utilization $\rho$ stays well below 1.
9. Assign a single writer per point, use FC 0x16 or separate coils for bit-level writes, and avoid client-side read-modify-write.
10. Apply network segmentation, allowlists, and function-code filtering, and use Modbus/TCP Security where devices support it.
11. Behind gateways, budget the aggregate request rate against the serial bus capacity and apply per-device backoff.
12. Monitor connection counts, latency percentiles, reconnect rates, and data age continuously.

### Common Pitfalls

- Letting every application (HMI, historian, engineering tools, scripts) connect directly to a device that supports only a few connections.
- Assuming a clean disconnect always happens, which leaves half-open entries that block reconnects.
- Reconnecting immediately and in lockstep after an outage, causing refusal or eviction loops.
- Treating a timeout as "try again on the same socket" and then matching a late response to the wrong request.
- Using the same constant TID everywhere, and sharing one connection between consumers without TID remapping.
- Read-modify-write of packed bit registers from more than one client.
- Periodic re-writing of unchanged setpoints from several clients.
- Sizing gateway timeouts for one client when several clients queue behind each other.
- Ignoring the standby or redundant partner when counting connections.
- Exposing port 502 broadly because "the protocol is read-only in practice."
- Assuming that pipelining or multiple connections will speed up a server that processes requests one at a time.

---

**Conclusion**

Modbus TCP lets many clients talk to one server, but it supplies no mechanism to manage them. Connections, CPU time, the register map, and (behind a gateway) the serial bus are shared resources that must be budgeted and protected by design. Transaction IDs are per-connection and need no cross-client coordination, but connection slots, server latency, write conflicts, half-open connections, and reconnect storms do. The most reliable approach is to minimize the number of clients that touch the device, usually through a polling service with a cache, to enforce a single-writer discipline, to tune timeouts and reconnect behavior, and to restrict access at the network level. Because connection limits, scheduling, atomicity, and gateway behavior vary by vendor and firmware, validate every assumption with the specific devices under realistic load.

**Related Topics**

- Modbus TCP MBAP header, transaction handling, and pipelining behavior
- Modbus TCP-to-RTU gateways, serial servers, and routing by unit ID
- Polling strategies, scan classes, and request scheduling
- Modbus/TCP Security (TLS), certificates, and role-based authorization
- Industrial firewalls and deep packet inspection for Modbus function-code filtering
- Redundant controller and SCADA architectures and failover arbitration
- TCP tuning for industrial devices (keepalive, user timeout, Nagle, retransmission)
- Register map design for atomic multi-field data and command mailboxes
- Protocol alternatives for many-consumer data distribution (OPC UA, MQTT Sparkplug B)
- Protocol analysis and troubleshooting with Wireshark and network taps
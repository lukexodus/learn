## Socket Programming with TCP and UDP


### Overview

Socket programming in a PLC means using a controller's TCP/IP stack directly to exchange raw byte streams or datagrams with another network endpoint. The endpoint may be a barcode reader, vision system, robot, label printer, weigh scale, MES/SCADA gateway, or another PLC. Standardized industrial protocols (Modbus TCP, EtherNet/IP, PROFINET, OPC UA) are themselves built on sockets. Direct socket programming is used when the peer speaks a custom, ASCII, or vendor-specific protocol that no built-in driver covers.

PLC socket programming differs from PC socket programming in four ways:

- **Cyclic execution:** Application logic runs inside a scan cycle, so socket operations are exposed as asynchronous function blocks or instructions that complete over many scans.
- **No blocking calls:** A blocking `recv()` would stall the scan, so every operation is a polled or edge-triggered state machine.
- **Fixed resources:** Connection counts, buffer sizes, and port numbers are limited and often statically configured.
- **Vendor-specific APIs:** There is no portable BSD socket API across PLC brands, so the same concepts map onto different instruction sets.

**Key Points**

- A socket endpoint is identified by protocol, IP address, and port. A TCP connection is identified by the 5-tuple (protocol, local IP, local port, remote IP, remote port).
- TCP provides a reliable, ordered byte stream with no message boundaries, so the application must implement framing.
- UDP provides unreliable, unordered datagrams with preserved message boundaries, so the application must tolerate loss, duplication, and reordering.
- PLC socket function blocks must be called every scan. Their state is advanced by the PLC's communication subsystem, not by your logic alone.
- Exact instruction names, limits, and status codes vary by vendor, model, and firmware. Always verify against the manual for your controller.

### Socket Fundamentals

A socket is an operating-system abstraction for one end of a network communication channel. Its lifecycle follows the classic BSD model:

| Role | TCP lifecycle | UDP lifecycle |
| --- | --- | --- |
| Server (passive) | create → bind → listen → accept → recv/send → close | create → bind → recvfrom/sendto → close |
| Client (active) | create → connect → send/recv → close | create → (optional bind) → sendto/recvfrom → close |

**Client and server roles.** The PLC can act as either:

- **PLC as TCP client:** The PLC initiates the connection to a device server, such as a camera or printer listening on a known port.
- **PLC as TCP server:** The PLC listens on a local port and a PC, robot, or MES connects to it.
- **UDP:** There is no connection, so "client" and "server" only describe who sends first. A UDP peer binds a local port to receive and specifies the remote address on each send.

**Ports.**

- Well-known ports (0–1023) are reserved for standard services.
- Registered ports are 1024–49151.
- The dynamic/ephemeral range is 49152–65535 (IANA).
- PLC vendors reserve specific ports for system services such as PROFINET, S7 communication, web servers, and OPC UA. Choose application ports outside the vendor's documented reserved list. For example, Siemens publishes a list of ports unavailable to Open User Communication.

**TCP vs UDP comparison**

| Property | TCP | UDP |
| --- | --- | --- |
| Connection | Connection-oriented (3-way handshake) | Connectionless |
| Reliability | Acknowledged, retransmitted | None |
| Ordering | Guaranteed in-order | Not guaranteed |
| Message boundaries | None (byte stream) | Preserved (one send = one datagram) |
| Flow/congestion control | Yes | No |
| Header size | 20 bytes minimum | 8 bytes |
| Broadcast/multicast | No | Yes |
| Typical PLC use | Commands, recipes, transactional exchange, reliable data transfer | Discovery, high-rate telemetry, time-sync-like or heartbeat messages, broadcast |

### Protocol Layering and Frame Overhead

Each application payload is wrapped in transport, network, and link headers. The overhead matters for small PLC messages, which are often only a few bytes.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 250" width="780" height="250" role="img" aria-label="Ethernet Frame Encapsulation for UDP and TCP (svg_diagram)">
<title>Ethernet Frame Encapsulation for UDP and TCP (svg_diagram)</title>
<rect width="780" height="250" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Ethernet Frame Encapsulation (svg_diagram)</text>
<text x="30" y="55" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">UDP datagram</text>
<rect x="30" y="62" width="110" height="50" fill="#e0e0e0" stroke="#333333" />
<text x="85" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Preamble+SFD</text>
<text x="85" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">8 B</text>
<rect x="140" y="62" width="120" height="50" fill="#cfe2ff" stroke="#333333" />
<text x="200" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Ethernet header</text>
<text x="200" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">14 B</text>
<rect x="260" y="62" width="110" height="50" fill="#d1f0d1" stroke="#333333" />
<text x="315" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IPv4 header</text>
<text x="315" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">20 B</text>
<rect x="370" y="62" width="100" height="50" fill="#ffe8b3" stroke="#333333" />
<text x="420" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">UDP header</text>
<text x="420" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">8 B</text>
<rect x="470" y="62" width="130" height="50" fill="#f3d1ff" stroke="#333333" />
<text x="535" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Payload</text>
<text x="535" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">L bytes</text>
<rect x="600" y="62" width="70" height="50" fill="#cfe2ff" stroke="#333333" />
<text x="635" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">FCS</text>
<text x="635" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">4 B</text>
<rect x="670" y="62" width="80" height="50" fill="#e0e0e0" stroke="#333333" />
<text x="710" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IFG</text>
<text x="710" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">12 B</text>
<text x="30" y="145" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">TCP segment</text>
<rect x="30" y="152" width="110" height="50" fill="#e0e0e0" stroke="#333333" />
<text x="85" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Preamble+SFD</text>
<text x="85" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">8 B</text>
<rect x="140" y="152" width="120" height="50" fill="#cfe2ff" stroke="#333333" />
<text x="200" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Ethernet header</text>
<text x="200" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">14 B</text>
<rect x="260" y="152" width="110" height="50" fill="#d1f0d1" stroke="#333333" />
<text x="315" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IPv4 header</text>
<text x="315" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">20 B</text>
<rect x="370" y="152" width="100" height="50" fill="#ffd0b3" stroke="#333333" />
<text x="420" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">TCP header</text>
<text x="420" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">20 B</text>
<rect x="470" y="152" width="130" height="50" fill="#f3d1ff" stroke="#333333" />
<text x="535" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Payload</text>
<text x="535" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">L bytes</text>
<rect x="600" y="152" width="70" height="50" fill="#cfe2ff" stroke="#333333" />
<text x="635" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">FCS</text>
<text x="635" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">4 B</text>
<rect x="670" y="152" width="80" height="50" fill="#e0e0e0" stroke="#333333" />
<text x="710" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IFG</text>
<text x="710" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">12 B</text>
<text x="390" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Wire overhead: UDP = 66 B, TCP = 78 B (no options). Minimum Ethernet payload = 46 B (padded).</text>
</svg>

**Payload efficiency.** With $L$ as the application payload in bytes, the IP + transport header is 28 bytes for UDP or 40 bytes for TCP without options. The 46-byte minimum Ethernet payload and 38 bytes of per-frame Ethernet overhead (preamble/SFD 8, header 14, FCS 4, inter-frame gap 12) also apply:

$$\eta_{UDP}=\frac{L}{\max(L+28,\,46)+38}$$



$$\eta_{TCP}=\frac{L}{\max(L+40,\,46)+38}$$

Time on the wire for one frame at link rate $R$ (bits per second):

$$t_{frame}=\frac{8\,N_{wire}}{R}$$

**Example (small payload)**

For $L=16$ bytes over 100 Mbit/s Ethernet:

- **UDP:** $\max(44,46)+38=84$ bytes on the wire, so $\eta_{UDP}=16/84\approx19.0\%$ and $t_{frame}=672/10^{8}\approx6.72\ \mu s$.
- **TCP:** $\max(56,46)+38=94$ bytes on the wire, so $\eta_{TCP}=16/94\approx17.0\%$. Acknowledgement segments add further frames.

At these scales network bandwidth is almost never the limit. Scan time, stack processing, and application design dominate latency.

**Maximum payload without fragmentation.** With a 1500-byte Ethernet MTU:

$$L_{max,UDP}=1500-20-8=1472\ \text{bytes}$$



$$MSS_{TCP}=1500-20-20=1460\ \text{bytes}$$

PLC instructions may impose lower or different per-call limits. For example, Siemens documents distinct maximum lengths for TCP-type and UDP-type send instructions, and these are [Inference] firmware-dependent. Check your CPU's manual.

### TCP Behavior Relevant to PLCs

**Connection establishment and teardown**

```mermaid
sequenceDiagram
    participant PLC as PLC (TCP Client)
    participant DEV as Device (TCP Server)
    PLC->>DEV: SYN
    DEV->>PLC: SYN-ACK
    PLC->>DEV: ACK
    Note over PLC,DEV: Connection established (connect instruction reports done)
    PLC->>DEV: Request frame (send instruction)
    DEV->>PLC: ACK
    DEV->>PLC: Response frame
    PLC->>DEV: ACK (receive instruction reports new data)
    PLC->>DEV: FIN
    DEV->>PLC: ACK
    DEV->>PLC: FIN
    PLC->>DEV: ACK
```

**Stream semantics.** TCP delivers bytes, not messages. Two sends of 10 bytes each may arrive as one read of 20 bytes, two reads of 10, or reads of 7 and 13. A single large send may arrive in several pieces. The application must reassemble messages using framing (see the framing section below). Never assume one receive completion equals one application message.

**Receive modes in PLC instructions.** Many PLC receive blocks offer two modes:

- **Fixed-length mode:** The block completes only when exactly the requested number of bytes has been collected. This is convenient for fixed-size records, but if the peer sends fewer bytes it waits indefinitely.
- **Ad-hoc (variable-length) mode:** The block completes with whatever bytes are available, up to the buffer size. This requires your own framing logic.

**Connection state hazards**

- **Half-open connections:** If a peer loses power or a cable is unplugged, the surviving side may not learn of it for a long time, because TCP sends nothing on an idle connection. TCP keepalive intervals are often hours by default on general-purpose stacks, and whether a PLC exposes keepalive tuning varies by platform. Use application-level heartbeats for dependable detection.
- **Retransmission delay:** When a segment is not acknowledged, TCP retransmits with exponential backoff, so a failed link may take seconds to minutes to be reported as an error. Behavior varies by stack, so apply application-level response timeouts.
- **Stale connection resources:** On many PLCs, a connection ID remains allocated until explicitly disconnected. Re-issuing a connect on an ID still in use typically returns an error. Always run the disconnect step before reconnecting.
- **Nagle's algorithm and delayed ACK:** Writing a message in several small pieces can trigger Nagle coalescing against delayed acknowledgements, which on general-purpose stacks produces stalls of tens to hundreds of milliseconds. Send each complete message in a single send call. On PC peers, set `TCP_NODELAY`. Whether a PLC allows setting it varies by platform.
- **Reconnect storms:** A tight reconnect loop wastes PLC connection resources and can leave peers in `TIME_WAIT` or exhaust their accept backlogs. Use a retry delay.

### UDP Behavior Relevant to PLCs

- **Datagram semantics:** One send produces one datagram, and one receive returns exactly one datagram. If the receive buffer is smaller than the datagram, data may be truncated or the call may fail, depending on the platform.
- **No delivery guarantees:** Datagrams may be lost, duplicated, or reordered. Network congestion, switch buffer overflow, or a PLC receive queue overflow can cause drops silently.
- **Optional checksum in IPv4:** A sender is allowed to disable the UDP checksum in IPv4. For protection against corruption, include an application-level CRC.
- **Receive queue depth:** A PLC that scans slowly while the peer sends fast can lose datagrams because the stack queue is small. Poll the receive block every scan and keep payloads small.
- **Broadcast and multicast:** UDP supports sending one datagram to all hosts on a subnet (broadcast) or to a group (multicast). Support in PLC instructions varies. Many Open User Communication UDP implementations allow broadcast addresses and some support multicast, but verify this for your platform.
- **Addressing per datagram:** Because there is no connection, the destination IP and port are given on each send and the source IP and port are reported on each receive.

### Choosing TCP or UDP

| Requirement | Prefer | Reason |
| --- | --- | --- |
| Recipes, job data, commands that must not be lost | TCP | Reliable, ordered delivery |
| Barcode readers, scanners, printers, robots (usually TCP servers) | TCP | Device protocols are generally TCP-based |
| Periodic status/telemetry where the newest value matters more than every value | UDP | Lost samples are replaced by the next one |
| Device discovery, broadcast announcements | UDP | Supports broadcast and multicast |
| Small request/response where the peer retries | UDP | Lower overhead, no connection state |
| Large transfers (more than the per-call limit) | TCP | Segmentation and flow control handled by the stack |
| Safety-critical functions | Neither | Use certified safety protocols (for example PROFIsafe or CIP Safety). Raw sockets provide no safety integrity. |

### Platform Instruction Mapping

[Unverified] Exact names, parameters, and limits depend on controller family and firmware. Confirm against the vendor's documentation.

| Concept | Siemens S7-1200/1500 (Open User Communication) | Beckhoff TwinCAT (Tc2_TcpIp) | CODESYS (SysSocket library) | Rockwell Logix (Socket Object via MSG) |
| --- | --- | --- | --- | --- |
| Establish connection | `TCON` (or `TSEND_C`/`TRCV_C` combined) | `FB_SocketConnect` (client), `FB_SocketListen` + `FB_SocketAccept` (server) | `SysSockCreate`, `SysSockConnect`, `SysSockBind`, `SysSockListen`, `SysSockAccept` | Socket Create, Bind, Listen, Accept, Connect services |
| TCP send | `TSEND` | `FB_SocketSend` | `SysSockSend` | Socket Write |
| TCP receive | `TRCV` | `FB_SocketReceive` | `SysSockRecv` | Socket Read |
| UDP send | `TUSEND` | `FB_SocketUdpSendTo` | `SysSockSendTo` | Write with address (service variant) |
| UDP receive | `TURCV` | `FB_SocketUdpReceiveFrom` | `SysSockRecvFrom` | Read with address (service variant) |
| Close | `TDISCON` | `FB_SocketClose`, `FB_SocketCloseAll` | `SysSockClose` | Socket Delete |
| Socket creation (UDP) | `TCON` with UDP connection type | `FB_SocketUdpCreate` | `SysSockCreate` with datagram type | Socket Create |

Other platforms follow the same pattern. Mitsubishi MELSEC uses socket communication instructions such as `SP.SOCOPEN`, `SP.SOCSND`, and `SP.SOCRCV`, and Omron NJ/NX uses socket service function blocks such as `SktTCPConnect`, `SktSend`, `SktReceive`, and `SktUDPCreate`.

### Application-Layer Framing and Data Encoding

TCP needs framing. UDP datagrams are naturally framed, but protocol designers still add structure for validation.

**Framing strategies**

| Strategy | Description | Pros | Cons |
| --- | --- | --- | --- |
| Fixed length | Every message has the same size | Simplest, matches fixed-length receive modes | Wasteful, inflexible |
| Delimiter-terminated | Message ends with CR, LF, CR+LF, or ETX | Human-readable, common in ASCII devices | Payload must not contain the delimiter or must be escaped |
| Length-prefixed | A header field states the body length | Binary-safe, efficient | Needs resynchronization logic if corrupted |
| Start/length/end with CRC | STX + length + body + CRC + ETX | Robust, resynchronizable | More parsing code |
| Tag-length-value | Self-describing fields | Extensible | Heavier parsing |

**Example frame specification (custom binary protocol)**

| Offset | Size (bytes) | Field | Notes |
| --- | --- | --- | --- |
| 0 | 1 | STX | `0x02` |
| 1 | 2 | Length | Number of bytes from Command ID through CRC, big-endian |
| 3 | 2 | Command ID | Application-defined |
| 5 | 2 | Sequence number | For request/response matching and UDP duplicate detection |
| 7 | N | Payload | Application data |
| 7+N | 2 | CRC-16 | Algorithm fixed by the protocol definition |
| 9+N | 1 | ETX | `0x03` |

Here Length is $N+6$, and total frame size is $1+2+(N+6)+1=N+10$ bytes.

**Stream parsing algorithm (TCP)**



```
append received bytes to rxStream buffer
loop:
    discard bytes until STX is found (resynchronize)
    if buffered bytes < 3: wait for more data
    len = big-endian UInt at offset 1
    if len > MAX_LEN: drop the STX byte and resynchronize
    if buffered bytes < len + 4: wait for more data
    verify ETX position and CRC
    if valid: deliver frame to application, remove len + 4 bytes
    else: drop the STX byte and resynchronize
```

**Byte order (endianness).** Network byte order is big-endian. Siemens S7 CPUs store multi-byte values in big-endian order, so values can usually be copied into a send buffer without swapping. Many other controllers (typically x86 or ARM based runtimes such as TwinCAT and CODESYS) store values little-endian and need explicit byte swapping to match a big-endian protocol. Floating-point values (REAL/LREAL) follow the same rule. Document the byte order in the protocol definition and test with known values.

**Strings and structures**

- **Text encoding:** Most device protocols use ASCII. PLC STRING types contain length bytes (Siemens `STRING` has two header bytes: maximum length and current length). Do not send the internal header, only the characters.
- **Struct alignment:** PLC structures may be padded or aligned differently from the wire format. Build the transmit buffer byte by byte or field by field using explicit serialization (for example, `Serialize`/`Deserialize`, `MOVE_BLK`, or pointer-based copy) rather than sending a raw structure.
- **Optimized memory access:** On Siemens, data blocks with optimized access have no defined layout and constraints apply to how they are referenced by communication instructions. Use arrays of `Byte` for buffers.

### Asynchronous Communication Model in PLCs

Socket instructions complete asynchronously, spanning many scans, and are controlled through handshake signals (typically `REQ`/`DONE`/`BUSY`/`ERROR`/`STATUS`).

**Rules for reliable design**

1. **Call every instance every scan.** An asynchronous block only advances while it is being called. Placing a call inside one branch of a `CASE` statement can freeze an in-flight job when the state changes. Call all communication blocks unconditionally and drive their trigger inputs from state flags.
2. **Treat completion outputs as short-lived.** `DONE`, `NDR`, and `ERROR` pulses may be valid for only a single scan. Handle them in the scan where they appear.
3. **Latch error information.** Copy `STATUS` into your own variable when `ERROR` is seen.
4. **Use a state machine.** One state per phase: idle, connect, connected, sending, disconnect, fault/retry.
5. **Add timeouts to everything.** Connect, response, and heartbeat timeouts bound the damage of an unresponsive peer.
6. **Disconnect explicitly before reconnecting.**

**Response latency**

For a request/response exchange, the application sees the reply after roughly:

$$T_{rt}\approx T_{scan}+T_{net,out}+T_{peer}+T_{net,in}+T_{scan}$$

This is an approximation. [Inference] The extra scan terms occur because the application triggers the send on one scan and reads the received data on a later one. Choose the response timeout well above the worst-case $T_{rt}$.

**Client state machine**

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Connecting: enable
    Connecting --> Connected: connect done
    Connecting --> Disconnecting: connect error
    Connected --> Sending: send request
    Sending --> Connected: send done
    Sending --> Disconnecting: send error
    Connected --> Disconnecting: enable cleared or receive error
    Disconnecting --> Idle: planned disconnect finished
    Disconnecting --> Fault: error disconnect finished
    Fault --> Idle: retry timer elapsed
```

### Siemens TCP Client Example (SCL)

This function block uses the S7-1200/1500 Open User Communication instructions `TCON`, `TSEND`, `TRCV`, and `TDISCON`. It follows the rules above: unconditional calls, latched errors, and a retry delay.

**Connection description data.** Declare a `TCON_IP_v4` variable in a data block and initialize it:

| Field | Value | Meaning |
| --- | --- | --- |
| `InterfaceId` | Hardware ID of the PROFINET interface | Which CPU Ethernet interface to use |
| `ID` | `1` (unique per connection) | Connection ID used by all instructions |
| `ConnectionType` | `11` (`B#16#0B`) | TCP. UDP is `19` (`B#16#13`) |
| `ActiveEstablished` | `TRUE` | Active (client) connection. `FALSE` = passive (server) |
| `RemoteAddress` | `192.168.0.10` | Peer IP address |
| `RemotePort` | `2000` | Peer port |
| `LocalPort` | `0` for an automatic port | [Version dependent] Some firmware requires an explicit value |

**Example**



```
FUNCTION_BLOCK "FB_TcpClient"
VAR_INPUT
    enable  : Bool;
    sendReq : Bool;      // rising edge triggers a send
    txLen   : UInt;      // number of bytes to send from txBuf
END_VAR
VAR_IN_OUT
    conn  : TCON_IP_v4;
    txBuf : Array[0..255] of Byte;
    rxBuf : Array[0..255] of Byte;
END_VAR
VAR_OUTPUT
    connected : Bool;
    rxValid   : Bool;    // one-scan pulse when new data arrived
    rxLen     : UInt;
    error     : Bool;
    status    : Word;
END_VAR
VAR
    state       : Int;
    tcon        : TCON;
    tsend       : TSEND;
    trcv        : TRCV;
    tdiscon     : TDISCON;
    retryTimer  : TON_TIME;
    reqConnect  : Bool;
    reqSend     : Bool;
    reqDisc     : Bool;
    sendReqPrev : Bool;
    sendEdge    : Bool;
END_VAR

// 1) Unconditional calls: asynchronous blocks must run every scan
#tcon(REQ := #reqConnect, ID := #conn.ID, CONNECT := #conn);
#tsend(REQ := #reqSend, ID := #conn.ID, LEN := #txLen, DATA := #txBuf);
#trcv(EN_R := #connected, ID := #conn.ID, LEN := 0, ADHOC := TRUE, DATA := #rxBuf);
#tdiscon(REQ := #reqDisc, ID := #conn.ID);
#retryTimer(IN := (#state = 90), PT := T#5S);

// 2) Receive handling (ad-hoc mode returns whatever bytes are available)
#rxValid := #trcv.NDR;
IF #trcv.NDR THEN
    #rxLen := #trcv.RCVD_LEN;
END_IF;

// 3) Edge detection for the send request
#sendEdge := #sendReq AND NOT #sendReqPrev;
#sendReqPrev := #sendReq;

// 4) State machine
CASE #state OF
    0:  // Idle
        #connected := FALSE;
        #error := FALSE;
        IF #enable THEN
            #state := 10;
        END_IF;

    10: // Connecting
        #reqConnect := TRUE;
        IF #tcon.DONE THEN
            #reqConnect := FALSE;
            #connected := TRUE;
            #state := 20;
        ELSIF #tcon.ERROR THEN
            #reqConnect := FALSE;
            #status := #tcon.STATUS;
            #error := TRUE;
            #state := 80;
        END_IF;

    20: // Connected and idle
        IF NOT #enable THEN
            #state := 80;
        ELSIF #trcv.ERROR THEN
            #status := #trcv.STATUS;
            #error := TRUE;
            #state := 80;
        ELSIF #sendEdge AND #txLen > 0 THEN
            #reqSend := TRUE;
            #state := 30;
        END_IF;

    30: // Sending
        IF #tsend.DONE THEN
            #reqSend := FALSE;
            #state := 20;
        ELSIF #tsend.ERROR THEN
            #reqSend := FALSE;
            #status := #tsend.STATUS;
            #error := TRUE;
            #state := 80;
        END_IF;

    80: // Disconnecting
        #connected := FALSE;
        #reqDisc := TRUE;
        IF #tdiscon.DONE OR #tdiscon.ERROR THEN
            #reqDisc := FALSE;
            IF #error THEN
                #state := 90;
            ELSE
                #state := 0;
            END_IF;
        END_IF;

    90: // Fault: wait before retrying
        IF NOT #enable THEN
            #state := 0;
        ELSIF #retryTimer.Q THEN
            #state := 0;
        END_IF;

    ELSE
        #state := 0;
END_CASE;
```

**Using the block.** Write the request bytes into `txBuf`, set `txLen`, then pulse `sendReq`. When `rxValid` pulses, bytes `0..rxLen-1` of `rxBuf` hold the newly received data. Feed those bytes into the stream parser described in the framing section rather than assuming a complete message.

**Output (PC-side test peer log, using the Python server shown later)**



```
Listening on 0.0.0.0:2000
Client connected: ('192.168.0.1', 49152)
RX frame (5 bytes): b'HELLO'
```

[Unverified] `DONE`/`NDR`/`ERROR` duration relative to `REQ` and `EN_R` can vary between instruction versions and firmware. Verify with a test program on your CPU, and consult the instruction's documentation if signals appear to persist or vanish earlier than expected.

**Status codes commonly encountered.** [Unverified] Confirm exact meanings in the Siemens documentation for your CPU and firmware version.

| STATUS | Typical meaning |
| --- | --- |
| `16#0000` | Job completed without error |
| `16#7000` | No job processing active |
| `16#7001` | Job started (first call) |
| `16#7002` | Job in progress (subsequent calls) |
| `16#80A3` | Connection already established or ID in use |
| `16#80A4` | Invalid remote IP address |
| `16#80C4` | Temporary communication error (retry) |
| `16#8085` / `16#8086` | Invalid length or ID parameter |

### Siemens TCP Server Notes

To make the PLC listen for incoming connections:

- Set `ActiveEstablished := FALSE` (passive) and `LocalPort := 2000` (or your chosen port).
- Set `RemoteAddress` to a specific IP to accept only that client. Setting it to `0.0.0.0` accepts any peer. Restricting to a known IP is an important basic security control.
- Call `TCON` once. It stays busy until a client connects and then reports done.
- Receive with `TRCV`. When the client disconnects or the link fails, `TRCV` reports an error. Then run `TDISCON` followed by `TCON` again to listen for the next client.
- **Multiple clients:** Each passive connection resource serves one peer. Supporting N simultaneous clients requires N connection descriptions with distinct IDs, and each needs port or remote-address configuration so the stack can match them. [Inference] The allowed number of simultaneous connections is limited by the CPU model, so check the documented maximum.

### Siemens UDP Example (SCL)

UDP connections use the same `TCON` instruction with UDP connection type, and `TUSEND`/`TURCV` for data. The peer address is supplied per datagram in a `TADDR_Param` structure, which contains `REMOTE_ADDRESS` (array of four bytes) and `REMOTE_PORT`.

**Connection description for UDP**

| Field | Value |
| --- | --- |
| `ConnectionType` | `19` (UDP) |
| `ActiveEstablished` | `TRUE` (per typical Siemens UDP examples) |
| `RemoteAddress` / `RemotePort` | `0.0.0.0` / `0` (peer specified per datagram) |
| `LocalPort` | The port to receive on, for example `3000` |

**Example**



```
// Declarations (static variables of the FB or global DB)
//   connUdp  : TCON_IP_v4;                 (initialized as above)
//   tcon     : TCON;
//   tusend   : TUSEND;
//   turcv    : TURCV;
//   peerAddr : TADDR_Param;                (destination for sends)
//   srcAddr  : TADDR_Param;                (sender of last received datagram)
//   txBuf, rxBuf : Array[0..255] of Byte;

#peerAddr.REMOTE_ADDRESS[1] := 192;
#peerAddr.REMOTE_ADDRESS[2] := 168;
#peerAddr.REMOTE_ADDRESS[3] := 0;
#peerAddr.REMOTE_ADDRESS[4] := 20;
#peerAddr.REMOTE_PORT := 3000;

// Unconditional calls every scan
#tcon(REQ := #reqConnect, ID := #connUdp.ID, CONNECT := #connUdp);
#tusend(REQ := #reqSend, ID := #connUdp.ID, LEN := #txLen, DATA := #txBuf, ADDR := #peerAddr);
#turcv(EN_R := #udpReady, ID := #connUdp.ID, LEN := 0, DATA := #rxBuf, ADDR := #srcAddr);

IF #turcv.NDR THEN
    #rxLen := #turcv.RCVD_LEN;      // exactly one datagram's length
    // #srcAddr identifies the sender: validate it against an allow-list
END_IF;
```

Because `TURCV` returns one datagram per completion, no stream reassembly is required. Still validate length, sender address, CRC, and sequence number before acting on a datagram.

### Beckhoff TwinCAT TCP Client Example (Structured Text)

TwinCAT's `Tc2_TcpIp` library provides function blocks that follow a `bExecute` rising-edge pattern with `bBusy`, `bError`, and `nErrId` outputs. An empty `sSrvNetId` string selects the local TCP/IP server.

**Example**



```
{attribute 'qualified_only'}
TYPE E_ClientState :
(
    INIT := 0,
    CONNECT,
    IDLE,
    SEND,
    RECEIVE,
    CLOSE,
    FAULT
);
END_TYPE
```



```
PROGRAM MAIN
VAR
    eState      : E_ClientState := E_ClientState.INIT;
    fbCloseAll  : FB_SocketCloseAll;
    fbConnect   : FB_SocketConnect;
    fbSend      : FB_SocketSend;
    fbReceive   : FB_SocketReceive;
    fbClose     : FB_SocketClose;
    hSocket     : T_HSOCKET;
    sRemoteHost : STRING(15) := '192.168.0.10';
    nRemotePort : UDINT := 2000;
    abTx        : ARRAY[0..255] OF BYTE;
    abRx        : ARRAY[0..255] OF BYTE;
    nTxLen      : UDINT;
    nRxLen      : UDINT;
    bSendReq    : BOOL;
    nErrId      : UDINT;
    tRetry      : TON;
    tResp       : TON;
END_VAR

// Timers
tRetry(IN := eState = E_ClientState.FAULT, PT := T#5S);
tResp(IN := eState = E_ClientState.RECEIVE, PT := T#3S);

CASE eState OF
E_ClientState.INIT:
    // Release stale sockets left from a previous run or program download
    fbCloseAll(sSrvNetId := '', bExecute := TRUE, tTimeout := T#5S);
    IF NOT fbCloseAll.bBusy THEN
        IF fbCloseAll.bError THEN
            nErrId := fbCloseAll.nErrId;
            eState := E_ClientState.FAULT;
        ELSE
            eState := E_ClientState.CONNECT;
        END_IF
        fbCloseAll(bExecute := FALSE);
    END_IF

E_ClientState.CONNECT:
    fbConnect(sSrvNetId := '', sRemoteHost := sRemoteHost,
              nRemotePort := nRemotePort, bExecute := TRUE, tTimeout := T#5S);
    IF NOT fbConnect.bBusy THEN
        IF fbConnect.bError THEN
            nErrId := fbConnect.nErrId;
            eState := E_ClientState.FAULT;
        ELSE
            hSocket := fbConnect.hSocket;
            eState := E_ClientState.IDLE;
        END_IF
        fbConnect(bExecute := FALSE);
    END_IF

E_ClientState.IDLE:
    IF bSendReq AND nTxLen > 0 THEN
        bSendReq := FALSE;
        eState := E_ClientState.SEND;
    END_IF

E_ClientState.SEND:
    fbSend(sSrvNetId := '', hSocket := hSocket, pSrc := ADR(abTx),
           cbLen := nTxLen, bExecute := TRUE, tTimeout := T#5S);
    IF NOT fbSend.bBusy THEN
        IF fbSend.bError THEN
            nErrId := fbSend.nErrId;
            eState := E_ClientState.CLOSE;
        ELSE
            eState := E_ClientState.RECEIVE;
        END_IF
        fbSend(bExecute := FALSE);
    END_IF

E_ClientState.RECEIVE:
    fbReceive(sSrvNetId := '', hSocket := hSocket, pDest := ADR(abRx),
              cbLen := SIZEOF(abRx), bExecute := TRUE, tTimeout := T#1S);
    IF NOT fbReceive.bBusy THEN
        IF fbReceive.bError THEN
            nErrId := fbReceive.nErrId;
            eState := E_ClientState.CLOSE;
        ELSIF fbReceive.nRecBytes > 0 THEN
            nRxLen := fbReceive.nRecBytes;
            // Append abRx[0..nRxLen-1] to the stream buffer and run the frame parser here
            eState := E_ClientState.IDLE;
        END_IF
        // nRecBytes = 0 without error: no data yet, poll again on the next cycle
        fbReceive(bExecute := FALSE);
    END_IF
    IF tResp.Q THEN
        eState := E_ClientState.CLOSE;      // response timeout
    END_IF

E_ClientState.CLOSE:
    fbClose(sSrvNetId := '', hSocket := hSocket, bExecute := TRUE, tTimeout := T#5S);
    IF NOT fbClose.bBusy THEN
        fbClose(bExecute := FALSE);
        eState := E_ClientState.FAULT;
    END_IF

E_ClientState.FAULT:
    IF tRetry.Q THEN
        eState := E_ClientState.INIT;
    END_IF
END_CASE
```

**Behavior notes**

- [Version dependent] When no data is waiting, `FB_SocketReceive` may report zero bytes without an error or may report a timeout code. Handle both cases per the library documentation for your version.
- `nRecBytes` can be smaller than a full application message. The example processes each read as one block for brevity. A production design must accumulate bytes in a stream buffer and run the frame parser.
- Calling `FB_SocketCloseAll` at startup avoids leftover sockets after program download or restart.
- For UDP, use `FB_SocketUdpCreate` (local host and port, returns a socket handle), `FB_SocketUdpSendTo` (remote host, port, data), and `FB_SocketUdpReceiveFrom` (reports the sender's host and port plus received byte count). The same `bExecute`/`bBusy`/`bError` handshake applies.
- Convert byte order explicitly when the wire protocol is big-endian, because TwinCAT runs on little-endian hardware.

### PC-Side Test Peers (Python)

A scripted peer isolates PLC problems from device problems and is useful for commissioning.

**TCP server with length-prefixed frames (echoes each frame)**

```python
import socket
import struct

HOST, PORT = "0.0.0.0", 2000

with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as srv:
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind((HOST, PORT))
    srv.listen(1)
    print(f"Listening on {HOST}:{PORT}")
    conn, addr = srv.accept()
    print(f"Client connected: {addr}")
    with conn:
        conn.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
        buf = b""
        while True:
            chunk = conn.recv(1024)
            if not chunk:
                print("Client closed connection")
                break
            buf += chunk
            # Extract complete frames: 2-byte big-endian length followed by body
            while len(buf) >= 2:
                (n,) = struct.unpack(">H", buf[:2])
                if len(buf) < 2 + n:
                    break
                body, buf = buf[2:2 + n], buf[2 + n:]
                print(f"RX frame ({n} bytes): {body!r}")
                conn.sendall(struct.pack(">H", n) + body)
```

**UDP echo peer**

```python
import socket

with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as s:
    s.bind(("0.0.0.0", 3000))
    print("UDP peer listening on port 3000")
    while True:
        data, addr = s.recvfrom(1500)
        print(f"RX {len(data)} bytes from {addr}: {data!r}")
        s.sendto(data, addr)
```

**Testing a PLC server from a PC (TCP client)**

```python
import socket

with socket.create_connection(("192.168.0.1", 2000), timeout=2) as c:
    c.sendall(b"HELLO")
    print(c.recv(1024))
```

Command-line alternatives are `nc -l 2000` (listen), `nc 192.168.0.1 2000` (connect), and `nc -u 192.168.0.1 3000` (UDP) with netcat, or a GUI tool such as Packet Sender.

### Diagnostics and Troubleshooting

**Wireshark capture filters and display filters**

| Goal | Filter |
| --- | --- |
| Traffic to or from the PLC | `ip.addr == 192.168.0.1` |
| A specific TCP port | `tcp.port == 2000` |
| A specific UDP port | `udp.port == 3000` |
| TCP resets | `tcp.flags.reset == 1` |
| Retransmissions | `tcp.analysis.retransmission` |
| Zero-window conditions | `tcp.analysis.zero_window` |

Capture from a mirrored switch port or network tap so that the PLC's traffic is visible. Wireshark shows who closed the connection, whether the PLC's data left the wire, and how the peer replied. That is often decisive evidence.

**Common faults**

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Connect never completes or errors | Wrong IP or subnet, no gateway, peer not listening, firewall, cable fault | Ping the peer, verify subnet mask, confirm the peer listens (`netstat`), check ports in firewalls |
| Connect error immediately on re-enable | Previous connection ID not disconnected | Run disconnect before reconnecting |
| Data seen in Wireshark but not in the program | Receive block not called every scan, buffer or length mismatch, fixed-length mode waiting for more bytes | Call the block unconditionally, switch to ad-hoc mode, check configured length |
| Garbled numbers | Endianness or alignment mismatch | Send known test values, compare byte-by-byte |
| Messages merged or split | Missing framing | Implement stream reassembly |
| Occasional 40–200 ms stalls | Nagle and delayed-ACK interaction | Send each message in one call, avoid write-write-read patterns, enable `TCP_NODELAY` on PC peers |
| Silent UDP loss | Receive queue overflow, congestion, wrong port, filtering | Reduce send rate, poll every scan, add sequence numbers |
| Works for hours then freezes | Half-open connection, no timeouts | Add heartbeat and response timeouts, force disconnect on timeout |
| Port conflict error | Local port already used by another connection or reserved by the system | Use a different port outside the vendor's reserved list |
| Peer sees many connections | Reconnect loop without delay or disconnect | Add retry timer, close cleanly |

### Reliability Patterns

**Heartbeat and timeout.** For a heartbeat sent every $T_{send}$, set the loss-detection timeout to tolerate $k$ missed messages plus jitter:

$$T_{timeout}=k\cdot T_{send}+T_{jitter}$$

**Probability of losing all of $k$ consecutive datagrams.** Assuming independent loss with per-datagram probability $p$ (an assumption [Inference] that burst losses on congested networks may violate):

$$P_{all\ lost}=p^{k}$$

For $p=0.01$ and $k=3$, $P_{all\ lost}=10^{-6}$.

**Patterns**

- **Request/response with sequence numbers:** Include a sequence number in every request, and match the reply to it. Discard duplicates and stale replies.
- **Retry with limit:** If no reply arrives within the response timeout, retransmit up to a bounded number of times, then raise an alarm. Make operations idempotent, or use sequence numbers, so a retried request is not executed twice.
- **Application acknowledgement for UDP:** If delivery matters, the receiver acknowledges each datagram and the sender retries. If you need this at length, consider TCP instead.
- **Heartbeat for TCP:** Periodic small frames let both ends detect dead links faster than TCP's own timers.
- **Reconnect with delay:** Use a fixed delay or progressive backoff, and clear partial receive buffers and parser state on every reconnect.
- **Watchdog output:** Drive a "communication healthy" bit from the heartbeat. Hold outputs in a safe state if it drops.

### Security and Safety

- **No built-in protection:** Raw TCP and UDP sockets carry no authentication or encryption. Anyone who can reach the port can send data. Some platforms offer TLS-secured user communication on newer firmware ([Version dependent], for example Secure Open User Communication on certain S7-1500 firmware), which should be preferred where available.
- **Network design:** Place PLC and device traffic in segmented networks (VLANs or dedicated subnets) and permit only required flows through firewalls. IEC 62443 provides a framework for zones and conduits.
- **Allow-listing:** On passive (server) connections, restrict the accepted remote IP address. On UDP, validate the source address before acting.
- **Input validation:** Check length, range, command ID, CRC, and sequence number. Never let received values index arrays or buffers without bounds checks.
- **Rate limiting:** Process a bounded number of messages per scan so a flooded port cannot starve the control task.
- **Least privilege:** Do not allow socket commands to directly write safety-relevant outputs or override interlocks.
- **Safety functions:** Do not use raw sockets for safety communication. Use certified safety protocols.

### Best Practices Checklist

- Define the wire protocol (framing, byte order, field types, error handling) in a written specification before coding.
- Call every socket function block unconditionally in every scan.
- Implement the connection lifecycle as an explicit state machine with timeouts and retry delays.
- Always disconnect before reconnecting, and release sockets at startup if the platform requires it.
- Treat TCP as a stream: accumulate bytes, parse frames, and resynchronize on corruption.
- Treat UDP as lossy: use sequence numbers, CRCs, and heartbeats, and validate the sender.
- Send each message in a single send call and keep messages below the per-call and MTU limits.
- Keep buffers in fixed-size byte arrays and serialize fields explicitly.
- Choose ports outside vendor-reserved ranges, and document the port plan.
- Latch `STATUS` codes and expose them to diagnostics and HMI alarms.
- Test with scripted peers and packet captures before connecting production devices.
- Restrict network access with segmentation, firewalls, and IP allow-lists.

**Conclusion**

Socket programming gives a PLC the flexibility to talk to any TCP/IP or UDP peer, but it moves responsibility for framing, error handling, timeouts, and security from the protocol stack to the application. Reliable implementations share the same traits: unconditional cyclic calls to asynchronous blocks, an explicit connection state machine, application-level framing and validation, and defensive handling of disconnects and lost data. The instruction names differ across Siemens, Beckhoff, CODESYS, Rockwell, and other platforms, but the BSD-style concepts map directly between them, so the same design transfers from one vendor to another.

**Related Topics**

- Modbus TCP client and server implementation
- EtherNet/IP explicit and implicit messaging
- PROFINET IO communication and diagnostics
- OPC UA server and client on PLCs
- Secure communication with TLS for PLC sockets
- Serial communication (RS-232/RS-485) and ASCII protocol handling
- CRC and checksum algorithms for protocol frames
- Wireshark analysis of industrial protocols
- Network segmentation and industrial firewalls (IEC 62443)
- Multicast and broadcast communication in industrial networks
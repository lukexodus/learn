## TCP Behavior and Congestion Control


### Overview

Transmission Control Protocol (TCP, RFC 9293) provides a reliable, ordered, byte-stream service over IP. In industrial networks, TCP carries supervisory and configuration traffic such as Modbus TCP (port 502), OPC UA binary (port 4840), EtherNet/IP explicit messaging (port 44818), IEC 60870-5-104 (port 2404), DNP3 (port 20000), and Siemens S7comm (port 102). It is not normally used for hard real-time cyclic I/O, because its reliability mechanisms (retransmission, congestion control, head-of-line blocking) introduce variable latency.

**Key Points**

- TCP guarantees delivery and ordering, not timing. Latency and jitter increase whenever loss or queueing occurs.
- Congestion control reduces the sending rate when the network signals congestion, chiefly through packet loss, delay, or ECN marks.
- Industrial traffic is often small-message, request/response, and latency-sensitive. This is the opposite of the bulk-transfer workloads congestion control was designed around.
- Default operating-system TCP timers (RTO minimums, delayed ACK, Nagle) can dominate observed latency on a healthy PLC/SCADA link.

---

### TCP Fundamentals Refresher

#### Segment Header Fields Relevant to Behavior

| Field | Size | Role |
| --- | --- | --- |
| Sequence Number | 32 bits | Byte offset of the first payload byte |
| Acknowledgment Number | 32 bits | Next byte expected (cumulative ACK) |
| Flags | 9 bits | SYN, ACK, FIN, RST, PSH, URG, ECE, CWR, NS |
| Window | 16 bits | Receiver advertised window (scaled by the Window Scale option) |
| Options | variable | MSS, Window Scale, SACK-Permitted, SACK blocks, Timestamps |

#### Connection Lifecycle

```mermaid
stateDiagram-v2
    [*] --> CLOSED
    CLOSED --> LISTEN: passive open
    CLOSED --> SYN_SENT: active open / send SYN
    LISTEN --> SYN_RCVD: recv SYN / send SYN+ACK
    SYN_SENT --> ESTABLISHED: recv SYN+ACK / send ACK
    SYN_RCVD --> ESTABLISHED: recv ACK
    ESTABLISHED --> FIN_WAIT_1: close / send FIN
    ESTABLISHED --> CLOSE_WAIT: recv FIN / send ACK
    FIN_WAIT_1 --> FIN_WAIT_2: recv ACK
    FIN_WAIT_2 --> TIME_WAIT: recv FIN / send ACK
    CLOSE_WAIT --> LAST_ACK: close / send FIN
    LAST_ACK --> CLOSED: recv ACK
    TIME_WAIT --> CLOSED: 2*MSL timeout
```

**Industrial relevance:** A device that opens and closes a connection for every poll (common in simple Modbus TCP masters) pays a full round trip for the three-way handshake each time and accumulates sockets in `TIME_WAIT`. Embedded PLC stacks often have small socket tables, so persistent connections are preferred.

---

### Flow Control

Flow control prevents a fast sender from overwhelming a slow receiver. The receiver advertises a window (`rwnd`), and the sender never has more than $\min(cwnd, rwnd)$ unacknowledged bytes in flight.

$$\text{SendWindow} = \min(cwnd,\ rwnd)$$

- **Window scaling (RFC 7323):** The 16-bit window field is scaled by a shift factor negotiated during the SYN exchange, allowing windows up to about 1 GiB.
- **Zero-window:** If the receiver's buffer fills, it advertises `rwnd = 0`. The sender then sends periodic zero-window probes. Embedded devices with tiny buffers (a few KB) can trigger this under bursty historian or file-transfer loads.
- **Silly Window Syndrome avoidance:** Receivers avoid advertising tiny window increments, and senders avoid sending tiny segments. Nagle's algorithm is the sender-side mechanism.

#### Bandwidth-Delay Product

The pipe must be filled by the window to reach full throughput:

$$BDP = BW \times RTT$$

**Example:** A 10 Mbit/s WAN link between a remote substation and a control center with $RTT = 80\ \text{ms}$:

$$BDP = 10 \times 10^{6}\ \text{bit/s} \times 0.08\ \text{s} = 800{,}000\ \text{bits} = 100{,}000\ \text{bytes}$$

A device with a fixed 8 KB receive buffer is limited to roughly $8192 / 0.08 \approx 102\ \text{kB/s}$, about 0.8 Mbit/s, regardless of link speed.

---

### Reliability Mechanisms

#### Acknowledgments and Delayed ACK

TCP uses cumulative ACKs. Receivers commonly apply **delayed ACK** (RFC 1122, up to 500 ms allowed and typically 40 ms on Linux and 200 ms on Windows) to piggyback ACKs on response data or to acknowledge every second full-sized segment.

#### Selective Acknowledgment (SACK, RFC 2018)

SACK blocks tell the sender exactly which byte ranges arrived, so only missing segments are retransmitted rather than the whole tail of the window. Negotiated via the `SACK-Permitted` option in the SYN. Many legacy embedded stacks do not support SACK, which makes loss recovery slower.

#### Retransmission Timeout (RTO, RFC 6298)

TCP estimates the round-trip time with a smoothed average and a variance term. For each new RTT sample $R'$:

$$RTTVAR \leftarrow (1-\beta)\,RTTVAR + \beta\,|SRTT - R'|$$



$$SRTT \leftarrow (1-\alpha)\,SRTT + \alpha\,R'$$



$$RTO = SRTT + \max(G,\ 4 \cdot RTTVAR)$$

with $\alpha = 1/8$, $\beta = 1/4$, and $G$ the clock granularity. RFC 6298 specifies a lower bound of 1 second on RTO, but Linux uses a 200 ms minimum by default (`TCP_RTO_MIN`), and behavior varies by stack. On timeout, the RTO is doubled (exponential backoff) up to a maximum (typically 60 to 120 s).

**Example:** A Modbus TCP master polls a slave every 100 ms. A single lost segment on a link with a 200 ms minimum RTO stalls the connection for at least 200 ms, so two or more polling cycles are missed. Repeated loss causes backoff to 400 ms, 800 ms, and so on.

#### Fast Retransmit and Fast Recovery

If the sender receives three duplicate ACKs (dupACKs), it retransmits the missing segment immediately without waiting for the RTO (RFC 5681). This recovers in about one RTT but requires enough subsequent segments in flight to generate dupACKs.

**Critical industrial point:** Request/response protocols usually have only one small segment in flight. If it is lost, no dupACKs can be generated, so recovery falls back to the RTO. Modern Linux mitigates this partly with **Tail Loss Probe (TLP, RFC 8985 RACK-TLP)**, which sends a probe after about $2 \times SRTT$ instead of waiting for the full RTO.

---

### Congestion Control

Congestion control limits the sender's rate to what the network path can carry. The sender maintains a **congestion window** (`cwnd`) and a **slow-start threshold** (`ssthresh`).

#### Core Algorithms (RFC 5681)

**Slow Start:** `cwnd` starts at the initial window (IW) and grows by up to 1 MSS per ACK, roughly doubling every RTT, until it reaches `ssthresh` or a loss occurs. Modern stacks use $IW = 10\ \text{MSS}$ (RFC 6928).

$$cwnd_{n+1} \approx 2 \cdot cwnd_{n} \quad \text{(per RTT)}$$

**Congestion Avoidance (AIMD):** Above `ssthresh`, `cwnd` grows by about 1 MSS per RTT, implemented as:

$$cwnd \leftarrow cwnd + \frac{MSS \cdot MSS}{cwnd} \quad \text{(per ACK)}$$

**Multiplicative Decrease:** On loss detected via triple dupACK:

$$ssthresh = \max\left(\frac{FlightSize}{2},\ 2 \cdot MSS\right), \qquad cwnd = ssthresh + 3 \cdot MSS$$

On RTO timeout, the reaction is more severe: $ssthresh$ is set as above and $cwnd = 1\ \text{MSS}$ (Loss Window), restarting slow start.

```mermaid
flowchart TD
    A[Connection Start: cwnd = IW] --> B[Slow Start: cwnd doubles per RTT]
    B -->|cwnd >= ssthresh| C[Congestion Avoidance: cwnd += 1 MSS per RTT]
    B -->|3 dupACKs| D[Fast Retransmit + Fast Recovery]
    C -->|3 dupACKs| D
    D -->|New ACK| C
    B -->|RTO timeout| E[ssthresh = FlightSize/2, cwnd = 1 MSS]
    C -->|RTO timeout| E
    D -->|RTO timeout| E
    E --> B
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img" aria-label="TCP congestion window over time">
<title>TCP cwnd Sawtooth Behavior (svg_diagram)</title>
<rect x="0" y="0" width="640" height="360" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" fill="#111">TCP cwnd Over Time (svg_diagram)</text>
<line x1="60" y1="310" x2="610" y2="310" stroke="#333" stroke-width="2" />
<line x1="60" y1="310" x2="60" y2="50" stroke="#333" stroke-width="2" />
<text x="335" y="345" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Time (RTTs)</text>
<text x="18" y="180" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111" transform="rotate(-90 18 180)">cwnd (MSS)</text>
<line x1="60" y1="150" x2="610" y2="150" stroke="#c0392b" stroke-width="1" stroke-dasharray="6,4" />
<text x="612" y="146" text-anchor="end" font-family="sans-serif" font-size="11" fill="#c0392b">ssthresh</text>
<polyline points="60,300 100,280 140,240 180,150 260,120 340,90 380,60 380,175 460,150 540,125 590,110" fill="none" stroke="#2471a3" stroke-width="3" />
<text x="120" y="230" font-family="sans-serif" font-size="12" fill="#111">Slow Start</text>
<text x="270" y="108" font-family="sans-serif" font-size="12" fill="#111">Congestion Avoidance</text>
<text x="392" y="120" font-family="sans-serif" font-size="12" fill="#c0392b">Loss: cwnd halved</text>
<text x="470" y="190" font-family="sans-serif" font-size="12" fill="#111">Linear regrowth</text>
</svg>

#### Steady-State Throughput Model

The Mathis model gives the approximate throughput of a long-lived Reno-style flow under random loss probability $p$:

$$Throughput \approx \frac{MSS}{RTT} \cdot \frac{C}{\sqrt{p}}, \qquad C \approx \sqrt{\tfrac{3}{2}} \approx 1.22$$

**Example:** $MSS = 1460\ \text{B}$, $RTT = 50\ \text{ms}$, $p = 0.01$ (1% loss):

$$Throughput \approx \frac{1460 \times 8}{0.05} \cdot \frac{1.22}{0.1} \approx 233{,}600 \times 12.2 \approx 2.85\ \text{Mbit/s}$$

Even a link with 100 Mbit/s capacity is limited to under 3 Mbit/s per flow at 1% loss. This model applies to bulk flows and is not accurate for short request/response exchanges.

#### Common Congestion Control Algorithms

| Algorithm | Signal | Behavior | Typical Use |
| --- | --- | --- | --- |
| Reno / NewReno | Loss | AIMD, halves cwnd on loss | Embedded stacks, lwIP defaults |
| CUBIC (RFC 9438) | Loss | Cubic window growth function, default on Linux | General servers, historians, gateways |
| BBR | Bandwidth and RTT model | Paces at estimated bottleneck rate, less loss-sensitive | Long-haul, lossy WAN links |
| Vegas / delay-based | RTT increase | Backs off before loss | Niche |
| DCTCP | ECN marks | Proportional reduction based on marked fraction | Data-center fabrics |

CUBIC's window function after a loss event:

$$W(t) = C\,(t - K)^{3} + W_{max}, \qquad K = \sqrt[3]{\frac{W_{max}\,(1-\beta_{cubic})}{C}}$$

where $W_{max}$ is the window at the last loss, $C = 0.4$, and $\beta_{cubic} = 0.7$ (RFC 9438), so the window is reduced to 70% of $W_{max}$ on loss.

#### Explicit Congestion Notification (ECN, RFC 3168)

Routers and switches can mark packets (IP header ECN bits) instead of dropping them. The receiver echoes this with the ECE flag, and the sender reduces `cwnd` and sets CWR. ECN avoids retransmission delay but requires ECN-capable switches and endpoints. Many industrial switches do not implement ECN marking [Unverified: support varies widely by vendor and model].

---

### Nagle's Algorithm and Delayed ACK Interaction

**Nagle's algorithm (RFC 896, RFC 1122):** If there is unacknowledged data in flight, the sender buffers new small writes until either an ACK arrives or a full-MSS segment can be sent.

**Delayed ACK** holds back the ACK for up to tens or hundreds of milliseconds. Combined, the two can create a stall:

```mermaid
sequenceDiagram
    participant M as Master (Nagle ON)
    participant S as Slave (Delayed ACK)
    M->>S: Write 1 (small header, sent immediately)
    Note over S: Delays ACK, waiting for more data
    Note over M: Write 2 held by Nagle, waiting for ACK of Write 1
    S-->>M: ACK after delayed-ACK timer (e.g. 40-200 ms)
    M->>S: Write 2 released
    S->>M: Response
```

**Example:** A Modbus TCP client that sends the 7-byte MBAP header and the PDU in two separate `send()` calls can incur a delay equal to the delayed-ACK timer on every transaction, turning a 2 ms transaction into 40 ms or more.

**Mitigations:**

1. Assemble the full application PDU in one buffer and call `send()` once.
2. Set `TCP_NODELAY` on latency-sensitive sockets.
3. On Linux, `TCP_QUICKACK` can disable delayed ACK on the receiver side, though it must be re-armed because the kernel may reset it.

---

### Liveness Detection and Failure Handling

Industrial systems must detect dead peers quickly (cable pull, PLC power loss). Default TCP is slow at this: with no traffic, a broken connection can go unnoticed indefinitely, and with pending data, the retransmission limit can take many minutes to expire.

| Mechanism | Purpose | Notes |
| --- | --- | --- |
| TCP keepalive (`SO_KEEPALIVE`) | Probe idle connections | Linux defaults: 7200 s idle, 75 s interval, 9 probes, which is far too slow for control |
| `TCP_USER_TIMEOUT` (RFC 5482) | Abort if data remains unacknowledged for a set time | Linux-specific socket option, in milliseconds |
| Application heartbeat | Protocol-level liveness | IEC 60870-5-104 uses timers `t1` (send/test timeout), `t2` (ack timeout), `t3` (test frame idle) |
| RST on abnormal close | Immediate teardown | Can be lost if the peer is powered off |

**Example:** Hardened Linux client socket in Python for a SCADA polling connection:

```python
import socket

def open_plc_connection(host: str, port: int = 502) -> socket.socket:
    s = socket.create_connection((host, port), timeout=2.0)

    # Send small requests immediately; do not wait for Nagle coalescing
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)

    # Enable keepalive with aggressive timers (Linux-specific constants)
    s.setsockopt(socket.SOL_SOCKET, socket.SO_KEEPALIVE, 1)
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPIDLE, 5)    # idle seconds before first probe
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPINTVL, 2)   # seconds between probes
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPCNT, 3)     # failed probes before drop

    # Abort if transmitted data stays unacknowledged for 5 s
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_USER_TIMEOUT, 5000)

    s.settimeout(1.0)  # application-level read timeout
    return s

def modbus_read_holding(sock: socket.socket, txn: int, unit: int, addr: int, qty: int) -> bytes:
    # MBAP header (7 bytes) + PDU (5 bytes), built in ONE buffer, sent in ONE call
    pdu = bytes([0x03]) + addr.to_bytes(2, "big") + qty.to_bytes(2, "big")
    mbap = txn.to_bytes(2, "big") + b"\x00\x00" + (len(pdu) + 1).to_bytes(2, "big") + bytes([unit])
    sock.sendall(mbap + pdu)
    return sock.recv(260)   # max Modbus TCP ADU is 260 bytes
```

**Output:** On a healthy link the call returns in a single round trip. If the peer disappears, `recv()` raises `socket.timeout` after 1 s, and the kernel closes the socket after roughly 5 s of unacknowledged data. Exact behavior may vary by kernel version and OS.

---

### Tuning and Diagnostics

#### Linux Kernel Parameters (Example)

```bash
# Inspect current congestion control algorithm and available options
sysctl net.ipv4.tcp_congestion_control
sysctl net.ipv4.tcp_available_congestion_control

# Switch algorithm (for example to BBR, if the module is available)
sudo sysctl -w net.ipv4.tcp_congestion_control=bbr

# Enable/verify SACK, timestamps, window scaling, ECN
sysctl net.ipv4.tcp_sack net.ipv4.tcp_timestamps net.ipv4.tcp_window_scaling net.ipv4.tcp_ecn

# Reduce SYN retries for faster failure detection on connect
sudo sysctl -w net.ipv4.tcp_syn_retries=3

# Avoid slow-start restart after idle periods (helps bursty polling links)
sudo sysctl -w net.ipv4.tcp_slow_start_after_idle=0
```

**Note:** `tcp_slow_start_after_idle` matters for intermittent industrial traffic: by default, `cwnd` decays after an idle period, so a bursty historian upload restarts from the initial window each time.

#### Observing Live TCP State

```bash
# Per-connection internals: RTT, RTO, cwnd, ssthresh, retransmits
ss -ti dst 192.168.10.20

# Sample fields in output: rto:204 rtt:1.2/0.6 cwnd:10 ssthresh:... retrans:0/2

# Throughput and retransmit testing between two hosts
iperf3 -s                       # on one host
iperf3 -c 192.168.10.20 -t 30   # on the other host
```

#### Wireshark Display Filters

| Filter | Detects |
| --- | --- |
| `tcp.analysis.retransmission` | Retransmitted segments |
| `tcp.analysis.fast_retransmission` | Fast retransmits (dupACK-triggered) |
| `tcp.analysis.duplicate_ack` | Duplicate ACKs |
| `tcp.analysis.zero_window` | Receiver buffer exhaustion |
| `tcp.analysis.window_full` | Sender limited by the receiver window |
| `tcp.analysis.lost_segment` | Gaps in sequence numbers |
| `tcp.time_delta > 0.2` | Delays of more than 200 ms between packets in a stream |

---

### Industrial Network Considerations

#### Sources of Loss and Delay

- **Switch buffer overflow** during bursts, for example many RTUs replying simultaneously to a poll.
- **Duplex mismatches** and CRC errors, which cause persistent loss unrelated to congestion. Congestion control misinterprets this as congestion and throttles needlessly.
- **Wireless and cellular backhaul** (radio fading, handover), where loss is not congestion-related. Loss-based algorithms such as Reno and CUBIC perform poorly, while BBR or performance-enhancing proxies may help.
- **Half-duplex or serial gateways** (Modbus TCP to RTU), where the gateway's serial-side latency dominates and requests queue at the gateway.
- **Bufferbloat** on WAN routers, which inflates RTT and hence RTO estimates.

#### Design Guidance

1. **Keep TCP off hard real-time paths.** Use UDP-based cyclic protocols (EtherNet/IP Class 1 implicit I/O, PROFINET RT, EtherCAT) for deterministic I/O. Reserve TCP for configuration, diagnostics, historian, and supervisory traffic.
2. **Prefer persistent connections** with application-level heartbeats over connect-per-poll.
3. **Limit outstanding requests per connection** according to device capability. Many PLCs handle only one or a few concurrent Modbus TCP transactions.
4. **Segregate traffic classes** with VLANs and QoS (IEEE 802.1Q priority, DSCP) so bulk transfers do not create queueing delay for control traffic.
5. **Size switch buffers and use flow-aware queueing** appropriately. Avoid deep buffers on links carrying latency-sensitive TCP.
6. **Baseline and monitor** retransmission rate, RTT, and zero-window events as network health indicators.

**Conclusion**

TCP's reliability and congestion control mechanisms are effective for supervisory and configuration traffic but introduce nondeterministic latency through retransmission timeouts, delayed ACK/Nagle interactions, slow-start restarts, and congestion window reductions. Effective industrial use of TCP depends on tuning socket options (`TCP_NODELAY`, keepalive, `TCP_USER_TIMEOUT`), selecting suitable congestion control algorithms for the link characteristics, avoiding non-congestion loss at the physical layer, and separating time-critical traffic from TCP-based traffic. Specific timer defaults and algorithm behavior differ across operating systems and embedded stacks, so verify on the target devices.

**Related Topics**

- UDP and Multicast for Cyclic Industrial Communication
- Quality of Service (802.1p, DSCP) for Industrial Traffic
- TCP Segmentation Offload and Path MTU Discovery
- QUIC and Its Applicability to Industrial Systems
- Modbus TCP Transaction Handling and Gateways
- OPC UA Secure Channel and Transport Behavior
- Time-Sensitive Networking (TSN) as a Deterministic Alternative
- Network Performance Baselining and Packet Capture Analysis
- Bufferbloat and Active Queue Management (CoDel, FQ-CoDel)
- Multipath TCP and Redundancy Protocols (PRP/HSR)
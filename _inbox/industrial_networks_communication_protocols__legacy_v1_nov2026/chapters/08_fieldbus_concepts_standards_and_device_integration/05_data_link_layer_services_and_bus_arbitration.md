## Data Link Layer Services and Bus Arbitration


### Overview

The data link layer (DLL, OSI layer 2) of a fieldbus turns the raw bit transport of the physical layer into a reliable, addressable and orderly exchange of frames between stations. It has two jobs that matter most in industrial control:

1. **Data link services:** the primitives offered to the layer above, such as framing, addressing, acknowledged and unacknowledged transfers, request-response exchanges, error detection, retry handling and link management.
2. **Medium access control and bus arbitration:** the rules that decide which station may transmit at which moment on a shared medium, so that traffic is collision-free (or collisions are resolved predictably) and cycle times stay bounded.

In the IEC 61158 series, **Part 3** defines the DLL *services* for each protocol Type, and **Part 4** defines the DLL *protocol* (frame formats, state machines, timers). Behavior, timer values and parameter ranges differ by protocol, edition and vendor implementation, so the figures below are typical or illustrative unless stated otherwise.

### Terminology Refresher

- **Data Link Entity (DLE):** the protocol machine inside a station that implements the DLL protocol.
- **DLS-user:** the layer above the DLL (the fieldbus application layer, or a fieldbus message specification) that requests DLL services.
- **Service primitives:** the four abstract interaction types used in service definitions: *request* (user to provider), *indication* (provider to user at the remote end), *response* (remote user to provider) and *confirm* (provider back to the original user).
- **Service Access Point (SAP):** an addressable point through which a DLS-user reaches a DLE. Several SAPs per station allow multiplexing of different services.
- **Master (initiator, active station):** a station allowed to start transactions. **Slave (responder, passive station):** a station that only answers.
- **Medium Access Control (MAC):** the mechanism that regulates access to the shared medium.
- **Determinism:** the property that the worst-case latency of a message is bounded and known. **Jitter** is the variation of that latency from cycle to cycle.
- **Hamming distance (HD):** the minimum number of bit errors that can go undetected by a frame check. A higher HD means stronger error detection.

### DLL Service Classes

Fieldbus DLLs generally offer a small family of service types. The names differ by protocol, but the semantics repeat.

| Service class | Semantics | Typical use |
| --- | --- | --- |
| Unacknowledged send | One-way delivery with no confirmation from the receiver. Supports broadcast and multicast. | Time distribution, cyclic output broadcasts, global commands |
| Acknowledged send | Delivery with a link-level acknowledgment and retry on failure. | Parameter writes, configuration data |
| Send and request (request-response) | The initiator sends data and the responder returns data in the same transaction. | Cyclic I/O data exchange |
| Cyclic request | The same request-response repeated on a polling list. | Periodic input and output updates |
| Publisher-subscriber (producer-consumer) | A producer sends a value once and any number of consumers read it. | Process variables with several users |
| Link management | Station status, live list, parameter setting, event reporting. | Ring maintenance, commissioning, diagnostics |

#### PROFIBUS FDL as a worked service set (IEC 61158 Type 3)

The PROFIBUS Fieldbus Data Link (FDL) provides these services:

- **SDA (Send Data with Acknowledge):** acknowledged transfer, answered by a short acknowledgment or a response frame.
- **SDN (Send Data with No acknowledge):** unacknowledged, usable for broadcast and multicast.
- **SRD (Send and Request Data with reply):** the request carries output data and the reply carries input data. PROFIBUS DP data exchange uses this service.
- **CSRD (Cyclic Send and Request Data):** SRD repeated from a poll list.
- **FDL status request and live list services:** used to discover stations and maintain the token ring.

#### Other representative mappings

- **CAN-based networks (ISO 11898-1, used by DeviceNet and CANopen):** a broadcast data frame whose identifier names the content rather than the destination, with every node receiving every frame and filtering by identifier.
- **FOUNDATION Fieldbus H1 (IEC 61158 Type 1):** scheduled *Compel Data* transfers for publisher-subscriber communication, and token-based unscheduled transfers for client-server, alarm and management traffic.
- **WorldFIP (Type 7):** identified variables, where a bus arbitrator names a variable and its producer broadcasts the value.

### Framing, Addressing and Error Detection

A DLL frame typically contains a start delimiter, address fields, a control field, optional data, a frame check sequence (FCS) and an end delimiter. Framing is what lets a receiver find frame boundaries on a byte stream or bit stream.

**PROFIBUS FDL example.** Characters are sent as 11-bit UART units (start bit, 8 data bits, even parity bit, stop bit). The frame formats are identified by their start delimiter:

| Start delimiter | Value | Frame |
| --- | --- | --- |
| SD1 | `0x10` | Fixed length, no data field |
| SD2 | `0x68` | Variable length data field |
| SD3 | `0xA2` | Fixed length with 8 data bytes |
| SD4 | `0xDC` | Token frame (destination and source address only) |
| SC | `0xE5` | Short acknowledgment |

The FCS is an 8-bit arithmetic sum of the frame content, which together with character parity and delimiters gives a Hamming distance of 4. Other technologies use stronger codes: CAN uses a 15-bit CRC (HD of 6), and Ethernet uses a 32-bit CRC.

**Duplicate and loss handling.** Acknowledged services use retries with a configured maximum retry count. In PROFIBUS, a *Frame Count Bit* with a *Frame Count Valid* bit lets a responder recognize a repeated request and avoid executing it twice. Other protocols use sequence numbers or time stamps.

**Addressing.** Common schemes are station addresses (PROFIBUS: 0 to 126), message identifiers (CAN: 11-bit or 29-bit), identified variables (WorldFIP) and MAC addresses plus Ethertypes (Real-Time Ethernet).

### Bus Arbitration Fundamentals

On a shared medium, uncontrolled simultaneous transmissions corrupt each other. A MAC method must answer three questions:

1. **Who may transmit now?** (centralized grant, token ownership, priority contention or a fixed time slot)
2. **For how long?** (single frame, token holding time limit, fixed slot length)
3. **What happens when two stations try at once?** (impossible by design, resolved non-destructively, or resolved by retry)

Arbitration methods trade off determinism, bandwidth efficiency, scalability, and tolerance of station failure. The following diagram groups them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img">
<title>Medium Access Methods Taxonomy (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<rect x="230" y="12" width="300" height="38" rx="8" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="2" />
<text x="380" y="36" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Medium Access Methods Taxonomy (svg_diagram)</text>
<line x1="380" y1="50" x2="380" y2="76" stroke="#444444" stroke-width="2" />
<line x1="135" y1="76" x2="625" y2="76" stroke="#444444" stroke-width="2" />
<line x1="135" y1="76" x2="135" y2="98" stroke="#444444" stroke-width="2" />
<line x1="380" y1="76" x2="380" y2="98" stroke="#444444" stroke-width="2" />
<line x1="625" y1="76" x2="625" y2="98" stroke="#444444" stroke-width="2" />
<rect x="20" y="98" width="230" height="38" rx="8" fill="#e6f4ea" stroke="#1e7a3c" stroke-width="2" />
<text x="135" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Centralized control</text>
<rect x="20" y="140" width="230" height="200" rx="8" fill="#f6fbf7" stroke="#1e7a3c" stroke-width="1" />
<text x="135" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Master/slave polling</text>
<text x="135" y="181" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Modbus, HART, AS-Interface</text>
<text x="135" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Bus arbiter / scheduler</text>
<text x="135" y="229" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">WorldFIP, FOUNDATION H1 LAS</text>
<text x="135" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Summation frame</text>
<text x="135" y="277" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">INTERBUS</text>
<text x="135" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">On-the-fly frame</text>
<text x="135" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">EtherCAT</text>
<rect x="265" y="98" width="230" height="38" rx="8" fill="#fff4e5" stroke="#b86e00" stroke-width="2" />
<text x="380" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Distributed control</text>
<rect x="265" y="140" width="230" height="200" rx="8" fill="#fffaf2" stroke="#b86e00" stroke-width="1" />
<text x="380" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Token passing</text>
<text x="380" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">PROFIBUS, P-NET</text>
<text x="380" y="231" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Bitwise arbitration</text>
<text x="380" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">CAN, DeviceNet</text>
<text x="380" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">CSMA/CD</text>
<text x="380" y="303" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Shared-medium Ethernet</text>
<rect x="510" y="98" width="230" height="38" rx="8" fill="#f1e8fd" stroke="#6a2fa0" stroke-width="2" />
<text x="625" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Time-triggered</text>
<rect x="510" y="140" width="230" height="200" rx="8" fill="#f9f5fe" stroke="#6a2fa0" stroke-width="1" />
<text x="625" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">TDMA time slots</text>
<text x="625" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">ControlNet CTDMA</text>
<text x="625" y="231" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Slot-based cycle</text>
<text x="625" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">POWERLINK, PROFINET IRT</text>
<text x="625" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Time-aware shaper</text>
<text x="625" y="303" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">IEEE 802.1Qbv (TSN)</text>
</svg>

### Master/Slave Polling

A single master grants access by addressing one slave at a time. The addressed slave answers after a fixed turnaround time, and the master moves on to the next slave.

- **Mechanism:** the master holds all access rights. Slaves never transmit unsolicited.
- **Strengths:** simple slave implementations, inherent collision freedom, and a cycle time that is easy to calculate.
- **Weaknesses:** the master is a single point of failure, traffic from a slave with an urgent event must wait for its next poll, and the cycle grows linearly with the number of slaves.

The polling cycle time for $N$ slaves is:

$$T_{cycle} = \sum_{i=1}^{N}\left(T_{req,i} + T_{turn,i} + T_{resp,i} + T_{gap,i}\right)$$

**Examples:**

- **Modbus RTU** marks a frame end by a silent interval of at least 3.5 character times. At 19200 bit/s with 11-bit characters, the interval is $T_{3.5} = \frac{3.5 \times 11}{19200} \approx 2.0\ \text{ms}$ (the specification fixes a shorter value, about 1.75 ms, for rates above 19200 bit/s).
- **AS-Interface** cycles through its slaves with a short transaction per slave. Commonly published figures are about 5 ms for 31 slaves.
- **HART** uses a primary and an optional secondary master, with the slave answering after a defined turnaround interval.

### Token Passing

A token is a special frame that grants the holder the right to transmit. Ownership passes along a logical ring defined by station addresses, which is independent of the physical topology.

#### PROFIBUS token passing (hybrid method)

PROFIBUS combines token passing among **masters** with master/slave polling of **slaves**. Only the master holding the token may initiate message cycles, and slaves answer on request.

**Token frame:** an SD4 frame (`0xDC`) containing the destination and source addresses.

**Key timing parameters (units are bit times unless stated otherwise):**

| Symbol | Meaning |
| --- | --- |
| $T_{TR}$ | Target token rotation time, configured for the bus |
| $T_{RR}$ | Real rotation time measured at a master since its previous token arrival |
| $T_{TH}$ | Token holding time available at this visit |
| $T_{SL}$ | Slot time, the maximum time an initiator waits for a response to start |
| $T_{SDR}$ | Station delay of responder, between the request and the response |
| $T_{ID1}$, $T_{ID2}$ | Idle times before the next frame after an acknowledged or unacknowledged frame |

**Token holding time.** When a master receives the token, it computes the time available:

$$T_{TH} = T_{TR} - T_{RR}$$

A master may always execute **one high-priority message cycle** per token visit, even if $T_{TH} \le 0$. Further high-priority cycles, then low-priority cycles and the GAP maintenance, are allowed only while $T_{TH}$ remains positive. This rule keeps a worst-case rotation bounded when $T_{TR}$ is configured sensibly.

**Sizing the target rotation time.** An engineering guideline is that $T_{TR}$ should cover at least one chain of high-priority message cycles for each master plus token transfer overhead, with extra allowance for low-priority traffic and ring maintenance:

$$T_{TR} \ge \sum_{m=1}^{M}\left(T_{HP,m} + T_{token}\right) + T_{LP} + T_{GAP}$$

**Ring maintenance.**

- **GAP list:** each master keeps a list of addresses between itself and its successor and periodically probes the next address in that range with an FDL status request, once every $G$ token rotations ($G$ is the *GAP update factor*). This is how new masters join the ring.
- **Live list:** at start-up, a master listens to traffic and builds a list of active stations.
- **Token loss:** if no bus activity is detected for a time-out, a station claims the token. The time-out depends on the station address, which makes lower addresses claim first:

$$T_{TO} = 6\,T_{SL} + 2\,n\,T_{SL}$$

where $n$ is the station address.

- **Highest station address (HSA):** limits the address range the GAP update scans. Setting it close to the real highest master address reduces wasted probe time.

The following flowchart shows the simplified behavior of a PROFIBUS master that has just received the token.

```mermaid
flowchart TD
    A[Token received] --> B[Measure real rotation time T_RR]
    B --> C[Compute T_TH = T_TR - T_RR]
    C --> D[Execute one high-priority message cycle]
    D --> E{More high-priority pending and T_TH remaining?}
    E -- Yes --> D
    E -- No --> F{T_TH remaining and low-priority pending?}
    F -- Yes --> G[Execute low-priority message cycle]
    G --> F
    F -- No --> H{GAP update due and T_TH remaining?}
    H -- Yes --> I[FDL status request to next GAP address]
    H -- No --> J[Pass token to next station]
    I --> J
    J --> K[Confirm token passed by observing bus activity]
```

#### P-NET virtual token passing

P-NET (IEC 61158 Type 4) uses a *virtual* token: no token frame is sent. Each master counts bus transactions and takes its turn when the count matches its position, so every master must observe all traffic. This saves the token frame overhead but requires correct counting in every station.

#### Token passing trade-offs

- **Strengths:** bounded access delay, high bandwidth utilization under load, and no collisions.
- **Weaknesses:** token loss recovery takes time, token overhead is nonzero when traffic is light, and the worst-case delay grows with the number of masters.

### Bus Arbiter and Scheduler (Producer-Consumer)

A dedicated station (the arbiter or scheduler) controls the bus by commanding transmissions according to a static or semi-static schedule.

#### WorldFIP bus arbitrator

The bus arbitrator (BA) cycles through a **scrutation table** of variable identifiers. For each entry, it broadcasts an identifier frame (ID_DAT). The producer of that variable answers with a response frame (RP_DAT) carrying the value, which all consumers receive. Periodic variables are served in the *periodic window* and aperiodic variables and messages in the *aperiodic window* of each elementary cycle.

#### FOUNDATION Fieldbus H1 Link Active Scheduler (LAS)

One device on a segment acts as the **Link Active Scheduler**. Other capable devices (*Link Masters*) can take over if the LAS fails. The LAS uses these frames:

| DLL frame | Purpose |
| --- | --- |
| Compel Data (CD) | Instructs a publisher to put its data on the bus at its scheduled time |
| Pass Token (PT) | Gives a device permission to send unscheduled traffic for a limited time |
| Return Token (RT) | Returned by a device when it has finished or run out of time |
| Probe Node (PN) | Polls an unused address to detect a new device |
| Probe Response (PR) | A new device's answer to a probe |
| Time Distribution (TD) | Periodic broadcast of link time for synchronization |
| Idle | Sent when there is nothing to schedule |

The schedule repeats every macrocycle, which is typically the least common multiple of the periods of the scheduled transfers:

$$T_{macro} = \operatorname{lcm}\left(T_1, T_2, \ldots, T_n\right)$$

Scheduled transfers are served first, and the remaining time in the cycle is used for token-based unscheduled traffic.

The following sequence shows a typical LAS exchange.

```mermaid
sequenceDiagram
    participant LAS as Link Active Scheduler
    participant P as Publisher device
    participant S as Subscriber devices
    participant D as Device N
    LAS->>P: Compel Data (CD) at scheduled time
    P-->>S: Publishes data (broadcast)
    LAS->>D: Pass Token (PT) in unscheduled window
    D->>D: Sends queued unscheduled messages
    D-->>LAS: Return Token (RT)
    LAS->>LAS: Probe Node (PN) for next unused address
    LAS->>S: Time Distribution (TD) periodically
```

### Bitwise Arbitration (CAN, DeviceNet)

CAN uses **non-destructive bitwise arbitration** (often called CSMA/CR or CSMA/BA). The bus has a *dominant* level (logic 0) that overwrites a *recessive* level (logic 1), which behaves like a wired-AND.

**Procedure:**

1. A node waits for the bus to be idle, then starts a frame with a start-of-frame bit.
2. Each node transmits its identifier MSB first and **reads back the bus level at the same time**.
3. If a node sends recessive (1) but reads dominant (0), another node with a lower identifier is also transmitting. The node **loses arbitration** immediately, becomes a receiver and retries after the frame ends.
4. The node whose identifier survives all bits wins and continues without any corruption or delay. The lowest numerical identifier therefore has the highest priority.

Because every node must observe the bus during the identifier field, the bit time has to be long enough for a signal to travel the whole bus and back. A simplified rule of thumb is $2\,(T_{prop} + T_{transceiver}) < T_{bit}$ [Inference: simplified; the real constraint uses the bit-segment timing model]. This is why maximum bus length falls as the data rate rises. Commonly published typical figures are about 40 m at 1 Mbit/s, 100 m at 500 kbit/s, 250 m at 250 kbit/s and 500 m at 125 kbit/s.

**Bit stuffing:** after five consecutive identical bits, the sender inserts one complementary bit to guarantee edges for synchronization. This lengthens frames by a data-dependent amount.

#### Worst-case frame length and response time

The worst-case transmission time of a CAN message with $s_m$ data bytes (including stuffing and the trailing fixed bits) is:

$$C_m = \left(g + 8 s_m + 13 + \left\lfloor \frac{g + 8 s_m - 1}{4} \right\rfloor\right)\tau_{bit}$$

where $g = 34$ for 11-bit (standard) identifiers and $g = 54$ for 29-bit (extended) identifiers, and $\tau_{bit}$ is the bit time. For $s_m = 8$ and $g = 34$:

$$C_m = \left(34 + 64 + 13 + 24\right)\tau_{bit} = 135\,\tau_{bit}$$

At 500 kbit/s ($\tau_{bit} = 2\ \mu s$), this is $270\ \mu s$.

A message's worst-case response time follows the standard fixed-priority non-preemptive analysis:

$$R_m = J_m + w_m + C_m, \qquad w_m = B_m + \sum_{k \in hp(m)} \left\lceil \frac{w_m + J_k + \tau_{bit}}{T_k} \right\rceil C_k$$

where $J$ is queuing jitter, $B_m$ is blocking by one lower-priority frame already on the bus, $hp(m)$ is the set of higher-priority messages and $T_k$ their periods. The equation for $w_m$ is solved by fixed-point iteration.

**Strengths:** no bandwidth lost to collisions, flexible event-driven traffic, and no central master. **Weaknesses:** low-priority messages can be delayed indefinitely under heavy load, bus length and speed are coupled, and payloads are limited to 8 bytes in classic CAN.

### CSMA/CD and Ethernet

Classic shared-medium Ethernet uses **Carrier Sense Multiple Access with Collision Detection**. Stations sense the medium, transmit when idle and, if two transmissions collide, stop and wait a random backoff before retrying.

**Binary exponential backoff:** after the $n$-th collision, a station waits $k$ slot times, where $k$ is drawn uniformly from $0$ to $2^{\min(n,10)} - 1$. A slot time is 512 bit times, or $51.2\ \mu s$ at 10 Mbit/s. Because the backoff is random, the worst-case delay is not bounded, which is why shared Ethernet is unsuitable for hard real-time control.

**Switched full-duplex Ethernet** removes collisions because each link is point-to-point. Latency then depends on queuing in switches. Real-Time Ethernet technologies address this in several ways: master-controlled cycles (EtherCAT, POWERLINK, SERCOS III), time-slotted scheduling (PROFINET IRT) or prioritization with traffic shaping (IEEE 802.1Q priorities, and the TSN time-aware shaper of IEEE 802.1Qbv with time synchronization via IEEE 802.1AS).

### Time-Division and Time-Triggered Methods

Time-triggered MACs divide time into slots, and each station transmits only in the slot assigned to it. Determinism comes from a shared notion of time instead of from a token or a poll.

- **ControlNet (CIP family, IEC 61158 Type 2):** uses Concurrent Time Domain Multiple Access (CTDMA). Each Network Update Time (NUT) contains a *scheduled* part, an *unscheduled* part and a *guardband*. The scheduled part grants each node a slot in turn, and unscheduled traffic uses whatever time remains.
- **Ethernet POWERLINK (CPF 13):** a *Managing Node* sends a Start of Cyclic (SoC) frame, then polls each *Controlled Node* with a Poll Request (PReq) and receives a Poll Response (PRes) that other nodes may also read. An asynchronous phase then carries non-time-critical traffic in the remainder of the cycle.
- **PROFINET IRT (CPF 3):** the cycle is divided into a reserved *red* phase for isochronous real-time frames, scheduled by the hardware of the switches, and a *green* phase for other traffic. Devices synchronize through a precision time protocol [Unverified: the exact cycle phase naming and minimum cycle depend on the conformance class and edition].
- **SERCOS III (CPF 16):** the master starts each cycle with a Master Synchronization Telegram (MST). A Master Data Telegram (MDT) carries commands and an Amplifier Telegram (AT) carries drive feedback, followed by a non-real-time channel.

**Strengths:** very low jitter and tight cycle times. **Weaknesses:** it needs clock synchronization or a master clock, fixed schedules are less flexible, and engineering effort is higher.

### On-the-Fly and Summation Frame Methods

- **INTERBUS (Type 8):** the master sends one **summation frame** around a ring. Every device holds a shift register, and the data of all devices is shifted through them in one pass. No addresses are needed, because position in the ring identifies each device. A single long frame is efficient for small data sizes but delays every device when any single device has a fault.
- **EtherCAT (CPF 12):** the master sends a standard Ethernet frame through the line or ring of devices. Each device reads its output data and writes its input data **on the fly** as the frame passes. The frame returns to the master, which receives the updated inputs. Only the master initiates transmissions, so there are no collisions, and the cycle time depends on the frame length and the per-device forwarding delay.

### Comparison of Medium Access Methods

| Method | Determinism | Typical latency behavior | Main strengths | Main weaknesses |
| --- | --- | --- | --- | --- |
| Master/slave polling | High, bounded by the poll list | Grows with slave count | Simple slaves, easy analysis | Master single point of failure, slow event response |
| Token passing | High, bounded by $T_{TR}$ | Depends on token rotation | Distributed control, efficient under load | Token loss recovery, overhead at low load |
| Bus arbiter or scheduler | Very high for scheduled traffic | Fixed per macrocycle | Producer-consumer efficiency | Scheduler failure needs a backup |
| Bitwise arbitration (CAN) | High for high-priority messages | Priority dependent | Collision-free, event-driven | Length and speed coupled, low-priority starvation |
| CSMA/CD (shared) | None (probabilistic) | Unbounded in theory | Cheap, flexible | Unsuitable for hard real time |
| TDMA and time-triggered | Very high | Fixed slots, very low jitter | Tightest cycles and synchronization | Needs time sync, rigid schedules |
| Summation and on-the-fly frames | Very high | One pass per cycle | Efficient for small data | Ring or line dependencies, device delays add up |

### Practical Examples

#### Example 1: Simulating CAN bitwise arbitration

The snippet below models three nodes contending for the bus with 11-bit identifiers. The bus level is the minimum of all transmitted bits because the dominant level is 0.

```python
def arbitrate(ids, width=11):
    active = set(ids)
    for pos in range(width - 1, -1, -1):
        bits = {i: (i >> pos) & 1 for i in active}
        bus = min(bits.values())              # dominant (0) overrides recessive (1)
        for i in sorted(active):
            if bits[i] == 1 and bus == 0:
                print(f"node 0x{i:03X} lost arbitration at bit {pos} (sent 1, bus 0)")
        active = {i for i in active if bits[i] == bus}
    return active.pop()

winner = arbitrate([0x2A5, 0x2A1, 0x3C0])
print(f"winner: 0x{winner:03X}")
```

**Output**

```text
node 0x3C0 lost arbitration at bit 8 (sent 1, bus 0)
node 0x2A5 lost arbitration at bit 2 (sent 1, bus 0)
winner: 0x2A1
```

The bit-by-bit trace for the three identifiers (MSB first) shows why. Bit 8 removes `0x3C0`, and bit 2 removes `0x2A5`.

| Bit position | 10 | 9 | 8 | 7 | 6 | 5 | 4 | 3 | 2 | 1 | 0 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `0x2A5` | 0 | 1 | 0 | 1 | 0 | 1 | 0 | 0 | 1 | 0 | 1 |
| `0x2A1` | 0 | 1 | 0 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 1 |
| `0x3C0` | 0 | 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| Bus | 0 | 1 | 0 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 1 |

The resulting bus pattern equals the identifier of the winner, `0x2A1`.

#### Example 2: PROFIBUS DP polling cycle estimate

A DP master polls each slave with one SRD message cycle. In an SD2 frame without SAP fields, the overhead is 9 characters (SD2, LE, LEr, SD2, DA, SA, FC, FCS, ED), and each character takes 11 bit times. The cycle time per slave is then:

$$T_{MC} = T_{req} + T_{SDR} + T_{resp} + T_{ID1}$$

```python
def dp_cycle_bits(n_out, n_in, t_sdr=11, t_id1=37, overhead=9, bits_per_char=11):
    req = (overhead + n_out) * bits_per_char
    resp = (overhead + n_in) * bits_per_char
    return req + t_sdr + resp + t_id1

baud = 1_500_000
per_slave = dp_cycle_bits(n_out=4, n_in=4)
slaves = 10
total_bits = per_slave * slaves
print(f"bits per slave: {per_slave}")
print(f"{slaves} slaves: {total_bits} bit times = {total_bits / baud * 1e3:.3f} ms")
```

**Output**

```text
bits per slave: 334
10 slaves: 3340 bit times = 2.227 ms
```

This is a lower-bound estimate. The values of $T_{SDR}$ and $T_{ID1}$ here are assumed for illustration, since real values are set by the bus parameters and the slave capabilities. The estimate also ignores token passing, GAP maintenance, acyclic messages and any repeated frames, so a real cycle is longer.

#### Example 3: Token holding time

If the target rotation time is $T_{TR} = 5\ \text{ms}$ and a master measures a real rotation time $T_{RR} = 3.2\ \text{ms}$, then:

$$T_{TH} = 5 - 3.2 = 1.8\ \text{ms}$$

The master may use the 1.8 ms for additional high-priority cycles, then low-priority cycles and gap maintenance. If instead $T_{RR} = 5.4\ \text{ms}$, then $T_{TH} = -0.4\ \text{ms}$ and the master may still run exactly one high-priority message cycle before passing the token.

### Selecting an Arbitration Method

- **Cyclic I/O with many slaves and a single controller:** polling or on-the-fly frames, which give short and predictable cycles.
- **Multiple controllers sharing one bus:** token passing or a scheduler with backup (PROFIBUS multi-master, FOUNDATION Fieldbus link masters).
- **Event-driven control networks with priorities:** bitwise arbitration (CAN-based).
- **Synchronized motion control with tight jitter:** time-triggered or master-timed methods (EtherCAT, POWERLINK, PROFINET IRT, SERCOS III).
- **Converged IT and OT traffic:** switched Ethernet with priorities and TSN shaping, where the shaping features are supported end to end [Unverified: product support varies].

### Common Pitfalls

- **Setting $T_{TR}$ too low in PROFIBUS:** low-priority and acyclic traffic is starved and the GAP update never gets time. Setting it too high delays token rotation unnecessarily.
- **Leaving HSA at its maximum:** wasted GAP probes lengthen each rotation.
- **Duplicate station addresses:** two stations with the same address disrupt the token ring and can cause hard-to-trace faults.
- **Underestimating CAN worst-case load:** average bus load looks harmless, but bit stuffing, blocking and bursts push low-priority messages past their deadlines. Keep bus load comfortably below the saturation point.
- **Duplicate CAN identifiers from different senders:** arbitration cannot distinguish them and can produce bit errors.
- **Ignoring turnaround and idle times:** the response delay of slow slaves directly adds to the polling cycle.
- **Mixing time-critical and bulk traffic on unmanaged Ethernet:** queuing in switches ruins determinism. Use RTE profiles or TSN shaping.
- **No backup scheduler:** a single LAS or managing node is a single point of failure unless a standby is configured.

**Key Points**

- The DLL provides framing, addressing, error detection, acknowledged and unacknowledged transfers, request-response exchange and link management, defined in IEC 61158 Part 3 (services) and Part 4 (protocol).
- Bus arbitration decides who transmits and when. The main families are polling, token passing, scheduler or arbiter control, bitwise arbitration, CSMA/CD, time-triggered slots and on-the-fly frames.
- PROFIBUS combines token passing among masters with polling of slaves. The token holding time is $T_{TH} = T_{TR} - T_{RR}$, and one high-priority cycle is always allowed.
- FOUNDATION Fieldbus H1 uses a Link Active Scheduler with Compel Data for scheduled publisher-subscriber traffic and Pass Token for unscheduled traffic.
- CAN arbitration is non-destructive: the dominant bit wins, so the lowest identifier has the highest priority. Bus length and bit rate are coupled.
- Shared Ethernet CSMA/CD is probabilistic, so industrial Ethernet relies on master-timed cycles, time slots or traffic shaping.
- Worst-case analysis (token rotation, CAN response time, polling cycle) is how deterministic behavior is verified.

**Related Topics**

- IEC 61158-3 and 61158-4 DLL service and protocol definitions
- PROFIBUS FDL state machines and bus parameter configuration
- FOUNDATION Fieldbus H1 LAS scheduling and macrocycle design
- CAN frame formats, error confinement and bit timing
- Worst-case response time analysis for CAN and token networks
- Ethernet POWERLINK, EtherCAT and SERCOS III cycle structure
- PROFINET IRT scheduling and synchronization
- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1AS, 802.1Qbu, 802.1CB)
- Redundancy and fault recovery at the DLL (ring recovery, backup masters)
- Application layer services and device profiles
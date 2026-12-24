## SCADA Architecture and Polling Strategies


### Purpose and Scope

**SCADA (Supervisory Control and Data Acquisition)** is a class of system that acquires data from geographically dispersed or large-scale assets (pipelines, substations, water networks, wellheads, rail, building portfolios), presents it to operators, archives it, and allows supervisory commands to be sent back. A **SCADA architecture** is the arrangement of field devices, communication paths, master-station software, and security boundaries that implements these functions. A **polling strategy** is the set of rules by which the master station schedules data exchanges with remote devices: who is asked, for what data, how often, in what order, and what happens on failure.

Unlike a PLC or DCS on a local control network, SCADA must tolerate slow, shared, lossy, and sometimes metered links. Communication is therefore a first-order design constraint, and the polling strategy largely determines data freshness, channel utilization, and behavior during outages.

**Key Points**

- In a polled system the **master initiates every exchange**, so channel capacity, not data activity, sets the update rate. A fully polled channel is busy whether or not anything changes.
- **Report by exception (RBE)** transfers data only when it changes, which saves capacity but needs a periodic integrity check, because silence is ambiguous (no change, or link lost).
- On keyed radio and serial links, fixed per-exchange overhead (key-up, turnaround, framing) often dominates payload time. Reducing the **number of exchanges** helps more than reducing their size.
- Protocol features (event buffers, timestamps, class-based polling, unsolicited responses) decide which strategies are possible. Parameter names, defaults, and limits are vendor- and firmware-specific, so verify them against device documentation.

### SCADA Functional Model

| Function | Description | Typical location |
| --- | --- | --- |
| Data acquisition | Reading analog values, status points, counters, and events from field I/O | RTU, PLC, IED, flow computer |
| Communication | Transport of requests, responses, events, and commands | Radio, cellular, fiber, leased line, IP WAN |
| Master-station data handling | Protocol drivers, scan scheduling, quality assignment, real-time database | Front-end processor (FEP) or communication server |
| Supervisory control | Operator commands (open, close, set point) with select-before-operate and interlocks | SCADA server and field device |
| Presentation | Displays, trends, alarm lists | HMI clients |
| Alarm and event management | Limit checking, prioritization, acknowledgment, sequence of events | SCADA server |
| Archiving | Long-term storage, backfill after outages | Historian |
| Integration | OPC UA, ICCP/TASE.2, APIs to GIS, CMMS, MES, enterprise | Gateways, DMZ servers |

An **RTU (Remote Terminal Unit)** is a field device built for remote, wide-area operation, usually with an event buffer, time stamping, battery backup, and support for several communication protocols. A **PLC** can fill the same role when it is given a SCADA-capable protocol stack. An **IED (Intelligent Electronic Device)** is a protective or metering device common in electrical substations.

### Architecture Generations

| Generation | Characteristics | Typical communication |
| --- | --- | --- |
| Monolithic | Mainframe-based master, proprietary and standalone | Dedicated serial lines |
| Distributed | Several stations share functions over a LAN, still vendor-proprietary | Serial WAN, proprietary protocols |
| Networked | Open standards, TCP/IP, multi-vendor integration, redundancy | Mixed serial and IP, DNP3, IEC 60870-5, Modbus, OPC |
| Internet-of-Things and cloud-connected | Edge gateways, publish/subscribe, remote and cloud-hosted analytics, web clients | Cellular, MQTT, OPC UA, REST |

Real utilities and pipelines usually run a blend: a networked core with legacy serial or radio branches reached through terminal servers and gateways.

### Reference Architecture

```mermaid
flowchart TD
    subgraph CC["Control center"]
        HMI["Operator HMI clients"]
        SRV["SCADA servers: primary and standby"]
        RTDB["Real-time database and alarm engine"]
        HIST["Historian"]
        FEP["Front-end processors: protocol drivers and scan scheduler"]
        HMI --> SRV
        SRV --> RTDB
        RTDB --> HIST
        SRV --> FEP
    end
    FW["Firewalls and industrial DMZ"] --> SRV
    ENT["Enterprise systems: MES, GIS, CMMS, analytics"] --> FW
    FEP -->|"IP WAN: fiber, MPLS, private cellular"| GW["Site gateways"]
    FEP -->|"Serial radio, leased line"| RAD["Radio master and multidrop serial channel"]
    GW --> PLC1["Station PLC"]
    GW --> RTU1["RTU"]
    RAD --> RTU2["RTU"]
    RAD --> RTU3["RTU"]
    PLC1 --> FLD1["Field I/O"]
    RTU1 --> FLD2["Field I/O"]
    RTU2 --> FLD3["Field I/O"]
    RTU3 --> FLD4["Field I/O"]
```

#### Master-Station Components

| Component | Role | Design notes |
| --- | --- | --- |
| Front-end processor / communication server | Runs protocol drivers, executes the poll schedule, manages channel and session state | Often deployed in pairs. Isolating it from HMI load keeps poll timing stable |
| SCADA server | Applies scaling, limit checks, alarm logic, and command authorization | Hot-standby pair with state synchronization is common |
| Real-time database | Holds the current value, quality, and timestamp of every point | Quality flags (good, bad, stale, manually substituted) are essential for operators |
| Historian | Stores time series, supports backfill of buffered field data | Store timestamps from the source device where available |
| HMI clients | Displays and operator interaction | Client refresh rate is separate from field poll rate |
| Gateways / DMZ servers | Expose data to enterprise or third parties | One-way or tightly filtered flows |

### Communication Paths and Topologies

| Medium | Typical characteristics (orders of magnitude) | Polling implications |
| --- | --- | --- |
| Leased serial line / dedicated copper | Low speed, private, fixed latency | Simple round-robin works, each exchange is predictable |
| Licensed VHF/UHF radio (multidrop) | Often 1.2 to 19.2 kbit/s, half-duplex, shared channel, key-up time per transmission | Strong dependence on exchange count. Collisions possible with unsolicited traffic |
| Unlicensed spread-spectrum radio | Higher rates, interference-prone | Retries and timeouts matter |
| Cellular (LTE, LTE-M, NB-IoT, 5G) | Metered data, variable latency, NAT, session timeouts | Prefer RBE, persistent sessions, small payloads, private APN |
| Satellite | High latency (geostationary round trip is commonly several hundred milliseconds) | Long timeouts, few exchanges, large blocks |
| Fiber / Ethernet / MPLS | High bandwidth, low latency | Many concurrent sessions, rate bounded by outstation and FEP capacity |
| Microwave, power-line carrier | Application-specific | Treat like a shared, lower-rate channel |

Topologies include point-to-point, multidrop (one master, many outstations on a shared channel), star (IP sessions from a master to each site), ring (fiber), and hierarchical (site-level SCADA aggregating into a regional or enterprise master).

### Redundancy and Availability

| Layer | Typical mechanism |
| --- | --- |
| SCADA servers | Hot-standby pair with heartbeat and state synchronization, or an active/active cluster |
| Front-end processors | Dual FEPs, one active per channel, fast switchover |
| Communication paths | Primary and backup media (for example fiber primary with cellular backup), automatic path selection |
| Control centers | Geographically separated backup center with data replication |
| Field | Dual communication ports on critical RTUs, redundant power and batteries |

Availability of a series chain of elements is the product of their availabilities, and independent parallel paths raise it:

$$A_{series} = \prod_{i=1}^{n} A_i \qquad A_{parallel} = 1 - \prod_{i=1}^{k} (1 - A_i)$$

Failover must be coordinated with the polling logic. After a switchover the new active FEP should resume sessions, restore the point of last confirmed events where the protocol allows it, and avoid sending every outstation an integrity poll at the same instant.

### End-to-End Data Path and Latency

A field change reaches the operator through several stages, each adding delay:

$$T_{e2e} = T_{sensor} + T_{rtu} + T_{wait} + T_{poll} + T_{fep} + T_{rtdb} + T_{hmi}$$

where $T_{sensor}$ is transmitter and signal conditioning delay, $T_{rtu}$ the RTU scan and database update, $T_{wait}$ the wait until the master asks (between $0$ and the poll cycle time in a polled system), $T_{poll}$ the exchange time, and $T_{fep}$, $T_{rtdb}$, $T_{hmi}$ the master-side processing and display refresh.

The dominant term is usually $T_{wait}$ on slow channels. For a polled system with cycle time $T_{cycle}$, the data age at the master has these properties:

$$T_{age,avg} \approx \frac{T_{cycle}}{2} + t_{poll} \qquad T_{age,max} \approx T_{cycle} + t_{poll}$$

A rule of thumb is to choose $T_{cycle}$ well below the fastest process dynamics the operator needs to follow, for example a fifth of the relevant time constant [Inference]. Signals that can change and revert between polls (momentary status, short pulses) are invisible to polling and need counters, event buffers, or sequence-of-events recording at the RTU.

### Polling Fundamentals

#### Exchange Time Model

For a serial or radio link with data rate $R$ (bit/s), $b$ bits on the wire per byte (10 for 8N1 framing), request length $L_{req}$ and response length $L_{resp}$ (bytes), key-up or modem synchronization time $t_{key}$ per transmission, and remote turnaround $t_{rem}$:

$$t_{poll} = \frac{b\,L_{req}}{R} + \frac{b\,L_{resp}}{R} + 2\,t_{key} + t_{rem}$$

Link-layer framing, CRCs, and transport headers belong in $L_{req}$ and $L_{resp}$. For IP networks the equivalent model is the round-trip time plus outstation processing, and exchanges to different outstations can overlap.

#### Cycle Time with Retries

With per-attempt failure probability $p$, response timeout $T_{to}$, and $r$ retries, the expected time for one outstation is:

$$E = \left(\sum_{k=1}^{r+1} p^{k}\right) T_{to} + \left(1 - p^{r+1}\right) t_{poll}$$

The first term is the expected time wasted on failed attempts, the second the expected successful exchange. For a sequential round-robin over $N$ outstations:

$$T_{cycle} = \sum_{i=1}^{N} E_i$$

With $C$ independent concurrent sessions (IP networks), $T_{cycle} \approx \dfrac{1}{C}\sum_{i} E_i$, limited by FEP and outstation capacity.

#### Scan Classes

Outstations or points are assigned to **scan classes** with a multiplier $m_c$, meaning the class is polled every $m_c$-th cycle. If class $c$ contains $N_c$ outstations:

$$T_{cycle} = \sum_{c} \frac{N_c}{m_c}\,E$$

The update interval of class $c$ is then $m_c \cdot T_{cycle}$.

### Polling Strategies

| Strategy | How it works | Strengths | Weaknesses | Typical use |
| --- | --- | --- | --- | --- |
| Cyclic round-robin (static poll) | Master reads the full data set from every outstation in turn | Simple, deterministic, easy to reason about | Wastes capacity on unchanged data, cycle time grows linearly with $N$ | Small systems, serial links, Modbus |
| Scan classes (fast/slow) | Critical outstations or points polled each cycle, others every $m$-th cycle | Faster updates for important points | Configuration effort, slow-class data may be stale | Mixed-criticality systems |
| Exception polling (event polling) | Master frequently polls only for **changes**. A periodic integrity poll reads all static data | Master keeps control of the channel, no collisions, lower payload | Still one exchange per outstation per poll, so overhead dominates on keyed radio | Multidrop radio with event-capable protocols |
| Unsolicited reporting (RBE) | Outstation sends changes on its own after detecting them | Lowest latency and channel use when changes are rare | Collisions on shared channels, silence is ambiguous, burst risk | IP links, cellular, point-to-point |
| Hybrid | Unsolicited events plus periodic integrity or event polls as a safety net | Fast events with verified consistency | More configuration, two paths to test | Most modern IP-based systems |
| Adaptive polling | Poll rate rises for outstations in alarm, near limits, or with active events, falls otherwise | Balances freshness and load | Needs careful design to avoid oscillation | Large systems with highly variable activity |
| Demand (on-request) polling | Operator-initiated reads of specific points | Minimal baseline traffic | Not suitable for alarming | Diagnostics, rarely changing data |
| Polling with backoff for failed devices | Outstations that stop answering are polled less often with growing intervals | Prevents offline devices from stalling the cycle | Slower detection of recovery | Always, on shared channels |
| Publish/subscribe (MQTT, OPC UA subscriptions) | Edge node publishes changes to a broker or server, which fans them out | Scales to many consumers, RBE by design | Needs broker/server availability, session management | Cellular, cloud-connected, IT/OT integration |

#### Exception Polling Versus Static Polling

Outstations that support event classes allow the master to ask "what changed?" in a short exchange. The response when nothing changed is very small, but each exchange still pays key-up, turnaround, and framing costs. The saving therefore depends on the ratio of payload to fixed overhead, as the worked example below shows.

### Protocol-Specific Polling Mechanisms

#### Modbus (RTU and TCP)

Modbus is strictly master/slave (client/server on TCP): slaves never initiate. There is no native event buffer or process timestamping, so polling is the only strategy and the master infers changes by comparison. Practical limits include 125 registers per read (function 03) and 247 slave addresses on a serial bus. Shorter polling cycles and sensible block grouping (contiguous register maps) are the main optimization levers. Gateways that translate Modbus to a higher-level protocol must timestamp at the gateway, so that time is not the time of the field event.

#### DNP3 (IEEE 1815)

DNP3 organizes data into **static data** and **event data**.

- **Class 0** denotes the current static values of all points.
- **Class 1, 2, and 3** denote event data of decreasing or configurable priority. Events carry (optionally) a source timestamp and are held in an outstation buffer until the master confirms them.
- An **integrity poll** reads Class 1, 2, 3, and 0 together (often written "class 1230"), giving the master a consistent baseline plus all pending events.
- An **event poll** reads only Class 1, 2, and 3.
- **Unsolicited responses** (function code 130, 0x82) let the outstation report events without a request once the master enables them (Enable Unsolicited, function code 20). The master acknowledges with a Confirm.
- The **Internal Indications (IIN)** bits in every response flag pending class events, a need for time synchronization, device restart, and event-buffer overflow, so the master can trigger an event poll when needed instead of polling blindly.

```mermaid
sequenceDiagram
    participant M as Master FEP
    participant O as Outstation
    M->>O: READ Class 1 2 3 and 0 - integrity poll
    O-->>M: RESPONSE static data and buffered events
    M->>O: CONFIRM when requested
    Note over O: Field change occurs and event is buffered with a timestamp
    O-->>M: UNSOLICITED RESPONSE if enabled
    M->>O: CONFIRM
    M->>O: READ Class 1 2 3 - event poll
    O-->>M: RESPONSE with new events or empty response with IIN bits
    Note over M,O: Master periodically repeats the integrity poll to verify consistency
```

When several masters or sessions talk to one outstation, event delivery and buffer-clearing behavior is implementation-specific, so the device profile must be checked and a single authoritative master is generally the safest design.

#### IEC 60870-5-101 / 104

These are common in electrical utilities (101 is serial, 104 runs over TCP, default port 2404).

- A **general interrogation** command (type ID 100) requests all current values.
- **Cause of transmission** values distinguish data origin: periodic/cyclic (1), background scan (2), spontaneous (3), interrogated by station (20).
- Spontaneous transmission is the RBE mechanism, and background scan is a slow cyclic refresh in the background.
- IEC 104 uses supervision timers (commonly t1 = 15 s, t2 = 10 s, t3 = 20 s, with window parameters k = 12 and w = 8 as typical defaults) that govern acknowledgment and link-test behavior.

#### OPC UA

OPC UA uses client/server sessions with **subscriptions**. The server samples each monitored item at a **sampling interval**, applies a filter (for example an absolute or percentage deadband), queues changes, and sends them at the **publishing interval**. Keep-alive messages, lifetime counts, and queue sizes control behavior during link disruption. Sampling faster than the underlying source updates adds load without new information.

#### MQTT with Sparkplug

MQTT is a publish/subscribe transport. The Sparkplug specification defines a topic namespace and payload so that edge nodes announce themselves with birth messages (NBIRTH, DBIRTH), publish changes (NDATA, DDATA), and are reported dead through a last-will message (NDEATH). This provides RBE with built-in presence information, avoiding the silence ambiguity of raw unsolicited reporting. Broker availability, QoS selection, and store-and-forward at the edge are design items.

### Cyclic Polling Versus Report by Exception

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Cyclic Polling Versus Report by Exception (svg_diagram)</title>
<rect x="0" y="0" width="900" height="320" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Cyclic Polling Versus Report by Exception (svg_diagram)</text>

<text x="20" y="92" font-size="13" fill="`#111111`">Cyclic polling</text>

<rect x="120" y="70" width="80" height="36" fill="`#e8f1fb`" stroke="`#2b5d9b`" stroke-width="2" />

<text x="160" y="93" text-anchor="middle" font-size="12" fill="`#111111`">RTU 1</text>

<rect x="200" y="70" width="80" height="36" fill="`#e8f1fb`" stroke="`#2b5d9b`" stroke-width="2" />

<text x="240" y="93" text-anchor="middle" font-size="12" fill="`#111111`">RTU 2</text>

<rect x="280" y="70" width="80" height="36" fill="`#e8f1fb`" stroke="`#2b5d9b`" stroke-width="2" />

<text x="320" y="93" text-anchor="middle" font-size="12" fill="`#111111`">RTU 3</text>

<rect x="360" y="70" width="80" height="36" fill="`#e8f1fb`" stroke="`#2b5d9b`" stroke-width="2" />

<text x="400" y="93" text-anchor="middle" font-size="12" fill="`#111111`">RTU 4</text>

<rect x="440" y="70" width="80" height="36" fill="`#fdeedd`" stroke="`#b86a14`" stroke-width="2" />

<text x="480" y="93" text-anchor="middle" font-size="12" fill="`#111111`">RTU 1</text>

<rect x="520" y="70" width="80" height="36" fill="`#e8f1fb`" stroke="`#2b5d9b`" stroke-width="2" />

<text x="560" y="93" text-anchor="middle" font-size="12" fill="`#111111`">RTU 2</text>

<rect x="600" y="70" width="80" height="36" fill="`#e8f1fb`" stroke="`#2b5d9b`" stroke-width="2" />

<text x="640" y="93" text-anchor="middle" font-size="12" fill="`#111111`">RTU 3</text>

<rect x="680" y="70" width="80" height="36" fill="`#e8f1fb`" stroke="`#2b5d9b`" stroke-width="2" />

<text x="720" y="93" text-anchor="middle" font-size="12" fill="`#111111`">RTU 4</text>

<line x1="210" y1="54" x2="210" y2="68" stroke="#c62828" stroke-width="3" />
<text x="216" y="62" font-size="11" fill="#c62828">field event at RTU 1</text>
<line x1="120" y1="120" x2="440" y2="120" stroke="#555555" stroke-width="1.5" />
<line x1="120" y1="114" x2="120" y2="126" stroke="#555555" stroke-width="1.5" />
<line x1="440" y1="114" x2="440" y2="126" stroke="#555555" stroke-width="1.5" />
<text x="280" y="138" text-anchor="middle" font-size="11" fill="#111111">one poll cycle</text>
<line x1="210" y1="156" x2="476" y2="156" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ah)" />
<text x="345" y="176" text-anchor="middle" font-size="11" fill="#111111">event reaches the master only when RTU 1 is polled again (up to one cycle plus poll time)</text>

<text x="20" y="240" font-size="13" fill="`#111111`">Report by</text>

<text x="20" y="256" font-size="13" fill="`#111111`">exception</text>

<line x1="120" y1="245" x2="860" y2="245" stroke="`#bbbbbb`" stroke-width="1" />

<line x1="210" y1="222" x2="210" y2="245" stroke="`#c62828`" stroke-width="3" />

<text x="216" y="218" font-size="11" fill="`#c62828`">field event at RTU 1</text>

<rect x="214" y="229" width="60" height="32" fill="`#fdeedd`" stroke="`#b86a14`" stroke-width="2" />

<text x="244" y="249" text-anchor="middle" font-size="11" fill="`#111111`">unsol.</text>

<rect x="640" y="229" width="140" height="32" fill="`#e8f1fb`" stroke="`#2b5d9b`" stroke-width="2" />

<text x="710" y="249" text-anchor="middle" font-size="11" fill="`#111111`">integrity poll</text>

<text x="450" y="290" text-anchor="middle" font-size="11" fill="`#111111`">event delivered after one message time. A periodic integrity poll recovers lost events and confirms link health</text>

<line x1="120" y1="306" x2="840" y2="306" stroke="#333333" stroke-width="1.5" marker-end="url(#ah)" />
<text x="860" y="310" font-size="11" fill="#111111">time</text>
</svg>

### Worked Example: Radio Multidrop Channel

**Example**

A pipeline master polls 40 RTUs over a half-duplex 9600 bit/s licensed radio channel.

Assumptions:

- 8N1 framing, so $b = 10$ bits per byte.
- Static poll: request 12 bytes, response 60 bytes (including link-layer framing).
- Key-up/modem synchronization $t_{key} = 50$ ms per transmission, remote turnaround $t_{rem} = 20$ ms.
- Response timeout $T_{to} = 500$ ms, two retries ($r = 2$).
- Per-attempt failure probability $p = 0.05$.

Per-exchange time:

$$t_{poll} = \frac{10 \times 12}{9600} + \frac{10 \times 60}{9600} + 2(0.05) + 0.02 = 0.0125 + 0.0625 + 0.1 + 0.02 = 0.195\ \text{s}$$

Expected time per RTU with failures:

$$E = (0.05 + 0.05^2 + 0.05^3)(0.5) + (1 - 0.05^3)(0.195) \approx 0.0263 + 0.1950 = 0.2213\ \text{s}$$

Cycle times:

- Ideal ($p = 0$): $40 \times 0.195 = 7.80$ s.
- With $p = 0.05$: $40 \times 0.2213 \approx 8.85$ s.
- Three RTUs offline, polled every cycle without backoff: each costs $(r+1)\,T_{to} = 1.5$ s, so $37 \times 0.2213 + 3 \times 1.5 \approx 12.69$ s. Three dead devices lengthen every other device's update by about 4.5 s.
- Offline RTUs parked (polled rarely): $37 \times 0.2213 \approx 8.19$ s.
- Scan classes with 8 critical RTUs every cycle and 32 others every fifth cycle: $T_{cycle} = (8 + 32/5)\,E \approx 14.4 \times 0.2213 \approx 3.19$ s, so critical RTUs refresh every 3.19 s and the others every 5 × 3.19 ≈ 15.93 s.
- Exception polling with empty responses (12-byte request, 18-byte response): $t_{poll} = 0.03125 + 0.1 + 0.02 = 0.15125$ s, so a cycle takes $40 \times 0.15125 = 6.05$ s. This is only about 22% faster than the static poll because key-up and turnaround dominate.

**Unsolicited reporting on the same channel**

Suppose each RTU averages $\lambda = 2$ events per minute and each unsolicited message is 40 bytes. The message airtime is $t_{msg} = \frac{10 \times 40}{9600} + 0.05 \approx 0.0917$ s, and the offered load is:

$$G = N\,\lambda\,t_{msg} = 40 \times \frac{2}{60} \times 0.0917 \approx 0.122$$

If transmissions are uncoordinated (pure ALOHA behavior), the probability that a message avoids collision is approximately:

$$P_s = e^{-2G} = e^{-0.244} \approx 0.783$$

so about 22% of messages would collide and rely on retries. Maximum throughput of pure ALOHA is $1/(2e) \approx 18.4\%$ of channel capacity. Radios with listen-before-talk, outstation random backoff on unsolicited retries, or a master that grants transmit slots reduce this loss. The pure-ALOHA figure is a pessimistic bound that illustrates why RBE on a shared uncoordinated channel needs care, and burst events (for example a regional power failure making all RTUs report at once) are worse than the average.

#### Reproducing the Numbers

```python
import math

BAUD = 9600
BITS_PER_BYTE = 10        # 8N1 framing
KEYUP_S = 0.05            # key-up / modem sync, per transmission
REMOTE_S = 0.02           # outstation turnaround
TIMEOUT_S = 0.5
RETRIES = 2


def airtime(nbytes):
    return nbytes * BITS_PER_BYTE / BAUD


def poll_time(req_b=12, resp_b=60):
    return airtime(req_b) + airtime(resp_b) + 2 * KEYUP_S + REMOTE_S


def expected_rtu_time(p, t_poll):
    attempts = RETRIES + 1
    failed = sum(p ** i for i in range(1, attempts + 1))
    success = 1 - p ** attempts
    return failed * TIMEOUT_S + success * t_poll


n, n_off = 40, 3
t = poll_time()
e0 = expected_rtu_time(0.0, t)
e5 = expected_rtu_time(0.05, t)

print(f"Per-RTU static poll time: {t:.3f} s")
print(f"Cycle, {n} RTUs, ideal: {n * e0:.2f} s")
print(f"Cycle, {n} RTUs, p=5%: {n * e5:.2f} s")
off_cycle = (n - n_off) * e5 + n_off * (RETRIES + 1) * TIMEOUT_S
print(f"Cycle, {n_off} offline, no backoff: {off_cycle:.2f} s")
print(f"Cycle, {n_off} offline, parked: {(n - n_off) * e5:.2f} s")
fast = (8 + 32 / 5) * e5
print(f"Scan classes: fast update {fast:.2f} s, slow update {5 * fast:.2f} s")
print(f"Event-poll cycle (empty responses): {n * poll_time(12, 18):.2f} s")

msg_s = airtime(40) + KEYUP_S
G = n * (2 / 60) * msg_s
print(f"Unsolicited offered load G: {G:.1%}")
print(f"Pure-ALOHA success probability: {math.exp(-2 * G):.3f}")
print(f"Integrity-poll load (every 15 min): {n / 900 * t:.2%}")
```

**Output**

```text
Per-RTU static poll time: 0.195 s
Cycle, 40 RTUs, ideal: 7.80 s
Cycle, 40 RTUs, p=5%: 8.85 s
Cycle, 3 offline, no backoff: 12.69 s
Cycle, 3 offline, parked: 8.19 s
Scan classes: fast update 3.19 s, slow update 15.93 s
Event-poll cycle (empty responses): 6.05 s
Unsolicited offered load G: 12.2%
Pure-ALOHA success probability: 0.783
Integrity-poll load (every 15 min): 0.87%
```

### Scheduler Design

A robust master-side scheduler treats the channel as a scarce resource and orders work by priority.

| Priority | Job type | Reason |
| --- | --- | --- |
| 1 (highest) | Operator control commands (select, operate, set point) | Command latency must stay bounded |
| 2 | Event polls and acknowledgments (confirms) | Alarms and state changes, and buffer clearance in the outstation |
| 3 | Fast-class static polls | Critical measurements |
| 4 | Slow-class static polls | Background data |
| 5 | Integrity polls, time synchronization, diagnostics | Consistency and housekeeping, staggered |

Command latency in a polled system is bounded by the remaining time of the exchange in progress plus the command exchange itself:

$$T_{cmd,max} \approx t_{poll,max} + t_{cmd}$$

A command that must wait for a full poll cycle indicates a scheduler that does not preempt between exchanges.

```python
# Illustrative pseudocode for one communication channel
def channel_loop(ch):
    while True:
        job = ch.next_job()          # command > event poll > fast > slow > integrity
        if job is None:
            sleep_until(ch.next_due_time())
            continue

        ok = ch.exchange(job.station, job.request,
                         timeout=ch.timeout, retries=ch.retries)
        job.station.record(ok)

        if not ok and job.station.consecutive_failures >= 3:
            ch.park(job.station)     # exponential backoff, mark points bad quality
        elif ok and job.station.iin.events_pending:
            ch.enqueue(event_poll(job.station), priority=EVENT)
```

#### Illustrative Scan Configuration

The schema below is hypothetical and meant only to show typical parameters.

```yaml
channel:
  name: radio-north
  protocol: dnp3-serial
  baud: 9600
  response_timeout_ms: 500
  retries: 2

scan_classes:
  fast:
    outstations: [RTU-001, RTU-002, RTU-003]
    event_poll_period_s: 3
    static_poll_every_n_cycles: 1
    integrity_poll_period_s: 900
  slow:
    outstations: [RTU-010, RTU-011]
    event_poll_period_s: 15
    static_poll_every_n_cycles: 5
    integrity_poll_period_s: 3600

offline_policy:
  failures_before_park: 3
  backoff_s: [30, 60, 120, 300]   # then hold at the last value
  stale_quality_after_s: 60

startup:
  stagger_integrity_polls: true
  max_concurrent_integrity: 2
```

### Time, Timestamps, and Sequence of Events

Polling delays the master's knowledge of a change, so the **source timestamp** assigned at the RTU (not the time the master received the data) should drive alarm ordering and historian records. This requires time synchronization of the RTUs.

A common approach measures the round-trip delay and corrects for it. If the master sends a delay-measurement request at time $T_1$, receives the response at $T_4$, and the outstation reports its processing time $t_{proc}$, the one-way delay estimate (assuming symmetric paths) is:

$$t_{owd} = \frac{(T_4 - T_1) - t_{proc}}{2}$$

The master then writes the time as its current time plus $t_{owd}$. Asymmetric delays (typical on radio and cellular) limit the accuracy. Where tighter accuracy is needed, RTUs use GNSS, IRIG-B, NTP, or PTP sources locally. Outstations flag a need for time synchronization (for example the DNP3 "need time" indication), and the master should react by resynchronizing at low priority.

**Event buffer sizing** during a communication outage requires the buffer to hold all events that can occur until the link returns:

$$N_{buf} \ge \lambda_{peak}\,T_{outage}$$

With an average of 2 events per minute and a 4-hour outage, 480 events must be buffered, and larger for burst conditions. An overflow indication means the master has lost events and should treat its state as uncertain until a full integrity poll completes.

### Detecting Communication Loss and Stale Data

| Strategy | Detection time (approximate) | Notes |
| --- | --- | --- |
| Cyclic polling | $T_{cycle} + (r+1)\,T_{to}$ per failed exchange, times the failure threshold | Failure is observed directly |
| Exception polling | Same as above for the event polls | Empty responses still prove the link is alive |
| Unsolicited RBE only | Unbounded without a heartbeat | Silence is ambiguous |
| RBE plus periodic integrity poll or keep-alive | About $m\,T_{int}$ for $m$ missed intervals | Choose $T_{int}$ to match the loss-detection requirement |
| TCP session with keep-alive | Set by keep-alive interval and retry count | TCP may take minutes to notice a dead peer without tuned keep-alives |

Every point should carry a **quality** attribute. A point is marked stale when no update or confirming exchange has been received within a staleness timeout:

$$T_{stale} > T_{int} + \text{margin}$$

Showing the last known value with a stale or bad-quality flag is safer than showing an unflagged old value.

### Recovery and Startup Behavior

- After a master restart or channel recovery, all outstations need an integrity poll and event retrieval. Doing this simultaneously creates a load spike, so stagger the starts and cap concurrency.
- After a regional outage, many RTUs release buffered events at once. Limit event poll sizes, process alarms with flood protection, and prioritize recent over historic data for the operator display while still archiving the historical records.
- Re-enable unsolicited reporting after restarts, since many outstations disable it after a reset.
- On FEP failover, the new active server should resume from confirmed events and avoid duplicated or lost events. Whether duplicates can occur depends on when acknowledgments were sent, so alarm handling should be idempotent where possible.

### IP Network Considerations

- **Concurrency**: independent TCP sessions let the FEP poll many outstations in parallel, so cycle time becomes roughly $N\,E / C$. FEP limits (sockets, threads) and outstation connection limits cap $C$.
- **Persistent sessions** avoid repeated TCP and TLS handshakes, which is important on metered cellular links. NAT and carrier timeouts can silently close idle sessions, so application-level keep-alives or tuned TCP keep-alives are needed.
- **Outstation-initiated connections**: some stacks let the field device dial in to the master, which avoids inbound firewall rules and static addresses at remote sites. Support depends on the protocol stack.
- **Latency and jitter** from cellular or satellite require longer timeouts, so the timeout should be set from measured worst-case round-trip times and not from typical ones.
- **Data volume**: estimate monthly traffic from the exchange sizes including protocol and TCP/IP overhead, and compare RBE with polling for metered links.

### Security Considerations

- Many field protocols (Modbus, classic DNP3, IEC 60870-5-101/104) lack authentication or encryption by default. Options include DNP3 Secure Authentication, IEC 62351 for IEC 60870-5 and related protocols, TLS wrappers, VPN/IPsec tunnels, and private cellular APNs.
- Restrict communication with firewall rules to the specific masters, outstations, ports, and function codes required. Prefer allow-lists, and block write and control function codes on read-only paths.
- Segment the SCADA network from enterprise networks with a DMZ (zones and conduits in the IEC 62443 model), and use unidirectional gateways for historian replication where appropriate.
- Protect remote access with multi-factor authentication, jump servers, and session logging.
- Monitor for unexpected polling sources, new devices, abnormal function codes, and unusual poll rates. A passive OT monitoring system can learn the normal poll pattern and alert on deviations.
- Treat control commands separately: authenticate and log them, and validate them against interlocks and operating limits at the field device.

### Monitoring and Key Performance Indicators

| Metric | Definition | Use |
| --- | --- | --- |
| Poll success ratio | Successful exchanges ÷ attempted exchanges, per outstation | Link quality and early warning |
| Mean and maximum exchange time | Per outstation and per channel | Detects degradation and checks the timing model |
| Cycle time | Time for one complete poll cycle | Data freshness and capacity |
| Channel utilization | Busy airtime ÷ elapsed time | Capacity planning. Near 100% on a polled channel by design |
| Timeouts and retries per outstation | Count over a time window | Identifies marginal sites |
| Communication availability | Time link up ÷ total time | Reporting and contractual metrics |
| Data age | Now minus source timestamp of the latest value | Operator-facing freshness |
| Event buffer overflow count | IIN or protocol indications | Outstation buffer or polling shortfall |
| Command latency | Operator action to field acknowledgment | Control responsiveness |
| Parked/offline outstation count | Devices in backoff | Operational awareness |

### Design Procedure

1. **Define requirements**: data points per site, required freshness per point class, alarm latency, command latency, acceptable data loss during outages, and the operations model.
2. **Select media and topology**: match bandwidth, latency, cost, and coverage, with backup paths for critical sites.
3. **Select protocols**: choose protocols with event buffering, timestamps, and time synchronization where the process needs sequence-of-events data.
4. **Choose the polling model per channel**: cyclic or scan-class polling for simple and slow channels, exception polling for multidrop radio, unsolicited or publish/subscribe for IP and cellular links, hybrid wherever consistency checks are needed.
5. **Compute timing and load** with the exchange-time model, including retries, offline devices, startup surges, and event bursts.
6. **Set timeouts and retries** from worst-case path latency and consider their effect on cycle time.
7. **Define quality and staleness rules** and what the operator sees on communication loss.
8. **Design redundancy**: servers, FEPs, communication paths, and control centers, with tested failover behavior.
9. **Design security**: authentication, encryption, segmentation, and remote access controls.
10. **Test**: fault injection (unplug, jam, delay, power-cycle), burst tests, failover tests, and long-duration soak tests with logs.
11. **Operate**: monitor KPIs, adjust scan classes as the system evolves, and keep configuration and firmware inventories.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Polling every point from every device at the same rate | Cycle time grows with $N$, important data is stale | Scan classes, exception polling |
| Offline devices polled every cycle with long timeouts | The whole channel slows down | Park failed devices with exponential backoff |
| Unsolicited reporting on a shared channel without collision control | Collisions, lost or delayed events, overload during bursts | Master-coordinated event polling, listen-before-talk, randomized retry |
| Relying on RBE without an integrity poll | Silent link loss or lost events go unnoticed | Periodic integrity poll or heartbeat |
| Using the master's receive time for alarms | Misordered sequence of events | Use source timestamps with synchronized RTU clocks |
| Timeout set from typical latency | Spurious failures when the network is busy | Base timeouts on measured worst-case values |
| All outstations integrity-polled at once after a restart | Overload and delayed recovery | Stagger and cap concurrency |
| Event buffer too small for the outage duration | Lost events, uncertain state | Size by $N_{buf} \ge \lambda_{peak} T_{outage}$ |
| Multiple masters sharing one event stream without coordination | Events consumed by one master and missed by another | Single authoritative master or a device profile that supports multi-master delivery |
| No quality flags on stale data | Operators trust old values | Staleness timers and visible bad-quality indication |
| Control commands queued behind long polls | High command latency | Priority scheduling with command preemption between exchanges |
| Unauthenticated control over open networks | Unauthorized operation risk | Authentication, VPN/TLS, firewalls, function-code filtering |
| Metered cellular links polled at fast rates | Excessive data cost | RBE, deadbands, longer integrity intervals |
| Ignoring the RTU's own scan time | Underestimating data age | Include $T_{rtu}$ in the latency budget |

**Conclusion**

A SCADA architecture has to deliver reliable supervision over channels that are slow, shared, and sometimes unreliable. The polling strategy ties these constraints together. Cyclic polling gives simple, deterministic behavior at the cost of channel capacity. Scan classes and exception polling concentrate capacity on what matters. Unsolicited reporting and publish/subscribe minimize traffic but demand collision control, heartbeats, and integrity checks. The exchange-time and cycle-time models show where the time goes (often fixed per-exchange overhead, retries, and offline devices), so design effort belongs on exchange count, backoff, scheduling priority, event buffering, source timestamps, staleness handling, and failover. Security, monitoring, and fault-injection testing then keep the design predictable as the system grows.

**Related Topics**

- DNP3 object model, event classes, unsolicited responses, and secure authentication
- IEC 60870-5-104 interrogation, spontaneous transmission, and supervision timers
- OPC UA subscriptions, deadbands, and PubSub for supervisory data
- MQTT and Sparkplug for edge-to-cloud industrial data
- Radio and cellular network design for telemetry (link budget, collision control, private APN)
- Time synchronization for sequence-of-events recording
- Redundant SCADA server, FEP, and control-center failover design
- Industrial DMZ design and IEC 62443 zones and conduits for SCADA
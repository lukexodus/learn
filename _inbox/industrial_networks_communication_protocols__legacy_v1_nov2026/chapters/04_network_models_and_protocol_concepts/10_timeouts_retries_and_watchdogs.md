## Timeouts, Retries, and Watchdogs


### Overview

Industrial networks operate over imperfect channels: electrical noise corrupts frames, cables break, devices reboot, switches drop packets under load. Three complementary mechanisms let a communication system detect and handle these failures:

- **Timeout**: a bounded wait. A timer is started when an action is taken (a request is sent, a frame is expected), and if the expected event does not occur before the timer expires, the system concludes that something went wrong.
- **Retry** (retransmission): a recovery action. After a timeout or a negative acknowledgment, the sender repeats the operation, up to a limit.
- **Watchdog**: a supervision mechanism. A timer that must be *periodically restarted* by a healthy party. If the restarts stop, the timer expires and a defined fail-safe action is triggered.

Related terms used throughout this topic:

- A **service primitive** is an abstract interaction event across a layer boundary (request, indication, response, confirm). A confirmed service waits for a *confirm*, and a timeout on that wait generates a negative (error) confirm.
- A **connectionless** service sends self-contained datagrams with no setup and no persistent state, so loss is invisible to the sender unless the application adds its own timers and acknowledgments.
- **PDU** (Protocol Data Unit) is the unit exchanged between peer entities, and **cyclic** communication is a periodic exchange with a fixed period $T_{\text{cycle}}$.

**Key Points**

- A timeout *detects* a failure, a retry *attempts recovery*, and a watchdog *enforces a safe reaction* when detection and recovery fail or when no traffic exists to time out on.
- The timeout value is a trade-off: too short causes false alarms and spurious retransmissions, too long delays fault detection and degrades availability.
- Retries convert loss into latency and jitter. They are acceptable for acyclic parameter access and unacceptable for hard real-time cyclic data, where the next cycle supersedes the lost one.
- Every timer must have a **defined action on expiry**. An undefined reaction (hold last value, zero outputs, safe state, alarm) is a design defect.

---

### Failure Model

| Failure | Cause examples | Observable by the receiver as |
| --- | --- | --- |
| **Frame loss** | EMI-corrupted frame (FCS error), switch buffer overflow, collision | Missing expected frame |
| **Delay** | Queuing, retransmission at a lower layer, congested uplink | Frame arrives after its deadline |
| **Duplication** | Retransmission after a lost acknowledgment, redundant path | Same sequence number twice |
| **Reordering** | Multiple paths, retransmission | Out-of-order sequence numbers |
| **Corruption** | Bit errors undetected by weak checks | Failed CRC, or (worse) undetected |
| **Peer crash / stop** | Power loss, firmware fault, application hang | Silence |
| **Link failure** | Cable break, connector fault | Link-down event or silence |
| **Partial failure** | Stack alive, application stuck | Frames continue, but data is stale |
| **Babbling idiot** | Faulty node transmitting continuously | Bus overload, other nodes starved |

The last two rows matter because a **link-level heartbeat does not prove that the application is working**. A device whose application hangs may still answer from a network interface chip. Application-level watchdogs and a changing *counter or sequence value* in the payload detect this.

---

### Timeouts

#### Types of timeouts

| Type | What it bounds | Example |
| --- | --- | --- |
| **Response timeout** | Time from request to confirm | Modbus client waiting for a reply, OPC UA request timeout |
| **Connection establishment timeout** | Time for a handshake to complete | TCP SYN retries, CIP Forward_Open timeout |
| **Inter-character / inter-frame timeout** | Gap between bytes or frames of one message | Modbus RTU 1.5 and 3.5 character times |
| **Token rotation / slot time** | Time a station waits before assuming loss of a reply | PROFIBUS slot time $T_{SL}$ |
| **Idle / inactivity timeout** | Time without any traffic | Session expiry, firewall connection table timeout |
| **Reassembly timeout** | Time to collect all fragments | IP, 6LoWPAN, CANopen SDO |
| **Cycle timeout (data timeout)** | Missing cyclic frame | PROFINET watchdog factor, CIP connection timeout multiplier |
| **Lease / session timeout** | Validity of a granted state | DHCP lease, OPC UA subscription lifetime |

#### Timeout value derivation

A response timeout must be larger than the worst-case time a healthy exchange needs:

$$T_{\text{timeout}} \;>\; T_{\text{tx,req}} + 2\,T_{\text{prop}} + T_{\text{queue}} + T_{\text{proc,remote}} + T_{\text{tx,rsp}} + \text{margin}$$

where $T_{\text{tx}}$ is serialization time, $T_{\text{prop}}$ is one-way propagation, $T_{\text{queue}}$ is switch and stack queuing delay, and $T_{\text{proc,remote}}$ is the remote processing time (often dominated by the remote application scan cycle). In PLC-based systems, a device that processes requests only once per scan can add up to one full scan time of delay.

**Example**

A SCADA master polls a serial Modbus RTU slave at 9600 bit/s (11 bits per character: start, 8 data, parity, stop). The request is 8 bytes and the response is 25 bytes (20 data bytes plus address, function code, byte count and 2 CRC bytes).

- Character time: $11 / 9600 \approx 1.146$ ms.
- Request time: $8 \times 1.146 \approx 9.2$ ms.
- Response time: $25 \times 1.146 \approx 28.6$ ms.
- Modbus RTU frame delimiting uses a 3.5 character silent interval, about 4 ms at this baud rate. (Above 19200 bit/s the specification fixes the intervals at 750 µs and 1.75 ms.)
- Suppose the slave needs up to 20 ms to process.

Minimum healthy exchange time $\approx 9.2 + 4 + 20 + 28.6 \approx 62$ ms. A response timeout of 100 to 200 ms gives a margin for jitter without a very long wait for a dead slave.

**Conclusion (example)**: the timeout is derived from a worst-case budget with margin, not guessed. If 40 slaves are polled sequentially and one is dead, each poll cycle gains one full timeout of delay, which affects the refresh rate of all other data.

#### Failure-detection time versus cycle time

For a master that polls $N$ devices in sequence, each with timeout $T_{\text{to}}$ and $R$ retries, the worst-case duration of one polling cycle when $k$ devices are dead is:

$$T_{\text{poll,worst}} = \sum_{i \in \text{healthy}} T_i \;+\; k\,(R+1)\,T_{\text{to}}$$

With $T_i = 62$ ms, $N = 40$, $k = 3$ dead, $R = 2$, $T_{\text{to}} = 200$ ms: $37 \times 62 + 3 \times 3 \times 200 = 2294 + 1800 = 4094$ ms. A few dead devices stretch a normally 2.5 s cycle to about 4.1 s. Designs mitigate this with parallel requests, shorter timeouts for known-offline devices, and a *scan-list skip* of devices that have failed repeatedly, rechecked at a slower rate.

#### Timeout implementation considerations

- **Timer source.** Use a **monotonic clock** (not wall-clock time, which can jump with NTP or PTP corrections) for timeout measurement.
- **Timer resolution.** Operating-system timers have granularity (a millisecond or coarser, often 10 ms on non-real-time systems). A 5 ms timeout may behave like 10 to 15 ms. Real-time systems use hardware timers.
- **Scheduler jitter.** On a general-purpose OS, the application can be descheduled and a healthy response might be processed late, causing a false timeout. Use real-time scheduling or hardware-assisted handling for tight timing.
- **Late replies.** A reply arriving after its timeout must be **discarded or correlated**, not delivered to the wrong request. Transaction IDs (Modbus TCP), invoke IDs (MMS) and sequence numbers provide the correlation.
- **Cancelling.** The timer must be stopped when the confirm arrives, and cleaned up when the connection closes.

---

### Retries

#### Retry policy elements

| Element | Choices |
| --- | --- |
| **Trigger** | Timeout, negative acknowledgment (NAK), bad CRC, busy response |
| **Retry count** $R$ | 0 (none) to a small fixed number, typically 1 to 3 for fieldbus request-response |
| **Interval** | Fixed, linear, exponential backoff, with or without random jitter |
| **Scope** | Retransmit the same PDU, resend with a new ID, or rebuild the whole operation |
| **Exhaustion action** | Report error to the user (negative confirm), mark device offline, switch to redundant path, raise alarm |

Retries are safe only when the operation is **idempotent**, meaning that executing it twice has the same effect as executing it once.

| Operation | Idempotent? | Retry risk |
| --- | --- | --- |
| Read register, read tag | Yes | None |
| Write absolute setpoint (`speed = 1500`) | Yes | None |
| Write bit to absolute state (`valve_open = 1`) | Yes | None |
| Increment counter, toggle bit | No | Double increment or wrong final state if the first request actually arrived and only the reply was lost |
| Start batch, dispense, "move relative 10 mm" | No | Repeated physical action |
| Create or delete object | Often no | Second create fails, or second delete reports not found |

If the **reply** was lost rather than the request, the remote side has already executed the command. A blind retry of a non-idempotent command therefore duplicates the action. Remedies: design commands as absolute states, use sequence numbers or toggle bits so that the receiver recognizes and discards duplicates (while still re-sending the stored reply), or read back the state before retrying.

#### Backoff strategies

For a fixed-interval retry with interval $T_r$ the sender may overload a congested or recovering device with repeated attempts. **Exponential backoff** spaces retries apart:

$$T_{\text{wait},n} = \min\!\left(T_{\text{max}},\; T_0 \cdot 2^{\,n-1}\right) \quad (+\ \text{random jitter})$$

where $n$ is the retry number, $T_0$ is the initial timeout and $T_{\text{max}}$ is a cap. TCP uses exponential backoff of its retransmission timeout (RTO). Random jitter prevents many devices that failed at the same moment (for example after a power dip) from retrying in lockstep and colliding again.

**Example**

$T_0 = 200$ ms, $T_{\text{max}} = 2$ s, retries $n = 1 \dots 5$:

| Retry $n$ | Wait before retry (ms) |
| --- | --- |
| 1 | 200 |
| 2 | 400 |
| 3 | 800 |
| 4 | 1600 |
| 5 | 2000 (capped) |

Cumulative waiting time through 5 retries: $200 + 400 + 800 + 1600 + 2000 = 5000$ ms.

#### Probability of success with retries

If a single attempt succeeds with probability $q = 1 - p$ (independent attempts), then the probability that at least one of $R+1$ attempts succeeds is:

$$P_{\text{success}} = 1 - p^{\,R+1}$$

For $p = 0.01$: with $R = 0$, $P_{\text{success}} = 0.99$. With $R = 2$, $P_{\text{success}} = 1 - 10^{-6} = 0.999999$. Retries therefore improve message-delivery reliability very effectively *if losses are independent*. For burst errors (an EMI event corrupting several consecutive frames, or a link outage), consecutive attempts fail together, so the real gain is lower. The independence assumption is a model choice and should be treated as an optimistic estimate.

The expected number of transmissions per successful message is:

$$E[N] = \sum_{k=0}^{R} p^{k} = \frac{1 - p^{R+1}}{1 - p}$$

For $p = 0.1$ and large $R$, $E[N] \to 1.11$, so a 10% loss rate costs about 11% extra traffic.

#### Worst-case latency with retries

$$T_{\text{worst}} = (R+1)\,T_{\text{timeout}} + \sum \text{(backoff waits)}$$

A confirmed service with $T_{\text{timeout}} = 100$ ms and $R = 3$ takes up to 400 ms before the user sees a negative confirm. Real-time control loops with a 10 ms deadline cannot afford this, which is why cyclic real-time protocols do not retransmit.

#### Link-layer retries versus end-to-end retries

| Level | Mechanism | Properties |
| --- | --- | --- |
| **Link layer** | CAN automatic retransmission on lost arbitration or error frame, IEEE 802.11 ACK and retry, PROFIBUS FDL `max_retry_limit` | Fast, local, invisible to upper layers. Can still add jitter. |
| **Transport layer** | TCP retransmission, ISO-TP flow control | Reliable byte or message delivery, but head-of-line blocking delays later data. |
| **Application layer** | Retry of a Modbus request, MMS, OPC UA, CIP explicit messaging | Knows idempotence and data freshness. Can choose to skip. |

Stacking retries at several layers **multiplies** delay and traffic. A TCP stack that retransmits for 15 seconds under an application that also retries every 2 seconds can result in duplicate requests arriving at the server in a burst after the link recovers. The cumulative effect must be analyzed in the design.

#### TCP retransmission timer

TCP estimates the round-trip time (RTT) and derives the retransmission timeout (RFC 6298):

$$\text{SRTT} \leftarrow (1-\alpha)\,\text{SRTT} + \alpha\,R', \qquad
\text{RTTVAR} \leftarrow (1-\beta)\,\text{RTTVAR} + \beta\,|\text{SRTT} - R'|$$



$$\text{RTO} = \text{SRTT} + \max(G,\; 4\,\text{RTTVAR})$$

with $\alpha = 1/8$, $\beta = 1/4$, $G$ the clock granularity, and $R'$ the latest RTT measurement. The RFC sets a lower bound of 1 second for the initial RTO (implementations such as Linux use a 200 ms minimum for established connections), and **doubles RTO on each consecutive retransmission** (exponential backoff). Linux's `tcp_retries2` setting (default 15) can keep an unacknowledged connection alive for roughly 15 minutes. The exact duration depends on the stack and settings.

**Key Points**

- A dead TCP peer may not be detected for minutes unless application heartbeats or TCP keep-alive are configured. The default TCP keep-alive idle time on many systems is 2 hours, and it is configurable per connection.
- Industrial applications over TCP therefore add their own supervision (OPC UA session timeout, MMS keep-alive, application polling) rather than relying on transport defaults. The exact values depend on the operating system and stack.

---

### Watchdogs

#### Purpose and principle

A **watchdog timer** is started (or retriggered) by a periodic event from the supervised party. If the interval between events exceeds the watchdog time, the timer expires and a **watchdog action** is performed.

$$T_{\text{WD}} = k \cdot T_{\text{cycle}}, \qquad k \ge 2$$

Here $k$ is the **watchdog factor**, the number of consecutive cycles that may be missed before the connection is declared failed. A higher $k$ tolerates more transient loss but delays failure detection.

Detection latency after a real failure is between $(k-1)\,T_{\text{cycle}}$ and $k\,T_{\text{cycle}}$ (depending on the phase of the failure within the cycle), plus the processing time to execute the action. The reaction time to a hazard must be budgeted from this.

```mermaid
stateDiagram-v2
    [*] --> OPERATIONAL
    OPERATIONAL --> OPERATIONAL: Valid frame received, restart watchdog
    OPERATIONAL --> DEGRADED: One or more cycles missed
    DEGRADED --> OPERATIONAL: Valid frame received
    DEGRADED --> FAILSAFE: Watchdog expired (k cycles missed)
    FAILSAFE --> FAILSAFE: Outputs in safe state, alarm raised
    FAILSAFE --> OPERATIONAL: Connection re-established and validated
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" role="img" aria-labelledby="t5 d5">
<title id="t5">Watchdog Timing with Watchdog Factor 3 (svg_diagram)</title>
<desc id="d5">A time axis with cyclic frames every cycle. Frames 1 to 3 arrive, frames 4 and 5 are lost, and the watchdog restarted at frame 3 expires after three cycle periods without a valid frame, triggering the fail-safe action.</desc>
<rect width="900" height="360" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Watchdog Timing with Watchdog Factor 3 (svg_diagram)</text>
<line x1="40" y1="200" x2="860" y2="200" stroke="#333333" marker-end="url(#a5)" />
<text x="860" y="222" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">time</text>
<line x1="100" y1="170" x2="100" y2="200" stroke="#2e7d32" stroke-width="3" />
<text x="100" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">F1</text>
<line x1="220" y1="170" x2="220" y2="200" stroke="#2e7d32" stroke-width="3" />
<text x="220" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">F2</text>
<line x1="340" y1="170" x2="340" y2="200" stroke="#2e7d32" stroke-width="3" />
<text x="340" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">F3 (last valid)</text>
<line x1="460" y1="170" x2="460" y2="200" stroke="#cc0000" stroke-width="2" stroke-dasharray="4,3" />
<text x="460" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#cc0000">F4 lost</text>
<line x1="580" y1="170" x2="580" y2="200" stroke="#cc0000" stroke-width="2" stroke-dasharray="4,3" />
<text x="580" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#cc0000">F5 lost</text>
<line x1="700" y1="170" x2="700" y2="200" stroke="#cc0000" stroke-width="2" stroke-dasharray="4,3" />
<text x="700" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#cc0000">F6 lost</text>
<line x1="340" y1="236" x2="700" y2="236" stroke="#333333" marker-start="url(#a5)" marker-end="url(#a5)" />
<text x="520" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">T_WD = 3 x T_cycle (restarted at F3)</text>
<line x1="100" y1="290" x2="220" y2="290" stroke="#333333" marker-start="url(#a5)" marker-end="url(#a5)" />
<text x="160" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">T_cycle</text>
<rect x="640" y="90" width="200" height="40" rx="4" fill="#fdecea" stroke="#cc0000" />
<text x="740" y="107" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Watchdog expires</text>
<text x="740" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">fail-safe action</text>
<line x1="700" y1="130" x2="700" y2="168" stroke="#cc0000" marker-end="url(#a5)" />
<text x="450" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Each valid frame restarts the timer. Three consecutive missing frames let it expire.</text>
</svg>

#### Watchdog types

| Type | Supervises | Where it runs | Examples |
| --- | --- | --- | --- |
| **Communication (data) watchdog** | Arrival of cyclic frames from a peer | Consumer side of the connection | PROFINET IO data hold timer, CIP connection timeout, EtherCAT SyncManager watchdog, CANopen heartbeat consumer |
| **Application watchdog** | Liveness of application software | The supervised device, often with a hardware timer | PLC scan-time watchdog, drive "fieldbus timeout" |
| **Hardware watchdog (WDT)** | The processor itself | MCU or dedicated supervisor IC | Resets the CPU if firmware does not kick it |
| **Heartbeat / life-sign** | Existence of a node | Producer sends periodically, consumers monitor | CANopen heartbeat, PROFIBUS FDL live list, BACnet |
| **Node guarding** | Request/response supervision | Master polls, slave monitors the polling | CANopen node guarding (older than heartbeat) |
| **Safety watchdog** | Safety-related communication timing | Safety layer endpoints | PROFIsafe F-Watchdog time, CIP Safety connection time, FSoE watchdog |
| **Session / lease timer** | Validity of an authenticated session | Server | OPC UA session timeout |

Producer and consumer watchdogs are complementary. The **consumer** detects loss of *input* data, and the **producer-side** supervisor in the other device detects loss of *output* data. For a bidirectional I/O connection, each side supervises the other, so both the controller and the device must react to a lost link. A device that only watches for its own outputs would not know when the *controller* has stopped.

#### Watchdog actions

On expiry the supervised party performs a pre-defined action. Typical configurable reactions on outputs:

| Reaction | Description | Typical use |
| --- | --- | --- |
| **Safe state / de-energize** | Drive outputs to zero or off | Valves close, motors stop, most safety applications |
| **Hold last state** | Keep outputs at the last valid value | Slow processes where a sudden change is worse than continuing briefly |
| **Predefined substitute values** | Apply configured fail-safe values per channel | Mixed channels (some off, some held) |
| **Ramp to safe value** | Controlled deceleration | Drives with inertia |
| **Alarm and diagnostics** | Report fault to local indicator, buffer and upstream | Always |
| **Automatic restart / re-establish** | Attempt to reconnect | Availability-oriented systems |
| **Latch until acknowledged** | Remain in safe state until operator reset | Safety-related functions |

For input data on the consumer side, typical reactions are to substitute a **fail-safe value**, mark the data with a **bad-quality flag** (OPC UA status code, PROFINET IOPS), and notify the application so that control logic does not use stale values silently.

#### Watchdog sizing

The watchdog time must exceed the worst-case healthy interval between frames, including jitter and acceptable loss:

$$T_{\text{WD}} \;\ge\; k\,T_{\text{cycle}} + J_{\max}$$

where $J_{\max}$ is the maximum jitter in frame arrival. The lower bound is set by availability (avoid nuisance trips from single lost frames) and the upper bound by the process safety time (the maximum time the process can tolerate loss of control).

A simple reaction-time budget for a safety function is:

$$T_{\text{reaction}} \;=\; T_{\text{sensor}} + T_{\text{detection}} + T_{\text{comm,worst}} + T_{\text{logic}} + T_{\text{actuator}} \;\le\; T_{\text{process safety}}$$

and $T_{\text{detection}}$ for a lost-link failure includes the watchdog time. The overall safety assessment, however, is determined by the applicable standards and the safety protocol specification, not by this simplified formula.

**Example**

A PROFINET IO connection has a send clock of 1 ms and a **reduction ratio** of 8, so the cyclic update time is $T_{\text{cycle}} = 8$ ms. The **watchdog factor** is set to 3 (the engineering tool configures this as part of the connection parameters).

- Data hold time: $T_{\text{WD}} = 3 \times 8 = 24$ ms.
- If the controller stops sending, the device recognizes the failure within 16 to 24 ms and then applies its configured substitute values. This must be below the machine's allowable reaction time.
- If a single frame is lost (p ≈ 0.001 per frame, independent), the probability of losing three consecutive frames is $p^3 = 10^{-9}$ per cycle window, so nuisance trips from random loss are extremely rare. Burst interference is a more realistic cause of trips.

**Conclusion (example)**: a watchdog factor of 3 balances tolerance for sporadic loss against a 24 ms detection time. A factor of 1 would trip on every lost frame, while a factor of 100 would give a 0.8 s blind period.

#### Watchdog in the producer: the "kick" pattern and liveness

A hardware watchdog is only meaningful if it is restarted from the **correct place**. If the kick occurs in an independent timer interrupt, the main program can hang while the watchdog is satisfied. Good practice is to kick the watchdog only after confirming that all critical tasks have run (a *task-checkpoint* scheme), and to use a *windowed* watchdog, which resets the system if the kick arrives **too early** as well as too late. This catches runaway loops that kick continuously.

Communication liveness similarly requires a **counter or toggle in the payload** that changes every cycle. A device that keeps re-sending a stale frame from a frozen application would otherwise satisfy a pure arrival-based timer.

---

### Industrial Protocol Mechanisms

| Protocol | Timeout / retry / watchdog mechanism |
| --- | --- |
| **Modbus RTU** | Master response timeout (configurable, typically 100 ms to a few seconds), retry count in master software (commonly 0 to 3). Inter-frame silent interval 3.5 character times, inter-character gap limit 1.5 character times. No protocol-level watchdog. Devices often provide a vendor-specific communication timeout register. |
| **Modbus TCP** | TCP connection and TCP retransmission timers, plus application-level response timeout. Transaction ID for correlating late replies. |
| **PROFIBUS DP** | Slot time $T_{SL}$ (maximum wait for a response before declaring failure), `max_retry_limit` (retries per telegram, typically 1 to 3), master-side Watchdog Control (`WD_Fact_1` × `WD_Fact_2` × 10 ms) for DP slaves that switches slave outputs to a safe state if the master stops communicating, Token Rotation Time $T_{TR}$ target and $T_{TTR}$. |
| **PROFINET IO** | Data hold timer (watchdog factor × update time) on both provider and consumer for each Communication Relationship. Acyclic services over DCE/RPC with RPC retransmission and a connection activity timeout. Alarm acknowledgment with retries. |
| **EtherNet/IP and CIP** | Connection timeout = RPI × **Connection Timeout Multiplier** (multiplier values of 4 to 512 via an encoded field, in powers of 2: ×4, ×8, ×16, ...). Expiry closes the connection and triggers the configured output behavior. Explicit messaging has an Unconnected Message Manager timeout with ticks and timeout-tick parameters. |
| **CANopen** | Heartbeat producer time and consumer time, node guarding (guard time × life time factor), SDO timeout (for example 100 to 1000 ms, application-configured), NMT error behavior (object `0x1029`) that selects the node's reaction when a heartbeat is lost. CAN controller automatic retransmission on error and arbitration loss, with error counters (TEC/REC) driving error-active, error-passive and bus-off states. |
| **EtherCAT** | SyncManager and process data **watchdogs** in each slave (configurable divider and time), the slave goes to a safe-operational state when the watchdog expires. Working-counter check by the master detects missing or unprocessed datagrams. Mailbox timeouts and retries for CoE and FoE. |
| **DNP3** | Application-layer confirmation timeout and retry count, data-link confirmation with configurable retries, unsolicited response retry, and a link-status keep-alive period. |
| **IEC 61850 GOOSE** | No acknowledgment. The publisher **retransmits** an event message with increasing intervals (fast first, up to a steady-state heartbeat), and each message carries `timeAllowedtoLive`, the time within which the subscriber should expect the next message. The subscriber declares a loss of communication if none arrives in that time. Sequence number (`sqNum`) and state number (`stNum`) detect missed events. |
| **OPC UA** | Request timeout hint, secure channel token lifetime and renewal, session timeout, subscription **keep-alive count** and **lifetime count** (the server sends keep-alive notifications, and the client supervises them), publish request queue. |
| **BACnet** | APDU timeout and number of APDU retries (defaults commonly 3000 ms and 3). |
| **MQTT** | Keep-alive interval (client sends PINGREQ, broker disconnects after 1.5× interval of silence), Last Will message published on abnormal disconnect, QoS 1 and 2 retransmission. |
| **TCP** | RTO with exponential backoff, SYN retries, keep-alive (optional), `TIME_WAIT`. |
| **ISO-TP, J1939 TP** | Timers N_As, N_Bs, N_Cr (ISO 15765-2: sender, flow-control wait, consecutive-frame receive) and, for J1939, defined timeouts on RTS/CTS exchanges. |

#### CIP connection timeout example

For an EtherNet/IP implicit I/O connection with Requested Packet Interval $RPI = 20$ ms and a connection timeout multiplier of ×8:

$$T_{\text{conn timeout}} = RPI \times 8 = 160\ \text{ms}$$

If the target receives no valid packet within 160 ms, it closes the connection and applies its fail-safe behavior. The originator supervises the target-to-originator direction in the same way, and the lost-connection status is reported to the PLC program, where logic should respond (for example, by stopping the dependent machine function). In practice the multiplier is chosen from the network quality and the process tolerance, and the allowed range and encoding come from the CIP specification.

#### CANopen heartbeat example

A node (Node-ID 5) is configured as a heartbeat producer with a 100 ms period (object `0x1017`). The master is a heartbeat consumer for that node with a 250 ms consumer time (object `0x1016`).

| Time (ms) | Event |
| --- | --- |
| 0, 100, 200 | COB-ID `0x705` heartbeat frames carrying the NMT state (for example `0x05` = operational) |
| 200 to 450 | Node 5 stops (application crash) |
| 450 | Consumer time of 250 ms elapses since the last heartbeat, the master raises a heartbeat-event error |
| after 450 | Master application executes its configured reaction, for example an NMT stop or reset command to dependent nodes |

The consumer time should be longer than the producer period (a common rule is 1.5 to 3 times the producer period) so that one delayed frame does not trigger a false alarm.

#### GOOSE retransmission and time-allowed-to-live

A GOOSE publisher sends a state change immediately, then retransmits with intervals that grow geometrically up to a maximum (for example 1 ms, 2 ms, 4 ms, 8 ms, ... up to a steady-state interval such as 1 s). Each frame has `timeAllowedtoLive` slightly longer than the *next* expected interval. The receiver treats expiry of this time without a new frame as a loss of the publisher.

The probability that a state change is *missed entirely* with $m$ independent transmissions each lost with probability $p$ is $p^{m}$. With $p = 10^{-3}$ and 4 quick retransmissions, $p^4 = 10^{-12}$. Burst errors reduce this advantage, which is why the intervals are staggered in time and not all sent back to back.

```mermaid
sequenceDiagram
    participant P as GOOSE publisher
    participant S as Subscriber
    P->>S: Event (stNum 7, sqNum 0), TAL = 4 ms
    P->>S: Retransmit (sqNum 1), TAL = 8 ms
    P--xS: Retransmit lost (sqNum 2)
    P->>S: Retransmit (sqNum 3), TAL = 16 ms
    Note over S: sqNum gap noticed, state still consistent
    P->>S: Steady-state heartbeat (sqNum 4 and onward), TAL = 2 s
```

---

### Retry and Timeout Interaction Design

#### Protocol-layer coordination

Timeouts must be **nested** so that a lower layer finishes its recovery before the upper layer gives up:

$$T_{\text{link recovery}} \;<\; T_{\text{transport}} \;<\; T_{\text{application timeout}}$$

If the application timeout (500 ms) is shorter than the transport layer's retransmission cycle, the application retries while the transport layer is still retransmitting the previous attempt. The result is duplicate requests and amplified load. In redundancy designs (MRP rings, PRP, HSR, RSTP), the **network recovery time** (for example MRP's configurable 10 ms, 30 ms, 200 ms or 500 ms profiles, or RSTP's longer reconvergence) must be shorter than the application's watchdog time, or each ring reconfiguration trips the watchdog.

```mermaid
flowchart TD
    A["Application sends confirmed request"] --> B["Start response timer T_to"]
    B --> C{"Confirm received in time?"}
    C -->|yes| D["Stop timer, deliver result"]
    C -->|no| E{"Retries left?"}
    E -->|yes| F["Wait backoff interval, resend same request ID"]
    F --> B
    E -->|no| G["Negative confirm to user"]
    G --> H["Mark device offline, raise alarm, apply fail-safe action"]
```

#### Network redundancy versus watchdog time

| Redundancy mechanism | Typical recovery behavior | Design consequence |
| --- | --- | --- |
| **RSTP** | Typically in the range of hundreds of milliseconds to seconds | Too slow for tight cyclic watchdogs, so use only where the watchdog is longer |
| **MRP** (IEC 62439-2) | Configurable maximum recovery time, down to a few tens of ms | Common for PROFINET rings |
| **PRP / HSR** (IEC 62439-3) | Zero recovery time, duplicate frames over two paths | Used for substation and high-availability systems, receivers discard duplicates by sequence number |
| **DLR** (EtherNet/IP ring) | Fast ring recovery (typically sub-ms to a few ms as specified, device and ring size dependent) | Suited to CIP connections with moderate RPI |
| **Media redundancy in fieldbus** | Redundant PROFIBUS or ring repeaters | Vendor-specific |

Exact figures depend on the topology, ring size and device implementation. They must be verified against specifications and device data.

#### Avoiding retry storms

When a shared resource slows down, clients time out and retry, which increases the load and slows the resource further. Mitigations:

- Use **exponential backoff with jitter** and a retry limit.
- Use a **circuit breaker**: after repeated failures, stop sending requests for a cool-down period, then probe with a single request.
- Limit **concurrent outstanding requests** per device (many embedded devices handle only one or a few).
- Prefer **subscription / publish** models (OPC UA monitored items, GOOSE, CIP implicit I/O) over high-rate polling, so the network load is independent of failures.
- Randomize start-up timing after a plant-wide power restoration to avoid simultaneous reconnection of hundreds of devices.

---

### Implementation Example

The Python program below implements three of the mechanisms covered: a **request/response client with timeout, retry and exponential backoff** (with a simulated unreliable server), a **consumer-side communication watchdog** with a watchdog factor, and a **windowed hardware-style watchdog** that detects both late and too-early kicks. A virtual clock makes the output deterministic.

**Example**

```python
"""Timeouts, retries and watchdogs on a simulated unreliable link."""
import random


class VirtualClock:
    def __init__(self) -> None:
        self.t = 0.0                        # milliseconds

    def advance(self, ms: float) -> None:
        self.t += ms


# ---------------------------------------------------------------------------
# 1. Request/response with timeout, retries and exponential backoff
# ---------------------------------------------------------------------------
class UnreliableServer:
    """Replies after `latency` ms; each request or reply is lost with `loss` probability."""

    def __init__(self, loss: float, latency: float, rng: random.Random) -> None:
        self.loss, self.latency, self.rng = loss, latency, rng
        self.executed = 0                   # how many times the command really ran

    def handle(self, request_id: int):
        if self.rng.random() < self.loss:
            return None                     # request lost
        self.executed += 1
        if self.rng.random() < self.loss:
            return None                     # reply lost (command already executed!)
        return (request_id, self.latency)


def request_with_retry(clock, server, request_id, timeout=100.0,
                       retries=3, backoff0=50.0, backoff_cap=400.0):
    wait = backoff0
    for attempt in range(retries + 1):
        reply = server.handle(request_id)
        if reply is not None and reply[1] <= timeout:
            clock.advance(reply[1])
            return True, attempt + 1
        clock.advance(timeout)              # waited the full timeout
        if attempt < retries:
            clock.advance(wait)             # backoff before the next attempt
            wait = min(backoff_cap, wait * 2)
    return False, retries + 1


rng = random.Random(7)
clock = VirtualClock()
server = UnreliableServer(loss=0.3, latency=20.0, rng=rng)
print("Request/response with retry (30% loss per direction):")
for rid in range(1, 6):
    t0 = clock.t
    ok, attempts = request_with_retry(clock, server, rid)
    print(f"  request {rid}: success={ok} attempts={attempts} elapsed={clock.t - t0:.0f} ms")
print(f"  command executed {server.executed} times for 5 requests "
      "(non-idempotent commands would be duplicated)")


# ---------------------------------------------------------------------------
# 2. Consumer-side communication watchdog (watchdog factor k)
# ---------------------------------------------------------------------------
class CommWatchdog:
    def __init__(self, cycle_ms: float, factor: int) -> None:
        self.timeout = cycle_ms * factor
        self.last_rx = 0.0
        self.expired = False

    def frame_received(self, now: float) -> None:
        self.last_rx = now
        if self.expired:
            print(f"  t={now:6.1f} ms  connection re-established")
            self.expired = False

    def poll(self, now: float) -> None:
        if not self.expired and now - self.last_rx > self.timeout:
            self.expired = True
            print(f"  t={now:6.1f} ms  WATCHDOG EXPIRED -> outputs to fail-safe state")


print("\nCommunication watchdog (cycle 8 ms, factor 3 -> 24 ms):")
wd = CommWatchdog(cycle_ms=8.0, factor=3)
lost_frames = {5, 6, 7, 8, 9, 10}                       # a burst loss of 6 frames
for n in range(0, 14):
    now = n * 8.0
    if n not in lost_frames:
        wd.frame_received(now)
    wd.poll(now)


# ---------------------------------------------------------------------------
# 3. Windowed watchdog: kick too early or too late is a fault
# ---------------------------------------------------------------------------
class WindowedWatchdog:
    def __init__(self, open_ms: float, close_ms: float) -> None:
        self.open_ms, self.close_ms, self.last_kick = open_ms, close_ms, 0.0

    def kick(self, now: float) -> str:
        dt = now - self.last_kick
        self.last_kick = now
        if dt < self.open_ms:
            return f"dt={dt:5.1f} ms TOO EARLY -> reset"
        if dt > self.close_ms:
            return f"dt={dt:5.1f} ms TOO LATE  -> reset"
        return f"dt={dt:5.1f} ms ok"


print("\nWindowed watchdog (window 40 to 60 ms):")
ww = WindowedWatchdog(40.0, 60.0)
for now in (50.0, 100.0, 110.0, 190.0):
    print(f"  kick at t={now:6.1f} ms: {ww.kick(now)}")
```

**Output** (the first section depends on the seeded pseudo-random generator, so exact request lines may differ between Python versions)

```text
Request/response with retry (30% loss per direction):
  request 1: success=True attempts=1 elapsed=20 ms
  request 2: success=True attempts=2 elapsed=170 ms
  request 3: success=True attempts=1 elapsed=20 ms
  request 4: success=True attempts=1 elapsed=20 ms
  request 5: success=True attempts=3 elapsed=370 ms
  command executed 8 times for 5 requests (non-idempotent commands would be duplicated)

Communication watchdog (cycle 8 ms, factor 3 -> 24 ms):
  t=  64.0 ms  WATCHDOG EXPIRED -> outputs to fail-safe state
  t=  88.0 ms  connection re-established

Windowed watchdog (window 40 to 60 ms):
  kick at t=  50.0 ms: dt= 50.0 ms ok
  kick at t= 100.0 ms: dt= 50.0 ms ok
  kick at t= 110.0 ms: dt= 10.0 ms TOO EARLY -> reset
  kick at t= 190.0 ms: dt= 80.0 ms TOO LATE  -> reset
```

**Key Points (code)**

- In the retry demonstration, the server may execute a command even if its reply was lost, so retries produce *more executions than requests*. This is the idempotence problem in a concrete form.
- Request 2's elapsed time of 170 ms equals one timeout (100 ms) plus one backoff (50 ms) plus the successful reply latency (20 ms).
- The watchdog expires at t = 64 ms rather than exactly 24 ms after the last valid frame at t = 32 ms, because the poll runs only at cycle boundaries. Detection granularity depends on how often the timer is evaluated. The consumer was last updated at frame 4 (t = 32 ms), the first poll after 24 ms of silence is at t = 64 ms (the poll at t = 56 ms sees exactly 24 ms, which is not greater than the timeout).
- The windowed watchdog rejects the 10 ms kick as "too early", which shows how it catches runaway code that kicks too often.

---

### Design Guidelines

1. **Derive timeouts from a worst-case timing budget**, including stack latency, application scan time and queuing, and add a margin. Measure real latencies under load before fixing the values.
2. **Define the failure reaction first.** Specify what each output, controller and operator interface does on timeout, then choose timer values that make that reaction fast enough for the process safety time.
3. **Match the mechanism to the traffic type.** Retries for acyclic request/response, repetition and watchdogs for cyclic and event data, and heartbeats for presence supervision.
4. **Make operations idempotent or detect duplicates.** Use absolute setpoints, sequence numbers and toggle bits. Never blindly retry commands that cause physical or financial effects.
5. **Limit retries and bound total waiting time.** $T_{\text{worst}} = (R+1) T_{\text{timeout}}$ plus backoff must fit within the caller's deadline.
6. **Use backoff with jitter** after failures to avoid synchronized retry storms.
7. **Supervise in both directions.** Configure watchdogs on both the controller and the device side, and on both input and output directions of each connection.
8. **Supervise the application, not only the link.** Include a changing counter or life-sign in the payload, and use windowed or task-checkpoint hardware watchdogs.
9. **Align timers across layers and redundancy.** Network recovery time < watchdog time < process safety time, and lower-layer retries must complete before upper-layer timeouts.
10. **Use a monotonic clock** and be aware of timer resolution and OS scheduling jitter.
11. **Report quality, not just value.** Propagate "bad / stale / substituted" status to the application so control logic can react.
12. **Test failure paths.** Pull cables, power-cycle devices, inject packet loss and delay, and verify that the measured reaction time is within the specification. Behavior can vary with device firmware, so confirm with the actual hardware.
13. **Log and alarm timeouts** with timestamps, so intermittent problems (a loose connector causing occasional lost frames) become visible before they cause a trip.

---

### Common Pitfalls

- **Default values left unchanged.** Factory timeouts (for example a 5 s response timeout) may be far longer than the process can tolerate, or shorter than a slow device needs.
- **Watchdog factor too low.** A factor of 1 or 2 makes the connection trip on single frame losses, causing nuisance stops, especially in electrically noisy environments or on Wi-Fi.
- **Watchdog factor too high.** Large multipliers hide real failures for seconds and may violate the safety reaction time.
- **No watchdog on the receiving device.** If a drive has no fieldbus timeout configured, it keeps running at the last speed command after the PLC or cable fails.
- **Stacked retries.** Multiple layers retrying with their own timers produce long delays and duplicate requests.
- **Retrying non-idempotent writes.** Leads to double actions after a lost reply.
- **Late reply mismatched to a new request.** Without transaction IDs, the response to attempt 1 can be taken as the answer to attempt 2.
- **Software-only liveness.** A timer driven by an interrupt that continues after the main loop hangs gives false assurance.
- **Using wall-clock time.** Clock steps from time synchronization can cause spurious or missed timeouts.
- **Treating TCP as failure-detecting.** Without keep-alive or application heartbeats, a dead peer can remain undetected for minutes.
- **Ring recovery slower than the watchdog.** Every topology change trips the connection.
- **Forgetting startup and reconnection behavior.** After a timeout the system must define how outputs return to normal: automatic, manual acknowledgment, or after a validation handshake, since an uncontrolled automatic restart can be hazardous.

---

### Practice Problems

1. **Watchdog time.** A PROFINET connection has a send clock of 0.5 ms, a reduction ratio of 16 and a watchdog factor of 5. Calculate the update time and the data hold time.

   *Answer:* $T_{\text{cycle}} = 0.5 \times 16 = 8$ ms, $T_{\text{WD}} = 5 \times 8 = 40$ ms.
2. **CIP timeout.** An RPI of 10 ms and a connection timeout multiplier of ×16 are configured. How long until a silent target is declared lost?

   *Answer:* $10 \times 16 = 160$ ms.
3. **Retry reliability.** A request/response exchange fails with probability 0.05 per attempt (independent). What is the probability of overall success with 2 retries, and the expected number of transmissions?

   *Answer:* $P = 1 - 0.05^{3} = 0.999875$. $E[N] = 1 + 0.05 + 0.0025 = 1.0525$ transmissions.
4. **Worst-case polling.** A master polls 20 slaves sequentially. Each healthy exchange takes 40 ms. Two slaves are dead, with a 150 ms timeout and 2 retries each. What is the worst-case duration of one polling cycle?

   *Answer:* $18 \times 40 + 2 \times 3 \times 150 = 720 + 900 = 1620$ ms.
5. **Exponential backoff.** With $T_0 = 100$ ms, $T_{\max} = 1$ s, list the waits for retries 1 to 6 and the total.

   *Answer:* 100, 200, 400, 800, 1000 (capped), 1000 ms. Total = 3500 ms.
6. **CANopen.** A heartbeat producer sends every 50 ms. Suggest a consumer time and justify it.

   *Answer:* About 150 ms (3 × the producer period). It tolerates one or two delayed or lost heartbeats without a false alarm, and still detects a failed node in at most 150 ms.
7. **Idempotence.** Classify each command as safe or unsafe to retry blindly: (a) `Write Single Register 40010 = 1200`, (b) "increment batch counter", (c) "open valve V3" as an absolute command, (d) "advance conveyor 50 mm".

   *Answer:* (a) safe, (b) unsafe, (c) safe (absolute state), (d) unsafe (relative motion). Unsafe commands need duplicate detection by sequence number or a read-back before retrying.
8. **Reaction time.** A machine must stop within 100 ms of a communication loss. Sensor-to-controller delay is 5 ms, controller logic 10 ms, actuator stop 30 ms, and communication worst-case latency 15 ms. What is the largest watchdog time permitted on the output device for a lost-controller failure?

   *Answer:* Budget remaining for detection: $100 - (5 + 10 + 30 + 15) = 40$ ms. The watchdog time (plus processing) must therefore be at most about 40 ms, for example 8 ms cycle × factor 4 = 32 ms with margin. The simplified budget is illustrative, and the actual allocation depends on which components lie in the failure path.

---

**Conclusion**

Timeouts, retries and watchdogs turn the unreliable behavior of physical networks into predictable, safe system behavior. Timeouts bound the wait for an expected event, retries recover from transient loss at the price of added latency and the risk of duplicated actions, and watchdogs guarantee that silence or a hung application always leads to a defined reaction. Effective designs derive every timer from a worst-case timing budget, choose retry or repetition strategies to match the traffic type (acyclic, cyclic or event-driven), make operations idempotent or duplicate-aware, supervise in both directions at the application level, align timer values across link, transport, redundancy and application layers, and verify the reaction times by deliberately injecting faults on the actual equipment.

**Related Topics**

- Cyclic versus acyclic communication and real-time scheduling
- Determinism, latency and jitter in industrial Ethernet
- Reliable versus unreliable service and ARQ strategies (stop-and-wait, go-back-N, selective repeat)
- TCP retransmission, keep-alive and congestion control
- Media redundancy: MRP, RSTP, PRP, HSR and DLR
- Functional safety communication and the black channel principle (PROFIsafe, CIP Safety, FSoE)
- Fail-safe behavior, substitute values and output hold strategies
- CAN error handling, error counters and bus-off recovery
- Heartbeat, node guarding and life-sign supervision
- Hardware watchdog design, windowed watchdogs and safe reset strategies
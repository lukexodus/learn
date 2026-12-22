## Bus Parameters: Slot Time, Target Rotation Time, Station Delay

### Overview

PROFIBUS (IEC 61158 / IEC 61784 Communication Profile Family 3) controls access to a shared half-duplex RS-485 cable at Layer 2, the **Fieldbus Data Link (FDL)**. The FDL uses a hybrid method: a **token** circulates among *active stations* (masters), and the token holder polls *passive stations* (slaves) with request/response message cycles. A slave answers only when addressed.

All time-related decisions in this scheme are made with timers measured in **bit times** ($t_{BIT}$). These timers are set by the **bus parameters**:

- **Slot Time** $T_{SL}$ is how long an initiator waits for a reaction before declaring a timeout.
- **Station Delay of Responder** $T_{SDR}$ (minimum and maximum) is how quickly a responder must start its reply.
- **Target Rotation Time** $T_{TR}$ is the time budget for one full token rotation. It is what divides bus time among masters.
- Supporting parameters ($T_{ID1}$, $T_{ID2}$, $T_{QUI}$, $T_{SET}$, GAP update factor $G$, Highest Station Address HSA, Max_Retry_Limit) complete the set.

These parameters determine whether the bus runs deterministically, how fast it recovers from faults, and how long a cyclic data exchange takes.

**Key Points**

- Every PROFIBUS timer is expressed in $t_{BIT}$, so all parameters scale with the baud rate.
- $T_{SDR}$ is a property of the responding station. $T_{SL}$ and $T_{TR}$ are bus-wide parameters set in the masters.
- $T_{SL}$ must be longer than the slowest legal reply, including cable and repeater delay. If it is too short, healthy slaves are declared absent and replies collide with retries.
- $T_{TR}$ is a *target*, not a hard limit. Each master is guaranteed at least one high-priority cycle per token visit even when its time budget is exhausted.
- The largest maximum $T_{SDR}$ declared by any device on the segment drives the choice of $T_{SL}$ and $T_{ID2}$.
- Engineering tools normally compute the parameters from the GSD files, the baud rate and the topology. Manual changes need an understanding of the dependencies below.

### Time Base: Bit Time and Character Time

A PROFIBUS character is a UART character of **11 bits**: 1 start bit, 8 data bits, 1 even-parity bit and 1 stop bit. The bit time is:

$$t_{BIT} = \frac{1}{f_{baud}}$$

| Baud Rate | $t_{BIT}$ | Character Time (11 $t_{BIT}$) |
| --- | --- | --- |
| 9.6 kbit/s | 104.17 µs | 1.146 ms |
| 19.2 kbit/s | 52.08 µs | 572.9 µs |
| 45.45 kbit/s | 22.00 µs | 242.0 µs |
| 93.75 kbit/s | 10.67 µs | 117.3 µs |
| 187.5 kbit/s | 5.333 µs | 58.67 µs |
| 500 kbit/s | 2.000 µs | 22.00 µs |
| 1.5 Mbit/s | 0.6667 µs | 7.333 µs |
| 3 Mbit/s | 0.3333 µs | 3.667 µs |
| 6 Mbit/s | 0.1667 µs | 1.833 µs |
| 12 Mbit/s | 0.0833 µs | 0.9167 µs |

Because the parameters are given in $t_{BIT}$, the same numeric $T_{SDR}$ of 150 $t_{BIT}$ is 15.6 ms of margin at 9.6 kbit/s but only 12.5 µs at 12 Mbit/s. Propagation delay and device reaction time, on the other hand, are fixed in absolute time. As a result, the parameters become more demanding at high baud rates.

### Parameter Overview

| Parameter | Symbol | Meaning | Commonly Cited Range ($t_{BIT}$) |
| --- | --- | --- | --- |
| Slot time | $T_{SL}$ | Maximum wait for the start of a reaction or for bus activity | 37 – 16383 |
| Minimum station delay | min $T_{SDR}$ | Earliest moment a responder may start replying | 11 – 1023 (normally 11) |
| Maximum station delay | max $T_{SDR}$ | Latest moment a responder must start replying | 37 – 1023 |
| Quiet time | $T_{QUI}$ | Transmitter fall time / repeater direction-switching time | 0 – 493 |
| Setup time | $T_{SET}$ | Delay between an event and the reaction to it | 1 – 494 |
| Idle time 1 | $T_{ID1}$ | Idle time after an acknowledgement or response, before the next request | about 35 – 1023 |
| Idle time 2 | $T_{ID2}$ | Idle time after an unacknowledged frame (SDN, token) | about 35 – 1023 |
| Sync time | $T_{SYN}$ | Required line silence before each frame (fixed) | 33 |
| Target rotation time | $T_{TR}$ | Target for one token rotation | 256 – 16 777 215 |
| GAP update factor | $G$ | Gap maintenance runs every $G$-th rotation | 1 – 100 |
| Highest station address | HSA | Highest master address scanned for new masters | up to 126 |
| Retry limit | Max_Retry_Limit | Request repetitions before a station is declared failed | small integer, default usually 1 |

Ranges are those commonly cited for the Type 3 data link. Confirm them against IEC 61158-6-3 and the vendor's FDL documentation before implementing a stack.

### Message Cycle Timing

One message cycle consists of a request from the initiator and a response from the responder. The timing parameters govern the gaps around those two frames.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Message cycle timing: T_SDR, T_SL and T_ID1 (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Message Cycle Timing: T_SDR, T_SL and T_ID1 (svg_diagram)</text>
<text x="10" y="94" font-size="12" font-weight="bold" fill="currentColor">Initiator</text>
<text x="10" y="174" font-size="12" font-weight="bold" fill="currentColor">Responder</text>
<rect x="150" y="70" width="140" height="40" rx="4" fill="#cfe3ff" stroke="#2b5cab" stroke-width="2" />
<text x="220" y="95" text-anchor="middle" fill="#111" font-weight="bold">Request frame</text>
<rect x="370" y="150" width="140" height="40" rx="4" fill="#d9f0c8" stroke="#4b8a2b" stroke-width="2" />
<text x="440" y="175" text-anchor="middle" fill="#111" font-weight="bold">Response frame</text>
<rect x="590" y="70" width="140" height="40" rx="4" fill="#cfe3ff" stroke="#2b5cab" stroke-width="2" />
<text x="660" y="95" text-anchor="middle" fill="#111" font-weight="bold">Next request</text>
<line x1="290" y1="110" x2="290" y2="258" stroke="#888" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="370" y1="112" x2="370" y2="150" stroke="#888" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="292" y1="130" x2="368" y2="130" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arrT)" />
<text x="330" y="124" text-anchor="middle" font-size="12" fill="currentColor">T_SDR (actual)</text>
<line x1="512" y1="130" x2="588" y2="130" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arrT)" />
<text x="550" y="124" text-anchor="middle" font-size="12" fill="currentColor">T_ID1</text>
<line x1="305" y1="222" x2="400" y2="222" stroke="#2b5cab" stroke-width="2.5" />
<line x1="305" y1="216" x2="305" y2="228" stroke="#2b5cab" stroke-width="2.5" />
<line x1="400" y1="216" x2="400" y2="228" stroke="#2b5cab" stroke-width="2.5" />
<text x="352" y="212" text-anchor="middle" font-size="12" fill="currentColor">legal T_SDR window: min T_SDR to max T_SDR</text>
<line x1="290" y1="252" x2="440" y2="252" stroke="#a68a00" stroke-width="2.5" />
<line x1="290" y1="246" x2="290" y2="258" stroke="#a68a00" stroke-width="2.5" />
<line x1="440" y1="246" x2="440" y2="258" stroke="#a68a00" stroke-width="2.5" />
<text x="365" y="274" text-anchor="middle" font-size="12" fill="currentColor">T_SL: initiator gives up if no response has started by here</text>
<text x="380" y="293" text-anchor="middle" font-size="11" fill="currentColor">Widths are illustrative, not to scale. T_SL must exceed max T_SDR plus propagation delay and safety margin.</text>
</svg>

### Station Delay of Responder ($T_{SDR}$)

#### Definition

$T_{SDR}$ is the time at the responder from the end of the last character of the received request to the start of the first character of its own response. The standard defines two limits per baud rate:

- **min $T_{SDR}$** (usually 11 $t_{BIT}$) is the earliest a responder may begin replying. The initiator needs this time to switch its RS-485 driver from transmit to receive. Repeaters also need it to reverse their direction. A reply that starts too early can be corrupted or lost.
- **max $T_{SDR}$** is the latest a responder may begin replying. The initiator relies on this bound when it sets its slot time.

The actual $T_{SDR}$ of a station lies between these two limits. Hardware-based slaves (for example ASIC-based protocol controllers) typically answer well below the declared maximum. Software-based or slow-microcontroller slaves need more time and declare larger maximum values.

#### Source of the Values

- **Slaves** declare their worst-case reply time per baud rate in the **GSD file** using the keywords `MaxTsdr_9.6`, `MaxTsdr_19.2`, `MaxTsdr_45.45`, `MaxTsdr_93.75`, `MaxTsdr_187.5`, `MaxTsdr_500`, `MaxTsdr_1.5M`, `MaxTsdr_3M`, `MaxTsdr_6M` and `MaxTsdr_12M`.
- The **bus-wide** max $T_{SDR}$ must be at least the largest declared value among all responders on the segment, including other masters that answer FDL status requests.
- A single slow slave therefore raises the bus-wide max $T_{SDR}$, which raises $T_{SL}$ and $T_{ID2}$ for every station.

#### Where $T_{SDR}$ Appears in Timing

| Use | Which Value | Consequence |
| --- | --- | --- |
| Duration of a message cycle | Actual $T_{SDR}$ of that slave | Part of the cyclic data exchange time |
| Lower bound for $T_{SL}$ | max $T_{SDR}$ | Larger value raises the timeout |
| Lower bound for $T_{ID2}$ | max $T_{SDR}$ | Token passes and broadcasts cost more bus time |
| Spacing before the response | min $T_{SDR}$ | Protects driver switching and repeater direction control |

**Example: $T_{SDR}$ versus data time at 12 Mbit/s**

A Data_Exchange with 2 output bytes and 2 input bytes uses SD2 frames of 11 characters each, which is 121 $t_{BIT}$ per frame. With a declared max $T_{SDR}$ of 800 $t_{BIT}$, the *declared* delay is more than three times the frame duration. The cycle time is driven by the slave's *actual* delay, but the bus-wide $T_{SL}$ and $T_{ID2}$ are still sized for the declared maximum. At 12 Mbit/s, protocol timing overhead dominates the payload, and this is why the choice of slave hardware matters for fast networks.

### Idle, Quiet and Setup Times

**$T_{SYN}$ (sync time).** Before any frame, the line must be idle for at least 33 $t_{BIT}$, which is 3 character times. Receivers use this silence to detect the start of a frame.

**$T_{ID1}$ (idle time 1).** After an acknowledgement or response, the initiator waits $T_{ID1}$ before sending its next request. It must cover $T_{SYN}$ plus a safety margin, and the setup and quiet times. Typical default values at low and medium baud rates are around 37 $t_{BIT}$.

**$T_{ID2}$ (idle time 2).** After an unacknowledged frame (an SDN broadcast or a token frame), the next station waits $T_{ID2}$. It is at least max $T_{SDR}$. The reason is that the sender cannot know whether a station is still preparing a reply, so the bus is held idle long enough for any pending response to start.

**$T_{QUI}$ (quiet time).** This covers the time a transmitter needs to release the line after its last bit (modulator fall time) and the time a repeater needs to change direction. At high baud rates, or with repeaters, $T_{QUI}$ is non-zero.

**$T_{SET}$ (setup time).** This is the interval between an event, such as the end of a received frame, and the station's reaction. It includes interrupt latency and protocol-stack processing. [Inference] At high baud rates, min $T_{SDR}$ must be large enough to cover both $T_{QUI}$ and $T_{SET}$ of the initiator side. Engineering tools handle this when computing the parameter set.

### Slot Time ($T_{SL}$)

#### Definition and Roles

$T_{SL}$ is the maximum time an initiator waits for the **start** of a reaction before it treats the cycle as failed. It is used in four places:

1. **Response timeout.** After sending an SRD, SDA or FDL Status Request, the initiator waits up to $T_{SL}$ for the first character of the response. If none arrives, the request is repeated up to Max_Retry_Limit times.
2. **Token pass supervision.** After passing the token, a master waits up to $T_{SL}$ for bus activity from the next station. If none occurs, the token frame is repeated, and then the next station in the ring is tried.
3. **Gap maintenance.** An FDL Status Request to an address with no station occupies the bus for the request plus a full $T_{SL}$ before the master gives up.
4. **Token time-out base.** The token-loss time-out $T_{TO}$ is built from multiples of $T_{SL}$ (see below).

#### Design Relationship

The slot time must exceed the worst-case delay from the end of the request to the start of the response:

$$T_{SL} > 2\,T_{TD} + \max T_{SDR} + T_{SM}$$

where $T_{TD}$ is the one-way transmission delay (cable plus repeaters) and $T_{SM}$ is a safety margin. [Inference] This is a simplified model. Published formulas and engineering tools add further terms, such as the idle time $T_{ID1}$, per-repeater delays and the setup and quiet times, so the tool-calculated value should always be preferred.

Propagation delay depends on the cable length $L$ and the signal velocity $v$:

$$T_{TD} \approx \frac{L}{v}, \qquad v \approx 2\cdot 10^{8}\ \text{m/s}$$

[Inference] The velocity value is typical for twisted-pair cable but varies with cable type.

| Case | One-Way Delay | In $t_{BIT}$ |
| --- | --- | --- |
| 1200 m at 9.6 kbit/s | about 6 µs | about 0.06 |
| 400 m at 500 kbit/s | about 2 µs | about 1 |
| 200 m at 1.5 Mbit/s | about 1 µs | about 1.5 |
| 100 m at 12 Mbit/s | about 0.5 µs | about 6 |

Cable delay is negligible at low rates, but at 12 Mbit/s it becomes a visible part of the budget. Each repeater adds a further delay of a few $t_{BIT}$ (vendor-specific), plus its direction-switching time.

#### Typical Default Values (DP Profile)

Values in $t_{BIT}$. They are commonly seen defaults. The configuration tool derives the real values from the devices and topology, and they differ between vendors and bus profiles.

| Baud Rate | min $T_{SDR}$ | max $T_{SDR}$ | $T_{SL}$ |
| --- | --- | --- | --- |
| 9.6 kbit/s | 11 | 60 | 100 |
| 19.2 kbit/s | 11 | 60 | 100 |
| 45.45 kbit/s | 11 | 400 | 640 |
| 93.75 kbit/s | 11 | 60 | 100 |
| 187.5 kbit/s | 11 | 60 | 100 |
| 500 kbit/s | 11 | 100 | 200 |
| 1.5 Mbit/s | 11 | 150 | 300 |
| 3 Mbit/s | 11 | 250 | 400 |
| 6 Mbit/s | 11 | 450 | 600 |
| 12 Mbit/s | 11 | 800 | 1000 |

The 45.45 kbit/s row is profile-dependent and should be verified in the tool being used.

#### Consequences of Wrong Values

| Setting | Effect |
| --- | --- |
| $T_{SL}$ too short | A slow but healthy slave is declared absent. The master repeats the request while the slave's late reply is still arriving, causing collisions, corrupted frames and "no response" diagnostics. |
| $T_{SL}$ too long | Every missing address (gap update) and every failed slave wastes extra bus time. Fault detection is slower, and the token time-out $T_{TO}$ becomes long. |
| max $T_{SDR}$ declared too low | Slaves that legitimately need longer are treated as late. |
| max $T_{SDR}$ declared too high | The bus pays a larger $T_{SL}$ and $T_{ID2}$ without need. |

#### Cost of a Failed Slave

If a slave does not respond, the master pays one full timeout for each attempt:

$$T_{fail} = (R+1)\,(T_{ID1} + t_{req} + T_{SL})$$

where $R$ is Max_Retry_Limit and $t_{req}$ is the duration of the request frame. At 1.5 Mbit/s with $T_{ID1}=37$, a 4-byte output request of 143 $t_{BIT}$, $T_{SL}=300$ and $R=1$, one failed slave costs $2 \cdot 480 = 960\ t_{BIT}$, which is 640 µs. [Inference] Many masters reduce the polling rate of failed slaves to limit this penalty, but the behavior is implementation-specific.

#### Token Time-Out $T_{TO}$

A master that sees no bus activity for $T_{TO}$ assumes the token is lost:

$$T_{TO} = 6\,T_{SL} + 2\,n\,T_{SL}$$

where $n$ is the master's own address. Because $T_{TO}$ grows with the address, the lowest-address master times out first and re-creates the token, which avoids several masters starting a ring at the same time.

Using $T_{SL}=300\ t_{BIT}$ at 1.5 Mbit/s:

| Master Address $n$ | $T_{TO}$ | Time |
| --- | --- | --- |
| 2 | 3000 $t_{BIT}$ | 2.0 ms |
| 125 | 76 800 $t_{BIT}$ | 51.2 ms |

The recovery time after the loss of a token is therefore governed by $T_{SL}$ and by the lowest active master address.

### Target Rotation Time ($T_{TR}$)

#### Definition and Timers

$T_{TR}$ is the configured time within which one full token rotation should complete. Each master measures the **Real Rotation Time** $T_{RR}$, the time between two successive token arrivals at that master. When the token arrives, the master computes the **Token Holding Time**:

$$T_{TH} = T_{TR} - T_{RR}$$

and then restarts its $T_{RR}$ timer. If the previous rotation was faster than the target, the master gains a positive $T_{TH}$ and may use it. If the rotation was slower, there is no spare time.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 280" width="760" height="280" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Token rotation with T_RR, T_TH and T_TR (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Token Rotation: T_RR, T_TH and T_TR (svg_diagram)</text>
<line x1="60" y1="82" x2="60" y2="100" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arrR)" />
<text x="60" y="72" text-anchor="start" font-size="12" fill="currentColor">token arrives at Master 1</text>
<line x1="620" y1="82" x2="620" y2="100" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arrR)" />
<text x="620" y="72" text-anchor="middle" font-size="12" fill="currentColor">token arrives again</text>
<rect x="60" y="100" width="160" height="50" fill="#cfe3ff" stroke="#2b5cab" stroke-width="2" />
<text x="140" y="130" text-anchor="middle" fill="#111" font-weight="bold">Master 1 visit</text>
<rect x="220" y="100" width="160" height="50" fill="#d9f0c8" stroke="#4b8a2b" stroke-width="2" />
<text x="300" y="130" text-anchor="middle" fill="#111" font-weight="bold">Master 2 visit</text>
<rect x="380" y="100" width="240" height="50" fill="#ffd9b3" stroke="#b5651d" stroke-width="2" />
<text x="500" y="130" text-anchor="middle" fill="#111" font-weight="bold">Master 3 visit (with acyclic traffic)</text>
<rect x="620" y="100" width="80" height="50" fill="#fff0b3" stroke="#a68a00" stroke-width="2" stroke-dasharray="5,3" />
<text x="660" y="130" text-anchor="middle" fill="#111" font-weight="bold">T_TH</text>
<text x="660" y="92" text-anchor="middle" font-size="12" fill="currentColor">T_TH = T_TR − T_RR</text>
<line x1="60" y1="178" x2="620" y2="178" stroke="#2b5cab" stroke-width="2.5" />
<line x1="60" y1="171" x2="60" y2="185" stroke="#2b5cab" stroke-width="2.5" />
<line x1="620" y1="171" x2="620" y2="185" stroke="#2b5cab" stroke-width="2.5" />
<text x="340" y="200" text-anchor="middle" font-size="12" fill="currentColor">T_RR: real rotation time measured by Master 1</text>
<line x1="60" y1="222" x2="700" y2="222" stroke="#888" stroke-width="2.5" />
<line x1="60" y1="215" x2="60" y2="229" stroke="#888" stroke-width="2.5" />
<line x1="700" y1="215" x2="700" y2="229" stroke="#888" stroke-width="2.5" />
<text x="380" y="244" text-anchor="middle" font-size="12" fill="currentColor">T_TR: configured target rotation time (identical in all masters)</text>
<text x="380" y="266" text-anchor="middle" font-size="11" fill="currentColor">Illustrative, not to scale. If T_RR exceeds T_TR, T_TH is not positive and only one high-priority cycle is allowed per visit.</text>
</svg>

#### Use of the Token Holding Time

On each token visit, a master proceeds in this priority order:

1. **High-priority cycles** (cyclic data exchange and urgent services). At least one is always executed, even if $T_{TH} \le 0$.
2. **Low-priority cycles** (acyclic services such as DPV1 read/write, diagnostics, engineering access), only while $T_{TH} > 0$.
3. **Gap maintenance** (FDL Status Requests to look for new masters), only when time remains and the GAP timer is due.
4. **Token pass** to the next station.

A message cycle that has started is always completed, so a master can run slightly beyond its $T_{TH}$.

```mermaid
flowchart TD
    A["Token frame received"] --> B["Compute T_TH = T_TR - T_RR and restart T_RR timer"]
    B --> C["Execute one high-priority cycle (always allowed)"]
    C --> D{"More high-priority cycles pending and T_TH > 0?"}
    D -- "yes" --> C
    D -- "no" --> E{"T_TH > 0 and low-priority cycle pending?"}
    E -- "yes" --> F["Execute low-priority cycle"]
    F --> E
    E -- "no" --> G{"T_TH > 0 and GAP update due?"}
    G -- "yes" --> H["Send FDL Status Request to next gap address"]
    G -- "no" --> I["Pass token to next station"]
    H --> I
    I --> J["Wait up to T_SL for bus activity"]
```

How a master schedules cyclic cycles when $T_{TH}$ runs out mid-list is partly implementation-dependent. Some masters guarantee a complete pass over all configured slaves per cycle.

#### Choosing $T_{TR}$

$T_{TR}$ must cover the mandatory traffic of all masters, plus reserves:

$$T_{TR} \ge \sum_{k=1}^{M}\left(\sum_{j} T_{cycle,k,j} + T_{token}\right) + T_{gap} + T_{retry} + T_{acyclic}$$

with the following terms (all in $t_{BIT}$):

| Term | Meaning | Formula or Estimate |
| --- | --- | --- |
| $T_{cycle}$ | One SRD cycle with a slave | $T_{ID1} + 11\,N_{req} + T_{SDR} + 11\,N_{resp}$ |
| $N$ | Characters of an SD2 frame with $d$ data bytes (no SAP fields) | $9 + d$ |
| $T_{token}$ | One token pass | $33 + T_{ID2}$ |
| $T_{gap}$ | One gap update to an absent address | $T_{ID1} + 66 + T_{SL}$ |
| $T_{retry}$ | One repeated request to a failed slave | $T_{ID1} + 11\,N_{req} + T_{SL}$ |
| $T_{acyclic}$ | Allowance for acyclic services and engineering tools | chosen per application |

For the cycle times, use the *actual* $T_{SDR}$ of each slave for a typical estimate, and the maximum value for a worst-case estimate. The token-pass term uses $T_{ID2}$ rather than $T_{ID1}$ because a token frame is unacknowledged. [Inference] The token-pass and gap-update formulas are simplified estimates and do not include $T_{SET}$, $T_{QUI}$ or repeater delays.

#### Effect of $T_{TR}$ on Behavior

| Setting | Effect |
| --- | --- |
| $T_{TR}$ too small | Only the mandatory high-priority cycle fits per visit. Low-priority services are starved (DPV1 reads time out, diagnostics lag), gap updates are suppressed (new masters cannot join), and an engineering tool connected as a Class 2 master degrades the cyclic update time. |
| $T_{TR}$ about right | Cyclic traffic completes every rotation and a bounded amount of time remains for acyclic services and ring maintenance. |
| $T_{TR}$ too large | There is no immediate harm when the bus is quiet, because unused time is simply not consumed. When acyclic traffic is heavy, the rotation can stretch up to the target, so cyclic update times become longer and vary more. |

[Inference] The real rotation time can exceed $T_{TR}$ by roughly one message cycle per master, because each master is guaranteed one high-priority cycle per visit and a started cycle is completed.

#### Interaction with Other Parameters

- **Watchdog time.** A slave's response-monitoring watchdog is re-triggered by valid telegrams addressed to it. The configured watchdog must therefore be clearly longer than the real rotation time, including retries. Otherwise the slave drives its outputs to the safe state during normal operation.
- **Min_Slave_Interval.** The GSD value (in units of 100 µs) is the shortest allowed spacing between two cycles to the same slave. The rotation time should not be shorter than the largest Min_Slave_Interval of the polled slaves.
- **HSA and $G$.** Gap maintenance consumes $T_{TH}$. A high HSA with sparse master addresses means many gap addresses to scan, and a small $G$ increases the per-rotation overhead.
- **Multiple masters.** Every master should use the same $T_{TR}$. A Class 2 master or engineering tool adds low-priority traffic and lengthens rotations while connected.

### Parameter Dependency Chain

```mermaid
flowchart LR
    BR["Baud rate"] --> TB["t_BIT"]
    GSD["GSD MaxTsdr per baud rate"] --> MX["Bus-wide max T_SDR = largest slave value"]
    CAB["Cable length and repeaters"] --> TD["T_TD, T_QUI, T_SET"]
    MX --> SL["T_SL"]
    TD --> SL
    MX --> ID2["T_ID2"]
    TD --> ID1["T_ID1"]
    SL --> TO["T_TO token time-out"]
    SL --> GAP["Gap update and retry cost"]
    ID1 --> CYC["Message cycle time"]
    ID2 --> TOK["Token pass time"]
    CYC --> TTR["T_TR"]
    TOK --> TTR
    GAP --> TTR
    ACY["Acyclic traffic allowance"] --> TTR
    TTR --> WD["Slave watchdog time"]
```

The chain runs from the physical layer and device capabilities toward the application-level time budget. A change at the left (slower slave, longer cable, extra repeater) can propagate through $T_{SL}$ and the cycle-time terms into $T_{TR}$ and the watchdog setting.

### Worked Calculation

**Example**

A 1.5 Mbit/s segment has two masters. Master 1 (address 2) polls 12 slaves with 4 output bytes and 4 input bytes each. Master 2 (address 3) polls 8 slaves with 2 output bytes and 2 input bytes each. The assumed bus parameters are $T_{ID1}=37$, $T_{ID2}=150$, $T_{SL}=300$ and max $T_{SDR}=150$, all in $t_{BIT}$. The script uses the worst-case $T_{SDR}$ and adds reserves for gap updates, one retry and acyclic traffic.

```python
BITS_PER_CHAR = 11

def sd2_chars(du):
    return 9 + du

def srd_cycle(out_b, in_b, tid1, tsdr):
    return tid1 + sd2_chars(out_b) * BITS_PER_CHAR + tsdr + sd2_chars(in_b) * BITS_PER_CHAR

def token_pass(tid2):
    return 3 * BITS_PER_CHAR + tid2

def gap_update(tid1, tsl):
    return tid1 + 6 * BITS_PER_CHAR + tsl

def retry_penalty(out_b, tid1, tsl):
    return tid1 + sd2_chars(out_b) * BITS_PER_CHAR + tsl

def token_timeout(n, tsl):
    return 6 * tsl + 2 * n * tsl

BAUD = 1_500_000
TID1, TID2, TSL, TSDR_MAX = 37, 150, 300, 150
ACYCLIC_RESERVE = 1500
tbit_us = 1e6 / BAUD

def show(label, bits):
    print(f"{label:<28}{bits:6d} tBIT = {bits * tbit_us / 1000:7.3f} ms")

masters = {
    "M1 (addr 2)": [(4, 4)] * 12,
    "M2 (addr 3)": [(2, 2)] * 8,
}

cyclic = 0
for name, slaves in masters.items():
    bits = sum(srd_cycle(o, i, TID1, TSDR_MAX) for o, i in slaves)
    cyclic += bits
    show(f"Cyclic {name}", bits)

tokens = len(masters) * token_pass(TID2)
mandatory = cyclic + tokens
gap = len(masters) * gap_update(TID1, TSL)
retry = retry_penalty(4, TID1, TSL)

show("Token passes", tokens)
show("Mandatory traffic", mandatory)
show("Gap update reserve", gap)
show("Retry reserve", retry)
show("Acyclic reserve", ACYCLIC_RESERVE)
show("Suggested T_TR", mandatory + gap + retry + ACYCLIC_RESERVE)
print()
for n in (2, 125):
    show(f"T_TO for master {n}", token_timeout(n, TSL))
```

**Output**

```text
Cyclic M1 (addr 2)            5676 tBIT =   3.784 ms
Cyclic M2 (addr 3)            3432 tBIT =   2.288 ms
Token passes                   366 tBIT =   0.244 ms
Mandatory traffic             9474 tBIT =   6.316 ms
Gap update reserve             806 tBIT =   0.537 ms
Retry reserve                  480 tBIT =   0.320 ms
Acyclic reserve               1500 tBIT =   1.000 ms
Suggested T_TR                12260 tBIT =   8.173 ms

T_TO for master 2             3000 tBIT =   2.000 ms
T_TO for master 125          76800 tBIT =  51.200 ms
```

The per-cycle values are as follows:

- 4/4-byte slave: $37 + 143 + 150 + 143 = 473\ t_{BIT}$, which is 315 µs.
- 2/2-byte slave: $37 + 121 + 150 + 121 = 429\ t_{BIT}$, which is 286 µs.

The model is idealized. It ignores $T_{SET}$, $T_{QUI}$, repeater delays and master-internal processing time. Real slaves usually respond faster than the declared maximum, so the actual rotation is typically shorter than the worst-case figure. Behavior varies by device, and the result should be confirmed with a bus analyzer.

### Engineering Tool Workflow

Engineering tools such as Siemens STEP 7 and TIA Portal, and comparable vendor tools, typically offer these bus-parameter modes:

| Mode | Behavior |
| --- | --- |
| Predefined DP profile | Fixed parameter sets for DP-only networks with standard slaves |
| Universal or mixed profile | Larger margins for networks with repeaters, slower devices or other protocol participants |
| User-defined | All values entered manually; a recalculation or "optimize" function may still be offered |

A typical procedure:

1. Set the baud rate and make sure every device supports it.
2. Import the GSD file of every slave. The tool reads `MaxTsdr_*` and `Min_Slave_Interval`.
3. Assign unique addresses, place the masters at the lowest addresses and set the HSA to the highest master address.
4. Let the tool calculate $T_{SL}$, min and max $T_{SDR}$, $T_{ID1}$, $T_{ID2}$, $T_{QUI}$, $T_{SET}$ and $T_{TR}$.
5. Add headroom to $T_{TR}$ for DPV1 traffic, diagnostics and temporary Class 2 master connections.
6. Compare the resulting rotation time with the process cycle requirements and the slave watchdog times.
7. Load identical bus parameters into every master.

Parameter names, defaults and calculation rules vary by vendor and tool version.

### Repeaters, Cable Length and Segment Couplers

| Factor | Effect on the Parameters |
| --- | --- |
| Longer cable | Raises $T_{TD}$ and therefore the minimum $T_{SL}$. This matters mostly at 3 to 12 Mbit/s. |
| RS-485 repeaters | Add forwarding delay and direction-switching time. This raises $T_{TD}$, $T_{QUI}$ and the required $T_{SL}$, and can also shift $T_{ID1}$. |
| Higher baud rate | Shorter $t_{BIT}$ means fixed delays (propagation, repeater, device reaction) take more bit times. |
| Slow slave hardware | Raises the bus-wide max $T_{SDR}$ and therefore $T_{SL}$ and $T_{ID2}$. |
| PA segment couplers | Operate transparently at a fixed 45.45 kbit/s DP rate, which forces slow DP timing for the whole segment. |
| DP/PA links | Decouple the PA segment from the DP segment, so the DP side can run at a higher rate. |

### Diagnostics and Measurement

A PROFIBUS bus analyzer or protocol tracer can verify configured values against real behavior:

| Measurement | How to Obtain It | What It Tells You |
| --- | --- | --- |
| Actual $T_{SDR}$ | Time from the end of a request to the start of its response | Margin to the configured max $T_{SDR}$ and $T_{SL}$ |
| $T_{RR}$ | Time between two token frames addressed to the same master | Real rotation time versus $T_{TR}$ |
| Retry counters | Count of repeated requests per slave | Noise, a too-small $T_{SL}$ or a failing device |
| Token losses | Count of token re-creation events | Wiring faults, termination errors or EMC problems |
| Idle times | Gaps between frames | Compliance with $T_{SYN}$, $T_{ID1}$ and $T_{ID2}$ |

**Example: trace interpretation at 1.5 Mbit/s**

```text
Request  2 -> 10  SRD 4 bytes   duration 95.3 us
Gap                             10.0 us  (15 tBIT)   -> actual T_SDR
Response 10 -> 2  4 bytes       duration 95.3 us
Gap                             28.0 us  (42 tBIT)   -> idle time before next request
```

The 15 $t_{BIT}$ gap is above min $T_{SDR}$ (11) and far below max $T_{SDR}$ (150), so this slave has a large margin. The 42 $t_{BIT}$ idle gap exceeds the 37 $t_{BIT}$ $T_{ID1}$ setting, so the master is compliant. Trace values like these are illustrative, and real captures depend on the devices in use.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Sporadic "no response" diagnostics on one slave | The slave's actual $T_{SDR}$ is close to or above the configured $T_{SL}$ | Measure actual $T_{SDR}$, compare to the GSD value and re-run parameter calculation |
| Bus becomes unstable after adding a slow slave | The new slave's max $T_{SDR}$ exceeds the configured bus-wide value | Re-import GSD, recalculate and download the new parameters to all masters |
| Slaves go to safe state although the bus is "up" | The watchdog is shorter than the real rotation time | Measure $T_{RR}$ and raise the watchdog above it, with margin for retries |
| Acyclic services (DPV1, diagnostics) very slow or timing out | $T_{TR}$ is too tight, so little $T_{TH}$ remains | Raise $T_{TR}$, reduce acyclic load, or review the data volume |
| New master is never admitted to the ring | Its address is above the HSA, or gap updates are starved by a small $T_{TR}$ | Raise the HSA, raise $T_{TR}$ and review $G$ |
| Long recovery after a master fails | $T_{TO}$ is large because of a big $T_{SL}$ and a high master address | Use low master addresses, review $T_{SL}$ |
| Erratic ring behavior between masters | Different $T_{TR}$, $T_{SL}$ or HSA configured in different masters | Compare all parameters across masters and load identical sets |
| Failures only at 12 Mbit/s | Cable or repeater delay not reflected in $T_{SL}$, $T_{QUI}$ or $T_{SET}$ | Recalculate with the real topology and check termination |

### Best Practices

1. Let the engineering tool calculate the bus parameters from the GSD files, and re-run the calculation after every topology or device change.
2. Keep $T_{SL}$ close to the tool-calculated value. Neither an oversized nor an undersized value is a safe default.
3. Choose slave hardware with a low and well-documented max $T_{SDR}$ for high baud rates.
4. Keep master addresses low and contiguous, and set the HSA to the highest master address.
5. Give $T_{TR}$ headroom for acyclic services and for temporary Class 2 master connections.
6. Keep the slave watchdog time well above the worst-case rotation time.
7. Use identical bus parameters in all masters.
8. Validate the real $T_{SDR}$, $T_{RR}$ and retry counters with a bus analyzer after commissioning.

**Conclusion**

PROFIBUS access control works only if its timers are consistent with the physical network. The responder's station delay ($T_{SDR}$) sets how fast replies arrive. The slot time ($T_{SL}$) sets how long an initiator waits before declaring a failure, and it must cover the worst-case reply including cable and repeater delay. The target rotation time ($T_{TR}$) sets the time budget for cyclic traffic, acyclic services and ring maintenance. All three are linked through the idle times, the retry limit and the token time-out, so a change in one place propagates to the others. Configuration tools normally compute the values, but understanding the relationships makes it possible to review the results, explain timeouts and diagnose marginal installations.

**Related Topics**

- PROFIBUS token passing and master/slave bus access (logical ring, LAS and GAP list)
- PROFIBUS FDL frame formats, function codes and Service Access Points
- GSD files and device parameterization (Set_Prm, watchdog, Min_Slave_Interval)
- DPV1 acyclic services and their effect on token holding time
- DPV2 isochronous mode and constant bus cycle time
- RS-485 physical layer, termination, grounding and repeaters
- PROFIBUS PA, segment couplers and DP/PA links
- Bus analyzers and PROFIBUS diagnostics
- Troubleshooting retries, token loss and watchdog trips
- Cycle-time estimation and performance tuning of PROFIBUS DP networks
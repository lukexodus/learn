## Polling, Report by Exception, and Store and Forward


### Overview

A SCADA (Supervisory Control and Data Acquisition) master station must keep an accurate, timely picture of many remote devices over links that are often slow, shared, metered, or unreliable. Three complementary techniques govern how that data moves:

- **Polling**: the master asks each remote device for data on a schedule, and the device answers.
- **Report by Exception (RBE)**: the remote device sends data only when something changes (a value moves beyond a deadband, a state flips, an alarm occurs), instead of waiting to be asked.
- **Store and Forward (S&F)**: the remote device, or an intermediate gateway, saves time-stamped data locally while the link is down or congested, then delivers it later so the master and historian end up with a complete record.

Most real systems combine all three. Cyclic or periodic *integrity polls* guarantee that the master's database matches the field. RBE keeps routine traffic and alarm latency low. Store and forward closes the gaps left by communication outages.

**Key Points**

- Polling is simple, deterministic, and self-diagnosing (a missing reply means a problem), but it spends bandwidth on unchanged data and delays alarms by up to a full scan.
- RBE sharply reduces traffic and gives fast event delivery, but it needs deadband tuning, periodic integrity polls, and a way to detect silent failure.
- Store and forward converts a communication outage from a data loss into a data delay. It depends on correct time-stamping, buffer sizing, acknowledgment, and rate-limited backfill.
- The techniques are enabled by protocol features. DNP3 and IEC 60870-5-104 support event buffering, time-stamps, and unsolicited reporting natively. Modbus has none of these natively, so they must be built into the PLC program.
- Numeric values, timers, and defaults in this reference are representative. Actual behavior depends on the protocol profile, device firmware, and link, and may vary.

---

### Foundational Concepts

| Term | Meaning |
| --- | --- |
| Master station | The central SCADA server or front-end processor that collects data and issues commands |
| Outstation (RTU or PLC) | The remote device that reads field inputs, runs local control, and communicates with the master. RTU means Remote Terminal Unit and PLC means Programmable Logic Controller |
| Static data | The current value of a point (a snapshot), such as a tank level right now |
| Event data | A time-stamped record that something changed, such as a pump tripped at 14:03:22.140 |
| Scan (poll cycle) | One complete pass of the master through its poll list |
| Integrity poll | A request for all current static data, used to synchronize the master with the outstation |
| Deadband | A threshold on how far an analog value must move before it counts as a change |
| Source time-stamp | The time assigned at the outstation when the event occurred, as opposed to the time the master received it |
| Quality flags | Per-point status bits (for example online, comm-lost, over-range, restart, stale) that tell consumers how far to trust a value |

---

### Acquisition Models at a Glance

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 410" width="900" height="410" role="img" aria-label="Timeline comparing cyclic polling, report by exception, and store and forward during a link outage">
<rect x="0" y="0" width="900" height="410" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Polling, Report by Exception, and Store and Forward (svg_diagram)</text>
<rect x="120" y="75" width="750" height="70" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<rect x="120" y="160" width="750" height="70" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<rect x="120" y="245" width="750" height="70" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="1.5" />
<text x="15" y="105" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Cyclic</text>
<text x="15" y="122" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">polling</text>
<text x="15" y="190" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Report by</text>
<text x="15" y="207" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">exception</text>
<text x="15" y="275" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Store and</text>
<text x="15" y="292" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">forward</text>
<g stroke="#1e3a8a" stroke-width="2">
<line x1="130" y1="90" x2="130" y2="130" />
<line x1="170" y1="90" x2="170" y2="130" />
<line x1="210" y1="90" x2="210" y2="130" />
<line x1="250" y1="90" x2="250" y2="130" />
<line x1="290" y1="90" x2="290" y2="130" />
<line x1="330" y1="90" x2="330" y2="130" />
<line x1="370" y1="90" x2="370" y2="130" />
<line x1="410" y1="90" x2="410" y2="130" />
<line x1="450" y1="90" x2="450" y2="130" />
<line x1="650" y1="90" x2="650" y2="130" />
<line x1="690" y1="90" x2="690" y2="130" />
<line x1="730" y1="90" x2="730" y2="130" />
<line x1="770" y1="90" x2="770" y2="130" />
<line x1="810" y1="90" x2="810" y2="130" />
<line x1="850" y1="90" x2="850" y2="130" />
</g>
<g stroke="#b91c1c" stroke-width="2" stroke-dasharray="4,3">
<line x1="490" y1="90" x2="490" y2="130" />
<line x1="530" y1="90" x2="530" y2="130" />
<line x1="570" y1="90" x2="570" y2="130" />
<line x1="610" y1="90" x2="610" y2="130" />
</g>
<g fill="#1e3a8a" stroke="#1e3a8a" stroke-width="1">
<circle cx="180" cy="195" r="7" />
<circle cx="300" cy="195" r="7" />
<circle cx="350" cy="195" r="7" />
<circle cx="700" cy="195" r="7" />
<circle cx="790" cy="195" r="7" />
<circle cx="180" cy="280" r="7" />
<circle cx="300" cy="280" r="7" />
<circle cx="350" cy="280" r="7" />
<circle cx="700" cy="280" r="7" />
<circle cx="790" cy="280" r="7" />
</g>
<g fill="#ffffff" stroke="#b91c1c" stroke-width="2">
<circle cx="520" cy="195" r="7" />
<circle cx="580" cy="195" r="7" />
</g>
<g fill="#f59e0b" stroke="#92400e" stroke-width="2">
<circle cx="520" cy="280" r="7" />
<circle cx="580" cy="280" r="7" />
<circle cx="640" cy="280" r="7" />
<circle cx="656" cy="280" r="7" />
</g>
<path d="M520,272 Q580,240 638,272" fill="none" stroke="#92400e" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#ah)" />
<path d="M580,272 Q625,252 654,272" fill="none" stroke="#92400e" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#ah)" />
<rect x="470" y="48" width="150" height="272" fill="#ef4444" fill-opacity="0.15" stroke="#b91c1c" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="545" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#7f1d1d">Link outage</text>
<line x1="120" y1="335" x2="870" y2="335" stroke="#333333" stroke-width="2" marker-end="url(#axis)" />
<text x="840" y="352" font-family="Arial, sans-serif" font-size="12" fill="#111111">time</text>
<line x1="30" y1="365" x2="30" y2="381" stroke="#1e3a8a" stroke-width="2" />
<text x="42" y="377" font-family="Arial, sans-serif" font-size="11" fill="#111111">Poll answered</text>
<line x1="200" y1="365" x2="200" y2="381" stroke="#b91c1c" stroke-width="2" stroke-dasharray="4,3" />
<text x="212" y="377" font-family="Arial, sans-serif" font-size="11" fill="#111111">Poll timed out</text>
<circle cx="370" cy="373" r="6" fill="#1e3a8a" stroke="#1e3a8a" />
<text x="382" y="377" font-family="Arial, sans-serif" font-size="11" fill="#111111">Event delivered</text>
<circle cx="530" cy="373" r="6" fill="#ffffff" stroke="#b91c1c" stroke-width="2" />
<text x="542" y="377" font-family="Arial, sans-serif" font-size="11" fill="#111111">Event lost (no buffer)</text>
<circle cx="700" cy="373" r="6" fill="#f59e0b" stroke="#92400e" stroke-width="2" />
<text x="712" y="377" font-family="Arial, sans-serif" font-size="11" fill="#111111">Buffered, then backfilled</text>
</svg>

| Attribute | Cyclic polling | Report by exception | Store and forward (added to RBE or polling) |
| --- | --- | --- | --- |
| Who initiates | Master | Outstation (unsolicited) or master (event poll) | Outstation or gateway delivers later |
| Traffic when nothing changes | Constant | Near zero, apart from keepalives and integrity polls | Near zero |
| Alarm latency | Up to one scan plus one poll | Typically one transmission time | Live: as RBE. After outage: delayed, but not lost |
| Detects communication loss | Immediately, through missing replies | Only with keepalives, heartbeats, or integrity polls | Same as the underlying method |
| Master workload | Scales with number of points and devices | Scales with the event rate | Adds backfill processing |
| Outstation complexity | Low | Medium (deadbands, event classes, buffers) | High (persistent buffers, time sync, acknowledgment) |
| Data loss during outage | Samples missed; the master sees a gap | Events missed unless buffered | Minimal if the buffer is large enough |
| Typical protocols | Modbus, DNP3 class polls, IEC 101 unbalanced | DNP3 unsolicited, IEC 104 spontaneous, MQTT, OPC UA | DNP3 event buffers, IEC 61850 buffered reports, Sparkplug B historical metrics |

---

### Polling

#### How Polling Works

The master holds a poll list of devices and the data requested from each. It sends a request to the first device, waits for the response or a timeout, and then moves to the next. When it reaches the end of the list, one *scan* is complete and the cycle repeats.

Polling suits shared media such as multidrop serial radio or RS-485. The master controls channel access, so devices cannot collide, and timing is predictable.

#### Polling Variants

| Variant | Description | Typical use |
| --- | --- | --- |
| Round-robin (cyclic) | Every device polled in a fixed order at the same rate | Small, homogeneous networks |
| Priority or scan-class polling | Critical devices or points are polled on a fast list, less critical ones on slower lists | Mixed networks where some sites matter more |
| Integrity poll | Request for all static data from a device | Startup, after communication restoration, and periodic verification |
| Exception (event) poll | Request only for buffered events or changed data (for example DNP3 class 1, 2, 3 reads) | RBE over a master-controlled channel |
| Demand (on-demand) poll | Operator or application triggers an immediate read | Faceplate open, diagnostics, after a command |
| Adaptive polling | Poll rate rises for active or alarming sites and falls for quiet ones | Metered or bandwidth-limited links |
| Report-by-poll with change flag | A tiny status read says whether anything changed, and a full read happens only if it did | Modbus-style devices without native events |

#### Polling Time Budget

For one device, the poll time is the airtime for the request and response plus overhead for radio key-up, turnaround, device processing, and queue delays:

$$T_{poll,i} = \frac{(B_{req} + B_{resp})\,b}{R} + t_{ovh}$$

where $B_{req}$ and $B_{resp}$ are the message sizes in bytes, $b$ is bits per character on the line (10 for 8N1 serial framing), $R$ is the line rate in bits per second, and $t_{ovh}$ is the total overhead in seconds.

The scan time over $N$ devices is:

$$T_{scan} = \sum_{i=1}^{N} T_{poll,i}$$

An event that occurs right after its device was polled waits almost a full scan before it is read, so the approximate alarm latency is:

$$L_{worst} \approx T_{scan} + T_{poll}, \qquad L_{avg} \approx \frac{T_{scan}}{2} + T_{poll}$$

**Example**

A master polls 40 RTUs over a 9600 bps shared radio channel. Each poll uses a 12-byte request and a 60-byte response, with 10 bits per character and 150 ms of overhead.

$$T_{poll} = \frac{(12 + 60) \times 10}{9600} + 0.150 = 0.075 + 0.150 = 0.225\ \text{s}$$



$$T_{scan} = 40 \times 0.225 = 9.0\ \text{s}$$

Now suppose 2 of the 40 RTUs are unresponsive. The master uses a 1.5 s timeout and 2 retries (3 attempts per failed poll), and each attempt is approximated as costing the full timeout:

$$T_{dead} = 3 \times 1.5 = 4.5\ \text{s per dead RTU}$$



$$T_{scan,degraded} = 38 \times 0.225 + 2 \times 4.5 = 8.55 + 9.0 = 17.55\ \text{s}$$

**Output**

```text
Healthy scan time              : 9.00 s
Average alarm latency          : 4.5 + 0.225 = 4.73 s
Worst-case alarm latency       : 9.0 + 0.225 = 9.23 s
Scan time with 2 dead RTUs     : 17.55 s  (nearly doubled)
```

A few failed devices can nearly double the scan time for every other site. Two mitigations are common: poll devices that fail repeatedly less often (a "suspended" or "offline" list retried at a slow interval), and reduce retries on radio links where retries mostly add load.

#### Scan-Class Scheduling

| Scan class | Typical period | Example content |
| --- | --- | --- |
| Fast | 1–5 s | Critical alarms, pump status at key stations |
| Medium | 10–30 s | Process values (levels, pressures, flows) |
| Slow | 60 s – 15 min | Totalizers, configuration, diagnostics, battery voltage |
| On demand | When requested | Detail screens, engineering reads |

[Inference] Choose periods from process dynamics and available bandwidth, not from habit. A tank that takes hours to fill does not need a 2 s poll.

#### Strengths and Weaknesses

| Strengths | Weaknesses |
| --- | --- |
| Simple to implement and debug | Bandwidth consumed regardless of change |
| Deterministic timing and no collisions on shared channels | Alarm latency tied to scan time |
| Every reply doubles as a link health check | Scan time grows with device count and failures |
| Works with protocols that have no event model | Samples between polls are invisible to the master |
| Low outstation complexity | Poor fit for metered or high-latency links |

#### Polling Modbus Devices Efficiently

Modbus has no events, time-stamps, or unsolicited messages. Practical techniques:

- **Group contiguous registers** into one read. Many devices allow up to 125 holding registers per request, and one block read is far cheaper than many small reads.
- **Dedicate an HMI/SCADA interface block** in the PLC, in contiguous addresses, so the master can fetch everything in a few requests.
- **Use a change counter**: the PLC increments a 16-bit register whenever any monitored value changes beyond its deadband. The master polls the one-register counter at a fast rate and performs the full read only when the counter changes, plus a slow integrity read.
- **Use a PLC event FIFO** exposed in registers, described in the Store and Forward section.

---

### Report by Exception

#### Concept

With RBE, the outstation evaluates its own inputs and generates an *event* only when a change is significant. The master receives an event instead of re-reading unchanged values. RBE has two delivery styles:

| Style | How events reach the master | Notes |
| --- | --- | --- |
| Exception polling | Master polls frequently for events only. A short "anything new?" request returns either nothing or the buffered events | Master keeps control of the channel; some polling overhead remains |
| Unsolicited reporting | Outstation transmits events on its own initiative | Lowest latency and lowest idle traffic, but needs collision handling on shared channels and master confirmation |

#### What Counts as an Exception

| Trigger | Description | Example |
| --- | --- | --- |
| Binary state change | A digital point changes state | Breaker opens, pump trips, door opens |
| Absolute deadband | Analog moves by at least a fixed amount from the last reported value | Temperature change of 0.5 °C |
| Percent-of-span deadband | Analog moves by a percentage of its engineering range | 0.5 percent of a 0–100 °C span |
| Rate-of-change | Value changes faster than a threshold | Pressure drop of more than 2 bar per minute |
| Threshold crossing | Value crosses a configured alarm limit | Level above high-high limit |
| Quality change | Point goes bad, comes back, or is forced | Transmitter fails, wire break |
| Periodic report | A report is forced after a maximum silent time | A 15-minute "still here" value |
| Counter threshold | Counter advances by a configured number of counts | Every 100 pulses |

The deadband test against the last *reported* value $x_{rep}$ is:

$$|x_{new} - x_{rep}| \ge DB$$

When the deadband is specified as a percentage $p$ of the instrument span, the absolute value is:

$$DB = \frac{p}{100}\left(EU_{max} - EU_{min}\right)$$

Between reports, the master's stored value differs from the true value by less than $DB$ (ignoring sampling and transmission delay). This bound is what makes deadband tuning a direct accuracy trade-off.

**Example**

A temperature transmitter spans 0–100 °C with a 0.5 percent deadband.

$$DB = \frac{0.5}{100} \times (100 - 0) = 0.5\ \text{°C}$$

| Sample | Value (°C) | Difference from last reported | Reported? |
| --- | --- | --- | --- |
| 1 | 20.0 | none (first value) | Yes, initial report |
| 2 | 20.2 | 0.2 | No |
| 3 | 20.4 | 0.4 | No |
| 4 | 20.6 | 0.6 | Yes |
| 5 | 20.5 | 0.1 | No |
| 6 | 20.0 | 0.6 | Yes |
| 7 | 19.9 | 0.1 | No |

**Output**

```text
Samples generated : 7
Events reported   : 3  (20.0, 20.6, 20.0)
Traffic reduction : 4 of 7 samples suppressed (57 percent)
```

#### Supplementary Timers

| Parameter | Purpose |
| --- | --- |
| Minimum report interval (hold-off) | Limits how often one point may report, which protects against chatter and noisy signals |
| Maximum silence (periodic report) | Forces a report if nothing has been sent for this long, which proves the point and device are alive |
| Debounce time (binary points) | A change must persist for this time before it counts, which filters contact bounce |
| Class hold-off and event count | The outstation waits a short time, or for a number of events, to bundle several events into one transmission |

#### Event Classes and Priorities

Protocols such as DNP3 let each point be assigned to an event *class* (Class 1, 2, or 3) that represents priority. A common allocation is Class 1 for alarms and trips, Class 2 for important analog changes, and Class 3 for low-priority data. Classes can be enabled independently for unsolicited reporting, and the master can poll one class more often than the others.

#### Why Integrity Polls Remain Necessary

RBE assumes every event arrives. In practice events can be lost through buffer overflow, link failure at the wrong moment, a restarted device, or a misconfigured point. Periodic and event-driven integrity polls provide *resynchronization*:

| Integrity poll trigger | Reason |
| --- | --- |
| Master startup | The master has no current values |
| Outstation restart (flagged by the protocol) | Outstation's buffers and state are reset |
| Communication restored | Events during the outage may have been lost |
| Event buffer overflow indication | Events were dropped |
| Periodic (for example every 1 to 24 hours, as policy dictates) | Catches silent discrepancies |

#### Traffic Comparison

**Example**

A network has 40 RTUs. Compare three schemes using these assumptions: a full data poll costs 72 bytes on the wire (12 request plus 60 response), a null event poll costs 24 bytes, an integrity poll costs 170 bytes, an event report costs 40 bytes, and each RTU generates 1 event per minute on average.

*Scheme A, cyclic polling every 10 s (full data each time):*

$$360 \times 72 = 25{,}920\ \text{B/h per RTU}$$

*Scheme B, exception polling every 10 s, plus an integrity poll every 15 minutes:*

$$360 \times 24 + 60 \times 40 + 4 \times 170 = 8{,}640 + 2{,}400 + 680 = 11{,}720\ \text{B/h per RTU}$$

*Scheme C, unsolicited reporting, an integrity poll every 15 minutes, and a keepalive every 5 minutes:*

$$60 \times 40 + 4 \times 170 + 12 \times 24 = 2{,}400 + 680 + 288 = 3{,}368\ \text{B/h per RTU}$$

**Output**

```text
Scheme A (cyclic polling)       : 1,036,800 B/h for 40 RTUs
Scheme B (exception polling)    :   468,800 B/h  (about 2.2x less than A)
Scheme C (unsolicited + checks) :   134,720 B/h  (about 7.7x less than A)
```

This model ignores link-layer framing, acknowledgments, retries, and repeater hops, so absolute numbers will differ. It shows how the traffic scales with each design.

#### Unsolicited Reporting on Shared Channels

When many outstations may transmit on their own, the channel behaves like a random-access system. In a simplified pure ALOHA model with offered load $G$ (average transmissions per frame time), the successful throughput is:

$$S = G\,e^{-2G}$$

This peaks at $G = 0.5$ with a maximum utilization of $\frac{1}{2e} \approx 0.184$. Slotted access reaches $S = G\,e^{-G}$ with a maximum of $\frac{1}{e} \approx 0.368$. Many radios use carrier sensing or scheduled access, so real behavior differs, but the lesson holds: unsolicited traffic on a shared channel needs headroom.

A major disturbance such as a power failure or storm can make many RTUs report at once (an *event avalanche*). Mitigations:

| Mitigation | Effect |
| --- | --- |
| Random back-off before retrying | Spreads out retransmissions |
| Class hold-off and event bundling | Fewer, larger messages |
| Limit unsolicited reporting to the highest-priority class | Lower classes are collected by polling |
| Per-point minimum report interval | Stops one noisy point from flooding |
| Hybrid mode: unsolicited enabled, with a slow master poll as backstop | Recovers from lost or collided messages |
| Event-rate limiting and "storm" suppression | Protects both channel and master |

#### Pitfalls of RBE

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Deadband too wide | Master sees coarse, delayed trends; slow drifts go unreported | Set deadband below the smallest meaningful change; add periodic reports |
| Deadband too narrow or noisy input | Event flood, buffer overflow | Filter the signal, widen the deadband, add a minimum interval |
| Silent failure | Master shows frozen values that look normal | Keepalives, heartbeat points, comm-loss quality, integrity polls |
| Chattering contacts | Thousands of events | Debounce and chatter suppression |
| Lost events | Master and outstation diverge | Confirmation, retransmission, buffering, integrity polls |
| Unsynchronized clocks | Events with wrong times | Time synchronization and a "need time" indication |

#### Deadband and Periodic Reporting in IEC 61131-3 Structured Text

This function block combines an absolute deadband, a minimum report interval, and a maximum silence time for one analog point. It runs in a PLC acting as an outstation or gateway.

```iecst
FUNCTION_BLOCK FB_AnalogException
VAR_INPUT
    PV          : REAL;     // current value in engineering units
    DB          : REAL;     // absolute deadband
    MinInterval : TIME;     // hold-off between change reports
    MaxSilence  : TIME;     // force a report after this much silence
END_VAR
VAR_OUTPUT
    Report      : BOOL;     // one-scan pulse: generate an event now
    ReportedPV  : REAL;     // value captured at the last report
END_VAR
VAR
    Started     : BOOL;
    Restart     : BOOL;
    Changed     : BOOL;
    Fire        : BOOL;
    HoldTmr     : TON;
    SilenceTmr  : TON;
END_VAR

// Timers restart one scan after each report
HoldTmr(IN := NOT Restart, PT := MinInterval);
SilenceTmr(IN := NOT Restart, PT := MaxSilence);
Restart := FALSE;
Report  := FALSE;

Changed := ABS(PV - ReportedPV) >= DB;

IF NOT Started THEN
    Fire := TRUE;               // initial report after start
    Started := TRUE;
ELSE
    Fire := (Changed AND HoldTmr.Q) OR SilenceTmr.Q;
END_IF;

IF Fire THEN
    Report     := TRUE;
    ReportedPV := PV;           // new reference for the deadband test
    Restart    := TRUE;
END_IF;
END_FUNCTION_BLOCK
```

The `Report` pulse feeds the event buffer described in the next section. If the hold-off is still running when a change occurs, the condition persists and the report is issued as soon as the hold-off expires, so a change is delayed rather than lost.

---

### Store and Forward

#### Two Meanings of the Term

| Meaning | Where it applies | Description |
| --- | --- | --- |
| Application-level store and forward | RTU, PLC, edge gateway, historian collector | Time-stamped data is saved locally while the master or server is unreachable, then delivered after the link returns |
| Network-level store and forward | Repeaters, message-switching radios, satellite messaging, packet switches | An intermediate node receives a complete message, holds it, and retransmits it when the next hop is available |

This reference focuses on the application level, which determines data completeness. The network level matters for design of multi-hop radio and satellite messaging links, where each hop adds delay.

#### What Gets Stored

| Data type | Stored as | Typical retention |
| --- | --- | --- |
| Events (state changes, alarms, Sequence of Events records) | Individual time-stamped records | Until confirmed by the master |
| Analog history (trend samples) | Periodic or deadband-filtered samples with time-stamps | Until confirmed by the historian |
| Totalizers and meter reads | Periodic snapshots (for example every 15 minutes) | Until confirmed, often with longer retention for billing |
| Command and operator action logs | Audit records | Per regulatory policy |
| Diagnostics | Link statistics, restart counts | Short-term |

#### Where the Buffer Lives

| Location | Advantages | Considerations |
| --- | --- | --- |
| Inside the RTU or PLC firmware | Closest to the source; protocol-integrated | Limited memory; vendor-specific capacity |
| PLC program memory (ring buffer in data blocks) | Fully controllable and portable across protocols | Needs program effort; memory and scan-time cost |
| Removable or flash storage (SD, SSD) | Large capacity, survives power loss | Flash wear; file system corruption risk on power loss |
| Edge gateway or industrial PC | Large capacity, supports MQTT, OPC UA, historian forwarding | Another device to maintain and secure |
| Broker or collector near the master | Smooths short outages | Does not protect against an outage between the site and the collector |

Events that must survive a power failure need non-volatile storage, such as retentive variables, battery-backed RAM, FRAM, or flash. Frequent writes to flash should be rate-managed to limit wear.

#### Buffer Sizing

The number of events to hold depends on event rate, longest expected outage, a safety margin, and burst allowance:

$$N_{buf} = \left\lceil (1 + m)\,\lambda\,T_{out} \right\rceil + N_{burst}$$

where $\lambda$ is the average event rate in events per second, $T_{out}$ is the longest outage to ride through in seconds, $m$ is the margin fraction, and $N_{burst}$ covers short event storms.

**Example**

A site averages 3 events per minute, must ride through a 72-hour outage, uses a 25 percent margin, and reserves 500 events for storms. Each stored event needs 16 bytes.

$$\lambda = \frac{3}{60} = 0.05\ \text{events/s}, \qquad T_{out} = 72 \times 3600 = 259{,}200\ \text{s}$$



$$\lambda\,T_{out} = 12{,}960$$



$$N_{buf} = \lceil 1.25 \times 12{,}960 \rceil + 500 = 16{,}200 + 500 = 16{,}700\ \text{events}$$



$$\text{Memory} = 16{,}700 \times 16 = 267{,}200\ \text{B} \approx 260.9\ \text{KiB}$$

**Output**

```text
Expected backlog       : 12,960 events
Buffer capacity needed : 16,700 events
Memory                 : 267,200 B (about 260.9 KiB)
```

#### Overflow Policies

A buffer is finite, so every design needs a defined behavior when it fills, and the master must be told that data was lost.

| Policy | Behavior | When to prefer |
| --- | --- | --- |
| Drop oldest (circular overwrite) | Newest data kept | Operational awareness matters most; the recent state is more valuable |
| Drop newest | Oldest data kept | Preserving the beginning of an incident sequence matters most |
| Priority-based drop | Low-priority classes are discarded first | Mixed alarm and trend data |
| Summarize or decimate | Older data is thinned (for example keep every Nth sample) | Trend data where resolution can degrade |
| Overflow flag | A latched indication reports that events were lost | Always; pair with any of the above |

When an overflow flag reaches the master, the master should trigger an integrity poll so its static state is correct even though some events are gone.

#### Time-Stamping and Synchronization

Buffered data is only meaningful if its time-stamps are right.

| Concept | Guidance |
| --- | --- |
| Source time-stamp | Assign the time at the instant of the event, in the outstation, not at transmission or receipt |
| Time base | Prefer UTC internally; convert for display |
| Synchronization sources | GPS, NTP over IP, protocol time-sync services, or IRIG-B for substations |
| Drift | Free-running RTU clocks drift; define a re-sync interval |
| Startup | After a power loss without a battery-backed clock, the time may be invalid. Flag events as "time not set" rather than send false times |
| Time quality flags | Mark events recorded with unsynchronized clocks |
| Resolution | Millisecond or better for Sequence of Events (SOE) records in electrical substations; coarser is acceptable for slow processes |

A sequence number on every event provides ordering and gap detection even when clocks are uncertain.

#### Ordering, Acknowledgment, and Duplicates

| Mechanism | Purpose |
| --- | --- |
| Sequence numbers | Detect gaps and order events irrespective of clock quality |
| Confirmation before deletion | The outstation deletes an event only after the master confirms receipt |
| Retransmission until confirmed | Guards against loss in transit |
| Duplicate detection at the master | If a confirmation is lost, the event is resent; the master discards copies by sequence number or by (point, time-stamp, value) key |
| Cumulative acknowledgment | Confirming "everything up to sequence N" reduces overhead |

The confirm-before-delete rule is what makes store and forward safe. An event that is sent but not yet confirmed must remain in the buffer.

#### Backfill and Catch-Up

When the link returns, the backlog competes with live data. Draining it too aggressively can saturate the channel and delay current alarms.

$$T_{catchup} = \frac{B}{R_{drain} - R_{live}}$$

where $B$ is the backlog in events, $R_{drain}$ is the event delivery capacity allocated to backfill (events per second), and $R_{live}$ is the ongoing live event rate. The expression is valid only while $R_{drain} > R_{live}$.

**Example**

The backlog is 12,960 events. Each event uses 24 bytes on the wire. A 9600 bps link has 60 percent of its capacity available for data:

$$R_{bytes} = \frac{9600 \times 0.6}{8} = 720\ \text{B/s}, \qquad R_{drain} = \frac{720}{24} = 30\ \text{events/s}$$



$$T_{catchup} = \frac{12{,}960}{30 - 0.05} \approx 432.7\ \text{s} \approx 7.2\ \text{min}$$

If 10 RTUs on the same shared channel are all backfilling at once, each gets about one tenth of the capacity:

$$T_{catchup,shared} \approx 10 \times 432.7 = 4{,}327\ \text{s} \approx 72\ \text{min}$$

**Output**

```text
Single site, dedicated share : about 7.2 minutes
10 sites sharing the channel : about 72 minutes
```

These are simplified figures, as protocol overhead, retries, and per-message limits will lengthen real catch-up times.

**Backfill priority scheme**

| Priority | Traffic |
| --- | --- |
| 1 (highest) | Live alarms and commands |
| 2 | Live exceptions and status |
| 3 | Integrity polls |
| 4 | Backfilled events and history, rate-limited and chunked |

#### Scheduled Batch Upload

Battery- or solar-powered sites can use store and forward deliberately, not only as a fallback. The cellular modem is powered down to save energy, data is logged locally, and the device connects on a schedule (for example hourly or daily) or on a critical alarm (*dial-on-alarm* or wake-on-event) to upload the batch. This trades real-time visibility for a lower energy budget and lower data costs.

#### Historian Integration

| Requirement | Reason |
| --- | --- |
| Accept data with past time-stamps (late-arriving or out-of-order data) | Backfilled values must land at their original times |
| Insert versus append behavior | Some historians reject writes older than the latest stored value unless configured to accept them |
| Duplicate handling | Resent events must not create duplicate trend points |
| Quality marking | Mark backfilled data (for example "historical" or "delayed") so users can distinguish it from live data |
| Compression settings | Exception reporting at the source reduces what is sent, while historian compression (for example swinging-door) reduces what is stored. They are separate mechanisms, and both can discard information |
| Gap fill and calculation recovery | Calculated tags and totals may need recomputation after backfill |

#### Event Ring Buffer in IEC 61131-3 Structured Text

The following function block implements a circular event buffer with sequence numbers, confirm-before-delete acknowledgment, and a drop-oldest overflow policy. Place the buffer in retentive memory if events must survive a power cycle.

```iecst
TYPE ST_Event :
STRUCT
    Seq         : UINT;     // wrapping sequence number assigned on store
    PointId     : UINT;
    Value       : REAL;
    Quality     : BYTE;
    TimeSec     : UDINT;    // source time, seconds since an agreed epoch
    TimeMs      : UINT;     // milliseconds within the second
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_EventBuffer
VAR_INPUT
    Push        : BOOL;         // request to store NewEvent
    NewEvent    : ST_Event;     // Seq field is assigned inside
    AckSeq      : UINT;         // highest sequence the master confirmed
END_VAR
VAR_OUTPUT
    Count       : UINT;         // unconfirmed events currently held
    Overflow    : BOOL;         // latched until reset by the application
    Dropped     : UDINT;        // total events overwritten
    WriteSeq    : UINT;         // last sequence number assigned
    OldestSeq   : UINT;         // sequence of oldest held event (if Count > 0)
END_VAR
VAR CONSTANT
    CAP         : UINT := 1000;
END_VAR
VAR
    Buf         : ARRAY[0..999] OF ST_Event;
    Head        : UINT;         // next write index
    Tail        : UINT;         // index of oldest held event
    PushTrig    : R_TRIG;
    Evt         : ST_Event;
END_VAR

PushTrig(CLK := Push);

IF PushTrig.Q THEN
    IF Count >= CAP THEN                    // buffer full: drop oldest
        Tail     := (Tail + 1) MOD CAP;
        Count    := Count - 1;
        Dropped  := Dropped + 1;
        Overflow := TRUE;                   // tell the master data was lost
    END_IF;

    WriteSeq := WriteSeq + 1;               // relies on 16-bit wrap behavior; verify on the target
    Evt      := NewEvent;
    Evt.Seq  := WriteSeq;
    Buf[Head] := Evt;
    Head     := (Head + 1) MOD CAP;
    Count    := Count + 1;
END_IF;

// Release events the master has confirmed (modular sequence comparison)
WHILE Count > 0 AND
      ((UINT_TO_DINT(AckSeq) - UINT_TO_DINT(Buf[Tail].Seq) + 65536) MOD 65536) < 32768 DO
    Tail  := (Tail + 1) MOD CAP;
    Count := Count - 1;
END_WHILE;

IF Count > 0 THEN
    OldestSeq := Buf[Tail].Seq;
END_IF;
END_FUNCTION_BLOCK
```

The WHILE loop is bounded by the buffer capacity, so it cannot run indefinitely, but on very small or time-critical scan cycles it is worth checking the worst-case scan impact. Behavior such as integer wrap and `MOD` handling may vary by controller platform.

#### Modbus Event FIFO Register Map

For a Modbus-only link, the PLC can expose the buffer in registers. The master reads a three-register header on every poll and reads the event window only when new events exist.

| Holding register | Name | Direction | Description |
| --- | --- | --- | --- |
| 100 | `EvtWriteSeq` | PLC to master | Sequence number of the newest event stored |
| 101 | `EvtOldestSeq` | PLC to master | Sequence number of the oldest event still held |
| 102 | `EvtAckSeq` | Master to PLC | Highest sequence the master has received and stored |
| 103–182 | Event window | PLC to master | Ten slots of 8 registers each: Seq, PointId, Value (2 registers), Quality, TimeSec (2 registers), TimeMs |

Master-side logic (pseudo code):

```text
loop every poll cycle:
    header = read(100..102)
    newest = header.EvtWriteSeq
    gap    = (newest - lastSeqSeen) mod 65536
    if gap > 0:
        if (lastSeqSeen + 1) is older than header.EvtOldestSeq:
            flag "events lost" and request an integrity poll
        read event window (regs 103..182)
        for each slot with Seq after lastSeqSeen, in order:
            store event with its source time-stamp
            lastSeqSeen = Seq
        write(102, lastSeqSeen)        // confirm so the PLC can free slots
```

The PLC presents the oldest unconfirmed events in the window, so the master drains the backlog ten events at a time. The sequence comparison uses modular arithmetic so 16-bit wrap-around is handled correctly.

#### Network-Level Store and Forward

| Setting | Behavior | Design impact |
| --- | --- | --- |
| Repeater store-and-forward radios | Receive the whole message, then retransmit on the next hop | Adds latency per hop; improves reach and reliability over marginal paths |
| Satellite messaging (L-band) | Terminals queue messages until a satellite is available | Delivery delays of seconds to minutes; suitable for alarms and periodic reports |
| Cellular modems with local queueing | Queue outgoing packets during signal loss | Limited memory; unsent data may be lost on reboot |
| Message brokers and gateways | Hold messages for disconnected consumers | Protects against short consumer outages, not site-to-broker outages |

---

### Protocol Implementations

| Protocol | Polling support | Report by exception | Store and forward |
| --- | --- | --- | --- |
| DNP3 (IEEE 1815) | Class 0 integrity polls, class 1/2/3 event polls, point-specific reads | Event classes, unsolicited responses, deadbands | Outstation event buffers hold time-stamped events until confirmed; overflow indication |
| IEC 60870-5-101 / 104 | Interrogation and cyclic requests; 101 unbalanced mode uses master polling | Spontaneous transmission (cause of transmission 3), time-tagged data | Device-dependent buffering; 104 relies on TCP and its own sequence-numbered acknowledgments |
| IEC 61850 | Reads and general interrogation | Report control blocks with triggers (data change, quality change, data update, period) | Buffered report control blocks hold events during association loss, with entry identifiers for resynchronization |
| Modbus RTU/TCP | Native (the only model) | None natively; use change counters or event FIFOs | None natively; build in the PLC |
| MQTT with Sparkplug B | Rebirth requests and commands as needed | Metrics published on change (NDATA and DDATA messages) | Edge-node buffering with historical flag on delayed metrics |
| OPC UA | Reads | Subscriptions and monitored items with deadband filters | Monitored item queues, republish service, and server or gateway-level buffering |

#### DNP3 Details

- **Static and event data**: *Class 0* is the static snapshot. *Classes 1, 2, and 3* hold events. A full integrity poll reads Class 0 plus all event classes, whereas an event poll reads only the event classes.
- **Unsolicited responses**: The master enables unsolicited reporting per class with enable and disable function codes. The outstation then transmits on its own, and the master must send an application-layer confirmation.
- **Confirm before delete**: The outstation retains events until it receives the confirmation, which is the basis of its store and forward behavior.
- **Internal Indications (IIN)**: Every response carries status bits. Relevant ones include class 1, 2, and 3 events available, *need time* (clock not synchronized), *device restart*, *device trouble*, and *event buffer overflow*. Verify the exact bit assignments against the protocol specification and the device profile.
- **Restart handling**: After a restart indication or a startup unsolicited message, the master performs an integrity poll, re-enables unsolicited reporting, and synchronizes the time.
- **Typical configuration parameters** (names vary by vendor): event poll interval, integrity poll interval, unsolicited hold-off time, maximum events per message, per-point event class, per-point deadband, event buffer sizes by object type, and confirmation timeout.

#### IEC 60870-5-104 Details

- **Spontaneous data**: Outstations send changes with cause of transmission *spontaneous*. A *general interrogation* command makes the outstation send all current values, which serves as the integrity poll.
- **Time-tagged information**: Types with CP56Time2a time-tags carry source time-stamps for events.
- **Flow control**: Parameters commonly called *k* and *w* limit the number of unacknowledged messages and how many are received before an acknowledgment. Timers *t1*, *t2*, and *t3* govern acknowledgment timeout, acknowledgment delay, and test-frame idle time. Typical defaults exist, but values should be set per the project profile.
- **Buffering**: The protocol does not dictate how long an outstation buffers events during a TCP connection loss, so that behavior must be confirmed with the device vendor.

#### IEC 61850 Reporting

IEC 61850 uses *report control blocks* (RCBs). An *unbuffered* RCB discards events while the client is disconnected. A *buffered* RCB queues events during the outage and, using an entry identifier, lets the reconnecting client resume from the last entry it received. Triggers include data change, quality change, data update, periodic integrity reports, and general interrogation.

#### MQTT and Sparkplug B Details

- **Birth and death**: An edge node publishes a *birth* message listing all its metrics and their current values (the equivalent of an integrity poll), then publishes *data* messages only for metrics that change (report by exception). An MQTT *last will* message announces an unexpected disconnect as a *death* message.
- **Sequence numbers**: Sparkplug messages carry sequence numbers so the host can detect missed messages and request a *rebirth*.
- **Store and forward**: When the primary host application is offline, an edge node can buffer metric changes and publish them after reconnecting with the *historical* flag set, so historians store them at their original times and live displays do not treat them as current values. Sparkplug specifies low-level MQTT QoS settings for its message types, so the application-level buffering at the edge, not broker queueing, is the main recovery mechanism. Verify the details against the Sparkplug specification version in use.
- **MQTT sessions**: Persistent sessions and QoS 1 or 2 can queue messages for subscribers and provide delivery assurance on other topics, but client libraries typically keep outgoing queues in memory only, so a device reboot during an outage can lose queued messages.

#### OPC UA Details

OPC UA *subscriptions* contain *monitored items* with a sampling interval, a queue size, a discard policy, and an optional *data change filter* with absolute or percent deadband. The server notifies the client only when the filtered value changes. Keep-alive messages prove the session is alive, and a republish service allows retrieval of recently sent notifications. The queue and retransmission buffers are sized for short interruptions, so long outages still require edge-level logging or a gateway with persistent storage.

---

### Combined Architecture

A robust remote-site design layers the techniques:

1. **RBE** carries routine changes and alarms with low latency and low traffic.
2. **Keepalives or null polls** prove the link is alive between events.
3. **Integrity polls** resynchronize at startup, after outages, and periodically.
4. **Local buffering** preserves events during outages.
5. **Rate-limited backfill** delivers the backlog without blocking live data.

```mermaid
flowchart TD
    A["Scan input points each cycle"] --> B{"Change exceeds deadband or state changed?"}
    B -- No --> C{"Maximum silence timer expired?"}
    C -- No --> A
    C -- Yes --> D["Generate periodic event"]
    B -- Yes --> E{"Minimum interval elapsed?"}
    E -- No --> A
    E -- Yes --> F["Generate event with source time-stamp and sequence number"]
    D --> G["Append to event buffer"]
    F --> G
    G --> H{"Buffer full?"}
    H -- Yes --> I["Apply overflow policy and set overflow flag"]
    H -- No --> J{"Link up and master reachable?"}
    I --> J
    J -- Yes --> K["Transmit oldest events by priority"]
    J -- No --> L["Retain events in buffer"]
    K --> M{"Confirmed by master?"}
    M -- Yes --> N["Remove confirmed events from buffer"]
    M -- No --> O["Retry with back-off and keep events"]
    L --> A
    N --> A
    O --> A
```

#### Outage and Recovery Sequence

```mermaid
sequenceDiagram
    participant M as Master
    participant O as Outstation
    Note over M,O: Link healthy
    O->>M: Unsolicited event, sequence 41
    M-->>O: Confirm up to sequence 41
    Note over O: Event 41 removed from buffer
    Note over M,O: Link outage begins
    O->>O: Store event 42 with source time
    O->>O: Store event 43 with source time
    O-xM: Transmission attempt, no confirmation
    M->>M: Mark points as communication lost
    Note over M,O: Link restored
    M->>O: Integrity poll
    O-->>M: Current static data
    M->>M: Clear comm-lost quality
    O->>M: Backfill events 42 and 43, marked historical
    M-->>O: Confirm up to sequence 43
    Note over O: Events 42 and 43 removed from buffer
    O->>M: Live event, sequence 44
    M-->>O: Confirm up to sequence 44
```

#### Choosing an Acquisition Strategy

| Condition | Recommended approach |
| --- | --- |
| Fast, reliable link (fiber, LAN), few devices | Cyclic polling or subscriptions; simplicity wins |
| Shared serial radio, many sites, low bandwidth | Exception polling, or unsolicited with hold-off, plus periodic integrity polls |
| Metered cellular or satellite | RBE with large deadbands, infrequent integrity polls, batching, and store and forward |
| Battery or solar site with limited power | Scheduled batch upload with local logging, plus dial-on-alarm |
| Protocol without events (Modbus) | Change counter or PLC event FIFO, with polling |
| Billing or custody-transfer data | Periodic time-stamped snapshots with guaranteed delivery and audit trail, not deadband-only reporting |
| Safety-related protection signals | Not a SCADA polling or RBE function; use dedicated protection channels and hardwired or certified safety systems |

---

### Master-Side Handling of Communication Loss

The master must treat missing data as a distinct condition, never as a value.

| Practice | Description |
| --- | --- |
| Comm-loss quality | When a device stops responding, mark all of its points with a *communication lost* or *stale* quality so displays show an unmistakable indication |
| Last value retention | Retain the last known value for context, but display it as invalid |
| Offline suspension | After a configured number of failed polls, move a device to a slow retry list so it does not slow the scan |
| Restoration procedure | On the first successful contact: integrity poll, time synchronization if requested, re-enable unsolicited reporting, retrieve buffered events |
| Alarm on comm loss | Raise an alarm for lost communication, with a delay to avoid nuisance alarms from brief dropouts |
| Alarm suppression | Suppress derived or dependent alarms from a device in comm-loss state, so the operator sees one cause instead of hundreds of symptoms |
| Command safety | Block or require confirmation for control commands to devices in comm-loss state |
| Reconciliation | After backfill, compare event-derived state with the integrity poll to verify consistency |

---

### Design Parameter Reference

| Parameter | Typical range or starting guidance | Effect |
| --- | --- | --- |
| Poll timeout (serial radio) | About 0.5–3 s, depending on hop count | Too short causes false failures; too long slows scans |
| Poll retries | 0–2 on radio; more tolerable on fast IP links | More retries raise load during problems |
| Integrity poll interval | Minutes to hours, plus event-driven triggers | Shorter intervals resynchronize faster but cost bandwidth |
| Event poll interval | 1–30 s | Sets alarm latency under exception polling |
| Analog deadband | Smaller than the smallest meaningful change, often fractions of a percent of span | Controls traffic versus fidelity |
| Binary debounce | 10 ms – several seconds, by signal type | Filters bounce and chatter |
| Minimum report interval | Seconds to minutes per point | Limits flooding |
| Maximum silence (periodic report) | Minutes to hours | Proves points are alive, limits stale appearance |
| Unsolicited hold-off | Fractions of a second to several seconds | Bundles events; adds a small delay |
| Buffer capacity | From the sizing formula, with margin and burst allowance | Determines survivable outage length |
| Backfill rate limit | A fraction of link capacity | Protects live data |
| Keepalive interval | 30 s – several minutes | Sets comm-loss detection time under RBE |

[Inference] These ranges are common starting points. Verify them against measured link behavior, protocol profiles, and process requirements.

---

### Troubleshooting Guide

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Master shows steady values with no alarm, yet the field has changed | Unsolicited reporting disabled after a restart; events lost; no keepalive or integrity poll | Check unsolicited enable state and restart flags; run a manual integrity poll; confirm a comm-loss timeout exists |
| Event flood and buffer overflow | Deadband too small, noisy sensor, chattering contact, unlimited reporting | Review event rates by point; add filtering, debounce, and minimum intervals |
| Overflow flag after an outage | Outage longer than buffer sizing, or event rate higher than assumed | Recompute sizing; increase capacity or reduce event verbosity |
| Duplicate events in the historian | Confirmation lost, so events were resent | Deduplicate by sequence number or (point, time, value) key |
| Events time-stamped at the epoch or in the future | Clock never set after power loss; wrong time zone or epoch | Check the need-time indication; verify the synchronization source and time base |
| Trend shows a flat line then a jump after reconnect | Backfill rejected or discarded by the historian, so only the live value appears | Enable late and out-of-order insertion; check the historical flag handling |
| Live data lags after reconnect | Unthrottled backfill saturates the link | Rate-limit backfill and prioritize live traffic |
| Backlog never drains | Drain capacity lower than the live event rate, or a share of channel too small | Compute $R_{drain} - R_{live}$; reduce event volume or increase bandwidth |
| Scan time much longer than calculated | Dead devices causing timeouts and retries, repeater hops | Suspend failing devices; reduce retries; recompute with hop delays |
| Radio collisions during disturbances | Many unsolicited reports at once | Add back-off, class hold-off, and priority limits; keep a polling backstop |
| Modbus master reads corrupted event window | Reading while the PLC updates it; window not atomic | Present the window from a snapshot copy; use the sequence number as a validity check |
| Alarm notifications arrive late despite RBE | Hold-off timers, bundling delays, or event polling interval too long | Review hold-off, minimum interval, and class assignments for critical points |
| Events missing after a controller power cycle | Buffer held in volatile memory | Use retentive or non-volatile storage |

---

### Best Practices

- Start from requirements: required alarm latency, acceptable data loss, link capacity, power budget, and cost per megabyte.
- Combine methods. Use RBE for routine traffic, integrity polls for resynchronization, and store and forward for outage tolerance.
- Always provide a way to detect a silent link: keepalives, heartbeat points, or a maximum silence timer.
- Assign time-stamps and sequence numbers at the source, and keep the outstation clock synchronized.
- Delete buffered events only after confirmation, and de-duplicate on the receiving side.
- Size buffers from event rate, outage duration, margin, and burst allowance, and signal overflow to the master.
- Put critical alarms in the highest-priority event class, and protect them from lower-priority backfill traffic.
- Rate-limit backfill and flag backfilled data as historical so operators do not mistake it for live data.
- Tune deadbands against process meaning, and revisit them after commissioning using real event statistics.
- Mark points as communication lost at the master, and block or confirm commands to unreachable devices.
- Keep safety functions in dedicated safety systems, and never rely on a best-effort polled or reported link for them.
- Test failure modes: pull the link, reboot the outstation, fill the buffer, and verify the system recovers with correct data.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Polling everything at the fastest rate | Saturated channels and long scans |
| Using RBE with no integrity poll | Silent divergence between master and field |
| Deadband applied to totalizers or billing data | Missing or inaccurate accumulated quantities |
| Treating receipt time as event time | Distorted sequences and incorrect incident analysis |
| Unlimited unsolicited reporting on a shared radio channel | Collisions and event avalanches |
| Buffer only in volatile memory | Events lost in the very power failure that caused them |
| No overflow indication | Operators unaware that data is missing |
| Unthrottled backfill | Live alarms delayed after every outage |
| Historian refusing late data | Permanent gaps despite successful buffering |
| Relying on a displayed last value without a quality flag | Operators act on stale data |
| Same deadband on every point | Some points flood the link and others hide meaningful changes |

---

### Commissioning Checklist

| Item | Verified |
| --- | --- |
| Poll lists, scan classes, timeouts, and retries configured and tested | ☐ |
| Scan time measured under normal and degraded (failed device) conditions | ☐ |
| Event classes assigned and unsolicited reporting enabled as designed | ☐ |
| Deadbands, minimum intervals, debounce, and maximum silence verified per point | ☐ |
| Integrity poll triggers tested (startup, restart, comm restore, overflow, periodic) | ☐ |
| Keepalive or heartbeat and comm-loss detection time verified | ☐ |
| Source time-stamps and clock synchronization verified, including after power loss | ☐ |
| Buffer capacity, retention, and overflow behavior tested with a forced outage | ☐ |
| Confirm-before-delete and duplicate handling verified | ☐ |
| Backfill rate limit and priority verified, with live alarms unaffected | ☐ |
| Historian accepts and correctly flags backfilled data | ☐ |
| Master quality flags, comm-loss alarms, and command blocking tested | ☐ |
| Event storm behavior and channel headroom tested | ☐ |
| Configuration, parameters, and recovery procedures documented | ☐ |

**Conclusion**

Polling, report by exception, and store and forward address three different questions: how the master learns current values, how the system avoids wasting bandwidth on unchanged data, and how it preserves a complete record when communication fails. Polling is simple and self-checking but spends bandwidth and delays alarms. Report by exception cuts traffic and latency through deadbands, event classes, and unsolicited messages, and it needs integrity polls and keepalives to remain trustworthy. Store and forward turns outages into delays rather than gaps through source time-stamps, sequence numbers, confirm-before-delete buffers, and controlled backfill. Combining the three, tuned to link capacity, power budget, and process needs, gives remote PLC and RTU systems both efficiency and resilience.

**Related Topics**

- DNP3 event classes, unsolicited reporting, and Internal Indications in detail
- IEC 60870-5-104 flow control, timers, and general interrogation
- IEC 61850 buffered and unbuffered report control blocks
- MQTT Sparkplug B birth, death, and historical metric handling
- OPC UA subscriptions, monitored items, and deadband filters
- Time synchronization for SCADA (GPS, NTP, PTP, IRIG-B) and Sequence of Events recording
- Historian architecture: late-arriving data, compression, and gap filling
- Communication media selection for remote sites and link budget analysis
- Alarm management and alarm flood suppression
- Edge gateways and data logging in PLCs and RTUs
- Redundant communication paths and failover testing
- SCADA cybersecurity for remote links (IEC 62443, NIST SP 800-82)
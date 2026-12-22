## Event and Alarm Logging

### Overview

Event and alarm logging is the systematic, time-stamped recording of everything that happens in an alarm system: alarm activations, acknowledgments, returns to normal, operator actions, configuration changes, and system diagnostics. The log is the **single source of truth** for later analysis. Every alarm KPI, flood analysis, incident investigation, audit, and regulatory record depends on the completeness and accuracy of the data captured at this stage.

- An **alarm** is an audible or visible indication to the operator of an abnormal condition requiring a timely response (ISA-18.2 / IEC 62682).
- An **event** is any recorded occurrence in the system, whether or not it requires operator response. All alarms generate events, but not all events are alarms. Events include operator actions (setpoint changes, mode changes, valve commands), equipment state changes, system diagnostics, and configuration changes.
- An **alarm log** (alarm history) records the alarm state transitions. An **event log** (sequence-of-events or SOE record, operator action log, audit trail) records the broader set of occurrences.

In a PLC-based system, logging is split across layers: the **controller** detects conditions and may time-stamp them at the source, the **HMI/SCADA alarm server** records state transitions and operator actions, and the **historian or database** provides long-term storage and query. The design goal is that no event is lost, every record has a trustworthy timestamp, and the records are protected from alteration. This reference covers the standards context, logging architecture, record content, time-stamping, controller-side buffering and SOE, store-and-forward, storage and retention, integrity and security, PLC implementation in Structured Text, query and analysis, testing, and pitfalls.

### Foundational Concepts

- **Alarm event**: a state transition of an alarm, such as activation, acknowledgment, return to normal, shelve, or suppression.
- **Operator action event**: a recorded action by an operator, such as acknowledging an alarm, changing a setpoint, or shelving an alarm.
- **System event**: a recorded diagnostic or status occurrence, such as a communication loss, controller restart, or I/O module fault.
- **Configuration change event**: a recorded change to alarm parameters (limit, deadband, delay, priority, class) or to logic, including who made the change and the old and new values.
- **Sequence of events (SOE)**: high-resolution, time-ordered recording of discrete state changes, normally time-stamped at the I/O module or controller so that ordering is reliable at millisecond or sub-millisecond resolution.
- **Time stamp**: the date and time associated with an event. Its **source** (where it was generated), **resolution**, and **time base** (UTC or local) affect its usefulness.
- **Time synchronization**: keeping clocks in all devices aligned, typically with NTP, PTP (IEEE 1588), or IRIG-B, depending on the required accuracy.
- **Store-and-forward**: buffering of events locally in a device when the upstream connection is lost, then transmitting them when the connection returns.
- **Event buffer**: a fixed-size memory area (often a ring buffer) holding recent events in the controller.
- **Audit trail**: a secure, computer-generated, time-stamped record of who did what and when, which permits reconstruction of the sequence of actions.
- **Historian**: a time-series database optimized for storing process values and events over long periods.
- **Retention**: how long records are kept before deletion or archiving.
- **Non-repudiation**: the property that a recorded action can be reliably attributed to the individual who performed it.

### Standards and Guidelines

| Document | Relevance |
| --- | --- |
| ANSI/ISA-18.2 (2009, revised 2016) | Requires recording of alarm state changes and operator actions, and monitoring and assessment based on the records |
| IEC 62682 | International counterpart to ISA-18.2 |
| ISA-TR18.2.5 | Alarm system monitoring, assessment, and auditing, including the data needed for metrics |
| EEMUA 191 | Guidance on alarm system performance data and its use |
| IEC 62443 series | Industrial automation and control systems security, including logging, audit, and event-record requirements |
| 21 CFR Part 11 and EU GMP Annex 11 | Electronic records and audit trail expectations in regulated pharmaceutical and related industries |
| IEC 61850-related practice and IEEE C37.111 (COMTRADE) | Conventions for time-stamped event and disturbance records in power systems |
| IEEE 1588 (PTP) and RFC 5905 (NTPv4) | Time synchronization protocols |
| IEC 61511 / IEC 61508 | Functional safety, relevant to records of safety function demands, bypasses, and proof tests |

**Note:** Applicable regulations and retention periods depend on industry and jurisdiction. Confirm requirements with your compliance function and the site alarm philosophy.

### Purposes of Logging

- **Operator support**: current and recent alarm and event lists let the operator reconstruct what happened.
- **Performance monitoring**: KPIs such as alarm rate, floods, chattering, stale alarms, and acknowledgment time are computed from the log.
- **Incident investigation**: the time-ordered record is essential to determine the initiating event and the sequence of consequences.
- **Compliance and audit**: records demonstrate adherence to procedures, shelving controls, and change management.
- **Maintenance and reliability**: repeated events point to failing instruments, valves, or equipment.
- **Training**: past events can be replayed to train operators.
- **Continuous improvement**: rationalization and tuning decisions are based on logged evidence.

### What to Log

#### Alarm State Events

| Event type | Description |
| --- | --- |
| Activation | Alarm condition becomes true and the alarm is annunciated |
| Acknowledgment | Operator acknowledges the alarm |
| Return to normal | Condition clears |
| Return-to-normal acknowledgment | Operator acknowledges the return, where the sequence requires it |
| Re-alarm / repeat annunciation | Alarm re-annunciated after remaining active |
| Shelve and unshelve | Operator shelving, expiry, and manual unshelving, with reason and duration |
| Suppressed by design (start and end) | Automatic suppression entry and exit, with the rule that applied |
| Out of service and return to service | Maintenance-initiated state change, with permit reference |
| Reset | Manual reset of a latched alarm |

#### Operator Actions

- Logins and logouts, including failed attempts.
- Setpoint, output, and mode changes.
- Valve and motor commands.
- Alarm acknowledgments, silences, and bulk acknowledgments.
- Alarm shelving and manual overrides.
- Changes to the displayed alarm filter.

#### Configuration and Engineering Changes

- Changes to alarm limit, deadband, on-delay, off-delay, priority, class, and enablement, with **old value, new value, user, and time**.
- Program downloads, mode changes (run/program), and forced I/O.
- Changes to user roles and permissions.
- Changes to the logging configuration itself.

#### System and Diagnostic Events

- Controller start, stop, restart, and failover.
- Communication loss and recovery between controllers, servers, and clients.
- I/O module and network faults.
- Time synchronization status and clock jumps.
- Logging subsystem faults, including buffer overflow and dropped events.
- Security events, such as rejected commands or access violations.

#### Safety-Related Records

- Demands on safety instrumented functions and trips.
- Bypasses and overrides, with authorization references.
- Proof-test results and diagnostic faults.

Records for safety functions are normally governed by the site's functional safety procedures, in addition to ordinary alarm logging.

### Record Content

A well-designed event record carries enough context to be useful without cross-referencing other sources.

| Field | Purpose |
| --- | --- |
| Event identifier | Unique, monotonically increasing sequence number for detecting gaps |
| Timestamp | Date and time, preferably in UTC with a documented resolution |
| Timestamp source | Indicates whether stamped at I/O, controller, or server, and quality of synchronization |
| Tag and description | Identifies the alarm or object |
| Event type | Activation, acknowledgment, return to normal, and so on |
| Alarm state after event | State model value |
| Priority and class | For reporting and filtering |
| Process value and limit | Context for tuning and investigation |
| Area, console, or operator position | Per-operator analysis |
| User identifier | Attribution of actions |
| Workstation or node | Where the action was performed |
| Reason or comment | Shelving reason, change justification, permit reference |
| Old and new value | For configuration or setpoint changes |
| Quality flag | Good, substituted, or bad data |

The sequence number is especially valuable. A gap in the sequence reveals lost events that would otherwise go unnoticed.

### Logging Architecture

```mermaid
flowchart LR
    A["Field signals"] --> B["I/O module with optional SOE time stamping"]
    B --> C["PLC: alarm logic and event buffer"]
    C --> D["Alarm and event server (HMI/SCADA)"]
    D --> E["Historian / alarm database"]
    E --> F["Reporting and analytics"]
    C -. "store and forward buffer" .-> D
    D -. "local cache" .-> E
    G["Operator stations"] --> D
    G --> H["Operator action and audit events"]
    H --> D
    I["Engineering workstation"] --> J["Configuration change events"]
    J --> D
    K["Time source (NTP / PTP / GPS)"] --> B
    K --> C
    K --> D
    K --> E
```

#### Where Alarms Are Detected and Stamped

There are two common patterns.

| Pattern | Description | Advantages | Considerations |
| --- | --- | --- | --- |
| Server-side detection | The HMI/SCADA server polls or subscribes to tags and detects alarms itself | Simple, vendor-supported, single configuration point | Time stamps reflect polling or update time rather than the true event time. A communication loss can lose events |
| Controller-side detection with time-stamped events | The PLC evaluates the alarm and pushes time-stamped events to the server | Accurate timing, events survive server outages via buffering | Needs a defined interface, buffer management, and consistent configuration |

For high-integrity and fast-sequence applications, controller-side detection with I/O-level SOE time-stamping is preferred. For slower process alarms, server-side detection with adequate subscription rates is often sufficient.

### Time-Stamping

#### Time Stamp Sources and Resolution

| Source | Typical resolution | Notes |
| --- | --- | --- |
| Server polling time | Polling period (hundreds of ms to seconds) | Event time is the time the server noticed it |
| Controller scan time | One scan period (typically 1 ms to 100 ms or more) | Events in the same scan cannot be ordered |
| Controller event timestamp feature | Controller clock resolution | Depends on platform capability |
| I/O module SOE | Around 1 ms or better, depending on module | Used for trip analysis |

The expected ordering uncertainty is bounded by the resolution. For a scan time $T_{scan}$, two events within the same scan have undefined relative order, and the timing error of a scan-stamped event is up to:

$$\epsilon_{scan} \leq T_{scan}$$

For events stamped at different devices, the uncertainty also includes the clock offset between devices:

$$\epsilon_{total} \approx \epsilon_{res} + |\Delta t_{clock}|$$

where $\epsilon_{res}$ is the resolution error and $\Delta t_{clock}$ is the clock offset. Meaningful ordering of events from different devices requires that the clock offset be smaller than the shortest interval between events you need to resolve.

**Example:** A trip sequence has events as close as 20 ms apart. If controller clocks are synchronized only to within 100 ms, the order of events from different controllers cannot be trusted. PTP or hardware-assisted synchronization, which can achieve much tighter offsets, would be required, along with I/O-level time-stamping [Inference, accuracy depends on network and hardware].

#### Time Synchronization

| Protocol | Typical use | Considerations |
| --- | --- | --- |
| NTP | General IT/OT time distribution | Commonly milliseconds to tens of milliseconds on a well-designed LAN, less on poor networks [Inference] |
| SNTP | Simplified NTP on devices | Lower accuracy than full NTP |
| PTP (IEEE 1588) | Tight synchronization across controllers and I/O | Needs network support (often hardware time-stamping switches) |
| IRIG-B | Dedicated time code distribution | Common in power and large facilities |
| GPS or GNSS receiver | Primary time reference | Needs antenna and a secure time architecture |

Design rules:

- Use a **single authoritative time source hierarchy** for the whole control system.
- Record the **time base** (UTC recommended) and avoid daylight-saving ambiguity by storing UTC and converting only for display.
- Log **time synchronization status** and any **clock jump**, because a step change in time disrupts ordering and duration calculations.
- Prevent unauthorized changes to device clocks, since altering the clock can falsify records.
- Document the expected accuracy of each stamping source in the alarm philosophy.

#### Duration Calculation

Alarm duration is calculated from time stamps:

$$d = t_{RTN} - t_{act}$$

Where both stamps come from the same device and clock, the duration is reliable. If the activation and return-to-normal are stamped by different devices, the clock offset adds directly to the error in $d$.

### Event Buffering and Store-and-Forward

Communication between the PLC and the server can fail. Without buffering, events during the outage are lost.

#### Buffer Sizing

A ring buffer must hold all events generated during the longest tolerated outage. For an expected peak event rate $R_{ev}$ (events per second) and outage duration $T_{out}$:

$$N_{buf} \geq R_{ev} \cdot T_{out} \cdot S$$

where $S$ is a safety factor (for example 1.5 to 2).

**Example:** In a flood, a controller produces up to 5 events per second for short periods, and the design tolerates a 10-minute outage ($T_{out} = 600$ s) with a safety factor of 2:

$$N_{buf} \geq 5 \times 600 \times 2 = 6000\ \text{events}$$

If each event record takes 40 bytes, the memory required is:

$$M = 6000 \times 40 = 240{,}000\ \text{bytes} \approx 234\ \text{KB}$$

Controller memory is limited and often retentive memory is scarcer, so the sizing must be checked against the platform.

#### Overflow Policy

When the buffer is full, choose and document an overflow policy:

| Policy | Behavior | Consideration |
| --- | --- | --- |
| Overwrite oldest | New events replace the oldest unsent events | Keeps the most recent data, loses the earliest |
| Reject newest | New events are dropped when full | Preserves the earliest events, which often contain the initiating cause |
| Summarize | Collapse repeating events into a counter | Retains information about volume |

For incident investigation, the **earliest** events are usually the most valuable, so a hybrid approach is common: protect a reserved portion for the first events after a trip and flag any loss with an explicit **overflow event**. In every case, the system must log that events were lost, and the count of lost events.

#### Store-and-Forward Sequence

```mermaid
sequenceDiagram
    participant PLC as PLC event buffer
    participant SRV as Alarm server
    participant DB as Historian
    PLC->>SRV: Event seq 1001 (connected)
    SRV->>DB: Store 1001
    Note over PLC,SRV: Communication lost
    PLC->>PLC: Buffer events 1002 to 1040
    Note over PLC,SRV: Communication restored
    SRV->>PLC: Request events after seq 1001
    PLC->>SRV: Send 1002 to 1040 with original timestamps
    SRV->>DB: Store with original timestamps
    SRV->>PLC: Acknowledge up to seq 1040
    PLC->>PLC: Free acknowledged buffer entries
```

Key behaviors:

- Events are sent with their **original time stamps**, not the time of delivery.
- The server confirms receipt, and only then does the controller free the buffer entries.
- Sequence numbers let the server detect gaps and duplicates and request retransmission.
- On reconnection, the server must handle out-of-order arrival and insert events at the correct time position.

### Storage and Retention

#### Storage Tiers

| Tier | Content | Typical use |
| --- | --- | --- |
| Controller buffer | Recent events, volatile or retentive | Short-term protection against communication loss |
| Server local store | Recent days to months, in a database or log files | Operator alarm history, short-term queries |
| Historian or enterprise database | Long-term records | KPI calculation, trending, audit |
| Archive | Compressed or offline records | Regulatory retention, investigations |

#### Retention Considerations

- Retention periods are set by site policy, industry regulation, and legal requirements. Examples range from months for routine alarm history to years or decades for regulated records or incident-related data. Confirm with your compliance function.
- Preserve records related to an **incident or investigation** beyond the normal retention period (legal hold).
- Define archiving, restoration, and periodic verification of archived data.
- Keep the **master alarm database** versions so that old records can be interpreted against the configuration that was in effect at that time.

#### Storage Estimation

For an average of $R_{day}$ events per day and $S_{rec}$ bytes per record, the storage after $D$ days is:

$$M_{total} = R_{day} \cdot S_{rec} \cdot D$$

**Example:** 20,000 events per day, 200 bytes per record in the database (including indexes and overhead), 5 years of retention (about 1,825 days):

$$M_{total} = 20{,}000 \times 200 \times 1825 = 7.3 \times 10^{9}\ \text{bytes} \approx 7.3\ \text{GB}$$

This is modest for a modern database, but peak periods, replicated storage, and backups multiply the requirement. The actual record size depends on the database and the fields stored.

### Integrity, Security, and Audit Trail

#### Integrity Requirements

- **Completeness**: no events silently lost. Use sequence numbers and gap detection.
- **Accuracy**: time stamps are traceable to a synchronized source.
- **Immutability**: records cannot be edited or deleted by ordinary users. Corrections are made by adding new records that reference the old ones.
- **Attribution**: each operator action is tied to an authenticated individual. Shared or generic accounts defeat attribution.
- **Availability**: logging continues during failures, with buffering and redundancy.
- **Confidentiality**: access to logs is controlled, as they may contain sensitive process information.

#### Security Measures

- Role-based access control to read, export, and administer logs.
- Write-once or append-only storage, or database permissions that prevent updates and deletes.
- Cryptographic hashing or chaining of records to detect tampering. A simple chain computes each record's hash from its own content plus the previous record's hash:

$$h_n = H(r_n \parallel h_{n-1})$$

where $r_n$ is the $n$-th record, $h_{n-1}$ is the previous hash, and $H$ is a cryptographic hash function. Altering any earlier record changes all subsequent hashes, which exposes the modification.

- Protect the time source, and monitor for clock changes.
- Forward logs to a **central log or security monitoring system** (for example via syslog) so that a compromised device cannot erase its own history.
- Include logging in the site's cybersecurity assessment under IEC 62443 practice.
- Log the administration of the logging system itself (configuration changes, deletions, exports).

#### Regulated Environments

Where 21 CFR Part 11 or EU GMP Annex 11 applies, the audit trail is expected to be secure, computer-generated, time-stamped, and to record the old and new values and the reason for change, without obscuring the previous record. Alarm configuration changes and certain operator actions are often in scope. Validation of the logging function (qualification and testing) is typically required [Inference, depends on the regulated product and the site's validation plan].

### Alarm State Logging Model

Every alarm state transition should generate a log record. The model below shows the transitions and the event type written at each.

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> UnackAlarm : log ACTIVATION
    UnackAlarm --> AckAlarm : log ACKNOWLEDGE
    UnackAlarm --> RTNUnack : log RETURN_TO_NORMAL
    AckAlarm --> Normal : log RETURN_TO_NORMAL
    RTNUnack --> Normal : log RTN_ACKNOWLEDGE
    RTNUnack --> UnackAlarm : log RE_ACTIVATION
    Normal --> Shelved : log SHELVE with reason and duration
    Shelved --> Normal : log UNSHELVE
    Normal --> SuppressedByDesign : log SUPPRESS_START with rule id
    SuppressedByDesign --> Normal : log SUPPRESS_END
    Normal --> OutOfService : log OOS_START with permit
    OutOfService --> Normal : log OOS_END
```

#### Event Time Line Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" aria-label="Alarm event log time line (svg_diagram)">
<title>Alarm Event Log Time Line (svg_diagram)</title>
<rect width="720" height="300" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Alarm Event Log Time Line (svg_diagram)</text>
<line x1="50" y1="150" x2="680" y2="150" stroke="#333333" stroke-width="2" />
<text x="680" y="170" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">Time (UTC)</text>
<circle cx="110" cy="150" r="8" fill="#d9534f" />
<text x="110" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">ACTIVATION</text>
<text x="110" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">seq 1001</text>
<text x="110" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">10:15:02.341</text>
<circle cx="240" cy="150" r="8" fill="#f0ad4e" />
<text x="240" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">ACKNOWLEDGE</text>
<text x="240" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">seq 1002</text>
<text x="240" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">10:15:09.870</text>
<text x="240" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">user: op_ana</text>
<circle cx="390" cy="150" r="8" fill="#9ecae1" />
<text x="390" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">SETPOINT CHANGE</text>
<text x="390" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">seq 1003</text>
<text x="390" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">10:16:30.115</text>
<text x="390" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">old 60.0, new 55.0</text>
<circle cx="540" cy="150" r="8" fill="#6aa84f" />
<text x="540" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">RETURN TO NORMAL</text>
<text x="540" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">seq 1004</text>
<text x="540" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">10:21:44.602</text>
<rect x="110" y="235" width="430" height="14" fill="#f4cccc" />
<text x="325" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7f0000">Alarm duration</text>
<text x="360" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Sequence numbers are contiguous, so no events were lost</text>
</svg>

### Log Record Formats and Interfaces

#### Example Record (CSV-Style)

```text
seq,utc_time,source,tag,event,state,priority,class,value,limit,user,node,comment
1001,2026-11-17T10:15:02.341Z,PLC1,LAH-101,ACTIVATION,UnackAlarm,High,Environmental,86.2,85.0,,,
1002,2026-11-17T10:15:09.870Z,HMI1,LAH-101,ACKNOWLEDGE,AckAlarm,High,Environmental,86.9,85.0,op_ana,OPS-03,
1003,2026-11-17T10:16:30.115Z,HMI1,TIC-205.SP,SETPOINT_CHANGE,,,,55.0,,op_ana,OPS-03,old=60.0
1004,2026-11-17T10:21:44.602Z,PLC1,LAH-101,RETURN_TO_NORMAL,Normal,High,Environmental,82.4,85.0,,,
```

#### Common Interfaces

| Interface | Use | Considerations |
| --- | --- | --- |
| OPC UA Alarms and Conditions | Standardized alarm and event model with condition states, severity, and event history | Server and client support varies. Confirm profile support on your platforms |
| OPC UA Historical Access | Retrieval of historical values and events | Depends on server implementation |
| Vendor alarm and event services | Native FactoryTalk, WinCC, or similar logging | Tight integration, proprietary storage |
| Syslog | Forwarding of security and system events to central log management | Limited structure, commonly used for IT/OT security monitoring |
| SQL database | Direct write of event records for reporting | Requires care for performance and failure handling |
| MQTT / message queue | Streaming events to enterprise systems | Needs delivery guarantees and buffering design |
| File export (CSV, XML) | Ad hoc analysis and archive | Must be controlled for integrity |

### PLC Implementation

The following IEC 61131-3 Structured Text examples are vendor-neutral patterns. Syntax details vary between platforms, so adapt to your environment.

#### Data Types

```st
TYPE E_EventType :
(
    None          := 0,
    Activation    := 1,
    Acknowledge   := 2,
    ReturnNormal  := 3,
    RtnAck        := 4,
    Shelve        := 5,
    Unshelve      := 6,
    SuppressStart := 7,
    SuppressEnd   := 8,
    OosStart      := 9,
    OosEnd        := 10,
    ConfigChange  := 11,
    SystemEvent   := 12,
    Overflow      := 13
) INT;
END_TYPE

TYPE ST_EventRecord :
STRUCT
    Seq        : UDINT;        // monotonically increasing sequence number
    TimeUtcMs  : ULINT;        // UTC time in milliseconds since an epoch (source is platform specific)
    TagId      : UINT;         // index into the alarm configuration table
    EventType  : E_EventType;
    State      : INT;          // alarm state after the event
    Priority   : INT;
    Value      : REAL;         // process value at the event
    Aux        : DINT;         // extra data such as reason code, or lost-event count
    UserId     : UINT;         // user identifier, 0 if not applicable
END_STRUCT
END_TYPE
```

The `ULINT` time type and the means of obtaining a UTC time differ between platforms. Replace them with the platform's system-time function, or with a controller timestamp feature.

#### Event Ring Buffer with Overflow Handling

This block stores events from multiple producers in a ring buffer, assigns sequence numbers, records an explicit overflow event when events are lost, and supports acknowledged read-out by the server. It uses a **reject-newest with overflow marker** policy, which preserves the earliest events.

```st
FUNCTION_BLOCK FB_EventBuffer
VAR_INPUT
    Push        : BOOL;                  // request to store NewEvent (edge-detected inside)
    NewEvent    : ST_EventRecord;        // record without sequence number
    AckUpToSeq  : UDINT;                 // server confirms receipt up to this sequence number
    NowUtcMs    : ULINT;                 // current UTC time in ms, from system time
END_VAR
VAR_OUTPUT
    Head        : ST_EventRecord;        // oldest unsent record, for the transfer interface
    HasData     : BOOL;
    Used        : INT;
    LostCount   : UDINT;                 // total events lost since start
    BufferFull  : BOOL;
END_VAR
VAR CONSTANT
    CAP : INT := 256;
END_VAR
VAR
    buf         : ARRAY[0..255] OF ST_EventRecord;
    rd          : INT;                   // index of oldest record
    cnt         : INT;                   // number of stored records
    nextSeq     : UDINT := 1;
    rtPush      : R_TRIG;
    pendingLost : UDINT;                 // events lost since the last overflow marker
    idx         : INT;
    rec         : ST_EventRecord;
END_VAR

rtPush(CLK := Push);

// 1. Free records that the server has confirmed
WHILE cnt > 0 AND buf[rd].Seq <> 0 AND buf[rd].Seq <= AckUpToSeq DO
    rd  := (rd + 1) MOD CAP;
    cnt := cnt - 1;
END_WHILE;

// 2. If events were lost earlier, write an overflow marker as soon as space allows
IF pendingLost > 0 AND cnt < CAP THEN
    rec            := NewEvent;
    rec.Seq        := nextSeq;
    rec.TimeUtcMs  := NowUtcMs;
    rec.TagId      := 0;
    rec.EventType  := E_EventType.Overflow;
    rec.Aux        := UDINT_TO_DINT(pendingLost);
    idx            := (rd + cnt) MOD CAP;
    buf[idx]       := rec;
    cnt            := cnt + 1;
    nextSeq        := nextSeq + 1;
    pendingLost    := 0;
END_IF;

// 3. Store a new event, or count it as lost if the buffer is full
IF rtPush.Q THEN
    IF cnt < CAP THEN
        rec            := NewEvent;
        rec.Seq        := nextSeq;
        IF rec.TimeUtcMs = 0 THEN
            rec.TimeUtcMs := NowUtcMs;   // stamp now if the producer did not supply a source time
        END_IF;
        idx            := (rd + cnt) MOD CAP;
        buf[idx]       := rec;
        cnt            := cnt + 1;
        nextSeq        := nextSeq + 1;
    ELSE
        pendingLost := pendingLost + 1;
        LostCount   := LostCount + 1;
    END_IF;
END_IF;

// 4. Outputs
Used       := cnt;
BufferFull := (cnt >= CAP);
HasData    := (cnt > 0);
IF cnt > 0 THEN
    Head := buf[rd];
END_IF;
```

Implementation notes:

- A single `Push` Boolean captures one event per scan per instance. To handle several events in the same scan, either instantiate several buffers and merge them, or extend the interface to accept an array of events per scan. Otherwise events are silently dropped.
- Sequence numbers are assigned only inside the buffer, so they are contiguous and gaps indicate genuine loss. The overflow marker also consumes a sequence number so the loss is visible in the sequence.
- Memory use is `CAP` times the record size. Size `CAP` using the buffer-sizing formula above.
- Retentive memory determines whether buffered events survive a controller restart. If the site requires it, use retentive storage, and verify the platform's limits and the write wear on any non-volatile memory.
- Behavior of `WHILE` loops, struct assignment, and large arrays in task scan time differs between platforms. Verify scan time impact on the target controller.
- The block frees records only when acknowledged by sequence number. Once released, a record cannot be re-sent. Reconnection logic should therefore request retransmission only for sequences still buffered.

#### Alarm Transition Detector and Event Generator

This block watches one alarm's state, and produces a record for each transition.

```st
FUNCTION_BLOCK FB_AlarmEventGen
VAR_INPUT
    TagId       : UINT;
    State       : INT;                   // current alarm state (0 Normal, 1 Unack, 2 Ack, 3 RTNUnack)
    Shelved     : BOOL;
    Suppressed  : BOOL;
    OutOfService: BOOL;
    PV          : REAL;
    Priority    : INT;
    UserId      : UINT;                  // user who performed the last action, if any
END_VAR
VAR_OUTPUT
    EvtPulse    : BOOL;                  // one-scan pulse when EvtRecord is valid
    EvtRecord   : ST_EventRecord;
END_VAR
VAR
    prevState   : INT;
    prevShelved : BOOL;
    prevSupp    : BOOL;
    prevOos     : BOOL;
    first       : BOOL := TRUE;
END_VAR

EvtPulse := FALSE;

IF first THEN
    // Initialize without generating spurious events at start
    prevState := State; prevShelved := Shelved; prevSupp := Suppressed; prevOos := OutOfService;
    first := FALSE;
ELSE
    EvtRecord.TagId    := TagId;
    EvtRecord.State    := State;
    EvtRecord.Priority := Priority;
    EvtRecord.Value    := PV;
    EvtRecord.UserId   := 0;
    EvtRecord.TimeUtcMs:= 0;     // 0 asks the buffer to stamp the event

    IF State <> prevState THEN
        CASE State OF
            1: EvtRecord.EventType := E_EventType.Activation;
            2: EvtRecord.EventType := E_EventType.Acknowledge;
               EvtRecord.UserId    := UserId;
            3: EvtRecord.EventType := E_EventType.ReturnNormal;
            0: IF prevState = 3 THEN
                   EvtRecord.EventType := E_EventType.RtnAck;
                   EvtRecord.UserId    := UserId;
               ELSE
                   EvtRecord.EventType := E_EventType.ReturnNormal;
               END_IF;
        END_CASE;
        EvtPulse := TRUE;
    ELSIF Shelved <> prevShelved THEN
        IF Shelved THEN EvtRecord.EventType := E_EventType.Shelve;
                        EvtRecord.UserId    := UserId;
        ELSE            EvtRecord.EventType := E_EventType.Unshelve;
        END_IF;
        EvtPulse := TRUE;
    ELSIF Suppressed <> prevSupp THEN
        IF Suppressed THEN EvtRecord.EventType := E_EventType.SuppressStart;
        ELSE               EvtRecord.EventType := E_EventType.SuppressEnd;
        END_IF;
        EvtPulse := TRUE;
    ELSIF OutOfService <> prevOos THEN
        IF OutOfService THEN EvtRecord.EventType := E_EventType.OosStart;
        ELSE                 EvtRecord.EventType := E_EventType.OosEnd;
        END_IF;
        EvtPulse := TRUE;
    END_IF;

    prevState := State; prevShelved := Shelved; prevSupp := Suppressed; prevOos := OutOfService;
END_IF;
```

Limitations of this simplified version:

- If more than one kind of transition occurs in the same scan, only the first is recorded and the others are lost. A production design should generate up to one event for each transition type per scan, queued into the buffer.
- Whether the state at start-up generates an event depends on the philosophy. Many sites prefer that an alarm already true at start-up generates an activation event. Here the initialization suppresses a spurious event, so adapt this to the site rule.
- When a state returns directly to Normal from Acknowledged, the transition is recorded as `ReturnNormal`. Whether acknowledged-state clears are logged separately from unacknowledged clears depends on the alarm sequence in use.

#### Event Merge Across Several Alarms

When many alarms can transition in the same scan, a simple scan loop feeds the generator outputs into the buffer. The loop below pushes one event per scan, and carries over the remainder for later scans using a pending flag per alarm, so that a flood does not lose events during the scan.

```st
PROGRAM PRG_EventLogger
VAR CONSTANT
    N : INT := 16;
END_VAR
VAR
    aGen       : ARRAY[1..N] OF FB_AlarmEventGen;
    aState     : ARRAY[1..N] OF INT;
    aShelved   : ARRAY[1..N] OF BOOL;
    aSupp      : ARRAY[1..N] OF BOOL;
    aOos       : ARRAY[1..N] OF BOOL;
    aPV        : ARRAY[1..N] OF REAL;
    aPrio      : ARRAY[1..N] OF INT;
    aUser      : ARRAY[1..N] OF UINT;

    pending    : ARRAY[1..N] OF BOOL;
    pendRec    : ARRAY[1..N] OF ST_EventRecord;

    fbBuf      : FB_EventBuffer;
    serverAck  : UDINT;
    nowUtc     : ULINT;                 // populated from the system clock
    i          : INT;
    pushNow    : BOOL;
    toPush     : ST_EventRecord;
    picked     : BOOL;
END_VAR

// 1. Evaluate all generators and latch their events as pending
FOR i := 1 TO N DO
    aGen[i](TagId := INT_TO_UINT(i), State := aState[i], Shelved := aShelved[i],
            Suppressed := aSupp[i], OutOfService := aOos[i], PV := aPV[i],
            Priority := aPrio[i], UserId := aUser[i]);
    IF aGen[i].EvtPulse AND NOT pending[i] THEN
        pending[i] := TRUE;
        pendRec[i] := aGen[i].EvtRecord;
    END_IF;
END_FOR;

// 2. Push at most one pending event per scan (lowest index first)
pushNow := FALSE;
picked  := FALSE;
FOR i := 1 TO N DO
    IF pending[i] AND NOT picked THEN
        toPush     := pendRec[i];
        pending[i] := FALSE;
        pushNow    := TRUE;
        picked     := TRUE;
    END_IF;
END_FOR;

fbBuf(Push := pushNow, NewEvent := toPush, AckUpToSeq := serverAck, NowUtcMs := nowUtc);
```

Notes:

- Ordering among simultaneous alarms is by index, not by real occurrence order, and a pending event is stamped when it is pushed, which can be several scans after the real transition. For accurate order, capture the time at detection and carry it in the record (`TimeUtcMs`), not at push time. The generator in this sketch sets the time to 0 to request stamping in the buffer, so change that when ordering matters.
- Because `R_TRIG` inside the buffer needs a rising edge, consecutive scans with `pushNow` TRUE do not generate a new edge. For back-to-back pushes, convert the interface to a level-and-handshake model, or set `Push` to FALSE for one scan between pushes. This is a limitation of the simplified edge-triggered interface used here.
- A single pending slot per alarm means a second transition of the same alarm before the first has been pushed is dropped. In floods with many alarms, increase throughput by pushing several events per scan, or use a larger queue.

#### Server Transfer Handshake

The server reads the oldest record, and confirms by sequence number. A simple register-based handshake works across most protocols.

```st
FUNCTION_BLOCK FB_EventTransfer
VAR_INPUT
    HasData       : BOOL;
    HeadRecord    : ST_EventRecord;
    ServerAckSeq  : UDINT;          // written by the server after it stores a record
END_VAR
VAR_OUTPUT
    OutRecord     : ST_EventRecord; // mapped to a communication data block
    OutValid      : BOOL;           // TRUE while OutRecord holds an unconfirmed record
    AckToBuffer   : UDINT;
END_VAR
VAR
    lastOut       : UDINT;
END_VAR

IF HasData THEN
    IF (HeadRecord.Seq <> lastOut) THEN
        OutRecord := HeadRecord;
        OutValid  := TRUE;
        lastOut   := HeadRecord.Seq;
    END_IF;
ELSE
    OutValid := FALSE;
END_IF;

// A confirmation clears the valid flag and releases the buffer entry
IF ServerAckSeq >= lastOut AND lastOut <> 0 THEN
    OutValid    := FALSE;
    AckToBuffer := ServerAckSeq;
END_IF;
```

This is a minimal single-record handshake. Higher-throughput designs transfer blocks of records per cycle, and the exact protocol (OPC UA, vendor tags, message queue) determines how acknowledgments are conveyed. A common server-side behavior is to detect sequence gaps and request retransmission for missing numbers.

#### Configuration Change Logging

Configuration changes should be detected and recorded, with old and new values.

```st
FUNCTION_BLOCK FB_CfgChangeWatch
VAR_INPUT
    TagId     : UINT;
    Limit     : REAL;
    Deadband  : REAL;
    Priority  : INT;
    UserId    : UINT;            // user context for the change, if the platform supplies it
END_VAR
VAR_OUTPUT
    ChangePulse : BOOL;
    ChangeRec   : ST_EventRecord;
    OldValue    : REAL;          // previous value of the changed parameter
    NewValue    : REAL;
    ParamCode   : INT;           // 1 limit, 2 deadband, 3 priority
END_VAR
VAR
    pLimit, pDb : REAL;
    pPrio       : INT;
    init        : BOOL;
END_VAR

ChangePulse := FALSE;

IF NOT init THEN
    pLimit := Limit; pDb := Deadband; pPrio := Priority;
    init := TRUE;
ELSE
    IF Limit <> pLimit THEN
        ParamCode := 1; OldValue := pLimit; NewValue := Limit; ChangePulse := TRUE;
    ELSIF Deadband <> pDb THEN
        ParamCode := 2; OldValue := pDb; NewValue := Deadband; ChangePulse := TRUE;
    ELSIF Priority <> pPrio THEN
        ParamCode := 3; OldValue := INT_TO_REAL(pPrio); NewValue := INT_TO_REAL(Priority); ChangePulse := TRUE;
    END_IF;

    IF ChangePulse THEN
        ChangeRec.TagId     := TagId;
        ChangeRec.EventType := E_EventType.ConfigChange;
        ChangeRec.Value     := NewValue;
        ChangeRec.Aux       := ParamCode;
        ChangeRec.UserId    := UserId;
    END_IF;

    pLimit := Limit; pDb := Deadband; pPrio := Priority;
END_IF;
```

Where the PLC cannot supply the user who made the change, the HMI/SCADA or engineering software audit trail is the authoritative record of attribution, and the controller-side watch serves as an independent detection of unauthorized or untracked changes. Comparing a detected change with the controlled change record can reveal modifications made outside change control.

### Worked Example

A tank farm console has a controller with a 256-record event buffer and an alarm server connected over Ethernet. A tank high-level alarm `LAH-310` activates, is acknowledged, and returns to normal. During the sequence, a network switch fails for 90 seconds, and events continue to be generated.

**Step 1: Buffer sizing check**

Peak event rate during the sequence is estimated at 2 events per second, and the design outage tolerance is 10 minutes with a safety factor of 2:

$$N_{buf} \geq 2 \times 600 \times 2 = 2400\ \text{events}$$

The 256-record buffer is **too small** for the full design tolerance. It covers:

$$T_{cover} = \frac{256}{2} = 128\ \text{s}$$

of outage at the estimated peak rate (ignoring the safety factor). This is adequate for the 90-second failure in this scenario, but not for the design goal. The buffer must be enlarged (for example to 2,400 or more records), or the controller connected over a redundant network, to meet the stated tolerance.

**Step 2: Timeline**

| Time (UTC) | Event | Seq | Notes |
| --- | --- | --- | --- |
| 14:02:10.220 | `LAH-310` ACTIVATION | 5001 | Delivered to the server |
| 14:02:14.905 | `LAH-310` ACKNOWLEDGE by `op_ana` | 5002 | Delivered |
| 14:02:20.000 | Network switch fails |  | Communication lost |
| 14:02:31.480 | `FAL-312` ACTIVATION | 5003 | Buffered in the PLC |
| 14:02:55.730 | `LAH-310` RETURN_TO_NORMAL | 5004 | Buffered |
| 14:03:05.114 | `PAL-314` ACTIVATION | 5005 | Buffered |
| 14:03:50.000 | Network restored |  | Server requests events after 5002 |
| 14:03:50.4 | Events 5003 to 5005 transmitted |  | Original time stamps preserved |
| 14:03:50.6 | Server confirms up to 5005 |  | Buffer entries freed |

**Step 3: Verification of integrity**

- The server received 5001, 5002, then 5003 to 5005. The sequence is contiguous, so no events were lost.
- The activation of `LAH-310` to return to normal duration:

$$d = 14{:}02{:}55.730 - 14{:}02{:}10.220 = 45.510\ \text{s}$$

- Because all three events for `LAH-310` were stamped by the same controller, the duration is not affected by clock offset between devices.
- The `FAL-312` and `PAL-314` events appear in the historian at their original times, even though they arrived after the outage.

**Step 4: Event rate check**

For the whole 5-minute window around the event (including the outage), the server recorded 5 alarm events plus the system events for communication loss and recovery:

$$R_{10} = \frac{N_{alarms}}{T_{min}/10}$$

Counting only annunciated alarm activations (3 activations in 5 minutes):

$$R_{10} = \frac{3}{5/10} = 6\ \text{alarms per 10 min (extrapolated)}$$

This extrapolation from a short window is not meaningful for KPI reporting. It is shown only to illustrate that KPI windows must be long enough to be representative.

**Output**

Event log excerpt as stored in the historian:

| Seq | UTC time | Tag | Event | User | Note |
| --- | --- | --- | --- | --- | --- |
| 5001 | 14:02:10.220 | LAH-310 | ACTIVATION |  |  |
| 5002 | 14:02:14.905 | LAH-310 | ACKNOWLEDGE | op_ana |  |
| 5003 | 14:02:31.480 | FAL-312 | ACTIVATION |  | Delivered late via store-and-forward |
| 5004 | 14:02:55.730 | LAH-310 | RETURN_TO_NORMAL |  | Delivered late via store-and-forward |
| 5005 | 14:03:05.114 | PAL-314 | ACTIVATION |  | Delivered late via store-and-forward |
|  | 14:02:20 to 14:03:50 | SYS | COMM_LOSS / COMM_RESTORED |  | Logged by the server |

### Querying and Analysis

Logged data supports several standard queries.

| Query | Purpose |
| --- | --- |
| Alarms in a time range by area or console | Shift review, handover |
| First alarms in an incident window | Initiating-cause analysis |
| Activation counts per tag | Pareto and bad-actor analysis |
| Alarm durations | Stale and long-duration alarm detection |
| Acknowledgment times by operator and priority | Response analysis |
| Shelve and out-of-service history | Audit of suppression controls |
| Configuration changes by user and tag | Change-control audit |
| Sequence-number gaps | Data integrity check |

Example SQL for a Pareto of activations over a month (the table and column names are illustrative):

```sql
SELECT tag, COUNT(*) AS activations
FROM alarm_events
WHERE event_type = 'ACTIVATION'
  AND utc_time >= '2026-10-01T00:00:00Z'
  AND utc_time <  '2026-11-01T00:00:00Z'
  AND console = 'OPS-03'
GROUP BY tag
ORDER BY activations DESC
LIMIT 10;
```

Example SQL to detect sequence gaps from a single source (syntax differs between database products):

```sql
SELECT seq + 1 AS gap_start, next_seq - 1 AS gap_end
FROM (
    SELECT seq, LEAD(seq) OVER (ORDER BY seq) AS next_seq
    FROM alarm_events
    WHERE source = 'PLC1'
) t
WHERE next_seq IS NOT NULL AND next_seq <> seq + 1;
```

Any gap flagged by this query indicates lost or not-yet-delivered events and should be investigated. Where store-and-forward is active, wait for the buffer to drain before treating gaps as permanent losses.

### Presentation of Logged Data

- **Alarm summary (active list)**: current alarms by priority and time, from the live state, not the historical log.
- **Alarm history (journal) display**: filterable list of past alarms and events with sort by time, tag, priority, area, and event type.
- **Event detail view**: full record including value, limit, user, and comment.
- **Sequence-of-events display**: events ordered by high-resolution time stamp for trip analysis, with the first-out event highlighted.
- **Shelved, suppressed, and out-of-service history**: including reasons and durations.
- **Export function**: controlled and itself logged.

Display rules follow ISA-101 practice. Do not rely on color alone, and keep the history display consistent with the live alarm display so that operators can correlate them.

### Special Situations

| Situation | Recommended handling |
| --- | --- |
| Alarm flood | Make sure logging throughput exceeds the peak event rate. Use block transfers and sufficiently large buffers. Never drop events silently |
| Controller restart | Log the restart as a system event. Decide whether buffered events persist, and whether alarms active at start-up generate activation events |
| Redundant controller failover | Synchronize event buffers and sequence numbers between partners, or log a failover event and allow a defined, documented gap |
| Server failover | Clients and controllers should reconnect to the standby server, and unconfirmed events should be re-sent |
| Clock change or daylight saving | Store UTC. Log any step in the system clock as a system event |
| Communication loss | Controller buffers and server-side detection of communication state generate system events |
| Operator hand-over | Log the log-in and log-out events. Do not auto-acknowledge alarms |
| Historian outage | Server caches locally and forwards on recovery |
| Disk or database full | Raise a diagnostic alarm before capacity is exhausted. Define behavior when storage is full (for example stop operator-initiated actions only if mandated by regulation) |
| Data migration or upgrade | Preserve old records and the configuration that was valid at their time |

### Testing and Verification

- **Transition coverage**: for every alarm state transition and operator action, verify that exactly one correct record is produced with the right fields.
- **Time-stamp accuracy**: compare recorded stamps against a reference source, and check clock synchronization status and offset between devices.
- **Ordering test**: generate events across devices with a known order and verify that the log reproduces it within the stated accuracy.
- **Store-and-forward test**: disconnect the network, generate events, reconnect, and verify that all events arrive with original time stamps and no duplicates or gaps.
- **Overflow test**: generate more events than the buffer holds and confirm that the overflow marker records the number lost.
- **Flood test**: apply a realistic or worst-case alarm burst, and verify that no event is dropped and that the HMI and historian keep pace.
- **Restart and failover tests**: verify behavior across controller, server, and historian restarts and redundancy switchovers.
- **Integrity tests**: attempt to edit or delete records with ordinary user rights, and confirm that it is prevented and that the attempt is logged.
- **Attribution test**: verify that operator actions record the correct authenticated user.
- **Retention and archive test**: restore archived records and verify their readability and completeness.
- **Time change test**: step the clock and confirm that the system logs the clock change and that durations are handled appropriately.
- **Documentation**: record results in the commissioning or validation documentation.

### Common Pitfalls

- **Losing events silently**: buffers overflow or links fail with no record of the loss.
- **Server-side stamps used as event times**: timing reflects polling, not the true event.
- **Unsynchronized clocks**: events from different devices cannot be ordered and durations are wrong.
- **Local time stored without time zone**: daylight-saving transitions create duplicates and gaps.
- **No sequence numbers**: gaps cannot be detected.
- **One event per scan limit**: multiple simultaneous transitions overwrite each other in the controller logic.
- **Logging only alarms**: operator actions, configuration changes, and system events are missing, so investigations are incomplete.
- **Shared or generic user accounts**: actions cannot be attributed to individuals.
- **Editable logs**: records can be altered or deleted without trace.
- **Short retention**: data is deleted before audits or investigations need it.
- **Missing configuration history**: old events cannot be interpreted because the limits, priorities, and rules in effect at that time were not recorded.
- **Logging only internal state changes**: the log does not distinguish between conditions that were annunciated to the operator and those that were not.
- **No monitoring of the logging system**: a failed logger goes unnoticed until the data is needed.
- **Buffer under-sizing**: capacity is chosen without reference to the worst-case event rate and outage duration.
- **Overwriting oldest events in an incident**: the initiating events, which are the most valuable, are the first to be lost.
- **Resend creating duplicates**: store-and-forward without sequence-based de-duplication.
- **Retentive buffers that persist stale events across a restart**: old events are re-sent with new context, confusing analysis.
- **Logging performance impacting control**: heavy logging logic extends scan time or loads the controller CPU. Keep controller logging deterministic and light.

### Management of Change

- The logging scope, event types, record fields, time-stamp source, retention periods, and access rights are part of the alarm management program and should be documented in the alarm philosophy or a logging specification.
- Changes to the logging configuration (what is logged, buffer sizes, retention, time synchronization setup) follow the site's management of change process and are themselves logged.
- Alarm configuration changes (limits, deadbands, delays, priorities, classes, suppression rules) are recorded in the audit trail with old and new values, the reason, the approver, and the date, and reconciled against the master alarm database.
- Changes affecting Safety, Environmental, or Quality class alarms normally require additional review.
- In regulated environments, changes to the logging function may require re-validation.
- After any change, repeat the relevant tests, particularly time-stamp accuracy, store-and-forward, and integrity checks.

### Platform Notes

Behavior and features differ between products and versions. Confirm against vendor documentation for your exact version.

- **Rockwell Automation Logix (FactoryTalk Alarms and Events, FactoryTalk Historian)**: alarm and event history can be logged to a database, and controllers can provide time-stamped alarm events to the alarm servers. The scope of controller-side time-stamping, buffering, and the exact event fields are version-dependent [Unverified]. Consult the product documentation.
- **Siemens (TIA Portal / WinCC)**: alarm logging and archiving to a database or log files is supported at the HMI/SCADA level, with options for archive segmentation and export. Controller-generated, time-stamped alarm messages are available on some platforms [Unverified]. Capabilities differ between WinCC variants.
- **CODESYS-based controllers**: the Alarm Manager supports alarm history in some configurations, with storage options that depend on the runtime and licensing. Custom event buffers like those above are common.
- **OPC UA Alarms and Conditions**: provides a standard model for alarm states and event history, which can unify logging across vendors. Support and profile coverage should be confirmed for each device.
- **SOE-capable I/O and dedicated SOE recorders**: used where millisecond-level ordering of discrete events is required, such as turbine and power-system trips.
- **Time synchronization**: use a common time source (for example NTP or PTP, depending on the platform) with monitoring of synchronization status.
- **Cybersecurity**: forward security-relevant events to central monitoring, restrict log administration, and follow IEC 62443 practice.
- **General rule**: use the native alarm and event logging of the HMI/SCADA platform where it satisfies the philosophy, add controller-side buffering and time-stamping where timing or availability demands it, and maintain one authoritative event record with sequence numbers and synchronized UTC time stamps.

**Key Points**

- **Event and alarm logging** records alarm state changes, operator actions, configuration changes, and system events with time stamps, forming the data foundation for KPIs, investigations, and audits.
- Every record should carry a **unique sequence number, a UTC time stamp with a known source, the tag, event type, state, priority, user, and context** such as process value, old and new values, and reasons.
- **Time stamp quality** is determined by the source (I/O, controller, or server), the resolution, and clock synchronization. Use I/O-level SOE for fast sequences and synchronized time (NTP or PTP) with UTC storage.
- **Controller-side buffering and store-and-forward** protect against communication loss. Size buffers from event rate, outage duration, and a safety factor, and preserve original time stamps on delivery.
- Define an **overflow policy** that favors the earliest events in an incident, and always record an explicit marker with the number of lost events.
- **Sequence numbers** make gaps and duplicates detectable, and confirmed delivery by sequence lets the controller free buffer entries safely.
- Logs must be **complete, accurate, attributable, and tamper-evident**. Use role-based access, append-only storage, hash chaining or equivalent, central log forwarding, and individual user accounts.
- Regulated environments expect a **secure audit trail** with old and new values, reasons, and validation of the logging function.
- Keep controller logging **deterministic and lightweight**, perform long-term storage and analytics in the server and historian, and monitor the logging system itself.
- Test every transition, the store-and-forward and overflow behavior, floods, restarts, failovers, and integrity protections, and manage all logging and alarm configuration changes under management of change.

**Conclusion**

Event and alarm logging is the memory of the alarm system. Its value lies in being complete, correctly ordered in time, attributable to individuals, and protected from alteration. A sound design captures not just alarm activations but also operator actions, configuration changes, and system diagnostics, stamps them as close to the source as the application requires with synchronized UTC time, protects them against communication loss with sequenced store-and-forward buffering, and stores them securely with defined retention. When logging is specified in the alarm philosophy, implemented with deterministic controller logic and robust server and historian layers, and verified through thorough testing, it supports accurate KPIs, credible incident investigations, regulatory compliance, and the continuous improvement of the alarm system.

**Related Topics**

- Alarm philosophy and rationalization methodology
- Alarm key performance indicators
- Alarm annunciation sequences
- Alarm shelving and suppression
- Alarm floods and nuisance alarms
- Sequence-of-events (SOE) recording and time synchronization
- OPC UA Alarms and Conditions
- Historian architecture and data retention
- Audit trail design and 21 CFR Part 11 compliance
- Industrial cybersecurity logging under IEC 62443
- Incident investigation using alarm and event data
- Management of change for alarm configuration
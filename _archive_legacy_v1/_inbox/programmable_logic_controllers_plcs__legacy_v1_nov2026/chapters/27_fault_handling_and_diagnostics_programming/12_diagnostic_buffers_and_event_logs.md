## Diagnostic Buffers and Event Logs


A diagnostic buffer is a fixed-size, time-ordered memory area, usually a ring buffer, in which a PLC records noteworthy internal and external events such as mode changes, module faults, communication failures, and program errors. An event log is the application-level counterpart: a structure that the PLC program owns and fills with process, operator, and fault events chosen by the engineer. Both answer the question a technician asks after every stoppage: "What happened, in what order, and when?" A well-designed buffer keeps memory bounded, preserves ordering across power cycles, never loses the most important events, and exports its content to HMI, SCADA, historian, and database systems.

### Objectives

- Record every significant event with a sequence number, timestamp, severity, source, and a small amount of context.
- Keep the log bounded in memory and in scan-time cost, even during event bursts.
- Preserve the order of events with a monotonic sequence number, independent of clock adjustments.
- Survive power cycles where the application requires it, without wearing out flash memory.
- Detect gaps, duplicates, and corruption in stored data.
- Let HMI, SCADA, and database consumers read the log without disturbing the writer.
- Capture configuration and operator actions as an audit trail, separate from fault events.

### Core Terminology

| Term | Definition |
| --- | --- |
| **Diagnostic buffer** | A controller-owned ring buffer, filled by firmware, that records system events such as mode changes, module faults, and runtime errors. |
| **Event log** | A program-owned record of application events, filled by user logic. |
| **Event** | Any logged state transition or occurrence, whether or not it is a fault. |
| **Event code** | A numeric identifier for an event type. A message catalog translates it to text. |
| **Severity** | A classification of an event's importance, such as Debug, Info, Warning, Error, Critical. |
| **Ring buffer** | A fixed-size circular array in which the newest record overwrites the oldest once full. |
| **Sequence number** | A monotonically increasing counter assigned to each record, the authoritative source of ordering. |
| **Monotonic tick** | A free-running millisecond counter that never jumps, used for intervals and ordering. |
| **Wall-clock time** | Calendar date and time for humans. It can jump when the clock is set or synchronized. |
| **Time quality** | A flag stating whether the wall-clock value is trustworthy (synchronized or set). |
| **Event slot** | A configured entry that owns one event source, so each producer writes without contention. |
| **Repeat count** | The number of identical consecutive events merged into one record. |
| **Retentive memory** | Memory that keeps its content across power loss, such as battery-backed RAM or flash. |
| **Audit trail** | A protected record of who changed what and when, covering configuration and operator actions. |
| **Store-and-forward** | Buffering events locally until a remote consumer confirms receipt. |
| **Trace** | High-rate sampling of process variables around a trigger. It records values, not events. |

### Buffers, Logs, and Related Records

Several record types are often confused. Each has a different owner, resolution, and purpose.

| Record | Owner | Content | Typical capacity | Persistence | Primary consumer |
| --- | --- | --- | --- | --- | --- |
| **Controller diagnostic buffer** | Firmware | System events: mode changes, module faults, program errors, downloads | Tens to roughly a thousand entries, depending on CPU family | Often partly retentive (varies) | Maintenance engineer |
| **Application event log** | User program | Process, equipment, and operator events with application context | Chosen by the designer | Retentive if configured | HMI, maintenance |
| **Alarm list** | Alarm system | Active and unacknowledged alarms with state | Number of active alarms | Usually volatile | Operator |
| **Fault log with first out** | User program | Ordered fault transitions with the originating fault flagged | Hundreds of entries | Often retentive | Maintenance |
| **Trace or data log** | Runtime or program | Sampled analog and digital values | Seconds to hours at high rates | Memory card or file | Commissioning, analysis |
| **Historian** | Server | Long-term events and process data | Years | Database | Reporting, analytics |
| **Audit trail** | Runtime or server | Configuration and user actions | Long retention | Protected, often off-box | Quality, security |

**Key Points**

- The controller diagnostic buffer explains the controller. The application event log explains the machine. Both are needed, and each should link to the other through shared timestamps.
- The ring buffer is a short-term cache. Long-term retention belongs on a historian, file store, or database.
- A trace answers "what did the values look like around the event", while the event log answers "what happened".

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 340" width="860" height="340" role="img" aria-label="Event sources, buffers, and consumers">
<title>Diagnostic Buffer and Event Log Architecture (svg_diagram)</title>
<rect x="0" y="0" width="860" height="340" fill="#ffffff" stroke="#bbbbbb" />
<text x="430" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Diagnostic Buffer and Event Log Architecture (svg_diagram)</text>
<text x="105" y="56" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#333333">Sources</text>
<text x="375" y="56" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#333333">Buffers</text>
<text x="725" y="56" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#333333">Consumers</text>
<rect x="20" y="70" width="170" height="44" rx="6" fill="#eaf2fb" stroke="#1f77b4" stroke-width="2" />
<text x="105" y="97" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Controller firmware</text>
<rect x="20" y="130" width="170" height="44" rx="6" fill="#eaf2fb" stroke="#1f77b4" stroke-width="2" />
<text x="105" y="157" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">I/O modules and devices</text>
<rect x="20" y="190" width="170" height="44" rx="6" fill="#eaf2fb" stroke="#1f77b4" stroke-width="2" />
<text x="105" y="217" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Fieldbus and network</text>
<rect x="20" y="250" width="170" height="44" rx="6" fill="#eaf2fb" stroke="#1f77b4" stroke-width="2" />
<text x="105" y="277" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Application logic</text>
<line x1="190" y1="92" x2="258" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arrowDB)" />
<line x1="190" y1="152" x2="258" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#arrowDB)" />
<line x1="190" y1="212" x2="258" y2="225" stroke="#333333" stroke-width="2" marker-end="url(#arrowDB)" />
<line x1="190" y1="272" x2="258" y2="265" stroke="#333333" stroke-width="2" marker-end="url(#arrowDB)" />
<rect x="260" y="70" width="230" height="90" rx="6" fill="#fff7e0" stroke="#e0a800" stroke-width="2" />
<text x="375" y="98" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Controller diagnostic buffer</text>
<text x="375" y="120" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Firmware-owned ring buffer</text>
<text x="375" y="138" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">System events and module faults</text>
<rect x="260" y="190" width="230" height="110" rx="6" fill="#eaf7ea" stroke="#2ca02c" stroke-width="2" />
<text x="375" y="218" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Application event log</text>
<text x="375" y="240" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Program-owned ring buffer</text>
<text x="375" y="258" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Filter, merge repeats, timestamp</text>
<text x="375" y="276" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Sequence number, retentive option</text>
<rect x="610" y="70" width="230" height="44" rx="6" fill="#f3f0fa" stroke="#7b5ea7" stroke-width="2" />
<text x="725" y="97" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">HMI and controller web server</text>
<rect x="610" y="130" width="230" height="44" rx="6" fill="#f3f0fa" stroke="#7b5ea7" stroke-width="2" />
<text x="725" y="157" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">SCADA via OPC UA</text>
<rect x="610" y="190" width="230" height="44" rx="6" fill="#f3f0fa" stroke="#7b5ea7" stroke-width="2" />
<text x="725" y="217" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Syslog or MQTT broker</text>
<rect x="610" y="250" width="230" height="44" rx="6" fill="#f3f0fa" stroke="#7b5ea7" stroke-width="2" />
<text x="725" y="277" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Memory card file or historian</text>
<line x1="490" y1="115" x2="608" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arrowDB)" />
<line x1="490" y1="205" x2="608" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arrowDB)" />
<line x1="490" y1="225" x2="608" y2="152" stroke="#333333" stroke-width="2" marker-end="url(#arrowDB)" />
<line x1="490" y1="245" x2="608" y2="212" stroke="#333333" stroke-width="2" marker-end="url(#arrowDB)" />
<line x1="490" y1="265" x2="608" y2="272" stroke="#333333" stroke-width="2" marker-end="url(#arrowDB)" />
<text x="430" y="324" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#555555">Illustrative. Module and network diagnostics also reach the application log through diagnostic status bits.</text>
</svg>

### Designing the Log Content

#### What to Log

| Category | Examples | Typical severity |
| --- | --- | --- |
| **System** | Power-up, mode change (RUN/STOP), program download, memory card insert or remove, clock step, log reset | Info to Warning |
| **I/O and modules** | Wire break, short circuit, module missing, supply fault, channel out of range | Warning to Error |
| **Communication** | Connection loss and restore, timeouts, peer heartbeat lost, protocol errors | Warning to Error |
| **Process and equipment** | Fault raised and cleared, interlock trip, state transitions, limit exceeded | Info to Critical |
| **Operator and audit** | Login, parameter change with old and new values, forced I/O, bypass enabled, recipe load, alarm acknowledge, reset | Info to Warning |
| **Diagnostics of the log itself** | Overflow, dropped events, filtered counts, restart after corruption | Warning |

#### What Not to Log

- **Every scan.** Log transitions only, otherwise the buffer fills with duplicates.
- **Continuous analog values.** Use a trace or historian instead.
- **Chattering conditions.** Debounce at the source and merge repeats in the log.
- **Secrets.** Passwords, keys, and tokens must never appear in event parameters.
- **Long text strings.** Strings cost memory and scan time. Store a code and parameters, and format the text on the HMI.

#### Severity Levels

| Level | Name | Meaning | Syslog severity (RFC 5424) |
| --- | --- | --- | --- |
| 0 | Debug | Diagnostic aid for commissioning | 7 |
| 1 | Info | Normal but noteworthy occurrence | 6 |
| 2 | Warning | Abnormal condition, function still available | 4 |
| 3 | Error | Function lost or degraded | 3 |
| 4 | Critical | Trip, safety-relevant or process-stopping event | 2 |

**Key Points**

- Error and Critical events must never be discarded by a severity filter.
- A runtime-selectable minimum severity is useful for commissioning. Verbose logging enabled from an HMI should revert automatically after a timeout, so a forgotten debug setting does not fill the buffer.

#### Event Code Scheme

Use numeric codes with a stable numbering plan and a message catalog held in the HMI or documentation. This allows multiple languages and avoids string storage in the PLC.

| Range | Category | Example |
| --- | --- | --- |
| 1000–1999 | System | 1001 Power-up, 1002 Log reset, 1003 Clock step |
| 2000–2999 | I/O and modules | 2103 Analog wire break, 2104 Wire break cleared |
| 3000–3999 | Communication | 3201 Peer timeout, 3202 Peer restored |
| 4000–4999 | Process and equipment | 4010 Motor overload, 4011 Overload cleared |
| 5000–5999 | Drives and motion | 5020 Drive fault |
| 6000–6999 | Operator and audit | 6001 Parameter changed, 6010 Force enabled |
| 9000–9999 | Reserved or test | Test codes |

Convention: a "cleared" or "restored" code is the raise code plus one, so a viewer can pair them automatically.

### Record and State Data Model

The structures below are written for IEC 61131-3 environments. Declaration syntax for retentive variables varies by platform.

```pascal
VAR_GLOBAL CONSTANT
    C_LOG_SIZE     : INT   := 200;           // ring buffer depth
    C_SLOTS        : INT   := 64;            // event sources
    C_PEND         : INT   := 66;            // slots plus 2 system events per scan
    C_PAGE         : INT   := 10;            // HMI page size
    C_LOG_MAGIC    : UDINT := 16#4C4F4731;   // 'LOG1', identifies initialized storage

    C_SEV_DEBUG    : USINT := 0;
    C_SEV_INFO     : USINT := 1;
    C_SEV_WARNING  : USINT := 2;
    C_SEV_ERROR    : USINT := 3;
    C_SEV_CRITICAL : USINT := 4;

    C_EVT_POWERUP   : UINT := 1001;
    C_EVT_LOG_RESET : UINT := 1002;
    C_EVT_TIME_STEP : UINT := 1003;
END_VAR

TYPE ST_LogRecord :
STRUCT
    SeqNo       : UDINT;   // 0 = empty or being written
    TickMs      : ULINT;   // monotonic tick of the first occurrence
    LastTickMs  : ULINT;   // monotonic tick of the latest merged occurrence
    WallClock   : DT;      // calendar time (store UTC)
    TimeValid   : BOOL;    // wall clock was synchronized or set
    EventCode   : UINT;
    Severity    : USINT;
    Source      : UINT;    // equipment, module, or fault index
    Param1      : DINT;    // context value, for example channel or old value
    Param2      : DINT;    // context value, for example new value
    RepeatCount : UINT;    // additional identical occurrences merged here
END_STRUCT
END_TYPE

TYPE ST_LogState :
STRUCT
    Magic       : UDINT;   // C_LOG_MAGIC when storage is valid
    Head        : INT := 1;// next write position, 1..C_LOG_SIZE
    Count       : INT;     // valid records, 0..C_LOG_SIZE
    LastSeq     : UDINT;   // sequence number of the newest record
    Overwritten : UDINT;   // records lost to wrap-around
    Filtered    : UDINT;   // events dropped by the severity filter
    Merged      : UDINT;   // events merged into repeat counts
END_STRUCT
END_TYPE

TYPE ST_EventSlot :        // one per event source, owned by that producer
STRUCT
    Trig      : BOOL;      // condition, logged on edges
    CodeRaise : UINT;      // code logged on the rising edge, 0 = unused
    CodeClear : UINT;      // code logged on the falling edge, 0 = not logged
    Severity  : USINT;
    Source    : UINT;
    Param1    : DINT;
    Param2    : DINT;
END_STRUCT
END_TYPE

TYPE ST_Pending :          // internal, one scan of collected events
STRUCT
    Code     : UINT;
    Severity : USINT;
    Source   : UINT;
    Param1   : DINT;
    Param2   : DINT;
END_STRUCT
END_TYPE

VAR_GLOBAL RETAIN                   // retentive declaration syntax varies by platform
    gLog   : ARRAY[1..C_LOG_SIZE] OF ST_LogRecord;
    gState : ST_LogState;
END_VAR

VAR_GLOBAL
    gSlots : ARRAY[1..C_SLOTS] OF ST_EventSlot;
END_VAR
```

**Key Points**

- Store the monotonic tick and the wall-clock time together. The tick gives reliable interval arithmetic, and the wall clock gives human meaning.
- Store the sequence number as the source of truth for ordering. Wall-clock time can step backwards when a clock is synchronized.
- Keep `Param1` and `Param2` generic. They carry a channel number, an old and new setpoint, or a measured value, and the message catalog defines their meaning per event code.
- Record size is platform-dependent because of alignment padding. The record above carries roughly 40 bytes of data and may occupy 40 to 56 bytes in memory.

### Ring Buffer Mechanics

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" role="img" aria-label="Ring buffer after wrap-around">
<title>Ring Buffer After Wrap-Around (svg_diagram)</title>
<rect x="0" y="0" width="780" height="300" fill="#ffffff" stroke="#bbbbbb" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Ring Buffer After Wrap-Around (svg_diagram)</text>
<text x="80" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">pos 1</text>
<text x="165" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">pos 2</text>
<text x="250" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">pos 3</text>
<text x="335" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">pos 4</text>
<text x="420" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">pos 5</text>
<text x="505" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">pos 6</text>
<text x="590" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">pos 7</text>
<text x="675" y="92" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">pos 8</text>
<rect x="40" y="100" width="80" height="60" fill="#eaf2fb" stroke="#1f77b4" stroke-width="2" />
<text x="80" y="136" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#111111">seq 9</text>
<rect x="125" y="100" width="80" height="60" fill="#eaf2fb" stroke="#1f77b4" stroke-width="2" />
<text x="165" y="136" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#111111">seq 10</text>
<rect x="210" y="100" width="80" height="60" fill="#eaf7ea" stroke="#2ca02c" stroke-width="3" />
<text x="250" y="136" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">seq 11</text>
<rect x="295" y="100" width="80" height="60" fill="#fdf0e0" stroke="#e07b00" stroke-width="3" />
<text x="335" y="136" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#111111">seq 4</text>
<rect x="380" y="100" width="80" height="60" fill="#eaf2fb" stroke="#1f77b4" stroke-width="2" />
<text x="420" y="136" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#111111">seq 5</text>
<rect x="465" y="100" width="80" height="60" fill="#eaf2fb" stroke="#1f77b4" stroke-width="2" />
<text x="505" y="136" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#111111">seq 6</text>
<rect x="550" y="100" width="80" height="60" fill="#eaf2fb" stroke="#1f77b4" stroke-width="2" />
<text x="590" y="136" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#111111">seq 7</text>
<rect x="635" y="100" width="80" height="60" fill="#eaf2fb" stroke="#1f77b4" stroke-width="2" />
<text x="675" y="136" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#111111">seq 8</text>
<line x1="250" y1="62" x2="250" y2="98" stroke="#333333" stroke-width="2" marker-end="url(#arrowRB)" />
<text x="250" y="52" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">newest record (seq 11)</text>
<line x1="335" y1="215" x2="335" y2="164" stroke="#333333" stroke-width="2" marker-end="url(#arrowRB)" />
<text x="335" y="234" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Head = 4: next write overwrites</text>
<text x="335" y="250" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">the oldest record (seq 4)</text>
<text x="390" y="282" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#555555">Size 8, Count 8, LastSeq 11. After pos 8 the write position wraps to pos 1.</text>
</svg>

#### Index Arithmetic

With `Head` as the next write position, the newest record is at `Head - 1` with wraparound, and the record at offset $k$ behind the newest is:

$$idx(k) = \big((Head - 2 - k + 2N) \bmod N\big) + 1, \quad 0 \le k < Count$$

**Example**

With $N = 10$, $Head = 5$: offset 0 maps to position 4, and offset 5 maps to $((5-2-5+20) \bmod 10) + 1 = 9$. The records in order from newest are positions 4, 3, 2, 1, 10, 9.

```pascal
FUNCTION F_LogIndex : INT
VAR_INPUT
    Head   : INT;
    Count  : INT;
    Offset : INT;     // 0 = newest
END_VAR

IF (Offset < 0) OR (Offset >= Count) THEN
    F_LogIndex := 0;  // invalid offset
ELSE
    F_LogIndex := ((Head - 2 - Offset + 2 * C_LOG_SIZE) MOD C_LOG_SIZE) + 1;
END_IF
```

#### Sizing

$$T_{ret} = \frac{N_{log}}{\lambda}, \qquad N_{log} \ge \lambda_{avg} \cdot T_{target} + B_{max}, \qquad M = N_{log} \cdot S_{rec}$$

Here $\lambda$ is the average event rate, $T_{target}$ the required retention time, $B_{max}$ the largest expected burst (for example one fault cascade), and $S_{rec}$ the record size.

**Example**

With an average of 12 events per hour, a 72-hour retention target, and a worst-case cascade of 150 events:

$$N_{log} \ge 12 \times 72 + 150 = 1014$$

At roughly 48 bytes per record, $M \approx 1014 \times 48 \approx 48$ KB. This fits comfortably in many controllers but may exceed the retentive memory of small ones. Verify the available retentive capacity before sizing.

Consumers that poll the buffer must read faster than it wraps:

$$T_{poll} \le k \cdot \frac{N_{log}}{\lambda_{peak}}, \qquad k \approx 0.5 \;\; [\text{Inference, margin choice}]$$

With $N_{log} = 1000$ and a sustained peak of 5 events per second, $T_{poll} \le 0.5 \times 200 = 100$ s.

### Write Path

```mermaid
flowchart TD
    A["Scan start: read time, tick, and severity filter"] --> B["Collect events: rising and falling edges on all slots"]
    B --> C{"Severity below minimum and below Error?"}
    C -- Yes --> D["Count as filtered, no record"]
    C -- No --> E{"Same code and source as newest record within DedupMs?"}
    E -- Yes --> F["Increment RepeatCount, update LastTickMs"]
    E -- No --> G["Set target SeqNo to 0 to invalidate the position"]
    G --> H["Write all record fields"]
    H --> I["Commit: write SeqNo last"]
    I --> J["Update Head, Count, LastSeq, count overwrites if full"]
    D --> K["Publish counters and summary outputs"]
    F --> K
    J --> K
```

#### Single-Writer Principle

A ring buffer with one writer is simple and safe. Several tasks writing to the same buffer can corrupt the head pointer or interleave record fields. Use one of these patterns:

| Pattern | Description | Notes |
| --- | --- | --- |
| **Event slots** | Each producer owns a slot. A single logger task scans all slots each cycle. | Used in the implementation below. No contention, no lost events within a scan. |
| **Per-task queue then merge** | Each task fills its own small queue. One logger task drains them in order. | Needed when producers run in different tasks at different rates. |
| **Platform message queue** | Use an atomic queue or mailbox provided by the runtime. | Availability and semantics vary by platform. |

Events raised in fast interrupt-like tasks should be set as flags and picked up by the logger task. Do not run the logger itself in a time-critical task.

#### Complete Event Log Function Block

The block collects edge-triggered events from all slots, applies the severity filter, merges identical consecutive events, writes records with a commit marker, and validates persistent storage at startup.

```pascal
FUNCTION_BLOCK FB_EventLog
VAR_INPUT
    TickMs      : ULINT;                 // monotonic millisecond tick
    NowDT       : DT;                    // wall-clock time (UTC recommended)
    TimeValid   : BOOL;                  // wall clock synchronized or set
    MinSeverity : USINT := 1;            // Error and Critical are never filtered
    DedupMs     : ULINT := 1000;         // merge window for identical events
END_VAR
VAR_IN_OUT
    Slots : ARRAY[1..C_SLOTS] OF ST_EventSlot;
    Log   : ARRAY[1..C_LOG_SIZE] OF ST_LogRecord;
    State : ST_LogState;
END_VAR
VAR_OUTPUT
    LogCount : INT;
    LastSeq  : UDINT;
END_VAR
VAR
    started : BOOL;
    prev    : ARRAY[1..C_SLOTS] OF BOOL;
    Pend    : ARRAY[1..C_PEND] OF ST_Pending;
    nPend   : INT;
    i       : INT;
    k       : INT;
    newest  : INT;
    pos     : INT;
    code    : UINT;
    valid   : BOOL;
    newSeq  : UDINT;
    empty   : ST_LogRecord;              // zero-initialized, used to clear records
END_VAR

nPend := 0;

// ---------- 1. Startup validation of (possibly retained) storage ----------
IF NOT started THEN
    started := TRUE;

    valid := (State.Magic = C_LOG_MAGIC)
         AND (State.Head >= 1)  AND (State.Head <= C_LOG_SIZE)
         AND (State.Count >= 0) AND (State.Count <= C_LOG_SIZE);

    IF valid AND (State.Count > 0) THEN
        newest := ((State.Head - 2 + C_LOG_SIZE) MOD C_LOG_SIZE) + 1;
        valid  := (Log[newest].SeqNo = State.LastSeq);   // newest record matches the state
    END_IF

    IF NOT valid THEN
        FOR i := 1 TO C_LOG_SIZE DO
            Log[i] := empty;
        END_FOR
        State.Magic := C_LOG_MAGIC;
        State.Head := 1;      State.Count := 0;     State.LastSeq := 0;
        State.Overwritten := 0; State.Filtered := 0; State.Merged := 0;

        nPend := nPend + 1;
        Pend[nPend].Code := C_EVT_LOG_RESET;
        Pend[nPend].Severity := C_SEV_WARNING;
        Pend[nPend].Source := 0;  Pend[nPend].Param1 := 0;  Pend[nPend].Param2 := 0;
    END_IF

    nPend := nPend + 1;
    Pend[nPend].Code := C_EVT_POWERUP;
    Pend[nPend].Severity := C_SEV_INFO;
    Pend[nPend].Source := 0;  Pend[nPend].Param1 := 0;  Pend[nPend].Param2 := 0;
END_IF

// ---------- 2. Collect edge-triggered events from all slots ----------
FOR i := 1 TO C_SLOTS DO
    code := 0;
    IF Slots[i].Trig AND (NOT prev[i]) THEN
        code := Slots[i].CodeRaise;
    ELSIF (NOT Slots[i].Trig) AND prev[i] THEN
        code := Slots[i].CodeClear;          // 0 means "do not log the clear"
    END_IF
    prev[i] := Slots[i].Trig;                // a condition already TRUE at startup is logged once

    IF code <> 0 THEN
        nPend := nPend + 1;
        Pend[nPend].Code     := code;
        Pend[nPend].Severity := Slots[i].Severity;
        Pend[nPend].Source   := Slots[i].Source;
        Pend[nPend].Param1   := Slots[i].Param1;
        Pend[nPend].Param2   := Slots[i].Param2;
    END_IF
END_FOR

// ---------- 3. Filter, merge, and write ----------
FOR k := 1 TO nPend DO
    IF (Pend[k].Severity < MinSeverity) AND (Pend[k].Severity < C_SEV_ERROR) THEN
        State.Filtered := State.Filtered + 1;
    ELSE
        newest := ((State.Head - 2 + C_LOG_SIZE) MOD C_LOG_SIZE) + 1;

        IF (State.Count > 0)
           AND (Log[newest].EventCode = Pend[k].Code)
           AND (Log[newest].Source = Pend[k].Source)
           AND ((TickMs - Log[newest].LastTickMs) <= DedupMs) THEN
            // identical to the newest record: merge instead of writing
            IF Log[newest].RepeatCount < 65535 THEN
                Log[newest].RepeatCount := Log[newest].RepeatCount + 1;
            END_IF
            Log[newest].LastTickMs := TickMs;
            State.Merged := State.Merged + 1;
        ELSE
            pos    := State.Head;
            newSeq := State.LastSeq + 1;

            Log[pos].SeqNo       := 0;                // invalidate while writing
            Log[pos].TickMs      := TickMs;
            Log[pos].LastTickMs  := TickMs;
            Log[pos].WallClock   := NowDT;
            Log[pos].TimeValid   := TimeValid;
            Log[pos].EventCode   := Pend[k].Code;
            Log[pos].Severity    := Pend[k].Severity;
            Log[pos].Source      := Pend[k].Source;
            Log[pos].Param1      := Pend[k].Param1;
            Log[pos].Param2      := Pend[k].Param2;
            Log[pos].RepeatCount := 0;
            Log[pos].SeqNo       := newSeq;           // commit last

            State.LastSeq := newSeq;                  // state updated after the record
            State.Head    := (State.Head MOD C_LOG_SIZE) + 1;
            IF State.Count < C_LOG_SIZE THEN
                State.Count := State.Count + 1;
            ELSE
                State.Overwritten := State.Overwritten + 1;
            END_IF
        END_IF
    END_IF
END_FOR

LogCount := State.Count;
LastSeq  := State.LastSeq;
```

**Key Points**

- Writing `SeqNo` as zero first and as the real value last gives a commit marker. A reader in another task can detect a record that is mid-write. The technique depends on the platform writing a 32-bit value atomically, so verify it for your target.
- Updating the state after the record means an interrupted write leaves the state consistent, and the half-written record is simply not yet part of the log. Write ordering in retentive memory across a sudden power loss is not guaranteed on every platform [Inference].
- The merge compares only with the newest record. Two interleaved chattering sources, or a raise and clear alternation, defeat it. Debounce at the signal and add a chatter meta-event for those cases.
- `TickMs - Log[newest].LastTickMs` relies on unsigned wraparound. After a restart the tick resets, so the difference becomes large and no stale merge occurs.
- Conditions already active at power-up are logged once as a raise, which is usually desirable. Initialize `prev` to the current state instead if that is not wanted.

### Timestamping

#### Two Clocks

| Clock | Property | Use |
| --- | --- | --- |
| **Monotonic tick** | Never jumps, resets at power-up | Intervals, ordering within a run, merge windows |
| **Wall-clock time** | Calendar time, can step when synchronized | Display, correlation with other systems |

Across power cycles the tick restarts, so use the sequence number and wall clock for ordering between runs. Store wall-clock time as UTC and convert to local time in the HMI. This avoids ambiguity during daylight-saving changes.

#### Time Quality

Controllers without a battery-backed clock can start with a default date until synchronization completes. A `TimeValid` flag stored with each record lets viewers mark such entries as "time unreliable" instead of displaying a misleading date.

#### Detecting Clock Steps

A synchronization step can place records out of calendar order even though sequence numbers remain correct. Detect steps by comparing the wall clock with the monotonic tick and log the step.

```pascal
FUNCTION_BLOCK FB_ClockStepDetect
VAR_INPUT
    NowEpochMs  : LINT;           // wall clock as milliseconds since an epoch (platform conversion)
    TickMs      : ULINT;          // monotonic tick
    ToleranceMs : LINT := 1500;   // must exceed the wall-clock resolution
END_VAR
VAR_OUTPUT
    Step   : BOOL;                // one-scan pulse when the clock jumped
    StepMs : LINT;                // size of the jump, signed
END_VAR
VAR
    init       : BOOL;
    offset     : LINT;
    offsetPrev : LINT;
END_VAR

Step   := FALSE;
StepMs := 0;
offset := NowEpochMs - ULINT_TO_LINT(TickMs);   // constant while the clock is undisturbed

IF init THEN
    StepMs := offset - offsetPrev;
    IF (StepMs > ToleranceMs) OR (StepMs < -ToleranceMs) THEN
        Step := TRUE;
    END_IF
END_IF
offsetPrev := offset;
init := TRUE;
```

If the wall clock has a one-second resolution, set the tolerance above that resolution or the block reports false steps. Gradual slewing smaller than the tolerance is not detected.

#### Resolution

The time resolution of an event is limited by the slowest stage between the physical event and the timestamp:

$$\Delta t_{res} \approx T_{scan} + T_{filter} + T_{update}$$

Here $T_{filter}$ is the input filter time and $T_{update}$ the bus update latency. Two events closer together than $\Delta t_{res}$ cannot be reliably ordered by program-level timestamps. High-resolution Sequence of Events (SOE) modules timestamp at the input module and are used where finer ordering matters. Where several controllers contribute to the same log, a synchronized time source such as NTP, PTP, or EtherCAT distributed clocks is required for meaningful cross-controller ordering.

### Wiring the Logger

```pascal
PROGRAM PRG_Diag
VAR
    initDone  : BOOL;
    log       : FB_EventLog;
    clk       : FB_ClockStepDetect;
    prevSP    : REAL;
END_VAR

IF NOT initDone THEN
    initDone := TRUE;

    // Slot 1: analog module 3, channel 2 wire break
    gSlots[1].CodeRaise := 2103;  gSlots[1].CodeClear := 2104;
    gSlots[1].Severity  := C_SEV_ERROR;  gSlots[1].Source := 3;  gSlots[1].Param1 := 2;

    // Slot 2: peer communication timeout (warning)
    gSlots[2].CodeRaise := 3201;  gSlots[2].CodeClear := 3202;
    gSlots[2].Severity  := C_SEV_WARNING;  gSlots[2].Source := 7;

    // Slot 3: clock step
    gSlots[3].CodeRaise := C_EVT_TIME_STEP;  gSlots[3].CodeClear := 0;
    gSlots[3].Severity  := C_SEV_WARNING;  gSlots[3].Source := 0;

    // Slot 4: operator setpoint change (audit event)
    gSlots[4].CodeRaise := 6001;  gSlots[4].CodeClear := 0;
    gSlots[4].Severity  := C_SEV_INFO;  gSlots[4].Source := 12;
END_IF

clk(NowEpochMs := GVL.NowEpochMs, TickMs := GVL.TickMs);

// Drive the triggers and dynamic parameters BEFORE calling the logger
gSlots[1].Trig := GVL.Mod3_Ch2_WireBreak;
gSlots[2].Trig := GVL.Peer_Timeout;

gSlots[3].Trig   := clk.Step;
gSlots[3].Param1 := LINT_TO_DINT(clk.StepMs);

gSlots[4].Trig   := (GVL.Setpoint <> prevSP);        // one-scan pulse on change
gSlots[4].Param1 := REAL_TO_DINT(prevSP * 10.0);     // old value, scaled by 10
gSlots[4].Param2 := REAL_TO_DINT(GVL.Setpoint * 10.0);
prevSP := GVL.Setpoint;

log(TickMs := GVL.TickMs, NowDT := GVL.NowDT, TimeValid := GVL.TimeSynced,
    MinSeverity := C_SEV_INFO, DedupMs := 1000,
    Slots := gSlots, Log := gLog, State := gState);
```

**Output**

Scenario: power-up, a wire break that clears four seconds later, four identical communication warnings within one second, and an operator setpoint change from 50.0 to 65.0.

| SeqNo | TickMs | Code | Severity | Source | Param1 | Param2 | RepeatCount |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 0 | 1001 Power-up | Info | 0 | 0 | 0 | 0 |
| 2 | 12,500 | 2103 Analog wire break | Error | 3 | 2 | 0 | 0 |
| 3 | 16,700 | 2104 Wire break cleared | Info | 3 | 2 | 0 | 0 |
| 4 | 20,000 | 3201 Peer timeout | Warning | 7 | 0 | 0 | 3 (LastTickMs 21,200) |
| 5 | 45,000 | 6001 Parameter changed | Info | 12 | 500 | 650 | 0 |

The HMI shows these newest first and uses the message catalog to render text. `gState.Merged` is 3 and `gState.LastSeq` is 5. The table is illustrative, and exact timing depends on scan time and platform behavior.

### Persistence and Storage Integrity

#### Persistence Options

| Option | Behavior | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Retentive variables (battery-backed RAM)** | Content kept by a battery or capacitor | Fast, no wear concern | Battery maintenance, limited size |
| **Persistent variables in flash** | Content saved on power-down or request | No battery | Write endurance, save time and energy ride-through |
| **Periodic checkpoint to flash** | Log copied to flash at intervals or on critical events | Bounded wear | Events after the last checkpoint can be lost on sudden power loss |
| **File on memory card** | Records appended to a file | Large capacity, easy transfer | Filesystem corruption risk on power loss, card wear |
| **Remote store** | Events forwarded to a server | Unlimited retention | Needs network and store-and-forward logic |

Retentive-memory behavior, capacity, and download semantics differ by platform. A program download can reinitialize retained data, so confirm the effect on the target.

#### Flash Wear

If each event rewrites a flash location, the lifetime of that location is:

$$T_{life} = \frac{E_{cyc}}{R_{write}}$$

where $E_{cyc}$ is the guaranteed erase-write endurance and $R_{write}$ the writes per unit time to that location. Wear leveling in the controller's flash layer spreads writes, but its effect varies, so consult the vendor documentation.

**Example**

With $E_{cyc} = 100{,}000$ cycles at one location:

- 20 events per day gives $100{,}000 / 20 = 5000$ days, about 13.7 years.
- A chattering fault producing 2000 events per day gives $100{,}000 / 2000 = 50$ days.

This illustrates why event-driven flash writes need chatter control, merge windows, and checkpoint intervals instead of a write per event.

#### Startup Validation

```mermaid
flowchart TD
    A["First scan after power-up or download"] --> B{"Magic number correct and Head and Count in range?"}
    B -- No --> F["Clear all records, reinitialize state, log LOG_RESET"]
    B -- Yes --> C{"Count above zero?"}
    C -- No --> G["Log POWERUP"]
    C -- Yes --> D{"Newest record SeqNo equals LastSeq?"}
    D -- No --> F
    D -- Yes --> G
    F --> G
    G --> H["Start normal logging"]
```

**Key Points**

- A log reset is itself an event. It tells the reader that earlier history may have been lost, and why.
- A `POWERUP` record makes gaps in time visible and separates the runs before and after a restart.
- Add a version number to the record layout if it can change, so storage from an older program version is not misread after a download.
- A checksum or CRC over the state and a few records increases confidence in retained data. The simple consistency checks above catch many, but not all, corruption cases.

### Reading the Log

#### HMI Paging

A pager copies a window of records to a display array, newest first, and verifies each record was stable during the copy.

```pascal
FUNCTION_BLOCK FB_LogPager
VAR_INPUT
    PageNo : INT;                         // 0 = newest page
END_VAR
VAR_IN_OUT
    Log   : ARRAY[1..C_LOG_SIZE] OF ST_LogRecord;
    State : ST_LogState;
    View  : ARRAY[1..C_PAGE] OF ST_LogRecord;
END_VAR
VAR_OUTPUT
    Rows       : INT;
    TotalPages : INT;
END_VAR
VAR
    r   : INT;
    off : INT;
    idx : INT;
    seq : UDINT;
END_VAR

TotalPages := (State.Count + C_PAGE - 1) / C_PAGE;
Rows := 0;

FOR r := 1 TO C_PAGE DO
    off := PageNo * C_PAGE + (r - 1);
    idx := F_LogIndex(State.Head, State.Count, off);
    View[r].SeqNo := 0;                    // SeqNo 0 means "blank row" to the HMI

    IF idx > 0 THEN
        seq := Log[idx].SeqNo;
        IF seq <> 0 THEN
            View[r] := Log[idx];
            IF Log[idx].SeqNo = seq THEN   // record stayed stable during the copy
                Rows := Rows + 1;
            ELSE
                View[r].SeqNo := 0;        // changed while copying, shown blank until the next refresh
            END_IF
        END_IF
    END_IF
END_FOR
```

Page-based access keeps the data volume per scan small. Avoid exposing the whole buffer as one large block to a polling HMI, since the reader may see records change while it reads.

#### HMI Presentation

- Show newest first by default and allow filtering by severity, source, code, and time range.
- Show the repeat count and the time span of merged records, for example "Peer timeout ×4, 20.0 s to 21.2 s".
- Mark records with `TimeValid = FALSE`.
- Render text from the event code through the message catalog, with parameters substituted.
- Display the counters `Overwritten`, `Filtered`, and `Merged` so users know when history was lost.

### Exporting to Higher-Level Systems

The sequence number lets a consumer read incrementally and detect loss. The exporter below presents one record at a time and advances only after the consumer acknowledges it, which gives at-least-once delivery.

```pascal
FUNCTION_BLOCK FB_LogExporter
VAR_INPUT
    Ack : BOOL;                            // consumer confirms the presented record
END_VAR
VAR_IN_OUT
    Log   : ARRAY[1..C_LOG_SIZE] OF ST_LogRecord;
    State : ST_LogState;
END_VAR
VAR_OUTPUT
    Out   : ST_LogRecord;
    Valid : BOOL;                          // TRUE while a record is presented
    Gaps  : UDINT;                         // records overwritten before they could be exported
END_VAR
VAR
    lastExported : UDINT;                  // keep retentive if exports must resume after power loss
    oldestSeq    : UDINT;
    nextSeq      : UDINT;
    idx          : INT;
    prevAck      : BOOL;
END_VAR

Valid := FALSE;

IF State.Count > 0 THEN
    oldestSeq := State.LastSeq - INT_TO_UDINT(State.Count) + 1;

    // Records between lastExported and the oldest stored record were overwritten
    IF (lastExported + 1) < oldestSeq THEN
        Gaps := Gaps + (oldestSeq - (lastExported + 1));
        lastExported := oldestSeq - 1;
    END_IF

    IF lastExported < State.LastSeq THEN
        nextSeq := lastExported + 1;
        idx := F_LogIndex(State.Head, State.Count, UDINT_TO_INT(State.LastSeq - nextSeq));
        IF idx > 0 THEN
            IF Log[idx].SeqNo = nextSeq THEN
                Out   := Log[idx];
                Valid := TRUE;
            END_IF
        END_IF
    END_IF
END_IF

IF Ack AND (NOT prevAck) AND Valid THEN
    lastExported := Out.SeqNo;
END_IF
prevAck := Ack;
```

Sequence numbers wrap only after about 4.29 billion events, which is far beyond practical use, but plan for it if the log runs for decades at a high rate.

#### Transport Options

| Transport | Typical use | Notes |
| --- | --- | --- |
| **OPC UA events or an array of structures** | SCADA, MES | Expose the log as a fixed-size array so tag browsers map it cleanly. Event-based delivery avoids polling. Support varies by controller. |
| **Syslog (RFC 5424)** | Central log servers, security tools | Priority is $PRI = 8 \cdot F + S$ with facility $F$ and severity $S$. For facility 16 (local0) and severity 3 (Error), $PRI = 131$. |
| **MQTT** | IIoT platforms | Use QoS 1 for at-least-once delivery, with the sequence number so the receiver can discard duplicates. |
| **SQL or REST insert** | Databases | Use the controller ID plus sequence number as a unique key to make inserts idempotent. |
| **CSV file on memory card** | Offline transfer | Rotate files by size or date and close files cleanly. A filesystem can corrupt on sudden power loss. |

Example MQTT payload:

```json
{
  "controller": "PLC-LINE3",
  "seq": 4,
  "utc": "2026-11-07T08:14:30.000Z",
  "timeValid": true,
  "code": 3201,
  "severity": 2,
  "source": 7,
  "p1": 0,
  "p2": 0,
  "repeat": 3,
  "lastTickMs": 21200
}
```

An illustrative mapping of the five severity levels to the OPC UA severity range of 1 to 1000 is Debug 100, Info 200, Warning 400, Error 700, Critical 900. Choose values to match the alarm-management policy.

#### Store-and-Forward

- Hold unsent records until acknowledged, up to the buffer capacity.
- If the link is down longer than the buffer retains, the exporter reports the loss through `Gaps`, and a "records lost" event is raised so the loss is visible downstream.
- The receiver treats the pair (controller ID, sequence number) as the key and ignores repeats.
- Store `lastExported` in retentive memory when the export must resume correctly after a restart.

### Diagnostics from Modules and Networks

Most controllers expose diagnostic status for I/O modules, devices, and networks. The logger turns changes in these statuses into events.

| Source | Typical diagnostics | Logging approach |
| --- | --- | --- |
| **Analog input modules** | Wire break, short circuit, over-range, under-range | Slot per channel or per module with the channel as a parameter |
| **Digital modules** | Short circuit, load voltage missing, overtemperature | Slot per module |
| **Remote I/O and drives** | Module missing, parameter error, device fault code | Slot per device, with the vendor fault code as a parameter |
| **PROFINET devices** | Channel diagnosis appears and disappears, device offline | Log both transitions, with the diagnosis code as a parameter |
| **EtherNet/IP connections** | Connection timeout, connection restored | Log the transition and the connection identifier |
| **EtherCAT** | State machine error, lost frames, working counter mismatch | Log state changes with the reported status code |
| **Power supply** | Undervoltage, battery low | Log with the measured value as a parameter |

Names, status bits, and the access method differ by vendor, so consult the platform documentation. Log both the appearance and disappearance of a diagnostic condition, because the duration of a fault often points to the cause, for example a loose connector versus a failed sensor.

### Correlating Events

#### Cascades and First Out

When one component fails, downstream equipment often trips within milliseconds to seconds. **First out detection** identifies the first fault in a related group, using the earliest raw-edge timestamp, because that fault is the most likely origin of the cascade. The event log supports this by storing a monotonic tick and a sequence number with every record.

- Record the raw-edge tick as the event tick, not the time the fault finished debouncing. A fault with a long debounce time can otherwise appear to follow one with a short debounce time that actually started later.
- Where a record is flagged as the first out, pass that fact as a parameter or store a dedicated event code.
- Static cause maps tag consequential faults. Pass the parent fault ID as a parameter so viewers can group children under their cause.

#### Process Snapshots

A fault code alone often does not explain why something failed. A **freeze-frame** is a short recording of key analog values around a trigger. The log record carries the event identity, and the snapshot buffer carries the values. Link them with the sequence number of the triggering record. Keep `Param1` and `Param2` for the one or two most informative values, such as the measured value and the limit.

### Audit Trail

An audit trail answers who changed what and when. It is treated as a separate stream from fault events, with different retention and protection.

| Action | Information to record |
| --- | --- |
| Program download or online change | Time, source, program identifier |
| Mode change (RUN, STOP, test) | Time, previous and new mode, requesting source |
| Forced I/O enabled or removed | Tag identifier, forced value |
| Parameter or setpoint change | Parameter identifier, old and new value |
| Bypass or override | Interlock identifier, start, end, authorizing user |
| Alarm acknowledge and reset | Alarm identifier, user |
| Login and logout | User identifier, outcome |

**Key Points**

- Store old and new values so a change can be reviewed and reversed.
- Where regulations require an audit trail (for example electronic records in regulated industries), implement it according to the applicable rules, usually off-controller and with access control.
- Protect the log from modification: the HMI and external systems read only, and only the logger writes. Forward critical entries off-box promptly, because an event log inside the controller that an attacker or user can clear is weak evidence. A chained checksum, where each record includes a hash of the previous one, can make tampering evident [Inference: effectiveness depends on key handling and runtime support].
- Do not record secrets such as passwords or keys.

### Chatter, Floods, and Throttling

| Technique | Description | Where applied |
| --- | --- | --- |
| **Debounce** | On-delay at the signal rejects noise | At the input, before the slot |
| **Merge identical events** | Count repeats in one record | In the logger, as shown |
| **Severity filter** | Drop low-severity events at runtime | In the logger, never for Error or Critical |
| **Chatter meta-event** | One "source is chattering" event once a threshold is exceeded | Per source, with a counter and a time window |
| **Tiered buffers** | A small protected buffer for Critical events and a larger general buffer | When critical events must not be pushed out |
| **Rate limit** | Maximum records per second per source | For sources that cannot be debounced |
| **Occurrence counters** | A retentive count per event code | Cheap, survives buffer wrap, useful for reliability analysis |

Keep per-code occurrence counters even when records are merged or overwritten. They reveal chronic problems that a short buffer forgets.

### Platform Notes

The facilities below exist on common platforms, but names, capacity, and behavior vary by CPU family and firmware. Verify them against the vendor documentation.

| Platform | Facilities worth evaluating |
| --- | --- |
| Siemens S7-1200/1500 | CPU diagnostic buffer viewable in the engineering tool and the CPU web server, with capacity and retention depending on the CPU. `Gen_UsrMsg` can write user entries to the diagnostic buffer on supported CPUs. `Program_Alarm` for alarms. Diagnostic instructions such as `DeviceStates` and `ModuleStates`. Data logs (`DataLogCreate`, `DataLogWrite`) write records to files on supported CPUs. |
| Rockwell Logix | Controller major and minor fault records, readable with `GSV`. Module fault codes and entry status through the module object. `ALMD` and `ALMA` alarm instructions with timestamps. FactoryTalk Alarms and Events and FactoryTalk Diagnostics for server-side logging. Newer controller families may add further event logging, so check the firmware documentation. |
| CODESYS-based | A runtime logger component records runtime and application messages, with library functions for application entries. Availability and storage depend on the runtime and vendor. |
| Beckhoff TwinCAT 3 | TwinCAT EventLogger with event classes and severity levels, localized message text, and access from the PLC and the HMI. |
| Other vendors | Many controllers provide an event history function under various names, usually with a fixed capacity and a viewer in the engineering tool. |

Where a controller has a built-in diagnostic buffer, use it for system events and keep the application log for equipment and process events. Duplicating system events in the application log adds little and consumes memory.

### Testing and Validation

| Test | Method | Expected result |
| --- | --- | --- |
| Single event | Toggle one slot | One raise record, one clear record if configured |
| Burst | Raise all slots in one scan | One record per slot, none lost, order by slot index |
| Wrap-around | Generate more than `C_LOG_SIZE` events | Oldest overwritten, `Overwritten` increments, sequence numbers continue |
| Newest-first indexing | Read offsets 0 to Count-1 | Strictly descending sequence numbers |
| Merge window | Repeat an identical event within `DedupMs` | One record, repeat count increments |
| Merge boundary | Repeat just after `DedupMs` | A new record |
| Severity filter | Set minimum severity to Warning, log Info and Error | Info filtered and counted, Error always written |
| Power cycle, valid storage | Cycle power with retained log | Records intact, `POWERUP` appended |
| Power cycle, corrupted storage | Corrupt the magic number or state in a test | Log cleared, `LOG_RESET` and `POWERUP` recorded |
| Mid-write consistency | Read from a second task during heavy logging | No record accepted with `SeqNo` 0 or a changed `SeqNo` |
| Clock step | Set the controller clock forward and back | Clock step event with the signed step size |
| Time quality | Start without clock synchronization | `TimeValid` FALSE until synchronized |
| Exporter handshake | Withhold and then give acknowledgments | No record skipped, the same record re-presented until acknowledged |
| Export gap | Stop the consumer until the buffer wraps | `Gaps` reports the lost count and a loss event is raised |
| Chatter | Toggle a source rapidly | Records merged, no buffer flood, chatter indication |
| Scan-time impact | Measure scan time with a full burst | Increase within the budget |
| Audit | Change a parameter and force an input | Entries with old and new values |
| Download behavior | Download the program with retained data | Behavior matches the retention design, validated at startup |

Re-run the tests after changes to buffer size, record layout, task configuration, or the platform firmware.

### Common Pitfalls

- **Using wall-clock time for ordering.** Clock synchronization can step time backwards. Order by sequence number.
- **Several tasks writing one buffer.** Corrupts the head pointer or interleaves fields. Use one writer.
- **Logging every scan.** Fills the buffer with duplicates. Log transitions only.
- **Strings in every record.** Wastes memory and scan time. Store codes and format text in the HMI.
- **Unbounded flash writes.** Chatter wears out flash. Merge, rate-limit, and checkpoint.
- **Trusting retained data blindly.** A download, battery failure, or layout change can leave garbage. Validate with a magic number and consistency checks.
- **Letting filters drop critical events.** Severity filters must never hide Error or Critical entries.
- **Silent loss.** If records are overwritten, filtered, or merged without counters, readers assume the history is complete. Expose the loss counters.
- **Debounced timestamps for cascades.** Use raw-edge ticks to determine order.
- **Reading the log in large uncontrolled blocks.** A reader can see half-written records. Use page reads with a stability check.
- **Reusing event codes with changed meaning.** Historical records become misleading. Retire codes, never repurpose them.
- **Logging secrets or personal data.** Keep parameters to technical values.
- **Treating the controller log as an archive.** Ring buffers overwrite. Forward important events to a durable store.
- **Mixing diagnostics into safety logic.** Logging is a diagnostic function. Keep it separate from safety functions and do not let it interfere with safety-rated logic.
- **Forgetting that the tick restarts.** After a power cycle only the sequence number and wall clock span the gap.

**Conclusion**

Diagnostic buffers and event logs convert a stopped machine from a puzzle into a timeline. The controller's own diagnostic buffer explains system and module behavior, while a program-owned event log carries equipment, process, and operator events. A robust design uses a fixed-size ring buffer with a single writer, a monotonic sequence number as the authority on order, dual timestamps with a time-quality flag, and a commit marker so readers never accept half-written records. Event slots, a severity filter that never hides Error or Critical, merging of identical events, and per-code counters keep bursts and chatter under control. Persistence needs startup validation and wear-aware writes. Export with sequence-based, acknowledged delivery lets HMI, SCADA, syslog, MQTT, and database consumers read incrementally and detect loss. An audit trail with old and new values, protected from modification, completes the picture. Verifying the behavior by testing burst, wrap-around, power-cycle, corruption, and export-gap cases keeps the log trustworthy when it is needed most.

**Related Topics**

- Fault logging and first out detection
- Alarm management lifecycle and alarm rationalization (ISA-18.2 / IEC 62682)
- Sequence of Events (SOE) modules and time synchronization (NTP, PTP, IRIG-B)
- Retentive memory and persistent data handling
- Trace and data logging for commissioning and analysis
- OPC UA Alarms and Conditions and event subscriptions
- Syslog and MQTT integration for industrial logging
- Audit trails, access control, and industrial cybersecurity (IEC 62443)
- Process snapshots (freeze-frame) and condition monitoring
- Historian integration and long-term event archiving
## Data Logging


### Overview

Data logging is the systematic capture of process values, events, states, and diagnostic information from a PLC, with a timestamp, so they can be stored, retrieved, analyzed, and reported later. A PLC scans its inputs and updates its outputs continuously, but its working memory only holds the current state. Logging turns that transient state into a persistent record that supports troubleshooting, quality records, production reporting, energy management, regulatory compliance, and predictive maintenance.

In a PLC-based system, logging can happen at several layers:

- **In the PLC:** The controller samples, filters, timestamps, buffers, and optionally writes records to its own storage (memory card, internal flash, or retentive memory).
- **At the edge or gateway:** A small computer or protocol gateway collects data from the PLC and forwards it.
- **At the supervisory layer:** SCADA or a data historian polls or subscribes to PLC tags and stores them in a time-series database.

**Key Points**

- A log is only as trustworthy as its timestamps, its sampling strategy, and its handling of gaps, so design these first and pick the storage technology second.
- Choose the trigger strategy per signal: periodic, on-change (exception-based), event-triggered, or high-speed triggered capture.
- Use a buffer inside the PLC so that a slow or unavailable storage destination never stalls the control program or silently loses data.
- Every record should carry a source identifier, a UTC timestamp, a value, a quality indicator, and ideally a sequence number so that gaps and duplicates can be detected downstream.
- File and database operations are slow compared with a scan cycle. Run them asynchronously, with a request/done/error handshake, and keep them out of time-critical tasks.
- Size storage and media endurance with a calculation, and plan retention, rotation, backup, and access control.
- Capabilities and instruction names differ between vendors, models, and firmware versions. Check the platform documentation before relying on any specific feature.

### Foundational Concepts

Terms used throughout this item:

- **Tag:** A named PLC variable (for example, a tank level or a motor run state) that can be read by logging logic or external clients.
- **Scan cycle:** The repeating sequence in which the PLC reads inputs, executes the program, and writes outputs. Its duration is the scan time.
- **Retentive memory:** PLC memory that keeps its content across power cycles or stop/run transitions. The technology (battery-backed RAM, FRAM, or flash) depends on the model.
- **Data historian:** A time-series database optimized for storing, compressing, and retrieving large volumes of timestamped process data.
- **OPC UA:** A platform-independent industrial communication standard that exposes PLC data as typed nodes with value, quality status, and timestamps.
- **MQTT:** A lightweight publish/subscribe messaging protocol commonly used to move telemetry from edge devices to brokers and cloud systems.
- **Deadband (exception filtering):** A threshold on how much a value must change from the last logged value before a new record is written.
- **Store-and-forward:** Buffering records locally while a destination is unavailable and delivering them once it returns.
- **Data quality:** An indicator accompanying a value that states whether it is good, uncertain, or bad (for example, sensor fault or communication loss).

### Purposes of Data Logging

| Purpose | What is logged | Typical retention |
| --- | --- | --- |
| Troubleshooting and root-cause analysis | Process values, states, and alarms around a fault | Days to months |
| Production and OEE reporting | Part counts, cycle times, downtime reasons | Months to years |
| Quality and batch records | Setpoints, actuals, recipe data, lot identifiers | Often years, per quality rules |
| Regulatory and environmental compliance | Emissions, effluent, temperatures, critical parameters | Set by regulation and site policy |
| Energy and utilities management | Power, flow, consumption totals | Years |
| Predictive maintenance | Vibration, temperature, motor current, run hours | Months to years |
| Process optimization and analytics | High-resolution process history | Varies |
| Audit and security | Operator actions, parameter changes, logins | Per policy |

### What Gets Logged

| Data category | Examples | Natural trigger |
| --- | --- | --- |
| Analog process values | Temperature, pressure, level, flow | Periodic or on-change with deadband |
| Digital states | Pump running, valve open, mode | On-change |
| Counters and totals | Production count, energy kWh | Periodic, or at end of cycle or shift |
| Alarms and events | Alarm active/acknowledged/cleared, trips | Event |
| Batch or cycle records | One record per product, recipe, or machine cycle | End-of-cycle event |
| Setpoints and parameter changes | Operator edits, recipe downloads | Event (include old value, new value, and source) |
| Diagnostics | Scan time, CPU load, memory use, communication errors | Periodic or on-threshold |
| Waveform or trace data | Fast motion, vibration, or signal captures | Triggered high-speed capture |

### Data Path

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" role="img" aria-label="PLC data logging data path">
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">PLC Data Logging Data Path (svg_diagram)</text>
<rect x="20" y="130" width="110" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="75" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Sensors and</text>
<text x="75" y="178" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Actuators</text>
<rect x="170" y="60" width="280" height="220" rx="10" fill="none" stroke="#1565c0" stroke-width="2" stroke-dasharray="6,4" />
<text x="310" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1565c0">PLC</text>
<rect x="190" y="95" width="240" height="44" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="310" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">I/O Scan and Control Program</text>
<rect x="190" y="150" width="240" height="44" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="310" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Logging Task</text>
<text x="310" y="185" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">filter, timestamp, quality, sequence</text>
<rect x="190" y="205" width="240" height="56" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="310" y="228" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Ring Buffer</text>
<text x="310" y="244" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">store-and-forward queue</text>
<rect x="490" y="70" width="120" height="60" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="550" y="97" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Memory Card</text>
<text x="550" y="113" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">CSV / log files</text>
<rect x="490" y="180" width="120" height="60" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="550" y="206" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Edge Gateway</text>
<text x="550" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">OPC UA / MQTT</text>
<rect x="650" y="110" width="110" height="90" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="705" y="148" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Historian /</text>
<text x="705" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">SQL Database</text>
<rect x="650" y="250" width="110" height="50" rx="8" fill="#fff8e1" stroke="#f9a825" />
<text x="705" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Reports and</text>
<text x="705" y="288" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Analytics</text>
<line x1="130" y1="165" x2="168" y2="165" stroke="#444" stroke-width="1.5" marker-end="url(#arrlog)" />
<line x1="450" y1="100" x2="488" y2="100" stroke="#444" stroke-width="1.5" marker-end="url(#arrlog)" />
<line x1="450" y1="210" x2="488" y2="210" stroke="#444" stroke-width="1.5" marker-end="url(#arrlog)" />
<line x1="610" y1="210" x2="648" y2="180" stroke="#444" stroke-width="1.5" marker-end="url(#arrlog)" />
<line x1="610" y1="100" x2="648" y2="130" stroke="#444" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arrlog)" />
<line x1="705" y1="200" x2="705" y2="248" stroke="#444" stroke-width="1.5" marker-end="url(#arrlog)" />
<text x="640" y="82" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#222">file transfer</text>
</svg>

### Logging Architectures

```mermaid
flowchart LR
    PLC["PLC logging task and ring buffer"]
    PLC --> A["A: Local files on memory card"]
    PLC --> B["B: PLC writes directly to SQL database"]
    PLC --> C["C: Edge gateway pulls via OPC UA"]
    PLC --> D["D: PLC publishes via MQTT"]
    PLC --> E["E: SCADA or historian polls tags"]
    A --> F["Manual or scheduled file retrieval"]
    B --> G[("SQL database")]
    C --> H[("Time-series store")]
    D --> I["MQTT broker"]
    I --> H
    E --> J[("Historian")]
    F --> G
```

| Architecture | Strengths | Limitations |
| --- | --- | --- |
| **A. Local files (memory card, internal storage)** | Simple, no network needed, survives network outages | Limited capacity, manual or scripted retrieval, media wear and corruption risk |
| **B. PLC-to-database (SQL)** | Direct, queryable, no middle tier | Needs a controller or library that supports it, credentials in the PLC, network dependence, load on the PLC |
| **C. Edge gateway (OPC UA client)** | Offloads work from the PLC, flexible filtering and buffering | Additional hardware and software to maintain; data between polls is not seen unless the PLC buffers it |
| **D. MQTT publish** | Efficient, good for cloud and many devices, built-in delivery levels | Needs a broker, payload design, and security setup |
| **E. SCADA or historian polling** | Mature tooling, compression, trending, reporting | Resolution limited by poll rate, so fast events need PLC-side capture |

Many real systems combine them: the PLC keeps a short local buffer and file log as a safety net, while a historian provides long-term storage and reporting.

### Platform Capabilities

The mechanisms below are typical examples. They vary by model, firmware, and licensing, so verify against current vendor documentation.

| Platform family | Typical logging mechanisms |
| --- | --- |
| Siemens S7-1200 / S7-1500 | Data log instructions that create and write CSV-format log files in the CPU's storage; a trace function for high-speed signal capture; Web server access for download |
| Rockwell Logix controllers | Commonly rely on external software (historian or HMI data logging) or user-built array buffers; some legacy families offered a built-in data log instruction |
| CODESYS-based runtimes | Trace recording, file-access libraries, and, depending on the runtime and add-ons, database or MQTT libraries |
| Beckhoff TwinCAT | Scope tool for high-speed capture, optional database and IoT communication functions for SQL and MQTT targets |
| Omron NX/NJ | Data trace, memory-card file operations, and on some CPU units a direct database connection function |
| Mitsubishi MELSEC iQ-R/iQ-F | Data logging function configured in the engineering tool, writing to an SD card (model-dependent) |
| Many small PLCs and compact controllers | Simple file write libraries or fixed-size retentive arrays |

When a platform has no built-in logger, the ring buffer pattern in the implementation section below is a portable way to build one.

### Logging Triggers and Strategies

| Strategy | Description | Best for | Watch out for |
| --- | --- | --- | --- |
| **Periodic (time-based)** | A record every fixed interval | Trends, totals, regulatory records needing regular intervals | Storage growth; interval drift if timing relies on scan jitter |
| **On-change (exception-based)** | Record when the value moves more than a deadband from the last logged value | Slowly varying analogs, digital states | Gaps look like missing data unless a heartbeat is also logged |
| **Heartbeat** | Force a record after a maximum interval even if unchanged | Proving a signal is alive; supporting interpolation | Choose the interval from the reporting need |
| **Event-triggered** | Record on an alarm, trip, state transition, or operator action | Fault analysis, audit trails | Capture context (values before and after) as well as the event |
| **Cycle or batch-end** | One record summarizing a machine cycle or batch | Production traceability | Ensure the record is written even if the cycle aborts |
| **Triggered high-speed capture** | Fast sampling around a trigger with pre-trigger history | Short transients, motion, vibration | Memory use and transfer after capture |
| **Quality-change** | Record whenever a signal's quality flips | Diagnosing sensor and communication faults | Avoid flooding if quality chatters |

Exception-based logging combines several of these rules. The decision logic for one signal follows this flow:

```mermaid
flowchart TD
    A["New sample"] --> B{"First sample after enable?"}
    B -->|Yes| R1["Log: reason initial"]
    B -->|No| C{"Quality changed?"}
    C -->|Yes| R2["Log: reason quality"]
    C -->|No| D{"Periodic mode?"}
    D -->|Yes| E{"Period elapsed?"}
    E -->|Yes| R3["Log: reason periodic"]
    E -->|No| X["No record"]
    D -->|No| F{"Min interval elapsed AND change at or above deadband?"}
    F -->|Yes| R4["Log: reason change"]
    F -->|No| G{"Max interval elapsed?"}
    G -->|Yes| R5["Log: reason heartbeat"]
    G -->|No| X
```

### Sampling and Timing Fundamentals

#### Sampling rate

A sampled signal with highest frequency component $f_{max}$ must be sampled at

$$f_s \ge 2 f_{max}$$

to be reconstructable (the Nyquist criterion). Sampling slower causes aliasing, in which fast behavior appears as a false slower pattern. As a common rule of thumb, sample at roughly 5 to 10 times the fastest dynamics that matter for the analysis. For slow thermal or level signals, 1 to 10 seconds is often enough. For vibration or motion, rates in the kilohertz range require dedicated capture or trace functions rather than ordinary scan-by-scan logging.

#### Scan-time effect

A logging task running in the cyclic program can only sample once per scan, so the effective rate is limited by the scan time $T_{scan}$:

$$f_{s,max} = \frac{1}{T_{scan}}$$

If the logging runs in a slower periodic task of period $T_{task}$, then $f_{s,max} = 1/T_{task}$. Timestamp jitter of up to one task period is normal unless the platform provides hardware time-stamping or time-triggered capture.

#### Time-weighted averages for on-change data

On-change data is a step function held at each value until the next record. Averaging the raw rows overweights busy periods. A time-weighted average over a window is:

$$\bar{x} = \frac{\sum_{i} x_i \, \Delta t_i}{\sum_{i} \Delta t_i}$$

where $x_i$ is the $i$-th held value and $\Delta t_i$ is the time it was held within the window.

#### Compression ratio

The effectiveness of exception filtering is

$$CR = \frac{N_{raw}}{N_{stored}}$$

where $N_{raw}$ is the number of samples without filtering and $N_{stored}$ the number actually recorded. A larger deadband raises $CR$ but loses detail, so choose it from the accuracy of the instrument (for example, a fraction of the sensor's accuracy) and from what the analysis needs.

### Record Design

A well-designed record can be understood without the PLC program in front of you.

| Field | Purpose | Notes |
| --- | --- | --- |
| Sequence number | Detect gaps, duplicates, and reordering | Monotonic counter; keep it retentive if continuity across restarts matters |
| Timestamp | When the value was sampled | UTC, millisecond resolution where possible |
| Tag identifier | Which signal | A stable numeric ID plus a name in a lookup table keeps records compact |
| Value | The measurement | Store engineering units, and keep unit and scaling in the tag dictionary |
| Quality | Trustworthiness | Good, uncertain, bad |
| Reason code | Why the record was written | Periodic, change, heartbeat, event, quality |
| Context (optional) | Batch ID, recipe, shift, operator | Needed for traceability |

**Example reason codes used in this item**

| Code | Meaning |
| --- | --- |
| 1 | Initial value after enable |
| 2 | Periodic |
| 3 | Change beyond deadband |
| 4 | Heartbeat (max interval) |
| 5 | Quality change |

**Example CSV log output**

```text
seq,ts_utc,tag_id,value,quality,reason
10451,2026-11-17T04:04:11.254Z,1,84.62,0,3
10452,2026-11-17T04:04:12.254Z,2,31.05,0,3
10453,2026-11-17T04:04:19.870Z,1,85.41,0,3
10454,2026-11-17T04:05:11.254Z,2,31.05,0,4
10455,2026-11-17T04:05:30.002Z,1,,128,5
```

The last row shows a bad-quality record with an empty value, which preserves the fact that the signal was unavailable rather than silently dropping it.

**Tag dictionary (separate, versioned table)**

```text
tag_id,name,description,units,range_min,range_max,deadband,min_interval_ms,max_interval_ms
1,T101.Level,Tank 101 level,%,0,100,0.5,1000,60000
2,T101.Temp,Tank 101 temperature,degC,0,150,0.2,1000,60000
```

Keeping the dictionary versioned means that when a deadband, unit, or scaling changes, historical records can still be interpreted correctly.

### Timestamping

- **Use UTC for storage.** Convert to local time only for display. Local time with daylight-saving changes creates duplicate and missing hours.
- **Stamp at the source.** Stamping in the PLC (or the I/O module, where supported) is more accurate than stamping when a higher-level system polls, which can shift the time by the poll interval or more.
- **Synchronize clocks.** PLCs, gateways, and servers should share a time source. NTP typically achieves millisecond-level agreement on a local network, and PTP (IEEE 1588) can achieve much better with suitable hardware. Actual accuracy depends on the network and devices.
- **Handle clock steps.** A clock correction can move time backward or forward. Logging logic should not assume that time increases monotonically. The sequence number provides the true ordering.
- **Record both times when useful.** The sample time and the time the record was written to its destination differ when buffering is used, and the difference is a useful health metric.

### Implementation Example: Buffered Logger in IEC 61131-3 Structured Text

The following example is a vendor-neutral logging framework made of four parts: a record type, a per-signal filter, a ring buffer, and an exporter state machine. The exporter handles the request/done/error handshake of whichever platform-specific block writes the data (a file write, a database insert, or an MQTT publish). Platform-specific items (the UTC time function, the export block, retentive declarations) are marked in comments. Data-type support such as `ULINT` varies by platform.

#### Record type

```iecst
TYPE T_LogRecord :
STRUCT
    Seq     : UDINT;    // Assigned by the ring buffer on insertion
    UtcMs   : ULINT;    // Unix epoch time in milliseconds (UTC)
    TagId   : UINT;     // Key into the tag dictionary
    Value   : REAL;
    Quality : BYTE;     // 16#00 good, 16#40 uncertain, 16#80 bad (convention used here)
    Reason  : BYTE;     // 1 initial, 2 periodic, 3 change, 4 heartbeat, 5 quality
END_STRUCT
END_TYPE
```

#### Per-signal filter

```iecst
FUNCTION_BLOCK FB_LogChannel
VAR_INPUT
    Enable        : BOOL;
    TagId         : UINT;
    Value         : REAL;
    Quality       : BYTE;
    UtcMs         : ULINT;       // Current UTC time in ms (platform-specific source)
    Deadband      : REAL;        // Engineering units
    MinIntervalMs : ULINT;       // Minimum spacing between records (or the period in periodic mode)
    MaxIntervalMs : ULINT;       // Heartbeat interval (exception mode)
    Periodic      : BOOL;        // TRUE = fixed-period logging, FALSE = exception logging
END_VAR
VAR_OUTPUT
    Trigger : BOOL;              // One-call pulse: a record is ready in Rec
    Rec     : T_LogRecord;
END_VAR
VAR
    Init    : BOOL;
    LastVal : REAL;
    LastQ   : BYTE;
    LastMs  : ULINT;
    Elapsed : ULINT;
    Reason  : BYTE;
END_VAR

Trigger := FALSE;
Reason  := 0;

IF NOT Enable THEN
    Init := FALSE;               // Re-initialize when re-enabled
    RETURN;
END_IF;

IF NOT Init THEN
    Reason := 1;
ELSE
    IF UtcMs >= LastMs THEN
        Elapsed := UtcMs - LastMs;
    ELSE
        Elapsed := MaxIntervalMs;    // Clock stepped backwards: force a record
    END_IF;

    IF Quality <> LastQ THEN
        Reason := 5;
    ELSIF Periodic THEN
        IF Elapsed >= MinIntervalMs THEN
            Reason := 2;
        END_IF;
    ELSIF (Elapsed >= MinIntervalMs) AND (ABS(Value - LastVal) >= Deadband) THEN
        Reason := 3;
    ELSIF Elapsed >= MaxIntervalMs THEN
        Reason := 4;
    END_IF;
END_IF;

IF Reason <> 0 THEN
    Trigger     := TRUE;
    Rec.Seq     := 0;            // Assigned by the ring buffer
    Rec.UtcMs   := UtcMs;
    Rec.TagId   := TagId;
    Rec.Value   := Value;
    Rec.Quality := Quality;
    Rec.Reason  := Reason;

    LastVal := Value;
    LastQ   := Quality;

    // Grid-aligned periodic logging avoids cumulative drift
    IF (Reason = 2) AND (Elapsed < 2 * MinIntervalMs) THEN
        LastMs := LastMs + MinIntervalMs;
    ELSE
        LastMs := UtcMs;
    END_IF;
    Init := TRUE;
END_IF;
```

The deadband is applied against the last *logged* value, not the previous sample. Comparing with the previous sample would let a slow drift pass without ever being recorded.

#### Ring buffer

```iecst
FUNCTION_BLOCK FB_LogRing
VAR_INPUT
    Push  : BOOL;                // TRUE for one call = append Rec
    Rec   : T_LogRecord;
    Pop   : BOOL;                // TRUE for one call = discard the oldest record
    Clear : BOOL;
END_VAR
VAR_OUTPUT
    Oldest   : T_LogRecord;      // Record at the read pointer
    Count    : UINT;
    Empty    : BOOL;
    Full     : BOOL;
    Overruns : UDINT;            // Records discarded because the buffer was full
END_VAR
VAR CONSTANT
    CAP : UINT := 1024;          // Must equal the array size below
END_VAR
VAR                              // Declare retentive if the buffer must survive power loss (platform-specific)
    Buf    : ARRAY[0..1023] OF T_LogRecord;
    Wr     : UINT;
    Rd     : UINT;
    SeqCtr : UDINT;
END_VAR

IF Clear THEN
    Wr := 0; Rd := 0; Count := 0;
END_IF;

IF Push THEN
    IF Count = CAP THEN          // Buffer full: drop the oldest and count it
        Rd       := (Rd + 1) MOD CAP;
        Count    := Count - 1;
        Overruns := Overruns + 1;
    END_IF;
    SeqCtr      := SeqCtr + 1;
    Buf[Wr]     := Rec;
    Buf[Wr].Seq := SeqCtr;
    Wr          := (Wr + 1) MOD CAP;
    Count       := Count + 1;
END_IF;

IF Pop AND (Count > 0) THEN
    Rd    := (Rd + 1) MOD CAP;
    Count := Count - 1;
END_IF;

Oldest := Buf[Rd];
Empty  := (Count = 0);
Full   := (Count = CAP);
```

Dropping the oldest records on overflow keeps the most recent data and makes the loss visible through `Overruns` and through gaps in `Seq`. Some applications prefer the opposite policy (keep the oldest, drop new), so make the choice deliberate.

#### Exporter state machine

```iecst
FUNCTION_BLOCK FB_LogExporter
VAR_INPUT
    HasData    : BOOL;           // Ring buffer is not empty
    OpDone     : BOOL;           // DONE from the platform export block
    OpError    : BOOL;           // ERROR from the platform export block
    RetryDelay : TIME := T#5S;
END_VAR
VAR_OUTPUT
    OpReq      : BOOL;           // REQ to the platform export block (held until DONE or ERROR)
    PopRec     : BOOL;           // One-call pulse: remove the oldest record from the ring
    ErrCount   : UDINT;          // Consecutive failures
    Healthy    : BOOL;
END_VAR
VAR
    St       : INT := 0;
    tonRetry : TON;
END_VAR

PopRec := FALSE;

CASE St OF
    0:  // Idle
        OpReq := FALSE;
        IF HasData THEN
            St := 10;
        END_IF;
    10: // Request export of the oldest record
        OpReq := TRUE;
        St    := 20;
    20: // Wait for the platform block to finish
        IF OpDone THEN
            OpReq    := FALSE;
            PopRec   := TRUE;
            ErrCount := 0;
            St       := 5;
        ELSIF OpError THEN
            OpReq    := FALSE;
            ErrCount := ErrCount + 1;
            St       := 30;
        END_IF;
    5:  // Settle for one scan so the ring buffer reflects the pop
        St := 0;
    30: // Back-off before retrying
        tonRetry(IN := TRUE, PT := RetryDelay);
        IF tonRetry.Q THEN
            tonRetry(IN := FALSE);
            St := 0;
        END_IF;
END_CASE;

Healthy := (ErrCount = 0);
```

A fixed retry delay is shown for clarity. Exponential back-off with an upper limit reduces load on a failing destination.

#### Putting it together

```iecst
PROGRAM PRG_Logger
VAR
    Ch    : ARRAY[1..2] OF FB_LogChannel;
    Ring  : FB_LogRing;
    Exp   : FB_LogExporter;
    i     : INT;
    UtcMs : ULINT;
    ExportDone  : BOOL;
    ExportError : BOOL;
END_VAR

UtcMs := 0;   // Replace with the platform's UTC-in-milliseconds source

Ch[1](Enable := TRUE, TagId := 1, Value := T101_Level, Quality := T101_LevelQ,
      UtcMs := UtcMs, Deadband := 0.5, MinIntervalMs := 1000,
      MaxIntervalMs := 60000, Periodic := FALSE);
Ch[2](Enable := TRUE, TagId := 2, Value := T101_Temp, Quality := T101_TempQ,
      UtcMs := UtcMs, Deadband := 0.2, MinIntervalMs := 1000,
      MaxIntervalMs := 60000, Periodic := FALSE);

// One call per channel: each call appends at most one record
FOR i := 1 TO 2 DO
    Ring(Push := Ch[i].Trigger, Rec := Ch[i].Rec, Pop := FALSE, Clear := FALSE);
END_FOR;

Exp(HasData := NOT Ring.Empty, OpDone := ExportDone, OpError := ExportError);

// Final call applies the pop requested by the exporter and refreshes outputs
Ring(Push := FALSE, Rec := Ch[1].Rec, Pop := Exp.PopRec, Clear := FALSE);

// Platform-specific export (pseudocode):
// PlatformWrite(REQ := Exp.OpReq, DATA := Ring.Oldest, DONE => ExportDone, ERROR => ExportError);
```

**Notes and caveats**

- Calling one function block instance several times in a scan is permitted in IEC 61131-3 but is handled differently by some engineering tools. Verify the behavior on the target platform, or use a dedicated routine per push.
- The exporter provides at-least-once delivery. If power fails after a record is written but before it is removed from the buffer, it can be exported again after restart. The sequence number lets the destination discard the duplicate.
- Whether the ring buffer survives a restart depends on how the array is declared (retentive or not) and on the retentive memory technology. Frequent writes to flash-based retentive memory can exceed its endurance, so check the CPU documentation.
- Place the logging and export routines in a lower-priority task than the time-critical control logic.

### Buffering, Store-and-Forward, and Delivery Guarantees

A destination (card, network share, database, broker) can be slow, full, or offline. The ring buffer decouples sampling from delivery so that the control program never waits for storage.

The buffer must hold enough records to ride out an expected outage:

$$N_{buf} = R_{rec} \cdot T_{outage}$$

where $R_{rec}$ is the average number of records generated per second and $T_{outage}$ is the longest outage to be tolerated. Add a safety margin, because event bursts (such as an alarm flood) raise the rate well above the average.

| Delivery semantic | Behavior | Consequence |
| --- | --- | --- |
| At-most-once | Send once, no retry | Possible loss, no duplicates |
| At-least-once | Retry until acknowledged | No loss, possible duplicates (deduplicate by key) |
| Exactly-once | Needs transactional support end-to-end | Complex; usually approximated with at-least-once plus idempotent writes |

For MQTT, the quality-of-service levels (0, 1, 2) correspond roughly to at-most-once, at-least-once, and exactly-once between client and broker, but delivery across the whole chain still depends on how each hop is configured. Idempotent writes, such as an insert that ignores a record with an existing key, make at-least-once delivery safe.

Expose buffer health as tags: fill percentage, overrun count, consecutive error count, and oldest-record age. These feed diagnostic alarms so that a failing logger is noticed before data is lost.

### File-Based Logging Practices

- **Naming and rotation:** Rotate files by time (daily) or size, and include date and device in the name (for example, `LINE2_20261117.csv`). Rotating limits the damage from a corrupted file and keeps files a manageable size.
- **Header row:** Write a header once per file and keep the column order stable. Change the format by creating a new file version rather than altering existing columns.
- **Open, write, close discipline:** Keep a file open only as long as needed, and close it cleanly. Files left open at power loss are the commonest source of corruption. Some platforms offer flush functions to limit the exposure.
- **Batch small writes:** Writing one line at a time to flash media is inefficient and increases wear. Accumulate records in memory and write them in blocks, while accepting that the unflushed block is at risk if power fails.
- **Capacity management:** Monitor free space, delete or archive the oldest files on a retention schedule, and raise an alarm before the card fills. Define the behavior on full storage (stop, or overwrite the oldest).
- **Atomic hand-off:** When another system collects files, write to a temporary name and rename on completion, so the collector never reads a half-written file.
- **Media quality:** Use industrial-grade memory cards or storage rated for the temperature range and write endurance, as recommended by the PLC vendor.

### External Collection Example

#### Database schema

The following SQL is written for PostgreSQL. The same structure works with other relational databases with minor syntax changes.

```sql
CREATE TABLE tag_dictionary (
    tag_id      INTEGER PRIMARY KEY,
    name        TEXT NOT NULL UNIQUE,
    description TEXT,
    units       TEXT,
    deadband    DOUBLE PRECISION
);

CREATE TABLE tag_log (
    tag_id   INTEGER      NOT NULL REFERENCES tag_dictionary(tag_id),
    ts_utc   TIMESTAMPTZ  NOT NULL,
    value    DOUBLE PRECISION,
    quality  SMALLINT     NOT NULL,
    reason   SMALLINT     NOT NULL,
    seq      BIGINT,
    PRIMARY KEY (tag_id, ts_utc)
);

CREATE INDEX idx_tag_log_ts ON tag_log (ts_utc);

-- Idempotent insert: a re-delivered record is ignored
INSERT INTO tag_log (tag_id, ts_utc, value, quality, reason, seq)
VALUES (1, '2026-11-17T04:04:11.254Z', 84.62, 0, 3, 10451)
ON CONFLICT (tag_id, ts_utc) DO NOTHING;

-- One-minute averages for a tag (row-based; see the time-weighting note below)
SELECT date_trunc('minute', ts_utc) AS minute,
       avg(value)                   AS avg_value
FROM   tag_log
WHERE  tag_id = 1
  AND  ts_utc >= now() - interval '1 hour'
  AND  quality = 0
GROUP  BY 1
ORDER  BY 1;
```

Averaging on-change rows this way is an approximation. For accurate averages of step data, weight by the time each value was held, as in the time-weighted formula above. Time-series extensions or historian functions provide this directly.

#### Python collector using OPC UA

This script polls two OPC UA nodes, applies the same exception rules as the PLC logic, and stores records in SQLite with UTC timestamps. The OPC UA library API (`asyncua`) differs between versions, so confirm method names against the installed version. Production collectors typically use subscriptions rather than polling.

```python
import asyncio
import sqlite3
import time
from datetime import datetime, timezone

from asyncua import Client, ua

URL = "opc.tcp://192.168.10.20:4840"
TAGS = {1: "ns=2;s=Tank101.Level", 2: "ns=2;s=Tank101.Temp"}
DEADBAND = {1: 0.5, 2: 0.2}
MIN_INTERVAL_S = 1.0
MAX_INTERVAL_S = 60.0
POLL_S = 0.5


def open_db(path):
    db = sqlite3.connect(path)
    db.execute("PRAGMA journal_mode=WAL")
    db.execute(
        """CREATE TABLE IF NOT EXISTS tag_log (
               tag_id  INTEGER NOT NULL,
               ts_utc  TEXT    NOT NULL,
               value   REAL,
               quality INTEGER NOT NULL,
               reason  INTEGER NOT NULL,
               PRIMARY KEY (tag_id, ts_utc))"""
    )
    return db


def reason_for(prev, value, quality, now, deadband):
    """Return 0 for no record, or a reason code (1 initial, 3 change, 4 heartbeat, 5 quality)."""
    if prev is None:
        return 1
    prev_value, prev_quality, prev_time = prev
    elapsed = now - prev_time
    if quality != prev_quality:
        return 5
    if (elapsed >= MIN_INTERVAL_S and value is not None and prev_value is not None
            and abs(value - prev_value) >= deadband):
        return 3
    if elapsed >= MAX_INTERVAL_S:
        return 4
    return 0


async def run():
    db = open_db("plc_log.db")
    last = {}
    while True:
        try:
            async with Client(url=URL) as client:
                nodes = {tid: client.get_node(nid) for tid, nid in TAGS.items()}
                while True:
                    now = time.monotonic()
                    rows = []
                    for tid, node in nodes.items():
                        try:
                            dv = await node.read_data_value()
                            value, quality = float(dv.Value.Value), 0
                            ts = dv.SourceTimestamp or dv.ServerTimestamp
                        except ua.UaStatusCodeError:
                            value, quality, ts = None, 128, datetime.now(timezone.utc)
                        reason = reason_for(last.get(tid), value, quality, now, DEADBAND[tid])
                        if reason:
                            ts_text = ts.astimezone(timezone.utc).isoformat(timespec="milliseconds")
                            rows.append((tid, ts_text, value, quality, reason))
                            last[tid] = (value, quality, now)
                    if rows:
                        db.executemany(
                            "INSERT OR IGNORE INTO tag_log VALUES (?,?,?,?,?)", rows
                        )
                        db.commit()
                    await asyncio.sleep(POLL_S)
        except Exception as exc:        # Connection lost: wait, then reconnect
            print(f"connection problem: {exc!r}; retrying in 5 s")
            await asyncio.sleep(5)


if __name__ == "__main__":
    asyncio.run(run())
```

While this collector is disconnected, no data is gathered. If gap-free history is required, the PLC-side buffer must hold the data and the collector must fetch it, which is why the PLC-side buffer and sequence numbers matter.

### Offline Analysis Example

This script reads a PLC-produced CSV log, detects gaps using the sequence number, and produces time-weighted one-minute values from on-change data.

```python
import pandas as pd

df = pd.read_csv("LINE2_20261117.csv", parse_dates=["ts_utc"]).sort_values("seq")

# Gap detection: any jump in the sequence means lost or missing records
gaps = df.loc[df["seq"].diff() > 1, ["seq", "ts_utc"]]
print(f"Sequence gaps found: {len(gaps)}")
print(gaps.head())

# Keep good-quality rows and pivot to one column per tag
good = df[df["quality"] == 0]
wide = good.pivot_table(index="ts_utc", columns="tag_id", values="value", aggfunc="last")

# On-change data is a step function: forward-fill (hold) before resampling.
# Resampling at one-second resolution and averaging approximates a time-weighted mean.
held = wide.resample("1s").last().ffill()
per_minute = held.resample("1min").mean()
print(per_minute.head())
```

### Storage Sizing and Media Endurance

#### Data volume

The daily volume for periodic logging is

$$S_{day} = \frac{N_{tags} \cdot B_{rec} \cdot 86400}{T_s}$$

where $N_{tags}$ is the number of logged tags, $B_{rec}$ is the bytes per record, and $T_s$ is the sampling period in seconds. For on-change logging, divide by the compression ratio $CR$.

**Example**

For 200 tags logged every 10 s, with a 16-byte binary record (2-byte tag ID, 8-byte timestamp, 4-byte value, 2 bytes for quality and reason):

- Records per day: $200 \times 8640 = 1{,}728{,}000$
- Binary volume: $1{,}728{,}000 \times 16 \approx 27.6$ MB per day, or about 10 GB per year
- As CSV text at roughly 40 bytes per row: about 69 MB per day, or about 2.1 GB for 30 days

Text formats cost several times more space than binary, but they are easy to open and inspect. The figures are illustrative, and real record sizes depend on the format.

For the buffer, with 20 records per second and a one-hour outage target:

$$N_{buf} = 20 \times 3600 = 72{,}000 \text{ records} \approx 1.15 \text{ MB at 16 bytes each}$$

#### Media endurance

A rough flash lifetime estimate is

$$L_{days} = \frac{C_{cap} \cdot E_{cycles}}{W_{day} \cdot WAF}$$

where $C_{cap}$ is the capacity in bytes, $E_{cycles}$ is the rated program/erase cycles, $W_{day}$ is the bytes written per day, and $WAF$ is the write amplification factor. A 32 GB card with $E_{cycles} = 3000$ and 69 MB/day at $WAF = 3$ gives an estimate of several hundred thousand days, so wear from volume alone is rarely the limiting factor at this scale. In practice, failures are more often caused by sudden power loss during a write, poor-quality media, high temperature, and many tiny writes (which can drive $WAF$ much higher). Treat the calculation as one input, and also use industrial media, orderly file closing, and monitoring.

### High-Speed and Triggered Capture

Fast events, such as a motor starting, a pressure transient, or a servo fault, are missed by slow logging. Trace-type functions sample at a defined fast rate into a memory buffer and are armed by a trigger condition.

**Pre-trigger buffering.** The trace continuously records into a circular buffer, so when the trigger fires, the data from before the event is already available:

$$N_{pre} = \lceil f_s \cdot T_{pre} \rceil$$

where $f_s$ is the sampling rate and $T_{pre}$ is the desired pre-trigger duration. The total memory is

$$M = N_{ch} \cdot (N_{pre} + N_{post}) \cdot B_s$$

with $N_{ch}$ channels, $N_{post}$ post-trigger samples, and $B_s$ bytes per sample.

**Practices**

- Define the trigger carefully (alarm bit, threshold crossing, fault code) and add a re-arm delay so one event does not produce a stream of captures.
- Save captures with a descriptive name containing date, time, and trigger cause.
- Transfer or archive captures promptly, since trace memory is limited.
- Keep the high-speed sampling in the task type the platform designates for it. Logging blocks in a slow cyclic task cannot produce faster data than the task rate.

### Data Integrity, Security, and Compliance

**Integrity**

- Add the sequence number and, for sensitive records, a checksum or digital signature at the point of export.
- Prevent silent modification by restricting write access to log files and tables.
- Back up logs and test restores.
- Keep a record of the tag dictionary and logging configuration versions in use at each period.

**Security**

- Restrict credentials for database and broker access to least privilege (insert-only where possible), and avoid embedding shared administrative passwords in the PLC program.
- Use encrypted, authenticated channels (TLS for MQTT and OPC UA, with certificates) where the platform supports them.
- Segment the network so that the logging path crosses a controlled boundary, in line with industrial cybersecurity guidance such as the IEC 62443 series.
- Control who can edit logging parameters, and log those edits.

**Regulated environments**

Where records are used for quality or compliance (for example, pharmaceutical, food, or environmental reporting), requirements such as FDA 21 CFR Part 11 or EU GMP Annex 11 may apply. They commonly call for attributable, legible, contemporaneous, original, and accurate records (the ALCOA+ principles), audit trails, access control, and validated systems. Confirm the applicable requirements with the quality or compliance function, since this item is not a compliance guide.

### Performance and Scan-Time Considerations

- **Run storage operations asynchronously.** File and database instructions can take many scans to complete. Use the busy/done/error handshake, and never wait in a loop inside the scan.
- **Limit work per scan.** Process a bounded number of channels or records per cycle, so logging cannot extend the scan time unpredictably.
- **Use a low-priority task** for logging and export. Time-critical control tasks should not be delayed by it.
- **Watch memory.** Large arrays, strings, and structures consume CPU memory that the control program may need.
- **Monitor impact.** Compare the maximum scan time before and after enabling logging, and keep the logging load within the budget set by the application.
- **Avoid string formatting every scan.** Building text lines for CSV is relatively expensive on many PLCs, so format only when a record is actually written.

### Testing and Verification

| Test | Expected result |
| --- | --- |
| Known ramp or step signal | Recorded values and timestamps match the injected signal within the stated tolerance |
| Deadband boundary | No record below the deadband, a record at or above it, and a heartbeat after the maximum interval |
| Quality change | A record is created when the signal quality flips |
| Link or destination outage | Records accumulate in the buffer, then drain in order after recovery, with no sequence gaps |
| Buffer overflow | Oldest records dropped, the overrun counter rises, and a diagnostic alarm is raised |
| Power cycle | Behavior matches the design: retentive data kept or lost as intended, no corrupted file |
| Clock correction | No duplicate keys, ordering preserved by sequence number |
| Storage full | The defined behavior occurs (alarm, rotation, or stop), and control is unaffected |
| Scan-time impact | Maximum scan time stays within the limit with logging active |
| Duplicate delivery | The destination ignores repeated records by key |

Capture the results as evidence, and repeat the main tests after any change to the logging configuration or after a firmware update.

### Troubleshooting

| Symptom | Probable causes | Checks |
| --- | --- | --- |
| Missing records | Buffer overrun, deadband too wide, logging disabled, destination down | Overrun counter, sequence gaps, error counters, enable conditions |
| Duplicate records | At-least-once retry after a lost acknowledgment | Sequence numbers; add a unique key at the destination |
| Timestamps out of order or wrong zone | Unsynchronized clocks, local-time storage, clock steps | Time source status, UTC storage, compare PLC and server time |
| Log file corrupted | Power loss during write, poor media, file left open | Close/flush practice, media quality, UPS or controlled shutdown |
| Scan time increased | File or string operations in a fast task, large copies | Move to a slower task, bound the work per scan |
| Card fills unexpectedly | No retention policy, rotation not working | Free-space alarm, rotation and deletion logic |
| Flat lines in trends | Signal quality bad or held, heartbeat only | Quality flags, source signal health |
| Data differs from the HMI | Different scaling or unit, deadband on the logged value | Tag dictionary versions, scaling in the PLC vs. the logger |
| Logger stops after an error | No retry or back-off, state machine stuck | Exporter state, error counters, timeouts on each state |

### Common Pitfalls

- **Logging without timestamps or quality:** Values cannot be interpreted or trusted later.
- **Writing storage in the main control task:** A slow card or network stalls the control program.
- **No buffer:** A short outage produces permanent data loss.
- **Deadband compared with the previous sample:** Slow drift never triggers a record.
- **Averaging on-change data as if it were periodic:** Busy periods are overweighted.
- **Local time storage:** Daylight-saving changes create ambiguous or missing hours.
- **Ignoring media lifetime and power-loss behavior:** Cards fail at the worst time.
- **No tag dictionary versioning:** Historical records become uninterpretable after a scaling change.
- **No monitoring of the logger itself:** Failures go unnoticed until someone needs the data.
- **Logging everything:** High volume without purpose increases cost and makes useful data harder to find.

### Best Practices Checklist

- Define the purpose, retention period, and required resolution for each signal before choosing a trigger strategy.
- Use UTC timestamps stamped at the source, with synchronized clocks.
- Store sequence number, tag ID, value, quality, and reason with every record.
- Use exception filtering with a heartbeat for slow signals, and periodic logging where regular intervals are required.
- Decouple sampling from storage with a ring buffer sized from the outage requirement.
- Run exports asynchronously with a handshake, retries, and back-off.
- Make destinations idempotent, so at-least-once delivery cannot create duplicates.
- Expose logger health (buffer fill, overruns, errors, oldest record age) as tags and alarms.
- Calculate storage volume and media endurance, and set rotation and retention rules.
- Version the tag dictionary and logging configuration.
- Secure credentials, channels, and file access, and follow applicable compliance rules.
- Test with known signals, outages, power cycles, and clock changes, and keep the evidence.

**Conclusion**

Data logging in a PLC turns momentary process states into a dependable history. A sound design chooses the trigger strategy for each signal, stamps every record with a synchronized UTC time, quality, and sequence number, and decouples sampling from storage with a buffer and an asynchronous exporter. Sizing, retention, security, and verification complete the design. Done well, the logged data supports troubleshooting, reporting, compliance, and analytics. Done carelessly, it produces gaps, duplicates, and records that nobody can trust.

**Related Topics**

- Data Historians and Time-Series Databases
- Tag Compression Algorithms (Deadband and Swinging Door)
- OPC UA Data Access and Historical Access
- MQTT and Sparkplug B for Industrial Telemetry
- SQL Database Connectivity for PLCs
- Time Synchronization with NTP and PTP
- Trace and High-Speed Capture Functions
- Batch Records and Traceability
- Report Generation and OEE Dashboards
- Data Retention, Archiving, and Backup Strategies
- Industrial Cybersecurity for Data Pipelines (IEC 62443)
- Electronic Records and Audit Trails (21 CFR Part 11)
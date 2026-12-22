## Report Generation


### Overview

Report generation turns recorded PLC data into structured, time-bounded documents that people use to make decisions or prove compliance. Typical consumers are operators (shift handover), supervisors (production and downtime), quality engineers (inspection and SPC), maintenance (fault and MTBF), management (OEE and energy), and auditors (batch records).

A report is not the same as logging. Logging captures raw events and samples. Reporting selects a time window or a business entity (shift, batch, order), aggregates the data, computes KPIs, formats the result, and delivers it to a defined audience. This content assumes the data already sits in one of these stores:

- **Relational database:** tables queried with SQL (production events, alarm events, state logs, recipes).
- **Historian:** a time-series store optimized for high-rate tag data, typically with built-in compression and interpolation.
- **File logs:** CSV or similar files written by a controller or gateway.
- **PLC memory:** running totals and snapshots held in the controller.

**Key Points**

- Reports must be generated from stored, prepared data, never by live-reading PLC tags at report time. Live reads cannot be reproduced later.
- A report must be reproducible: the same parameters and the same data window produce the same numbers.
- The control program must never depend on report generation. Reporting runs in a separate layer that can fail without affecting the machine.
- Every KPI needs a written definition, because "downtime" or "good count" can mean different things in different plants.

### Report Types in PLC-Based Systems

| Report Type | Purpose | Typical Frequency | Typical Contents |
| --- | --- | --- | --- |
| Shift or production report | Hand over results between shifts | Per shift | Counts, rejects, run/down time, OEE, top downtime causes |
| Downtime and stoppage report | Find lost time | Daily, weekly | Pareto by reason, duration, event count, MTTR |
| Alarm and event report | Assess alarm system health | Daily, monthly | Alarm rate, top alarms, stale alarms, acknowledgement times |
| Batch or lot report | Document how a batch was made | Per batch | Recipe version, material actuals vs targets, phase times, parameter ranges, deviations |
| Quality and SPC report | Track process capability | Per lot, daily | Mean, standard deviation, Cp/Cpk, out-of-tolerance events |
| Energy and utility report | Track consumption | Hourly, daily, monthly | kWh, air, water, specific energy per unit |
| Maintenance report | Plan maintenance | Weekly, monthly | Runtime hours, cycle counts, fault history, MTBF |
| Compliance and audit report | Demonstrate regulatory conformance | Per batch, periodic | Electronic records, audit trail, operator actions, signatures |
| Ad hoc report | Investigate a problem | On demand | Custom query over any window |

### Report Generation Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 330" role="img" aria-label="Report generation pipeline (svg_diagram)" font-family="Arial, Helvetica, sans-serif">
<title>Report Generation Pipeline (svg_diagram)</title>
<rect width="1000" height="330" fill="#ffffff" />
<text x="500" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#12233f">Report Generation Pipeline (svg_diagram)</text>
<rect x="20" y="55" width="180" height="60" rx="8" fill="#eef3fb" stroke="#2b4a7a" stroke-width="2" />
<text x="110" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#12233f">PLC snapshots</text>
<text x="110" y="100" text-anchor="middle" font-size="12" fill="#12233f">Shift totals, batch events</text>
<rect x="20" y="130" width="180" height="60" rx="8" fill="#eef3fb" stroke="#2b4a7a" stroke-width="2" />
<text x="110" y="155" text-anchor="middle" font-size="13" font-weight="bold" fill="#12233f">SQL database</text>
<text x="110" y="175" text-anchor="middle" font-size="12" fill="#12233f">Events, states, alarms</text>
<rect x="20" y="205" width="180" height="60" rx="8" fill="#eef3fb" stroke="#2b4a7a" stroke-width="2" />
<text x="110" y="230" text-anchor="middle" font-size="13" font-weight="bold" fill="#12233f">Historian / CSV files</text>
<text x="110" y="250" text-anchor="middle" font-size="12" fill="#12233f">Process trends, logs</text>
<rect x="290" y="95" width="190" height="130" rx="8" fill="#e8f5e9" stroke="#2e6b3a" stroke-width="2" />
<text x="385" y="125" text-anchor="middle" font-size="14" font-weight="bold" fill="#12233f">Data preparation</text>
<text x="385" y="150" text-anchor="middle" font-size="12" fill="#12233f">Shift calendar, views,</text>
<text x="385" y="168" text-anchor="middle" font-size="12" fill="#12233f">summary tables, KPI</text>
<text x="385" y="186" text-anchor="middle" font-size="12" fill="#12233f">logic, quality checks</text>
<rect x="570" y="95" width="190" height="130" rx="8" fill="#fff4e0" stroke="#a66a00" stroke-width="2" />
<text x="665" y="125" text-anchor="middle" font-size="14" font-weight="bold" fill="#12233f">Report engine</text>
<text x="665" y="150" text-anchor="middle" font-size="12" fill="#12233f">Scheduler / trigger,</text>
<text x="665" y="168" text-anchor="middle" font-size="12" fill="#12233f">templates, rendering,</text>
<text x="665" y="186" text-anchor="middle" font-size="12" fill="#12233f">hashing, run log</text>
<rect x="830" y="55" width="150" height="60" rx="8" fill="#f3e8ff" stroke="#6a3fa0" stroke-width="2" />
<text x="905" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#12233f">Email / portal</text>
<text x="905" y="100" text-anchor="middle" font-size="12" fill="#12233f">PDF, HTML, CSV</text>
<rect x="830" y="130" width="150" height="60" rx="8" fill="#f3e8ff" stroke="#6a3fa0" stroke-width="2" />
<text x="905" y="155" text-anchor="middle" font-size="13" font-weight="bold" fill="#12233f">Printer / HMI</text>
<text x="905" y="175" text-anchor="middle" font-size="12" fill="#12233f">Shift handover</text>
<rect x="830" y="205" width="150" height="60" rx="8" fill="#f3e8ff" stroke="#6a3fa0" stroke-width="2" />
<text x="905" y="230" text-anchor="middle" font-size="13" font-weight="bold" fill="#12233f">Archive</text>
<text x="905" y="250" text-anchor="middle" font-size="12" fill="#12233f">Immutable, hashed</text>
<line x1="202" y1="85" x2="288" y2="140" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrRpt)" />
<line x1="202" y1="160" x2="288" y2="160" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrRpt)" />
<line x1="202" y1="235" x2="288" y2="185" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrRpt)" />
<line x1="482" y1="160" x2="568" y2="160" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrRpt)" />
<line x1="762" y1="135" x2="828" y2="90" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrRpt)" />
<line x1="762" y1="160" x2="828" y2="160" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrRpt)" />
<line x1="762" y1="185" x2="828" y2="230" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrRpt)" />
<text x="500" y="305" text-anchor="middle" font-size="13" font-style="italic" fill="#12233f">Reports are built from stored, prepared data, never from live PLC reads.</text>
</svg>

### Requirements Before Design

Document these before building any report. Missing definitions are the largest source of disputed numbers.

| Question | Why It Matters |
| --- | --- |
| Who reads it and what decision does it support? | Determines detail level and layout |
| What exact period does it cover? | Shift boundaries, calendar day, batch start to end |
| What are the KPI formulas? | Prevents disagreement over OEE, downtime, good count |
| Which data source is authoritative? | PLC counter, database sum, or historian value |
| What is the latest acceptable data delay? | Sets the grace period before generation |
| Does it need to be reproducible or legally retained? | Drives immutability, hashing, and retention |
| How is it delivered, and to whom? | Email, share, portal, printer, HMI |
| What happens when data is missing? | Block, flag as provisional, or interpolate (and disclose) |

### Preparing Data for Reporting

#### Pre-Aggregation

Reports should read compact, meaningful records instead of scanning billions of raw samples. Two complementary approaches:

1. **Aggregate in the PLC.** The controller accumulates counts and times and publishes a shift summary at the end of each period. This is accurate for counts because the PLC sees every event.
2. **Aggregate in the data layer.** Summary tables, views, or materialized views roll raw data up by hour, shift, or batch.

[Inference] Querying pre-aggregated tables is commonly faster than scanning raw samples by a large margin, though the gain depends on data volume, indexing, and hardware.

#### Shift Calendar

Shift boundaries should be stored explicitly as UTC timestamps in a table, not computed with fixed arithmetic. During daylight-saving transitions an "8-hour" local shift can be 7 or 9 hours long, and a calendar table makes this visible and correct.

```sql
-- PostgreSQL
CREATE TABLE shift_calendar (
    site_code     VARCHAR(16)  NOT NULL,
    shift_name    VARCHAR(16)  NOT NULL,     -- e.g. 'A', 'B', 'C'
    shift_start   TIMESTAMPTZ  NOT NULL,     -- UTC
    shift_end     TIMESTAMPTZ  NOT NULL,     -- UTC
    PRIMARY KEY (site_code, shift_start),
    CHECK (shift_end > shift_start)
);
```

#### Shift Summary Table

```sql
CREATE TABLE shift_summary (
    equipment_id   INTEGER      NOT NULL,
    shift_start    TIMESTAMPTZ  NOT NULL,
    shift_end      TIMESTAMPTZ  NOT NULL,
    total_count    BIGINT       NOT NULL,
    reject_count   BIGINT       NOT NULL,
    run_time_s     INTEGER      NOT NULL,
    down_time_s    INTEGER      NOT NULL,
    planned_stop_s INTEGER      NOT NULL,
    energy_kwh     REAL,
    ideal_cycle_s  REAL         NOT NULL,   -- ideal seconds per piece for the product
    PRIMARY KEY (equipment_id, shift_start)
);
```

#### Time Zones

Store UTC. Convert to plant local time only when rendering, and print both the local time and the UTC offset in the report header so the period is unambiguous.

### KPI Definitions and Formulas

Each formula below should be reproduced in the report's definitions section.

#### Overall Equipment Effectiveness (OEE)

OEE is the product of availability, performance, and quality, measuring how much of the planned production time was spent producing good parts at the ideal rate.

$$OEE = A \times P \times Q$$



$$A = \frac{T_{run}}{T_{planned}} \qquad P = \frac{N_{total} \cdot t_{ideal}}{T_{run}} \qquad Q = \frac{N_{good}}{N_{total}}$$

Here $T_{planned}$ is shift duration minus planned stops, $T_{run}$ is time spent running, $N_{total}$ and $N_{good}$ are total and good piece counts, and $t_{ideal}$ is the ideal cycle time per piece. Substituting gives an equivalent check formula:

$$OEE = \frac{N_{good} \cdot t_{ideal}}{T_{planned}}$$

A performance value above 100% usually indicates a wrong ideal cycle time or a counting error, so flag it instead of capping it silently.

#### Reliability Metrics

$$MTBF = \frac{T_{operating}}{n_{failures}} \qquad MTTR = \frac{T_{repair}}{n_{repairs}}$$



$$A_{inherent} = \frac{MTBF}{MTBF + MTTR}$$

#### Process Capability

For a process with mean $\mu$, standard deviation $\sigma$, and specification limits $LSL$ and $USL$:

$$C_p = \frac{USL - LSL}{6\sigma} \qquad C_{pk} = \min\left(\frac{USL - \mu}{3\sigma},\ \frac{\mu - LSL}{3\sigma}\right)$$

These indices assume a stable, approximately normal process. Check stability (for example with a control chart) before reporting them.

#### Energy

For sampled power $P_i$ in kW at interval $\Delta t$ in hours:

$$E \approx \sum_i P_i \cdot \Delta t$$

When a cumulative energy meter is available, subtract successive readings and handle counter resets and rollovers explicitly.

**Example**

A shift lasts 8 h = 28800 s with 1800 s of planned stop, so $T_{planned} = 27000$ s. The machine ran $T_{run} = 24300$ s, produced $N_{total} = 5700$ pieces of which $N_{good} = 5586$, with $t_{ideal} = 4.0$ s.

$$A = \frac{24300}{27000} = 0.900 \qquad P = \frac{5700 \cdot 4.0}{24300} = 0.938 \qquad Q = \frac{5586}{5700} = 0.980$$



$$OEE = 0.900 \times 0.938 \times 0.980 \approx 0.828$$

### PLC-Side Data Preparation

When the controller owns the counts, it should close each shift with a consistent snapshot and hand it to a gateway through a buffered handshake. The Structured Text below uses one task, so the snapshot copy is consistent within a scan. Shift detection (`ShiftNow`), the one-second pulse (`SecTick`), and the UTC clock source are platform-specific and are assumed to be provided.

```iecst
TYPE ShiftSummary :
STRUCT
    RecordId     : UDINT;      // monotonic sequence number
    ShiftId      : INT;        // 1..3 from the shift schedule
    StartUtcMs   : LINT;       // UTC milliseconds since 1970-01-01
    EndUtcMs     : LINT;
    TotalCount   : UDINT;
    RejectCount  : UDINT;
    RunTimeS     : UDINT;
    DownTimeS    : UDINT;
    PlannedStopS : UDINT;
    EnergyKWh    : REAL;
END_STRUCT
END_TYPE

VAR CONSTANT
    PEND_SIZE : INT := 8;
END_VAR

VAR RETAIN                      // retentive where the platform supports it
    Acc           : ShiftSummary;   // running totals for the current shift
    SeqNo         : UDINT;
    ShiftPrev     : INT;            // 0 = no shift started yet
    EnergyAtStart : REAL;
END_VAR

VAR
    ShiftNow      : INT;            // current shift from the schedule, 0 = none
    SecTick       : BOOL;           // one-scan pulse every second
    PartDone      : BOOL;
    PartRejected  : BOOL;
    MachineRun    : BOOL;
    MachineFault  : BOOL;
    PlannedStop   : BOOL;
    EnergyMeterKWh: REAL;
    UtcNowMs      : LINT;
    PartEdge      : R_TRIG;
    RejEdge       : R_TRIG;
    Pending       : ARRAY[0..7] OF ShiftSummary;
    PHead, PTail, PCount : INT;
    PendOverflow  : BOOL;           // alarm: a shift summary was lost
    Outbox        : ShiftSummary;
    OutboxValid   : BOOL;
    AckSeq        : UDINT;          // written by the gateway
END_VAR

// 1. Accumulate running totals
PartEdge(CLK := PartDone);
RejEdge(CLK := PartRejected);
IF PartEdge.Q THEN Acc.TotalCount  := Acc.TotalCount  + 1; END_IF
IF RejEdge.Q  THEN Acc.RejectCount := Acc.RejectCount + 1; END_IF

IF SecTick THEN
    IF PlannedStop THEN
        Acc.PlannedStopS := Acc.PlannedStopS + 1;
    ELSIF MachineRun THEN
        Acc.RunTimeS := Acc.RunTimeS + 1;
    ELSIF MachineFault THEN
        Acc.DownTimeS := Acc.DownTimeS + 1;
    END_IF
    // Time in none of these states is idle or standby time, derived in the report layer.
END_IF

// 2. Close out the shift when the schedule changes
IF ShiftNow <> ShiftPrev THEN
    IF ShiftPrev <> 0 THEN
        Acc.EndUtcMs  := UtcNowMs;
        Acc.EnergyKWh := EnergyMeterKWh - EnergyAtStart;   // meter rollover not handled here
        SeqNo         := SeqNo + 1;
        Acc.RecordId  := SeqNo;
        IF PCount < PEND_SIZE THEN
            Pending[PHead] := Acc;
            PHead  := (PHead + 1) MOD PEND_SIZE;
            PCount := PCount + 1;
        ELSE
            PendOverflow := TRUE;
        END_IF
    END_IF
    // Start the new shift
    Acc.ShiftId      := ShiftNow;
    Acc.StartUtcMs   := UtcNowMs;
    Acc.TotalCount   := 0;
    Acc.RejectCount  := 0;
    Acc.RunTimeS     := 0;
    Acc.DownTimeS    := 0;
    Acc.PlannedStopS := 0;
    EnergyAtStart    := EnergyMeterKWh;
    ShiftPrev        := ShiftNow;
END_IF

// 3. Present the oldest pending summary and release it when acknowledged
IF (NOT OutboxValid) AND (PCount > 0) THEN
    Outbox      := Pending[PTail];
    OutboxValid := TRUE;
END_IF
IF OutboxValid AND (AckSeq = Outbox.RecordId) THEN
    OutboxValid := FALSE;
    PTail  := (PTail + 1) MOD PEND_SIZE;
    PCount := PCount - 1;
END_IF
```

**Key Points**

- The gateway should insert the summary into `shift_summary` using `(equipment_id, shift_start)` as an idempotent key, commit, and only then write `AckSeq`, so a retry never creates a duplicate.
- Reading a multi-field structure over a network may not be atomic on every platform. Re-read and compare `RecordId` before and after, or use a structured read where supported. Behavior varies by platform and protocol.
- Retentive storage of `Acc` preserves the running shift across a power cycle. The retention mechanism and its limits differ by controller.
- Time spent in none of the counted states (starved, blocked, idle) must be derived from the shift duration, so the report should show it explicitly instead of hiding it inside availability.

### SQL for Common Reports

The queries use PostgreSQL syntax. Equivalent constructs exist in other engines (for example `DATEADD` and `DATEDIFF` in SQL Server). Always pass user-supplied values as parameters rather than concatenating them into SQL.

#### Shift KPI Query

```sql
WITH s AS (
    SELECT equipment_id, shift_start, shift_end, total_count, reject_count,
           run_time_s, planned_stop_s, ideal_cycle_s,
           total_count - reject_count AS good_count,
           EXTRACT(EPOCH FROM (shift_end - shift_start))::int - planned_stop_s AS planned_time_s
    FROM shift_summary
    WHERE equipment_id = 7
      AND shift_start >= '2026-11-17 06:00:00+00'
      AND shift_start <  '2026-11-18 06:00:00+00'
)
SELECT shift_start,
       ROUND(100.0 * run_time_s / NULLIF(planned_time_s, 0), 1)                  AS availability_pct,
       ROUND(100.0 * total_count * ideal_cycle_s / NULLIF(run_time_s, 0), 1)     AS performance_pct,
       ROUND(100.0 * good_count / NULLIF(total_count, 0), 1)                     AS quality_pct,
       ROUND(100.0 * good_count * ideal_cycle_s / NULLIF(planned_time_s, 0), 1)  AS oee_pct
FROM s
ORDER BY shift_start;
```

`NULLIF(..., 0)` returns NULL instead of raising a division-by-zero error when a machine did not run.

#### Downtime Pareto with Window Clipping

State records have a start time, and the end is the next record's start. A state that began before the report window must be clipped to the window boundaries, otherwise its duration is overstated.

```sql
WITH s AS (
    SELECT state_code, reason_code, state_ts,
           LEAD(state_ts) OVER (ORDER BY state_ts) AS next_ts
    FROM machine_state_log
    WHERE equipment_id = 7
      AND state_ts <  TIMESTAMPTZ '2026-11-17 14:00:00+00'
      AND state_ts >= TIMESTAMPTZ '2026-11-17 06:00:00+00' - INTERVAL '1 day'
),
clipped AS (
    SELECT state_code, reason_code,
           GREATEST(state_ts, TIMESTAMPTZ '2026-11-17 06:00:00+00') AS a,
           LEAST(COALESCE(next_ts, TIMESTAMPTZ '2026-11-17 14:00:00+00'),
                 TIMESTAMPTZ '2026-11-17 14:00:00+00')              AS b
    FROM s
)
SELECT COALESCE(r.description, 'Unclassified') AS reason,
       COUNT(*)                                AS events,
       ROUND((SUM(EXTRACT(EPOCH FROM (c.b - c.a))) / 60.0)::numeric, 1) AS minutes
FROM clipped c
LEFT JOIN downtime_reason r ON r.reason_code = c.reason_code
WHERE c.state_code = 3          -- 3 = Fault in this schema
  AND c.b > c.a
GROUP BY COALESCE(r.description, 'Unclassified')
ORDER BY minutes DESC;
```

The one-day lookback bounds the scan but assumes no state lasts longer than a day. Adjust it to the plant's longest possible state.

**Output**

| reason | events | minutes |
| --- | --- | --- |
| Jam at infeed | 6 | 18.5 |
| Material starvation | 3 | 12.0 |
| Unclassified | 4 | 9.5 |

(Illustrative values.)

#### Alarm Rate Report

```sql
SELECT date_trunc('hour', raised_ts)    AS hour_start,
       COUNT(*)                         AS alarms,
       ROUND(COUNT(*) / 6.0, 2)         AS avg_per_10_min
FROM alarm_event
WHERE equipment_id = 7
  AND raised_ts >= TIMESTAMPTZ '2026-11-17 06:00:00+00'
  AND raised_ts <  TIMESTAMPTZ '2026-11-17 14:00:00+00'
GROUP BY date_trunc('hour', raised_ts)
ORDER BY hour_start;

-- Stale alarms: active for more than 24 hours
SELECT alarm_code, raised_ts
FROM alarm_event
WHERE cleared_ts IS NULL
  AND raised_ts < now() - INTERVAL '24 hours';
```

Alarm-management guidance such as ISA-18.2 and EEMUA 191 expresses targets per operator position, not per machine, so the counts should be aggregated across the equipment one operator supervises. Commonly cited benchmarks are an average of about one alarm per 10 minutes as acceptable and about two per 10 minutes as the upper manageable range. Verify the numbers against the current edition of the standard in use.

#### Energy from a Cumulative Meter

This assumes a narrow time-series table `process_value(tag_id, ts, value, quality)` in which tag 205 holds a cumulative kWh counter.

```sql
SELECT date_trunc('hour', ts) AS hour_start,
       SUM(CASE WHEN value >= prev_value THEN value - prev_value END) AS kwh
FROM (
    SELECT ts, value,
           LAG(value) OVER (ORDER BY ts) AS prev_value
    FROM process_value
    WHERE tag_id = 205
      AND quality = 192                      -- Good quality only (OPC DA convention)
      AND ts >= TIMESTAMPTZ '2026-11-17 00:00:00+00'
      AND ts <  TIMESTAMPTZ '2026-11-18 00:00:00+00'
) m
GROUP BY date_trunc('hour', ts)
ORDER BY hour_start;
```

A negative delta means the counter reset or rolled over. The query discards that interval, which understates consumption for it, so report such intervals as a data-quality note.

### Batch and Lot Reports

A batch report documents how one batch or lot was produced. The structure below follows common batch-record practice (for example the ISA-88 batch model, in which a recipe is executed as procedures, unit procedures, operations, and phases). Applicable site or regulatory templates take precedence.

| Section | Contents |
| --- | --- |
| Header | Batch ID, product, recipe name and version, equipment, start and end (UTC and local), operator IDs |
| Materials | Planned vs actual quantity per material, deviation percentage, lot numbers |
| Process parameters | Setpoint, minimum, maximum, and average per phase, with limits and excursions flagged |
| Phase timeline | Start, end, and duration of each phase |
| Alarms and events | Alarms and operator actions that occurred during the batch |
| Deviations and comments | Out-of-range events, manual interventions, operator notes |
| Sign-offs | Reviewer and approver identities with timestamps |

```sql
-- Material consumption for one batch (parameterized, psycopg style)
SELECT m.material_code,
       m.lot_number,
       m.planned_kg,
       m.actual_kg,
       ROUND(100.0 * (m.actual_kg - m.planned_kg) / NULLIF(m.planned_kg, 0), 2) AS deviation_pct
FROM batch_material m
WHERE m.batch_id = %s
ORDER BY m.sequence_no;
```

```sql
-- Parameter statistics per phase for one batch
SELECT p.phase_name,
       MIN(v.value) AS min_value,
       MAX(v.value) AS max_value,
       AVG(v.value) AS avg_value
FROM batch_phase p
JOIN process_value v
  ON v.tag_id = %s
 AND v.ts >= p.phase_start
 AND v.ts <  p.phase_end
WHERE p.batch_id = %s
GROUP BY p.phase_name, p.phase_start
ORDER BY p.phase_start;
```

Capture the recipe version and parameter values that were actually downloaded to the controller, not only the current recipe in the database. The recipe can change after the batch, and the report must reflect what ran.

### Report Generation Workflow

```mermaid
flowchart TD
    A[Trigger: schedule, event, or on-demand request] --> B[Wait for grace period so late data can arrive]
    B --> C{Data complete?}
    C -- No --> D{Retry limit reached?}
    D -- No --> B
    D -- Yes --> E[Continue and flag report as PROVISIONAL]
    C -- Yes --> F[Query prepared data with parameters]
    E --> F
    F --> G[Compute KPIs and run data-quality checks]
    G --> H{Checks pass?}
    H -- No --> I[Mark report invalid and raise an alarm]
    H -- Yes --> J[Render HTML, PDF, and CSV]
    J --> K[Write atomically, hash, store in archive]
    K --> L[Deliver by email, share, portal, or printer]
    L --> M[Log run: parameters, version, status, hash]
```

#### Trigger Types

| Trigger | Mechanism | Notes |
| --- | --- | --- |
| Scheduled | OS scheduler (cron, systemd timer, Windows Task Scheduler), SCADA scheduler, or report-server subscription | Add a grace delay after the period ends |
| Event-driven | PLC raises a "report ready" bit or acknowledgement after a shift summary or batch completes | Avoids guessing when data is complete |
| On-demand | Operator presses an HMI button, which sets a request bit that a gateway watches | Validate parameters, rate-limit requests |
| Threshold | A KPI crosses a limit and triggers a special report or alert | Combine with alarm management to avoid report floods |

A scheduled shift report often runs a few minutes after the shift ends to allow store-and-forward data to arrive. The length of that grace period is a design choice that depends on the longest tolerated delivery delay.



```
# cron: run 5 minutes after shift ends at 06:00, 14:00, 22:00 (server in UTC)
5 6,14,22 * * *  /opt/reports/run_shift_report.sh
```

### Example: Python Report Generator

This script reads one shift from the database, computes KPIs, renders an HTML report and a CSV file, writes them atomically, and records SHA-256 hashes. It assumes the schema defined above, a `downtime_reason` lookup table, and a read-only database account.

```python
"""Shift report generator: SQL -> KPIs -> HTML + CSV -> hash manifest."""
import argparse
import hashlib
import os
from datetime import datetime, timezone
from pathlib import Path
from zoneinfo import ZoneInfo

import pandas as pd
import psycopg
from jinja2 import Environment

DSN = (f"host=db01.plant.local dbname=plant user=report_reader "
       f"password={os.environ['PLANT_DB_PASSWORD']} sslmode=require")
OUT_DIR = Path("/data/reports/shift")
PLANT_TZ = ZoneInfo("Europe/Berlin")          # presentation only; storage stays UTC

SHIFT_SQL = """
SELECT shift_start, shift_end, total_count, reject_count, run_time_s,
       planned_stop_s, ideal_cycle_s,
       EXTRACT(EPOCH FROM (shift_end - shift_start))::int - planned_stop_s AS planned_time_s
FROM shift_summary
WHERE equipment_id = %s AND shift_start = %s
"""

PARETO_SQL = """
WITH s AS (
    SELECT state_code, reason_code, state_ts,
           LEAD(state_ts) OVER (ORDER BY state_ts) AS next_ts
    FROM machine_state_log
    WHERE equipment_id = %(eq)s
      AND state_ts <  %(t1)s
      AND state_ts >= %(t0)s - INTERVAL '1 day'
), clipped AS (
    SELECT state_code, reason_code,
           GREATEST(state_ts, %(t0)s) AS a,
           LEAST(COALESCE(next_ts, %(t1)s), %(t1)s) AS b
    FROM s
)
SELECT COALESCE(r.description, 'Unclassified') AS reason,
       COUNT(*) AS events,
       ROUND((SUM(EXTRACT(EPOCH FROM (c.b - c.a))) / 60.0)::numeric, 1) AS minutes
FROM clipped c
LEFT JOIN downtime_reason r ON r.reason_code = c.reason_code
WHERE c.state_code = 3 AND c.b > c.a
GROUP BY COALESCE(r.description, 'Unclassified')
ORDER BY minutes DESC
LIMIT 5
"""

TEMPLATE = """<!doctype html>
<html><head><meta charset="utf-8"><title>Shift Report</title>
\<style\>
body{font-family:Arial,sans-serif;margin:24px}
table{border-collapse:collapse;margin-bottom:16px}
td,th{border:1px solid #888;padding:4px 8px;text-align:right}
th{background:#eee}
.warn{color:#b3261e;font-weight:bold}
\</style\></head><body>
<h1>Shift Report - Equipment {{ eq }}</h1>
<p>Period (local): {{ start_local }} to {{ end_local }}<br>
Period (UTC): {{ start_utc }} to {{ end_utc }}<br>
Generated (UTC): {{ generated }}</p>
{% for w in warnings %}<p class="warn">{{ w }}</p>{% endfor %}
<h2>KPIs</h2>
<table><tr><th>Metric</th><th>Value</th></tr>
{% for label, value in kpis %}<tr><td style="text-align:left">{{ label }}</td><td>{{ value }}</td></tr>{% endfor %}
</table>
<h2>Top Downtime Causes</h2>
{{ pareto|safe }}
<p>Definitions: OEE = Availability x Performance x Quality. Planned time = shift duration
minus planned stops. Times are shown in plant local time; storage is UTC.</p>
</body></html>"""


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def write_atomic(path: Path, text: str) -> None:
    tmp = path.with_suffix(path.suffix + ".tmp")
    tmp.write_text(text, encoding="utf-8")
    os.replace(tmp, path)                      # consumers never see a half-written file


def pct(x):
    return None if x is None else round(100 * x, 1)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--equipment-id", type=int, required=True)
    ap.add_argument("--shift-start", required=True,
                    help="ISO 8601 with offset, e.g. 2026-11-17T06:00:00+00:00")
    args = ap.parse_args()
    t0 = datetime.fromisoformat(args.shift_start).astimezone(timezone.utc)

    with psycopg.connect(DSN) as conn:
        conn.read_only = True
        conn.execute("SET statement_timeout = '30s'")
        with conn.cursor() as cur:
            cur.execute(SHIFT_SQL, (args.equipment_id, t0))
            row = cur.fetchone()
            if row is None:
                raise SystemExit("shift_summary row not available yet; data not ready")
            shift = dict(zip([c.name for c in cur.description], row))
            t1 = shift["shift_end"]
            cur.execute(PARETO_SQL, {"eq": args.equipment_id, "t0": t0, "t1": t1})
            pareto = pd.DataFrame(cur.fetchall(), columns=[c.name for c in cur.description])

    total, rej = shift["total_count"], shift["reject_count"]
    good = total - rej
    planned, run = shift["planned_time_s"], shift["run_time_s"]
    A = run / planned if planned else None
    P = total * shift["ideal_cycle_s"] / run if run else None
    Q = good / total if total else None
    oee = A * P * Q if None not in (A, P, Q) else None

    warnings = []
    if P is not None and P > 1.0:
        warnings.append("Performance exceeds 100%: check the ideal cycle time and part counting.")

    kpis = [("Total count", total), ("Good count", good), ("Reject count", rej),
            ("Availability (%)", pct(A)), ("Performance (%)", pct(P)),
            ("Quality (%)", pct(Q)), ("OEE (%)", pct(oee))]

    env = Environment(autoescape=True)
    html = env.from_string(TEMPLATE).render(
        eq=args.equipment_id,
        start_local=t0.astimezone(PLANT_TZ).strftime("%Y-%m-%d %H:%M %Z"),
        end_local=t1.astimezone(PLANT_TZ).strftime("%Y-%m-%d %H:%M %Z"),
        start_utc=t0.strftime("%Y-%m-%d %H:%M"), end_utc=t1.strftime("%Y-%m-%d %H:%M"),
        generated=datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M:%S"),
        warnings=warnings, kpis=kpis,
        pareto=pareto.to_html(index=False, escape=True) if not pareto.empty
               else "<p>No downtime events recorded.</p>")

    OUT_DIR.mkdir(parents=True, exist_ok=True)
    stem = f"shift_eq{args.equipment_id}_{t0:%Y%m%dT%H%M%SZ}"
    html_path, csv_path = OUT_DIR / f"{stem}.html", OUT_DIR / f"{stem}.csv"
    write_atomic(html_path, html)
    write_atomic(csv_path, pd.DataFrame(kpis, columns=["metric", "value"]).to_csv(index=False))

    with open(OUT_DIR / "manifest.sha256", "a", encoding="utf-8") as m:
        for p in (html_path, csv_path):
            m.write(f"{sha256_file(p)}  {p.name}\n")

    # PDF conversion is optional and depends on the installed library, for example:
    # from weasyprint import HTML; HTML(string=html).write_pdf(OUT_DIR / f"{stem}.pdf")


if __name__ == "__main__":
    main()
```

**Output**

| Metric | Value |
| --- | --- |
| Total count | 5700 |
| Good count | 5586 |
| Reject count | 114 |
| Availability (%) | 90.0 |
| Performance (%) | 93.8 |
| Quality (%) | 98.0 |
| OEE (%) | 82.8 |

(Illustrative values matching the worked OEE example.)

**Key Points**

- Jinja2 autoescaping prevents operator-entered text (for example downtime comments) from injecting markup into the HTML report.
- Parameters are passed to the database driver, never interpolated into SQL strings.
- The `shift_summary` row is the contract with the PLC layer. If it does not exist yet, the script exits and the scheduler retries.
- Writing to a temporary name and renaming prevents consumers from reading partial files.

### Reporting Tools

Capabilities, licensing, and scheduling features change between versions, so verify against current vendor documentation.

| Category | Examples | Strengths | Limitations |
| --- | --- | --- | --- |
| SQL-centric report servers | SQL Server Reporting Services (SSRS) and Paginated Reports, Crystal Reports | Pixel-accurate paged reports, parameters, subscriptions | Tied to a database vendor or licensing |
| SCADA-integrated reporting | Reporting modules in SCADA/HMI suites (for example Ignition Reporting, WinCC reporting options) | Direct access to tags, alarms, and SCADA scheduling | Capabilities depend on edition and license |
| Historian reporting clients | Vendor historian add-ins and report portals | Native trend and interpolation functions | Often vendor-specific |
| BI and dashboard platforms | Power BI, Grafana, other BI tools | Interactive analysis, flexible visuals | Less suited to strictly formatted, signed, paged documents [Inference] |
| Spreadsheet-based | Excel with ODBC or Power Query | Familiar to engineers, quick to prototype | Hard to control, version, and audit |
| Scripted generation | Python (pandas, Jinja2, ReportLab, WeasyPrint), Node.js, Node-RED flows | Full control, version-controlled, testable | Needs software maintenance |
| HMI-local reports | Report functions on some HMI panels | No server needed, immediate printout | Limited storage, formatting, and history |

#### Dashboards Compared with Reports

| Aspect | Dashboard | Report |
| --- | --- | --- |
| Purpose | Live awareness and exploration | Fixed record for a period or entity |
| Data currency | Near real time | As of a defined time |
| Reproducibility | Changes continuously | Must be reproducible |
| Format | Interactive screen | Paged document or file |
| Retention | Usually not retained | Retained and often controlled |

### Report Design

#### Layout Guidance

- Put identity and scope first: site, equipment, period in local time and UTC offset, report version, generation time, and parameters.
- Lead with a short KPI summary and put details below it.
- State units on every number (pieces, kg, kWh, minutes) and use consistent rounding.
- Show targets or limits next to actuals, and flag out-of-limit values with text as well as color, so that grayscale printing and color-blind readers are not disadvantaged.
- Include page numbers and "page X of Y" on paged reports.
- Print the KPI definitions or reference a controlled definitions document.
- Show data quality: number of records, coverage percentage, gaps, and whether the report is provisional or final.
- Keep one report per decision. A report that tries to serve every audience serves none.

#### Report Metadata (Run Log)

Record each run so that any report can be traced and regenerated:

| Field | Example |
| --- | --- |
| Report ID and template version | `ShiftReport v2.3` |
| Parameters | `equipment_id=7, shift_start=2026-11-17T06:00Z` |
| Data cut-off time | `2026-11-17T14:05:00Z` |
| Source schema or query version | `shift_kpi_v5` |
| Status | `FINAL`, `PROVISIONAL`, `FAILED` |
| Output hash | SHA-256 of each file |
| Generated by | Service account or user |

### Data Quality, Late Data, and Reconciliation

| Issue | Effect on Reports | Handling |
| --- | --- | --- |
| Late-arriving records (store-and-forward) | Totals change after the report was issued | Use a grace period, print "data as of", and issue a new revision with a change note if the data changes later |
| Missing data or logging gaps | Understated counts or durations | Run a gap check, report coverage percentage, and flag or block incomplete periods |
| Bad-quality tag values | Wrong averages | Filter on the quality flag and disclose the exclusion |
| Counter resets or rollovers | Negative deltas, wrong totals | Detect resets and treat them explicitly |
| Clock offsets between PLCs | Misordered events, boundary errors | Synchronize clocks and log in UTC |
| Duplicate records | Inflated counts | Use idempotent keys and de-duplicate on load |
| Mismatch between PLC totals and database sums | Disputed numbers | Reconcile and report the difference with a tolerance |
| Changed ideal cycle times or recipes | Changing KPIs for the same period | Store the reference values used with each period |

A reconciliation check compares the controller's own shift counter against the database sum for the same window and raises a flag when the difference exceeds a defined tolerance:

```sql
SELECT s.shift_start,
       s.total_count                       AS plc_total,
       COALESCE(SUM(e.quantity), 0)        AS db_total,
       s.total_count - COALESCE(SUM(e.quantity), 0) AS difference
FROM shift_summary s
LEFT JOIN production_event e
       ON e.equipment_id = s.equipment_id
      AND e.event_ts >= s.shift_start
      AND e.event_ts <  s.shift_end
WHERE s.equipment_id = 7
GROUP BY s.shift_start, s.total_count
HAVING s.total_count <> COALESCE(SUM(e.quantity), 0);
```

**Key Points**

- Never overwrite an issued report silently. Issue a new revision that states what changed and why.
- Never fill gaps with interpolated values without disclosing it in the report.
- Treat "no data" and "zero" as different results, and show them differently.

### Delivery, Retention, and Archiving

| Method | Notes |
| --- | --- |
| Email | Convenient but unencrypted by default, so avoid sending sensitive data, and use distribution lists maintained by role |
| Network share | Use access control lists and a predictable folder scheme such as `/reports/<type>/<year>/<month>/` |
| Web portal or report server | Role-based access, searchable history, subscriptions |
| Printer or HMI | Immediate handover, but the printed copy must still match the archived record |
| Document management or MES/ERP system | Required in some regulated environments |

For long-term archiving, PDF/A (the ISO 19005 family for archival PDF) is commonly used because it embeds fonts and avoids external dependencies. Keep a machine-readable copy (CSV or JSON) of the underlying data when analysis may be needed later.

Estimate storage with:

$$S = N_{reports} \cdot s \cdot R$$

where $N_{reports}$ is reports per day, $s$ is average file size, and $R$ is retention in days.

**Example**

For 20 machines with 3 shift reports each per day, 150 KB per report, retained 365 days:

$$S = 60 \cdot 150\ \text{KB} \cdot 365 = 3.285\ \text{GB (approximately)}$$

Report files are small compared with raw logs, but the retention period may be many years in regulated industries.

### Compliance and Electronic Records

Where reports serve as regulated records (for example pharmaceutical, food, or medical-device manufacturing), requirements such as FDA 21 CFR Part 11 and EU Annex 11 may apply. Whether a particular report falls under them, and what exactly is required, must be assessed for the specific application and jurisdiction. Common technical controls include:

- **Audit trail:** secure, time-stamped records of creation, modification, and deletion, which do not obscure earlier values.
- **Access control:** unique user identities and role-based permissions for generating, reviewing, and approving.
- **Electronic signatures:** signature manifestations that include the signer, date and time, and the meaning of the signature (for example review or approval).
- **Record integrity:** hashing or digital signatures, write-once or access-controlled storage, and protection against undetected change.
- **Data integrity principles:** ALCOA+ (attributable, legible, contemporaneous, original, accurate, plus complete, consistent, enduring, available).
- **Validation:** documented evidence that the report generation system does what it is intended to do, including calculation verification.

```mermaid
stateDiagram-v2
    [*] --> Generated
    Generated --> UnderReview: Submitted for review
    UnderReview --> Approved: Reviewer signs
    UnderReview --> Rejected: Deviation or error found
    Rejected --> Generated: Corrected and regenerated as a new revision
    Approved --> Archived: Locked and stored with hash
    Archived --> [*]
```

### Performance Considerations

- Index the columns used for time-window and equipment filtering, typically `(equipment_id, timestamp)`.
- Prefer pre-aggregated summary tables or materialized views for recurring reports, and refresh them on a schedule or on event.
- Partition large raw tables by time so queries can skip irrelevant partitions.
- Set a statement timeout on report accounts so a bad ad hoc query cannot degrade the logging database.
- Run heavy reports against a read replica or reporting copy, so that report load never competes with PLC data logging.
- Stagger scheduled reports instead of starting all of them at the same minute, since shift changes concentrate load.
- Limit ad hoc date ranges and row counts, and paginate large outputs.

### Security

| Risk | Mitigation |
| --- | --- |
| SQL injection through report parameters | Use parameterized queries and validate parameter types and ranges |
| Over-privileged report accounts | Use read-only accounts limited to the required views |
| Sensitive data in email | Use secure links to a portal or encrypted channels, and restrict recipients |
| Report templates altered | Keep templates under version control with change review |
| CSV formula injection | If operator-entered text is exported to CSV and opened in spreadsheets, neutralize leading `=`, `+`, `-`, `@` characters |
| Credentials in scripts | Store them in a secrets manager or environment variables, not in the report definition |
| Exposure of the plant network | Keep the reporting server in an operations or DMZ zone and avoid direct enterprise access to controllers |

### Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Report totals differ from the HMI | Different definitions, window boundaries, or time zones | Align definitions, use UTC windows from the shift calendar |
| Missing last minutes of a shift | Report ran before store-and-forward data arrived | Increase grace period or trigger from the PLC acknowledgement |
| Duplicate rows or double counts | Retried inserts without idempotent keys, or joins multiplying rows | Add unique keys, check join cardinality |
| Division-by-zero error | Machine did not run in the period | Use `NULLIF` and display "n/a" |
| OEE above 100% | Wrong ideal cycle time or counting errors | Verify the standard rate and the part counter source |
| Downtime longer than the shift | State durations not clipped to the window | Clip with `GREATEST` and `LEAST` |
| Hour shift at daylight-saving change | Local time used for boundaries | Use UTC and a shift calendar table |
| Report generation is slow | Scanning raw tables, missing indexes | Pre-aggregate, index, and use a reporting replica |
| Garbled characters | Encoding mismatch | Use UTF-8 for files and set the PDF font to one with the required glyphs |
| Scheduled report did not run | Service account disabled, scheduler failure | Monitor the run log and alarm on missing runs |
| Layout breaks on long text | Unbounded text fields | Truncate or wrap fields and test with long values |

### Testing and Validation Checklist

1. Recalculate several KPIs by hand or in an independent tool and compare them with the report.
2. Run the report across a shift boundary, a midnight boundary, and a daylight-saving change.
3. Interrupt the database or network, restore it, and confirm the report waits for or flags missing data.
4. Generate a report for a period with no production, no downtime, and no alarms, and confirm that it renders cleanly.
5. Feed text fields containing quotes, markup, line breaks, and very long strings.
6. Re-run the same parameters and confirm identical numbers.
7. Verify that hash values and the manifest match the stored files.
8. Test access control: confirm that unauthorized roles cannot read or alter reports.
9. Confirm that report load does not affect logging performance or control scan times.
10. Open outputs in the target consumers (email client, PDF viewer, spreadsheet) with representative regional settings.

### Best Practices

- Define every KPI formula and period boundary in writing, and print the definitions or a reference on the report.
- Report from stored data using parameters, and keep the generation process outside the control path.
- Use UTC in storage, a shift calendar table for boundaries, and local time only for display.
- Pre-aggregate in the PLC for counts and in the data layer for trends.
- Build idempotent, re-runnable generators and log every run with its parameters and output hash.
- Show data completeness and mark provisional results.
- Revise issued reports through new revisions, never silent overwrites.
- Reconcile PLC totals with database totals regularly.
- Keep report templates, queries, and scripts in version control with review.
- Match retention and integrity controls to the regulatory and business need.
- Monitor the reporting service itself (missed runs, failures, queue delay) and alarm on problems.

**Conclusion**

Report generation converts logged PLC data into reproducible, trustworthy documents. Reliable results come from clearly defined KPIs, controller-side snapshots delivered through an idempotent handshake, a data layer with UTC timestamps and a shift calendar, parameterized queries, and a generator that checks data completeness before issuing output. Adding hashing, controlled access, versioned templates, and disciplined revision handling turns ordinary shift summaries into records that stand up to audit.

**Related Topics**

- Overall Equipment Effectiveness (OEE) and TEEP calculation methods
- Downtime reason coding and state models (for example PackML states)
- Alarm management performance metrics (ISA-18.2, EEMUA 191)
- Statistical process control charts and capability analysis
- Electronic batch records and the ISA-88 batch model
- 21 CFR Part 11, EU Annex 11, and ALCOA+ data integrity principles
- SCADA and HMI reporting modules and scheduling
- BI dashboards and visualization for manufacturing data
- Materialized views, partitioning, and time-series database features
- PDF/A archiving and long-term record retention
- Industrial cybersecurity for reporting servers (IEC 62443)
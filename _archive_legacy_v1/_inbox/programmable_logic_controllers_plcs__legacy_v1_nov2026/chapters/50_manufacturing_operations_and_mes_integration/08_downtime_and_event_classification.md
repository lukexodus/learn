## Downtime and Event Classification

Downtime and event classification turns raw PLC signals (run bits, faults, sensor conditions, operator inputs) into time-stamped, categorized records that a Manufacturing Execution System (MES) can aggregate into availability, OEE (Overall Equipment Effectiveness), Pareto, and root-cause analysis. The PLC is the authoritative source of "what state was the machine in, and when." The MES adds business context such as shift, order, product, and reason hierarchy.

**Key Points**

- A machine has exactly one **state** at a time. A state interval has a start time, an end time, and a classification.
- An **event** is a discrete occurrence (alarm raised, E-stop pressed, order started). A **downtime event** is a state interval in a non-producing state, plus a reason.
- Classification has two layers: **automatic** (derived deterministically in the PLC from signals) and **manual** (operator-selected reason, usually through the HMI).
- Use a **priority-ordered state resolver** so overlapping conditions (a fault while starved) resolve to one state.
- Distinguish **root-cause** stops from **consequential** stops (starved or blocked because a neighboring machine stopped).
- Timestamp in **UTC**, use stable **event IDs**, and deliver to the MES with **store-and-forward** and **idempotent acknowledgment**.
- Reason-code taxonomies are plant policy. Keep the PLC logic and the MES taxonomy decoupled so the taxonomy can change without a PLC download.

---

### Core Concepts

#### Terminology

| Term | Definition |
| --- | --- |
| **Machine state** | Mutually exclusive condition of equipment (Producing, Faulted, Starved, and so on). |
| **State interval** | A record of one state: start time, end time, duration. |
| **Event** | A discrete, time-stamped occurrence with no duration of its own (alarm activation, mode change). |
| **Downtime** | Time during scheduled production in which the asset is not producing as intended. |
| **Reason code** | An identifier from a controlled list explaining why a downtime interval occurred. |
| **Root-cause event** | The first condition that stopped production. |
| **Consequential event** | A stop caused by another asset's stop (starved, blocked). |
| **Micro-stop (minor stop)** | A short stop below a plant-defined duration threshold, typically not individually reason-coded. |
| **Alarm** | A condition requiring operator attention. Not every alarm causes downtime. |

An alarm is not a downtime event. A low-level warning may be logged without affecting state, while a single fault may create a downtime interval and several alarms. Keep the alarm log and the state-interval log as separate data streams that can be correlated by timestamp or fault ID.

#### Why Classification Matters

OEE, the standard productivity metric, is the product of three factors:

$$OEE = A \times P \times Q$$



$$A = \frac{T_{operating}}{T_{planned}}, \quad P = \frac{N_{total}\cdot t_{ideal}}{T_{operating}}, \quad Q = \frac{N_{good}}{N_{total}}$$

Here $A$ is availability, $P$ is performance, $Q$ is quality, $T_{planned}$ is planned production time, $T_{operating}$ is planned time minus downtime counted against availability, $t_{ideal}$ is the ideal cycle time, $N_{total}$ is total units produced, and $N_{good}$ is good units. Downtime classification determines which stops reduce $T_{operating}$ (an availability loss) and which are excluded as planned.

Reliability metrics also depend on clean failure classification:

$$MTBF = \frac{T_{operating}}{N_{failures}}, \quad MTTR = \frac{T_{repair}}{N_{failures}}, \quad A_{inherent} = \frac{MTBF}{MTBF + MTTR}$$

#### Time Loss Cascade

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 350" width="820" height="350" role="img" font-family="sans-serif">

<title>Time Loss Cascade (svg_diagram)</title>

<rect width="820" height="350" fill="`#ffffff`" />

<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="`#222222`">Time Loss Cascade (svg_diagram)</text>

<text x="410" y="44" text-anchor="middle" font-size="11" fill="`#555555`">Illustrative proportions only</text>



<text x="200" y="76" text-anchor="end" font-size="13" fill="`#222222`">Calendar Time</text>

<rect x="210" y="56" width="500" height="28" fill="`#bfdbfe`" stroke="`#1e40af`" />

<text x="460" y="75" text-anchor="middle" font-size="12" fill="`#1e3a8a`">100%</text>



<text x="200" y="136" text-anchor="end" font-size="13" fill="`#222222`">Planned Production Time</text>

<rect x="210" y="116" width="400" height="28" fill="`#bbf7d0`" stroke="`#166534`" />

<text x="410" y="135" text-anchor="middle" font-size="12" fill="`#14532d`">80%</text>

<rect x="610" y="116" width="100" height="28" fill="`#fecaca`" stroke="`#b91c1c`" />

<text x="610" y="160" font-size="11" fill="`#7f1d1d`">Planned downtime</text>



<text x="200" y="196" text-anchor="end" font-size="13" fill="`#222222`">Operating Time</text>

<rect x="210" y="176" width="330" height="28" fill="`#bbf7d0`" stroke="`#166534`" />

<text x="375" y="195" text-anchor="middle" font-size="12" fill="`#14532d`">66%</text>

<rect x="540" y="176" width="70" height="28" fill="`#fecaca`" stroke="`#b91c1c`" />

<text x="540" y="220" font-size="11" fill="`#7f1d1d`">Unplanned stops (Availability)</text>



<text x="200" y="256" text-anchor="end" font-size="13" fill="`#222222`">Net Operating Time</text>

<rect x="210" y="236" width="290" height="28" fill="`#bbf7d0`" stroke="`#166534`" />

<text x="355" y="255" text-anchor="middle" font-size="12" fill="`#14532d`">58%</text>

<rect x="500" y="236" width="40" height="28" fill="`#fecaca`" stroke="`#b91c1c`" />

<text x="500" y="280" font-size="11" fill="`#7f1d1d`">Small stops, reduced speed (Performance)</text>



<text x="200" y="316" text-anchor="end" font-size="13" fill="`#222222`">Fully Productive Time</text>

<rect x="210" y="296" width="270" height="28" fill="`#86efac`" stroke="`#166534`" />

<text x="345" y="315" text-anchor="middle" font-size="12" fill="`#14532d`">54%</text>

<rect x="480" y="296" width="20" height="28" fill="`#fecaca`" stroke="`#b91c1c`" />

<text x="506" y="315" font-size="11" fill="`#7f1d1d`">Quality loss</text>

</svg>

---

### Classification Frameworks

#### The Six Big Losses

The Six Big Losses, from Total Productive Maintenance (TPM), are the common backbone for top-level classification:

| # | Loss | OEE Factor | Typical Data Source |
| --- | --- | --- | --- |
| 1 | Equipment failure (breakdowns) | Availability | Fault bits, drive faults |
| 2 | Setup and adjustments (changeover) | Availability | Recipe or product change, operator mode |
| 3 | Idling and minor stops | Performance | Short-stop counter, sensor jams |
| 4 | Reduced speed | Performance | Actual vs. ideal rate |
| 5 | Process defects (scrap, rework) | Quality | Reject counters, inspection |
| 6 | Reduced yield (startup) | Quality | Rejects after restart |

Some plants treat minor stops as availability losses and others as performance losses. The boundary is a **policy decision**: document it and apply it consistently.

#### Planned vs. Unplanned

| Category | Examples | Counts Against Availability? |
| --- | --- | --- |
| **Not scheduled** | No demand, plant shutdown, holidays | No (outside planned production time) |
| **Planned downtime** | Scheduled breaks, planned maintenance, scheduled cleaning | Policy-dependent; often excluded |
| **Changeover/setup** | Product or format change | Policy-dependent; often tracked separately |
| **Unplanned downtime** | Breakdowns, jams, material shortage, no operator | Yes |
| **Consequential** | Starved, blocked | Policy-dependent (machine-level vs. line-level OEE) |

#### Hierarchical Reason-Code Tree

A multi-level tree gives drill-down without forcing operators through every level. A common structure:

- **Level 1 (Category):** Planned / Unplanned / External / Not Scheduled
- **Level 2 (Domain):** Equipment, Process, Material, Labor, Utilities, Quality
- **Level 3 (Group):** Mechanical, Electrical, Pneumatic, Software
- **Level 4 (Specific reason):** "Infeed jam", "Servo drive overtemperature"

Example numeric code ranges (a design convention, not a standard):

| Range | Domain |
| --- | --- |
| 1000-1999 | Equipment |
| 2000-2999 | Process |
| 3000-3999 | Material and flow |
| 4000-4999 | Labor and organizational |
| 5000-5999 | Utilities and external |
| 6000-6999 | Planned |
| 9000-9999 | Unassigned/unknown |

Example reason table:

| Code | Name | L1 | L2 | Source |
| --- | --- | --- | --- | --- |
| 1107 | Infeed jam | Unplanned | Equipment-Mechanical | Auto (fault 2041) |
| 1210 | Servo drive fault | Unplanned | Equipment-Electrical | Auto |
| 2105 | Product out of spec, adjusting | Unplanned | Process | Operator |
| 3001 | Starved (upstream) | Unplanned | Material flow | Auto |
| 3002 | Blocked (downstream) | Unplanned | Material flow | Auto |
| 3010 | Packaging material shortage | Unplanned | Material | Operator |
| 4001 | No operator available | Unplanned | Labor | Operator |
| 5001 | Compressed air pressure low | External | Utilities | Auto |
| 6001 | Scheduled break | Planned | Planned | Auto (schedule) |
| 6002 | Changeover | Planned | Setup | Auto |
| 9999 | Unassigned stop | Unplanned | Unclassified | Auto (default) |

#### Standard State Models

**ISA-88 Part 5 / OMAC PackML** defines a standard state model for packaging machines, adopted well beyond packaging. Its states are divided into acting states (transient) and wait states (stable).

| PackML State | Type | Typical Downtime Classification |
| --- | --- | --- |
| Execute | Acting | Producing |
| Idle | Wait | Idle (no demand or ready); usually not downtime |
| Starting, Resetting, Unholding, Unsuspending | Acting | Startup or transition time (policy: planned or loss) |
| Suspended / Suspending | Wait / Acting | Typically external process conditions (starved or blocked) |
| Held / Holding | Wait / Acting | Typically internal conditions or operator hold |
| Stopped / Stopping | Wait / Acting | Controlled stop; classified by stop reason |
| Aborted / Aborting | Wait / Acting | Fault or E-stop |
| Clearing | Acting | Fault recovery |
| Complete / Completing | Wait / Acting | End of batch or order |

PackML-conformant machines typically expose a stop-reason tag and per-state time accumulators (state current time and cumulative time) through PackTags. Exact tag names and structure vary by version and implementation, so verify against the machine builder's documentation.

Other relevant standards and models:

- **ISO 22400-2** defines manufacturing operations KPIs (availability, effectiveness ratios, and others) with formulas and time-element definitions.
- **ISA-95 (IEC 62264)** defines the enterprise-control integration model and the production performance information exchanged between Level 2 (control) and Level 3 (MES).
- **SEMI E10** defines equipment states for semiconductor manufacturing (productive, standby, engineering, scheduled downtime, unscheduled downtime, non-scheduled time).

---

### Event Lifecycle

```mermaid
flowchart TD
    A["Sample signals each scan: E-stop, faults, mode, sensors, counters"] --> B["Debounce raw conditions"]
    B --> C["Priority resolver produces single machine state"]
    C --> D{"State changed?"}
    D -- "No" --> A
    D -- "Yes" --> E["Close previous interval: end time, duration"]
    E --> F["Attach first-out fault ID and latest reason code"]
    F --> G["Enqueue event in retentive buffer"]
    G --> H["Open new interval: start time"]
    H --> I{"Non-producing and reason needed?"}
    I -- "Yes" --> J["Raise ReasonRequired to HMI"]
    I -- "No" --> A
    J --> K["Operator selects reason code"]
    K --> A
    G --> L["Publish to MES via OPC UA or MQTT"]
    L --> M{"MES acknowledges event ID?"}
    M -- "No" --> L
    M -- "Yes" --> N["Dequeue event"]
    N --> O["MES: validate, split at shift boundary, reclassify, store"]
```

---

### PLC-Side Implementation

The following IEC 61131-3 Structured Text examples are vendor-neutral. Enumeration syntax, system-time functions, and retentive-memory declarations differ between platforms (CODESYS, TwinCAT, Siemens, Rockwell), so adapt them to the target runtime.

#### State Enumeration and Event Structure

```iecst
TYPE E_MachineState :
(
    Unknown        := 0,
    Producing      := 1,
    Idle           := 2,   // no order or demand; not downtime
    Starved        := 3,   // upstream not supplying
    Blocked        := 4,   // downstream not accepting
    PlannedStop    := 5,   // break, scheduled cleaning
    Changeover     := 6,
    Faulted        := 7,
    EStop          := 8,
    Maintenance    := 9,
    UnassignedStop := 10,  // stopped with active order, no known cause
    PowerOff       := 11   // controller not running
) UINT;
END_TYPE

TYPE ST_StateEvent :
STRUCT
    ulEventId    : ULINT;   // monotonic, persisted across restarts
    eState       : E_MachineState;
    uiFaultId    : UINT;    // first-out fault number, 0 if none
    uiReasonCode : UINT;    // operator or auto-assigned, 0 if none
    udiOrderId   : UDINT;
    ulStartMs    : ULINT;   // UTC epoch milliseconds
    ulEndMs      : ULINT;
    ulDurationMs : ULINT;
END_STRUCT
END_TYPE
```

#### Priority-Based State Resolver

When several conditions are true at once, the resolver picks one state by a fixed priority. Safety and fault conditions outrank flow conditions, and flow conditions outrank normal running.

```iecst
FUNCTION_BLOCK FB_MachineStateResolver
VAR_INPUT
    bEStopActive   : BOOL;
    bFaultActive   : BOOL;
    bMaintMode     : BOOL;
    bChangeover    : BOOL;
    bPlannedStop   : BOOL;
    bBlockedRaw    : BOOL;   // downstream-full sensor
    bStarvedRaw    : BOOL;   // upstream-empty sensor
    bRunning       : BOOL;   // machine actively producing
    bOrderActive   : BOOL;
    tDebounce      : TIME := T#3S;
END_VAR
VAR_OUTPUT
    eState         : E_MachineState;
END_VAR
VAR
    tonBlocked     : TON;
    tonStarved     : TON;
END_VAR

// Delay the rising edge only, to prevent flicker from product gaps
tonBlocked(IN := bBlockedRaw, PT := tDebounce);
tonStarved(IN := bStarvedRaw, PT := tDebounce);

IF bEStopActive THEN
    eState := E_MachineState.EStop;
ELSIF bFaultActive THEN
    eState := E_MachineState.Faulted;
ELSIF bMaintMode THEN
    eState := E_MachineState.Maintenance;
ELSIF bChangeover THEN
    eState := E_MachineState.Changeover;
ELSIF bPlannedStop THEN
    eState := E_MachineState.PlannedStop;
ELSIF tonBlocked.Q THEN
    eState := E_MachineState.Blocked;
ELSIF tonStarved.Q THEN
    eState := E_MachineState.Starved;
ELSIF bRunning THEN
    eState := E_MachineState.Producing;
ELSIF NOT bOrderActive THEN
    eState := E_MachineState.Idle;
ELSE
    eState := E_MachineState.UnassignedStop;
END_IF
```

The `UnassignedStop` state is deliberate. If the machine is stopped, an order is active, and no known cause exists, the PLC must not silently classify it as Idle or Producing. Surfacing it as unassigned makes the HMI prompt the operator and keeps the data honest.

#### State Interval Tracker

The tracker closes an interval whenever the resolved state changes. It latches the first fault ID seen in the interval (first-out logic) and the most recent operator reason.

```iecst
FUNCTION_BLOCK FB_StateEventTracker
VAR_INPUT
    eState       : E_MachineState;
    uiFaultId    : UINT;     // active first-out fault number, 0 if none
    uiReasonCode : UINT;     // operator selection, 0 if none
    udiOrderId   : UDINT;
    ulNowMs      : ULINT;    // UTC epoch ms from platform system-time function
END_VAR
VAR_OUTPUT
    bEventClosed : BOOL;     // TRUE for one scan when stEvent is valid
    stEvent      : ST_StateEvent;
END_VAR
VAR
    bInit         : BOOL;
    ePrev         : E_MachineState;
    ulStartMs     : ULINT;
    ulNextId      : ULINT := 1;   // declare retentive/persistent on the instance
    uiFaultLatch  : UINT;
    uiReasonLatch : UINT;
END_VAR

bEventClosed := FALSE;

IF NOT bInit THEN
    ePrev     := eState;
    ulStartMs := ulNowMs;
    bInit     := TRUE;
END_IF

// 1. Close the previous interval on a state change
IF eState <> ePrev THEN
    stEvent.ulEventId    := ulNextId;
    stEvent.eState       := ePrev;
    stEvent.uiFaultId    := uiFaultLatch;
    stEvent.uiReasonCode := uiReasonLatch;
    stEvent.udiOrderId   := udiOrderId;
    stEvent.ulStartMs    := ulStartMs;
    stEvent.ulEndMs      := ulNowMs;
    stEvent.ulDurationMs := ulNowMs - ulStartMs;

    ulNextId      := ulNextId + 1;
    bEventClosed  := TRUE;

    ePrev         := eState;
    ulStartMs     := ulNowMs;
    uiFaultLatch  := 0;
    uiReasonLatch := 0;
END_IF

// 2. Latch context for the (new or continuing) interval
IF (uiFaultId <> 0) AND (uiFaultLatch = 0) THEN
    uiFaultLatch := uiFaultId;      // first-out: keep the earliest fault
END_IF
IF uiReasonCode <> 0 THEN
    uiReasonLatch := uiReasonCode;  // latest operator selection wins
END_IF
```

Latching after the transition block ensures a fault active on the same scan as the state change is captured for the new interval rather than lost.

#### Store-and-Forward Event Queue

A retentive ring buffer holds closed events until the MES acknowledges them by event ID. Acknowledging by ID, rather than by a toggling bit, makes duplicate acknowledgments harmless.

```iecst
FUNCTION_BLOCK FB_EventQueue
VAR_INPUT
    bEnqueue : BOOL;           // connect to bEventClosed
    stIn     : ST_StateEvent;
    ulAckId  : ULINT;          // last event ID confirmed by MES
END_VAR
VAR_OUTPUT
    stOut     : ST_StateEvent; // oldest unacknowledged event
    bPending  : BOOL;
    uiCount   : UINT;
    bOverflow : BOOL;          // latched; requires an operator or MES reset policy
END_VAR
VAR
    aBuf   : ARRAY[0..255] OF ST_StateEvent;  // size to expected outage duration
    uiHead : UINT;
    uiTail : UINT;
END_VAR

IF bEnqueue THEN
    IF uiCount < 256 THEN
        aBuf[uiHead] := stIn;
        uiHead  := (uiHead + 1) MOD 256;
        uiCount := uiCount + 1;
    ELSE
        bOverflow := TRUE;   // policy decision: drop newest, drop oldest, or aggregate
    END_IF
END_IF

// Pop only when the acknowledged ID matches the head of the queue
IF (uiCount > 0) AND (ulAckId = aBuf[uiTail].ulEventId) THEN
    uiTail  := (uiTail + 1) MOD 256;
    uiCount := uiCount - 1;
END_IF

bPending := uiCount > 0;
IF bPending THEN
    stOut := aBuf[uiTail];
END_IF
```

Design notes:

- Declare the buffer and `ulNextId` in retentive or persistent memory so event IDs stay unique across power cycles. Retentive-memory capacity and write endurance vary by hardware, so verify them for your controller.
- For long network outages, size the buffer from the expected event rate and the longest outage you must survive, or aggregate micro-stops into counters so the buffer is not flooded.

#### Power-Loss Gap Detection

A controller that is powered off cannot record its own downtime. A heartbeat timestamp in retentive memory lets the first scan after restart reconstruct the gap:

```iecst
// Cyclic (for example every 5 s): persist the heartbeat
IF tonHeartbeat.Q THEN
    ulLastAliveMs := ulNowMs;        // retentive variable
END_IF

// First scan after start-up
IF xFirstScan THEN
    IF (ulNowMs - ulLastAliveMs) > 10000 THEN   // gap threshold in ms
        // Create a PowerOff event:
        //   start = ulLastAliveMs, end = ulNowMs, state = PowerOff
        // The start time is accurate only to the heartbeat period.
    END_IF
END_IF
```

#### Operator Reason Entry

For stops that the PLC cannot classify automatically (`UnassignedStop`, or a generic fault), the PLC and HMI cooperate:

1. The PLC raises `bReasonRequired` once the stop exceeds a grace period (for example, longer than the micro-stop threshold).
2. The HMI shows only the reason codes valid for the current state and equipment module (a filtered list).
3. The operator selects a code, and the HMI writes it to `uiReasonCode`.
4. The tracker latches it into the open interval and sends it with the closed event.
5. The MES permits retrospective edits within an authorized time window, with an audit trail.

A single stop sometimes has more than one cause over time. The PLC captures one reason per interval, and the MES handles splitting (see below).

#### Micro-Stop Handling

Individually recording every brief stop can overwhelm buffers and operators. Common approaches:

| Approach | Description |
| --- | --- |
| **Counters** | The PLC keeps a short-stop count and cumulative duration per shift or order, without a per-event record. |
| **Threshold** | Stops under a plant-defined duration (commonly in the range of seconds to a few minutes) get an automatic "minor stop" code and need no operator input. |
| **Hybrid** | Counters for stops under the threshold, full event records above it. |

The threshold value is plant policy. [Inference] Values around one to five minutes are common in practice, but there is no universal standard.

#### Fault-to-Reason Mapping

| Approach | Pros | Cons |
| --- | --- | --- |
| **PLC-side lookup table** | Works offline, deterministic, immediate | Changing the taxonomy requires a PLC download |
| **MES-side mapping** | Taxonomy changes need no PLC change, central governance | Depends on connectivity for real-time views |
| **Hybrid (recommended)** | PLC sends the raw fault ID plus a default reason code, and the MES may remap | Requires version control of both mapping tables |

---

### First-Out Logic and Root-Cause vs. Consequential Stops

When one machine fails, neighbors typically stop because of it. Without logic to distinguish the two, reports show many unrelated "faults" that are really one failure.

**Example:** A filler jams. The capper downstream becomes starved, and the labeler after it becomes starved. The report should show one root cause (filler jam) and two consequential stops (starved).

Techniques:

- **First-out latching:** Latch the first fault ID in an interval and ignore later ones until the state changes.
- **Flow-state classification:** Classify stops caused by missing or excess product at the machine boundary as Starved or Blocked rather than Faulted.
- **Line-level aggregation:** A line controller (or the MES) designates a constraint machine and uses its state to drive line-level OEE, with other machines' stops tagged consequential.
- **Propagation timestamps:** Compare start times across machines. The earliest stop within a connected sequence is the root-cause candidate. [Inference] Accuracy depends on time synchronization and on whether buffers between machines mask the propagation delay.

---

### Time Handling

| Concern | Guidance |
| --- | --- |
| **Time base** | Store UTC (epoch milliseconds or ISO 8601 with `Z`). Convert to local time only for display. This avoids daylight-saving ambiguity. |
| **Synchronization** | Synchronize controllers via NTP or PTP so cross-machine comparison is valid. |
| **Resolution** | Event timestamps are quantized to the scan cycle unless hardware-timestamped inputs are used. |
| **Clock steps** | A wall-clock correction during an open interval can produce a negative or distorted duration. Guard against negative durations, or compute duration from a monotonic counter and use wall-clock time only for start and end labels. |
| **Shift boundaries** | Do not split intervals in the PLC. The MES splits intervals that cross shift, day, or order boundaries. |

---

### PLC-to-MES Integration

#### Transport Options

| Transport | Notes |
| --- | --- |
| **OPC UA** | Expose current state and a structured last-event node, or use OPC UA Alarms & Conditions for alarm events. Clients subscribe to changes. |
| **MQTT (including Sparkplug B)** | Lightweight publish/subscribe. Sparkplug B adds birth and death certificates, which help the MES detect controller disconnects. |
| **Edge gateway / REST** | A gateway reads PLC tags, handles buffering, and calls MES APIs. |
| **Direct SQL** | Possible on some platforms, but couples the PLC to the database schema. Generally less preferred. |

#### Delivery Semantics

- Aim for **at-least-once delivery** from PLC to MES, with the PLC retaining events until acknowledged.
- Make the MES **idempotent**: key records on `(asset_id, event_id)` so replays do not create duplicates.
- Send **both start and end notifications** if real-time dashboards must show a stop in progress. The closed-interval record is the authoritative one.
- Include a **heartbeat** so the MES can distinguish "no events" from "disconnected."

#### Example Event Payload

```json
{
  "schemaVersion": "1.2",
  "assetId": "SITE1/PACK/LINE01/FILLER01",
  "eventId": 48213,
  "eventType": "STATE_INTERVAL",
  "state": "FAULTED",
  "startUtc": "2026-11-17T03:12:44.210Z",
  "endUtc": "2026-11-17T03:24:51.870Z",
  "durationMs": 727660,
  "faultId": 2041,
  "reasonCode": 1107,
  "reasonSource": "AUTO",
  "orderId": "WO-100245",
  "controllerId": "PLC-PK01"
}
```

---

### MES-Side Processing

Once the PLC delivers state intervals, the MES typically:

1. **Validates:** rejects negative or zero durations, unknown states, and unknown reason codes (routing them to an exception queue).
2. **De-duplicates:** by `(asset_id, event_id)`.
3. **Enriches:** adds shift, product, work order, and line from schedules.
4. **Splits:** divides intervals crossing shift or order boundaries into separate records.
5. **Classifies:** maps state and reason code to the planned/unplanned category and to OEE loss buckets using current policy.
6. **Merges or reclassifies:** applies operator corrections with an audit trail (who, when, old value, new value, comment).
7. **Aggregates:** produces availability, MTBF, MTTR, and Pareto views.

#### Example Schema

```sql
CREATE TABLE reason_code (
    reason_id    INTEGER      PRIMARY KEY,
    reason_name  VARCHAR(120) NOT NULL,
    category     VARCHAR(20)  NOT NULL,   -- PLANNED / UNPLANNED / EXTERNAL / NOT_SCHEDULED
    domain       VARCHAR(40)  NOT NULL,   -- EQUIPMENT, PROCESS, MATERIAL, ...
    counts_vs_availability BOOLEAN NOT NULL,
    is_active    BOOLEAN      NOT NULL DEFAULT TRUE
);

CREATE TABLE machine_state_event (
    asset_id      VARCHAR(64)  NOT NULL,
    event_id      BIGINT       NOT NULL,
    state_name    VARCHAR(30)  NOT NULL,
    fault_id      INTEGER,
    reason_id     INTEGER REFERENCES reason_code(reason_id),
    reason_source VARCHAR(10)  NOT NULL,  -- AUTO / OPERATOR / EDITED
    order_id      VARCHAR(40),
    shift_id      VARCHAR(10),
    start_utc     TIMESTAMP    NOT NULL,
    end_utc       TIMESTAMP    NOT NULL,
    duration_ms   BIGINT       NOT NULL CHECK (duration_ms >= 0),
    PRIMARY KEY (asset_id, event_id)
);

CREATE TABLE machine_state_event_audit (
    audit_id      BIGINT PRIMARY KEY,
    asset_id      VARCHAR(64) NOT NULL,
    event_id      BIGINT      NOT NULL,
    changed_by    VARCHAR(64) NOT NULL,
    changed_utc   TIMESTAMP   NOT NULL,
    old_reason_id INTEGER,
    new_reason_id INTEGER,
    comment       VARCHAR(255)
);
```

#### Example Pareto Query

```sql
SELECT r.reason_name,
       COUNT(*)                     AS occurrences,
       SUM(e.duration_ms) / 60000.0 AS minutes_lost
FROM   machine_state_event e
JOIN   reason_code r ON r.reason_id = e.reason_id
WHERE  e.asset_id = 'SITE1/PACK/LINE01/FILLER01'
  AND  e.start_utc >= CURRENT_TIMESTAMP - INTERVAL '7 days'
  AND  r.category = 'UNPLANNED'
GROUP  BY r.reason_name
ORDER  BY minutes_lost DESC
LIMIT  10;
```

**Output** (illustrative)

| reason_name | occurrences | minutes_lost |
| --- | --- | --- |
| Infeed jam | 31 | 214.5 |
| Packaging material shortage | 6 | 96.0 |
| Starved (upstream) | 44 | 71.2 |
| Servo drive fault | 3 | 58.4 |

---

### Worked Example

**Scenario:** An 8-hour shift (480 min) on a packaging machine. Ideal rate is 60 units/min.

| Interval | Duration | State | Classification |
| --- | --- | --- | --- |
| Scheduled break | 30 min | PlannedStop | Planned |
| Cleaning | 15 min | PlannedStop | Planned |
| Infeed jam | 12 min | Faulted | Unplanned (Equipment) |
| Format changeover | 25 min | Changeover | Setup (counted against availability in this plant's policy) |
| Upstream starved | 8 min | Starved | Unplanned (Flow) |
| Production | remainder | Producing | Productive |

Production totals are 22,000 units, of which 21,560 are good.

1. Planned production time: $480 - 30 - 15 = 435$ min. (The example then assumes 450 for a round figure: only the 30-minute break is excluded, with cleaning counted as planned production. Policy determines this, so we use $T_{planned} = 450$ min.)
2. Unplanned and setup loss: $12 + 25 + 8 = 45$ min, so $T_{operating} = 450 - 45 = 405$ min.
3. Availability: $A = 405 / 450 = 0.900$
4. Performance: $P = \dfrac{22000}{405 \times 60} = \dfrac{22000}{24300} \approx 0.905$
5. Quality: $Q = \dfrac{21560}{22000} = 0.980$
6. OEE: $0.900 \times 0.905 \times 0.980 \approx 0.799$ (about 79.9%)

Cross-check using the direct form: $\dfrac{21560}{450 \times 60} = \dfrac{21560}{27000} \approx 0.799$. ✓

The example shows how a policy choice (whether cleaning and starved time count against availability) changes the result directly. Record the policy alongside the data.

---

### Design Best Practices

- **One state at a time:** enforce mutual exclusivity through a priority resolver, not scattered coil logic.
- **Separate detection from classification:** the PLC detects state and raw cause (fault ID). Taxonomy and policy live primarily in the MES.
- **Default to "Unassigned," never to "Running":** unknown stops must be visible.
- **Debounce flow conditions:** starved and blocked sensors flicker with product gaps.
- **Persist what matters:** event IDs, the buffer, and the heartbeat.
- **Version your reason-code list:** include a taxonomy version in event payloads or MES records so historical reports remain reproducible.
- **Limit operator choices:** filter the reason list by state and equipment module, and keep it short.
- **Audit every edit:** keep who, when, old value, and new value.
- **Document policies:** whether changeover, cleaning, starved, and blocked count against availability should be written down and applied consistently.
- **Keep the PLC scan light:** do arrays, string handling, and heavy aggregation in the MES or edge device where possible.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Overlapping state bits without priority | Double-counted or flickering states | Single resolver with fixed priority |
| Local-time timestamps | Duplicate or missing hour at daylight-saving changes | Store UTC |
| Non-persistent event IDs | Duplicates or collisions after restart | Retentive/persistent counter |
| No power-loss handling | Silent gaps in the timeline | Heartbeat and restart gap event |
| Free-text reasons | Un-analyzable data | Controlled code list, optional comment |
| Too many reason codes | Operators pick the first item or "Other" | Hierarchical, filtered lists |
| Counting consequential stops as machine faults | Misleading Pareto charts | First-out and flow states |
| Closing intervals only on state change | Open intervals invisible in real time | Publish start notifications or the current state and elapsed time |
| Unbounded buffer growth | Memory exhaustion during outages | Fixed ring buffer plus an overflow policy |
| Changing taxonomy without versioning | Inconsistent history | Taxonomy version fields |

### Testing and Validation

Test cases to verify before commissioning:

1. **Simultaneous conditions:** raise a fault while starved and while in changeover, and confirm the priority order.
2. **Rapid toggling:** flicker the starved sensor faster than the debounce time and confirm no event spam.
3. **Network outage:** disconnect the MES, generate more events than a few buffer slots, restore, and confirm no loss or duplication.
4. **Duplicate acknowledgment:** send the same `ulAckId` twice and confirm only one dequeue.
5. **Power cycle during an open fault:** confirm a PowerOff gap event is created and IDs continue monotonically.
6. **Clock step:** apply a time correction mid-interval and confirm durations are never negative.
7. **Boundary crossing:** run a stop across a shift change and confirm the MES splits it correctly.
8. **Reason-entry workflow:** confirm that an unassigned stop prompts the operator, that the code is latched, and that a late edit appears in the audit log.
9. **Reconciliation:** compare the sum of all state durations to elapsed time. They should match within the scan-cycle tolerance.

A useful invariant check:

$$\sum_{i} d_i = T_{elapsed}$$

where $d_i$ is the duration of each recorded interval. A mismatch indicates gaps (lost events) or overlaps (resolver or logging defects).

### Behavior Variability

Behavior varies by platform, including scan-time quantization, system-time function availability and resolution, retentive-memory capacity and endurance, enumeration syntax, and OPC UA/MQTT stack features. Validate each pattern on the target hardware and firmware before relying on it in production.

**Conclusion**

Reliable downtime classification comes from three layers working together: deterministic **state resolution** in the PLC, a **governed reason-code taxonomy** with operator and MES workflows on top, and **robust delivery** (UTC timestamps, persistent IDs, store-and-forward, idempotent acknowledgment). Keep detection close to the machine and policy close to the MES. Make unknowns visible rather than hiding them, and document every classification policy that affects the OEE arithmetic.

**Related Topics**

- OEE calculation and loss-bucket mapping
- ISA-95 / IEC 62264 production performance models
- PackML state model and PackTags
- ISO 22400 KPI definitions
- ISA-18.2 alarm management and alarm-to-downtime correlation
- Operator HMI design for reason-code entry
- OPC UA information modeling for state and event data
- MQTT Sparkplug B and edge gateways for store-and-forward
- MTBF/MTTR analysis and reliability-centered maintenance
- Line-level OEE and constraint-machine analysis
- Shift, order, and recipe context management in MES
- Time synchronization (NTP/PTP) for distributed controllers
- Data quality, audit trails, and regulated-environment record keeping
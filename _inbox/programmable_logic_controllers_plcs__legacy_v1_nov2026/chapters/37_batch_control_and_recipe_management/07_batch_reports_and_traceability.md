## Batch Reports and Traceability


### Overview

A **batch report** (often called an electronic batch record, EBR, or batch history) is the structured, time-ordered record of everything that happened while a batch was produced. **Traceability** is the ability to link that batch to the raw material lots, equipment, recipe versions, people, and downstream products it touched, in both directions. In PLC-based batch systems, the controller is the origin of most of this data. It executes the phase logic, reads the scales, flow meters, and temperature sensors, and detects the events (holds, alarms, overrides) that later appear in the report.

This topic covers the full data path: what is captured, where and how it is captured in the PLC, how it is stored and linked, how reports are generated and reviewed, and how integrity and regulatory requirements are met.

### Foundational Concepts

#### ISA-88 Refresher

ISA-88 (IEC 61512) is the batch control standard that models a process in two ways:

- **Physical model:** Enterprise, Site, Area, Process Cell, Unit, Equipment Module, Control Module.
- **Procedural model:** Procedure, Unit Procedure, Operation, Phase. A **phase** is the smallest procedural element that accomplishes a process-oriented task (for example, "Charge Material" or "Agitate"). Phases are typically implemented as PLC code with a defined state model.

A **recipe** is the set of information that defines the manufacturing requirements for a product. A **master recipe** is equipment-class-specific and approved for use. A **control recipe** is the batch-specific copy executed for one batch. The batch report documents the execution of one control recipe.

Phases are commonly implemented with a state model: Idle, Running, Complete, Pausing, Paused, Holding, Held, Restarting, Stopping, Stopped, Aborting, Aborted. State transitions are natural, high-value record trigger points.

#### Key Definitions

| Term | Meaning |
| --- | --- |
| Batch ID | Unique identifier of one production run of a recipe |
| Lot | A quantity of material with uniform identity and properties, tracked under one lot number |
| Genealogy | The network of "consumed by" and "produced by" relationships between lots and batches |
| Backward trace (trace-back) | From a finished lot to its inputs (materials, equipment, batches) |
| Forward trace (trace-forward) | From an input lot to every product and customer it reached |
| Audit trail | Secure, time-stamped, computer-generated record of who changed what, when, and why |
| Review by exception | Quality review focused on deviations rather than every data point |
| Electronic signature | A computer-data compilation of symbols executed as the legally binding equivalent of a handwritten signature |

### Purpose and Regulatory Drivers

| Driver | Typical Requirement |
| --- | --- |
| Pharmaceutical cGMP (for example, 21 CFR Parts 210/211, EU GMP) | Complete batch production and control records, including materials used, equipment, and who performed each step |
| Electronic records (21 CFR Part 11, EU GMP Annex 11) | Validation, audit trails, access control, electronic signatures, accurate record copies |
| Food safety (for example, FSMA Section 204 traceability, ISO 22000, FSSC 22000, GFSI schemes) | Lot-level tracking, Key Data Elements at Critical Tracking Events, rapid recall capability |
| Customer and contract quality (for example, automotive, aerospace, chemicals) | Certificates of analysis, lot genealogy, nonconformance records |
| Internal operations | Yield analysis, golden-batch comparison, root-cause analysis, cost accounting |

[Unverified] Regulatory citations, compliance dates, and retention periods change and differ by jurisdiction and product class. Confirm current requirements with the applicable regulation and your quality organization.

**Key Points**

- A batch report is only as trustworthy as the data capture, time synchronization, and audit controls beneath it.
- Traceability is a data-model problem as much as a control problem. Lot identifiers must be captured at the moment of use, not reconstructed later.
- Regulated and unregulated plants both benefit from the same architecture. Regulated plants add validation, signatures, and stricter audit trails.

### Anatomy of a Batch Report

A comprehensive batch report typically contains the following sections.

| Section | Contents | Primary Source |
| --- | --- | --- |
| Header | Batch ID, product code, quantity, recipe ID and version, process cell and unit, start and end time (UTC), status | Batch server, recipe system |
| Recipe snapshot | Formula parameters, setpoints, limits as executed, plus a version or hash | Control recipe |
| Material consumption | Material code, lot ID, container ID, planned vs. actual quantity, variance, tolerance result, weigh time | PLC (scale, flowmeter), barcode scanner |
| Equipment used | Unit, equipment modules, tank or line IDs, cleaning status, calibration status | Batch server, CMMS, PLC |
| Procedure execution log | Each phase with start time, end time, final state, duration | PLC phase logic |
| Process parameters | Critical Process Parameters (CPPs) as setpoint vs. actual, min/max/average, trend snapshots | PLC, historian |
| Alarms and events | Alarm activation, acknowledgment, return to normal, holds, aborts, interlock trips | PLC, SCADA event log |
| Operator actions | Manual additions, setpoint changes, overrides, comments, confirmations | HMI/SCADA, PLC |
| In-process and lab results | Sample IDs, assay results, pass/fail, links to LIMS | LIMS, manual entry |
| Deviations | Any out-of-tolerance event, with reason, impact, and disposition | Batch server, QA system |
| Yield and reconciliation | Theoretical vs. actual yield, mass balance | Calculated |
| Signatures | Operator, verifier, supervisor, QA review and release, with meaning and timestamp | Batch server, MES |

### Data Acquisition at the PLC Level

#### Capture Strategies

| Strategy | Description | Typical Use |
| --- | --- | --- |
| Event-triggered snapshot | Record values on a trigger such as phase start, phase complete, or alarm | Material weights, final temperatures, phase times |
| Periodic sampling | Record at fixed intervals while a phase runs | CPP trends (temperature, pressure, pH) |
| On-change with deadband | Record when a value changes by more than a threshold | Slowly varying values; reduces data volume |
| Min/max/average per phase | Compute running statistics in the PLC and report at phase end | Summary reporting, review by exception |
| High-resolution burst capture | Buffer fast samples around an event and upload on trigger | Pressure excursions, critical interlocks |

[Inference] Sampling intervals of one to ten seconds are common for slow thermal and chemical processes, but the correct interval depends on process dynamics and regulatory commitments. Fast processes need faster capture.

#### Timestamping

- Timestamp at the source (the PLC) when the event occurs, not when a downstream system receives it. Network delay and queueing otherwise distort the record.
- Store time in **UTC**. Local time with daylight saving transitions creates duplicate and missing hours in the record.
- Synchronize all clocks (PLC, servers, HMIs) via NTP or PTP, depending on required accuracy. Log time-synchronization failures as events.
- Record the timestamp together with a monotonic **sequence number**, so ordering survives clock adjustments.

#### Reporting Parameters in Phase Logic

Phase logic generally distinguishes three kinds of parameters:

- **Input parameters:** values the recipe passes to the phase (setpoint, target quantity, tolerance).
- **Output parameters:** values the phase returns (final weight, end temperature).
- **Report parameters:** values captured purely for the batch record (actual quantity, lot ID, actual duration).

Vendor batch products implement these differently, so consult the platform documentation.

### System Architecture

Data flows from field devices through the controller and a batch or MES layer into a relational store, then to report generation, review, and archive.

```mermaid
flowchart LR
    FD["Field Devices: scales, flowmeters, RTDs, scanners"] --> PLC["PLC: phase logic, local record queue"]
    PLC -->|"OPC UA or vendor driver"| BS["Batch Server / MES"]
    PLC -->|"Tag data"| HIST["Process Historian"]
    SC["SCADA / HMI"] --> BS
    BS --> DB[("Batch Database: records, events, genealogy")]
    HIST --> RG["Report Generator"]
    DB --> RG
    LIMS["LIMS / ERP"] <--> BS
    RG --> REV["QA Review and Approval"]
    REV --> ARC[("Validated Archive: PDF/A plus hash")]
```

**Key Points**

- The PLC should hold a **store-and-forward queue** so no record is lost if the batch server or network is unavailable.
- The batch server owns the authoritative batch record. The historian supplies high-volume trend data referenced by the record.
- Systems that rely on PLC-local CSV files on an SD card or USB stick usually lack audit trails, access control, and signature support. They generally need additional controls before they can serve as a regulated record.

### Implementing Record Capture in a PLC

The following IEC 61131-3 Structured Text example shows a retentive, acknowledged queue. The PLC places records in a ring buffer, and the batch server reads the head record and acknowledges it by sequence number. Records are removed only after acknowledgment, which protects against communication loss.

Data types such as `DT`, `DTL`, and `LDT`, retentive declaration syntax, and string handling vary by platform and version. Adapt the code to your controller's documentation.

**Example**

```iecst
TYPE ST_BatchRecord :
STRUCT
    SeqNo        : UDINT;          // Assigned by the queue; unique and increasing
    RecordType   : UINT;           // 1=PhaseStart 2=Material 3=Parameter 4=Event 5=PhaseEnd
    BatchID      : STRING[24];
    PhaseName    : STRING[24];
    ItemCode     : STRING[24];     // Material code or parameter name
    LotID        : STRING[32];
    Planned      : REAL;
    Actual       : REAL;
    TolPct       : REAL;
    InTol        : BOOL;
    TimestampUTC : DT;             // Platform dependent: DT, DTL, or LDT; store UTC
    OperatorID   : STRING[16];
END_STRUCT
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_RecordQueue
VAR_INPUT
    Enqueue     : BOOL;              // Rising edge adds NewRecord
    NewRecord   : ST_BatchRecord;
    AckSeqNo    : UDINT;             // Written back by the batch server
    ResetOvf    : BOOL;
END_VAR
VAR_OUTPUT
    HeadRecord  : ST_BatchRecord;    // Oldest unacknowledged record
    HeadValid   : BOOL;
    QueueDepth  : UINT;
    Overflow    : BOOL;              // Latched when a record could not be stored
END_VAR
VAR CONSTANT
    QSIZE : UINT := 100;
END_VAR
VAR RETAIN
    Buffer  : ARRAY[0..99] OF ST_BatchRecord;
    Head    : UINT := 0;
    Tail    : UINT := 0;
    Depth   : UINT := 0;
    NextSeq : UDINT := 1;
END_VAR
VAR
    Tmp  : ST_BatchRecord;
    rEnq : R_TRIG;
END_VAR

IF ResetOvf THEN
    Overflow := FALSE;
END_IF;

// 1. Pop the head record when the server acknowledges its sequence number
IF Depth > 0 AND AckSeqNo = Buffer[Head].SeqNo THEN
    Head  := (Head + 1) MOD QSIZE;
    Depth := Depth - 1;
END_IF;

// 2. Enqueue a new record on the rising edge of Enqueue
rEnq(CLK := Enqueue);
IF rEnq.Q THEN
    IF Depth < QSIZE THEN
        Tmp := NewRecord;
        Tmp.SeqNo := NextSeq;
        Buffer[Tail] := Tmp;
        Tail    := (Tail + 1) MOD QSIZE;
        Depth   := Depth + 1;
        NextSeq := NextSeq + 1;
    ELSE
        Overflow := TRUE;    // Raise an alarm; do not silently overwrite
    END_IF;
END_IF;

// 3. Publish the head record to the batch server
HeadValid  := (Depth > 0);
QueueDepth := Depth;
IF HeadValid THEN
    HeadRecord := Buffer[Head];
END_IF;
```

Usage in a material-charge phase:

```iecst
rPhaseDone(CLK := (Phase_State = PH_COMPLETE));

IF rPhaseDone.Q THEN
    Rec.RecordType   := 2;                          // Material consumption
    Rec.BatchID      := Batch_ID;
    Rec.PhaseName    := 'CHARGE_SUGAR';
    Rec.ItemCode     := Mat_Code;
    Rec.LotID        := Scanned_Lot_ID;             // Captured at scan, verified before charge
    Rec.Planned      := Target_kg;
    Rec.Actual       := Scale_Net_kg;               // Latched at phase completion
    Rec.TolPct       := Tol_Pct;
    Rec.InTol        := ABS(Rec.Actual - Rec.Planned) <= (Rec.Planned * Rec.TolPct / 100.0);
    Rec.TimestampUTC := Clock_UTC;
    Rec.OperatorID   := Active_Operator_ID;
END_IF;

Queue(Enqueue   := rPhaseDone.Q,
      NewRecord := Rec,
      AckSeqNo  := Srv_AckSeqNo,
      ResetOvf  := Srv_ResetOvf);
```

**Key Points**

- Latch the actual value at the instant of completion. Do not read a live tag later.
- Acknowledgment by sequence number makes the transfer **idempotent**. If the server reads a record twice, a unique key on `(BatchID, SeqNo)` prevents duplicates.
- An overflow must raise an alarm. Silent overwrite destroys the record's completeness.
- Retentive memory preserves the queue across power cycles, but retention capacity and behavior vary by controller.

### Traceability Model

#### Lot Genealogy

Genealogy is a many-to-many network. One raw material lot can feed several batches, and one batch can consume several lots and produce several output lots.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" aria-label="Lot Genealogy (svg_diagram)">
<title>Lot Genealogy Network (svg_diagram)</title>
<text x="20" y="24" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Lot Genealogy Network (svg_diagram)</text>
<text x="20" y="52" font-family="sans-serif" font-size="12" fill="currentColor">Raw Material Lots</text>
<text x="270" y="52" font-family="sans-serif" font-size="12" fill="currentColor">Batches</text>
<text x="520" y="52" font-family="sans-serif" font-size="12" fill="currentColor">Finished Lots</text>
<rect x="20" y="70" width="150" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="95" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">RM-A Lot 1234</text>
<rect x="20" y="140" width="150" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="95" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">RM-B Lot 5678</text>
<rect x="20" y="210" width="150" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="95" y="235" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">RM-C Lot 9012</text>
<rect x="270" y="90" width="150" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="345" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Batch B-0415</text>
<rect x="270" y="190" width="150" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="345" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Batch B-0416</text>
<rect x="520" y="60" width="150" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="595" y="85" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">FG Lot 7001</text>
<rect x="520" y="130" width="150" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="595" y="155" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">FG Lot 7002</text>
<rect x="520" y="200" width="150" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="595" y="225" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">FG Lot 7003</text>
<line x1="170" y1="90" x2="268" y2="108" stroke="currentColor" marker-end="url(#arrow)" />
<line x1="170" y1="160" x2="268" y2="116" stroke="currentColor" marker-end="url(#arrow)" />
<line x1="170" y1="160" x2="268" y2="205" stroke="currentColor" marker-end="url(#arrow)" />
<line x1="170" y1="230" x2="268" y2="218" stroke="currentColor" marker-end="url(#arrow)" />
<line x1="420" y1="108" x2="518" y2="82" stroke="currentColor" marker-end="url(#arrow)" />
<line x1="420" y1="116" x2="518" y2="150" stroke="currentColor" marker-end="url(#arrow)" />
<line x1="420" y1="208" x2="518" y2="158" stroke="currentColor" marker-end="url(#arrow)" />
<line x1="420" y1="216" x2="518" y2="222" stroke="currentColor" marker-end="url(#arrow)" />
</svg>

In this network, raw material lot RM-B 5678 is shared by two batches. A forward trace from it reaches all three finished lots. A backward trace from FG Lot 7002 reaches both batches and all three raw material lots.

#### Identification and Verification at Point of Use

Traceability depends on capturing the correct lot at the moment of consumption. Recommended controls:

1. **Scan, do not type.** Use barcode, 2D DataMatrix, or RFID, for example GS1-128 or GS1 DataMatrix identifiers (GTIN, lot, expiry, SSCC for pallets).
2. **Verify before charge.** The PLC or batch server checks that the scanned lot matches the recipe's material, is QA-released, is not expired, and is not on hold. If any check fails, the charge phase is inhibited by interlock.
3. **Bind the lot to the measurement.** The lot ID is stored in the same record as the actual weight or volume, not in a separate log.
4. **Record equipment identity.** Capture the unit, tank, line, and scale ID, plus their cleaning and calibration status at batch start.
5. **Record the recipe identity.** Store recipe ID, version, and a checksum so the exact approved instructions can be demonstrated.

#### Relational Data Model

The following example (PostgreSQL-style syntax) shows a minimal genealogy schema.

**Example**

```sql
CREATE TABLE batch (
    batch_id       VARCHAR(32) PRIMARY KEY,
    product_code   VARCHAR(32)  NOT NULL,
    recipe_id      VARCHAR(32)  NOT NULL,
    recipe_version VARCHAR(16)  NOT NULL,
    recipe_hash    CHAR(64),
    unit_id        VARCHAR(32)  NOT NULL,
    start_utc      TIMESTAMP    NOT NULL,
    end_utc        TIMESTAMP,
    status         VARCHAR(16)  NOT NULL   -- ACTIVE, COMPLETE, REVIEW, RELEASED, REJECTED
);

CREATE TABLE material_lot (
    lot_id             VARCHAR(32) PRIMARY KEY,
    material_code      VARCHAR(32) NOT NULL,
    supplier_lot       VARCHAR(32),
    expiry_date        DATE,
    qa_status          VARCHAR(16) NOT NULL,        -- QUARANTINE, RELEASED, HOLD, REJECTED
    produced_by_batch  VARCHAR(32) REFERENCES batch(batch_id)   -- NULL for purchased material
);

CREATE TABLE batch_consumption (
    consumption_id BIGSERIAL PRIMARY KEY,
    batch_id       VARCHAR(32) NOT NULL REFERENCES batch(batch_id),
    phase_name     VARCHAR(32) NOT NULL,
    lot_id         VARCHAR(32) NOT NULL REFERENCES material_lot(lot_id),
    planned_qty    NUMERIC(12,3),
    actual_qty     NUMERIC(12,3),
    uom            VARCHAR(8),
    tol_pct        NUMERIC(6,3),
    in_tolerance   BOOLEAN,
    ts_utc         TIMESTAMP NOT NULL,
    operator_id    VARCHAR(16),
    source_seq     BIGINT NOT NULL,
    UNIQUE (batch_id, source_seq)               -- Makes PLC re-delivery idempotent
);

CREATE TABLE batch_event (
    event_id    BIGSERIAL PRIMARY KEY,
    batch_id    VARCHAR(32) NOT NULL REFERENCES batch(batch_id),
    ts_utc      TIMESTAMP   NOT NULL,
    event_type  VARCHAR(24) NOT NULL,           -- ALARM, HOLD, OVERRIDE, RECIPE_CHANGE, ...
    source      VARCHAR(32),
    message     VARCHAR(256),
    operator_id VARCHAR(16),
    old_value   VARCHAR(64),
    new_value   VARCHAR(64),
    reason      VARCHAR(256)
);

CREATE TABLE batch_signature (
    sig_id      BIGSERIAL PRIMARY KEY,
    batch_id    VARCHAR(32) NOT NULL REFERENCES batch(batch_id),
    user_id     VARCHAR(16) NOT NULL,
    meaning     VARCHAR(24) NOT NULL,           -- PERFORMED, VERIFIED, REVIEWED, APPROVED
    ts_utc      TIMESTAMP   NOT NULL
);
```

#### Trace Queries

Backward trace from a finished lot:

```sql
WITH RECURSIVE upstream (lot_id, producing_batch, depth) AS (
    SELECT l.lot_id, l.produced_by_batch, 0
    FROM material_lot l
    WHERE l.lot_id = 'FG-7002'
  UNION ALL
    SELECT c.lot_id, l.produced_by_batch, u.depth + 1
    FROM upstream u
    JOIN batch_consumption c ON c.batch_id = u.producing_batch
    JOIN material_lot l      ON l.lot_id   = c.lot_id
    WHERE u.depth < 10
)
SELECT DISTINCT lot_id, depth FROM upstream ORDER BY depth, lot_id;
```

Forward trace from a raw material lot:

```sql
WITH RECURSIVE downstream (lot_id, depth) AS (
    SELECT CAST('RM-B-5678' AS VARCHAR(32)), 0
  UNION ALL
    SELECT o.lot_id, d.depth + 1
    FROM downstream d
    JOIN batch_consumption c ON c.lot_id = d.lot_id
    JOIN material_lot o      ON o.produced_by_batch = c.batch_id
    WHERE d.depth < 10
)
SELECT DISTINCT lot_id, depth FROM downstream ORDER BY depth, lot_id;
```

**Key Points**

- Lot-level genealogy is **conservative**. It assumes every input lot of a batch may be present in every output lot of that batch. This is safe for recalls but may over-include affected product.
- Tighter genealogy requires sub-batch or time-slice tracking (for example, continuous processes where lots are defined by time windows).
- The depth limit protects against runaway recursion from data errors such as circular references.

#### Recall Scope and Reconciliation

Material and yield calculations that appear in batch reports:

$$\Delta_i = \frac{m_{\text{actual},i} - m_{\text{planned},i}}{m_{\text{planned},i}} \times 100$$

A material charge is flagged as an exception when $|\Delta_i| > \text{Tol}_i$.

$$Y = \frac{m_{\text{out}}}{m_{\text{theoretical}}} \times 100$$



$$\Delta m = \sum m_{\text{in}} - \left(m_{\text{out}} + m_{\text{waste}} + m_{\text{sample}} + m_{\text{loss}}\right)$$

A reconciliation residual $\Delta m$ outside its approved limit should generate a deviation, because it may indicate an unrecorded addition, loss, or measurement error.

### Report Generation and Review

#### Report Types

| Report | Trigger | Audience |
| --- | --- | --- |
| In-progress batch report | On demand during the batch | Operators, supervisors |
| End-of-batch report | Batch complete or aborted | Production, QA |
| Exception report | Batch complete | QA reviewers |
| Campaign or shift summary | Schedule | Management, planning |
| Genealogy or trace report | On demand or recall | Quality, regulatory |
| Golden-batch comparison | On demand | Process engineers |
| Audit trail report | On demand or audit | QA, regulators |

#### Review by Exception

Review by exception directs the reviewer to the items that need judgment. Typical exception criteria include:

- Material charge outside tolerance
- CPP outside its proven acceptable range
- Alarms above a defined priority
- Holds, aborts, restarts
- Manual overrides and operator-entered values
- Recipe or setpoint changes during execution
- Missing or late data, communication gaps, clock-sync failures
- Open deviations and lab failures

[Inference] This approach reduces review effort, but it is acceptable in a regulated plant only if the system and the exception rules have been validated and the quality unit has approved the procedure.

**Example**

```python
import hashlib
import json

EXCEPTION_EVENTS = {"ALARM_HIGH", "MANUAL_OVERRIDE", "HOLD", "ABORT", "RECIPE_CHANGE"}

def build_exception_report(batch_id, consumption, events):
    exceptions = []
    for row in consumption:
        var_pct = (row["actual"] - row["planned"]) / row["planned"] * 100.0
        if abs(var_pct) > row["tol_pct"]:
            exceptions.append({
                "type": "MATERIAL_VARIANCE",
                "item": row["material"],
                "lot": row["lot"],
                "variance_pct": round(var_pct, 3),
                "limit_pct": row["tol_pct"],
            })
    for ev in events:
        if ev["type"] in EXCEPTION_EVENTS:
            exceptions.append({
                "type": ev["type"],
                "time_utc": ev["ts_utc"],
                "operator": ev.get("operator"),
                "message": ev["message"],
            })
    return {"batch_id": batch_id, "exceptions": exceptions}

def seal_report(report: dict) -> str:
    canonical = json.dumps(report, sort_keys=True, separators=(",", ":")).encode("utf-8")
    return hashlib.sha256(canonical).hexdigest()
```

The SHA-256 digest of the canonical report content is stored with the archived document, so later tampering becomes detectable.

**Output**

```text
==============================================================
 BATCH REPORT
==============================================================
 Batch ID    : B-2026-0415          Product : Syrup Base A (PRD-1042)
 Recipe      : MR-SYRUP-A  v3.2     Recipe hash : 9f2c...e1a7
 Unit        : MIX-TANK-02          Status  : COMPLETE
 Start (UTC) : 2026-11-09 06:02:11  End     : 2026-11-09 09:47:53
--------------------------------------------------------------
 MATERIALS
 Material   Lot        Planned(kg)  Actual(kg)  Var(%)  Result
 Sugar      RM-A-1234     500.0       501.2      +0.24   PASS
 Water      RM-B-5678    1200.0      1198.4      -0.13   PASS
 Citric     RM-C-9012       8.0         8.9     +11.25   FAIL  (tol 2.0%)
--------------------------------------------------------------
 PHASE LOG
 CHARGE_SUGAR   06:02:11  06:09:40  COMPLETE
 CHARGE_WATER   06:09:41  06:21:05  COMPLETE
 HEAT           06:21:06  07:05:30  COMPLETE   Max 84.7 C (limit 85.0)
 HOLD_TEMP      07:05:31  07:35:31  COMPLETE   Avg 82.1 C
--------------------------------------------------------------
 EXCEPTIONS (2)
 1. Citric acid +11.25% above tolerance        Operator: jdoe  Dev: DEV-0371
 2. Manual override of agitator speed 07:12:08 Operator: jdoe  Reason: foaming
--------------------------------------------------------------
 YIELD      Theoretical 1700.0 kg   Actual 1688.5 kg   99.32 %
 SIGNATURES Performed: jdoe (09:48)  Reviewed: --  Approved: --
==============================================================
```

#### Batch Record Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Active : Batch started
    Active --> Complete : All phases finished
    Active --> Aborted : Operator or system abort
    Complete --> UnderReview : Report sealed
    Aborted --> UnderReview : Report sealed
    UnderReview --> Deviation : Exception needs investigation
    Deviation --> UnderReview : Deviation closed
    UnderReview --> Released : QA approval signature
    UnderReview --> Rejected : QA rejection
    Released --> Archived : Retention period begins
    Rejected --> Archived
    Archived --> [*]
```

### Data Integrity and Compliance

#### ALCOA+ Principles

| Principle | Implementation in a Batch System |
| --- | --- |
| Attributable | Every entry carries a user or system ID and is linked to the executing equipment |
| Legible | Records remain readable for the entire retention period (for example, PDF/A, documented formats) |
| Contemporaneous | Time is stamped at the source when the action occurs |
| Original | The first capture is preserved, and derived values never overwrite raw data |
| Accurate | Calibrated instruments, validated calculations, range checks |
| Complete | No gaps; queue overflow and communication loss are detected and logged |
| Consistent | Time sequence is coherent; UTC and unique sequence numbers |
| Enduring | Durable storage, backups, migration plan for system retirement |
| Available | Records retrievable for review and inspection throughout retention |

#### Electronic Records Controls

| Requirement Area | Typical Implementation |
| --- | --- |
| System validation | Risk-based validation following a lifecycle approach (for example, GAMP 5), with documented testing of capture, calculations, reports, and security |
| Audit trails | Secure, time-stamped, computer-generated, non-editable; they record create, modify, and delete actions with old value, new value, user, and reason |
| Access control | Unique user IDs, role-based privileges, password or credential policy, session timeout |
| Electronic signatures | Signature manifestation with printed name, date and time, and meaning; signature bound to the record |
| Record protection | Backups, restricted write access to databases, protection against deletion during retention |
| Accurate copies | Ability to produce human-readable and electronic copies for inspection |
| Operational checks | Enforced sequence of steps, such as no release before review |

[Unverified] Mapping of these controls to specific clauses (for example, 21 CFR Part 11 Subparts B and C, EU GMP Annex 11) should be confirmed against the current text and your regulatory strategy.

#### Tamper Evidence with Hash Chains

To make deletion or alteration of stored records detectable, each record can include a digest linking it to its predecessor:

$$H_n = \operatorname{SHA256}\left(H_{n-1} \parallel R_n\right)$$

Here $R_n$ is the canonical serialization of record $n$ and $H_0$ is a fixed starting value. Modifying or removing any record changes every subsequent digest, so verification of the chain exposes the change. This complements, but does not replace, access control and audit trails.

#### Retention and Archiving

- Retention periods depend on jurisdiction and product. Pharmaceutical regulations commonly tie retention to batch expiry, while food and chemical regimes vary. Confirm the applicable period.
- Archive the report together with the data it depends on: recipe version, audit trail, signature records, and referenced trend data. A PDF alone does not allow later re-verification.
- Plan for software and format obsolescence. Archived records must remain readable after the originating system is retired.

### Reliability and Failure Handling

| Failure Scenario | Recommended Design |
| --- | --- |
| Network or server outage | PLC store-and-forward queue; alarm when queue depth passes a threshold |
| PLC power loss mid-batch | Retentive batch state and queue; on restart, log a RESTART event and require operator confirmation before resuming |
| Duplicate delivery | Unique key on `(batch_id, source_seq)`; idempotent inserts |
| Late-arriving data | Order by source timestamp and sequence number, not arrival time; flag late data |
| Clock drift or jump | Monitor sync status; log clock changes as audited events |
| Queue overflow | Latch overflow, raise a high-priority alarm, consider inhibiting new batch starts until cleared |
| Operator edits to a captured value | Never overwrite; add a corrected value with reason, user, and timestamp, and retain the original |
| Batch abort | Still produce a complete report; aborted batches are part of the record and the genealogy |

### Sizing the Data

Raw historian volume for a batch can be estimated as:

$$S = N \times f \times b \times t$$

where $N$ is the number of tags, $f$ the sampling rate in Hz, $b$ the bytes per sample (value, timestamp, quality), and $t$ the batch duration in seconds.

For example, 200 tags at 1 Hz with 16 bytes per sample over an 8-hour batch (28,800 s):

$$S = 200 \times 1 \times 16 \times 28800 = 92{,}160{,}000 \text{ bytes} \approx 92 \text{ MB}$$

Compression, on-change logging, and deadbands typically reduce this considerably [Inference: the reduction depends on process variability and the historian's compression settings]. Multiply by batches per year and the retention period to plan storage.

### Validation and Testing

| Test Case | Expected Result |
| --- | --- |
| Normal batch completion | All phases, materials, and parameters appear in the report with correct values and timestamps |
| Out-of-tolerance charge | Marked as FAIL, appears in the exception report, deviation prompt raised |
| Wrong lot scanned | Charge interlocked; attempt recorded as an event |
| Expired or on-hold lot | Charge blocked; event logged |
| Server unreachable for N minutes | Records queue in the PLC and arrive complete and in order after reconnection |
| PLC power cycle mid-phase | Batch state recovered; restart event recorded; no duplicate or lost records |
| Queue overflow | Alarm raised; overflow visible in the report |
| Operator edit of an entry | Original retained; audit trail shows old value, new value, user, reason |
| Unauthorized user attempts approval | Action denied and logged |
| Clock change or DST transition | Record order and durations remain correct (UTC) |
| Forward and backward trace | Query results match known test genealogy |
| Report integrity check | Recomputed hash matches the stored hash; altered copy fails |

### Best Practices and Common Pitfalls

**Best Practices**

- Define the batch record content during design (URS and recipe design), not after commissioning.
- Capture lot IDs with scanners and verify them in the PLC or batch server before material is consumed.
- Keep one authoritative record per batch, and reference historian data rather than duplicating it inconsistently.
- Use UTC and source timestamps with sequence numbers.
- Make every PLC-to-server transfer acknowledged and idempotent.
- Separate raw data from calculated and reviewed data.
- Version-control recipes and bind the version to each batch.
- Test failure modes (power loss, network loss, clock changes) as deliberately as normal operation.

**Common Pitfalls**

- Reading a live tag at report time instead of latching the value at the event.
- Keying lot numbers manually with no verification.
- Relying on PLC-local files as the only record.
- Overwriting values during corrections.
- Ignoring aborted or reworked batches in genealogy.
- Mixing local time zones and daylight saving adjustments in timestamps.
- Allowing queue overflow without an alarm.
- Generating reports from mutable data without a sealed, signed snapshot.

Commercial batch packages (for example, FactoryTalk Batch, SIMATIC BATCH, DeltaV Batch, Experion Batch, AVEVA Batch Management) provide event journals, report templates, and database storage. Their features, terminology, and compliance support differ by product and version, so verify details in the vendor documentation.

**Conclusion**

Reliable batch reports and traceability require an end-to-end design. The PLC latches and timestamps data at the source and queues it until the batch system acknowledges receipt. The batch layer stores records with unique keys and links lots, equipment, recipes, and people into a genealogy. The reporting layer presents the record, highlights exceptions, and seals the result with signatures and integrity controls. Validation then proves that the system behaves correctly under both normal and failure conditions.

**Related Topics**

- ISA-88 Phase State Model and Phase Logic Design
- Recipe Versioning, Approval, and Change Control
- Electronic Signatures and Audit Trail Design
- 21 CFR Part 11 and EU Annex 11 Compliance
- GAMP 5 Risk-Based Validation
- OPC UA for Batch Data Exchange (including OPC UA companion specifications for batch)
- MES Integration with ERP and LIMS (ISA-95)
- Process Historian Configuration, Compression, and Archiving
- Barcode, RFID, and GS1 Identification for Material Tracking
- Golden Batch Analysis and Batch Performance Analytics
- Serialization and Supply-Chain Traceability
- Recall Management and Mock Recall Exercises
- Data Integrity Auditing and Periodic Review
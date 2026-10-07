## Batch Reporting and Genealogy


### Overview

A **batch report** is the documented, time-ordered record of how one batch was made: which recipe version ran, on which equipment, with which materials, at what process conditions, what events and alarms occurred, what operators did, and what the outcome was. **Genealogy** (also called **traceability**) is the recorded relationship between material lots, batches, equipment, and finished products. It lets you answer two questions quickly and reliably:

- **Backward trace (upstream):** Which raw material lots, intermediate batches, and equipment went into this finished product?
- **Forward trace (downstream):** If this raw material lot or batch is found to be defective, which intermediate and finished lots, and which shipments, were affected?

A Programmable Logic Controller (PLC) sits at the source of this data. It executes the sequence, sees the sensors and scales, and can time-stamp the moment something happened. A PLC alone rarely produces the final report or stores decades of records. The usual pattern is that the PLC generates trustworthy, time-stamped, batch-tagged data and delivers it reliably to a database (batch server, historian, SCADA, or MES), where reports and genealogy queries are produced.

**Key Points**

- A batch record is only as trustworthy as its **identifiers** (batch ID, lot ID, recipe version, equipment ID), **timestamps**, and **completeness** (no silent gaps).
- Genealogy is a **directed graph** of lots and batches. Its accuracy depends on recording *actual* consumption (which lot, how much), not just the recipe intent.
- The PLC must tag every record with the active batch context and must not lose records during network or server outages (store-and-forward).
- Report contents should be reproducible from stored raw data, not hand-assembled.
- Regulated industries add requirements for audit trails, electronic signatures, and data integrity. Requirements vary by industry, region, and company quality system.

---

### Core Terminology

| Term | Definition |
| --- | --- |
| **Batch** | A quantity of material produced by one execution of a recipe in a process cell or unit, with a unique batch identifier. |
| **Lot** | A defined quantity of material, purchased or produced, that is uniform enough to be treated as one unit for identification and traceability. A batch can produce one or more lots. |
| **Control recipe** | The batch-specific instance of a master recipe, containing the actual parameters and equipment assignments used for that run (ISA-88 term). |
| **Batch record / batch history** | The complete data set describing one batch execution. |
| **Electronic Batch Record (EBR)** | A batch record maintained electronically, often with electronic review and signature. |
| **Genealogy** | The set of links between input lots, batches, output lots, and equipment. |
| **Backward trace** | Starting from an output, find everything that went into it. |
| **Forward trace** | Starting from an input, find everything that it went into. |
| **One-up / one-down** | Minimal traceability: know your immediate supplier (one step back) and immediate customer (one step forward). Full internal genealogy goes further. |
| **Mass balance / reconciliation** | Comparison of total input quantity to total output plus losses. |
| **Audit trail** | A secure, time-stamped record of who changed what, when, from what value, to what value, and why. |
| **Mock recall** | A rehearsal in which a trace is performed on a chosen lot and the results are checked for completeness and speed. |
| **Review by exception (RBE)** | A review approach where the reviewer examines deviations and alarms rather than every data point. |
| **Carryover / heel** | Residual material left in a vessel or line that becomes part of the next batch. |

---

### Regulatory and Standards Drivers

Traceability and batch reporting are demanded by regulations, standards, and customers. The table lists common examples. It is not exhaustive, and applicability depends on product and jurisdiction, so confirm with quality and regulatory staff.

| Driver | Typical scope | Relevance to batch reporting and genealogy |
| --- | --- | --- |
| **ISA-88 (IEC 61512)** | Batch control models and terminology | Defines recipes, procedural and physical models, and (in Part 4) batch production records. |
| **ISA-95 (IEC 62264)** | Enterprise-control integration | Defines how production performance and material information exchange between plant and business systems. |
| **21 CFR Part 11 (US FDA)** | Electronic records and signatures | Audit trails, access control, signature manifestation, record integrity. |
| **21 CFR Parts 210/211 (US FDA)** | Pharmaceutical cGMP | Batch production and control records, review before release. |
| **EU GMP Annex 11** | Computerised systems in GMP | Data integrity, audit trails, validation, backups. |
| **GAMP 5** | Risk-based validation guidance | Approach to validating computerized systems. |
| **EU General Food Law, Regulation (EC) No 178/2002, Article 18** | Food and feed | Requires one-step-back, one-step-forward traceability. |
| **US FSMA Section 204 Food Traceability Rule** | Foods on the Food Traceability List | Key Data Elements at Critical Tracking Events. Verify current compliance dates. |
| **ISO 9001 (identification and traceability)** | Quality management | Requires unique identification where traceability is a requirement. |
| **ISO 13485 / medical device quality rules** | Medical devices | Device history records and lot or serial traceability. Verify the current regulatory edition. |
| **Automotive quality standards (for example IATF 16949)** | Automotive supply chain | Traceability for recall containment. |

**ALCOA+ data integrity principles** are widely used to judge the quality of batch data:

| Principle | Meaning for a PLC-generated record |
| --- | --- |
| **Attributable** | Each record shows who or what (operator, system, device) produced it. |
| **Legible** | Readable and understandable for the whole retention period. |
| **Contemporaneous** | Recorded at the time of the event, with a trustworthy timestamp. |
| **Original** | The first capture (or a certified true copy) is preserved. |
| **Accurate** | Correct, with no undocumented edits. |
| **Complete** | No missing events, including aborted and repeated steps. |
| **Consistent** | Timestamps and sequence order are coherent across systems. |
| **Enduring** | Preserved for the required retention period. |
| **Available** | Retrievable for review and inspection. |

---

### ISA-88 Batch Production Records (Refresher)

The **ISA-88 batch control standard** structures batch systems with two models:

- **Physical model:** Enterprise → Site → Area → Process Cell → Unit → Equipment Module → Control Module.
- **Procedural model:** Procedure → Unit Procedure → Operation → Phase.

A **control recipe** is created for each batch from a **master recipe**, with the batch ID, quantities, and equipment assignment filled in. The batch record is naturally organized along the same hierarchy, so a report can be read as "Unit Procedure X ran on Unit Y, contained Operations and Phases with start/end times, parameters, and material movements."

ISA-88 Part 4 (batch production records) describes a conceptual model for the data such a record should contain. Implementations are typically vendor-specific, and some use XML formats such as B2MML (an XML implementation of ISA-95 models) for exchange with enterprise systems.

---

### Contents of a Batch Report

| Section | Typical content | Usual data source |
| --- | --- | --- |
| **Header** | Batch ID, product, recipe ID and version, unit, planned and actual quantity, start and end time, status (complete, aborted) | Batch server/MES, PLC batch context |
| **Materials** | For each ingredient: material code, lot ID, target vs actual quantity, unit of measure, timestamp, weighing device ID | Scales, barcode/RFID scans, PLC events |
| **Equipment** | Units, vessels, lines used, equipment status, cleaning status | PLC and equipment database |
| **Procedure execution** | Each phase: start, end, duration, final state | PLC step/phase events |
| **Process parameters** | Setpoints and actuals for critical parameters, min/max/average during defined windows, pass/fail against limits | Historian or logged samples |
| **Alarms and events** | Alarm activation, acknowledgment, return to normal, operator actions, mode changes | PLC and SCADA alarm journal |
| **Manual entries** | Operator-entered values, confirmations, comments | HMI/MES |
| **Deviations** | Out-of-limit conditions, holds, aborts, and reasons | PLC, operator, QA |
| **Results** | Yield, mass balance, sample and lab results | PLC, LIMS |
| **Genealogy summary** | Input lots consumed, output lots produced | Batch database |
| **Signatures** | Executed-by and reviewed-by/approved-by with meaning and timestamp | MES/EBR |
| **Audit trail extract** | Changes to recipe values, limits, or records | Batch server/SCADA |

---

### System Architecture and Responsibility Split

```mermaid
flowchart LR
    subgraph FIELD["Field level"]
        S["Sensors, scales, barcode/RFID readers"]
    end
    subgraph CONTROL["Control level"]
        P["PLC: batch sequence, batch context, event buffer, time-stamped data"]
    end
    subgraph SUPERVISORY["Supervisory level"]
        H["SCADA / batch server / historian"]
        DB[("Batch database")]
    end
    subgraph ENTERPRISE["Enterprise level"]
        M["MES / ERP / LIMS"]
        R["Report generator / EBR review"]
    end
    S --> P
    P --> H
    H --> DB
    H <--> M
    DB --> R
    M --> R
```

| Function | Best implemented in | Reason |
| --- | --- | --- |
| Sequencing, interlocks, safety-relevant control | PLC | Deterministic, real-time. |
| Time-stamping at the source | PLC (or I/O module with time-stamped inputs) | Avoids network latency error. |
| Batch context (batch ID, recipe version, step) in the data | PLC, supplied by the batch server/MES | Every record must carry its context. |
| Short-term buffering during outages | PLC | Data survives loss of the supervisory link. |
| Long-term storage and querying | Database/historian | Capacity, indexing, backup. |
| Report layout and generation | Batch server, MES, or reporting tool | Formatting, signatures, distribution. |
| Genealogy graph queries | Database/MES | Recursive traversal across many batches. |
| Lot status and approval checks | MES/ERP, enforced by the PLC through a permit bit | Master data lives outside the PLC. |

Small standalone machines may generate simple reports in the PLC itself (CSV to an SD card or USB, a printed ticket, an HMI-side report). The same identifiers and time-stamping principles still apply.

Products such as Siemens SIMATIC BATCH, Rockwell FactoryTalk Batch, Emerson DeltaV Batch, and AVEVA Batch, as well as SCADA platforms with batch modules, provide much of this infrastructure. Capabilities and licensing differ by vendor and version.

---

### Data Model

A relational model captures batches, lots, consumption, production, events, samples, and signatures.

```mermaid
erDiagram
    BATCH ||--o{ BATCH_PHASE : contains
    BATCH ||--o{ MATERIAL_CONSUMPTION : consumes
    BATCH ||--o{ BATCH_EVENT : logs
    BATCH ||--o{ PROCESS_SAMPLE : records
    BATCH ||--o{ SIGNATURE : "is signed by"
    BATCH ||--o{ MATERIAL_LOT : produces
    MATERIAL_LOT ||--o{ MATERIAL_CONSUMPTION : "is consumed in"
    EQUIPMENT ||--o{ BATCH_PHASE : executes
    BATCH {
        string batch_id PK
        string recipe_id
        int recipe_version
        string unit_id
        datetime start_utc
        datetime end_utc
        string status
    }
    MATERIAL_LOT {
        string lot_id PK
        string material_code
        string status
        string produced_by_batch FK
    }
    MATERIAL_CONSUMPTION {
        bigint consumption_id PK
        string batch_id FK
        string lot_id FK
        decimal actual_qty
        datetime ts_utc
    }
    BATCH_EVENT {
        string controller_id PK
        bigint seq_no PK
        string batch_id FK
        datetime ts_utc
        int event_type
    }
```

**Key design points**

- **Lots link batches.** A lot has at most one producing batch (`produced_by_batch`, null for purchased material) and can be consumed by many batches. This pair of relationships encodes the whole genealogy graph.
- **Events use `(controller_id, seq_no)` as a key.** The PLC's sequence number lets the database reject duplicates if a record is re-sent after a communication failure (idempotent insert).
- **Store UTC timestamps.** Convert to local time only for display.
- **Never overwrite; append or supersede.** Corrections are new records with a reason, not edits.

#### Example Schema (Generic SQL)

```sql
CREATE TABLE batch (
    batch_id        VARCHAR(24) PRIMARY KEY,
    recipe_id       VARCHAR(32) NOT NULL,
    recipe_version  INTEGER     NOT NULL,
    unit_id         VARCHAR(16) NOT NULL,
    start_utc       TIMESTAMP   NOT NULL,
    end_utc         TIMESTAMP,
    status          VARCHAR(16) NOT NULL      -- RUNNING, COMPLETE, ABORTED
);

CREATE TABLE material_lot (
    lot_id             VARCHAR(32) PRIMARY KEY,
    material_code      VARCHAR(32) NOT NULL,
    supplier_lot       VARCHAR(48),
    status             VARCHAR(16) NOT NULL,  -- QUARANTINE, APPROVED, REJECTED
    expiry_utc         TIMESTAMP,
    produced_by_batch  VARCHAR(24) REFERENCES batch(batch_id)  -- NULL if purchased
);

CREATE TABLE material_consumption (
    consumption_id  BIGINT PRIMARY KEY,
    batch_id        VARCHAR(24)   NOT NULL REFERENCES batch(batch_id),
    lot_id          VARCHAR(32)   NOT NULL REFERENCES material_lot(lot_id),
    target_qty      DECIMAL(12,3),
    actual_qty      DECIMAL(12,3) NOT NULL,
    unit            VARCHAR(8)    NOT NULL,
    ts_utc          TIMESTAMP     NOT NULL,
    equipment_id    VARCHAR(32)
);

CREATE TABLE batch_event (
    controller_id   VARCHAR(16)   NOT NULL,
    seq_no          BIGINT        NOT NULL,
    batch_id        VARCHAR(24)   REFERENCES batch(batch_id),  -- may be NULL when idle
    ts_utc          TIMESTAMP     NOT NULL,
    event_type      INTEGER       NOT NULL,
    step_no         INTEGER,
    source_tag      VARCHAR(32),
    value_real      REAL,
    value_text      VARCHAR(48),
    PRIMARY KEY (controller_id, seq_no)
);

CREATE TABLE shipment_line (
    shipment_id  VARCHAR(24) NOT NULL,
    lot_id       VARCHAR(32) NOT NULL REFERENCES material_lot(lot_id),
    customer_id  VARCHAR(24) NOT NULL,
    ship_utc     TIMESTAMP   NOT NULL,
    PRIMARY KEY (shipment_id, lot_id)
);
```

---

### Capturing Data at the PLC Level

#### Batch Context

Every record the PLC emits should carry the **batch context** that identifies what the process was doing. A typical context is written into the PLC by the batch server or MES at batch start.

```pascal
TYPE ST_BatchContext :
STRUCT
    BatchID        : STRING[24];   // unique, never reused
    RecipeID       : STRING[32];
    RecipeVersion  : UINT;
    UnitID         : STRING[16];
    OperatorID     : STRING[16];
    StartUtcMs     : LINT;         // milliseconds since 1970-01-01 UTC (representation is platform dependent)
    State          : INT;          // Idle, Running, Held, Aborted, Complete
END_STRUCT
END_TYPE
```

Recommended practices:

- Use a **batch ID scheme** that is unique and never reused, even for aborted batches (for example, a unit code, date, and sequence number). Prefer generating IDs in the batch server/MES. If the PLC must generate them in a local fallback mode, use a retentive counter and record that the ID was locally generated.
- Reject a batch start if the context is incomplete (no ID, no recipe version).
- Record the **recipe version and a checksum or version stamp of downloaded parameters**, so the report can prove which parameters actually ran.

#### Event Types

An event journal is a compact log of things that happened. Define a fixed list:

| Code | Event | Typical payload |
| --- | --- | --- |
| 1 | Batch start / end / abort | Batch ID, reason |
| 2 | Phase start / end | Step number, phase name |
| 3 | Material consumed | Lot ID, actual quantity, target quantity |
| 4 | Material produced / transferred | Output lot ID, quantity |
| 5 | Parameter captured | Tag, value, limits |
| 6 | Alarm raised / acknowledged / cleared | Alarm ID, value |
| 7 | Operator action | Operator ID, action, old and new value |
| 8 | Mode change | Auto, Manual, Semi-auto |
| 9 | Hold / restart | Reason |
| 10 | Deviation | Description, limit, value |

#### Time-Stamping

- Time-stamp events **in the PLC when the event occurs**, not when the server receives the message.
- Use **UTC** and a synchronized clock. Synchronization options (NTP, PTP, vendor time sync) and the accuracy achievable depend on the PLC platform and network.
- Log clock changes (manual set, synchronization jump) as events, because a time step can reorder records if unhandled.
- Preserve the **sequence number** as the authoritative ordering within a controller. Timestamps alone may tie or move backward after a clock correction.

#### Store-and-Forward and Acknowledged Delivery

Network or server outages must not cause lost batch data. The standard pattern is a PLC-side **ring buffer** with cumulative acknowledgment:

```mermaid
sequenceDiagram
    participant PLC as PLC event buffer
    participant SRV as Logging service
    participant DB as Batch database
    PLC->>PLC: Write event with next SeqNo to ring buffer
    PLC->>SRV: Publish oldest unacknowledged record (SeqNo n)
    SRV->>DB: Insert record (idempotent on controller and SeqNo)
    DB-->>SRV: Commit OK
    SRV-->>PLC: Acknowledge SeqNo n
    PLC->>PLC: Free buffer slots up to n
```

Characteristics of this approach:

- The PLC frees a record only after the server confirms it has been stored.
- If communication is lost, records accumulate until the buffer fills. A buffer overflow must raise an alarm and be recorded as a gap.
- If the server receives the same record twice, the database key rejects the duplicate.

#### Example: Event Ring Buffer in Structured Text

```pascal
TYPE ST_BatchEvent :
STRUCT
    SeqNo          : UDINT;
    TimestampUtcMs : LINT;
    BatchID        : STRING[24];
    EventType      : INT;
    StepNo         : INT;
    Source         : STRING[32];
    ValueReal      : REAL;
    ValueText      : STRING[48];
    AuxReal        : REAL;          // e.g., target quantity
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_EventLogger
VAR_INPUT
    Push          : BOOL;           // one enqueue per rising edge
    Event         : ST_BatchEvent;  // SeqNo is assigned by this block
    AckSeqNo      : UDINT;          // highest sequence number confirmed stored by the server
    ResetOverflow : BOOL;
END_VAR
VAR_OUTPUT
    Overflow      : BOOL;           // TRUE if at least one event could not be stored
    Pending       : UINT;           // number of unacknowledged events
    HeadValid     : BOOL;
    HeadEvent     : ST_BatchEvent;  // oldest unacknowledged event, offered to the publisher
END_VAR
VAR CONSTANT
    BUF_SIZE : UINT := 256;
END_VAR
VAR RETAIN
    Buf     : ARRAY[0..255] OF ST_BatchEvent;   // retentive so pending data survives power loss
    Head    : UINT;                             // next write position
    Tail    : UINT;                             // oldest unacknowledged position
    Count   : UINT;
    NextSeq : UDINT := 1;
END_VAR
VAR
    PushTrig : R_TRIG;
    i        : UINT;
END_VAR

PushTrig(CLK := Push);

// Release acknowledged records (bounded loop: at most BUF_SIZE iterations)
FOR i := 1 TO BUF_SIZE DO
    IF (Count > 0) AND (Buf[Tail].SeqNo <= AckSeqNo) THEN
        Tail  := (Tail + 1) MOD BUF_SIZE;
        Count := Count - 1;
    END_IF
END_FOR

// Enqueue
IF PushTrig.Q THEN
    IF Count < BUF_SIZE THEN
        Buf[Head]       := Event;
        Buf[Head].SeqNo := NextSeq;
        NextSeq         := NextSeq + 1;
        Head            := (Head + 1) MOD BUF_SIZE;
        Count           := Count + 1;
    ELSE
        Overflow := TRUE;            // latched: a gap exists in the record
    END_IF
END_IF

IF ResetOverflow THEN Overflow := FALSE; END_IF

Pending   := Count;
HeadValid := (Count > 0);
IF HeadValid THEN HeadEvent := Buf[Tail]; END_IF
```

Notes on this example:

- It enqueues at most **one event per call per scan**. If several events can occur in the same scan, call the block multiple times, use a queue-with-method design, or enqueue from a single collection point.
- Retentive memory size limits, retention behavior on download or online change, and string handling vary by PLC platform, so verify them for the target controller.
- A latched `Overflow` should raise an alarm and generate a "data gap" event when the buffer recovers, so the report can show the gap rather than hide it.

---

### Recording Material Genealogy at the PLC

Genealogy requires the **actual lot** and **actual quantity** for every consumption, not just the recipe's intended ingredient. Common capture methods:

| Method | How it works | Considerations |
| --- | --- | --- |
| **Barcode/RFID scan** at charging | Reader delivers material code and lot ID to the PLC or MES. | Validate against the expected material; prevent charging on mismatch. |
| **Weigh-and-dispense with scale** | Net weight captured at completion of the charge. | Use a stable-weight flag; record tare and net; scale calibration status matters. |
| **Flow totalizer** | Totalized volume or mass is captured at start and end of a transfer. | Record both totalizer values and the difference. |
| **Manual entry with confirmation** | Operator enters the lot ID and quantity on the HMI. | Validate format and status; require second-person verification where policy demands it. |
| **Tank/source tracking** | The system tracks which lot currently occupies each tank or line. | Must record every transfer and heel that stays behind. |

#### Enforcing Lot Verification

Lot status (approved, quarantined, expired) usually lives in the MES or ERP. The PLC typically **enforces a permit** provided by the server, and blocks the charge path otherwise. This keeps master data out of the PLC while still preventing use of an unapproved lot.

```pascal
// LotPermit_A is set by the batch server/MES only after it has validated:
//   material code = expected material, lot status = APPROVED, lot not expired.
XV_A := (Step = STEP_CHARGE_A) AND LotPermit_A AND NOT LS_High_High;
```

#### Recording Actual Consumption

```pascal
ChargeDoneTrig(CLK := ChargeComplete_A AND ScaleStable);

IF ChargeDoneTrig.Q THEN
    Evt.EventType      := 3;                    // material consumed
    Evt.BatchID        := Ctx.BatchID;
    Evt.StepNo         := Step;
    Evt.Source         := 'WT_A';
    Evt.TimestampUtcMs := NowUtcMs;             // platform-specific read of UTC time
    Evt.ValueReal      := NetWeightKg;          // captured at completion
    Evt.AuxReal        := Recipe.TargetKgA;     // target for comparison in the report
    Evt.ValueText      := ActiveLot_A;          // lot scanned and permitted for this charge
END_IF

Logger(Push := ChargeDoneTrig.Q, Event := Evt, AckSeqNo := ServerAckSeq);
```

Design guidance:

- Capture the weight **once at completion**, as a frozen value, rather than logging a continuously changing tag.
- Record both target and actual, plus tolerance evaluation, so the report shows deviations automatically.
- If a charge is interrupted and resumed (hold and restart), log each partial addition as its own consumption record with the same lot.
- When the operator adds material manually outside the recipe, record it as a **manual addition** event with an operator ID and a reason.

---

### Genealogy Structures and Trace Queries

Genealogy is a **directed acyclic graph** $G=(V,E)$ in which vertices are lots and batches and edges represent "consumed in" and "produced by" relationships. Material flow moves left to right in the following diagram.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="760" height="350" font-family="sans-serif" font-size="11" stroke="currentColor" fill="none">
<title>Batch Genealogy Tree (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<text x="20" y="20" font-size="14" font-weight="bold">Batch Genealogy Tree (svg_diagram)</text>
<text x="90" y="50" text-anchor="middle" font-weight="bold">Raw material lots</text>
<text x="300" y="50" text-anchor="middle" font-weight="bold">Batches</text>
<text x="500" y="50" text-anchor="middle" font-weight="bold">Finished lots</text>
<text x="675" y="50" text-anchor="middle" font-weight="bold">Shipments</text>
<text x="90" y="87" text-anchor="middle">RM-A</text>
<text x="90" y="102" text-anchor="middle">Lot 1001</text>
<text x="90" y="177" text-anchor="middle">RM-B</text>
<text x="90" y="192" text-anchor="middle">Lot 2044 (shared)</text>
<text x="90" y="267" text-anchor="middle">RM-C</text>
<text x="90" y="282" text-anchor="middle">Lot 3310</text>
<text x="300" y="132" text-anchor="middle">Batch B-0421</text>
<text x="300" y="147" text-anchor="middle">Blend</text>
<text x="300" y="222" text-anchor="middle">Batch B-0422</text>
<text x="300" y="237" text-anchor="middle">Blend</text>
<text x="500" y="97" text-anchor="middle">FG-9001</text>
<text x="500" y="112" text-anchor="middle">Packaged lot</text>
<text x="500" y="162" text-anchor="middle">FG-9002</text>
<text x="500" y="177" text-anchor="middle">Packaged lot</text>
<text x="500" y="242" text-anchor="middle">FG-9003</text>
<text x="500" y="257" text-anchor="middle">Packaged lot</text>
<text x="675" y="117" text-anchor="middle">Shipment S-77</text>
<text x="675" y="132" text-anchor="middle">Customer X</text>
<text x="675" y="217" text-anchor="middle">Shipment S-78</text>
<text x="675" y="232" text-anchor="middle">Customer Y</text>
<text x="20" y="325">Arrows show material flow. Backward trace follows arrows in reverse; forward trace follows them forward.</text>
</g>
<rect x="20" y="70" width="140" height="40" />
<rect x="20" y="160" width="140" height="40" />
<rect x="20" y="250" width="140" height="40" />
<rect x="230" y="115" width="140" height="40" />
<rect x="230" y="205" width="140" height="40" />
<rect x="440" y="80" width="120" height="40" />
<rect x="440" y="145" width="120" height="40" />
<rect x="440" y="225" width="120" height="40" />
<rect x="610" y="100" width="130" height="40" />
<rect x="610" y="200" width="130" height="40" />
<line x1="160" y1="90" x2="228" y2="133" marker-end="url(#gArr)" />
<line x1="160" y1="180" x2="228" y2="137" marker-end="url(#gArr)" />
<line x1="160" y1="180" x2="228" y2="223" marker-end="url(#gArr)" />
<line x1="160" y1="270" x2="228" y2="227" marker-end="url(#gArr)" />
<line x1="370" y1="135" x2="438" y2="100" marker-end="url(#gArr)" />
<line x1="370" y1="135" x2="438" y2="165" marker-end="url(#gArr)" />
<line x1="370" y1="225" x2="438" y2="245" marker-end="url(#gArr)" />
<line x1="560" y1="100" x2="608" y2="118" marker-end="url(#gArr)" />
<line x1="560" y1="165" x2="608" y2="218" marker-end="url(#gArr)" />
<line x1="560" y1="245" x2="608" y2="222" marker-end="url(#gArr)" />
</svg>

**Example**

- **Backward trace from Shipment S-78:** it contains FG-9002 (from B-0421) and FG-9003 (from B-0422). B-0421 consumed RM-A 1001 and RM-B 2044. B-0422 consumed RM-B 2044 and RM-C 3310. The full upstream set is therefore RM-A 1001, RM-B 2044, and RM-C 3310.
- **Forward trace from RM-B Lot 2044:** it went into both B-0421 and B-0422, so all three finished lots (FG-9001, FG-9002, FG-9003) and both shipments (S-77, S-78) are in scope.
- **Forward trace from RM-C Lot 3310:** it reaches only B-0422, FG-9003, and S-78. Recording actual consumption per batch keeps a recall this narrow.

#### Genealogy Patterns

| Pattern | Description | Example | Recording requirement |
| --- | --- | --- | --- |
| **1 → 1** | One input lot to one output lot | Simple relabel or repack | Link input lot to output lot. |
| **N → 1 (blend)** | Several lots combine into one | Mixing ingredients | Record each consumed lot with quantity. |
| **1 → N (split)** | One lot divided into several | Filling one tank into many containers | Record quantity per output lot. |
| **N → M** | Mixed inputs, mixed outputs | Continuous process with shared tanks | Record lot occupancy over time; define lot boundaries. |
| **Heel / carryover** | Residual from the previous batch stays in the vessel | Vessel not fully emptied | Add an edge from the previous batch to the next, or define the vessel as an implicit input. |
| **Rework** | Rejected or leftover material re-enters a new batch | Reprocessed intermediate | Record rework lot as an input with its own identity. |
| **Equipment link** | Which vessel, line, or scale produced the lot | Cross-contamination or calibration investigation | Record equipment ID per phase and consumption. |

#### Trace Queries (Generic SQL)

The examples use a recursive common table expression (CTE), which is supported by most modern SQL databases. Syntax details vary by product.

**Backward trace (upstream) from a finished lot**

```sql
WITH RECURSIVE upstream (lot_id, produced_by_batch, depth) AS (
    SELECT l.lot_id, l.produced_by_batch, 0
    FROM   material_lot l
    WHERE  l.lot_id = 'FG-9002'
  UNION ALL
    SELECT pl.lot_id, pl.produced_by_batch, u.depth + 1
    FROM   upstream u
    JOIN   material_consumption mc ON mc.batch_id = u.produced_by_batch
    JOIN   material_lot pl         ON pl.lot_id   = mc.lot_id
    WHERE  u.depth < 20                      -- safety limit against data errors
)
SELECT lot_id, produced_by_batch, MIN(depth) AS depth
FROM   upstream
GROUP  BY lot_id, produced_by_batch
ORDER  BY depth, lot_id;
```

**Forward trace (downstream) from a raw material lot**

```sql
WITH RECURSIVE downstream (lot_id, depth) AS (
    SELECT CAST('RM-B-2044' AS VARCHAR(32)), 0
  UNION ALL
    SELECT out_l.lot_id, d.depth + 1
    FROM   downstream d
    JOIN   material_consumption mc ON mc.lot_id = d.lot_id
    JOIN   material_lot out_l      ON out_l.produced_by_batch = mc.batch_id
    WHERE  d.depth < 20
)
SELECT lot_id, MIN(depth) AS depth
FROM   downstream
GROUP  BY lot_id
ORDER  BY depth, lot_id;
```

**Affected shipments**

```sql
-- Assumes the forward trace above has been stored in a temporary table "affected_lots"
SELECT s.shipment_id, s.customer_id, s.lot_id, s.ship_utc
FROM   shipment_line s
JOIN   affected_lots a ON a.lot_id = s.lot_id
ORDER  BY s.ship_utc;
```

Query behavior and performance depend on the database engine and on indexing of `material_consumption(batch_id)`, `material_consumption(lot_id)`, and `material_lot(produced_by_batch)`.

---

### Data Integrity, Audit Trails, and Electronic Signatures

- **Audit trail entries** should capture user, timestamp, object changed, old value, new value, and reason. Typical auditable items include recipe parameter changes, alarm limit changes, setpoint changes in a running batch, manual overrides, forced I/O, mode changes, and edits to batch records.
- **Forced I/O and simulated values** compromise a record. Where the platform allows, detect and log forcing as an event, and flag any batch during which forces were active.
- **Access control:** unique user accounts, role-based permissions, and no shared logins for actions that must be attributable.
- **Electronic signatures** (for example under 21 CFR Part 11) require that the signature is linked to the signed record, displays the signer, date and time, and meaning (for example "executed", "reviewed", "approved"), and that the signed record cannot be silently altered afterward. Signature workflows are normally implemented in the MES/EBR layer, not in the PLC.
- **Backup, archive, and retention:** retention periods are set by regulation and company policy, and are commonly tied to product expiry or product life in regulated industries. Archives must remain readable for the whole period, which affects file formats and software version management.
- **Certified copies and reports:** a report generated from raw data should be reproducible. Store the query parameters or template version used to generate the approved report.

---

### Quantitative Checks and Sizing

#### Yield and Mass Balance

Yield compares the actual output quantity to the theoretical output:

$$Y = \frac{m_{out}}{m_{theoretical}} \times 100\%$$

Mass balance reconciliation compares inputs to outputs and recorded losses:

$$\Delta m = \sum m_{in} - \left(\sum m_{out} + m_{waste} + m_{sample}\right)$$

A batch passes reconciliation when the relative difference is within an acceptance limit $\varepsilon$ set by the quality system:

$$\frac{|\Delta m|}{\sum m_{in}} \le \varepsilon$$

Weighing tolerance for one ingredient with target $m_{target}$ and tolerance fraction $\tau$:

$$|m_{actual} - m_{target}| \le \tau \cdot m_{target}$$

#### Data Volume

For a batch of duration $T_{batch}$ sampled at period $T_s$ across $n_{tags}$ tags:

$$N_{samples} = \frac{T_{batch}}{T_s} \times n_{tags}$$

**Example:** $T_{batch} = 14400\ \text{s}$ (4 hours), $T_s = 5\ \text{s}$, $n_{tags} = 40$:

$$N_{samples} = \frac{14400}{5} \times 40 = 115200$$

At roughly 24 bytes per stored sample, this is about 2.8 MB per batch [Inference: actual size depends on database schema, indexing, compression, and historian storage format].

#### Store-and-Forward Buffer Size

To survive an outage of duration $T_{outage}$ at a peak event rate $R_{event}$ (events per second), the buffer capacity $N_{buf}$ must satisfy:

$$N_{buf} \ge R_{event} \times T_{outage}$$

For $R_{event} = 2\ \text{s}^{-1}$ and a 30-minute outage ($1800\ \text{s}$), $N_{buf} \ge 3600$ entries. The 256-entry buffer in the earlier code example is a teaching size and would overflow under that condition. Size the buffer to the required outage tolerance and the platform's retentive memory.

#### Timestamp Accuracy

For events from different controllers to be ordered correctly, the clock offset between controllers must be smaller than the shortest interval between causally related events:

$$|t_{PLC1} - t_{PLC2}| \ll \Delta t_{min}$$



---

### Report Types and Review by Exception

| Report | Purpose | Typical trigger |
| --- | --- | --- |
| **Batch summary / batch record** | Complete description of one batch for release review | Batch end, or on demand |
| **Exception report** | Deviations, alarms, holds, out-of-limit parameters, manual interventions | Batch end |
| **Material usage / consumption** | Lots and quantities consumed, reconciliation | Batch end, shift, or period |
| **Genealogy / trace report** | Upstream and downstream lots and shipments | On demand (recall, complaint, audit) |
| **Equipment usage log** | Which batches ran on which equipment, with cleaning status | Batch end, period |
| **Cleaning / CIP report** | Cleaning parameters and verification | After each cleaning cycle |
| **Audit trail report** | Changes and user actions over a period | Periodic review, inspection |
| **Yield and trend report** | Batch-to-batch comparison and capability analysis | Periodic |
| **Aborted / incomplete batch report** | Partial record, reason, material disposition | Abort event |

**Review by exception (RBE)**: the system evaluates each batch against defined rules (parameters within limits, no unacknowledged alarms, no manual overrides, mass balance within tolerance, all signatures present). Batches with no exceptions can follow a shortened review, while exceptions are listed for explicit disposition. The rules and their validation are a quality-system decision.

**Output** (excerpt of a generated batch summary; values illustrative)

```text
BATCH SUMMARY REPORT
Batch ID:        B-U12-20260930-0007        Status:   COMPLETE
Product:         Blend-100                  Recipe:   BLD-100 v7
Unit:            U12 (Mixing Tank 2)        Start:    2026-09-30 06:00:12Z
                                            End:      2026-09-30 07:21:30Z

MATERIALS
Ingredient   Lot ID           Target (kg)   Actual (kg)   Dev (%)   Time (UTC)
RM-A         RM-A-1001        600.0         601.2         +0.20     06:14:47
RM-B         RM-B-2044        400.0         398.9         -0.28     06:23:10

PHASES
Phase        Start      End        Duration
CHARGE_A     06:00:12   06:14:47   00:14:35
CHARGE_B     06:14:47   06:23:10   00:08:23
HEAT_HOLD    06:23:10   07:05:52   00:42:42
TRANSFER     07:05:52   07:21:30   00:15:38

CRITICAL PARAMETERS
Parameter          Setpoint   Limits          Min    Max    Result
Hold temp (C)      65.0       63.0 - 67.0     64.3   65.8   PASS
Hold time (min)    30         >= 30           30.0   -      PASS

EVENTS / ALARMS
06:31:05  ALM TT-101 Low deviation      cleared 06:31:52   ack OP-0142

RECONCILIATION
Total in:   1000.1 kg    Packaged out: 985.4 kg    Sample: 2.1 kg    Waste: 12.6 kg
Delta:      0.0 kg       Yield vs theoretical (1000.0 kg): 98.5 %

OUTPUT LOTS
FG-U12-0007-A   985.4 kg

SIGNATURES
Executed by:   OP-0142   2026-09-30 07:22:10Z
Reviewed by:   QA-0031   2026-09-30 09:12:40Z   (Approved)
```

---

### Genealogy in Discrete Manufacturing

In assembly and machining lines, genealogy is usually **serial-number based** (piece-level) rather than lot-based.

| Aspect | Batch/process industry | Discrete manufacturing |
| --- | --- | --- |
| Unit of identification | Batch and lot | Serial number, part ID, or carrier ID |
| Typical link | Lot → batch → lot | Component serial → assembly serial → finished serial |
| PLC role | Batch context, material consumption, phases | Station results per part, tracking along the line |
| Data per station | Process values per phase | Torque, press force, vision result, test values, pass/fail |
| Typical identification | Barcode on containers or tanks | Data matrix, laser marking, RFID carriers |

A common PLC technique is a **part-tracking table** (a shift-register or FIFO) that advances when a part moves from station to station, so each station's data is stored against the correct serial number even when the identification reader is several stations upstream. Tracking errors (a part removed manually, a jam, a double-feed) must be handled explicitly, typically with re-identification checkpoints downstream. Data on the finished serial number is often uploaded to the MES at each station or at line end.

---

### Handling Exceptional Situations

| Situation | Risk to the record | Recommended handling |
| --- | --- | --- |
| **Network/server outage** | Lost events | Store-and-forward with acknowledgment; alarm and log any buffer overflow. |
| **PLC power loss mid-batch** | Lost context or duplicate records | Retentive batch context and buffer; on restart, log a "power restored" event and require a defined recovery decision. |
| **Batch hold and restart** | Broken timing of hold periods | Log hold and restart events, and record whether timers paused or continued. |
| **Batch abort** | Incomplete record | Close the batch with status ABORTED, record reason and material disposition, and keep the partial record. |
| **Operator manual addition** | Untracked material | Manual addition event with operator ID, lot, quantity, and reason. |
| **Recipe parameter change during batch** | Report shows parameters that did not actually run | Audit-trail every change; report as-run values, not only planned values. |
| **Clock correction** | Non-monotonic timestamps | Log the correction; rely on sequence numbers for order. |
| **Scale or sensor out of calibration** | Invalid measurements | Record calibration status or ID with the measurement; block use of expired devices where policy requires. |
| **Duplicate barcode scan** | Double-counted consumption | Reject duplicate scans within a defined window, or require confirmation. |
| **Lot split or merge in tanks** | Broken lineage | Record every transfer with source and destination lots and quantities. |
| **Rework** | Missing link to original lot | Rework lots keep their identity and appear as inputs to the receiving batch. |

---

### Validation and Testing

For regulated environments, batch reporting and genealogy functions are part of the computerized system validation scope (commonly following a risk-based approach such as GAMP 5). Activities generally include a requirements specification, design specification, installation and operational qualification, performance testing, and change control. The extent depends on product risk and company procedures.

Practical test cases:

1. **Complete happy path:** run a batch and compare every report value against independent evidence (weights, sensor readings).
2. **Outage test:** disconnect the server mid-batch, restore it, and verify there are no gaps, duplicates, or ordering errors.
3. **Power-cycle test:** cycle PLC power at several phases and verify the resulting record and recovery behavior.
4. **Buffer overflow test:** force a long outage and verify that the overflow alarm and data-gap event appear.
5. **Wrong-material test:** scan an unapproved, expired, or incorrect lot and verify the charge is blocked and the attempt is logged.
6. **Alarm and deviation test:** provoke out-of-limit conditions and verify they appear in the exception report.
7. **Abort and hold test:** abort and hold at different phases and verify partial records and statuses.
8. **Audit trail test:** change a limit, setpoint, and recipe parameter, and verify old value, new value, user, time, and reason.
9. **Clock test:** change the controller clock and verify the effect on ordering and the logged correction event.
10. **Mock recall:** trace a chosen raw lot forward and a chosen shipment backward, compare with an independently prepared expected result, and measure how long the trace takes. A short, repeatable time-to-trace is commonly targeted [Inference: acceptable limits are set by company policy and regulation].
11. **Report reproducibility:** regenerate an old report from stored data and verify that it matches the approved copy.

Behavior of buffering, retentive memory, time synchronization, and reporting tools varies by platform and version, so confirm each item on the actual configuration under test.

---

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Recording recipe intent instead of actual consumption | Genealogy shows the wrong lots | Capture actual lot and quantity at the moment of charge. |
| Time-stamping at the server on arrival | Wrong event order after delays | Time-stamp in the PLC at the event. |
| Local time without time-zone or daylight-saving handling | Ambiguous or duplicated hours | Store UTC; convert for display only. |
| No sequence numbers | Duplicates or gaps go undetected | Sequence number per controller and idempotent insert. |
| Non-retentive event buffer | Records lost at power loss | Retentive buffer and batch context. |
| Silent buffer overflow | Undetected data gaps | Latched overflow alarm and a data-gap event. |
| Batch IDs reused after abort | Ambiguous records | Never reuse IDs. |
| Ignoring heel/carryover | Incomplete recall scope | Model carryover as a genealogy link. |
| Overwriting corrected records | Loss of audit history | Append corrections with reason and supersede. |
| Report built from live tags instead of stored data | Report changes after the fact | Generate reports only from stored, immutable records. |
| Undetected forced I/O or simulation | Invalid process data in the record | Detect and log forcing; flag affected batches. |
| No mock recall testing | Slow or incomplete trace during a real event | Schedule periodic mock recalls. |
| Equipment history not recorded | Cannot investigate cross-contamination | Log equipment and cleaning status per batch. |

---

**Conclusion**

Batch reporting and genealogy turn the PLC's execution data into evidence of how a product was made and where its materials came from. The PLC contributes reliable identifiers, source time-stamps, actual consumption values, and outage-tolerant delivery of records. The supervisory and enterprise layers provide storage, lot master data, signatures, report generation, and graph queries. Well-designed systems keep records append-only, model splits, blends, rework, and carryover explicitly, and are proven by outage, power-loss, and mock-recall tests. Regulatory expectations vary by industry and region, so the design should be aligned with the applicable quality system and validated accordingly.

**Related Topics**

- ISA-88 recipe management: master recipes, control recipes, and recipe versioning
- ISA-95 and B2MML data exchange between PLC/SCADA and MES/ERP
- 21 CFR Part 11 and EU Annex 11 compliance for electronic records and signatures
- Data integrity and ALCOA+ implementation in control systems
- Alarm management and alarm journaling
- Historian design: sampling, compression, and batch-context tagging
- Store-and-forward and OPC UA/MQTT reliable messaging patterns
- Time synchronization (NTP, PTP) in automation networks
- Serialization and piece-level tracking for discrete manufacturing
- CIP/SIP cycle documentation and equipment cleaning status
- Computer system validation (GAMP 5) for batch systems
- Lot recall procedures and mock recall design
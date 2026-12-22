## SQL and Relational Database Integration


### Overview

Relational databases (RDBMS) store plant data in tables with defined columns, keys, and relationships, and they are queried with Structured Query Language (SQL). In PLC-based systems they are used for production records, batch and genealogy data, alarm and downtime logs, recipes, work orders, and process values.

Integration means moving data in both directions:

- **PLC to database (logging):** production counts, cycle times, quality results, alarms, batch events, and sampled process values.
- **Database to PLC (configuration):** recipes, work orders, product parameters, and lookup data.

A PLC executes deterministic scan cycles on the order of milliseconds. An RDBMS has variable latency and can be unavailable. Almost every design decision below follows from that mismatch.

### Relational Databases Compared with Historians

| Characteristic | Relational Database | Time-Series Historian |
| --- | --- | --- |
| Data model | Tables, rows, keys, relationships | Tag name, timestamp, value, quality |
| Best for | Transactions, events, batches, recipes, genealogy, reports | High-rate continuous process data |
| Query language | SQL | Vendor API, SQL-like dialects, or OPC HDA |
| Compression | Row or page compression, optional | Typically swinging-door or deadband compression built in |
| Write rate | Moderate to high with batching | Very high, optimized for streaming |
| Relationships | Native (foreign keys, joins) | Limited |
| Typical products | PostgreSQL, SQL Server, MySQL/MariaDB, Oracle, SQLite | Vendor historians, TimescaleDB (an RDBMS extension) |

In practice the two are combined. The historian handles dense analog trends, while the RDBMS handles context such as which batch, product, order, and operator.

**Key Points**

- Treat the RDBMS as the system of record for events and context, not as a place for the control loop to wait on.
- The control logic must never block or fault because the database is slow or offline.
- Every integration needs a defined behavior for database outages, duplicates, and PLC restarts.

### Integration Architectures

(Architecture diagram below.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 300" role="img" aria-label="Relational database integration architecture (svg_diagram)" font-family="Arial, Helvetica, sans-serif">
<title>Relational Database Integration Architecture (svg_diagram)</title>
<rect width="1000" height="300" fill="#ffffff" />
<text x="500" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#12233f">Relational Database Integration Architecture (svg_diagram)</text>
<rect x="20" y="70" width="150" height="90" rx="8" fill="#eef3fb" stroke="#2b4a7a" stroke-width="2" />
<text x="95" y="105" text-anchor="middle" font-size="14" font-weight="bold" fill="#12233f">PLC / Controller</text>
<text x="95" y="127" text-anchor="middle" font-size="12" fill="#12233f">Tags, UDTs,</text>
<text x="95" y="143" text-anchor="middle" font-size="12" fill="#12233f">outbox buffer</text>
<rect x="270" y="70" width="150" height="90" rx="8" fill="#eef3fb" stroke="#2b4a7a" stroke-width="2" />
<text x="345" y="105" text-anchor="middle" font-size="14" font-weight="bold" fill="#12233f">Gateway / Edge</text>
<text x="345" y="127" text-anchor="middle" font-size="12" fill="#12233f">Protocol driver,</text>
<text x="345" y="143" text-anchor="middle" font-size="12" fill="#12233f">store-and-forward</text>
<rect x="520" y="70" width="150" height="90" rx="8" fill="#e8f5e9" stroke="#2e6b3a" stroke-width="2" />
<text x="595" y="105" text-anchor="middle" font-size="14" font-weight="bold" fill="#12233f">SQL Database</text>
<text x="595" y="127" text-anchor="middle" font-size="12" fill="#12233f">Tables, indexes,</text>
<text x="595" y="143" text-anchor="middle" font-size="12" fill="#12233f">retention policy</text>
<rect x="770" y="70" width="150" height="90" rx="8" fill="#fff4e0" stroke="#a66a00" stroke-width="2" />
<text x="845" y="105" text-anchor="middle" font-size="14" font-weight="bold" fill="#12233f">Consumers</text>
<text x="845" y="127" text-anchor="middle" font-size="12" fill="#12233f">HMI, BI, MES, ERP,</text>
<text x="845" y="143" text-anchor="middle" font-size="12" fill="#12233f">reports</text>
<line x1="172" y1="105" x2="268" y2="105" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arr)" />
<line x1="268" y1="135" x2="172" y2="135" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arr)" />
<text x="220" y="94" text-anchor="middle" font-size="11" fill="#12233f">OPC UA / CIP</text>
<text x="220" y="152" text-anchor="middle" font-size="11" fill="#12233f">Ack / recipe</text>
<line x1="422" y1="115" x2="518" y2="115" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arr)" />
<text x="470" y="104" text-anchor="middle" font-size="11" fill="#12233f">INSERT (TLS)</text>
<line x1="672" y1="115" x2="768" y2="115" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arr)" />
<text x="720" y="104" text-anchor="middle" font-size="11" fill="#12233f">SELECT</text>
<line x1="470" y1="55" x2="470" y2="215" stroke="#b3261e" stroke-width="2" stroke-dasharray="6,4" />
<text x="470" y="232" text-anchor="middle" font-size="12" fill="#b3261e">Firewall / DMZ</text>
<text x="220" y="190" text-anchor="middle" font-size="12" fill="#12233f">Control / OT network (Purdue L1-L2)</text>
<text x="595" y="190" text-anchor="middle" font-size="12" fill="#12233f">Operations (L3)</text>
<text x="845" y="190" text-anchor="middle" font-size="12" fill="#12233f">Enterprise (L4-L5)</text>
<text x="500" y="278" text-anchor="middle" font-size="13" font-style="italic" fill="#12233f">Rule: the control loop never waits on the database.</text>
</svg>

#### Pattern Summary

| Pattern | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| A. Middleware gateway | A separate service (SCADA gateway, Node-RED, Python or .NET service) reads PLC tags and writes SQL | Vendor-neutral, supports store-and-forward, keeps SQL out of PLC logic | Extra server to maintain and secure |
| B. Native PLC database client | The controller or a dedicated module opens a database connection directly | No middleware, tight coupling to the machine | Platform-specific, limited error handling and security options, consumes controller resources |
| C. SCADA/HMI logging | The HMI or SCADA package writes alarms, events, and trends to SQL | Built into many platforms | Only logs what the SCADA tracks, license-bound |
| D. Message broker or edge pipeline | PLC data goes to MQTT/OPC UA, then a subscriber writes to SQL | Decouples producers and consumers, scales to many machines | More moving parts, needs schema and topic governance |
| E. Historian-to-SQL | A historian exposes data through SQL views or an export | Reuses existing infrastructure | Rate and schema limited by the historian |

#### Vendor Capabilities (Examples)

Capabilities vary by product, firmware, and license. Verify against current vendor documentation before design.

| Platform | Typical Approach |
| --- | --- |
| Beckhoff TwinCAT 3 | The TwinCAT Database Server (TF6420) lets PLC code or configuration write to SQL Server, MySQL, PostgreSQL, Oracle, SQLite, and others. |
| Omron NJ/NX | Certain Database Connection CPU units provide a DB Connection Service with SQL operations in Sysmac Studio. Supported databases depend on the model. |
| Mitsubishi MELSEC | Dedicated MES interface modules can connect directly to databases using configuration software, without PLC-side SQL code. |
| Rockwell Automation (Logix) | The Logix controller does not act as a SQL client. Logging is usually done through FactoryTalk software (data logging through ODBC, FactoryTalk Historian) or third-party gateways. |
| Siemens S7-1200/1500 | The CPU does not act as a SQL client. Common approaches are WinCC/SCADA logging, OPC UA to a gateway, or an edge application. |
| Ignition (Inductive Automation) | JDBC database connections, Transaction Groups, and a built-in store-and-forward engine. |
| AVEVA/Wonderware | The Historian is built on SQL Server, and SQL Access Manager is available for InTouch. |
| CODESYS-based runtimes | Database or SQLite libraries may be available as add-ons. Support differs by runtime and vendor. |

### Relational Fundamentals for Plant Data

#### Core Concepts

- **Table:** a set of rows with identical columns (for example `production_event`).
- **Primary key (PK):** a column or set of columns that uniquely identifies a row.
- **Foreign key (FK):** a column referencing a PK in another table, enforcing referential integrity.
- **Index:** a data structure that speeds up lookups at the cost of slower writes and more storage.
- **Transaction:** a group of statements that succeed or fail together (ACID: Atomicity, Consistency, Isolation, Durability).
- **Normalization:** organizing tables so each fact is stored once, which avoids update anomalies.

#### PLC-to-SQL Data Type Mapping

| IEC 61131-3 Type | PostgreSQL | SQL Server | MySQL |
| --- | --- | --- | --- |
| BOOL | BOOLEAN | BIT | TINYINT(1) |
| SINT | SMALLINT | SMALLINT | TINYINT |
| INT | SMALLINT | SMALLINT | SMALLINT |
| DINT | INTEGER | INT | INT |
| LINT | BIGINT | BIGINT | BIGINT |
| USINT | SMALLINT | TINYINT | TINYINT UNSIGNED |
| UINT | INTEGER | INT | SMALLINT UNSIGNED |
| UDINT | BIGINT | BIGINT | INT UNSIGNED |
| ULINT | NUMERIC(20,0) | DECIMAL(20,0) | BIGINT UNSIGNED |
| REAL | REAL | REAL | FLOAT |
| LREAL | DOUBLE PRECISION | FLOAT(53) | DOUBLE |
| STRING | VARCHAR(n) | VARCHAR(n) or NVARCHAR(n) | VARCHAR(n) |
| TIME | BIGINT (milliseconds) | BIGINT (milliseconds) | BIGINT (milliseconds) |
| DATE_AND_TIME | TIMESTAMPTZ | DATETIME2(3) | DATETIME(3) |

Notes:

- Unsigned integer types have no direct equivalent in PostgreSQL, so choose a wider signed type.
- In SQL Server, the `TIMESTAMP` type is a row-version counter, not a date and time. Use `DATETIME2`.
- Floating-point `NaN` and `Infinity` values can be rejected or stored differently by different engines. Filter or substitute them in the gateway.
- Fixed-length controller strings (for example a length-prefixed STRING structure on some platforms) must be trimmed to their actual length before insertion.

### Schema Design Patterns

#### Equipment and Tag Metadata (Normalized Lookup Tables)

```sql
-- PostgreSQL
CREATE TABLE equipment (
    equipment_id   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    site_code      VARCHAR(16)  NOT NULL,
    line_code      VARCHAR(16)  NOT NULL,
    machine_code   VARCHAR(32)  NOT NULL,
    description    VARCHAR(128),
    UNIQUE (site_code, line_code, machine_code)
);

CREATE TABLE tag_definition (
    tag_id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    equipment_id    INTEGER NOT NULL REFERENCES equipment(equipment_id),
    tag_name        VARCHAR(128) NOT NULL,
    engineering_unit VARCHAR(16),
    data_type       VARCHAR(16) NOT NULL,
    UNIQUE (equipment_id, tag_name)
);
```

#### Narrow (Tall) Time-Series Table

One row per tag sample. It is flexible because adding a tag requires no schema change.

```sql
CREATE TABLE process_value (
    tag_id   INTEGER      NOT NULL REFERENCES tag_definition(tag_id),
    ts       TIMESTAMPTZ  NOT NULL,
    value    DOUBLE PRECISION,
    quality  SMALLINT     NOT NULL DEFAULT 192,  -- 192 = Good in the OPC DA convention
    PRIMARY KEY (tag_id, ts)
) PARTITION BY RANGE (ts);

CREATE TABLE process_value_2026_11 PARTITION OF process_value
    FOR VALUES FROM ('2026-11-01') TO ('2026-12-01');
```

#### Wide Table (Snapshot per Event)

One row per event with many columns. It is efficient for fixed-structure records such as a part-test report, but adding a measurement requires `ALTER TABLE`.

```sql
CREATE TABLE production_event (
    plc_id        SMALLINT     NOT NULL,
    boot_id       BIGINT       NOT NULL,   -- changes on PLC restart or program download
    record_id     BIGINT       NOT NULL,   -- sequence number from the PLC
    event_ts      TIMESTAMPTZ  NOT NULL,   -- UTC
    equipment_id  INTEGER      NOT NULL REFERENCES equipment(equipment_id),
    product_code  VARCHAR(32)  NOT NULL,
    quantity      INTEGER      NOT NULL,
    cycle_time_ms INTEGER,
    result_code   SMALLINT     NOT NULL,   -- 0 = pass, 1 = fail, 2 = rework
    temperature_c REAL,
    inserted_at   TIMESTAMPTZ  NOT NULL DEFAULT now(),
    PRIMARY KEY (plc_id, boot_id, record_id)
);
CREATE INDEX ix_prod_event_ts ON production_event (equipment_id, event_ts);
```

The composite primary key `(plc_id, boot_id, record_id)` is what makes retries idempotent (see the reliability section).

#### Event Tables for States, Alarms, and Batches

```sql
CREATE TABLE machine_state_log (
    equipment_id INTEGER     NOT NULL REFERENCES equipment(equipment_id),
    state_ts     TIMESTAMPTZ NOT NULL,
    state_code   SMALLINT    NOT NULL,  -- 1=Run, 2=Idle, 3=Fault, 4=Planned stop
    reason_code  INTEGER,
    PRIMARY KEY (equipment_id, state_ts)
);

CREATE TABLE alarm_event (
    alarm_id     BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    equipment_id INTEGER     NOT NULL REFERENCES equipment(equipment_id),
    alarm_code   INTEGER     NOT NULL,
    severity     SMALLINT    NOT NULL,
    raised_ts    TIMESTAMPTZ NOT NULL,
    acked_ts     TIMESTAMPTZ,
    cleared_ts   TIMESTAMPTZ
);

CREATE TABLE recipe (
    recipe_id    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    barcode      VARCHAR(32) NOT NULL UNIQUE,
    name         VARCHAR(64) NOT NULL,
    version      INTEGER     NOT NULL DEFAULT 1,
    active       BOOLEAN     NOT NULL DEFAULT TRUE
);

CREATE TABLE recipe_parameter (
    recipe_id        INTEGER      NOT NULL REFERENCES recipe(recipe_id),
    parameter_name   VARCHAR(64)  NOT NULL,
    value            DOUBLE PRECISION NOT NULL,
    engineering_unit VARCHAR(16),
    PRIMARY KEY (recipe_id, parameter_name)
);
```

#### Indexing and Partitioning Guidance

- Index the columns used in `WHERE`, `JOIN`, and `ORDER BY` for common reports, typically `(equipment_id, timestamp)`.
- Every additional index slows inserts. Avoid indexing columns that are rarely filtered.
- Partition high-volume tables by time (daily, weekly, or monthly) so old data can be dropped by removing a partition instead of running a slow `DELETE`.
- Use `TIMESTAMPTZ` (or UTC `DATETIME2`) consistently.
- Extensions such as TimescaleDB automate time partitioning and rollups on PostgreSQL. Availability depends on the deployment.

### SQL Essentials with PLC Examples

#### Inserting Records

Always use parameters (see the security section). Multi-row inserts reduce round-trips:

```sql
INSERT INTO process_value (tag_id, ts, value, quality) VALUES
    (101, '2026-11-17 08:00:00+00', 72.4, 192),
    (101, '2026-11-17 08:00:01+00', 72.6, 192),
    (102, '2026-11-17 08:00:00+00', 4.81, 192);
```

#### Idempotent Insert (Upsert)

```sql
-- PostgreSQL
INSERT INTO production_event (plc_id, boot_id, record_id, event_ts, equipment_id,
                              product_code, quantity, result_code)
VALUES (1, 1731830000, 5021, '2026-11-17 08:02:11+00', 7, 'PN-4410', 1, 0)
ON CONFLICT (plc_id, boot_id, record_id) DO NOTHING;
```

SQL Server uses `MERGE` or an `IF NOT EXISTS` guard. MySQL uses `INSERT IGNORE` or `ON DUPLICATE KEY UPDATE`.

#### Latest Value per Tag

```sql
-- Portable form (works in PostgreSQL and SQL Server)
SELECT tag_id, ts, value
FROM (
    SELECT tag_id, ts, value,
           ROW_NUMBER() OVER (PARTITION BY tag_id ORDER BY ts DESC) AS rn
    FROM process_value
    WHERE ts > now() - INTERVAL '1 hour'
) t
WHERE rn = 1;
```

(`now() - INTERVAL` is PostgreSQL syntax. SQL Server uses `DATEADD(HOUR, -1, SYSUTCDATETIME())`.)

#### Time Bucketing and Aggregates

```sql
-- PostgreSQL: hourly statistics for one tag over one shift
SELECT date_trunc('hour', ts) AS hour_start,
       AVG(value) AS avg_value,
       MIN(value) AS min_value,
       MAX(value) AS max_value,
       COUNT(*)   AS samples
FROM process_value
WHERE tag_id = 101
  AND ts >= '2026-11-17 06:00:00+00'
  AND ts <  '2026-11-17 14:00:00+00'
GROUP BY date_trunc('hour', ts)
ORDER BY hour_start;
```

```sql
-- SQL Server: 5-minute buckets
SELECT DATEADD(MINUTE, (DATEDIFF(MINUTE, 0, ts) / 5) * 5, 0) AS bucket_start,
       AVG(value) AS avg_value
FROM process_value
WHERE tag_id = 101
GROUP BY DATEADD(MINUTE, (DATEDIFF(MINUTE, 0, ts) / 5) * 5, 0);
```

#### State Durations with Window Functions

```sql
-- Duration of each machine state (PostgreSQL)
SELECT equipment_id,
       state_code,
       state_ts AS started_at,
       LEAD(state_ts) OVER (PARTITION BY equipment_id ORDER BY state_ts) AS ended_at,
       LEAD(state_ts) OVER (PARTITION BY equipment_id ORDER BY state_ts) - state_ts AS duration
FROM machine_state_log
WHERE equipment_id = 7
  AND state_ts >= '2026-11-17 00:00:00+00';
```

#### Top Alarms (Pareto)

```sql
SELECT alarm_code, COUNT(*) AS occurrences
FROM alarm_event
WHERE equipment_id = 7
  AND raised_ts >= '2026-11-01'
GROUP BY alarm_code
ORDER BY occurrences DESC
LIMIT 10;
```

#### Detecting Logging Gaps

```sql
SELECT tag_id, prev_ts, ts AS next_ts, ts - prev_ts AS gap
FROM (
    SELECT tag_id, ts,
           LAG(ts) OVER (PARTITION BY tag_id ORDER BY ts) AS prev_ts
    FROM process_value
    WHERE ts >= '2026-11-17'
) g
WHERE ts - prev_ts > INTERVAL '10 seconds';
```

#### Overall Equipment Effectiveness (OEE)

$$OEE = A \times P \times Q$$

where $A = \frac{T_{run}}{T_{planned}}$ is availability, $P = \frac{N_{total} \cdot t_{ideal}}{T_{run}}$ is performance, and $Q = \frac{N_{good}}{N_{total}}$ is quality. Here $T_{run}$ is run time, $T_{planned}$ is planned production time, $N_{total}$ and $N_{good}$ are total and good piece counts, and $t_{ideal}$ is the ideal cycle time per piece.

```sql
-- Quality component for one shift (PostgreSQL)
SELECT SUM(quantity)                                         AS total_count,
       SUM(quantity) FILTER (WHERE result_code = 0)          AS good_count,
       ROUND(100.0 * SUM(quantity) FILTER (WHERE result_code = 0)
             / NULLIF(SUM(quantity), 0), 2)                  AS quality_pct
FROM production_event
WHERE equipment_id = 7
  AND event_ts >= '2026-11-17 06:00:00+00'
  AND event_ts <  '2026-11-17 14:00:00+00';
```

**Output**

| total_count | good_count | quality_pct |
| --- | --- | --- |
| 1840 | 1792 | 97.39 |

(Illustrative values.)

### PLC-to-Database Handshake Pattern

Controllers rarely write SQL directly. Instead the PLC exposes records in a buffer, and a gateway pulls them, inserts them, and acknowledges. The handshake guarantees at-least-once delivery, and the database key guarantees no duplicates, which together give effectively exactly-once storage.

```mermaid
sequenceDiagram
    participant PLC
    participant GW as Gateway
    participant DB as SQL Database
    PLC->>PLC: Event occurs, enqueue record with SeqNo n
    PLC->>PLC: Copy oldest record to Outbox, OutboxValid = TRUE
    GW->>PLC: Poll OutboxValid and read Outbox
    PLC-->>GW: Record n
    GW->>DB: INSERT with ON CONFLICT DO NOTHING
    DB-->>GW: COMMIT OK
    GW->>PLC: Write AckSeq = n
    PLC->>PLC: OutboxValid = FALSE, pop queue
```

#### PLC-Side Logic (IEC 61131-3 Structured Text)

```iecst
TYPE ProdRecord :
STRUCT
    RecordID       : UDINT;    // monotonically increasing sequence number
    TimestampUtcMs : LINT;     // UTC milliseconds since 1970-01-01
    ProductCode    : STRING[31];
    Quantity       : DINT;
    CycleTimeMs    : DINT;
    ResultCode     : INT;      // 0 = pass, 1 = fail, 2 = rework
    TemperatureC   : REAL;
END_STRUCT
END_TYPE

VAR_GLOBAL CONSTANT
    BUF_SIZE : INT := 100;
END_VAR

VAR
    Buf           : ARRAY[0..99] OF ProdRecord;
    Head          : INT := 0;       // next write slot
    Tail          : INT := 0;       // oldest unacknowledged record
    Count         : INT := 0;
    SeqNo         : UDINT;          // declare retentive where supported
    BootId        : LINT;           // changes when the sequence restarts (see note)
    Outbox        : ProdRecord;
    OutboxValid   : BOOL;
    AckSeq        : UDINT;          // written by the gateway
    PartDoneEdge  : R_TRIG;
    BufferOverflow: BOOL;
END_VAR

// 1. Capture event on rising edge of the part-complete signal
PartDoneEdge(CLK := PartComplete);
IF PartDoneEdge.Q THEN
    IF Count < BUF_SIZE THEN
        SeqNo := SeqNo + 1;
        Buf[Head].RecordID       := SeqNo;
        Buf[Head].TimestampUtcMs := UtcNowMs;     // from the controller's synchronized UTC clock
        Buf[Head].ProductCode    := CurrentProduct;
        Buf[Head].Quantity       := 1;
        Buf[Head].CycleTimeMs    := LastCycleMs;
        Buf[Head].ResultCode     := InspectionResult;
        Buf[Head].TemperatureC   := ZoneTemp;
        Head  := (Head + 1) MOD BUF_SIZE;
        Count := Count + 1;
    ELSE
        BufferOverflow := TRUE;   // alarm: records are being lost
    END_IF
END_IF

// 2. Present the oldest record in the outbox
IF (NOT OutboxValid) AND (Count > 0) THEN
    Outbox      := Buf[Tail];
    OutboxValid := TRUE;
END_IF

// 3. Release the record once the gateway acknowledges it
IF OutboxValid AND (AckSeq = Outbox.RecordID) THEN
    OutboxValid := FALSE;
    Tail  := (Tail + 1) MOD BUF_SIZE;
    Count := Count - 1;
END_IF
```

**Key Points**

- The ring buffer absorbs bursts and short database outages. Size it for the longest expected outage multiplied by the event rate.
- `BufferOverflow` must raise an alarm, because it means data is being lost.
- If `SeqNo` restarts from zero after a program download or memory loss, records can collide. Combine the sequence with a `BootId` (for example the UTC start time) so the database key stays unique.
- Reading a multi-field structure over a network is not guaranteed atomic on every platform. Use a single structured read where supported, or add a check field (such as a duplicate of `RecordID` written last) and re-read if it does not match. Behavior varies by platform and protocol.
- Use PLC-side timestamps for events whose exact moment matters, because network and gateway delay would distort gateway-side timestamps.

#### Gateway Example (Python)

This example uses an OPC UA client library and a PostgreSQL driver. Node identifiers and the namespace index depend on the PLC and its server configuration.

```python
import asyncio
import logging
import os
from datetime import datetime, timezone

import psycopg
from asyncua import Client

OPC_URL = "opc.tcp://plc01.plant.local:4840"
DSN = (
    f"host=db01.plant.local dbname=plant user=plc_writer "
    f"password={os.environ['PLANT_DB_PASSWORD']} sslmode=require"
)
NS = "ns=3;s="   # namespace and identifier format are server-specific

INSERT_SQL = """
INSERT INTO production_event
    (plc_id, boot_id, record_id, event_ts, equipment_id,
     product_code, quantity, cycle_time_ms, result_code, temperature_c)
VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
ON CONFLICT (plc_id, boot_id, record_id) DO NOTHING
"""

async def run():
    backoff = 1
    while True:
        try:
            async with Client(url=OPC_URL) as plc, \
                       await psycopg.AsyncConnection.connect(DSN) as conn:
                backoff = 1
                valid = plc.get_node(f"{NS}Outbox.Valid")
                ack   = plc.get_node(f"{NS}AckSeq")
                while True:
                    if await valid.read_value():
                        rec = {
                            name: await plc.get_node(f"{NS}Outbox.{name}").read_value()
                            for name in ("RecordID", "TimestampUtcMs", "ProductCode",
                                         "Quantity", "CycleTimeMs", "ResultCode",
                                         "TemperatureC")
                        }
                        ts = datetime.fromtimestamp(rec["TimestampUtcMs"] / 1000,
                                                    tz=timezone.utc)
                        await conn.execute(INSERT_SQL, (
                            1, BOOT_ID, rec["RecordID"], ts, 7,
                            rec["ProductCode"], rec["Quantity"], rec["CycleTimeMs"],
                            rec["ResultCode"], rec["TemperatureC"]))
                        await conn.commit()                      # commit BEFORE acknowledging
                        await ack.write_value(rec["RecordID"], ua.VariantType.UInt32)
                    else:
                        await asyncio.sleep(0.2)
        except Exception as exc:
            logging.warning("Link failure: %s; retrying in %ss", exc, backoff)
            await asyncio.sleep(backoff)
            backoff = min(backoff * 2, 60)

# BOOT_ID would be read from the PLC (BootId tag) at connect time.
# `ua` is asyncua.ua; import it with: from asyncua import ua
```

The ordering is the safety property: commit, then acknowledge. If the gateway crashes between the two, the PLC re-presents the same record, and the `ON CONFLICT DO NOTHING` clause discards the duplicate.

### Reading from the Database: Recipes and Work Orders

Downloading data from SQL to the PLC carries a different risk, because bad data can affect equipment and product quality. The usual rules are:

1. The PLC initiates the request (for example after a barcode scan) and only when the machine is in a safe state.
2. The gateway fetches the data and writes it to a staging structure, never directly into active parameters.
3. The PLC validates ranges, completeness, and a checksum, then commits the staged data to its active parameters within a single scan.
4. The PLC reports accepted, rejected, or timed-out status back to the gateway and HMI.

```sql
SELECT p.parameter_name, p.value, p.engineering_unit
FROM recipe r
JOIN recipe_parameter p ON p.recipe_id = r.recipe_id
WHERE r.barcode = %s AND r.active = TRUE;
```

```iecst
// Recipe download state machine (Structured Text)
RecipeTimeout(IN := (RecipeState = 10), PT := T#5S);

CASE RecipeState OF
    0:  // Idle
        RecipeAccepted := FALSE;
        RecipeRejected := FALSE;
        IF BarcodeScanned AND MachineIdle THEN
            RecipeRequest := TRUE;          // the gateway watches this bit
            RecipeState   := 10;
        END_IF

    10: // Wait for the gateway to stage data
        IF RecipeStageValid THEN
            RecipeState := 20;
        ELSIF RecipeTimeout.Q THEN
            RecipeFault := TRUE;
            RecipeState := 90;
        END_IF

    20: // Validate, then commit atomically
        IF (Stage.RecipeId > 0) AND
           (Stage.SetpointTemp >= TEMP_MIN) AND (Stage.SetpointTemp <= TEMP_MAX) AND
           (Stage.Speed        >= SPD_MIN)  AND (Stage.Speed        <= SPD_MAX) THEN
            Active         := Stage;
            RecipeAccepted := TRUE;
        ELSE
            RecipeRejected := TRUE;
        END_IF
        RecipeState := 80;

    80: // Finish the handshake
        RecipeRequest := FALSE;
        IF NOT RecipeStageValid THEN       // the gateway clears Valid after RecipeRequest drops
            RecipeState := 0;
        END_IF

    90: // Fault: operator reset required
        IF FaultReset THEN
            RecipeRequest := FALSE;
            RecipeFault   := FALSE;
            RecipeState   := 0;
        END_IF
END_CASE
```

**Key Points**

- Never use a database query result in a safety function or as the only protection against an out-of-range setpoint.
- A timeout state is mandatory, so a dead gateway does not leave the machine waiting forever.
- Store the active recipe ID and version in the production records for traceability.

### Timestamps and Time Synchronization

- Store all timestamps in UTC and convert to local time only in reports, which avoids ambiguity during daylight-saving changes.
- Synchronize PLC clocks with NTP or PTP. Clock offset between controllers directly corrupts event ordering across machines.
- Use millisecond precision (`TIMESTAMPTZ`, `DATETIME2(3)`, `DATETIME(3)`) for event logs.
- Decide whether the event timestamp comes from the PLC (event time) or the gateway (arrival time). Keep both columns if both are useful, for example `event_ts` and `inserted_at`.
- Ensure the controller exposes UTC. Some platforms provide only local time, so the offset and daylight-saving rules must be handled explicitly.

### Reliability: Store-and-Forward, Retries, and Transactions

```mermaid
flowchart TD
    A[Tag change or trigger] --> B[Gateway local queue]
    B --> C{Database reachable?}
    C -- Yes --> D[Batch INSERT in one transaction]
    D --> E{Commit OK?}
    E -- Yes --> F[Remove from local queue]
    E -- No --> G[Retry with exponential backoff]
    C -- No --> H[Persist queue to local disk cache]
    H --> G
    G --> C
```

Techniques:

- **Store-and-forward:** the gateway buffers data to disk while the database is unreachable and flushes it in order on reconnect. Several SCADA platforms include this feature.
- **Idempotent writes:** use natural or composite keys so a retried insert cannot create duplicates.
- **Transactions:** group related inserts (for example a batch header and its detail rows) so they commit together.
- **Backoff:** increase the retry delay gradually, with an upper limit, to avoid hammering a recovering server.
- **Connection pooling and timeouts:** set explicit connect, command, and idle timeouts so a hung connection cannot stall the gateway.
- **Monitoring:** expose queue depth, last successful write time, and error counts to the SCADA system as alarms.
- **Ordering:** a primary key on timestamps does not guarantee insertion order. Keep ordering logic in queries (`ORDER BY`), not in insertion sequence.

### Performance and Capacity Planning

Estimate daily storage with:

$$S = N \cdot f \cdot b \cdot t$$

where $N$ is the number of logged tags, $f$ is the sample rate in samples per second per tag, $b$ is the stored bytes per row (including index and row overhead), and $t$ is the time in seconds.

**Example**

For 500 tags at 1 Hz and 40 bytes per row, over one day ($t = 86400$ s):

$$S = 500 \cdot 1 \cdot 40 \cdot 86400 = 1.728 \times 10^{9} \text{ bytes} \approx 1.73 \text{ GB/day}$$

That is about 630 GB per year before compression, indexes, or replication. On-change logging with a deadband typically cuts this substantially, with the reduction depending on process dynamics.

Tuning guidance:

- Batch inserts (tens to thousands of rows per transaction) instead of one transaction per row. [Inference] Throughput gains are often an order of magnitude or more, depending on hardware, indexes, and network latency.
- Log on change with a deadband for slowly varying analog values, and on a fixed interval for trend-critical values.
- Keep raw high-rate data for a short window and keep rollups (hourly or daily aggregates) for long-term reporting.
- Partition by time and drop expired partitions instead of mass deletes.
- Keep writer accounts and report readers on separate connections, and consider a read replica for heavy BI queries.
- Test with realistic load and with the maximum burst rate your machine can generate, not just the average.

### Security

The database connects the plant floor to higher-level networks, so it is a high-value target.

| Risk | Mitigation |
| --- | --- |
| SQL injection from PLC-originated strings (barcodes, operator entries, scanned labels) | Use parameterized queries or prepared statements exclusively. Never build SQL by string concatenation. |
| Excessive privileges | Create separate accounts: a write-only account for logging (`INSERT` on specific tables), a read-only account for reports, and a limited account for recipe reads. |
| Credential exposure | Keep passwords in a secrets store or environment variables, not in PLC code, project files, or ODBC files readable by many users. |
| Network exposure | Place the database in a DMZ or operations zone. Allow only the gateway host to reach the database port, and avoid direct PLC-to-enterprise-database paths. |
| Eavesdropping | Enable TLS on database connections and verify server certificates. |
| Unpatched or default configurations | Patch the database server, remove default accounts, and disable unused features. |

**Example**

Unsafe dynamic SQL:

```python
# VULNERABLE: barcode comes from an operator or scanner
query = "SELECT * FROM recipe WHERE barcode = '" + barcode + "'"
# A value like  ' OR '1'='1  changes the meaning of the query.
```

Safe parameterized form:

```python
cur.execute("SELECT * FROM recipe WHERE barcode = %s", (barcode,))
```

### Connection Details

#### Default Ports

| Database | Default Port |
| --- | --- |
| PostgreSQL | 5432 |
| Microsoft SQL Server | 1433 |
| MySQL / MariaDB | 3306 |
| Oracle | 1521 |

#### Example ODBC Connection Strings

Driver names and options depend on the installed driver version.

| Database | Example |
| --- | --- |
| PostgreSQL | `Driver={PostgreSQL Unicode};Server=db01;Port=5432;Database=plant;Uid=plc_writer;Pwd=<secret>;sslmode=require;` |
| SQL Server | `Driver={ODBC Driver 18 for SQL Server};Server=db01,1433;Database=plant;UID=plc_writer;PWD=<secret>;Encrypt=yes;TrustServerCertificate=no;` |
| MySQL | `Driver={MySQL ODBC 8.0 Unicode Driver};Server=db01;Port=3306;Database=plant;User=plc_writer;Password=<secret>;` |

#### Platform Configuration Notes

- **Ignition:** define a database connection (JDBC), then use Transaction Groups to map tags to table columns with triggers (periodic, on-change, or a PLC bit). Enable store-and-forward on the connection.
- **Node-RED:** use a PLC or OPC UA node feeding a function node that prepares parameters, then a SQL node (PostgreSQL, MSSQL, or MySQL package) with parameterized statements.
- **Native controller clients:** follow the vendor's documented workflow. These typically separate connection setup, SQL command definition (with parameter binding to PLC variables), execution, and result handling, and they expose status and error codes that the PLC logic must check.

### Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Rows missing after a network outage | No buffer, or the buffer overflowed | Add PLC ring buffer and gateway store-and-forward, and raise an overflow alarm |
| Duplicate rows | Retry after a commit without idempotent keys | Add a composite unique key and use upsert or ignore-on-conflict |
| Timestamps off by hours | Local time stored as UTC, or time zone mismatch | Store UTC, and verify the PLC clock source and offset handling |
| Insert errors on large values | Unsigned PLC type mapped to a signed SQL type of the same width | Use a wider SQL type (see the mapping table) |
| Garbled or truncated text | Character set mismatch or fixed-length string not trimmed | Use Unicode-capable types where needed, and trim to the real string length |
| Slow inserts | Too many indexes, row-by-row commits, or contention with reports | Batch, remove unused indexes, separate read workload |
| Connection timeouts at shift change | Pool exhaustion or maintenance jobs | Set pool limits and timeouts, and schedule maintenance outside production windows |
| Gateway writes stale data | Polling a cached or disconnected PLC value without checking quality | Check tag quality and a heartbeat counter before inserting |

### Testing and Validation Checklist

1. Disconnect the network for longer than the expected outage and confirm no records are lost after reconnect.
2. Stop the database service mid-transaction and confirm no duplicates and no losses.
3. Restart the PLC and gateway independently and confirm sequence and boot identifiers behave correctly.
4. Force clock offsets and confirm ordering logic and alarms.
5. Send hostile strings (quotes, semicolons, very long text) through every text field.
6. Run a load test at the highest burst rate and confirm the buffer never overflows.
7. Verify that a database or gateway failure does not change machine behavior or scan time.

### Best Practices

- Keep the database out of the control path, and use it for records, context, and configuration.
- Prefer a gateway or edge layer over direct controller-to-enterprise-database connections.
- Use sequence numbers, boot identifiers, and composite keys to make delivery idempotent.
- Commit before acknowledging, and buffer on both the PLC and gateway sides.
- Store UTC timestamps and keep clocks synchronized.
- Parameterize all SQL, and give each integration its own least-privilege account.
- Design schemas around the questions that reports must answer, then index and partition accordingly.
- Define retention, archiving, and rollup policies before go-live.
- Monitor queue depth, write latency, and last-write age as operational alarms.
- Document tag-to-column mappings and schema versions, and version recipe data.

**Conclusion**

Relational database integration gives PLC data business context and long-term reporting value, but it must be built around the PLC's determinism. The dependable pattern is a buffered PLC outbox, a gateway that inserts idempotently, a commit-then-acknowledge handshake, UTC timestamps, parameterized SQL, and segmented networks. With these in place, outages and restarts delay data without losing or duplicating it, and the control logic is unaffected.

**Related Topics**

- Time-series historians and compression (swinging-door, deadband)
- OPC UA information modeling and subscriptions for data collection
- MQTT and Sparkplug B for edge-to-database pipelines
- TimescaleDB and continuous aggregates for process data
- ISA-95 data models and MES integration
- Batch genealogy and traceability schemas (ISA-88)
- Alarm management data models and KPI calculation (OEE, MTBF, MTTR)
- Reporting tools and dashboards (SQL-based BI, SSRS, Grafana)
- Database high availability, backup, and disaster recovery for plant systems
- Industrial cybersecurity (IEC 62443 zones and conduits)
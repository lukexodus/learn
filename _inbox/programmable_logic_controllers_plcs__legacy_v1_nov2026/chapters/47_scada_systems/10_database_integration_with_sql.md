## Database Integration with SQL


### Overview

Database integration connects a SCADA (Supervisory Control and Data Acquisition) system to a relational database management system (RDBMS) using SQL (Structured Query Language). A PLC (Programmable Logic Controller) holds only the current process state in its memory and has no practical capacity for long-term storage, complex queries, or business reporting. The SCADA layer bridges this gap by reading data from PLCs and writing it to a database, and by retrieving configuration, recipes, work orders, and reference data from the database and passing the relevant parameters to the PLCs.

Typical purposes of SCADA-to-SQL integration:

- **Historical logging**: storing process values, events, alarms, and audit records for trend analysis, compliance, and troubleshooting.
- **Production tracking**: batch records, lot genealogy, counts, downtime, and OEE (Overall Equipment Effectiveness) data.
- **Recipe and configuration management**: storing recipes, setpoints, product definitions, and device settings centrally.
- **Reporting and analytics**: feeding report engines, BI (Business Intelligence) tools, and dashboards.
- **Enterprise integration**: exchanging data with MES (Manufacturing Execution System), ERP (Enterprise Resource Planning), and quality systems, often through staging tables.
- **Operator and security data**: user lists, shift schedules, and electronic signatures where the platform stores them externally.

**Terminology refresher**

- **Tag**: a named SCADA data point carrying a value, a quality code, and a timestamp.
- **RDBMS**: software that stores data in tables of rows and columns and exposes it through SQL. Common examples include Microsoft SQL Server, PostgreSQL, MySQL/MariaDB, Oracle Database, and SQLite.
- **Historian**: a database specialized for time-series data, either a purpose-built product or a relational schema optimized for timestamped values.
- **ODBC / JDBC**: standard driver interfaces (Open Database Connectivity for native/.NET/COM applications, Java Database Connectivity for Java-based platforms) used by applications to talk to a database.

### Architecture

A typical integration places the database on a server separate from the SCADA runtime, connected over the plant or DMZ network. The SCADA gateway owns the database connections and mediates all access so that clients and PLCs never talk to the database directly.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="100%" role="img" aria-label="Architecture of SCADA database integration">
<rect width="780" height="470" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">SCADA to SQL Database Integration Architecture (svg_diagram)</text>
<rect x="30" y="50" width="220" height="70" rx="8" fill="#fde8e8" stroke="#c0392b" stroke-width="2" />
<text x="140" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">PLCs</text>
<text x="140" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Process state, handshake bits</text>
<rect x="280" y="50" width="220" height="70" rx="8" fill="#f3e8fd" stroke="#8a4fd6" stroke-width="2" />
<text x="390" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Drivers (OPC UA, etc.)</text>
<text x="390" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Tag acquisition</text>
<rect x="530" y="50" width="220" height="70" rx="8" fill="#e6f4ea" stroke="#2e8b57" stroke-width="2" />
<text x="640" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">HMI Clients</text>
<text x="640" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Screens, report viewers</text>
<rect x="130" y="170" width="520" height="110" rx="8" fill="#fff4e0" stroke="#d98a00" stroke-width="2" />
<text x="390" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">SCADA Server / Gateway</text>
<text x="390" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Connection pool, scripts, history engine, report engine</text>
<text x="390" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Store-and-forward buffer (local disk cache during outages)</text>
<text x="390" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Parameterized SQL, transactions, retry logic</text>
<rect x="130" y="330" width="520" height="50" rx="8" fill="#e8f0fe" stroke="#3b6bd6" stroke-width="2" />
<text x="390" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">JDBC / ODBC Driver Layer (TLS recommended)</text>
<rect x="130" y="410" width="240" height="46" rx="8" fill="#e8f0fe" stroke="#3b6bd6" stroke-width="2" />
<text x="250" y="438" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Production RDBMS</text>
<rect x="410" y="410" width="240" height="46" rx="8" fill="#e8f0fe" stroke="#3b6bd6" stroke-width="2" />
<text x="530" y="438" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">MES / ERP Staging Tables</text>
<line x1="140" y1="122" x2="140" y2="150" stroke="#444444" stroke-width="2" />
<line x1="140" y1="150" x2="330" y2="150" stroke="#444444" stroke-width="2" />
<line x1="390" y1="122" x2="390" y2="168" stroke="#444444" stroke-width="2" marker-start="url(#dbarr)" marker-end="url(#dbarr)" />
<line x1="640" y1="122" x2="640" y2="150" stroke="#444444" stroke-width="2" />
<line x1="640" y1="150" x2="450" y2="150" stroke="#444444" stroke-width="2" />
<line x1="390" y1="282" x2="390" y2="328" stroke="#444444" stroke-width="2" marker-start="url(#dbarr)" marker-end="url(#dbarr)" />
<line x1="250" y1="382" x2="250" y2="408" stroke="#444444" stroke-width="2" marker-end="url(#dbarr)" />
<line x1="530" y1="382" x2="530" y2="408" stroke="#444444" stroke-width="2" marker-end="url(#dbarr)" />
</svg>

### SQL Fundamentals for SCADA Work

The SQL statements most used in SCADA integration fall into four groups.

| Category | Statements | SCADA Usage |
| --- | --- | --- |
| DDL (Data Definition Language) | `CREATE TABLE`, `ALTER TABLE`, `CREATE INDEX`, `DROP` | Schema creation and migration (performed by administrators, not runtime scripts) |
| DML (Data Manipulation Language) | `INSERT`, `UPDATE`, `DELETE`, `MERGE` | Logging events, updating state, upserting recipes |
| DQL (Data Query Language) | `SELECT` | Retrieving recipes, history, report data |
| TCL (Transaction Control Language) | `BEGIN`, `COMMIT`, `ROLLBACK` | Making multi-statement operations atomic |

Basic query patterns used constantly in SCADA applications:

```sql
-- Latest value per tag
SELECT t.tag_name, h.value, h.quality, h.ts_utc
FROM tag_history h
JOIN tag t ON t.tag_id = h.tag_id
WHERE h.ts_utc = (SELECT MAX(ts_utc) FROM tag_history WHERE tag_id = h.tag_id);

-- Time-bounded retrieval
SELECT ts_utc, value
FROM tag_history
WHERE tag_id = ?
  AND ts_utc >= ? AND ts_utc < ?
ORDER BY ts_utc;

-- Aggregation by hour
SELECT DATE_TRUNC('hour', ts_utc) AS hour_start,
       AVG(value) AS avg_val,
       MIN(value) AS min_val,
       MAX(value) AS max_val
FROM tag_history
WHERE tag_id = ? AND ts_utc >= ? AND ts_utc < ?
GROUP BY DATE_TRUNC('hour', ts_utc)
ORDER BY hour_start;
```

Function names such as `DATE_TRUNC` are dialect specific. SQL Server uses `DATEADD`/`DATEDIFF` or `DATETRUNC` (newer versions), MySQL uses `DATE_FORMAT`, and Oracle uses `TRUNC`. Verify syntax for the target RDBMS.

### Schema Design for Industrial Data

#### Core Design Principles

- **Normalize reference data** (equipment, tags, products, recipes) so that names and attributes live in one place.
- **Keep time-series tables narrow and append-only** so inserts are fast and indexes remain compact.
- **Store timestamps in UTC** and convert to local time only for display. Use a high-resolution type (for example `TIMESTAMP`, `DATETIME2`, or `timestamptz`).
- **Store quality alongside value** so downstream consumers can filter bad data.
- **Use surrogate keys** (integers or `BIGINT`) for fast joins.
- **Design for retention** from the start (partitioning or archive tables).

#### Example Schema

```sql
CREATE TABLE equipment (
    equipment_id   INT PRIMARY KEY,
    name           VARCHAR(100) NOT NULL UNIQUE,
    area           VARCHAR(100),
    description    VARCHAR(255)
);

CREATE TABLE tag (
    tag_id         INT PRIMARY KEY,
    tag_name       VARCHAR(255) NOT NULL UNIQUE,
    equipment_id   INT REFERENCES equipment(equipment_id),
    engineering_unit VARCHAR(20),
    data_type      VARCHAR(20)
);

CREATE TABLE tag_history (
    tag_id         INT       NOT NULL REFERENCES tag(tag_id),
    ts_utc         TIMESTAMP NOT NULL,
    value          DOUBLE PRECISION,
    quality        SMALLINT  NOT NULL,
    PRIMARY KEY (tag_id, ts_utc)
);

CREATE TABLE batch_log (
    batch_id       VARCHAR(40) PRIMARY KEY,
    recipe_id      INT,
    unit_name      VARCHAR(100),
    started_utc    TIMESTAMP NOT NULL,
    completed_utc  TIMESTAMP,
    total_kg       DOUBLE PRECISION,
    status         VARCHAR(20) NOT NULL
);

CREATE TABLE alarm_event (
    event_id       BIGINT PRIMARY KEY,
    source         VARCHAR(255) NOT NULL,
    priority       SMALLINT,
    state          VARCHAR(20) NOT NULL,
    event_utc      TIMESTAMP NOT NULL,
    ack_user       VARCHAR(100),
    message        VARCHAR(500)
);

CREATE INDEX ix_alarm_event_time ON alarm_event (event_utc);
CREATE INDEX ix_batch_log_completed ON batch_log (completed_utc);
```

Identity or auto-increment syntax for `event_id` differs by database (`IDENTITY`, `SERIAL`, `AUTO_INCREMENT`, sequences). Column types are illustrative.

#### Narrow vs Wide History Tables

| Layout | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Narrow (one row per sample) | `tag_id, ts, value, quality` | Flexible, tags can be added without schema changes, simple partitioning | Many rows; pivoting needed for multi-tag reports |
| Wide (one column per tag) | `ts, tag1, tag2, ...` | Easy multi-tag snapshots, compact for fixed sets | Schema change for each new tag; sparse columns; column limits |

Narrow layouts are common in general-purpose SCADA logging. Wide layouts suit fixed machine snapshots recorded at the same instant.

### Connectivity and Configuration

#### Connection Elements

| Element | Description |
| --- | --- |
| Driver | JDBC, ODBC, or native driver supplied by the vendor or the database |
| Connection string / URL | Host, port, database name, and options |
| Credentials | A dedicated service account with least privilege |
| Connection pool | Reusable set of open connections (min, max, idle timeout, validation query) |
| Encryption | TLS (Transport Layer Security) between the gateway and the database |
| Failover options | Secondary server address or cluster listener, where supported |

Example connection URL formats (host names and ports are illustrative):



```
PostgreSQL : jdbc:postgresql://dbhost:5432/scada
SQL Server : jdbc:sqlserver://dbhost:1433;databaseName=scada;encrypt=true
MySQL      : jdbc:mysql://dbhost:3306/scada
Oracle     : jdbc:oracle:thin:@//dbhost:1521/SCADA
```

#### Connection Pool Sizing

A pool that is too small makes scripts wait. A pool that is too large wastes database resources. A rough estimate uses Little's Law, where the average number of busy connections $L$ equals the arrival rate $\lambda$ multiplied by the average time each request holds a connection $W$:

$$L = \lambda W$$

For example, if scripts issue 20 queries per second and each holds a connection for 0.05 s, then $L = 20 \times 0.05 = 1$ connection is busy on average. Pool size should exceed this average with a margin for bursts. Actual sizing depends on workload, database limits, and driver behavior.

#### Account Privileges

Create separate database accounts by role:

| Account | Permissions | Used By |
| --- | --- | --- |
| `scada_writer` | `INSERT`, limited `UPDATE` on logging tables | History and logging scripts |
| `scada_reader` | `SELECT` on reporting views | Report engine, dashboards |
| `scada_recipe` | `SELECT`, controlled `UPDATE` on recipe tables | Recipe management |
| `dba_admin` | DDL and maintenance | Administrators only |

Never use a database administrator account for runtime SCADA connections.

### Executing SQL from SCADA Scripts

#### Parameterized Queries

Parameterized (prepared) queries separate SQL text from data. This prevents SQL injection, avoids quoting and escaping errors, and allows the database to reuse execution plans. String concatenation to build SQL from tag values or operator input should be avoided.

**Example**: insert and query with Ignition-style Jython scripting (function names are platform specific).

```python
logger = system.util.getLogger("Scripts.SqlDemo")

def logBatch(batchId, recipeId, unit, totalKg):
    sql = ("INSERT INTO batch_log (batch_id, recipe_id, unit_name, started_utc, total_kg, status) "
           "VALUES (?, ?, ?, ?, ?, ?)")
    try:
        rowsAffected = system.db.runPrepUpdate(
            sql, [batchId, recipeId, unit, system.date.now(), totalKg, "RUNNING"], "ProductionDB")
        return rowsAffected == 1
    except Exception as e:
        logger.error("logBatch failed for %s: %s" % (batchId, str(e)))
        return False

def getRecipeParams(recipeId):
    sql = "SELECT param_name, param_value, min_val, max_val FROM recipe_param WHERE recipe_id = ?"
    ds = system.db.runPrepQuery(sql, [recipeId], "ProductionDB")
    return [(r["param_name"], r["param_value"], r["min_val"], r["max_val"]) for r in ds]
```

**Contrast: unsafe vs safe construction**

```python
# UNSAFE: string concatenation with external input
query = "SELECT * FROM recipe_param WHERE recipe_id = '" + userInput + "'"

# SAFE: bound parameter
query = "SELECT * FROM recipe_param WHERE recipe_id = ?"
rows = system.db.runPrepQuery(query, [userInput], "ProductionDB")
```

#### Example in WinCC-style VBScript with ADO

Classic Windows-based SCADA products often use ADO (ActiveX Data Objects) with OLE DB or ODBC.

```vb
Sub LogEvent(msg)
    Dim conn, cmd
    Set conn = CreateObject("ADODB.Connection")
    conn.Open "Provider=MSOLEDBSQL;Data Source=dbhost;Initial Catalog=scada;User Id=scada_writer;Password=<from secure store>;Encrypt=yes;"

    Set cmd = CreateObject("ADODB.Command")
    Set cmd.ActiveConnection = conn
    cmd.CommandText = "INSERT INTO event_log (event_utc, message) VALUES (SYSUTCDATETIME(), ?)"
    cmd.Parameters.Append cmd.CreateParameter("msg", 200, 1, 500, msg)  ' adVarChar, adParamInput
    cmd.Execute

    conn.Close
    Set cmd = Nothing
    Set conn = Nothing
End Sub
```

Credentials must not be hard-coded. Use the platform's credential store or a protected configuration. Provider names and parameter handling vary by installed drivers and versions.

#### Example in External Python (Integration Service)

When integration logic runs outside the SCADA product, a service can read from OPC UA or an export interface and write to the database. This example uses `psycopg2` for PostgreSQL.

```python
import psycopg2
from datetime import datetime, timezone

conn = psycopg2.connect(host="dbhost", dbname="scada", user="scada_writer",
                        password="<from secret store>", sslmode="require")

def insert_samples(rows):
    # rows: list of (tag_id, value, quality)
    now = datetime.now(timezone.utc)
    with conn:
        with conn.cursor() as cur:
            cur.executemany(
                "INSERT INTO tag_history (tag_id, ts_utc, value, quality) VALUES (%s, %s, %s, %s)",
                [(t, now, v, q) for (t, v, q) in rows])
```

`executemany` batches the inserts into one transaction block, which is much faster than committing each row separately.

### Transactions and Data Integrity

A transaction groups statements so that they all succeed or all fail. The ACID properties describe the guarantees:

| Property | Meaning |
| --- | --- |
| Atomicity | All statements in the transaction commit, or none do |
| Consistency | The database moves from one valid state to another, respecting constraints |
| Isolation | Concurrent transactions do not see each other's partial work (to a degree set by the isolation level) |
| Durability | Committed data survives crashes |

**Example**: closing a batch and writing its final totals atomically.

```sql
BEGIN;

UPDATE batch_log
SET    completed_utc = CURRENT_TIMESTAMP,
       total_kg      = 1250.5,
       status        = 'COMPLETE'
WHERE  batch_id = 'B-20417' AND status = 'RUNNING';

INSERT INTO batch_audit (batch_id, action, user_name, event_utc)
VALUES ('B-20417', 'CLOSE', 'jsmith', CURRENT_TIMESTAMP);

COMMIT;
```

Integrity techniques:

- **Primary keys and unique constraints** prevent duplicate records (for example, a duplicate batch ID after a replay).
- **Foreign keys** keep references valid.
- **Check constraints** enforce valid ranges and states (for example, `status IN ('RUNNING','COMPLETE','ABORTED')`).
- **Optimistic concurrency**: an `UPDATE ... WHERE batch_id = ? AND status = 'RUNNING'` that affects zero rows signals that another process already changed the record.

### Idempotency and Upserts

Network failures and retries can cause the same record to be submitted more than once. Design writes so a replay produces the same final state.

```sql
-- PostgreSQL upsert
INSERT INTO recipe_param (recipe_id, param_name, param_value)
VALUES (?, ?, ?)
ON CONFLICT (recipe_id, param_name)
DO UPDATE SET param_value = EXCLUDED.param_value;

-- SQL Server upsert
MERGE recipe_param AS target
USING (SELECT ? AS recipe_id, ? AS param_name, ? AS param_value) AS src
   ON target.recipe_id = src.recipe_id AND target.param_name = src.param_name
WHEN MATCHED THEN UPDATE SET param_value = src.param_value
WHEN NOT MATCHED THEN INSERT (recipe_id, param_name, param_value)
     VALUES (src.recipe_id, src.param_name, src.param_value);
```

Upsert syntax differs between databases (`ON CONFLICT`, `ON DUPLICATE KEY UPDATE`, `MERGE`). A natural unique key (such as batch ID plus timestamp) or a correlation ID lets the database reject or merge duplicates.

### Data Flow Patterns

#### Pattern 1: Event-Driven Logging

A script triggered by a tag change or alarm event writes one row per event. This suits batch completion, alarm transitions, downtime events, and operator actions.

#### Pattern 2: Periodic Sampling

A timer-based task samples tags at a fixed interval and writes rows in bulk. This suits trend data when the history engine of the platform is not used.

#### Pattern 3: Platform History Engine

Most SCADA products provide a built-in tag history feature that writes to the database automatically, with options for sample mode (on change, periodic), deadbands, compression, partitioning, and pruning. Prefer this over custom scripts for high-volume tag data because it already handles buffering and partitions.

#### Pattern 4: Store-and-Forward

When the database is unreachable, the gateway buffers records on local disk and forwards them in order when the connection returns. Ensure that the primary key or unique constraint blocks duplicates on replay.

#### Pattern 5: Staging Tables for MES/ERP

Instead of direct calls into an ERP, SCADA writes to a **staging table** with a processing status column. The external system reads unprocessed rows, processes them, and updates the status. This decouples the two systems.

```sql
CREATE TABLE erp_outbox (
    msg_id        BIGINT PRIMARY KEY,
    payload       TEXT NOT NULL,
    created_utc   TIMESTAMP NOT NULL,
    status        VARCHAR(12) NOT NULL DEFAULT 'NEW',   -- NEW, SENT, ERROR
    attempts      INT NOT NULL DEFAULT 0,
    last_error    VARCHAR(500)
);
```

```mermaid
sequenceDiagram
    participant PLC
    participant S as SCADA Gateway
    participant B as Local Buffer
    participant DB as RDBMS
    participant E as ERP / MES
    PLC->>S: BatchComplete = TRUE
    S->>S: Read batch tags, check quality
    S->>DB: INSERT batch_log (parameterized)
    alt Database unavailable
        S->>B: Queue record on local disk
        B-->>DB: Forward in order when restored
    end
    S->>DB: INSERT erp_outbox (status NEW)
    E->>DB: SELECT rows WHERE status = NEW
    E->>E: Process message
    E->>DB: UPDATE status = SENT
```

### Writing Back to the PLC from the Database

Data flows from the database to the process for recipes, setpoints, and work orders. Because this path can change process behavior, apply these controls:

1. **Validate in the database and again in the PLC.** Range limits (`min_val`, `max_val`) are stored with each parameter, and the PLC enforces its own limits independently.
2. **Use versioned and approved records.** Only rows with `status = 'APPROVED'` may be downloaded.
3. **Verify by readback** after writing to PLC staging registers.
4. **Use a request/acknowledge handshake** so that the PLC latches values only after validation.
5. **Record an audit trail** of who downloaded what, when, and the outcome.

```sql
CREATE TABLE recipe (
    recipe_id    INT PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    version      INT NOT NULL,
    status       VARCHAR(12) NOT NULL CHECK (status IN ('DRAFT','APPROVED','RETIRED')),
    approved_by  VARCHAR(100),
    approved_utc TIMESTAMP
);

CREATE TABLE recipe_param (
    recipe_id    INT NOT NULL REFERENCES recipe(recipe_id),
    param_name   VARCHAR(100) NOT NULL,
    param_value  DOUBLE PRECISION NOT NULL,
    min_val      DOUBLE PRECISION NOT NULL,
    max_val      DOUBLE PRECISION NOT NULL,
    PRIMARY KEY (recipe_id, param_name),
    CHECK (param_value BETWEEN min_val AND max_val)
);
```

The database is not part of the real-time control loop. A database outage must never stop a running process; the PLC should continue to run with its last latched parameters.

### Performance Optimization

#### Indexing

Indexes accelerate reads but slow inserts and consume storage. For time-series tables, a composite index on `(tag_id, ts_utc)` serves the common query "values for this tag in this time range." Avoid adding indexes that no query uses.

#### Insert Throughput

The insert rate from a logging system is the number of tags multiplied by their effective sample rates. For $N$ tags each logged at $f$ samples per second, the row rate is:

$$R = N \times f$$

For example, 5,000 tags at an effective 1 sample per second produce 5,000 rows per second, and the daily row count is:

$$D = R \times 86400$$

At 5,000 rows per second, $D = 432{,}000{,}000$ rows per day. Such volumes require batching, partitioning, compression, and deadbands, or a purpose-built time-series store. These figures are illustrative; real rates drop sharply with on-change logging.

Storage can be estimated as:

$$S = D \times B \times d$$

where $B$ is the average bytes per row (including index overhead) and $d$ is the retention in days.

#### Optimization Techniques

| Technique | Benefit |
| --- | --- |
| Batch inserts (multi-row or `executemany`) | Fewer round trips and commits |
| Deadband and on-change logging | Fewer rows for slow-moving signals |
| Table partitioning by time | Fast pruning and smaller indexes per partition |
| Pre-aggregated tables (hourly, daily) | Fast reports without scanning raw data |
| Materialized views | Precomputed report data |
| Read replicas | Offload reporting from the production database |
| Selecting only needed columns and time ranges | Lower I/O and memory use |
| Avoiding `SELECT *` | Lower payload; stable code when columns change |
| Connection pooling | Avoids repeated connection setup cost |
| Time-series extensions or databases | Compression and fast range queries (for example, TimescaleDB, InfluxDB) |

#### Retention and Archiving

```sql
-- Delete in bounded chunks to avoid long locks (PostgreSQL-style syntax)
DELETE FROM tag_history
WHERE ctid IN (
    SELECT ctid FROM tag_history
    WHERE ts_utc < CURRENT_TIMESTAMP - INTERVAL '365 days'
    LIMIT 10000
);
```

Partition dropping (detaching or dropping an old partition) is far faster than row-by-row deletes and is preferred for large tables. Retention periods may be dictated by regulation or company policy.

### Reliability and Availability

- **Database redundancy**: clustering, replication, or availability groups. Configure the driver for failover where supported.
- **Store-and-forward buffering** on the gateway to survive database outages.
- **Retry with backoff** for transient errors such as timeouts and deadlocks. Do not retry constraint violations, which indicate a data problem.
- **Timeouts**: set query and connection timeouts so a hung database does not block scripts or the UI.
- **Health checks**: use a validation query (for example, `SELECT 1`) on pooled connections and raise an alarm on repeated failures.
- **Backups**: regular full and incremental backups and periodically tested restores.
- **Clock synchronization**: keep SCADA servers, PLCs, and the database server aligned (NTP or PTP) so timestamps are consistent.
- **Redundant SCADA servers**: in a redundant pair, make sure both nodes do not insert the same record. Behavior depends on the product and configuration.

### Security

| Area | Practice |
| --- | --- |
| Network | Place the database in a protected zone; limit access to the SCADA servers by firewall rules; follow IEC 62443 zones and conduits |
| Encryption | Use TLS for connections; consider encryption at rest |
| Authentication | Dedicated service accounts; rotate credentials; avoid shared administrator accounts |
| Authorization | Least-privilege grants; use views and stored procedures to expose only what is needed |
| SQL injection | Always use parameterized statements; validate operator input |
| Secrets | Keep passwords in a credential vault or the platform's secure store, not in scripts |
| Auditing | Enable database auditing for sensitive tables; log schema changes |
| Patching | Maintain database and driver updates under change control, with testing against the SCADA version |
| Regulatory | Industries such as pharmaceuticals may require audit trails and electronic signatures (for example, FDA 21 CFR Part 11) |

**Stored procedures** can add a controlled interface: the SCADA account is granted `EXECUTE` on a procedure and has no direct table access.

```sql
-- SQL Server style
CREATE PROCEDURE usp_log_batch_complete
    @batch_id VARCHAR(40),
    @total_kg FLOAT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE batch_log
    SET completed_utc = SYSUTCDATETIME(), total_kg = @total_kg, status = 'COMPLETE'
    WHERE batch_id = @batch_id AND status = 'RUNNING';
END;
```

### Reporting and Visualization

SCADA report engines and external BI tools query the database to produce shift reports, batch reports, downtime Pareto charts, and compliance records.

**Example**: OEE roll-up query. OEE is defined as:

$$\text{OEE} = A \times P \times Q$$

where $A$ is availability (run time divided by planned production time), $P$ is performance (actual rate divided by ideal rate), and $Q$ is quality (good count divided by total count).

```sql
SELECT line,
       SUM(run_seconds) * 1.0 / NULLIF(SUM(planned_seconds), 0)           AS availability,
       SUM(total_count) * 1.0 / NULLIF(SUM(ideal_rate * run_seconds), 0)  AS performance,
       SUM(good_count)  * 1.0 / NULLIF(SUM(total_count), 0)               AS quality
FROM production_shift
WHERE shift_start_utc >= ? AND shift_start_utc < ?
GROUP BY line;
```

`NULLIF` prevents division by zero. The OEE figure is the product of the three returned ratios.

**Reporting guidelines:**

- Query **views** or pre-aggregated tables instead of raw history for routine reports.
- Parameterize report filters (date range, line, product).
- Run heavy reports against a replica or at off-peak times.
- Convert UTC to local time in the query or report layer, taking daylight saving into account.

### Data Quality and Time Handling

- **Quality codes**: store the quality with each value and filter by it in queries (for example, `quality >= 192` in OPC-style codes where 192 means Good; mappings vary by platform).
- **Gaps**: communication loss produces missing samples. Decide whether reports interpolate, hold the last value, or show gaps.
- **Out-of-order data**: store-and-forward replays can arrive late. Use the source timestamp, not the insert time, for analysis.
- **Time zones and DST**: store UTC. Local-time storage creates ambiguous or missing hours at daylight saving transitions.
- **Counter rollover and resets**: compute production from deltas with rollover handling, not from raw counter differences.
- **Units**: store engineering units with the tag definition, and keep conversion in one place.

### Common SCADA Database Technologies

| Technology | Type | Typical Use in SCADA |
| --- | --- | --- |
| Microsoft SQL Server | Relational | Very common with Windows-based SCADA, MES, and reporting |
| PostgreSQL | Relational (open source) | General logging; extensible (including time-series extensions) |
| MySQL / MariaDB | Relational | Logging and web-oriented applications |
| Oracle Database | Relational | Large enterprise and MES integration |
| SQLite | Embedded relational | Local caches, small systems, edge devices |
| TimescaleDB | Time-series extension for PostgreSQL | High-volume tag history |
| InfluxDB | Time-series | Metrics and trend data, often with IIoT |
| Process historians (for example, AVEVA Historian, OSIsoft PI, now AVEVA PI System) | Specialized time-series | High-speed process data with compression |

Product availability, licensing, and feature sets change between versions.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| String-concatenated SQL | Injection, errors with special characters | Parameterized queries |
| Using an administrator database account | Excess privilege and larger blast radius | Least-privilege service accounts |
| Missing indexes on time columns | Slow queries as tables grow | Composite index on key and time |
| Logging every scan at full rate | Database overload and storage growth | Deadbands, on-change logging, sampling intervals |
| Row-by-row inserts with a commit each | Low throughput | Batched inserts and transactions |
| Blocking SQL calls on the UI thread | Frozen operator screens | Asynchronous or server-side execution |
| Local time stored in the database | DST ambiguity and report errors | Store UTC |
| No retention policy | Disk exhaustion | Partitioning and scheduled pruning |
| Database outage stops data collection | Data loss | Store-and-forward buffering |
| Duplicate records after replays | Inflated counts and reports | Unique constraints and idempotent writes |
| Ignoring quality | Bad data in reports | Store and filter by quality |
| Real-time control dependency on the database | Process disruption during outages | Keep control logic in the PLC |
| Hard-coded credentials | Security risk and fragile deployments | Credential vault or secure platform store |
| Unlimited result sets to the client | Memory exhaustion and slow screens | Limit rows, paginate, aggregate |

### Troubleshooting

1. **Connection fails**: verify host, port, firewall rules, driver version, credentials, TLS settings, and database service status.
2. **Intermittent connection drops**: check pool validation queries, idle timeouts on firewalls, and network stability.
3. **Slow inserts**: look for missing batching, excessive indexes, lock contention, disk latency, and transaction log growth.
4. **Slow queries**: inspect the execution plan, confirm index usage, narrow the time range, and consider pre-aggregation.
5. **Timeouts in scripts**: check for blocking locks, long-running reports on the production database, and undersized pools.
6. **Duplicate or missing rows**: examine retry logic, store-and-forward replay behavior, trigger edge detection, and redundancy configuration.
7. **Wrong timestamps in reports**: check UTC vs local conversions, DST handling, and clock synchronization.
8. **Disk space alarms on the database server**: review retention jobs, partition growth, and transaction log settings.
9. **Deadlocks**: shorten transactions, access tables in a consistent order, and retry the failed transaction.
10. **Character or data type errors**: check column types, character encoding, and conversion of tag data types to SQL types.

### Implementation Checklist

1. Define data requirements: what is stored, at what rate, for how long, and who consumes it.
2. Select the database platform and plan capacity (rows per day, storage, retention).
3. Design the schema, keys, constraints, and indexes.
4. Create least-privilege database accounts and secure connectivity (TLS, firewall).
5. Configure the SCADA database connection, pooling, and failover options.
6. Implement logging through the platform history engine where possible, and parameterized scripts for events and integration.
7. Enable store-and-forward and verify its replay behavior with a simulated outage.
8. Add retention, partitioning, and backup jobs.
9. Build views and reports; test with realistic data volumes.
10. Test failure scenarios: database down, network loss, duplicate triggers, bad quality, and restart.
11. Place all schema and script changes under version control and change management.
12. Monitor database health, insert rates, queue depth, and query durations.

### Key Points

- SQL databases provide durable, queryable storage for SCADA history, events, recipes, and integration data. They complement the PLC and never take over deterministic control.
- Use parameterized queries, least-privilege accounts, encrypted connections, and credential vaults.
- Design schemas for time-series volume: narrow append-only tables, UTC timestamps, quality columns, and composite indexes.
- Prefer the platform history engine for high-volume tag logging, and scripts for event-driven and business data.
- Use transactions, constraints, and idempotent writes so retries and replays do not corrupt data.
- Buffer with store-and-forward so a database outage does not lose data or interrupt operations.
- Treat database-to-PLC paths (recipes, setpoints) as controlled: approval status, range validation in both layers, readback verification, handshake, and audit trail.
- Plan retention, partitioning, backups, and capacity from the beginning.

### Conclusion

Database integration with SQL extends a SCADA system from real-time supervision to long-term record keeping, analytics, and enterprise connectivity. Success depends on sound schema design, safe and efficient SQL practices, reliable buffering, secure connectivity, and clear separation between supervisory data services and real-time PLC control. Following these practices yields a data foundation that is accurate, scalable, auditable, and resilient to failures.

### Related Topics

**Related Topics**

- Tag historians, compression algorithms, and deadband configuration
- Time-series databases (TimescaleDB, InfluxDB) for industrial data
- Recipe and batch management (ISA-88)
- ISA-95 integration between SCADA, MES, and ERP
- Scripting and automation in SCADA
- SCADA reporting and dashboards
- Store-and-forward and data buffering design
- Database redundancy, replication, and failover
- OPC UA, MQTT, and Sparkplug B for data acquisition
- Industrial cybersecurity and IEC 62443
- Data retention, archiving, and regulatory compliance (21 CFR Part 11)
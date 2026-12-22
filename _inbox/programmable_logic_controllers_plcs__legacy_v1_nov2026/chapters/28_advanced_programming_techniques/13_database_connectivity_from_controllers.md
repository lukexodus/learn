## Database Connectivity from Controllers


### Overview

Database connectivity from controllers moves data between a PLC and a database system. The PLC supplies production data, events, alarms, and counters. The database supplies recipes, work orders, product master data, and historical context. Database access is not part of the deterministic scan cycle of IEC 61131-3 programs, so the integration has to be designed so that **control never depends on the database**.

Data reaches a database from a controller through four main routes:

1. **Native controller database client:** function blocks or libraries in the PLC runtime issue SQL or NoSQL commands (platform-specific, available on select controllers).
2. **SCADA/HMI or historian logging:** a supervisory package reads PLC tags and writes to a database.
3. **Gateway/middleware:** an OPC UA, MQTT, or script-based application (for example Python, Node-RED, or an OPC server's data-logging plug-in) moves data between PLC and database.
4. **IIoT pipeline:** the PLC or edge device publishes to a message broker, and a consumer writes to a time-series or relational database.

**Key Points**

- The PLC scan is deterministic. Database operations are not. Network latency, locks, and server outages cause variable delays, so database calls must never block the cyclic control task.
- Safety functions, interlocks, and process control stay in the PLC. A database outage must degrade logging, not control.
- Product capabilities, function-block names, and driver support differ by vendor, firmware, and licence. Behavior described here may vary on your platform, so verify against its current documentation.

---

### Core Concepts and Terminology

| Term | Concise Definition |
| --- | --- |
| ODBC | Open Database Connectivity, a vendor-neutral C API with per-database drivers, widely used by SCADA and Windows-based tools |
| JDBC | Java Database Connectivity, the Java equivalent used by Java-based SCADA and middleware |
| OPC UA | A platform-independent, typed, secure industrial communication standard with browsable nodes and subscriptions |
| MQTT | A lightweight publish/subscribe protocol where clients exchange messages through a broker |
| Historian | A database optimized for high-rate time-stamped process data with compression and fast time-range queries |
| Time-series database | A database whose storage and query engine is organized around time-ordered records (for example InfluxDB, TimescaleDB) |
| ACID transaction | A database operation guaranteeing atomicity, consistency, isolation, and durability |
| Handshake | A request/acknowledge exchange between two parties using paired flags or counters so neither side acts on stale or half-written data |
| Idempotent write | A write that produces the same final state if repeated, which makes safe retries possible |
| Store-and-forward | Buffering records locally during an outage and forwarding them when the link recovers |
| Stored procedure | Server-side database code invoked by name with parameters, which allows narrow permissions and centralized validation |

---

### Why Connect Controllers to Databases

| Use Case | Data Direction | Typical Content |
| --- | --- | --- |
| Production logging | PLC → DB | Cycle results, counts, measured values per part |
| Traceability and genealogy | PLC → DB | Serial numbers, lot/batch IDs, component consumption, test results |
| Recipe/formula management | DB → PLC | Setpoints, ingredient quantities, process parameters |
| Work order execution | DB ↔ PLC | Order number, target quantity, product type, completion feedback |
| Alarm and event history | PLC → DB | Alarm ID, state transitions, timestamps, acknowledgements |
| KPI and OEE | PLC → DB | Run time, downtime reasons, total and good counts |
| Process historian/trending | PLC → DB | High-rate analog values with timestamps |
| Predictive maintenance | PLC → DB → analytics | Vibration, temperature, cycle counts, fault histories |
| Audit and compliance | PLC ↔ DB | Operator actions, parameter changes, electronic records |

---

### Architecture Patterns

#### Data Paths

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="100%" role="img" aria-label="Controller to Database Data Paths (svg_diagram)">
<title>Controller to Database Data Paths (svg_diagram)</title>
<rect x="0" y="0" width="800" height="300" rx="8" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Controller to Database Data Paths (svg_diagram)</text>
<rect x="20" y="100" width="150" height="110" rx="6" fill="#fff4e0" stroke="#a15c00" />
<text x="95" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">PLC / Controller</text>
<text x="95" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cyclic scan control</text>
<text x="95" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ring buffer of records</text>
<text x="95" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Handshake flags</text>
<rect x="250" y="50" width="170" height="90" rx="6" fill="#e6f7e9" stroke="#1e6b2e" />
<text x="335" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Gateway / Middleware</text>
<text x="335" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SCADA, OPC server logger,</text>
<text x="335" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Python, Node-RED, MQTT consumer</text>
<rect x="500" y="100" width="120" height="110" rx="6" fill="#f3e8fd" stroke="#5b2a86" />
<text x="560" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Database</text>
<text x="560" y="157" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Relational or</text>
<text x="560" y="173" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">time-series</text>
<rect x="670" y="100" width="110" height="110" rx="6" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="725" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Consumers</text>
<text x="725" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MES · ERP · BI</text>
<text x="725" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Dashboards</text>
<line x1="170" y1="125" x2="248" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#dbarr)" />
<text x="205" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">OPC UA · MQTT</text>
<line x1="420" y1="95" x2="498" y2="135" stroke="#333333" stroke-width="1.5" marker-end="url(#dbarr)" />
<text x="470" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">ODBC · JDBC</text>
<line x1="170" y1="190" x2="498" y2="190" stroke="#333333" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#dbarr)" />
<text x="334" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Native controller DB client (select platforms)</text>
<line x1="620" y1="155" x2="668" y2="155" stroke="#333333" stroke-width="1.5" marker-end="url(#dbarr)" />
<text x="400" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Recipes and setpoints travel the same paths in reverse (database to PLC).</text>
<text x="400" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Control logic must never depend on database availability.</text>
</svg>

#### Pattern Comparison

| Pattern | Latency | Complexity | Outage Resilience | Typical Fit |
| --- | --- | --- | --- | --- |
| Native controller DB client | Low to moderate | Moderate (platform-specific) | Depends on in-PLC buffering | Low-rate transactional logging, recipes on supported controllers |
| SCADA/historian logging | Moderate | Low (configuration-based) | Often built-in store-and-forward | Trends, alarms, standard plant logging |
| Script/gateway (Python, Node-RED) | Moderate | Moderate | Implemented by the developer | Custom integration, protocol translation, flexible logic |
| IIoT broker pipeline | Low to moderate | Higher (more components) | Broker and consumer buffering | High-rate telemetry, multi-site, cloud analytics |
| Staging-table handshake | Moderate | Moderate | Good (tables persist state) | Exchanging orders and results with MES/ERP |

#### Choosing a Pattern

```mermaid
flowchart TD
    A["Need to move data between PLC and database"] --> B{"Native supported DB client on this platform?"}
    B -- Yes --> C{"DB calls isolated from the real-time task?"}
    C -- Yes --> D["Use native function blocks in a low-priority task"]
    C -- No --> E["Move DB access to a gateway"]
    B -- No --> F{"Primary requirement?"}
    F -- "Low rate, transactional" --> G["Gateway with request/acknowledge handshake"]
    F -- "High rate, time series" --> H["Edge gateway to MQTT broker to time-series DB"]
    F -- "Existing SCADA or historian" --> I["Use SCADA/historian logging, replicate to DB if needed"]
```

#### Native Controller Database Options

| Platform | Typical Approach | Notes |
| --- | --- | --- |
| Beckhoff TwinCAT 3 | TwinCAT Database Server (TF6420): PLC library sends commands via ADS to a database service | Separately licensed; supported database list is version-dependent [Unverified] |
| Omron NJ/NX | "DB Connection" CPU units with SQL-oriented function blocks | Applies to specific CPU models; verify model support [Unverified] |
| CODESYS-based controllers | Libraries or add-ons (for example SQLite) on some runtimes, or an external gateway | Availability depends on runtime and device manufacturer [Unverified] |
| Rockwell Logix | Usually through SCADA/historian software or middleware rather than controller-resident SQL | Verify current product options [Unverified] |
| Siemens S7-1200/1500 | Usually through OPC UA, SCADA logging, edge devices, or controller variants that run custom code | Verify current product options [Unverified] |
| Linux-based controllers and edge IPCs (for example PLCnext, Revolution Pi) | Standard database client libraries or containers beside the real-time runtime | Isolate from real-time tasks |

**Key Points**

- Wrap any vendor-specific database function block behind a uniform interface (`Execute`, `Busy`, `Done`, `Error`). This is the adapter pattern, and it lets the logging logic stay the same if the database or platform changes.
- If a platform lacks a native client, a gateway is the portable option, because the PLC only needs to expose tags over a standard protocol.

---

### Database Technologies and Connection Methods

| Database Type | Examples | Strengths | Default Port |
| --- | --- | --- | --- |
| Relational | SQL Server, PostgreSQL, MySQL/MariaDB, Oracle | Transactions, joins, referential integrity, MES/ERP integration | 1433 / 5432 / 3306 / 1521 |
| Embedded relational | SQLite | No server, simple local buffer | N/A (file) |
| Time-series | InfluxDB, TimescaleDB (PostgreSQL extension) | High ingest, time-range queries, downsampling, retention | 8086 / 5432 |
| Document/NoSQL | MongoDB | Flexible schemas for semi-structured data | 27017 |
| Industrial historian | Vendor historians | Compression, interpolation, tight SCADA integration | Vendor-specific |

#### Connection Mechanisms

| Mechanism | Used By | Notes |
| --- | --- | --- |
| ODBC | SCADA, Windows-based gateways, `pyodbc` | Requires the driver on the host; a DSN or a DSN-less connection string |
| JDBC | Java-based SCADA/middleware | Driver JAR and URL |
| Native client library | `psycopg`, `libpq`, vendor SDKs | Usually the best performance and feature support |
| HTTP/REST | InfluxDB write APIs, web services | Easy through firewalls; use TLS and tokens |
| ADS/vendor bridge | Beckhoff TF6420 | A service on the IPC performs the actual database connection |

**Example: Connection Strings**

```text
# ODBC (SQL Server)
DRIVER={ODBC Driver 18 for SQL Server};SERVER=db.plant.local,1433;DATABASE=mes;UID=plc_writer;PWD=<from-secrets-store>;Encrypt=yes;TrustServerCertificate=no

# PostgreSQL (libpq key/value format)
host=db.plant.local port=5432 dbname=mes user=plc_writer sslmode=verify-full

# JDBC (PostgreSQL)
jdbc:postgresql://db.plant.local:5432/mes?sslmode=verify-full
```

#### Data Type Mapping

| IEC 61131-3 Type | Typical SQL Type | Caution |
| --- | --- | --- |
| BOOL | BOOLEAN / BIT | Some databases lack a native boolean; use `BIT` or `SMALLINT` |
| INT / UINT | SMALLINT / INTEGER | `UINT` (0 to 65,535) exceeds `SMALLINT`'s signed range, so use `INTEGER` |
| DINT / UDINT | INTEGER / BIGINT | `UDINT` exceeds a signed 32-bit integer, so use `BIGINT` |
| LINT | BIGINT | Unsigned 64-bit (`ULINT`) has no direct signed equivalent |
| REAL | REAL | Single precision (about 7 significant digits) |
| LREAL | DOUBLE PRECISION | Double precision |
| STRING(n) | VARCHAR(n) | Single-byte characters; check the character set |
| WSTRING(n) | NVARCHAR(n) / VARCHAR with UTF-8 | UTF-16 on the PLC side; verify encoding conversion |
| TIME | BIGINT (milliseconds) or INTERVAL | Store a numeric duration for portability |
| DATE_AND_TIME / DT / LDT | TIMESTAMP WITH TIME ZONE | Prefer UTC; see the time-handling subsection |
| BYTE/WORD arrays | BYTEA / VARBINARY | Byte order depends on the platform |

---

### Data Modeling

#### Narrow vs Wide Tables

| Model | Structure | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Narrow (tag/value) | `(ts, tag_id, value)` | Easy to add tags; uniform queries | More rows; pivoting needed for reports |
| Wide (per-record columns) | `(ts, temp, pressure, speed, ...)` | Compact for fixed signal sets; simple reports | Schema change when signals change |
| Event-oriented | `(ts, event_type, details)` | Natural for alarms, state changes, cycles | Requires event definitions |

Use a wide or event-oriented table for transactional production records (one row per part or cycle), and a narrow or time-series table for continuous trends.

#### Production Log Schema (PostgreSQL)

```sql
CREATE TABLE process_log (
    plc_id   SMALLINT    NOT NULL,
    seq      BIGINT      NOT NULL,       -- sequence number generated by the PLC
    ts       TIMESTAMPTZ NOT NULL,       -- PLC-side UTC timestamp
    batch_id VARCHAR(24),
    value1   REAL,
    value2   REAL,
    status   INTEGER     NOT NULL DEFAULT 0,
    PRIMARY KEY (plc_id, seq)            -- enables idempotent retries
);
CREATE INDEX ix_process_log_ts ON process_log (ts DESC);
```

#### Event and Alarm Schema

```sql
CREATE TABLE alarm_event (
    plc_id    SMALLINT    NOT NULL,
    seq       BIGINT      NOT NULL,
    ts        TIMESTAMPTZ NOT NULL,
    alarm_id  INTEGER     NOT NULL,
    state     SMALLINT    NOT NULL,      -- 1 = active, 0 = cleared, 2 = acknowledged
    value     REAL,
    PRIMARY KEY (plc_id, seq)
);
```

Log alarms on state transitions (edges) rather than by sampling, so short alarms are not missed and storage stays small.

#### Recipe Schema

```sql
CREATE TABLE recipe (
    recipe_id   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name        VARCHAR(40)  NOT NULL,
    version     INTEGER      NOT NULL,
    approved    BOOLEAN      NOT NULL DEFAULT FALSE,
    approved_by VARCHAR(40),
    created_at  TIMESTAMPTZ  NOT NULL DEFAULT now(),
    UNIQUE (name, version)
);

CREATE TABLE recipe_param (
    recipe_id   INTEGER          NOT NULL REFERENCES recipe(recipe_id),
    param_name  VARCHAR(40)      NOT NULL,
    param_value DOUBLE PRECISION NOT NULL,
    unit        VARCHAR(10),
    min_value   DOUBLE PRECISION,
    max_value   DOUBLE PRECISION,
    PRIMARY KEY (recipe_id, param_name)
);
```

Version recipes and never edit an approved version in place. Create a new version so every production record can reference exactly what ran.

#### Time-Series Table (TimescaleDB)

TimescaleDB requires unique constraints to include the time-partitioning column, so the key differs from the plain PostgreSQL table.

```sql
CREATE TABLE process_log_ts (
    plc_id  SMALLINT    NOT NULL,
    seq     BIGINT      NOT NULL,
    ts      TIMESTAMPTZ NOT NULL,
    value1  REAL,
    value2  REAL,
    PRIMARY KEY (plc_id, seq, ts)
);
SELECT create_hypertable('process_log_ts', 'ts');   -- call form varies by TimescaleDB version

SELECT time_bucket('1 minute', ts) AS bucket,
       avg(value1) AS avg_v1, min(value1) AS min_v1, max(value1) AS max_v1
FROM process_log_ts
WHERE ts > now() - interval '1 hour'
GROUP BY bucket
ORDER BY bucket;
```

**Key Points**

- Define a natural unique key generated by the PLC (such as `plc_id` plus a sequence number) so retries cannot create duplicates.
- Plan retention and partitioning from the start (for example, raw data 90 days, downsampled aggregates for years).

---

### Reliable Data Logging

#### Record Structure and Ring Buffer in the PLC

The PLC queues records in a ring buffer (a fixed-size array with read and write indexes). A record leaves the buffer only after the database side confirms it is stored.

```iecst
TYPE ST_LogRecord :
STRUCT
    Seq            : UDINT;        // monotonically increasing sequence number
    TimestampUtcMs : ULINT;        // Unix epoch milliseconds (UTC)
    BatchId        : STRING(24);
    Value1         : REAL;
    Value2         : REAL;
    Status         : WORD;
END_STRUCT
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_LogBuffer
VAR_INPUT
    Push     : BOOL;            // rising edge: enqueue Rec
    Rec      : ST_LogRecord;
    Pop      : BOOL;            // rising edge: remove oldest record (after confirmed storage)
END_VAR
VAR_OUTPUT
    Head     : ST_LogRecord;    // oldest unconfirmed record
    HasData  : BOOL;
    Count    : UINT;
    Overflow : BOOL;            // sticky: the oldest record was overwritten
END_VAR
VAR
    Buf      : ARRAY[0..999] OF ST_LogRecord;
    WrIdx    : UINT := 0;
    RdIdx    : UINT := 0;
    rtPush   : R_TRIG;
    rtPop    : R_TRIG;
END_VAR

rtPush(CLK := Push);
rtPop(CLK := Pop);

IF rtPush.Q THEN
    Buf[WrIdx] := Rec;
    WrIdx := (WrIdx + 1) MOD 1000;
    IF Count < 1000 THEN
        Count := Count + 1;
    ELSE
        RdIdx := (RdIdx + 1) MOD 1000;   // buffer full: drop the oldest record
        Overflow := TRUE;
    END_IF;
END_IF;

IF rtPop.Q AND Count > 0 THEN
    RdIdx := (RdIdx + 1) MOD 1000;
    Count := Count - 1;
END_IF;

HasData := Count > 0;
Head := Buf[RdIdx];
```

Producer side, with a retentive sequence counter:

```iecst
PROGRAM PRG_Logging
VAR RETAIN
    NextSeq  : UDINT;           // retentive so the sequence survives power cycles
END_VAR
VAR
    Buffer   : FB_LogBuffer;
    rtCycle  : R_TRIG;
    Rec      : ST_LogRecord;
    Pop      : BOOL;
END_VAR

rtCycle(CLK := CycleComplete);
IF rtCycle.Q THEN
    NextSeq := NextSeq + 1;
    Rec.Seq            := NextSeq;
    Rec.TimestampUtcMs := GetUtcMs();        // platform-specific helper returning UTC epoch ms
    Rec.BatchId        := Batch.Id;
    Rec.Value1         := Meas.Temperature;
    Rec.Value2         := Meas.Pressure;
    Rec.Status         := StatusWord;
END_IF;

// Variant A (gateway pull): the gateway writes AckSeq after the database commit
Pop := Buffer.HasData AND (LogIF.AckSeq = Buffer.Head.Seq);

Buffer(Push := rtCycle.Q, Rec := Rec, Pop := Pop);
LogIF.HasData := Buffer.HasData;
LogIF.Head    := Buffer.Head;
```

#### Request/Acknowledge Flow

```mermaid
sequenceDiagram
    participant PLC as PLC (ring buffer)
    participant GW as Gateway
    participant DB as Database
    PLC->>PLC: Enqueue record (Seq = n)
    GW->>PLC: Read HasData and head record
    PLC-->>GW: Seq n and values
    GW->>DB: INSERT ... ON CONFLICT DO NOTHING
    alt Commit OK
        DB-->>GW: Committed
        GW->>PLC: Write AckSeq = n
        PLC->>PLC: Pop head record
    else Failure or timeout
        DB--xGW: Error
        GW->>GW: Back off, then retry the same Seq n
    end
```

Acknowledging by sequence number (`AckSeq = Head.Seq`) is more robust than a single boolean. A stale or repeated acknowledgement cannot remove the wrong record, and a gateway restart can safely re-send the head record.

#### Gateway Pull Implementation (Python)

```python
import asyncio
import logging
import os
from datetime import datetime, timezone

import psycopg
from asyncua import Client, ua

log = logging.getLogger("db-gateway")
logging.basicConfig(level=logging.INFO)

OPC_URL = os.environ.get("OPC_URL", "opc.tcp://192.168.0.10:4840")
DSN = os.environ["PLC_DB_DSN"]      # for example "host=db.plant.local dbname=mes user=plc_writer sslmode=verify-full"
PLC_ID = 1

INSERT_SQL = """
INSERT INTO process_log (plc_id, seq, ts, value1, value2, status)
VALUES (%s, %s, %s, %s, %s, %s)
ON CONFLICT (plc_id, seq) DO NOTHING
"""

def nid(*path):
    # Siemens-style symbolic NodeId; adjust the namespace and format to your OPC UA server
    return "ns=3;s=" + ".".join(f'"{p}"' for p in path)

async def pump_once(client, conn):
    has_data = await client.get_node(nid("LogIF", "HasData")).read_value()
    if not has_data:
        return False

    fields = ("Seq", "TimestampUtcMs", "Value1", "Value2", "Status")
    nodes = [client.get_node(nid("LogIF", "Head", f)) for f in fields]
    seq, ts_ms, v1, v2, status = await client.read_values(nodes)

    ts = datetime.fromtimestamp(ts_ms / 1000.0, tz=timezone.utc)
    with conn.cursor() as cur:
        cur.execute(INSERT_SQL, (PLC_ID, seq, ts, v1, v2, status))
    conn.commit()                                  # commit BEFORE acknowledging

    await client.get_node(nid("LogIF", "AckSeq")).write_value(
        ua.DataValue(ua.Variant(seq, ua.VariantType.UInt32)))
    return True

async def main():
    backoff = 1.0
    while True:
        try:
            async with Client(url=OPC_URL) as client:
                with psycopg.connect(DSN, connect_timeout=5) as conn:
                    backoff = 1.0
                    while True:
                        if not await pump_once(client, conn):
                            await asyncio.sleep(0.2)
        except Exception as exc:
            log.warning("Gateway error: %s (retry in %.0fs)", exc, backoff)
            await asyncio.sleep(backoff)
            backoff = min(backoff * 2, 60.0)

if __name__ == "__main__":
    asyncio.run(main())
```

The record is stable while the gateway reads it, because the PLC only advances the head after the gateway writes `AckSeq`. This avoids reading values from two different scans.

**Output**

```text
INFO:db-gateway:... (no output while healthy)
WARNING:db-gateway:Gateway error: connection refused (retry in 1s)
WARNING:db-gateway:Gateway error: connection refused (retry in 2s)
```

(The first line stands for normal operation. Exact message text depends on library versions.)

**Key Points**

- Commit to the database first, then acknowledge. If the gateway crashes between the two steps, the retry re-sends the same record, and `ON CONFLICT DO NOTHING` discards the duplicate. This gives at-least-once delivery combined with an idempotent write, which in effect gives exactly-once storage.
- For throughput, read several records per cycle, insert them with `executemany` in one transaction, and acknowledge the highest sequence number (cumulative acknowledgement). The PLC then removes all records up to that number.
- `psycopg.connect` is a blocking call inside an asyncio loop. For higher rates, use `psycopg.AsyncConnection` or run database calls in an executor.

#### Native Database Sender (State Machine)

When a controller offers a native database function block, wrap it in an adapter with `Execute`, `Done`, and `Error` signals, and drive it from a state machine with timeout and backoff.

```iecst
FUNCTION_BLOCK FB_DbSender
VAR_INPUT
    Enable   : BOOL;
    HasData  : BOOL;       // the ring buffer holds a record
    Done     : BOOL;       // adapter: insert committed
    Error    : BOOL;       // adapter: insert failed
END_VAR
VAR_OUTPUT
    Execute  : BOOL;       // command to the adapter
    Pop      : BOOL;       // one-scan pulse: remove the head record from the buffer
    ErrCount : UDINT;
END_VAR
VAR
    State      : INT := 0;
    tWait      : TON;
    tBackoff   : TON;
    RetryDelay : TIME := T#2S;
END_VAR

tWait(IN := (State = 10), PT := T#5S);
tBackoff(IN := (State = 30), PT := RetryDelay);
Pop := FALSE;

CASE State OF
    0:  // idle
        IF Enable AND HasData THEN
            Execute := TRUE;
            State := 10;
        END_IF;

    10: // waiting for the database operation
        IF Done THEN
            Execute := FALSE;
            Pop := TRUE;
            RetryDelay := T#2S;
            State := 20;
        ELSIF Error OR tWait.Q THEN
            Execute := FALSE;
            ErrCount := ErrCount + 1;
            State := 30;
        END_IF;

    20: // wait for the adapter to clear Done before starting a new request
        IF NOT Done THEN
            State := 0;
        END_IF;

    30: // exponential backoff before retry
        IF tBackoff.Q THEN
            RetryDelay := MIN(RetryDelay * 2, T#60S);
            State := 0;
        END_IF;
END_CASE;
```

The timeout case (`tWait.Q`) leaves the outcome unknown, because the record may or may not have been stored. The retry is safe only because the database enforces a unique key on `(plc_id, seq)`.

#### Atomic Reads of Grouped Data

Values read through separate requests may come from different scans (a "torn" read). Use one of these approaches:

- Read the whole structure (UDT/array) in a single request.
- Use the handshake above so the data is frozen until acknowledged.
- Use a sequence-before/after check: read a counter, read the data, read the counter again, and accept the data only if both counter values match.

#### Sequence Number Hazards

| Hazard | Effect | Mitigation |
| --- | --- | --- |
| Counter resets after power loss | New records reuse old `seq` values and `ON CONFLICT DO NOTHING` silently discards them | Store the counter retentively, or include a `boot_id` (restart counter or UUID) in the key |
| 32-bit rollover | Keys repeat after $2^{32}$ records | Use 64-bit counters where supported, or add an epoch column |

At 10 records per second, a 32-bit counter lasts about 13.6 years. At 1,000 records per second it lasts about 49.7 days.

---

### Store-and-Forward at the Gateway

PLC memory is usually limited, so a gateway adds a second, larger buffer on disk. The gateway accepts data from the PLC (subscription, MQTT, or pull), persists it locally, and forwards it to the central database when reachable.

```python
import logging
import sqlite3
from datetime import datetime, timezone

import psycopg

log = logging.getLogger("outbox")
outbox = sqlite3.connect("outbox.db", isolation_level=None)   # autocommit
outbox.execute("""
CREATE TABLE IF NOT EXISTS outbox (
    id     INTEGER PRIMARY KEY AUTOINCREMENT,
    plc_id INTEGER NOT NULL,
    seq    INTEGER NOT NULL,
    ts     REAL    NOT NULL,      -- Unix epoch seconds (UTC)
    v1     REAL,
    v2     REAL
)""")

def enqueue(plc_id, seq, ts, v1, v2):
    outbox.execute("INSERT INTO outbox (plc_id, seq, ts, v1, v2) VALUES (?,?,?,?,?)",
                   (plc_id, seq, ts, v1, v2))

def forward(dsn, batch=500):
    rows = outbox.execute(
        "SELECT id, plc_id, seq, ts, v1, v2 FROM outbox ORDER BY id LIMIT ?",
        (batch,)).fetchall()
    if not rows:
        return 0
    payload = [(r[1], r[2], datetime.fromtimestamp(r[3], tz=timezone.utc), r[4], r[5])
               for r in rows]
    try:
        with psycopg.connect(dsn, connect_timeout=5) as conn, conn.cursor() as cur:
            cur.executemany(
                "INSERT INTO process_log (plc_id, seq, ts, value1, value2) "
                "VALUES (%s, %s, %s, %s, %s) ON CONFLICT (plc_id, seq) DO NOTHING",
                payload)
    except psycopg.Error as exc:
        log.warning("Forward failed, will retry: %s", exc)
        return 0
    outbox.execute("DELETE FROM outbox WHERE id <= ?", (rows[-1][0],))   # delete after commit
    return len(rows)
```

Deleting after commit means a crash between the two steps causes a resend. The unique key makes that harmless.

```mermaid
flowchart TD
    A["Record arrives from PLC"] --> B["Append to local outbox (SQLite)"]
    B --> C{"Database reachable?"}
    C -- No --> D["Keep records, wait with backoff"]
    D --> C
    C -- Yes --> E["Send batch in one transaction"]
    E --> F{"Commit OK?"}
    F -- No --> D
    F -- Yes --> G["Delete forwarded rows from outbox"]
    G --> H{"More rows queued?"}
    H -- Yes --> E
    H -- No --> I["Idle until new records arrive"]
```

---

### Sizing and Data Reduction

#### Storage Estimate

$$S = N_{tags} \cdot f_s \cdot B_{row} \cdot t$$

where $N_{tags}$ is the number of logged signals, $f_s$ the sampling rate (Hz), $B_{row}$ the stored bytes per sample, and $t$ the duration in seconds.

**Example**

200 tags at 1 Hz with 40 bytes per row:

$$S = 200 \cdot 1 \cdot 40 = 8000 \text{ B/s} \approx 691.2 \text{ MB/day} \approx 252 \text{ GB/year}$$

Indexes, row headers, and replication increase actual usage. Compression in time-series engines can reduce it substantially. Real figures depend on the database and configuration.

#### Deadband (Exception) Logging

Log a value only when it changes meaningfully, plus a periodic heartbeat sample:

$$|x_k - x_{last}| \ge \delta \quad \lor \quad (t_k - t_{last}) \ge T_{max}$$

where $\delta$ is the deadband and $T_{max}$ is the maximum interval between records. The periodic sample distinguishes "no change" from "no data".

```iecst
IF ABS(Value - LastLogged) >= Deadband OR (NowMs - LastLogMs) >= MaxIntervalMs THEN
    // enqueue a record
    LastLogged := Value;
    LastLogMs  := NowMs;
END_IF;
```

#### Buffer Sizing

To bridge an outage of duration $T_{out}$ at a record rate $r$ (records per second), the buffer must hold at least:

$$N_{buf} \ge r \cdot T_{out}$$

**Example**

At $r = 10$ records/s and $T_{out} = 3600$ s: $N_{buf} \ge 36{,}000$ records. At roughly 50 bytes per record that is about 1.8 MB, which may exceed PLC data memory. In that case, buffer on the gateway disk instead.

---

### Recipe and Master Data Download

Moving data from the database into the PLC needs more protection than logging, because a bad value can affect the process.

```mermaid
sequenceDiagram
    participant OP as Operator / MES
    participant GW as Gateway
    participant DB as Database
    participant PLC as PLC
    OP->>GW: Select recipe R, version V
    GW->>DB: SELECT approved parameters
    DB-->>GW: Parameters, limits, version
    GW->>PLC: Write staging area, then RecipeReady = TRUE
    PLC->>PLC: Validate ranges, machine state, version
    alt Valid
        PLC-->>GW: RecipeAck = TRUE (staged copy becomes active)
    else Invalid
        PLC-->>GW: RecipeReject = TRUE
    end
    GW->>DB: Record outcome (audit)
    GW->>PLC: RecipeReady = FALSE
```

PLC-side validation:

```iecst
TYPE ST_Recipe :
STRUCT
    RecipeId   : UDINT;
    Version    : UINT;
    TargetTemp : REAL;
    HoldTimeS  : UDINT;
    Speed      : REAL;
END_STRUCT
END_TYPE
```

```iecst
Valid := (Staged.TargetTemp >= TEMP_MIN) AND (Staged.TargetTemp <= TEMP_MAX)
     AND (Staged.Speed      >= SPD_MIN)  AND (Staged.Speed      <= SPD_MAX)
     AND (Staged.HoldTimeS  >= 1)        AND (Staged.HoldTimeS  <= 86400)
     AND NOT MachineRunning;

IF RecipeReady AND NOT RecipeAck AND NOT RecipeReject THEN
    IF Valid THEN
        Active    := Staged;       // activate only after validation
        RecipeAck := TRUE;
    ELSE
        RecipeReject := TRUE;
    END_IF;
END_IF;

IF NOT RecipeReady THEN
    RecipeAck    := FALSE;
    RecipeReject := FALSE;
END_IF;
```

**Key Points**

- Always write to a staging area and activate only after PLC-side validation. Never let a database or gateway write directly into active process parameters.
- Hard limits belong in the PLC, even if the database also stores limits. The PLC is the last line of defense.
- Comparisons involving NaN evaluate FALSE in most implementations, so the range check above rejects NaN. Verify this for your platform.
- Keep a last-known-good recipe in the PLC so production can continue if the database is unreachable.
- Log the recipe ID and version that actually ran with each batch, for traceability.

---

### Stored Procedures and Parameterized Access

A stored procedure lets the database account have only `EXECUTE` permission, with validation and duplicate handling in one place.

```sql
-- SQL Server (T-SQL)
CREATE PROCEDURE dbo.usp_LogCycle
    @PlcId  SMALLINT,
    @Seq    BIGINT,
    @TsUtc  DATETIME2(3),
    @Result REAL,
    @Status INT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.cycle_log WHERE plc_id = @PlcId AND seq = @Seq)
        INSERT INTO dbo.cycle_log (plc_id, seq, ts_utc, result, status)
        VALUES (@PlcId, @Seq, @TsUtc, @Result, @Status);
END;
```

Keep a unique constraint on `(plc_id, seq)` as well, since the existence check alone does not prevent a race between concurrent callers.

Calling it from a gateway with `pyodbc`:

```python
import pyodbc

conn = pyodbc.connect(
    "DRIVER={ODBC Driver 18 for SQL Server};SERVER=db.plant.local,1433;"
    "DATABASE=mes;UID=plc_writer;PWD=" + os.environ["DB_PWD"] + ";Encrypt=yes",
    timeout=5)
cur = conn.cursor()
cur.execute("{CALL dbo.usp_LogCycle (?, ?, ?, ?, ?)}", (1, 1042, ts_utc, 7.31, 0))
conn.commit()
```

#### SQL Injection from the PLC Side

Building SQL text by concatenating operator-entered strings (for example, a batch ID typed on an HMI) is dangerous:

```iecst
// UNSAFE: operator text becomes part of the SQL statement
sSql := CONCAT(CONCAT('INSERT INTO batch_log (batch_id) VALUES (''', HmiBatchId), ''')');
```

An input such as `x'); DROP TABLE batch_log; --` can alter the statement. Safer approaches:

- Use parameter binding or stored-procedure parameters, where the platform's database function blocks support them.
- Otherwise, validate strings against an allow-list (for example, alphanumeric characters only, with a maximum length) before using them anywhere in a statement.
- Give the PLC's database account only the permissions it needs, so a successful injection has limited impact.

---

### Time Handling

| Topic | Recommendation |
| --- | --- |
| Storage format | Store UTC (`TIMESTAMPTZ` or `DATETIME2` in UTC). Convert to local time only for display |
| Source of timestamp | Prefer a PLC-side timestamp at the moment of the event. A database-side `now()` records arrival time, which may be far later after an outage |
| Clock synchronization | Synchronize PLC, gateway, and database clocks (NTP or PTP). Unsynchronized clocks cause misordered events |
| Daylight saving | Local-time timestamps repeat or skip an hour. UTC avoids this |
| Resolution | Match the resolution to the need (seconds for production records, milliseconds for events) |
| Ordering | Use the sequence number for ordering within a PLC, not only the timestamp |

**Example: Both Timestamps**

Keep the PLC timestamp (`ts`) for event time and add a database column such as `received_at TIMESTAMPTZ DEFAULT now()` for arrival time. The difference reveals buffering delays and clock problems.

---

### Production KPIs (OEE)

Overall Equipment Effectiveness combines availability, performance, and quality:

$$OEE = A \times P \times Q$$



$$A = \frac{T_{run}}{T_{planned}}, \qquad P = \frac{t_{ideal} \cdot N_{total}}{T_{run}}, \qquad Q = \frac{N_{good}}{N_{total}}$$

where $T_{run}$ is actual run time, $T_{planned}$ planned production time, $t_{ideal}$ the ideal cycle time, $N_{total}$ the total count, and $N_{good}$ the good count.

The PLC maintains counters (run seconds, total count, good count) and logs a shift summary. The database computes the KPI.

**Example**

```sql
CREATE TABLE shift_summary (
    shift_id       INTEGER PRIMARY KEY,
    planned_s      INTEGER NOT NULL,
    run_s          INTEGER NOT NULL,
    ideal_cycle_s  INTEGER NOT NULL,
    total_count    INTEGER NOT NULL,
    good_count     INTEGER NOT NULL
);
INSERT INTO shift_summary VALUES (1, 28800, 25200, 30, 780, 750);

SELECT shift_id,
       ROUND(run_s::numeric / planned_s, 3)                            AS availability,
       ROUND((ideal_cycle_s * total_count) / run_s::numeric, 3)        AS performance,
       ROUND(good_count::numeric / total_count, 3)                     AS quality,
       ROUND((run_s::numeric / planned_s)
           * ((ideal_cycle_s * total_count) / run_s::numeric)
           * (good_count::numeric / total_count), 3)                   AS oee
FROM shift_summary;
```

**Output**

```text
 shift_id | availability | performance | quality |  oee
----------+--------------+-------------+---------+-------
        1 |        0.875 |       0.929 |   0.962 | 0.781
```

---

### Security

| Concern | Recommended Practice |
| --- | --- |
| Network segmentation | Keep PLCs on the OT network. Place gateways in a controlled zone or DMZ. Never expose PLC or database ports to the internet |
| Direct PLC-to-database links | Avoid direct connections from the control network into enterprise databases. Use a gateway or DMZ database as the boundary |
| Authentication | Use dedicated service accounts per function (writer, recipe reader). Never use admin accounts |
| Least privilege | Grant only `INSERT` on log tables or `EXECUTE` on specific procedures. Test conflict handling, since some engines may require extra privileges for it [Unverified] |
| Encryption in transit | Use TLS for database, MQTT, and OPC UA connections. Many PLC-resident drivers lack TLS, which is a reason to prefer a gateway |
| Credential storage | Credentials stored inside a PLC project can be extracted by anyone with project access. Prefer gateway-side secrets (environment variables or a secrets manager) |
| Firewalls | Allow only the specific source, destination, and port for each flow |
| Auditing | Log writes into the PLC (recipes, setpoints) and administrative database changes |
| Standards | IEC 62443 provides a framework for industrial cybersecurity zones and conduits |

Least-privilege example (PostgreSQL):

```sql
CREATE ROLE plc_writer LOGIN PASSWORD '<set-via-secrets-manager>';
GRANT INSERT ON process_log TO plc_writer;

CREATE ROLE recipe_reader LOGIN PASSWORD '<set-via-secrets-manager>';
GRANT SELECT ON recipe, recipe_param TO recipe_reader;
```

---

### Performance and Real-Time Isolation

- **Isolate database tasks.** Run database function blocks in a low-priority or background task, never in the fastest cyclic task. Monitor scan-time statistics when enabling logging.
- **Never block.** Use asynchronous (`Execute`/`Done`) calls with timeouts. A blocking call inside the control scan can trip the watchdog.
- **Batch writes.** One transaction with many rows is far cheaper than a commit per row.
- **Reuse connections.** Opening a connection per record is slow. Keep a connection open and reconnect on failure.
- **Index deliberately.** Index the columns used in queries (usually the time column and key), and avoid over-indexing write-heavy tables.
- **Keep transactions short.** Long transactions hold locks and delay other writers.
- **Manage retention.** Partition, downsample, or archive old data so tables and indexes stay manageable.
- **Limit query load on the PLC path.** Run reports against a replica or an analytics copy, not the table the PLC writes to.

---

### Best Practices

1. **Decouple control from logging.** The control program runs identically whether the database is up or down.
2. **Buffer at two levels.** Use a ring buffer in the PLC and a persistent outbox on the gateway.
3. **Make writes idempotent.** Use PLC-generated sequence numbers and unique keys.
4. **Commit, then acknowledge.** Never release a record from a buffer before storage is confirmed.
5. **Use UTC and PLC-side timestamps.** Keep arrival time as a separate column.
6. **Stage and validate inbound data.** Recipes and setpoints pass range, state, and version checks in the PLC.
7. **Use parameterized access.** Prefer stored procedures or bound parameters over concatenated SQL.
8. **Apply least privilege and segmentation.** Dedicated accounts, TLS, and firewall allow-lists.
9. **Detect and report data loss.** Expose overflow flags, error counters, and last-successful-write age as tags and monitor them.
10. **Document the data contract.** For each field, record the type, unit, scaling, byte order, time source, and key definition.
11. **Test failure modes.** Disconnect the network, stop the database, and restart the PLC and gateway while logging, then verify no gaps or duplicates.

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Duplicate rows after an outage | Retries without a unique key | Add a unique constraint on `(plc_id, seq)` and use conflict-ignoring inserts |
| New data silently missing after PLC restart | Sequence counter reset and conflict handling discarded rows | Make the counter retentive or add a `boot_id` to the key |
| Gaps in history | Ring buffer overflow or gateway down longer than buffer capacity | Check the overflow flag, enlarge buffers, add a gateway outbox |
| PLC scan time spikes when logging | Database calls in the fast cyclic task or blocking calls | Move to a low-priority task or a gateway; add timeouts |
| Timestamps shifted by hours | Local time stored as UTC (or the reverse), or time zone mismatch | Store UTC with a time-zone-aware type; check PLC clock settings |
| Strings garbled or truncated | `STRING` vs `WSTRING` encoding, or length mismatch | Align encoding and column length; test with non-ASCII characters |
| Login or connection failures | Credentials, TLS certificate, DNS, or blocked port | Test from the gateway host with a client tool; verify firewall rules and ports |
| Connections drop after idle periods | Firewall/NAT idle timeouts | Use keepalive and reconnect logic |
| Slow inserts | Commit per row, missing batching, excessive indexes | Batch in one transaction; review indexes |
| Lock waits or timeouts | Long transactions, reports on the write table | Shorten transactions; query a replica |
| Hypertable creation fails (TimescaleDB) | Unique key lacks the time column | Include the time column in the primary key |
| Torn or inconsistent values | Grouped values read in separate requests | Read the structure in one request or use handshake/sequence checks |

---

### Practice Exercises

1. Implement `FB_LogBuffer` for your platform and write a test program that pushes 1,200 records into a 1,000-slot buffer. Verify that `Overflow` is set and that the oldest 200 records were dropped.
2. Build the Python gateway pull loop against a simulated OPC UA server and a local PostgreSQL instance. Stop the database mid-run and confirm that no records are lost or duplicated after it restarts.
3. Add a `boot_id` column to `process_log` and modify the key and insert statement so that a PLC counter reset cannot discard new data.
4. Design a recipe download with staging, PLC-side range validation, acknowledgement, and an audit record in the database. Test it with an out-of-range value and a NaN value.
5. Compute the storage per year for 500 tags at 0.5 Hz with 48 bytes per row, then apply a deadband and estimate the reduction for a signal that changes 10% of the time.
6. Create a least-privilege database role that can only insert into a log table, and verify that it cannot read or delete from it.

**Conclusion**

Connecting a controller to a database extends a PLC with durable history, traceability, and integration with MES and ERP systems, but it adds a non-deterministic dependency that the control program must tolerate. The reliable approach combines a bounded buffer in the PLC, an idempotent write keyed by a PLC-generated sequence number, commit-before-acknowledge handshaking, a persistent gateway outbox, UTC timestamps from the PLC, and validated staging for any data flowing back into the controller. Security (segmentation, least privilege, parameterized access) and isolation from the real-time task complete the design. Verify platform-specific function blocks, drivers, and limits against your controller and database documentation.

**Related Topics**

- OPC UA information modeling and subscriptions for data collection
- MQTT and Sparkplug B for IIoT telemetry pipelines
- Time-series database design, compression, and retention policies
- Industrial historians and SCADA data logging configuration
- MES/ERP integration patterns (ISA-95 levels, staging tables)
- Edge computing and containerized gateways
- Dashboards and visualization (for example Grafana) on PLC data
- Data quality, validation, and reconciliation in production logging
- IEC 62443 cybersecurity for OT-to-IT data flows
- Audit trails and electronic records for regulated industries
## Relational and NoSQL Databases


### Overview

A database is an organized collection of data managed by a Database Management System (DBMS) that provides storage, querying, concurrency control, durability, and access control. In Cyber-Physical Systems (CPS) and Industry 4.0, databases hold device registries, asset hierarchies, production orders, maintenance records, alarms, and high-rate sensor telemetry. No single database model fits all of these workloads, so plants typically combine several.

- **Relational databases (RDBMS)** store data in tables with a fixed schema, query it with SQL, and provide strong transactional guarantees (ACID). They suit structured, interrelated data such as work orders, inventory, and asset master data.
- **NoSQL databases** is an umbrella term for systems that relax one or more relational constraints (fixed schema, joins, strict consistency) to gain flexibility, horizontal scale, or specialized access patterns. Main families are key-value, document, wide-column, time-series, and graph stores.

**Key Points**

- The choice is driven by data shape, access patterns, consistency needs, write rate, and operational constraints, not by fashion.
- Many modern systems blur the categories: PostgreSQL stores JSON documents, and several NoSQL systems offer SQL-like query languages and transactions.
- Performance, feature, and default-behavior claims below are general and vary by product, version, configuration, and hardware. Examples use SQL as implemented in SQLite and PostgreSQL, and Python 3.10 or later.

### Databases in the CPS Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Data Stores Across CPS Tiers (svg_diagram)</text>
<rect x="30" y="50" width="220" height="110" fill="#fff4e6" stroke="#e8590c" rx="6" />
<text x="140" y="76" text-anchor="middle" font-weight="bold">Device / Edge</text>
<text x="140" y="102" text-anchor="middle">Embedded SQLite</text>
<text x="140" y="122" text-anchor="middle">Key-value stores, ring buffers</text>
<text x="140" y="142" text-anchor="middle">Local store-and-forward queue</text>
<rect x="270" y="50" width="220" height="110" fill="#e6fcf5" stroke="#0ca678" rx="6" />
<text x="380" y="76" text-anchor="middle" font-weight="bold">Plant / Site</text>
<text x="380" y="102" text-anchor="middle">Time-series historian</text>
<text x="380" y="122" text-anchor="middle">Relational MES / CMMS</text>
<text x="380" y="142" text-anchor="middle">Document store for configs</text>
<rect x="510" y="50" width="220" height="110" fill="#e8f0fe" stroke="#3b5bdb" rx="6" />
<text x="620" y="76" text-anchor="middle" font-weight="bold">Enterprise / Cloud</text>
<text x="620" y="102" text-anchor="middle">Data warehouse, data lake</text>
<text x="620" y="122" text-anchor="middle">Graph (asset relationships)</text>
<text x="620" y="142" text-anchor="middle">Wide-column at scale</text>
<line x1="250" y1="105" x2="270" y2="105" stroke="#333" stroke-width="2" />
<line x1="490" y1="105" x2="510" y2="105" stroke="#333" stroke-width="2" />
<rect x="30" y="200" width="700" height="100" fill="#f8f9fa" stroke="#495057" rx="6" />
<text x="380" y="228" text-anchor="middle" font-weight="bold">Selection criteria</text>
<text x="380" y="253" text-anchor="middle">Data shape | Read/write ratio | Consistency | Retention | Scale-out need</text>
<text x="380" y="273" text-anchor="middle">Data volume and retention grow toward the cloud; latency sensitivity grows toward the field</text>
</svg>

### Part I: Relational Databases

#### The Relational Model

Data is organized into **relations** (tables) of **tuples** (rows) over named **attributes** (columns). Each attribute has a type and domain. Key concepts:

| Concept | Meaning |
| --- | --- |
| Primary key | Attribute(s) uniquely identifying a row |
| Foreign key | Attribute referencing another table's key, enforcing referential integrity |
| Candidate key | Any minimal set of attributes that could serve as a primary key |
| Constraint | Rule enforced by the DBMS (`NOT NULL`, `UNIQUE`, `CHECK`, `FOREIGN KEY`) |
| Index | Auxiliary structure accelerating lookups at the cost of write overhead and space |

Relational algebra underlies SQL. Core operators are selection $\sigma$, projection $\pi$, join $\bowtie$, union, and difference. For example, "names of devices in line 1" is:

$$\pi_{\text{name}}\big(\sigma_{\text{line}=1}(\text{Device})\big)$$

#### Schema Design for a Plant

```mermaid
erDiagram
    SITE ||--o{ LINE : contains
    LINE ||--o{ DEVICE : contains
    DEVICE ||--o{ SENSOR : has
    SENSOR ||--o{ READING : produces
    DEVICE ||--o{ MAINTENANCE_LOG : has
    SITE {
        int site_id PK
        text name
    }
    LINE {
        int line_id PK
        int site_id FK
        text name
    }
    DEVICE {
        int device_id PK
        int line_id FK
        text model
        text status
    }
    SENSOR {
        int sensor_id PK
        int device_id FK
        text kind
        text unit
    }
    READING {
        int sensor_id FK
        int ts_ms
        real value
    }
```

#### SQL: Data Definition

```sql
CREATE TABLE line (
    line_id  INTEGER PRIMARY KEY,
    name     TEXT NOT NULL UNIQUE
);

CREATE TABLE device (
    device_id INTEGER PRIMARY KEY,
    line_id   INTEGER NOT NULL REFERENCES line(line_id),
    model     TEXT NOT NULL,
    status    TEXT NOT NULL CHECK (status IN ('ok', 'degraded', 'fault'))
);

CREATE TABLE sensor (
    sensor_id INTEGER PRIMARY KEY,
    device_id INTEGER NOT NULL REFERENCES device(device_id),
    kind      TEXT NOT NULL,
    unit      TEXT NOT NULL
);

CREATE TABLE reading (
    sensor_id INTEGER NOT NULL REFERENCES sensor(sensor_id),
    ts_ms     INTEGER NOT NULL,
    value     REAL NOT NULL,
    PRIMARY KEY (sensor_id, ts_ms)
);

CREATE INDEX idx_reading_ts ON reading (ts_ms);
```

SQLite enforces foreign keys only when `PRAGMA foreign_keys = ON;` is set for the connection.

#### SQL: Data Manipulation and Queries

```sql
INSERT INTO line (line_id, name) VALUES (1, 'Line 1'), (2, 'Line 2');
INSERT INTO device VALUES (10, 1, 'Pump-X', 'ok'), (11, 1, 'Motor-M', 'degraded'), (12, 2, 'Pump-X', 'ok');
INSERT INTO sensor VALUES (100, 10, 'temperature', 'C'), (101, 11, 'temperature', 'C'), (102, 12, 'temperature', 'C');
INSERT INTO reading VALUES (100, 1000, 24.5), (100, 2000, 25.1), (101, 1000, 81.0), (101, 2000, 84.2), (102, 1000, 23.9);

-- Join and filter
SELECT l.name AS line, d.model, s.kind, r.value
FROM reading r
JOIN sensor s ON s.sensor_id = r.sensor_id
JOIN device d ON d.device_id = s.device_id
JOIN line   l ON l.line_id   = d.line_id
WHERE r.ts_ms = 2000 AND r.value > 25;

-- Aggregation
SELECT d.device_id, d.model,
       COUNT(*)      AS n,
       AVG(r.value)  AS avg_value,
       MAX(r.value)  AS max_value
FROM reading r
JOIN sensor s ON s.sensor_id = r.sensor_id
JOIN device d ON d.device_id = s.device_id
GROUP BY d.device_id, d.model
HAVING MAX(r.value) > 25
ORDER BY max_value DESC;
```

**Output** (second query)

```text
device_id | model   | n | avg_value | max_value
11        | Motor-M | 2 | 82.6      | 84.2
```

Join types: `INNER JOIN` keeps matching rows only, `LEFT JOIN` keeps all left rows (unmatched right columns become `NULL`), and `FULL OUTER JOIN` keeps both (not available in every engine or version, including some SQLite versions).

**`NULL` semantics.** `NULL` means unknown, and comparisons with it yield unknown rather than true or false. Use `IS NULL`, not `= NULL`. Aggregates like `AVG` ignore `NULL` values.

#### Window Functions and CTEs

Window functions compute values across related rows without collapsing them, which suits time-series questions.

```sql
WITH recent AS (
    SELECT sensor_id, ts_ms, value,
           LAG(value) OVER (PARTITION BY sensor_id ORDER BY ts_ms) AS prev_value
    FROM reading
)
SELECT sensor_id, ts_ms, value, value - prev_value AS delta
FROM recent
WHERE prev_value IS NOT NULL;
```

Support for window functions and CTEs depends on engine version (SQLite 3.25 or later, most current server RDBMSs).

#### Normalization

Normalization removes redundancy and update anomalies.

| Normal form | Requirement |
| --- | --- |
| 1NF | Atomic values, no repeating groups |
| 2NF | 1NF, and no non-key attribute depends on part of a composite key |
| 3NF | 2NF, and no non-key attribute depends on another non-key attribute |
| BCNF | Every determinant is a candidate key |

A functional dependency $X \rightarrow Y$ means each value of $X$ determines exactly one value of $Y$. In the plant schema, `device_id → model` holds, so `model` belongs in `device`, not repeated in every reading row.

**Denormalization** deliberately duplicates data to avoid joins in read-heavy paths, at the cost of extra write logic and possible inconsistency. Analytical schemas often use star schemas (one fact table surrounded by dimension tables).

#### Transactions and ACID

A transaction groups operations into one logical unit.

| Property | Meaning |
| --- | --- |
| Atomicity | All operations commit, or none do |
| Consistency | Transactions move the database between states that satisfy constraints |
| Isolation | Concurrent transactions do not observe each other's partial work (to a configured degree) |
| Durability | Committed data survives crashes |

```sql
BEGIN;
UPDATE device SET status = 'fault' WHERE device_id = 11;
INSERT INTO maintenance_log (device_id, note) VALUES (11, 'overtemp');
COMMIT;      -- or ROLLBACK; on error
```

Durability is typically implemented with a **write-ahead log (WAL)**: changes are appended to a sequential log and flushed before the data pages are modified, so recovery can replay committed work. Durability settings (for example `fsync` behavior) trade throughput for safety, and disabling them risks data loss on power failure, which matters for plant equipment that loses power abruptly.

**Isolation levels** (SQL standard):

| Level | Prevents | May still allow |
| --- | --- | --- |
| Read Uncommitted | Nothing reliably | Dirty reads |
| Read Committed | Dirty reads | Non-repeatable reads, phantoms |
| Repeatable Read | Dirty and non-repeatable reads | Phantoms (varies by engine) |
| Serializable | All of the above | Lower concurrency |

Actual anomalies permitted at each level differ across engines (for example, snapshot-based Repeatable Read in PostgreSQL behaves differently from lock-based implementations). Consult the documentation of the specific product.

Concurrency control is implemented with locking, multi-version concurrency control (MVCC), or both. MVCC lets readers proceed without blocking writers by reading a consistent snapshot.

#### Indexes and Query Performance

An index trades write cost and storage for faster reads. The most common structure is the **B-tree** (or B+ tree), which supports equality and range queries in $O(\log n)$ page accesses.

| Index type | Best for |
| --- | --- |
| B-tree | Equality, ranges, ordering |
| Hash | Equality only (availability varies) |
| Composite | Queries filtering on a column prefix |
| Partial / filtered | A subset of rows (for example `WHERE status = 'fault'`) |
| Covering | Queries answered entirely from the index |
| BRIN (block range) | Very large, naturally ordered data such as timestamps (PostgreSQL) |

A composite index on `(sensor_id, ts_ms)` supports "readings for sensor X in a time window" but not efficiently "readings in a time window for all sensors," because the leading column is the sensor. Column order matters.

Inspect plans instead of guessing:

```sql
EXPLAIN QUERY PLAN                        -- SQLite
SELECT * FROM reading WHERE sensor_id = 100 AND ts_ms BETWEEN 1000 AND 2000;
-- PostgreSQL: EXPLAIN (ANALYZE, BUFFERS) SELECT ...
```

Common performance defects include missing indexes, functions applied to indexed columns (`WHERE date(ts) = ...` defeats the index), `SELECT *` over wide tables, N+1 query loops in application code, and outdated planner statistics (`ANALYZE` refreshes them).

#### Using a Relational Database from Python and C

Python's standard library includes SQLite. Use parameterized queries to prevent SQL injection.

```python
import sqlite3

con = sqlite3.connect(":memory:")
con.execute("PRAGMA foreign_keys = ON")
con.executescript("""
CREATE TABLE sensor (sensor_id INTEGER PRIMARY KEY, kind TEXT NOT NULL);
CREATE TABLE reading (
    sensor_id INTEGER NOT NULL REFERENCES sensor(sensor_id),
    ts_ms INTEGER NOT NULL,
    value REAL NOT NULL,
    PRIMARY KEY (sensor_id, ts_ms)
);
""")
con.execute("INSERT INTO sensor VALUES (?, ?)", (100, "temperature"))

rows = [(100, 1000, 24.5), (100, 2000, 25.1), (100, 3000, 26.0)]
with con:                                    # one transaction; commits or rolls back
    con.executemany("INSERT INTO reading VALUES (?, ?, ?)", rows)

cur = con.execute(
    "SELECT AVG(value), MAX(value) FROM reading WHERE sensor_id = ? AND ts_ms >= ?",
    (100, 2000),
)
print(cur.fetchone())
```

**Output**

```text
(25.55, 26.0)
```

Never build SQL by string formatting with untrusted values:

```python
# Vulnerable: attacker-controlled name can rewrite the query
con.execute(f"SELECT * FROM sensor WHERE kind = '{user_input}'")

# Safe: the driver sends the value separately from the statement
con.execute("SELECT * FROM sensor WHERE kind = ?", (user_input,))
```

Identifiers (table and column names) cannot be parameterized, so validate them against an allow-list.

```c
#include <sqlite3.h>
#include <stdio.h>

int main(void) {
    sqlite3 *db;
    if (sqlite3_open(":memory:", &db) != SQLITE_OK) return 1;

    sqlite3_exec(db, "CREATE TABLE reading(ts_ms INTEGER, value REAL);", 0, 0, 0);

    sqlite3_stmt *ins;
    sqlite3_prepare_v2(db, "INSERT INTO reading VALUES (?, ?);", -1, &ins, 0);
    for (int i = 0; i < 3; ++i) {
        sqlite3_bind_int64(ins, 1, 1000 * (i + 1));
        sqlite3_bind_double(ins, 2, 24.5 + i);
        sqlite3_step(ins);
        sqlite3_reset(ins);
    }
    sqlite3_finalize(ins);

    sqlite3_stmt *q;
    sqlite3_prepare_v2(db, "SELECT AVG(value) FROM reading;", -1, &q, 0);
    if (sqlite3_step(q) == SQLITE_ROW) printf("%.2f\n", sqlite3_column_double(q, 0));
    sqlite3_finalize(q);
    sqlite3_close(db);
    return 0;
}
```

**Output**

```text
25.50
```

#### Embedded and Edge Use of SQLite

SQLite is a serverless, single-file, transactional database library widely used on gateways and devices. Useful settings for edge nodes:

```sql
PRAGMA journal_mode = WAL;        -- readers do not block the writer
PRAGMA synchronous = NORMAL;      -- durability/throughput trade-off; FULL is safest
PRAGMA busy_timeout = 5000;       -- wait up to 5 s on lock contention
```

SQLite allows one writer at a time, so it fits local buffering and configuration but not high-concurrency multi-writer servers. On flash media, batching inserts in transactions greatly reduces write amplification and wear compared to one commit per row.

#### Scaling Relational Systems

| Technique | Description | Trade-off |
| --- | --- | --- |
| Vertical scaling | Bigger machine | Cost ceiling, single point of failure |
| Read replicas | Copies serve reads | Replication lag, stale reads |
| Partitioning | Split a table by range, list, or hash | Query and maintenance complexity |
| Sharding | Distribute data across independent servers | Cross-shard joins and transactions are hard |
| Connection pooling | Reuse connections | Configuration and pool sizing |

Time-based partitioning is common for telemetry: each month gets its own partition, and old data is dropped by detaching or dropping the partition instead of running a huge `DELETE`.

### Part II: NoSQL Databases

#### Why NoSQL

NoSQL systems emerged to address needs that general relational systems handled awkwardly: very high write throughput, horizontal scale across commodity nodes, flexible or evolving schemas, and data models that map naturally to specific access patterns. They usually give up some relational features in return.

#### The CAP Theorem and Consistency Models

In a distributed data store, when a network **partition** occurs, the system must choose between **consistency** (every read sees the latest write) and **availability** (every request receives a response). This is the CAP theorem (Brewer, formalized by Gilbert and Lynch). Partitions cannot be ruled out in real networks, so the practical choice is between CP and AP behavior during a partition, and many systems make it tunable.

The PACELC extension observes that even without partitions there is a trade-off between latency and consistency.

| Model | Guarantee |
| --- | --- |
| Strong consistency | Reads reflect the latest committed write |
| Eventual consistency | Replicas converge if writes stop |
| Read-your-writes | A client sees its own updates |
| Causal consistency | Causally related operations are seen in order |

**BASE** (Basically Available, Soft state, Eventual consistency) is sometimes contrasted with ACID. It is a design philosophy, not a formal standard, and many NoSQL systems now offer transactions and tunable consistency.

Quorum-based replication with $N$ replicas, read quorum $R$, and write quorum $W$ gives strong consistency when:

$$R + W > N$$

For $N = 3$, choosing $W = 2$ and $R = 2$ ensures every read set overlaps every write set. Choosing $W = 1$ and $R = 1$ favors latency and availability but permits stale reads.

```mermaid
flowchart TB
    A[NoSQL families] --> B[Key-value]
    A --> C[Document]
    A --> D[Wide-column]
    A --> E[Time-series]
    A --> F[Graph]
    B --> B1[Session cache, latest device state]
    C --> C1[Device configs, event payloads]
    D --> D1[Massive write-heavy telemetry]
    E --> E1[Sensor history, downsampling]
    F --> F1[Asset topology, dependencies]
```

#### Key-Value Stores

The simplest model: `key → value`, with lookup by exact key. Operations are typically `GET`, `SET`, `DELETE`, sometimes with expiry (TTL). Values may be opaque blobs or structured types (lists, sets, hashes, sorted sets in stores such as Redis).

Typical CPS uses: latest value per tag ("last known state"), caches, rate limiting, and short-lived session or command state.

```python
# Illustrative in-process key-value store with TTL (real stores add persistence and networking)
import time

class KV:
    def __init__(self):
        self._d = {}

    def set(self, key, value, ttl=None):
        exp = time.monotonic() + ttl if ttl else None
        self._d[key] = (value, exp)

    def get(self, key, default=None):
        item = self._d.get(key)
        if item is None:
            return default
        value, exp = item
        if exp is not None and time.monotonic() >= exp:
            del self._d[key]
            return default
        return value

kv = KV()
kv.set("plant/line1/temp_A", 24.5, ttl=60)
print(kv.get("plant/line1/temp_A"), kv.get("missing", "n/a"))
```

**Output**

```text
24.5 n/a
```

Keys are usually hierarchical strings such as `plant:line1:temp_A`. Key design determines how data is distributed across nodes, so hot keys can become bottlenecks.

#### Document Stores

Documents (typically JSON or BSON) hold nested, self-describing records grouped into collections. Documents in a collection need not share the same fields. Stores such as MongoDB and CouchDB follow this model.

```json
{
  "_id": "device-11",
  "model": "Motor-M",
  "line": "Line 1",
  "status": "degraded",
  "sensors": [
    {"id": 101, "kind": "temperature", "unit": "C"},
    {"id": 103, "kind": "vibration", "unit": "mm/s"}
  ],
  "firmware": {"version": "2.3.1", "updated": "2026-07-12"}
}
```

The document embeds its sensors, so one read returns everything, and no join is needed. Design guidance:

- **Embed** data that is read together and has a bounded size and a one-to-few relationship.
- **Reference** (store the ID of another document) when data is shared, changes independently, or grows without bound (for example, do not embed millions of readings inside a device document).

A minimal document-style query illustrated in Python over plain data structures shows the flexibility:

```python
devices = [
    {"_id": "device-10", "status": "ok",       "sensors": [{"kind": "temperature"}]},
    {"_id": "device-11", "status": "degraded", "sensors": [{"kind": "temperature"}, {"kind": "vibration"}]},
    {"_id": "device-12", "status": "ok",       "sensors": [{"kind": "temperature"}], "notes": "new install"},
]

vib = [d["_id"] for d in devices
       if any(s["kind"] == "vibration" for s in d["sensors"])]
print(vib)
```

**Output**

```text
['device-11']
```

PostgreSQL's `jsonb` type and SQLite's JSON functions offer document-like storage inside relational engines, which is often sufficient for semi-structured attributes without adopting a separate system.

Schema flexibility does not remove the need for a schema. It moves enforcement into the application, which must handle old and new document versions. Many document databases support optional schema validation.

#### Wide-Column Stores

Systems such as Apache Cassandra and HBase organize data into rows identified by a **partition key**, with columns grouped into families and sorted by **clustering keys** within a partition. They are optimized for very high write rates and horizontal scale using log-structured storage.

A typical telemetry table designed around the query "recent readings for one sensor":

```text
PRIMARY KEY ((sensor_id, day), ts_ms)
--            partition key    clustering key
```

Including the `day` in the partition key bounds partition size, which prevents a single sensor's partition from growing without limit. Wide-column stores generally require modeling tables around queries, denormalizing data, and avoiding ad hoc joins. Query capabilities and consistency levels vary by product and version.

#### Log-Structured Merge Trees

Many write-optimized NoSQL and time-series engines use **LSM trees**: writes go to an in-memory table (memtable) and a commit log, memtables are flushed as immutable sorted files (SSTables), and background **compaction** merges files.

```mermaid
flowchart LR
    W[Write] --> L[Commit log / WAL]
    W --> M[Memtable in RAM]
    M -->|flush when full| S1[SSTable level 0]
    S1 -->|compaction| S2[SSTable level 1]
    S2 -->|compaction| S3[SSTable level 2]
    R[Read] --> M
    R --> S1
    R --> S2
    R --> S3
```

| Structure | Write path | Read path | Typical strength |
| --- | --- | --- | --- |
| B-tree | In-place page updates, random I/O | Few page reads | Read-heavy, balanced workloads |
| LSM tree | Sequential appends, batched | May check several files (Bloom filters help) | Write-heavy ingestion |

LSM trees trade **write amplification** (compaction rewrites data) and read complexity for fast sequential writes. Real behavior depends on the compaction strategy and workload, so benchmark on representative data [Inference].

#### Time-Series Databases

Time-series databases (TSDBs) such as InfluxDB, TimescaleDB, and Prometheus (for metrics) specialize in append-heavy data indexed by time. Common features:

- Time-based partitioning and fast range scans.
- Compression tailored to timestamps and slowly changing values (for example delta-of-delta encoding for timestamps).
- Retention policies that expire old data automatically.
- **Downsampling** and continuous aggregates: keep raw data for days, rolled-up averages for months.
- Tags or labels for series identity (`sensor=temp_A, line=1`).

A downsampling step, shown in plain Python, illustrates what a TSDB automates:

```python
from collections import defaultdict

raw = [(0, 24.0), (10, 24.4), (20, 24.8), (60, 26.0), (70, 26.4), (80, 26.8)]  # (seconds, value)
bucket = 60
agg = defaultdict(list)
for t, v in raw:
    agg[t // bucket * bucket].append(v)

for start in sorted(agg):
    vals = agg[start]
    print(start, round(sum(vals) / len(vals), 2), min(vals), max(vals))
```

**Output**

```text
0 24.4 24.0 24.8
60 26.4 26.0 26.8
```

**Cardinality** (the number of distinct series) is a frequent scaling problem. Putting unbounded values such as request IDs into tags can explode memory use in many TSDBs.

Industrial **historians** (for example OSIsoft/AVEVA PI and others) fill a similar role with vendor-specific features such as exception and compression deadbands: a new value is stored only if it differs from the last stored value by more than a threshold, reducing volume at the cost of fidelity.

#### Graph Databases

Graph databases (for example Neo4j) store **nodes** and **relationships** as first-class elements, with properties on both. They excel when the questions are about connections: dependency chains, root-cause propagation, network topology, and digital-twin asset models.

```mermaid
flowchart LR
    P1[Pump P1] -->|feeds| T1[Tank T1]
    T1 -->|feeds| H1[Heat exchanger H1]
    P1 -->|powered_by| M1[Motor M1]
    M1 -->|monitored_by| S1[Vibration sensor S1]
    H1 -->|monitored_by| S2[Temp sensor S2]
```

Query languages include Cypher and Gremlin. A Cypher-style query for "everything downstream of pump P1" might be written as:

```text
MATCH (p:Pump {id: 'P1'})-[:feeds*1..5]->(x)
RETURN x.id
```

The same idea in Python over an adjacency list:

```python
from collections import deque

feeds = {"P1": ["T1"], "T1": ["H1"], "H1": []}

def downstream(start):
    seen, q = set(), deque([start])
    while q:
        u = q.popleft()
        for v in feeds.get(u, []):
            if v not in seen:
                seen.add(v); q.append(v)
    return seen

print(sorted(downstream("P1")))
```

**Output**

```text
['H1', 'T1']
```

In a relational database, variable-depth traversal requires recursive CTEs, which are more verbose and can be slower on deep, highly connected data, though modern engines handle moderate cases well.

```sql
WITH RECURSIVE down(id) AS (
    SELECT to_id FROM feeds WHERE from_id = 'P1'
    UNION
    SELECT f.to_id FROM feeds f JOIN down d ON f.from_id = d.id
)
SELECT id FROM down;
```

### Comparing the Models

| Aspect | Relational | Key-value | Document | Wide-column | Time-series | Graph |
| --- | --- | --- | --- | --- | --- | --- |
| Schema | Fixed, enforced | None | Flexible | Table-defined, query-driven | Series-defined | Flexible |
| Query | Rich SQL, joins | By key | By fields, nested | By partition and clustering key | Time ranges, aggregates | Traversals |
| Transactions | Strong, multi-row | Usually single key | Single document (multi-document in some) | Limited | Limited | Often ACID in a single instance |
| Scaling | Vertical, replicas, sharding effort | Horizontal | Horizontal | Horizontal | Horizontal or vertical | Varies, harder to shard |
| Strength | Integrity, ad hoc queries | Speed, simplicity | Flexible records | Write-heavy scale | Telemetry | Relationships |
| Weakness | Rigid schema, scale-out cost | No rich queries | Cross-document integrity | Query rigidity | Narrow scope | Bulk analytics, scale-out |

### Choosing a Database: Decision Guide

| Requirement | Suggested choice |
| --- | --- |
| Structured business data with integrity rules (orders, assets, maintenance) | Relational |
| Local buffering and config on a gateway or device | Embedded SQLite or a small key-value store |
| Latest value per tag, caching | Key-value |
| Heterogeneous device configs and event payloads | Document (or relational with JSON columns) |
| Millions of sensor writes per second across many nodes | Wide-column or TSDB |
| Sensor history with retention, downsampling, dashboards | Time-series |
| Asset dependency and impact analysis | Graph |
| Historical analytics across the enterprise | Data warehouse or lakehouse |

```mermaid
flowchart TD
    A[New data requirement] --> B{Time-ordered telemetry at high rate?}
    B -->|Yes| C[Time-series DB / historian]
    B -->|No| D{Mostly relationship traversal?}
    D -->|Yes| E[Graph DB]
    D -->|No| F{Need multi-row transactions and joins?}
    F -->|Yes| G[Relational]
    F -->|No| H{Access by key only?}
    H -->|Yes| I[Key-value]
    H -->|No| J[Document or relational + JSON]
```

**Polyglot persistence** uses several stores, each for the workload it fits best. It adds operational cost (backups, monitoring, security, expertise), so start with the fewest systems that meet the requirements. A single PostgreSQL instance, optionally with a time-series extension, covers many mid-sized plant workloads [Inference], so a second system should be justified by measured needs.

### Data Ingestion Pipeline Pattern

A common edge architecture buffers data locally, then forwards it in batches, tolerating network outages.

```mermaid
flowchart LR
    S[Sensors / PLCs] --> G[Edge gateway]
    G --> B[(Local SQLite buffer)]
    B -->|batch upload when online| Q[Message broker]
    Q --> T[(Time-series DB)]
    Q --> R[(Relational DB)]
    T --> D[Dashboards / analytics]
    R --> D
```

A store-and-forward buffer in Python with SQLite:

```python
import sqlite3, time

db = sqlite3.connect("buffer.db")
db.execute("PRAGMA journal_mode=WAL")
db.execute("""CREATE TABLE IF NOT EXISTS outbox (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    ts_ms INTEGER NOT NULL,
    tag TEXT NOT NULL,
    value REAL NOT NULL,
    sent INTEGER NOT NULL DEFAULT 0
)""")

def enqueue(tag, value):
    with db:
        db.execute("INSERT INTO outbox (ts_ms, tag, value) VALUES (?, ?, ?)",
                   (int(time.time() * 1000), tag, value))

def flush(upload, batch=500):
    rows = db.execute(
        "SELECT id, ts_ms, tag, value FROM outbox WHERE sent = 0 ORDER BY id LIMIT ?",
        (batch,)).fetchall()
    if not rows:
        return 0
    if upload(rows):                          # must return True only after remote commit
        with db:
            db.executemany("UPDATE outbox SET sent = 1 WHERE id = ?", [(r[0],) for r in rows])
        return len(rows)
    return 0
```

Because a crash between a successful upload and the local update causes a resend, this design delivers **at-least-once**, so the receiving side should deduplicate, for example by making writes idempotent on `(tag, ts_ms)`.

### Data Modeling for Telemetry

Two common relational layouts:

| Layout | Structure | Pros | Cons |
| --- | --- | --- | --- |
| Narrow (long) | One row per `(sensor, time, value)` | Flexible, easy to add sensors | More rows, more index overhead |
| Wide | One row per timestamp, one column per sensor | Compact, convenient for analysis | Schema change per new sensor, many `NULL`s |

Narrow tables usually suit heterogeneous, evolving sensor sets. For volume, store timestamps as integers (epoch milliseconds) or native timestamp types in UTC, and record the unit and calibration version, since reinterpreting historical values later is otherwise ambiguous.

Never store time as local time strings without an offset. Daylight-saving transitions create duplicate and missing hours.

### Security and Governance

- **Least privilege:** separate database roles for ingestion (insert only), analytics (read only), and administration.
- **Parameterized queries** everywhere, and input validation for identifiers.
- **Encryption:** TLS in transit, and encryption at rest through the database, file system, or volume layer.
- **Secrets:** keep credentials out of source code and command lines. Use protected files or a secrets manager.
- **Network exposure:** do not expose database ports to untrusted networks. Several NoSQL products have historically been deployed with authentication disabled by default in some versions, so verify the configuration of the version in use [Unverified for specific versions].
- **Auditing and retention:** log administrative actions, and apply retention and deletion rules consistent with regulations and company policy.
- **Backups:** back up regularly, and rehearse restores. A backup that has never been restored is unverified.

### Backup, Recovery, and High Availability

| Concept | Meaning |
| --- | --- |
| Logical backup | Export as SQL or documents (`pg_dump`, `mongodump`). Portable, slower to restore. |
| Physical backup | Copy of data files plus WAL. Faster restore, tied to version and architecture. |
| Point-in-time recovery | Restore a base backup and replay logs to a chosen moment |
| RPO (recovery point objective) | Maximum tolerable data loss, in time |
| RTO (recovery time objective) | Maximum tolerable time to restore service |
| Replication | Copies updated continuously (synchronous: no acknowledged loss, higher latency; asynchronous: lower latency, possible loss on failover) |

Choose RPO and RTO from the process's tolerance, then select replication and backup mechanisms that meet them.

```bash
sqlite3 plant.db ".backup 'plant-backup.db'"      # online, consistent SQLite backup
pg_dump -Fc plantdb > plantdb.dump                # PostgreSQL logical backup
pg_restore -d plantdb_restored plantdb.dump
```

Copying a live SQLite file with `cp` while writes are in progress can produce a corrupt copy, so use the backup API or command.

### Testing and Operations

- Use realistic data volumes when benchmarking. Query plans and index effectiveness change with table size.
- Load-test write paths at peak rates plus a safety margin, and test behavior when the database is slow or unavailable.
- Version-control schema changes as **migrations**, applied in order and reviewed like code.
- Monitor connection counts, replication lag, disk growth, slow queries, lock waits, and cache hit ratios.
- Plan for schema evolution: add nullable columns or new fields first, migrate data, then tighten constraints.

```sql
-- Example forward-compatible migration steps
ALTER TABLE device ADD COLUMN firmware_version TEXT;         -- 1. add, nullable
UPDATE device SET firmware_version = 'unknown' WHERE firmware_version IS NULL;  -- 2. backfill
-- 3. later, once all writers set it: enforce NOT NULL (syntax varies by engine)
```

### Common Pitfalls

- **Choosing NoSQL for scale that is never needed.** A single well-indexed relational server handles a large volume of writes, and premature distribution adds complexity.
- **Treating "schemaless" as "no design."** Implicit schemas still exist and drift without governance.
- **Unbounded documents or partitions.** Embedding ever-growing arrays or using a low-cardinality partition key creates hot spots.
- **Missing or wrong indexes.** Either full scans or over-indexing that slows writes.
- **Storing timestamps in local time** or as ambiguous strings.
- **Ignoring consistency semantics.** Assuming reads see the latest write on an eventually consistent store leads to subtle bugs.
- **String-built SQL or query filters.** NoSQL injection is possible in document stores that accept operator objects from user input.
- **No retention policy.** Telemetry grows without bound until disks fill.
- **Untested backups and failover.**

### Best Practices Summary

- Start from access patterns and consistency requirements, then choose the model.
- Keep authoritative structured data in a relational store with constraints, and use specialized stores for telemetry, caching, or graph traversal where measurements justify them.
- Model relational data in 3NF, then denormalize selectively based on measured queries.
- In NoSQL stores, model around queries and bound the size of documents and partitions.
- Buffer at the edge with a local store-and-forward queue, and make uploads idempotent.
- Use UTC and integer or native timestamp types, and record units and calibration metadata.
- Use parameterized queries, least-privilege roles, encryption, and audited access.
- Define retention, downsampling, RPO, and RTO explicitly, and rehearse restores.
- Inspect query plans, benchmark with realistic data, and monitor in production.

**Conclusion**

Relational databases provide integrity, expressive querying, and mature transactional guarantees, which make them the default for structured plant and business data. NoSQL databases offer specialized models (key-value, document, wide-column, time-series, and graph) that match particular workloads such as high-rate telemetry, flexible device records, and relationship analysis, generally by trading away some relational guarantees. Effective CPS and Industry 4.0 data architectures pair the two according to measured needs, buffer reliably at the edge, and apply disciplined schema design, security, and recovery practices.

**Related Topics**

- Data warehouses, data lakes, and lakehouse architectures
- Industrial historians and time-series compression techniques
- Stream processing and message brokers (Kafka, MQTT) feeding databases
- Distributed consensus: Raft and Paxos
- Query optimization and execution plans
- Database replication, sharding, and multi-region designs
- Data modeling for digital twins and asset administration shells
- Change data capture and event sourcing
- Data governance, retention, and regulatory compliance
- ORMs and database access layers in Python and C
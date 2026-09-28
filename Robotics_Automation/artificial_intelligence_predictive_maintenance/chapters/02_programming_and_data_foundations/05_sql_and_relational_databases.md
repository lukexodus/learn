## SQL and Relational Databases


### Overview

SQL (Structured Query Language) is the standard language for querying and managing data in relational database management systems (RDBMS). For predictive maintenance systems, relational databases typically serve as the system of record for equipment metadata, maintenance history, and structured sensor summaries, providing the queryable backend from which training datasets are extracted, joined, and aggregated before feeding into machine learning pipelines.

### Relational Database Fundamentals

**Key Points**

- A **table** stores rows (records) of a fixed set of columns (fields), each with a defined data type.
- A **primary key** uniquely identifies each row in a table (e.g., `machine_id`, `reading_id`).
- A **foreign key** references a primary key in another table, enforcing referential integrity between related tables (e.g., a `sensor_readings` table referencing a `machines` table).
- **Normalization** organizes data to minimize redundancy, typically by splitting data into multiple related tables rather than repeating information.

**Example Schema**

```sql
CREATE TABLE machines (
    machine_id INTEGER PRIMARY KEY,
    machine_type VARCHAR(50),
    installation_date DATE,
    location VARCHAR(100)
);

CREATE TABLE sensor_readings (
    reading_id BIGINT PRIMARY KEY,
    machine_id INTEGER REFERENCES machines(machine_id),
    timestamp TIMESTAMP NOT NULL,
    temperature FLOAT,
    vibration_rms FLOAT,
    pressure FLOAT
);

CREATE TABLE maintenance_events (
    event_id INTEGER PRIMARY KEY,
    machine_id INTEGER REFERENCES machines(machine_id),
    event_time TIMESTAMP NOT NULL,
    event_type VARCHAR(50),
    description TEXT
);
```

Below is a Mermaid diagram (fenced per specification) illustrating the relational schema for a predictive maintenance database:

```mermaid
flowchart LR
    A[machines: machine_id PK, machine_type, installation_date] -->|1-to-many| B[sensor_readings: reading_id PK, machine_id FK, timestamp, temperature, vibration_rms]
    A -->|1-to-many| C[maintenance_events: event_id PK, machine_id FK, event_time, event_type]
```

### Basic Query Structure (SELECT, WHERE, ORDER BY)

```sql
-- Basic selection with filtering
SELECT machine_id, timestamp, vibration_rms
FROM sensor_readings
WHERE vibration_rms > 4.0
ORDER BY timestamp DESC
LIMIT 100;

-- Filtering on multiple conditions
SELECT *
FROM sensor_readings
WHERE temperature > 85 AND vibration_rms > 3.5
  AND timestamp BETWEEN '2026-09-01' AND '2026-09-26';

-- Pattern matching and set membership
SELECT * FROM machines
WHERE machine_type LIKE 'Pump%'
  AND location IN ('Plant A', 'Plant B');
```

### Aggregation and Grouping

```sql
-- Per-machine summary statistics
SELECT
    machine_id,
    AVG(vibration_rms) AS avg_vibration,
    MAX(vibration_rms) AS max_vibration,
    STDDEV(vibration_rms) AS std_vibration,
    COUNT(*) AS reading_count
FROM sensor_readings
GROUP BY machine_id
HAVING AVG(vibration_rms) > 3.0
ORDER BY avg_vibration DESC;

-- Time-bucketed aggregation (PostgreSQL syntax)
SELECT
    date_trunc('hour', timestamp) AS hour_bucket,
    machine_id,
    AVG(temperature) AS avg_temp
FROM sensor_readings
GROUP BY hour_bucket, machine_id
ORDER BY hour_bucket;
```

[Fact] The `HAVING` clause is documented as filtering groups after aggregation, distinct from `WHERE`, which filters individual rows before aggregation occurs — using `WHERE` to filter on an aggregate result (e.g., `WHERE AVG(vibration_rms) > 3.0`) raises a syntax error in standard SQL.

### Joins

Joins combine rows from multiple tables based on related columns — essential for reconstructing a complete predictive maintenance training dataset from normalized tables.

```sql
-- INNER JOIN: only rows with matches in both tables
SELECT sr.timestamp, sr.vibration_rms, m.machine_type
FROM sensor_readings sr
INNER JOIN machines m ON sr.machine_id = m.machine_id;

-- LEFT JOIN: all rows from sensor_readings, matched maintenance events where they exist
SELECT sr.timestamp, sr.vibration_rms, me.event_type
FROM sensor_readings sr
LEFT JOIN maintenance_events me
    ON sr.machine_id = me.machine_id
    AND sr.timestamp BETWEEN me.event_time - INTERVAL '1 hour' AND me.event_time + INTERVAL '1 hour';

-- Self-join example: comparing consecutive readings for the same machine
SELECT a.machine_id, a.timestamp, a.vibration_rms AS current_reading, b.vibration_rms AS previous_reading
FROM sensor_readings a
JOIN sensor_readings b
    ON a.machine_id = b.machine_id
    AND b.timestamp = a.timestamp - INTERVAL '1 minute';
```

Below is an SVG diagram illustrating INNER JOIN vs. LEFT JOIN semantics:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 220">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">INNER JOIN vs. LEFT JOIN (svg_diagram)</text>
<g transform="translate(30,40)">
<circle cx="60" cy="70" r="55" fill="#4a90d9" fill-opacity="0.3" stroke="#4a90d9" stroke-width="2" />
<circle cx="110" cy="70" r="55" fill="#e08a2f" fill-opacity="0.3" stroke="#e08a2f" stroke-width="2" />
<text x="35" y="150" font-family="sans-serif" font-size="10">sensor_readings</text>
<text x="105" y="150" font-family="sans-serif" font-size="10">maintenance_events</text>
<text x="70" y="75" font-family="sans-serif" font-size="10">INNER JOIN</text>
<text x="65" y="90" font-family="sans-serif" font-size="8">(overlap only)</text>
</g>
<g transform="translate(280,40)">
<circle cx="60" cy="70" r="55" fill="#27ae60" fill-opacity="0.4" stroke="#27ae60" stroke-width="2" />
<circle cx="110" cy="70" r="55" fill="#e08a2f" fill-opacity="0.15" stroke="#e08a2f" stroke-width="2" />
<text x="35" y="150" font-family="sans-serif" font-size="10">sensor_readings</text>
<text x="105" y="150" font-family="sans-serif" font-size="10">maintenance_events</text>
<text x="30" y="75" font-family="sans-serif" font-size="10">LEFT JOIN</text>
<text x="20" y="90" font-family="sans-serif" font-size="8">(all of left + matches)</text>
</g>
</svg>

### Window Functions

Window functions compute values across a set of rows related to the current row without collapsing them into a single aggregated row — particularly useful for time-series feature engineering directly in SQL.

```sql
-- Rolling average using a window frame
SELECT
    machine_id,
    timestamp,
    vibration_rms,
    AVG(vibration_rms) OVER (
        PARTITION BY machine_id
        ORDER BY timestamp
        ROWS BETWEEN 19 PRECEDING AND CURRENT ROW
    ) AS rolling_avg_20
FROM sensor_readings;

-- Rank readings by severity within each machine
SELECT
    machine_id,
    timestamp,
    vibration_rms,
    RANK() OVER (PARTITION BY machine_id ORDER BY vibration_rms DESC) AS severity_rank
FROM sensor_readings;

-- LAG/LEAD for computing rate of change
SELECT
    machine_id,
    timestamp,
    vibration_rms,
    vibration_rms - LAG(vibration_rms) OVER (PARTITION BY machine_id ORDER BY timestamp) AS vibration_delta
FROM sensor_readings;
```

[Fact] Window functions are documented in the SQL standard as operating over a defined "window" of rows relative to the current row (specified via `PARTITION BY` and `ORDER BY`) while still returning one output row per input row, distinguishing them from `GROUP BY` aggregation, which collapses multiple rows into one.

### Subqueries and Common Table Expressions (CTEs)

```sql
-- Subquery: machines with above-average vibration
SELECT machine_id FROM machines
WHERE machine_id IN (
    SELECT machine_id FROM sensor_readings
    GROUP BY machine_id
    HAVING AVG(vibration_rms) > (SELECT AVG(vibration_rms) FROM sensor_readings)
);

-- CTE: improves readability for multi-step queries
WITH hourly_stats AS (
    SELECT
        machine_id,
        date_trunc('hour', timestamp) AS hour_bucket,
        AVG(vibration_rms) AS avg_vib
    FROM sensor_readings
    GROUP BY machine_id, hour_bucket
),
flagged_hours AS (
    SELECT * FROM hourly_stats WHERE avg_vib > 3.5
)
SELECT machine_id, COUNT(*) AS flagged_hour_count
FROM flagged_hours
GROUP BY machine_id
ORDER BY flagged_hour_count DESC;
```

### Building a Training Dataset via SQL

A common predictive maintenance workflow extracts and labels a training set directly via SQL before exporting to Python:

```sql
WITH labeled_readings AS (
    SELECT
        sr.machine_id,
        sr.timestamp,
        sr.temperature,
        sr.vibration_rms,
        sr.pressure,
        CASE WHEN me.event_id IS NOT NULL THEN 1 ELSE 0 END AS fault_within_24h
    FROM sensor_readings sr
    LEFT JOIN maintenance_events me
        ON sr.machine_id = me.machine_id
        AND me.event_time BETWEEN sr.timestamp AND sr.timestamp + INTERVAL '24 hours'
        AND me.event_type = 'failure'
)
SELECT * FROM labeled_readings;
```

This query pattern constructs a supervised label (`fault_within_24h`) by checking whether a failure event occurred within a lookahead window of each sensor reading — a standard technique for framing predictive maintenance as a binary classification problem.

### Indexes and Query Performance

```sql
-- Index on frequently filtered/joined columns speeds up query execution
CREATE INDEX idx_sensor_machine_time ON sensor_readings (machine_id, timestamp);

-- Analyze query execution plan
EXPLAIN ANALYZE
SELECT * FROM sensor_readings WHERE machine_id = 42 ORDER BY timestamp DESC LIMIT 100;
```

[Inference] Adding an index on columns frequently used in `WHERE`, `JOIN`, or `ORDER BY` clauses is generally expected to improve query performance on large sensor tables by allowing the database to avoid a full table scan, though indexes also add overhead to write operations (`INSERT`/`UPDATE`) and consume additional storage, so the appropriate indexing strategy depends on the specific read/write workload pattern of the system.

### Transactions and ACID Properties

```sql
BEGIN;
INSERT INTO maintenance_events (event_id, machine_id, event_time, event_type)
VALUES (5001, 42, NOW(), 'scheduled_maintenance');
UPDATE machines SET last_serviced = NOW() WHERE machine_id = 42;
COMMIT;
```

[Fact] ACID (Atomicity, Consistency, Isolation, Durability) is a documented set of properties guaranteed by transactional relational databases, ensuring that a multi-statement transaction either fully completes or fully rolls back, which is relevant when logging a maintenance event must be kept consistent with updating the corresponding machine's service record.

### Time-Series and Specialized Database Considerations

[Unverified] Whether a general-purpose relational database (PostgreSQL, MySQL) or a specialized time-series database (e.g., TimescaleDB, InfluxDB) is more appropriate for high-frequency sensor ingestion depends on data volume, query patterns, and existing infrastructure, and is a system-design decision rather than a universally correct default. PostgreSQL with the TimescaleDB extension is a commonly cited option that adds automatic time-based partitioning ("hypertables") while retaining full standard SQL compatibility.

### Querying from Python

```python
import pandas as pd
import sqlalchemy

engine = sqlalchemy.create_engine("postgresql://user:pass@localhost:5432/pm_db")

query = """
    SELECT machine_id, timestamp, temperature, vibration_rms
    FROM sensor_readings
    WHERE timestamp >= NOW() - INTERVAL '30 days'
"""
df = pd.read_sql(query, engine)
```

### Common Pitfalls

- **N+1 query problem**: issuing a separate query per machine in a loop (e.g., from application code) instead of a single joined/aggregated query causes severe performance degradation compared to a properly joined bulk query.
- **Missing indexes on join/filter columns**: queries filtering or joining on unindexed columns in large sensor tables can require full table scans, causing substantial slowdowns as data volume grows.
- **Confusing `WHERE` and `HAVING`**: attempting to filter on an aggregate function using `WHERE` rather than `HAVING` produces a syntax error, since `WHERE` filters rows before aggregation occurs.
- **Timezone inconsistency**: storing some timestamps as timezone-naive and others as timezone-aware can silently misalign joins between sensor readings and maintenance events recorded in different systems or timezones.
- **SQL injection via string concatenation**: building queries by directly concatenating user or application input into SQL strings creates a security vulnerability; parameterized queries or ORM query builders should be used instead.
- **Not accounting for late-arriving data**: in streaming sensor pipelines, assuming all data for a given time window has arrived when a query runs can silently produce incomplete aggregates if some readings are delayed in transit.

**Related Topics**

- Pandas for Data Manipulation
- Data Cleaning and Preprocessing Techniques
- Time-Series Databases and Streaming Data Architectures
- Feature Engineering for Predictive Maintenance
- Data Pipeline Orchestration (Airflow, dbt)
- Database Design and Normalization Theory
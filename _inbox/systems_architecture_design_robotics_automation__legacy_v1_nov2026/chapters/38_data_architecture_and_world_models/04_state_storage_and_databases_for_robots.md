## State Storage and Databases for Robots


### Scope and Motivation

A robot is a stateful distributed system. Beyond the instantaneous sensor readings and actuator commands in its control loops, it must remember **where it is** (pose, maps), **what it is doing** (mission, task, behavior state), **how it is configured** (parameters, calibration, tool offsets, safety zones), **what it has seen** (semantic objects, embeddings), and **what happened** (logs, telemetry, incident records). Each class of state has different latency, durability, volume, and query needs, so no single storage engine serves them all.

This reference covers a layered storage architecture, engine selection, durability and power-loss behavior, real-time-safe persistence, world-model storage (maps, pose graphs, semantic objects, vector embeddings), and edge-to-cloud synchronization, with practical schemas and code.

Behavior of storage engines, filesystems, and flash devices varies by version, kernel, hardware, and configuration. Treat performance and durability statements as starting points to validate on target hardware.

---

### Robot State Taxonomy

| State class | Examples | Typical rate | Durability need | Typical store |
| --- | --- | --- | --- | --- |
| Control-loop state | Joint positions, filter states, PID integrators | 100 Hz to 10 kHz | None (rebuilt on restart) | Process memory, shared memory, ring buffers |
| Latest-value state | Current pose estimate, battery level, gripper status | 1 to 100 Hz | Usually none; sometimes last-known-good | In-memory store, middleware transient-local QoS |
| Session and mission state | Active mission, current step, task queue | Event-driven (0.01 to 10 Hz) | High: must resume after reboot | SQLite, LMDB |
| Configuration | Parameters, safety zones, network settings | Rare writes | High, versioned, validated | Files with atomic replace, SQLite |
| Calibration | Camera intrinsics, hand-eye transforms, encoder offsets | Rare writes | Very high, versioned, rollback-capable | Versioned files or database rows with checksums |
| World model | Occupancy maps, pose graphs, semantic objects, topological graphs | Bursty | High for maps, medium for beliefs | Tile stores, SQLite with spatial index, graph tables |
| Telemetry and metrics | Battery voltage, motor temperatures, CPU load | 0.1 to 10 Hz | Medium | Time-series DB |
| Raw sensor logs | LiDAR, camera, IMU, CAN frames | 10 Hz to 1 kHz, MB/s to GB/s | Medium, often event-triggered | MCAP, rosbag2 |
| Audit and safety records | Safety stops, operator overrides, firmware updates | Event-driven | Very high, tamper-evident | Append-only journal, signed log |
| Fleet state | Robot registry, assignments, desired configuration | Event-driven | High, replicated | PostgreSQL, key-value cluster |

---

### Requirements Analysis

Before choosing an engine, characterize each data stream along these axes:

1. **Latency budget**: how long a read or write may block its caller. A control thread running at period $T_s$ must never block on storage. Persistence is decoupled from the control path.
2. **Throughput**: sustained and peak write rates, including bursts such as map saves.
3. **Durability**: what may be lost on power failure (nothing, last second, last minute).
4. **Query pattern**: key lookup, range scan by time, spatial window, graph traversal, similarity search.
5. **Retention and footprint**: how long to keep data, and how large the local device is.
6. **Environment**: vibration, temperature, brownouts, battery-powered abrupt shutdowns, intermittent connectivity.
7. **Concurrency**: how many processes and threads read and write, and whether a single-writer model is acceptable.

#### Storage Budget

For streams $i = 1 \dots n$ with message rate $r_i$ (Hz), average message size $s_i$ (bytes), recording duration $T$ (s), and compression ratio $c$:

$$B_{stored} = \frac{T}{c}\sum_{i=1}^{n} r_i \, s_i$$

**Example (illustrative AMR sensor suite):**

- 3D LiDAR: 300,000 points/s at 16 B/point (x, y, z, intensity as float32) = 4.8 MB/s
- 4 cameras, JPEG-compressed, about 100 kB/frame at 15 Hz: $4 \times 15 \times 100\,\text{kB} = 6$ MB/s
- IMU: 200 Hz at 64 B = 12.8 kB/s
- Odometry: 50 Hz at 100 B = 5 kB/s

Total is about 10.8 MB/s, or about $10.8 \times 10^6 \times 3600 \approx 38.9$ GB per hour uncompressed. A 1 TB drive fills in roughly 26 hours of continuous logging. Raw uncompressed 1080p RGB video at 30 Hz is $1920 \times 1080 \times 3 \times 30 = 186.6$ MB/s (about 672 GB/hour), which is why cameras are almost always stored compressed.

The conclusion is that "log everything forever" is not viable on a mobile platform. Designs need triggered recording, ring-buffer ("flight recorder") capture, selective topics, downsampling, and an upload-and-evict policy.

---

### Reference Architecture: Tiered Storage

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 500" width="780" height="500" font-family="Arial, Helvetica, sans-serif">
<rect width="780" height="500" fill="#ffffff" />
<text x="20" y="28" font-size="16" font-weight="bold" fill="#111111">Robot State Storage Tiers (svg_diagram)</text>
<rect x="20" y="50" width="520" height="54" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="32" y="72" font-size="13" font-weight="bold" fill="#111111">Tier 0: Process memory, shared memory, lock-free rings</text>
<text x="32" y="92" font-size="11" fill="#111111">Control-loop state, latest sensor samples</text>
<text x="556" y="72" font-size="11" fill="#111111">Latency: ns to µs</text>
<text x="556" y="92" font-size="11" fill="#111111">Durability: volatile</text>
<line x1="280" y1="104" x2="280" y2="118" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="120" width="520" height="54" rx="6" fill="#d1fae5" stroke="#065f46" />
<text x="32" y="142" font-size="13" font-weight="bold" fill="#111111">Tier 1: In-memory state services</text>
<text x="32" y="162" font-size="11" fill="#111111">Blackboard, DDS transient-local QoS, Redis, ROS 2 parameters</text>
<text x="556" y="142" font-size="11" fill="#111111">Latency: µs to ms</text>
<text x="556" y="162" font-size="11" fill="#111111">Durability: volatile or snapshotted</text>
<line x1="280" y1="174" x2="280" y2="188" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="190" width="520" height="54" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="32" y="212" font-size="13" font-weight="bold" fill="#111111">Tier 2: Embedded durable databases</text>
<text x="32" y="232" font-size="11" fill="#111111">SQLite, LMDB, RocksDB: missions, config, calibration, maps</text>
<text x="556" y="212" font-size="11" fill="#111111">Latency: 0.1 to 50 ms</text>
<text x="556" y="232" font-size="11" fill="#111111">Durability: survives power loss</text>
<line x1="280" y1="244" x2="280" y2="258" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="260" width="520" height="54" rx="6" fill="#fde68a" stroke="#92400e" />
<text x="32" y="282" font-size="13" font-weight="bold" fill="#111111">Tier 3: Chunked log containers</text>
<text x="32" y="302" font-size="11" fill="#111111">MCAP / rosbag2 on local SSD, NVMe, or eMMC</text>
<text x="556" y="282" font-size="11" fill="#111111">Throughput: 10 to 500 MB/s</text>
<text x="556" y="302" font-size="11" fill="#111111">Durability: append-only, indexed</text>
<line x1="20" y1="322" x2="760" y2="322" stroke="#b91c1c" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="600" y="318" font-size="10" fill="#b91c1c">ON-ROBOT (above)</text>
<text x="600" y="336" font-size="10" fill="#b91c1c">OFF-ROBOT (below)</text>
<line x1="280" y1="314" x2="280" y2="348" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="350" width="520" height="54" rx="6" fill="#fed7aa" stroke="#9a3412" />
<text x="32" y="372" font-size="13" font-weight="bold" fill="#111111">Tier 4: Edge and fleet services</text>
<text x="32" y="392" font-size="11" fill="#111111">PostgreSQL / TimescaleDB, MQTT broker, object store</text>
<text x="556" y="372" font-size="11" fill="#111111">Latency: 10 ms to seconds</text>
<text x="556" y="392" font-size="11" fill="#111111">Durability: replicated</text>
<line x1="280" y1="404" x2="280" y2="418" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="420" width="520" height="54" rx="6" fill="#fecaca" stroke="#991b1b" />
<text x="32" y="442" font-size="13" font-weight="bold" fill="#111111">Tier 5: Cloud data lake and ML pipelines</text>
<text x="32" y="462" font-size="11" fill="#111111">Parquet, feature stores, simulation replay, analytics</text>
<text x="556" y="442" font-size="11" fill="#111111">Latency: seconds to hours</text>
<text x="556" y="462" font-size="11" fill="#111111">Durability: archival</text>
</svg>

**Design rules for the tiers:**

- Data flows **downward** (toward durability and distance from the robot) through asynchronous, bounded, loss-aware interfaces. Control code never waits on a lower tier.
- State needed after reboot is promoted to Tier 2 explicitly. Tier 0 and Tier 1 are rebuilt from Tier 2 plus sensors on startup.
- Tier 3 handles high-rate append-only streams. Tier 2 handles small, structured, queryable, transactional state.
- Tier 4 and above are optional at runtime. The robot must operate correctly when disconnected (offline-first).

#### Selection Flow

```mermaid
flowchart TD
    A["New robot data item"] --> B{"Needed inside the control loop deadline?"}
    B -- Yes --> C["Tier 0: shared memory or lock-free ring buffer"]
    B -- No --> D{"Must survive reboot or power loss?"}
    D -- No --> E["Tier 1: in-memory state or transient-local QoS"]
    D -- Yes --> F{"High-rate append-only stream?"}
    F -- Yes --> G["Tier 3: MCAP or rosbag2 chunked log"]
    F -- No --> H{"Relational, spatial, or graph queries?"}
    H -- Yes --> I["Tier 2: SQLite with R-tree, or edge PostgreSQL"]
    H -- No --> J{"Many small writes with latency tolerance?"}
    J -- Yes --> K["Tier 2: RocksDB LSM store"]
    J -- No --> L["Tier 2: LMDB key-value store"]
    C --> M{"Needed fleet-wide?"}
    E --> M
    G --> M
    I --> M
    K --> M
    L --> M
    M -- Yes --> N["Add outbox plus store-and-forward sync to Tier 4"]
    M -- No --> O["Keep local only"]
```

---

### Data Models and Engine Selection

| Data model | Best for | Candidate engines | Notes |
| --- | --- | --- | --- |
| Key-value | Latest state, config blobs, map tiles | LMDB, RocksDB, Redis | Simple, fast, no ad-hoc queries |
| Relational | Missions, tasks, inventory, calibration history, pose graphs | SQLite, PostgreSQL | Transactions, constraints, joins, migrations |
| Time-series | Telemetry, metrics, derived signals | TimescaleDB, InfluxDB, QuestDB, or SQLite with time-partitioned tables | Compression, downsampling, retention policies |
| Log container | Raw sensor streams | MCAP, rosbag2 | Chunked, indexed, compressible, schema-aware |
| Document | Semi-structured config, semantic descriptors | SQLite JSON1, PostgreSQL JSONB | Flexible but needs schema discipline |
| Graph | Topological maps, scene graphs, knowledge graphs | Property-graph databases, or adjacency tables in SQL | Use SQL adjacency tables unless traversals are deep and frequent |
| Spatial | Objects in a bounding box, nearest landmark | SQLite R*Tree, SpatiaLite, PostGIS | R-tree indexes accelerate window queries |
| Vector | Place recognition, semantic memory, retrieval for LLM-driven robots | FAISS, pgvector, sqlite-vec | Memory scales as $N \cdot d \cdot 4$ bytes for float32 |
| Blob and object | Maps, point-cloud tiles, images, firmware | Filesystem plus manifest, S3-compatible object store | Store metadata in a DB, payload as files |

---

### Embedded Durable Stores

#### SQLite

SQLite is a serverless, single-file, transactional SQL engine linked into the application. It is the default choice for structured on-robot state. Its main properties and caveats:

- **Write-Ahead Logging (WAL)** mode appends changes to a separate log before they are merged ("checkpointed") into the main database. Readers do not block the writer, and the writer does not block readers.
- Only **one writer** at a time. Concurrent writers serialize and may see `SQLITE_BUSY` unless a busy timeout is set.
- WAL requires all connections to be on the same host and does not work over network filesystems.
- Long-running read transactions can prevent checkpoints from completing, so the WAL file grows (checkpoint starvation).
- With `synchronous=NORMAL` in WAL mode, a power loss may lose the most recent committed transactions but does not corrupt the database. `synchronous=FULL` provides durability of each commit. Actual guarantees depend on the storage device honoring flush requests.

**Example: opening a robot state database**

```python
import sqlite3

def open_state_db(path: str) -> sqlite3.Connection:
    conn = sqlite3.connect(path, timeout=5.0, isolation_level=None)  # autocommit; explicit BEGIN when batching
    conn.execute("PRAGMA journal_mode=WAL;")
    conn.execute("PRAGMA synchronous=NORMAL;")       # use FULL for safety-critical records
    conn.execute("PRAGMA busy_timeout=5000;")
    conn.execute("PRAGMA foreign_keys=ON;")
    conn.execute("PRAGMA wal_autocheckpoint=1000;")  # pages
    conn.execute("PRAGMA journal_size_limit=67108864;")  # cap WAL file size after checkpoint (64 MiB)
    return conn
```

**Example: schema for configuration, missions, and snapshots**

```sql
PRAGMA user_version = 3;  -- schema version used by the migration framework

CREATE TABLE IF NOT EXISTS kv_state (
    key              TEXT PRIMARY KEY,
    value            BLOB NOT NULL,
    version          INTEGER NOT NULL DEFAULT 1,
    updated_mono_ns  INTEGER NOT NULL,
    updated_utc      TEXT NOT NULL
) WITHOUT ROWID;

CREATE TABLE IF NOT EXISTS mission (
    mission_id    TEXT PRIMARY KEY,
    state         TEXT NOT NULL CHECK (state IN
                  ('QUEUED','RUNNING','PAUSED','SUCCEEDED','FAILED','ABORTED')),
    current_step  INTEGER NOT NULL DEFAULT 0,
    payload_json  TEXT NOT NULL,
    created_utc   TEXT NOT NULL,
    updated_utc   TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS mission_event (
    seq         INTEGER PRIMARY KEY AUTOINCREMENT,
    mission_id  TEXT NOT NULL REFERENCES mission(mission_id),
    event_type  TEXT NOT NULL,
    data_json   TEXT,
    ts_utc      TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS mission_snapshot (
    mission_id  TEXT PRIMARY KEY REFERENCES mission(mission_id),
    last_seq    INTEGER NOT NULL,
    state_json  TEXT NOT NULL,
    ts_utc      TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_mission_event ON mission_event(mission_id, seq);
```

Store both a **monotonic timestamp** (immune to clock jumps) and a **wall-clock UTC timestamp** (for correlation across systems). Robots frequently boot without a valid wall clock until time synchronization completes.

#### LMDB

LMDB (Lightning Memory-Mapped Database) is a B+tree key-value store that memory-maps its data file and uses a copy-on-write design with Multi-Version Concurrency Control (MVCC). MVCC lets readers see a consistent snapshot without locks while a writer commits.

- No write-ahead log: copy-on-write pages mean a crash leaves the previous consistent root intact.
- Readers are lock-free and can access values **zero-copy** via the memory map.
- A single writer at a time. Long-lived read transactions pin old pages and make the file grow.
- The maximum database size (`map_size`) is fixed at open time. Exceeding it raises an error, so size it with headroom.
- Page faults on first access of a mapped page can cause latency spikes. Do not read from a cold memory map in a hard real-time thread.

**Example: tile-based occupancy map store**

```python
import lmdb
import struct

env = lmdb.open("/data/maps/site_a.lmdb", map_size=64 * 1024**3, max_dbs=1)

def tile_key(level: int, tx: int, ty: int) -> bytes:
    # big-endian so lexicographic order matches numeric order for non-negative values;
    # offset signed indices if negative tile coordinates are possible
    return struct.pack(">iii", level, tx, ty)

def put_tile(level: int, tx: int, ty: int, payload: bytes) -> None:
    with env.begin(write=True) as txn:
        txn.put(tile_key(level, tx, ty), payload)

def get_tile(level: int, tx: int, ty: int):
    with env.begin() as txn:
        buf = txn.get(tile_key(level, tx, ty))
        return bytes(buf) if buf is not None else None   # copy before the transaction ends
```

#### RocksDB (LSM-Tree)

RocksDB is a Log-Structured Merge-tree (LSM) key-value store: writes go to a write-ahead log and an in-memory table (memtable), which is flushed into immutable sorted files (SSTables) that are periodically merged by background **compaction**.

- Excellent sustained write throughput for many small writes.
- Compaction causes **write amplification** and can cause write stalls and latency jitter if tuning is poor.
- Offers column families, prefix iterators, compression, and TTL options.
- Higher operational complexity and memory footprint than SQLite or LMDB.

#### B-Tree Versus LSM

| Property | B-tree and copy-on-write B+tree (SQLite, LMDB) | LSM-tree (RocksDB) |
| --- | --- | --- |
| Read latency | Predictable, low | Variable (multiple levels, bloom filters help) |
| Write pattern | In-place or copy-on-write page updates | Sequential appends plus background compaction |
| Write amplification | Moderate | Grows with the size ratio and number of levels, and depends on the workload |
| Tail-latency risk | fsync stalls | Compaction stalls, fsync stalls |
| Best for on-robot use | Config, missions, maps, calibration | High-rate small key-value ingest |

Write amplification is defined as:

$$WA = \frac{\text{bytes physically written to the storage medium}}{\text{bytes written by the application}}$$

It matters for both latency and flash lifetime (see the endurance section).

---

### Durability, Consistency, and Power-Loss Safety

Mobile robots are shut down abruptly: e-stops, battery depletion, connector faults, brownouts. Storage design must assume power can disappear at any instruction.

**Mechanisms:**

1. **Atomic replace for files.** Write a temporary file, `fsync` it, rename it over the target, then `fsync` the parent directory.
2. **Transactions.** Group related updates (for example, mission state plus event row plus outbox row) in one transaction so they commit or roll back together.
3. **Write-ahead logging or copy-on-write.** Both keep a consistent state on disk through crashes.
4. **Checksums.** Verify configuration and calibration files on load. Fall back to last-known-good on mismatch.
5. **Read-only root filesystem.** Keep the OS image read-only (for example, with an overlay on tmpfs) and place mutable data on a separate, journaled data partition mounted with `noatime`.
6. **A/B slots for configuration and firmware.** Write the new version to the inactive slot, validate, switch, and keep the previous slot for rollback.
7. **Hold-up energy.** Supercapacitors or battery-backed rails give the system time for a final flush after power-fail detection. This is hardware-dependent.

**Example: atomic file write for calibration data**

```python
import os
import tempfile

def atomic_write(path: str, data: bytes) -> None:
    directory = os.path.dirname(path)
    fd, tmp = tempfile.mkstemp(dir=directory, prefix=".tmp-")
    try:
        with os.fdopen(fd, "wb") as f:
            f.write(data)
            f.flush()
            os.fsync(f.fileno())
        os.replace(tmp, path)                 # atomic on POSIX filesystems
        dir_fd = os.open(directory, os.O_DIRECTORY)
        try:
            os.fsync(dir_fd)                  # persist the rename itself
        finally:
            os.close(dir_fd)
    except BaseException:
        if os.path.exists(tmp):
            os.unlink(tmp)
        raise
```

**Storage media caveats** (behavior varies by device and firmware):

- Consumer SD cards and low-end eMMC may ignore flush commands or lose data during power loss. Industrial-grade media (SLC or pseudo-SLC mode, power-loss protection) are preferred.
- Filesystem choice (ext4 with `data=ordered`, F2FS, and others) affects crash behavior. Validate with power-cut testing on the target hardware.

---

### Persisting Mission and Behavior State

Missions must survive reboots without repeating unsafe actions or silently losing progress. A robust pattern is **event sourcing with periodic snapshots**: record each state-changing event durably, periodically save a compact snapshot, and on recovery load the latest snapshot and replay later events.

**Example: mission journal**

```python
import json
import sqlite3
from datetime import datetime, timezone

def utc_now() -> str:
    return datetime.now(timezone.utc).isoformat(timespec="milliseconds")

class MissionJournal:
    def __init__(self, conn: sqlite3.Connection):
        self.conn = conn

    def append(self, mission_id: str, event_type: str, data: dict) -> int:
        cur = self.conn.execute(
            "INSERT INTO mission_event(mission_id, event_type, data_json, ts_utc) "
            "VALUES (?,?,?,?)",
            (mission_id, event_type, json.dumps(data), utc_now()),
        )
        return cur.lastrowid

    def save_snapshot(self, mission_id: str, last_seq: int, state: dict) -> None:
        self.conn.execute("BEGIN IMMEDIATE")
        try:
            self.conn.execute(
                "INSERT INTO mission_snapshot(mission_id, last_seq, state_json, ts_utc) "
                "VALUES (?,?,?,?) "
                "ON CONFLICT(mission_id) DO UPDATE SET "
                "last_seq=excluded.last_seq, state_json=excluded.state_json, "
                "ts_utc=excluded.ts_utc",
                (mission_id, last_seq, json.dumps(state), utc_now()),
            )
            # optional compaction: events covered by the snapshot are no longer needed
            self.conn.execute(
                "DELETE FROM mission_event WHERE mission_id=? AND seq<=?",
                (mission_id, last_seq),
            )
            self.conn.execute("COMMIT")
        except Exception:
            self.conn.execute("ROLLBACK")
            raise

    def recover(self, mission_id: str, apply_event, initial_state: dict) -> dict:
        row = self.conn.execute(
            "SELECT last_seq, state_json FROM mission_snapshot WHERE mission_id=?",
            (mission_id,),
        ).fetchone()
        last_seq, state = (row[0], json.loads(row[1])) if row else (0, initial_state)
        rows = self.conn.execute(
            "SELECT seq, event_type, data_json FROM mission_event "
            "WHERE mission_id=? AND seq>? ORDER BY seq",
            (mission_id, last_seq),
        )
        for _seq, event_type, data_json in rows:
            state = apply_event(state, event_type, json.loads(data_json))
        return state
```

**Recovery principles:**

- **Reconcile with reality.** The journal records what the robot *intended* and *believed*. After a reboot, the physical world may differ (a gripper may have opened, a pallet may have moved). Re-read sensors and reconcile before resuming.
- **Make steps idempotent** or record a "started" and "completed" event pair so that an interrupted step can be detected and handled (retry, compensate, or escalate to an operator).
- **Never auto-resume motion** that could be hazardous without a safety-checked restart sequence.

---

### Time-Series Telemetry

Telemetry is high-volume, append-mostly, and queried by time range and by robot or metric identifier.

**Design guidance:**

- Use a **narrow schema** (timestamp, robot, metric, value) for flexibility, or a **wide schema** (one column per metric) for compression and scan efficiency when the metric set is fixed.
- Time-series engines use time partitioning plus columnar or delta-based compression to reduce storage. Compression ratios depend heavily on the data.
- Keep **raw** data for a short window and **downsampled aggregates** (min, max, mean per interval) for long-term trends.
- Record the **source timestamp** (when the sensor measured) separately from the **ingest timestamp** (when it was stored) to diagnose latency and ordering problems.

**Example: edge TimescaleDB setup** (API names vary by TimescaleDB version)

```sql
CREATE TABLE telemetry (
    ts        TIMESTAMPTZ      NOT NULL,
    robot_id  TEXT             NOT NULL,
    metric    TEXT             NOT NULL,
    value     DOUBLE PRECISION NOT NULL
);

SELECT create_hypertable('telemetry', 'ts');

ALTER TABLE telemetry SET (
    timescaledb.compress,
    timescaledb.compress_segmentby = 'robot_id, metric'
);
SELECT add_compression_policy('telemetry', INTERVAL '7 days');
SELECT add_retention_policy('telemetry', INTERVAL '180 days');

CREATE MATERIALIZED VIEW telemetry_1m
WITH (timescaledb.continuous) AS
SELECT time_bucket('1 minute', ts) AS bucket,
       robot_id, metric,
       avg(value) AS avg_v, min(value) AS min_v, max(value) AS max_v
FROM telemetry
GROUP BY bucket, robot_id, metric;
```

On the robot itself, a lightweight alternative is SQLite with one table per day or per hour (dropped as a unit for cheap retention) or a ring-buffer table with a fixed row cap.

---

### Log Containers: MCAP and rosbag2

High-rate sensor streams are stored in **append-only, chunked, indexed container files** rather than in databases.

- **MCAP** is an open container format for multimodal timestamped messages. It is self-describing (schemas are embedded), supports chunking with per-chunk compression (LZ4 or Zstandard), and keeps indexes enabling efficient time-range reads. It supports multiple serialization encodings (for example ROS 2 CDR, Protobuf, JSON).
- **rosbag2** is the ROS 2 (Robot Operating System 2) recording and playback framework. It uses pluggable storage backends, including SQLite3 and MCAP. Recent ROS 2 distributions (from Jazzy onward) use MCAP as the default storage plugin, but the default and available options vary by distribution, so check the documentation for your release.

**Example: recording with rosbag2 and MCAP**

```bash
ros2 bag record \
  --storage mcap \
  --storage-preset-profile zstd_fast \
  --max-bag-size 2147483648 \
  --max-cache-size 268435456 \
  -o /data/bags/run_$(date +%Y%m%d_%H%M%S) \
  /tf /odom /scan /imu/data /camera/front/image_compressed
```

`--max-bag-size` splits output into bounded files for easier upload and eviction. `--max-cache-size` sets the in-memory write cache that absorbs bursts. Preset names depend on the storage plugin version.

**Example: reading a time window with the MCAP Python library**

```python
from mcap.reader import make_reader

with open("/data/bags/run_001/run_001_0.mcap", "rb") as f:
    reader = make_reader(f)
    for schema, channel, message in reader.iter_messages(
        topics=["/imu/data"],
        start_time=1_700_000_000_000_000_000,
        end_time=1_700_000_010_000_000_000,
    ):
        print(channel.topic, message.log_time, len(message.data))
```

**Flight-recorder pattern:** continuously write to a bounded ring of small MCAP segments (for example, the last 5 to 10 minutes). On a trigger (safety stop, localization loss, operator button, anomaly detector) the segments around the event are preserved and queued for upload, and the rest are overwritten. This bounds storage while retaining the data most needed for incident analysis.

---

### Storing World-Model Data

World models need stores that match their structure and update patterns.

#### Occupancy and Elevation Maps

Large grid maps are divided into fixed-size **tiles**, with each tile stored as a blob keyed by `(level, tile_x, tile_y)` in LMDB or as files plus a manifest. Benefits: partial loading around the robot's pose, localized updates without rewriting the whole map, and straightforward versioning per tile. Multi-resolution pyramids (levels) support fast coarse planning and fine local planning.

#### Pose Graphs (SLAM)

A pose graph has nodes (poses at keyframes) and edges (relative-pose constraints from odometry and loop closures). Store them relationally for incremental optimization and map merging:

```sql
CREATE TABLE pose_node (
    node_id   INTEGER PRIMARY KEY,
    map_id    INTEGER NOT NULL,
    stamp_ns  INTEGER NOT NULL,
    x REAL NOT NULL, y REAL NOT NULL, theta REAL NOT NULL
);

CREATE TABLE pose_edge (
    from_id   INTEGER NOT NULL REFERENCES pose_node(node_id),
    to_id     INTEGER NOT NULL REFERENCES pose_node(node_id),
    kind      TEXT NOT NULL CHECK (kind IN ('odometry','loop_closure','prior')),
    dx REAL NOT NULL, dy REAL NOT NULL, dtheta REAL NOT NULL,
    information BLOB NOT NULL,        -- serialized information matrix
    PRIMARY KEY (from_id, to_id, kind)
);
```

Large per-keyframe data (point clouds, descriptors) is typically stored as external blobs and referenced by `node_id`.

#### Semantic Objects with Spatial Index

Semantic world models track objects (pallets, doors, people, tools) with pose, class, confidence, and observation history. SQLite's R*Tree module accelerates bounding-box queries:

```sql
CREATE TABLE world_object (
    object_id    INTEGER PRIMARY KEY,
    class_name   TEXT NOT NULL,
    confidence   REAL NOT NULL CHECK (confidence BETWEEN 0 AND 1),
    pose_json    TEXT NOT NULL,
    first_seen   INTEGER NOT NULL,
    last_seen    INTEGER NOT NULL
);

CREATE VIRTUAL TABLE object_index USING rtree(
    object_id, min_x, max_x, min_y, max_y
);

-- Objects of class 'pallet' within a 10 m x 10 m window
SELECT o.object_id, o.confidence
FROM object_index i
JOIN world_object o ON o.object_id = i.object_id
WHERE i.min_x >= 0 AND i.max_x <= 10
  AND i.min_y >= 0 AND i.max_y <= 10
  AND o.class_name = 'pallet';
```

#### Bitemporal Belief Tracking

World-model facts have two time dimensions: **valid time** (when the fact was true in the world) and **record time** (when the robot learned it). Storing `valid_from`, `valid_to`, and `recorded_at` supports queries such as "what did the robot believe at the time of the incident?", which is essential for debugging and audit.

#### Vector Embeddings

Place recognition and semantic memory use embedding vectors compared by cosine similarity:

$$\text{sim}(\mathbf{a},\mathbf{b}) = \frac{\mathbf{a}\cdot\mathbf{b}}{\lVert\mathbf{a}\rVert\,\lVert\mathbf{b}\rVert}$$

Memory for $N$ float32 vectors of dimension $d$ is $N \cdot d \cdot 4$ bytes. For example, $10^6$ vectors of dimension 512 need about 2.05 GB before index overhead. Options include an in-process library (FAISS), a SQLite extension (sqlite-vec), or pgvector on an edge PostgreSQL server. Approximate indexes trade recall for speed, so validate recall on your data.

---

### Middleware-Native and Industrial State

#### ROS 2

- **Parameters** live in node memory and are not persisted by default. Persistence is done by loading from YAML at startup, dumping with `ros2 param dump`, or writing a dedicated persistence node backed by SQLite.
- **DDS durability QoS (Quality of Service)**: `TRANSIENT_LOCAL` makes a publisher retain recent samples for late-joining subscribers (commonly used for maps and static transforms). It lasts only while the publisher is alive and is **not** durable storage across restarts.
- **Lifecycle nodes** expose managed state (unconfigured, inactive, active, finalized), which is runtime state rather than persistent state.

#### Behavior Trees

A behavior tree blackboard is an in-memory key-value store shared among tree nodes. Persisting selected blackboard entries (for example, the current waypoint index) requires explicit checkpoints to Tier 2 at well-defined points.

#### Industrial Automation

- **PLC retentive memory**: Programmable Logic Controllers provide retentive variables preserved across power cycles (battery-backed RAM, FRAM, or flash, depending on the device). Use them for counters, recipe parameters, and machine state, and understand the retention and write-endurance limits of the specific device.
- **OPC UA**: exposes an address space of typed nodes and optionally Historical Access for time-series data. Historians collect and archive process variables from many machines.
- **MQTT**: retained messages hold the last value per topic on a broker. Sparkplug B adds a defined birth/death certificate model for device state.
- **Distributed middleware stores**: some middleware (for example, Zenoh via storage backend plugins) can provide queryable distributed state. Verify the available backends for your version.

---

### Real-Time Safe Persistence

A control loop must not block on file or database I/O. Filesystem flushes, WAL checkpoints, compaction, and page faults can stall for tens to hundreds of milliseconds.

**Pattern: decoupled writer.**

1. The real-time thread pushes fixed-size records into a **bounded lock-free single-producer single-consumer (SPSC) ring buffer** (no allocation, no locks, no syscalls).
2. A lower-priority writer thread drains the ring, batches records, and commits them in a single transaction or appends them to a log file.
3. If the ring is full, apply a defined **drop policy** (drop newest, drop oldest, or overwrite) and increment a **dropped-records counter** that is itself reported.

**Sizing the queue.** If samples arrive at rate $\lambda$ and the writer may stall for up to $t_{stall}$, the minimum number of slots is:

$$Q_{min} = \lceil \lambda \, t_{stall} \rceil$$

For $\lambda = 1000$ samples/s and a worst-case stall of 200 ms, $Q_{min} = 200$. With a 2x safety margin, choosing 512 slots (a power of two) is reasonable.

**Example: lock-free SPSC ring buffer (C++)**

```cpp
#include <array>
#include <atomic>
#include <cstddef>

template <typename T, std::size_t N>
class SpscRing {
    static_assert((N & (N - 1)) == 0, "N must be a power of two");
    std::array<T, N> buf_;
    alignas(64) std::atomic<std::size_t> head_{0};  // written only by the producer
    alignas(64) std::atomic<std::size_t> tail_{0};  // written only by the consumer
public:
    bool push(const T& v) {                          // real-time thread
        const std::size_t h = head_.load(std::memory_order_relaxed);
        if (h - tail_.load(std::memory_order_acquire) == N) return false;  // full
        buf_[h & (N - 1)] = v;
        head_.store(h + 1, std::memory_order_release);
        return true;
    }
    bool pop(T& out) {                               // writer thread
        const std::size_t t = tail_.load(std::memory_order_relaxed);
        if (t == head_.load(std::memory_order_acquire)) return false;      // empty
        out = buf_[t & (N - 1)];
        tail_.store(t + 1, std::memory_order_release);
        return true;
    }
};
```

**Real-time hygiene checklist:**

- Use `mlockall(MCL_CURRENT | MCL_FUTURE)` and pre-fault stacks and buffers in real-time processes to avoid page faults.
- Run control threads with a real-time scheduling policy (for example, `SCHED_FIFO`) on isolated cores. Run storage threads on other cores at normal priority.
- Avoid memory-mapped database reads in hard real-time threads, because cold pages fault.
- Never call `fsync`, `malloc`, or logging libraries that block from the control thread.
- Measure end-to-end worst-case latency under load on the target kernel (for example, a PREEMPT_RT kernel) rather than assuming.

---

### Edge-to-Cloud and Fleet State

#### Offline-First and the Outbox Pattern

Connectivity is intermittent. Events destined for the backend are written to a local **outbox** table in the *same transaction* as the state change that produced them. A separate uploader sends unsent rows and marks them sent after acknowledgment. Delivery is **at-least-once**, so the backend deduplicates using an idempotency key.

```sql
CREATE TABLE IF NOT EXISTS outbox (
    id               INTEGER PRIMARY KEY AUTOINCREMENT,
    idempotency_key  TEXT NOT NULL UNIQUE,
    topic            TEXT NOT NULL,
    payload          BLOB NOT NULL,
    priority         INTEGER NOT NULL DEFAULT 5,
    created_utc      TEXT NOT NULL,
    sent_utc         TEXT
);
CREATE INDEX IF NOT EXISTS idx_outbox_unsent ON outbox(sent_utc, priority, id);
```

```mermaid
sequenceDiagram
    participant App as Robot Application
    participant DB as Local SQLite Outbox
    participant Up as Uploader Thread
    participant Cloud as Fleet Backend
    App->>DB: INSERT state change and outbox row in one transaction
    Up->>DB: SELECT unsent rows ORDER BY priority, id LIMIT 100
    Up->>Cloud: POST batch with idempotency keys
    alt network down or timeout
        Cloud--xUp: no response
        Up->>Up: exponential backoff with jitter
    else acknowledged
        Cloud-->>Up: 200 OK with accepted ids
        Up->>DB: UPDATE sent_utc for accepted ids
    end
    Up->>DB: purge sent rows older than retention window
```

#### Desired Versus Reported State

The **device shadow** (or digital twin) pattern keeps three documents per robot in the backend: **desired** state (what operators want, such as configuration version or mode), **reported** state (what the robot last said it has), and a computed **delta**. The robot pulls or subscribes to desired state, applies it, validates it, and reports the result. This tolerates disconnection and supports staged rollouts and rollback.

#### Replication and Sync Options

- **Database replication to object storage**: tools such as Litestream continuously replicate SQLite WAL changes to S3-compatible storage for backup. Replication is for recovery, not multi-writer synchronization.
- **Conflict resolution**: when multiple robots or operators edit shared state (for example, a shared map or zone definitions), choose explicitly between last-writer-wins, version vectors with manual resolution, or Conflict-free Replicated Data Types (CRDTs) for mergeable structures. Map merging usually needs domain-specific logic rather than generic replication.
- **Coordination state** (leader election, distributed locks, fleet-wide configuration) belongs in a consensus-backed store such as etcd, not in ad-hoc files.

#### Data Tiering and Bandwidth

- **Hot** (robot local): recent logs and databases, bounded by disk size.
- **Warm** (edge server on site): uploaded over fast links such as depot Wi-Fi or Ethernet at dock time.
- **Cold** (cloud object storage): compressed archives and Parquet exports for analytics and training.

Prioritize uploads: safety and audit events first, then incident logs, then telemetry aggregates, then bulk raw logs when on high-bandwidth links. Estimate the upload time of $B$ bytes on link rate $R$ as $t = B / R$ and verify it fits within the docking or charging window.

---

### Security, Privacy, and Compliance

- **Encryption at rest**: use full-disk or partition encryption (for example, dm-crypt/LUKS) with keys sealed to a hardware root of trust (TPM or secure element) where available, or application-level encryption (for example, SQLCipher for SQLite).
- **Access control**: run storage-owning processes under separate OS users, with least-privilege file permissions. Do not expose database ports on robot networks.
- **Integrity of safety-relevant records**: hash-chain or sign audit logs so tampering is detectable. Sign configuration and firmware bundles and verify before applying.
- **Privacy**: camera and microphone data may contain personal data. Apply retention limits, redaction (face and license-plate blurring), access logging, and regional regulations such as GDPR. Legal requirements vary by jurisdiction, so consult qualified counsel.
- **Secure decommissioning**: provide a factory reset that cryptographically erases keys or wipes data partitions.

---

### Schema Evolution, Backup, and Recovery

- Track schema versions (for example, SQLite `PRAGMA user_version` or a migrations table) and apply **forward-only, transactional migrations** at startup. Test migrations against snapshots from every deployed version, since fleets run mixed software versions.
- Keep calibration and configuration **versioned** (never overwrite in place without keeping the previous version), with metadata: author, timestamp, software version, checksum, and a rollback pointer.
- **Backups**: use SQLite's online backup API or `VACUUM INTO` for consistent copies of live databases. Do not copy a database file and its WAL independently while the application runs.
- **Integrity checks**: run `PRAGMA integrity_check` (or `quick_check`) in maintenance windows or at boot after an unclean shutdown, and define the corruption response (restore the last backup, rebuild from the event log, or request a re-map).
- Define **retention and eviction policies** explicitly: maximum disk usage per category, oldest-first or priority-based deletion, and a protected quota for safety and audit data so that logs can never starve critical state of space.

---

### Flash Endurance and Capacity Planning

Flash devices tolerate a limited number of program/erase (P/E) cycles. Approximate device lifetime is:

$$L = \frac{C \cdot E_{pe}}{WA \cdot D}$$

where $C$ is capacity, $E_{pe}$ is rated P/E cycles, $WA$ is total write amplification (database plus filesystem plus flash translation layer), and $D$ is application data written per unit time.

**Example (illustrative values [Inference]; consult the device datasheet):** $C = 256$ GB, $E_{pe} = 3000$, $WA = 3$, $D = 100$ GB/day:

$$L = \frac{256 \times 3000}{3 \times 100} = 2560\ \text{days} \approx 7\ \text{years}$$

At $WA = 10$ (for example, small synchronous writes with a poorly tuned LSM or a nearly full device), lifetime falls to about 2.1 years. Mitigations: batch writes into transactions, avoid frequent `fsync` of tiny records, keep free space (over-provisioning), reduce log verbosity, use compression, and keep high-churn data on tmpfs or RAM-backed buffers where durability is not required.

Monitor wear in the field. On eMMC devices, `mmc extcsd read /dev/mmcblkX` (from mmc-utils) can report device life-time estimates on supported parts. For NVMe, SMART data (for example, via `nvme smart-log`) reports percentage used. Report these values through telemetry and schedule preventive replacement.

---

### Testing and Observability

**Testing:**

- **Power-cut testing**: automate repeated random power interruptions during writes (relay-controlled supply) and verify database integrity, mission recovery, and config validity. Device-mapper targets such as `dm-flakey` and `dm-log-writes` can simulate write failures and replay crash states on Linux.
- **Fault injection**: disk full, read-only remount, slow disk (throttled I/O), clock jumps, corrupted files, and a killed writer process.
- **Soak tests**: run for days at maximum load to expose WAL growth, compaction stalls, file-descriptor leaks, and log growth.
- **Migration tests**: upgrade and downgrade across all supported schema versions.

**Observability (publish as telemetry):**

- Disk usage per partition and per data category, free-space headroom, and inode usage.
- Queue depth, drop counters, writer-thread latency percentiles (p50, p99, max), and commit latency.
- WAL size, checkpoint duration, compaction and stall metrics, and DB file size.
- Flash wear indicators and I/O error counts.
- Outbox backlog size and age of the oldest unsent record.

---

### Worked Example: AMR Storage Design

An autonomous mobile robot (AMR) in a warehouse with a 3D LiDAR, four cameras, IMU, wheel odometry, and an on-board industrial PC with 512 GB NVMe storage.

| Data | Rate and size | Tier and engine | Policy |
| --- | --- | --- | --- |
| Wheel and IMU state for the controller | 200 Hz to 1 kHz | Tier 0: shared memory plus SPSC ring | Volatile; ring drops counted |
| Latest pose, battery, mode | 10 to 50 Hz | Tier 1: in-memory state, ROS 2 transient-local topic | Rebuilt on boot |
| Mission queue, current step, event journal | Event-driven | Tier 2: SQLite (WAL, `synchronous=FULL` for mission tables) | Snapshot after each step; compaction |
| Calibration and configuration | Rare writes | Tier 2: versioned rows plus atomic files, A/B slots | Checksums, last-known-good fallback |
| Occupancy map tiles | Bursty updates | Tier 2: LMDB tiles keyed by `(level, x, y)` | Per-site map versions |
| Pose graph and semantic objects | Keyframe-rate | Tier 2: SQLite with R*Tree | Bitemporal columns for audit |
| Telemetry (battery, temperatures, loads) | 1 Hz | Tier 2 ring table, uploaded as 1-minute aggregates | 7 days local retention |
| Raw sensor logs (about 10.8 MB/s) | 38.9 GB/hour uncompressed | Tier 3: MCAP ring of 5-minute segments with zstd | Persist 2 minutes before and after triggers; evict after upload |
| Events for backend | Event-driven | Tier 2 outbox, MQTT or HTTPS uploader | At-least-once with idempotency keys |

**Operational flow:**

1. Boot: mount read-only root plus data partition, run `quick_check`, apply migrations, load last-known-good configuration, recover the mission from snapshot plus journal, reconcile with sensors, and require a safety-checked restart sequence before motion.
2. Run: control loops use Tier 0 only. Writer threads batch to SQLite and MCAP. The uploader drains the outbox opportunistically.
3. Incident: a trigger preserves the surrounding MCAP segments, writes a signed audit record, and enqueues a high-priority upload.
4. Dock: upload bulk logs and aggregates over the fast link, evict uploaded data, and refresh maps and configuration from the desired-state service.

---

### Anti-Patterns and Failure Modes

| Anti-pattern | Consequence | Remedy |
| --- | --- | --- |
| Blocking DB or file writes in the control loop | Missed deadlines, jitter, safety risk | Decoupled writer with lock-free ring |
| Consumer SD card for write-heavy data | Corruption, early wear-out | Industrial eMMC or SSD, read-only root, wear monitoring |
| `fsync` per tiny record | High latency, high write amplification | Batch into transactions |
| Unbounded logs and no quotas | Disk full, crashed services, lost state | Retention policies, protected quota for critical state |
| Using a database as a message bus | Contention, polling latency | Use pub/sub middleware for messaging, DB for state |
| Relying on wall-clock time only | Ordering bugs after clock jumps | Store monotonic and UTC timestamps |
| Resuming missions blindly after reboot | Unsafe or incorrect actions | Reconcile with sensors, safety-checked restart |
| Overwriting calibration in place | No rollback, bricked sensors | Versioning, checksums, A/B slots |
| Long-lived read transactions | WAL growth (SQLite), file bloat (LMDB) | Short read transactions |
| Silent drops under load | Missing data with no indication | Drop counters surfaced in telemetry |
| Untested schema migrations | Fleet bricked by update | Migration tests across all deployed versions, staged rollout |
| Treating DDS transient-local as durable | State lost on publisher restart | Persist to Tier 2 and republish on startup |

---

**Key Points**

- Robot state is heterogeneous. Use a **tiered architecture** (memory, in-memory services, embedded durable DB, log containers, edge and fleet services, cloud) and match each data class to the right tier.
- Control loops never block on storage. Use bounded lock-free queues and decoupled writer threads with explicit drop policies and counters.
- **SQLite** suits structured transactional state, **LMDB** suits read-heavy key-value and map tiles, **RocksDB** suits high-rate small writes (with latency-jitter caveats), and **MCAP/rosbag2** suit high-rate sensor streams.
- Design for **abrupt power loss**: atomic file replace, transactions, write-ahead or copy-on-write engines, checksums, A/B slots, and power-cut testing on real hardware.
- Persist missions with **event sourcing plus snapshots**, and always **reconcile with physical reality** before resuming.
- Budget storage and flash endurance quantitatively: $B_{stored}$, $Q_{min}$, and $L = C \cdot E_{pe} / (WA \cdot D)$.
- Use an **outbox**, idempotency keys, and the desired/reported state pattern for offline-first fleet synchronization.
- Treat retention, quotas, encryption, privacy, and auditability as first-class design requirements.

**Conclusion**

State storage in robotics is an architectural discipline, not a library choice. The same robot needs nanosecond-scale shared memory for control, transactional databases for missions and calibration, spatially indexed stores for world models, high-throughput chunked logs for sensors, and resilient synchronization to fleet infrastructure. Robust designs decouple real-time paths from I/O, make every durable write crash-safe and recoverable, bound every resource, and verify behavior with fault injection on the actual target hardware.

**Related Topics**

- Write-ahead logging internals and checkpoint tuning
- LSM compaction strategies and tail-latency tuning
- Time synchronization and timestamp semantics (PTP, monotonic versus wall clock)
- Map formats and map lifecycle management (occupancy grids, point-cloud maps, HD maps)
- Scene graphs and knowledge graphs for semantic world models
- Vector databases and retrieval for LLM-driven robot memory
- Data pipelines for robot fleets: ingestion, labeling, and training-data curation
- Over-the-air update architecture and A/B partition schemes
- Event sourcing and CQRS for robot control software
- Functional safety implications of persistent state (safety logs, restart behavior)
- Digital twins and device shadow services
- Data retention, privacy engineering, and audit logging for robots
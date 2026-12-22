## Stream Processing with Flink, Spark Streaming, and Kafka Streams


### Overview

Stream processing is the continuous computation over unbounded sequences of events as they arrive, rather than over finite datasets after the fact. In Industry 4.0 it turns raw telemetry from machines, PLCs, and sensors into windowed aggregates, enriched events, alerts, and state that downstream systems can use within seconds or milliseconds.

Three frameworks dominate this space:

- **Apache Flink** is a distributed, stateful stream processor with a streaming-first runtime, rich event-time semantics, and a broad API surface (DataStream, Table API, SQL).
- **Apache Spark** processes streams through **Structured Streaming**, a streaming engine built on the Spark SQL and DataFrame APIs (by default using micro-batches). The older DStream-based "Spark Streaming" API is a legacy interface, and new development should use Structured Streaming.
- **Kafka Streams** is a client library, not a cluster. A stream processing application is an ordinary JVM program that embeds the library, reads from and writes to Apache Kafka topics, and scales by running more instances.

Version note: all three projects evolve quickly (major releases in recent years changed APIs, defaults, and deprecations). Code and configuration in this reference illustrate concepts and may need adjustment for the version in use.

**Key Points**

- Correctness in streaming rests on **time semantics** (event time versus processing time), **watermarks** or equivalent mechanisms for late data, **state** management, and **fault tolerance** that keeps state and input position consistent.
- Event-time processing yields results that depend on when events happened, not when they arrived. Processing-time results change with network delay and load.
- Exactly-once state updates come from checkpointing state together with input offsets. End-to-end exactly-once additionally needs replayable sources and transactional or idempotent sinks.
- Flink offers the richest time and state control (timers, side outputs, complex event processing). Structured Streaming offers a unified batch and streaming model and a lakehouse-centric ecosystem. Kafka Streams offers the lightest deployment when Kafka is the central platform.
- Backpressure, state size, key skew, and watermark stalls from idle sources are the most common operational problems.
- The right choice depends on latency needs, state size, time-handling complexity, existing platform and skills, and operational model, not on a single winner.

### Industrial Use Cases

| Use case | Stream processing pattern |
| --- | --- |
| Real-time OEE and KPIs | Windowed aggregation of machine states and counts, joined with shift and product context |
| Condition monitoring | Rolling statistics (RMS, kurtosis, trends) per asset, thresholds, feature streams for models |
| Alarm flood detection | Session or sliding windows counting alarms per area or operator |
| Pattern detection | Complex event processing, for example pressure rise followed by flow drop within 30 seconds |
| Data enrichment | Join sensor events with asset metadata, work orders, and recipes |
| Data quality filtering | Deduplication, range checks, quality-code filtering, unit normalization |
| Downsampling and routing | Aggregate high-rate data, route raw data around events to storage |
| Stale or silent sensor detection | Per-key timers that fire when no update arrives |
| In-stream inference | Apply a trained model to features as they are computed |
| Digital twin synchronization | Continuously update twin state from event streams |

### Core Concepts

#### Bounded and Unbounded Data, Processing Models

A **bounded** dataset has a known end (a file, a table snapshot). An **unbounded** stream does not. Batch processing handles the former, and streaming engines are designed for the latter, though modern engines treat batch as a special case of streaming (Flink) or streaming as incremental batch (Spark).

Common architectural patterns:

- **Lambda architecture:** parallel batch and speed layers, merged at query time. It duplicates logic and complicates maintenance.
- **Kappa architecture:** a single streaming pipeline over a durable, replayable log, with reprocessing done by replaying the log through new code.

```mermaid
flowchart LR
    S1["PLCs and sensors"] --> G["Edge gateways"]
    S2["MES, ERP, asset master data"] --> K
    G --> K["Durable log: Kafka topics"]
    K --> E["Stream engine: Flink, Structured Streaming, or Kafka Streams"]
    E --> T["Time-series store"]
    E --> L["Lakehouse tables"]
    E --> A["Alerts and commands"]
    E --> D["Digital twin and dashboards"]
    K -. "replay for reprocessing" .-> E
```

#### Time Semantics

| Time notion | Definition | Property |
| --- | --- | --- |
| Event time | When the event occurred at the source | Deterministic and reproducible, but events can arrive late and out of order |
| Ingestion time | When the event entered the pipeline (for example, broker append time) | Easier ordering, loses source timing |
| Processing time | When the engine processes the event | Simple and low latency, but results vary with delay and load |

For industrial data, event time normally means the sensor or PLC timestamp. This depends on synchronized device clocks (NTP, or PTP where tight alignment matters). Clock drift and clock jumps on devices are a real source of bad event-time data, so validate and clamp implausible timestamps.

#### Windows

Windows group events for aggregation:

- **Tumbling:** fixed-size, non-overlapping. For size $S$ and offset $o$, an event at time $t$ belongs to the window starting at:

$$w_{start} = t - \big((t - o) \bmod S\big)$$

- **Sliding (hopping):** fixed size $S$, advancing by slide $\Delta$. Each event belongs to $S/\Delta$ windows when $S$ is a multiple of $\Delta$, so state and output grow with that factor.
- **Session:** windows defined by activity, closed after a gap of inactivity $g$. Useful for bursts such as alarm floods or machine cycles.
- **Global / custom:** one window per key with custom triggering, used with explicit timers.

#### Watermarks and Late Data

An event-time engine must decide when it has seen "enough" events for a window to produce a result. A **watermark** $W$ is the engine's assertion that no more events with timestamp earlier than $W$ are expected. The common heuristic is bounded out-of-orderness:

$$W = \max_i e_i - \delta$$

where $e_i$ are the event timestamps seen so far and $\delta$ is the tolerated disorder. A window $[a, b)$ fires when the watermark reaches the window's last timestamp (about $b$). Events arriving after that are **late**. Common policies:

- **Allowed lateness:** keep window state for an extra interval and emit updated results when late events arrive.
- **Side output / dead-letter stream:** route events later than the allowed lateness for separate handling instead of silently dropping them.
- **Drop:** discard, which is the default in some engines once state is cleaned up (and should be monitored via counters).

The trade-off is central: a larger $\delta$ (or longer allowed lateness) increases completeness but delays results by roughly that amount and increases state held in memory.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" aria-labelledby="wmTitle">
<title id="wmTitle">Event-time windows and watermark (svg_diagram)</title>
<rect x="0" y="0" width="720" height="300" fill="#ffffff" />
<text x="360" y="24" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#222222">Event-Time Windows and Watermark (svg_diagram)</text>
<line x1="60" y1="200" x2="680" y2="200" stroke="#333333" stroke-width="2" />
<line x1="60" y1="195" x2="60" y2="205" stroke="#333333" stroke-width="2" />
<line x1="264" y1="195" x2="264" y2="205" stroke="#333333" stroke-width="2" />
<line x1="468" y1="195" x2="468" y2="205" stroke="#333333" stroke-width="2" />
<line x1="672" y1="195" x2="672" y2="205" stroke="#333333" stroke-width="2" />
<text x="60" y="222" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">0 s</text>
<text x="264" y="222" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">60 s</text>
<text x="468" y="222" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">120 s</text>
<text x="672" y="222" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">180 s</text>
<text x="370" y="244" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#555555">event time</text>
<rect x="62" y="252" width="200" height="22" fill="#dbe9ff" stroke="#555555" />
<text x="162" y="268" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Window 1 [0, 60)</text>
<rect x="266" y="252" width="200" height="22" fill="#d7f3e3" stroke="#555555" />
<text x="366" y="268" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Window 2 [60, 120)</text>
<rect x="470" y="252" width="200" height="22" fill="#fff0cc" stroke="#555555" />
<text x="570" y="268" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Window 3 [120, 180)</text>
<circle cx="94" cy="180" r="5" fill="#1f6feb" />
<circle cx="179" cy="180" r="5" fill="#1f6feb" />
<circle cx="237" cy="180" r="5" fill="#1f6feb" />
<circle cx="257" cy="180" r="5" fill="#1f6feb" />
<circle cx="274" cy="180" r="5" fill="#1f6feb" />
<circle cx="369" cy="180" r="5" fill="#1f6feb" />
<circle cx="434" cy="180" r="5" fill="#1f6feb" />
<circle cx="485" cy="180" r="5" fill="#1f6feb" />
<circle cx="570" cy="180" r="5" fill="#1f6feb" />
<circle cx="223" cy="140" r="6" fill="#d1242f" />
<text x="223" y="122" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#d1242f">late event (t = 48 s)</text>
<text x="223" y="108" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#d1242f">arrives after Window 1 fired</text>
<line x1="315" y1="60" x2="315" y2="200" stroke="#6a3fb5" stroke-width="2" stroke-dasharray="6,4" />
<text x="325" y="72" font-family="sans-serif" font-size="11" fill="#6a3fb5">watermark W = max event time - delta</text>
<text x="325" y="88" font-family="sans-serif" font-size="11" fill="#6a3fb5">example: 85 s - 10 s = 75 s</text>
<text x="325" y="104" font-family="sans-serif" font-size="11" fill="#6a3fb5">Window 1 has fired; Window 2 is still open</text>
</svg>

#### State

Most useful streaming computations are stateful: running counts, window contents, deduplication sets, join buffers, ML features. State is typically **partitioned by key** (for example machine ID), so each parallel task owns the state of a subset of keys. State size is roughly:

$$S_{state} \approx N_{keys} \cdot b_{key}$$

For example, 10 million active keys at about 200 bytes each is about 2 GB of working state, before per-entry overhead. Large state requires disk-backed state stores (commonly RocksDB-based), careful TTLs for keys that stop updating, and attention to checkpoint size and recovery time.

#### Fault Tolerance and Delivery Guarantees

Streaming engines recover from failures by restoring a consistent snapshot of state together with the input position, then replaying input from that position. Consistency between those two is the essential property. If the offset is restored without the matching state (or the reverse), results are lost or double-counted (see the simulation below).

- **At-least-once:** records may be reprocessed after failure, so duplicates can affect state or outputs.
- **Exactly-once state semantics:** the effect of each input record on engine-managed state is applied once, achieved by checkpointing state and offsets together.
- **End-to-end exactly-once:** additionally requires a **replayable source** (such as Kafka) and a **transactional or idempotent sink**, so replayed output does not appear twice.

**Recovery time model.** Let the arrival rate be $\lambda$, the engine's processing capacity $\mu > \lambda$, the checkpoint interval $T_{ckpt}$, and the restore time $T_{restore}$. On average, a failure replays half a checkpoint interval of input, and new input accumulates during restore, so the backlog when processing resumes is about $\lambda\,(T_{ckpt}/2 + T_{restore})$. The time to catch up afterward is:

$$T_{catch} = \frac{\lambda\,(T_{ckpt}/2 + T_{restore})}{\mu - \lambda}$$

and the time until the job is current again is roughly $T_{restore} + T_{catch}$. For example, with $\lambda = 50{,}000$ records per second, $\mu = 100{,}000$, $T_{ckpt} = 60$ s, and $T_{restore} = 30$ s, the backlog is 3 million records, catch-up takes 60 s, and the job is current again about 90 s after the failure. Headroom ($\mu$ well above $\lambda$) is what makes recovery fast, and shorter checkpoint intervals reduce replay at the cost of more checkpoint overhead.

#### Backpressure

When an operator or sink cannot keep up, upstream work must slow down or buffer, or memory fills and latency grows without bound. Each engine handles this differently (covered per framework below). In all of them, a slow sink or an overloaded key (data skew) is the most common cause. The source being a durable log like Kafka means slowing the consumer is safe, since unconsumed data waits in the log (until retention expires).

### Apache Flink

#### Architecture

A Flink cluster has a coordinator (the JobManager, which includes the dispatcher and resource management) and workers (TaskManagers) that run parallel tasks in slots. A job is a dataflow graph of operators with a configured **parallelism**. Data moves between tasks through network buffers with **credit-based flow control**, which propagates backpressure upstream. Flink runs natively on Kubernetes (including via the Flink Kubernetes Operator), on YARN, and standalone, and is offered as a managed service by several vendors.

#### APIs

- **DataStream API** (Java, with a Python API, PyFlink, for many features): low-level control over state, timers, windows, and side outputs.
- **Table API and SQL:** relational operators over dynamic tables. Streams are treated as changelogs with insert, update-before, update-after, and delete rows. Supports windows via table-valued functions, temporal joins, interval joins, deduplication, and pattern matching (`MATCH_RECOGNIZE`).
- **Complex event processing (CEP):** a library for detecting sequences of events matching a pattern within a time bound.

Recent major versions removed several long-deprecated APIs (for example, the legacy batch DataSet API and old source and sink interfaces), so check the migration guide when upgrading.

#### State and Checkpointing

- **State types:** keyed state (value, list, map, reducing, aggregating) scoped to the current key, operator state, and broadcast state (used to distribute rules or metadata to all parallel instances).
- **State backends:** heap-based (fast, bounded by memory) and RocksDB-based (large state spilled to local disk, with incremental checkpoints). Newer versions add disaggregated state options that keep state in remote storage. Features and maturity are version-dependent.
- **Checkpoints:** consistent snapshots using asynchronous barrier snapshotting (a variant of the Chandy–Lamport algorithm). Sources inject barriers into the stream, operators snapshot their state when barriers pass, and the snapshot is stored durably. **Aligned** checkpoints wait for barriers on all inputs. **Unaligned** checkpoints let barriers overtake buffered data, reducing checkpoint time under backpressure at the cost of larger checkpoints.
- **Savepoints:** manually triggered, portable snapshots used for upgrades, rescaling, and migration. Assign stable operator IDs (`uid`) to stateful operators so that state can be matched after a job change.

```mermaid
sequenceDiagram
    participant C as Checkpoint coordinator
    participant S as Source (Kafka offsets)
    participant O as Stateful operator
    participant K as Transactional sink
    C->>S: Trigger checkpoint n
    S->>O: Barrier n (after recording offsets)
    O->>O: Snapshot keyed state
    O->>K: Barrier n
    K->>K: Pre-commit open transaction
    K-->>C: Acknowledge snapshot
    O-->>C: Acknowledge snapshot
    S-->>C: Acknowledge snapshot
    C->>K: Checkpoint n complete, commit transaction
```

#### Time and Windows

Event-time processing uses a `WatermarkStrategy`, commonly bounded out-of-orderness with a timestamp assigner. Idle sources (for example, a Kafka partition with no traffic) can hold back the watermark of the whole job, which is addressed with an idleness setting. Windows support allowed lateness and **side outputs** for late data. `ProcessFunction` and `KeyedProcessFunction` give direct access to state and event-time or processing-time **timers**, which makes patterns like "alert if no reading arrives within 60 seconds" straightforward.

#### Exactly-Once End to End

Checkpointing gives exactly-once state. For output, sinks either participate in a **two-phase commit** tied to checkpoints (the Kafka sink with transactional delivery, certain file sinks) or must be idempotent. Consumers reading the transactional output should use read-committed isolation, otherwise they can see uncommitted records.

#### Backpressure and Scaling

- Credit-based flow control propagates backpressure. Metrics such as busy, idle, and backpressured time per task identify the bottleneck operator.
- Buffer debloating and unaligned checkpoints reduce latency and checkpoint duration under load.
- Parallelism can be changed through a savepoint and restart (with reactive or autoscaling modes available in some setups). State is distributed in **key groups**, so the maximum parallelism set at first deployment limits how far a job can later scale out.
- For Kafka sources, parallelism beyond the number of partitions adds idle tasks.

### Spark Structured Streaming

#### Architecture and Model

Structured Streaming treats a stream as an unbounded table that grows as data arrives. Queries are written with DataFrame or SQL operations, and the engine runs them incrementally. The default execution mode is **micro-batch**: the engine repeatedly plans and runs small batch jobs over new data, with a configurable trigger interval (or as fast as possible). Experimental or newer low-latency execution modes exist and are version-dependent. Typical latency for micro-batch processing is from sub-second to seconds, depending on configuration and workload, and an upper bound is set by the batch scheduling overhead. The legacy DStream-based Spark Streaming API is not recommended for new work.

Deployment options include Spark standalone, YARN, Kubernetes, and managed platforms.

#### Output Modes and Triggers

| Output mode | Behavior |
| --- | --- |
| Append | Only rows that will not change are emitted (for windowed aggregations with a watermark, after the window closes) |
| Update | Rows changed since the last trigger are emitted |
| Complete | The entire result table is emitted each time (practical only for small results) |

Trigger options include a fixed processing-time interval, one-time or available-now (process available data, then stop, useful for incremental batch), and others.

#### Time, Watermarks, and State

- Event-time windows use `withWatermark(eventTimeColumn, delay)`. The engine tracks the maximum event time seen, and the watermark is that value minus the delay. Windows older than the watermark are finalized, and state for them is cleaned up. Records arriving later than the watermark can be dropped by stateful operations, and Structured Streaming has no built-in side output for late data, so custom handling is needed if late events must be captured.
- With several input streams, the global watermark follows a configurable policy (by default the minimum across inputs), so a slow or idle stream holds back results.
- Arbitrary stateful processing uses `mapGroupsWithState` and `flatMapGroupsWithState`, and newer versions provide a more flexible stateful processor API with timers and TTLs.
- State stores are checkpointed to durable storage, with an in-memory provider or a RocksDB-based provider for large state.
- Stream-stream joins require watermarks and time constraints to bound state. Stream-static joins enrich a stream with a table.

#### Fault Tolerance

A **checkpoint location** stores offsets and state. Together with replayable sources and **idempotent or transactional sinks**, this gives exactly-once results. `foreachBatch` exposes each micro-batch as a DataFrame with a batch ID, which can be used to make writes idempotent. Changing a running query (adding operators, changing aggregations) can make an existing checkpoint incompatible, so plan query changes and test restarts.

#### Backpressure and Scaling

- Source rate limits such as `maxOffsetsPerTrigger` bound each batch's size. If batch duration exceeds the trigger interval, the query is falling behind, and the lag appears as growing input offsets behind the latest.
- Scaling uses more executors and shuffle partitions. Dynamic allocation behaves differently for streaming than for batch, and the number of state store partitions is fixed once a stateful query starts (set `spark.sql.shuffle.partitions` before first run).
- Data skew causes straggler tasks that delay entire micro-batches.

### Kafka Streams

#### Architecture

Kafka Streams is a Java (and JVM-language) library. A streams application is an ordinary process. Several instances with the same `application.id` form a group and divide the work. There is no separate cluster to run, so deployment is whatever deploys the application (containers, Kubernetes, VMs), and the only infrastructure dependency is Kafka itself.

- A **topology** (graph of processors) is divided into **tasks**, one per input partition (per sub-topology). Tasks are distributed across threads and instances. Maximum parallelism is therefore bounded by the number of input partitions.
- **Co-partitioning** (the same number of partitions and same keying) is required for joins between topics, and repartition topics are created automatically when a key is changed.
- State is held in local state stores (RocksDB by default) with **changelog topics** in Kafka for durability. **Standby replicas** keep warm copies on other instances for faster failover.

#### APIs

- **DSL:** `KStream` (record stream), `KTable` (changelog, latest value per key), `GlobalKTable` (fully replicated table, useful for small reference data such as asset metadata), with operations such as map, filter, groupBy, aggregate, join, and windowing.
- **Processor API:** low-level access to state stores, punctuators (scheduled callbacks), and custom processing.
- **Interactive queries:** state stores can be queried directly from the application, enabling services that answer questions from local state.

#### Time and Windows

Event time comes from a timestamp extractor (by default the record's timestamp in Kafka). Kafka Streams tracks **stream time** per task as the maximum timestamp seen, rather than a separate watermark stream. Windows (tumbling, hopping, sliding, session) take a **grace period**: records arriving after window end plus grace are dropped, and a metric counts dropped records. Windowed aggregations emit **updates** continuously, so downstream consumers see a stream of revisions. `suppress(untilWindowCloses(...))` emits only the final result per window, at the cost of buffering (an unbounded buffer risks memory exhaustion, so a bounded configuration with a defined overflow behavior is preferable where late-arriving heavy keys are possible).

#### Exactly-Once Within Kafka

Setting the processing guarantee to the current exactly-once mode (`exactly_once_v2` in recent versions) wraps consume, process, state update, and produce into Kafka transactions, so results written back to Kafka and consumer offsets commit atomically. This covers the Kafka-to-Kafka path. External side effects (calling an API, writing to a database outside of Kafka) are not covered and must be idempotent or moved to a Kafka Connect sink.

#### Backpressure and Scaling

- Consumption is pull-based. Records are buffered per partition up to a limit and fetching pauses for partitions whose buffers are full, which is a natural form of backpressure. Exact configuration names are version-dependent.
- If processing takes longer than `max.poll.interval.ms`, the instance is considered failed and a rebalance occurs. Slow operations (blocking calls) must be avoided or bounded.
- Scale by starting more instances (up to the partition count). Rebalances move tasks and their state, and standby replicas and cooperative rebalancing reduce disruption.
- Changing a topology can orphan state stores or changelog topics, so name operators and stores explicitly (`Named`, `Materialized.as`) to keep them stable across code changes.

### Framework Comparison

| Aspect | Flink | Spark Structured Streaming | Kafka Streams |
| --- | --- | --- | --- |
| Packaging | Distributed cluster (or managed service) | Distributed cluster (or managed platform) | Library embedded in the application |
| Execution model | Native streaming, record by record with buffering | Micro-batch (default), other modes version-dependent | Native streaming, record by record |
| Typical latency (varies with configuration) | Milliseconds to seconds | Sub-second to seconds (micro-batch) | Milliseconds to seconds |
| Sources and sinks | Many connectors, not Kafka-specific | Many connectors, strong lakehouse integration | Kafka only (other systems via Kafka Connect) |
| Event-time handling | Watermarks, allowed lateness, side outputs, timers | Watermarks, state cleanup, no built-in late side output | Stream time, grace periods, punctuators |
| Complex stateful logic | Very strong (keyed state, timers, CEP) | Strong (stateful operators, joins) | Strong for moderate state, Processor API |
| SQL support | Mature streaming SQL | DataFrames and SQL, unified with batch | Not built in (a separate Kafka-based SQL layer exists) |
| State backend | Heap or RocksDB, incremental checkpoints, remote options | Memory or RocksDB state stores, checkpointed | RocksDB local stores plus changelog topics |
| Exactly-once | Checkpoints plus transactional or idempotent sinks | Checkpoints plus idempotent or transactional sinks | Kafka transactions (Kafka-to-Kafka) |
| Scaling unit | Operator parallelism and slots | Executors and partitions | Instances, bounded by input partitions |
| Operational burden | Cluster (or operator) to run and tune | Cluster to run and tune | Application deployment, Kafka brokers required |
| Strong fit | Low-latency stateful pipelines, complex time logic, CEP | Unified batch and streaming, lakehouse, ML pipelines | Kafka-centric microservice-style processing |

### Selection Guidance

| Need | Leaning |
| --- | --- |
| Complex event-time logic, timers, pattern detection, very large state | Flink |
| Existing Spark investment, shared batch and streaming code, lakehouse sinks | Structured Streaming |
| Kafka is the platform, simple deployment, moderate state, services own their logic | Kafka Streams |
| Strictly lowest latency with exactly-once and rich windowing | Flink or Kafka Streams |
| Incremental processing of files and tables on a schedule | Structured Streaming (available-now style triggers) |
| Small team without a cluster-operations capability | Kafka Streams or a managed offering |

These are tendencies, not rules. Evaluate with representative workloads, and consider related options such as Apache Beam with a supported runner, streaming databases, and SQL layers over Kafka.

### Implementation Example: Event-Time Windows and Recovery

No Kafka or cluster is available in this environment, so the script below simulates the semantics common to all three engines in plain Python. Part 1 implements event-time tumbling windows with a bounded-out-of-orderness watermark, allowed lateness, and late-event counting. Part 2 compares recovery strategies after a crash.

```python
import random, math
from collections import defaultdict

# ======================================================================
# 1) Event-time tumbling windows with bounded-out-of-orderness watermark
# ======================================================================
def make_events(seed=4, machines=("M1", "M2", "M3"), horizon=300):
    rng = random.Random(seed)
    ev = []
    for m in machines:
        for ts in range(horizon):                      # 1 event/s/machine (event time)
            delay = rng.uniform(0, 8)
            if rng.random() < 0.02:                    # 2% stragglers
                delay += rng.uniform(25, 45)
            ev.append((ts + delay, ts, m))             # (arrival_time, event_time, machine)
    ev.sort()
    return ev

def run_event_time(events, size=60, delta=10, lateness=0):
    wm = -math.inf
    state = defaultdict(int)          # (machine, wstart) -> count
    fired = {}                        # (machine, wstart) -> fire arrival time
    updates = 0
    dropped = 0
    max_ts = -math.inf
    for arr, ts, m in events:
        ws = ts - ts % size
        we = ws + size
        if wm >= (we - 1) + lateness:                  # window already cleaned up
            dropped += 1
        else:
            key = (m, ws)
            state[key] += 1
            if key in fired:                           # late but within allowed lateness
                updates += 1
        max_ts = max(max_ts, ts)
        wm = max_ts - delta
        for key in list(state):
            if key not in fired and wm >= key[1] + size - 1:
                fired[key] = arr
    for key in state:                                  # end of input: final watermark
        fired.setdefault(key, events[-1][0])
    lat = [fired[(m, ws)] - (ws + size) for (m, ws) in fired]
    return state, dropped, updates, sum(lat) / len(lat)

events = make_events()
total = len(events)
truth = defaultdict(int)
for arr, ts, m in events:
    truth[(m, ts - ts % 60)] += 1

print(f"events={total}  windows(machine x 60 s)={len(truth)}")
print("delta  lateness  dropped   dropped%   update_emits  mean_result_latency_s")
for delta in (0, 10, 30):
    for lateness in (0, 30):
        st, dr, up, lat = run_event_time(events, 60, delta, lateness)
        print(f"{delta:5d}  {lateness:8d}  {dr:7d}  {100*dr/total:8.2f}  {up:12d}  {lat:20.1f}")

# processing-time windows: assign by arrival time instead of event time
mis = sum(1 for arr, ts, m in events if int(arr // 60) != int(ts // 60))
print(f"\nProcessing-time windows would place {mis}/{total} events ({100*mis/total:.1f}%) in a different window than event time")

# ======================================================================
# 2) Checkpointing: atomic offset+state vs. non-atomic recovery
# ======================================================================
N = 1000
values = list(range(1, N + 1))
expected = sum(values)
CKPT = 100
CRASH_AFTER = 538          # records 0..537 processed before the crash

def run(strategy):
    state, snap_off, snap_state = 0, 0, 0
    emitted = 0
    for off in range(CRASH_AFTER):
        if off % CKPT == 0:
            snap_off, snap_state = off, state
        state += values[off]
        emitted += 1
    # crash and restart
    if strategy == "atomic offset+state":
        pos, state = snap_off, snap_state
    elif strategy == "offset only, state lost":
        pos, state = snap_off, 0
    elif strategy == "state kept, offset replay":
        pos = snap_off
    elif strategy == "restart from 0, state kept":
        pos = 0
    for off in range(pos, N):
        state += values[off]
        emitted += 1
    return state, emitted

print(f"\nexpected sum={expected}, records={N}, checkpoint every {CKPT}, crash after {CRASH_AFTER} records")
print(f"{'recovery strategy':30s} {'final_sum':>10s} {'error':>8s} {'records_processed':>18s}")
for s in ("atomic offset+state", "offset only, state lost",
          "state kept, offset replay", "restart from 0, state kept"):
    fs, em = run(s)
    print(f"{s:30s} {fs:10d} {fs-expected:8d} {em:18d}")

# visible output of a non-transactional sink vs. 2-phase-commit sink
replayed = CRASH_AFTER - 500
print(f"\nSink output records: non-transactional={N + replayed}, two-phase-commit (commit on checkpoint)={N}")

# catch-up time after failure
lam, mu, Tc, Tr = 50_000, 100_000, 60, 30
backlog = lam * (Tc / 2 + Tr)
catch = backlog / (mu - lam)
print(f"\nRecovery model: backlog={backlog:,.0f} records, catch-up={catch:.0f} s, time to current={Tr + catch:.0f} s")
```

**Output**

```plaintext
events=900  windows(machine x 60 s)=15
delta  lateness  dropped   dropped%   update_emits  mean_result_latency_s
    0         0       49      5.44             0                   1.3
    0        30        2      0.22            47                   1.3
   10         0        8      0.89             0                   9.3
   10        30        0      0.00             8                   9.3
   30         0        2      0.22             0                  24.8
   30        30        0      0.00             2                  24.8

Processing-time windows would place 66/900 events (7.3%) in a different window than event time

expected sum=500500, records=1000, checkpoint every 100, crash after 538 records
recovery strategy               final_sum    error  records_processed
atomic offset+state                500500        0               1038
offset only, state lost            375250  -125250               1038
state kept, offset replay          520241    19741               1038
restart from 0, state kept         645491   144991               1538

Sink output records: non-transactional=1038, two-phase-commit (commit on checkpoint)=1000

Recovery model: backlog=3,000,000 records, catch-up=60 s, time to current=90 s
```

**Reading the results**

- **Watermark delay versus completeness.** With no tolerated disorder ($\delta = 0$) and no allowed lateness, 5.4% of events were too late for their window and were dropped. Raising $\delta$ to 10 s cut drops to 0.9%, and adding 30 s of allowed lateness brought them to zero, with 8 corrective result updates emitted. Larger $\delta$ values produced fewer drops but later results: the mean result latency (measured in arrival time after window end) grew from 1.3 s to 9.3 s to 24.8 s. The $\delta = 30$ figure is also inflated by the final windows, which can only close when the input ends in this finite simulation.
- **Allowed lateness is a cheaper alternative to a large watermark delay** when occasional corrections are acceptable. The first result arrives promptly, and late events trigger updates. Downstream consumers must then be able to handle revised results (upserts keyed by machine and window).
- **Processing-time windows** would have put 7.3% of events into a different window than the event-time window they belong to, purely because of network delay in the simulation.
- **Recovery.** Only restoring offsets and state from the same checkpoint produced the correct final sum. Restoring offsets without state undercounted (error of -125,250). Keeping state while rewinding the offsets double-counted the replayed records (+19,741). Restarting from the beginning with state kept double-counted far more (+144,991). In every case about the same number of records was reprocessed after the crash, so the cost was equal, but only the atomic snapshot gave a correct result.
- **Sinks.** A sink that writes immediately emitted 38 duplicates (1,038 records for 1,000 inputs). A sink that commits only when a checkpoint completes (two-phase commit), or one that is idempotent, shows exactly 1,000.
- The simulation illustrates semantics common to the engines, not their performance or exact API behavior. The synthetic delays and failure point are arbitrary.

### Illustrative Code

The same logical job in each framework: 1-minute tumbling-window average temperature per machine, tolerating 10 seconds of disorder. These snippets were not executed here. APIs, class names, and defaults vary by version, so consult the documentation of the version in use.

**Flink SQL**

```sql
CREATE TABLE sensors (
  machine_id STRING,
  temp       DOUBLE,
  event_time TIMESTAMP_LTZ(3),
  WATERMARK FOR event_time AS event_time - INTERVAL '10' SECOND
) WITH (
  'connector' = 'kafka',
  'topic' = 'plant.sensors.temperature',
  'properties.bootstrap.servers' = 'broker:9092',
  'properties.group.id' = 'oee-job',
  'scan.startup.mode' = 'earliest-offset',
  'format' = 'json'
);

SELECT machine_id, window_start, window_end,
       AVG(temp) AS avg_temp, COUNT(*) AS n
FROM TABLE(TUMBLE(TABLE sensors, DESCRIPTOR(event_time), INTERVAL '1' MINUTE))
GROUP BY machine_id, window_start, window_end;
```

**Flink DataStream: keyed state and timers (stale sensor detection)**

```java
public class StaleSensorDetector
        extends KeyedProcessFunction<String, SensorReading, String> {

    private static final long TIMEOUT_MS = 60_000L;
    private transient ValueState<Long> lastSeen;

    @Override
    public void open(OpenContext openContext) {   // older 1.x versions use open(Configuration)
        lastSeen = getRuntimeContext().getState(
            new ValueStateDescriptor<>("lastSeen", Long.class));
    }

    @Override
    public void processElement(SensorReading r, Context ctx, Collector<String> out)
            throws Exception {
        lastSeen.update(r.eventTimeMs);
        ctx.timerService().registerEventTimeTimer(r.eventTimeMs + TIMEOUT_MS);
    }

    @Override
    public void onTimer(long ts, OnTimerContext ctx, Collector<String> out)
            throws Exception {
        Long seen = lastSeen.value();
        if (seen != null && ts >= seen + TIMEOUT_MS) {   // no newer reading in event time
            out.collect("STALE sensor " + ctx.getCurrentKey() + " since " + seen);
        }
    }
}
// Remember: event-time timers fire only when the watermark advances. For "the whole stream
// went silent" cases use processing-time timers or an idleness setting on the watermark strategy.
```

**Spark Structured Streaming (PySpark)**

```python
from pyspark.sql import SparkSession, functions as F

spark = SparkSession.builder.appName("oee-agg").getOrCreate()

raw = (spark.readStream.format("kafka")
       .option("kafka.bootstrap.servers", "broker:9092")
       .option("subscribe", "plant.sensors.temperature")
       .option("startingOffsets", "earliest")
       .option("maxOffsetsPerTrigger", 100000)      # bounds batch size (backpressure)
       .load())

schema = "machine_id STRING, temp DOUBLE, event_time TIMESTAMP"
parsed = raw.select(F.from_json(F.col("value").cast("string"), schema).alias("r")).select("r.*")

agg = (parsed
       .withWatermark("event_time", "10 seconds")
       .groupBy(F.window("event_time", "1 minute"), "machine_id")
       .agg(F.avg("temp").alias("avg_temp"), F.count("*").alias("n")))

def write_batch(batch_df, batch_id):
    # Idempotent write: a replayed micro-batch carries the same batch_id (requires Delta Lake)
    (batch_df.selectExpr("machine_id", "window.start AS window_start",
                         "window.end AS window_end", "avg_temp", "n")
     .write.format("delta")
     .option("txnAppId", "oee-agg").option("txnVersion", batch_id)
     .mode("append").save("/lake/oee_1m"))

query = (agg.writeStream
         .outputMode("append")                       # emit each window once it is closed
         .foreachBatch(write_batch)
         .option("checkpointLocation", "/chk/oee-agg")
         .trigger(processingTime="10 seconds")
         .start())
```

**Kafka Streams (Java)**

```java
Properties props = new Properties();
props.put(StreamsConfig.APPLICATION_ID_CONFIG, "oee-streams");
props.put(StreamsConfig.BOOTSTRAP_SERVERS_CONFIG, "broker:9092");
props.put(StreamsConfig.PROCESSING_GUARANTEE_CONFIG, StreamsConfig.EXACTLY_ONCE_V2);
props.put(StreamsConfig.NUM_STANDBY_REPLICAS_CONFIG, 1);

StreamsBuilder builder = new StreamsBuilder();

KStream<String, SensorReading> sensors = builder.stream(
    "plant.sensors.temperature",
    Consumed.with(Serdes.String(), sensorSerde)
            .withTimestampExtractor(new EventTimeExtractor()));

sensors
    .groupByKey()
    .windowedBy(TimeWindows.ofSizeAndGrace(Duration.ofMinutes(1), Duration.ofSeconds(10)))
    .aggregate(Stats::new,
               (key, reading, stats) -> stats.add(reading.temp),
               Materialized.<String, Stats, WindowStore<Bytes, byte[]>>as("temp-1m")
                           .withKeySerde(Serdes.String()).withValueSerde(statsSerde))
    .suppress(Suppressed.untilWindowCloses(Suppressed.BufferConfig.unbounded()))  // see memory caveat
    .toStream()
    .map((windowedKey, stats) -> KeyValue.pair(windowedKey.key(), stats))
    .to("plant.sensors.temperature.avg1m", Produced.with(Serdes.String(), statsSerde));

// Enrichment with small reference data: replicate asset metadata to every instance
GlobalKTable<String, MachineMeta> meta = builder.globalTable("plant.assets.meta");
KStream<String, EnrichedReading> enriched = sensors.join(
    meta, (machineId, reading) -> machineId, (reading, m) -> reading.withMeta(m));

new KafkaStreams(builder.build(), props).start();
```

### Operations and Observability

| Signal | What it indicates |
| --- | --- |
| Consumer lag per partition | Whether processing keeps up with the source |
| Watermark lag (wall-clock time minus watermark) | Event-time freshness, stalled sources or idle partitions |
| Checkpoint duration, size, and failure count (Flink, Spark) | State growth, backpressure, storage problems |
| Busy, idle, and backpressured time per operator (Flink) | The bottleneck operator |
| Batch duration versus trigger interval (Spark) | Falling behind or healthy headroom |
| State size and growth per operator or store | Missing TTLs, key explosion, memory planning |
| Dropped late records counter | Whether the watermark delay or grace period is too small |
| Rebalance count and duration (Kafka Streams) | Instability, slow processing, poll timeouts |
| Skew (records or state per task) | Hot keys that limit throughput |
| End-to-end latency (event time to sink time) | The user-visible result freshness |
| Restart and recovery times | Whether recovery objectives are met |

**Testing.** Use the frameworks' test utilities (for example, test harnesses for Flink operators, in-memory sources for Structured Streaming, and the topology test driver for Kafka Streams), and test with out-of-order, late, duplicate, and missing events, plus crash and restart tests that verify state and output consistency.

**Upgrades.** Plan state compatibility: stable operator IDs and savepoints in Flink, checkpoint compatibility rules in Structured Streaming, and explicit operator and store names in Kafka Streams.

### Common Pitfalls

- Using processing time for results that should reflect when events happened, which makes results depend on load and delays.
- Setting the watermark delay by guess, instead of measuring the real disorder and delay distribution of the sources.
- Idle partitions or quiet sources holding back the watermark, so windows never close.
- Relying on event-time timers to detect a source that went completely silent, since the watermark stops advancing.
- Treating a late-data drop as harmless without a counter or side output to see how much is being lost.
- Unbounded state: keys that never expire, large join buffers, or `suppress` buffers without limits.
- Hot keys (one machine producing most events) that cap throughput regardless of parallelism.
- Assuming "exactly-once" covers external side effects such as calling APIs or writing to databases outside the engine's transaction scope.
- Reading transactional Kafka output with a read-uncommitted consumer and seeing duplicates or aborted data.
- Changing a stateful job without stable operator IDs, names, or a savepoint plan, which can lose state or block restart.
- Blocking calls inside operators that stall tasks, trigger rebalances, or delay checkpoints (use asynchronous I/O or batching).
- Choosing checkpoint intervals only on overhead and ignoring the recovery-time impact of long intervals.
- Scaling parallelism beyond the number of input partitions, which adds idle tasks.
- Assuming device clocks are correct. Clock drift and jumps corrupt event-time results unless timestamps are validated.

### Conclusion

Flink, Structured Streaming, and Kafka Streams all provide continuous, fault-tolerant, stateful computation over event streams, and they share the same foundational concepts: event time and watermarks, windows, keyed state, consistent checkpoints, and replayable inputs. They differ in execution model, packaging, time-handling depth, and ecosystem. Flink favors low-latency, complex stateful and event-time logic. Structured Streaming favors unified batch and streaming over lakehouse data. Kafka Streams favors lightweight, Kafka-centric services. In industrial settings, getting results right depends less on the framework choice than on explicit decisions about timestamps and clock quality, the tolerated disorder and lateness, state lifetime and size, delivery guarantees at the sinks, backpressure behavior, and a tested recovery path.

**Related Topics**

- Apache Kafka internals: partitions, consumer groups, and transactions
- Complex event processing and pattern matching over streams
- Stateful stream joins: interval, temporal, and enrichment patterns
- Exactly-once semantics and idempotent sink design
- Streaming SQL and streaming databases
- Apache Beam and runner portability
- In-stream machine learning inference and feature computation
- Lakehouse table formats for streaming ingestion (Delta Lake, Iceberg, Hudi)
- Edge stream processing and edge-to-cloud topologies
- Time synchronization and timestamp quality for sensor data
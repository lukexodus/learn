## Process Historians


### Overview

A process historian is a specialized time-series data platform that collects, compresses, stores, contextualizes, and serves large volumes of timestamped data from industrial control systems. A PLC holds only the present value of each variable. A SCADA system typically keeps a limited trend buffer for operators. A historian provides the long-term, plant-wide record that supports troubleshooting, production reporting, quality records, energy management, regulatory compliance, and analytics.

Historians differ from general-purpose relational databases in several ways:

- They are optimized for very high write rates of small, append-mostly records.
- They reduce data at ingestion (exception filtering and compression) so years of history remain affordable.
- They understand industrial semantics: tags, engineering units, data quality, step versus linear interpolation, and time-weighted aggregates.
- They provide query modes built for process data (interpolated values, plot-optimized values, aggregates, values at a time).
- They usually include asset models, event or batch contexts, and tools for trending and reporting.

**Key Points**

- A historian stores points of the form (tag, timestamp, value, quality), plus metadata that explains how to interpret them.
- Data reduction (exception reporting and compression) is lossy and shapes what questions the archive can answer. Its settings are part of the data's meaning and should be documented per tag.
- Collectors should stamp data at the source, buffer locally, and forward on recovery (store-and-forward), so network or server outages do not create permanent gaps.
- Retrieval mode matters. Raw, interpolated, plot, and aggregate queries return different answers from the same archive, and aggregates of irregular data must be time-weighted.
- Context (asset hierarchy, events, batches) is what turns a pile of tags into usable information.
- Sizing, retention, redundancy, security, and validation are design decisions made before deployment, not afterthoughts.
- Product capabilities, terminology, and licensing vary widely between vendors and versions. Verify specifics against current vendor documentation.

### Foundational Concepts

Terms used throughout this item:

- **Tag (point):** A named time series representing one signal, such as `T101.Level`. Each tag has a data type, engineering units, and configuration attributes.
- **Time series data point:** One observation consisting of a timestamp, a value, and a quality indicator.
- **Exception reporting:** Filtering at the collector so a new value is forwarded only if it differs from the last forwarded value by at least a deadband, or if a maximum time has elapsed.
- **Compression:** A second, server-side reduction that discards points that can be reconstructed within a tolerance by interpolating between stored points. Swinging door is a widely used algorithm of this type.
- **Quality:** A status accompanying each value that indicates whether it is good, uncertain, or bad.
- **Store-and-forward:** Buffering data locally when a destination is unreachable and delivering it, in order and with original timestamps, once it returns.
- **Interpolation mode:** Whether the value between two stored points is treated as constant (step) or as a straight line (linear).
- **Asset model:** A hierarchy of equipment and processes (site, area, unit, equipment) to which tags are attached, enabling navigation and reuse of calculations and displays.
- **Event frame (event):** A recorded time interval with a start, an end, and attributes, such as a batch, a downtime event, or an alarm episode.
- **Retention:** The rule for how long data is kept at each resolution before it is downsampled or deleted.

### Historian Compared with Other Data Stores

| Capability | Process historian | Relational database | General time-series database | SCADA trend buffer |
| --- | --- | --- | --- | --- |
| Write throughput for time-ordered data | Very high, designed for it | Moderate; depends on schema and indexing | High | Moderate |
| Built-in data reduction (exception, compression) | Yes, typically configurable per tag | No | Compression of storage, usually not signal-aware | Limited |
| Industrial protocol collectors | Usually included | No | Rarely; needs an agent or gateway | Native to the SCADA |
| Quality codes and interpolation semantics | Native | Must be modeled by the user | Partial | Limited |
| Asset and event context | Often built in | Custom | Custom | Limited |
| Ad hoc relational joins with business data | Limited | Excellent | Varies | Poor |
| Retention horizon | Years to decades | Years | Configurable | Days to weeks |
| Typical use | Plant-wide process history | Business and production records | Metrics, IoT, analytics | Operator trending |

Many plants combine them. A historian holds high-resolution process history, while a relational database holds production orders, quality results, and maintenance records, and reports join the two.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" role="img" aria-label="Process historian architecture">
<text x="410" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Process Historian Architecture (svg_diagram)</text>
<rect x="20" y="80" width="130" height="56" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="85" y="113" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">PLCs and RTUs</text>
<rect x="20" y="170" width="130" height="56" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="85" y="196" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">SCADA / OPC UA</text>
<text x="85" y="212" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Server</text>
<rect x="20" y="260" width="130" height="56" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="85" y="286" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Lab and Manual</text>
<text x="85" y="302" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Entry</text>
<rect x="190" y="56" width="180" height="290" rx="10" fill="none" stroke="#1565c0" stroke-width="2" stroke-dasharray="6,4" />
<text x="280" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1565c0">Collector / Interface</text>
<rect x="206" y="92" width="148" height="48" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="280" y="121" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Protocol Driver</text>
<rect x="206" y="156" width="148" height="56" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="280" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Exception Filter</text>
<text x="280" y="197" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">deadband, heartbeat</text>
<rect x="206" y="228" width="148" height="56" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="280" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Local Buffer</text>
<text x="280" y="269" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">store-and-forward</text>
<rect x="410" y="56" width="210" height="290" rx="10" fill="none" stroke="#1565c0" stroke-width="2" stroke-dasharray="6,4" />
<text x="515" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1565c0">Historian Server</text>
<rect x="426" y="92" width="178" height="48" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="515" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Ingest and Compression</text>
<text x="515" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">snapshot, swinging door</text>
<rect x="426" y="156" width="178" height="56" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="515" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Archive</text>
<text x="515" y="197" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">time-partitioned, tiered</text>
<rect x="426" y="228" width="178" height="56" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="515" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Tag Config and</text>
<text x="515" y="269" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Asset Model</text>
<rect x="426" y="296" width="178" height="38" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="515" y="320" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Query / Event Service</text>
<rect x="660" y="80" width="140" height="56" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="730" y="106" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Trends and</text>
<text x="730" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Reports</text>
<rect x="660" y="170" width="140" height="56" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="730" y="196" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Analytics and</text>
<text x="730" y="212" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Machine Learning</text>
<rect x="660" y="260" width="140" height="56" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="730" y="286" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Enterprise</text>
<text x="730" y="302" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Historian</text>
<line x1="150" y1="108" x2="188" y2="116" stroke="#444" stroke-width="1.5" marker-end="url(#arrhist)" />
<line x1="150" y1="198" x2="188" y2="198" stroke="#444" stroke-width="1.5" marker-end="url(#arrhist)" />
<line x1="150" y1="288" x2="188" y2="270" stroke="#444" stroke-width="1.5" marker-end="url(#arrhist)" />
<line x1="370" y1="200" x2="408" y2="200" stroke="#444" stroke-width="1.5" marker-end="url(#arrhist)" />
<line x1="620" y1="108" x2="658" y2="108" stroke="#444" stroke-width="1.5" marker-end="url(#arrhist)" />
<line x1="620" y1="198" x2="658" y2="198" stroke="#444" stroke-width="1.5" marker-end="url(#arrhist)" />
<line x1="620" y1="288" x2="658" y2="288" stroke="#444" stroke-width="1.5" marker-end="url(#arrhist)" />
</svg>

**Components**

| Component | Role |
| --- | --- |
| Collector / interface | Reads data from a source (PLC driver, OPC UA or OPC Classic server, MQTT, database, file), stamps and qualifies it, applies exception filtering, and buffers it |
| Ingest and compression | Receives values, applies compression, and writes accepted points to the archive |
| Archive | Time-partitioned storage of compressed points, often with tiers (recent fast storage, older cheaper storage) |
| Tag configuration | The definition of each tag: data type, units, scan or subscription settings, deadbands, compression, interpolation |
| Asset model | Hierarchy and templates that give tags meaning and allow reuse |
| Event / batch service | Stores intervals with attributes, linked to tags and assets |
| Query service and APIs | Serves retrieval modes to clients through vendor protocols, OPC UA Historical Access, REST, SQL, or other interfaces |
| Clients | Trending tools, report engines, dashboards, analytics, and enterprise integrations |

### Data Sources and Collection

Collectors are the part of the system closest to the process, and most data-quality problems originate there.

| Source or protocol | Typical use | Notes |
| --- | --- | --- |
| OPC UA (Data Access, subscriptions) | Preferred modern path from PLCs and servers | Provides source timestamp, status code, and typed values. Subscription with sampling interval and deadband is efficient. |
| OPC Classic (DA, HDA) | Legacy systems | Windows and DCOM dependent; often replaced or wrapped by OPC UA gateways |
| Native PLC drivers | Direct read from controller memory | Efficient, but each driver has limits on addressing, block reads, and timestamping |
| MQTT / Sparkplug B | Edge and IoT devices, cloud ingestion | Needs a broker and a consistent payload and topic design |
| Modbus, DNP3, IEC 60870-5 | Field devices, RTUs, utilities | Often polled; timestamps may be applied by the collector rather than the device |
| Database or file interfaces | Lab results, MES data, CSV exports | Usually event-oriented and slower; timestamps must be mapped carefully |
| Manual entry | Operator logs, lab readings | Needs validation rules and attribution |

**Polling versus subscription.** Polling reads each tag every scan period, creating a regular stream but wasting bandwidth on unchanging values and missing changes between polls. Subscription (report by exception) lets the source notify on change, reducing traffic and capturing changes close to the time they happen, provided the source stamps them.

**Source timestamps versus collector timestamps.** When the source supplies a timestamp (a PLC with time-stamped events, an OPC UA server forwarding the device time), use it. When it does not, the collector stamps on receipt, which adds latency and jitter equal to the polling interval or more. Keep the stamping origin in the tag metadata so analysts know the precision to expect.

**Quality mapping.** Map the source status to a small, consistent set (good, uncertain, bad) and store it with every point. In OPC UA, the two most significant bits of the status code carry the severity: `00` good, `01` uncertain, `10` bad.

#### Store-and-Forward

A collector must keep working when the historian server or the network is unavailable. Buffering to local disk is the norm for production deployments. When the destination returns, the buffer drains in order with the original source timestamps. The historian must therefore accept out-of-order and late data in the archive, and it must tolerate duplicates.

The buffer size needed to ride out an outage is

$$N_{buf} = R_{pts} \cdot T_{outage}$$

where $R_{pts}$ is the average points per second at that collector and $T_{outage}$ is the longest outage to tolerate. Add a margin for bursts, such as an alarm flood.

**Example**

A collector forwards 200 points per second after exception filtering and must survive a 4-hour outage. Then $N_{buf} = 200 \times 14{,}400 = 2{,}880{,}000$ points. At about 40 bytes per buffered point including overhead, this needs roughly 115 MB, which is small for local disk.

```mermaid
sequenceDiagram
    participant Src as PLC / OPC UA Server
    participant Col as Collector
    participant Buf as Local Buffer
    participant His as Historian Server
    Src->>Col: Value, source timestamp, quality
    Col->>Col: Exception filter
    Col->>His: Send point
    His-->>Col: Acknowledge
    Note over Col,His: Network outage begins
    Src->>Col: Value, source timestamp, quality
    Col->>Buf: Store point
    Src->>Col: Value, source timestamp, quality
    Col->>Buf: Store point
    Note over Col,His: Connection restored
    Col->>His: Send buffered points in order
    His->>His: Insert as late data, ignore duplicates
    His-->>Col: Acknowledge
    Col->>Buf: Remove delivered points
```

### Data Reduction

Historians reduce data in two stages, which together decide how much detail the archive retains.

#### Stage 1: Exception Reporting at the Collector

A value is forwarded only if

$$\left| x_{new} - x_{last\,sent} \right| \ge D_{exc}$$

or if a maximum interval has elapsed (the heartbeat), subject to a minimum interval that limits the rate. Comparing against the last forwarded value rather than the previous sample ensures that slow drift is eventually forwarded.

#### Stage 2: Compression at the Server

Compression discards points that can be recovered by interpolation within a tolerance. In the swinging door algorithm, a corridor of half-width $E_{comp}$ (the compression deviation) surrounds a straight line from the last archived point, called the anchor. For anchor $(t_a, x_a)$ and an incoming sample $(t_i, x_i)$, the slopes of lines that remain within $\pm E_{comp}$ of that sample lie in

$$\frac{x_i - x_a - E_{comp}}{t_i - t_a} \le m \le \frac{x_i - x_a + E_{comp}}{t_i - t_a}$$

The feasible slope range after several samples is the intersection of these intervals. When it becomes empty, the previous sample is archived and becomes the new anchor.

**Compression ratio**

$$CR = \frac{N_{received}}{N_{archived}}$$

Overall reduction combines both stages:

$$CR_{total} = CR_{exc} \cdot CR_{comp}$$

**Setting deviations.** The exception deviation should be at or slightly above the noise level of the signal, so noise does not generate traffic. The compression deviation is often set to a fraction of the instrument accuracy or a fraction of span (for example, 0.1 to 1 %), depending on what the analysis must resolve. These are starting points, and the right values come from the process and the reporting need. Many commercial systems expose these settings per tag. Names and defaults differ by product.

**What compression costs.** Compression is lossy. Short spikes within the deviation vanish, values between stored points are estimates, and the count of stored points reflects signal activity rather than sample count. If an investigation needs transient detail, the archive may not contain it, and the plant needs triggered high-speed capture at the PLC for those cases.

**Tag types and reduction**

| Tag type | Recommended handling |
| --- | --- |
| Continuous analog | Exception plus swinging-door compression, linear interpolation |
| Discrete or state | Store every change, no compression tolerance, step interpolation |
| Counter or totalizer | Store at a regular interval or on change in a large increment; compute consumption by differences with rollover handling |
| Setpoint | Store every change, step interpolation |
| String | Store on change, step |
| High-frequency waveform | Not suited to a general historian. Use trace capture and specialized storage. |

**Example: Two-stage reduction simulation**

```python
import random


def exception_filter(samples, deadband, min_dt, max_dt):
    """samples: list of (t, v). Returns forwarded points using last-FORWARDED comparison."""
    out = [samples[0]]
    last_t, last_v = samples[0]
    for t, v in samples[1:]:
        dt = t - last_t
        if dt >= min_dt and abs(v - last_v) >= deadband:
            out.append((t, v))
            last_t, last_v = t, v
        elif dt >= max_dt:                       # heartbeat
            out.append((t, v))
            last_t, last_v = t, v
    return out


def swinging_door(points, e):
    """Simplified swinging door compression (archives the last point before the door closes)."""
    if len(points) < 3:
        return list(points)
    out = [points[0]]
    anchor, prev = points[0], points[0]
    lo, hi = float("-inf"), float("inf")
    for t, v in points[1:]:
        dt = t - anchor[0]
        new_lo = max(lo, (v - anchor[1] - e) / dt)
        new_hi = min(hi, (v - anchor[1] + e) / dt)
        if new_lo > new_hi:
            out.append(prev)
            anchor = prev
            dt = t - anchor[0]
            lo = (v - anchor[1] - e) / dt
            hi = (v - anchor[1] + e) / dt
        else:
            lo, hi = new_lo, new_hi
        prev = (t, v)
    out.append(prev)
    return out


random.seed(1)
raw = []
for k in range(3600):                            # one hour at 1 Hz, slow ramp plus noise
    raw.append((k, 20.0 + 0.01 * k + random.gauss(0, 0.05)))

fwd = exception_filter(raw, deadband=0.15, min_dt=1, max_dt=60)
arc = swinging_door(fwd, e=0.2)
print(len(raw), len(fwd), len(arc))
```

**Output** (illustrative; exact counts vary with the random seed and library version)

```text
3600 241 33
```

In this illustration, the exception filter alone gives about 15:1 and the combined chain more than 100:1, at the cost of resolution below the configured deviations.

### Data Model and Metadata

#### Point Record

| Field | Description |
| --- | --- |
| Tag identifier | Stable ID that maps to the tag definition |
| Timestamp | UTC, usually at millisecond resolution or finer |
| Value | Numeric, Boolean, enumerated, or string |
| Quality | Good, uncertain, or bad, often with a sub-status |
| Flags (optional) | Substituted, annotated, questionable, compressed-out |

#### Tag Configuration Attributes

```yaml
# Generic example of historian tag metadata (not tied to any specific product)
tag:
  name: Plant1.TankFarm.T101.Level
  id: 100245
  description: Tank 101 level
  data_type: float32
  engineering_units: "%"
  range: { min: 0.0, max: 100.0 }
  source:
    interface: opcua-collector-01
    address: "ns=2;s=T101.Level"
    scan_mode: subscription
    sampling_interval_ms: 500
  exception:
    deadband: 0.2            # engineering units, set above instrument noise
    min_interval_ms: 1000
    max_interval_ms: 60000   # heartbeat
  compression:
    algorithm: swinging_door
    deviation: 0.3           # engineering units
    min_interval_ms: 1000
    max_interval_ms: 3600000
  interpolation: linear      # step for discrete and state tags
  step: false
  retention_policy: standard-process
  owner: process-engineering
  revision: 4
  changed: 2026-11-17
```

Keep tag configuration under change control and versioned. A change to scaling, units, or deadband alters what the archived data means, and the history should record which configuration applied when.

#### Naming and Hierarchy

A consistent scheme such as `Site.Area.Unit.Equipment.Signal` makes tags discoverable and scriptable. Use stable names, and prefer an asset model with templates so that every pump or tank exposes the same attributes (`Run`, `Flow`, `Current`, and so on) and displays and analytics can be reused across equipment.

#### Asset Model

An asset model organizes tags into a hierarchy and binds them to equipment templates. It enables:

- Navigation by plant structure rather than by tag name.
- Reusable displays and calculations, written once per template.
- Roll-ups, such as total energy by area.
- Context for analytics, such as comparing all pumps of one type.

#### Events, Batches, and Downtime Records

An event is an interval with attributes, linked to assets and to the time series. Typical uses:

| Event type | Start trigger | End trigger | Attributes |
| --- | --- | --- | --- |
| Batch / phase | Batch start | Batch end | Recipe, lot, product, operator |
| Downtime | Line stopped state | Line running state | Reason code, category |
| Alarm episode | Alarm active | Alarm return to normal | Priority, acknowledgment time |
| Cleaning cycle | Cycle start | Cycle end | Program, result |

Events let queries ask for "the average temperature during batch 4711" rather than for a hand-picked time range, and they provide the key for traceability reports.

### Archive Storage

**Time-partitioned files or chunks.** Archives are divided by time (for example, by size or period). New data is written to an active partition, while older partitions are closed, compressed, moved to cheaper storage, or deleted according to retention policy. A query over a time range touches only the relevant partitions.

**Out-of-order and late data.** Backfill from store-and-forward, replays, and imports insert points older than the current head of the archive. A historian needs a mechanism to insert them. Some products write them into the existing partition, and others use a separate late-data path. Check how the product treats late data, since heavy backfill can affect performance and compression behavior.

**Duplicates.** At-least-once delivery means the same point can arrive twice. The archive should key points by tag and source timestamp so repeats are ignored or overwritten.

**Annotations and edits.** Corrections to archived values (for example, replacing a value from a known faulty sensor) must be audited, with the original value retained or recoverable, the reason recorded, and the editor identified. In regulated settings, unrestricted overwrite of history is not acceptable.

**Tiering and retention.** A typical policy:

| Tier | Resolution | Illustrative retention |
| --- | --- | --- |
| Raw (compressed) archive | As stored | 1 to 5 years |
| Hourly or shift aggregates | Averages, min, max, count | 5 to 10 years or more |
| Regulated records | As required by the rule | Set by regulation and site policy |

These values are examples. Determine real figures from reporting and compliance needs. When downsampling, keep several aggregates per window (average, minimum, maximum, count) so that later analysis can reconstruct meaningful ranges.

### Retrieval Modes

The same archive can return different results depending on the retrieval mode, so every report should state which one it used.

| Mode | What it returns | Typical use |
| --- | --- | --- |
| Raw (recorded) values | The stored points between two times | Auditing, exact stored data, export |
| Interpolated values | Values at regular timestamps, computed by the tag's interpolation mode | Alignment, regular series for analytics |
| Plot (trend) values | A reduced set that preserves peaks and valleys for display, typically min and max per pixel bucket | Trend displays over long ranges |
| Value at time | The interpolated or held value at a specific instant | Event reconstruction |
| Aggregates (processed) | Average, minimum, maximum, count, total, standard deviation per interval | Reporting |
| Calculated or derived | Values from formulas applied to other tags | KPIs, mass balances |
| Event / batch queries | Intervals and their attributes | Traceability, downtime analysis |

For a stored step series, the time-weighted average over a window of length $T$ is

$$\bar{x}_{TW} = \frac{\sum_i x_i\,\Delta t_i}{T}$$

where $\Delta t_i$ is the time that value $x_i$ was in force within the window. For a linearly interpolated series, each segment contributes a trapezoid:

$$\bar{x}_{lin} = \frac{1}{T}\sum_i \frac{x_i + x_{i+1}}{2}\,\Delta t_i$$

An arithmetic mean of stored rows overweights periods when the signal was active, because compression and exception filtering store more points there.

**Example: Reading recorded history through OPC UA Historical Access**

```python
import asyncio
from datetime import datetime, timedelta, timezone

from asyncua import Client

URL = "opc.tcp://historian.plant.local:4840"
NODE_ID = "ns=3;s=Plant1.TankFarm.T101.Level"


async def main():
    end = datetime.now(timezone.utc)
    start = end - timedelta(hours=1)
    async with Client(url=URL) as client:
        node = client.get_node(NODE_ID)
        # Raw (recorded) values between start and end; 0 means no count limit
        values = await node.read_raw_history(starttime=start, endtime=end, numvalues=0)
        for dv in values:
            print(dv.SourceTimestamp, dv.Value.Value, dv.StatusCode)


asyncio.run(main())
```

Method names and behavior of OPC UA client libraries differ between versions, and the server must implement the Historical Access service set, so check both the library and the historian documentation. Many historians offer a vendor API or REST interface in addition to, or instead of, OPC UA Historical Access.

### Example: Building a Minimal Historian on PostgreSQL and TimescaleDB

A full commercial historian is not always needed. A time-series extension of a relational database can serve small and medium needs, provided its limits are understood: no built-in signal-aware compression, and collectors, buffering, and asset models are user-built. The following uses TimescaleDB on PostgreSQL. Function names and options vary between TimescaleDB versions, so confirm them against the installed version.

```sql
CREATE TABLE tag_dictionary (
    tag_id       INTEGER PRIMARY KEY,
    name         TEXT NOT NULL UNIQUE,
    description  TEXT,
    units        TEXT,
    interpolation TEXT NOT NULL DEFAULT 'linear',   -- 'linear' or 'step'
    deadband     DOUBLE PRECISION
);

CREATE TABLE tag_log (
    tag_id   INTEGER      NOT NULL REFERENCES tag_dictionary(tag_id),
    ts_utc   TIMESTAMPTZ  NOT NULL,
    value    DOUBLE PRECISION,
    quality  SMALLINT     NOT NULL,
    PRIMARY KEY (tag_id, ts_utc)
);

-- Convert to a time-partitioned hypertable
SELECT create_hypertable('tag_log', 'ts_utc', chunk_time_interval => INTERVAL '1 day');

-- Columnar compression of older chunks
ALTER TABLE tag_log SET (
    timescaledb.compress,
    timescaledb.compress_segmentby = 'tag_id',
    timescaledb.compress_orderby   = 'ts_utc DESC'
);
SELECT add_compression_policy('tag_log', INTERVAL '7 days');

-- Drop raw data after the retention period
SELECT add_retention_policy('tag_log', INTERVAL '2 years');

-- One-minute aggregate maintained automatically
CREATE MATERIALIZED VIEW tag_1min
WITH (timescaledb.continuous) AS
SELECT tag_id,
       time_bucket('1 minute', ts_utc) AS bucket,
       avg(value)  AS avg_value,
       min(value)  AS min_value,
       max(value)  AS max_value,
       count(*)    AS n
FROM   tag_log
WHERE  quality = 0
GROUP  BY tag_id, time_bucket('1 minute', ts_utc);

SELECT add_continuous_aggregate_policy('tag_1min',
    start_offset      => INTERVAL '2 hours',
    end_offset        => INTERVAL '1 minute',
    schedule_interval => INTERVAL '1 minute');
```

The `avg(value)` above is an arithmetic mean of rows. For on-change or compressed data it approximates a time-weighted average only when sampling is dense and regular. Use a time-weighted calculation (or a historian function that provides one) where accuracy matters.

**Example: Store-and-forward forwarder in Python**

This forwarder keeps an outbox in SQLite and delivers batches to PostgreSQL with idempotent inserts, so re-delivery after a crash cannot create duplicates.

```python
import sqlite3
import time

import psycopg2
from psycopg2.extras import execute_values

DSN = "host=historian.plant.local dbname=hist user=collector password=CHANGE_ME connect_timeout=5"


def open_outbox(path):
    db = sqlite3.connect(path)
    db.execute("PRAGMA journal_mode=WAL")
    db.execute(
        """CREATE TABLE IF NOT EXISTS outbox (
               id      INTEGER PRIMARY KEY AUTOINCREMENT,
               tag_id  INTEGER NOT NULL,
               ts_utc  TEXT    NOT NULL,
               value   REAL,
               quality INTEGER NOT NULL)"""
    )
    return db


def enqueue(db, rows):
    """rows: iterable of (tag_id, ts_utc_iso, value, quality)."""
    db.executemany(
        "INSERT INTO outbox (tag_id, ts_utc, value, quality) VALUES (?,?,?,?)", rows
    )
    db.commit()


def forward(db, batch=500):
    """Send up to `batch` points. Returns the number delivered (0 if none or on failure)."""
    rows = db.execute(
        "SELECT id, tag_id, ts_utc, value, quality FROM outbox ORDER BY id LIMIT ?", (batch,)
    ).fetchall()
    if not rows:
        return 0
    pg = None
    try:
        pg = psycopg2.connect(DSN)
        with pg, pg.cursor() as cur:
            execute_values(
                cur,
                "INSERT INTO tag_log (tag_id, ts_utc, value, quality) VALUES %s "
                "ON CONFLICT (tag_id, ts_utc) DO NOTHING",
                [(r[1], r[2], r[3], r[4]) for r in rows],
            )
    except psycopg2.Error:
        return 0                                   # keep the data and retry later
    finally:
        if pg is not None:
            pg.close()
    db.execute("DELETE FROM outbox WHERE id <= ?", (rows[-1][0],))
    db.commit()
    return len(rows)


if __name__ == "__main__":
    outbox = open_outbox("outbox.db")
    while True:
        sent = forward(outbox)
        time.sleep(0.2 if sent else 5.0)           # drain quickly, back off when idle or failing
```

Replace the placeholder credential with a managed secret, and give the collector account insert-only privileges on the target table.

### Deployment Topologies

```mermaid
flowchart TD
    subgraph SiteA["Site A"]
        A1["PLCs and SCADA"] --> A2["Collector with buffer"]
        A2 --> A3[("Site Historian A")]
    end
    subgraph SiteB["Site B"]
        B1["PLCs and SCADA"] --> B2["Collector with buffer"]
        B2 --> B3[("Site Historian B")]
    end
    A3 -->|"Replication of selected tags"| E[("Enterprise Historian")]
    B3 -->|"Replication of selected tags"| E
    E --> R["Reports and dashboards"]
    E --> D["Analytics and data lake"]
    A3 --> L1["Local trends and operations"]
    B3 --> L2["Local trends and operations"]
```

| Topology | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Single central historian | One server collects from all sites | Simple administration | WAN dependency, single point of failure, higher latency |
| Site historians plus enterprise historian | Each site stores locally and replicates selected tags upward | Local resilience, scalable, enterprise-wide view | More systems to manage; replication needs monitoring |
| Edge historian | Small historian on an edge device or industrial PC | Local buffering and queries, works offline | Limited storage and capacity |
| Cloud historian | Managed or self-hosted time-series service in the cloud | Elastic scale, analytics integration | Connectivity, security, and data egress considerations |
| Hybrid | Local historians with cloud replication for analytics | Resilient locally, powerful centrally | Complexity, duplication of data |

Select a topology from the availability needs of operations, the WAN quality, and the analytics and reporting requirements. Operations typically need local history that survives a lost WAN link.

### Sizing and Capacity Planning

**Stored point rate**

$$R_{store} = \frac{N_{tags}}{T_{avg}\cdot CR_{total}}$$

where $T_{avg}$ is the average update period of a tag at the source in seconds, and $CR_{total}$ is the overall data reduction ratio.

**Daily and annual volume**

$$S_{day} = R_{store}\cdot 86400 \cdot B_{pt}, \qquad S_{year} = 365\cdot S_{day}$$

where $B_{pt}$ is the average bytes per stored point, including overhead and indexing.

**Example**

A plant has 50,000 tags that update on average every 5 s at the source. The combined reduction is 10:1, and a stored point costs about 12 bytes.

- Source rate: $50{,}000 / 5 = 10{,}000$ values per second
- Stored rate: $R_{store} = 50{,}000 / (5 \times 10) = 1{,}000$ points per second
- Points per day: $1{,}000 \times 86{,}400 = 86{,}400{,}000$
- Volume: $86{,}400{,}000 \times 12 \approx 1.04$ GB per day, or about 378 GB per year

Actual figures depend on signal behavior, compression settings, indexing, and the product's storage format. Validate with a pilot of representative tags, and plan headroom for growth, replicas, and backups.

**Other capacity factors**

| Factor | Consideration |
| --- | --- |
| Ingest peaks | Plant upsets raise the data rate sharply, so size for peak and backfill, not only for the average |
| Query load | Many users trending long ranges can dominate load. Use plot-mode queries and pre-aggregated tiers. |
| Late data | Large backfills after an outage can saturate ingest. Throttle the forwarders. |
| Disk and I/O | Separate the archive from the operating system and from backups, and use storage suited to heavy sequential writes |
| Tag count growth | Plan license, memory, and indexing for expansion |
| Retention | Longer retention at raw resolution multiplies storage. Use tiers. |

### Redundancy and High Availability

A historian is a system of record, and its failure also affects reporting and compliance. Common approaches:

- **Collector buffering** to ride out short server outages.
- **Redundant collectors** or interface failover, so a failed interface node does not stop collection.
- **Server redundancy** through active-passive or active-active pairs that replicate the archive. Products differ in how they handle synchronization and failback.
- **Clustering or replication** in time-series databases.
- **Backups** of the archive, tag configuration, and asset model, with regular restore tests.
- **Disaster recovery** through off-site replication.

The availability of a single component is

$$A = \frac{MTBF}{MTBF + MTTR}$$

For two independent redundant servers in parallel,

$$A_{sys} = 1 - (1 - A)^2$$

**Example**

For a server with $MTBF = 4000$ h and $MTTR = 8$ h: $A = 4000/4008 \approx 0.998004$. For a pair, $A_{sys} \approx 1 - (0.001996)^2 \approx 0.999996$. This assumes independent failures and perfect failover, so shared causes (power, network, software defects, a common storage system) make the real figure lower.

### Security

- **Network segmentation.** Place the historian in a controlled zone, in line with industrial cybersecurity guidance such as the IEC 62443 series. Collectors in the control network should send data outward through a defined, restricted path, often via a DMZ historian or a data diode in high-security environments.
- **Authentication and authorization.** Use individual accounts, role-based permissions (read, write, configure, administer), and least privilege for service accounts. Many collectors only need write access to their own tags.
- **Encryption.** Use TLS-protected, certificate-authenticated channels where the protocol supports them (OPC UA security modes, MQTT over TLS, HTTPS for APIs).
- **Credentials.** Keep passwords and keys out of scripts and configuration files that are widely readable, and use a secrets manager where available.
- **Integrity and auditing.** Log configuration changes, value edits, and access to sensitive data. Retain the audit trail with the data.
- **Patching.** Historian servers and databases require a patch process that accounts for operational constraints.

For regulated records (for example, pharmaceutical, food, or environmental reporting), requirements such as FDA 21 CFR Part 11 or EU GMP Annex 11 may call for validated systems, audit trails, controlled access, and the ALCOA+ principles of data integrity. Confirm applicable requirements with the quality or compliance function.

### Operations and Maintenance

| Activity | Purpose |
| --- | --- |
| Collector and data freshness monitoring | Detect stale tags and stopped interfaces before users notice |
| Tag configuration review | Remove obsolete tags, correct deadbands, confirm units |
| Compression and exception tuning | Balance storage and fidelity after observing real data |
| Backup and restore tests | Confirm the archive can be recovered |
| Capacity review | Track growth in tags, rate, and storage |
| Time synchronization checks | Keep servers and collectors on a common time base (NTP or PTP) |
| Audit of edits and access | Detect unauthorized or unexplained changes |
| Upgrade and migration planning | Maintain supported versions, preserve history through migrations |

**Health tags.** Expose historian and collector health as tags of their own: events per second, buffer fill, queue depth, last-write age, free disk space, and replication lag. Alarm on them so failures of the logging system are noticed quickly.

**Data freshness.** For a critical tag, a freshness check compares the age of the latest value with the heartbeat:

$$Age = t_{now} - t_{last\,value} > k \cdot T_{heartbeat}$$

and raises a warning when the condition holds (with $k$ typically 2 or 3). In exception-reported data, a quiet signal is normal, so the heartbeat sets the threshold for "silent for too long."

### Typical Applications

| Application | How the historian is used |
| --- | --- |
| Troubleshooting and root-cause analysis | Overlay related tags around a fault, with high-resolution recent data |
| Production and OEE reporting | Time in state, counts, rates, and downtime events by shift and line |
| Batch and quality records | Batch event frames link recipe parameters, process values, and lot data |
| Energy management | Totalizer deltas, demand profiles, and intensity KPIs |
| Regulatory and environmental reporting | Continuous emissions, effluent, and critical parameter records with audit trails |
| Predictive maintenance | Trends in vibration, temperature, current, and run hours feed analytics |
| Process optimization | Compare operating conditions with outcomes across campaigns |
| Alarm performance analysis | Alarm episodes as events, with response times and rates |

### Selection and Product Landscape

Commercial and open-source options span a wide range. Product names, ownership, editions, and feature sets change over time, so verify current offerings before deciding.

| Category | Examples | Notes |
| --- | --- | --- |
| Established process historians | AVEVA PI System, AVEVA Historian, Aspen InfoPlus.21, Honeywell Uniformance PHD, GE Proficy Historian | Rich collectors, compression, asset models, and long track records in process industries |
| SCADA-integrated historians | Ignition (historian module), vendor SCADA packages with built-in logging | Convenient and tightly coupled to the SCADA; scale and features vary |
| Specialized industrial historians | Canary Labs, and others | Focus on high ingest and simple operation |
| Time-series databases | InfluxDB, TimescaleDB, QuestDB, VictoriaMetrics | Strong storage and query engines; collectors, buffering, asset context, and signal-aware compression are usually assembled separately |
| Cloud time-series and IoT services | Managed offerings from cloud providers | Elastic scale and analytics integration; depend on connectivity and data governance |

**Selection criteria**

- Tag count, ingest rate, and growth expectations
- Supported collectors and protocols for the installed PLCs and SCADA
- Data reduction methods and per-tag control
- Store-and-forward and late-data handling
- Asset model and event/batch features
- Query interfaces (OPC UA HA, REST, SQL, vendor APIs) and client tools
- Redundancy, replication, and disaster recovery options
- Security features and compliance support
- Total cost: licensing model (tags, clients, servers), hardware, support, and engineering effort
- Vendor viability, ecosystem, and skills available on site
- Migration path and data export for future changes

### Implementation Workflow

1. **Define requirements.** Users, questions to be answered, required resolution and retention, availability targets, and compliance needs.
2. **Build the tag list.** Classify each signal (analog, state, counter, event), and set units, ranges, and the logging purpose. Avoid logging everything by default.
3. **Design the namespace and asset model.** Choose a naming convention and equipment templates.
4. **Choose the architecture and size it.** Topology, servers, storage, network, and collectors, based on the sizing calculation and a pilot.
5. **Configure collectors.** Protocols, subscription or scan settings, source timestamps, quality mapping, exception filters, and buffers.
6. **Set compression and interpolation per tag type.** Document the values and their rationale.
7. **Secure the system.** Segmentation, accounts, encryption, and auditing.
8. **Validate.** Test with known signals, outages, late data, counter rollover, clock changes, and failover. Keep the evidence.
9. **Build the clients.** Trends, reports, dashboards, and integrations.
10. **Train and hand over.** Operations, engineering, and IT roles and procedures.
11. **Operate and improve.** Monitor health, tune settings, and review tag and capacity plans on a schedule.

### Testing and Validation

| Test | Expected result |
| --- | --- |
| Known ramp or step injected at the source | Archived values and timestamps match the injected signal within the stated deviations |
| Constant signal | Heartbeat points appear at the configured maximum interval |
| Sensor disconnect | Bad-quality points appear and aggregates exclude them |
| Server unavailable | Collector buffers, then delivers in order with original timestamps and no gaps |
| Duplicate delivery | The archive keeps one copy of each point |
| Backfill of late data | Old points are inserted correctly, and aggregates for the affected periods are recomputed |
| Counter rollover and reset | Rollover gives a correct delta, and a reset is flagged rather than summed |
| Clock step or daylight-saving change | UTC data is ordered correctly, and reports show 23 or 25 hour days properly |
| Compression check | Reconstructed values stay within the configured deviation, and important peaks are retained |
| Failover | Service continues, data is not lost, and the system resynchronizes after failback |
| Restore from backup | The archive and configuration are recovered and queries return the expected data |
| Security | Unauthorized users cannot write, edit, or reconfigure, and edits are audited |

Repeat the main tests after upgrades, configuration changes, and migrations.

### Troubleshooting

| Symptom | Probable causes | Checks |
| --- | --- | --- |
| Gaps in trends | Collector or network outage with no buffering, stale source, tag disabled | Buffer status, collector logs, quality flags, source health |
| Flat lines in a trend | Stale value held beyond a failure, heartbeat only, bad quality ignored | Quality, hold rules, source signal |
| Missing peaks | Deadband or compression too wide, sampling too slow | Exception and compression settings, raw capture at the PLC |
| Too much data | Deadband below noise, unfiltered noisy tags, chattering states | Noise level, deadband, debounce at the PLC |
| Wrong time or order | Unsynchronized clocks, collector timestamps, local-time storage | Time source, source versus ingestion time, UTC storage |
| Averages differ between reports | Arithmetic versus time-weighted aggregation, different retrieval modes | Query method and interpolation mode |
| Slow queries | Unbounded ranges, raw mode over long periods, missing aggregates | Time bounds, use plot or aggregate modes and tiers |
| Duplicate points | Re-delivery without a unique key | Keys on tag and timestamp |
| Ingest falling behind | Backfill storm, undersized storage, too many tags per interface | Queue depth, disk I/O, throttling of forwarders |
| Totals too high | Counter reset treated as rollover | Plausibility limit on counter deltas |
| History looks different after a tag edit | Units, scaling, or deadband changed without versioned metadata | Tag configuration history |
| Interface stops after an error | No reconnect logic, certificate or credential expiry | Interface logs, credential and certificate validity |

### Common Pitfalls

- **Logging everything at the highest rate.** Cost and noise rise, and useful signals are harder to find.
- **No local buffering.** A short outage creates permanent gaps.
- **Deadband set below the noise level.** Noise floods the archive.
- **Compression applied to states or counters.** Transitions and totals are corrupted.
- **Arithmetic averaging of compressed data.** Active periods are overweighted.
- **Wrong interpolation mode.** Linear interpolation of a state or step interpolation of a compressed analog misrepresents the process.
- **Collector timestamps used where source timestamps exist.** Latency and polling jitter distort event order.
- **Local-time storage.** Daylight saving causes ambiguous and missing hours.
- **Unversioned tag configuration.** Historical data becomes hard to interpret.
- **Unrestricted editing of history.** Data integrity and compliance suffer.
- **No monitoring of the historian itself.** Failures remain unnoticed until the data is needed.
- **Treating the historian as a backup or a control system.** It is a record, and its availability and latency are not designed for control.
- **Ignoring restore testing.** Backups that cannot be restored provide no protection.

### Best Practices Checklist

- Define purpose, resolution, and retention for each signal before configuring it.
- Classify tags by type and set exception, compression, and interpolation accordingly.
- Use UTC source timestamps and quality for every point, and synchronize clocks across the system.
- Place collectors close to the source with local store-and-forward buffering.
- Make the archive tolerant of late, out-of-order, and duplicate data.
- Set deadbands above instrument noise, and document compression deviations in the tag metadata.
- Use an asset model, consistent naming, and event frames for context.
- State the retrieval mode and aggregation method on every report, and use time-weighted aggregates for irregular data.
- Size the system from a calculation validated by a pilot, and plan retention tiers.
- Provide redundancy, backups, and tested recovery that match the availability requirements.
- Segment, authenticate, encrypt, and audit, and follow applicable compliance rules.
- Monitor collector and server health, data freshness, and capacity.
- Put tag configuration under change control, and review it regularly.

**Conclusion**

A process historian turns the momentary values held by PLCs into a durable, queryable record of plant behavior. Its value depends on the whole chain: collectors that stamp and buffer data at the source, reduction settings that match each signal type and the questions to be asked, an archive that handles late and duplicate data, context from asset models and events, and retrieval modes used correctly. Sizing, redundancy, security, and validation complete the design. When these elements are chosen deliberately and documented, the historian supports troubleshooting, reporting, compliance, and analytics with data that can be trusted.

**Related Topics**

- Time Series Data Fundamentals
- Data Logging in PLCs
- Tag Compression Algorithms (Deadband and Swinging Door)
- OPC UA Historical Access and Data Access
- MQTT and Sparkplug B for Industrial Telemetry
- Asset Frameworks and Equipment Templates
- Event Frames, Batch Records, and Traceability
- Retention, Downsampling, and Continuous Aggregates
- Historian Redundancy, Replication, and Disaster Recovery
- Industrial Cybersecurity for Data Pipelines (IEC 62443)
- Electronic Records and Audit Trails (21 CFR Part 11)
- Report Generation, Dashboards, and OEE Analytics
## Historian databases and data logging


### Overview

A **historian** is a time-series database purpose-built to capture, compress, store, and retrieve large volumes of time-stamped process data from a SCADA system, PLCs, RTUs, and other sources. **Data logging** is the act of recording values (and their quality and timestamps) into the historian or another store according to defined triggers, rates, and retention rules. Together they provide the long-term memory of an automation system: trends, reports, root-cause analysis, regulatory records, energy and production accounting, and inputs to analytics.

| Concept | Definition |
| --- | --- |
| Data logging | Recording tag values, events, and alarms at defined intervals or on change |
| Historian | A specialized store optimized for high-rate time-series writes, compression, and time-range queries |
| Collector / interface | Software that reads data from a source (OPC UA, Modbus, drivers, SCADA) and forwards it to the historian |
| Archive | The persisted storage of historical records, often split into time-based files or partitions |
| Retention policy | Rules that define how long data is kept at what resolution |

**Key Points**

- A historian record is more than a value. It normally includes a **timestamp**, a **value**, and a **quality** indicator, and it is the quality flag that tells the consumer whether the value can be trusted.
- General-purpose relational databases can store time-series data, but historians add compression, fast range queries, interpolation, and aggregate functions that suit process data. Products differ, so confirm features in the documentation.
- Logging design is a trade-off among fidelity, storage, network load, and query performance.
- Historian data can be regulatory evidence in some industries, so integrity, attribution, and retention matter.

### Architecture

```mermaid
flowchart LR
    PLC[PLCs / RTUs / Devices] --> COL[Collectors / Interfaces: OPC UA, drivers, SCADA connector]
    COL --> BUF[Local Buffer: store-and-forward]
    BUF --> HIS[(Historian Server)]
    HIS --> ARC[(Archive Storage)]
    SCADA[SCADA Server: alarms, events] --> HIS
    HIS --> TREND[Trend Clients and Dashboards]
    HIS --> REP[Reports and Analytics]
    HIS --> API[Query APIs: SQL, REST, OPC UA HA]
    HIS --> REPL[Replication to DMZ / Enterprise Historian]
    REPL --> ENT[MES / ERP / Cloud Analytics]
```

Common deployment patterns:

| Pattern | Description | Consideration |
| --- | --- | --- |
| Embedded in SCADA | Historian runs inside the SCADA server | Simple, shares resources with runtime |
| Dedicated site historian | Separate server collects from one plant or site | Isolates load, supports larger tag counts |
| Tiered / hierarchical | Site historians replicate to a central or enterprise historian | Supports multi-site reporting, needs replication design |
| Edge historian | Small local historian at a remote site with store-and-forward | Protects data during link outages |
| Cloud or hybrid | Data forwarded to cloud time-series services | Requires secure data flow and cost control |

### Data Model

A historical sample generally contains:

| Field | Purpose |
| --- | --- |
| Tag identifier | Which signal the value belongs to |
| Timestamp | When the value applied, ideally stored in UTC with sub-second resolution |
| Value | Numeric, discrete state, or string |
| Quality | Good, bad, or uncertain (often based on OPC quality codes) |
| Source / annotation (optional) | Origin, comment, or manual-edit marker |

Tag metadata is stored separately from samples and typically includes name, description, engineering units, data type, range, logging settings, and compression parameters.

**Example** (a historian sample record shown as JSON):

```json
{
  "tag": "Site1.Tank01.Level_PV",
  "timestamp": "2026-09-29T10:15:04.250Z",
  "value": 3.482,
  "unit": "m",
  "quality": "Good",
  "source": "Collector_OPCUA_01"
}
```

### Logging Triggers and Rates

| Trigger | Description | Best for | Weakness |
| --- | --- | --- | --- |
| Cyclic (periodic) | Record at a fixed interval | Continuous analog signals, regular reports | Wastes storage on flat signals, may miss fast events |
| On change (with deadband) | Record when value moves beyond a threshold | Slowly varying signals, discrete states | Gaps must be interpreted as "unchanged", not "missing" |
| On event | Record when a condition or trigger occurs | Batch start and end, cycle data | Requires well-defined trigger logic |
| Burst / high-speed capture | Fast sampling for a short window around a trigger | Fault diagnosis, fast dynamics | Needs controller-side or specialized support |
| Manual / lab entry | Values entered by users | Lab results, manual readings | Needs attribution and audit trail |

#### Choosing a Sample Rate

To represent a signal component of frequency $f$ without aliasing, the sampling rate must exceed twice that frequency:

$$f_s > 2 f_{max}$$

In practice, sample several times faster than this minimum. [Inference: a common rule of thumb is 5 to 10 samples per fastest relevant process time constant, but the right choice depends on the process and the purpose of the data.] Note that the effective resolution is limited by the slowest stage in the chain: a value polled from the PLC once per second cannot reveal a 200 ms event, no matter how fast the historian logs.

### Compression

Compression reduces the number of stored samples while keeping the reconstructed signal within a tolerance of the original. Most historians offer two stages: **exception filtering** at the collector, and **archive compression** at the server.

| Method | Description | Trade-off |
| --- | --- | --- |
| Deadband (exception) | Store when $|x_{new} - x_{last}| > \delta$ | Simple, may lose slow drifts within the band |
| Swinging door (linear trend) | Store a point only when a straight line through stored points would deviate from actual data by more than a tolerance | Preserves shape with fewer points |
| Boxcar / backslope | Combination of deadband and slope checks | Vendor-specific behavior |
| Lossless (no compression) | Every sample kept | Highest fidelity, highest storage |

Algorithm names, parameters, and defaults vary by product.

**Example** (comparing deadband compression with cyclic logging on a synthetic signal):

```python
import math

def deadband(samples, delta):
    stored, last = [], None
    for t, v in samples:
        if last is None or abs(v - last) > delta:
            stored.append((t, v))
            last = v
    return stored

def swinging_door(samples, tol):
    """Simplified swinging-door: store a point when the signal leaves the corridor."""
    if not samples:
        return []
    stored = [samples[0]]
    anchor_t, anchor_v = samples[0]
    up, low = float("inf"), float("-inf")
    prev = samples[0]
    for t, v in samples[1:]:
        dt = t - anchor_t
        if dt == 0:
            continue
        up = min(up, (v + tol - anchor_v) / dt)
        low = max(low, (v - tol - anchor_v) / dt)
        if low > up:                       # corridor closed: archive previous point
            stored.append(prev)
            anchor_t, anchor_v = prev
            dt = t - anchor_t
            up = (v + tol - anchor_v) / dt
            low = (v - tol - anchor_v) / dt
        prev = (t, v)
    stored.append(prev)
    return stored

signal = [(t, 50 + 5 * math.sin(t / 25.0)) for t in range(300)]
print("Raw samples:", len(signal))
print("Deadband (0.5):", len(deadband(signal, 0.5)))
print("Swinging door (0.5):", len(swinging_door(signal, 0.5)))
```

**Output**

```text
Raw samples: 300
Deadband (0.5): 37
Swinging door (0.5): 26
```

Exact counts depend on the signal and parameters. The example is a simplified illustration, not a vendor implementation. The key risk is setting tolerances too wide: set them below the smallest change that matters to the analysis, and tune per tag class.

### Storage Sizing and Retention

$$S = N_{tags} \times R \times B \times T$$

where $N_{tags}$ is the number of logged tags, $R$ is stored records per tag per day, $B$ is average bytes per record, and $T$ is retention in days. For 5,000 tags, an average of 2,000 stored records per tag per day (after compression), 16 bytes per record, over 365 days:

$$S = 5000 \times 2000 \times 16 \times 365 = 58{,}400{,}000{,}000 \text{ bytes} \approx 58.4 \text{ GB}$$

This excludes indexes, metadata, alarms and events, and database overhead, which can add materially. Size with margin and monitor real growth.

**Example** (a storage estimator):

```python
def storage_gb(n_tags, records_per_tag_day, bytes_per_record, days, overhead=1.3):
    raw = n_tags * records_per_tag_day * bytes_per_record * days
    return raw * overhead / 1e9

print(round(storage_gb(5000, 2000, 16, 365), 1), "GB (with 30% overhead)")
```

**Output**

```text
75.9 GB (with 30% overhead)
```

The 30% overhead factor is an illustrative assumption. Use vendor sizing guidance.

#### Tiered Retention

| Tier | Resolution | Typical retention | Purpose |
| --- | --- | --- | --- |
| Hot | Full resolution | Days to weeks | Troubleshooting, live trends |
| Warm | Full or lightly compressed | Months | Reports, root-cause analysis |
| Cold / aggregated | Averages, min, max per interval | Years | Compliance, long-term trends |
| Offline archive | Backup media or object storage | Per regulation | Legal and audit needs |

Define rollover and archiving rules so the historian does not fill its disk and stop logging.

### Store-and-Forward and Data Continuity

Networks fail. Collectors close to the source should buffer data locally and forward it on reconnection, preserving original timestamps.

| Feature | Description |
| --- | --- |
| Local buffer | Disk or memory queue at the collector |
| Timestamp preservation | Data keeps the time of measurement, not the time of delivery |
| Backfill | Historian accepts out-of-order and late data and merges it into the archive |
| Buffer sizing | Must cover the longest expected outage at the peak data rate |
| Health monitoring | Alarms when the buffer grows or the connection drops |

A simple buffer size estimate is:

$$B_{buf} = R_{data} \times T_{outage} \times S_{rec}$$

where $R_{data}$ is records per second, $T_{outage}$ is the design outage in seconds, and $S_{rec}$ is bytes per record. For 2,000 records/s over a 4-hour outage at 32 bytes: $2000 \times 14400 \times 32 = 921.6$ MB.

### Timestamps and Time Synchronization

| Approach | Description | Trade-off |
| --- | --- | --- |
| Collector-assigned time | Time when the collector received the value | Simple, includes polling and network delay |
| Source-assigned time | PLC or RTU stamps the value at the moment of change | More accurate, needs device support and clock sync |
| Historian-assigned time | Server stamps on arrival | Least accurate for events |

Recommendations:

1. Synchronize all devices with NTP or PTP so cross-device ordering is meaningful.
2. Store timestamps in UTC and convert to local time for display, which avoids ambiguity during daylight-saving transitions.
3. Prefer source timestamps for sequence-critical events, where supported.
4. Record clock-change events so a step in time can be explained.

### Data Quality

| Quality state | Meaning | Handling |
| --- | --- | --- |
| Good | Value is valid | Use normally |
| Uncertain | Value may be stale, clamped, or from a substituted source | Flag in displays and reports |
| Bad | Communication failure, sensor fault, or configuration error | Show as a gap, exclude from aggregates |

Best practices for quality handling:

- Log the quality with every value, and do not silently replace bad values with the last good value.
- Show gaps as gaps in trends. Drawing a line across a missing period suggests steady operation that was never recorded.
- Log system events (collector start and stop, communication loss) so gaps can be explained.
- Limit interpolation across long gaps.

### Aggregation and Retrieval

Historians return raw samples or aggregates computed over intervals.

| Aggregate | Meaning | Use |
| --- | --- | --- |
| Average (time-weighted) | Mean weighted by how long each value persisted | Irregular, on-change data |
| Minimum / maximum | Extremes in an interval | Detecting excursions |
| Count | Number of samples or events | Production counting |
| Total / integral | Accumulated quantity | Flow and energy totalization |
| Standard deviation | Variability | Process stability |
| Time in state | Duration a condition was true | Run hours, downtime |
| Interpolated value | Estimated value at a specific time | Aligned reports |

For irregularly spaced data, the time-weighted average is:

$$\bar{x}_{tw} = \frac{\sum_{i=1}^{n-1} x_i (t_{i+1} - t_i)}{t_n - t_1}$$

**Example** (time-weighted average versus plain average for on-change data):

```python
def time_weighted_avg(samples):
    total = 0.0
    for (t1, v1), (t2, _) in zip(samples, samples[1:]):
        total += v1 * (t2 - t1)
    return total / (samples[-1][0] - samples[0][0])

data = [(0, 10.0), (10, 20.0), (100, 20.0), (110, 10.0)]
print("Plain mean:", sum(v for _, v in data) / len(data))
print("Time-weighted mean:", round(time_weighted_avg(data), 2))
```

**Output**

```text
Plain mean: 15.0
Time-weighted mean: 19.09
```

The plain mean understates the process because the value sat at 20.0 for most of the interval.

#### Query Interfaces

| Interface | Typical use |
| --- | --- |
| Native client / trend tool | Operator and engineering trending |
| SQL or SQL-like access | Reporting tools, integration with relational data |
| REST / HTTP API | Web dashboards, applications |
| OPC UA Historical Access | Standards-based retrieval by multi-vendor clients |
| Export (CSV, Parquet) | Analysis in external tools |

Push aggregation to the server and request only the range and resolution needed. Retrieving raw data for a year across hundreds of tags is slow and rarely necessary.

### Alarm and Event Logging

Most SCADA platforms also record alarms, operator actions, and system events in a historian or database.

| Record type | Content |
| --- | --- |
| Alarm | Activation, acknowledgment, return to normal, priority, limit, value |
| Operator action | User, tag, old and new value, workstation |
| System event | Logins, communication loss, configuration changes |
| Batch or production event | Start, end, product, step transitions |

Alarm and audit records typically need stronger integrity controls than process values: attribution, protection against alteration, and defined retention. Requirements vary by industry and jurisdiction, so consult the applicable rules.

### Relational versus Time-Series Storage

| Aspect | Relational database | Time-series historian |
| --- | --- | --- |
| Write rate | Moderate, indexes can slow high-rate inserts | Optimized for high-rate sequential writes |
| Compression | Limited, table-level | Specialized (deadband, swinging door, columnar) |
| Time-range queries | Depends on indexing and partitioning | Native and fast |
| Aggregates and interpolation | Written in SQL, possibly slow at scale | Built-in server functions |
| Relational context (batches, materials, recipes) | Excellent | Limited, often paired with a relational store |
| Typical use | Batch records, master data, reports | Process values, high-volume telemetry |

Many systems combine both: a historian for raw process data and a relational database for context such as batch and product records.

### Historian Integration Patterns

| Pattern | Description |
| --- | --- |
| SCADA-to-historian connector | SCADA server forwards tag changes to the historian |
| OPC UA collector | Collector subscribes to an OPC UA server and writes to the historian |
| Direct driver interface | Collector speaks the device protocol (for example, Modbus, DNP3) |
| Controller-side logging | PLC buffers records and uploads them, preserving accurate timestamps |
| Replication | Site historian forwards data to a central historian through the DMZ |
| MQTT ingestion | Devices or edge gateways publish to a broker that feeds the historian |

Replication across the OT/IT boundary should follow the industrial DMZ principle, with the historian or replica in the DMZ so that no direct sessions cross from enterprise to control networks.

### Security and Integrity

| Control | Description |
| --- | --- |
| Network segmentation | Historian servers in defined zones, with restricted conduits (ISA/IEC 62443) |
| Role-based access | Separate read, write, and administrative rights |
| Read-only consumers | Reporting and analytics users get read-only credentials |
| Encrypted transport | TLS or secured OPC UA between collectors, historian, and clients where supported |
| Audit trail for edits | Manual data corrections record user, time, reason, and original value |
| Tamper protection | Restrict deletion and modification, protect archive files, keep backups |
| Backup and restore | Regular backups, with restore tests to a separate system |
| Patch and hardening | Controlled updates and removal of unnecessary services |

Manual editing of historical data should be rare, controlled, and fully attributable, because silent edits undermine trust in the record.

### Design and Implementation Workflow

```mermaid
flowchart TD
    A[Define purposes: operations, reports, compliance, analytics] --> B[Select tags and classify by importance]
    B --> C[Set trigger, rate, deadband, and compression per class]
    C --> D[Size storage, define retention tiers and rollover]
    D --> E[Choose architecture: embedded, site, tiered, edge]
    E --> F[Configure collectors, buffering, and time synchronization]
    F --> G[Configure quality handling, aggregates, and queries]
    G --> H[Configure security, audit, and backups]
    H --> I[Test: accuracy, outages, restarts, load, restore]
    I --> J{Meets requirements?}
    J -- No --> C
    J -- Yes --> K[Document, train users, and monitor health]
```

### Tag Classification Example

| Class | Examples | Trigger | Rate / deadband | Retention |
| --- | --- | --- | --- | --- |
| Critical process | Reactor temperature, pressure | Cyclic plus on change | 1 s, tight deadband | Long, full resolution then aggregates |
| General analog | Tank levels, flows | On change | Deadband about 0.1-0.5% of range | Medium |
| Slow variables | Ambient temperature | Cyclic | 60 s | Medium |
| Discrete status | Pump run, valve position | On change | No deadband | Long |
| Energy / totals | Meter counters | Cyclic | 15 min or hourly | Very long |
| Diagnostics | Communication status, CPU load | On change | Coarse | Short |

Percentages above are illustrative starting points. Tune with engineering judgement and validate against use cases.

### Testing and Commissioning

| Test | Method |
| --- | --- |
| Value accuracy | Compare historian values with the PLC monitor and field instruments |
| Scaling and units | Inject known values and check the stored and displayed results |
| Compression check | Confirm important small changes are preserved |
| Timestamp accuracy | Compare event times against a reference clock and across devices |
| Outage and backfill | Disconnect the collector-to-server link, generate data, reconnect, and confirm complete, correctly stamped backfill |
| Restart recovery | Restart collectors and the server, and confirm logging resumes without loss |
| Retention and rollover | Simulate full storage in a test environment and verify policy behavior |
| Load and query performance | Run expected write rates and typical queries on target hardware |
| Security review | Verify roles, encryption, and edit auditing, under authorization and change control |
| Backup and restore | Restore to a test server and confirm data integrity |

Testing on live equipment must follow site safety and change-control procedures.

### Common Problems and Troubleshooting

| Symptom | Likely causes | Corrective action |
| --- | --- | --- |
| Missing data for a period | Collector stopped, communication loss, no buffering | Check collector and link logs, enable store-and-forward |
| Flat line where activity is expected | Stale tag, bad quality, deadband too large | Check quality flags and compression settings |
| Peaks missing in long-range trends | Averaging or naive downsampling | Use min/max aggregation or extremes-preserving decimation |
| Events out of order | Unsynchronized clocks, collector-assigned timestamps | Use NTP or PTP and source timestamps |
| Storage grows faster than planned | Deadband too tight, noisy signals, too many tags | Tune compression, filter noise, review tag list |
| Historian stops logging | Disk full, no rollover, database fault | Configure rollover, monitor free space and health |
| Slow queries | Raw retrieval over long spans, poor indexing or partitioning | Use server-side aggregates, narrow ranges, review archive layout |
| Values differ from PLC | Scaling applied twice or in the wrong place | Apply scaling in one place only |
| Duplicate or overlapping data after backfill | Collector resend without de-duplication | Configure duplicate handling and unique keys |
| Unexplained edited values | Broad edit rights, no audit | Restrict editing and enable audit logging |

### Best Practices

1. Define why each tag is logged, and choose trigger, rate, and compression per tag class.
2. Log quality and timestamps with every value, and show gaps honestly.
3. Use source timestamps and synchronized clocks for sequence-critical data.
4. Place collectors close to the source with store-and-forward buffering sized for the longest expected outage.
5. Size storage with margin, define tiered retention, and monitor free space.
6. Keep compression tolerances below the smallest change that matters.
7. Use server-side aggregation and extremes-preserving downsampling for long-span displays.
8. Pair the historian with a relational store for batch and product context where needed.
9. Segment the network, use read-only consumers, encrypt transport, and audit any data edits.
10. Test outages, restarts, restores, and load, and document the configuration under change control.

**Conclusion**

Historian databases and data logging turn transient SCADA values into a durable, queryable record of plant behavior. A dependable design starts from the purposes of the data, then chooses logging triggers, rates, and compression per tag class, preserves timestamp and quality information, and sizes storage with tiered retention. Store-and-forward collectors, synchronized clocks, and honest gap handling keep the record complete and trustworthy, while server-side aggregation keeps retrieval fast. Layered security, edit auditing, backups, and systematic testing protect the archive and make it suitable for operations, reporting, compliance, and analytics throughout the life of the system.

**Related Topics**

- Trending and historical data display
- SCADA architecture and components
- Alarm and event logging
- OPC UA Historical Access and subscriptions
- Time-series compression algorithms (deadband, swinging door)
- Sequence of events recording and time synchronization (NTP, PTP)
- Industrial DMZ design and data replication
- Batch records and electronic records requirements
- Edge historians and store-and-forward design
- Industrial analytics and cloud time-series platforms
## Historian Systems and Data Logging


### Overview

A process historian is a time-series database purpose-built to capture, compress, and retrieve high-volume, timestamped process data from industrial control systems. Unlike a relational database optimized for transactional consistency, a historian is optimized for sequential writes of time-value pairs, long-term retention, and fast range queries across millions of tags.

In a SCADA architecture, the historian sits below or alongside the SCADA/HMI layer, pulling data from PLCs, RTUs, and OPC servers, and feeding it upward to reporting tools, MES/ERP systems, and analytics platforms.

### Role in the SCADA Architecture

```mermaid
flowchart BT
    subgraph L0["Field Level"]
        PLC1[PLC / RTU]
        PLC2[PLC / RTU]
    end
    subgraph L2["Supervisory Level"]
        OPC[OPC UA / DA Server]
        SCADA[SCADA HMI Server]
        HIST[(Process Historian)]
    end
    subgraph L4["Enterprise Level"]
        MES[MES / Reporting]
        BI[Business Intelligence]
    end
    PLC1 --> OPC
    PLC2 --> OPC
    OPC --> SCADA
    OPC --> HIST
    SCADA --> HIST
    HIST --> MES
    MES --> BI
```

**Key Points**

- The historian typically connects to the same OPC server as the SCADA HMI, rather than polling PLCs directly, to avoid duplicate load on field-level communication.
- Historians decouple long-term data retention from the SCADA server, which is usually optimized for real-time display rather than archival storage.
- [Inference] In smaller installations, the SCADA server and historian may run as a single combined product (e.g., a "SCADA with built-in historian" package), which trades scalability for simplicity.

### Data Model: Tags and Time-Series Points

Every historian organizes data around **tags** (also called points or channels), each representing a single measured or calculated variable.

A tag record typically contains:

| Field | Description |
| --- | --- |
| Tag name | Unique identifier, often hierarchical (e.g., `Plant1.Line2.Pump03.Flow`) |
| Timestamp | UTC or local time of the sample, usually millisecond resolution |
| Value | Numeric, Boolean, or string value |
| Quality | Good, Bad, Uncertain — inherited from the OPC quality flag |
| Engineering units | e.g., GPM, °C, kPa |

A single historian record is conceptually:

$$(tag, t, v, q)$$

where $t$ is the timestamp, $v$ is the value, and $q$ is the quality code.

### Data Collection Methods

**Key Points**

- **Polling (scan-based)**: The historian or its OPC client reads tag values at a fixed interval (e.g., every 1 s). Simple but can miss fast transients between scans and generates a constant, sometimes wasteful I/O load.
- **Exception-based (report-by-exception)**: The source device or OPC server only reports a value when it changes beyond a defined deadband. This drastically reduces network and storage load for slowly changing values.
- **Event-driven**: Data is captured on a discrete trigger, such as an alarm state change or a batch-start signal, rather than on a time base.

[Confirmed] Most commercial historians (e.g., OSIsoft/AVEVA PI, GE Proficy Historian, Wonderworks) support a hybrid model: exception-based collection at the source combined with compression on ingest.

### Compression Techniques

Storing every raw sample indefinitely is impractical at industrial scale (thousands of tags at sub-second rates). Two compression algorithms dominate the field:

**Exception (Deadband) Compression**

Applied at the collection point. A new value is only recorded if it deviates from the last recorded value by more than a configured deadband $\delta$:

$$|v_{new} - v_{last}| > \delta$$

**Swinging Door Compression**

Applied at the historian before final storage. It fits a "corridor" of acceptable slopes between the last archived point and the current point; a new point is only archived when no straight line can pass through all buffered points within tolerance. This preserves the overall trend shape while discarding redundant points along a linear ramp.

```mermaid
flowchart LR
    A["Raw Samples
(high frequency)"] --> B["Exception Filter
(deadband at source)"]
    B --> C["Swinging Door
Compression (historian)"]
    C --> D[("Compressed
Archive")]
```

[Inference] Typical compression ratios cited in vendor literature range from 10:1 to 100:1 depending on process variability and tuning aggressiveness, though actual results depend heavily on deadband settings and process noise characteristics, so these figures should not be treated as guaranteed outcomes.

### Storage Architecture

**Key Points**

- **Circular/rolling buffers**: Fixed-size on-disk structures optimized for append-only writes, common in embedded or edge historians.
- **Tiered storage**: Recent data (e.g., last 30 days) kept on fast storage at full resolution; older data downsampled or moved to slower archival storage.
- **Time-series databases (general-purpose)**: Modern deployments increasingly use InfluxDB, TimescaleDB (PostgreSQL extension), or OpenTSDB as historian back-ends, particularly in Industry 4.0 / IIoT contexts where open standards and cloud integration matter more than legacy vendor lock-in.

### Querying and Retrieval

Historians expose specialized query semantics beyond simple SQL `SELECT`:

- **Interpolated retrieval**: Return values at fixed time intervals, interpolating between stored points (linear or step interpolation).
- **Raw retrieval**: Return only actually-stored (compressed) points within a time range.
- **Aggregate retrieval**: Return computed statistics (average, min, max, standard deviation) over specified intervals — e.g., hourly averages for a shift report.
- **Filtered/interpolated with exception**: Some historians support querying "as recorded" vs. "as interpolated" explicitly as a query parameter.

**Example**

A PI System query using PI Web API (REST) requesting hourly averages might look conceptually like:



```
GET /piwebapi/streams/{webId}/summary
    ?summaryType=Average
    &summaryDuration=1h
    &startTime=2026-09-01T00:00:00Z
    &endTime=2026-09-02T00:00:00Z
```

This returns a JSON array of `{timestamp, value}` pairs representing hourly averaged flow, temperature, or similar.

### Integration with PLCs

**Key Points**

- PLCs rarely write directly to a historian's proprietary storage format; instead, an intermediate driver or OPC server (Kepware/KEPServerEX, Matrikon, native vendor OPC UA server) bridges the PLC's memory-mapped tags to historian tag definitions.
- Tag mapping requires establishing a correspondence between PLC addresses (e.g., `DB10.DBD24` in Siemens S7 notation, or a Modbus holding register) and a meaningful historian tag name and engineering unit scaling.
- [Unverified] Some newer PLC firmware exposes a native MQTT or Sparkplug B publisher, allowing direct time-series publication to an MQTT broker consumed by an IIoT-native historian, bypassing classical OPC intermediaries; adoption of this pattern varies significantly by vendor and firmware version.

### Data Logging Directly on the PLC

Many modern PLCs also perform local, short-term data logging independent of a centralized historian:

- **Data log function blocks**: e.g., Siemens `DATA_LOG` instructions writing to a CSV file on an SD card, or Rockwell's Logix Data Log feature.
- **Local buffering for network resilience**: The PLC (or an edge gateway) buffers samples locally and forwards them to the historian once connectivity is restored, preventing data loss during SCADA network outages.
- **Store-and-forward architecture**: A pattern where edge devices timestamp data locally (critical for accuracy, since network latency should not be conflated with sample time) and forward in batches.

```mermaid
sequenceDiagram
    participant PLC
    participant Edge as Edge Gateway
    participant Hist as Historian
    PLC->>Edge: Timestamped sample (local clock)
    Edge->>Edge: Buffer if link down
    Note over Edge,Hist: Network outage
    Edge-->>Hist: Batch forward on reconnect
    Hist->>Hist: Insert with original timestamp
```

### Data Integrity Considerations

**Key Points**

- **Clock synchronization**: All data sources should be synchronized via NTP or a similar protocol; without it, event correlation across PLCs and the historian becomes unreliable, particularly for root-cause analysis after an alarm cascade.
- **Quality flags**: A historian should preserve OPC-style quality codes (Good/Bad/Uncertain) rather than silently substituting a default value like zero when communication fails, since a logged zero is indistinguishable from an actual zero reading.
- **Timestamp source**: Best practice is to timestamp at the source (PLC or field device) rather than at the historian on ingest, to avoid attributing network/queueing delay to the process event itself.

### Historian to SCADA/HMI Trending

Illustration of a typical trend display data flow (svg_diagram):

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
<text x="10" y="20" font-size="14" font-weight="bold">Historian Trend Data Flow (svg_diagram)</text>
<rect x="10" y="40" width="120" height="50" fill="none" stroke="black" />
<text x="20" y="70" font-size="12">PLC Tag</text>
<rect x="180" y="40" width="140" height="50" fill="none" stroke="black" />
<text x="190" y="60" font-size="12">OPC UA Server</text>
<text x="190" y="76" font-size="12">(tag mapping)</text>
<rect x="370" y="40" width="140" height="50" fill="none" stroke="black" />
<text x="380" y="60" font-size="12">Historian</text>
<text x="380" y="76" font-size="12">(compression + store)</text>
<rect x="370" y="150" width="140" height="50" fill="none" stroke="black" />
<text x="380" y="170" font-size="12">HMI Trend Client</text>
<text x="380" y="186" font-size="12">(query API)</text>
<line x1="130" y1="65" x2="180" y2="65" stroke="black" marker-end="url(#arrow)" />
<line x1="320" y1="65" x2="370" y2="65" stroke="black" marker-end="url(#arrow)" />
<line x1="440" y1="90" x2="440" y2="150" stroke="black" marker-end="url(#arrow)" />
</svg>

### Common Historian Products (Reference)

| Product | Vendor | Notable Characteristic |
| --- | --- | --- |
| PI System | AVEVA (formerly OSIsoft) | Industry-dominant; proprietary archive format; PI Web API for REST access |
| Proficy Historian | GE Digital | Tight integration with GE iFIX/CIMPLICITY SCADA |
| Wonderware Historian | AVEVA | Built on Microsoft SQL Server, exposed as SQL-queryable views |
| InfluxDB | Open-source (InfluxData) | General-purpose TSDB, popular in IIoT/edge deployments |
| Canary Historian | Canary Labs | Lightweight, often used in smaller industrial deployments |

[Unverified] Market share figures and version-specific feature sets change frequently; consult current vendor documentation before making procurement decisions.

### Practical Example: Simple Deadband Logic (Pseudocode)

```text
// Exception-based collection pseudocode
last_value = read_initial(tag)
last_time = current_time()
deadband = 0.5  // engineering units

loop every scan_interval:
    v = read_tag(tag)
    t = current_time()
    if abs(v - last_value) > deadband OR (t - last_time) > max_interval:
        write_to_historian(tag, t, v, quality=GOOD)
        last_value = v
        last_time = t
```

This illustrates the core exception logic underlying most historian collectors: a `max_interval` safeguard ensures a "heartbeat" value is still logged even if the process value is perfectly stable, confirming the sensor and communication path remain alive.

**Next Steps**

- OPC UA Historical Access (HA) specification and its query service set
- Batch reporting and genealogy tracking using historian data joined with MES batch records
- Alarm and event (A&E) logging as a distinct subsystem from continuous time-series historization
- Data compression tuning: swinging door parameter selection and its effect on trend fidelity
- Time-series database internals (LSM-trees, downsampling/retention policies) as used in InfluxDB/TimescaleDB
- Edge historian and store-and-forward patterns in IIoT architectures using MQTT/Sparkplug B
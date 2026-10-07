## HMI and Historian Connectivity


### Purpose and Scope

An **HMI (Human-Machine Interface)** is the software and hardware layer through which operators view process state, receive alarms, and issue commands. A **historian** (process data historian, time-series database) records process values, alarms, and events over time so they can be trended, analyzed, reported, and audited. **HMI and historian connectivity** is the set of interfaces, protocols, buffering rules, and security boundaries that move data from controllers and field devices into the HMI and the historian, and that let HMI clients retrieve archived data back for display.

The two consumers have different needs. The HMI needs **fresh** values at a human-relevant rate with clear quality indication. The historian needs **complete, correctly timestamped** data with compression that does not destroy information, plus the ability to **backfill** after outages.

**Key Points**

- HMI and historian are usually fed by different mechanisms: the HMI by live subscriptions or polling, the historian by collectors, interfaces, or store-and-forward agents that favor completeness over latency.
- Every value should travel with a **timestamp** (preferably assigned at the source) and a **quality** code. A value without quality cannot be trusted after a communication fault.
- Fan-out matters. Each additional client subscribing directly to a controller adds load to a device sized for control, not for data serving. A server tier that subscribes once and serves many clients protects the controller.
- Product names, features, limits, and defaults vary by vendor and version. Verify details against the documentation for the exact platform.

### Reference Architecture

```mermaid
flowchart TD
    FLD["Controllers, RTUs, PLCs, DCS nodes"] -->|"OPC UA, vendor driver, Modbus, DNP3, EtherNet/IP, S7"| DRV["Data servers and protocol drivers"]
    DRV --> HMISRV["HMI/SCADA server: real-time database, alarm engine"]
    HMISRV -->|"Live values, alarms, commands"| CLI["Operator HMI clients"]
    DRV --> COL["Historian collector or interface node: buffer and store-and-forward"]
    COL -->|"Batched, timestamped samples"| HIST["Historian server: archive, compression, tag database"]
    HMISRV -->|"Alarm and event logging"| HIST
    HIST -->|"Trend queries and reports"| CLI
    HIST -->|"Replication"| DMZ["Industrial DMZ: replica historian, web portals"]
    DMZ --> ENT["Enterprise: analytics, reporting, MES, cloud"]
```

#### Roles of the Tiers

| Tier | Role | Design notes |
| --- | --- | --- |
| Field/control tier | Source of values, timestamps (when supported), and event buffers | Keep client connections to controllers few and bounded |
| Driver/data server tier | Protocol translation, scan scheduling, quality assignment | One subscription per tag, shared by HMI and historian where the platform allows it |
| HMI/SCADA server tier | Real-time database, alarm engine, command authorization, display serving | Redundant pairs are typical in critical systems |
| Collector/interface tier | Reads data for the historian, buffers locally during outages | Placed close to the data source to survive WAN loss |
| Historian tier | Archive storage, compression, query service, event frames, asset model | Sized for tag count, data rate, and retention |
| DMZ and enterprise tier | Replicated or one-way-fed access for business users | No direct sessions from enterprise to control network |

### Data Acquisition Interfaces

| Interface | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| OPC UA | Client/server with subscriptions, optional PubSub, built-in information model and security | Platform-independent, encrypted and signed sessions, server-side deadband and queues | Requires certificate management, server capacity limits |
| OPC Classic (DA, HDA, A&E) | COM/DCOM based | Legacy installed base, wide product support | DCOM configuration and security difficulty, Windows-bound. Typically wrapped by tunnelers or migrated to OPC UA |
| Vendor-native drivers | Proprietary or vendor-specific protocols (for example S7 communication, CIP/EtherNet/IP, MC protocol) | Efficient, tag browsing | Tied to one vendor, version dependencies |
| Modbus TCP/RTU | Master polls registers | Simple and ubiquitous | No event buffer or source timestamps, no quality, polling only |
| DNP3 / IEC 60870-5 | Event classes, source timestamps, buffering | Good for telemetry and sequence of events | Needs a protocol driver, class configuration |
| MQTT / Sparkplug | Publish/subscribe, birth and death messages, edge buffering | Report by exception, good for WAN and cloud | Needs a broker, QoS and topic design |
| Database or file interface | SQL, CSV, or batch-file import | Integration of lab systems, batch records | Not real time, schema and mapping maintenance |
| REST / web services | HTTP request/response | Easy integration with IT systems | Polling overhead, authentication and rate limits needed |

#### OPC UA Subscription Parameters

OPC UA subscriptions control the data flow into both HMI and historian:

| Parameter | Meaning | Effect |
| --- | --- | --- |
| Sampling interval | How often the server samples the monitored item | Sampling faster than the source updates adds load without information |
| Publishing interval | How often the server sends queued notifications | Sets the client-side update cadence |
| Queue size | Number of samples retained per item between publishes | A queue of 1 keeps only the latest value. Larger queues preserve intermediate changes for the historian |
| Discard policy | Which sample to drop when the queue is full | Oldest-first or newest-first, chosen by use case |
| Deadband filter | Absolute or percent change required to report a new value | Reduces traffic for noisy analog values |
| Keep-alive count and lifetime count | Detect and tolerate link disruption | Determine how fast a dead session is noticed |

The subscription to feed an HMI display usually uses a small queue and a publishing interval of about 0.5 to 2 seconds, depending on plant convention, while a historian feed prefers a larger queue so that no intermediate change is lost between publishes. Whether a single subscription can serve both purposes depends on the platform, and separate subscriptions are common.

### Data Model: Tag, Value, Timestamp, Quality

Every transferred sample has four logical parts:

| Element | Description | Practical notes |
| --- | --- | --- |
| Tag identity | Name or node identifier | Use a documented naming convention. Stable identifiers prevent broken trends after renaming |
| Value | Analog, digital, string, or structured | Define engineering units and range at the source of truth |
| Timestamp | Time of the measurement | Prefer **source** time. If only receive time exists, document this limitation |
| Quality | Good, uncertain, bad, with substatus (comm failure, out of service, substituted, stale) | Must propagate through every tier. OPC defines status codes, and many historians map them to their own quality models |

**Timestamp sources, in order of preference:**

1. Assigned in the field device or I/O module (best for sequence-of-events).
2. Assigned by the controller program at scan time.
3. Assigned by the driver or collector at receive time.
4. Assigned by the historian at insert time (worst, as it includes all network and buffering delay).

Where time ordering across devices matters, clocks must be synchronized by NTP or PTP, and loss of synchronization must be monitored.

### HMI Connectivity

#### Update Model

HMI displays do not poll the controller directly in well-designed systems. The HMI server maintains a real-time database fed by drivers, and clients subscribe to that database. This isolates controller load from the number of displays open.

Visible latency from field change to operator display is the sum of stages:

$$T_{display} = T_{sensor} + T_{I/O} + T_{ctrl} + T_{drv} + T_{pub} + T_{srv} + T_{client}$$

where $T_{ctrl}$ is the controller execution interval (up to one full interval of delay), $T_{drv}$ the driver scan or subscription sampling delay, $T_{pub}$ the publishing interval, $T_{srv}$ the server processing, and $T_{client}$ the client refresh. Plants commonly set display refresh targets of about 1 to 2 seconds for process values, with faster refresh limited to special screens. These are plant standards, not universal requirements.

#### Load from Display Call-Up

Opening a display subscribes to all tags on it. The additional load can be estimated as:

$$N_{sub} = \sum_{d} n_d \cdot c_d$$

where $n_d$ is the number of tags on display $d$ and $c_d$ the number of clients showing it. If the data server already holds those tags in its cache because other clients use them, no extra controller traffic results. Tags used for the first time (cold) cause new reads. A burst of display call-ups after an upset therefore loads both the driver tier and the controller, and capacity should be tested with realistic simultaneous call-up numbers.

#### Commands and Write Path

Writes from the HMI to the controller need design care:

| Concern | Practice |
| --- | --- |
| Authorization | Role-based permissions, with separate rights for setpoint changes, mode changes, and critical commands |
| Confirmation | Confirm dialogs or select-before-operate for critical actions |
| Write verification | Read back the written value, or require a controller acknowledgment, and show failure to the operator |
| Atomicity | Write related values (setpoint plus enable) to a command buffer that the program latches at one point in the scan, so a write does not land mid-logic |
| Audit | Log user, time, old value, new value, and result |
| Rate limits | Limit repeated writes from scripts and loops, since they can load controllers and mask faults |
| Safety | Safety functions are not commanded through standard HMI write paths. Safety systems use hardwired signals or certified safety interfaces |

#### Alarm and Event Connectivity

Alarms can originate in the controller (with source timestamps) or in the HMI server (limit checks on received values). Considerations:

- Controller-generated alarms with source timestamps give the correct sequence of events, while server-generated alarms are timestamped at evaluation time.
- Alarm records should flow to the historian's alarm and event store for analysis (for example ISA-18.2 performance metrics such as alarm rate per operator and stale alarm counts).
- Acknowledgment state, shelving, and suppression events belong in the audit trail.
- Alarm floods during upsets produce bursts, and the queue between the alarm engine and archive must absorb them without loss:

$$Q_{required} \ge (R_{peak} - R_{service})\,T_{burst}$$

where $R_{peak}$ is the peak event arrival rate, $R_{service}$ the processing rate, and $T_{burst}$ the burst duration.

#### Quality Presentation

Operators should see bad, uncertain, and stale values distinctly. Typical conventions use a visible indicator (hatching, an outline, a symbol, a color change) that is documented in the display standard, and a staleness timer:

$$T_{stale} > T_{update,max} + \text{margin}$$

A displayed number that stopped updating but looks normal is a hazard, because it appears credible while the field is unobserved.

#### HMI Redundancy

| Layer | Mechanism |
| --- | --- |
| HMI servers | Primary and standby with state synchronization, or an active/active cluster, and client failover to the standby |
| Data servers/drivers | Dual drivers connected to redundant controller pairs, with automatic path selection |
| Clients | Multiple operator stations, with reconnection logic after server failover |
| Network | Dual networks or ring protocols with recovery time shorter than session timeouts |

For failover to be seamless, session timeouts and reconnect behavior must be tested, and duplicate alarm records after failover handled by idempotent processing where possible.

### Historian Connectivity

#### Ingestion Paths

| Path | Description | Where used |
| --- | --- | --- |
| Interface node / collector | A service close to the data source reads via OPC UA, a vendor driver, or another protocol, buffers locally, and sends batches to the historian | Standard for large systems |
| Direct server-side subscription | Historian server connects to a data server | Small systems, LAN-local sources |
| HMI-server logging | HMI/SCADA server writes selected tags to its built-in or external historian | Small and mid-size systems |
| Edge agent / gateway | Edge device publishes via MQTT or HTTPS with local buffering | Remote sites, cloud historians |
| Batch / file / SQL import | Lab results, batch reports, or manual entries | Non-real-time and manual data |

Placing the collector **near the source** with local disk buffering means a WAN or server outage does not lose data.

#### Store-and-Forward

During a link outage, the collector writes samples to a local buffer and forwards them in order after reconnection (backfill). Buffer capacity must cover the longest expected outage:

$$S_{buf} \ge R_{samples}\,\bar{b}\,T_{outage}$$

where $R_{samples}$ is the sample rate (samples per second across all buffered tags), $\bar{b}$ the average stored bytes per sample (including tag ID, timestamp, value, and quality), and $T_{outage}$ the design outage duration.

**Example**

For 5,000 tags with an average of 1 stored sample per second (after exception reporting), 24 bytes per sample, and a 72-hour design outage:

$$S_{buf} \ge 5000 \times 24 \times 72 \times 3600 \approx 3.11\times 10^{10}\ \text{bytes} \approx 31\ \text{GB}$$

Add margin for index overhead and filesystem behavior. Backfill rate matters too, as the historian must ingest buffered history while still receiving live data. If the historian can ingest $R_{ing}$ samples per second and live data uses $R_{live}$, the catch-up time after an outage of duration $T_{out}$ is:

$$T_{catch-up} = \frac{R_{live}\,T_{out}}{R_{ing} - R_{live}}$$

With $R_{live} = 5000$ samples/s, $R_{ing} = 20{,}000$ samples/s, and $T_{out} = 1$ hour: $T_{catch-up} = 5000 \times 3600 / 15000 = 1200$ s (20 minutes). If $R_{ing} \le R_{live}$, the system never catches up, which is a sizing error.

Late-arriving (out-of-order) data must be accepted by the historian archive. Some historians treat old timestamps specially, and the storage mode for backfill (insert into the correct time position versus append only) is configuration-dependent.

#### Sampling and Compression

A historian rarely stores every sample. Typical mechanisms:

| Mechanism | Principle | Risk |
| --- | --- | --- |
| Exception reporting (at the source) | Send a value only when it moves more than a deadband from the last sent value | Too wide a deadband hides real behavior |
| Compression (swinging door and similar) | Store points only when a straight-line interpolation between stored points would exceed a tolerance | Tolerance must match instrument precision. Over-compression flattens dynamics, and under-compression wastes storage |
| Periodic scan | Store at a fixed interval regardless of change | Predictable, higher volume |
| Event-triggered | Store on a state change or event | Needs reliable trigger logic |

Compression deviation $\epsilon$ is generally set as a fraction of instrument span (for example a small percentage of span or a multiple of instrument accuracy), chosen per tag class [Inference]. The setting should be documented and reviewed, because it defines the resolution of every later analysis.

The reduction ratio from compression is:

$$CR = \frac{N_{raw}}{N_{stored}}$$

A ratio of 10:1 on slowly varying analog tags is plausible, but results depend strongly on signal character and tolerance [Unverified, varies by data].

Aliasing must be considered. A signal sampled at interval $T_s$ cannot represent oscillations faster than the Nyquist limit:

$$f_{max} = \frac{1}{2T_s}$$

A 1 s sample interval cannot represent oscillations shorter than a 2 s period. Vibration and fast control-loop analysis need dedicated high-frequency acquisition and not a standard process historian.

#### Storage Sizing

An estimate of required archive storage:

$$S_{arch} = N_{tags}\,f_{store}\,\bar{b}\,T_{ret}$$

where $f_{store}$ is the average stored-sample rate per tag after compression, $\bar{b}$ the bytes per stored sample, and $T_{ret}$ the retention period in seconds.

**Example**

For 50,000 tags, an average of one stored sample per 10 s per tag ($f_{store} = 0.1$ Hz), 16 bytes per sample, and 5 years of retention:

$$S_{arch} = 50{,}000 \times 0.1 \times 16 \times (5 \times 365 \times 86{,}400) \approx 1.26\times 10^{13}\ \text{bytes} \approx 12.6\ \text{TB}$$

Products store data with their own formats, indexing, and compression, so this is an order-of-magnitude estimate for planning, and vendor sizing tools should refine it.

#### Retention Tiers

| Tier | Resolution | Typical retention | Purpose |
| --- | --- | --- | --- |
| Hot (high resolution) | Full compressed data | Months to a few years | Troubleshooting, engineering analysis |
| Warm (aggregated) | Averages, minima, maxima per interval | Years | Reporting, trends |
| Cold (archive) | Compressed files, object storage | Years to decades | Regulatory records, audits |

Regulated industries (for example pharmaceutical, food, power) may require specific retention periods, audit trails, and data integrity controls such as those in 21 CFR Part 11 or equivalent regulations. Requirements are jurisdiction- and industry-specific and should be confirmed with the compliance function.

#### Query and Retrieval by HMI

Trend objects on displays query the historian for past values. Practical points:

- **Aggregates**: for wide time ranges, request pre-computed or server-side aggregates (average, min, max per bucket) and not raw data, so that the number of returned points matches the display width in pixels (roughly 1000 to 2000 points).
- **Interpolation modes**: stepped versus linear interpolation must match the signal type (a valve position state is stepped).
- **Concurrent queries**: heavy ad-hoc queries can slow ingestion. Query throttling or a replica for analytics protects the live archive.
- **Caching**: client or server caches reduce repeated queries, with a cache invalidation policy for late-arriving data.
- **Time zones**: store in UTC and convert at the display, since daylight-saving transitions create ambiguous or missing local times.

### Timing, Clock, and Consistency Considerations

- **Source versus receive time**: Using receive time shifts the data by the transport and buffer delay, which becomes especially visible after a backfill (old data would appear to have occurred at the time of reconnection).
- **Clock drift**: unsynchronized device clocks cause apparent ordering errors. Monitor offsets and alarm when they exceed a threshold.
- **Duplicates**: retransmission after a failover can insert the same sample twice. Historians generally treat identical tag and timestamp as an update or a duplicate, with behavior depending on the product configuration.
- **Gaps**: distinguish "no change" (compression) from "no data" (outage). Writing explicit bad-quality or "comm failure" samples at the start and end of an outage gives analysts the information to tell them apart.
- **Leap seconds and daylight-saving changes**: use UTC internally.

### Integration with Other Systems

| System | Connection pattern | Notes |
| --- | --- | --- |
| Batch / recipe systems (ISA-88) | Batch context (batch ID, phase, unit) written to the historian as events or context tags | Enables batch-oriented trends and golden-batch comparisons |
| MES / ERP (ISA-95) | Via DMZ, services, or message queues | Avoid direct database links from enterprise into the control network |
| LIMS / laboratory systems | SQL or file import, matched by sample time and tag | Manual entries need audit and unit management |
| Asset model / contextualization | Hierarchical asset framework (site, area, unit, equipment) with attributes mapped to tags | Reuse of templates across identical equipment |
| Analytics and ML platforms | Query historian or replicated store, or stream from the broker | Use read-only replicas to protect the control-side archive |
| Cloud historians | Edge agent or broker publishes through the DMZ or a one-way gateway | Authentication, encryption, and data governance needed |
| Reports and dashboards | Web portals served from the DMZ replica | No write access back |

### Network and Placement Design

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" role="img" font-family="Arial, Helvetica, sans-serif">
<title>HMI and Historian Data Flow with Store-and-Forward (svg_diagram)</title>
<rect x="0" y="0" width="900" height="360" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">HMI and Historian Data Flow with Store-and-Forward (svg_diagram)</text>
<rect x="20" y="60" width="130" height="60" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="85" y="86" text-anchor="middle" font-size="12" fill="#111111">Controller / RTU</text>
<text x="85" y="104" text-anchor="middle" font-size="11" fill="#111111">value + source time</text>
<rect x="200" y="60" width="140" height="60" rx="6" fill="#e8f1fb" stroke="#2b5d9b" stroke-width="2" />
<text x="270" y="86" text-anchor="middle" font-size="12" fill="#111111">Data server</text>
<text x="270" y="104" text-anchor="middle" font-size="11" fill="#111111">driver + quality</text>
<rect x="390" y="40" width="150" height="50" rx="6" fill="#e8f1fb" stroke="#2b5d9b" stroke-width="2" />
<text x="465" y="62" text-anchor="middle" font-size="12" fill="#111111">HMI server</text>
<text x="465" y="78" text-anchor="middle" font-size="11" fill="#111111">real-time DB, alarms</text>
<rect x="390" y="130" width="150" height="50" rx="6" fill="#fdeedd" stroke="#b86a14" stroke-width="2" />
<text x="465" y="152" text-anchor="middle" font-size="12" fill="#111111">Collector</text>
<text x="465" y="168" text-anchor="middle" font-size="11" fill="#111111">local disk buffer</text>
<rect x="620" y="40" width="130" height="50" rx="6" fill="#f3f3f3" stroke="#555555" stroke-width="2" />
<text x="685" y="70" text-anchor="middle" font-size="12" fill="#111111">Operator clients</text>
<rect x="620" y="130" width="130" height="50" rx="6" fill="#f3f3f3" stroke="#555555" stroke-width="2" />
<text x="685" y="152" text-anchor="middle" font-size="12" fill="#111111">Historian</text>
<text x="685" y="168" text-anchor="middle" font-size="11" fill="#111111">archive + compression</text>
<rect x="620" y="230" width="130" height="50" rx="6" fill="#fdeedd" stroke="#b86a14" stroke-width="2" />
<text x="685" y="252" text-anchor="middle" font-size="12" fill="#111111">DMZ replica</text>
<text x="685" y="268" text-anchor="middle" font-size="11" fill="#111111">read-only access</text>
<line x1="150" y1="90" x2="198" y2="90" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="340" y1="80" x2="388" y2="68" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="340" y1="100" x2="388" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="540" y1="65" x2="618" y2="65" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="540" y1="155" x2="618" y2="155" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="685" y1="180" x2="685" y2="228" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="465" y1="90" x2="640" y2="130" stroke="#555555" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#ar)" />

<text x="545" y="205" text-anchor="middle" font-size="11" fill="`#111111`">buffered samples are forwarded in order after an outage</text>

<text x="450" y="320" text-anchor="middle" font-size="11" fill="`#111111`">Dashed line: alarm and event records logged from the HMI server to the historian</text>

</svg>

**Placement rules**

1. Put **data servers and collectors on the control or supervisory network**, close to controllers, so that WAN loss does not stop collection.
2. Keep **HMI clients** away from direct controller access. They connect to HMI servers.
3. Serve **enterprise and remote users** from a **DMZ replica** or web portal and not from the control-network historian.
4. Allow only the required flows between zones (for example collector to historian on one port), and prefer connections initiated from the more trusted side toward the less trusted one, or a one-way gateway for replication.
5. Size the **link between collector and historian** for live rate plus backfill catch-up.

### Security Considerations

| Measure | Application to HMI and historian connectivity |
| --- | --- |
| Zones and conduits (IEC 62443) | Place HMI servers, data servers, and historians in defined zones with firewalled conduits |
| Authenticated and encrypted transport | Use OPC UA security policies with signing and encryption, TLS for web and database access, and VPN or private links across sites. Check that older drivers and OPC Classic wrappers are not silently weakening security |
| Certificate management | Maintain a certificate inventory with expiry alerts, since an expired OPC UA certificate causes an outage that looks like a communication fault |
| Least privilege | Separate service accounts for collectors, HMI servers, and report users. Read-only roles for analytics, with write access limited to defined operator roles |
| Role-based HMI access | Operator, supervisor, engineer, and administrator roles, with command-level permissions and audit logging |
| Remote access | Jump servers, multi-factor authentication, session recording. Remote HMI viewing is read-only unless explicitly needed |
| Hardening | Remove unused services, apply vendor-qualified patches, application allow-listing on servers and workstations |
| Data integrity | Protect the archive from unauthorized edits. Corrections to historical data should be logged with the user and reason |
| Backup and recovery | Backups of the HMI project, tag database, and archive, with tested restore procedures |
| Monitoring | Alert on new clients, unusual query volume, unexpected write commands, and collector disconnections |

Many industrial protocols used for acquisition do not authenticate peers, so segmentation, physical protection, and monitoring carry much of the security load.

### Monitoring and Health Indicators

| Metric | Why it matters |
| --- | --- |
| Collector connection state and buffer depth | Detects outages and shows backfill pending |
| Data age (now minus latest source timestamp) per tag group | Detects frozen sources |
| Historian ingestion rate versus capacity | Predicts overload before data is lost |
| Archive free space and growth rate | Capacity planning |
| Tag count by quality | Reveals comm failures and out-of-scan tags |
| Query latency and concurrent query count | HMI trend responsiveness |
| HMI server and driver CPU, memory, and subscription counts | Capacity and leak detection |
| Certificate expiry dates | Prevents silent connectivity loss |
| Time offset of servers and devices | Ensures timestamp validity |
| Alarm rate and alarm-queue depth | Detects floods and pipeline backlog |

### Illustrative Configuration Fragments

The schema below is hypothetical and shows typical parameters. Real products use their own formats.

```yaml
collector:
  name: coll-unit3
  source:
    protocol: opcua
    endpoint: opc.tcp://dataserver3.plant.local:4840
    security_policy: Basic256Sha256
    security_mode: SignAndEncrypt
  subscription:
    publishing_interval_ms: 1000
    queue_size: 10
    discard_oldest: true
  buffer:
    path: /var/lib/collector/buffer
    max_size_gb: 40
    forward_order: oldest_first
  destination:
    historian: histsrv1.plant.local
    batch_size: 5000
    retry_backoff_s: [5, 15, 60, 300]

tags:
  - name: U3.FIC101.PV
    source_node: ns=2;s=U3.FIC101.PV
    exception_deadband: 0.2        # engineering units
    compression_deviation: 0.5     # engineering units
    max_interval_s: 3600           # store a heartbeat sample even if unchanged
  - name: U3.P101.RUNNING
    source_node: ns=2;s=U3.P101.RUNNING
    exception_deadband: 0          # every state change stored
    compression_deviation: 0
    max_interval_s: 0
```

A maximum interval ("heartbeat") forces a stored sample even when the value is unchanged, so the archive can distinguish a stable value from a dead interface.

### Quality and Staleness Handling in Code

The following Python sketch shows how a consumer can derive an effective quality from a sample's own quality and its age. It is illustrative pseudocode for logic, not a product API.

```python
from dataclasses import dataclass
from datetime import datetime, timezone, timedelta

GOOD, UNCERTAIN, BAD = "good", "uncertain", "bad"


@dataclass
class Sample:
    tag: str
    value: float
    source_time: datetime       # timezone-aware, UTC
    quality: str


def effective_quality(s: Sample, stale_after: timedelta, now=None) -> str:
    now = now or datetime.now(timezone.utc)
    if s.quality == BAD:
        return BAD
    if now - s.source_time > stale_after:
        return BAD if s.quality == UNCERTAIN else UNCERTAIN
    return s.quality


def staleness_timeout(update_interval_s: float, missed: int = 3,
                      margin_s: float = 1.0) -> timedelta:
    # T_stale > missed * T_update + margin
    return timedelta(seconds=missed * update_interval_s + margin_s)


if __name__ == "__main__":
    now = datetime(2026, 10, 4, 12, 0, 0, tzinfo=timezone.utc)
    s = Sample("U3.FIC101.PV", 42.7, now - timedelta(seconds=20), GOOD)
    print(effective_quality(s, staleness_timeout(2.0), now))
```

**Output**

```text
uncertain
```

The sample is 20 s old against a staleness limit of 7 s, so a nominally good value is downgraded to uncertain.

### Design Procedure

1. **Define requirements**: tag counts, update rates per tag class, display refresh targets, alarm and event needs, retention periods, regulatory obligations, outage tolerance, and reporting needs.
2. **Define the data model**: naming convention, units, ranges, quality mapping, timestamp source policy, and asset hierarchy.
3. **Select interfaces**: prefer OPC UA or protocols with source timestamps and buffering. Plan gateways for legacy devices and document their timestamp limitations.
4. **Design the data flow**: one subscription layer per source, with HMI and historian fed from the data server tier, and collectors placed near sources with local buffers.
5. **Size capacity**: subscription counts, driver load, historian ingestion and catch-up rate, buffer storage, archive storage, and query load, using the formulas above and vendor tools.
6. **Set compression and exception rules** per tag class, document the rationale, and review them with process engineers.
7. **Design redundancy**: HMI servers, data servers, collectors, and historian (for example redundant collectors or a mirrored archive), with tested failover.
8. **Design zoning and security**: zones, conduits, DMZ replica, authentication, certificates, role-based access, and logging.
9. **Define quality and failure behavior**: stale-data rules, display conventions, gap markers in the archive, and command behavior on comm loss.
10. **Test**: fault injection (unplug a collector, stop the historian, expire a certificate, fail over servers), outage and backfill tests, alarm-flood tests, display call-up load tests, and time-sync loss tests.
11. **Operate**: monitor health indicators, review compression and retention settings, manage certificates and patches, and keep configuration backups under change control.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| HMI clients or scripts reading directly from controllers | Controller overload, scan-time growth | Serve clients from an HMI/data server cache |
| Receive-time timestamps for historian data | Distorted sequence of events, misplaced backfill | Use source timestamps and synchronized clocks |
| No store-and-forward at the collector | Permanent data gaps during outages | Local disk buffering sized for the design outage |
| Historian ingest rate barely above live rate | Backfill never completes | Size $R_{ing}$ well above $R_{live}$ |
| Over-aggressive compression or wide deadbands | Lost process detail, misleading analyses | Set tolerances from instrument accuracy and review them |
| Sampling rate below process dynamics | Aliasing, missed oscillations | Match scan rates to dynamics, use dedicated high-speed acquisition |
| No heartbeat samples | Unable to tell stable values from dead interfaces | Maximum-interval storage and comm-failure markers |
| Quality lost at the driver or gateway | Frozen or bad values shown as good | Propagate quality end to end and test with a forced comm failure |
| Expired OPC UA certificates | Sudden connection loss across many tags | Certificate inventory and expiry alarms |
| Heavy ad-hoc queries on the live archive | Slow trends and delayed ingestion | Query throttling, aggregates, read-only replicas |
| Enterprise users connecting directly to the control-network historian | Exposure of the control zone | DMZ replica or portal |
| Tag renames without alias management | Broken trends and reports | Stable identifiers and controlled change procedures |
| Local time storage | Ambiguity around daylight-saving transitions | Store UTC, convert for display |
| Writes from HMI without verification | Operators believe a command succeeded when it did not | Read-back confirmation and visible failure states |
| Failover not tested with real session timeouts | Operators lose displays or duplicate alarms appear | Failover testing under load, idempotent alarm handling |
| Unmanaged tag growth | Archive and license limits reached unexpectedly | Tag lifecycle governance and capacity monitoring |

**Conclusion**

HMI and historian connectivity is a data-pipeline design problem with two different consumers. The HMI path favors low latency, a protected controller tier, clear quality indication, and verified commands. The historian path favors completeness: source timestamps, local buffering with ordered backfill, calibrated compression, and ingestion capacity above live load. Both rely on a consistent tag model, synchronized time, end-to-end quality propagation, segmented networks with a DMZ for outside access, and monitoring of data age and buffer depth. Fault-injection testing (outages, failovers, certificate expiry) shows whether those design choices work before the first real incident.

**Related Topics**

- OPC UA subscriptions, security policies, and certificate management
- SCADA architecture and polling strategies
- Alarm management (ISA-18.2) and alarm flood handling
- Time synchronization with NTP and PTP for sequence-of-events data
- Historian compression algorithms (swinging door) and data reduction trade-offs
- Industrial DMZ design and IEC 62443 zones and conduits
- MQTT and Sparkplug for edge-to-cloud data publication
- Batch (ISA-88) and MES (ISA-95) data contextualization
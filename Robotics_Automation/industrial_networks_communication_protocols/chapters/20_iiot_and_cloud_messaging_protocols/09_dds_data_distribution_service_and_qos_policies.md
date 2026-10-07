## DDS Data Distribution Service and QoS Policies


### Overview and Positioning

The **Data Distribution Service (DDS)** is an Object Management Group (OMG) middleware standard for **data-centric publish-subscribe** communication. Applications do not address each other (as in client-server RPC) or a central broker (as in MQTT). They read and write strongly typed data in a **Global Data Space**, and the middleware handles discovery, routing, delivery guarantees, and lifecycle according to declarative **Quality of Service (QoS)** policies.

DDS is widely used where determinism, low latency, and fault tolerance matter:

- Industrial automation, edge control, and machine-to-machine messaging
- Robotics (ROS 2 uses DDS or RTPS-compatible middleware)
- Autonomous vehicles, avionics, and defense systems
- Medical devices, energy, and smart-grid systems

**Key Points**

- **Brokerless by default:** peers discover each other and communicate directly (peer-to-peer), so there is no single point of failure.
- **Data-centric:** the middleware understands data types, keys, and instances, not just opaque byte payloads.
- **QoS-driven:** around 20 standardized policies control reliability, durability, timing, ownership, and resource usage.
- **Interoperable wire protocol:** DDSI-RTPS (Real-Time Publish-Subscribe) lets different vendors' implementations interoperate.
- **Scalable discovery and transport:** UDP unicast/multicast, shared memory, TCP, and TSN-aware variants, depending on vendor.

### Standards Family

| Standard | Purpose |
| --- | --- |
| **DDS (DCPS)** | Data-Centric Publish-Subscribe API and behavioral model (current revision 1.4) |
| **DDSI-RTPS** | Interoperable wire protocol, discovery, and reliability (RTPS 2.x) |
| **DDS-XTypes** | Extensible and dynamic types, type evolution, XCDR1/XCDR2 serialization |
| **DDS-Security** | Authentication, access control, encryption, logging, data tagging |
| **DDS-RPC** | Request/reply (service) semantics on top of DDS |
| **DDS-WEB** | HTTP/REST access to a DDS data space |
| **DDS-XRCE** | Protocol for resource-constrained devices through an Agent (used by Micro XRCE-DDS and micro-ROS) |
| **DDS-OPCUA** | Gateway and mapping between DDS and OPC UA |
| **DDS-TSN** | Mapping of DDS traffic onto Time-Sensitive Networking |
| **IDL 4.x** | Interface Definition Language used to define data types |

Verify the current version of each specification on the OMG website, since revisions change over time.

### Data-Centric Publish-Subscribe Model

In a **message-centric** system (e.g., a plain MQTT broker), the middleware routes opaque messages by topic string. In a **data-centric** system, the middleware also knows:

- The **type** of each Topic (structure, fields, and which fields form the **key**).
- The **instances** of that type, identified by key value (e.g., each `sensor_id` is one instance).
- The **history and state** of every instance (alive, disposed, no writers).
- The **contract** between publisher and subscriber (QoS).

This makes DDS behave like a distributed, real-time, typed cache. A late-joining subscriber can receive the last known value of every sensor, the middleware can detect that a sensor stopped publishing (liveliness), and it can enforce per-sensor update-rate contracts (deadline).

### Core Entities (DCPS)



```
Domain (domain id)
 └── DomainParticipant
      ├── Topic (name + type + QoS)
      ├── Publisher ── DataWriter<T>  (writes samples of Topic)
      └── Subscriber ─ DataReader<T>  (reads/takes samples of Topic)
```

| Entity | Role |
| --- | --- |
| **Domain** | Logical network of applications identified by an integer **domain ID**. Participants in different domains never communicate. |
| **DomainParticipant** | Entry point and factory for all other entities. One per application (or per process) is typical. |
| **Topic** | Binds a unique name to a data type and QoS. |
| **Publisher / DataWriter** | The Publisher groups writers (and holds group-level QoS such as Partition). The DataWriter publishes samples of one Topic. |
| **Subscriber / DataReader** | The Subscriber groups readers. The DataReader receives and stores samples of one Topic. |
| **ContentFilteredTopic / QueryCondition** | Content-based filtering of samples by expression. |
| **Listener, StatusCondition, WaitSet** | Mechanisms to learn about data arrival and status changes (callbacks or blocking waits). |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 410" width="760" height="410" role="img" aria-label="DDS Global Data Space (svg_diagram)">
<title>DDS Global Data Space (svg_diagram)</title>
<rect x="0" y="0" width="760" height="410" fill="#ffffff" />
<rect x="15" y="40" width="730" height="365" rx="12" fill="#f4f8ff" stroke="#3b6fd4" stroke-width="2" stroke-dasharray="6 4" />
<text x="380" y="27" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">DDS Domain 0: Global Data Space (svg_diagram)</text>
<rect x="40" y="70" width="200" height="200" rx="8" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="140" y="88" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Participant A: Edge Gateway</text>
<rect x="55" y="100" width="170" height="155" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="140" y="118" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Publisher</text>
<rect x="65" y="135" width="150" height="40" rx="4" fill="#ffffff" stroke="#2e7d32" />
<text x="140" y="159" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">DataWriter: Temperature</text>
<rect x="65" y="190" width="150" height="40" rx="4" fill="#ffffff" stroke="#2e7d32" />
<text x="140" y="214" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">DataWriter: Alarm</text>
<text x="380" y="88" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Typed, keyed Topics</text>
<rect x="300" y="100" width="160" height="60" rx="8" fill="#fff8e1" stroke="#f5a623" stroke-width="1.5" />
<text x="380" y="127" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Topic: Temperature</text>
<text x="380" y="144" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#111111">key: sensor_id</text>
<rect x="300" y="190" width="160" height="60" rx="8" fill="#fff8e1" stroke="#f5a623" stroke-width="1.5" />
<text x="380" y="217" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Topic: Alarm</text>
<text x="380" y="234" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#111111">key: alarm_id</text>
<rect x="520" y="70" width="200" height="95" rx="8" fill="#ffffff" stroke="#6a1b9a" stroke-width="1.5" />
<text x="620" y="88" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Participant B: Historian</text>
<rect x="535" y="105" width="170" height="45" rx="4" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="620" y="132" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">DataReader: Temperature</text>
<rect x="520" y="180" width="200" height="140" rx="8" fill="#ffffff" stroke="#6a1b9a" stroke-width="1.5" />
<text x="620" y="198" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Participant C: HMI</text>
<rect x="535" y="212" width="170" height="40" rx="4" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="620" y="236" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">DataReader: Temp (filtered)</text>
<rect x="535" y="262" width="170" height="40" rx="4" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="620" y="286" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">DataReader: Alarm</text>
<line x1="215" y1="155" x2="298" y2="132" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="215" y1="210" x2="298" y2="220" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="460" y1="125" x2="533" y2="127" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="460" y1="145" x2="533" y2="230" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="460" y1="225" x2="533" y2="282" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="40" y="335" width="680" height="62" rx="6" fill="#fdf2e9" stroke="#d35400" />
<text x="380" y="353" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Discovery: SPDP (participants) and SEDP (endpoints) run over RTPS, with no broker in the data path.</text>
<text x="380" y="370" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Match requires: same domain, same topic name, compatible type, overlapping partitions, compatible QoS.</text>
<text x="380" y="387" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Wire/transport: RTPS over UDP, shared memory, or TCP (vendor-dependent).</text>
</svg>

### Data Modeling

#### IDL Type Definition

DDS types are declared in OMG IDL and compiled by the vendor's code generator into language-specific classes plus serialization code (CDR).

```idl
module Industrial {

    enum Quality { GOOD, UNCERTAIN, BAD };

    @appendable
    struct SensorReading {
        @key string<32> sensor_id;     // key: one instance per sensor
        long long       timestamp_ns;
        double          value;
        Quality         quality;
    };

    @mutable
    struct AlarmEvent {
        @key string<32> alarm_id;
        long            severity;      // 1..5
        string<128>     message;
        @optional double trip_value;   // optional member (XTypes)
    };
};
```

#### Keys, Instances, and Samples

- A **key** is one or more fields marked `@key`. Each distinct key value defines an **instance**, the DDS analogue of a row in a table keyed by primary key.
- A **sample** is one update of one instance.
- QoS such as HISTORY, DEADLINE, OWNERSHIP, and LIFESPAN is applied **per instance**.
- A topic with no key has a single instance (a "singleton" topic).

#### Type Evolution (DDS-XTypes)

| Extensibility | Behavior |
| --- | --- |
| `@final` | Fixed layout; fastest and smallest, but no evolution. |
| `@appendable` | New members may be appended at the end; older readers ignore extra trailing members. |
| `@mutable` | Members identified by ID; reordering, adding, and removing optional members are allowed at extra serialization cost. |

Two XTypes QoS policies are relevant to type compatibility:

- **DATA_REPRESENTATION**: selects the serialization format (XCDR1 or XCDR2).
- **TYPE_CONSISTENCY_ENFORCEMENT**: controls whether a reader and writer with different but assignable types are allowed to match (type coercion).

Matching nominally requires the same **topic name** and a compatible **registered type name**. Vendors differ in how strictly they enforce type-name equality versus structural assignability, so verify behavior in your target stack.

### Instance and Sample Lifecycle

A DataWriter manages the life of each instance.

| Operation | Effect |
| --- | --- |
| `register_instance` | Optionally pre-registers a key (performance optimization). |
| `write` | Publishes a new sample (implicitly registers the instance). |
| `dispose` | Declares the instance logically deleted (e.g., equipment decommissioned). |
| `unregister_instance` | The writer no longer updates this instance. |

Each received sample carries **SampleInfo** with three state dimensions:

| State | Values |
| --- | --- |
| **Sample state** | `READ`, `NOT_READ` |
| **View state** | `NEW`, `NOT_NEW` (whether this reader has seen this instance since it last became alive) |
| **Instance state** | `ALIVE`, `NOT_ALIVE_DISPOSED`, `NOT_ALIVE_NO_WRITERS` |

`read()` leaves samples in the reader cache (marked `READ`), while `take()` removes them. Samples with `valid_data == false` carry only instance-state changes (for example, a disposal notification), so always check `info.valid()` before using the data.

### Discovery

Discovery is how endpoints find each other automatically. The RTPS discovery protocol has two phases:

1. **SPDP (Simple Participant Discovery Protocol)**: each participant periodically announces itself (best-effort) to a well-known multicast address and port, or to a configured list of unicast **initial peers**.
2. **SEDP (Simple Endpoint Discovery Protocol)**: after two participants discover each other, they exchange descriptions of their DataWriters and DataReaders (topic name, type, QoS) over built-in reliable endpoints.

Matching follows this decision sequence.

```mermaid
flowchart TD
    A["DataWriter and DataReader discovered"] --> B{"Same domain and same Topic name?"}
    B -- No --> X["No match"]
    B -- Yes --> C{"Type names and types compatible?"}
    C -- No --> X2["No match, INCONSISTENT_TOPIC may be reported"]
    C -- Yes --> D{"Partitions overlap?"}
    D -- No --> X
    D -- Yes --> E{"Offered QoS satisfies Requested QoS?"}
    E -- No --> F["OFFERED and REQUESTED INCOMPATIBLE_QOS statuses raised"]
    E -- Yes --> G["Matched: data flows"]
```

#### Default Port Mapping

The RTPS specification derives UDP ports from the domain ID and participant ID:

$$\text{port} = PB + DG \cdot domainId + d_x + PG \cdot participantId$$

Default parameters: $PB = 7400$, $DG = 250$, $PG = 2$, and offsets $d_0 = 0$ (SPDP multicast), $d_1 = 10$ (metatraffic unicast), $d_2 = 1$ (user multicast), $d_3 = 11$ (user unicast). Note that $participantId$ is only used for the unicast ports.

| Traffic | Domain 0, participant 0 | Domain 1, participant 0 |
| --- | --- | --- |
| SPDP multicast | 7400 | 7650 |
| Metatraffic unicast | 7410 | 7660 |
| User-data multicast | 7401 | 7651 |
| User-data unicast | 7411 | 7661 |

The default SPDP multicast group is `239.255.0.1`. With the default parameters, valid domain IDs range from 0 to 232. Firewalls must allow these ports, and port-mapping parameters can be vendor-configurable.

#### Discovery Alternatives

| Mode | When to use |
| --- | --- |
| **Multicast SPDP** (default) | LANs where multicast is permitted and the node count is moderate |
| **Unicast initial peers** | Multicast blocked, routed or WAN networks, cloud or containers |
| **Discovery Server** (centralized, vendor-specific) | Large systems; reduces discovery traffic from $O(N^2)$ toward $O(N)$ |
| **Static/configured discovery** | Safety-critical or bandwidth-constrained networks with a fixed topology |
| **Domain Tag / Domain ID** | Isolating logical systems on the same network |

### RTPS Wire Protocol

RTPS messages are carried in transport datagrams with a **20-byte header** (the `RTPS` magic, protocol version, vendor ID, and a 12-byte GUID prefix), followed by **submessages**.

| Submessage | Purpose |
| --- | --- |
| `DATA` / `DATA_FRAG` | Carries a sample, or a fragment of a large sample |
| `HEARTBEAT` / `HEARTBEAT_FRAG` | Writer announces the range of sequence numbers it holds |
| `ACKNACK` / `NACK_FRAG` | Reader acknowledges and requests missing data |
| `GAP` | Writer declares sequence numbers that are not available (irrelevant or filtered) |
| `INFO_TS` / `INFO_DST` / `INFO_SRC` / `INFO_REPLY` | Timestamp, destination, source, and reply-address context |

Every endpoint has a **GUID** (12-byte participant prefix + 4-byte entity ID). Each sample from a writer has a monotonically increasing 64-bit **sequence number**.

```mermaid
sequenceDiagram
    participant W as DataWriter (Participant A)
    participant R as DataReader (Participant B)
    Note over W,R: SPDP participant announcements (multicast or unicast peers)
    W->>R: SEDP publication announcement (topic, type, QoS)
    R->>W: SEDP subscription announcement (topic, type, QoS)
    Note over W,R: Match check: topic, type, partitions, request/offered QoS
    W->>R: DATA (seq 1)
    W-xR: DATA (seq 2, lost in network)
    W->>R: HEARTBEAT (first=1, last=2)
    R->>W: ACKNACK (base=2, missing seq 2)
    W->>R: DATA (seq 2, retransmission)
    W->>R: HEARTBEAT (first=1, last=2)
    R->>W: ACKNACK (base=3, all received)
```

The diagram shows **RELIABLE** behavior. A **BEST_EFFORT** writer simply sends `DATA` with no heartbeat or retransmission exchange.

Reliable-protocol tuning parameters (names and defaults vary by vendor) include:

- Heartbeat period
- Heartbeat/NACK response delays
- NACK suppression duration
- Send window size
- Fragment size

**Approximate worst-case recovery delay** for a lost sample can be modeled as:

$$T_{recover} \approx T_{heartbeat} + T_{nack\_delay} + RTT$$

[Inference] This is a simplified model. Real stacks add piggyback heartbeats, batching, and scheduling effects, so measure on the target system.

### QoS Model

QoS policies are attached to entities as plain data structures. A policy has a *kind* and/or parameters.

#### Request-Offered (RxO) Matching

Some policies follow a **Requested versus Offered** contract: the DataWriter *offers* a level of service and the DataReader *requests* one. They match only if the offered level is at least as strong as the requested level. If it is not, the pair do **not** communicate, and both sides receive an incompatible-QoS status (`OFFERED_INCOMPATIBLE_QOS` on the writer, `REQUESTED_INCOMPATIBLE_QOS` on the reader) naming the offending policy.

Other policies are **local** (do not affect matching) or **informational** (propagated but never matched).

#### Complete Policy Reference

| # | Policy | Entities | RxO | Changeable after enable |
| --- | --- | --- | --- | --- |
| 1 | USER_DATA | Participant, Reader, Writer | No | Yes |
| 2 | TOPIC_DATA | Topic | No | Yes |
| 3 | GROUP_DATA | Publisher, Subscriber | No | Yes |
| 4 | DURABILITY | Topic, Reader, Writer | **Yes** | No |
| 5 | DURABILITY_SERVICE | Topic, Writer | No | No |
| 6 | PRESENTATION | Publisher, Subscriber | **Yes** | No |
| 7 | DEADLINE | Topic, Reader, Writer | **Yes** | Yes |
| 8 | LATENCY_BUDGET | Topic, Reader, Writer | **Yes** | Yes |
| 9 | OWNERSHIP | Topic, Reader, Writer | **Yes** | No |
| 10 | OWNERSHIP_STRENGTH | Writer | n/a | Yes |
| 11 | LIVELINESS | Topic, Reader, Writer | **Yes** | No |
| 12 | TIME_BASED_FILTER | Reader | n/a | Yes |
| 13 | PARTITION | Publisher, Subscriber | No (name overlap) | Yes |
| 14 | RELIABILITY | Topic, Reader, Writer | **Yes** | No |
| 15 | TRANSPORT_PRIORITY | Topic, Writer | n/a | Yes |
| 16 | LIFESPAN | Topic, Writer | n/a | Yes |
| 17 | DESTINATION_ORDER | Topic, Reader, Writer | **Yes** | No |
| 18 | HISTORY | Topic, Reader, Writer | No | No |
| 19 | RESOURCE_LIMITS | Topic, Reader, Writer | No | No |
| 20 | ENTITY_FACTORY | Factory, Participant, Publisher, Subscriber | No | Yes |
| 21 | WRITER_DATA_LIFECYCLE | Writer | n/a | Yes |
| 22 | READER_DATA_LIFECYCLE | Reader | n/a | Yes |

#### Specification Defaults

| Policy | Default value |
| --- | --- |
| RELIABILITY | Reader/Topic: `BEST_EFFORT`; Writer: `RELIABLE` (max_blocking_time = 100 ms) |
| DURABILITY | `VOLATILE` |
| HISTORY | `KEEP_LAST`, depth 1 |
| RESOURCE_LIMITS | All `LENGTH_UNLIMITED` |
| DEADLINE | Infinite |
| LIVELINESS | `AUTOMATIC`, infinite lease |
| OWNERSHIP | `SHARED` |
| DESTINATION_ORDER | `BY_RECEPTION_TIMESTAMP` |
| PRESENTATION | `INSTANCE` scope, no coherent or ordered access |
| LATENCY_BUDGET / LIFESPAN / TRANSPORT_PRIORITY | 0 / infinite / 0 |

Vendor default profiles and middleware wrappers (for example, ROS 2) may use different defaults, so always check the effective QoS of your stack.

### QoS Policies in Detail

#### Data Availability Policies

**DURABILITY** controls whether data outlives its publishing moment and is delivered to late-joining readers.

| Kind | Behavior |
| --- | --- |
| `VOLATILE` | No data retained for late joiners. |
| `TRANSIENT_LOCAL` | The writer retains samples (subject to HISTORY) for late-joining readers while the writer exists. |
| `TRANSIENT` | Samples survive writer deletion, held by a durability service (vendor-specific). |
| `PERSISTENT` | Samples survive system restarts through permanent storage (vendor-specific). |

RxO rule: offered kind $\ge$ requested kind, in the order `VOLATILE < TRANSIENT_LOCAL < TRANSIENT < PERSISTENT`. A `VOLATILE` reader can match any writer, while a `TRANSIENT_LOCAL` reader cannot match a `VOLATILE` writer. `TRANSIENT` and `PERSISTENT` support varies by vendor.

**DURABILITY_SERVICE** configures the history and resource limits used by the durability service for `TRANSIENT` and `PERSISTENT` data: `service_cleanup_delay`, `history_kind`, `history_depth`, `max_samples`, `max_instances`, and `max_samples_per_instance`.

**HISTORY** determines how many samples per instance are kept:

- `KEEP_LAST(depth)`: keep the newest `depth` samples per instance. The default depth of 1 gives "latest value" semantics, ideal for state and telemetry.
- `KEEP_ALL`: keep every sample until delivered or taken. This is typically combined with `RELIABLE` for lossless event streams, and it is bounded by RESOURCE_LIMITS.

**RESOURCE_LIMITS** bounds memory via `max_samples`, `max_instances`, and `max_samples_per_instance`. Approximate per-reader memory:

$$M_{reader} \le \min\left(N_{max\_samples},\; N_{instances} \cdot D_{depth}\right) \cdot S_{sample}$$

where $S_{sample}$ is the in-memory sample size. Consistency rules: `max_samples >= max_samples_per_instance`, and for `KEEP_LAST`, `depth <= max_samples_per_instance`. Violations return an inconsistent-policy error when the QoS is set.

**LIFESPAN** sets a sample's validity duration. A sample expires when the current time exceeds its source timestamp plus the lifespan, and expired samples are removed from readers. Because the source timestamp comes from the writer's clock, nodes need reasonably synchronized time (e.g., NTP or PTP) for this to work as intended.

#### Data Delivery Policies

**RELIABILITY**

| Kind | Behavior |
| --- | --- |
| `BEST_EFFORT` | No retransmission; lowest latency and overhead; suitable for high-rate telemetry where the latest value supersedes the previous one. |
| `RELIABLE` | Missing samples are detected and retransmitted (within the limits of HISTORY and RESOURCE_LIMITS). |

RxO: offered `RELIABLE` satisfies a requested `BEST_EFFORT` or `RELIABLE`, but an offered `BEST_EFFORT` does **not** satisfy a requested `RELIABLE`. The parameter `max_blocking_time` bounds how long `write()` may block when resources are exhausted (for example, with `KEEP_ALL`), after which it returns a timeout. Reliability is bounded by history: with `KEEP_LAST(1)`, a sample can be overwritten before a slow reader acknowledges it.

**DESTINATION_ORDER** selects how a reader orders samples of an instance:

- `BY_RECEPTION_TIMESTAMP`: order of arrival (default).
- `BY_SOURCE_TIMESTAMP`: order of the writer's timestamps, so late-arriving older samples are discarded. RxO: offered `BY_SOURCE_TIMESTAMP` satisfies either request.

**OWNERSHIP and OWNERSHIP_STRENGTH** implement redundancy and failover:

- `SHARED`: multiple writers may update the same instance and all updates are delivered.
- `EXCLUSIVE`: only the writer with the highest **OWNERSHIP_STRENGTH** among the alive writers of that instance is delivered. If the owner fails (LIVELINESS expires) or is deleted, the next-highest writer takes over automatically.

RxO: writer and reader must use the **same** kind. This is a natural fit for redundant controller pairs (primary and hot standby).

**PRESENTATION** governs how changes are grouped and ordered for readers:

- `access_scope`: `INSTANCE` (ordering per instance), `TOPIC` (across instances of a topic), or `GROUP` (across topics within one Publisher).
- `coherent_access`: a set of changes is presented atomically (between `begin_coherent_changes` and `end_coherent_changes`).
- `ordered_access`: samples are presented in order across instances.

RxO: offered scope $\ge$ requested scope, and a requested `true` flag needs an offered `true`.

**PARTITION** is a set of strings on a Publisher or Subscriber that logically segments a topic *within a domain* (e.g., `"line1"`, `"line2/zoneA"`). Endpoints match when their partition sets share at least one name. Wildcards (`*`, `?`) are supported, but wildcard-to-wildcard matching behavior may vary by implementation. The empty string is the default partition. PARTITION can be changed at runtime, which is useful for dynamically re-associating readers.

**TIME_BASED_FILTER** (reader-side) sets `minimum_separation`: the reader does not want more than one sample per instance in that time period. It must be $\le$ the DEADLINE period. A vendor may apply the filter at the writer to save bandwidth.

**TRANSPORT_PRIORITY** is a hint to the transport about sample priority. Some implementations map it to network priority (for example, DSCP or VLAN priority code point), which is relevant for TSN. Effect is vendor-dependent.

**LATENCY_BUDGET** is a hint (in seconds) that tells the middleware how much delivery delay is acceptable, allowing it to batch or optimize. RxO: offered $\le$ requested. Most implementations treat it as a hint only.

#### Timeliness and Health Policies

**DEADLINE** expresses the expected maximum period between consecutive updates **per instance**. The writer-side check detects that the writer failed to publish within $D$, and the reader-side check detects that no new sample arrived within $D$:

$$\Delta t_i = t_{i+1} - t_i \le D$$

A violation raises `OFFERED_DEADLINE_MISSED` (writer) or `REQUESTED_DEADLINE_MISSED` (reader), enabling per-sensor stale-data detection. RxO: offered period $\le$ requested period.

**LIVELINESS** declares how a writer proves it is alive, and how quickly the loss of a writer must be detected.

| Kind | Liveliness is asserted by |
| --- | --- |
| `AUTOMATIC` | The middleware, periodically, as long as the process is running |
| `MANUAL_BY_PARTICIPANT` | The application, by writing any data or calling `assert_liveliness` on any writer of the participant |
| `MANUAL_BY_TOPIC` | The application, by writing to, or asserting liveliness on, that specific writer |

The `lease_duration` $T_{lease}$ is the maximum interval between assertions:

$$t_{now} - t_{last\_assert} \le T_{lease}$$

RxO: offered kind $\ge$ requested kind (`AUTOMATIC < MANUAL_BY_PARTICIPANT < MANUAL_BY_TOPIC`) and offered lease $\le$ requested lease. `AUTOMATIC` only proves the process is running, not that the application logic is healthy, so use manual kinds when a hung control loop must be detected. A reader is notified through `LIVELINESS_CHANGED`, and a writer through `LIVELINESS_LOST`.

#### Lifecycle Policies

- **WRITER_DATA_LIFECYCLE**: `autodispose_unregistered_instances` (default `true`) controls whether unregistering an instance also disposes it.
- **READER_DATA_LIFECYCLE**: `autopurge_nowriter_samples_delay` and `autopurge_disposed_samples_delay` remove stale instance data after writers disappear or instances are disposed (defaults: infinite).
- **ENTITY_FACTORY**: `autoenable_created_entities` (default `true`). Setting it to `false` lets an application create and configure entities fully before enabling them, which avoids partial discovery during startup.

#### Informational Policies

USER_DATA, TOPIC_DATA, and GROUP_DATA carry opaque byte sequences propagated through discovery, for example application version, plant-location tags, or credentials hints. They are never used in matching.

### QoS Interactions and Pitfalls

| Combination | Effect |
| --- | --- |
| `RELIABLE` + `KEEP_LAST(1)` | Reliable only for the latest value; intermediate samples may be overwritten before recovery. |
| `RELIABLE` + `KEEP_ALL` + small RESOURCE_LIMITS | `write()` blocks up to `max_blocking_time` when a slow reader fills the queue, then returns a timeout. |
| `TRANSIENT_LOCAL` + `KEEP_LAST(n)` | Late joiners receive at most the last $n$ samples per instance. |
| `EXCLUSIVE` ownership + short liveliness lease | Fast failover, but risk of ownership flapping on network jitter. |
| DEADLINE < publishing period | Permanent deadline-missed reports; always set DEADLINE $>$ nominal period plus jitter margin. |
| TIME_BASED_FILTER > DEADLINE | Inconsistent policy; rejected. |
| LIFESPAN with unsynchronized clocks | Premature or late expiry. |
| Reader `RELIABLE`, writer `BEST_EFFORT` | No match; incompatible-QoS status raised. |

**Key Points**

- Always install listeners (or WaitSet conditions) for incompatible-QoS, deadline, liveliness, and matched statuses. QoS mismatches otherwise fail **silently** (no data, no exception).
- Keep a small number of reviewed QoS profiles rather than per-endpoint ad hoc settings.
- Policies marked non-changeable can only be set before the entity is enabled or created.

### Statuses, Listeners, and WaitSets

| Communication status | Entity |
| --- | --- |
| `INCONSISTENT_TOPIC` | Topic |
| `OFFERED_DEADLINE_MISSED`, `OFFERED_INCOMPATIBLE_QOS`, `LIVELINESS_LOST`, `PUBLICATION_MATCHED` | DataWriter |
| `REQUESTED_DEADLINE_MISSED`, `REQUESTED_INCOMPATIBLE_QOS`, `SAMPLE_LOST`, `SAMPLE_REJECTED`, `LIVELINESS_CHANGED`, `DATA_AVAILABLE`, `SUBSCRIPTION_MATCHED` | DataReader |
| `DATA_ON_READERS` | Subscriber |

Two notification models exist:

- **Listeners** are callbacks invoked on middleware threads. Keep them short and non-blocking, and never call blocking operations inside them.
- **WaitSets with Conditions** (`StatusCondition`, `ReadCondition`, `QueryCondition`, `GuardCondition`) let an application thread block until something happens, which gives deterministic threading control. This is usually preferred for real-time applications.

### Content Filtering

| Mechanism | Purpose |
| --- | --- |
| **ContentFilteredTopic** | Reader receives only samples matching a SQL-like expression (may be evaluated at the writer by some vendors). |
| **QueryCondition** | Filters samples within the reader cache at `read`/`take` time. |
| **TIME_BASED_FILTER** | Rate-limits delivery per instance. |
| **PARTITION** | Coarse, structural segmentation of data flows. |

Filter expression syntax is a subset of SQL `WHERE`, with parameters `%0`, `%1`:



```
value > %0 AND quality = 'GOOD' AND sensor_id LIKE 'TT-%'
```

### Practical Examples

#### Example: C++ Publisher and Subscriber with QoS

The code follows the OMG ISO/IEC C++ PSM (used by several vendors). Exact header names, generated accessors, and QoS helper spellings differ by vendor and version, so treat it as a template.

```cpp
#include <dds/dds.hpp>
#include <iostream>
#include <thread>
#include <chrono>
#include "SensorReading.hpp"   // generated from the IDL above

using namespace dds::core;
using namespace dds::core::policy;

// ---------- Publisher ----------
void run_publisher() {
    dds::domain::DomainParticipant participant(0);
    dds::topic::Topic<Industrial::SensorReading> topic(participant, "SensorReading");
    dds::pub::Publisher publisher(participant);

    dds::pub::qos::DataWriterQos dwQos = publisher.default_datawriter_qos();
    dwQos << Reliability::Reliable(Duration::from_millisecs(100))
          << Durability::TransientLocal()
          << History::KeepLast(10)
          << Deadline(Duration::from_millisecs(500))
          << Liveliness::Automatic().lease_duration(Duration(2, 0));

    dds::pub::DataWriter<Industrial::SensorReading> writer(publisher, topic, dwQos);

    for (int i = 0; i < 100; ++i) {
        Industrial::SensorReading s("TT-101", i * 1000000LL, 70.0 + 0.1 * i,
                                    Industrial::Quality::GOOD);
        writer.write(s);
        std::this_thread::sleep_for(std::chrono::milliseconds(100));
    }
}

// ---------- Subscriber with listener ----------
class ReaderListener
    : public dds::sub::NoOpDataReaderListener<Industrial::SensorReading> {
public:
    void on_requested_incompatible_qos(
        dds::sub::DataReader<Industrial::SensorReading>&,
        const dds::core::status::RequestedIncompatibleQosStatus& st) override {
        std::cout << "[SUB] Incompatible QoS, total=" << st.total_count()
                  << " last_policy_id=" << st.last_policy_id() << "\n";
    }
    void on_requested_deadline_missed(
        dds::sub::DataReader<Industrial::SensorReading>&,
        const dds::core::status::RequestedDeadlineMissedStatus& st) override {
        std::cout << "[SUB] Deadline missed, total=" << st.total_count() << "\n";
    }
};

void run_subscriber() {
    dds::domain::DomainParticipant participant(0);
    dds::topic::Topic<Industrial::SensorReading> topic(participant, "SensorReading");
    dds::sub::Subscriber subscriber(participant);

    dds::sub::qos::DataReaderQos drQos = subscriber.default_datareader_qos();
    drQos << Reliability::Reliable()
          << Durability::TransientLocal()
          << History::KeepLast(5)
          << Deadline(Duration::from_millisecs(1000))
          << TimeBasedFilter(Duration::from_millisecs(100));

    ReaderListener listener;
    dds::sub::DataReader<Industrial::SensorReading> reader(
        subscriber, topic, drQos, &listener,
        dds::core::status::StatusMask::requested_incompatible_qos() |
        dds::core::status::StatusMask::requested_deadline_missed());

    while (true) {
        auto samples = reader.take();
        for (const auto& s : samples) {
            if (s.info().valid()) {
                std::cout << s.data().sensor_id() << " = " << s.data().value() << "\n";
            }
        }
        std::this_thread::sleep_for(std::chrono::milliseconds(50));
    }
}
```

#### Example: Content-Filtered Topic

```cpp
dds::topic::Filter filter("value > %0 AND quality = 'GOOD'", {"80.0"});
dds::topic::ContentFilteredTopic<Industrial::SensorReading> cft(topic, "HighTemp", filter);
dds::sub::DataReader<Industrial::SensorReading> hotReader(subscriber, cft, drQos);
```

#### Example: Python (Eclipse Cyclone DDS)

API names follow the `cyclonedds` Python package and may change between releases.

```python
from dataclasses import dataclass
from time import sleep, time_ns

from cyclonedds.core import Qos, Policy
from cyclonedds.domain import DomainParticipant
from cyclonedds.idl import IdlStruct
from cyclonedds.idl.annotations import key
from cyclonedds.pub import DataWriter
from cyclonedds.sub import DataReader
from cyclonedds.topic import Topic
from cyclonedds.util import duration


@dataclass
class SensorReading(IdlStruct, typename="Industrial.SensorReading"):
    sensor_id: str
    timestamp_ns: int
    value: float
    quality: int
    key("sensor_id")


qos = Qos(
    Policy.Reliability.Reliable(max_blocking_time=duration(milliseconds=100)),
    Policy.Durability.TransientLocal,
    Policy.History.KeepLast(10),
    Policy.Deadline(duration(milliseconds=500)),
    Policy.Liveliness.Automatic(lease_duration=duration(seconds=2)),
)

dp = DomainParticipant(0)
topic = Topic(dp, "SensorReading", SensorReading)

# Publisher side
writer = DataWriter(dp, topic, qos=qos)
writer.write(SensorReading("TT-101", time_ns(), 72.4, 192))

# Subscriber side (normally a separate process)
reader = DataReader(dp, topic, qos=qos)
sleep(0.5)
for sample in reader.take(10):
    print(sample)
```

#### Example: XML QoS Profile

QoS can be externalized so behavior changes without recompiling. The structure below follows the OMG DDS-XML style used by several vendors (element names vary).

```xml
<dds>
  <qos_library name="PlantQosLibrary">

    <!-- High-rate telemetry: latest value wins, lossy is acceptable -->
    <qos_profile name="TelemetryStream">
      <datawriter_qos>
        <reliability><kind>BEST_EFFORT_RELIABILITY_QOS</kind></reliability>
        <history><kind>KEEP_LAST_HISTORY_QOS</kind><depth>1</depth></history>
        <deadline><period><sec>0</sec><nanosec>100000000</nanosec></period></deadline>
      </datawriter_qos>
      <datareader_qos>
        <reliability><kind>BEST_EFFORT_RELIABILITY_QOS</kind></reliability>
        <history><kind>KEEP_LAST_HISTORY_QOS</kind><depth>1</depth></history>
        <deadline><period><sec>0</sec><nanosec>200000000</nanosec></period></deadline>
      </datareader_qos>
    </qos_profile>

    <!-- Configuration / setpoints: reliable, latched for late joiners -->
    <qos_profile name="StateLatched">
      <datawriter_qos>
        <reliability><kind>RELIABLE_RELIABILITY_QOS</kind></reliability>
        <durability><kind>TRANSIENT_LOCAL_DURABILITY_QOS</kind></durability>
        <history><kind>KEEP_LAST_HISTORY_QOS</kind><depth>1</depth></history>
      </datawriter_qos>
      <datareader_qos>
        <reliability><kind>RELIABLE_RELIABILITY_QOS</kind></reliability>
        <durability><kind>TRANSIENT_LOCAL_DURABILITY_QOS</kind></durability>
        <history><kind>KEEP_LAST_HISTORY_QOS</kind><depth>1</depth></history>
      </datareader_qos>
    </qos_profile>

  </qos_library>
</dds>
```

#### Example: Incompatible QoS

A writer publishes with `BEST_EFFORT`, while a reader requests `RELIABLE`.

**Output** (illustrative; wording varies by vendor)

```text
[PUB] Offered incompatible QoS: total_count=1, last_policy_id=RELIABILITY_QOS_POLICY_ID
[SUB] Requested incompatible QoS: total_count=1, last_policy_id=RELIABILITY_QOS_POLICY_ID
[SUB] Subscription matched: current_count=0
(no data received)
```

**Resolution:** set the writer to `RELIABLE` (offered $\ge$ requested), or relax the reader to `BEST_EFFORT`.

#### Example: ROS 2 QoS Mapping

ROS 2 exposes a subset of DDS QoS policies through its `rmw` layer, regardless of the underlying DDS implementation.

```cpp
// Sensor stream: best-effort, shallow queue
auto sensor_qos = rclcpp::SensorDataQoS();

// Latched configuration: reliable + transient_local
auto config_qos = rclcpp::QoS(rclcpp::KeepLast(1)).reliable().transient_local();

// Deadline and liveliness
auto ctrl_qos = rclcpp::QoS(rclcpp::KeepLast(10)).reliable()
    .deadline(std::chrono::milliseconds(100))
    .liveliness(RMW_QOS_POLICY_LIVELINESS_AUTOMATIC)
    .liveliness_lease_duration(std::chrono::seconds(2));
```

ROS 2 supports History, Depth, Reliability, Durability, Deadline, Lifespan, Liveliness, and Liveliness lease duration. Ownership, Partition, Presentation, and several other DDS policies are not exposed through the standard ROS 2 API.

### Example: Industrial Plant QoS Design

A boiler plant uses these topics.

| Topic | Purpose | Reliability | Durability | History | Deadline | Liveliness / Ownership |
| --- | --- | --- | --- | --- | --- | --- |
| `SensorReading` | 100 Hz process telemetry | `BEST_EFFORT` | `VOLATILE` | `KEEP_LAST(1)` | 200 ms | `AUTOMATIC`, 2 s |
| `Setpoint` | Operator/optimizer targets | `RELIABLE` | `TRANSIENT_LOCAL` | `KEEP_LAST(1)` | none | `AUTOMATIC` |
| `AlarmEvent` | Discrete events, none may be lost | `RELIABLE` | `TRANSIENT_LOCAL` | `KEEP_ALL` with limits | none | `AUTOMATIC` |
| `ControlOutput` | Redundant PID controller output | `RELIABLE` | `VOLATILE` | `KEEP_LAST(1)` | 50 ms | `MANUAL_BY_TOPIC`, 150 ms, `EXCLUSIVE` with strength 100 (primary) / 50 (standby) |
| `DeviceConfig` | Large, rarely changing blobs | `RELIABLE` | `TRANSIENT_LOCAL` | `KEEP_LAST(1)` | none | `AUTOMATIC`, async publishing |

Rationale:

- Telemetry tolerates loss but must detect stale sensors, so `BEST_EFFORT` plus DEADLINE.
- Setpoints must be known to late-joining controllers, so `TRANSIENT_LOCAL`.
- Alarms must not be dropped, so `RELIABLE` + `KEEP_ALL`, with explicit RESOURCE_LIMITS to prevent unbounded memory.
- Control outputs require fast failover: the standby writer takes over within the lease period when the primary stops asserting liveliness.

**Bandwidth estimate** for one telemetry stream (unicast to $N$ readers):

$$B = N \cdot f \cdot (S_{payload} + S_{overhead}) \cdot 8$$

With $f = 1000$ Hz, $S_{payload} = 64$ B, and an assumed protocol overhead of $S_{overhead} \approx 88$ B (RTPS header and submessages plus UDP/IP), each reader adds about $1.2$ Mbit/s. [Inference] Real overhead depends on inline QoS, key hashes, batching, and encapsulation options. Multicast or shared memory changes the scaling with $N$.

### Security (DDS-Security)

DDS-Security is implemented through pluggable, standardized service plugin interfaces (SPIs):

| Plugin | Function |
| --- | --- |
| **Authentication** | Verifies participant identity (typically X.509 certificates with PKI-based handshake). |
| **Access Control** | Enforces per-participant, per-domain, per-topic read/write permissions from signed **Governance** and **Permissions** XML documents. |
| **Cryptography** | Encrypts and/or signs data at the domain, topic, or submessage level (AES-GCM, plus GMAC for signing only). |
| **Logging** | Reports security events. |
| **Data Tagging** | Attaches metadata labels to data for tag-based access decisions. |

Typical deployment steps:

1. Create a Certificate Authority (CA) and issue one certificate per participant.
2. Author and sign the Governance document (domain-wide policy: encrypt discovery, protect topics, etc.).
3. Author and sign per-participant Permissions documents (allowed publish/subscribe topics and partitions).
4. Configure the participant's security properties (identity CA, certificate, private key, governance, permissions) through vendor-specific property names.
5. Validate with a negative test (unauthorized participant must fail to join or read).

Security adds CPU and latency overhead, and the impact should be measured for real-time loops. Secure discovery also exposes fewer metadata details to unauthorized observers.

### Transport, Performance, and Scalability

| Technique | Notes (vendor behavior varies) |
| --- | --- |
| **Shared memory / intra-host transports** | Bypasses the network stack for same-host participants; often large latency gains. |
| **Zero-copy / loaned samples** | Avoids serialization and copies for fixed-size types; requires specific type constraints. |
| **Multicast** | Reduces sender load with many readers, but depends on network support (IGMP snooping, routing). |
| **Async publishing and flow controllers** | Prevents large samples from starving small high-priority ones; shapes bursts. |
| **Fragmentation** (`DATA_FRAG`) | Needed for samples larger than the datagram size; tune fragment size to the MTU. |
| **Batching** | Combines small samples into one datagram; trades latency for throughput. |
| **Socket buffer sizing** | Increase OS receive buffers to avoid kernel-level drops at high rates. |
| **Discovery Server / static discovery** | Reduces discovery traffic and startup time in large systems. |
| **Domain and partition segmentation** | Limits fan-out and reduces unnecessary matching. |
| **TSN integration** | Combine TRANSPORT_PRIORITY and a DDS-TSN-capable stack for scheduled traffic on deterministic Ethernet. |

**Key Points**

- Use the smallest, keyed, fixed-size types practical for hot paths.
- Prefer `KEEP_LAST(1)` with `BEST_EFFORT` for streaming state, and reserve `KEEP_ALL` for true event streams.
- Measure latency, jitter, and throughput on target hardware, since published benchmarks rarely transfer directly.

### Interworking with Other IIoT Protocols

| Aspect | DDS | MQTT | OPC UA (Client/Server and PubSub) | AMQP | Kafka |
| --- | --- | --- | --- | --- | --- |
| Architecture | Brokerless peer-to-peer (gateways/routers optional) | Broker-centric | Client/server; PubSub with or without broker | Broker-centric | Broker cluster with distributed log |
| Data model | Typed, keyed, instance-aware | Opaque payload, topic string | Rich information model (address space) | Opaque payload with properties | Opaque records with keys |
| QoS richness | ~22 policies (timing, ownership, durability) | 3 delivery levels plus retain/LWT | Transport and subscription parameters | Acknowledgement and durability options | Retention, partitions, acks |
| Discovery | Automatic | Broker address configured | Discovery services / configured | Broker address configured | Broker bootstrap servers |
| Typical strength | Real-time control, edge and robotics | Constrained devices, cloud telemetry | Semantic interoperability, vendor-neutral device models | Enterprise messaging | High-volume analytics pipelines |
| Latency orientation | Low, deterministic | Moderate | Moderate to low (PubSub over UDP/TSN) | Moderate | Higher, throughput-oriented |

Common integration patterns:

- **Edge DDS, cloud MQTT/AMQP/Kafka:** a bridge application or router subscribes to DDS topics and republishes to the cloud, flattening keyed instances into topic hierarchies (e.g., `plant/line1/TT-101`).
- **DDS and OPC UA:** use the OMG DDS-OPCUA gateway mapping, or an application-level gateway that maps DDS topics to OPC UA nodes and variables.
- **Constrained devices:** use DDS-XRCE (Micro XRCE-DDS) with an Agent that represents the MCU inside the DDS data space.
- **WAN linking:** use vendor routing services or bridges to connect domains across networks without opening multicast across sites.

### Troubleshooting Checklist

| Symptom | Likely causes |
| --- | --- |
| Endpoints never discover each other | Different domain ID or domain tag; multicast blocked; wrong network interface selected; firewall blocking RTPS UDP ports; containers or NAT requiring unicast peers |
| Discovered but no data | Incompatible QoS; partition mismatch; type name or type mismatch; content filter rejecting everything; security permissions denying |
| Data stops under load | `RELIABLE` + undersized history or RESOURCE_LIMITS; writer blocked; receive-buffer overflow; slow reader |
| Late joiner gets no history | Writer not `TRANSIENT_LOCAL` or higher; `KEEP_LAST` depth too small; reader durability `VOLATILE` |
| Frequent deadline-missed | DEADLINE tighter than real publication period plus jitter; per-instance (not per-topic) semantics misunderstood |
| Ownership flapping | Lease too short for network jitter; strengths equal or mis-set |
| Samples vanish unexpectedly | LIFESPAN with unsynchronized clocks; TIME_BASED_FILTER; READER_DATA_LIFECYCLE auto-purge |
| Large-sample loss | Fragmentation over lossy network with `BEST_EFFORT`; MTU mismatch; insufficient socket buffers |

Useful tools include the vendor's introspection or monitoring utility, a packet capture with an RTPS dissector (Wireshark), and the status counters exposed by the API.

### Design Best Practices

1. Model data as keyed instances, and choose keys to match real-world identity (device, axis, zone).
2. Start from a small catalog of QoS profiles mapped to data classes (telemetry, state, event, command, bulk).
3. Always set DEADLINE and LIVELINESS on safety- or control-relevant topics so failures are detected, not assumed.
4. Bound every queue with explicit RESOURCE_LIMITS.
5. Use `@appendable` or `@mutable` types for long-lived systems, and plan type evolution.
6. Segment with domains for hard isolation, and with partitions for logical grouping.
7. Prefer WaitSets and short listeners over heavy listener logic.
8. Synchronize clocks (PTP/NTP) when using source timestamps, LIFESPAN, or `BY_SOURCE_TIMESTAMP`.
9. Enable DDS-Security on any network that is not physically isolated.
10. Test the failure paths: network partition, writer crash, slow reader, late joiner, and restart.

**Conclusion**

DDS provides a data-centric, brokerless, QoS-driven foundation for real-time industrial communication. Its strength comes from the combination of typed, keyed data; automatic discovery; the interoperable RTPS wire protocol; and a rich, contract-based QoS system. The QoS policies (reliability, durability, history, deadline, liveliness, ownership, partition, and the resource and lifecycle controls) let engineers state precisely how each data flow must behave, and the middleware enforces and monitors those contracts. Correct design depends on matching QoS between endpoints, bounding resources, monitoring statuses, and validating behavior under fault conditions.

**Related Topics**

- RTPS internals: writer/reader state machines, fragmentation, and heartbeat tuning
- DDS-XTypes: type objects, assignability rules, and dynamic types
- DDS-Security: PKI setup, governance and permissions authoring
- DDS-RPC and request/reply patterns
- DDS-XRCE, Micro XRCE-DDS, and micro-ROS for microcontrollers
- DDS-TSN and deterministic Ethernet configuration
- DDS-OPCUA gateways and semantic mapping of information models
- DDS routers and WAN/cloud bridging (DDS to MQTT, AMQP, Kafka)
- ROS 2 middleware selection (`rmw`) and QoS compatibility
- Latency, jitter, and throughput benchmarking methodology
- Discovery Server and large-scale discovery design
- Durability and persistence services for TRANSIENT and PERSISTENT data
## Data Distribution Service Fundamentals


### Overview and Motivation

The **Data Distribution Service (DDS)** is a vendor-neutral middleware standard from the Object Management Group (OMG). It provides **data-centric publish-subscribe** communication with a rich set of **Quality of Service (QoS)** policies. It is brokerless by default: applications discover each other automatically and exchange typed data directly, peer to peer.

DDS is widely used in robotics and automation because these systems share several needs:

- **Many-to-many data flows.** Sensors, estimators, planners, controllers, and loggers all exchange data.
- **Heterogeneous timing requirements.** Hard-deadline control signals, high-bandwidth sensor streams, and rarely changing configuration data run side by side.
- **Dynamic topology.** Nodes start, crash, restart, and join late, and the system must reconfigure without a central coordinator.
- **Language and platform diversity.** Real-time C/C++ controllers, Python tooling, microcontrollers, and cloud services all take part.

DDS is the default communication layer of ROS 2 through the ROS Middleware Interface (RMW). It also appears in automotive, aerospace, defense, medical, and industrial systems.

**Key Points**

- DDS standardizes both the **API** (DCPS) and the **wire protocol** (RTPS), so different vendor implementations can interoperate.
- "Data-centric" means the middleware understands the data model (types, keys, instances, lifecycles), not just opaque byte messages.
- There is no mandatory broker or master. Discovery is decentralized, although discovery servers and routers are available as options.
- Deterministic behavior comes from explicit QoS contracts between writers and readers, not from the DDS specification alone. Actual real-time performance depends on the implementation, OS, and network.

### Standards Family

DDS is a family of OMG specifications. Revisions change over time, so verify the current versions at omg.org. Versions at the time of writing: DDS 1.4, DDSI-RTPS 2.5, XTypes 1.3, DDS-Security 1.1.

| Specification | Role |
| --- | --- |
| **DDS (DCPS)** | Data-Centric Publish-Subscribe API, entity model, QoS, and behavior |
| **DDSI-RTPS** | Real-Time Publish-Subscribe wire protocol enabling vendor interoperability |
| **DDS-XTypes** | Extensible and dynamic topic types: type evolution, assignability, dynamic types |
| **DDS-SECURITY** | Authentication, access control, cryptography, logging, and data tagging |
| **DDS-RPC** | Request/reply (remote procedure call) semantics on top of DDS |
| **DDS-XRCE** | Protocol for resource-constrained devices (microcontrollers) via an agent |
| **IDL 4.x** | Interface Definition Language used to define data types |
| **DDS-WEB** | HTTP/REST access to a DDS domain |
| **DDS-OPCUA** | Gateway specification for interoperating with OPC UA |
| **DDS-TSN** | Mapping DDS traffic onto IEEE 802.1 Time-Sensitive Networking |

The DDS specification defines **conformance profiles**: Minimum, Content-Subscription, Persistence, Ownership, and Object Model. Implementations may support only some of them. A DLRL (Data Local Reconstruction Layer) is defined as an optional upper layer and is rarely implemented.

### Architecture Layers

```mermaid
flowchart TB
    APP["Application code<br/>(controllers, planners, drivers)"]
    RMW["Optional framework layer<br/>(e.g., ROS 2 RMW)"]
    DCPS["DCPS API<br/>Participants, Topics, Writers, Readers, QoS"]
    XT["XTypes<br/>Type system and serialization (CDR)"]
    SEC["DDS-Security plugins<br/>Auth, AccessControl, Crypto"]
    RTPS["DDSI-RTPS<br/>Discovery, reliability, fragmentation"]
    UDP["UDP/IP<br/>unicast and multicast"]
    TCP["TCP/TLS<br/>WAN and NAT traversal"]
    SHM["Shared memory<br/>same-host, low latency"]
    TSN["TSN / DiffServ<br/>traffic shaping"]

    APP --> RMW --> DCPS
    APP --> DCPS
    DCPS --> XT
    DCPS --> SEC
    DCPS --> RTPS
    SEC -.-> RTPS
    RTPS --> UDP
    RTPS --> TCP
    RTPS --> SHM
    RTPS --> TSN
```

The application uses the DCPS API. The middleware serializes samples using the type system, applies QoS rules, and exchanges RTPS messages over one or more transports. Transports such as shared memory and TCP are implementation extensions, not part of the baseline interoperability requirement (UDP/IP is).

### Data-Centric Model

#### The Global Data Space

DDS presents a **Global Data Space** per domain: a logical, shared store of typed data. Applications do not address one another. Writers publish samples to named **Topics**, and readers declare interest in Topics. The middleware matches them based on topic name, type, and QoS compatibility.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>DDS Global Data Space (svg_diagram)</title>
<rect x="1" y="1" width="758" height="378" rx="12" fill="#fafafa" stroke="#999" />
<text x="380" y="26" text-anchor="middle" font-weight="bold" font-size="15" fill="#222">DDS Global Data Space (svg_diagram)</text>
<text x="380" y="46" text-anchor="middle" fill="#555">Domain ID 0: endpoints match by Topic name, type, and QoS</text>
<text x="120" y="82" text-anchor="middle" font-weight="bold" fill="#8a5a00">Publishers (DataWriters)</text>
<text x="640" y="82" text-anchor="middle" font-weight="bold" fill="#1e6b41">Subscribers (DataReaders)</text>
<rect x="270" y="62" width="220" height="268" rx="12" fill="#e8f1fb" stroke="#3b78c2" />
<text x="380" y="82" text-anchor="middle" font-weight="bold" fill="#1d4f8a">Global Data Space</text>
<rect x="30" y="96" width="180" height="56" rx="8" fill="#fff4e0" stroke="#d08a1f" />
<text x="120" y="120" text-anchor="middle" font-weight="bold" fill="#222">Lidar driver</text>
<text x="120" y="139" text-anchor="middle" font-size="11" fill="#555">BEST_EFFORT, 10 Hz</text>
<rect x="30" y="172" width="180" height="56" rx="8" fill="#fff4e0" stroke="#d08a1f" />
<text x="120" y="196" text-anchor="middle" font-weight="bold" fill="#222">State estimator</text>
<text x="120" y="215" text-anchor="middle" font-size="11" fill="#555">RELIABLE, 100 Hz</text>
<rect x="30" y="248" width="180" height="56" rx="8" fill="#fff4e0" stroke="#d08a1f" />
<text x="120" y="272" text-anchor="middle" font-weight="bold" fill="#222">Motion planner</text>
<text x="120" y="291" text-anchor="middle" font-size="11" fill="#555">RELIABLE, DEADLINE 20 ms</text>
<rect x="290" y="96" width="180" height="56" rx="8" fill="#ffffff" stroke="#3b78c2" />
<text x="380" y="120" text-anchor="middle" font-weight="bold" fill="#222">Topic: scan</text>
<text x="380" y="139" text-anchor="middle" font-size="11" fill="#555">type LaserScan</text>
<rect x="290" y="172" width="180" height="56" rx="8" fill="#ffffff" stroke="#3b78c2" />
<text x="380" y="196" text-anchor="middle" font-weight="bold" fill="#222">Topic: pose</text>
<text x="380" y="215" text-anchor="middle" font-size="11" fill="#555">type Pose, key robot_id</text>
<rect x="290" y="248" width="180" height="56" rx="8" fill="#ffffff" stroke="#3b78c2" />
<text x="380" y="272" text-anchor="middle" font-weight="bold" fill="#222">Topic: cmd</text>
<text x="380" y="291" text-anchor="middle" font-size="11" fill="#555">type JointCommand</text>
<rect x="550" y="96" width="180" height="56" rx="8" fill="#e9f7ec" stroke="#2e8b57" />
<text x="640" y="120" text-anchor="middle" font-weight="bold" fill="#222">Mapper</text>
<text x="640" y="139" text-anchor="middle" font-size="11" fill="#555">BEST_EFFORT, KEEP_LAST 1</text>
<rect x="550" y="172" width="180" height="56" rx="8" fill="#e9f7ec" stroke="#2e8b57" />
<text x="640" y="196" text-anchor="middle" font-weight="bold" fill="#222">Controller</text>
<text x="640" y="215" text-anchor="middle" font-size="11" fill="#555">RELIABLE, KEEP_LAST 5</text>
<rect x="550" y="248" width="180" height="56" rx="8" fill="#e9f7ec" stroke="#2e8b57" />
<text x="640" y="272" text-anchor="middle" font-weight="bold" fill="#222">Actuator interface</text>
<text x="640" y="291" text-anchor="middle" font-size="11" fill="#555">RELIABLE, DEADLINE 50 ms</text>
<line x1="210" y1="124" x2="288" y2="124" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="210" y1="200" x2="288" y2="200" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="210" y1="276" x2="288" y2="276" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="470" y1="124" x2="548" y2="124" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="470" y1="200" x2="548" y2="200" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="470" y1="276" x2="548" y2="276" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="380" y="352" text-anchor="middle" font-size="12" fill="#555">Writers and readers never reference each other; QoS compatibility is evaluated per matched pair.</text>
</svg>

#### Topics, Types, Keys, Instances, and Samples

| Concept | Definition |
| --- | --- |
| **Topic** | A named channel binding a topic name to a data type and QoS. |
| **Type** | The structure of the data, defined in IDL (or dynamically via XTypes). |
| **Key** | One or more fields (`@key`) that identify a unique **instance** within a Topic. |
| **Instance** | A logical "object" identified by key value, such as one robot or one joint. A keyless Topic has a single instance. |
| **Sample** | One update of an instance, carrying a value plus metadata (`SampleInfo`). |

Keys turn a Topic into something like a table of continuously updated rows. Several DDS behaviors operate **per instance**: history depth, deadline monitoring, ownership arbitration, and lifecycle tracking. A single `joint_state` topic keyed by `robot_id` therefore supports an entire fleet without defining one topic per robot.

#### Instance Lifecycle

Each instance has an **instance state** visible to readers through `SampleInfo`:

| Instance state | Meaning |
| --- | --- |
| `ALIVE` | At least one writer is publishing the instance. |
| `NOT_ALIVE_DISPOSED` | A writer explicitly called `dispose()`, meaning the entity "no longer exists". |
| `NOT_ALIVE_NO_WRITERS` | All writers have unregistered or lost liveliness. |

`SampleInfo` also carries `sample_state` (`READ` / `NOT_READ`), `view_state` (`NEW` / `NOT_NEW`), `source_timestamp`, `instance_handle`, and a `valid_data` flag. Lifecycle notifications can arrive as samples with `valid_data = false`, so reader code must check the flag before using the data.

**Key Points**

- Use keys to model many similar entities (robots, joints, sensors) in one Topic. Do not multiply topic names.
- Disposal is an application-level "this entity is gone" signal. Unregistering is a "this writer stopped updating" signal.
- A Topic is a contract of name and type. QoS is negotiated separately between each writer-reader pair.

### Entities and Domain Structure

```mermaid
flowchart TD
    DPF["DomainParticipantFactory<br/>(singleton)"] --> DP["DomainParticipant<br/>(domainId)"]
    DP --> PUB["Publisher"]
    DP --> SUB["Subscriber"]
    DP --> TOP["Topic<br/>(name + type + QoS)"]
    DP --> CFT["ContentFilteredTopic<br/>(filter expression)"]
    PUB --> DW["DataWriter&lt;T&gt;"]
    SUB --> DR["DataReader&lt;T&gt;"]
    TOP -.-> DW
    TOP -.-> DR
    CFT -.-> DR
    DR --> RC["ReadCondition / QueryCondition"]
    DR --> SC["StatusCondition"]
    RC --> WS["WaitSet"]
    SC --> WS
    DW --> L1["Listener"]
    DR --> L2["Listener"]
```

| Entity | Responsibility |
| --- | --- |
| **DomainParticipant** | Entry point to a domain. Owns discovery, transports, and factories. Typically one per process. |
| **Publisher / Subscriber** | Group writers/readers; carry group-level QoS (`PARTITION`, `PRESENTATION`). |
| **Topic** | Binds name and type. |
| **DataWriter<T>** | Typed write interface (`write`, `dispose`, `unregister_instance`). |
| **DataReader<T>** | Typed read interface (`read`, `take`, conditions). |
| **Listener** | Callback object for status changes, invoked on middleware threads. |
| **Condition / WaitSet** | Synchronous wait mechanism: block until conditions trigger. |

Every entity has a **StatusCondition** and a set of **communication statuses**:

- `INCONSISTENT_TOPIC`
- `OFFERED_DEADLINE_MISSED` and `REQUESTED_DEADLINE_MISSED`
- `OFFERED_INCOMPATIBLE_QOS` and `REQUESTED_INCOMPATIBLE_QOS`
- `LIVELINESS_LOST` and `LIVELINESS_CHANGED`
- `PUBLICATION_MATCHED` and `SUBSCRIPTION_MATCHED`
- `SAMPLE_LOST` and `SAMPLE_REJECTED`
- `DATA_AVAILABLE` and `DATA_ON_READERS`

These statuses are the primary diagnostic and fault-detection surface for architects.

#### Domains and Port Mapping

A **domain** is an isolated communication universe identified by an integer `domainId`. Participants in different domains never exchange data. Domains can be further subdivided with **partitions** (logical name filters within a domain) and, in newer RTPS revisions, a **domain tag**.

For the standard UDP/IP mapping, RTPS derives well-known port numbers from the `domainId` $D$ and a `participantId` $P$:

$$\begin{aligned}
P_{\text{discovery, multicast}} &= PB + DG \cdot D + d_0 \\
P_{\text{discovery, unicast}} &= PB + DG \cdot D + d_1 + PG \cdot P \\
P_{\text{user, multicast}} &= PB + DG \cdot D + d_2 \\
P_{\text{user, unicast}} &= PB + DG \cdot D + d_3 + PG \cdot P
\end{aligned}$$

The default parameters are $PB = 7400$, $DG = 250$, $PG = 2$, $d_0 = 0$, $d_1 = 10$, $d_2 = 1$, $d_3 = 11$. The default discovery multicast address is `239.255.0.1`.

Example port assignments (default parameters):

| Domain $D$ | Participant $P$ | Discovery multicast | Discovery unicast | User multicast | User unicast |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 7400 | 7410 | 7401 | 7411 |
| 0 | 1 | 7400 | 7412 | 7401 | 7413 |
| 1 | 0 | 7650 | 7660 | 7651 | 7661 |

With the default parameters, domain IDs are limited to 0–232 by the 16-bit port range. Operating-system ephemeral port ranges can collide with high domain IDs on some platforms. ROS 2 guidance recommends the lower range (0–101) for portability.

**Key Points**

- Use one `DomainParticipant` per process. Each participant adds discovery traffic and resource overhead.
- Domain separation isolates discovery and traffic entirely. Partitions separate only at the endpoint-matching level, within a shared domain.
- Firewalls must permit the derived UDP port range. Port mismatches are a leading cause of "nodes can't see each other".

### Type System and IDL

Types are defined in OMG **IDL** and compiled by a vendor code generator into language-specific classes and serialization code. XTypes adds type evolution via **extensibility kinds**:

| Extensibility | Behavior | Typical use |
| --- | --- | --- |
| `@final` | No changes allowed after deployment. Most compact and fastest. | Fixed-layout real-time data |
| `@appendable` | New members may be appended at the end. | Types expected to grow |
| `@mutable` | Members identified by `@id`; order and presence can vary. Supports `@optional`. | Long-lived, evolving interfaces |

Reader and writer types need not be identical. XTypes defines **assignability** rules, so a reader with an older type can still consume data from a writer with a newer, compatible type. Type information is exchanged during discovery. Using `@key` on a different member set, or changing the extensibility kind inconsistently, causes mismatches or silent semantic errors, so treat key fields as immutable.

For deterministic real-time behavior, prefer **bounded** types: `string<N>`, `sequence<T, N>`, and fixed-size arrays. Bounded, plain types allow pre-allocation and, with supporting implementations, zero-copy transfer. Unbounded strings and sequences force dynamic allocation.

**Example**

```idl
module robot {
    const long MAX_JOINTS = 32;

    enum ControlMode { IDLE, POSITION, VELOCITY, TORQUE };

    @appendable
    struct JointState {
        @key string<32> robot_id;
        long long stamp_ns;
        sequence<double, MAX_JOINTS> position;
        sequence<double, MAX_JOINTS> velocity;
        sequence<double, MAX_JOINTS> effort;
    };

    @mutable
    struct JointCommand {
        @key string<32> robot_id;
        @id(1) long long stamp_ns;
        @id(2) ControlMode mode;
        @id(3) sequence<double, MAX_JOINTS> target;
        @id(4) @optional double max_velocity;
    };
};
```

Serialization uses **CDR (Common Data Representation)**, in versions XCDR1 and XCDR2. The latter adds support for delimited and parameter-list encodings used by appendable/mutable types. The data carries an encapsulation header identifying the representation and byte order. Alignment rules mean field ordering affects wire size.

### Quality of Service

QoS policies let applications state data-delivery, timing, and resource requirements declaratively. DDS 1.4 defines 22 policies.

#### Policy Reference

"RxO" means **Requested/Offered**: the policy is compared between the writer's offered and the reader's requested value when matching. "Mutable" means it can be changed after the entity is enabled.

| Policy | Applies to | RxO | Mutable | Purpose |
| --- | --- | --- | --- | --- |
| `USER_DATA` | Participant, Reader, Writer | No | Yes | Opaque application metadata distributed during discovery |
| `TOPIC_DATA` | Topic | No | Yes | Opaque metadata attached to a Topic |
| `GROUP_DATA` | Publisher, Subscriber | No | Yes | Opaque metadata attached to a group |
| `DURABILITY` | Topic, Reader, Writer | Yes | No | Whether late joiners receive past samples |
| `DURABILITY_SERVICE` | Topic, Writer | No | No | Configuration for the durability service (TRANSIENT/PERSISTENT) |
| `PRESENTATION` | Publisher, Subscriber | Yes | No | Access scope, coherent sets, ordered access |
| `DEADLINE` | Topic, Reader, Writer | Yes | Yes | Maximum interval between updates per instance |
| `LATENCY_BUDGET` | Topic, Reader, Writer | Yes | Yes | Hint for acceptable delivery delay (enables batching) |
| `OWNERSHIP` | Topic, Reader, Writer | Yes | No | SHARED or EXCLUSIVE writer ownership per instance |
| `OWNERSHIP_STRENGTH` | Writer | N/A | Yes | Arbitration value under EXCLUSIVE ownership |
| `LIVELINESS` | Topic, Reader, Writer | Yes | No | How and how often a writer proves it is alive |
| `TIME_BASED_FILTER` | Reader | N/A | Yes | Minimum separation between samples (downsampling) |
| `PARTITION` | Publisher, Subscriber | No | Yes | Logical name groups within a domain |
| `RELIABILITY` | Topic, Reader, Writer | Yes | No | BEST_EFFORT or RELIABLE delivery |
| `TRANSPORT_PRIORITY` | Topic, Writer | N/A | Yes | Hint for network prioritization (e.g., DSCP) |
| `LIFESPAN` | Topic, Writer | N/A | Yes | Sample expiry time |
| `DESTINATION_ORDER` | Topic, Reader, Writer | Yes | No | Order by reception or source timestamp |
| `HISTORY` | Topic, Reader, Writer | No | No | KEEP_LAST(depth) or KEEP_ALL |
| `RESOURCE_LIMITS` | Topic, Reader, Writer | No | No | Bounds on samples, instances, samples per instance |
| `ENTITY_FACTORY` | Factory, Participant, Publisher, Subscriber | No | Yes | Auto-enable behavior for created entities |
| `WRITER_DATA_LIFECYCLE` | Writer | N/A | Yes | `autodispose_unregistered_instances` |
| `READER_DATA_LIFECYCLE` | Reader | N/A | Yes | Purge delays for no-writer / disposed instances |

#### Request/Offered Matching Rules

A writer and a reader match only if they share a domain, topic name, and compatible type, have overlapping partitions, are permitted by security, **and** their RxO policies are compatible. If an RxO policy is incompatible, the pair does not match and both sides raise an *incompatible QoS* status.

| Policy | Compatibility rule |
| --- | --- |
| `RELIABILITY` | offered $\succeq$ requested, where RELIABLE $\succ$ BEST_EFFORT |
| `DURABILITY` | offered $\succeq$ requested, where PERSISTENT $\succ$ TRANSIENT $\succ$ TRANSIENT_LOCAL $\succ$ VOLATILE |
| `DEADLINE` | offered period $\le$ requested period |
| `LATENCY_BUDGET` | offered duration $\le$ requested duration |
| `LIVELINESS` | kind: MANUAL_BY_TOPIC $\succ$ MANUAL_BY_PARTICIPANT $\succ$ AUTOMATIC. Lease: offered $\le$ requested |
| `OWNERSHIP` | kinds must be equal |
| `DESTINATION_ORDER` | BY_SOURCE_TIMESTAMP $\succ$ BY_RECEPTION_TIMESTAMP |
| `PRESENTATION` | access scope: GROUP $\succ$ TOPIC $\succ$ INSTANCE. If coherent/ordered access is requested, it must be offered |

Compactly, for the deadline case:

$$T_{\text{deadline, offered}} \le T_{\text{deadline, requested}}$$

Internal consistency rules apply within a single entity's QoS:

$$\text{depth} \le \text{max\_samples\_per\_instance} \le \text{max\_samples}$$



$$\text{minimum\_separation} \le \text{deadline.period}$$

**Common mismatch scenarios**

- A `RELIABLE` reader never matches a `BEST_EFFORT` writer.
- A `TRANSIENT_LOCAL` reader never matches a `VOLATILE` writer.
- A `DEADLINE` offered at 100 ms cannot satisfy a request of 50 ms.

#### Core Policy Interactions

**Reliability, History, and Durability.** These three policies interact heavily.

- `RELIABLE` guarantees delivery only of samples that remain in the writer's history. With `KEEP_LAST(n)`, a slow reader can miss samples that the writer overwrote before they were acknowledged. Only `KEEP_ALL` (bounded by `RESOURCE_LIMITS`) offers lossless delivery.
- With `KEEP_ALL` and `RELIABLE`, a full writer history makes `write()` block for up to `max_blocking_time`, then return a timeout error.
- `TRANSIENT_LOCAL` makes the writer retain the last `depth` samples per instance and deliver them to late-joining matched readers. This is the standard pattern for "latched" data such as static transforms, maps, and configuration.
- `TRANSIENT` and `PERSISTENT` rely on a durability service that outlives writers. Support depends on the implementation.

**Deadline, Liveliness, and Lifespan.**

- `DEADLINE` is evaluated per instance. It triggers `REQUESTED_DEADLINE_MISSED` on the reader and `OFFERED_DEADLINE_MISSED` on the writer when the update interval is exceeded. It detects stalled data streams.
- `LIVELINESS` detects stalled writers or participants. `AUTOMATIC` relies on middleware-generated assertions. `MANUAL_BY_*` requires the application to write or call `assert_liveliness()`, which also proves the application logic (not just the process) is alive.
- `LIFESPAN` discards samples older than the configured duration, so stale commands are never acted upon.

**Ownership and redundancy.** With `OWNERSHIP = EXCLUSIVE`, only the writer with the highest `OWNERSHIP_STRENGTH` that is still alive delivers samples for each instance. When it fails (liveliness lease expires or deadline is missed), the next-strongest writer takes over automatically. Ownership is evaluated per instance.

**Partitions.** Partition names (with wildcard support) are matched between publishers and subscribers. Use them to separate robots, cells, or modes within one domain without separate participants.

**Presentation.** `access_scope = GROUP` with `coherent_access` lets related updates (for example, a pose and its covariance written to different topics) be delivered as an atomic set. `ordered_access` preserves cross-topic write order.

**Time-based filter and content filtering.**

- `TIME_BASED_FILTER.minimum_separation` downsamples at the reader. A 100 ms separation limits a 50 Hz stream to at most 10 Hz for that reader.
- A `ContentFilteredTopic` applies a SQL-like filter expression, for example `robot_id = 'arm_01' AND position[0] > 0.5`. Implementations may filter at the writer, the reader, or both. Writer-side filtering saves bandwidth.

#### QoS Starting Points for Robotics Data Classes

These are heuristic starting points, not normative values. Tune them against measured behavior.

| Data class | Reliability | Durability | History | Additional policies |
| --- | --- | --- | --- | --- |
| High-rate sensor streams (lidar, camera) | BEST_EFFORT | VOLATILE | KEEP_LAST 1–5 | `TIME_BASED_FILTER` for slow consumers |
| Control commands (cyclic) | BEST_EFFORT or RELIABLE | VOLATILE | KEEP_LAST 1 | `DEADLINE`, `LIFESPAN`, `TRANSPORT_PRIORITY` |
| State estimates, odometry | RELIABLE or BEST_EFFORT | VOLATILE | KEEP_LAST 1–10 | `DEADLINE` |
| Configuration, calibration, maps, static transforms | RELIABLE | TRANSIENT_LOCAL | KEEP_LAST 1 | Late joiners receive last value |
| Events, alarms, mode changes | RELIABLE | TRANSIENT_LOCAL (if state-like) | KEEP_ALL or KEEP_LAST N | `RESOURCE_LIMITS` |
| Heartbeats, watchdogs | BEST_EFFORT | VOLATILE | KEEP_LAST 1 | `LIVELINESS`, `DEADLINE` |
| Redundant controllers | RELIABLE | VOLATILE | KEEP_LAST 1 | `OWNERSHIP = EXCLUSIVE`, `OWNERSHIP_STRENGTH`, `LIVELINESS` |

**Key Points**

- QoS is a contract. Incompatibility prevents the connection entirely rather than degrading silently.
- Reliability is relative to history depth. "RELIABLE" does not mean "lossless".
- Prefer `DEADLINE` and `LIVELINESS` as built-in fault detectors rather than hand-written timeout logic.

### Discovery

DDS endpoints find each other without a central registry. The standard mechanism is the **Simple Discovery Protocol (SDP)**, composed of two phases.

1. **SPDP (Simple Participant Discovery Protocol).** Each participant periodically announces itself (GUID, locators, lease duration, supported built-in endpoints) via best-effort messages. These go to the well-known multicast locator and/or to configured unicast "initial peers".
2. **SEDP (Simple Endpoint Discovery Protocol).** Once two participants discover each other, they exchange reliable messages over built-in endpoints. These messages describe each user Topic, DataWriter, and DataReader, including type information and QoS. Each side then performs matching locally.

```mermaid
sequenceDiagram
    participant A as Participant A
    participant M as Multicast group
    participant B as Participant B
    A->>M: SPDP announce (GUID, locators, lease)
    M->>B: SPDP announce
    B->>A: SPDP announce (multicast or unicast)
    Note over A,B: Participants discovered, built-in SEDP endpoints paired
    A->>B: SEDP DATA (writer: topic, type, QoS)
    B->>A: SEDP DATA (reader: topic, type, QoS)
    Note over A,B: Local matching: topic, type, partition, RxO QoS
    A->>B: DATA (user samples)
```

Participants refresh announcements periodically, and a participant whose lease expires is removed together with all of its endpoints. Announcement periods and lease durations are configurable, and defaults vary by vendor.

#### Built-in Topics

DDS exposes discovery information as readable topics: `DCPSParticipant`, `DCPSTopic`, `DCPSPublication`, and `DCPSSubscription`. Monitoring tools read them to build a live graph of the system, and applications can use them for runtime introspection.

#### Discovery Scalability

With $N$ participants each announcing every $T_{\text{announce}}$ seconds via multicast, the number of announcements received across the domain grows as follows. Behavior varies by implementation and by whether multicast is used.

$$M_{\text{SPDP}} \approx \frac{N(N-1)}{T_{\text{announce}}}\ \text{messages/s}$$

SEDP matching work grows with the product of writers and readers per Topic, $O(W \times R)$. In large fleets or processes with many nodes, this "discovery storm" can dominate startup time and network load.

Mitigations:

| Technique | Description |
| --- | --- |
| **Discovery server / cloud discovery** | Participants register with one or more servers that relay discovery data, replacing the all-to-all pattern (for example, Fast DDS Discovery Server, RTI Cloud Discovery Service). |
| **Initial peers / static peers** | Unicast announcement lists for networks without multicast (Wi-Fi, cloud, VPN). |
| **Static discovery** | Pre-configured endpoint definitions skip SEDP for fixed systems. |
| **Localhost-only / discovery range limits** | Restrict discovery to the host or subnet. |
| **Domain/partition separation** | Keep unrelated subsystems from discovering each other. |
| **Fewer participants** | Use one participant per process rather than per node or thread. |

### RTPS Wire Protocol

**RTPS (Real-time Publish-Subscribe)** is the interoperable protocol beneath DDS. It was designed to run over unreliable datagram transports and to provide its own reliability layer.

#### Message Structure

An RTPS message consists of a 20-byte header (the `RTPS` magic, protocol version, vendor ID, and a 12-byte GUID prefix) followed by **submessages**.

| Submessage | Purpose |
| --- | --- |
| `DATA` | Carries a serialized sample, or key/dispose/unregister information |
| `DATA_FRAG` | One fragment of a sample too large for one message |
| `HEARTBEAT` | Writer announces the range of sequence numbers it holds (first, last) |
| `HEARTBEAT_FRAG` | Writer announces available fragments |
| `ACKNACK` | Reader acknowledges received samples and requests missing ones (bitmap) |
| `NACK_FRAG` | Reader requests missing fragments |
| `GAP` | Writer declares sequence numbers as irrelevant (filtered, overwritten, or expired) |
| `INFO_TS` | Source timestamp for following submessages |
| `INFO_SRC`, `INFO_DST`, `INFO_REPLY` | Source, destination, and reply-address metadata |
| `PAD` | Alignment padding |

DDS-Security wraps messages in additional prefix/postfix submessages (`SEC_PREFIX`, `SEC_BODY`, `SEC_POSTFIX`, `SRTPS_PREFIX`, `SRTPS_POSTFIX`) for encryption and authentication.

Every endpoint has a 16-byte **GUID** (12-byte participant prefix plus a 4-byte entity ID). Each writer assigns monotonically increasing 64-bit **sequence numbers** starting from 1, so the pair (writer GUID, sequence number) uniquely identifies a sample. Timestamps use `Time_t`: seconds since the Unix epoch plus a 32-bit fractional part in units of $2^{-32}$ s.

#### Reliable Protocol

A **stateful reliable writer** keeps a "reader proxy" per matched reader, and a reliable reader keeps a "writer proxy". The writer periodically sends `HEARTBEAT`; the reader answers with `ACKNACK`; the writer retransmits missing samples.

```mermaid
sequenceDiagram
    participant W as Writer (reliable, stateful)
    participant R as Reader (reliable, stateful)
    W->>R: DATA seq=1
    W-xR: DATA seq=2 (lost in network)
    W->>R: DATA seq=3
    W->>R: HEARTBEAT first=1 last=3
    R->>W: ACKNACK base=2, missing={2}
    W->>R: DATA seq=2 (retransmit)
    W->>R: HEARTBEAT first=1 last=3
    R->>W: ACKNACK base=4 (all received)
```

A **best-effort** writer is stateless: it sends `DATA` with no heartbeats, and the reader tolerates gaps. Tunable parameters (heartbeat period, NACK response delay, and retransmission limits) trade recovery latency against traffic and CPU load, and their names and defaults are vendor-specific.

#### Fragmentation

Samples larger than the configured maximum message size (bounded by the UDP datagram limit and often further limited by the MTU) are split into `DATA_FRAG` submessages and reassembled at the reader. On lossy links, such as Wi-Fi, UDP/IP-level fragmentation is fragile because losing one IP fragment loses the whole datagram. Keep message sizes below the path MTU, or use middleware-level fragmentation with a small maximum message size so retransmissions work at fragment granularity.

### Transports

| Transport | Characteristics |
| --- | --- |
| **UDP/IP (v4/v6)** | Baseline interoperable transport. Supports multicast discovery and data. |
| **TCP (with optional TLS)** | For WAN, NAT traversal, and networks that block UDP or multicast. Vendor-specific. |
| **Shared memory** | Same-host communication that bypasses the network stack. Latency is much lower, and large samples can often be shared without copying. Vendor-specific. |
| **Zero-copy / loaned samples** | The writer obtains a buffer from middleware, fills it in place, and publishes it. Typically requires fixed-size, plain data types. |
| **TSN / DiffServ** | `TRANSPORT_PRIORITY` can map to DSCP markings. DDS-TSN addresses scheduled traffic on Ethernet. |
| **DDS-XRCE** | A lightweight client talks to an agent that proxies it into the DDS domain. Used by micro-ROS on microcontrollers (for example, via the Micro XRCE-DDS Agent). |

### Data Access: Listeners, WaitSets, and read vs take

| Mechanism | Behavior | Guidance |
| --- | --- | --- |
| **Listener** | Callback invoked on a middleware thread when a status changes or data arrives | Keep callbacks short and non-blocking; never call blocking operations. |
| **WaitSet + Conditions** | Application thread blocks until a condition triggers (`StatusCondition`, `ReadCondition`, `QueryCondition`, `GuardCondition`) | Preferred for deterministic, application-controlled threading. |
| **Polling** | Periodic `read`/`take` | Simple; suited to cyclic control loops. |

- `read()` returns samples and leaves them in the reader's cache (marking them `READ`).
- `take()` returns and removes samples from the cache.
- `ReadCondition` and `QueryCondition` select samples by sample/view/instance state or by a query expression.

### Example: Publisher and Subscriber

The following example uses the ISO/IEC C++ PSM style as implemented by Eclipse Cyclone DDS's C++ binding. Method names, QoS helper spellings, and generated accessors can differ between vendors and versions, so verify against the target implementation.

**Example**

Publisher:

```cpp
#include <chrono>
#include <iostream>
#include <thread>
#include <dds/dds.hpp>
#include "JointState.hpp"   // generated from the IDL

using namespace std::chrono_literals;

int main() {
    auto now_ns = [] {
        return std::chrono::duration_cast<std::chrono::nanoseconds>(
            std::chrono::system_clock::now().time_since_epoch()).count();
    };

    dds::domain::DomainParticipant participant(0);
    dds::topic::Topic<robot::JointState> topic(participant, "robot/joint_state");
    dds::pub::Publisher publisher(participant);

    dds::pub::qos::DataWriterQos qos = publisher.default_datawriter_qos();
    qos << dds::core::policy::Reliability::Reliable()
        << dds::core::policy::History::KeepLast(5)
        << dds::core::policy::Durability::Volatile()
        << dds::core::policy::Deadline(dds::core::Duration::from_millisecs(50));

    dds::pub::DataWriter<robot::JointState> writer(publisher, topic, qos);

    // Avoid losing the first samples: wait for at least one matched reader.
    while (writer.publication_matched_status().current_count() == 0) {
        std::this_thread::sleep_for(100ms);
    }

    robot::JointState msg;
    msg.robot_id("arm_01");
    for (int i = 0; i < 100; ++i) {
        msg.stamp_ns(now_ns());
        msg.position() = {0.0, 0.01 * i, 0.2};
        writer.write(msg);
        std::this_thread::sleep_for(20ms);   // 50 Hz
    }
    return 0;
}
```

Subscriber with a WaitSet and deadline monitoring:

```cpp
#include <iostream>
#include <dds/dds.hpp>
#include "JointState.hpp"

int main() {
    dds::domain::DomainParticipant participant(0);
    dds::topic::Topic<robot::JointState> topic(participant, "robot/joint_state");
    dds::sub::Subscriber subscriber(participant);

    dds::sub::qos::DataReaderQos qos = subscriber.default_datareader_qos();
    qos << dds::core::policy::Reliability::Reliable()
        << dds::core::policy::History::KeepLast(5)
        << dds::core::policy::Durability::Volatile()
        << dds::core::policy::Deadline(dds::core::Duration::from_millisecs(100));

    dds::sub::DataReader<robot::JointState> reader(subscriber, topic, qos);

    dds::core::cond::WaitSet waitset;
    dds::sub::cond::ReadCondition data_cond(
        reader, dds::sub::status::DataState::new_data());
    waitset += data_cond;

    dds::core::cond::StatusCondition status_cond(reader);
    status_cond.enabled_statuses(
        dds::core::status::StatusMask::requested_deadline_missed());
    waitset += status_cond;

    while (true) {
        try {
            waitset.wait(dds::core::Duration::from_secs(2));
        } catch (const dds::core::TimeoutError&) {
            std::cout << "[subscriber] no activity for 2 s\n";
            continue;
        }

        for (const auto& sample : reader.take()) {
            if (!sample.info().valid()) continue;   // dispose/unregister notification
            const robot::JointState& js = sample.data();
            std::cout << "[subscriber] robot_id=" << js.robot_id()
                      << " stamp_ns=" << js.stamp_ns()
                      << " q0=" << js.position()[0] << "\n";
        }

        auto missed = reader.requested_deadline_missed_status();
        if (missed.total_count_change() > 0) {
            std::cout << "[subscriber] deadline missed, total="
                      << missed.total_count() << "\n";
        }
    }
}
```

Content-filtered reader for one robot of a fleet:

```cpp
dds::topic::ContentFilteredTopic<robot::JointState> cft(
    topic, "joint_state_arm01",
    dds::topic::Filter("robot_id = 'arm_01'"));
dds::sub::DataReader<robot::JointState> filtered_reader(subscriber, cft, qos);
```

**Output**

The exact output formatting depends on your code. This is illustrative console output from running both programs:

```text
[subscriber] robot_id=arm_01 stamp_ns=1759660800123456789 q0=0
[subscriber] robot_id=arm_01 stamp_ns=1759660800143512345 q0=0
[subscriber] robot_id=arm_01 stamp_ns=1759660800163498765 q0=0
...
[subscriber] deadline missed, total=1     <- if the publisher stalls for more than 100 ms
[subscriber] no activity for 2 s          <- after the publisher exits
```

### Security

**DDS-Security** defines pluggable service interfaces. The built-in plugins are the interoperable baseline.

| Plugin | Built-in implementation | Function |
| --- | --- | --- |
| **Authentication** | PKI-DH (X.509 certificates, Diffie-Hellman key agreement) | Verifies participant identity |
| **Access Control** | Signed XML `Permissions` + `Governance` documents | Authorizes domain joining and per-topic read/write |
| **Cryptographic** | AES-GCM / GMAC | Signs or encrypts payloads, submessages, or whole RTPS messages |
| **Logging** | Security event log | Auditing |
| **Data Tagging** | Per-sample tags | Fine-grained data classification |

Artifacts include an identity CA certificate, a permissions CA certificate, per-participant identity certificates and private keys, and signed (S/MIME) `governance` and `permissions` documents.

**Governance** (domain-wide policy) specifies protection kinds (`NONE`, `SIGN`, `ENCRYPT`, plus `_WITH_ORIGIN_AUTHENTICATION` variants for data) for discovery, liveliness, RTPS messages, metadata, and data. **Permissions** (per participant) specify which topics and partitions each subject may publish or subscribe to.

**Example**

Abbreviated governance rule (the surrounding `<dds>` root and namespace declarations are omitted):

```xml
<domain_access_rules>
  <domain_rule>
    <domains><id>0</id></domains>
    <allow_unauthenticated_participants>false</allow_unauthenticated_participants>
    <enable_join_access_control>true</enable_join_access_control>
    <discovery_protection_kind>ENCRYPT</discovery_protection_kind>
    <liveliness_protection_kind>SIGN</liveliness_protection_kind>
    <rtps_protection_kind>SIGN</rtps_protection_kind>
    <topic_access_rules>
      <topic_rule>
        <topic_expression>rt/*</topic_expression>
        <enable_discovery_protection>true</enable_discovery_protection>
        <enable_liveliness_protection>false</enable_liveliness_protection>
        <enable_read_access_control>true</enable_read_access_control>
        <enable_write_access_control>true</enable_write_access_control>
        <metadata_protection_kind>ENCRYPT</metadata_protection_kind>
        <data_protection_kind>ENCRYPT</data_protection_kind>
      </topic_rule>
    </topic_access_rules>
  </domain_rule>
</domain_access_rules>
```

In ROS 2, the SROS2 tooling (`ros2 security ...`) generates keystores, enclaves, and these documents. Security adds CPU cost and handshake time at startup, and certificate lifecycle management (rotation, revocation, validity windows) becomes an operational concern.

### Mapping to ROS 2

ROS 2 layers its client libraries on the **RMW** abstraction, which maps ROS concepts onto DDS entities. Which DDS implementation is the default has varied across ROS 2 distributions, so check the target distribution's documentation.

| ROS 2 concept | DDS mapping |
| --- | --- |
| Context | `DomainParticipant` (one per context in current designs) |
| Topic `/foo` | DDS Topic `rt/foo` |
| Publisher / Subscription | `DataWriter` / `DataReader` |
| Service | Request and reply Topics (`rq/...`, `rr/...`) with correlation identifiers |
| `ROS_DOMAIN_ID` | DDS `domainId` |
| QoS profile | DDS QoS policies (subset exposed) |

Default ROS 2 QoS profiles (verify for your distribution):

| Profile | Reliability | Durability | History |
| --- | --- | --- | --- |
| Default | RELIABLE | VOLATILE | KEEP_LAST 10 |
| Sensor data | BEST_EFFORT | VOLATILE | KEEP_LAST 5 |
| Services | RELIABLE | VOLATILE | KEEP_LAST 10 |
| Parameters | RELIABLE | VOLATILE | KEEP_LAST 1000 |
| Static transforms (conventional) | RELIABLE | TRANSIENT_LOCAL | KEEP_LAST 1 |

```python
from rclpy.qos import (QoSProfile, ReliabilityPolicy, DurabilityPolicy,
                       HistoryPolicy, LivelinessPolicy)
from rclpy.duration import Duration

qos = QoSProfile(
    history=HistoryPolicy.KEEP_LAST,
    depth=5,
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.VOLATILE,
    deadline=Duration(seconds=0, nanoseconds=20_000_000),
    liveliness=LivelinessPolicy.AUTOMATIC,
    liveliness_lease_duration=Duration(seconds=1),
)
# node.create_subscription(JointState, "joint_states", callback, qos)
```

Useful commands (behavior may vary by distribution and RMW):

```bash
# Select the DDS implementation and domain
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
export ROS_DOMAIN_ID=7

# Inspect the QoS of every endpoint on a topic (reveals incompatibilities)
ros2 topic info /joint_states --verbose

# Fast DDS discovery server instead of multicast discovery
fastdds discovery --server-id 0
export ROS_DISCOVERY_SERVER=127.0.0.1:11811
```

Discovery-range controls changed across ROS 2 distributions. Newer releases use `ROS_AUTOMATIC_DISCOVERY_RANGE` and `ROS_STATIC_PEERS`, while older ones use `ROS_LOCALHOST_ONLY`, now deprecated in newer distributions. Check the documentation for your distribution.

### Architecture Patterns for Robotics and Automation

#### Domain, Partition, and Topic Organization

| Strategy | Isolation | Discovery cost | Notes |
| --- | --- | --- | --- |
| **Domain per robot / cell** | Full | Low per domain | Cross-robot sharing requires a bridge or router. |
| **One shared domain, partition per robot** | Endpoint-level | Participants still discover each other | Simple fleet-wide visibility. Partitions separate matching but not discovery traffic. |
| **Keyed topics (key = robot_id)** | Instance-level | One set of endpoints for all robots | Efficient for homogeneous fleets. Per-instance deadline/ownership. |
| **Namespaces in topic names** | None (naming only) | One endpoint set per namespace | ROS 2 convention. Topic count grows with fleet size. |

Choosing between these is a design judgment: per-robot domains generally reduce discovery load but complicate fleet-wide data sharing [Inference].

#### Redundant Controllers with Automatic Failover

Configure the primary and backup controllers as writers on the same command Topic and instance:

| Setting | Primary | Backup |
| --- | --- | --- |
| `OWNERSHIP` | EXCLUSIVE | EXCLUSIVE |
| `OWNERSHIP_STRENGTH` | 100 | 50 |
| `LIVELINESS` | AUTOMATIC or MANUAL, lease 200 ms | same |
| `DEADLINE` | 20 ms | 20 ms |

The actuator-side reader requests EXCLUSIVE ownership. Both controllers can run and publish concurrently, but only the strongest live writer's samples are delivered. If the primary stops asserting liveliness, the backup's samples take over. The worst-case takeover time is approximately the lease duration plus detection and scheduling jitter [Inference]. Both controllers must be kept in sync by the application, because DDS arbitrates only the output.

#### Bridging Domains and Networks

Routers and bridges (for example, the eProsima DDS Router, RTI Routing Service, or Zenoh bridges) connect domains or tunnel DDS over WANs. Use them for:

- Edge-to-cloud links
- Crossing NAT or firewalls
- Filtering which topics leave a robot
- Joining Wi-Fi-connected robots to a wired control network without multicast

#### Large Data and Wireless Links

- For images and point clouds, use BEST_EFFORT with shallow history, small maximum message sizes, and consider same-host shared memory or loaned samples.
- Multicast over Wi-Fi is often unreliable or slow, so prefer unicast peers or a discovery server.
- When sending to $N_r$ remote readers by unicast, wire bandwidth multiplies: $B_{\text{unicast}} \approx f \cdot s_{\text{wire}} \cdot N_r$, where $f$ is the publish rate and $s_{\text{wire}}$ the on-wire sample size. Multicast reduces this to roughly $f \cdot s_{\text{wire}}$ where it works reliably.

#### Hard Real-Time Considerations

- DDS defines behavior and an API but does not by itself guarantee bounded latency. Real-time behavior depends on the implementation, operating system scheduling, memory allocation, and the network.
- Use bounded and fixed-size types, preallocated resources, `RESOURCE_LIMITS`, thread priorities, CPU pinning, and shared memory or TSN where available.
- Avoid heavy work inside listener callbacks, which run on middleware threads.
- Safety-certified use requires an implementation and process certified for the target standard. The DDS specification does not provide this.

### Performance and Sizing

End-to-end latency decomposes approximately as:

$$L \approx L_{\text{serialize}} + L_{\text{queue}} + L_{\text{transport}} + L_{\text{deserialize}} + L_{\text{schedule}}$$

Writer-side memory is dominated by history:

$$M_{\text{writer}} \approx I \cdot d \cdot s$$

Here $I$ is the number of instances, $d$ the history depth, and $s$ the serialized sample size plus per-sample overhead. Reader-side memory scales similarly per reader. `RESOURCE_LIMITS` should be set to bound both.

Tuning checklist:

- Match history depth to consumer speed and loss tolerance. Use depth 1 for "latest value" semantics.
- Use `TIME_BASED_FILTER` or reader-side downsampling for slow consumers on fast topics.
- Tune heartbeat and NACK-response parameters for the required recovery latency. Aggressive values increase control traffic.
- Use asynchronous publishing or flow control for large samples so a single big write does not monopolize the network.
- Set `TRANSPORT_PRIORITY` together with network-level QoS (DSCP/VLAN/TSN).
- Pre-register instances and avoid per-sample dynamic allocation in hot paths.
- Measure with the vendor's performance tools (for example, `ddsperf` for Cyclone DDS) on the target hardware and network.

### Troubleshooting

| Symptom | Likely causes | Diagnostic |
| --- | --- | --- |
| Endpoints never match | Different domain IDs; firewall blocking the UDP port range; multicast disabled; containers on separate networks | Check `domainId`, derived ports, `SUBSCRIPTION_MATCHED` / `PUBLICATION_MATCHED` statuses |
| Discovered but no data | Incompatible QoS (e.g., RELIABLE reader vs BEST_EFFORT writer); non-overlapping partitions; type mismatch | Check `*_INCOMPATIBLE_QOS` statuses; `ros2 topic info -v` |
| Late joiners miss initial data | Durability VOLATILE | Use TRANSIENT_LOCAL on both sides |
| Dropped samples under load | Shallow KEEP_LAST; slow reader; best-effort on lossy network; oversized messages over Wi-Fi | `SAMPLE_LOST` / `SAMPLE_REJECTED`; raise depth or reduce rate and size |
| `write()` blocks or times out | RELIABLE + KEEP_ALL with full history | Increase limits, fix the slow reader, or use KEEP_LAST |
| Long startup / network storm | Many participants using multicast SPDP | Discovery server, initial peers, fewer participants |
| Out-of-order or stale data | Reception-timestamp ordering; clock skew with source-timestamp ordering | Synchronize clocks (PTP/NTP); choose `DESTINATION_ORDER` deliberately |
| Security handshake fails | Expired or untrusted certificates; governance/permissions mismatch; unsigned documents | Check certificate validity, signatures, and subject names |

Useful tools include Wireshark's RTPS dissector (filter `rtps`), vendor monitors (RTI Admin Console, Fast DDS Monitor), and the built-in discovery topics.

### Implementations and Interoperability

| Implementation | License model | Notes |
| --- | --- | --- |
| **eProsima Fast DDS** | Open source (Apache 2.0) | Common in ROS 2. Discovery Server, built-in shared memory. |
| **Eclipse Cyclone DDS** | Open source (Eclipse) | Lean footprint. Optional shared-memory support via Iceoryx. |
| **RTI Connext DDS** | Commercial | Broad tooling and certifiable variants. |
| **OpenDDS** | Open source | C++ and Java bindings. |
| **Other commercial stacks** | Commercial | e.g., GurumDDS, CoreDX DDS. |

RTPS enables cross-vendor interoperability. In practice, defaults, optional features (shared memory, TCP, durability services, security details, and XTypes coverage), and QoS interpretations can differ. Test the exact vendor and version combinations in your system.

### Comparison with Other Middleware

| Aspect | DDS | MQTT | OPC UA | Zenoh | gRPC |
| --- | --- | --- | --- | --- | --- |
| **Model** | Data-centric pub/sub | Broker-based pub/sub | Client/server plus pub/sub with an information model | Pub/sub plus query | RPC (with streaming) |
| **Broker** | Not required | Required | Not required for client/server | Routers optional | Not applicable |
| **Typing** | Typed (IDL) | Payload-agnostic | Rich semantic types | Payload-agnostic | Typed (Protobuf) |
| **QoS richness** | Extensive (22 policies) | Delivery levels 0/1/2 | Subscription parameters | Priority, congestion control, reliability | Deadlines, retries |
| **Discovery** | Automatic (SDP or server) | Via broker address | Endpoint and discovery servers | Scouting | DNS / explicit |
| **Typical use** | Robotics, defense, automotive, real-time control | IoT telemetry | Industrial plant integration | Edge-to-cloud, constrained links | Service APIs |

These are general characterizations, and the right choice depends on latency, topology, tooling, and ecosystem requirements. Many real systems combine them, for example DDS inside a robot with OPC UA or MQTT bridging to plant or cloud systems.

**Conclusion**

DDS provides a standardized, data-centric publish-subscribe framework in which typed data, explicit QoS contracts, decentralized discovery, and a vendor-neutral wire protocol (RTPS) work together. For robotics and automation architects, the key skills are:

- Modeling data with keyed, bounded types
- Selecting QoS per data class and verifying RxO compatibility
- Controlling discovery scale with domains, partitions, and discovery servers
- Using deadline, liveliness, and ownership as built-in fault detection and redundancy mechanisms
- Securing the data space with DDS-Security
- Validating real-time behavior on the actual implementation, OS, and network

**Related Topics**

- DDS-XTypes: type evolution, assignability, and dynamic types
- DDS-Security: PKI, governance, permissions, and key management
- RTPS internals: reliability tuning, fragmentation, and flow control
- Discovery Server and Router topologies for large fleets and WAN links
- Shared memory and zero-copy transports with loaned samples
- DDS-RPC and request/reply patterns
- DDS-XRCE and micro-ROS for microcontrollers
- DDS-TSN and deterministic Ethernet integration
- ROS 2 RMW layer and QoS compatibility tooling
- Bridging DDS with OPC UA, MQTT, and Zenoh
- Safety certification and real-time operating system integration
- Monitoring, logging, and record/replay of DDS traffic
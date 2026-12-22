## Data Distribution Service Standard and RTPS

<syllabot_broad_topic/>

### Overview

The **Data Distribution Service (DDS)** is an Object Management Group (OMG) standard for data-centric publish/subscribe middleware. Applications do not address each other. They read and write typed data in a shared, virtual **global data space**, and the middleware discovers who produces and consumes each data stream and moves samples between them under declared **Quality of Service (QoS)** contracts.

The **Real-Time Publish-Subscribe protocol (RTPS)**, specified as **DDSI-RTPS** ("DDS Interoperability Wire Protocol"), is the standard wire protocol beneath DDS. DDS defines the API and behavior, and RTPS defines the bytes on the network. Because both are standardized, implementations from different vendors can discover each other and exchange data in the same system.

**Key Points**

- DDS is **brokerless**. Participants discover each other directly (multicast, unicast peer lists, or an optional discovery server) and exchange data peer-to-peer.
- The model is **data-centric**: a *Topic* binds a name to a data type, a *key* identifies *instances* of that topic, and each update to an instance is a *sample*. The middleware can keep per-instance history, detect missed deadlines, and manage ownership.
- QoS is a core feature. About twenty policies (reliability, durability, history, deadline, liveliness, ownership, and others) are negotiated between each writer and reader using a **request/offered (RxO)** rule. An incompatible pair simply does not match, and the application is notified.
- API portability comes from language mappings (Platform Specific Models, or PSMs, for C++, Java, and others). Wire interoperability comes from RTPS. These are separate guarantees.
- RTPS defines its own reliability protocol (HEARTBEAT, ACKNACK, GAP), fragmentation, and a two-phase discovery protocol (SPDP and SEDP).
- Data is serialized with the **Extended Common Data Representation** (XCDR1 or XCDR2), defined by the DDS-XTypes standard. XTypes also defines type evolution rules.
- DDS-Security adds authentication, access control, and cryptography as pluggable, standardized layers.
- ROS 2 builds on DDS through its RMW (ROS Middleware) abstraction. Many robotics deployments therefore use DDS and RTPS even when developers never call DDS APIs directly.
- DDS provides the mechanisms for bounded behavior, but determinism, jitter, and worst-case latency depend on the implementation, operating system, network, and configuration, and must be measured per system.

### Standards Family

| Specification | Role | Notes |
| --- | --- | --- |
| DDS (DCPS) 1.4 | Data-Centric Publish-Subscribe API and behavioral model | Defines entities, QoS policies, status, listeners, and conditions. The optional DLRL (object-relational layer) in the same document is rarely implemented in practice [Unverified]. |
| DDSI-RTPS 2.x | Wire protocol | Versions 2.2 and 2.3 are widely deployed. Version 2.5 is the latest revision I am aware of [Unverified]. |
| DDS-XTypes 1.3 | Type system, type evolution, XCDR1 and XCDR2 encodings, type discovery | Adds extensibility kinds (final, appendable, mutable) and assignability rules. |
| DDS-Security 1.1 | Authentication, access control, cryptography, logging, data tagging | Plugin-based architecture. A later revision may exist [Unverified]. |
| OMG IDL 4.x | Interface Definition Language for declaring data types | Annotations such as `@key`, `@optional`, `@final`, and `@mutable` are standardized. |
| DDS C++ PSM / Java PSM | Language-specific API mappings | Define portable source-level APIs. Completeness varies by vendor. |
| DDS-RPC 1.0 | Request/reply and remote-call patterns over DDS | Distinct from how ROS 2 maps services. |
| DDS-XRCE 1.0 | eXtremely Resource Constrained Environments: client/agent protocol for microcontrollers | Basis of Micro XRCE-DDS and micro-ROS. |
| DDS-TSN, DDS-OPCUA | Time-Sensitive Networking and OPC UA gateway specifications | Status and maturity vary [Unverified]. |

### Layered Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 372" width="700" height="372" role="img" font-family="monospace" font-size="12">
<title>DDS Layered Architecture (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">DDS Layered Architecture (svg_diagram)</text>
<rect x="150" y="40" width="400" height="50" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="350" y="62" text-anchor="middle" font-weight="bold" fill="currentColor">Application</text>
<text x="350" y="80" text-anchor="middle" font-size="11" opacity="0.8" fill="currentColor">robot logic, ROS 2 RMW layer, gateways</text>
<rect x="150" y="108" width="400" height="64" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="350" y="128" text-anchor="middle" font-weight="bold" fill="currentColor">DCPS API (language PSM)</text>
<text x="350" y="146" text-anchor="middle" font-size="11" opacity="0.8" fill="currentColor">DomainParticipant, Publisher, Subscriber, Topic,</text>
<text x="350" y="161" text-anchor="middle" font-size="11" opacity="0.8" fill="currentColor">DataWriter, DataReader, QoS, status, listeners</text>
<rect x="150" y="190" width="400" height="64" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="350" y="210" text-anchor="middle" font-weight="bold" fill="currentColor">DDSI-RTPS wire protocol</text>
<text x="350" y="228" text-anchor="middle" font-size="11" opacity="0.8" fill="currentColor">discovery (SPDP, SEDP), reliability, fragmentation,</text>
<text x="350" y="243" text-anchor="middle" font-size="11" opacity="0.8" fill="currentColor">CDR serialization, history caches</text>
<rect x="150" y="272" width="400" height="64" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="350" y="292" text-anchor="middle" font-weight="bold" fill="currentColor">Transports</text>
<text x="350" y="310" text-anchor="middle" font-size="11" opacity="0.8" fill="currentColor">UDP/IP unicast + multicast (standard)</text>
<text x="350" y="325" text-anchor="middle" font-size="11" opacity="0.8" fill="currentColor">shared memory, TCP, TSN (vendor or extension*)</text>
<line x1="350" y1="90" x2="350" y2="108" stroke="currentColor" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="350" y1="172" x2="350" y2="190" stroke="currentColor" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="350" y1="254" x2="350" y2="272" stroke="currentColor" stroke-width="1.5" marker-end="url(#a1)" />
<rect x="10" y="108" width="130" height="146" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 3" />
<text x="75" y="130" text-anchor="middle" font-weight="bold" font-size="11" fill="currentColor">DDS-XTypes</text>
<text x="75" y="150" text-anchor="middle" font-size="10" fill="currentColor">type system</text>
<text x="75" y="166" text-anchor="middle" font-size="10" fill="currentColor">XCDR1 / XCDR2</text>
<text x="75" y="182" text-anchor="middle" font-size="10" fill="currentColor">type discovery</text>
<text x="75" y="198" text-anchor="middle" font-size="10" fill="currentColor">assignability</text>
<rect x="560" y="108" width="130" height="146" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 3" />
<text x="625" y="130" text-anchor="middle" font-weight="bold" font-size="11" fill="currentColor">DDS-Security</text>
<text x="625" y="150" text-anchor="middle" font-size="10" fill="currentColor">authentication</text>
<text x="625" y="166" text-anchor="middle" font-size="10" fill="currentColor">access control</text>
<text x="625" y="182" text-anchor="middle" font-size="10" fill="currentColor">encryption</text>
<text x="625" y="198" text-anchor="middle" font-size="10" fill="currentColor">signing, logging</text>
<text x="350" y="360" text-anchor="middle" font-size="11" opacity="0.8" fill="currentColor">* vendor-specific or extension. API portability comes from PSMs; wire interoperability from RTPS.</text>
</svg>

Three separate compatibility levels exist, and confusing them is a frequent source of integration problems:

| Level | Provided by | Guarantee |
| --- | --- | --- |
| Source portability | DDS API and language PSM | The same application source can be rebuilt against another vendor's library, within the PSM's coverage |
| Wire interoperability | DDSI-RTPS plus XCDR serialization | Applications built on different vendors' libraries can discover each other and exchange samples |
| Behavioral compatibility | QoS rules, type assignability, security configuration | Matched endpoints actually agree on delivery semantics and data layout |

### Data-Centric Model

DDS treats distributed state somewhat like a shared database that the middleware keeps synchronized.

| DDS concept | Database analogy | Meaning |
| --- | --- | --- |
| Domain | Database instance or network scope | Isolated communication universe selected by an integer domain ID. Participants in different domains never exchange data. |
| Topic | Table | Named, typed channel (name plus type name plus QoS) |
| Key | Primary key | Field(s) marked `@key` that identify an instance. A keyless topic has exactly one instance. |
| Instance | Row | One logical object, for example one joint of a robot arm |
| Sample | Row version | One update of an instance. Reader history can keep several. |

#### Entities

| Entity | Role |
| --- | --- |
| `DomainParticipantFactory` | Creates participants. Holds default participant QoS. |
| `DomainParticipant` | Entry point into one domain. Owns topics, publishers, and subscribers. Performs discovery. |
| `Topic` | Association of topic name and registered data type. Carries topic-level QoS. |
| `ContentFilteredTopic` | A topic plus a filter expression evaluated on the reader side, for example `joint_id = 3 AND effort > 5.0`. |
| `Publisher` / `Subscriber` | Group writers or readers. Carry PARTITION and PRESENTATION QoS. |
| `DataWriter<T>` | Writes samples of type `T` to one topic. |
| `DataReader<T>` | Receives samples of type `T` from one topic. |

```mermaid
flowchart TD
    F["DomainParticipantFactory"] --> DP["DomainParticipant (domain id)"]
    DP --> T["Topic: name, type, QoS"]
    DP --> CFT["ContentFilteredTopic"]
    DP --> PUB["Publisher (partition, presentation)"]
    DP --> SUB["Subscriber (partition, presentation)"]
    PUB --> DW["DataWriter"]
    SUB --> DR["DataReader"]
    DW -. "writes samples of" .-> T
    DR -. "reads samples of" .-> T
    DR -. "optional filter" .-> CFT
```

#### Status, Listeners, and Conditions

Applications learn about events in three ways: **listeners** (callbacks run on middleware threads), **wait-sets** with **conditions** (the application blocks and polls in its own thread), or plain polling of `read()` and `take()`.

| Status | Meaning |
| --- | --- |
| `DATA_AVAILABLE` / `DATA_ON_READERS` | New samples can be read |
| `SUBSCRIPTION_MATCHED` / `PUBLICATION_MATCHED` | A compatible remote endpoint appeared or disappeared |
| `REQUESTED_INCOMPATIBLE_QOS` / `OFFERED_INCOMPATIBLE_QOS` | A candidate remote endpoint was rejected because of QoS |
| `REQUESTED_DEADLINE_MISSED` / `OFFERED_DEADLINE_MISSED` | An instance was not updated within the deadline period |
| `LIVELINESS_CHANGED` / `LIVELINESS_LOST` | A remote writer became alive or not alive / a local writer failed its liveliness commitment |
| `SAMPLE_LOST` / `SAMPLE_REJECTED` | A sample was lost in transit / rejected because of resource limits |
| `INCONSISTENT_TOPIC` | A same-named topic with a different type was detected |

Conditions for wait-sets include `StatusCondition`, `ReadCondition` (filters by sample, view, and instance state), `QueryCondition` (adds an SQL-like expression), and `GuardCondition` (application-triggered).

#### Sample Metadata and Instance Lifecycle

Every sample returned by a reader carries `SampleInfo`: source timestamp, instance handle, and three state dimensions.

| State | Values |
| --- | --- |
| Sample state | `READ`, `NOT_READ` |
| View state | `NEW` (first time this instance is seen, or seen again after becoming not alive), `NOT_NEW` |
| Instance state | `ALIVE`, `NOT_ALIVE_DISPOSED`, `NOT_ALIVE_NO_WRITERS` |

`SampleInfo.valid_data` is `false` for samples that only communicate a state change, such as a dispose notification. The data fields in such samples must not be used, except possibly the key.

```mermaid
stateDiagram-v2
    [*] --> ALIVE : first sample written
    ALIVE --> NOT_ALIVE_DISPOSED : dispose
    ALIVE --> NOT_ALIVE_NO_WRITERS : last writer unregisters or loses liveliness
    NOT_ALIVE_DISPOSED --> ALIVE : new sample written
    NOT_ALIVE_NO_WRITERS --> ALIVE : new sample written
    NOT_ALIVE_DISPOSED --> [*] : reader purges instance
    NOT_ALIVE_NO_WRITERS --> [*] : reader purges instance
```

**`read()` versus `take()`**: `read()` returns samples and marks them `READ` but leaves them in the reader cache. `take()` returns samples and removes them. A queue-like consumer uses `take()`. A "latest value" consumer may use `read()`.

### Type System: IDL and XTypes

Types are declared in OMG IDL, and a vendor tool generates language bindings and serialization code. The generator and its command line are vendor-specific.

```idl
module robot {
  @final
  struct JointState {
    @key uint16 joint_id;
    int64  stamp_ns;
    double position;
    double velocity;
    double effort;
  };

  @mutable
  struct JointCommand {
    @id(1) @key uint16 joint_id;
    @id(2) double target_position;
    @id(3) double max_velocity;
    @id(4) @optional double max_effort;
  };
};
```

#### Extensibility Kinds

| Kind | Encoding behavior | Evolution allowed | Typical use |
| --- | --- | --- | --- |
| `@final` | Members in fixed order, no headers | None. Both sides must have identical definitions. | Fixed-rate, compact telemetry |
| `@appendable` | Adds a delimiter header (XCDR2) so a reader can skip trailing members | Add members at the end | Types expected to grow |
| `@mutable` | Each member carries an ID and length (parameter-list style) | Add, remove, or reorder members (by `@id`), and `@optional` members | Configuration and commands that evolve independently of deployed nodes |

Mutable types cost more bytes and more CPU. Final types are the cheapest and the most fragile when versions diverge.

#### Assignability and Type Discovery

When both sides publish **type information** during discovery, a participant can check that the writer's type is *assignable* to the reader's type (it applies rules such as: matching member IDs and compatible primitives, extensibility-compatible shapes). If type information is absent, most implementations fall back to comparing type names only [Inference]. Matching by name alone means two different layouts under the same name can match and then misdecode data, so keep type names unique per layout.

#### Serialization: XCDR1 and XCDR2

The **Common Data Representation (CDR)** is a binary encoding in which each primitive is aligned to a multiple of its own size, measured from the start of the serialized stream. XTypes defines two versions: **XCDR1** (legacy, maximum alignment 8) and **XCDR2** (newer, maximum alignment 4, with explicit delimiter headers for appendable and mutable types).

Serialized size of `robot::JointState` as `@final`:

| Encoding | Layout | Payload size |
| --- | --- | --- |
| XCDR1 | `uint16` at 0, 6 bytes padding to align `int64` at 8, then three more 8-byte values (position, velocity, effort) | $2 + 6 + 8 + 8 + 8 + 8 = 40$ B |
| XCDR2 | `uint16` at 0, 2 bytes padding (8-byte values align to 4), then 4 x 8-byte fields | $2 + 2 + 8 + 8 + 8 + 8 = 36$ B |

Moving the `uint16` key to the end, or using a `uint64` key, removes padding. The saving is small per sample but multiplies across high-rate topics.

### QoS Policies

QoS policies are attached to entities as plain data structures. A subset is exchanged during discovery and compared between a writer and a reader to decide whether they match.

| Policy | Applies to | Controls | Part of RxO? |
| --- | --- | --- | --- |
| `RELIABILITY` | Topic, writer, reader | `BEST_EFFORT` or `RELIABLE`, plus `max_blocking_time` for writes | Yes |
| `HISTORY` | Topic, writer, reader | `KEEP_LAST(depth)` per instance or `KEEP_ALL` | No |
| `DURABILITY` | Topic, writer, reader | `VOLATILE`, `TRANSIENT_LOCAL`, `TRANSIENT`, `PERSISTENT` | Yes |
| `DURABILITY_SERVICE` | Topic, writer | History and limits of the service holding data for `TRANSIENT` and `PERSISTENT` | No |
| `DEADLINE` | Topic, writer, reader | Maximum expected period between updates of one instance | Yes |
| `LATENCY_BUDGET` | Topic, writer, reader | Hint of acceptable delivery delay | Yes |
| `LIFESPAN` | Topic, writer | Time after which a sample expires | No |
| `LIVELINESS` | Topic, writer, reader | `AUTOMATIC`, `MANUAL_BY_PARTICIPANT`, `MANUAL_BY_TOPIC`, plus lease duration | Yes |
| `OWNERSHIP` | Topic, writer, reader | `SHARED` or `EXCLUSIVE` | Yes |
| `OWNERSHIP_STRENGTH` | Writer | Integer used to pick the owner under `EXCLUSIVE` | No |
| `DESTINATION_ORDER` | Topic, writer, reader | `BY_RECEPTION_TIMESTAMP` or `BY_SOURCE_TIMESTAMP` | Yes |
| `PRESENTATION` | Publisher, subscriber | Access scope (`INSTANCE`, `TOPIC`, `GROUP`), coherent and ordered access | Yes |
| `PARTITION` | Publisher, subscriber | String names (wildcards allowed) for logical separation | Matching by name |
| `TIME_BASED_FILTER` | Reader | `minimum_separation` between delivered samples of an instance | No |
| `RESOURCE_LIMITS` | Topic, writer, reader | `max_samples`, `max_instances`, `max_samples_per_instance` | No |
| `TRANSPORT_PRIORITY` | Topic, writer | Priority hint passed to the transport | No |
| `WRITER_DATA_LIFECYCLE` | Writer | Whether unregistering also disposes | No |
| `READER_DATA_LIFECYCLE` | Reader | Auto-purge delays for no-writers and disposed instances | No |
| `ENTITY_FACTORY` | All factories | Whether created entities are enabled automatically | No |
| `USER_DATA`, `TOPIC_DATA`, `GROUP_DATA` | Participant/writer/reader, topic, publisher/subscriber | Opaque application bytes, distributed via discovery | No |

#### Request/Offered Compatibility

A writer *offers* a QoS and a reader *requests* one. For policies with an ordering, the pair is compatible when the offer is at least as strong as the request:

$$q_{off} \succeq q_{req}$$

| Policy | Ordering and rule |
| --- | --- |
| `RELIABILITY` | $\text{BEST\_EFFORT} \prec \text{RELIABLE}$. A reliable writer serves either reader. A best-effort writer serves only best-effort readers. |
| `DURABILITY` | $\text{VOLATILE} \prec \text{TRANSIENT\_LOCAL} \prec \text{TRANSIENT} \prec \text{PERSISTENT}$ |
| `DEADLINE` | Offered period $\le$ requested period |
| `LATENCY_BUDGET` | Offered duration $\le$ requested duration |
| `LIVELINESS` | Kind: $\text{AUTOMATIC} \prec \text{MANUAL\_BY\_PARTICIPANT} \prec \text{MANUAL\_BY\_TOPIC}$ with offered $\succeq$ requested. Lease: offered $\le$ requested. |
| `OWNERSHIP` | Kinds must be equal |
| `DESTINATION_ORDER` | $\text{BY\_RECEPTION\_TIMESTAMP} \prec \text{BY\_SOURCE\_TIMESTAMP}$ with offered $\succeq$ requested |
| `PRESENTATION` | Access scope: $\text{INSTANCE} \prec \text{TOPIC} \prec \text{GROUP}$ with offered $\succeq$ requested. If coherent or ordered access is requested, it must be offered. |
| `PARTITION` | At least one partition name pair must match (wildcards allowed). The default partition is the empty string. |

An incompatible pair is not matched. Both sides receive an `INCOMPATIBLE_QOS` status that names the offending policy. The most common cause of "my subscriber receives nothing" is a best-effort publisher paired with a reliable subscriber.

#### Internal Consistency Rules

A QoS set that violates these constraints is rejected when the entity is created or modified:

$$\text{depth} \le \text{max\_samples\_per\_instance} \le \text{max\_samples}$$



$$\text{TIME\_BASED\_FILTER.minimum\_separation} \le \text{DEADLINE.period}$$

For a `KEEP_LAST` history on a keyed topic with $I$ instances and depth $d$, the cache must hold up to $I \cdot d$ samples, so size `max_samples` and `max_instances` accordingly.

**Example:** six joints (6 instances) with `KEEP_LAST(10)` need `max_samples` $\ge 60$, `max_samples_per_instance` $\ge 10$, and `max_instances` $\ge 6$.

#### Behavioral Notes

- **`RELIABLE` plus `KEEP_LAST`**: reliability applies only to samples still in the writer history. If a slow reader falls behind by more than `depth` samples, older samples are overwritten and never repaired (the reader sees a gap). `KEEP_ALL` removes that loss and instead makes `write()` block (up to `max_blocking_time`) when resource limits are reached.
- **`TRANSIENT_LOCAL`**: the writer retains its history for late-joining readers for as long as the writer exists. It requires reliable communication on both sides to deliver that history. Delivery to late joiners is bounded by the writer's `HISTORY` depth.
- **`OWNERSHIP = EXCLUSIVE`**: for each instance, only samples from the highest-strength live writer are delivered. Failover happens when that writer loses liveliness or misses a deadline. This is a standard way to implement primary and backup controllers.
- **`TIME_BASED_FILTER`**: a reader-side downsampling control. Whether filtering also happens on the writer side to save bandwidth is implementation-specific [Unverified for any given vendor].
- **`LIFESPAN`**: depends on timestamps. Clock skew between hosts can cause premature expiry of samples when source timestamps are used [Inference].

### RTPS Wire Protocol

RTPS is designed to run over unreliable datagram transports. The standard mapping uses UDP over IPv4 or IPv6, with multicast optionally used for discovery and data.

#### Identifiers and Basic Types

| Item | Structure | Purpose |
| --- | --- | --- |
| `GuidPrefix` | 12 bytes | Identifies a participant (composition is vendor-specific: host, process, counter) |
| `EntityId` | 4 bytes: 3 entity key bytes plus 1 entity kind byte | Identifies a reader, writer, or participant within a participant |
| `GUID` | `GuidPrefix` (12) + `EntityId` (4) = 16 bytes | Globally unique identity of an endpoint |
| `SequenceNumber` | 64-bit signed, sent as high (int32) and low (uint32) | Per-writer monotonically increasing sample number, starting at 1 |
| `Locator` | kind, port, 16-byte address | Transport address (UDPv4, UDPv6, and others) |
| `Time_t` | seconds plus fraction | Source timestamp |
| `VendorId` | 2 bytes | Identifies the implementation (assigned by OMG) |

User-defined entity kinds: writer with key `0x02`, writer without key `0x03`, reader without key `0x04`, reader with key `0x07`. Built-in endpoints use kinds `0xC2` (writer with key), `0xC3` (writer without key), `0xC4` (reader without key), `0xC7` (reader with key), and the participant itself uses `0xC1`.

#### Message Structure

An RTPS **message** is the payload of one datagram. It consists of a 20-byte **header** followed by one or more **submessages**. Each submessage has a 4-byte header (id, flags, `octetsToNextHeader`). The `E` flag bit in each submessage selects little- or big-endian encoding for that submessage.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" font-family="monospace" font-size="11">
<title>RTPS Message Layout (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">RTPS Message Layout for One Sample (svg_diagram)</text>
<text x="30" y="44" fill="currentColor">UDP payload: 132 B with a piggyback HEARTBEAT, 100 B without</text>
<rect x="30" y="52" width="106" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="83" y="69" text-anchor="middle" font-weight="bold" fill="currentColor">RTPS Header</text>
<text x="83" y="84" text-anchor="middle" fill="currentColor">20 B</text>
<rect x="136" y="52" width="64" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="168" y="69" text-anchor="middle" font-weight="bold" fill="currentColor">INFO_TS</text>
<text x="168" y="84" text-anchor="middle" fill="currentColor">12 B</text>
<rect x="200" y="52" width="360" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="69" text-anchor="middle" font-weight="bold" fill="currentColor">DATA</text>
<text x="380" y="84" text-anchor="middle" fill="currentColor">68 B</text>
<rect x="560" y="52" width="170" height="40" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="5 3" />
<text x="645" y="69" text-anchor="middle" font-weight="bold" fill="currentColor">HEARTBEAT 32 B</text>
<text x="645" y="84" text-anchor="middle" font-size="10" fill="currentColor">(optional piggyback)</text>
<text x="30" y="122" fill="currentColor">RTPS Header fields (20 B)</text>
<rect x="30" y="128" width="140" height="36" fill="none" stroke="currentColor" />
<text x="100" y="143" text-anchor="middle" fill="currentColor">"RTPS" magic</text>
<text x="100" y="158" text-anchor="middle" fill="currentColor">4 B</text>
<rect x="170" y="128" width="70" height="36" fill="none" stroke="currentColor" />
<text x="205" y="143" text-anchor="middle" fill="currentColor">version</text>
<text x="205" y="158" text-anchor="middle" fill="currentColor">2 B</text>
<rect x="240" y="128" width="70" height="36" fill="none" stroke="currentColor" />
<text x="275" y="143" text-anchor="middle" fill="currentColor">vendorId</text>
<text x="275" y="158" text-anchor="middle" fill="currentColor">2 B</text>
<rect x="310" y="128" width="420" height="36" fill="none" stroke="currentColor" />
<text x="520" y="143" text-anchor="middle" fill="currentColor">guidPrefix (sender participant)</text>
<text x="520" y="158" text-anchor="middle" fill="currentColor">12 B</text>
<text x="30" y="200" fill="currentColor">DATA submessage fields (68 B)</text>
<rect x="30" y="208" width="41" height="40" fill="none" stroke="currentColor" />
<text x="50" y="224" text-anchor="middle" font-size="10" fill="currentColor">hdr</text>
<text x="50" y="240" text-anchor="middle" font-size="10" fill="currentColor">4 B</text>
<rect x="71" y="208" width="41" height="40" fill="none" stroke="currentColor" />
<text x="91" y="224" text-anchor="middle" font-size="10" fill="currentColor">xf+oiq</text>
<text x="91" y="240" text-anchor="middle" font-size="10" fill="currentColor">4 B</text>
<rect x="112" y="208" width="41" height="40" fill="none" stroke="currentColor" />
<text x="132" y="224" text-anchor="middle" font-size="10" fill="currentColor">rdrId</text>
<text x="132" y="240" text-anchor="middle" font-size="10" fill="currentColor">4 B</text>
<rect x="153" y="208" width="41" height="40" fill="none" stroke="currentColor" />
<text x="173" y="224" text-anchor="middle" font-size="10" fill="currentColor">wrtId</text>
<text x="173" y="240" text-anchor="middle" font-size="10" fill="currentColor">4 B</text>
<rect x="194" y="208" width="82" height="40" fill="none" stroke="currentColor" />
<text x="235" y="224" text-anchor="middle" font-size="10" fill="currentColor">writerSN</text>
<text x="235" y="240" text-anchor="middle" font-size="10" fill="currentColor">8 B</text>
<rect x="276" y="208" width="454" height="40" fill="none" stroke="currentColor" />
<text x="503" y="224" text-anchor="middle" fill="currentColor">encap 4 B + CDR payload 40 B</text>
<text x="503" y="240" text-anchor="middle" font-size="10" fill="currentColor">serialized sample (inline QoS omitted)</text>
<text x="30" y="272" font-size="10" fill="currentColor">hdr = submessage header (id, flags, octetsToNextHeader); xf+oiq = extraFlags + octetsToInlineQos</text>
<text x="30" y="287" font-size="10" fill="currentColor">rdrId / wrtId = reader and writer EntityId; encap = encapsulation header (for example CDR_LE)</text>
<text x="30" y="302" font-size="10" fill="currentColor">Sizes assume an XCDR1 JointState payload of 40 B. IPv4 plus UDP headers add 28 B on top.</text>
</svg>

#### Submessages

| Submessage | Id | Purpose |
| --- | --- | --- |
| `PAD` | 0x01 | Padding |
| `ACKNACK` | 0x06 | Reader to writer: acknowledges samples and requests missing ones |
| `HEARTBEAT` | 0x07 | Writer to reader: advertises available sequence number range, solicits ACKNACK |
| `GAP` | 0x08 | Writer to reader: marks sequence numbers as irrelevant (filtered, overwritten, or removed) |
| `INFO_TS` | 0x09 | Source timestamp applying to following submessages |
| `INFO_SRC` | 0x0C | Changes apparent source (used by relays and gateways) |
| `INFO_REPLY_IP4` / `INFO_REPLY` | 0x0D / 0x0F | Where to send replies |
| `INFO_DST` | 0x0E | Intended destination participant |
| `NACK_FRAG` | 0x12 | Reader to writer: requests missing fragments of one sample |
| `HEARTBEAT_FRAG` | 0x13 | Writer to reader: advertises available fragments of a sample |
| `DATA` | 0x15 | One sample (serialized data or key), optional inline QoS |
| `DATA_FRAG` | 0x16 | One fragment of a large sample |

#### Serialized Payload and Encapsulation

The payload begins with a 4-byte **encapsulation header** that identifies the representation:

| Representation id | Meaning |
| --- | --- |
| `0x0000` / `0x0001` | `CDR_BE` / `CDR_LE` (XCDR1 final and appendable-compatible) |
| `0x0002` / `0x0003` | `PL_CDR_BE` / `PL_CDR_LE` (parameter lists: discovery data, XCDR1 mutable) |
| `0x0006` / `0x0007` | `CDR2_BE` / `CDR2_LE` (XCDR2 final) |
| `0x0008` / `0x0009` | `D_CDR2_BE` / `D_CDR2_LE` (XCDR2 appendable) |
| `0x000A` / `0x000B` | `PL_CDR2_BE` / `PL_CDR2_LE` (XCDR2 mutable) |

**Inline QoS** is an optional parameter list within `DATA` that carries per-sample metadata, such as the **KeyHash** (a 16-byte identifier of the instance, derived from the serialized key) and the **StatusInfo** (flags for dispose, unregister). A reader can handle dispose and unregister notifications without deserializing a payload.

### RTPS Reader and Writer Behavior

RTPS is modeled as a set of endpoints with **history caches**. A writer stores *cache changes* (each with a sequence number). A reader's cache receives them. Two reference behaviors exist, each with a stateless and a stateful variant:

| Behavior | Stateless variant | Stateful variant |
| --- | --- | --- |
| Best-effort | `StatelessWriter` sends to configured locators without tracking readers. `StatelessReader` accepts whatever arrives. | `StatefulWriter`/`StatefulReader` track matched peers but do not retransmit |
| Reliable | Not used | `StatefulWriter` keeps one `ReaderProxy` per matched reader. `StatefulReader` keeps one `WriterProxy` per matched writer. They exchange HEARTBEAT and ACKNACK. |

#### Reliable Protocol

```mermaid
sequenceDiagram
    participant W as StatefulWriter
    participant R as StatefulReader
    W->>R: DATA sn=1
    W-xR: DATA sn=2 (lost in transit)
    W->>R: DATA sn=3 plus HEARTBEAT first=1 last=3
    R->>R: sn=2 missing, delivery of sn=3 held back
    R->>W: ACKNACK base=2 requested={2}
    W->>R: DATA sn=2 (repair)
    R->>R: deliver sn=2 then sn=3 in order
    W->>R: HEARTBEAT first=1 last=3
    R->>W: ACKNACK base=4 (all received)
```

**Roles of the submessages**

- `HEARTBEAT` carries `firstSN` and `lastSN` (the range still in the writer history), a `count`, and a `Final` flag. With `Final` clear, the reader must respond. With `Final` set, the reader responds only if it is missing something.
- `ACKNACK` carries a **SequenceNumberSet** (`bitmapBase`, `numBits` up to 256, bitmap). It acknowledges every sequence number below `bitmapBase` and requests the ones whose bit is set.
- `GAP` tells the reader that certain sequence numbers will never arrive (for example, samples removed by `KEEP_LAST` or `LIFESPAN`, or not relevant to that reader because of filtering), so the reader does not wait for them.
- A **piggyback heartbeat** (a `HEARTBEAT` appended to a `DATA` message, as in the diagram) shortens loss-detection time without a separate packet.

**Per-sample status in a `ReaderProxy`** (on the writer): `UNSENT`, `UNACKNOWLEDGED`, `REQUESTED`, `UNDERWAY`, `ACKNOWLEDGED`. A reader's `WriterProxy` classifies each sequence number as `RECEIVED`, `MISSING`, `LOST`, `UNKNOWN`, or `NOT_VALID`.

#### Timing Parameters

| Parameter | Where | Meaning |
| --- | --- | --- |
| `heartbeatPeriod` | Writer | Interval between periodic heartbeats |
| `nackResponseDelay` | Writer | Delay before answering an ACKNACK with repair data (allows coalescing) |
| `nackSuppressionDuration` | Writer | Ignore repeated requests for the same data for this long |
| `heartbeatResponseDelay` | Reader | Delay before answering a heartbeat (reduces ACKNACK implosion in multicast) |
| `heartbeatSuppressionDuration` | Reader | Ignore repeated heartbeats for this long |

The standard's suggested defaults (for example a heartbeat period of about 3 s, `nackResponseDelay` about 200 ms, `heartbeatResponseDelay` about 500 ms) are tuned for general networks and are often far too slow for robot control loops [Unverified for exact values]. Vendors expose these as configuration, and robotic deployments commonly shrink them to milliseconds or tens of milliseconds.

#### Recovery Latency Model

For a reliable sample lost in transit, the worst-case extra delay before the reader receives the repair is approximately

$$L_{rec} \le T_{hb} + d_{hbr} + d_{nack} + 3\,L_{net}$$

where $T_{hb}$ is the heartbeat period (time until the reader learns of the loss, ignoring piggyback heartbeats), $d_{hbr}$ is the reader's `heartbeatResponseDelay`, $d_{nack}$ is the writer's `nackResponseDelay`, and $L_{net}$ is the one-way network latency (the heartbeat, the ACKNACK, and the repair DATA each cross the network once). [Inference] This is a simplified model that ignores queueing, CPU scheduling, and further losses.

**Example:** with $T_{hb} = 3000$ ms, $d_{hbr} = 500$ ms, $d_{nack} = 200$ ms, and $L_{net} = 0.5$ ms, the bound is $3000 + 500 + 200 + 1.5 = 3701.5$ ms. With a tuned configuration of $T_{hb} = 100$ ms and both delays set to 0 ms, the bound is $100 + 0 + 0 + 1.5 = 101.5$ ms.

#### Heartbeat Overhead

A heartbeat costs about 80 bytes on the wire ($20$ B RTPS header $+ 32$ B HEARTBEAT $+ 28$ B IPv4/UDP, plus roughly 16 B more if an `INFO_DST` is added). If a writer with $R$ matched readers sends heartbeats unicast to each reader every $T_{hb}$:

$$B_{hb} \approx \frac{80\,R}{T_{hb}} \ \text{bytes/s}$$

**Example:** $R = 20$ and $T_{hb} = 0.1$ s give $80 \cdot 20 / 0.1 = 16{,}000$ B/s, about 128 kbit/s. That is small compared with data traffic but grows with $R$ and with the number of writers.

#### Fragmentation

Samples larger than the transport's maximum message size are split into `DATA_FRAG` submessages. For serialized size $S$ and fragment size $F$:

$$n = \left\lceil \frac{S}{F} \right\rceil$$

Missing fragments are requested individually with `NACK_FRAG`. In best-effort mode, one lost fragment loses the whole sample. If each fragment is lost independently with probability $p$, the sample arrives intact with probability

$$P_{ok} = (1-p)^{n}$$

**Example:** for a 1 MiB sample ($S = 1{,}048{,}576$ B) and an illustrative $F = 1400$ B, $n = 749$. With $p = 0.001$, $P_{ok} = 0.999^{749} \approx 0.47$. Large samples over lossy best-effort links (such as Wi-Fi) therefore often fail to arrive. Use reliable communication for large samples, and avoid large keyed samples at high rates.

### Discovery

DDS discovery is a two-stage process defined by RTPS: **SPDP** finds participants, and **SEDP** finds the endpoints inside them.

| Phase | Name | Mechanism |
| --- | --- | --- |
| 1 | **Simple Participant Discovery Protocol (SPDP)** | Each participant periodically announces itself with a best-effort `DATA` sample to a well-known multicast address and port, and to any configured unicast peers. The announcement carries the participant GUID, protocol and vendor versions, default and metatraffic locators, a bitmask of available built-in endpoints, and a lease duration. |
| 2 | **Simple Endpoint Discovery Protocol (SEDP)** | Using the locators learned in phase 1, participants connect their built-in **reliable** SEDP endpoints and exchange descriptions of every user writer and reader: topic name, type name (and optionally type information), QoS, locators, and GUIDs. |

#### Built-in Endpoints

| Built-in endpoint | EntityId (writer / reader) | Carries |
| --- | --- | --- |
| SPDP participant | `00 01 00 C2` / `00 01 00 C7` | Participant announcements (best-effort) |
| SEDP publications | `00 00 03 C2` / `00 00 03 C7` | Writer descriptions (reliable, transient-local) |
| SEDP subscriptions | `00 00 04 C2` / `00 00 04 C7` | Reader descriptions (reliable, transient-local) |
| Participant message | `00 02 00 C2` / `00 02 00 C7` | Liveliness assertions for manual liveliness modes |

```mermaid
sequenceDiagram
    participant A as Participant A
    participant M as Multicast or peer list
    participant B as Participant B
    A->>M: SPDP announce (best effort, periodic)
    B->>M: SPDP announce (best effort, periodic)
    M-->>B: A announce received
    M-->>A: B announce received
    Note over A,B: each side creates proxies for the remote SEDP endpoints
    A->>B: SEDP publications (reliable, writer descriptions)
    B->>A: SEDP subscriptions (reliable, reader descriptions)
    Note over A,B: topic, type, QoS and partition checks run locally on each side
    A->>B: user DATA once endpoints are matched
```

#### Endpoint Matching

A local writer and a remote reader match when all of the following hold:

1. Same topic name.
2. Same type name, or assignable types when type information is exchanged.
3. QoS offered and requested satisfy the RxO rules.
4. At least one partition name matches.
5. They are in the same domain, and security checks (if enabled) pass.

Each side evaluates the criteria locally from the discovery data it receives, so both sides reach the same conclusion without a coordinator.

#### Port Mapping

RTPS defines **well-known ports** from the domain ID $d$ and participant index $p$:

$$\begin{aligned}
\text{SPDP multicast} &= PB + DG \cdot d + d_0 \\
\text{Discovery unicast} &= PB + DG \cdot d + d_1 + PG \cdot p \\
\text{User multicast} &= PB + DG \cdot d + d_2 \\
\text{User unicast} &= PB + DG \cdot d + d_3 + PG \cdot p
\end{aligned}$$

with default constants $PB = 7400$, $DG = 250$, $PG = 2$, $d_0 = 0$, $d_1 = 10$, $d_2 = 1$, $d_3 = 11$. The default multicast group for IPv4 is `239.255.0.1`.

| Domain | Participant index | SPDP multicast | Discovery unicast | User multicast | User unicast |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 7400 | 7410 | 7401 | 7411 |
| 0 | 1 | 7400 | 7412 | 7401 | 7413 |
| 1 | 0 | 7650 | 7660 | 7651 | 7661 |

**Derived limits.** Keeping the highest port at or below 65535 gives $7400 + 250\,d + 11 + 2p \le 65535$, so domain IDs up to 232 are usable. The unicast offset must stay below $DG$, so $11 + 2p \le 249$, which allows about 120 participants (indices 0 to 119) per host per domain with the default constants. [Inference] ROS 2 documentation recommends domain IDs 0 to 101, which keeps the default port range below the common Linux ephemeral port range starting at 32768 ($7400 + 250 \cdot 101 = 32650$), avoiding collisions with outgoing connections.

#### Liveliness and Lease

Each participant announces a **lease duration**. If no announcement or traffic is received from a participant within its lease, the remote side removes that participant and all its endpoints, and instances written only by it become `NOT_ALIVE_NO_WRITERS`. A common rule of thumb is a lease of at least three announcement periods [Inference]. Defaults are vendor-specific, with periods in seconds to tens of seconds and a lease around 100 s often used [Unverified]. Robotics deployments commonly shorten both for faster failure detection.

#### Discovery Scalability

With $P$ participants, SPDP traffic per announcement period $T_{spdp}$ depends on how announcements are sent:

$$N_{mcast} = \frac{P}{T_{spdp}}, \qquad N_{ucast} = \frac{P\,(P-1)}{T_{spdp}} \quad \text{(packets/s sent)}$$

**Example:** with $P = 50$ and $T_{spdp} = 30$ s, multicast sends about $50/30 \approx 1.7$ packets/s in total, while unicast peer lists send $50 \cdot 49 / 30 \approx 81.7$ packets/s. SEDP adds a one-time exchange per participant pair, with data volume proportional to the number of endpoints. Total matched pairs on a topic $t$ grow as $W_t \cdot R_t$ (writers times readers), and the sum over all topics determines the number of proxies and heartbeat flows.

| Discovery option | Description | Trade-off |
| --- | --- | --- |
| Multicast SPDP (default) | Zero configuration on a LAN | Needs multicast to work, which is unreliable on many Wi-Fi and virtualized networks |
| Initial peers (unicast list) | Explicit addresses to announce to | Works without multicast, but traffic grows as $P^2$ |
| Discovery server | A central server relays discovery data (vendor feature, for example Fast DDS Discovery Server) | Cuts discovery traffic, adds a dependency to deploy and protect [Unverified for specific versions] |
| Static discovery | Endpoints and their locators are configured in advance (vendor feature) | Lowest overhead and fully deterministic, at the cost of manual configuration |

### Transports and Deployment

| Transport | Standard? | Notes |
| --- | --- | --- |
| UDP/IPv4 unicast and multicast | Yes | The interoperable baseline |
| UDP/IPv6 | Yes | Supported by most vendors |
| Shared memory | No (vendor feature) | Cuts latency and copies between processes on one host. Not interoperable across vendors [Unverified for specific versions]. |
| TCP | No (vendor feature) | For WAN, NAT traversal, and Wi-Fi without multicast. Often paired with a relay. |
| TSN integration | Extension | Needs both a TSN-capable network and implementation support [Unverified] |

**Network configuration advice for robot networks**

- Multicast over Wi-Fi is typically sent at low basic data rates and without link-layer acknowledgment, so discovery and data can suffer. Prefer unicast peer lists or a discovery server for wireless links.
- Managed switches should have IGMP snooping and a querier configured, or multicast is flooded to every port.
- Open the computed UDP port ranges in firewalls, including both discovery and user ports for every participant index in use.
- Set the **domain ID** and, where several robots share a network, **partitions** or distinct domains to prevent cross-talk.
- Raise operating system socket buffer sizes (receive buffers in particular) for high-rate or large-sample traffic. Undersized buffers are a common cause of apparent "reliable" loss.

### DDS Security

DDS-Security defines five **service plugin interfaces**, with built-in implementations:

| Plugin | Function | Built-in mechanism |
| --- | --- | --- |
| Authentication | Verify participant identity and establish a shared secret | PKI with certificates, handshake using Diffie-Hellman key agreement |
| Access control | Decide which participants may join and which topics each may read or write | Signed `governance` and `permissions` XML documents (S/MIME signed by a permissions CA) |
| Cryptography | Sign and encrypt data, metadata, and discovery traffic | AES-GCM encryption and GMAC signing, with per-endpoint keys distributed after authentication |
| Logging | Record security events | Implementation-defined sink |
| Data tagging | Attach security labels to samples | Optional |

The standardized participant property names used to configure the built-in plugins include `dds.sec.auth.identity_ca`, `dds.sec.auth.identity_certificate`, `dds.sec.auth.private_key`, `dds.sec.access.permissions_ca`, `dds.sec.access.governance`, and `dds.sec.access.permissions`. Plugin library names and how properties are set (API call, XML, or environment variable) are vendor-specific.

**Governance document controls** (domain-wide) include whether unauthenticated participants are allowed, whether to protect discovery, liveliness, and RTPS messages, and per-topic rules. Protection kinds are `NONE`, `SIGN`, `ENCRYPT`, `SIGN_WITH_ORIGIN_AUTHENTICATION`, and `ENCRYPT_WITH_ORIGIN_AUTHENTICATION`. The topic rules distinguish `metadata_protection_kind` (RTPS submessage headers) from `data_protection_kind` (the payload), and can enable or disable read and write access control for each topic.

**Operational notes**

- Security adds extra built-in secure endpoints and handshake traffic. Discovery completes later, and each message costs more CPU and bytes. Measure on the target hardware.
- Certificates expire. A fleet needs a plan for certificate rotation and for revoking a compromised robot.
- Permissions documents are the right place to enforce least privilege, for example allowing a vision node to write only its own topics.

### Worked Example: Robot Cell Messaging

**Scenario:** a six-joint robot arm is controlled by a real-time controller. A supervisor process commands joint targets. A monitoring dashboard on another machine subscribes to joint state and to a cell map. Joint state is published at 1 kHz, the map is large and rarely changes, and an operator-facing safety status must be received by every late-joining component.

#### QoS Design

| Topic | Type | Reliability | Durability | History | Other policies | Reason |
| --- | --- | --- | --- | --- | --- | --- |
| `arm/joint_state` | `JointState` (keyed by joint) | `BEST_EFFORT` | `VOLATILE` | `KEEP_LAST(1)` | `DEADLINE` 5 ms offered, 10 ms requested | Only the latest value matters, and a late sample is worse than a lost one |
| `arm/joint_command` | `JointCommand` (keyed by joint) | `RELIABLE` | `VOLATILE` | `KEEP_LAST(1)` | `DEADLINE` 20 ms, `OWNERSHIP = EXCLUSIVE` with strengths 100 (primary) and 50 (backup) | Commands must arrive, and only one controller at a time may own each joint |
| `cell/map` | Large occupancy grid (about 4 MiB) | `RELIABLE` | `TRANSIENT_LOCAL` | `KEEP_LAST(1)` | Raised socket buffers and tuned heartbeats | Late joiners need the latest map, and fragments must be repaired |
| `cell/safety_status` | Small status struct | `RELIABLE` | `TRANSIENT_LOCAL` | `KEEP_LAST(1)` | `LIVELINESS = AUTOMATIC`, lease 500 ms | Late joiners need the last state, and loss of the writer must be noticed quickly |
| `cell/diagnostics` | Log record | `RELIABLE` | `VOLATILE` | `KEEP_LAST(100)` | `RESOURCE_LIMITS` bounded | Diagnostics should not starve control traffic |

Safety note: DDS reliability and liveliness help monitoring, but they do not make a communication path safety-rated. Emergency stop and other safety functions normally use certified, dedicated safety channels, with DDS used for non-safety status and supervision [Inference].

#### Publisher (C++, ISO/IEC C++ PSM style)

The umbrella header, the code generator for `robot_msgs.hpp`, and some accessor details vary between vendors. Hardware access functions are placeholders.

```cpp
#include <dds/dds.hpp>          // umbrella header name varies by vendor
#include "robot_msgs.hpp"       // generated from robot_msgs.idl
#include <chrono>
#include <thread>

int main() {
    using namespace std::chrono;
    dds::domain::DomainParticipant participant(0);              // domain id 0
    dds::topic::Topic<robot::JointState> topic(participant, "arm/joint_state");
    dds::pub::Publisher publisher(participant);

    dds::pub::qos::DataWriterQos qos = publisher.default_datawriter_qos();
    qos << dds::core::policy::Reliability::BestEffort()
        << dds::core::policy::Durability::Volatile()
        << dds::core::policy::History::KeepLast(1)
        << dds::core::policy::Deadline(dds::core::Duration::from_millisecs(5));

    dds::pub::DataWriter<robot::JointState> writer(publisher, topic, qos);

    auto next = steady_clock::now();
    for (;;) {
        next += milliseconds(1);                                 // 1 kHz control tick
        for (uint16_t j = 0; j < 6; ++j) {
            robot::JointState s;
            s.joint_id(j);
            s.stamp_ns(read_clock_ns());                         // placeholder
            s.position(read_position(j));                        // placeholder
            s.velocity(read_velocity(j));                        // placeholder
            s.effort(read_effort(j));                            // placeholder
            writer.write(s);
        }
        std::this_thread::sleep_until(next);
    }
}
```

#### Subscriber (wait-set based)

```cpp
#include <dds/dds.hpp>
#include "robot_msgs.hpp"
#include <iostream>

int main() {
    dds::domain::DomainParticipant participant(0);
    dds::topic::Topic<robot::JointState> topic(participant, "arm/joint_state");
    dds::sub::Subscriber subscriber(participant);

    dds::sub::qos::DataReaderQos qos = subscriber.default_datareader_qos();
    qos << dds::core::policy::Reliability::BestEffort()
        << dds::core::policy::History::KeepLast(1)
        << dds::core::policy::Deadline(dds::core::Duration::from_millisecs(10));

    dds::sub::DataReader<robot::JointState> reader(subscriber, topic, qos);

    dds::core::cond::StatusCondition status(reader);
    status.enabled_statuses(dds::core::status::StatusMask::data_available());
    dds::core::cond::WaitSet waitset;
    waitset.attach_condition(status);

    for (;;) {
        try {
            waitset.wait(dds::core::Duration::from_secs(1));
        } catch (const dds::core::TimeoutError&) {
            std::cerr << "no joint state for 1 s\n";
            continue;
        }
        auto samples = reader.take();
        for (const auto& s : samples) {
            if (s.info().valid()) {
                std::cout << "joint " << s.data().joint_id()
                          << " pos " << s.data().position() << "\n";
            } else if (s.info().state().instance_state() ==
                       dds::sub::status::InstanceState::not_alive_no_writers()) {
                std::cerr << "joint source lost\n";
            }
        }
    }
}
```

The writer offers a 5 ms deadline and the reader requests 10 ms, so offered $\le$ requested and the pair matches. If the reader requested 2 ms instead, the pair would be incompatible and both sides would receive an incompatible-QoS status.

#### Wire Size and Bandwidth

**Output**

The values below are derived by hand from the layouts in this section for one `JointState` sample with a final-extensibility XCDR1 payload. They are not captured traces.

| Component | Bytes |
| --- | --- |
| IPv4 + UDP headers | 28 |
| RTPS header | 20 |
| `INFO_TS` | 12 |
| `DATA` fixed fields (header 4, extraFlags + octetsToInlineQos 4, readerId 4, writerId 4, writerSN 8) | 24 |
| Encapsulation header | 4 |
| CDR payload | 40 |
| **Total on the IP layer** | **132 = 28 + 20 + 12 + 24 + 4 + 40... see note** |

The sum of the rows above is $28 + 20 + 12 + 24 + 4 + 40 = 128$ B. The per-sample cost with one sample per datagram is therefore

$$W_{sample} = H_{ip+udp} + H_{rtps} + H_{ts} + H_{data} + H_{enc} + S_{cdr} = 28 + 20 + 12 + 24 + 4 + 40 = 128 \ \text{B}$$

(the figure of 132 in the "Total" row of the table is wrong and should read 128; the 132 B quoted in the message-layout figure is the UDP payload with a piggyback heartbeat, excluding the 28 B of IP and UDP headers: $20 + 12 + 68 + 32 = 132$ B).

For six joints at 1 kHz, $r = 6000$ samples/s:

| Case | Calculation | Result |
| --- | --- | --- |
| One sample per datagram | $6000 \times 128 \times 8$ | 6.144 Mbit/s per receiving host (unicast) |
| Six samples per datagram, one shared `INFO_TS` (vendor batching) | $28 + 20 + 12 + 6 \times 68 = 468$ B per datagram, so 78 B per sample; $6000 \times 78 \times 8$ | 3.744 Mbit/s |
| With a piggyback heartbeat on each datagram (reliable topics) | adds $32$ B per datagram | Depends on batching |

With unicast delivery, $N$ subscriber hosts multiply the traffic by $N$. Multicast sends each datagram once. Batching and coalescing of submessages are vendor features and need to be enabled and verified [Unverified for any given vendor].

#### Port Assignment for This Cell

If the controller is participant 0 and the dashboard is participant 1, both in domain 0 on different hosts, each host uses SPDP multicast port 7400, discovery unicast port 7410 (controller) or 7412 (dashboard), and user unicast ports 7411 and 7413 respectively, as in the port table. The firewall rules on both hosts must permit these UDP ports.

### ROS 2 and Micro-ROS Mapping

ROS 2 uses DDS (through its RMW layer, with implementations such as Fast DDS, Cyclone DDS, and Connext) as its default communication layer. The default RMW differs by distribution, so check the distribution's documentation [Unverified]. Non-DDS RMW implementations also exist.

| ROS 2 concept | DDS equivalent |
| --- | --- |
| Context (process) | `DomainParticipant`, normally one per context in current distributions rather than one per node |
| `ROS_DOMAIN_ID` | DDS domain ID |
| Topic `/foo` | DDS topic `rt/foo` |
| Message type `pkg/msg/Type` | DDS type name `pkg::msg::dds_::Type_` |
| Service `/srv` | Topics `rq/srvRequest` and `rr/srvReply` |
| Publisher, subscription | `DataWriter`, `DataReader` |
| QoS profile | Reliability, durability, history and depth, deadline, lifespan, liveliness and lease |
| "Latched" topic | `TRANSIENT_LOCAL` durability with `RELIABLE` |

Typical ROS 2 QoS profiles at the time of writing: *default* is reliable, volatile, keep-last 10. *Sensor data* is best-effort, volatile, keep-last 5. *Parameters* are reliable with a deep history. *Services* are reliable, volatile, keep-last 10 [Unverified for any specific release]. The RxO rules above apply unchanged, so a best-effort publisher with a reliable subscription produces an incompatible-QoS event rather than data.

**micro-ROS and DDS-XRCE:** microcontroller nodes run an XRCE client that talks to an **agent** on a larger host. The agent creates and owns DDS entities on the client's behalf and bridges the constrained session protocol (over serial, UDP, or TCP) to full DDS and RTPS. The microcontroller never speaks RTPS directly.

### Performance and Sizing

**Checklist**

| Concern | Guidance |
| --- | --- |
| Latency | Use best-effort and `KEEP_LAST(1)` for state streams. Reduce heartbeat and ACKNACK delays for reliable streams. Prefer shared memory (or loaned samples where supported) between processes on one host. |
| Jitter | Avoid dynamic allocation in the data path where the implementation allows pre-allocated pools [Unverified for specific vendors]. Pin threads and set real-time priorities for the middleware's receive threads according to vendor guidance. |
| Throughput | Raise socket buffers. Batch small samples where available. Size fragments for the path MTU to avoid IP fragmentation. |
| Memory | Bound history with `RESOURCE_LIMITS`. For keyed topics, plan $I \cdot d$ samples per cache. |
| Discovery time | Tune SPDP period and lease. Use initial peers or a discovery server on networks without multicast. |
| Bandwidth | Compute $W_{sample}$ and multiply by rate and receiver count (unicast). Use content filters and time-based filters to cut reader-side load. |

**Large samples:** sending a multi-megabyte sample as one reliable DDS sample creates thousands of fragments, large writer-side buffers, and long repair times under loss. For images, point clouds, and maps, consider tiling or compression, and rely on `TRANSIENT_LOCAL` only for data that is genuinely needed by late joiners.

**Memory example:** a writer holding the latest 4 MiB map as `TRANSIENT_LOCAL` with `KEEP_LAST(1)` needs at least 4 MiB for the sample plus per-reader state. A fragment count of $\lceil 4{,}194{,}304 / 1400 \rceil = 2996$ is tracked for repairs when a reader joins.

### Testing, Debugging, and Interoperability

| Activity | Method |
| --- | --- |
| Wire-level inspection | Wireshark ships an RTPS dissector. Filter on `rtps`, or capture UDP ports from the port formula. Inspect SPDP announcements, SEDP data, DATA, HEARTBEAT, and ACKNACK sequences. |
| "No data" triage | Check domain ID, topic name, type name, partitions, QoS compatibility (watch the incompatible-QoS status), firewall and multicast configuration, and whether discovery completed (matched statuses). |
| Latency and loss measurement | Add source timestamps and compare to reception time. Count `SAMPLE_LOST` and deadline-missed events. |
| Network faults | Use traffic shaping to inject loss, delay, and bandwidth limits and observe reliable recovery and best-effort loss. |
| Cross-vendor interoperability | Run a publisher from one implementation against a subscriber from another using identical IDL, QoS, and domain. Compare type information handling and extensibility. |
| Security | Test with valid, expired, and wrong-CA certificates, and with a permissions document that denies a topic. |

Interoperability pitfalls include differing default QoS between vendors (`HISTORY` depth, durability, reliability), different default discovery and lease periods, vendor-specific discovery extensions that peers ignore, and IDL features that one generator supports and another does not. The `vendorId` in the RTPS header identifies the sender's implementation, and a few common values are: `0x0101` (RTI Connext), `0x0103` (OpenDDS), `0x010F` (eProsima Fast DDS), `0x0110` (Eclipse Cyclone DDS) [Unverified: confirm against the OMG vendor registry].

### Comparison with Other Middleware

| Aspect | DDS / RTPS | MQTT | OPC UA PubSub | ZeroMQ |
| --- | --- | --- | --- | --- |
| Topology | Brokerless peer-to-peer (optional discovery server) | Broker-based | Broker-based or broker-less (UDP multicast) | Library-defined socket patterns, no broker |
| Discovery | Automatic (SPDP and SEDP) | Clients are configured with the broker address | Configuration or discovery services | Manual, by address |
| QoS model | About twenty policies, negotiated per pair | Three delivery levels, retained messages, last-will | Transport-dependent | Pattern-dependent |
| Data typing | Typed (IDL and XTypes) with evolution rules | Opaque payload | Typed through the OPC UA information model | Opaque payload |
| Typical transport | UDP (multicast and unicast), shared memory, TCP | TCP, WebSocket | UDP, MQTT, AMQP | TCP, IPC, in-process |
| Typical use | Real-time distributed systems, robotics, vehicles | Telemetry from many constrained or remote clients | Industrial interoperability with a rich information model | Application-level messaging inside a system |

### Best Practices

- Define types in IDL with explicit extensibility. Use `@final` for stable, high-rate data and `@mutable` for configuration that must evolve.
- Mark keys deliberately. A good key makes instances meaningful and lets deadlines, history, and ownership work per object.
- Choose QoS per data class (state, command, configuration, diagnostics) and define named profiles. Avoid relying on vendor defaults.
- Keep reader and writer QoS compatible by construction. Share profiles in a library.
- Use `TRANSIENT_LOCAL` only with reliable endpoints, and keep late-joiner state small.
- Use `DEADLINE` and `LIVELINESS` to detect stalls, and handle the corresponding statuses explicitly.
- Handle `NOT_ALIVE_DISPOSED` and `NOT_ALIVE_NO_WRITERS` instance states, and check `valid_data` before touching sample fields.
- Do blocking or slow work outside listener callbacks. Prefer wait-sets or hand-off queues.
- Use partitions or domain IDs to separate robots, cells, and test environments sharing one network.
- Plan discovery for the network you have. Avoid depending on multicast over Wi-Fi.
- Turn on DDS-Security for any network not physically isolated, and manage certificates as part of fleet operations.
- Treat tuned timing parameters (heartbeat, NACK delays, lease) as part of the system's configuration, and test them under realistic loss.

### Common Pitfalls

- **Reliable reader, best-effort writer:** the pair silently does not match, and only the incompatible-QoS status reveals it.
- **Same topic name, different type layout:** if only type names are compared, data can be decoded incorrectly. Use unique type names and XTypes type information where supported.
- **Unbounded or oversized history:** `KEEP_ALL` with no `RESOURCE_LIMITS` can exhaust memory or block writers.
- **`KEEP_LAST` with reliable and slow readers:** old samples are overwritten before repair. Increase depth or accept the loss deliberately.
- **Large samples over best-effort links:** fragment loss compounds as $(1-p)^n$.
- **Multicast assumptions:** discovery fails across routers, VPNs, containers, or Wi-Fi access points that block or throttle multicast.
- **Domain ID collisions:** two robots or two developers on one LAN with the same domain ID see each other's data.
- **Clock-dependent QoS:** `LIFESPAN` and `BY_SOURCE_TIMESTAMP` ordering assume reasonably synchronized clocks.
- **Defaults treated as universal:** history depth, durability, and timing defaults differ between vendors and ROS 2 profiles.
- **Slow listener callbacks:** blocking in a callback stalls the middleware's receive path.
- **Assuming real-time determinism:** DDS provides QoS mechanisms, but bounded latency must be demonstrated on the target hardware, OS, and network.
- **Using DDS as a safety channel:** reliability and liveliness do not replace certified safety communication.

**Conclusion**

DDS defines a data-centric publish/subscribe API with a rich QoS contract model, and RTPS defines the interoperable wire protocol that implements it over UDP with its own discovery, reliability, and fragmentation mechanisms. For robotics and automation, the practical value lies in automatic discovery, per-stream delivery semantics (best-effort state, reliable commands, transient-local configuration), and standardized type evolution and security. The cost is configuration complexity: QoS compatibility, discovery on real networks, timing parameters, and resource limits all need deliberate design and measurement on the target system.

**Related Topics**

- IEC 61499 and OPC UA PubSub as industrial messaging alternatives
- DDS-XTypes type evolution and type assignability in depth
- DDS-Security governance and permissions authoring, and certificate lifecycle for fleets
- ROS 2 RMW internals and QoS tuning for sensors, control, and large data
- Fast DDS, Cyclone DDS, and Connext configuration (XML profiles, discovery server, shared memory)
- Zero-copy and loaned-sample transports for real-time data paths
- DDS-XRCE and micro-ROS on microcontrollers
- Time-Sensitive Networking (TSN) and deterministic Ethernet with DDS
- Network design for robot fleets (multicast, VLANs, Wi-Fi roaming, VPN and WAN bridging)
- Gateways and bridges between DDS, MQTT, OPC UA, and web protocols
- Latency measurement, tracing, and benchmarking methodology for middleware
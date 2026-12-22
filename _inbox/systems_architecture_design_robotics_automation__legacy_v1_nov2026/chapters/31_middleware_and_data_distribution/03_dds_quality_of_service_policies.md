## DDS Quality of Service Policies


### Overview

The **Data Distribution Service (DDS)** is the OMG standard for data-centric publish-subscribe middleware. Applications publish typed **samples** through **DataWriters** on named **Topics**, and **DataReaders** receive them. The middleware discovers and matches endpoints automatically. A **Topic** binds a name to a data type. A **key** field identifies an **instance** (one logical entity, such as one robot or one joint) within a Topic.

**Quality of Service (QoS) policies** are the declarative contracts that control how this exchange behaves. They specify:

- whether data is guaranteed to arrive
- how much history is kept
- whether late joiners receive old data
- how fast data must flow
- who is allowed to be the authoritative source
- how failures are detected
- how much memory the middleware may consume

In robotics and automation, a single system mixes data with very different needs: hard-deadline control commands, lossy high-bandwidth sensor streams, latched configuration, and redundant controllers. QoS lets each data flow state its requirements instead of encoding them in application logic.

DDS 1.4 defines 22 core policies. DDS-XTypes adds two more (`DATA_REPRESENTATION` and `TYPE_CONSISTENCY_ENFORCEMENT`). Vendors add further extensions. Verify specification revisions at omg.org.

**Key Points**

- QoS is a **contract negotiated per writer-reader pair**, not a global setting. If the contract cannot be satisfied, the pair does not connect and both sides are notified.
- Some policies are **Requested/Offered (RxO)**: they are compared at match time. Others are local and only configure behavior.
- Many policies are **immutable** after an entity is enabled. Design QoS before deployment.
- QoS policies interact. For example, "reliable" delivery depends on history depth, resource limits, and durability.
- DDS defines the semantics and API. Actual timing, jitter, and throughput depend on the vendor implementation, OS scheduling, and network, so behavior may vary.

### QoS Model

#### Where QoS Attaches

QoS is attached to DDS entities, and each policy is valid only on specific entity kinds.

| Entity | Typical QoS carried |
| --- | --- |
| `DomainParticipantFactory` | `ENTITY_FACTORY` |
| `DomainParticipant` | `USER_DATA`, `ENTITY_FACTORY` |
| `Topic` | `TOPIC_DATA`, `DURABILITY`, `DEADLINE`, `RELIABILITY`, `HISTORY`, `LIFESPAN`, `OWNERSHIP`, and others |
| `Publisher` | `PARTITION`, `PRESENTATION`, `GROUP_DATA`, `ENTITY_FACTORY` |
| `Subscriber` | `PARTITION`, `PRESENTATION`, `GROUP_DATA`, `ENTITY_FACTORY` |
| `DataWriter` | Most data-path policies plus `OWNERSHIP_STRENGTH`, `WRITER_DATA_LIFECYCLE`, `TRANSPORT_PRIORITY` |
| `DataReader` | Most data-path policies plus `TIME_BASED_FILTER`, `READER_DATA_LIFECYCLE` |

Topic QoS is advertised and can serve as a template for writers and readers (via `copy_from_topic_qos` or `*_QOS_USE_TOPIC_QOS` constants). Compatibility is enforced between **DataWriter and DataReader** QoS, not between Topic QoS values at different participants.

#### Request/Offered Semantics

During discovery, each endpoint publishes its QoS. A writer's value is an **offer**, and a reader's value is a **request**. Each side runs the compatibility check locally. A pair matches only if all of these hold:

1. Same domain, Topic name, and compatible type.
2. Overlapping `PARTITION` names.
3. Security permissions allow it (if DDS-Security is enabled).
4. Every RxO policy satisfies "offered is at least as strong as requested".

If an RxO check fails, the pair is not matched. The writer raises `OFFERED_INCOMPATIBLE_QOS` and the reader raises `REQUESTED_INCOMPATIBLE_QOS`. These statuses report the identifier of the offending policy.

#### Mutability and Runtime Change

A policy is **changeable** if it may be modified after the entity is enabled through `set_qos` (or `qos(...)` in the ISO C++ API). Changing an immutable policy returns an `IMMUTABLE_POLICY` error (an `ImmutablePolicyError` exception in C++). Setting inconsistent values returns `INCONSISTENT_POLICY`. What happens when a runtime change turns an already-matched pair incompatible is implementation-dependent, so test this in your target vendor.

#### Internal Consistency Rules

These constraints apply within one entity's QoS:

$$\text{depth} \le \text{max\_samples\_per\_instance} \le \text{max\_samples}$$



$$T_{\text{min\_separation}} \le T_{\text{deadline}}$$

The first inequality applies when `HISTORY` is `KEEP_LAST` and limits are finite. The second applies to `TIME_BASED_FILTER` and `DEADLINE` on a reader.

### Policy Catalog

#### Reference Table

"RxO" means Requested/Offered. "Changeable" means modifiable after the entity is enabled. Defaults are the specification's values. Frameworks and vendors may use different defaults.

| Policy | Entities | RxO | Changeable | Default |
| --- | --- | --- | --- | --- |
| `USER_DATA` | Participant, Reader, Writer | No | Yes | empty octet sequence |
| `TOPIC_DATA` | Topic | No | Yes | empty |
| `GROUP_DATA` | Publisher, Subscriber | No | Yes | empty |
| `DURABILITY` | Topic, Reader, Writer | Yes | No | `VOLATILE` |
| `DURABILITY_SERVICE` | Topic, Writer | No | No | cleanup delay 0, `KEEP_LAST` depth 1, limits unlimited |
| `PRESENTATION` | Publisher, Subscriber | Yes | No | `INSTANCE`, coherent false, ordered false |
| `DEADLINE` | Topic, Reader, Writer | Yes | Yes | period infinite |
| `LATENCY_BUDGET` | Topic, Reader, Writer | Yes | Yes | duration 0 |
| `OWNERSHIP` | Topic, Reader, Writer | Yes | No | `SHARED` |
| `OWNERSHIP_STRENGTH` | Writer | n/a | Yes | 0 |
| `LIVELINESS` | Topic, Reader, Writer | Yes | No | `AUTOMATIC`, lease infinite |
| `TIME_BASED_FILTER` | Reader | n/a | Yes | minimum separation 0 |
| `PARTITION` | Publisher, Subscriber | No (set-overlap match) | Yes | empty (default partition) |
| `RELIABILITY` | Topic, Reader, Writer | Yes | No | Reader/Topic `BEST_EFFORT`, Writer `RELIABLE`, max blocking time 100 ms |
| `TRANSPORT_PRIORITY` | Topic, Writer | n/a | Yes | 0 |
| `LIFESPAN` | Topic, Writer | n/a | Yes | infinite |
| `DESTINATION_ORDER` | Topic, Reader, Writer | Yes | No | `BY_RECEPTION_TIMESTAMP` |
| `HISTORY` | Topic, Reader, Writer | No | No | `KEEP_LAST`, depth 1 |
| `RESOURCE_LIMITS` | Topic, Reader, Writer | No | No | all unlimited |
| `ENTITY_FACTORY` | Factory, Participant, Publisher, Subscriber | No | Yes | autoenable created entities: true |
| `WRITER_DATA_LIFECYCLE` | Writer | n/a | Yes | autodispose unregistered instances: true |
| `READER_DATA_LIFECYCLE` | Reader | n/a | Yes | purge delays infinite |

#### Policy Identifiers

The specification's IDL assigns numeric identifiers used in `*_INCOMPATIBLE_QOS` status reports. Vendors may expose them as enumerations, so verify in your API.

| ID | Policy | ID | Policy | ID | Policy |
| --- | --- | --- | --- | --- | --- |
| 1 | `USER_DATA` | 9 | `TIME_BASED_FILTER` | 16 | `WRITER_DATA_LIFECYCLE` |
| 2 | `DURABILITY` | 10 | `PARTITION` | 17 | `READER_DATA_LIFECYCLE` |
| 3 | `PRESENTATION` | 11 | `RELIABILITY` | 18 | `TOPIC_DATA` |
| 4 | `DEADLINE` | 12 | `DESTINATION_ORDER` | 19 | `GROUP_DATA` |
| 5 | `LATENCY_BUDGET` | 13 | `HISTORY` | 20 | `TRANSPORT_PRIORITY` |
| 6 | `OWNERSHIP` | 14 | `RESOURCE_LIMITS` | 21 | `LIFESPAN` |
| 7 | `OWNERSHIP_STRENGTH` | 15 | `ENTITY_FACTORY` | 22 | `DURABILITY_SERVICE` |
| 8 | `LIVELINESS` |  |  |  |  |

#### Functional Grouping

| Concern | Policies |
| --- | --- |
| Data availability for late joiners | `DURABILITY`, `DURABILITY_SERVICE`, `HISTORY`, `LIFESPAN` |
| Delivery guarantees | `RELIABILITY`, `HISTORY`, `RESOURCE_LIMITS` |
| Timeliness | `DEADLINE`, `LATENCY_BUDGET`, `TRANSPORT_PRIORITY`, `TIME_BASED_FILTER`, `LIFESPAN` |
| Ordering and consistency | `DESTINATION_ORDER`, `PRESENTATION` |
| Redundancy and failure detection | `OWNERSHIP`, `OWNERSHIP_STRENGTH`, `LIVELINESS`, `DEADLINE` |
| Instance lifecycle | `WRITER_DATA_LIFECYCLE`, `READER_DATA_LIFECYCLE`, `ENTITY_FACTORY` |
| Organization and metadata | `PARTITION`, `USER_DATA`, `TOPIC_DATA`, `GROUP_DATA` |
| Type negotiation (XTypes) | `DATA_REPRESENTATION`, `TYPE_CONSISTENCY_ENFORCEMENT` |

### Compatibility Matching

#### Ordering of Offered vs Requested Values

For enumerated RxO policies, the offer must be at least as strong as the request. The diagram shows the strength ordering, weakest on the left and strongest on the right.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 400" width="860" height="400" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>RxO Strength Ordering (svg_diagram)</title>
<rect x="1" y="1" width="858" height="398" rx="12" fill="#fafafa" stroke="#999" />
<text x="430" y="26" text-anchor="middle" font-weight="bold" font-size="15" fill="#222">RxO Strength Ordering (svg_diagram)</text>
<text x="430" y="46" text-anchor="middle" fill="#555">Match requires: offered value is at least as strong as requested value (left = weaker, right = stronger)</text>

<text x="20" y="88" font-weight="bold" fill="#222">RELIABILITY</text>

<rect x="200" y="68" width="150" height="32" rx="6" fill="`#fff4e0`" stroke="`#d08a1f`" />

<text x="275" y="89" text-anchor="middle" fill="#222">BEST_EFFORT</text>

<line x1="350" y1="84" x2="398" y2="84" stroke="#444" stroke-width="1.5" marker-end="url(#rxo)" />

<rect x="400" y="68" width="150" height="32" rx="6" fill="`#e9f7ec`" stroke="`#2e8b57`" />

<text x="475" y="89" text-anchor="middle" fill="#222">RELIABLE</text>

<text x="20" y="143" font-weight="bold" fill="#222">DURABILITY</text>

<rect x="200" y="123" width="130" height="32" rx="6" fill="`#fff4e0`" stroke="`#d08a1f`" />

<text x="265" y="144" text-anchor="middle" fill="#222">VOLATILE</text>

<line x1="330" y1="139" x2="358" y2="139" stroke="#444" stroke-width="1.5" marker-end="url(#rxo)" />

<rect x="360" y="123" width="130" height="32" rx="6" fill="`#f3f3d8`" stroke="`#a0a030`" />

<text x="425" y="144" text-anchor="middle" fill="#222">TRANSIENT_LOCAL</text>

<line x1="490" y1="139" x2="518" y2="139" stroke="#444" stroke-width="1.5" marker-end="url(#rxo)" />

<rect x="520" y="123" width="130" height="32" rx="6" fill="`#e3f1e0`" stroke="`#5a9a50`" />

<text x="585" y="144" text-anchor="middle" fill="#222">TRANSIENT</text>

<line x1="650" y1="139" x2="678" y2="139" stroke="#444" stroke-width="1.5" marker-end="url(#rxo)" />

<rect x="680" y="123" width="130" height="32" rx="6" fill="`#e9f7ec`" stroke="`#2e8b57`" />

<text x="745" y="144" text-anchor="middle" fill="#222">PERSISTENT</text>

<text x="20" y="198" font-weight="bold" fill="#222">LIVELINESS kind</text>

<rect x="200" y="178" width="170" height="32" rx="6" fill="`#fff4e0`" stroke="`#d08a1f`" />

<text x="285" y="199" text-anchor="middle" fill="#222">AUTOMATIC</text>

<line x1="370" y1="194" x2="418" y2="194" stroke="#444" stroke-width="1.5" marker-end="url(#rxo)" />

<rect x="420" y="178" width="190" height="32" rx="6" fill="`#f3f3d8`" stroke="`#a0a030`" />

<text x="515" y="199" text-anchor="middle" fill="#222">MANUAL_BY_PARTICIPANT</text>

<line x1="610" y1="194" x2="638" y2="194" stroke="#444" stroke-width="1.5" marker-end="url(#rxo)" />

<rect x="640" y="178" width="170" height="32" rx="6" fill="`#e9f7ec`" stroke="`#2e8b57`" />

<text x="725" y="199" text-anchor="middle" fill="#222">MANUAL_BY_TOPIC</text>

<text x="20" y="253" font-weight="bold" fill="#222">DESTINATION_ORDER</text>

<rect x="200" y="233" width="200" height="32" rx="6" fill="`#fff4e0`" stroke="`#d08a1f`" />

<text x="300" y="254" text-anchor="middle" fill="#222">BY_RECEPTION_TIMESTAMP</text>

<line x1="400" y1="249" x2="448" y2="249" stroke="#444" stroke-width="1.5" marker-end="url(#rxo)" />

<rect x="450" y="233" width="200" height="32" rx="6" fill="`#e9f7ec`" stroke="`#2e8b57`" />

<text x="550" y="254" text-anchor="middle" fill="#222">BY_SOURCE_TIMESTAMP</text>

<text x="20" y="308" font-weight="bold" fill="#222">PRESENTATION scope</text>

<rect x="200" y="288" width="130" height="32" rx="6" fill="`#fff4e0`" stroke="`#d08a1f`" />

<text x="265" y="309" text-anchor="middle" fill="#222">INSTANCE</text>

<line x1="330" y1="304" x2="358" y2="304" stroke="#444" stroke-width="1.5" marker-end="url(#rxo)" />

<rect x="360" y="288" width="130" height="32" rx="6" fill="`#f3f3d8`" stroke="`#a0a030`" />

<text x="425" y="309" text-anchor="middle" fill="#222">TOPIC</text>

<line x1="490" y1="304" x2="518" y2="304" stroke="#444" stroke-width="1.5" marker-end="url(#rxo)" />

<rect x="520" y="288" width="130" height="32" rx="6" fill="`#e9f7ec`" stroke="`#2e8b57`" />

<text x="585" y="309" text-anchor="middle" fill="#222">GROUP</text>

<text x="430" y="352" text-anchor="middle" fill="#555">Numeric RxO policies: DEADLINE, LATENCY_BUDGET, and LIVELINESS lease require offered value ≤ requested value.</text>

<text x="430" y="372" text-anchor="middle" fill="#555">OWNERSHIP kinds must be equal. PRESENTATION coherent/ordered flags: if requested true, offered must be true.</text>

</svg>

#### Compatibility Rules

| Policy | Rule for a match |
| --- | --- |
| `RELIABILITY` | offered kind $\succeq$ requested kind (`RELIABLE` $\succ$ `BEST_EFFORT`) |
| `DURABILITY` | offered kind $\succeq$ requested kind |
| `DEADLINE` | offered period $\le$ requested period |
| `LATENCY_BUDGET` | offered duration $\le$ requested duration |
| `LIVELINESS` | offered kind $\succeq$ requested kind, and offered lease $\le$ requested lease |
| `OWNERSHIP` | kinds equal |
| `DESTINATION_ORDER` | offered kind $\succeq$ requested kind |
| `PRESENTATION` | offered scope $\succeq$ requested scope; coherent/ordered flags offered if requested |
| `PARTITION` | at least one partition name matches between publisher and subscriber (wildcards supported, using fnmatch-style patterns) |

Formally, for the numeric case:

$$T_{\text{offered}} \le T_{\text{requested}}$$

#### Match Decision Flow

```mermaid
flowchart TD
    S["Writer and Reader discovered<br/>(QoS exchanged during endpoint discovery)"] --> D{"Same domain,<br/>topic name, type?"}
    D -- No --> N1["No match<br/>(INCONSISTENT_TOPIC may be raised)"]
    D -- Yes --> P{"Partition names<br/>overlap?"}
    P -- No --> N2["No match (silent)"]
    P -- Yes --> SEC{"Security permissions<br/>allow pairing?"}
    SEC -- No --> N3["No match (security log)"]
    SEC -- Yes --> R{"All RxO policies<br/>offered satisfies requested?"}
    R -- No --> N4["No match<br/>OFFERED_INCOMPATIBLE_QOS (writer)<br/>REQUESTED_INCOMPATIBLE_QOS (reader)"]
    R -- Yes --> M["Match<br/>PUBLICATION_MATCHED / SUBSCRIPTION_MATCHED<br/>Data flows"]
```

Partition mismatches are silent: neither side raises an incompatibility status. This is a frequent source of "discovered but no data" confusion.

### Data Availability Policies

#### HISTORY

`HISTORY` controls how many samples per instance the writer and reader caches retain.

| Kind | Behavior |
| --- | --- |
| `KEEP_LAST(depth)` | Keep only the newest `depth` samples per instance. Older samples are replaced. |
| `KEEP_ALL` | Keep every sample until delivered (writer) or taken (reader), bounded by `RESOURCE_LIMITS`. |

- On a **writer**, history holds samples awaiting acknowledgement (reliable) or replay (durable late joiners).
- On a **reader**, history holds samples not yet consumed. `take()` removes them. `read()` leaves them.
- Replacement under `KEEP_LAST` is normal operation. It does not raise `SAMPLE_REJECTED`.
- `depth = 1` yields "latest value" semantics, appropriate for state and control signals.
- `KEEP_ALL` is for event streams where no sample may be dropped. It must be paired with finite `RESOURCE_LIMITS`.

#### DURABILITY

`DURABILITY` determines whether samples written before a reader joined are delivered to it.

| Kind | Who retains the data | Lifetime |
| --- | --- | --- |
| `VOLATILE` | Nobody | Late joiners get nothing |
| `TRANSIENT_LOCAL` | The DataWriter itself (up to its history depth) | While the writer exists |
| `TRANSIENT` | A durability service outside the writer (implementation-specific, typically memory) | Survives writer deletion; not process or system restart |
| `PERSISTENT` | A durability service with permanent storage | Survives restarts |

Points to know:

- A **reader** with `TRANSIENT_LOCAL` requests historical data. A `VOLATILE` reader matched to a `TRANSIENT_LOCAL` writer is compatible but receives no history.
- The amount replayed to a late joiner is limited by the writer's `HISTORY` depth. The reader's own depth then limits what it stores.
- `TRANSIENT_LOCAL` is the standard "latched topic" pattern for maps, calibration, static transforms, and configuration.
- `TRANSIENT` and `PERSISTENT` require a durability service, and support varies significantly across vendors. Verify before relying on them.
- With `WRITER_DATA_LIFECYCLE.autodispose_unregistered_instances = true`, deleting a writer disposes its instances. Late joiners then see the instances as disposed rather than as retained state.

#### DURABILITY_SERVICE

`DURABILITY_SERVICE` configures the history, resource limits, and cleanup delay of the service that retains data for `TRANSIENT` and `PERSISTENT` durability. Its parameters are `service_cleanup_delay`, `history_kind`, `history_depth`, `max_samples`, `max_instances`, and `max_samples_per_instance`. It has no effect for `VOLATILE` or `TRANSIENT_LOCAL`.

#### LIFESPAN

`LIFESPAN` sets the validity duration of each sample:

$$t_{\text{expire}} = t_{\text{source}} + T_{\text{lifespan}}$$

Expired samples are removed from reader caches and are not delivered. Because expiry is computed from the sample's source timestamp, **clock skew between writer and reader hosts directly shifts effective lifespan**. Synchronize clocks (PTP/NTP) when using short lifespans across machines. Lifespan keeps stale commands from being acted upon after a network stall.

### Delivery Policies

#### RELIABILITY

| Kind | Behavior |
| --- | --- |
| `BEST_EFFORT` | Samples are sent once. Loss is tolerated. No acknowledgements. Lowest latency and overhead. |
| `RELIABLE` | The middleware retransmits to recover lost samples, using the writer's history as the retransmission buffer. |

`RELIABLE` also carries `max_blocking_time`: how long `write()` may block when the writer cannot store the sample because resource limits are exhausted. After the timeout, `write()` returns a timeout error.

**Reliable does not mean lossless.** The guarantee applies to samples still held in the writer's history. With `KEEP_LAST(n)`, a slow or briefly disconnected reader can miss samples the writer already overwrote. For a lossless stream, use `KEEP_ALL` with bounded `RESOURCE_LIMITS` and be prepared for back-pressure on writers.

The RTPS wire protocol implements reliable delivery with sequence numbers, periodic `HEARTBEAT` submessages from the writer, and `ACKNACK` submessages from readers that request retransmission of gaps. Heartbeat and NACK timing parameters are vendor-specific and trade recovery latency against control traffic.

A rule of thumb for avoiding overwrite loss with `KEEP_LAST`, where $f$ is the publish rate and $T_r$ is the worst-case recovery time (one-way loss detection plus retransmission):

$$d \ge \lceil f \cdot T_r \rceil$$

This is a heuristic, not a guarantee. Measure on the target network.

#### RESOURCE_LIMITS

`RESOURCE_LIMITS` bounds middleware memory: `max_samples` (total), `max_instances`, and `max_samples_per_instance`. Values may be `LENGTH_UNLIMITED`.

- On a writer, hitting a limit with `RELIABLE` and un-acknowledged data makes `write()` block up to `max_blocking_time`.
- On a reader, exceeding a limit causes the sample to be **rejected**, reported through `SAMPLE_REJECTED` with a reason (`REJECTED_BY_SAMPLES_LIMIT`, `REJECTED_BY_INSTANCES_LIMIT`, or `REJECTED_BY_SAMPLES_PER_INSTANCE_LIMIT`). For reliable readers a rejected sample is not acknowledged, so the writer retransmits it later. This gives natural back-pressure.
- Worst-case retained samples are bounded by

$$N_{\text{samples}} \le \min\left(\text{max\_samples},\ I \cdot d\right)$$

for `KEEP_LAST` with $I$ instances and depth $d$, and payload memory is approximately

$$M \approx N_{\text{samples}} \cdot (s + s_{\text{overhead}})$$

where $s$ is the serialized sample size and $s_{\text{overhead}}$ is the implementation's per-sample bookkeeping. Real-time systems should set finite limits so memory use is bounded and, where the vendor supports it, pre-allocated.

### Timeliness Policies

#### DEADLINE

`DEADLINE` states the maximum interval between consecutive samples **for each instance**.

- A writer that fails to write an instance within the period raises `OFFERED_DEADLINE_MISSED`.
- A reader that sees no new sample for an instance within the period raises `REQUESTED_DEADLINE_MISSED`.
- Deadlines are tracked per instance, so a keyed Topic with many robots monitors each robot independently.
- RxO rule: offered period $\le$ requested period.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 240" width="760" height="240" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Reader Deadline Timeline for One Instance (svg_diagram)</title>
<rect x="1" y="1" width="758" height="238" rx="12" fill="#fafafa" stroke="#999" />
<text x="380" y="26" text-anchor="middle" font-weight="bold" font-size="15" fill="#222">Reader Deadline Timeline for One Instance (svg_diagram)</text>
<line x1="40" y1="130" x2="725" y2="130" stroke="#444" stroke-width="1.5" marker-end="url(#tl)" />
<text x="722" y="150" text-anchor="end" fill="#555">time</text>
<circle cx="60" cy="130" r="6" fill="#3b78c2" />
<circle cx="150" cy="130" r="6" fill="#3b78c2" />
<circle cx="240" cy="130" r="6" fill="#3b78c2" />
<circle cx="330" cy="130" r="6" fill="#3b78c2" />
<circle cx="540" cy="130" r="6" fill="#3b78c2" />
<circle cx="630" cy="130" r="6" fill="#3b78c2" />
<text x="60" y="158" text-anchor="middle" fill="#555">sample</text>
<text x="330" y="158" text-anchor="middle" fill="#555">last sample</text>
<text x="540" y="158" text-anchor="middle" fill="#555">resumes</text>
<line x1="60" y1="100" x2="150" y2="100" stroke="#2e8b57" stroke-width="1.5" marker-end="url(#tl)" />
<text x="105" y="92" text-anchor="middle" fill="#2e8b57">T_pub</text>
<line x1="330" y1="100" x2="450" y2="100" stroke="#c0392b" stroke-width="1.5" marker-end="url(#tl)" />
<text x="390" y="92" text-anchor="middle" fill="#c0392b">deadline period D</text>
<line x1="450" y1="60" x2="450" y2="140" stroke="#c0392b" stroke-width="2" stroke-dasharray="5,3" />
<text x="450" y="52" text-anchor="middle" fill="#c0392b" font-weight="bold">REQUESTED_DEADLINE_MISSED</text>
<text x="450" y="188" text-anchor="middle" fill="#c0392b">total_count + 1</text>
<text x="380" y="222" text-anchor="middle" fill="#555">Each received sample restarts the timer for that instance. Choose D ≥ T_pub + worst-case jitter.</text>
</svg>

Design guidance:

$$T_{\text{deadline}} \ge T_{\text{publish}} + J_{\max}$$

Here $J_{\max}$ is the worst-case publication plus network jitter. Setting the deadline equal to the nominal period produces false alarms. Do not use `DEADLINE` on event-driven topics whose publish times are irregular by design.

#### LATENCY_BUDGET

A **hint** stating the maximum acceptable delay from write to delivery. Implementations may use a non-zero budget to batch or coalesce samples for efficiency, but the specification does not obligate them to. RxO rule: offered $\le$ requested. Do not treat it as a latency guarantee.

#### TRANSPORT_PRIORITY

An integer hint for the transport. Vendors may map it to socket priority, DSCP markings, or a flow-controller priority. The mapping is implementation-specific, and unless the network is configured to honor the markings, it has no effect. Pair it with switch-level QoS (DSCP, VLAN priority, or TSN schedules).

#### TIME_BASED_FILTER

A **reader-side** downsampling policy: the reader receives at most one sample per instance every `minimum_separation`.

$$f_{\max} = \frac{1}{T_{\text{min\_separation}}}\quad\text{(per instance)}$$

A 100 ms separation limits a 50 Hz stream to about 10 Hz for that reader. Some implementations filter at the writer to save bandwidth. The value must not exceed the reader's deadline period.

### Ordering and Consistency Policies

#### DESTINATION_ORDER

Determines how multiple writes to the same instance are ordered at the reader.

| Kind | Ordering key | Notes |
| --- | --- | --- |
| `BY_RECEPTION_TIMESTAMP` | Time the reader receives the sample | Order can differ between readers. |
| `BY_SOURCE_TIMESTAMP` | Timestamp assigned by the writer | Same final value at all readers, if clocks are comparable. Older-timestamp samples are dropped for the instance. |

Source-timestamp ordering matters most when several writers update the same instance and the final state must be consistent across readers. It depends on **synchronized clocks** across writer hosts. With a single reliable writer per instance, ordering is already preserved in write order.

#### PRESENTATION

Controls the scope across which ordering and atomic update sets are preserved.

| Parameter | Meaning |
| --- | --- |
| `access_scope = INSTANCE` | Order maintained per instance. |
| `access_scope = TOPIC` | Order maintained across instances of one Topic from a single writer. |
| `access_scope = GROUP` | Order maintained across all writers of a Publisher and readers of a Subscriber, spanning Topics. |
| `coherent_access` | Related changes are delivered as a unit, between `begin_coherent_changes()` and `end_coherent_changes()` on the Publisher. |
| `ordered_access` | The reader can access samples in the order the writer produced them across readers (via the Subscriber). |

Typical use: write a pose and its covariance on two different Topics as one coherent set. Implementation support for `coherent_access`, `ordered_access`, and `GROUP` scope is partial in many stacks [Unverified, version-dependent], and middleware frameworks may not expose it. Confirm it works in your vendor and version before relying on it.

### Redundancy and Liveness Policies

#### LIVELINESS

Defines how a writer proves it is alive and how readers detect that it is not.

| Kind | Who asserts liveliness | What it proves |
| --- | --- | --- |
| `AUTOMATIC` | The middleware, automatically | The process and middleware are running, not that application logic is healthy. |
| `MANUAL_BY_PARTICIPANT` | The application: any write by any writer in the participant, or `DomainParticipant::assert_liveliness()` | At least some application code in the participant is progressing. |
| `MANUAL_BY_TOPIC` | The application: a write by this writer, or `DataWriter::assert_liveliness()` | This specific writer's application path is progressing. |

The `lease_duration` is the maximum time between assertions. A writer is considered not alive if

$$t_{\text{now}} - t_{\text{last\_assert}} > T_{\text{lease}}$$

On expiry, the writer side may raise `LIVELINESS_LOST`, and readers raise `LIVELINESS_CHANGED` (with alive and not-alive counts). RxO: offered kind $\succeq$ requested kind and offered lease $\le$ requested lease.

For automatic assertion, a common engineering heuristic is to assert at least 2 to 3 times per lease, so that one lost assertion does not produce a false failure:

$$T_{\text{assert}} \le \frac{T_{\text{lease}}}{k},\quad k \ge 2$$

Some vendors expose the assertion period as an extension (for example, Fast DDS offers `announcement_period` in its liveliness policy), and ROS 2 exposes only the lease duration.

#### OWNERSHIP and OWNERSHIP_STRENGTH

| Kind | Behavior |
| --- | --- |
| `SHARED` | All writers' samples for an instance are delivered. |
| `EXCLUSIVE` | Only the **strongest live writer** per instance delivers samples. |

With `EXCLUSIVE` ownership, `OWNERSHIP_STRENGTH` (an integer, changeable at runtime) selects the owner among eligible writers. A writer loses eligibility when it is no longer alive (liveliness lease expired) or when it misses its deadline for that instance. The next strongest eligible writer then takes over automatically. Ties are broken deterministically in an implementation-defined way (typically by writer GUID).

- Both the writers and the reader must request the same `OWNERSHIP` kind.
- Ownership is evaluated **per instance**, so on a keyed Topic different instances can have different owners. A keyless Topic has one instance, so one owner overall.
- With default policies (infinite liveliness lease, infinite deadline), a hung but still-running owner keeps ownership indefinitely. **EXCLUSIVE ownership needs a finite `LIVELINESS` lease and/or `DEADLINE` to ever fail over.**

Approximate failover time, which is an engineering estimate rather than a guarantee [Inference]:

$$T_{\text{failover}} \approx \min(T_{\text{lease}},\ T_{\text{deadline}}) + T_{\text{detect}} + T_{\text{sched}}$$

Here $T_{\text{detect}}$ is detection and propagation delay and $T_{\text{sched}}$ is scheduling jitter at the reader.

```mermaid
sequenceDiagram
    participant P as Primary Controller (strength 100)
    participant B as Backup Controller (strength 50)
    participant A as Actuator Reader (EXCLUSIVE)
    P->>A: cmd t=0 ms
    B->>A: cmd t=1 ms (suppressed, not owner)
    P->>A: cmd t=20 ms
    B->>A: cmd t=21 ms (suppressed)
    Note over P: Primary hangs, stops asserting liveliness
    B->>A: cmd t=41 ms (suppressed, owner still P)
    Note over A: Lease (200 ms) expires, P no longer eligible
    B->>A: cmd t=221 ms (delivered, B is new owner)
    Note over A: LIVELINESS_CHANGED raised
    P->>A: cmd after recovery (strength 100)
    Note over A: P regains ownership
```

### Lifecycle and Organization Policies

#### WRITER_DATA_LIFECYCLE

`autodispose_unregistered_instances` (default true) controls whether instances are automatically disposed when the writer unregisters them (including on writer deletion).

| Setting | Reader sees on writer shutdown |
| --- | --- |
| `true` | `NOT_ALIVE_DISPOSED`: the entity "no longer exists" |
| `false` | `NOT_ALIVE_NO_WRITERS`: the last value is retained but has no live source |

For durable state that should outlive a restarting writer, setting this to `false` avoids a disposal that clears the state for late joiners.

#### READER_DATA_LIFECYCLE

`autopurge_nowriter_samples_delay` and `autopurge_disposed_samples_delay` set how long a reader retains instance state after all writers disappear or the instance is disposed. The default is infinite. For long-running systems with many short-lived instances (such as transient tracked objects), set finite delays to free resources.

#### ENTITY_FACTORY

`autoenable_created_entities` (default true) makes created child entities active immediately. Setting it to false lets an application create all readers and writers, finish configuration, and call `enable()` once. This prevents data loss from partially configured endpoints.

#### PARTITION

A list of partition names on a Publisher or Subscriber. A writer and reader match only when at least one name overlaps; names support wildcards. Partitions are changeable at runtime and are the lightest-weight way to separate robots, cells, or operating modes inside one domain.

| Aspect | Domain | Partition |
| --- | --- | --- |
| Isolation | Complete (no discovery across domains) | Matching only (participants still discover each other) |
| Runtime change | No | Yes |
| Typical use | Separate systems or test environments | Robot, cell, or mode selection |

#### USER_DATA, TOPIC_DATA, GROUP_DATA

Opaque byte sequences distributed with discovery data. They are not interpreted by the middleware and are not RxO. Typical uses are software version tags, role identifiers, or authentication hints. They are readable via the built-in discovery topics.

### Extended Policies from XTypes

DDS-XTypes adds two policies for type negotiation:

| Policy | Purpose |
| --- | --- |
| `DATA_REPRESENTATION` | Selects the serialization format (for example XCDR1 vs XCDR2). A writer and reader are compatible only if the writer's offered representation appears among those the reader accepts. |
| `TYPE_CONSISTENCY_ENFORCEMENT` | Controls type assignability strictness. Kinds such as `DISALLOW_TYPE_COERCION` and `ALLOW_TYPE_COERCION`, with flags like `ignore_sequence_bounds`, `ignore_string_bounds`, `ignore_member_names`, and `prevent_type_widening`. |

Defaults and exact behavior vary by vendor and XTypes support level. If mixed-type evolution is required, test the pairing across the vendors and versions in your deployment.

### Policy Interactions

| Combination | Effect |
| --- | --- |
| `RELIABLE` + `KEEP_LAST(n)` | Recovery covers only the last $n$ samples per instance. Older unacknowledged samples are lost. |
| `RELIABLE` + `KEEP_ALL` + finite limits | Lossless until limits are hit. Then writers block up to `max_blocking_time` and readers reject and back-pressure. |
| `RELIABLE` + `KEEP_ALL` + unlimited limits | Unbounded memory growth when a reader is slow or absent. |
| `TRANSIENT_LOCAL` + `KEEP_LAST(n)` | Late joiners receive up to the last $n$ samples per instance, not necessarily the full history. |
| `TRANSIENT_LOCAL` + autodispose true | Instances are disposed when the writer is deleted, so late joiners see disposal, not retained state. |
| `DEADLINE` + `TIME_BASED_FILTER` | The filter's separation must be $\le$ the deadline period or the combination is inconsistent. |
| `OWNERSHIP = EXCLUSIVE` + infinite lease and deadline | Failover never triggers for a hung owner. |
| `LIFESPAN` + unsynchronized clocks | Samples may expire early or late. |
| `DESTINATION_ORDER = BY_SOURCE_TIMESTAMP` + unsynchronized clocks | Wrong sample can win for multi-writer instances. |
| `PARTITION` change at runtime | Existing matches are broken and re-evaluated, so a brief data gap is expected. |
| `LATENCY_BUDGET` > 0 | May add batching delay (vendor-dependent) in exchange for efficiency. |

### Robotics QoS Design

#### Starting Points by Data Class

These are heuristic starting points, not normative values. Tune them against measured behavior.

| Data class | Reliability | Durability | History | Additional policies |
| --- | --- | --- | --- | --- |
| High-rate sensors (lidar, camera, point cloud) | `BEST_EFFORT` | `VOLATILE` | `KEEP_LAST` 1 to 5 | `TIME_BASED_FILTER` on slow consumers; small message sizes on wireless |
| Cyclic control commands | `RELIABLE` or `BEST_EFFORT` | `VOLATILE` | `KEEP_LAST` 1 | `DEADLINE` (period plus jitter), `LIFESPAN` slightly above deadline, `TRANSPORT_PRIORITY` |
| State and odometry | `BEST_EFFORT` or `RELIABLE` | `VOLATILE` | `KEEP_LAST` 1 to 10 | `DEADLINE`, `DESTINATION_ORDER` by source if multi-source |
| Configuration, maps, calibration, static transforms | `RELIABLE` | `TRANSIENT_LOCAL` | `KEEP_LAST` 1 | `WRITER_DATA_LIFECYCLE` autodispose false when state must outlive the writer |
| Discrete events and alarms | `RELIABLE` | `VOLATILE` or `TRANSIENT_LOCAL` for state-like alarms | `KEEP_ALL` or deep `KEEP_LAST` | Finite `RESOURCE_LIMITS` |
| Heartbeats and watchdogs | `BEST_EFFORT` | `VOLATILE` | `KEEP_LAST` 1 | `LIVELINESS` `MANUAL_BY_TOPIC`, `DEADLINE` |
| Redundant controller outputs | `RELIABLE` | `VOLATILE` | `KEEP_LAST` 1 | `OWNERSHIP = EXCLUSIVE`, `OWNERSHIP_STRENGTH`, finite `LIVELINESS` lease, `DEADLINE` |
| Multi-robot fleet state | `RELIABLE` | `VOLATILE` | `KEEP_LAST` 1 | Key by robot ID; per-instance `DEADLINE`; `PARTITION` per cell or zone |

#### Selection Workflow

```mermaid
flowchart TD
    A["Classify the data flow"] --> B{"Is the latest value<br/>enough?"}
    B -- Yes --> C["HISTORY = KEEP_LAST(1)"]
    B -- No --> D{"Must every sample<br/>be processed?"}
    D -- Yes --> E["RELIABLE + KEEP_ALL<br/>+ finite RESOURCE_LIMITS"]
    D -- No --> F["KEEP_LAST(n) sized to<br/>burst and recovery time"]
    C --> G{"Is loss acceptable<br/>and link lossy or low bandwidth?"}
    F --> G
    E --> H["RELIABLE"]
    G -- Yes --> I["BEST_EFFORT"]
    G -- No --> H
    H --> J{"Late joiners need<br/>last value?"}
    I --> J
    J -- Yes --> K["TRANSIENT_LOCAL on writer and reader"]
    J -- No --> L["VOLATILE"]
    K --> M{"Must stale or stalled data<br/>be detected?"}
    L --> M
    M -- Yes --> N["DEADLINE, LIFESPAN, LIVELINESS"]
    M -- No --> O["Defaults"]
    N --> P{"Redundant sources?"}
    O --> P
    P -- Yes --> Q["OWNERSHIP EXCLUSIVE + strength<br/>+ finite lease"]
    P -- No --> R["Validate with RxO check<br/>and measure on target network"]
    Q --> R
```

### Code Examples

The following examples use the ISO/IEC C++ PSM style as implemented by Eclipse Cyclone DDS's C++ binding. Class names, helper spellings, and accessor names can differ between vendors and versions, so verify against the target implementation.

#### QoS Profile Factories

**Example**

```cpp
#include <iostream>
#include <dds/dds.hpp>

using namespace dds::core;
using namespace dds::core::policy;

namespace qos_profiles {

// High-rate sensor stream: freshness over completeness.
inline dds::pub::qos::DataWriterQos sensor_writer(const dds::pub::Publisher& pub) {
    auto q = pub.default_datawriter_qos();
    q << Reliability::BestEffort()
      << Durability::Volatile()
      << History::KeepLast(2)
      << Deadline(Duration::from_millisecs(150));     // 10 Hz stream + jitter margin
    return q;
}

// Cyclic control command: fresh or nothing.
inline dds::pub::qos::DataWriterQos command_writer(const dds::pub::Publisher& pub) {
    auto q = pub.default_datawriter_qos();
    q << Reliability::Reliable()
      << Durability::Volatile()
      << History::KeepLast(1)
      << Deadline(Duration::from_millisecs(20))       // 50 Hz command loop
      << Lifespan(Duration::from_millisecs(50))       // discard stale commands
      << DestinationOrder::SourceTimestamp()
      << TransportPriority(10);                       // mapping to DSCP is vendor/network specific
    return q;
}

// Latched configuration: late joiners get the last value.
inline dds::pub::qos::DataWriterQos config_writer(const dds::pub::Publisher& pub) {
    auto q = pub.default_datawriter_qos();
    q << Reliability::Reliable()
      << Durability::TransientLocal()
      << History::KeepLast(1);
    return q;
}
inline dds::sub::qos::DataReaderQos config_reader(const dds::sub::Subscriber& sub) {
    auto q = sub.default_datareader_qos();
    q << Reliability::Reliable()
      << Durability::TransientLocal()
      << History::KeepLast(1);
    return q;
}

// Redundant controller: strongest live writer owns the command stream.
inline dds::pub::qos::DataWriterQos redundant_command_writer(
        const dds::pub::Publisher& pub, int strength) {
    auto q = pub.default_datawriter_qos();
    q << Reliability::Reliable()
      << History::KeepLast(1)
      << Ownership::Exclusive()
      << OwnershipStrength(strength)
      << Liveliness::ManualByTopic(Duration::from_millisecs(200))
      << Deadline(Duration::from_millisecs(20));
    return q;
}
inline dds::sub::qos::DataReaderQos redundant_command_reader(
        const dds::sub::Subscriber& sub) {
    auto q = sub.default_datareader_qos();
    q << Reliability::Reliable()
      << History::KeepLast(1)
      << Ownership::Exclusive()
      << Liveliness::ManualByTopic(Duration::from_millisecs(250))  // request lease >= offered 200 ms
      << Deadline(Duration::from_millisecs(25));                   // request period >= offered 20 ms
    return q;
}

} // namespace qos_profiles
```

In the redundant pair, the reader's requested values are deliberately looser than the writer's offered values so that the RxO check passes: lease 200 ms $\le$ 250 ms and deadline 20 ms $\le$ 25 ms.

#### Diagnostic Listener

**Example**

```cpp
template <typename T>
class QosDiagnosticListener : public dds::sub::NoOpDataReaderListener<T> {
public:
    void on_requested_incompatible_qos(
            dds::sub::DataReader<T>& reader,
            const dds::core::status::RequestedIncompatibleQosStatus& status) override {
        std::cerr << "[" << reader.topic_description().name()
                  << "] incompatible QoS: last_policy_id=" << status.last_policy_id()
                  << " total=" << status.total_count() << "\n";
    }

    void on_requested_deadline_missed(
            dds::sub::DataReader<T>& reader,
            const dds::core::status::RequestedDeadlineMissedStatus& status) override {
        std::cerr << "[" << reader.topic_description().name()
                  << "] deadline missed: total=" << status.total_count()
                  << " change=" << status.total_count_change() << "\n";
    }

    void on_liveliness_changed(
            dds::sub::DataReader<T>& reader,
            const dds::core::status::LivelinessChangedStatus& status) override {
        std::cerr << "[" << reader.topic_description().name()
                  << "] liveliness: alive=" << status.alive_count()
                  << " not_alive=" << status.not_alive_count() << "\n";
    }
};

// Attach the listener only to the statuses of interest.
// Keep listener callbacks short: they run on middleware threads.
QosDiagnosticListener<robot::JointCommand> listener;
dds::sub::DataReader<robot::JointCommand> reader(
    subscriber, topic, qos_profiles::redundant_command_reader(subscriber),
    &listener,
    dds::core::status::StatusMask::requested_incompatible_qos() |
    dds::core::status::StatusMask::requested_deadline_missed() |
    dds::core::status::StatusMask::liveliness_changed());
```

**Output**

Illustrative console output (exact format depends on your code):

```text
[robot/joint_command] incompatible QoS: last_policy_id=11 total=1      <- 11 = RELIABILITY
[robot/joint_command] deadline missed: total=1 change=1
[robot/joint_command] liveliness: alive=1 not_alive=1                  <- primary writer lost
```

#### Runtime QoS Change

**Example**

```cpp
// OWNERSHIP_STRENGTH is changeable: promote a backup controller at runtime.
auto q = writer.qos();
q << OwnershipStrength(150);
writer.qos(q);

// RELIABILITY is immutable after the entity is enabled.
try {
    q << Reliability::BestEffort();
    writer.qos(q);
} catch (const dds::core::ImmutablePolicyError& e) {
    std::cerr << "Cannot change RELIABILITY at runtime: " << e.what() << "\n";
}
```

#### Vendor XML Profile

QoS can usually be externalized to XML so operators can change it without recompiling. The syntax is vendor-specific. This example follows the RTI Connext XML style.

**Example**

```xml
<dds>
  <qos_library name="RobotQoS">
    <qos_profile name="LatchedConfig">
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

    <qos_profile name="PrimaryController">
      <datawriter_qos>
        <reliability><kind>RELIABLE_RELIABILITY_QOS</kind></reliability>
        <ownership><kind>EXCLUSIVE_OWNERSHIP_QOS</kind></ownership>
        <ownership_strength><value>100</value></ownership_strength>
        <liveliness>
          <kind>MANUAL_BY_TOPIC_LIVELINESS_QOS</kind>
          <lease_duration><sec>0</sec><nanosec>200000000</nanosec></lease_duration>
        </liveliness>
        <deadline><period><sec>0</sec><nanosec>20000000</nanosec></period></deadline>
      </datawriter_qos>
    </qos_profile>
  </qos_library>
</dds>
```

### ROS 2 Mapping and Compatibility

ROS 2 exposes a subset of DDS QoS through the `QoSProfile` structure and maps it onto the underlying DDS implementation through its middleware interface (RMW). Exposed policies are `history`, `depth`, `reliability`, `durability`, `deadline`, `lifespan`, `liveliness`, and `liveliness_lease_duration`. Other DDS policies (ownership, partition, presentation, resource limits) are not exposed in the standard API. Defaults and preset profiles vary by distribution, so verify against your release.

| Preset | Reliability | Durability | History |
| --- | --- | --- | --- |
| Default | `RELIABLE` | `VOLATILE` | `KEEP_LAST` 10 |
| Sensor data | `BEST_EFFORT` | `VOLATILE` | `KEEP_LAST` 5 |
| Services | `RELIABLE` | `VOLATILE` | `KEEP_LAST` 10 |
| Parameters | `RELIABLE` | `VOLATILE` | `KEEP_LAST` 1000 |
| Latched topics (convention) | `RELIABLE` | `TRANSIENT_LOCAL` | `KEEP_LAST` 1 |

Publisher-subscriber compatibility for the commonly used policies:

| Publisher | Subscriber | Result |
| --- | --- | --- |
| `RELIABLE` | `RELIABLE` | Connects, reliable delivery |
| `RELIABLE` | `BEST_EFFORT` | Connects, best-effort delivery |
| `BEST_EFFORT` | `BEST_EFFORT` | Connects, best-effort delivery |
| `BEST_EFFORT` | `RELIABLE` | **Incompatible** |
| `TRANSIENT_LOCAL` | `TRANSIENT_LOCAL` | Connects, late joiners get history |
| `TRANSIENT_LOCAL` | `VOLATILE` | Connects, no history delivered |
| `VOLATILE` | `TRANSIENT_LOCAL` | **Incompatible** |
| Deadline offered > requested |  | **Incompatible** |
| Liveliness lease offered > requested |  | **Incompatible** |

**Example**

```python
import rclpy
from rclpy.node import Node
from rclpy.duration import Duration
from rclpy.qos import (QoSProfile, ReliabilityPolicy, DurabilityPolicy,
                       HistoryPolicy, LivelinessPolicy)
try:
    from rclpy.event_handler import SubscriptionEventCallbacks   # newer distributions
except ImportError:
    from rclpy.qos_event import SubscriptionEventCallbacks       # older distributions
from sensor_msgs.msg import JointState


class JointMonitor(Node):
    def __init__(self):
        super().__init__("joint_monitor")
        qos = QoSProfile(
            history=HistoryPolicy.KEEP_LAST,
            depth=1,
            reliability=ReliabilityPolicy.RELIABLE,
            durability=DurabilityPolicy.VOLATILE,
            deadline=Duration(nanoseconds=25_000_000),
            liveliness=LivelinessPolicy.AUTOMATIC,
            liveliness_lease_duration=Duration(seconds=1),
        )
        callbacks = SubscriptionEventCallbacks(
            deadline=self.on_deadline,
            incompatible_qos=self.on_incompatible_qos,
        )
        self.create_subscription(JointState, "joint_states", self.on_msg, qos,
                                 event_callbacks=callbacks)

    def on_msg(self, msg):
        pass

    def on_deadline(self, event):
        self.get_logger().warn(f"Deadline missed, total={event.total_count}")

    def on_incompatible_qos(self, event):
        self.get_logger().error(
            f"Incompatible QoS, policy kind={event.last_policy_kind}, "
            f"total={event.total_count}")


def main():
    rclpy.init()
    rclpy.spin(JointMonitor())


if __name__ == "__main__":
    main()
```

Useful commands (behavior may vary by distribution and RMW implementation):

```bash
# Show the QoS offered and requested by every endpoint on a topic
ros2 topic info /joint_states --verbose

# Publish with specific QoS from the command line
ros2 topic pub --qos-reliability reliable --qos-durability transient_local \
  --qos-history keep_last --qos-depth 1 /config std_msgs/msg/String "{data: 'x'}"

# Echo with a compatible QoS profile
ros2 topic echo --qos-reliability best_effort /scan
```

### Vendor-Specific Extensions

Beyond the standard policies, implementations provide extensions for performance and operations. Names and semantics are vendor-specific and version-dependent, so verify in the documentation of your release.

| Vendor | Representative extensions |
| --- | --- |
| **eProsima Fast DDS** | Publish mode (synchronous or asynchronous), flow controllers, data sharing (same-host zero-copy), reader/writer timing parameters (heartbeat period, NACK response delay), history memory policy (preallocated or dynamic), property policies |
| **RTI Connext DDS** | Batching, publish mode with flow controllers, writer and reader protocol tuning, property policy, entity name, discovery and wire protocol configuration, availability policy |
| **Eclipse Cyclone DDS** | Writer batching, ignore-local, `dds_qset_*` C API setters (reliability, history, durability, deadline, liveliness, ownership, lifespan, resource limits, and others), runtime configuration through an XML configuration file, optional shared-memory transport |
| **OpenDDS** | Transport configuration framework, additional discovery options |

DDS-Security configuration is typically provided through participant property entries (identity certificates, permissions, and governance documents), not through core QoS policies.

### Diagnostics and Troubleshooting

#### Status to Policy Map

| Status | Raised on | Meaning |
| --- | --- | --- |
| `REQUESTED_INCOMPATIBLE_QOS` / `OFFERED_INCOMPATIBLE_QOS` | Reader / Writer | An RxO policy prevented a match. Reports the last offending policy ID and per-policy counts. |
| `REQUESTED_DEADLINE_MISSED` / `OFFERED_DEADLINE_MISSED` | Reader / Writer | Update interval for an instance exceeded the deadline. |
| `LIVELINESS_CHANGED` / `LIVELINESS_LOST` | Reader / Writer | A matched writer became alive or not alive / this writer failed to assert in time. |
| `SAMPLE_REJECTED` | Reader | A sample was refused due to resource limits. |
| `SAMPLE_LOST` | Reader | A sample was lost in communication (for example, best-effort loss, or reliable data overwritten before recovery). |
| `PUBLICATION_MATCHED` / `SUBSCRIPTION_MATCHED` | Writer / Reader | Number of matched peers changed. |
| `INCONSISTENT_TOPIC` | Topic | Same Topic name used with a different type. |

#### Symptom Table

| Symptom | Likely QoS cause | Diagnostic or fix |
| --- | --- | --- |
| Discovered but never matched, incompatible-QoS status fires | RxO mismatch (for example `BEST_EFFORT` writer with `RELIABLE` reader) | Read the reported policy ID; align offered and requested values |
| Matched count is zero, no incompatibility status | Partition mismatch, domain mismatch, or security denial | Compare partition lists, domain IDs, and permissions |
| Late joiner gets no initial value | `VOLATILE` on one side | `TRANSIENT_LOCAL` on both, with sufficient history depth |
| Late joiner receives value then it disappears | Writer deleted with autodispose true | Set `autodispose_unregistered_instances` to false, or keep the writer alive |
| Frequent deadline-missed events | Deadline too tight for jitter, event-driven topic, overloaded publisher | Add jitter margin; remove deadline on irregular topics |
| Samples missing under load with `RELIABLE` | `KEEP_LAST` overwrites before recovery; depth too small | Increase depth per $d \ge \lceil f\,T_r\rceil$ or use `KEEP_ALL` with limits |
| `write()` blocks or times out | `RELIABLE` + `KEEP_ALL` with exhausted limits; slow reader | Raise limits, fix slow consumer, use `KEEP_LAST`, or adjust `max_blocking_time` |
| `SAMPLE_REJECTED` increments | Reader resource limits too low | Increase limits or consume faster |
| Failover to backup never happens | Infinite lease and deadline with `EXCLUSIVE` ownership | Set finite `LIVELINESS` lease and/or `DEADLINE` |
| Commands acted on after network stall | No `LIFESPAN` | Set lifespan slightly above the command period |
| Samples expire unexpectedly | Clock skew with `LIFESPAN` | Synchronize clocks or increase lifespan |
| Wrong value wins with multiple writers | `BY_RECEPTION_TIMESTAMP` or unsynchronized clocks | Use `BY_SOURCE_TIMESTAMP` with synchronized clocks, or `EXCLUSIVE` ownership |

### Anti-Patterns

- **Assuming "min wins".** QoS is not merged between peers. A mismatch prevents connection, it does not fall back to the weaker value.
- **Using `RELIABLE` for large sensor streams over Wi-Fi.** Retransmissions amplify load and add latency spikes. Prefer `BEST_EFFORT` with shallow history.
- **`KEEP_ALL` without limits.** Memory grows without bound whenever a reader is slow or absent.
- **`TRANSIENT_LOCAL` on high-rate or large topics.** Every new or reconnecting reader triggers a replay.
- **Deadline equal to the nominal period.** Jitter alone causes false misses.
- **Treating `AUTOMATIC` liveliness as a health check.** It proves the middleware is running, not that the control loop is.
- **`MANUAL_*` liveliness with a lease shorter than the write period.** The writer is declared dead between healthy writes.
- **Relying on `LATENCY_BUDGET` or `TRANSPORT_PRIORITY` for guarantees.** Both are hints.
- **Depending on `PRESENTATION` coherent sets or `TRANSIENT`/`PERSISTENT` durability without verifying vendor support.**
- **Changing QoS only on one side after deployment.** Immutable policies need coordinated redeployment, and changeable RxO policies can still cause a mismatch.

### Validation Checklist

- Write down offered and requested values for every writer-reader pair and verify each RxO rule on paper before testing.
- Attach listeners or wait-set conditions to the incompatibility, deadline, liveliness, and sample-rejected statuses in test builds.
- Set finite `RESOURCE_LIMITS` on every topic in production.
- Test failure modes: unplug a network cable, kill the primary controller, stall a publisher thread, and start readers late.
- Measure latency, jitter, and loss with the vendor's performance tools on the target hardware and network, since DDS semantics alone do not guarantee bounded latency.
- Re-test when upgrading the middleware version, switching vendors, or changing the network.

**Conclusion**

DDS Quality of Service policies turn communication requirements into explicit, machine-checked contracts between data producers and consumers. The key design skills are:

- Choosing `RELIABILITY`, `HISTORY`, and `DURABILITY` together, since reliable delivery is bounded by history and resource limits
- Verifying Requested/Offered compatibility for every writer-reader pair
- Using `DEADLINE`, `LIVELINESS`, and `LIFESPAN` as built-in detectors of stalled data, stalled writers, and stale samples
- Combining `OWNERSHIP` with finite liveliness or deadline settings for automatic redundancy and failover
- Bounding memory with `RESOURCE_LIMITS`, using `PARTITION` for lightweight logical separation, and validating timing on the real implementation, OS, and network

**Related Topics**

- DDS discovery protocols (SPDP and SEDP) and how QoS travels in discovery data
- RTPS reliability internals: heartbeats, ACKNACK, fragmentation, and flow control
- DDS-XTypes: type evolution, assignability, and `TYPE_CONSISTENCY_ENFORCEMENT`
- DDS-Security: governance and permissions affecting endpoint matching
- Zero-copy and shared-memory transports and their data-type constraints
- ROS 2 QoS compatibility tooling, QoS overrides, and event handlers
- Time synchronization (PTP/NTP) for lifespan and source-timestamp ordering
- DDS-TSN and network-level traffic shaping with `TRANSPORT_PRIORITY`
- Durability services, persistence, and record/replay of DDS traffic
- Safety and real-time considerations for certified DDS implementations
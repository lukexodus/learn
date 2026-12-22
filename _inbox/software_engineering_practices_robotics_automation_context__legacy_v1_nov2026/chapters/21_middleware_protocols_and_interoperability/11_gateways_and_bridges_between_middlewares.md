## Gateways and Bridges Between Middlewares


### Overview

Robotic and industrial systems seldom run on a single communication stack. One fleet may combine:

- DDS-based ROS 2 on the robot
- MQTT toward the cloud
- OPC UA toward PLCs
- WebSocket and JSON toward browsers
- serial-attached microcontrollers
- a physics simulator with its own transport

Heterogeneity appears for five recurring reasons: migration between generations of a stack, third-party components with fixed interfaces, network and security boundaries, constrained devices, and organizational ownership of subsystems.

A **gateway** or **bridge** connects two such worlds. Done well, it confines heterogeneity to one well-tested component. Done poorly, it becomes a hidden source of latency, data loss, security exposure, and safety hazards. This reference covers:

- taxonomy and architecture patterns;
- the mapping problems every bridge must solve: names, schemas, interaction patterns, QoS, time, flow control, reliability, loops, and security;
- a catalog of widely used bridges;
- worked examples and quantitative models;
- testing and operations practice.

### Foundational Concepts

- **Middleware**: the software layer between the operating system and application logic that provides naming, communication, data marshalling, and sometimes lifecycle management.
- **Publish/Subscribe**: producers write to a named channel without knowing the consumers, and consumers attach independently.
- **Request/Reply (RPC)**: a client sends a request and waits for a correlated response from a server.
- **Quality of Service (QoS)**: policies such as reliability, durability, history depth, deadlines, and lifespan that shape delivery semantics.
- **Serialization and Schema**: a serialization format turns typed data into bytes, and a schema defines the structure, types, and names of that data.
- **Canonical Data Model**: a neutral shared representation to which each system's data is mapped, so translators scale linearly with the number of systems (an Enterprise Integration Patterns concept).
- **Idempotency**: processing the same message more than once has the same effect as processing it once.
- **Backpressure**: a mechanism by which a slow consumer limits or signals a fast producer.
- **Clock domain**: a set of components sharing a time base, such as wall-clock time or simulation time.
- **Trust boundary**: a place where identities, permissions, and assumptions about data validity change.
- **RMW (ROS Middleware Interface)**: the abstraction layer that lets ROS 2 client libraries run on different middleware implementations.

| Protocol | Model | Typical transport | Notable traits |
| --- | --- | --- | --- |
| DDS / RTPS | Data-centric pub/sub with typed topics and rich QoS | UDP (unicast and multicast), shared memory | Peer-to-peer discovery (SPDP and SEDP), no broker, many QoS policies |
| MQTT | Broker-based topic pub/sub | TCP with TLS, WebSocket | Small headers, QoS 0/1/2, retained messages, Last Will, MQTT 5 properties |
| Zenoh | Pub/sub, queries, and storage over key expressions | TCP, UDP, QUIC, shared memory, serial | Peer, client, and router roles; wildcard key expressions |
| OPC UA | Client/server plus PubSub with a typed information model | Binary TCP, HTTPS, PubSub over UDP or MQTT | Built-in security model, address space of nodes |
| WebSocket with JSON | Framed messages on a persistent TCP connection | TCP | Browser-friendly, text overhead |
| XRCE-DDS | Client–agent protocol for constrained devices | Serial, UDP, TCP | Agent creates DDS entities on behalf of clients |

### Version and Behavior Notes

Descriptions reflect documented and commonly observed behavior. Defaults, option names, and availability differ by version, distribution, and configuration, so verify them against the release you deploy. `[Unverified]` and `[Inference]` mark explicitly uncertain claims.

**Key Points**

- A bridge never creates guarantees that its weakest hop lacks. It can only preserve, degrade, or emulate them.
- Every bridge is a trust boundary, a QoS boundary, and a failure-domain boundary. Design all three explicitly.
- Prefer explicit allowlists over "bridge everything". Prefer lossless pass-through over transcoding when both sides share a representation.
- Keep deadline-critical closed loops local. Bridge supervisory, telemetry, and perishable-command flows with freshness checks.
- Test mappings with round-trip properties, record/replay fixtures, and fault injection.

### Terminology and Taxonomy

| Term | Meaning | Typical example |
| --- | --- | --- |
| Bridge | Connects two segments or instances of the same or closely related middleware across a boundary, with little semantic change | A DDS router between two LANs |
| Gateway | Connects heterogeneous middlewares or protocols and translates protocol, data, and interaction patterns | A ROS 2 to MQTT gateway |
| Router | Forwards by name or key across links, optionally filtering, without schema translation | A Zenoh router |
| Proxy or agent | Represents a constrained or remote client inside a larger system | The micro-ROS agent |
| Adapter | Wraps one middleware's native API for a gateway or application | A Channel Adapter |
| Transport plugin | Replaces the layer beneath a stable API so all peers share one API over a different wire | A ROS 2 RMW implementation |

The terms are used loosely in practice. A tool that translates message types, such as `ros1_bridge`, is a gateway in this taxonomy even though it is named a bridge.

**Interoperability layers**

A gateway must reconcile differences at every layer. Bridging only the lower layers produces systems that connect but misbehave.

| Layer | What must be reconciled | Examples |
| --- | --- | --- |
| Network and transport | Reachability, NAT, multicast versus unicast, TCP versus UDP versus serial | DDS multicast discovery versus cloud TCP |
| Session and discovery | How peers find, authenticate, and track each other | DDS SPDP/SEDP, MQTT CONNECT, Zenoh scouting |
| Wire protocol and framing | Message boundaries, handshakes, fragmentation | RTPS, MQTT packets, WebSocket frames |
| Data representation | Serialization format, schema, type identity | CDR, JSON, Protobuf, CBOR |
| Semantics | Names, units, coordinate frames, time base, enum meaning | Odometry frame conventions, ENU versus NED |
| Behavior | QoS, ordering, request/reply and action patterns, lifecycle | Reliable versus best-effort, retained values, actions |

**Classification axes**

- **Direction**: unidirectional (telemetry up) or bidirectional (telemetry up, commands down). Bidirectional routes carry loop risk.
- **State**: stateless forwarder, or stateful (correlation tables, dedup windows, caches).
- **Granularity**: whole-domain ("bridge all") or allowlisted routes.
- **Fidelity**: lossless pass-through, or deliberate lossy projection.
- **Coupling**: in-process plugin, sidecar process, or standalone service.
- **Placement**: on the robot, at the edge, or in the cloud.

### Gateway Architecture

#### Anatomy of a Gateway

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 392" width="100%" role="img" aria-label="Anatomy of a middleware gateway (svg_diagram)" font-family="Helvetica, Arial, sans-serif">
<title>Anatomy of a Middleware Gateway (svg_diagram)</title>
<rect x="0" y="0" width="960" height="392" rx="8" fill="#fafafa" stroke="#cbd5e1" />
<text x="480" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">Anatomy of a Middleware Gateway (svg_diagram)</text>
<rect x="14" y="86" width="120" height="100" rx="8" fill="#dcfce7" stroke="#16a34a" stroke-width="1.5" />
<text x="74" y="114" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">Middleware A</text>
<text x="74" y="132" text-anchor="middle" font-size="10" fill="#374151">e.g. ROS 2 / DDS</text>
<text x="74" y="148" text-anchor="middle" font-size="10" fill="#374151">topics, services,</text>
<text x="74" y="162" text-anchor="middle" font-size="10" fill="#374151">actions</text>
<rect x="826" y="86" width="120" height="100" rx="8" fill="#dbeafe" stroke="#2563eb" stroke-width="1.5" />
<text x="886" y="114" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">Middleware B</text>
<text x="886" y="132" text-anchor="middle" font-size="10" fill="#374151">e.g. MQTT, Zenoh,</text>
<text x="886" y="148" text-anchor="middle" font-size="10" fill="#374151">OPC UA, WebSocket</text>
<text x="886" y="162" text-anchor="middle" font-size="10" fill="#374151">JSON, CBOR</text>
<rect x="165" y="42" width="630" height="296" rx="10" fill="#ffffff" stroke="#9ca3af" stroke-dasharray="6 4" />
<text x="180" y="62" font-size="11" fill="#6b7280">Gateway process (A to B shown; B to A mirrors it)</text>
<line x1="134" y1="136" x2="181" y2="136" stroke="#374151" stroke-width="1.6" marker-end="url(#gwArrow)" />
<rect x="181" y="76" width="84" height="120" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="223" y="124" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">Ingress</text>
<text x="223" y="140" text-anchor="middle" font-size="10" fill="#374151">adapter</text>
<text x="223" y="158" text-anchor="middle" font-size="10" fill="#374151">native API</text>
<line x1="265" y1="136" x2="287" y2="136" stroke="#374151" stroke-width="1.6" marker-end="url(#gwArrow)" />
<rect x="287" y="76" width="76" height="120" rx="6" fill="#ede9fe" stroke="#7c3aed" />
<text x="325" y="124" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">Decode</text>
<text x="325" y="140" text-anchor="middle" font-size="10" fill="#374151">to canonical</text>
<text x="325" y="156" text-anchor="middle" font-size="10" fill="#374151">message</text>
<line x1="363" y1="136" x2="385" y2="136" stroke="#374151" stroke-width="1.6" marker-end="url(#gwArrow)" />
<rect x="385" y="76" width="190" height="120" rx="6" fill="#fee2e2" stroke="#dc2626" />
<text x="480" y="96" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">Policy pipeline</text>
<text x="480" y="118" text-anchor="middle" font-size="10" fill="#374151">Allow/deny filter</text>
<text x="480" y="134" text-anchor="middle" font-size="10" fill="#374151">Schema validation</text>
<text x="480" y="150" text-anchor="middle" font-size="10" fill="#374151">Unit and frame transform</text>
<text x="480" y="166" text-anchor="middle" font-size="10" fill="#374151">Rate limit and dedup</text>
<text x="480" y="182" text-anchor="middle" font-size="10" fill="#374151">Loop guard and TTL</text>
<line x1="575" y1="136" x2="597" y2="136" stroke="#374151" stroke-width="1.6" marker-end="url(#gwArrow)" />
<rect x="597" y="76" width="76" height="120" rx="6" fill="#ede9fe" stroke="#7c3aed" />
<text x="635" y="124" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">Encode</text>
<text x="635" y="140" text-anchor="middle" font-size="10" fill="#374151">to target</text>
<text x="635" y="156" text-anchor="middle" font-size="10" fill="#374151">wire format</text>
<line x1="673" y1="136" x2="695" y2="136" stroke="#374151" stroke-width="1.6" marker-end="url(#gwArrow)" />
<rect x="695" y="76" width="84" height="120" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="737" y="124" text-anchor="middle" font-size="11" font-weight="bold" fill="#111827">Egress</text>
<text x="737" y="140" text-anchor="middle" font-size="10" fill="#374151">adapter</text>
<text x="737" y="158" text-anchor="middle" font-size="10" fill="#374151">native API</text>
<line x1="779" y1="136" x2="826" y2="136" stroke="#374151" stroke-width="1.6" marker-end="url(#gwArrow)" />
<text x="180" y="222" font-size="11" font-weight="bold" fill="#374151">Control plane</text>
<rect x="179" y="232" width="140" height="56" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="249" y="256" text-anchor="middle" font-size="10" fill="#374151">Versioned mapping</text>
<text x="249" y="272" text-anchor="middle" font-size="10" fill="#374151">config, hot reload</text>
<rect x="333" y="232" width="140" height="56" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="403" y="256" text-anchor="middle" font-size="10" fill="#374151">Identity, mTLS,</text>
<text x="403" y="272" text-anchor="middle" font-size="10" fill="#374151">ACLs, allowlists</text>
<rect x="487" y="232" width="140" height="56" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="557" y="256" text-anchor="middle" font-size="10" fill="#374151">Metrics, logs,</text>
<text x="557" y="272" text-anchor="middle" font-size="10" fill="#374151">traces, health</text>
<rect x="641" y="232" width="140" height="56" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="711" y="256" text-anchor="middle" font-size="10" fill="#374151">Supervisor:</text>
<text x="711" y="272" text-anchor="middle" font-size="10" fill="#374151">reconnect, backoff</text>
<text x="480" y="362" text-anchor="middle" font-size="10.5" fill="#374151">Adapters speak native APIs; the canonical message decouples schemas;</text>
<text x="480" y="378" text-anchor="middle" font-size="10.5" fill="#374151">the policy pipeline is the trust, QoS, and safety boundary.</text>
</svg>

The gateway components map onto established Enterprise Integration Patterns:

| Pattern | Role in a gateway |
| --- | --- |
| Channel Adapter | Ingress and egress adapters to native APIs |
| Message Translator | Decode, encode, and field mapping |
| Canonical Data Model | Neutral envelope and schemas |
| Content-Based Router, Message Filter | Route and allowlist by topic, type, or content |
| Messaging Bridge | Connect two messaging systems while preserving semantics where possible |
| Claim Check | Replace large payloads with references to external storage |
| Idempotent Receiver | Deduplicate retried or replayed messages |
| Wire Tap | Non-intrusive copy for logging and debugging |
| Dead Letter Channel | Quarantine messages that fail validation or translation |
| Control Bus | Management plane for configuration and monitoring |

#### Topologies

```mermaid
flowchart LR
    subgraph Pairwise["Pairwise bridges: N(N-1)/2 links"]
        PA["Middleware A"] --- PB["Middleware B"]
        PB --- PC["Middleware C"]
        PA --- PC
    end
    subgraph Hub["Canonical hub: N adapters"]
        HA["Middleware A"] <--> HUB(("Canonical model"))
        HB["Middleware B"] <--> HUB
        HC["Middleware C"] <--> HUB
    end
    subgraph Mesh["Router mesh: edge, site, cloud"]
        R1["Edge router robot 1"] --- S1["Site router"]
        R2["Edge router robot 2"] --- S1
        S1 --- C1["Cloud router"]
    end
```

With $N$ middlewares, pairwise integration needs up to one directed translator per ordered pair, while a canonical hub needs one bidirectional adapter (two directed translators) per system:

$$T_{\text{pairwise}} = N(N-1), \qquad T_{\text{canonical}} = 2N$$

The two are equal at $N = 3$ (six translators each). The canonical model is cheaper for $N > 3$: twelve versus eight at $N = 4$, twenty versus ten at $N = 5$. The price is an extra hop, a lowest-common-denominator or heavyweight superset model, and one more component to version and keep available.

#### Pattern Comparison

| Pattern | Latency overhead | Coupling | Failure isolation | Best for |
| --- | --- | --- | --- | --- |
| Point-to-point bridge | Low (one hop) | Pairwise | Good (separate process) | Two systems, stable mapping |
| Canonical hub gateway | Moderate (decode and encode) | Each system to the hub | Single hub is a critical dependency | Three or more systems, shared governance |
| Router mesh or federation | Low to moderate per hop | Key-based routing | Good, with partial partitions possible | Fleets, edge to cloud, WAN links |
| Transport (RMW) substitution | None added | All peers share one API | Shares the application's failure domain | Replacing the wire without translation |
| In-process library adapter | Lowest | Tight | Poor (shared process) | Latency-sensitive local integration |
| Sidecar or edge gateway | Low to moderate | Loose, language-agnostic | Strong | Policy enforcement, polyglot systems |
| Agent or proxy | Moderate | Session-based | Agent is a single point of failure per device group | Microcontrollers and constrained clients |
| Broker-mediated (MQTT, Kafka) | Moderate to high | Decoupled in time and space | Broker is a dependency | Cloud ingestion, store-and-forward |

**Key Points**

- Use a router when both sides share a data model and only a boundary must be crossed. Use a gateway when representations or interaction patterns differ.
- Substituting the transport beneath a stable API removes translation entirely, but only when every participant can switch.
- Isolate gateways in their own processes when they enforce policy. Use in-process adapters only where latency demands it.

### Mapping Problems and Design Solutions

#### Naming and Addressing

| System | Name form | Rules |
| --- | --- | --- |
| ROS 2 topic | `/robot1/odom` | Fully qualified or relative to a namespace; subscriptions do not use wildcards |
| DDS topic as produced by ROS 2 | `rt/robot1/odom` | `rt/` prefix for topics; services use `rq/` and `rr/` prefixes |
| MQTT topic | `fleet/robot1/odom` | `+` matches one level, `#` matches the rest (last position only); case-sensitive |
| Zenoh key expression | `fleet/robot1/odom` | `*` matches one chunk, `**` matches any number of chunks, `$*` matches within a chunk |
| OPC UA node | `ns=2;s=Robot1.Odom` | Node identifiers in an address space, no topic wildcards |
| LCM channel | `ODOM` | Subscription by regular expression, 63-character limit |

Design rules:

- **Inject namespaces by rule**, for example `fleet/<robot_id>/` as a prefix, so one gateway design serves many robots.
- **Make the mapping reversible**, so allowlists, loop guards, and debugging can reason about both directions.
- **Sanitize and validate** characters and case at the boundary, and detect collisions at configuration load time.
- **Deny by default**, with explicit per-route direction.

#### Data Representation and Schema

| Strategy | Valid when | Cost | Risk |
| --- | --- | --- | --- |
| Opaque pass-through | Both ends use the same serialization and schema (for example CDR bytes forwarded between ROS 2 peers over another transport) | Lowest CPU, no schema knowledge needed | Schema or version skew goes undetected unless type name and hash are carried |
| Structural transcoding | Same logical schema, different serialization (CDR to JSON, Protobuf, CBOR) | CPU, schema knowledge required | Numeric and encoding edge cases |
| Semantic mapping | Different data models (units, frames, enums) | Highest, needs domain knowledge | Silent semantic errors |
| Projection | Bandwidth-limited links | Reduces data | Lossy, so it must be explicit and versioned |

Pass-through avoids deserialization entirely. In ROS 2, a raw subscription (`create_subscription(..., raw=True)` in `rclpy`) or a generic subscription in `rclcpp` delivers serialized bytes without decoding them.

Projection saves real bandwidth. In `nav_msgs/Odometry`, the two 36-element double covariance arrays alone occupy 576 bytes of the serialized message, while a pose and velocity summary needs only a fraction of that.

Common representation pitfalls:

| Pitfall | Example |
| --- | --- |
| Time types | ROS 1 `time` is unsigned seconds plus nanoseconds. ROS 2 `builtin_interfaces/Time` has signed 32-bit seconds. |
| Non-finite numbers | NaN and Infinity have no standard JSON representation. Some parsers accept them and others reject them. |
| Binary data | JSON needs Base64, which inflates size by about one third. |
| Integer range | 64-bit integers can lose precision in JavaScript-based clients. |
| Strings | Encoding and length limits differ across systems. |
| Arrays | Bounded versus unbounded, fixed versus variable length. |
| Defaults and optionals | Not every format distinguishes missing from zero. |

A translation pair $T_{A \to B}$ and $T_{B \to A}$ should satisfy a round-trip property on the supported subset $\mathcal{M}_A$. Anything outside it must be rejected or explicitly marked lossy:

$$\forall m \in \mathcal{M}_A:\quad T_{B \to A}\bigl(T_{A \to B}(m)\bigr) = m$$

Carry schema identity and version with every message. Options include a `v` field, a schema identifier in an envelope, or a registry. A CloudEvents-style envelope is a convenient canonical wrapper: `id`, `source`, `type`, `time`, `subject`, `datacontenttype`, and `dataschema` already cover identity, provenance, and typing.

#### Interaction Pattern Mapping

| Interaction | ROS 2 | MQTT | Zenoh | OPC UA | WebSocket with JSON (rosbridge) |
| --- | --- | --- | --- | --- | --- |
| Streaming data | Topic | Topic | Key expression put and subscribe | Monitored item or PubSub | `subscribe` and `publish` ops |
| Request and reply | Service | MQTT 5 Response Topic with Correlation Data | Query and queryable | Method call | `call_service` op with an `id` |
| Long-running goal | Action (three services plus two topics) | Application-defined | Application-defined | Method plus status variables | Limited, version-dependent |
| Last known value | Transient-local durability | Retained message | Storage or history-capable subscriber | Current value read | Not provided |
| Liveness | Liveliness QoS | Keepalive and Last Will | Liveliness tokens | Session and subscription keepalive | Socket state |

Robotics-specific mapping notes:

- **Services** need a correlation table, a deadline, and an error path. Without a timeout, a lost response leaks state forever.
- **Actions** are five interfaces (send_goal, cancel_goal, and get_result services, plus feedback and status topics). A bridge that carries only some of them breaks the action protocol.
- **Parameters** are exposed through services and topics. Bridging them exposes the configuration plane, so restrict or avoid it.
- **`/tf` and `/tf_static`**: `/tf` is high-rate and `/tf_static` relies on late-joiner durability. Bridge them selectively, and handle frame-name collisions with namespaces or prefixes.
- **Images**: bridge compressed or transcoded streams, not raw frames. Bound the rate and quality.
- **`/clock`**: if simulation time crosses a bridge, every consumer must agree on `use_sim_time`.

```mermaid
sequenceDiagram
    participant C as ROS 2 service client
    participant G as Gateway
    participant B as MQTT broker
    participant S as Remote responder
    C->>G: service request with sample identity
    G->>G: store pending entry keyed by correlation id with deadline
    G->>B: PUBLISH rpc request with Response Topic and Correlation Data
    B->>S: deliver request
    S->>B: PUBLISH to Response Topic with same Correlation Data
    B->>G: deliver response
    G->>G: look up correlation id and cancel timer
    G-->>C: service response
    alt no response before deadline
        G-->>C: timeout error response
        G->>G: drop pending entry and count the timeout
    end
```

Because retries can duplicate side effects, design commands as idempotent state-setting operations ("set mode to X") rather than toggles ("switch mode"). For non-idempotent operations, carry an idempotency key and dedup at the receiver.

#### QoS and Reliability Mapping

| Concept | DDS and ROS 2 | MQTT | Zenoh | TCP and WebSocket |
| --- | --- | --- | --- | --- |
| Reliability | `RELIABLE` or `BEST_EFFORT` | QoS 1 at-least-once, QoS 0 at-most-once, QoS 2 exactly-once, each per hop | Reliable or best-effort, with congestion control `block` or `drop` | Reliable ordered stream |
| Durability | `TRANSIENT_LOCAL` keeps recent samples for late joiners | Retained message keeps only the last value; persistent sessions queue QoS 1 and 2 | Storages or history-capable subscribers | None |
| History and depth | `KEEP_LAST(n)` or `KEEP_ALL` | Broker queue limits (configuration) | Per-subscriber buffers | Socket buffers |
| Deadline and lifespan | Deadline period, lifespan expiry | MQTT 5 Message Expiry Interval | Application-defined | None |
| Liveliness | Automatic or manual assertion | Keepalive and Last Will | Liveliness tokens | TCP keepalive, heartbeats |
| Ordering | Per writer and topic | Per topic and per hop | Per publisher stream | Per connection |

Principles:

- **Weakest link.** End-to-end guarantees are bounded by the weakest hop. The effective MQTT QoS is the minimum of the publish QoS and the subscription QoS.
- **Match source QoS.** In ROS 2, a reliable subscription never matches a best-effort publisher, and the failure is silent: no data and no error. Inspect endpoints with `ros2 topic info --verbose` and give the bridge a compatible profile.
- **Retained is not durable history.** MQTT retained messages hold one value per topic, so they cannot replace a depth-N transient-local history.
- **Persistent sessions can deliver stale data.** A client reconnecting with a persistent session may receive queued messages. Perishable data such as commands should use QoS 0, expiry intervals, or sender timestamps.
- **Acknowledge after handoff.** A gateway that acknowledges upstream before durably forwarding downstream loses messages when it crashes in between.

End-to-end delivery probability, bottleneck bandwidth, and latency over $h$ hops are:

$$P_{\text{e2e}} = \prod_{i=1}^{h} (1 - p_i), \qquad B_{\text{e2e}} = \min_i B_i, \qquad L_{\text{e2e}} = \sum_{i=1}^{h}\left(L^{\text{dec}}_i + L^{\text{q}}_i + L^{\text{enc}}_i + L^{\text{net}}_i\right)$$

Three best-effort hops with 1% independent loss each give $P_{\text{e2e}} = 0.99^3 \approx 0.970$, so about 3% of messages are lost end to end.

#### Time, Clocks, and Ordering

- **Preserve the source timestamp.** Never overwrite it with the gateway's receive time. Add the receive time as separate metadata if needed.
- **Define the time base explicitly**: wall-clock, monotonic, or simulation time. A gateway between a simulator and a real robot must not mix them.
- **Synchronize clocks** (NTP, chrony, or PTP) wherever absolute timestamps drive decisions such as freshness checks.
- **Use sequence numbers** per origin to detect gaps, duplicates, and reordering. Do not infer them from timestamps.

For a client request sent at $t_0$, received by the server at $t_1$, answered at $t_2$, and received back at $t_3$, the standard offset and round-trip delay estimates are:

$$\theta = \frac{(t_1 - t_0) + (t_2 - t_3)}{2}, \qquad \delta = (t_3 - t_0) - (t_2 - t_1)$$

One-way latency is then estimated as $\hat{L} = t_{\text{rx}} - t_{\text{src}} - \theta$. The error is bounded by about $\delta / 2$, so small latencies cannot be measured reliably across loosely synchronized clocks.

#### Flow Control, Buffering, and Rate Adaptation

| Strategy | Behavior | Use when |
| --- | --- | --- |
| Latest value (drop oldest) | Depth 1, stale samples are overwritten | State streams such as pose or odometry |
| Drop newest | Reject when full | Rare; preserving the oldest data matters |
| Block (backpressure) | Slow the producer | Lossless offline pipelines, never in real-time paths |
| Decimate | Forward every $k$-th message | Deterministic rate reduction |
| Token-bucket throttle | Bursts up to a limit at a sustained rate | Bandwidth caps |
| Priority lanes | Separate queues for control, telemetry, and video | Mixed traffic on one constrained link |
| Adaptive | Adjust rate from measured RTT, loss, or queue depth | Cellular and Wi-Fi links with variable capacity |

A token bucket with capacity $B$ and refill rate $r$ holds $b(t) = \min\bigl(B,\; b(t_0) + r\,(t - t_0)\bigr)$ tokens. A message costing $c$ tokens passes only if $b \ge c$.

For queue sizing, model the gateway as a single server with arrival rate $\lambda$, service rate $\mu$, and a bounded queue of $K$ messages. With $\rho = \lambda / \mu \ne 1$, the drop probability is:

$$P_{\text{drop}} = \frac{(1 - \rho)\,\rho^{K}}{1 - \rho^{K+1}}$$

For $\rho = 1$ it is $1/(K+1)$. With $\lambda = 100$ msg/s, $\mu = 120$ msg/s, and $K = 10$, $\rho \approx 0.833$ and $P_{\text{drop}} \approx 3.1\%$. This assumes Poisson arrivals and exponential service. Periodic sensor streams have lower variance, so measured drops are typically lower `[Inference]`. If $\lambda > \mu$ persistently, no finite queue helps, so reduce the rate upstream.

Large payloads need dedicated handling: transcode to a compressed representation (JPEG, H.264) with bounded quality and rate, send regions of interest, or use the Claim Check pattern, where the blob goes to object storage and only a reference crosses the bridge.

#### Delivery Semantics and Failure Handling

- **Delivery guarantees.** At-most-once means drops are possible. At-least-once means duplicates are possible. Exactly-once effects come only from at-least-once delivery plus idempotent processing or deduplication, because a restart can replay messages.
- **Deduplication.** Keep a window of recent `(origin, seq)` pairs sized to roughly the message rate times the maximum retry horizon.
- **Store-and-forward.** Use a bounded, optionally disk-backed queue with a time-to-live, and define an overflow policy. Never deliver expired perishable data.
- **Reconnect with jittered exponential backoff.** With the $k$-th attempt, cap $T_{\max}$, and base $T_0$, the "full jitter" delay is:

$$T_k = \text{Uniform}\bigl(0,\; \min(T_{\max},\; T_0\, 2^{k})\bigr)$$

Jitter prevents a whole fleet from reconnecting in lockstep after an outage.

- **Re-establish state on every reconnect**: resubscribe, re-advertise, and refresh retained state.
- **Dead letters.** Route messages that fail validation or translation to a quarantine with a reason code instead of dropping them silently.

```mermaid
stateDiagram-v2
    [*] --> Disconnected
    Disconnected --> Connecting : start or retry timer
    Connecting --> Connected : handshake ok
    Connecting --> Backoff : failure
    Connected --> Degraded : queue high watermark or link flapping
    Degraded --> Connected : recovered
    Connected --> Backoff : link lost
    Degraded --> Backoff : link lost
    Backoff --> Connecting : delay elapsed with full jitter
    Connected --> Draining : shutdown requested
    Draining --> [*] : queues flushed
```

#### Loop Prevention and Duplicate Paths

Bidirectional bridges can re-ingest their own output and amplify it without bound.

- **Partition by direction**: separate topics for upstream and downstream, so a route never reads what it writes.
- **Tag and count**: an `origin` identifier plus a `hops` counter in the envelope. Drop a message whose origin is this gateway or whose hop count exceeds a limit.
- **Prefix rule**: do not re-bridge messages whose names carry the bridge's own prefix.
- **Protocol features**: MQTT 5's No Local subscription option prevents a client from receiving its own publications. Mosquitto's bridge also has loop-avoidance behavior between brokers, so check the documentation for your version.
- **Duplicate paths**: two gateways bridging the same topic create duplicates downstream. Use exactly one active bridge per route, or deduplicate by `(origin, seq)`.
- **Retained and latched values** can bounce between sides at every reconnect. Bridge them one way, or compare content before republishing.

#### Security and Trust Boundaries

A gateway is a policy enforcement point. Identities, permissions, and encryption on one side do not carry across to the other. ROS 2 security (SROS2, based on DDS Security) protects DDS traffic only, so a gateway must re-establish authentication and authorization on the foreign side.

| Threat | Control at the gateway |
| --- | --- |
| Unauthorized publisher injects commands | Mutual TLS or tokens, per-identity topic ACLs, deny by default |
| Replay of captured commands | Nonce or monotonic sequence, freshness window, message expiry |
| Malformed or hostile payload | Schema validation, size limits, finite-number checks, range clamps |
| Resource exhaustion by flooding or fan-out | Per-route rate limits, bounded queues, connection limits, bulkheads |
| Information leakage through over-bridging | Explicit allowlists per direction, field projection or redaction, tenant namespaces |
| Identity mismatch across domains | Map identities explicitly (for example DDS permissions to MQTT ACLs) |
| Credential compromise | Short-lived certificates, rotation, hardware-backed keys, revocation |
| Misconfiguration and supply chain | Pinned versions, signed artifacts, configuration validated in CI |

Typical defaults leave several bridges unauthenticated, for example WebSocket bridges used for visualization `[Inference]`. Treat them as development tools and add authentication and network restrictions before any production exposure.

#### Safety and Control-Loop Placement

A gateway adds delay and jitter that a feedback loop may not tolerate. For a loop with phase margin $\phi_m$ (in radians) at gain-crossover frequency $\omega_c$, the delay margin is:

$$\tau_{\max} = \frac{\phi_m}{\omega_c}$$

With $\phi_m = 45^\circ = \pi/4$ and a crossover at 10 Hz ($\omega_c = 20\pi$ rad/s), $\tau_{\max} = 12.5$ ms. A gateway over a WAN with 30 ms of jitter would destabilize that loop.

- **Keep closed loops local.** Bridge supervisory commands, setpoints, and telemetry only.
- **Treat remote commands as perishable.** Enforce a freshness window and a watchdog that falls back to a safe state, usually zero velocity.
- **Clamp and validate** command magnitudes at the gateway and again at the consumer.
- **Arbitrate** between local and remote sources with a multiplexer that has priorities and timeouts (for example `twist_mux` in ROS).
- **Keep the emergency stop independent** of the gateway path.

#### Observability and Operations

- **Metrics per route**: messages in and out, drops by reason, translation errors, queue depth, reconnects, link state, and end-to-end latency histograms (source stamp to egress).
- **Logs**: structured, sampled at high rates, with route and schema identifiers.
- **Tracing**: carry a correlation identifier across hops so one message or request can be followed end to end.
- **Health endpoints** for readiness and liveness, plus alerts on sustained drop rate or queue growth.
- **Configuration**: versioned, validated at load, hot-reloadable where safe, and rolled out gradually.
- **Runbooks** for link loss, broker failure, schema mismatch, and flood conditions.

### Catalog of Widely Used Bridges

| Tool | Connects | Style | Notes |
| --- | --- | --- | --- |
| `ros1_bridge` | ROS 1 (Noetic) and ROS 2 | Translating bridge (dynamic, static, parameter variants) | Needs both stacks in one environment. Custom messages must be built into the bridge workspace, with optional YAML mapping rules. Services are bridged, and action support is limited and version-dependent `[Unverified]`. ROS 1 Noetic reached end of life in May 2025, so use it for migration, not as a long-term architecture. |
| `ros_gz_bridge` | ROS 2 and Gazebo Transport | Type-pair translation | Direction markers in arguments or YAML configuration. Keep `/clock` consistent with `use_sim_time`. |
| `rosbridge_suite` | ROS and WebSocket clients | JSON protocol | Browser-friendly. JSON overhead, throttle and compression options, and no authentication in typical default setups `[Inference]`. |
| `foxglove_bridge` | ROS and Foxglove WebSocket | Visualization and debugging | Forwards messages in serialized form with schema information. |
| eProsima DDS Router | DDS to DDS across networks and domains | Router with allow and block lists | YAML-configured participants. The schema is version-dependent `[Unverified]`. |
| `zenoh-bridge-ros2dds` | ROS 2 (DDS) and Zenoh | Router-style bridge | Topics, services, and actions in recent versions, with allow/deny lists, namespaces, and frequency limits. Option names vary by version `[Unverified]`. |
| `rmw_zenoh` | ROS 2 over Zenoh | Transport substitution, not a bridge | Replaces the DDS wire. It typically needs a Zenoh router for discovery and is not wire-compatible with DDS-based RMWs. Its tier and defaults depend on the distribution `[Unverified]`. |
| micro-ROS agent, Micro XRCE-DDS Agent | Microcontroller clients and DDS | Proxy or agent | Serial, UDP, and TCP transports. The agent owns the DDS entities. |
| MQTT gateways (`mqtt_client`, custom nodes, Mosquitto bridging, Zenoh MQTT plugin) | ROS 2 or Zenoh and MQTT brokers | Gateway and broker federation | JSON, CBOR, or Protobuf payloads. QoS applies per hop. |
| OPC UA gateways | OPC UA and ROS 2, DDS, or MQTT | Information-model mapping | The OMG DDS-OPC UA Gateway specification defines a standard mapping. OPC UA PubSub can run over UDP or MQTT. |
| Framework integrations | Orocos, OpenRTM, YARP, LCM and ROS | Plugins or custom gateways | Existing integrations mostly target ROS 1, and ROS 2 often needs custom work `[Unverified]`. |
| Cloud platforms (Kafka Connect, NATS leaf nodes, vendor IoT hubs) | Edge brokers and cloud services | Ingestion and federation | Add durability and fan-out, and one more QoS hop. |

Dynamic bridging (discover matching endpoints and bridge on demand) is convenient for bring-up but risky in production: it can expose unintended topics and grow resource use without bound. Production deployments should use static allowlists.

### Worked Examples

#### Canonical Envelope and Adapter Interfaces

**Example**

```python
from dataclasses import dataclass, replace
from typing import Any, Callable, Mapping, Protocol

MAX_HOPS = 4


@dataclass(frozen=True)
class Envelope:
    topic: str                      # canonical, namespaced name, e.g. "fleet/robot1/odom"
    schema: str                     # canonical schema id, e.g. "robot.odom.v1"
    payload: Mapping[str, Any]      # canonical, JSON-compatible content
    source_stamp_ns: int            # original timestamp; never overwritten by a gateway
    origin: str                     # id of the gateway that first ingested the message
    seq: int = 0                    # per-origin sequence number for dedup and gap detection
    hops: int = 0                   # incremented at every gateway

    def forwarded(self) -> "Envelope":
        return replace(self, hops=self.hops + 1)


class IngressAdapter(Protocol):
    def start(self, on_message: Callable[[Envelope], None]) -> None: ...
    def stop(self) -> None: ...


class EgressAdapter(Protocol):
    def send(self, env: Envelope) -> None: ...


def should_forward(env: Envelope, self_id: str) -> bool:
    """Loop guard: drop our own echoes and messages that crossed too many gateways."""
    return env.origin != self_id and env.hops < MAX_HOPS
```

#### ROS 2 and MQTT Gateway Node

**Example**

```python
#!/usr/bin/env python3
"""ROS 2 <-> MQTT gateway: odometry telemetry up, perishable velocity commands down."""
import json
import math
import threading
import time

import paho.mqtt.client as mqtt          # paho-mqtt 2.x API
import rclpy
from geometry_msgs.msg import Twist
from nav_msgs.msg import Odometry
from rclpy.node import Node
from rclpy.qos import HistoryPolicy, QoSProfile, ReliabilityPolicy

MAX_LIN, MAX_ANG = 1.0, 2.0     # safety clamps for remote commands
MAX_AGE_S = 0.5                 # freshness window for commands
MIN_PERIOD_S = 0.2              # telemetry throttle: 5 Hz


def clamp(x, lo, hi):
    return max(lo, min(hi, x))


class RosMqttGateway(Node):
    def __init__(self):
        super().__init__("ros_mqtt_gateway")
        self.declare_parameter("robot_id", "robot1")
        self.declare_parameter("broker_host", "localhost")
        self.declare_parameter("broker_port", 1883)
        rid = self.get_parameter("robot_id").value
        self.up_topic = f"fleet/{rid}/odom"
        self.down_topic = f"fleet/{rid}/cmd_vel"

        # Match the source QoS: a reliable subscriber never matches a best-effort publisher.
        sensor_qos = QoSProfile(history=HistoryPolicy.KEEP_LAST, depth=1,
                                reliability=ReliabilityPolicy.BEST_EFFORT)
        cmd_qos = QoSProfile(history=HistoryPolicy.KEEP_LAST, depth=1,
                             reliability=ReliabilityPolicy.RELIABLE)
        self.create_subscription(Odometry, "/odom", self.on_odom, sensor_qos)
        # Published to a dedicated topic and arbitrated downstream (for example by twist_mux).
        self.cmd_pub = self.create_publisher(Twist, "/cmd_vel_remote", cmd_qos)
        self.create_timer(0.1, self.on_watchdog)

        self.lock = threading.Lock()
        self.last_cmd = (0.0, 0.0)
        self.last_cmd_rx = 0.0           # time.monotonic() of the last valid command
        self.last_up = 0.0

        self.mqtt = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=f"{rid}-gw")
        self.mqtt.on_connect = self.on_connect
        self.mqtt.on_message = self.on_mqtt_message
        self.mqtt.reconnect_delay_set(min_delay=1, max_delay=30)
        self.mqtt.connect_async(self.get_parameter("broker_host").value,
                                self.get_parameter("broker_port").value, keepalive=30)
        self.mqtt.loop_start()           # network thread, separate from the rclpy executor

    def on_connect(self, client, userdata, connect_flags, reason_code, properties):
        if not reason_code.is_failure:
            client.subscribe(self.down_topic, qos=0)   # resubscribe on every (re)connect

    def on_odom(self, msg):
        now = time.monotonic()
        if now - self.last_up < MIN_PERIOD_S:
            return                       # throttle by dropping, never by queueing
        self.last_up = now
        p = msg.pose.pose.position
        q = msg.pose.pose.orientation
        v = msg.twist.twist
        payload = {
            "v": 1,                      # schema version
            "origin": self.get_name(),
            "stamp_ns": msg.header.stamp.sec * 1_000_000_000 + msg.header.stamp.nanosec,
            "frame_id": msg.header.frame_id,
            "position": [p.x, p.y, p.z],
            "orientation": [q.x, q.y, q.z, q.w],
            "linear": v.linear.x,        # covariances intentionally not forwarded
            "angular": v.angular.z,
        }
        try:
            body = json.dumps(payload, separators=(",", ":"), allow_nan=False)
        except ValueError:
            self.get_logger().warn("dropping odometry with non-finite values")
            return
        self.mqtt.publish(self.up_topic, body, qos=0)

    def on_mqtt_message(self, client, userdata, msg):
        try:
            d = json.loads(msg.payload)
            if d.get("v") != 1 or d.get("origin") == self.get_name():
                return                   # unknown schema version or our own echo
            if abs(time.time() - float(d["sent_at"])) > MAX_AGE_S:
                return                   # stale or from the future (needs synchronized clocks)
            lin, ang = float(d["linear"]), float(d["angular"])
            if not (math.isfinite(lin) and math.isfinite(ang)):
                return                   # NaN would slip through naive clamping
        except (ValueError, KeyError, TypeError, AttributeError):
            return                       # malformed: drop (and count it in real deployments)
        with self.lock:
            self.last_cmd = (clamp(lin, -MAX_LIN, MAX_LIN), clamp(ang, -MAX_ANG, MAX_ANG))
            self.last_cmd_rx = time.monotonic()

    def on_watchdog(self):
        with self.lock:
            fresh = (time.monotonic() - self.last_cmd_rx) < MAX_AGE_S
            lin, ang = self.last_cmd if fresh else (0.0, 0.0)
        twist = Twist()
        twist.linear.x, twist.angular.z = lin, ang
        self.cmd_pub.publish(twist)      # zero velocity whenever commands go stale


def main():
    rclpy.init()
    node = RosMqttGateway()
    try:
        rclpy.spin(node)
    finally:
        node.mqtt.loop_stop()
        node.mqtt.disconnect()
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

```bash
ros2 run my_gateway ros_mqtt_gateway --ros-args -p robot_id:=robot1 -p broker_host:=localhost
mosquitto_sub -v -t 'fleet/robot1/odom'
mosquitto_pub -t fleet/robot1/cmd_vel -m "{\"v\":1,\"origin\":\"cloud\",\"sent_at\":$(date +%s.%N),\"linear\":0.2,\"angular\":0.0}"
ros2 topic echo /cmd_vel_remote
```

**Output**

Representative only, and values vary:

```text
fleet/robot1/odom {"v":1,"origin":"ros_mqtt_gateway","stamp_ns":1767225600123456789,"frame_id":"odom","position":[1.02,0.31,0.0],"orientation":[0.0,0.0,0.07,0.99],"linear":0.2,"angular":0.0}

linear:
  x: 0.2
  y: 0.0
  z: 0.0
angular:
  x: 0.0
  y: 0.0
  z: 0.0
---
```

Within about half a second after the last valid command, the echoed `/cmd_vel_remote` returns to zeros.

The design choices in this node correspond to the sections above:

- QoS profiles matched to the source endpoints.
- Throttling by dropping rather than queueing.
- Selective projection that omits the covariances.
- Finite-number validation before clamping.
- A schema version and origin tag in every payload.
- Perishable commands (QoS 0, freshness window, watchdog).
- A dedicated output topic for downstream arbitration.

#### Declarative Route Table

A vendor-neutral sketch of how routes can be declared so that mappings are data, not code:

```yaml
gateway:
  id: robot1-gw
  routes:
    - name: odom-up
      from: {protocol: ros2, topic: /odom, type: nav_msgs/msg/Odometry,
             qos: {reliability: best_effort, depth: 1}}
      to:   {protocol: mqtt, topic: fleet/robot1/odom, qos: 0}
      transform: odom_projection_v1         # keep pose and twist, drop covariances
      limits: {max_rate_hz: 5}
    - name: cmd-down
      from: {protocol: mqtt, topic: fleet/robot1/cmd_vel, qos: 0}   # perishable
      to:   {protocol: ros2, topic: /cmd_vel_remote, type: geometry_msgs/msg/Twist,
             qos: {reliability: reliable, depth: 1}}
      validate: {schema: cmd_vel.schema.json, max_age_ms: 500}
      limits: {linear_x: [-1.0, 1.0], angular_z: [-2.0, 2.0]}
      failsafe: {on_stale: zero_twist, timeout_ms: 500}
```

#### Configuration Recipes

Broker-to-broker bridging with Mosquitto (edge broker to cloud broker):

```text
# /etc/mosquitto/conf.d/cloud-bridge.conf
connection robot1-to-cloud
address broker.example.com:8883
bridge_protocol_version mqttv311
remote_clientid robot1-edge
cleansession false
keepalive_interval 30
restart_timeout 2 30
notifications true

bridge_cafile /etc/mosquitto/certs/ca.crt
bridge_certfile /etc/mosquitto/certs/robot1.crt
bridge_keyfile /etc/mosquitto/certs/robot1.key

# pattern         direction  QoS  local-prefix  remote-prefix
topic telemetry/# out        1    ""            fleet/robot1/
topic commands/#  in         0    ""            fleet/robot1/
```

Option names and semantics can change between Mosquitto versions. Check the documentation for the broker you run.

ROS 1 to ROS 2 (migration scenario):

```bash
# Terminal 1: ROS 1 master
source /opt/ros/noetic/setup.bash
roscore

# Terminal 2: the bridge environment sources ROS 1 first, then ROS 2
source /opt/ros/noetic/setup.bash
source /opt/ros/humble/setup.bash          # substitute your ROS 2 distribution
ros2 run ros1_bridge dynamic_bridge --bridge-all-topics   # bring-up only; use static allowlists in production
```

ROS 2 to Gazebo simulator (`@` is bidirectional, `[` is Gazebo to ROS, `]` is ROS to Gazebo):

```bash
ros2 run ros_gz_bridge parameter_bridge \
  /clock@rosgraph_msgs/msg/Clock[gz.msgs.Clock \
  /cmd_vel@geometry_msgs/msg/Twist]gz.msgs.Twist \
  /scan@sensor_msgs/msg/LaserScan[gz.msgs.LaserScan
```

DDS to Zenoh, forwarding only an explicit set of endpoints (`[Unverified]` option names vary by plugin version):

```json5
// robot1-bridge.json5
{
  mode: "client",
  connect: { endpoints: ["tcp/router.example.com:7447"] },
  plugins: {
    ros2dds: {
      namespace: "/robot1",
      allow: {
        publishers: ["/odom", "/scan", "/tf_static"],
        subscribers: ["/cmd_vel_remote"],
      },
      pub_max_frequencies: ["/scan=5"],
    },
  },
}
```

```bash
zenoh-bridge-ros2dds -c robot1-bridge.json5
```

Browser clients through the rosbridge protocol, showing protocol-level throttling:

```json
{"op": "subscribe", "topic": "/odom", "type": "nav_msgs/msg/Odometry", "throttle_rate": 200, "queue_length": 1}
{"op": "publish", "topic": "/cmd_vel_remote", "msg": {"linear": {"x": 0.2, "y": 0.0, "z": 0.0}, "angular": {"x": 0.0, "y": 0.0, "z": 0.1}}}
{"op": "call_service", "service": "/reset", "args": {}, "id": "call-1"}
```

Microcontroller clients through an agent:

```bash
ros2 run micro_ros_agent micro_ros_agent serial --dev /dev/ttyACM0 -b 115200
ros2 run micro_ros_agent micro_ros_agent udp4 --port 8888
```

### Engineering Practices

- **Contract tests.** Keep golden fixtures (recorded messages and their expected translations) for every route, in both directions.
- **Round-trip property tests.** Verify that supported messages survive translation and back, and that hostile inputs are rejected.

```python
from hypothesis import given, strategies as st
import pytest

LIN = st.floats(min_value=-1.0, max_value=1.0, allow_nan=False, allow_infinity=False)
ANG = st.floats(min_value=-2.0, max_value=2.0, allow_nan=False, allow_infinity=False)


@given(lin=LIN, ang=ANG)
def test_cmd_vel_roundtrip(lin, ang):
    wire = encode_cmd(lin, ang)             # canonical -> JSON text
    assert decode_cmd(wire) == (lin, ang)   # exact: Python's float repr round-trips


@pytest.mark.parametrize("bad", ["NaN", "Infinity", "-Infinity", "1e999"])
def test_decode_rejects_non_finite(bad):
    wire = '{"v":1,"origin":"x","sent_at":0,"linear":%s,"angular":0}' % bad
    assert decode_cmd(wire) is None
```

- **Fault injection.** Test under added latency, jitter, loss, and partitions, and verify that watchdogs, backoff, and drop policies behave as designed.

```bash
sudo tc qdisc add dev eth0 root netem delay 80ms 20ms loss 2%   # inject delay, jitter, and loss
sudo tc qdisc del dev eth0 root                                  # restore the interface
```

- **Capacity and soak tests.** Measure sustained throughput, tail latency, memory growth, and reconnect behavior over hours, with the real message mix including bursts.
- **Compatibility matrix in CI.** Pin ROS distributions, RMW implementations, broker versions, and client libraries, and test the combinations you ship.
- **Record and replay.** Replay captured traffic through the gateway to reproduce field issues and to regression-test mapping changes.
- **Configuration management.** Version mapping files with the code, validate them at load time, and roll out in stages with a quick rollback.
- **Deployment.**
  - Run gateways as sidecar processes or containers with resource limits and restart policies.
  - DDS multicast discovery inside containers usually needs host networking or a discovery server.
  - Constrain discovery with `ROS_DOMAIN_ID`, `ROS_AUTOMATIC_DISCOVERY_RANGE`, `ROS_STATIC_PEERS`, or `ROS_DISCOVERY_SERVER` (Fast DDS). Whole-domain discovery across a WAN scales poorly because endpoint matching grows roughly quadratically with participants.
  - With MQTT 5, shared subscriptions (`$share/<group>/<filter>`) can spread load across gateway instances.
- **Service levels.** Define explicit objectives, for example the percentage of telemetry delivered within a latency bound, and alert on violations.

### Common Pitfalls

- Bridging everything with a wildcard or dynamic bridge, which exposes unintended topics and exhausts resources.
- A silent QoS mismatch: no data and no error. Check endpoint QoS first.
- Rewriting timestamps at the gateway, which destroys latency measurement and ordering.
- Unbounded queues that convert a rate mismatch into growing latency and eventual memory exhaustion.
- Delivering stale queued commands after a reconnect.
- Forwarding NaN or Infinity through JSON, or letting NaN pass a clamp.
- Bidirectional routes without a loop guard, and two active gateways on one route.
- Bridging retained or latched state in both directions.
- Acknowledging upstream before the downstream handoff completes.
- Carrying only part of an action, or exposing parameter services unintentionally.
- Bridging a closed control loop across a non-deterministic link.
- Assuming DDS Security or MQTT ACLs protect traffic after it crosses the gateway.
- Missing build-time message packages, or version skew between the two sides' definitions.

### Selection Guide

```mermaid
flowchart TD
    A{"Same middleware family and data model on both sides?"}
    A -- yes --> B{"Only crossing a network, NAT, or domain boundary?"}
    B -- yes --> R["Router or bridge: DDS router, Zenoh bridge, or broker federation"]
    B -- no --> T["Consider a transport or RMW substitution to remove the bridge"]
    A -- no --> C{"Constrained device such as a microcontroller?"}
    C -- yes --> P["Agent or proxy: micro-ROS agent"]
    C -- no --> D{"Browser, cloud, or PLC peer?"}
    D -- yes --> G["Gateway with canonical envelope, schema validation, and allowlists"]
    D -- no --> E["Library adapter or transport plugin in the application"]
    G --> S{"Is the path inside a deadline-critical control loop?"}
    P --> S
    R --> S
    S -- yes --> K["Keep the loop local; bridge only supervisory and telemetry flows"]
    S -- no --> O["Deploy with observability, QoS mapping, and security review"]
```

**Conclusion**

Gateways and bridges turn a collection of incompatible middlewares into one system. Their value lies in confining differences in names, schemas, interaction patterns, QoS, time, and security to one explicit, testable place. They cannot remove those differences. A bridge preserves, degrades, or emulates guarantees, and the weakest hop sets the end-to-end result. Sound designs share a few traits: allowlisted routes, a canonical or passthrough representation chosen deliberately, bounded queues with defined drop policies, loop and duplicate protection, validated and rate-limited inputs, and a clear separation of deadline-critical control from bridged supervisory traffic. Treat every gateway as a trust, QoS, and failure-domain boundary, and verify it with round-trip tests, replay, and fault injection.

**Next Steps**

- Implement the Envelope-based design with two adapters, add a token-bucket limiter, a dedup window, and per-route metrics.
- Run the ROS 2 and MQTT gateway under `tc netem` impairment and measure drop rate, latency, and watchdog behavior.
- Compare opaque pass-through with JSON transcoding for one stream (CPU, bandwidth, latency).
- Write a threat model for one bridge: entry points, trust boundaries, abuse cases, and the control for each.

**Related Topics**

- DDS Security and SROS2; mutual TLS and certificate lifecycle
- MQTT 5 features and Sparkplug B for industrial telemetry
- OPC UA information models and PubSub; the DDS-OPC UA Gateway specification
- Zenoh routing, storages, and `rmw_zenoh`
- Schema registries, AsyncAPI, CloudEvents, and schema evolution
- Kafka, NATS, and cloud IoT ingestion patterns
- Time synchronization with PTP and chrony
- Observability with OpenTelemetry for message pipelines
- Fleet management and edge computing architectures
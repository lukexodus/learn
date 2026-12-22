## Zenoh and Data-Centric Messaging


### Overview

**Eclipse Zenoh** (pronounced /zeno/) is an open-source protocol and middleware that unifies **data in motion** (publish/subscribe), **data at rest** (storage and query), and **computation** (on-demand queries answered by software components). It targets the "cloud-to-microcontroller continuum", so one communication model spans a cloud data center, an edge gateway, a robot, and a microcontroller.

**Data-centric messaging** is a design philosophy in which the *data* (its name, type, freshness, and quality requirements) is the first-class citizen, instead of the *endpoints* (IP addresses, queue names, device IDs). Producers write named data, consumers declare interest in names or patterns, and the middleware matches the two without either side knowing about the other.

#### Problem Statement

| Problem in CPS and Industry 4.0 | Zenoh response |
| --- | --- |
| Broker-centric systems (single point of failure, extra hop, WAN-unfriendly) | Brokerless peer-to-peer, brokered (router), and routed topologies in one protocol |
| Separate technologies for streaming, state, and request/response | One model: publish/subscribe, storages, and queries over the same key space |
| Constrained devices cannot run heavyweight stacks | `zenoh-pico`, a pure-C implementation for microcontrollers |
| Flat multicast discovery that does not scale or cross subnets | Router-assisted discovery, gossip scouting, and routed forwarding |
| Device-specific topic layouts and payload formats | Hierarchical key expressions with wildcards, with payloads treated as opaque bytes plus an encoding hint |
| Late joiners miss state | Storages, queryables, and advanced (history and recovery) pub/sub components |
| Edge-to-cloud links are lossy and intermittent | Router mesh with hop-by-hop transports (TCP, TLS, QUIC, UDP, serial, and others) |

#### Project Facts

Package registries listed Zenoh 1.9.0 as a stable release in April 2026, and a snap listing showed 1.9.0 as `latest/stable` in July 2026. Newer releases may exist, so check the project page for the current version [Unverified for any release after mid-2026].

| Aspect | Detail |
| --- | --- |
| Governance and licensing | Eclipse Foundation project; core components are dual-licensed EPL-2.0 or Apache-2.0 (verify per component) |
| Reference implementation | Rust (`zenoh` crate) |
| Language bindings | `zenoh-c`, `zenoh-cpp`, `zenoh-python`, `zenoh-java`, `zenoh-kotlin`, `zenoh-ts` (TypeScript, a WebSocket client for the router plugin), plus the pure-C `zenoh-pico` |
| Router daemon | `zenohd`, a Zenoh runtime with a plugin manager |
| Built-in or common plugins | `rest` (HTTP/REST), `storage_manager` (key-value storage with backends), bridges for MQTT, DDS, and ROS 2 DDS, and `remote_api` (used by the TypeScript binding) |
| API stability | The 1.0 release stabilized the public API; pre-1.0 and 1.x are not guaranteed to interoperate [Unverified: verify wire and API compatibility before mixing versions] |

**Key Points**

- Zenoh is **not** a message queue or a conventional broker. Routers forward and optionally store data, but peers and clients can also communicate directly.
- Names (key expressions) are the addressing mechanism, and payloads are opaque bytes with an encoding hint.
- There are four core entities: **publisher/subscriber**, **queryable/get**, **storage**, and **liveliness token**.
- The same router and session model serves a data center and an `zenoh-pico` microcontroller.

---

### Data-Centric vs Message-Centric Messaging

#### Definitions

- **Message-centric**: Communication is addressed to a destination such as a queue, a connection, or a device. Messages are the units, and the broker manages delivery to named endpoints. Examples are AMQP queues and point-to-point sockets.
- **Topic-centric**: Producers publish to a named topic and consumers subscribe to topics. The topic name is the only shared contract. MQTT is the canonical example.
- **Data-centric**: The middleware models a shared **global data space**. Data items are identified by name (and sometimes by type and instance key). The middleware can apply quality-of-service and history policies and can answer queries about current data. DDS (Data Distribution Service, an OMG standard with a typed topic and QoS model) and Zenoh both fit here, with different mechanics.

| Dimension | Message-centric | Topic-centric (for example MQTT) | Data-centric (Zenoh) |
| --- | --- | --- | --- |
| Identity of the unit | Message to a destination | Message on a topic | Value or sample at a key |
| Addressing | Queue or endpoint | Topic string | Key expression with hierarchical wildcards |
| State | Messages are consumed and removed | Optionally one retained message per topic | Storages hold latest state; queries retrieve it |
| Request/response | Reply queues or conventions | Added by convention (MQTT 5 response topic) | Native: `get` and `queryable` |
| Decoupling | Space, sometimes time | Space, optionally time via broker | Space, time (storages), and computation (queryables) |
| Typing | Application-defined | Application-defined | Application-defined; opaque bytes plus encoding |
| Topology | Typically broker-centric | Broker-centric | Brokerless, brokered, or routed |

#### Formal Model of Matching

Let $\mathcal{K}$ be the set of concrete (wildcard-free) keys. For a key expression $k$, its language is

$$\mathcal{L}(k) = \{\, c \in \mathcal{K} \mid c \text{ matches } k \,\}$$

A sample published on concrete key $c$ is delivered to a subscriber declared on $k_s$ if and only if $c \in \mathcal{L}(k_s)$. Two key expressions **intersect** and one **includes** the other as follows:

$$k_1 \cap k_2 \neq \emptyset \iff \mathcal{L}(k_1) \cap \mathcal{L}(k_2) \neq \emptyset \qquad k_1 \supseteq k_2 \iff \mathcal{L}(k_2) \subseteq \mathcal{L}(k_1)$$

A query on key expression $k$ is routed to every queryable whose declared key expression $k_q$ intersects $k$. The routing layer evaluates these relations, which is why subscribers and queryables can be added or removed at runtime without any registration with publishers.

#### Operation Graph

```mermaid
flowchart LR
    P1["Publisher: put on concrete key"] --> KS{"Key space matching: key in L of k_s"}
    D1["Delete on concrete key"] --> KS
    KS --> S1["Subscriber: callback or channel"]
    KS --> ST["Storage: keep latest value per key"]
    Q1["Get: selector with key expression"] --> QM{"Intersect with queryable key"}
    QM --> QA["Queryable: compute or lookup reply"]
    QM --> ST
    QA --> R["Replies streamed back to getter"]
    ST --> R
```

---

### Core Abstractions

| Entity | Role | Notes |
| --- | --- | --- |
| **Session** | Entry point; owns transports and declarations | Created with `open(config)`; has a unique Zenoh ID (ZID) and a mode (`router`, `peer`, or `client`) |
| **Key expression** | Hierarchical, `/`-separated name or pattern | Supports wildcard semantics (next section) |
| **Sample** | Unit of data delivered to subscribers | Key expression, payload (`ZBytes`), encoding, kind (`PUT` or `DELETE`), optional timestamp, QoS metadata, optional attachment |
| **Publisher** | Declared handle for repeated puts on one key with fixed QoS | `session.put` offers a one-off alternative |
| **Subscriber** | Receives samples matching a key expression | Callback, FIFO channel, or ring channel (ring drops the oldest data when full) |
| **Queryable** | Answers queries on a key expression | Can be marked `complete` when it can answer for its whole key space |
| **Get / Querier** | Issues a query (a selector with optional parameters and payload) | Receives zero or more replies; each reply is a sample or an error |
| **Storage** | Router-side plugin that stores samples and answers queries | Backends: in-memory, RocksDB, InfluxDB, S3, filesystem (backend availability varies) |
| **Liveliness token** | Presence signal bound to a session's lifetime | Subscribers get `PUT` when it appears and `DELETE` when it disappears or the session dies |
| **Admin space** | Introspection key space (keys starting with `@`) | Query routers and sessions via `get` |

#### Payloads and Encoding

Zenoh does not impose an IDL (interface definition language). A payload is a byte sequence (`ZBytes`) with an `Encoding` label such as `application/json`, `application/cbor`, `application/protobuf`, `text/plain`, or `application/octet-stream`. Schemas are an application concern, and common CPS choices are Protobuf, CBOR, or JSON. The `zenoh-ext` crate adds a serialization helper for common primitive and collection types [Unverified: supported types and API details vary by version].

---

### Key Expressions

A key expression is a UTF-8 string of **chunks** separated by `/`. The rules below reflect the documented grammar [Unverified: edge cases may vary slightly by version].

| Element | Meaning | Example |
| --- | --- | --- |
| Chunk | Non-empty segment between slashes | `conveyor07` |
| `*` | Matches exactly one whole chunk | `acme/*/line1` |
| `**` | Matches any number of chunks (including zero) | `acme/muc/**` |
| `$*` | Matches any substring inside a chunk | `line$*/temp` matches `line1/temp` and `line22/temp` |
| Forbidden | Leading or trailing `/`, empty chunks (`//`), the characters `?` and `#` | `?` introduces selector parameters, and `#` is reserved |

Wildcards must occupy whole chunks (`*`, `**`) or appear as `$*` inside a chunk. Zenoh normalizes expressions to a **canonical form** (for example, `**/**` collapses to `**`), and a comparison of two key expressions should use the library's canonize function instead of string equality.

| $k_1$ | $k_2$ | Intersect? | $k_1 \supseteq k_2$? |
| --- | --- | --- | --- |
| `factory/**` | `factory/line1/temp` | Yes | Yes |
| `factory/*/temp` | `factory/line1/**` | Yes | No |
| `factory/*/temp` | `factory/line1/pressure` | No | No |
| `factory/line$*/temp` | `factory/line2/temp` | Yes | Yes |
| `factory/line1/temp` | `factory/line2/temp` | No | No |

#### Key Schema Design for Industry 4.0

A well-designed namespace is the data model of the system. A hierarchy that mirrors the equipment hierarchy (the ISA-95 style of enterprise, site, area, line, cell) works well.

```plaintext
{enterprise}/{site}/{area}/{line}/{cell}/{asset}/{category}/{signal}

acme/muc/packaging/line1/cell3/conveyor07/telemetry/motor
acme/muc/packaging/line1/cell3/conveyor07/state/speed
acme/muc/packaging/line1/cell3/conveyor07/cmd/start
acme/muc/packaging/line1/cell3/conveyor07/config/speed_limit
acme/muc/packaging/line1/cell3/conveyor07/alive
```

| Query intent | Key expression |
| --- | --- |
| All telemetry for line 1 | `acme/muc/packaging/line1/**/telemetry/**` |
| Motor telemetry across all sites | `acme/*/*/*/*/*/telemetry/motor` |
| Everything about one asset | `acme/muc/packaging/line1/cell3/conveyor07/**` |
| Presence of every asset | `acme/**/alive` |

Design guidance:

- Put **stable, low-cardinality** chunks on the left, and keep **per-message values** (timestamps, sequence numbers) out of keys, because each distinct key can create routing and storage state.
- Reserve distinct sub-trees for telemetry, state, commands, and configuration so that access control rules can be written per sub-tree.
- Avoid very broad subscriptions such as `**` in production, since they pull the entire data space across links.

---

### Network Architecture

#### Session Modes

| Mode | Behavior | Typical role |
| --- | --- | --- |
| **Router** | Forwards data between nodes, maintains routing state, runs plugins (storage, REST, bridges), listens on port 7447 by default | Edge gateway, cloud ingress, site backbone |
| **Peer** | Connects directly to other peers (discovered by scouting) and can also connect to routers | Applications on one LAN, robots, gateways |
| **Client** | Connects to one router (or peer) and relies on it for forwarding | Dashboards, scripts, constrained devices |

#### Scouting and Discovery

**Scouting** is how a node finds others. Zenoh uses two mechanisms:

1. **Multicast scouting**: A node sends `Scout` messages to a UDP multicast group (default `224.0.0.224:7446`) and nodes answer with `Hello` messages that list their locators.
2. **Gossip scouting**: Nodes share the locators of other nodes they know, so discovery works across networks where multicast is blocked, provided there is at least one reachable starting point.

Multicast is often unavailable across VLANs, Wi-Fi access points with multicast filtering, and many container or cloud networks. In those cases, configure explicit `connect/endpoints`.

#### Locators and Transports

A **locator** is a string of the form `protocol/address[?parameters]`, for example `tcp/10.0.0.5:7447`.

| Link | Locator example | Typical use |
| --- | --- | --- |
| TCP | `tcp/10.0.0.5:7447` | Default reliable link |
| UDP | `udp/10.0.0.5:7447` | Low-latency, loss-tolerant flows, multicast |
| TLS | `tls/plant.example.com:7447` | Encrypted and authenticated links |
| QUIC | `quic/cloud.example.com:7447` | WAN links, multiplexed streams, fewer head-of-line issues |
| WebSocket | `ws/host:7446` | Browsers and firewalled environments |
| Unix socket / pipe | `unixsock-stream//tmp/zenoh.sock` | Same-host IPC |
| Serial | `serial//dev/ttyUSB0#baudrate=115200` | Embedded and field links |

Available link types depend on the build, platform, and version. `zenoh-pico` supports a smaller set than the Rust implementation.

#### Topologies

| Topology | Description | Use when |
| --- | --- | --- |
| **Peer-to-peer mesh** | Peers connect directly after scouting; no router needed | Single LAN, low latency, small to medium node counts |
| **Brokered (client to router)** | Clients attach to a router, which forwards for them | Constrained devices, NAT traversal, controlled access points |
| **Routed (router mesh)** | Routers link to each other and exchange routing state (link-state) | Multi-site, edge-to-cloud, scale beyond a LAN |
| **Mixed** | Peer clusters per site, routers bridging sites | Typical plant deployments |

The routing behavior (peer-to-peer or link-state among peers, gossip options, failover brokering) is configurable under the `routing` and `scouting` keys. Key names and defaults are version-dependent, so check the configuration reference of the installed release [Unverified]. Since 1.0, the protocol uses an interest-based declaration mechanism intended to reduce discovery overhead in large deployments [Unverified: details are version-dependent].

(svg_diagram) below shows a representative deployment.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 430" width="800" height="430" role="img" font-family="Arial, sans-serif" font-size="12">
<title>Zenoh Cloud-to-Device Deployment (svg_diagram)</title>
<rect width="800" height="430" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Zenoh Cloud-to-Device Deployment (svg_diagram)</text>
<rect x="250" y="44" width="300" height="80" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="400" y="68" text-anchor="middle" font-weight="bold" fill="#0f172a">Cloud Router (zenohd)</text>
<text x="400" y="88" text-anchor="middle" fill="#0f172a">storage: InfluxDB or S3 backend</text>
<text x="400" y="106" text-anchor="middle" fill="#0f172a">analytics clients, fleet dashboards</text>
<rect x="250" y="170" width="300" height="80" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="400" y="194" text-anchor="middle" font-weight="bold" fill="#0f172a">Plant Edge Router (zenohd)</text>
<text x="400" y="214" text-anchor="middle" fill="#0f172a">storage_manager: latest state per key</text>
<text x="400" y="232" text-anchor="middle" fill="#0f172a">rest plugin, ACL, TLS listener</text>
<line x1="400" y1="124" x2="400" y2="170" stroke="#334155" stroke-width="2" />
<text x="410" y="152" fill="#334155" font-size="11">tls or quic over WAN</text>
<rect x="20" y="310" width="170" height="80" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="105" y="336" text-anchor="middle" font-weight="bold" fill="#0f172a">PLC Gateway</text>
<text x="105" y="356" text-anchor="middle" fill="#0f172a">peer mode</text>
<text x="105" y="374" text-anchor="middle" fill="#0f172a">Modbus to Zenoh keys</text>
<rect x="215" y="310" width="170" height="80" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="300" y="336" text-anchor="middle" font-weight="bold" fill="#0f172a">ROS 2 Robot</text>
<text x="300" y="356" text-anchor="middle" fill="#0f172a">rmw_zenoh session</text>
<text x="300" y="374" text-anchor="middle" fill="#0f172a">peer mode</text>
<rect x="410" y="310" width="170" height="80" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="495" y="336" text-anchor="middle" font-weight="bold" fill="#0f172a">HMI / Dashboard</text>
<text x="495" y="356" text-anchor="middle" fill="#0f172a">client mode</text>
<text x="495" y="374" text-anchor="middle" fill="#0f172a">subscribe + get</text>
<rect x="605" y="310" width="170" height="80" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="690" y="336" text-anchor="middle" font-weight="bold" fill="#0f172a">MCU Sensor Node</text>
<text x="690" y="356" text-anchor="middle" fill="#0f172a">zenoh-pico</text>
<text x="690" y="374" text-anchor="middle" fill="#0f172a">client mode over TCP or serial</text>
<line x1="400" y1="250" x2="105" y2="310" stroke="#334155" stroke-width="2" />
<line x1="400" y1="250" x2="300" y2="310" stroke="#334155" stroke-width="2" />
<line x1="400" y1="250" x2="495" y2="310" stroke="#334155" stroke-width="2" />
<line x1="400" y1="250" x2="690" y2="310" stroke="#334155" stroke-width="2" />
<line x1="190" y1="350" x2="215" y2="350" stroke="#334155" stroke-width="2" stroke-dasharray="4,3" />
<text x="400" y="418" text-anchor="middle" fill="#334155" font-size="11">Solid lines: links to the edge router. Dashed line: direct peer-to-peer link found by scouting.</text>
</svg>

---

### Pub/Sub Semantics and Quality of Service

#### Per-Publication Controls

| Control | Values | Effect |
| --- | --- | --- |
| **Priority** | `RealTime`, `InteractiveHigh`, `InteractiveLow`, `DataHigh`, `Data` (default), `DataLow`, `Background` | Each priority has its own queue and transmission lane, so urgent data is not stuck behind bulk transfers |
| **Congestion control** | `Drop`, `Block` | `Drop` discards the sample when the outgoing queue is full; `Block` applies backpressure to the publisher. Defaults differ by operation and version |
| **Reliability** | `Reliable`, `BestEffort` | Selects the transport channel type for delivery on each hop; this is not an end-to-end durability guarantee |
| **Express** | boolean | Sends the sample immediately instead of waiting for batching, trading throughput for latency |
| **Encoding** | MIME-like label | Tells consumers how to decode the payload |
| **Attachment** | bytes | Out-of-band metadata (for example a trace ID) carried next to the payload |
| **Timestamp** | HLC timestamp | Assigned by the session or router when timestamping is enabled; used for ordering and storage conflict resolution |

#### Delivery Guarantees and Their Limits

- Reliability is **hop-by-hop**. A sample can still be lost if a subscriber is offline, a queue overflows with `Drop`, or a router restarts.
- Ordering is generally preserved per publisher on a reliable channel at one priority, but there is **no global ordering** across publishers or priorities [behavior may vary by version and topology].
- Zenoh pub/sub has **no built-in retained message**. To give late joiners the last value, use a storage (query it) or the advanced publisher and subscriber components below.
- Hybrid Logical Clock (HLC) timestamps combine physical time and a logical counter to give a causally consistent order despite modest clock skew. They help storages resolve concurrent writes but do not replace clock synchronization (such as PTP) for control applications.

#### Advanced Publisher and Subscriber (zenoh-ext)

The `zenoh-ext` library adds higher-level reliability on top of basic pub/sub. Exact names and availability vary by language binding and version [Unverified].

| Capability | What it does |
| --- | --- |
| **History / cache** | The publisher keeps the last N samples so new subscribers can fetch them |
| **Recovery** | Subscribers detect sequence gaps and request retransmission |
| **Miss detection** | Subscribers get notified of lost samples |
| **Late-joiner query** | A subscriber first queries the history, then switches to the live stream without gaps or duplicates |

#### Wire Efficiency Model

Zenoh maps repeated key expressions to compact numeric identifiers within a session, so a steady publisher does not resend the full key string. The project documents a very small per-message overhead (around 5 bytes for small messages) [Unverified: depends on version, key mapping, and batching]. Messages are also **batched** into frames, which amortizes link-layer headers.

Efficiency of a transmission can be approximated as

$$\eta = \frac{L_{payload}}{L_{payload} + H_{zenoh} + H_{transport}}$$

**Example (illustrative, ignores frame headers):** an 8-byte reading, with a 5-byte Zenoh overhead and 40 bytes of TCP/IP headers, gives $\eta = 8/(8+5+40) \approx 0.15$. If 50 such samples share one TCP segment, the payload is 400 bytes, the Zenoh overhead is 250 bytes, and the transport header is 40 bytes, giving $\eta = 400/690 \approx 0.58$. Batching increases efficiency but adds latency, which is why `express` exists. Measured values depend on the implementation and network.

---

### Queries, Queryables, and Computation

A **query** is addressed to a key expression (a *selector*, which may carry parameters after `?`). Every matching queryable may reply, and the getter receives a stream of replies.

| Query option | Values | Meaning |
| --- | --- | --- |
| **Target** | `BestMatching` (default), `All`, `AllComplete` | Which queryables are asked. `AllComplete` only counts queryables declared `complete` |
| **Consolidation** | `Auto`, `None`, `Monotonic`, `Latest` | How duplicate or older replies are merged. `Latest` keeps only the newest per key |
| **Timeout** | duration | How long to wait for replies |
| **Parameters** | string after `?` | Application-defined arguments (for example a time range or a filter) |
| **Payload and encoding** | bytes | Optional request body |
| **Reply** | sample or error | A queryable answers with `reply(key, payload)` or `reply_err(payload)` |

**Why this matters for CPS:**

- **Request/response** (read a setpoint, trigger a calibration) with the same naming scheme as telemetry.
- **Data at rest**: a storage is simply a queryable that Zenoh populates from matching puts.
- **Compute on demand**: a queryable can compute a result (for example, an aggregate or an inference) only when asked, which avoids publishing values nobody consumes.
- **Scatter-gather**: one `get` on `acme/*/*/line1/**/state/**` collects replies from many sites.

```mermaid
sequenceDiagram
    participant G as Getter (client)
    participant R as Edge Router
    participant S as Storage plugin
    participant Q as Queryable (asset gateway)
    G->>R: get acme/muc/line1/**/config/** with timeout
    R->>S: forward query (intersects storage key)
    R->>Q: forward query (intersects queryable key)
    S-->>R: reply sample (latest stored value)
    Q-->>R: reply sample (computed or read from device)
    R-->>G: replies streamed back
    Note over G,R: Consolidation Latest keeps the newest per key
    R-->>G: final marker (query complete)
```

---

### Storages and Data at Rest

The `storage_manager` plugin runs inside a router (or any Zenoh runtime that loads it). For each configured storage it:

1. Subscribes to its key expression and stores each `PUT`, applying `DELETE` as removal.
2. Declares a queryable on the same key expression to answer queries.
3. Uses timestamps so that an older write never overwrites a newer value.

| Backend | Typical use |
| --- | --- |
| Memory | Latest-value cache at the edge; lost on restart |
| RocksDB / filesystem | Local persistence |
| InfluxDB | Time-series history for dashboards |
| S3 | Object archive in the cloud |

Backend packages and configuration keys are version-dependent [Unverified]. A basic storage retains one value per key, so for a full time-series history use a time-series backend or a downstream consumer. Multiple storages that cover the same key expression can be synchronized by Zenoh's storage replication (alignment) mechanism. Its configuration keys vary by version.

**Example**

A router configuration (JSON5) for an edge router with a REST interface and a latest-state storage:

```json5
{
  mode: "router",
  listen: { endpoints: ["tcp/0.0.0.0:7447"] },
  connect: { endpoints: ["tls/cloud.example.com:7447"] },
  scouting: {
    multicast: { enabled: false },
    gossip: { enabled: true },
  },
  timestamping: { enabled: { router: true, peer: false, client: false } },
  plugins: {
    rest: { http_port: 8000 },
    storage_manager: {
      storages: {
        plant_state: {
          key_expr: "acme/muc/**",
          volume: "memory",
        },
      },
    },
  },
}
```

Start the router and test it over HTTP (the REST plugin maps `PUT`, `GET`, and `DELETE` to Zenoh operations):

```plaintext
$ zenohd -c edge-router.json5

$ curl -X PUT -d '2.1' http://localhost:8000/acme/muc/packaging/line1/cell3/conveyor07/state/speed
$ curl http://localhost:8000/acme/muc/packaging/line1/cell3/conveyor07/**
$ curl -X DELETE http://localhost:8000/acme/muc/packaging/line1/cell3/conveyor07/state/speed
```

The configuration layout above follows the documented structure at the time of writing. Verify key names against the configuration reference of your release. The REST plugin is intended for integration and debugging, and it should be secured or disabled in production.

---

### Liveliness and the Admin Space

**Liveliness tokens** give presence detection without heartbeat topics. A token is declared on a key expression and exists as long as the declaring session is alive. When the session ends, crashes, or loses its link and the lease expires, subscribers to that key expression receive a `DELETE`. Consumers can also query current tokens (a liveliness `get`) and subscribe with `history` to learn about tokens that already exist.

| Use | Pattern |
| --- | --- |
| Asset online/offline | Each gateway declares `acme/.../conveyor07/alive` |
| Service discovery | Services declare tokens under `acme/services/{name}/{instance}` |
| Leader election inputs | Count tokens under a group key expression |

The **admin space** is a built-in key space (prefixed with `@`) that exposes runtime information such as peers, links, subscriptions, and plugin state. It is read with a normal `get`, which makes monitoring tools easy to write. Access to it should be restricted (it reveals topology).

---

### Shared Memory and Zero-Copy

Within a single host, Zenoh can pass large payloads between processes through **shared memory** (SHM) so that only a small descriptor travels through the transport. It is enabled by a build feature (the Rust crate exposes `shared-memory`) and in the session configuration (`transport.shared_memory.enabled`). Typical candidates are camera frames, point clouds, and large tensors exchanged between co-located ROS 2 nodes or AI services.

Notes:

- SHM applies only between processes on the same machine. Remote subscribers receive a normal copied payload.
- The application allocates payload buffers from an SHM provider, and buffer lifetime is managed by reference counting in the library.
- API details and platform support evolve between releases [Unverified].

---

### Constrained Devices: zenoh-pico

`zenoh-pico` is a lightweight, pure-C implementation of the Zenoh protocol for microcontrollers and embedded Linux. It implements the same protocol, so a Pico device interoperates with Rust-based routers and peers.

| Aspect | Detail |
| --- | --- |
| Modes | Client (through a router) and peer (direct, using UDP multicast) |
| Links | TCP, UDP (unicast and multicast), and serial; other links depend on platform and version [Unverified] |
| Platforms | Commonly ported to Zephyr, FreeRTOS with lwIP, ESP-IDF, Arduino-style boards, and POSIX systems [verify per target] |
| Threading | Optional background tasks for reading and lease keep-alive |
| Feature set | A subset of the Rust implementation; some advanced features (for example, full storage or plugin support) are not available |

**Example**

A `zenoh-pico` publisher in C. API names reflect the 1.x series and may vary by version:

```c
#include <stdio.h>
#include <string.h>
#include <zenoh-pico.h>

#define MODE "client"
#define CONNECT "tcp/192.168.10.5:7447"
#define KEYEXPR "acme/muc/packaging/line1/cell3/sensor42/telemetry/temperature"

int main(void) {
    z_owned_config_t config;
    z_config_default(&config);
    zp_config_insert(z_loan_mut(config), Z_CONFIG_MODE_KEY, MODE);
    zp_config_insert(z_loan_mut(config), Z_CONFIG_CONNECT_KEY, CONNECT);

    z_owned_session_t s;
    if (z_open(&s, z_move(config), NULL) < 0) {
        printf("Unable to open session\n");
        return -1;
    }
    // Background tasks: network reading and lease keep-alive
    zp_start_read_task(z_loan_mut(s), NULL);
    zp_start_lease_task(z_loan_mut(s), NULL);

    z_view_keyexpr_t ke;
    z_view_keyexpr_from_str(&ke, KEYEXPR);
    z_owned_publisher_t pub;
    if (z_declare_publisher(z_loan(s), &pub, z_loan(ke), NULL) < 0) {
        printf("Unable to declare publisher\n");
        return -1;
    }

    for (int i = 0; i < 10; i++) {
        char buf[16];
        snprintf(buf, sizeof(buf), "%.1f", 23.0 + 0.1 * i);
        z_owned_bytes_t payload;
        z_bytes_copy_from_str(&payload, buf);
        z_publisher_put(z_loan(pub), z_move(payload), NULL);
        z_sleep_s(1);
    }

    z_drop(z_move(pub));
    zp_stop_read_task(z_loan_mut(s));
    zp_stop_lease_task(z_loan_mut(s));
    z_drop(z_move(s));
    return 0;
}
```

---

### Practical Walkthrough

#### Installation

| Component | Command or source | Notes |
| --- | --- | --- |
| Router (Debian/Ubuntu) | Add the Eclipse Zenoh APT repository, then `sudo apt install zenohd` | The repository line in public docs uses `trusted=yes`, which disables signature checking; prefer a verified key setup in production |
| Router (macOS) | `brew tap eclipse-zenoh/homebrew-zenoh` then `brew install zenoh` |  |
| Router (snap) | `sudo snap install zenohd` | Bundles the `rest` and `storage_manager` plugins |
| Router (container) | `docker run --init -p 7447:7447/tcp -p 7446:7446/udp -p 8000:8000/tcp eclipse/zenoh` | Image name and ports per the project documentation |
| Python | `pip install eclipse-zenoh` |  |
| Rust | `zenoh = "1"` in `Cargo.toml`, plus an async runtime such as Tokio | Enable `shared-memory` feature if needed |

#### Python: Telemetry Publisher with Liveliness

**Example**

```python
import json
import random
import time

import zenoh

BASE = "acme/muc/packaging/line1/cell3/conveyor07"


def main():
    zenoh.init_log_from_env_or("error")

    conf = zenoh.Config()
    conf.insert_json5("mode", '"client"')
    conf.insert_json5("connect/endpoints", '["tcp/127.0.0.1:7447"]')

    session = zenoh.open(conf)
    try:
        # Presence: subscribers see DELETE when this session dies
        token = session.liveliness().declare_token(f"{BASE}/alive")

        pub = session.declare_publisher(
            f"{BASE}/telemetry/motor",
            encoding=zenoh.Encoding.APPLICATION_JSON,
            congestion_control=zenoh.CongestionControl.DROP,
            priority=zenoh.Priority.DATA,
        )

        while True:
            reading = {
                "temperature_c": round(60 + random.random() * 30, 2),
                "speed_mps": 1.2,
                "ts": time.time(),
            }
            pub.put(json.dumps(reading))
            time.sleep(1.0)
    finally:
        session.close()


if __name__ == "__main__":
    main()
```

#### Python: Subscriber, Presence Monitor, and Queryable

```python
import json
import time

import zenoh

BASE = "acme/muc/packaging/line1/cell3/conveyor07"
CONFIG = {"speed_limit": 2.5}


def on_telemetry(sample: zenoh.Sample):
    data = json.loads(sample.payload.to_string())
    print(f"[{sample.kind}] {sample.key_expr} ts={sample.timestamp} -> {data}")


def on_presence(sample: zenoh.Sample):
    state = "ONLINE" if sample.kind == zenoh.SampleKind.PUT else "OFFLINE"
    print(f"presence {sample.key_expr}: {state}")


def on_config_query(query: zenoh.Query):
    print(f"query: {query.key_expr} params={query.parameters}")
    query.reply(f"{BASE}/config/speed_limit", str(CONFIG["speed_limit"]))


def main():
    conf = zenoh.Config()
    conf.insert_json5("mode", '"client"')
    conf.insert_json5("connect/endpoints", '["tcp/127.0.0.1:7447"]')
    session = zenoh.open(conf)
    try:
        sub = session.declare_subscriber(
            "acme/muc/packaging/line1/**/telemetry/**", on_telemetry
        )
        live = session.liveliness().declare_subscriber(
            "acme/muc/packaging/**/alive", on_presence, history=True
        )
        qbl = session.declare_queryable(
            f"{BASE}/config/**", on_config_query, complete=True
        )

        time.sleep(5)  # let telemetry arrive

        # Scatter-gather query across the line
        replies = session.get(
            "acme/muc/packaging/line1/**/config/**",
            target=zenoh.QueryTarget.ALL,
            consolidation=zenoh.ConsolidationMode.LATEST,
            timeout=3.0,
        )
        for reply in replies:
            try:
                print(f"reply {reply.ok.key_expr} = {reply.ok.payload.to_string()}")
            except Exception:
                print(f"error reply: {reply.err.payload.to_string()}")

        time.sleep(10)
    finally:
        session.close()


if __name__ == "__main__":
    main()
```

**Output**

Illustrative console output (timestamps and formatting vary by version and configuration):

```plaintext
presence acme/muc/packaging/line1/cell3/conveyor07/alive: ONLINE
[SampleKind.PUT] acme/muc/packaging/line1/cell3/conveyor07/telemetry/motor ts=None -> {'temperature_c': 74.31, 'speed_mps': 1.2, 'ts': 1790000000.1}
[SampleKind.PUT] acme/muc/packaging/line1/cell3/conveyor07/telemetry/motor ts=None -> {'temperature_c': 68.02, 'speed_mps': 1.2, 'ts': 1790000001.1}
query: acme/muc/packaging/line1/cell3/conveyor07/config/** params=
reply acme/muc/packaging/line1/cell3/conveyor07/config/speed_limit = 2.5
```

The `ts=None` appears when no node on the path assigns timestamps. Enabling timestamping on the router (see the configuration above) populates it.

#### Rust: Minimal Publisher and Subscriber

```rust
use zenoh::qos::{CongestionControl, Priority};

#[tokio::main]
async fn main() -> zenoh::Result<()> {
    let session = zenoh::open(zenoh::Config::default()).await?;

    let publisher = session
        .declare_publisher("acme/muc/packaging/line1/cell3/conveyor07/telemetry/motor")
        .congestion_control(CongestionControl::Drop)
        .priority(Priority::Data)
        .await?;

    let subscriber = session
        .declare_subscriber("acme/muc/packaging/line1/**")
        .await?;

    publisher.put("23.5").await?;

    while let Ok(sample) = subscriber.recv_async().await {
        println!(
            "{} => {}",
            sample.key_expr(),
            sample.payload().try_to_string().unwrap()
        );
    }
    Ok(())
}
```

Builder method names and the module paths of QoS types differ between releases, so compile against the version pinned in `Cargo.toml`.

---

### Industry 4.0 and CPS Integration

#### Reference Pipeline

```mermaid
flowchart TD
    subgraph Field["Field and Cell Level"]
        PLC["PLC via Modbus or OPC UA gateway"]
        MCU["zenoh-pico sensor nodes"]
        ROB["ROS 2 robot with rmw_zenoh"]
    end
    subgraph Edge["Plant Edge"]
        ER["Edge router: ACL, TLS, storage_manager"]
        BR["Bridges: MQTT plugin, DDS plugin"]
    end
    subgraph Cloud["Enterprise and Cloud"]
        CR["Cloud router"]
        TS["Time-series backend"]
        AN["Analytics and digital twin"]
    end
    PLC --> ER
    MCU --> ER
    ROB --> ER
    ER <--> BR
    ER <-->|"tls or quic"| CR
    CR --> TS
    CR --> AN
    AN -->|"get or put commands"| CR
```

#### Integration Patterns

| Pattern | How Zenoh is used |
| --- | --- |
| **Gateway wrapping** | A gateway reads a legacy interface (Modbus registers, OPC UA nodes) and publishes under a key schema; commands arrive as puts or queries on `.../cmd/**` |
| **Edge state cache** | An edge storage keeps the latest value for each key; dashboards use `get` and then `subscribe` |
| **Digital twin feed** | The twin subscribes to `acme/**/state/**` and publishes desired state on `acme/**/cmd/**` |
| **Fleet queries** | A `get` with `target=All` across `acme/*/*/line*/**/state/health` collects health from many sites |
| **Protocol bridging** | The MQTT plugin maps MQTT topics to key expressions; the DDS and ROS 2 DDS bridges connect existing DDS or ROS 2 systems |
| **Edge-to-cloud decoupling** | The edge router keeps local control operating if the WAN is down and re-synchronizes storages afterwards |

#### ROS 2 and Robotics

`rmw_zenoh` is a ROS 2 middleware implementation (RMW layer) that uses Zenoh as the transport. ROS 2 documentation describes the following mappings:

- Each ROS 2 context maps to one Zenoh session.
- ROS 2 services use Zenoh queryables, and service clients use Zenoh `get`.
- Discovery depends on a running Zenoh router (`zenohd`), which passes discovery information using gossip scouting. The router is a discovery aid and not a data-path broker.

It was targeted for Tier-1 support starting with ROS 2 Kilted Kaiju, so verify the status for your distribution [Unverified: tier status per distribution]. Configuration files for the router and for session behavior are selected by environment variables (such as `ZENOH_ROUTER_CONFIG_URI` and `ZENOH_SESSION_CONFIG_URI`). A known pitfall in some versions is that the default router configuration listens on IPv6 only, which can fail on IPv4-only hosts. Override the listen endpoints in that case [version-dependent].

#### Real-Time Boundaries

Zenoh is an application-level data distribution layer. It does not provide hard real-time guarantees by itself. Deterministic control loops (servo loops, safety interlocks) should stay in the controller or fieldbus layer. Zenoh carries supervisory data, commands with tolerance for network jitter, and bulk data. For latency-sensitive paths, use `RealTime` or `InteractiveHigh` priority, `express`, a direct peer link or same-host SHM, and measure on the target hardware. Published benchmark figures depend on hardware, payload size, and configuration, so treat them as indicative.

---

### Security

| Layer | Mechanism | Notes |
| --- | --- | --- |
| **Transport encryption** | TLS or QUIC links | Configure under `transport.link.tls`, with server and client certificates; mutual TLS (mTLS) authenticates both sides |
| **Authentication** | Username/password, certificate common name (mTLS) | Configured under `transport.auth`; availability depends on edition and version |
| **Authorization** | Access control lists (ACL) on key expressions | Rules allow or deny message types per key expression, flow direction, and subject |
| **Network exposure** | Disable multicast scouting, bind to specific interfaces, firewall port 7447 | Reduce the attack surface and information leakage |
| **Admin and REST plugins** | Disable or restrict | They expose topology or data |

**Example**

An ACL fragment (structure follows the documented 1.x model, but names and supported message types are version-dependent [Unverified]):

```json5
{
  access_control: {
    enabled: true,
    default_permission: "deny",
    rules: [
      {
        id: "read_telemetry",
        messages: ["declare_subscriber", "put"],
        flows: ["ingress", "egress"],
        permission: "allow",
        key_exprs: ["acme/muc/packaging/line1/**/telemetry/**"],
      },
      {
        id: "operator_commands",
        messages: ["put", "query", "declare_queryable", "reply"],
        flows: ["ingress", "egress"],
        permission: "allow",
        key_exprs: ["acme/muc/packaging/line1/**/cmd/**"],
      },
    ],
    subjects: [
      { id: "sensors", cert_common_names: ["sensor-gateway"] },
      { id: "operators", cert_common_names: ["operator-hmi"] },
    ],
    policies: [
      { rules: ["read_telemetry"], subjects: ["sensors", "operators"] },
      { rules: ["operator_commands"], subjects: ["operators"] },
    ],
  },
}
```

Because authorization is expressed on key expressions, the namespace design (separate `telemetry`, `cmd`, and `config` sub-trees) directly determines how clean the policy can be.

**Threats and mitigations**

| Threat | Mitigation |
| --- | --- |
| Rogue node publishes forged commands | mTLS plus ACL restricting `put` on `**/cmd/**` to operator identities |
| Eavesdropping on telemetry across the WAN | TLS or QUIC between routers |
| Over-broad subscriptions exfiltrate data | Default-deny ACL and per-subject key expression allow lists |
| Topology disclosure through admin space or scouting | Restrict `@/**`, disable multicast scouting outside trusted segments |
| Resource exhaustion by wildcard storms | Limit permitted key expressions, enforce `Drop` congestion control for telemetry |
| Unverified software packages | Verify package signatures and checksums instead of using `trusted=yes` |

Whether an edition or plugin offers a given authentication or authorization feature can differ, so confirm in the documentation for the exact release.

---

### Comparison With Related Technologies

| Aspect | Zenoh | MQTT | DDS | Kafka | AMQP | CoAP | OPC UA PubSub |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Model | Pub/sub, query, storage, compute | Pub/sub via broker | Data-centric pub/sub | Distributed log | Queues, exchanges | REST-style request/response with observe | Pub/sub over UDP, MQTT, or AMQP |
| Brokerless option | Yes | No | Yes | No | No | Yes | Yes (UDP) |
| Addressing | Hierarchical key expressions with `*`, `**`, `$*` | Topic with `+` and `#` | Topic and type, domain ID | Topic and partition | Exchange and routing key | URI | Dataset and writer groups |
| State / late joiners | Storages, queryables, advanced pub/sub | Retained message (one per topic) | History QoS, durability QoS | Log retention and offsets | Queue persistence | Resource state | Server address space |
| Request/response | Native (`get`) | Convention (MQTT 5) | Separate pattern (RPC over DDS) | Not native | Via reply-to | Native | Client/server services |
| Typing | Opaque bytes plus encoding | Opaque bytes | IDL-typed | Opaque bytes | Opaque bytes | Opaque bytes | Typed information model |
| Constrained devices | zenoh-pico | MQTT-SN and small clients | Micro XRCE-DDS and DDS-XRCE | Not typical | Not typical | Excellent | Limited |
| WAN / multi-site | Router mesh, QUIC and TLS | Bridged brokers | DDS router or bridges | MirrorMaker-style replication | Federation or shovel | Proxies | Gateways |
| Discovery | Multicast and gossip scouting, router | Broker address configured | Multicast discovery protocols | Bootstrap servers | Broker address | Multicast, resource directory | Discovery servers |

Selection guidance, based on typical trade-offs rather than a universal rule:

- Choose **MQTT** when a mature broker ecosystem and simple device telemetry dominate.
- Choose **DDS** when a typed, QoS-rich contract exists across a controlled network and existing tooling matters.
- Choose **Kafka** for durable event logs and stream processing.
- Choose **Zenoh** when one layer should span constrained devices, robots, edge, and cloud, with queries and storage alongside streaming, or when scaling beyond multicast-based discovery is needed.
- Bridges (MQTT, DDS) exist so migration can be incremental.

---

### Operations, Testing, and Troubleshooting

| Task | Approach |
| --- | --- |
| Verify connectivity | Query the admin space, for example `@/**` through a client or the REST plugin |
| Check discovery | Confirm multicast works (`scouting.multicast`) or provide explicit `connect/endpoints` |
| Inspect traffic | Use `RUST_LOG` or `zenoh.init_log_from_env_or(...)` for session logs; capture on port 7447 |
| Test routing | Publish on a concrete key and verify subscribers using overlapping wildcards |
| Version drift | Run the same major version across routers, peers, and bindings |
| Load and latency | Run the project's example throughput and latency programs on target hardware, and compare `Drop` vs `Block` |
| Config reproducibility | Keep JSON5 configs in version control and set per-node values with environment overrides |

Common pitfalls:

- **Silent non-matching**: A subscriber on `acme/*/line1` never sees `acme/muc/packaging/line1/...`, because `*` matches exactly one chunk. Use `**`.
- **Multicast assumptions**: Discovery fails across VLANs or in container networks without explicit endpoints.
- **Missing timestamps**: Storages comparing values need timestamps, so enable timestamping on routers when conflict resolution matters.
- **Late joiner surprise**: Plain pub/sub has no retained message. Add a storage or an advanced publisher with history.
- **Unbounded subscriptions**: A broad `**` subscription on a router link can saturate the WAN.
- **Payload drift**: With opaque payloads, producers and consumers can silently diverge. Version the schema in the encoding label or an attachment.

---

### Best Practices

- Treat the **key schema** as a versioned API, with sub-trees for `telemetry`, `state`, `cmd`, and `config`.
- Keep leaf keys stable and put variable data in the payload.
- Use **queries for state and commands** and **subscriptions for streams**, so each interaction fits its semantics.
- Declare **liveliness tokens** for every gateway and service instead of inventing heartbeat topics.
- Select **priority and congestion control per data class**: telemetry with `Drop`, commands with `Block` and higher priority, bulk data with `Background`.
- Run **routers at the edge** so local operation continues when the WAN fails, and attach cloud services through TLS or QUIC links.
- Apply **mTLS and default-deny ACLs** and disable unused plugins (REST, admin exposure).
- Standardize payload encodings (Protobuf or CBOR for constrained links, JSON for human-facing tools) and set the `Encoding` field consistently.
- Pin and test **versions** of routers and bindings together, and re-run discovery tests after upgrades.
- Keep deterministic control loops in the controller layer, and use Zenoh for supervisory and data-plane integration.

**Conclusion**

Zenoh combines publish/subscribe, queries, storage, and computation behind a single hierarchical naming scheme, and it runs from microcontrollers (`zenoh-pico`) to cloud routers. Its data-centric approach decouples producers and consumers by key expression instead of by endpoint or broker, and its routing layer, wildcard matching, and QoS controls make that approach practical across LANs, WANs, and constrained links. For Industry 4.0 and CPS deployments, the most important design decisions are the key namespace, the router topology, the per-class QoS settings, and the security policy expressed over that namespace.

**Related Topics**

- Zenoh configuration reference: scouting, routing, transport, and QoS tuning
- Zenoh storage backends and storage replication (alignment)
- zenoh-ext advanced publisher and subscriber (history, recovery, miss detection)
- Zenoh shared memory and zero-copy payload handling
- zenoh-pico on Zephyr, FreeRTOS, and ESP-IDF
- `rmw_zenoh` configuration and ROS 2 router deployment
- Zenoh bridges: MQTT plugin, DDS plugin, ROS 2 DDS bridge
- Zenoh Flow and dataflow-style computation [Unverified: current maturity]
- DDS QoS policies and the DDS global data space
- MQTT 5 features and Sparkplug namespaces
- ISA-95 equipment hierarchy and namespace design
- mTLS, ACL design, and certificate lifecycle for industrial networks
- Time synchronization (PTP) and HLC timestamps in distributed CPS
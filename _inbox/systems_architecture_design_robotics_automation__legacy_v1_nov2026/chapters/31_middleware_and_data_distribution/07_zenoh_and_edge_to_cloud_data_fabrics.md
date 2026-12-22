## Zenoh and Edge to Cloud Data Fabrics


### Introduction

Eclipse Zenoh is an open-source protocol and runtime that unifies **data in motion** (publish/subscribe), **data at rest** (storage and queries), and **computation** under one key-addressed model. It was designed to run from microcontrollers up to cloud clusters, over links that include shared memory, LAN multicast, TCP, QUIC, and serial lines.

An **edge-to-cloud data fabric** is a connected set of nodes (robots, gateways, site servers, cloud services) that share data through a common namespace and routing layer, without every consumer needing to know where a producer or a stored value physically lives. In robotics and automation, Zenoh is used as that fabric. Robots keep fast local communication, sites keep running when the WAN fails, and the cloud can subscribe to, query, or store data from any site with the same key-based API.

**Key Points**

- Zenoh is **not broker-centric**. Nodes can be peers, clients, or routers, and routers are infrastructure that forwards traffic rather than a mandatory hub.
- Data is addressed by hierarchical **key expressions** with wildcards, and the same expression space serves pub/sub, queries, storage, and presence.
- **Queries** (request/reply with streamed replies) are first-class, so commands, remote state reads, and historical lookups need no separate protocol.
- Wire overhead is small, routing is declaration-driven (data flows only toward interested parties), and the stack includes batching, priorities, congestion control, and optional compression.
- Zenoh-Pico gives constrained devices a native C client, and ROS 2 can use Zenoh directly through `rmw_zenoh_cpp`.
- Zenoh is not a hard real-time or safety-rated control transport, and its pub/sub path does not provide per-subscriber durable queues or per-message application acknowledgments.

### Project Status and Ecosystem

Zenoh moves quickly, so verify versions and feature stability against current documentation before committing to a design.

- The reference implementation is a Rust crate, and other language libraries are bindings to it, with the exception of the pure-C Zenoh-Pico. The Rust crate listing shows release 1.9.0 published in April 2026. Later releases may exist. [lib](https://lib.rs/crates/zenoh)
- Zenoh-Pico is a lightweight C implementation of the protocol aimed at constrained devices and microcontrollers. [anaconda](https://anaconda.org/cf-post-staging/zenoh-pico)
- The Zenoh packages carry a dual license, EPL-2.0 or Apache-2.0. [anaconda](https://anaconda.org/cf-post-staging/zenoh-pico)
- ROS 2 Kilted Kaiju, released in May 2025, was the first ROS release to support Eclipse Zenoh as a Tier 1 middleware. The default middleware in the May 2026 Lyrical Luth release remains rmw_fastrtps_cpp, so Zenoh is selected explicitly through the `RMW_IMPLEMENTATION` environment variable. [openrobotics](https://www.openrobotics.org/blog/2025/5/23/ros-2-kilted-kaiju-released)[ros](https://docs.ros.org/en/lyrical/Releases/Release-Lyrical-Luth.html)

| Component | Role |
| --- | --- |
| `zenoh` (Rust) | Reference implementation of the protocol and API |
| `zenohd` | Router daemon with a plugin manager |
| `zenoh-c`, `zenoh-cpp`, `zenoh-python`, `zenoh-java`, `zenoh-kotlin` | Language bindings |
| `zenoh-pico` | Pure-C client and peer for microcontrollers |
| `zenoh-ts` with the remote API plugin | Browser and TypeScript access over WebSocket |
| `zenoh-ext` | Extended components, such as advanced publishers and subscribers with cache and recovery |
| Plugins: REST, storage manager, remote API | Router-hosted capabilities |
| `zenoh-bridge-ros2dds`, `zenoh-bridge-mqtt`, `zenoh-bridge-dds` | Bridges to existing middleware |
| Storage backends (memory, RocksDB, filesystem, InfluxDB, S3) | Data at rest behind the storage manager |
| Zenoh-Flow | Separate data-flow programming framework built on Zenoh |

APIs flagged as unstable in a given release may change between versions, so pin versions and read the release notes.

### Positioning Against Other Middleware

| Property | Zenoh | MQTT | DDS / RTPS | NATS | Kafka | AMQP |
| --- | --- | --- | --- | --- | --- | --- |
| Topology | Peer, client, router; mesh or routed | Broker required | Brokerless, multicast discovery | Servers and clusters | Broker cluster | Broker or peer-to-peer |
| Addressing | Key expressions with `*`, `**`, `$*` | Topic filters with `+`, `#` | Topic plus type | Subjects with wildcards | Topic and partition | Exchange and queue |
| Request/response | Native queries with streamed replies | Convention (5.0 properties) | Services over topics | Native request/reply | Not native | Reply-to convention |
| Data at rest | Storage plugins and queries | Retained message only | Durability QoS, limited history | JetStream | Replayable log | Queues, streams |
| Constrained devices | Zenoh-Pico | Mature, very small | Micro-ROS and others | Limited | No | Heavier |
| Works across NAT/WAN | Client or router uplinks | Yes (client dials out) | Needs routers or bridges | Yes | Yes | Yes |
| Per-subscriber durable queue | No | Yes (persistent session) | History QoS only | JetStream consumers | Consumer offsets | Yes |
| Maturity of ecosystem | Younger, growing | Very mature | Mature in robotics | Mature | Very mature | Mature |

**Selection heuristics**

- A single namespace spanning on-robot, LAN, and cloud, with pub/sub, queries, and storage in one stack, points to Zenoh.
- Heterogeneous devices, flaky radio links, and per-subscriber offline queues point to MQTT.
- Durable work queues with retries and dead-lettering point to an AMQP broker.
- Replayable, high-throughput analytics logs point to Kafka.
- Many real deployments combine them: Zenoh or DDS on the robot, a Zenoh fabric or MQTT between robot and site, and a log or queue system for backend pipelines.

### Core Concepts

#### Key Expressions

A **key expression** is a `/`-separated string of **chunks** that names data. Publishers use concrete keys, and subscribers, queryables, and storages declare key expressions that may contain wildcards.

| Syntax | Meaning | Example |
| --- | --- | --- |
| `*` | Exactly one whole chunk | `acme/site1/amr/*/state` matches every robot's `state` |
| `**` | Any number of chunks, including none | `acme/site1/**/pose` matches `acme/site1/amr/r042/telemetry/pose` |
| `$*` | Any substring inside one chunk | `acme/site1/amr/r04$*/state` matches `r041` and `r042` |
| Verbatim chunk starting with `@` | Matched only by an identical chunk, never by wildcards | Used for infrastructure namespaces such as admin and liveliness keys |

**Rules and properties**

- A key expression must not start or end with `/`, and must not contain empty chunks.
- A key expression is in **canonical form** when it follows the normalization rules (for example, `**/**` is written as `**`). Libraries reject or normalize non-canonical forms.
- Characters such as `?` and `#` are reserved because a **selector** appends parameters to a key expression as `key_expr?param=value;param2=value2`.
- Two key expressions **intersect** if some concrete key matches both, and one **includes** another if every key matching the second also matches the first. Routing, storage lookup, and query matching all rely on these two operations.
- After a key expression is declared on a session, the protocol replaces it with a compact numeric identifier on the wire, so long key strings are not sent with every message.

#### Sessions and Entities

An application opens a **session**, and all other entities are declared on it:

| Entity | Purpose |
| --- | --- |
| Publisher | Sends `put` and `delete` operations for a key, with QoS options |
| Subscriber | Receives samples matching a key expression |
| Queryable | Answers queries for a key expression with one or more replies |
| Query (`get`) | Sends a selector and optional payload, then receives a stream of replies |
| Liveliness token | A presence declaration tied to a session; it disappears when the session ends |
| Liveliness subscriber and get | Observe tokens appearing and disappearing |

A **sample** delivered to a subscriber or returned in a reply carries the key expression, payload, encoding, kind (`PUT` or `DELETE`), an optional timestamp, an optional attachment, and QoS metadata.

**Timestamps.** A Zenoh timestamp combines a time from a Hybrid Logical Clock (HLC) with the unique identifier of the node that stamped it, which makes timestamps totally ordered. Timestamping is configurable per node role (routers commonly stamp data by default), and storages use these timestamps to resolve concurrent writes with last-write-wins semantics. Payload-level source timestamps from a synchronized clock remain advisable for engineering data.

#### Node Roles and Scouting

| Role (mode) | Behavior | Typical Use |
| --- | --- | --- |
| Router | Participates in routing, accepts connections, hosts plugins, forms the backbone | Site and cloud infrastructure |
| Peer | Full participant that can connect directly to other peers and to routers | Processes on one robot or LAN |
| Client | Connects to a router (or several) and delegates routing to it | Microcontrollers, NATed robots, browsers, short-lived tools |

**Scouting** is how nodes find each other. Multicast scouting sends discovery messages to a multicast group on the LAN (default group `224.0.0.224:7446`), and gossip scouting spreads knowledge of known nodes through connected peers and routers. Multicast does not cross routed WANs, so cross-site links use **static endpoints** in the `connect` configuration. Disabling multicast scouting on production routers and robots is common, which makes topology explicit.

#### Transports and Endpoints

An **endpoint** is a locator string of the form `protocol/address#options`.

| Protocol | Example Endpoint | Notes |
| --- | --- | --- |
| TCP | `tcp/192.168.1.10:7447` | Default router port is 7447 |
| TLS and mTLS | `tls/router.example.com:7447` | Production default for WAN links |
| QUIC | `quic/router.example.com:7447` | Stream multiplexing without TCP head-of-line blocking across streams |
| UDP unicast and multicast | `udp/224.0.0.224:7446#iface=eth0` | Low latency on LANs |
| WebSocket | `ws/host:port` | Browser and proxy-friendly |
| Serial | `serial//dev/ttyUSB0#baudrate=115200` | Microcontroller links |
| Unix socket and pipe | `unixsock-stream/...` | Same-host IPC |
| Shared memory | Negotiated within a host | Zero-copy payload exchange between local processes |

A node can listen on and connect to several endpoints, and the transport layer can combine links. Protocol availability differs between the Rust implementation and Zenoh-Pico, so verify the transport matrix for your target.

### Communication Primitives

#### Publish/Subscribe

A publisher declares a key and calls `put` (or `delete`). Subscribers declared on intersecting key expressions receive the sample. Routers forward a message only along paths that lead to a matching subscriber declaration, so unrelated nodes see no traffic.

Useful publisher options:

- **Congestion control**: `Drop` discards messages when the outgoing queue is saturated (right for telemetry), and `Block` applies backpressure to the publisher (right for data that must not be dropped).
- **Priority**: eight levels, from real-time down to background, which let control and alarm traffic overtake bulk data on a shared link.
- **Express**: sends the message immediately instead of waiting to be batched, trading efficiency for latency.
- **Reliability**: selects reliable or best-effort treatment on links that distinguish them.
- **Attachment**: small out-of-band metadata (trace IDs, schema versions).

#### Queries and Queryables

A **queryable** declares that it can answer queries on a key expression. A `get` on a selector is routed to all matching queryables (or a chosen subset, depending on the **query target**), and each queryable can send zero or more replies. The requester receives a stream of replies until the query is finalized or its timeout fires.

| Option | Values | Effect |
| --- | --- | --- |
| Target | `BestMatching`, `All`, `AllComplete` | Which queryables are asked; `AllComplete` addresses only queryables declared as **complete** for the key expression |
| Consolidation | `None`, `Monotonic`, `Latest`, `Auto` | How replies for the same key are merged or filtered by timestamp |
| Timeout | Duration | When the reply stream is closed by the requester |
| Payload and encoding | Optional | A query can carry a request body, so queries work as RPC calls |
| Parameters | `;`-separated list in the selector | Application-defined filters |

Queries give three robotics patterns without extra middleware: **commands with replies** (robot queryable replies with acceptance, then progress), **remote state reads** (ask a robot or a storage for its latest state), and **historical lookups** (ask a storage for stored samples).

#### Liveliness and Presence

A **liveliness token** is declared on a key expression and is automatically withdrawn when the declaring session closes or its connection is lost. A liveliness subscriber sees `PUT` samples when tokens appear and `DELETE` samples when they vanish, and a liveliness `get` lists the tokens currently alive. This provides presence detection comparable to a Last Will in other protocols, driven by the transport's lease mechanism rather than an application message. Detection time depends on the configured lease and keep-alive settings, so tune them for your link quality.

#### Data at Rest: Storages

The **storage manager** plugin, loaded into a router, subscribes to key expressions, stores incoming samples in a **volume** (backend), and answers queries on those keys as a queryable. Memory and filesystem volumes are simple, and RocksDB, InfluxDB, and S3 backends exist as separate plugins. A storage declared **complete** advertises that it holds every value for its key expression, which lets `AllComplete` queries target it. Storages on different routers covering the same key expressions can run **replication** (alignment), which reconciles differences using timestamps and digests. The result is eventually consistent, and conflicting writes resolve by last-write-wins on timestamp. Replication options differ across versions, so check the plugin documentation.

### Delivery Semantics and QoS

Zenoh's delivery model differs from brokered queue protocols, so state the guarantees explicitly in a design:

| Question | Zenoh Behavior |
| --- | --- |
| Does a put get an application-level acknowledgment? | No. Use a query and reply when acknowledgment is required. |
| Are messages queued for offline subscribers? | Not by the core pub/sub path. Use storages, or caches in advanced publishers, for late joiners. |
| Is ordering preserved? | Samples from one publisher on one key at one priority arrive in order over reliable links. There is no global ordering across publishers or keys. |
| Can messages be lost? | Yes, notably under `Drop` congestion control, with best-effort delivery, or when a link fails mid-transfer. |
| Can duplicates occur? | Possible during recovery or multi-path delivery, so keep handlers idempotent and carry sequence numbers or IDs. |

**Advanced publishers and subscribers** (in `zenoh-ext`) add optional reliability components: components for reliable publishing with retransmissions, plus cache, history retrieval for late joiners, and sample-miss detection. They rely on sequence numbers per publisher and on queries to fetch missed samples, and some of their APIs are marked unstable in certain releases. [lib](https://lib.rs/crates/zenoh)

**Delivered-sample cache pattern.** A publisher for low-rate state keeps a bounded cache. A new subscriber queries it for the last $N$ samples, then switches to live samples. This is the Zenoh analogue of retained messages or transient-local durability, but history depth and retention are configured per publisher, not globally per topic.

### Routing and Topology

Zenoh routers exchange **declarations** (who subscribes or serves which key expressions) and route data along paths to interested parties, using link-state information to compute loop-free forwarding trees between routers.

**Why routed topologies scale better than full meshes.** If $n$ peers connect directly to each other, the link count is:

$$L_{mesh} = \frac{n(n-1)}{2}$$

whereas a client-to-router star needs $L_{star} = n$ links. With $n = 100$, the mesh needs $4950$ links and the star needs $100$. Peer-to-peer meshes suit a small LAN or a single robot, while clients and routers suit sites, fleets, and the WAN.

```mermaid
flowchart LR
    subgraph Robot["Robot: peer sessions with shared memory"]
        N1["Perception node"] --- N2["Planner node"]
    end
    subgraph Site["Site tier"]
        SR["Site router"]
        SS[("Site storage")]
    end
    subgraph Cloud["Cloud tier"]
        CR1["Cloud router A"]
        CR2["Cloud router B"]
        CS[("Time-series and object storage")]
        API["Dashboards and services"]
    end
    N2 -->|"client or peer link"| SR
    SR --- SS
    SR <-->|"TLS uplink"| CR1
    SR -.->|"failover endpoint"| CR2
    CR1 --- CR2
    CR1 --- CS
    CR1 --- API
```

**Routing design guidance**

- Use **peer mode** for processes that share a host or a LAN segment and benefit from direct paths.
- Use **client mode** for devices that should not carry routing state (microcontrollers, browsers, robots on unstable links). Each client talks to one or more routers.
- Use **routers** as site and cloud aggregation points, and connect routers to each other with explicit `connect` endpoints.
- Avoid wide `**` subscriptions at the cloud tier, because every matching sample from every site is delivered there.
- Configure more than one uplink endpoint so a robot or site router can fail over when a cloud router is unavailable.
- Peer routing modes and gossip behavior are configurable and have changed across versions, so verify the options in the default configuration file of your release.

### Data Fabric Architecture

A reference fabric has three tiers, with autonomy at each one:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 430" width="100%" role="img" aria-label="Zenoh Edge-to-Cloud Fabric (svg_diagram)" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Zenoh Edge-to-Cloud Fabric (svg_diagram)</title>
<rect width="800" height="430" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a202c">Zenoh Edge-to-Cloud Fabric (svg_diagram)</text>
<rect x="10" y="50" width="200" height="270" rx="10" fill="none" stroke="#718096" stroke-dasharray="6 4" />
<text x="22" y="70" fill="#4a5568" font-size="12">Robots and devices</text>
<rect x="25" y="85" width="170" height="55" rx="6" fill="#e6f4ea" stroke="#4a5568" />
<text x="110" y="108" text-anchor="middle" fill="#1a202c">Robot r041</text>
<text x="110" y="126" text-anchor="middle" font-size="11" fill="#1a202c">peer sessions + shared memory</text>
<rect x="25" y="155" width="170" height="55" rx="6" fill="#e6f4ea" stroke="#4a5568" />
<text x="110" y="178" text-anchor="middle" fill="#1a202c">Robot r042</text>
<text x="110" y="196" text-anchor="middle" font-size="11" fill="#1a202c">client session over Wi-Fi</text>
<rect x="25" y="225" width="170" height="55" rx="6" fill="#e6f4ea" stroke="#4a5568" />
<text x="110" y="248" text-anchor="middle" fill="#1a202c">Sensor MCU</text>
<text x="110" y="266" text-anchor="middle" font-size="11" fill="#1a202c">zenoh-pico client</text>
<rect x="255" y="105" width="150" height="140" rx="8" fill="#e3edf9" stroke="#4a5568" />
<text x="330" y="135" text-anchor="middle" font-weight="bold" fill="#1a202c">Site Router</text>
<text x="330" y="157" text-anchor="middle" font-size="12" fill="#1a202c">TLS, ACLs</text>
<text x="330" y="177" text-anchor="middle" font-size="12" fill="#1a202c">downsampling</text>
<text x="330" y="197" text-anchor="middle" font-size="12" fill="#1a202c">storage manager</text>
<text x="330" y="217" text-anchor="middle" font-size="12" fill="#1a202c">keeps plant running</text>
<line x1="195" y1="112" x2="255" y2="150" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arrZ)" marker-end="url(#arrZ)" />
<line x1="195" y1="182" x2="255" y2="175" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arrZ)" marker-end="url(#arrZ)" />
<line x1="195" y1="252" x2="255" y2="205" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arrZ)" marker-end="url(#arrZ)" />
<rect x="460" y="105" width="150" height="140" rx="8" fill="#fdf1e3" stroke="#4a5568" />
<text x="535" y="135" text-anchor="middle" font-weight="bold" fill="#1a202c">Cloud Routers</text>
<text x="535" y="157" text-anchor="middle" font-size="12" fill="#1a202c">2 or more nodes</text>
<text x="535" y="177" text-anchor="middle" font-size="12" fill="#1a202c">multi-site routing</text>
<text x="535" y="197" text-anchor="middle" font-size="12" fill="#1a202c">replicated storages</text>
<text x="535" y="217" text-anchor="middle" font-size="12" fill="#1a202c">failover endpoints</text>
<line x1="405" y1="175" x2="460" y2="175" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arrZ)" marker-end="url(#arrZ)" />
<text x="432" y="165" text-anchor="middle" font-size="11" fill="#1a202c">TLS</text>
<rect x="655" y="85" width="135" height="55" rx="6" fill="#f3e8fa" stroke="#4a5568" />
<text x="722" y="117" text-anchor="middle" fill="#1a202c">Fleet manager</text>
<rect x="655" y="155" width="135" height="55" rx="6" fill="#f3e8fa" stroke="#4a5568" />
<text x="722" y="178" text-anchor="middle" fill="#1a202c">Storage backends</text>
<text x="722" y="196" text-anchor="middle" font-size="11" fill="#1a202c">time series, objects</text>
<rect x="655" y="225" width="135" height="55" rx="6" fill="#f3e8fa" stroke="#4a5568" />
<text x="722" y="248" text-anchor="middle" fill="#1a202c">Dashboards</text>
<text x="722" y="266" text-anchor="middle" font-size="11" fill="#1a202c">WebSocket or REST</text>
<line x1="610" y1="150" x2="655" y2="112" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arrZ)" marker-end="url(#arrZ)" />
<line x1="610" y1="175" x2="655" y2="182" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arrZ)" marker-end="url(#arrZ)" />
<line x1="610" y1="200" x2="655" y2="252" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arrZ)" marker-end="url(#arrZ)" />
<text x="400" y="355" text-anchor="middle" font-size="12" fill="#1a202c">Robots and routers dial out only. Declarations flow upward, data flows only toward matching subscribers.</text>
<text x="400" y="375" text-anchor="middle" font-size="12" fill="#1a202c">Uplink policy: state and events full rate, telemetry downsampled, bulk data by reference.</text>
<text x="400" y="395" text-anchor="middle" font-size="12" fill="#1a202c">Commands travel as queries with replies and a timeout. Safety functions stay off this path.</text>
</svg>

**Key Points**

- Local peers and the site router keep the plant operating when the uplink is down. The cloud sees gaps, which storages and caches can later fill.
- Only clients and routers dial outward, so robots need no inbound ports.
- Policy (ACLs, downsampling, priorities) is enforced at tier boundaries, which are the site routers.

#### Fabric Patterns

| Pattern | Mechanism | Robotics Example |
| --- | --- | --- |
| Local-first | Peer sessions and shared memory on the robot; routers only for off-robot traffic | Perception to planner traffic never leaves the robot |
| Selective uplink | ACLs plus downsampling on the site router | Pose at full rate on site, 1 Hz to the cloud |
| Command as query | Queryable on the robot, `get` with payload and timeout | "Go to dock A" with accept, progress, and done replies |
| Presence | Liveliness tokens on `.../alive` | Fleet manager shows robots online or offline |
| Last-known state | Storage on site routers for `.../state` keys | Dashboard reads current state with one query |
| Late-joiner catch-up | Advanced publisher cache or storage query | A new analytics service backfills recent events |
| Query the edge | Cloud `get` on `acme/site1/**` routed to the site | On-demand diagnostics from a specific robot |
| Replicate to cloud | Cloud storage subscribes to site key expressions | Long-term retention and analytics |
| Legacy bridging | `zenoh-bridge-ros2dds`, `zenoh-bridge-mqtt` | Existing ROS 2 DDS robots and MQTT sensors join the fabric |
| Browser access | Remote API plugin (WebSocket) or REST plugin | Web dashboards without a custom gateway |

#### Namespace Design

A stable namespace keeps ACLs, storages, downsampling rules, and bridges simple:

```text
{org}/{site}/{asset_class}/{asset_id}/{category}/{stream}
acme/site1/amr/r042/telemetry/pose
acme/site1/amr/r042/state
acme/site1/amr/r042/event/fault
acme/site1/amr/r042/cmd/mission
acme/site1/amr/r042/cfg
acme/site1/amr/r042/alive
```

| Message Class | Key Suffix | Primitive | Notes |
| --- | --- | --- | --- |
| High-rate telemetry | `telemetry/*` | Publisher, `Drop`, `Data` priority | Latest value matters, loss tolerated |
| State snapshot | `state` | Publisher plus storage | Low rate, queried by dashboards |
| Events and alarms | `event/*` | Publisher, `Block` or recovery-enabled advanced publisher, higher priority | Carry unique event IDs for deduplication |
| Commands | `cmd/*` | Queryable and `get` | Include command ID, deadline, and idempotency handling |
| Desired configuration | `cfg` | Publisher plus storage | New robots query the latest value at startup |
| Presence | `alive` | Liveliness token | Replaces periodic heartbeat messages |
| Bulk reference | `blob/ref` | Publisher | Carries an object key or URL, not the data |

**Design guidelines**

- Put the asset identifier in the key so ACL subjects (certificate common names) map directly onto key prefixes.
- Keep the data category as its own chunk so permissions, QoS, and downsampling can be assigned per class.
- Avoid unbounded values (timestamps, request UUIDs) in key expressions for data streams, because each distinct key can create declaration and routing state. Carry such values in the payload or attachment.
- Reserve `@`-prefixed chunks for infrastructure keys, since wildcards never match them.
- Use lowercase ASCII and a schema version in the payload or encoding.

### Configuration

Zenoh nodes are configured with a JSON5 file passed to `zenohd -c` or loaded by client libraries. Option names and defaults may vary across versions, so treat the following as templates and validate them against the default configuration file shipped with your release.

#### Robot Client

```json5
{
  mode: "client",
  connect: {
    endpoints: [
      "tls/site-router.plant1.example.com:7447",
      "tls/cloud-router.example.com:7447"
    ],
    retry: { period_init_ms: 1000, period_max_ms: 16000, period_increase_factor: 2 }
  },
  scouting: { multicast: { enabled: false } },
  transport: {
    link: {
      tls: {
        root_ca_certificate: "/etc/robot/ca.pem",
        connect_private_key: "/etc/robot/r042.key",
        connect_certificate: "/etc/robot/r042.pem"
      }
    }
  }
}
```

#### Site Router

```json5
{
  mode: "router",
  listen: { endpoints: ["tls/[::]:7447"] },
  connect: { endpoints: ["tls/cloud-router.example.com:7447"] },
  scouting: { multicast: { enabled: false }, gossip: { enabled: true } },
  timestamping: { enabled: true },
  transport: {
    link: {
      tls: {
        root_ca_certificate: "/etc/zenoh/ca.pem",
        listen_private_key: "/etc/zenoh/site-router.key",
        listen_certificate: "/etc/zenoh/site-router.pem",
        connect_private_key: "/etc/zenoh/site-router.key",
        connect_certificate: "/etc/zenoh/site-router.pem",
        enable_mtls: true
      }
    }
  },
  plugins: {
    rest: { http_port: 8000 },
    storage_manager: {
      storages: {
        robot_state: {
          key_expr: "acme/site1/amr/*/state",
          volume: "memory",
          complete: "true"
        }
      }
    }
  }
}
```

The REST plugin exposes the fabric over HTTP and should be bound to an administrative network, protected by TLS, or disabled in production.

#### Router Command Line

```bash
# Run a router with a configuration file
zenohd -c /etc/zenoh/site-router.json5

# Quick local test: router with multicast scouting off and the REST plugin on
zenohd --no-multicast-scouting --rest-http-port 8000
```

### Security

| Threat | Mitigation |
| --- | --- |
| Eavesdropping or tampering | TLS (or QUIC with TLS) on every WAN link, with certificate validation |
| Device impersonation | Mutual TLS with one certificate per robot, keys in a TPM or secure element where available |
| Over-broad access | Access control rules by subject (certificate common name, username, interface) and key expression, with default deny |
| Reaching the fabric from untrusted networks | Expose only routers, never robots, and place them behind firewalls or load balancers |
| Resource exhaustion | Limits on sessions, query rates, and message sizes at routers; downsampling at tier boundaries |
| Untrusted intermediate routers | Payload-level signing or encryption (for example JWS or COSE) for sensitive commands |
| Credential lifecycle | Automated enrollment, short-lived certificates, and revocation procedures |
| Management exposure | Restrict the REST plugin and admin space access to administrative networks |

**Access control sketch.** An access-control block defines **rules** (message types, flows, permission, key expressions), **subjects** (who the rule applies to), and **policies** (which rules apply to which subjects). **Flows** are relative to the node enforcing the rule: `ingress` means messages arriving from the subject, and `egress` means messages sent toward it. Verify the exact schema and semantics for your release, and test every rule with both permitted and forbidden operations.

```json5
access_control: {
  enabled: true,
  default_permission: "deny",
  rules: [
    { id: "robot_publish", permission: "allow", flows: ["ingress"],
      messages: ["put", "liveliness_token"],
      key_exprs: ["acme/site1/amr/r042/telemetry/**",
                  "acme/site1/amr/r042/state",
                  "acme/site1/amr/r042/event/**",
                  "acme/site1/amr/r042/alive"] },
    { id: "robot_serve_cmd", permission: "allow", flows: ["ingress"],
      messages: ["declare_queryable", "reply"],
      key_exprs: ["acme/site1/amr/r042/cmd/**"] },
    { id: "robot_receive_cmd", permission: "allow", flows: ["egress"],
      messages: ["query"],
      key_exprs: ["acme/site1/amr/r042/cmd/**"] },
    { id: "robot_cfg", permission: "allow", flows: ["ingress"],
      messages: ["declare_subscriber"],
      key_exprs: ["acme/site1/amr/r042/cfg"] },
    { id: "robot_cfg_delivery", permission: "allow", flows: ["egress"],
      messages: ["put"],
      key_exprs: ["acme/site1/amr/r042/cfg"] }
  ],
  subjects: [ { id: "robot_r042", cert_common_names: ["r042"] } ],
  policies: [
    { rules: ["robot_publish", "robot_serve_cmd", "robot_receive_cmd",
              "robot_cfg", "robot_cfg_delivery"],
      subjects: ["robot_r042"] }
  ]
}
```

Each additional robot needs its own subject and rules, or a templating step in your provisioning tool.

### Bandwidth Shaping Across the WAN

Uplinks to the cloud are narrower and costlier than on-site links. Four mechanisms shape traffic:

- **Downsampling**: a router rule limits the rate of samples for a key expression on a given interface and flow. The WAN-facing router can pass only a fraction of a high-rate stream to the cloud.
- **Priorities**: alarms and commands use a higher priority than telemetry and bulk data, so they are not stuck behind them on a shared link.
- **Congestion control**: `Drop` for streams where freshness beats completeness, `Block` where data must not be skipped.
- **Compression and batching**: optional LZ4 compression on links, plus transport batching that amortizes per-message overhead. Batching adds a small latency, and the `express` option bypasses it for latency-critical messages.

```json5
downsampling: [
  { id: "uplink_limits",
    flows: ["egress"],
    messages: ["put"],
    interfaces: ["eth1"],
    rules: [
      { key_expr: "acme/site1/amr/*/telemetry/pose", freq: 2.0 },
      { key_expr: "acme/site1/amr/*/telemetry/imu", freq: 1.0 }
    ] }
]
```

**Worked example: uplink bandwidth**

With $N$ robots publishing a stream at rate $r$ with payload $p$ bytes and effective per-message overhead $h$ bytes, the uplink load is:

$$B = N \cdot r \cdot (p + h)$$

The per-message overhead $h$ below is an **illustrative assumption** that includes headers and batching effects, not a measured Zenoh figure. Measure on your own links.

**Example**

$N = 50$ robots, pose payload $p = 48$ bytes, assumed $h = 16$ bytes.

```text
Raw stream at 50 Hz:        50 * 50 * (48 + 16) = 160,000 B/s  (about 1.28 Mbit/s)
Downsampled to 2 Hz uplink: 50 *  2 * (48 + 16) =   6,400 B/s  (about 51.2 kbit/s)
Reduction factor:           160,000 / 6,400      = 25x
```

**Output**

```text
Uplink load drops from roughly 1.28 Mbit/s to roughly 51.2 kbit/s at the Zenoh layer.
```

These figures exclude TCP, TLS, and IP overhead. When payloads are small, lower-layer overhead can exceed the application overhead.

### Client Implementation

#### Robot Agent (Python)

The agent publishes telemetry with drop-on-congestion, declares presence, serves commands as a queryable, and listens for desired configuration. Python API names follow the 1.x bindings, and details may vary by version.

```python
#!/usr/bin/env python3
"""Robot-side Zenoh agent: telemetry, presence, command queryable, config."""
import json
import time

import zenoh

ROBOT_ID = "r042"
BASE = f"acme/site1/amr/{ROBOT_ID}"

command_results = {}  # command id -> cached reply (bound this cache in production)


def execute(cmd):
    # Hand the command to the robot application and return quickly.
    return {"id": cmd["id"], "status": "accepted"}


def on_command(query):
    try:
        raw = query.payload.to_string() if query.payload is not None else ""
        cmd = json.loads(raw)
        cmd_id = cmd["id"]
    except (ValueError, KeyError, TypeError):
        query.reply_err(json.dumps({"error": "malformed command"}))
        return
    if cmd_id not in command_results:  # retried queries must not re-execute
        command_results[cmd_id] = execute(cmd)
    query.reply(query.key_expr, json.dumps(command_results[cmd_id]))


def on_config(sample):
    try:
        cfg = json.loads(sample.payload.to_string())
    except ValueError:
        return
    print("desired config:", cfg)


def main():
    conf = zenoh.Config.from_file("/etc/robot/zenoh-client.json5")
    session = zenoh.open(conf)

    token = session.liveliness().declare_token(f"{BASE}/alive")
    queryable = session.declare_queryable(f"{BASE}/cmd/**", on_command)
    cfg_sub = session.declare_subscriber(f"{BASE}/cfg", on_config)
    pose_pub = session.declare_publisher(
        f"{BASE}/telemetry/pose",
        encoding=zenoh.Encoding.APPLICATION_JSON,
        congestion_control=zenoh.CongestionControl.DROP,
        priority=zenoh.Priority.DATA,
    )

    seq = 0
    try:
        while True:
            seq += 1
            sample = {"v": 1, "seq": seq, "t_ns": time.time_ns(),
                      "x": 12.41, "y": -3.07, "yaw": 1.571}
            pose_pub.put(json.dumps(sample))
            time.sleep(0.2)
    finally:
        token.undeclare()      # presence ends cleanly
        cfg_sub.undeclare()
        queryable.undeclare()
        session.close()


if __name__ == "__main__":
    main()
```

#### Fleet Controller (Python)

```python
import json
import uuid

import zenoh


def send_goto(session, robot_id, target, timeout_s=5.0):
    cmd = {"id": str(uuid.uuid4()), "type": "goto", "target": target}
    replies = session.get(
        f"acme/site1/amr/{robot_id}/cmd/mission",
        payload=json.dumps(cmd),
        timeout=timeout_s,
    )
    for reply in replies:
        if reply.ok is not None:
            return json.loads(reply.ok.payload.to_string())
        print("robot error:", reply.err.payload.to_string())
    return None  # no queryable answered before the timeout


def monitor_fleet(session):
    def on_pose(sample):
        print(sample.key_expr, sample.payload.to_string())

    def on_presence(sample):
        robot = str(sample.key_expr).split("/")[3]
        alive = sample.kind == zenoh.SampleKind.PUT
        print(f"{robot} {'online' if alive else 'offline'}")

    pose_sub = session.declare_subscriber("acme/site1/amr/*/telemetry/pose", on_pose)
    live_sub = session.liveliness().declare_subscriber(
        "acme/site1/amr/*/alive", on_presence, history=True)
    return pose_sub, live_sub  # keep references so the subscribers stay alive
```

The controller must apply its own policy on `None` (retry, mark the robot unreachable, or escalate), and the robot must treat a repeated command ID as a duplicate.

#### Rust Publisher and Subscriber

```rust
use zenoh::qos::{CongestionControl, Priority};

#[tokio::main]
async fn main() {
    let session = zenoh::open(zenoh::Config::default()).await.unwrap();

    let publisher = session
        .declare_publisher("acme/site1/amr/r042/telemetry/pose")
        .congestion_control(CongestionControl::Drop)
        .priority(Priority::Data)
        .await
        .unwrap();
    publisher.put("{\"x\":12.41,\"y\":-3.07}").await.unwrap();

    let subscriber = session
        .declare_subscriber("acme/site1/amr/*/telemetry/**")
        .await
        .unwrap();
    while let Ok(sample) = subscriber.recv_async().await {
        println!(
            "{} -> {}",
            sample.key_expr(),
            sample.payload().try_to_string().unwrap_or_default()
        );
    }
}
```

#### Microcontroller Client (Zenoh-Pico, C)

Zenoh-Pico exposes a C API for client (and optionally peer) operation. Function names below follow the 1.x C API, and the available transports and features depend on compile-time flags and the target platform.

```c
#include <zenoh-pico.h>

int main(void) {
    z_owned_config_t config;
    z_config_default(&config);
    zp_config_insert(z_loan_mut(config), Z_CONFIG_MODE_KEY, "client");
    zp_config_insert(z_loan_mut(config), Z_CONFIG_CONNECT_KEY, "tcp/192.168.1.10:7447");

    z_owned_session_t session;
    if (z_open(&session, z_move(config), NULL) < 0) {
        return 1;  // retry with backoff in real firmware
    }
    // Pico needs background tasks for reading and for lease keep-alive.
    zp_start_read_task(z_loan_mut(session), NULL);
    zp_start_lease_task(z_loan_mut(session), NULL);

    z_view_keyexpr_t ke;
    z_view_keyexpr_from_str(&ke, "acme/site1/amr/r042/telemetry/temp");
    z_owned_bytes_t payload;
    z_bytes_copy_from_str(&payload, "{\"c\":36.5}");
    z_put(z_loan(session), z_loan(ke), z_move(payload), NULL);

    zp_stop_read_task(z_loan_mut(session));
    zp_stop_lease_task(z_loan_mut(session));
    z_drop(z_move(session));
    return 0;
}
```

#### Command-Line Checks

```bash
# From the zenoh repository examples, built with cargo:
z_sub -k 'acme/site1/amr/*/telemetry/**'
z_get -s 'acme/site1/amr/r042/state'

# Through the REST plugin on a router:
curl 'http://localhost:8000/acme/site1/amr/r042/state'
curl -X PUT -H 'content-type: application/json' -d '{"mode":"idle"}' \
  'http://localhost:8000/acme/site1/amr/r042/cfg'
```

**Output**

```text
>> [Subscriber] Received PUT ('acme/site1/amr/r042/telemetry/pose': '{"x":12.41,"y":-3.07}')
```

The output format is illustrative and varies by example version.

### Command and Control Patterns

#### Command as Query

```mermaid
sequenceDiagram
    participant C as Fleet manager
    participant R as Cloud router
    participant S as Site router
    participant B as Robot r042 queryable
    C->>R: GET cmd/mission with payload
    R->>S: route query
    S->>B: forward query
    B-->>S: REPLY accepted
    S-->>R: REPLY accepted
    R-->>C: REPLY accepted
    B-->>C: later replies carry progress
    Note over C,B: Reply stream ends at finalization or when the timeout fires
```

- The query payload carries the command ID, parameters, and a deadline.
- The robot replies immediately with acceptance, then optionally streams progress replies while the query remains open. Long-running missions should not depend on one open query, so use events on a separate key for completion and let the query end after acceptance.
- A timeout on the requester means "unknown", not "failed". The robot may have executed the command, so the requester retries with the same command ID, and the robot deduplicates.
- Never route emergency-stop or safety-rated functions through the fabric.

#### Desired and Reported State

- The controller writes **desired** configuration to `.../cfg`, and a storage on the site router keeps the latest value.
- The robot queries `.../cfg` at startup and subscribes for changes, then publishes **reported** state to `.../state`, which another storage retains.
- A reconciler compares the two. Both live in storages, so a restarted robot or controller recovers its view with one query.

### Integration

#### ROS 2 with rmw_zenoh

`rmw_zenoh_cpp` implements the ROS 2 middleware abstraction layer (RMW) on top of Zenoh. Select it with the `RMW_IMPLEMENTATION` environment variable. ROS 2 normally uses DDS (a brokerless, data-centric standard using multicast discovery on a LAN), and the Zenoh-based RMW replaces that transport so ROS 2 graphs can span networks where multicast is unavailable.

```bash
export RMW_IMPLEMENTATION=rmw_zenoh_cpp
ros2 run rmw_zenoh_cpp rmw_zenohd        # start the Zenoh router used for discovery
ros2 run demo_nodes_cpp talker
```

**Design notes for rmw_zenoh**

- Each ROS 2 entity maps onto Zenoh publishers, subscribers, and queryables with key expressions derived from the domain ID, topic name, and type information. Graph discovery uses liveliness tokens under a reserved namespace.
- The default setup expects a local router for discovery while data can still flow directly between peers. Router and session settings are supplied through configuration files referenced by environment variables, such as `ZENOH_ROUTER_CONFIG_URI` and `ZENOH_SESSION_CONFIG_URI`. Variable names and defaults may vary across ROS 2 distributions.
- To span sites, configure session endpoints to connect to a site router, and connect site routers to a cloud router. Apply ACLs and downsampling at the routers to keep chatty ROS topics (TF, point clouds, camera images) from saturating the WAN.

#### DDS Bridge

`zenoh-bridge-ros2dds` connects robots that keep a DDS-based RMW to the Zenoh fabric. It discovers ROS 2 topics, services, and actions on the local DDS domain and republishes them as Zenoh traffic, with allow and deny lists, namespace prefixing, and per-topic maximum frequencies.

```json5
// Illustrative bridge configuration; verify option names for your bridge version
{
  plugins: {
    ros2dds: {
      namespace: "/r042",
      allow: {
        publishers: ["/pose", "/battery_state"],
        subscribers: ["/mission_request"],
        service_servers: [],
        service_clients: []
      },
      pub_max_frequencies: ["/pose=2"]
    }
  },
  mode: "client",
  connect: { endpoints: ["tls/site-router.plant1.example.com:7447"] }
}
```

Forward only what must leave the robot, and never bridge high-rate sensor streams across the WAN without downsampling.

#### MQTT Bridge

`zenoh-bridge-mqtt` lets MQTT clients connect to the bridge as if it were a broker and maps MQTT topics onto Zenoh key expressions (topic levels map to chunks, `+` to `*`, and `#` to `**` in subscriptions). This provides a migration path for existing MQTT devices. MQTT-specific semantics such as retained messages, persistent sessions, QoS 2, and Last Will do not map one-to-one onto Zenoh behavior, so test the semantics you depend on.

#### Web and Services

- The **remote API plugin** and `zenoh-ts` provide WebSocket access for browser dashboards.
- The **REST plugin** gives scripts and legacy services `GET`, `PUT`, and `DELETE` access to the fabric.
- **Storage backends** feed time-series and object stores, so analytics systems read through queries or dedicated backends instead of custom ingestion code.

#### Shared Memory and Zero-Copy

On a single host, Zenoh can pass large payloads through shared memory so that publisher and subscriber processes exchange buffer references instead of copying bytes. This reduces CPU and latency for images and point clouds between local processes. Enable the shared-memory feature at build time where required, and expect that remote subscribers still receive a serialized copy over the network.

#### Zenoh-Flow

Zenoh-Flow is a separate framework for describing computation as data-flow graphs (sources, operators, and sinks) whose nodes can be deployed across edge and cloud and communicate through Zenoh. It targets pipelines such as sensor preprocessing at the edge feeding inference in the cloud.

### Resilience

#### Reconnect Behavior

Clients and routers retry failed connections with configurable intervals. Use exponential backoff with full jitter when you implement your own reconnect loop, so a site-wide outage does not end in a connection storm:

$$t_k = \text{Uniform}\left(0,\; \min\left(t_{max},\; t_0 \cdot 2^{k}\right)\right)$$

where $k$ is the attempt number, $t_0$ the base delay, and $t_{max}$ the cap.

#### Operational Rules

- **Multiple uplink endpoints** at robots and site routers prevent a single cloud router from being a point of failure.
- **Local autonomy**: robots and site nodes must remain safe and useful with the uplink down. Local peers and the site router continue to exchange data, and the cloud catches up on stored state afterward.
- **Gap handling**: lost telemetry is not replayed by default. Consumers use sequence numbers to detect gaps, and events that must not be lost use recovery-enabled advanced publishers or are written to a durable local store and republished.
- **Storage alignment** reconciles storages after partitions using timestamps. Concurrent writes to the same key resolve by last-write-wins, so give each logical writer a distinct key to avoid silent overwrites.
- **Clock quality**: HLC timestamps tolerate modest drift, but heavy drift or a node with a far-future clock can distort last-write-wins. Keep nodes synchronized with NTP or PTP and consider rejecting timestamps beyond a drift bound where the configuration supports it.
- **Router capacity**: size router memory for declaration state. Very large numbers of distinct key expressions increase routing state.
- **Large data**: publish a reference (object key or URL) over Zenoh and move bulk data over object storage or a streaming transport.

### Observability and Testing

**Introspection**

- Zenoh routers expose an **admin space** under reserved `@`-prefixed keys that can be queried for router information, links, and declarations. Its layout varies by version, so inspect it with a wildcard `get` from an authorized session.
- Track connected sessions and links, router CPU and memory, per-link bandwidth, query rates and timeouts, storage sizes, and replication lag.
- Propagate a trace ID in the sample attachment or payload from the origin through every hop, and log key expression, timestamp, and sequence number.

**Latency measurement**

- One-way latency using a source timestamp needs synchronized clocks: $L = t_{recv} - t_{src}$.
- Without clock synchronization, echo a message through the fabric from a single session and measure round-trip time. Approximating one-way latency as $RTT/2$ assumes a symmetric path.

**Fault injection**

```bash
# Add 100 ms delay with 20 ms jitter and 2% loss to the uplink interface
sudo tc qdisc add dev eth1 root netem delay 100ms 20ms loss 2%

# Remove the emulation
sudo tc qdisc del dev eth1 root
```

**Testing checklist**

- Cut the uplink and verify that on-site publishers, subscribers, queries, and storages keep working, then restore it and verify reconnection and storage alignment.
- Kill a robot process without a clean shutdown and verify that the liveliness token disappears within the expected time.
- Verify that commands retried after a timeout are deduplicated by the robot.
- Verify ACLs by attempting forbidden puts, subscriptions, queries, and queryable declarations from each identity.
- Verify that downsampling rules limit the uplink rate while on-site consumers still receive full-rate data.
- Verify that a late-joining subscriber retrieves cached or stored history before consuming live data.
- Run a reconnect storm at the expected fleet size.
- Verify behavior when two writers update the same key concurrently.

### Common Pitfalls

- **Assuming broker semantics**: expecting per-subscriber offline queues or application acknowledgments from pub/sub, which Zenoh's core path does not provide.
- **Full peer meshes at scale**: letting hundreds of peers connect directly instead of using clients and routers.
- **Relying on multicast scouting across sites**: multicast does not cross routed networks, so static `connect` endpoints are required.
- **Subscribing to `**` in the cloud** without downsampling or ACL limits, which pulls every site's full-rate traffic across the WAN.
- **Unbounded key cardinality**: putting timestamps or request IDs in keys, which multiplies routing and declaration state.
- **Treating a query timeout as failure** and re-sending a non-idempotent command.
- **Last-write-wins surprises**: multiple writers on one key, or unsynchronized clocks, silently overwriting newer data.
- **Unstable API reliance**: building on advanced publisher or subscriber APIs, or plugin options, without pinning versions.
- **Leaving the REST plugin and admin space reachable** from untrusted networks.
- **Skipping TLS or ACLs** on the assumption that the plant network is trusted.
- **Sending bulk sensor data over the WAN** instead of references plus object storage.
- **Placing safety functions on the fabric**, which offers no bounded latency.
- **Single cloud router** without failover endpoints.

**Conclusion**

Zenoh provides a single key-addressed model for pub/sub, queries, storage, and presence, and it spans microcontrollers, robots, sites, and cloud services. A robust edge-to-cloud design combines these elements:

- A hierarchical key namespace aligned with identities, ACLs, storages, and downsampling rules.
- Peer sessions and shared memory on the robot, clients and routers off the robot, and multiple failover endpoints toward the cloud.
- Telemetry as `Drop` publishers, commands as queries with idempotent handlers, presence as liveliness tokens, and last-known state in storages.
- Mutual TLS identities, default-deny access control, and downsampling and priorities enforced at site routers.
- Bridges for existing ROS 2 DDS and MQTT systems, with explicit awareness of the semantic differences.
- Monitoring of links, query timeouts, storage replication, and clock quality.

Keep real-time control and safety functions off the fabric, and move bulk data to transports suited to it.

**Related Topics**

- Zenoh protocol internals: scouting, link-state routing, interest and declaration propagation
- Key expression algebra: intersection, inclusion, and canonical forms
- Advanced publishers and subscribers: caching, recovery, and miss detection
- Storage replication and alignment with hybrid logical clocks
- Zenoh access control, TLS, and certificate lifecycle for robot fleets
- Zenoh-Pico on FreeRTOS, Zephyr, and ESP32 targets
- rmw_zenoh configuration and ROS 2 multi-site deployments
- zenoh-bridge-ros2dds filtering and namespace strategies
- Zenoh shared memory and zero-copy pipelines for perception data
- Zenoh-Flow data-flow deployment across edge and cloud
- MQTT, AMQP, DDS, and Kafka coexistence with a Zenoh fabric
- Time-series and object-store backends for fleet telemetry
- Digital twin and device-shadow patterns on key-addressed storage
- Network emulation and chaos testing for edge-to-cloud links
## Zenoh Protocol


### Overview

**Eclipse Zenoh** (Zero Overhead Network Protocol) is an open-source protocol and middleware that unifies **data in motion** (publish/subscribe), **data at rest** (storages), and **computation** (distributed queries and queryables). It is designed to run from microcontrollers to cloud back-ends, over lossy wireless links, WANs, and local buses, with a very small wire overhead and minimal discovery traffic.

In robotics and automation, Zenoh is relevant for three reasons:

1. It is the transport behind `rmw_zenoh`, a ROS 2 middleware (RMW) implementation. An RMW is the abstraction layer ROS 2 uses to plug in a communication backend such as DDS, the Data Distribution Service standard used by default in ROS 2.
2. It handles fleet-scale, multi-network topologies (robot to edge to cloud) without multicast discovery.
3. It offers one data model (key expressions) for telemetry, commands, configuration, and history.

**Key Points**

- Zenoh is **not** only pub/sub: it has first-class **queries** (request/reply with streaming replies) and **storages**.
- Addressing uses hierarchical **key expressions**, not topic names plus type-specific QoS matching.
- Nodes run as **router**, **peer**, or **client**, and routers form the backbone for large or WAN deployments.
- The wire protocol is binary, uses variable-length integers, supports batching and fragmentation, and has 8 priority levels.
- Reference implementation: Rust (`zenoh`). Bindings include C (`zenoh-c`), C++ (`zenoh-cpp`), Python (`eclipse-zenoh`), Kotlin/Java, and a C library for constrained devices (`zenoh-pico`).
- API names, defaults, and `unstable`-gated features differ between releases. Always consult the documentation and `DEFAULT_CONFIG.json5` for the version you deploy.

### Layered Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" font-family="sans-serif" font-size="13">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Zenoh Layered Architecture (svg_diagram)</text>
<rect x="40" y="40" width="560" height="52" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="320" y="62" text-anchor="middle" font-weight="bold">Application / ROS 2 (rmw_zenoh) / Bridges / Plugins</text>
<text x="320" y="80" text-anchor="middle">Publisher, Subscriber, Queryable, Get, Liveliness</text>
<rect x="40" y="104" width="560" height="52" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="320" y="126" text-anchor="middle" font-weight="bold">Zenoh Layer</text>
<text x="320" y="144" text-anchor="middle">PUT, DEL, QUERY, REPLY, ERR (payload, encoding, timestamp, attachment)</text>
<rect x="40" y="168" width="560" height="52" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="320" y="190" text-anchor="middle" font-weight="bold">Network Layer</text>
<text x="320" y="208" text-anchor="middle">DECLARE, PUSH, REQUEST, RESPONSE, INTEREST, key expression mapping</text>
<rect x="40" y="232" width="560" height="52" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="320" y="254" text-anchor="middle" font-weight="bold">Transport Layer</text>
<text x="320" y="272" text-anchor="middle">INIT, OPEN, FRAME, FRAGMENT, KEEP_ALIVE, JOIN, CLOSE (batching, priorities)</text>
<rect x="40" y="296" width="560" height="52" rx="6" fill="#f3e8ff" stroke="#6b21a8" />
<text x="320" y="318" text-anchor="middle" font-weight="bold">Links</text>
<text x="320" y="336" text-anchor="middle">TCP, UDP (unicast and multicast), QUIC, TLS, WebSocket, Unix socket, serial, shared memory</text>
</svg>

### Core Concepts

#### Session

Every Zenoh application opens a **session**. The session owns the configuration, the transport connections, and the declared entities (publishers, subscribers, queryables, liveliness tokens). Each session has a unique **ZenohId (ZID)**, a random 128-bit identifier that routers use to identify nodes.

#### Data Model

| Concept | Description |
| --- | --- |
| **Key expression** | Hierarchical string identifying data, e.g. `fleet/r1/arm/state` |
| **Sample** | A key expression, payload (bytes), encoding, kind (`PUT` or `DELETE`), timestamp, priority, and optional attachment |
| **Selector** | A key expression plus optional parameters, e.g. `fleet/*/battery?_time=[now(-1h)..now()]` |
| **Encoding** | A MIME-like tag, e.g. `application/json` or `application/cdr`, so receivers can decode the payload |
| **Attachment** | Out-of-band metadata sent alongside the payload, e.g. a sequence number or a trace id |

#### Operations

- **put / delete**: publish a value, or mark a key as deleted, on a key expression.
- **subscriber**: receives samples whose key expressions intersect its own.
- **get / queryable**: a `get` is sent to matching queryables, which stream zero or more replies back.
- **liveliness token**: presence information; its disappearance (crash or disconnect) is detected and notified.

### Key Expressions

A key expression is a `/`-separated list of **chunks**.

**Rules**

- No leading or trailing `/`, no empty chunks (so no `//`).
- The characters `?`, `#`, and a `$` not followed by `*` are forbidden.
- `*` matches exactly one chunk (non-empty, no `/`).
- `**` matches zero or more chunks and must be a chunk on its own.
- `$*` matches any substring (including empty) inside a chunk, e.g. `arm$*` matches `arm`, `arm1`, `arm_left`.
- Chunks beginning with `@` are **verbatim** chunks. Wildcards do not match them, so they must be written explicitly. Zenoh uses this for its admin space (`@/...`).
- Key expressions have a canonical form (e.g. `**/*` is rewritten to `*/**`). Zenoh APIs normalize or validate this for you.

**Relations**

- **Intersection**: two key expressions intersect if some concrete key matches both. `fleet/*/pose` intersects `fleet/r1/**`.
- **Inclusion**: A includes B if every key matched by B is matched by A. `fleet/**` includes `fleet/*/pose`.

**Example**

| Publisher key | Subscriber `fleet/*/pose` | Subscriber `fleet/**` | Subscriber `fleet/r1/*` |
| --- | --- | --- | --- |
| `fleet/r1/pose` | match | match | match |
| `fleet/r1/arm/pose` | no match | match | no match |
| `fleet/r2/pose` | match | match | no match |

#### Recommended Naming Scheme for Robotics

```text
<site>/<fleet>/<robot-id>/<subsystem>/<signal>
acme/warehouse1/amr-017/nav/pose
acme/warehouse1/amr-017/battery/state
acme/warehouse1/amr-017/cmd/velocity
acme/warehouse1/amr-017/config/<param>
```

This makes ACL rules, storages, and subscriptions trivially expressible. For example, `acme/warehouse1/*/battery/**` subscribes to a whole fleet's battery data.

### Network Topology and Roles

Zenoh nodes run in one of three modes:

| Mode | Role | Typical use |
| --- | --- | --- |
| **router** (`zenohd`) | Routes between peers, clients, and other routers; may host plugins and storages | Edge gateway, cloud backend, per-site hub |
| **peer** | Connects directly to other peers in a mesh and/or to routers | Processes on one machine or LAN |
| **client** | Connects to a single router or peer and delegates routing to it | Constrained or NATed devices, remote robots, `rmw_zenoh` nodes |

#### Discovery (Scouting)

- **Multicast scouting**: nodes send `SCOUT` messages to a multicast group (default `224.0.0.224:7446`) and respond with `HELLO`. This works on a LAN but not across most WAN or Wi-Fi-isolated setups.
- **Gossip scouting**: nodes share the locators of nodes they know about. This helps peers discover each other through a router without multicast.
- **Static configuration**: set `connect.endpoints` to explicit locators. This is the most predictable approach for production and is required when multicast is unavailable.

Default router listen port: `7447` (TCP).

#### Locators (Endpoints)

Format: `<protocol>/<address>[?<metadata>]`

```text
tcp/192.168.1.10:7447
udp/224.0.0.225:7447#iface=eth0
tls/robot-hub.example.com:7447
quic/10.0.0.5:7447
ws/10.0.0.5:7446
unixsock-stream//tmp/zenoh.sock
serial//dev/ttyUSB0#baudrate=115200
```

```mermaid
flowchart LR
    subgraph Site_A["Site A (LAN)"]
        RA["Router A (zenohd)"]
        P1["Peer: perception"]
        P2["Peer: planner"]
        P1 --- P2
        P1 --- RA
        P2 --- RA
    end
    subgraph Site_B["Site B (Wi-Fi robots)"]
        RB["Router B (zenohd)"]
        C1["Client: AMR-1"]
        C2["Client: AMR-2"]
        C1 --> RB
        C2 --> RB
    end
    subgraph Cloud
        RC["Cloud Router + Storage"]
    end
    RA --- RC
    RB --- RC
```

**Key Points**

- Routers use link-state style routing, so inter-router paths are computed instead of flooding.
- Clients create exactly one routing context (one connection), which keeps resource use low on constrained hardware.
- Peers can run in a peer-to-peer mesh. Larger meshes may be configured with different routing modes. Check the current documentation for the `routing` options of your release.

### Interaction Patterns

```mermaid
sequenceDiagram
    participant Pub as Publisher
    participant R as Router
    participant Sub as Subscriber
    participant Q as Queryable
    participant G as Getter

    Sub->>R: DECLARE_SUBSCRIBER fleet/**
    Q->>R: DECLARE_QUERYABLE fleet/r1/config/**
    Pub->>R: PUSH(PUT) fleet/r1/pose
    R->>Sub: PUSH(PUT) fleet/r1/pose
    G->>R: REQUEST(QUERY) fleet/r1/config/speed
    R->>Q: REQUEST(QUERY)
    Q->>R: RESPONSE(REPLY) value
    Q->>R: RESPONSE_FINAL
    R->>G: RESPONSE(REPLY) + RESPONSE_FINAL
```

#### Publish/Subscribe

A subscriber declares interest in a key expression. The network routes only matching samples toward it. Publishers can be declared explicitly (`declare_publisher`), which pre-registers the key expression and QoS settings and reduces per-message overhead. One-off `session.put(...)` calls are also supported.

#### Query/Reply

- A `get` on a selector is dispatched to every queryable whose key expression intersects it.
- Each queryable replies with zero or more samples (streamed), then the query terminates.
- **Query target**: `BestMatching` (default), `All`, or `AllComplete` (only queryables flagged `complete`, meaning they hold the full answer for their key expression).
- **Consolidation**: controls duplicate and out-of-order replies for the same key (`Auto`, `None`, `Monotonic`, `Latest`).
- **Timeout**: bounds how long the getter waits for replies.
- Queryables may reply with an error (`ERR`) payload.

This makes queries suitable for parameters, calibration data, map tiles, service-style RPC, and history lookups.

#### Liveliness

A node declares a **liveliness token** on a key expression. Other nodes can query for currently alive tokens or subscribe to token appear/disappear events. Token loss is detected when the owning session closes or its lease expires. This is how presence and graph discovery are implemented on top of Zenoh without a separate discovery protocol (and it is how `rmw_zenoh` builds the ROS graph).

#### Storages and Alignment

Routers can load the **storage manager plugin**. A storage subscribes to a key expression, persists the samples through a **volume** backend (in-memory, filesystem, RocksDB, InfluxDB, or others), and answers queries from stored data. Replicated storages across routers run an **alignment** protocol to converge after partitions. They rely on timestamps from a **Hybrid Logical Clock (HLC)**, which combines physical time with a logical counter so that causally related events are ordered even when clocks differ slightly.

#### Advanced Publisher/Subscriber (zenoh-ext)

The extension library adds higher-level features: a publisher-side cache, subscriber **history** retrieval on startup, **recovery** of missed samples, and miss detection. This is useful when a late-joining node (e.g. a restarted dashboard) needs the last known value, similar to a transient-local durability policy in DDS. Part of this API may be gated as unstable in some releases.

### Transport and Wire Protocol

#### Message Families

| Layer | Messages |
| --- | --- |
| Transport | `INIT`, `OPEN`, `CLOSE`, `KEEP_ALIVE`, `FRAME`, `FRAGMENT`, `JOIN` (multicast), `OAM` |
| Network | `DECLARE`, `PUSH`, `REQUEST`, `RESPONSE`, `RESPONSE_FINAL`, `INTEREST`, `OAM` |
| Zenoh | `PUT`, `DEL`, `QUERY`, `REPLY`, `ERR` |

Declarations carried by `DECLARE` include key-expression mappings (`DECLARE_KEYEXPR`), subscribers, queryables, and liveliness tokens, plus their `UNDECLARE` counterparts.

#### Header Byte

Each message starts with a header byte. The low bits carry the message ID and the upper bits carry flags that indicate optional fields (e.g. whether an extension block follows). Messages therefore need no fixed-size length prefix for optional content. [Unverified] The exact bit allocation and ID numbering are version-dependent. Treat the specification of your target release as authoritative.

#### Variable-Length Encoding

Integers are encoded with 7 payload bits per byte plus a continuation bit, so a value $v>0$ needs $B(v)=\lceil \mathrm{bitlen}(v)/7\rceil$ bytes (and $v=0$ needs 1 byte). Small identifiers, lengths, and sequence numbers therefore cost one or two bytes on the wire.

#### Key Expression Mapping (Resource Declaration)

To avoid repeating long key expressions, a node can declare a numeric **resource id** for a key expression on a given session. After that, messages reference the numeric id (optionally plus a suffix chunk). Each side keeps its own mapping table, which is why a session-scoped declaration is cheap and why long, descriptive key expressions do not necessarily mean large messages for declared publishers.

#### Channels, Reliability, and Congestion Control

- **Reliability**: `Reliable` messages are sent on a reliable channel with sequence numbers and are re-ordered and deduplicated per link/priority. `BestEffort` messages skip retransmission and can be dropped.
- **Congestion control**: when the egress queue for a priority is full, `Drop` discards messages (suitable for high-rate sensor streams) while `Block` applies back-pressure to the publisher (suitable for commands and critical events).
- **Priority**: eight priority levels (Control, RealTime, InteractiveHigh, InteractiveLow, DataHigh, Data, DataLow, Background). Each priority has its own queue and sequence-number space, so a flood of low-priority data does not delay high-priority commands. `Data` is the default for application traffic.
- **Express**: a flag that skips batching for latency-critical messages.

#### Batching and Fragmentation

Small messages are packed into **batches** (a single frame sent in one write or datagram), up to the configured batch size. Messages larger than a batch are split into `FRAGMENT` messages and reassembled at the receiver. A simplified per-message overhead model is

$$O_{msg} = \frac{H_{batch}}{n} + H_{msg}$$

where $H_{batch}$ is the per-batch framing cost, $H_{msg}$ is the per-message header cost, and $n$ is the number of messages per batch. Larger $n$ increases throughput efficiency but can add queuing latency, which is why `express` exists.

#### Session Establishment and Liveness

1. The initiator sends `INIT` (version, ZID, capabilities, resolution, batch size) and the acceptor answers with its own parameters plus a cookie.
2. The initiator sends `OPEN` carrying the cookie and lease; the acceptor confirms.
3. Both sides exchange `KEEP_ALIVE` frames. If nothing is received within the **lease** period, the session is closed. The lease and keep-alive ratio are configurable under `transport.link.tx`.

### Security

- **TLS and mTLS** for TCP links (`tls/` locators), and **QUIC** (which embeds TLS).
- **Username/password** authentication for clients.
- **Access control (ACL)**: rules that allow or deny message types (`put`, `delete`, `declare_subscriber`, `query`, `reply`, ...) for subjects (identified by certificate common name, username, or interface) on key expressions, in ingress and/or egress flows.

**Example**

```json5
{
  listen: { endpoints: ["tls/0.0.0.0:7447"] },
  transport: {
    link: {
      tls: {
        root_ca_certificate: "/etc/zenoh/ca.pem",
        listen_private_key: "/etc/zenoh/router.key",
        listen_certificate: "/etc/zenoh/router.pem",
        enable_mtls: true
      }
    }
  },
  access_control: {
    enabled: true,
    default_permission: "deny",
    rules: [
      {
        id: "robot_rw",
        messages: ["put", "declare_subscriber", "query", "reply"],
        flows: ["ingress", "egress"],
        permission: "allow",
        key_exprs: ["acme/warehouse1/amr-017/**"]
      }
    ],
    subjects: [{ id: "amr017", cert_common_names: ["amr-017"] }],
    policies: [{ rules: ["robot_rw"], subjects: ["amr017"] }]
  }
}
```

The ACL schema and field names have changed across releases, so validate them against the documentation for your version.

### Configuration

Zenoh is configured with a JSON5 file (or programmatic overrides). The most relevant keys for robotics:

```json5
{
  mode: "client",                              // "router" | "peer" | "client"
  connect: { endpoints: ["tcp/10.0.0.1:7447"] },
  listen:  { endpoints: [] },
  scouting: {
    multicast: { enabled: false },             // disable on Wi-Fi/WAN
    gossip:    { enabled: true }
  },
  transport: {
    link: {
      tx: { lease: 10000, keep_alive: 4 }      // ms and ratio (see defaults file)
    },
    shared_memory: { enabled: true }           // same-host zero-copy
  },
  plugins: {
    rest: { http_port: 8000 },
    storage_manager: {
      volumes: {},
      storages: {
        telemetry: {
          key_expr: "acme/warehouse1/**/battery/**",
          volume: "memory"
        }
      }
    }
  }
}
```

Run a router: `zenohd -c router.json5`. Override a single value at runtime in many bindings with `insert_json5("connect/endpoints", "[\"tcp/10.0.0.1:7447\"]")`.

### Code Examples

#### Python (eclipse-zenoh 1.x)

```python
import json
import time
import zenoh

conf = zenoh.Config()
conf.insert_json5("mode", '"client"')
conf.insert_json5("connect/endpoints", '["tcp/127.0.0.1:7447"]')

with zenoh.open(conf) as session:
    # Publisher
    pub = session.declare_publisher(
        "acme/warehouse1/amr-017/nav/pose",
        congestion_control=zenoh.CongestionControl.DROP,
        priority=zenoh.Priority.DATA,
    )

    # Subscriber (callback style)
    def on_sample(sample: zenoh.Sample):
        pose = json.loads(sample.payload.to_string())
        print(f"{sample.key_expr}: {pose}")

    sub = session.declare_subscriber("acme/warehouse1/*/nav/pose", on_sample)

    # Queryable (config service)
    params = {"max_speed": "1.2"}

    def on_query(query: zenoh.Query):
        name = str(query.key_expr).rsplit("/", 1)[-1]
        if name in params:
            query.reply(query.key_expr, params[name])

    qbl = session.declare_queryable("acme/warehouse1/amr-017/config/*", on_query)

    for i in range(5):
        pub.put(json.dumps({"x": i * 0.1, "y": 0.0, "theta": 0.0}))
        time.sleep(0.1)

    # Query
    for reply in session.get("acme/warehouse1/amr-017/config/max_speed", timeout=2.0):
        if reply.ok is not None:
            print("max_speed =", reply.ok.payload.to_string())
        else:
            print("error:", reply.err.payload.to_string())
```

**Output** (illustrative)

```text
acme/warehouse1/amr-017/nav/pose: {'x': 0.0, 'y': 0.0, 'theta': 0.0}
acme/warehouse1/amr-017/nav/pose: {'x': 0.1, 'y': 0.0, 'theta': 0.0}
...
max_speed = 1.2
```

#### Rust (zenoh 1.x)

```rust
use std::time::Duration;
use zenoh::{Config, qos::CongestionControl};

#[tokio::main]
async fn main() -> zenoh::Result<()> {
    let session = zenoh::open(Config::default()).await?;

    let subscriber = session.declare_subscriber("acme/warehouse1/**").await?;
    let publisher = session
        .declare_publisher("acme/warehouse1/amr-017/battery/state")
        .congestion_control(CongestionControl::Block)
        .await?;

    tokio::spawn(async move {
        while let Ok(sample) = subscriber.recv_async().await {
            let text = sample.payload().try_to_string().unwrap_or_default();
            println!("{} => {}", sample.key_expr(), text);
        }
    });

    for pct in (0..=100).step_by(25) {
        publisher.put(format!("{{\"pct\":{pct}}}")).await?;
        tokio::time::sleep(Duration::from_millis(200)).await;
    }
    session.close().await?;
    Ok(())
}
```

#### REST Plugin (Quick Debugging)

```bash
# Start a router with the REST plugin enabled
zenohd --rest-http-port 8000

# Put and get through HTTP
curl -X PUT -d '{"x":1}' http://localhost:8000/acme/warehouse1/amr-017/nav/pose
curl http://localhost:8000/acme/warehouse1/**
```

### ROS 2 Integration

**Refresher**: ROS 2 separates application code from the transport using the **RMW** (ROS Middleware) interface. The backend is selected at runtime with the `RMW_IMPLEMENTATION` environment variable. Default ROS 2 distributions have historically used DDS-based RMW implementations, where discovery relies heavily on multicast.

#### rmw_zenoh

`rmw_zenoh_cpp` maps ROS 2 entities onto Zenoh:

- Topics become key expressions of the form `<domain_id>/<topic>/<type_name>/<type_hash>`, with messages serialized as CDR (the same serialization ROS 2 uses with DDS).
- Services and actions are implemented with Zenoh queries and queryables.
- Graph discovery (nodes, publishers, subscribers, services) uses **liveliness tokens** with structured key expressions under a reserved verbatim prefix, instead of DDS discovery.
- Each ROS 2 process opens a Zenoh session, normally in client/peer-style configuration, and connects to a **router** (`rmw_zenohd`) for discovery and routing.

```bash
# Terminal 1: router
export RMW_IMPLEMENTATION=rmw_zenoh_cpp
ros2 run rmw_zenoh_cpp rmw_zenohd

# Terminal 2: talker
export RMW_IMPLEMENTATION=rmw_zenoh_cpp
ros2 run demo_nodes_cpp talker

# Terminal 3: listener on another host, pointing at the router
export RMW_IMPLEMENTATION=rmw_zenoh_cpp
export ZENOH_CONFIG_OVERRIDE='connect/endpoints=["tcp/192.168.1.10:7447"]'
ros2 run demo_nodes_cpp listener
```

Configuration is supplied via files referenced by `ZENOH_SESSION_CONFIG_URI` and `ZENOH_ROUTER_CONFIG_URI`, and via `ZENOH_CONFIG_OVERRIDE` for one-off changes. Support level and the default RMW vary by ROS 2 distribution, so check the release notes and REP (ROS Enhancement Proposal) tables for your distribution.

#### zenoh-bridge-ros2dds

For fleets that already run DDS-based ROS 2, the DDS bridge (`zenoh-bridge-ros2dds`) discovers local DDS entities, republishes them over Zenoh, and recreates them on the remote side. It lets you cross WAN or NAT boundaries and avoid DDS multicast on constrained networks, with allow/deny lists to control which topics, services, and actions cross the bridge.

```bash
zenoh-bridge-ros2dds -e tcp/cloud-router.example.com:7447 --namespace /amr017
```

### Comparison with Other Middleware

| Aspect | Zenoh | DDS (RTPS) | MQTT | Kafka |
| --- | --- | --- | --- | --- |
| Model | Pub/sub, query, storage | Pub/sub (typed topics, QoS matching) | Pub/sub via broker | Distributed log |
| Brokerless | Yes (peer mesh) | Yes | No | No |
| Discovery | Scouting, gossip, router | Multicast SPDP/SEDP (can be configured) | Broker address | Cluster metadata |
| Request/reply | Native queries | Via request/reply patterns on top | Added in MQTT 5 patterns | Not native |
| Wire overhead | Low, variable-length integers | Moderate | Low | Moderate |
| WAN / NAT friendly | Yes (routers, clients) | Difficult without extra tooling | Yes | Yes |
| Constrained devices | zenoh-pico | Micro XRCE-DDS (agent-based) | Yes | No |

Relative performance claims depend on workload, hardware, and configuration. [Unverified] Treat published benchmarks as indicative and measure on your own robot network and payload sizes.

### Shared Memory

When publisher and subscriber are on the same host, the shared-memory transport lets large payloads (images, point clouds) be written once into a shared segment and referenced by handle instead of being copied through a socket. The application allocates a buffer from a shared memory provider and publishes it. Receivers map it zero-copy where the binding supports it. Availability depends on the binding and version, and some APIs are gated behind the `shared-memory` and `unstable` features.

### Embedded Targets: zenoh-pico

`zenoh-pico` is a C implementation with a small footprint for microcontrollers (Zephyr, FreeRTOS, ESP32, Arduino, and POSIX). It speaks the same wire protocol, typically as a **client** over TCP, UDP, or serial to a router, and supports publishers, subscribers, queryables, and liveliness. Use it for sensors and actuator controllers that need to join the same key-expression space as the rest of the system.

### Observability and Operations

- **Admin space**: each node exposes metadata under the `@/<zid>/...` key space. You can query it with `get`, e.g. `@/*/router/linkstate/routers` to inspect router topology, or list connected sessions and transports.
- **Logging**: Rust-based implementations use `RUST_LOG=zenoh=debug` (other bindings expose equivalent knobs).
- **Command-line tools**: `z_pub`, `z_sub`, `z_get`, `z_queryable`, and `z_scout` examples ship with the repositories and are handy for diagnosing connectivity without writing code.
- **Containers**: `eclipse/zenoh` images run `zenohd`. Expose `7447/tcp`, mount the config file, and use explicit endpoints because multicast scouting rarely works across container networks.

### Design Patterns for Robotics

1. **Per-site router, central cloud router**: robots connect as clients to a local router. Site routers connect to a cloud router. Key expressions carry the site and robot id so ACLs and storages stay simple.
2. **Separate control and data planes with priorities**: put emergency stop and velocity commands on `RealTime` or `InteractiveHigh` with `Block` congestion control, and bulk telemetry on `Data` or `Background` with `Drop`.
3. **Late-joiner state**: use a storage or advanced subscriber history so dashboards and restarted nodes obtain the last known value.
4. **Configuration as queries**: expose parameters via queryables under `.../config/**` and use `get` with timeouts instead of broadcasting.
5. **Schema discipline**: encode the payload format in the `encoding` field (or a versioned key suffix such as `.../v2/...`) and keep serialization (Protobuf, CDR, CBOR) consistent per key expression.
6. **Disable multicast on Wi-Fi and WAN**: use static `connect.endpoints` and gossip.
7. **Least privilege**: use mTLS with per-robot certificates and default-deny ACLs that scope each robot to its own key prefix.

### Testing Strategy

```python
import queue
import zenoh

def _config(listen=None, connect=None):
    c = zenoh.Config()
    c.insert_json5("scouting/multicast/enabled", "false")
    if listen:
        c.insert_json5("listen/endpoints", f'["{listen}"]')
    if connect:
        c.insert_json5("connect/endpoints", f'["{connect}"]')
    return c

def test_pose_roundtrip():
    got = queue.Queue()
    with zenoh.open(_config(listen="tcp/127.0.0.1:17447")) as a, \
         zenoh.open(_config(connect="tcp/127.0.0.1:17447")) as b:
        sub = a.declare_subscriber("test/robot/pose", lambda s: got.put(s.payload.to_string()))
        pub = b.declare_publisher("test/robot/pose")
        # Allow the subscription declaration to propagate before publishing
        import time; time.sleep(0.5)
        pub.put("hello")
        assert got.get(timeout=2.0) == "hello"
```

Guidelines: use fixed localhost ports and disabled scouting for deterministic tests, wait for declarations to propagate (or use liveliness) before asserting, and run a real `zenohd` in CI for integration tests with plugins, ACLs, or storages.

### Common Pitfalls

- **Wildcard subscriptions that are too broad** (`**`) pull large volumes of traffic to the subscriber. Scope subscriptions to the minimum key prefix.
- **Using `Drop` for commands** can silently lose control messages under congestion. Use `Block` and a suitable priority for them.
- **Relying on multicast discovery** in Wi-Fi, VPN, container, or cloud setups. Configure explicit endpoints.
- **Mismatched versions** between routers, bridges, and clients. Pin compatible versions of `zenohd`, plugins, and bindings.
- **Key expression collisions with verbatim chunks**: user data should not start chunks with `@`.
- **Assuming exactly-once delivery**: reliable channels give ordered, deduplicated delivery per link within a session, but application-level idempotency is still needed across reconnects.
- **Clock assumptions**: HLC timestamps order events consistently but do not replace time synchronization (e.g. PTP/NTP) for control loops.

**Conclusion**

Zenoh gives robotics systems a single, compact protocol that covers streaming telemetry, request/reply services, persistent state, and presence detection across devices, LANs, and WANs. Its router/peer/client roles, key-expression addressing, priority-aware transport, and ROS 2 integrations (`rmw_zenoh` and the DDS bridge) make it a strong fit for fleet-scale and heterogeneous-network deployments. Production success depends on explicit topology configuration, disciplined key-expression naming, appropriate reliability and priority settings per data class, and security through TLS and ACLs.

**Related Topics**

- DDS and RTPS fundamentals, QoS policies, and discovery
- ROS 2 RMW abstraction layer and middleware selection
- `rmw_zenoh` internals: key-expression mapping and liveliness-based graph discovery
- Zenoh storages, replication, and alignment protocol
- Zero-copy transport and shared-memory data paths
- zenoh-pico and micro-ROS for microcontrollers
- Serialization formats: CDR, Protobuf, CBOR, FlatBuffers
- Network security for robot fleets: mTLS, certificate rotation, ACL design
- Time synchronization (PTP/NTP) and Hybrid Logical Clocks
- Observability for distributed robotics systems (tracing, metrics, admin space)
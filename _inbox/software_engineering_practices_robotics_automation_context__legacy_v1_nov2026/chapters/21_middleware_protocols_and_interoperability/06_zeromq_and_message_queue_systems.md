## ZeroMQ and Message Queue Systems


### Overview

**ZeroMQ** (ØMQ, ZMQ) is an open-source asynchronous messaging library with a socket-style API. Its reference implementation, `libzmq`, is written in C++ and licensed under LGPLv3 with a static-linking exception. It has no central server: applications link the library and exchange messages directly over in-process, inter-process, TCP, and multicast transports. ZeroMQ calls itself a "concurrency framework" because it also lets threads and processes talk through the same socket abstraction.

**Message queue systems** are a broader class of middleware that decouple message producers from consumers through queues or logs. They fall into two families:

- **Brokered systems** run a server that owns queues or topics, routing, persistence, and acknowledgments. Examples are RabbitMQ (an AMQP broker), Apache Kafka (a partitioned, replicated commit log), NATS with JetStream, Redis Streams, Apache Pulsar, and cloud queues such as Amazon SQS.
- **Brokerless libraries** embed the messaging logic in each endpoint. Examples are ZeroMQ and NNG (nanomsg-next-gen, a successor to nanomsg with similar scalability protocols).

In robotics and automation, this family covers many needs: streaming sensor data between processes, dispatching perception jobs to worker pools, sending commands to robots, collecting fleet telemetry, and buffering events between the shop floor and back-end systems.

**Key Points**

- ZeroMQ is **not** a message broker. Its queues are in-memory buffers inside each socket's connections. Nothing is persisted by default, and a process crash loses whatever was queued.
- A ZeroMQ socket is an abstraction over many connections, not a single connection. One socket can bind or connect to many endpoints, and it reconnects automatically.
- ZeroMQ defines **socket patterns** (PUB/SUB, REQ/REP, DEALER/ROUTER, PUSH/PULL, PAIR) that fix the routing and fan-in/fan-out rules. Only compatible socket types may connect.
- Reliability in ZeroMQ is built by the application from timeouts, retries, heartbeats, and idempotency keys. Brokers supply many of these features out of the box.
- Message queues give at-most-once or at-least-once delivery. "Exactly-once" holds only within a bounded system and relies on idempotent or transactional processing.
- Message queues over TCP are not hard real-time. Keep servo loops and safety functions on deterministic transports and use messaging for supervisory, perception, and fleet-level flows.
- Option defaults, draft (experimental) socket types, and broker feature sets differ between library and broker versions. Verify them against the documentation of the version you deploy.

### Taxonomy of Messaging Systems

| Concept | Description | Example |
| --- | --- | --- |
| **Queue** | Each message is consumed by one of several competing consumers and is removed after acknowledgment | RabbitMQ work queue, SQS, ZeroMQ PUSH/PULL (without persistence) |
| **Publish/subscribe** | Each message is delivered to every interested subscriber | ZeroMQ PUB/SUB, MQTT, NATS subjects |
| **Log** | An append-only, ordered sequence retained for a period; consumers track their own read position (offset) and can replay | Kafka, Redis Streams, NATS JetStream |
| **Request/reply** | A caller sends a request and awaits a correlated response | ZeroMQ REQ/REP, AMQP reply-to queues |
| **Broker** | A server that stores and routes messages between clients | RabbitMQ, Kafka brokers, ActiveMQ |
| **Brokerless** | Endpoints talk directly, with no intermediary | ZeroMQ, NNG |
| **Proxy/device** | A small forwarding process that fans in and out without owning durable queues | ZeroMQ `zmq_proxy` |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="13">
<text x="360" y="22" text-anchor="middle" font-size="16" font-weight="bold">Brokerless vs Brokered Topologies (svg_diagram)</text>
<text x="180" y="52" text-anchor="middle" font-weight="bold">Brokerless (ZeroMQ, NNG)</text>
<rect x="60" y="80" width="100" height="36" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="110" y="103" text-anchor="middle">Process A</text>
<rect x="220" y="80" width="100" height="36" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="270" y="103" text-anchor="middle">Process B</text>
<rect x="140" y="190" width="100" height="36" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="190" y="213" text-anchor="middle">Process C</text>
<line x1="160" y1="98" x2="220" y2="98" stroke="#334155" stroke-width="1.5" />
<line x1="110" y1="116" x2="165" y2="190" stroke="#334155" stroke-width="1.5" />
<line x1="270" y1="116" x2="215" y2="190" stroke="#334155" stroke-width="1.5" />
<text x="180" y="262" text-anchor="middle">Endpoints connect directly</text>
<text x="180" y="280" text-anchor="middle">Queues live inside each process</text>
<line x1="360" y1="45" x2="360" y2="290" stroke="#94a3b8" stroke-dasharray="4 4" />
<text x="540" y="52" text-anchor="middle" font-weight="bold">Brokered (RabbitMQ, Kafka, NATS)</text>
<rect x="480" y="130" width="120" height="48" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="540" y="159" text-anchor="middle" font-weight="bold">Broker</text>
<rect x="420" y="70" width="90" height="32" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="465" y="91" text-anchor="middle">Producer</text>
<rect x="570" y="70" width="90" height="32" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="615" y="91" text-anchor="middle">Producer</text>
<rect x="420" y="206" width="90" height="32" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="465" y="227" text-anchor="middle">Consumer</text>
<rect x="570" y="206" width="90" height="32" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="615" y="227" text-anchor="middle">Consumer</text>
<line x1="500" y1="130" x2="465" y2="102" stroke="#334155" stroke-width="1.5" />
<line x1="580" y1="130" x2="615" y2="102" stroke="#334155" stroke-width="1.5" />
<line x1="500" y1="178" x2="465" y2="206" stroke="#334155" stroke-width="1.5" />
<line x1="580" y1="178" x2="615" y2="206" stroke="#334155" stroke-width="1.5" />
<text x="540" y="262" text-anchor="middle">Broker owns queues, routing,</text>
<text x="540" y="280" text-anchor="middle">persistence, and acknowledgments</text>
</svg>

### ZeroMQ Architecture

#### Core Objects

| Object | Role |
| --- | --- |
| **Context** | Container for all sockets in a process. It owns the I/O threads and is thread-safe. Create one per process, since contexts are heavyweight. |
| **Socket** | The application-facing endpoint with a fixed type (for example `PUB` or `ROUTER`). **Sockets are not thread-safe**: use each from one thread at a time, or hand it over with a full memory barrier. |
| **Endpoint** | A transport address string such as `tcp://10.0.0.5:5555`. A socket can `bind` (listen) or `connect`, and can do either many times. |
| **Message** | A binary blob (a frame). A **multipart message** is a sequence of frames delivered atomically. |
| **I/O threads** | Background threads that do the actual network I/O. The default is one (`ZMQ_IO_THREADS`). |
| **Pipe** | An internal lock-free queue between a socket and an I/O thread, one per connection, bounded by the high-water mark. |

```mermaid
flowchart LR
    subgraph App["Application thread"]
        S["ZeroMQ socket (PUSH)"]
    end
    subgraph Ctx["ZeroMQ context"]
        P1["Outbound pipe to peer 1 (bounded by HWM)"]
        P2["Outbound pipe to peer 2 (bounded by HWM)"]
        IO["I/O thread (epoll or kqueue or IOCP)"]
    end
    subgraph Net["Network"]
        T1["TCP connection to worker 1"]
        T2["TCP connection to worker 2"]
    end
    S -->|"send: pattern chooses pipe"| P1
    S --> P2
    P1 --> IO
    P2 --> IO
    IO --> T1
    IO --> T2
```

The key consequence is that `send()` normally returns as soon as the message is queued in a pipe, not when the peer has received it. Delivery is asynchronous and the pipe is where messages wait during a link outage.

#### Transports

| Transport | Endpoint form | Notes |
| --- | --- | --- |
| `inproc` | `inproc://name` | Between threads in the same context. It is the fastest transport, uses no I/O thread, and is suited to thread signaling and pipelines. Since libzmq 4.0 connecting before binding is allowed. |
| `ipc` | `ipc:///tmp/feed.sock` | Unix domain sockets between processes on one host. Access control relies on filesystem permissions. |
| `tcp` | `tcp://host:port` | The general-purpose network transport. It supports wildcard binds (`tcp://*:5555`) and interface names. |
| `pgm`, `epgm` | `epgm://eth0;239.192.1.1:5555` | Reliable multicast over PGM, for PUB/SUB only, with no per-subscriber connections. |
| `udp` | `udp://...` | Used only by the draft RADIO/DISH sockets. |
| `ws`, `wss` | `ws://host:port` | WebSocket transports, available in newer libzmq builds. [Unverified] Support depends on how libzmq was built. |
| `tipc`, `vmci`, `norm` | various | Specialized transports that depend on build options. |

#### Bind vs Connect

Which side binds does not affect message direction. The conventional rule is that the **stable, well-known** component binds and the dynamic ones connect. For example, a broker or a robot's command server binds, and operator tools connect. A single bound socket can accept many peers, and a connecting socket can reach many endpoints, so a worker pool is one bound PUSH socket with N connecting PULL sockets, or the reverse.

#### Message Model and Zero-Copy

- Messages are opaque bytes. ZeroMQ defines no serialization, so use a convention such as Protocol Buffers, MessagePack, FlatBuffers, CBOR, or JSON in a frame.
- Frames are sent and received atomically as multipart messages. Either all frames arrive or none do.
- Language bindings expose zero-copy paths for large buffers (for example `copy=False` in pyzmq and `zmq_msg_init_data` in C), so large images or point clouds can avoid a memcpy on send. The buffer must stay valid until the library releases it.

### Socket Patterns

#### Compatible Socket Pairs

| Socket | Compatible peers | Pattern |
| --- | --- | --- |
| `PUB` | `SUB`, `XSUB` | One-to-many distribution |
| `SUB` | `PUB`, `XPUB` | Subscriber with prefix filters |
| `XPUB` | `SUB`, `XSUB` | Publisher that receives subscription messages (used in proxies) |
| `XSUB` | `PUB`, `XPUB` | Subscriber that sends subscription messages upstream |
| `REQ` | `REP`, `ROUTER` | Synchronous client, strictly alternating send and receive |
| `REP` | `REQ`, `DEALER` | Synchronous server, strictly alternating receive and send |
| `DEALER` | `REP`, `DEALER`, `ROUTER` | Asynchronous request/reply, round-robin out, fair-queue in |
| `ROUTER` | `REQ`, `DEALER`, `ROUTER` | Asynchronous server that addresses peers by identity |
| `PUSH` | `PULL` | Pipeline distribution, round-robin |
| `PULL` | `PUSH` | Pipeline collection, fair-queued |
| `PAIR` | `PAIR` | Exclusive one-to-one link, mostly for `inproc` signaling |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" font-family="sans-serif" font-size="12">
<text x="360" y="22" text-anchor="middle" font-size="16" font-weight="bold">ZeroMQ Socket Patterns (svg_diagram)</text>
<rect x="20" y="50" width="70" height="30" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="55" y="70" text-anchor="middle">PUB</text>
<rect x="150" y="50" width="70" height="30" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="185" y="70" text-anchor="middle">SUB</text>
<line x1="90" y1="65" x2="148" y2="65" stroke="#334155" stroke-width="1.5" marker-end="url(#arrEnd)" />
<text x="120" y="105" text-anchor="middle">fan-out, prefix filter</text>
<rect x="260" y="50" width="70" height="30" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="295" y="70" text-anchor="middle">REQ</text>
<rect x="390" y="50" width="70" height="30" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="425" y="70" text-anchor="middle">REP</text>
<line x1="330" y1="65" x2="388" y2="65" stroke="#334155" stroke-width="1.5" marker-start="url(#arrStart)" marker-end="url(#arrEnd)" />
<text x="360" y="105" text-anchor="middle">lockstep request/reply</text>
<rect x="500" y="50" width="80" height="30" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="540" y="70" text-anchor="middle">DEALER</text>
<rect x="630" y="50" width="80" height="30" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="670" y="70" text-anchor="middle">ROUTER</text>
<line x1="580" y1="65" x2="628" y2="65" stroke="#334155" stroke-width="1.5" marker-start="url(#arrStart)" marker-end="url(#arrEnd)" />
<text x="605" y="105" text-anchor="middle">async, identity routing</text>
<rect x="20" y="150" width="70" height="30" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="55" y="170" text-anchor="middle">PUSH</text>
<rect x="150" y="150" width="70" height="30" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="185" y="170" text-anchor="middle">PULL</text>
<line x1="90" y1="165" x2="148" y2="165" stroke="#334155" stroke-width="1.5" marker-end="url(#arrEnd)" />
<text x="120" y="205" text-anchor="middle">pipeline, round-robin</text>
<rect x="260" y="150" width="70" height="30" rx="5" fill="#fef9c3" stroke="#854d0e" />
<text x="295" y="170" text-anchor="middle">XSUB</text>
<rect x="390" y="150" width="70" height="30" rx="5" fill="#fef9c3" stroke="#854d0e" />
<text x="425" y="170" text-anchor="middle">XPUB</text>
<line x1="330" y1="165" x2="388" y2="165" stroke="#334155" stroke-width="1.5" marker-end="url(#arrEnd)" />
<text x="360" y="205" text-anchor="middle">proxy: forwards data</text>
<text x="360" y="221" text-anchor="middle">and subscriptions</text>
<rect x="500" y="150" width="80" height="30" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="540" y="170" text-anchor="middle">PAIR</text>
<rect x="630" y="150" width="80" height="30" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="670" y="170" text-anchor="middle">PAIR</text>
<line x1="580" y1="165" x2="628" y2="165" stroke="#334155" stroke-width="1.5" marker-start="url(#arrStart)" marker-end="url(#arrEnd)" />
<text x="605" y="205" text-anchor="middle">exclusive, thread signaling</text>
</svg>

#### Behavior When Peers Are Slow or Absent

Each pipe is bounded by the **high-water mark** (HWM), set with `ZMQ_SNDHWM` and `ZMQ_RCVHWM` (the default is 1000 messages each). When the limit is reached, the socket's reaction depends on its type:

| Socket | Action when a pipe is full or no peer is available |
| --- | --- |
| `PUB`, `XPUB` | **Drop** the message for that subscriber (never blocks) |
| `REP` | Drop |
| `ROUTER` | Drop silently, or fail with `EHOSTUNREACH` when `ZMQ_ROUTER_MANDATORY` is set |
| `REQ`, `DEALER`, `PUSH`, `PAIR` | **Block** (or return `EAGAIN` with `DONTWAIT`) |

This is the central design lever: **PUB drops, PUSH blocks**. Use drop semantics for telemetry where freshness beats completeness, and blocking semantics where work must not be lost silently.

**Key Points**

- The HWM counts messages, not bytes, and applies per connection in each direction. OS socket buffers add further hidden buffering, so exact capacity is hard to state. [Unverified] Actual end-to-end buffering varies with transport and platform.
- `ZMQ_CONFLATE` keeps only the most recent message in the queue. It suits "latest state" streams such as a pose or a battery reading. It does not support multipart messages.
- `ZMQ_IMMEDIATE` queues messages only for completed connections, which avoids messages piling up for a peer that is not yet connected.

#### Publish/Subscribe

- Subscriptions are **byte-prefix filters**: `setsockopt(SUBSCRIBE, b"amr-017/nav/")` matches any message whose first frame starts with those bytes. An empty prefix subscribes to everything. There are no wildcards or regular expressions.
- With connection-oriented transports, filtering happens on the **publisher side** (since libzmq 3.x), so unsubscribed topics do not cross the network. With multicast (`epgm`), filtering is on the subscriber side.
- **The slow joiner problem.** A subscriber that has just connected misses messages published before the subscription reaches the publisher. Fixes: let the subscriber announce readiness through a REQ/REP side channel before the publisher starts, observe subscription events on an `XPUB` socket, or publish periodic state snapshots (the "last value cache" pattern).
- **No delivery feedback.** Publishers do not know whether a subscriber received data, so add a sequence number to messages and detect gaps on the subscriber.
- **Late-joiner state** in robotics, such as the current map or configuration, is usually fetched with a separate REQ/REP call or a snapshot service, then updated through the stream.

#### Request/Reply and the Envelope

`REQ` enforces a strict alternation: send, then receive, then send again. Sending twice in a row, or losing a reply, leaves the socket in a state where further sends fail with `EFSM`. This simplicity is why REQ/REP clients need the retry pattern shown later (close the socket and open a new one).

`ROUTER` prepends a **routing identity frame** to every incoming message and uses the first frame of an outgoing message to select the destination peer. A `REQ` socket also adds an empty delimiter frame, which gives this envelope on the wire:

```text
Client REQ sends:        [ "request payload" ]
Wire (after REQ):        [ "" , "request payload" ]
ROUTER receives:         [ client_identity , "" , "request payload" ]
ROUTER replies with:     [ client_identity , "" , "reply payload" ]
Client REQ delivers:     [ "reply payload" ]
```

By default the identity is a generated value that changes on reconnect. A peer can set `ZMQ_ROUTING_ID` to a stable name, such as a robot ID, so a ROUTER server can address it later and across reconnects.

`DEALER` is an asynchronous REQ: no alternation, no automatic delimiter, round-robin sending, and fair-queued receiving. `ROUTER` + `DEALER` is the standard building block for brokers, load balancers, and asynchronous servers.

#### Pipeline

`PUSH` distributes messages round-robin to connected `PULL` peers, and `PULL` fair-queues messages from its peers. This gives a simple parallel task farm: a ventilator pushes tasks, workers pull and push results, and a sink pulls results. There is no acknowledgment, so a worker that dies after pulling a task loses it. Add result tracking or timeouts at the application level.

#### Draft Socket Types

Newer libzmq versions include thread-safe draft types: `CLIENT`/`SERVER` (asynchronous single-frame request/reply with routing ids), `RADIO`/`DISH` (group-based UDP-style distribution), `SCATTER`/`GATHER`, `PEER`, and `CHANNEL`. They require a build with the draft API enabled, and their behavior may change between releases. [Unverified] Treat them as unstable unless your version's documentation marks them stable.

### Multipart Messages and Envelope Design

A common convention for robotics is a three-part envelope:

| Frame | Content | Purpose |
| --- | --- | --- |
| 1 | Topic or routing key, for example `amr-017/nav/pose` | Used by prefix subscription filters |
| 2 | Header (small, stable): schema id and version, sequence number, source timestamp, content type | Lets receivers validate and order data without decoding the payload |
| 3 | Payload (Protobuf, MessagePack, raw image bytes, and so on) | The application data |

Keep topic names hierarchical from broad to specific so prefix filters work: `<fleet>/<robot>/<subsystem>/<signal>`. Keep headers versioned so a rolling upgrade does not break consumers.

### ZMTP: The ZeroMQ Wire Protocol

**ZMTP** (ZeroMQ Message Transport Protocol) is the application-layer protocol that ZeroMQ speaks over a stream transport such as TCP or IPC. Current libzmq uses ZMTP 3.x, which is specified in the ZeroMQ RFC documents (ZMTP, CurveZMQ, and ZAP each have their own specification).

#### Greeting and Handshake

1. Each side sends a fixed **64-byte greeting**: a 10-byte signature (starting with `0xFF` and ending with `0x7F`), a 2-byte version, a 20-byte security mechanism name (`NULL`, `PLAIN`, `CURVE`, or `GSSAPI`), a 1-byte "as-server" flag, and 31 bytes of filler.
2. The two peers run the chosen security mechanism's handshake.
3. Each side sends a `READY` command carrying metadata properties, notably `Socket-Type` (so incompatible types are rejected) and, for ROUTER-bound peers, `Identity`.
4. Data frames then flow.

#### Frame Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 190" width="720" height="190" font-family="sans-serif" font-size="13">
<text x="360" y="22" text-anchor="middle" font-size="16" font-weight="bold">ZMTP 3.x Frame Layout (svg_diagram)</text>
<rect x="30" y="44" width="130" height="44" fill="#dbeafe" stroke="#1e40af" />
<text x="95" y="64" text-anchor="middle" font-weight="bold">Flags</text>
<text x="95" y="80" text-anchor="middle">1 byte</text>
<rect x="160" y="44" width="180" height="44" fill="#dcfce7" stroke="#166534" />
<text x="250" y="64" text-anchor="middle" font-weight="bold">Size</text>
<text x="250" y="80" text-anchor="middle">1 byte, or 8 bytes if LONG</text>
<rect x="340" y="44" width="350" height="44" fill="#fef9c3" stroke="#854d0e" />
<text x="515" y="64" text-anchor="middle" font-weight="bold">Body</text>
<text x="515" y="80" text-anchor="middle">Size bytes (message data or command)</text>
<text x="360" y="118" text-anchor="middle">Flag bits: bit 0 = MORE (another frame follows), bit 1 = LONG (8-byte size),</text>
<text x="360" y="136" text-anchor="middle">bit 2 = COMMAND (READY, PING, PONG, and so on); remaining bits must be zero</text>
<text x="360" y="162" text-anchor="middle">A multipart message is a run of frames with MORE set, ending with a frame whose MORE bit is clear</text>
</svg>

#### Security Mechanisms and Heartbeats

| Mechanism | Properties |
| --- | --- |
| `NULL` | No authentication or encryption. Only the ZAP hook for IP-based filtering applies. |
| `PLAIN` | Username and password sent in clear text. Use only inside an already-encrypted tunnel. |
| `CURVE` | Public-key authentication and encryption based on CurveZMQ: Curve25519 key agreement, XSalsa20 encryption, and Poly1305 authentication, with forward secrecy per connection. It requires libsodium or a compatible build. |
| `GSSAPI` | Kerberos-style authentication, availability depends on the build. |

ZMTP 3.1 adds **heartbeats**: `ZMQ_HEARTBEAT_IVL` (send a PING every interval), `ZMQ_HEARTBEAT_TIMEOUT` (how long to wait for the PONG), and `ZMQ_HEARTBEAT_TTL` (the timeout the peer should apply). They detect dead peers on links that fail silently, such as Wi-Fi roaming or NAT timeouts, which TCP alone can take minutes to notice.

### Flow Control and Queueing Behavior

Messaging queues are mathematically predictable, and a few formulas drive most sizing decisions.

**Utilization and stability.** For a consumer that handles $\mu$ messages per second under an arrival rate of $\lambda$, the utilization is:

$$\rho=\frac{\lambda}{\mu}$$

The queue is stable only if $\rho<1$. As $\rho\to 1$, latency grows without bound.

**Little's law** relates the average number of messages in a system $L$, the arrival rate $\lambda$, and the average time a message spends in the system $W$:

$$L=\lambda W$$

For an M/M/1 queue (Poisson arrivals, exponential service times, one server) the average time in system is:

$$W=\frac{1}{\mu-\lambda}$$

**Worked example.** A vision worker handles $\mu=100$ frames/s and receives $\lambda=80$ frames/s. Then $\rho=0.8$, $W=1/(100-80)=0.05$ s (50 ms), and $L=\lambda W=4$ frames in the system on average. At $\lambda=95$, $W$ rises to 200 ms. These are model values for random arrivals, and real systems differ, but the shape of the curve (latency exploding near saturation) holds.

**Time to fill a buffer.** When the arrival rate exceeds the service rate ($\lambda>\mu$), a bounded queue of capacity $H$ (the HWM) fills after:

$$t_{fill}=\frac{H}{\lambda-\mu}$$

For $H=1000$, $\lambda=200$ msg/s, and $\mu=150$ msg/s, the pipe fills in 20 s. After that, a PUB socket drops messages and a PUSH socket blocks its sender.

**Sizing the HWM for a stall.** To ride out a consumer stall of $T_{stall}$ seconds without loss, the buffer should satisfy:

$$H\ge\lambda\,T_{stall}$$

For a 200 msg/s stream and a 2 s stall, $H\ge 400$. Larger buffers hide problems and add stale data. For control or state streams, a small HWM (or conflation) is usually better than a deep queue.

**Dead-peer detection time.** With a heartbeat interval $I$ and a tolerated number of missed heartbeats $N_{miss}$:

$$T_{detect}=N_{miss}\,I$$

For $I=1$ s and $N_{miss}=3$, a dead peer is detected in about 3 s.

### Reliability Patterns for ZeroMQ

ZeroMQ's own guide describes a family of patterns that build reliability from the socket primitives.

| Pattern | Purpose | Mechanism |
| --- | --- | --- |
| **Lazy Pirate** | Reliable request/reply for the client | Timeout on the reply, close and recreate the REQ socket, retry a bounded number of times |
| **Simple Pirate** | Reliable queuing with load balancing | A broker with a ROUTER front end and a ROUTER back end that tracks idle workers via READY messages |
| **Paranoid Pirate** | Adds failure detection | Heartbeats in both directions, worker reconnection with backoff, liveness counters |
| **Majordomo (MDP)** | Service-oriented broker | Clients request named services, workers register for services, and the broker routes by service name. It is specified as its own protocol. |
| **Titanic** | Disconnected, persistent requests | A service that stores requests and replies on disk so clients can fetch results later |
| **Binary Star** | Primary/backup high availability | Two servers with a small state machine, so clients fail over to the backup when the primary dies and avoid split brain |
| **Freelance** | Brokerless reliability | Clients talk directly to several servers, with failover and optional heartbeating |

```mermaid
sequenceDiagram
    participant C as Client (REQ)
    participant S as Server (REP)
    C->>S: request 17 (attempt 1)
    Note right of S: Server is slow or unreachable
    Note left of C: Timeout expires, REQ socket is now stuck
    C->>C: close socket (linger 0), open new REQ socket
    C->>S: request 17 (attempt 2, same request id)
    S->>C: reply 17
    Note right of S: Server remembers request id 17 and does not repeat the action if it is seen again
```

```mermaid
sequenceDiagram
    participant W as Worker (DEALER)
    participant B as Broker (ROUTER front and ROUTER back)
    participant C as Client (REQ)
    W->>B: READY
    Note over B: Worker added to idle queue
    C->>B: request
    B->>W: [client id, request] to least recently used idle worker
    W->>B: [client id, reply]
    B->>C: reply
    Note over B: Worker returns to idle queue
    loop Heartbeating
        W->>B: HEARTBEAT
        B->>W: HEARTBEAT
    end
    Note over B: N missed heartbeats means worker is removed from idle queue
```

**Key Points**

- A retry may re-deliver a request that the server already executed (the reply was lost, not the request). Commands with physical side effects need an **idempotency key**, and servers should return the stored result for a repeated key.
- Timeouts and retry counts should come from the physical meaning of the call (for example 200 ms for a state query, several seconds for a pick-and-place command).
- Reconnection is automatic. `ZMQ_RECONNECT_IVL` (default 100 ms) and `ZMQ_RECONNECT_IVL_MAX` (default 0, meaning no exponential backoff) control it, and a nonzero maximum enables backoff.

### Security

Treat any ZeroMQ endpoint on a shared network as an open port to your robot's internals.

- **Transport authentication and encryption**: use `CURVE`. The server sets `ZMQ_CURVE_SERVER` and its key pair, and clients set their own key pair plus the server's public key (`ZMQ_CURVE_SERVERKEY`). Clients must know the server key in advance, which gives server authentication.
- **ZAP** (ZeroMQ Authentication Protocol) is an inproc request/reply service at `inproc://zeromq.zap.01`. libzmq calls it during handshakes so an authenticator can allow or deny a peer by IP address, PLAIN credentials, or CURVE public key. Bindings provide ready-made authenticators.
- **Key management**: generate one key pair per robot or service, distribute public keys through your provisioning system, store secret keys with restrictive file permissions, and plan rotation.
- **Encrypted tunnels** (TLS proxy, VPN, or SSH) are an alternative when CURVE is unavailable in your build. [Unverified] CURVE availability depends on how libzmq was compiled.
- **Validate message content** at every boundary (sizes, ranges, schema version). Set `ZMQ_MAXMSGSIZE` to bound memory use against malformed or hostile peers.
- Bind only to the interfaces you need (`tcp://10.0.0.5:5555`, not `tcp://*:5555`) and prefer `ipc://` or `inproc://` for same-host traffic.

### Implementation Examples

#### Telemetry Publisher and Subscriber (Python, pyzmq)

```python
# publisher.py
import json
import time
import zmq

ctx = zmq.Context.instance()
pub = ctx.socket(zmq.PUB)
pub.setsockopt(zmq.SNDHWM, 100)          # small buffer: stale telemetry is worthless
pub.bind("tcp://*:5556")
time.sleep(0.3)                          # give early subscribers time to connect (slow joiner)

seq = 0
while True:
    header = {"seq": seq, "t_ns": time.time_ns(), "schema": "pose2d.v1"}
    body = {"x_m": 1.0 + 0.01 * seq, "y_m": 2.0, "theta_rad": 0.1}
    pub.send_multipart([
        b"amr-017/nav/pose",
        json.dumps(header).encode(),
        json.dumps(body).encode(),
    ])
    seq += 1
    time.sleep(0.05)                     # 20 Hz
```

```python
# subscriber.py
import json
import zmq

ctx = zmq.Context.instance()
sub = ctx.socket(zmq.SUB)
sub.setsockopt(zmq.RCVHWM, 100)
sub.connect("tcp://127.0.0.1:5556")
sub.setsockopt(zmq.SUBSCRIBE, b"amr-017/nav/")     # prefix filter

poller = zmq.Poller()
poller.register(sub, zmq.POLLIN)
last_seq = None

while True:
    if poller.poll(1000):                # 1 s watchdog
        topic, header, body = sub.recv_multipart()
        h = json.loads(header)
        if last_seq is not None and h["seq"] != last_seq + 1:
            print(f"gap: expected {last_seq + 1}, got {h['seq']}")
        last_seq = h["seq"]
        print(topic.decode(), json.loads(body))
    else:
        print("no data for 1 s: treat the source as stale")
```

**Output** (illustrative)

```text
amr-017/nav/pose {'x_m': 1.0, 'y_m': 2.0, 'theta_rad': 0.1}
amr-017/nav/pose {'x_m': 1.01, 'y_m': 2.0, 'theta_rad': 0.1}
```

#### Reliable Request/Reply: Lazy Pirate with Idempotency

```python
import uuid
import zmq

ENDPOINT = "tcp://127.0.0.1:5555"
TIMEOUT_MS = 2500
RETRIES = 3

ctx = zmq.Context.instance()

def new_socket() -> zmq.Socket:
    s = ctx.socket(zmq.REQ)
    s.setsockopt(zmq.LINGER, 0)          # do not hang on close with unsent messages
    s.connect(ENDPOINT)
    return s

def call(payload: bytes) -> bytes:
    request_id = uuid.uuid4().bytes      # same id on every retry of this logical request
    sock = new_socket()
    try:
        for attempt in range(1, RETRIES + 1):
            sock.send_multipart([request_id, payload])
            if sock.poll(TIMEOUT_MS, zmq.POLLIN):
                rid, reply = sock.recv_multipart()
                if rid == request_id:
                    return reply
                continue                 # stale reply from an earlier attempt, try again
            # Timeout: a REQ socket that sent without receiving is unusable, so replace it
            sock.close(linger=0)
            sock = new_socket()
        raise TimeoutError(f"no reply after {RETRIES} attempts")
    finally:
        sock.close(linger=0)
```

```python
# server.py: remembers results by request id so a retried command is not executed twice
import zmq

ctx = zmq.Context.instance()
rep = ctx.socket(zmq.REP)
rep.bind("tcp://*:5555")
done: dict[bytes, bytes] = {}            # in production: bounded, expiring cache

def handle(payload: bytes) -> bytes:
    return b"ok:" + payload              # perform the real action here

while True:
    rid, payload = rep.recv_multipart()
    if rid not in done:
        done[rid] = handle(payload)
    rep.send_multipart([rid, done[rid]])
```

#### Load-Balancing Broker for Worker Pools (ROUTER, ROUTER, DEALER workers)

```python
# broker.py: least-recently-used dispatch to workers that announced READY
import zmq

ctx = zmq.Context.instance()
front = ctx.socket(zmq.ROUTER); front.bind("tcp://*:5559")    # REQ clients connect here
back = ctx.socket(zmq.ROUTER);  back.bind("tcp://*:5560")     # DEALER workers connect here

idle: list[bytes] = []                                        # worker identities, oldest first

both = zmq.Poller()
both.register(back, zmq.POLLIN)
both.register(front, zmq.POLLIN)
back_only = zmq.Poller()
back_only.register(back, zmq.POLLIN)

while True:
    # Only read client requests when some worker can take them
    events = dict((both if idle else back_only).poll())

    if back in events:
        frames = back.recv_multipart()
        worker_id, rest = frames[0], frames[1:]
        idle.append(worker_id)                                # worker is free again
        if rest != [b"READY"]:
            front.send_multipart(rest)                        # [client_id, b"", reply]

    if front in events and idle:
        client_id, empty, request = front.recv_multipart()
        back.send_multipart([idle.pop(0), client_id, b"", request])
```

```python
# worker.py
import zmq

ctx = zmq.Context.instance()
w = ctx.socket(zmq.DEALER)
w.connect("tcp://127.0.0.1:5560")
w.send(b"READY")

while True:
    client_id, empty, request = w.recv_multipart()
    reply = b"detections-for:" + request                      # run the real inference here
    w.send_multipart([client_id, b"", reply])
```

This version has no heartbeats. A worker that dies while idle stays in the `idle` list and receives a request that is never answered. The Paranoid Pirate pattern adds heartbeats and expiry for that case.

#### Pub/Sub Rendezvous Proxy (XSUB/XPUB)

```python
# proxy.py: a stable meeting point so publishers and subscribers need not know each other
import zmq

ctx = zmq.Context.instance()
xsub = ctx.socket(zmq.XSUB); xsub.bind("tcp://*:6000")   # publishers connect (PUB.connect)
xpub = ctx.socket(zmq.XPUB); xpub.bind("tcp://*:6001")   # subscribers connect (SUB.connect)
zmq.proxy(xsub, xpub)                                    # blocks; forwards data and subscriptions
```

#### Pipeline Worker (PUSH/PULL)

```python
import zmq

ctx = zmq.Context.instance()
tasks = ctx.socket(zmq.PULL);   tasks.connect("tcp://ventilator:5557")
results = ctx.socket(zmq.PUSH); results.connect("tcp://sink:5558")

while True:
    task = tasks.recv_json()
    results.send_json({"task_id": task["task_id"], "result": task["value"] ** 2})
```

#### CURVE Authentication (pyzmq)

```python
# one-time key generation (writes certs/server.key and certs/server.key_secret, and same for client)
import zmq.auth
zmq.auth.create_certificates("certs", "server")
zmq.auth.create_certificates("certs", "client")
# copy certs/client.key into certs/authorized_clients/ on the server
```

```python
# server
import zmq, zmq.auth
from zmq.auth.thread import ThreadAuthenticator

ctx = zmq.Context.instance()
auth = ThreadAuthenticator(ctx)
auth.start()
auth.configure_curve(domain="*", location="certs/authorized_clients")   # allow listed client keys

server_public, server_secret = zmq.auth.load_certificate("certs/server.key_secret")
srv = ctx.socket(zmq.REP)
srv.curve_secretkey = server_secret
srv.curve_publickey = server_public
srv.curve_server = True
srv.bind("tcp://*:5555")
```

```python
# client
import zmq, zmq.auth

ctx = zmq.Context.instance()
client_public, client_secret = zmq.auth.load_certificate("certs/client.key_secret")
server_public, _ = zmq.auth.load_certificate("certs/server.key")

cli = ctx.socket(zmq.REQ)
cli.curve_secretkey = client_secret
cli.curve_publickey = client_public
cli.curve_serverkey = server_public
cli.connect("tcp://server.example.com:5555")
```

#### Inter-Thread Pipeline (C++, cppzmq)

```cpp
#include <iostream>
#include <string>
#include <thread>
#include <zmq.hpp>

int main() {
  zmq::context_t ctx(1);

  zmq::socket_t sink(ctx, zmq::socket_type::pull);
  sink.bind("inproc://frames");

  std::thread producer([&ctx] {
    zmq::socket_t push(ctx, zmq::socket_type::push);     // one socket per thread
    push.connect("inproc://frames");
    for (int i = 0; i < 3; ++i) {
      std::string msg = "frame-" + std::to_string(i);
      push.send(zmq::buffer(msg), zmq::send_flags::none);
    }
  });

  for (int i = 0; i < 3; ++i) {
    zmq::message_t m;
    auto r = sink.recv(m, zmq::recv_flags::none);
    if (r) {
      std::cout << std::string(static_cast<char*>(m.data()), m.size()) << "\n";
    }
  }
  producer.join();
}
```

**Output** (illustrative)

```text
frame-0
frame-1
frame-2
```

### Brokered Message Queue Systems

#### The AMQP Model (RabbitMQ)

In AMQP 0-9-1, producers publish to an **exchange**, which routes messages to **queues** according to **bindings** and a routing key. Consumers read from queues and acknowledge each message.

```mermaid
flowchart LR
    P["Producer"]
    X["Exchange (direct, fanout, topic, or headers)"]
    Q1["Queue: tasks.vision"]
    Q2["Queue: telemetry.archive"]
    DLX["Dead-letter exchange and queue"]
    C1["Consumer A"]
    C2["Consumer B"]
    C3["Archiver"]
    P -->|"publish with routing key"| X
    X -->|"binding: tasks.*"| Q1
    X -->|"binding: telemetry.#"| Q2
    Q1 --> C1
    Q1 --> C2
    Q2 --> C3
    Q1 -.->|"rejected, expired, or overflowed"| DLX
```

| Exchange type | Routing rule |
| --- | --- |
| `direct` | Exact match of routing key to binding key |
| `fanout` | Copy to every bound queue |
| `topic` | Pattern match on dot-separated words (`*` = one word, `#` = zero or more) |
| `headers` | Match on message header attributes |

Reliability features: **publisher confirms** (the broker acknowledges receipt), **consumer acknowledgments** (`ack`, `nack`, `reject`), **prefetch** (`basic.qos`) to bound unacknowledged in-flight messages per consumer, **persistent messages** and **durable queues**, **message and queue TTL**, and **dead-letter exchanges** for rejected or expired messages. Quorum queues replicate with Raft consensus for high availability, and streams offer a log-style, replayable model.

#### The Log Model (Kafka and Similar)

Kafka stores messages in **topics** split into **partitions**. Each partition is an ordered, append-only log with replicas on several brokers. Producers choose the partition (usually by hashing a key), and consumers in a **consumer group** divide partitions among themselves and track an **offset** per partition.

- **Ordering** is guaranteed only within a partition. Use the robot ID as the key to keep one robot's events ordered.
- **Retention** is by time or size, or by key compaction (keep the latest value per key), so consumers can replay history, rebuild state, or add a new consumer later.
- **Scaling** parallelism is bounded by the partition count: a consumer group has at most one active consumer per partition.
- **Durability and delivery** depend on producer settings (`acks=all`, idempotent producer) and on replication and in-sync-replica settings.
- Recent versions run the cluster metadata layer on Kafka's own Raft-based KRaft mode instead of an external ZooKeeper ensemble.

#### Other Systems

| System | Model | Notes for robotics and automation |
| --- | --- | --- |
| **NATS** (core) | Lightweight subject-based pub/sub and request/reply (wildcards `*` and `>`) | At-most-once, very small footprint, suited to edge and microservices |
| **NATS JetStream** | Persistent streams and consumers on NATS | Adds replay, acknowledgments, and deduplication windows |
| **Redis Streams** | Append-only log with consumer groups (`XADD`, `XREADGROUP`, `XACK`) | Convenient when Redis is already deployed. Durability depends on persistence settings. |
| **Apache Pulsar** | Separate compute (brokers) and storage layers, multi-tenancy, geo-replication | Heavier operations than Kafka or NATS |
| **ActiveMQ Artemis** | Broker supporting JMS and several wire protocols (AMQP, MQTT, STOMP) | Common in enterprise Java environments |
| **MQTT brokers** | Lightweight publish/subscribe with three QoS levels (0, 1, 2) over TCP | Typical for constrained devices and telemetry |
| **Cloud queues (SQS and similar)** | Managed queues with visibility timeouts and optional FIFO | No broker operations, but WAN latency and per-request costs |
| **NNG / nanomsg** | Brokerless scalability protocols (pair, pubsub, reqrep, pipeline, survey, bus) | A ZeroMQ alternative under the MIT license, with its own wire protocol, so it does not interoperate with ZeroMQ |

#### Delivery Semantics

| Semantics | Meaning | How it is achieved | Cost |
| --- | --- | --- | --- |
| **At-most-once** | A message is delivered zero or one time; loss is possible | Fire and forget (ZeroMQ PUB, MQTT QoS 0, NATS core) | Lowest latency |
| **At-least-once** | Delivered one or more times; duplicates are possible | Acknowledge after processing and redeliver on timeout (RabbitMQ acks, Kafka commit-after-process, SQS) | Consumers must tolerate duplicates |
| **Exactly-once (effective)** | The *effect* of processing happens once | At-least-once delivery plus **idempotent processing** (dedupe keys), or transactions that atomically bind consumption and output within one system | Extra state and coordination |

True exactly-once delivery across arbitrary networks and external side effects (such as moving a physical actuator) is not achievable by messaging alone. What systems offer is exactly-once *processing* inside a bounded scope. For commands with physical effects, make the command idempotent (a target pose with a command ID) rather than relative ("move 10 cm") so a duplicate is harmless.

A common reliability pattern for consumers is **acknowledge after the side effect is durable**, and for producers the **outbox pattern**: write the state change and the outgoing message in one local database transaction, then a relay publishes outbox rows, guaranteeing that a state change is never lost or published without being committed.

#### RabbitMQ Work Queue with Acknowledgments (Python, pika)

```python
import json
import uuid
import pika

params = pika.ConnectionParameters("broker.example.com", heartbeat=30)
conn = pika.BlockingConnection(params)
ch = conn.channel()

# Dead-letter exchange and queue for messages that are rejected or expired
ch.exchange_declare("dlx", "fanout", durable=True)
ch.queue_declare("tasks.dead", durable=True)
ch.queue_bind("tasks.dead", "dlx")

ch.queue_declare(
    queue="tasks.vision",
    durable=True,
    arguments={"x-queue-type": "quorum", "x-dead-letter-exchange": "dlx"},
)

# Producer side: publisher confirms and persistence
ch.confirm_delivery()
ch.basic_publish(
    exchange="",
    routing_key="tasks.vision",
    body=json.dumps({"frame_id": 42}).encode(),
    properties=pika.BasicProperties(
        delivery_mode=2,                       # persistent
        message_id=str(uuid.uuid4()),          # dedupe key for idempotent consumers
        expiration="60000",                    # drop if not consumed within 60 s
    ),
    mandatory=True,
)

# Consumer side: at most one unacknowledged message per worker
ch.basic_qos(prefetch_count=1)

def on_message(channel, method, props, body):
    try:
        job = json.loads(body)
        # process the job; skip it if props.message_id was already handled
        channel.basic_ack(method.delivery_tag)               # ack after the work is done
    except Exception:
        channel.basic_nack(method.delivery_tag, requeue=False)   # goes to the dead-letter queue

ch.basic_consume(queue="tasks.vision", on_message_callback=on_message)
ch.start_consuming()
```

#### Kafka Producer and Consumer with Manual Commit (Python, confluent-kafka)

```python
from confluent_kafka import Consumer, Producer

producer = Producer({
    "bootstrap.servers": "kafka1:9092",
    "enable.idempotence": True,        # no duplicates from producer retries
    "acks": "all",                     # wait for all in-sync replicas
})
producer.produce("fleet.telemetry", key=b"amr-017", value=b'{"battery_pct": 87}')
producer.flush()

consumer = Consumer({
    "bootstrap.servers": "kafka1:9092",
    "group.id": "fleet-analytics",
    "enable.auto.commit": False,       # commit only after processing
    "auto.offset.reset": "earliest",
})
consumer.subscribe(["fleet.telemetry"])

while True:
    msg = consumer.poll(1.0)
    if msg is None:
        continue
    if msg.error():
        print("error:", msg.error())
        continue
    handle(msg.key(), msg.value())     # store results idempotently, for example keyed by partition and offset
    consumer.commit(message=msg)       # at-least-once: a crash before this line causes redelivery
```

### Choosing Between ZeroMQ and Brokered Queues

| Requirement | Leans toward |
| --- | --- |
| Lowest latency between processes or hosts, no extra service to run | ZeroMQ (`inproc`, `ipc`, `tcp`) |
| Custom topologies (pipelines, proxies, direct peer links) | ZeroMQ |
| Messages must survive process and broker restarts | Broker with durable queues or a log (RabbitMQ, Kafka, JetStream) |
| Replay of history, multiple independent consumers, audit trail | Log (Kafka, JetStream, Redis Streams) |
| Complex routing rules, per-message TTL, dead-lettering, priorities | RabbitMQ or another AMQP broker |
| Thousands of constrained devices connecting to a central point | MQTT broker |
| Operations team prefers managed services | Cloud queues |
| Strict ordering per entity at scale | Partitioned log keyed by entity |
| Request/reply to named services with retries and discovery | Majordomo-style ZeroMQ broker, or an RPC framework |

```mermaid
flowchart TD
    A{"Must messages survive process or host failure?"}
    A -- "Yes" --> B{"Need replay of history or many independent consumers?"}
    B -- "Yes" --> L["Log: Kafka, JetStream, Redis Streams"]
    B -- "No" --> Q["Durable broker queues: RabbitMQ, SQS, Artemis"]
    A -- "No" --> C{"Brokerless acceptable and endpoints are known or discoverable?"}
    C -- "Yes" --> Z["ZeroMQ or NNG patterns"]
    C -- "No" --> D{"Many constrained clients over unreliable links?"}
    D -- "Yes" --> M["MQTT broker"]
    D -- "No" --> N["Lightweight broker: NATS core"]
```

Mixed architectures are common: ZeroMQ for on-robot, latency-sensitive streams between processes, a broker or log for edge-to-cloud flows where durability, replay, and multi-consumer fan-out matter, and a gateway process that republishes selected data from one to the other.

### Robotics and Automation Design Patterns

1. **Sensor fan-out.** One PUB socket per sensor driver (or one per subsystem) with hierarchical topics. Consumers subscribe to the prefixes they need. Use a small HWM, or `ZMQ_CONFLATE` for latest-state streams, so slow consumers see recent data rather than stale backlog.
2. **Command channel with a watchdog.** The robot exposes a ROUTER (or REP) socket for commands. Commands carry sequence numbers and idempotency keys, and the robot-side controller stops or holds safely if heartbeats or periodic commands stop arriving within a timeout. Do not rely on TCP alone to report a lost operator.
3. **Perception worker pool.** A broker with ROUTER sockets (or PUSH/PULL for fire-and-forget) distributes frames to inference workers. Bound the in-flight count so a slow worker cannot accumulate unbounded work, and drop or conflate when only the newest frame matters.
4. **Inter-thread pipelines.** `inproc` PUSH/PULL or PAIR sockets connect threads inside one process with no locks in application code, and they make a later split into multiple processes a one-line endpoint change.
5. **Event bus.** An XPUB/XSUB proxy on a well-known endpoint decouples publishers from subscribers. Subscription events observed on the XPUB side tell you who is interested.
6. **Discovery.** Static endpoint configuration is the most predictable choice. Dynamic discovery libraries such as Zyre (peer-to-peer discovery over UDP beacons built on ZeroMQ) are options on a single LAN, but multicast and broadcast discovery commonly fail across Wi-Fi isolation, VPNs, and container networks.
7. **Recording and replay.** A subscriber that writes frames to disk gives a simple data logger. For long retention and replay across restarts, forward the stream into a log system.
8. **Serialization discipline.** Put schema id and version in a header frame, keep one serialization format per topic, and add monotonic sequence numbers and source timestamps from a synchronized clock (NTP or PTP).
9. **Safety boundary.** Keep emergency stops, interlocks, and servo loops on dedicated safety-rated or real-time transports. Use messaging for supervisory and perception-level flows, and design for a safe state on any loss of messages.
10. **Process isolation.** Run risky components (a vision model, a planner) in separate processes behind ZeroMQ sockets so a crash does not take down the controller, then supervise and restart them.

### Observability, Testing, and Operations

- **Socket monitoring**: `zmq_socket_monitor` (or `socket.get_monitor_socket()` in pyzmq) emits events such as connected, disconnected, handshake succeeded, and handshake failed, which are the best source of truth for link health.
- **Message tracing**: place a proxy with a capture socket, or add a subscriber that logs topics, sequence numbers, and sizes.
- **Metrics to track**: message rate, queue fill (approximated by your own counters), send and receive latency from source timestamps, gap counts from sequence numbers, reconnect counts, and drop counts at HWM events.
- **Testing**: use `inproc://` or `ipc://` endpoints in unit tests, `bind_to_random_port` for TCP tests, `LINGER=0` on teardown, and explicit synchronization (a readiness message) instead of `sleep` for slow joiners. Inject faults by killing peers, delaying packets, and dropping connections with a network-impairment tool.
- **Resource limits**: set `ZMQ_MAXMSGSIZE`, bound HWMs, and avoid unbounded application-side queues. File descriptor limits matter when one process holds many connections.
- **Version management**: pin `libzmq`, binding, and broker versions across the fleet. Roll out schema changes by adding fields and keeping old readers working.
- **Broker operations**: monitor queue depth, consumer lag, unacknowledged message counts, disk usage, replication health, and certificate expiry.

### Common Pitfalls

- **Assuming ZeroMQ persists messages.** Messages in a socket's pipes vanish when the process exits, and there is no broker behind them.
- **Sharing a socket across threads.** ZeroMQ sockets are not thread-safe, and doing so causes crashes or corrupted state. Use one socket per thread, or `inproc` links between threads.
- **Blocking forever.** Use poll timeouts, `DONTWAIT`, and `RCVTIMEO`/`SNDTIMEO`. A blocked `recv()` on a dead peer stalls a control thread.
- **Hanging at shutdown.** Closing a context with unsent messages blocks until `LINGER` expires, so set `LINGER` explicitly (commonly `0`) for sockets you are discarding. The default is infinite per the libzmq documentation, which varies with context options and version.
- **Reusing a stuck REQ socket** after a timeout. Close it and create a fresh one.
- **Slow joiner surprises** and missing "first messages". Synchronize readiness or publish snapshots.
- **Silent drops on PUB/ROUTER.** PUB drops at the HWM, and ROUTER drops messages for unknown identities unless `ZMQ_ROUTER_MANDATORY` is set. Count gaps with sequence numbers.
- **Large HWMs that hide overload** and create seconds of latency. Prefer small buffers and explicit load shedding for real-time data.
- **Retrying non-idempotent commands** without an idempotency key.
- **Using wildcards and regexes** in ZeroMQ subscriptions. Only byte-prefix matching exists, so design topic names accordingly.
- **Multicast assumptions** on Wi-Fi, VPN, and container networks. Prefer unicast TCP and a proxy.
- **Mismatched socket types** (for example PUB to REP) fail the handshake or never deliver. Verify pairs against the compatibility table.
- **Unbounded dedupe caches and consumer state**, which grow until the process runs out of memory. Expire entries.
- **Treating broker acks as end-to-end acks.** A broker acknowledgment means the broker has the message, not that the robot executed the command. Add an application-level confirmation (for example a status message with the command ID).
- **Kafka partition hot spots and rebalances.** Poor keys concentrate load on one partition, and long processing between polls can trigger consumer group rebalances.
- **Ignoring clock skew.** Event ordering by timestamp across machines needs synchronized clocks. Use sequence numbers for per-source ordering.
- **Leaving endpoints unauthenticated** on shared networks. Use CURVE (or an encrypted tunnel) and per-device keys.

### Comparison with Other Middleware

| Aspect | ZeroMQ | Brokered MQ (RabbitMQ, Kafka) | MQTT broker | DDS (Data Distribution Service, brokerless typed pub/sub standard used by ROS 2) | gRPC (RPC framework over HTTP/2 using Protocol Buffers) |
| --- | --- | --- | --- | --- | --- |
| Architecture | Library, brokerless | Central or clustered broker | Central broker | Brokerless with automatic discovery | Client/server |
| Persistence | None built in | Yes (queues or log) | Optional (retained messages, persistent sessions) | Via QoS durability settings | None (request/response) |
| Typed schema and discovery | None (bytes only) | Message properties, schema registries (Kafka ecosystem) | Topic strings | Typed topics, automatic discovery | `.proto` service definitions |
| Delivery guarantees | Application-built | At-least-once, effective exactly-once | QoS 0, 1, 2 per hop | QoS profiles | Per-call status, retries |
| Latency | Very low | Higher (network hop plus storage) | Moderate | Low | Low to moderate |
| Typical robotics role | On-robot and LAN data paths, custom patterns | Fleet and cloud pipelines, event sourcing | Telemetry from many devices | Robot-internal communication in ROS 2 | Service APIs and SDKs |

[Unverified] Quantitative claims about throughput or latency depend heavily on payload sizes, hardware, tuning, and library versions. Benchmark with your own messages and network.

**Conclusion**

ZeroMQ gives robotics systems a small, fast, brokerless toolkit: patterns such as PUB/SUB, REQ/REP, ROUTER/DEALER, and PUSH/PULL are composed across `inproc`, `ipc`, and `tcp` transports, but persistence, schemas, and reliability must be added by the application. Brokered message queue systems supply those missing capabilities (durable queues, acknowledgments, routing, replayable logs) at the cost of extra infrastructure and latency. Effective architectures choose by data class: freshness-oriented streams use drop or conflate semantics with small buffers, commands use timeouts, heartbeats, and idempotency keys, and durable event flows use a broker or log with consumer-side deduplication. Secure every networked endpoint, bound every queue, and keep hard real-time control and safety functions on deterministic transports.

**Related Topics**

- ZeroMQ Guide patterns in depth: Paranoid Pirate, Majordomo, Titanic, Binary Star, Freelance
- ZMTP, CurveZMQ, and ZAP specifications
- NNG and nanomsg scalability protocols
- RabbitMQ internals: quorum queues, streams, federation, and shovel
- Kafka architecture: partitions, replication, consumer groups, compaction, and exactly-once semantics
- NATS and JetStream design
- Queueing theory for message systems: M/M/1, M/M/c, and backpressure analysis
- Idempotency, outbox, and saga patterns for command APIs
- Serialization formats: Protocol Buffers, MessagePack, FlatBuffers, and CBOR
- Network fault injection and chaos testing for robot fleets
- Time synchronization (NTP, PTP) and timestamp design in distributed data pipelines
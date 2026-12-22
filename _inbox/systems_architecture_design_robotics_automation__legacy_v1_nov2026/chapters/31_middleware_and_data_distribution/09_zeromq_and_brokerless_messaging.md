## ZeroMQ and Brokerless Messaging


### Overview and Scope

**ZeroMQ** (also written ØMQ or ZMQ) is an embeddable asynchronous messaging library, not a message broker. Applications link against it (the reference implementation is `libzmq`, written in C++ with a C API) and get sockets that carry whole messages over in-process, inter-process, TCP, and multicast transports. There is no central server process: peers connect to each other directly. This is **brokerless messaging**.

In robotics and automation, brokerless messaging is attractive because the data path between a sensor driver and its consumers has no extra hop, no single point of failure, and no broker to deploy, secure, and monitor on the robot. The cost is that features a broker or full middleware would supply (discovery, durability, schemas, introspection, quality-of-service policies) must be designed in by the application.

This reference covers:

- Brokered versus brokerless trade-offs and connection-count arithmetic.
- The library architecture: contexts, sockets, I/O threads, pipes, transports, and the ZMTP wire protocol.
- Socket patterns (PUB/SUB, REQ/REP, DEALER/ROUTER, PUSH/PULL, PAIR, XPUB/XSUB) and their precise delivery semantics.
- Queueing, high-water marks, staleness, and memory-bound calculations.
- Working examples in Python (`pyzmq`) and C++ (`cppzmq`).
- Reliability patterns, discovery, security (CURVE), monitoring, serialization, concurrency rules, and performance.
- Robotics topologies, comparison with alternatives, and common pitfalls.

Behavior described here may vary by `libzmq` version, binding version, operating system, and build options. Verify against the version you deploy, and measure on your target hardware.

### Brokered versus Brokerless Messaging

A **broker** is an intermediary process that receives messages from producers and routes, stores, or forwards them to consumers (typical examples: MQTT brokers, AMQP brokers such as RabbitMQ, and log-based systems such as Kafka). In a **brokerless** design, endpoints exchange messages directly and any routing logic lives in the endpoints, in the library, or in optional stateless intermediaries.

| Property | Brokered | Brokerless (ZeroMQ style) |
| --- | --- | --- |
| Network hops per message | Two (producer to broker, broker to consumer) | One |
| Single point of failure | The broker (unless clustered) | None inherent; each peer fails independently |
| Discovery | Peers only need the broker's address | Peers need each other's addresses or a discovery mechanism |
| Durability and replay | Often built in (queues, logs) | Not provided; must be built or delegated to a logger |
| Slow-consumer handling | Broker buffers (bounded by broker policy) | Buffering in each peer's queues, bounded by high-water marks |
| Operational footprint | Extra service to deploy, secure, monitor | Library only |
| Central policy and observability | Natural place for auth, quotas, tracing | Must be added per application or via a proxy |
| Typical use | Enterprise integration, IoT fleets, event streaming | Low-latency data planes, robot-local IPC, HPC, trading |

#### Connection Arithmetic

With $M$ publishers and $N$ subscribers connected directly, the number of connections is:

$$C_{\text{direct}} = M \cdot N$$

Placing a single stateless forwarding intermediary (for example an XSUB/XPUB proxy) between them reduces this to:

$$C_{\text{proxy}} = M + N$$

For a full mesh of $N$ peers that all talk to each other, the number of links is $\tfrac{N(N-1)}{2}$. Direct connectivity is cheap on a robot with a dozen processes but needs structure at fleet scale.

**Key Points**:

- "Brokerless" describes the default data path, not a prohibition on intermediaries. Stateless proxies, device-style forwarders, and optional registries are common and remain compatible with the model.
- Removing the broker removes its services. Every capability it supplied (naming, persistence, authorization, monitoring) becomes a design decision.

### Library Architecture

#### Contexts, Sockets, and I/O Threads

A **context** is the container for all sockets in a process. It owns the I/O thread pool and the registry of in-process endpoints. Contexts are thread-safe. A **ZeroMQ socket** is an asynchronous message endpoint, which is not the same as an OS socket. When an application calls `send`, the message is placed into a per-peer **pipe** (an in-memory queue), and `libzmq`'s background I/O threads transfer it over the network. Receiving works in reverse. This is why `send` normally returns before the bytes leave the machine, and why a message accepted by `send` can still be lost if the process exits first.

```mermaid
flowchart LR
    subgraph APP["Application thread"]
        A["zmq socket (send / recv)"]
    end
    subgraph LIB["libzmq"]
        P1["Pipe to peer 1 (queue, bounded by HWM)"]
        P2["Pipe to peer 2 (queue, bounded by HWM)"]
        IO["I/O thread(s): reconnect, framing, batching"]
    end
    A --> P1
    A --> P2
    P1 --> IO
    P2 --> IO
    IO --> T1["TCP / IPC / PGM transport"]
    IO --> T2["inproc: direct pipe, no I/O thread"]
    T1 --> R1["Remote peer socket"]
```

The default context uses one I/O thread, which is enough for roughly a gigabit per second of traffic according to the library's documentation. Increase it with the `ZMQ_IO_THREADS` context option for heavier loads. Pure `inproc` traffic does not use I/O threads.

#### Transports

| Transport | Endpoint form | Notes |
| --- | --- | --- |
| `inproc` | `inproc://name` | Between sockets in the same process and context. Fastest; no serialization required by the library. Since libzmq 4.x, connect-before-bind is allowed |
| `ipc` | `ipc:///tmp/robot.sock` | Unix domain sockets. Access is controlled by file permissions. Linux also supports abstract names (`ipc://@name`). Windows availability depends on version |
| `tcp` | `tcp://host:port` | General-purpose; supports IPv4 and, with `ZMQ_IPV6`, IPv6 |
| `pgm` / `epgm` | `epgm://iface;239.192.1.1:5555` | Reliable multicast via OpenPGM; requires a build with PGM support; PUB/SUB only |
| `udp` | `udp://...` | Used by the draft RADIO/DISH sockets |
| `ws` / `wss` | `ws://host:port` | WebSocket transports, available in recent releases and build-dependent |
| `vmci`, `tipc` | various | Platform-specific; rarely used in robotics |

The address in `bind` may use wildcards (`tcp://*:5556`). The address in `connect` must name a concrete host.

#### Bind and Connect Semantics

Either side of a pairing may bind, and the choice is independent of data direction. The rule of thumb is that the **stable, long-lived endpoint binds** and the more dynamic endpoints connect, so a publisher can bind while subscribers come and go, or a proxy can bind while both publishers and subscribers connect. Connecting peers do not need the bound endpoint to exist yet: `libzmq` reconnects automatically in the background.

Reconnection backoff is controlled by `ZMQ_RECONNECT_IVL` (initial delay, default 100 ms) and `ZMQ_RECONNECT_IVL_MAX`. When the maximum is greater than zero, the delay doubles on each attempt up to that cap:

$$t_k = \min\!\left(t_0 \cdot 2^{k},\; t_{\max}\right)$$

#### Messages and Frames

A **message** is an opaque blob of bytes with a length. A **multipart message** is a sequence of frames delivered **atomically**: a receiver gets all frames or none. The library imposes no encoding on the payload.

#### The ZMTP Wire Protocol

Peers speak the **ZeroMQ Message Transport Protocol (ZMTP)**; version 3.x is specified in the ZeroMQ RFCs (RFC 23, with 3.1 extending it in RFC 37). Key elements:

| Element | Description |
| --- | --- |
| Greeting | Fixed 64-byte exchange announcing version, security mechanism, and whether the peer acts as a server |
| Handshake | Mechanism-specific (NULL, PLAIN, CURVE, GSSAPI); ends with a READY command that carries the socket type and optional identity |
| Frame header | A flags byte (bit 0: MORE, bit 1: LONG, bit 2: COMMAND) followed by a length of 1 or 8 bytes |
| Commands | Handshake commands plus, in 3.1, PING/PONG heartbeats and SUBSCRIBE/CANCEL |

The READY handshake is why mismatched socket types (for example a PUB connecting to a REP) are rejected at connection time rather than corrupting a stream. Compatible pairings are listed in the next section.

### Socket Patterns

A pattern fixes the topology, routing, and failure behavior of a socket type. Stable socket types:

| Pair | Topology | Outbound routing | Inbound routing |
| --- | --- | --- | --- |
| PUB to SUB | One-to-many fan-out | Copy to every matching subscriber | Subscriber filters by prefix |
| REQ to REP | Request-reply, strict lockstep | REQ round-robins across peers | REP replies to the last requester |
| DEALER to ROUTER | Asynchronous request-reply | DEALER round-robins; ROUTER addresses by identity | DEALER fair-queues; ROUTER prefixes the sender identity |
| PUSH to PULL | Pipeline (work distribution) | PUSH round-robins | PULL fair-queues |
| PAIR to PAIR | Exclusive one-to-one | Single peer | Single peer |
| XPUB to XSUB | Proxy-friendly PUB/SUB | XPUB forwards and receives subscriptions as messages | XSUB sends subscriptions upstream |

Draft socket types (CLIENT/SERVER, RADIO/DISH, SCATTER/GATHER, PEER, CHANNEL, DGRAM) exist behind the `ZMQ_BUILD_DRAFT_API` build option. They are not covered by compatibility guarantees, and some are the only thread-safe sockets in the library [Unverified: draft status and stability vary by release]. Prefer stable types for production.

#### PUB/SUB

- **Filtering:** A subscription is a **byte-prefix match against the start of the first frame**. An empty subscription matches everything. With `tcp` and other connected transports, modern versions filter at the publisher so unwanted messages are not sent.
- **Prefix hazard:** Subscribing to `joint_state` also matches `joint_state_raw`. Use a delimiter in the topic (`joint_state` , or `robot1/arm/joint_state/`) and subscribe including the delimiter.
- **No back-pressure:** A PUB socket never blocks. When a subscriber's queue reaches the high-water mark, further messages to that subscriber are dropped.
- **Slow joiner:** A subscription takes time to propagate (connection setup, handshake, subscription message). Messages published before that completes are lost. Fix with a synchronization handshake or a last-value cache (below), not with `sleep` in production.
- **One-way:** SUB sockets cannot send.

#### REQ/REP

REQ and REP enforce strict alternation. A REQ must `recv` before it can `send` again, otherwise `send` fails with `EFSM`. REQ adds an empty delimiter frame to the envelope and REP strips and restores it. If the peer dies mid-exchange, the REQ socket is stuck waiting. This is the single most common cause of hangs in naive code, and the reason for the retry pattern below. `ZMQ_REQ_RELAXED` and `ZMQ_REQ_CORRELATE` relax the lockstep.

#### DEALER/ROUTER

- **DEALER** is an asynchronous REQ: it sends and receives freely, with no envelope added.
- **ROUTER** prepends the sender's **routing identity** as the first frame of every inbound message and uses the first frame of every outbound message to choose the destination peer. Messages to unknown or disconnected identities are **silently dropped** unless `ZMQ_ROUTER_MANDATORY` is set, in which case `send` fails with `EHOSTUNREACH`.
- Identities are auto-generated unless the peer sets `ZMQ_ROUTING_ID` (alias `ZMQ_IDENTITY`) before connecting. `ZMQ_ROUTER_HANDOVER` controls what happens when a new connection reuses an existing identity.
- A ROUTER receiving from a REQ peer sees `[identity, empty, body]`. From a DEALER with no delimiter it sees `[identity, body]`.

#### PUSH/PULL

PUSH distributes messages round-robin to connected PULL peers, and PULL fair-queues across senders. PUSH **blocks** on `send` when no peer is available or all peers are at their high-water mark, which provides natural back-pressure. This suits pipelines (frame source, N workers, result sink).

#### PAIR

Exclusive, bidirectional, one peer. Mainly used over `inproc` for thread-to-thread signaling. Do not use PAIR across a network for anything that must reconnect gracefully.

#### XPUB/XSUB and Proxies

XPUB delivers subscription and unsubscription events as ordinary messages (first byte `1` for subscribe, `0` for unsubscribe, followed by the topic). XSUB accepts subscription messages that it forwards upstream. Connected back to back with `zmq_proxy`, they form a stateless forwarder that carries subscriptions upstream and data downstream. XPUB also enables last-value caches and subscription-aware publishers.

#### Delivery Semantics Summary

| Socket | Behavior when queue is full (mute state) | Behavior with no connected peer |
| --- | --- | --- |
| PUB, XPUB | Drops the message for that subscriber | Message discarded (no one subscribed) |
| REQ | Blocks | Queues up to HWM unless `ZMQ_IMMEDIATE` is set; then blocks |
| REP | Drops | Not applicable (replies to a known requester) |
| DEALER | Blocks | Queues up to HWM unless `ZMQ_IMMEDIATE` is set; then blocks |
| ROUTER | Drops (or `EAGAIN` with `ZMQ_ROUTER_MANDATORY`) | Drops (or `EHOSTUNREACH` with mandatory) |
| PUSH | Blocks | Blocks |
| PAIR | Blocks | Blocks |

None of these patterns provides end-to-end delivery guarantees. A process crash, a TCP reset, or a drop at a full queue can lose messages. Reliability beyond "best effort in order, per connection" is the application's responsibility.

### Queues, High-Water Marks, and Staleness

Each pipe is bounded by the **high-water mark (HWM)**, in messages (not bytes): `ZMQ_SNDHWM` and `ZMQ_RCVHWM`, default 1000 each. Kernel socket buffers (`ZMQ_SNDBUF`, `ZMQ_RCVBUF`) add additional buffering below the library. HWM and most other options take effect only if set **before** `bind` or `connect`.

#### Queue Growth

If a producer emits at rate $\lambda$ messages/s and a consumer drains at rate $\mu$ with $\lambda > \mu$, a queue with high-water mark $H$ fills in:

$$t_{\text{fill}} = \frac{H}{\lambda - \mu}$$

After that, the socket either drops (PUB) or blocks (PUSH, DEALER).

#### Staleness

By Little's Law ($L = \lambda W$), a full queue of $L = H$ messages drained at rate $\mu$ implies the oldest message waits:

$$W \approx \frac{H}{\mu}$$

For a 50 Hz consumer and the default $H = 1000$, a backlogged subscriber can be looking at data about 20 seconds old. For control and state streams this is usually worse than dropping. Mitigations: set a small HWM (1 to 4) for state topics, or use `ZMQ_CONFLATE` so only the newest message is retained.

#### Memory Bound

For a PUB socket with $N$ subscribers, mean message size $\bar{s}$, and send HWM $H_{\text{snd}}$, the worst-case queued memory in the publisher is roughly:

$$M_{\text{pub}} \approx N \cdot H_{\text{snd}} \cdot \bar{s}$$

For 10 subscribers of 2 MB point clouds with the default HWM of 1000, that is $10 \times 1000 \times 2\times10^{6} = 2\times10^{10}$ bytes (20 GB). With $H_{\text{snd}} = 2$ it is 40 MB. Always size HWM with message size in mind. This estimate ignores kernel buffers and any copies the application holds.

#### Fan-Out Bandwidth

Over unicast transports, a publisher sends one copy per subscriber:

$$B = N \cdot r \cdot s$$

With $N = 10$, $r = 30$ Hz, $s = 2$ MB, $B = 600$ MB/s (about 4.8 Gbit/s), which exceeds a 1 GbE link. Options: keep consumers on the same host and use `ipc` or `inproc`, reduce rate or resolution, compress, or use multicast (`epgm`) on a suitable network, bearing in mind that PGM adds its own reliability and configuration requirements.

### Practical Examples (Python, pyzmq)

#### Example: Telemetry PUB/SUB with Conflation

The topic is a prefix inside a single frame, because `ZMQ_CONFLATE` supports only single-part messages.

```python
# publisher.py
import json
import time
import zmq

ctx = zmq.Context.instance()
pub = ctx.socket(zmq.PUB)
pub.setsockopt(zmq.SNDHWM, 10)      # small queue: stale telemetry is worse than none
pub.setsockopt(zmq.LINGER, 0)
pub.bind("tcp://*:5556")
time.sleep(0.3)                      # demo only: crude slow-joiner mitigation

period_s = 0.02                      # 50 Hz
t_next = time.monotonic()
for seq in range(500):
    body = {"seq": seq, "stamp_ns": time.time_ns(), "q": [0.01 * seq, -0.01 * seq]}
    pub.send(b"joint_state " + json.dumps(body).encode())   # trailing space = topic delimiter
    t_next += period_s                                      # absolute schedule: no cumulative drift
    time.sleep(max(0.0, t_next - time.monotonic()))
pub.close()
ctx.term()
```

```python
# subscriber.py
import json
import time
import zmq

TOPIC = b"joint_state "
ctx = zmq.Context.instance()
sub = ctx.socket(zmq.SUB)
sub.setsockopt(zmq.CONFLATE, 1)          # keep only the newest message; set before connect
sub.setsockopt(zmq.SUBSCRIBE, TOPIC)
sub.connect("tcp://127.0.0.1:5556")

try:
    while True:
        if sub.poll(timeout=1000):                       # milliseconds
            msg = json.loads(sub.recv()[len(TOPIC):])
            age_ms = (time.time_ns() - msg["stamp_ns"]) / 1e6   # wall clock: valid on one host,
            print(f"seq={msg['seq']} age={age_ms:.2f} ms")      # needs clock sync across hosts
        else:
            print("no data for 1 s: publisher down, or topic silent")
except KeyboardInterrupt:
    pass
finally:
    sub.close(linger=0)
    ctx.term()
```

**Output** (illustrative; values vary with hardware and load):

```text
seq=104 age=0.21 ms
seq=105 age=0.19 ms
...
no data for 1 s: publisher down, or topic silent
```

#### Example: Multi-Frame Envelope with a Versioned Header

Separating topic, header, and payload frames lets receivers route and validate without parsing the payload.

```python
import struct

HEADER = struct.Struct("<HHQQ")        # version, msg_type, seq, stamp_ns; '<' means no padding
assert HEADER.size == 20
VERSION = 1

def frames(topic: bytes, msg_type: int, seq: int, stamp_ns: int, payload: bytes) -> list[bytes]:
    return [topic, HEADER.pack(VERSION, msg_type, seq, stamp_ns), payload]

def parse(parts: list[bytes]):
    topic, header, payload = parts
    version, msg_type, seq, stamp_ns = HEADER.unpack(header)
    if version != VERSION:
        raise ValueError(f"unsupported header version {version}")
    return topic, msg_type, seq, stamp_ns, payload

# usage: pub.send_multipart(frames(b"lidar/front/", 7, 42, time_ns, blob))
#        parse(sub.recv_multipart())
```

#### Example: Request-Reply with Timeout and Retry (Lazy Pirate)

A REQ socket that times out cannot be reused (its state machine expects a reply), so the client closes it and opens a fresh one.

```python
import zmq

class LazyPirateClient:
    def __init__(self, endpoint: str, timeout_ms: int = 500, retries: int = 3) -> None:
        self._ctx = zmq.Context.instance()
        self._endpoint = endpoint
        self._timeout_ms = timeout_ms
        self._retries = retries
        self._sock = self._open()

    def _open(self) -> zmq.Socket:
        s = self._ctx.socket(zmq.REQ)
        s.setsockopt(zmq.LINGER, 0)
        s.connect(self._endpoint)
        return s

    def call(self, payload: bytes) -> bytes:
        for attempt in range(1, self._retries + 1):
            self._sock.send(payload)
            if self._sock.poll(self._timeout_ms, zmq.POLLIN):
                return self._sock.recv()
            self._sock.close(linger=0)         # discard the stuck socket
            self._sock = self._open()
        raise TimeoutError(f"no reply from {self._endpoint} after {self._retries} attempts")

if __name__ == "__main__":
    client = LazyPirateClient("tcp://127.0.0.1:5555")
    print(client.call(b"get_state"))
```

```python
# server.py
import json
import zmq

ctx = zmq.Context.instance()
rep = ctx.socket(zmq.REP)
rep.bind("tcp://*:5555")
while True:
    request = rep.recv()
    rep.send(json.dumps({"ok": True, "echo": request.decode()}).encode())
```

```mermaid
sequenceDiagram
    participant C as Client (REQ)
    participant S as Server (REP)
    C->>S: request (attempt 1)
    Note over C: poll times out. Close the socket and open a fresh REQ
    C->>S: request (attempt 2, same payload)
    S-->>C: reply
    Note over C,S: The server may execute duplicates. Make commands idempotent or carry a sequence ID
```

If each attempt independently succeeds with probability $p$, the chance that all $n$ attempts fail is:

$$P_{\text{fail}} = (1-p)^n$$

For $p = 0.9$ and $n = 3$ this is $0.001$. The independence assumption often fails in practice (a dead server fails all attempts), so pair retries with a failover or alerting path.

#### Example: Asynchronous Command Server (ROUTER) and Client (DEALER)

```python
# command_server.py
import zmq

ctx = zmq.Context.instance()
router = ctx.socket(zmq.ROUTER)
router.setsockopt(zmq.ROUTER_MANDATORY, 1)     # surface unroutable replies instead of dropping silently
router.bind("tcp://*:5570")

while True:
    ident, payload = router.recv_multipart()   # DEALER peers send no empty delimiter frame
    reply = b"ack:" + payload
    try:
        router.send_multipart([ident, reply])
    except zmq.ZMQError as exc:
        if exc.errno == zmq.EHOSTUNREACH:
            print("peer gone:", ident)
        else:
            raise
```

```python
# operator_client.py
import zmq

ctx = zmq.Context.instance()
dealer = ctx.socket(zmq.DEALER)
dealer.setsockopt(zmq.IDENTITY, b"operator-ui-1")   # stable identity, set before connect
dealer.connect("tcp://127.0.0.1:5570")
dealer.send(b"set_speed 0.4")
print(dealer.recv())                                # b'ack:set_speed 0.4'
```

#### Example: Stateless Intermediaries with `zmq.proxy`

A proxy gives publishers and subscribers a single stable rendezvous without adding state or persistence.

```python
# pubsub_proxy.py : publishers connect to :5557, subscribers connect to :5558
import zmq

ctx = zmq.Context.instance()
xsub = ctx.socket(zmq.XSUB)
xsub.bind("tcp://*:5557")
xpub = ctx.socket(zmq.XPUB)
xpub.bind("tcp://*:5558")
zmq.proxy(xsub, xpub)          # blocks until the context terminates

# rpc_proxy.py : clients (REQ/DEALER) connect to :5559, workers (REP/DEALER) connect to :5560
frontend = ctx.socket(zmq.ROUTER)
frontend.bind("tcp://*:5559")
backend = ctx.socket(zmq.DEALER)
backend.bind("tcp://*:5560")
zmq.proxy(frontend, backend)   # load-balances requests across workers; routes replies back
```

(The two proxies are separate processes. Each script above ends with its blocking `zmq.proxy` call.)

#### Example: Last-Value Cache for Late Joiners

An XPUB socket sees each new subscription, so a cache can replay the most recent value of a topic to a new subscriber, which removes the slow-joiner gap for state-like topics.

```python
import zmq

ctx = zmq.Context.instance()
upstream = ctx.socket(zmq.SUB)
upstream.setsockopt(zmq.SUBSCRIBE, b"")
upstream.connect("tcp://127.0.0.1:5556")        # a publisher using [topic, payload] frames
downstream = ctx.socket(zmq.XPUB)
downstream.setsockopt(zmq.XPUB_VERBOSE, 1)      # also report duplicate subscriptions
downstream.bind("tcp://*:5557")

poller = zmq.Poller()
poller.register(upstream, zmq.POLLIN)
poller.register(downstream, zmq.POLLIN)
cache: dict[bytes, bytes] = {}

while True:
    ready = dict(poller.poll())
    if downstream in ready:
        event = downstream.recv()
        if event[0] == 1:                       # subscribe message: 0x01 + topic prefix
            topic = event[1:]
            if topic in cache:                  # exact-match replay only
                downstream.send_multipart([topic, cache[topic]])
    if upstream in ready:
        topic, payload = upstream.recv_multipart()
        cache[topic] = payload
        downstream.send_multipart([topic, payload])
```

Limitations: replay reaches every subscriber of that topic (not only the new one), so consumers must tolerate duplicates. Prefix subscriptions match only if they equal a cached topic exactly. Treat this as a starting point.

#### Example: Latency Measurement

```python
# echo_server.py
import zmq
ctx = zmq.Context.instance()
rep = ctx.socket(zmq.REP)
rep.bind("tcp://127.0.0.1:5601")
while True:
    rep.send(rep.recv())

# rtt_client.py
import time
import numpy as np
import zmq

ctx = zmq.Context.instance()
req = ctx.socket(zmq.REQ)
req.connect("tcp://127.0.0.1:5601")
payload = b"x" * 64
rtt_us = np.empty(10_000)
for i in range(rtt_us.size):
    t0 = time.perf_counter_ns()
    req.send(payload)
    req.recv()
    rtt_us[i] = (time.perf_counter_ns() - t0) / 1e3
print(f"p50={np.percentile(rtt_us, 50):.1f} us  "
      f"p99={np.percentile(rtt_us, 99):.1f} us  max={rtt_us.max():.1f} us")
```

**Output**: A single line with the median, 99th percentile, and maximum round-trip time in microseconds. Exact values depend on CPU, kernel, scheduling, and Python overhead. Judge the transport by the tail (p99 and max), not the median, and repeat the test with realistic message sizes, with `ipc://`, and under CPU load. The `libzmq` source tree also ships benchmark tools (`local_lat`/`remote_lat`, `local_thr`/`remote_thr`) that avoid interpreter overhead.

#### Example: C++ Publisher with `cppzmq`, Including Zero-Copy

```cpp
#include <zmq.hpp>
#include <chrono>
#include <cstdint>
#include <string>
#include <thread>

// Called by libzmq (possibly from an I/O thread) when it no longer needs the buffer.
static void release(void* data, void* /*hint*/) { delete[] static_cast<std::uint8_t*>(data); }

int main() {
    zmq::context_t ctx{1};
    zmq::socket_t pub{ctx, zmq::socket_type::pub};
    pub.set(zmq::sockopt::sndhwm, 10);
    pub.set(zmq::sockopt::linger, 0);
    pub.bind("tcp://*:5556");

    for (int seq = 0; seq < 100; ++seq) {
        std::string frame = "joint_state " + std::to_string(seq);
        pub.send(zmq::buffer(frame), zmq::send_flags::none);      // copies the bytes

        const std::size_t n = 1 << 20;                            // 1 MiB frame, transferred without a copy
        auto* buf = new std::uint8_t[n]();
        zmq::message_t big(buf, n, release);                      // ownership passes to libzmq
        pub.send(big, zmq::send_flags::none);

        std::this_thread::sleep_for(std::chrono::milliseconds(20));
    }
}
```

The typed `set(zmq::sockopt::...)` API requires a recent `cppzmq`. The release function must be thread-safe and must not assume the thread that created the buffer.

### Reliability Patterns

The ZeroMQ Guide documents composable patterns for building reliability from unreliable primitives:

| Pattern | Purpose | Mechanism |
| --- | --- | --- |
| Lazy Pirate | Client-side request reliability | Timeout, close and reopen REQ, retry |
| Simple Pirate | Load-balanced workers behind a queue | REQ client, ROUTER/ROUTER queue, REQ workers announce "ready" |
| Paranoid Pirate | Detect dead workers and queues | Adds heartbeats in both directions and worker reconnect backoff |
| Majordomo | Service-oriented request brokering | Named services, worker registration, heartbeats (a lightweight broker pattern) |
| Freelance | Brokerless failover | Client holds a list of servers, tries them with timeouts |
| Binary Star | Active/passive server pair | Heartbeats plus a small state machine, with client failover |
| Clone | Reliable state replication | Snapshot over a request channel, updates over PUB/SUB, sequence numbers |
| Titanic | Disk-backed disconnected reliability | Persist requests, return a ticket, workers retry |

Library-level support for liveness: `ZMQ_HEARTBEAT_IVL` sends ZMTP PING commands at the given interval, `ZMQ_HEARTBEAT_TIMEOUT` sets how long to wait for any traffic after a PING (per the documentation, an unset timeout falls back to the interval), and `ZMQ_HEARTBEAT_TTL` tells the peer how long to wait before considering this side dead. Worst-case dead-peer detection time is approximately:

$$T_{\text{detect}} \lesssim T_{\text{ivl}} + T_{\text{timeout}}$$

Application-level heartbeats (periodic messages with sequence numbers) remain valuable because they verify that the **application** is alive, not just that the TCP connection is.

**Sequence numbers** on every stream let receivers detect loss, duplication, and reordering across reconnects. Pair them with an explicit resynchronization step (for example a state snapshot via REQ/REP) when a gap is detected.

### Service Discovery Without a Broker

ZeroMQ has no built-in naming service. Common approaches, in increasing flexibility:

1. **Static configuration:** well-known ports and hostnames in a config file. Simple and predictable; appropriate for single-robot deployments.
2. **Convention-based endpoints:** `ipc:///run/robot/<service>.sock` with the service name as the path.
3. **Registry service:** a small REQ/REP or ROUTER directory where services register `name -> endpoint` with a TTL, and clients look up. The registry is the only well-known address and is not on the data path.
4. **Beaconing:** UDP broadcast or multicast announcements. The ZeroMQ ecosystem's **Zyre** library implements the ZRE protocol for local-network peer discovery, using UDP beacons plus TCP connections for messaging and group semantics (the beacon port and details are implementation-specific, so check the documentation of your version).
5. **External systems:** DNS-SD/mDNS, Consul, etcd, or the orchestrator's service discovery, especially on fleets.

Whichever mechanism is used, define what happens when a service **moves**: because `connect` reconnects automatically to the same address, a relocated service needs either a stable address (a virtual IP or hostname) or clients that re-resolve and reconnect.

### Security

ZeroMQ security is a transport-level, per-connection feature. Mechanisms specified for ZMTP 3.x:

| Mechanism | Provides | Notes |
| --- | --- | --- |
| NULL | Nothing (default) | Anyone who can reach the port can connect |
| PLAIN | Username/password in clear text | Only suitable over an already-protected network |
| CURVE | Authentication and encryption using elliptic-curve keys (CurveZMQ) | Requires libsodium (or tweetnacl) at build time; clients authenticate by public key |
| GSSAPI | Kerberos-style authentication | Available in builds with GSSAPI support |

Authentication decisions are delegated to a **ZAP handler** (ZeroMQ Authentication Protocol), a REQ/REP service bound to the well-known `inproc://zeromq.zap.01` endpoint inside the process.

**Example**: CURVE with `pyzmq`'s authenticator (development settings are marked; production should allow only a directory of known client public keys).

```python
import zmq
import zmq.auth
from zmq.auth.thread import ThreadAuthenticator

ctx = zmq.Context.instance()

# Start the ZAP handler BEFORE creating the secured sockets.
auth = ThreadAuthenticator(ctx)
auth.start()
auth.allow("127.0.0.1")                                      # IP allow-list
auth.configure_curve(domain="*", location=zmq.auth.CURVE_ALLOW_ANY)   # DEV ONLY: any client key accepted

server_pub, server_sec = zmq.curve_keypair()
client_pub, client_sec = zmq.curve_keypair()

server = ctx.socket(zmq.REP)
server.curve_publickey = server_pub
server.curve_secretkey = server_sec
server.curve_server = True
server.bind("tcp://127.0.0.1:5580")

client = ctx.socket(zmq.REQ)
client.curve_publickey = client_pub
client.curve_secretkey = client_sec
client.curve_serverkey = server_pub                          # client must know the server's public key
client.connect("tcp://127.0.0.1:5580")

client.send(b"hello")
print(server.recv())                                         # b'hello'
server.send(b"world")
print(client.recv())                                         # b'world'

auth.stop()
```

Security guidance:

- Treat CURVE as one layer. Distribute keys through a secure channel, protect secret keys at rest, and plan rotation.
- Combine with network segmentation and firewall rules, and bind to specific interfaces (`tcp://10.0.0.5:5556`) rather than all interfaces unless required.
- Set `ZMQ_MAXMSGSIZE` on sockets that accept data from less-trusted peers, to bound memory use from oversized frames.
- Validate and bound every deserialized field regardless of transport security.
- A control endpoint (arm, enable motors, set speed) without authentication is a safety hazard as well as a security hole.

### Observability

Brokerless systems offer no central place to look, so build observability in:

- **Socket monitor:** `zmq_socket_monitor` publishes connection lifecycle events (connected, disconnected, handshake succeeded or failed, retried) on an inproc PAIR socket.

```python
import zmq
from zmq.utils.monitor import recv_monitor_message

EVENT_NAMES = {v: k for k, v in vars(zmq).items() if k.startswith("EVENT_") and k != "EVENT_ALL"}

monitor = sock.get_monitor_socket(zmq.EVENT_CONNECTED | zmq.EVENT_DISCONNECTED
| zmq.EVENT_HANDSHAKE_SUCCEEDED | zmq.EVENT_HANDSHAKE_FAILED_AUTH)
while monitor.poll(1000):
    evt = recv_monitor_message(monitor)
    print(EVENT_NAMES.get(evt["event"], evt["event"]), evt["endpoint"])
```

- **Application metrics:** per-topic message rate, sequence gaps, end-to-end age (receive time minus source timestamp), and queue depth proxies.
- **Tap proxy:** a SUB-side logger process that subscribes to all topics and writes a recording (with timestamps and sequence numbers) for replay and post-mortem analysis. Because ZeroMQ is not durable, a logger is the standard substitute for broker-side retention.
- **Tracing context:** carry a correlation or trace ID in the header frame.

### Message Design and Serialization

ZeroMQ transports bytes. The application owns the **schema**.

| Format | Characteristics | Fit |
| --- | --- | --- |
| JSON | Human-readable, slow, large | Debugging, low-rate configuration and control |
| MessagePack | Compact, schemaless | Quick prototypes, mixed-language telemetry |
| Protocol Buffers | Schema-defined, evolvable, compact | Commands and status with long-lived compatibility |
| FlatBuffers / Cap'n Proto | Zero-copy read access without a decode step | High-rate sensor data, large structured payloads |
| Raw buffers with a fixed header | Minimal overhead, shared memory-style layout | Images, point clouds (declare dtype, shape, strides, and endianness) |

Design rules:

1. **Use a header frame** with schema version, message type, sequence number, and source timestamp so receivers can validate and route before decoding.
2. **Version the schema** and define a compatibility policy (additive changes only within a major version).
3. **Define units and frames** explicitly: radians versus degrees, metres versus millimetres, coordinate frame IDs, quaternion component order, and the clock domain of each timestamp (monotonic, wall-clock, or hardware).
4. **Keep topic strings stable and hierarchical**, with delimiters: `robot1/arm/joint_state/`.
5. **Keep control and telemetry on separate sockets** (and often separate ports), so a flooded data stream cannot starve commands.

### Concurrency, Lifecycle, and Event Loops

**Threading rules**:

- Contexts are thread-safe. Standard sockets are **not**: use each socket from one thread at a time. Migrating a socket between threads is permitted only with a full memory barrier. Threads exchange work via `inproc` sockets rather than sharing a socket.
- Draft sockets (CLIENT/SERVER and others) are documented as thread-safe but require a build with the draft API.
- Do not use a context across `fork()`. The child should create its own context and sockets [behavior depends on libzmq version and binding].

**Shutdown**:

- `zmq_ctx_term` (`ctx.term()` in pyzmq) blocks until every socket is closed and all queued outbound messages are delivered or abandoned according to `ZMQ_LINGER`. A forgotten open socket makes shutdown hang.
- Set `ZMQ_LINGER` explicitly (`0` to discard pending messages, a bounded value to give them a chance to flush). Blocked calls in other threads return `ETERM`, which pyzmq raises as `zmq.ContextTerminated`; treat that as the signal to close and exit.
- `Context.destroy(linger=0)` in pyzmq closes all of its sockets and terminates the context.

**Event loops**: `zmq_poll` (or `Poller` in pyzmq, `zmq::poll` in cppzmq) waits on multiple sockets and file descriptors. For integration with external loops, a socket exposes `ZMQ_FD`, which is **edge-triggered**: after a wake-up, read `ZMQ_EVENTS` and drain until it reports nothing ready. `zmq.asyncio` provides awaitable sockets for `asyncio`.

```python
import asyncio
import zmq
import zmq.asyncio

async def listen(ctx: zmq.asyncio.Context) -> None:
    sub = ctx.socket(zmq.SUB)
    sub.setsockopt(zmq.SUBSCRIBE, b"joint_state ")
    sub.connect("tcp://127.0.0.1:5556")
    try:
        while True:
            frame = await sub.recv()        # yields to the event loop while waiting
            print(len(frame), "bytes")
    finally:
        sub.close(linger=0)

asyncio.run(listen(zmq.asyncio.Context()))
```

**In-process actor pattern**: worker threads own their sockets, receive commands and a shutdown signal on an `inproc` PAIR (or SUB) socket, and report results on an `inproc` PUSH. This avoids shared mutable state and locks.

### Performance and Real-Time Considerations

- **Batching:** the I/O thread batches small messages into larger TCP writes, which gives high throughput for small messages at the cost of some added latency. Tune only with measurements.
- **Copies:** `zmq_msg_init_data` (zero-copy send of an application buffer, with a free callback) and zero-copy receive into message objects avoid memcpy for large frames. Small messages are stored inline in the message object, which is an implementation detail.
- **Message size:** per-message overhead is small, but large frames occupy queue memory and lengthen head-of-line delay on a shared connection. Chunk very large blobs or dedicate a connection to them.
- **Latency:** ZeroMQ is designed for low latency, but it is **not a hard real-time transport**. Variance comes from I/O thread scheduling, the kernel network stack, queueing, garbage collection (in managed languages), and CPU contention [Inference: magnitude is system-dependent, so measure tail latency].
- **Reducing jitter on Linux** [version- and privilege-dependent]: pin processes and I/O threads (`ZMQ_AFFINITY`, CPU affinity), use the context options `ZMQ_THREAD_SCHED_POLICY` and `ZMQ_THREAD_PRIORITY` where your `libzmq` supports them, prefer `ipc` or `inproc` for local traffic, use a PREEMPT_RT kernel for the real-time side, and keep Python and other garbage-collected runtimes off the hard-real-time thread.
- **Safety:** treat ZeroMQ as a data plane. Emergency stop, current limiting, and watchdogs belong in firmware or hardware that does not depend on any message transport.
- **Embedded targets:** microcontrollers and small RTOS devices usually do not run `libzmq`. Typical practice is a gateway process that bridges a lightweight device protocol to ZeroMQ.

#### Socket Options Cheat Sheet

| Option | Applies to | Effect |
| --- | --- | --- |
| `ZMQ_SNDHWM` / `ZMQ_RCVHWM` | All | Per-pipe queue limit in messages (default 1000) |
| `ZMQ_LINGER` | All | Milliseconds to keep unsent messages at close/term (`0` discards, `-1` waits forever) |
| `ZMQ_SNDTIMEO` / `ZMQ_RCVTIMEO` | All | Blocking send/recv timeouts (returns `EAGAIN`) |
| `ZMQ_IMMEDIATE` | Connecting sockets | Queue messages only to completed connections |
| `ZMQ_CONFLATE` | PUB/SUB, PUSH/PULL, DEALER and others (single-part only) | Keep only the most recent message |
| `ZMQ_RECONNECT_IVL` / `_MAX` | Connecting sockets | Reconnect interval and exponential backoff cap |
| `ZMQ_HEARTBEAT_IVL` / `_TIMEOUT` / `_TTL` | Connection-oriented transports | ZMTP-level PING/PONG liveness |
| `ZMQ_MAXMSGSIZE` | All | Reject inbound messages larger than the limit |
| `ZMQ_ROUTER_MANDATORY` | ROUTER | Error on unroutable or backed-up peers instead of dropping |
| `ZMQ_ROUTING_ID` / `ZMQ_IDENTITY` | DEALER, REQ, ROUTER | Explicit peer identity |
| `ZMQ_XPUB_VERBOSE` | XPUB | Report all subscription messages, including duplicates |
| `ZMQ_REQ_RELAXED` / `ZMQ_REQ_CORRELATE` | REQ | Allow resending without a reply, and correlate replies to requests |
| `ZMQ_IPV6` | TCP | Enable IPv6 |
| `ZMQ_TOS` | TCP | IP type-of-service / DSCP marking for network QoS |
| `ZMQ_IO_THREADS` (context) | Context | Number of I/O threads |
| `ZMQ_MAX_SOCKETS` (context) | Context | Upper bound on sockets per context |

### Robotics Reference Topology

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 410" width="820" height="410" role="img">
<title>Robot-Local ZeroMQ Topology (svg_diagram)</title>
<rect x="0" y="0" width="820" height="410" fill="#ffffff" stroke="#b0bec5" />
<text x="410" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Robot-Local ZeroMQ Topology (svg_diagram)</text>
<text x="410" y="52" text-anchor="middle" font-family="sans-serif" font-size="12" font-style="italic" fill="#1a1a1a">Data plane: PUB/SUB telemetry (no broker; optional stateless proxy)</text>
<rect x="20" y="70" width="190" height="52" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="115" y="93" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Lidar driver</text>
<text x="115" y="111" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">PUB lidar/front/</text>
<rect x="20" y="140" width="190" height="52" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="115" y="163" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Camera driver</text>
<text x="115" y="181" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">PUB camera/left/</text>
<rect x="20" y="210" width="190" height="52" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="115" y="233" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Joint state publisher</text>
<text x="115" y="251" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">PUB joint_state/</text>
<rect x="315" y="110" width="190" height="110" rx="8" fill="#fff8e1" stroke="#f9a825" />
<text x="410" y="140" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">XSUB / XPUB proxy</text>
<text x="410" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">stateless forwarder</text>
<text x="410" y="178" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">subscriptions flow upstream,</text>
<text x="410" y="196" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">data flows downstream</text>
<rect x="610" y="70" width="190" height="52" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="705" y="93" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Perception</text>
<text x="705" y="111" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">SUB lidar/, camera/</text>
<rect x="610" y="140" width="190" height="52" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="705" y="163" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Recorder / logger</text>
<text x="705" y="181" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">SUB all topics</text>
<rect x="610" y="210" width="190" height="52" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="705" y="233" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Visualizer</text>
<text x="705" y="251" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">SUB joint_state/ (conflated)</text>
<line x1="210" y1="96" x2="313" y2="140" stroke="#37474f" stroke-width="2" marker-end="url(#zm)" />
<line x1="210" y1="166" x2="313" y2="166" stroke="#37474f" stroke-width="2" marker-end="url(#zm)" />
<line x1="210" y1="236" x2="313" y2="192" stroke="#37474f" stroke-width="2" marker-end="url(#zm)" />
<line x1="505" y1="140" x2="608" y2="96" stroke="#37474f" stroke-width="2" marker-end="url(#zm)" />
<line x1="505" y1="166" x2="608" y2="166" stroke="#37474f" stroke-width="2" marker-end="url(#zm)" />
<line x1="505" y1="192" x2="608" y2="236" stroke="#37474f" stroke-width="2" marker-end="url(#zm)" />
<line x1="20" y1="290" x2="800" y2="290" stroke="#90a4ae" stroke-width="1" stroke-dasharray="6,5" />
<text x="410" y="312" text-anchor="middle" font-family="sans-serif" font-size="12" font-style="italic" fill="#1a1a1a">Control plane: DEALER/ROUTER commands (separate port, authenticated, heartbeated)</text>
<rect x="20" y="330" width="190" height="52" rx="8" fill="#fce4ec" stroke="#c2185b" />
<text x="115" y="353" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Operator UI</text>
<text x="115" y="371" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">DEALER</text>
<rect x="315" y="330" width="190" height="52" rx="8" fill="#fce4ec" stroke="#c2185b" />
<text x="410" y="353" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Command server</text>
<text x="410" y="371" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">ROUTER (mandatory routing)</text>
<rect x="610" y="330" width="190" height="52" rx="8" fill="#fce4ec" stroke="#c2185b" />
<text x="705" y="353" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Motion controller</text>
<text x="705" y="371" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">inproc / ipc, hardware e-stop</text>
<line x1="210" y1="356" x2="313" y2="356" stroke="#37474f" stroke-width="2" marker-start="url(#zm)" marker-end="url(#zm)" />
<line x1="505" y1="356" x2="608" y2="356" stroke="#37474f" stroke-width="2" marker-start="url(#zm)" marker-end="url(#zm)" />
</svg>

Pattern selection guide:

```mermaid
flowchart TD
    A["What is the communication need?"] --> B{"One-to-many broadcast?"}
    B -- "Yes" --> C{"Late joiners need current state?"}
    C -- "Yes" --> D["PUB/SUB via XPUB last-value cache, or a snapshot over REQ/REP"]
    C -- "No" --> E["PUB/SUB; small HWM or CONFLATE for state streams"]
    B -- "No" --> F{"Work distribution across workers?"}
    F -- "Yes" --> G["PUSH/PULL pipeline (natural back-pressure)"]
    F -- "No" --> H{"Request and reply?"}
    H -- "Simple, one client" --> I["REQ/REP with timeout and retry"]
    H -- "Async, many clients, routing by identity" --> J["DEALER/ROUTER"]
    H -- "Thread-to-thread inside a process" --> K["PAIR over inproc"]
    D --> L["Add: sequence numbers, heartbeats, monitor, CURVE"]
    E --> L
    G --> L
    I --> L
    J --> L
```

Deployment guidance:

- Keep consumers that need bulk data (images, point clouds) on the same host and connect over `ipc` or `inproc`, and forward only reduced or compressed data across the network.
- Give each plane its own sockets and ports. A saturated telemetry stream must not delay commands.
- Prefer binding the well-known endpoint on the longest-lived process.
- Record all traffic via a dedicated SUB logger with sequence numbers and timestamps, so incidents can be replayed offline.

### Comparison with Alternatives

For reference, **DDS** (Data Distribution Service) is an OMG standard for brokerless publish/subscribe with automatic discovery and a rich set of quality-of-service policies, and it underlies the default transport of ROS 2. **Zenoh** is a pub/sub, storage, and query protocol that can run peer-to-peer or through optional routers. **NNG** (and its predecessor nanomsg) is a brokerless messaging library with a design lineage similar to ZeroMQ.

| Aspect | ZeroMQ | DDS (e.g., via ROS 2) | MQTT | gRPC | NNG | Zenoh |
| --- | --- | --- | --- | --- | --- | --- |
| Broker needed | No | No | Yes | No | No | No (routers optional) |
| Discovery | Manual or add-on | Automatic | Via broker address | Via DNS or config | Manual | Built in (scouting, routers) |
| Typing and schemas | None (bytes) | IDL-defined types | None (bytes) | Protobuf | None (bytes) | None (bytes) |
| QoS policies | Primitive (HWM, conflate) | Rich (reliability, durability, deadline, history) | QoS levels 0 to 2, retained messages | HTTP/2 flow control, deadlines | Primitive | Configurable |
| Persistence | None | Durability QoS (limited history) | Retained messages, broker persistence | None | None | Storages (optional) |
| Pattern flexibility | High (low-level building blocks) | Topics, services, actions via ROS 2 | Pub/sub | RPC and streaming | Scalability protocols | Pub/sub, queries |
| Introspection tooling | Minimal | Strong (ROS 2 tooling) | Broker dashboards | Reflection, interceptors | Minimal | Admin space |
| Best fit | Custom low-latency data planes, glue between processes | Whole-robot software frameworks | Telemetry over unreliable networks | Typed service APIs | Alternative to ZeroMQ | Edge-to-cloud and robot-to-robot data |

Choose ZeroMQ when you want full control over topology and wire behavior with minimal dependencies. Choose a full middleware when you need standardized schemas, discovery, introspection tooling, and QoS without building them. The two combine well: a ZeroMQ data plane inside a process group, bridged to the wider system by a gateway node.

### Common Pitfalls

- **Slow joiner:** messages published before a subscription propagates are lost. Do not "fix" it with fixed sleeps in production code; use a handshake or last-value cache.
- **Prefix subscription surprises:** `joint_state` matches `joint_state_raw`. Include a delimiter in topics and subscriptions.
- **Options set too late:** HWM, identity, CURVE keys, and `CONFLATE` must be set before `bind` or `connect`.
- **Default HWM of 1000 on large messages:** memory balloons per subscriber, and backlogged consumers see very stale data. Size HWM by bytes and by acceptable staleness.
- **REQ socket stuck after a timeout:** a REQ that sent but never received cannot send again. Close and recreate it, or use DEALER with application-level correlation.
- **Non-idempotent retries:** a retried command can execute twice. Use sequence IDs and server-side deduplication.
- **Silent drops at ROUTER:** unroutable replies vanish unless `ZMQ_ROUTER_MANDATORY` is set.
- **Sharing a socket across threads:** a source of crashes and corrupted state. One thread per socket, or communicate through `inproc`.
- **Hanging shutdown:** an unclosed socket or an infinite linger blocks `ctx.term()`. Set linger and close all sockets.
- **Using a context across `fork()`:** create a new context in the child.
- **Mixing multipart and `CONFLATE`:** conflation keeps only a single-part message, so multi-frame messages are not supported there.
- **Assuming delivery:** `send` succeeding means the message entered a local queue, not that anyone received it.
- **Clock confusion:** monotonic timestamps from different hosts are not comparable, and wall-clock timestamps need synchronization (NTP or PTP) before age calculations are meaningful.
- **Unbounded fan-out bandwidth:** $N$ subscribers over unicast multiply the publisher's outbound traffic by $N$.
- **Unauthenticated control ports:** the default NULL mechanism lets any reachable client send commands.
- **Version skew:** serialization changes without a header version produce silent misparsing. Reject unknown versions explicitly.
- **Treating ZeroMQ as real-time:** it reduces latency but does not bound it. Keep safety and hard-deadline control loops outside the message transport.

**Key Points**:

- ZeroMQ is a library of messaging patterns over sockets, with direct peer-to-peer connections and no mandatory broker. Optional stateless proxies provide rendezvous without changing the model.
- Choose the pattern by topology and failure behavior: PUB/SUB drops for slow subscribers, PUSH and DEALER block, ROUTER drops unless mandatory routing is enabled.
- Bound queues deliberately with HWM, and use the staleness estimate $W \approx H/\mu$ and the memory estimate $M_{\text{pub}} \approx N \cdot H_{\text{snd}} \cdot \bar{s}$ to choose values.
- Delivery is best effort. Reliability comes from timeouts, retries, heartbeats, sequence numbers, snapshots, and a recorder.
- Discovery, schemas, security policy, and observability are the application's responsibility and should be designed early.
- Separate control and data planes, set options before `bind`/`connect`, give every socket a single owning thread, and close everything on shutdown.
- Measure tail latency and throughput on target hardware before committing to a transport in a control path.

**Conclusion**: Brokerless messaging with ZeroMQ gives robotics systems a small, fast, flexible data plane: direct connections between sensor drivers, perception, control, and tooling, without an additional hop or service to operate. That flexibility comes with responsibility for the concerns a broker or full middleware would otherwise absorb. Systems that succeed with it define explicit message schemas, bounded queues, heartbeats and sequence numbers, authenticated control endpoints, and a recorder for replay, and keep safety-critical functions independent of any software transport.

**Related Topics**:

- Data Distribution Service (DDS) quality-of-service policies and discovery
- Zenoh peer, router, and query models
- NNG and nanomsg scalability protocols
- MQTT and AMQP broker architectures for fleet telemetry
- Shared-memory IPC and lock-free ring buffers for zero-serialization sensor streams
- Protocol Buffers, FlatBuffers, and Cap'n Proto schema evolution
- ZeroMQ Guide reliability patterns (Majordomo, Binary Star, Clone) in depth
- Zyre and ZRE peer discovery
- CURVE key management, rotation, and ZAP authentication handlers
- Real-time Linux tuning: CPU isolation, thread priorities, and latency measurement
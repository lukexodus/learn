## Publish Subscribe versus Request Reply


### Scope and Motivation

A robotic or automated system is a set of cooperating processes (drivers, perception, planners, controllers, supervisors, operator interfaces, cloud services). Every interaction between two of them is one of a few shapes. Two dominate:

- **Publish Subscribe (pub/sub):** a producer emits messages to a named channel without knowing who consumes them. Zero or more consumers receive each message.
- **Request Reply (request/response, RPC):** a client sends a request to one specific server and expects a correlated reply, usually within a deadline.

The choice affects coupling, latency, failure behavior, bandwidth, schema evolution, observability, and how the system degrades. Using the wrong pattern is a common architectural defect: polling a service for sensor data, streaming through RPC, or sending commands over a best-effort topic and assuming they arrived.

**Key Points**

- Pub/sub models *data flow* (streams, state, events). Request/reply models *interrogation and commanded operations* (queries, configuration, triggered actions with results).
- Pub/sub decouples producers from consumers in identity, time, and synchronization. Request/reply deliberately couples one client to one server for the duration of an interaction.
- The two can be built from each other (a reply is a message on a private topic; a subscription can be a long-lived request), so the decision is about semantics and guarantees, not about what the transport can express.
- Behavior, defaults, and APIs in this reference vary by middleware, version, and implementation. Verify on the target platform.

### Foundational Refreshers

**Message-oriented middleware (MOM).** Software that moves discrete, typed messages between processes, offering discovery, serialization, delivery policies, and addressing so applications do not manage sockets directly.

**Broker versus brokerless.** A *broker* is a central (or clustered) server that receives and forwards messages (typical of MQTT, AMQP, NATS, Kafka). A *brokerless* design has endpoints discover each other and communicate directly (typical of DDS over RTPS, ZeroMQ, many ROS 2 deployments). Brokers simplify topology and security boundaries and add a hop and a failure domain. Brokerless designs remove the hop and move discovery complexity into the endpoints.

**Data Distribution Service (DDS).** An OMG standard for data-centric pub/sub with a rich Quality of Service (QoS) model. It underlies the default ROS 2 middleware implementations.

**ROS 2 communication graph.** ROS 2 offers *topics* (pub/sub), *services* (request/reply, one reply per request), and *actions* (long-running goals with feedback, result, and cancellation). Parameters are exposed through services and a change-notification topic.

**Quality of Service (QoS).** A set of policies (reliability, durability, history depth, deadline, and so on) negotiated between a publisher and each subscriber. Incompatible policies prevent a connection.

**Correlation identifier.** A unique value carried by a request and echoed in its reply so the client can match them when several requests are in flight.

**Idempotency.** An operation is idempotent if executing it several times has the same effect as executing it once. For example, "set gripper to closed" is idempotent, while "toggle gripper" is not.

**Time Sensitive Networking (TSN).** A family of IEEE 802.1 standards that adds bounded latency to Ethernet, including scheduled transmission windows (IEEE 802.1Qbv). Periodic data flows can be assigned scheduled streams, while sporadic traffic uses lower-priority classes.

### Defining the Two Patterns

#### Publish Subscribe

Producers (*publishers*) write messages to a logical channel. Consumers (*subscribers*) register interest. The middleware routes messages from publishers to all matching subscribers.

The classic analysis identifies three kinds of decoupling:

| Decoupling | Meaning in pub/sub | Caveat |
| --- | --- | --- |
| **Space** | Publisher and subscriber do not know each other's identity or count | Both still share the topic name and message schema (logical coupling) |
| **Time** | Publisher and subscriber need not be active at the same moment | Only if the middleware stores messages (durability, retained messages, persistent sessions, logs) |
| **Synchronization** | Publishing does not block on consumption, and consumption is callback-driven | Reliable delivery with full queues can reintroduce blocking (see flow control) |

**Addressing and filtering styles:**

| Style | Selection by | Examples |
| --- | --- | --- |
| Topic-based | Channel name (often hierarchical, with wildcards) | ROS 2 topics, MQTT topic filters, NATS subjects |
| Content-based | Predicate over message fields | DDS content-filtered topics, SQL-style filters, broker-side selectors |
| Type-based | Message type | DDS topics are typed, as are language-level event buses |

#### Request Reply

A client sends a request to a service endpoint. The server performs work and returns a reply (success value or error). The client typically has a timeout. The interaction is point-to-point (one client to one server instance, even if many clients exist).

**Variants:**

| Variant | Behavior |
| --- | --- |
| Synchronous RPC | Caller blocks until reply or timeout |
| Asynchronous RPC | Caller receives a future or callback and continues |
| Streaming RPC | One request, many replies (server streaming), or the reverse, or both (for example gRPC streaming) |
| Action (goal, feedback, result, cancel) | Request starts a long-running operation. Progress arrives as a stream. A result arrives at the end. The client may cancel |
| Query (Zenoh queryable, DDS-style query) | Request to any or all matching providers, with one or many replies |

#### Neighboring Patterns

| Pattern | Difference |
| --- | --- |
| Message queue (point-to-point, competing consumers) | Each message is processed by exactly one of several workers. Used for work distribution. Often durable |
| Event log (Kafka-style) | Pub/sub with retained, replayable, ordered storage and consumer-managed offsets |
| Shared state or blackboard | Consumers read the latest value on demand. Pub/sub with `keep-last` depth 1 and durability approximates it |
| Fire-and-forget command | Pub/sub or queue used for one-way commands with no confirmation |
| Cyclic versus acyclic fieldbus data | In industrial Ethernet, cyclic process data resembles pub/sub of state. Acyclic services (parameter read/write) resemble request/reply |

### Topology Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" font-family="sans-serif" font-size="12">
<title>Publish Subscribe versus Request Reply Interaction Topologies (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Interaction Topologies (svg_diagram)</text>
<rect x="15" y="45" width="375" height="270" rx="8" fill="none" stroke="#888888" />
<text x="202" y="68" text-anchor="middle" font-weight="bold" fill="#222222">Publish Subscribe: one to many</text>
<rect x="30" y="150" width="90" height="50" rx="6" fill="#dff3df" stroke="#2e6a2e" />
<text x="75" y="172" text-anchor="middle" fill="#222222">Publisher</text>
<text x="75" y="188" text-anchor="middle" font-size="10" fill="#222222">sends once</text>
<rect x="150" y="140" width="90" height="70" rx="6" fill="#e4dcf5" stroke="#4a2e8a" />
<text x="195" y="170" text-anchor="middle" fill="#222222">Topic</text>
<text x="195" y="188" text-anchor="middle" font-size="10" fill="#222222">broker or bus</text>
<rect x="275" y="85" width="100" height="40" rx="6" fill="#d8ecfa" stroke="#1d5a8a" />
<text x="325" y="110" text-anchor="middle" fill="#222222">Subscriber A</text>
<rect x="275" y="155" width="100" height="40" rx="6" fill="#d8ecfa" stroke="#1d5a8a" />
<text x="325" y="180" text-anchor="middle" fill="#222222">Subscriber B</text>
<rect x="275" y="225" width="100" height="40" rx="6" fill="#d8ecfa" stroke="#1d5a8a" />
<text x="325" y="250" text-anchor="middle" fill="#222222">Subscriber C</text>
<line x1="120" y1="175" x2="150" y2="175" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<line x1="240" y1="165" x2="275" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<line x1="240" y1="175" x2="275" y2="175" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<line x1="240" y1="185" x2="275" y2="245" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />

<text x="202" y="290" text-anchor="middle" font-size="11" fill="`#222222`">Push model, no reply path</text>

<text x="202" y="306" text-anchor="middle" font-size="11" fill="`#222222`">Loose coupling in space, time, synchronization</text>

<rect x="410" y="45" width="375" height="270" rx="8" fill="none" stroke="#888888" />
<text x="597" y="68" text-anchor="middle" font-weight="bold" fill="#222222">Request Reply: one to one, correlated</text>
<rect x="430" y="140" width="100" height="70" rx="6" fill="#fde9d4" stroke="#8a5a1d" />
<text x="480" y="170" text-anchor="middle" fill="#222222">Client</text>
<text x="480" y="188" text-anchor="middle" font-size="10" fill="#222222">awaits reply</text>
<rect x="675" y="140" width="100" height="70" rx="6" fill="#fdf6d4" stroke="#8a7a1d" />
<text x="725" y="170" text-anchor="middle" fill="#222222">Server</text>
<text x="725" y="188" text-anchor="middle" font-size="10" fill="#222222">runs handler</text>
<line x1="530" y1="162" x2="675" y2="162" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<text x="602" y="154" text-anchor="middle" font-size="11" fill="#222222">request (id=42)</text>
<line x1="675" y1="192" x2="530" y2="192" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<text x="602" y="208" text-anchor="middle" font-size="11" fill="#222222">reply (id=42)</text>
<text x="602" y="250" text-anchor="middle" font-size="11" fill="#222222">timeout, then retry or fail</text>

<text x="597" y="290" text-anchor="middle" font-size="11" fill="`#222222`">Pull model, matched request and reply pairs</text>

<text x="597" y="306" text-anchor="middle" font-size="11" fill="`#222222`">Tight coupling in time and identity</text>

<text x="400" y="348" text-anchor="middle" fill="`#222222`">Streams and state fit publish subscribe. Commands that need a result fit request reply.</text>

</svg>

```mermaid
sequenceDiagram
    participant P as Publisher
    participant M as Middleware
    participant S1 as Subscriber 1
    participant S2 as Subscriber 2
    S1->>M: subscribe to topic
    S2->>M: subscribe to topic
    P->>M: publish sample 1
    M-->>S1: deliver sample 1
    M-->>S2: deliver sample 1
    P->>M: publish sample 2
    M-->>S1: deliver sample 2
    Note over S2: S2 is slow, its queue drops the oldest sample
    Note over P: Publisher never waits for a reply
```

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: request id=42, deadline 200 ms
    S-->>C: reply id=42, result
    Note over C: success path
    C->>S: request id=43
    Note over C: no reply before the timeout
    C->>S: retry id=43, same id
    Note over S: id=43 already executed, cached reply is returned
    S-->>C: reply id=43, cached result
```

### Comparison Matrix

| Property | Publish Subscribe | Request Reply |
| --- | --- | --- |
| Cardinality | One to many, many to many | One to one (per call) |
| Initiator | Producer, when data exists (push) | Consumer, when data is needed (pull) |
| Coupling | Loose (identity unknown) | Tight (client must address a server) |
| Time dependence | Optional, via durability | Required, as both sides must be up during the call |
| Result of an operation | None by default | Explicit reply (success, value, error) |
| Failure visibility | Publisher usually unaware of subscriber failure | Client sees timeout or error |
| Flow control | Queue depth, drop policy, rate limits | Natural: one in flight per client unless pipelined |
| Bandwidth | Scales with message rate and subscriber count (unicast) | Scales with request rate and payload |
| Latency behavior | One-way delay plus queuing | Round trip plus server processing and queuing |
| Information freshness | Age is about one-way delay plus half a publish period | Age depends on polling period (see analysis) |
| Late joiners | Need durability or snapshot logic | Naturally served on demand |
| Ordering | Per publisher (and per key in some systems) | Per client connection, by call order if serialized |
| Typical delivery semantics | Best effort or at-least-once | At-most-once or at-least-once with retries |
| Schema evolution | Hard, as unknown consumers may exist | Easier, as per-endpoint versioning is possible |
| Access control granularity | Per topic (publish or subscribe permission) | Per method or per service |
| Observability | Message rates, drops, deadline misses, per-topic stats | Latency histograms, error rates, timeouts, retries, traces |
| Natural robotics uses | Sensors, state, events, diagnostics, telemetry | Configuration, mode changes, calibration, queries, planning requests |

### Publish Subscribe Internals

#### Architectures

| Architecture | Examples | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Brokered | MQTT, AMQP, NATS, Kafka | Easy firewall traversal, central policy, durable storage, many clients | Broker is a hop and a failure domain, throughput and latency bounded by the broker |
| Brokerless peer to peer | DDS (RTPS), ZeroMQ patterns | Lowest latency, no central point | Discovery traffic, multicast dependence, harder cross-network deployment |
| Routed or federated | Zenoh, DDS routers, MQTT bridges | Scales across subnets, sites, cloud | Extra configuration, routing policy complexity |
| In-process or shared memory | Intra-process transports, zero-copy transports | Avoids serialization and copies for large data | Same host only, lifetime and ownership rules |

**Discovery.** Brokerless systems exchange endpoint announcements (participants, publishers, subscribers) so that matching endpoints connect directly. Discovery traffic grows with the number of endpoints (naively quadratic in participants), which matters in large fleets. Mitigations are discovery servers, static peers, and domain partitioning.

#### Message Semantics: State, Event, Command

Choose QoS by what the message *means*:

| Semantics | Meaning | Loss tolerance | Typical policy |
| --- | --- | --- | --- |
| **Stream** | Frequent samples where the newest supersedes older ones (LiDAR scan, IMU) | High: a dropped sample is replaced soon | Best effort, shallow keep-last history |
| **State** | Current value of something that changes rarely (robot mode, map, calibration) | Low for the latest value only | Reliable, durable (transient local, retained), keep-last depth 1 |
| **Event** | Discrete occurrences where each one matters (fault raised, item picked) | None | Reliable, deeper history, or a durable queue or log with acknowledgement |
| **Command** | Instruction to act | None, and ordering matters | Prefer request/reply or an action. If pub/sub, add acknowledgement and idempotency |

#### QoS Policies

Common DDS and ROS 2 policies:

| Policy | Options | Effect |
| --- | --- | --- |
| Reliability | Best effort, reliable | Reliable retransmits lost samples, adding latency and buffering |
| Durability | Volatile, transient local | Transient local stores samples at the publisher for late-joining subscribers |
| History and depth | Keep last N, keep all | Bounded queue per endpoint. Drop oldest when full (keep last) |
| Deadline | Maximum interval between samples | Middleware reports a missed deadline to the application |
| Lifespan | Sample time to live | Expired samples are not delivered |
| Liveliness | Automatic, manual by topic, with a lease duration | Detects a publisher that has stopped |
| Ownership and strength (DDS) | Shared, exclusive | Selects among redundant publishers of the same instance |
| Time-based filter (DDS) | Minimum separation | Downsamples for slow consumers |

**Compatibility rule (request versus offer).** A subscriber's requested QoS must not demand more than the publisher offers. For example, a *reliable* subscriber does not match a *best-effort* publisher, and a *transient local* subscriber does not match a *volatile* publisher. A silently non-matching pair is a common cause of "no messages" bugs. In ROS 2, `ros2 topic info -v` shows the QoS offered and requested by each endpoint.

MQTT offers a smaller set: delivery QoS 0 (at most once), 1 (at least once), 2 (exactly once, via a four-part handshake), retained messages (state), last will (liveliness-like signal), and persistent sessions for offline subscribers. MQTT 5 adds shared subscriptions (competing consumers), message expiry, and request/response properties.

#### Delivery Semantics

| Semantics | Mechanism | Consumer implication |
| --- | --- | --- |
| At most once | No retransmission | May lose messages |
| At least once | Acknowledge and retransmit | May receive duplicates, so the consumer must be idempotent or deduplicate by sequence or ID |
| Exactly once | Handshakes plus deduplication in the middleware, or idempotent processing in the application | Costlier. End-to-end exactly-once effects still require idempotent application logic, because the application can crash after processing and before acknowledging |

#### Flow Control and Slow Subscribers

Every subscriber has a bounded queue. With *keep last N*, a slow subscriber loses old samples while newer ones arrive, which is usually right for streams. With *reliable* delivery and *keep all*, a slow subscriber can stall the publisher (head-of-line blocking, publisher blocking time) or grow memory without bound. One slow reliable subscriber can therefore degrade every other consumer of that publisher in some implementations [Inference: depends on the middleware's blocking and per-reader buffering behavior]. Mitigations:

- Use best effort with shallow depth for high-rate streams.
- Apply a time-based filter or downsample for slow consumers.
- Use a separate topic or a bridge for non-critical consumers (loggers, visualization).
- Size queues from measured service rates (see the queueing analysis).

#### Ordering

Ordering is generally guaranteed per publisher per topic, not across publishers. Systems with partitions or keys (Kafka partitions, DDS instances) guarantee ordering per key. A consumer joining several topics must not assume cross-topic ordering. Use timestamps (acquisition time from a synchronized clock) or sequence numbers when order matters.

### Request Reply Internals

#### Anatomy of a Call

1. The client builds a request with a **correlation ID** and (for message-based implementations) a **reply destination**.
2. The request is sent to the service endpoint. The client starts a **timeout** or deadline timer.
3. The server dequeues the request, runs the handler, and sends a reply with the same correlation ID.
4. The client matches the reply to its pending request. Late replies (after timeout) and duplicates are discarded.

**Timeouts, retries, and idempotency.** A timeout tells the client only that no reply arrived in time. The request may have been lost, the server may be slow, the server may have executed it and the reply may have been lost. A retry therefore may cause the server to execute twice. The standard remedies:

- Make operations idempotent ("set position X" rather than "move by dx").
- Include a request ID and let the server cache replies for recent IDs (deduplication window), returning the cached reply for a repeated ID.
- Use backoff with jitter on retries and bound the total deadline so retries cannot amplify an overload.

| Semantics | Client behavior | Server requirement |
| --- | --- | --- |
| At most once | No retry | None |
| At least once | Retry on timeout | Idempotent handlers or deduplication |
| Exactly-once effect | Retry with stable request ID | Deduplication by request ID with a retention window longer than the longest retry sequence |

**Deadline propagation.** If a client has an overall deadline $D$ and its call chain has several hops, each hop should receive the *remaining* budget, not a fresh timeout. Otherwise nested timeouts can stack so that the caller gives up while downstream work continues.

#### Services and Actions in ROS 2

- A **service** is one request and one response, implemented over a pair of internal DDS topics (request and reply). Its QoS defaults favor reliability.
- An **action** is built from three services (send goal, cancel goal, get result) and two topics (feedback, status). It suits operations lasting longer than a control cycle: navigation, trajectory execution, grasping, calibration routines.

| Question | Use |
| --- | --- |
| Is the answer immediate (milliseconds) and small? | Service |
| Does it take seconds, report progress, or need cancellation? | Action |
| Does a stream of results need no per-item request? | Topic |

#### Request Reply over Pub/Sub

Pub/sub middleware can carry request/reply by convention. The requester publishes to a request topic with a unique reply topic and correlation ID, and subscribes to the reply topic.

- **MQTT 5** standardizes this with the *Response Topic* and *Correlation Data* properties.
- **NATS** builds request/reply on subjects with automatically created inboxes.
- **DDS** has a standardized RPC-over-DDS specification, and ROS 2 services use an equivalent convention internally.

Example with the Mosquitto command-line tools (MQTT 5, options vary by version):

```bash
# Responder: subscribe to commands (a real responder would publish the reply)
mosquitto_sub -V mqttv5 -t 'cmd/gripper/set' -F '%t %p'

# Requester: publish a request that names a reply topic and a correlation ID
mosquitto_pub -V mqttv5 -t 'cmd/gripper/set' -m '{"closed":true}' \
  -D publish response-topic 'reply/client-7' \
  -D publish correlation-data 'req-0001'
```

**Cost of emulating request/reply over pub/sub:** you must implement timeouts, correlation, de-duplication, and cleanup of pending requests. In return, you gain broker-mediated routing, load balancing among multiple responders, and offline buffering.

#### Subscriptions over Client-Server Sessions

Some request/reply systems provide push inside the session. In OPC UA, a client creates *subscriptions* with *monitored items*, and the server sends change notifications over the existing session. That is pub/sub-like semantics (push) inside a client/server trust and addressing model. OPC UA also defines a separate PubSub model (data sets published over UDP or brokers). Choose the model by trust boundaries and scaling, not only by pattern name.

### Quantitative Analysis

#### Information Age: Polling versus Push

Define information age as the time between when a value was generated at the source and when the consumer's current copy is read. A consumer that **polls** with period $T$ and request/reply round-trip time $R$ holds a value that was read by the server about $R/2$ before arrival, and that grows older until the next poll:

$$\bar{A}_{poll} \approx \frac{T}{2} + \frac{R}{2}, \qquad A_{poll}^{max} \approx T + \frac{R}{2}$$

A consumer fed by **push** at publication rate $f$ with one-way delay $d$ sees

$$\bar{A}_{push} \approx d + \frac{1}{2f}$$

**Worked example.** State changes at 100 Hz. Polling at $T=100$ ms (10 Hz) with $R=2$ ms gives $\bar{A}_{poll}\approx 51$ ms and a maximum of about 101 ms. Pushing every update with $d=1$ ms gives $\bar{A}_{push}\approx 6$ ms. Polling faster raises request load: polling at 100 Hz doubles the message count (a request and reply per sample) compared with one pushed sample.

#### Bandwidth and Fan-out

With unicast delivery, the publisher's egress traffic is

$$B_{unicast} = f\cdot s\cdot N_{sub}$$

where $f$ is the rate, $s$ the message size, and $N_{sub}$ the number of subscribers. With multicast (or shared memory on one host) it is closer to $f\cdot s$.

**Worked example.** A 1 MB point cloud at 20 Hz:

| Subscribers | Unicast | Multicast or shared memory |
| --- | --- | --- |
| 1 | 20 MB/s (160 Mb/s) | 20 MB/s |
| 5 | 100 MB/s (800 Mb/s) | 20 MB/s |

Five unicast consumers nearly saturate a 1 Gb/s link. Remedies are multicast, an on-host transport for co-located consumers, compression, downsampling, or region-of-interest crops.

#### Server Capacity and Queueing

For a server with service rate $\mu$ (requests per second) and arrival rate $\lambda$, utilization is $\rho=\lambda/\mu$. Under M/M/1 assumptions (Poisson arrivals, exponential service times, one worker) the mean response time is

$$W = \frac{1}{\mu-\lambda}$$

Little's law relates the mean number in the system $L$ to arrival rate and time in system: $L=\lambda W$.

**Worked example.** Service time 5 ms means $\mu=200$ requests per second.

| $\lambda$ | $\rho$ | $W$ |
| --- | --- | --- |
| 100/s | 0.50 | 10 ms |
| 150/s | 0.75 | 20 ms |
| 190/s | 0.95 | 100 ms |

Latency rises sharply near saturation. Real handlers often have less service-time variance than the exponential assumption, so M/M/1 is a pessimistic planning model rather than a prediction.

#### Retry Success and Load Amplification

If each attempt independently succeeds with probability $p$, the probability of success within $k$ attempts is

$$P_k = 1-(1-p)^k$$

and the expected number of attempts (with $q=1-p$) is

$$E[N] = \sum_{i=0}^{k-1} q^i = \frac{1-q^k}{1-q}$$

**Worked example.** $p=0.95$, $k=3$: $P_3 = 1-0.05^3 = 0.999875$ and $E[N] = 1.0525$. In normal conditions retries add about 5% load. Under overload, when $p$ falls, retries multiply the load exactly when the server can least afford it. Bound retries, use exponential backoff with jitter, and apply circuit breakers.

**Timeout design rule.** Choose the per-attempt timeout above the 99.9th percentile of server time plus network round trip, and ensure $k\cdot t_{timeout}$ plus backoff stays within the caller's overall deadline.

#### Tail Latency Amplification

If a task requires $n$ independent calls and each completes within its target with probability $p$, then all complete within target with probability $p^n$.

**Worked example.** Ten parallel service calls each meeting a 10 ms target at the 99th percentile: $0.99^{10}\approx 0.904$. Roughly one task in ten exceeds the target. Chains of synchronous calls therefore inherit the tail of every component. Pub/sub pipelines can avoid this by letting each stage consume the latest available sample instead of waiting on an explicit call.

#### Calculator

**Example: capacity and age planner in Python**

```python
import math

def poll_age_ms(period_ms, rtt_ms):
    """Average and maximum information age under polling."""
    return period_ms / 2 + rtt_ms / 2, period_ms + rtt_ms / 2

def push_age_ms(rate_hz, one_way_ms):
    """Average information age when every update is pushed."""
    return one_way_ms + 1000.0 / (2 * rate_hz)

def fanout_mbps(rate_hz, size_bytes, n_sub, multicast=False):
    """Publisher egress in megabits per second."""
    copies = 1 if multicast else n_sub
    return rate_hz * size_bytes * 8 * copies / 1e6

def mm1_response_ms(arrival_per_s, service_ms):
    mu = 1000.0 / service_ms
    if arrival_per_s >= mu:
        return math.inf
    return 1000.0 / (mu - arrival_per_s)

def retry_stats(p_success, attempts):
    q = 1 - p_success
    success = 1 - q ** attempts
    expected_attempts = (1 - q ** attempts) / (1 - q) if q > 0 else 1.0
    return success, expected_attempts

print("poll avg/max (ms):", poll_age_ms(100, 2))
print("push avg (ms):", push_age_ms(100, 1))
print("5 unicast subs (Mb/s):", fanout_mbps(20, 1_000_000, 5))
print("M/M/1 at 190/s (ms):", mm1_response_ms(190, 5))
print("retry stats:", retry_stats(0.95, 3))
print("10-call tail:", 0.99 ** 10)
```

**Output**



```
poll avg/max (ms): (51.0, 101.0)
push avg (ms): 6.0
5 unicast subs (Mb/s): 800.0
M/M/1 at 190/s (ms): 100.0
retry stats: (0.999875, 1.0525)
10-call tail: 0.9043820750088045
```

The retry statistics may print with small floating-point differences.

### Implementation Examples

#### ROS 2 Publish Subscribe with QoS

*Illustrative. API details vary slightly by ROS 2 distribution.*

```python
import rclpy
from rclpy.duration import Duration
from rclpy.node import Node
from rclpy.qos import (DurabilityPolicy, HistoryPolicy, QoSProfile,
                       ReliabilityPolicy, qos_profile_sensor_data)
from sensor_msgs.msg import Imu
from std_msgs.msg import String


class Producer(Node):
    def __init__(self):
        super().__init__("producer")
        # Stream: best effort, shallow queue. A lost sample is replaced soon.
        self.imu_pub = self.create_publisher(Imu, "imu/data", qos_profile_sensor_data)

        # State: reliable, transient local. Late joiners receive the last value.
        state_qos = QoSProfile(
            history=HistoryPolicy.KEEP_LAST,
            depth=1,
            reliability=ReliabilityPolicy.RELIABLE,
            durability=DurabilityPolicy.TRANSIENT_LOCAL,
            deadline=Duration(seconds=1),   # expects an update at least every second
        )
        self.mode_pub = self.create_publisher(String, "robot/mode", state_qos)

        self.create_timer(0.01, self.tick)       # 100 Hz stream
        self.mode_pub.publish(String(data="IDLE"))

    def tick(self):
        msg = Imu()
        msg.header.stamp = self.get_clock().now().to_msg()  # acquisition time, not publish time
        self.imu_pub.publish(msg)


class Consumer(Node):
    def __init__(self):
        super().__init__("consumer")
        self.create_subscription(Imu, "imu/data", self.on_imu, qos_profile_sensor_data)
        state_qos = QoSProfile(
            history=HistoryPolicy.KEEP_LAST, depth=1,
            reliability=ReliabilityPolicy.RELIABLE,
            durability=DurabilityPolicy.TRANSIENT_LOCAL)
        self.create_subscription(String, "robot/mode", self.on_mode, state_qos)

    def on_imu(self, msg):
        pass   # keep callbacks short: copy, enqueue, return

    def on_mode(self, msg):
        self.get_logger().info(f"mode = {msg.data}")


def main():
    rclpy.init()
    nodes = [Producer(), Consumer()]
    ex = rclpy.executors.MultiThreadedExecutor()
    for n in nodes:
        ex.add_node(n)
    ex.spin()


if __name__ == "__main__":
    main()
```

**Expected behavior:** `Consumer` receives IMU samples at about 100 Hz, and receives `IDLE` immediately on startup even if it started after the publisher, because of transient-local durability. Reversing the QoS pairing (volatile publisher, transient-local subscriber) prevents the match.

#### ROS 2 Service: Server and Client

```python
import rclpy
from rclpy.node import Node
from std_srvs.srv import SetBool


class GripperServer(Node):
    def __init__(self):
        super().__init__("gripper_server")
        self.closed = False
        self.create_service(SetBool, "gripper/set_closed", self.on_request)

    def on_request(self, req, res):
        self.closed = req.data          # "set" semantics: idempotent
        res.success = True
        res.message = f"closed={self.closed}"
        return res


class GripperClient(Node):
    def __init__(self):
        super().__init__("gripper_client")
        self.cli = self.create_client(SetBool, "gripper/set_closed")

    def call(self, closed, timeout_s=0.5):
        if not self.cli.wait_for_service(timeout_sec=1.0):
            raise RuntimeError("service not available")
        req = SetBool.Request()
        req.data = closed
        fut = self.cli.call_async(req)
        rclpy.spin_until_future_complete(self, fut, timeout_sec=timeout_s)
        if not fut.done():
            # Release the pending request entry (available in recent distributions)
            self.cli.remove_pending_request(fut)
            raise TimeoutError("no reply within deadline")
        return fut.result()
```

**Key Points**

- `wait_for_service` guards against calling before discovery completes.
- Do not call `spin_until_future_complete` or any blocking wait from inside a callback running on a single-threaded executor, because the executor cannot process the reply while it is blocked. Use `call_async` with a done-callback, or run callbacks in a multi-threaded executor with a separate callback group.
- The handler is idempotent, so a retry after a lost reply is safe.

#### ROS 2 Action Skeleton

The `Fibonacci` interface from the ROS 2 tutorials stands in for a real long-running robot goal such as navigation or grasping.

```python
import time
import rclpy
from rclpy.action import ActionServer, CancelResponse
from rclpy.node import Node
from action_tutorials_interfaces.action import Fibonacci


class FibServer(Node):
    def __init__(self):
        super().__init__("fib_server")
        self._server = ActionServer(
            self, Fibonacci, "fibonacci",
            execute_callback=self.execute,
            cancel_callback=lambda goal_handle: CancelResponse.ACCEPT)

    def execute(self, goal_handle):
        feedback = Fibonacci.Feedback()
        seq = [0, 1]
        for i in range(1, goal_handle.request.order):
            if goal_handle.is_cancel_requested:
                goal_handle.canceled()
                return Fibonacci.Result()
            seq.append(seq[i] + seq[i - 1])
            feedback.partial_sequence = seq
            goal_handle.publish_feedback(feedback)   # progress stream
            time.sleep(0.1)
        goal_handle.succeed()
        result = Fibonacci.Result()
        result.sequence = seq
        return result
```

An action client sends a goal, receives an accept or reject decision, consumes feedback, and finally gets the result or a canceled status. This combines request/reply (goal and result) with pub/sub (feedback and status) in one abstraction.

#### Request Reply over a Pub/Sub Bus (Self-Contained Simulation)

This runnable program contrasts the patterns. A bounded keep-last queue models pub/sub, and a requester implements correlation, timeout, and retry on top of the same bus. The responder deduplicates by correlation ID, so a retry after a lost reply does not execute the operation twice.

```python
import asyncio
import time
import uuid
from collections import defaultdict


class Bus:
    """In-process topic bus. Each subscriber has a bounded keep-last queue."""
    def __init__(self):
        self.subs = defaultdict(list)

    def subscribe(self, topic, depth=10):
        q = asyncio.Queue(maxsize=depth)
        self.subs[topic].append(q)
        return q

    def publish(self, topic, msg):
        dropped = 0
        for q in self.subs[topic]:
            if q.full():
                q.get_nowait()           # drop the oldest sample
                dropped += 1
            q.put_nowait(msg)
        return dropped


class Requester:
    def __init__(self, bus, name):
        self.bus = bus
        self.reply_topic = f"reply/{name}"
        self.pending = {}
        self.inbox = bus.subscribe(self.reply_topic, depth=100)

    async def pump(self):
        while True:
            msg = await self.inbox.get()
            fut = self.pending.pop(msg["corr_id"], None)
            if fut and not fut.done():
                fut.set_result(msg["body"])
            # unknown or duplicate replies are ignored

    async def call(self, topic, body, timeout=0.1, retries=2):
        corr = str(uuid.uuid4())
        loop = asyncio.get_running_loop()
        for _ in range(retries + 1):
            fut = loop.create_future()
            self.pending[corr] = fut
            self.bus.publish(topic, {"corr_id": corr,
                                     "reply_to": self.reply_topic,
                                     "body": body})
            try:
                return await asyncio.wait_for(fut, timeout)
            except asyncio.TimeoutError:
                continue                  # retry with the SAME correlation id
        self.pending.pop(corr, None)
        raise TimeoutError(f"no reply after {retries + 1} attempts")


async def responder(bus, topic, lose_first_reply=True):
    inbox = bus.subscribe(topic, depth=100)
    cache, executions, lose = {}, 0, lose_first_reply
    while True:
        req = await inbox.get()
        corr = req["corr_id"]
        if corr not in cache:             # deduplicate: execute at most once per id
            executions += 1
            cache[corr] = {"ok": True,
                           "value": req["body"]["x"] * 2,
                           "executions": executions}
        if lose:
            lose = False
            continue                      # simulate a lost reply
        bus.publish(req["reply_to"], {"corr_id": corr, "body": cache[corr]})


async def main():
    bus = Bus()
    resp = asyncio.create_task(responder(bus, "svc/double"))
    await asyncio.sleep(0)                # let the responder subscribe
    client = Requester(bus, "c1")
    pump = asyncio.create_task(client.pump())

    t0 = time.perf_counter()
    reply = await client.call("svc/double", {"x": 21}, timeout=0.1, retries=2)
    print("reply:", reply)
    print(f"elapsed: {1000 * (time.perf_counter() - t0):.0f} ms")

    # Pub/sub side: slow subscriber with keep-last depth 3
    q = bus.subscribe("imu", depth=3)
    drops = sum(bus.publish("imu", i) for i in range(10))
    items = []
    while not q.empty():
        items.append(q.get_nowait())
    print("queued:", items, "dropped:", drops)

    resp.cancel()
    pump.cancel()


asyncio.run(main())
```

**Output**



```
reply: {'ok': True, 'value': 42, 'executions': 1}
elapsed: 100 ms
queued: [7, 8, 9] dropped: 7
```

**Expected behavior:** the first reply is lost, so the client times out after about 100 ms, retries with the same correlation ID, and receives the cached reply. `executions` stays 1, which shows at-least-once delivery with at-most-once effect. The pub/sub half shows keep-last behavior: a slow depth-3 subscriber retains only the newest three samples.

#### Hybrid: Snapshot Plus Deltas

A late joiner to a state-like data set needs the current state and all later changes without a gap or duplication. The standard pattern subscribes first, then requests a snapshot with a sequence number, then replays buffered deltas newer than the snapshot.

```python
def sync_state(subscribe, request_snapshot):
    """
    Illustrative sketch. Not thread-safe as written: guard `buffer` and `state`
    with a lock or run both on one event loop. After this returns, keep applying
    deltas and treat any sequence gap as a reason to resynchronize.
    """
    buffer = []
    sub = subscribe("state/delta", on_msg=buffer.append)   # 1) start buffering first
    snap = request_snapshot()                              # 2) request/reply: {"seq", "state"}
    state, last = dict(snap["state"]), snap["seq"]
    for d in sorted(buffer, key=lambda m: m["seq"]):       # 3) replay newer deltas
        if d["seq"] > last:
            state.update(d["delta"])
            last = d["seq"]
    return state, last, sub                                # 4) continue with live deltas
```

### Technology Mapping

| Technology | Pub/sub | Request/reply | Notes |
| --- | --- | --- | --- |
| ROS 2 | Topics | Services, actions | Both run over the DDS-based middleware layer, with per-endpoint QoS |
| DDS | Topics with rich QoS | RPC-over-DDS specification | Data-centric, keyed instances, brokerless |
| MQTT | Topic filters, retained messages | MQTT 5 response topic and correlation data | Broker-centric, lightweight, popular for telemetry and cloud links |
| AMQP | Exchanges and queues | Reply-to queues with correlation IDs | Rich routing, durable queues |
| Kafka | Durable partitioned log | Not native | Replay and high-throughput event streams |
| NATS | Subjects | Built-in request with inbox subjects | Simple, fast, brokered |
| Zenoh | Publish and subscribe | Queryables and `get` | Routed, suits constrained and multi-site networks |
| ZeroMQ | PUB/SUB sockets | REQ/REP, DEALER/ROUTER | Library, not a broker. REQ/REP enforces strict alternation |
| OPC UA | PubSub (UADP, brokers) | Client/server services (Read, Write, Call) | Subscriptions and monitored items push over a session |
| gRPC | Server streaming | Unary and streaming RPC | Strong typing via Protocol Buffers, HTTP/2 |

### Failure Behavior

| Scenario | Pub/sub | Request/reply |
| --- | --- | --- |
| Producer or server crash | Subscribers see silence. Detect with deadline or liveliness QoS, or heartbeats | Client times out or gets a connection error |
| Consumer or client crash | Publisher usually unaware. Durable subscriptions buffer or discard per configuration | Server may finish work with nowhere to send the reply |
| Message loss | Best effort loses silently, reliable retransmits | Retry required. Duplicates possible |
| Network partition | Both sides continue independently. Data is lost or buffered per QoS | Calls fail until healed |
| Broker failure | All brokered flows interrupted unless clustered | Same for broker-mediated request/reply |
| Overload | Queue drops (keep-last) or backpressure (reliable) | Queue grows, latency rises, timeouts trigger retries |
| Late joiner | Needs durability or snapshot | Not an issue |
| Duplicate delivery | At-least-once may duplicate | Retries duplicate requests |
| Slow consumer | Isolated by drops or filters, or stalls a reliable publisher | Slows only its own caller |
| Version mismatch | Silent field misinterpretation or no match | Method or type error on call |

### Design Guidance for Robotics and Automation

#### Mapping Interactions to Patterns

| Interaction | Pattern | Rationale |
| --- | --- | --- |
| Camera, LiDAR, IMU streams | Pub/sub, best effort, shallow keep-last | Newest sample supersedes. Many consumers |
| Joint states, odometry | Pub/sub, reliable or best effort by consumer needs, depth small | Continuous state |
| Robot mode, map, calibration | Pub/sub, reliable, transient local | Late joiners need the last value |
| Faults and alarms | Pub/sub reliable, deeper history, plus a persistent record | Each event matters |
| Real-time actuator setpoints in a control cycle | Pub/sub (or a dedicated cyclic channel) with deadline monitoring | A blocking call has unbounded latency in the loop |
| Parameter get and set | Request/reply | Explicit success or failure |
| Mode change, calibration trigger, lookup | Request/reply | Needs a result and an error path |
| Navigation, grasp, trajectory execution | Action | Long-running, feedback, cancellation |
| Emergency stop and other safety functions | Dedicated safety mechanism (hardwired or certified safety protocol) with watchdog and heartbeat | General-purpose pub/sub and RPC provide communication, not functional safety |
| Fleet-to-cloud telemetry | Brokered pub/sub (for example MQTT) | Intermittent links, retained state, many publishers |
| Operator UI | Pub/sub for display data, request/reply for commands | Match each interaction's semantics |

#### Interaction with TSN

Periodic pub/sub streams map naturally to scheduled TSN streams, since their period and size are known when the schedule is built, which yields bounded latency without queuing. Request/reply traffic is sporadic and bursty, and is usually assigned to a lower-priority class with credit-based or strict-priority treatment. Two practical consequences: size request/reply payloads so they do not cause blocking beyond the guard band, and do not place latency-critical control data behind a request/reply path whose service time is unbounded.

#### Hybrid Idioms

- **Command plus acknowledgement:** publish a command with an ID on a command topic, and have the executor publish an acknowledgement or status on a status topic with the same ID. This keeps multi-consumer visibility but needs your own timeout and deduplication logic.
- **Query then subscribe (snapshot plus deltas):** use request/reply for the initial state and pub/sub for changes (see the example above).
- **Configuration as state:** store parameters as retained or transient-local state, and use a service only for validated changes.
- **Action over topics:** if the middleware has no action abstraction, combine a goal request, a feedback topic, and a result reply keyed by goal ID.

#### Anti-Patterns

| Anti-pattern | Problem | Better |
| --- | --- | --- |
| Polling a service for sensor or state data | Staleness, load, jitter | Publish the data |
| Streaming large data through request/reply | Per-call overhead, head-of-line blocking | Topic with suitable QoS |
| Blocking RPC inside a real-time control loop | Unbounded latency | Cyclic channel with deadline monitoring |
| Blocking service call from a single-threaded callback | Executor deadlock | Asynchronous call, multi-threaded executor |
| Commands on a best-effort topic assumed to arrive | Silent loss | Reliable QoS plus acknowledgement, or request/reply |
| Non-idempotent commands with automatic retries | Double execution | Idempotent "set" operations or deduplication by ID |
| Unbounded queues or keep-all history on streams | Memory growth, latency | Keep-last with measured depth |
| Fresh timeout at every hop | Deadline overrun and wasted work | Propagate the remaining deadline |
| One topic carrying unrelated data | Consumers decode everything | Separate topics per semantic |
| Large unversioned schemas shared by many consumers | Breaking changes ripple | Version schemas, add fields compatibly, deprecate gradually |

### Observability and Testing

**Pub/sub:** rate (`ros2 topic hz`), header-stamp age (`ros2 topic delay`), queue drops, deadline-miss counts, liveliness events, QoS match status (`ros2 topic info -v`), gaps in sequence numbers. In large networks, discovery traffic and the number of matched endpoints are also worth tracking.

**Request/reply:** per-call latency histograms (p50, p99, p99.9), error and timeout rates, retry counts, server queue depth and utilization, number of in-flight requests, deduplication-cache hits. Propagate a trace or correlation ID through chained calls so that one operation can be reconstructed across processes.

**Validation tests:**

- Start subscribers before and after publishers, and confirm late-joiner behavior matches the intended QoS.
- Kill the server mid-call, kill it after execution and before reply, and drop the reply. Confirm that clients time out and retries do not double-execute.
- Run a slow subscriber and confirm that it does not stall unrelated consumers.
- Load the server beyond its capacity and verify that timeouts and backoff keep the system stable instead of amplifying the overload.
- Test QoS incompatibilities deliberately and confirm that monitoring flags the unmatched endpoints.

### Decision Guide

```mermaid
flowchart TD
    A["Interaction needed between two components"] --> B{"Does the caller need a result tied to this specific request?"}
    B -- "yes" --> C{"Does it run longer than a few control cycles, report progress, or need cancellation?"}
    C -- "yes" --> ACT["Action: goal, feedback, result, cancel"]
    C -- "no" --> SVC["Request reply: service or RPC with timeout, idempotent handler"]
    B -- "no" --> D{"Are there several consumers or is data continuous?"}
    D -- "yes" --> E{"Do old values still matter once a newer one exists?"}
    E -- "no, latest value wins" --> ST["Pub sub: keep last. Add reliable and transient local if late joiners need the last value"]
    E -- "yes, every message matters" --> EV["Pub sub reliable with deeper history, or a durable queue or log with acknowledgement"]
    D -- "no" --> F["One way command: queue or topic, add acknowledgement topic if confirmation is needed"]
```

### Pitfalls

| Pitfall | Effect | Mitigation |
| --- | --- | --- |
| Treating pub/sub as acknowledged | Lost commands go unnoticed | Use explicit acknowledgement or request/reply for commands |
| QoS mismatch between publisher and subscriber | No data flows, no error in application code | Inspect endpoint QoS and use compatible profiles |
| Reliable plus keep-all on high-rate streams | Memory growth, publisher blocking | Best effort and keep-last for streams |
| Retrying non-idempotent requests | Duplicate side effects | Idempotent operations and deduplication by request ID |
| Timeout shorter than server tail latency | Spurious retries and load amplification | Base timeouts on measured p99.9 and add backoff |
| Missing server (not yet discovered) | First call fails | Wait for service availability and retry readiness checks |
| Blocking in callbacks | Deadlock or starved executor | Asynchronous calls, separate callback groups |
| Publish-time stamps used as event time | Latency masquerades as data age | Stamp at acquisition on a synchronized clock |
| Topic names or schemas as hidden coupling | Fragile integration | Namespacing conventions, versioned schemas, compatibility tests |
| Single broker with no redundancy | Whole system depends on one process | Cluster, bridge, or choose brokerless for critical flows |
| Using general middleware as a safety channel | No functional safety claim | Dedicated safety protocol and watchdog |
| Unbounded retained or durable data | Storage growth, stale state | Expiry, lifespan, explicit clearing of retained state |

### Design Checklist

1. Classify each interaction as stream, state, event, command, or query, and pick the pattern from that classification.
2. For pub/sub, set reliability, durability, history depth, and deadline per topic from its semantics, and verify the QoS match.
3. For request/reply, define the timeout, retry policy, idempotency, and deduplication window together.
4. Propagate deadlines across call chains instead of restarting timers at each hop.
5. Size queues and server capacity from measured rates, and check utilization well below saturation.
6. Estimate fan-out bandwidth and choose multicast, shared memory, or filtering where needed.
7. Provide a late-joiner strategy (durability or snapshot plus deltas) for every state-like data set.
8. Keep real-time control paths free of blocking calls with unbounded latency.
9. Keep safety functions on a dedicated, validated mechanism rather than general-purpose messaging.
10. Instrument rates, drops, deadline misses, latency histograms, and retries, and carry correlation IDs through chains.
11. Version schemas and test compatibility between independently deployed components.
12. Test failure cases (crash, lost reply, partition, overload, slow consumer) before deployment.

**Conclusion**

Publish Subscribe and Request Reply answer different questions. Pub/sub distributes *information*: many consumers, loosely coupled, driven by the producer, with freshness and loss behavior set by QoS. Request/reply performs *interrogation and commanded operations*: one caller, an explicit result or error, a deadline, and a retry policy that must be paired with idempotency. In robotics and automation architectures, streams and state belong on topics, configuration and triggered operations on services, and long-running goals on actions. The patterns also compose, as in snapshot plus deltas and command plus acknowledgement. The defects that matter in practice come from semantic mismatch: polling instead of pushing, assuming delivery that the QoS does not give, retrying non-idempotent operations, and blocking inside real-time paths. Quantifying age, bandwidth, queueing, and tail latency early makes the choice an engineering decision rather than a habit.

**Related Topics**

- DDS QoS policy negotiation and request-versus-offer compatibility
- ROS 2 executors, callback groups, and deadlock avoidance with synchronous calls
- Brokered messaging internals: MQTT 5 sessions, shared subscriptions, AMQP routing, Kafka consumer groups
- Zenoh queryables, routing, and storage for edge-to-cloud robotics
- Idempotency keys, deduplication windows, and exactly-once effects
- Network calculus and queueing models for service capacity planning
- Backpressure, rate limiting, circuit breakers, and retry budgets
- Schema evolution with Protocol Buffers, IDL, and compatibility testing
- OPC UA client/server versus PubSub deployment models
- Mapping periodic and sporadic middleware traffic to TSN stream classes
- Distributed tracing and correlation across publish/subscribe and RPC boundaries
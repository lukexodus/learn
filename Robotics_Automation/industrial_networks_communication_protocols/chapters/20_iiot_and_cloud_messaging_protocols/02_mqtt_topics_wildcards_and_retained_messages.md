## MQTT Topics, Wildcards, and Retained Messages


### Overview

In **MQTT**, a **topic** is the routing key that connects publishers to subscribers through a broker. Publishers send each message to exactly one **topic name**. Subscribers register one or more **topic filters**, which may contain **wildcards**. The broker matches each published topic name against every active subscription and forwards the message to the matching subscribers. The **retained message** mechanism lets the broker remember the last message on a topic so that new subscribers receive current state immediately instead of waiting for the next publish.

These three features (topics, wildcards, retained messages) define how data is organized, selected, and preserved in MQTT. In industrial and IIoT systems they shape namespace design, access control, state distribution, and broker memory consumption.

This reference covers MQTT v3.1.1 (OASIS standard, ISO/IEC 20922) and MQTT v5.0 (OASIS standard). Differences are called out where they exist.

**Key Points**

- A **topic name** (used in `PUBLISH`) must not contain wildcards. A **topic filter** (used in `SUBSCRIBE`) may contain them.
- Topics are **not pre-created**: a topic exists implicitly when a message is published to it or a subscription references it. The broker does not enforce a schema on topic or payload.
- Topic matching is **case-sensitive** and operates on **levels** separated by `/`.
- Two wildcards exist: `+` (single level) and `#` (multi-level, last position only).
- A retained message is stored **per topic name**, one at most, and delivered to new matching subscriptions.
- Retained messages are **broker state**, not a history. They persist until replaced or cleared, regardless of the publisher being online.

### Topic Names

#### Structure and Rules

A topic name is a UTF-8 string consisting of one or more **levels** separated by the forward slash `/`.

```plaintext
plant1/line2/pump1/telemetry/temperature
└─┬──┘ └─┬─┘ └──┬─┘ └───┬───┘ └────┬────┘
 level1 level2 level3  level4    level5
```

| Rule | Detail |
| --- | --- |
| Minimum length | At least one character |
| Encoding | UTF-8; must not contain the null character (U+0000) |
| Maximum length | 65,535 bytes (two-byte length prefix); brokers often impose lower limits |
| Case sensitivity | `Plant1/line2` and `plant1/line2` are different topics |
| Empty levels | Permitted (`a//b` has an empty middle level), but discouraged |
| Leading slash | Permitted (`/a/b` has an empty first level), but creates an extra empty level and is discouraged |
| Trailing slash | Permitted (`a/b/` has an empty last level); distinct from `a/b` |
| Spaces | Permitted, but discouraged for portability |
| Wildcard characters in `PUBLISH` | `+` and `#` must not appear in a topic name used for publishing |
| Non-UTF-8 or invalid sequences | Protocol violation; the broker closes the connection |

#### Topic Name vs. Topic Filter

| Term | Used In | Wildcards Allowed | Example |
| --- | --- | --- | --- |
| **Topic Name** | `PUBLISH` | No | `plant1/line2/pump1/temperature` |
| **Topic Filter** | `SUBSCRIBE`, `UNSUBSCRIBE` | Yes | `plant1/+/pump1/#` |

#### System Topics (`$` Prefix)

Topic names beginning with `$` are reserved for broker-internal use. The most common convention is `$SYS/`, which exposes broker statistics.

| Rule | Detail |
| --- | --- |
| Wildcard exclusion | A filter beginning with `#` or `+` does **not** match topics starting with `$` |
| Explicit subscription | Clients must subscribe explicitly, for example `$SYS/#` |
| Client publishing | Clients should not publish to `$`-prefixed topics; brokers typically reject or ignore it |
| Standardization | The `$` exclusion rule is standardized; the specific `$SYS` hierarchy contents are **not** standardized and vary by broker |
| v5 shared subscriptions | `$share/...` uses the `$` prefix as a subscription-syntax marker, not as a real topic prefix |

Example `$SYS` topics commonly seen (names vary by broker):

```plaintext
$SYS/broker/clients/connected
$SYS/broker/messages/received
$SYS/broker/load/bytes/received/1min
$SYS/broker/uptime
```

### Topic Levels and Hierarchy

The hierarchy is a naming convention. MQTT attaches no built-in semantics to any level. Meaning comes from an agreed design.

#### Topic Tree Model

```mermaid
flowchart TD
    R[root] --> P1[plant1]
    R --> P2[plant2]
    P1 --> L1[line1]
    P1 --> L2[line2]
    L2 --> PU[pump1]
    L2 --> MO[motor1]
    PU --> T1[telemetry]
    PU --> S1[state]
    PU --> C1[cmd]
    T1 --> TT[temperature]
    T1 --> TP[pressure]
    MO --> T2[telemetry]
    T2 --> SP[speed]
```

Brokers generally store subscriptions in a **topic tree (trie)** keyed by level. A publish walks the tree from the root, following the literal level, the `+` branch, and any `#` branch at each step.

### Wildcards

Wildcards are valid only in **topic filters** and only as a **complete level** (a wildcard cannot be combined with other characters in the same level).

#### Single-Level Wildcard: `+`

| Property | Detail |
| --- | --- |
| Matches | Exactly **one** level (which may be empty) |
| Position | Any level, including first and last; may appear multiple times in one filter |
| Must occupy | The **entire** level |

Valid filters: `+`, `plant1/+/pump1`, `+/+/+`, `plant1/line2/+`

Invalid filters: `plant1/pu+mp`, `plant1/pump+`

#### Multi-Level Wildcard: `#`

| Property | Detail |
| --- | --- |
| Matches | **Zero or more** levels, including the parent level |
| Position | Must be the **last** character of the filter, and must be preceded by `/` unless it is the entire filter |
| Occurrences | At most once per filter |

Valid filters: `#`, `plant1/#`, `plant1/line2/#`

Invalid filters: `plant1/#/pump1`, `plant1#`, `plant1/line2/#/temp`

Because `#` matches the parent level too, `plant1/#` matches `plant1` itself as well as `plant1/line2` and deeper.

#### Matching Examples

| Published Topic Name | `plant1/+/status` | `plant1/#` | `+/line2/#` | `#` | `plant1/line2/+` |
| --- | --- | --- | --- | --- | --- |
| `plant1/line2/status` | Match | Match | Match | Match | Match |
| `plant1/line2/pump1/status` | No | Match | Match | Match | No |
| `plant1/status` | No | Match | No | Match | No |
| `plant1` | No | Match | No | Match | No |
| `plant2/line2/status` | No | No | Match | Match | No |
| `plant1//status` | Match (empty level) | Match | No | Match | No |
| `$SYS/broker/uptime` | No | No | No | **No** (`$` excluded) | No |

#### Matching Algorithm

A conforming matcher processes filter and topic levels in parallel:

```plaintext
match(filter_levels, topic_levels):
    i = 0
    while i < len(filter_levels):
        f = filter_levels[i]
        if f == "#":
            return true                      # matches remainder, including zero levels
        if i >= len(topic_levels):
            return false                     # topic ran out of levels
        if f != "+" and f != topic_levels[i]:
            return false                     # literal mismatch
        i += 1
    return len(topic_levels) == len(filter_levels)
```

The `$`-prefix rule is applied before this: if the topic's first level starts with `$` and the filter's first level is `+` or `#`, the result is no match.

The number of distinct topic names that a filter with $k$ single-level wildcards can match grows with the product of the level cardinalities:

$$N_{match} = \prod_{j=1}^{k} C_j$$

where $C_j$ is the number of distinct values seen at wildcard position $j$. This is why wide wildcard subscriptions on high-cardinality hierarchies produce large, unpredictable message volumes.

#### Overlapping Subscriptions

A single client may hold several filters that match the same published topic (for example `plant1/#` and `plant1/line2/+`).

| Version | Behavior |
| --- | --- |
| v3.1.1 | The broker may deliver **one copy** per matching subscription, or a single copy at the maximum QoS among matches. Clients should tolerate duplicates at the application level |
| v5.0 | The broker may deliver one or more copies; each carries the subscription identifier(s) of the matching subscriptions when **Subscription Identifiers** are used, which lets the client tell them apart |

Delivered QoS per copy is $\min(QoS_{publish}, QoS_{subscription})$.

#### Shared Subscriptions (v5.0)

Shared subscriptions use a special filter syntax that **distributes** messages among a group rather than fan-out to every subscriber:

```plaintext
$share/<ShareName>/<topic filter>
Example: $share/analytics/plant1/+/+/telemetry/#
```

- `ShareName` must not contain `/`, `+`, or `#`.
- The inner topic filter follows normal wildcard rules.
- Each matching message goes to **one** member of the group. The distribution strategy (round robin, random, hash) is implementation-defined.
- Retained messages are **not** sent to shared subscriptions at subscribe time.

### Retained Messages

#### Concept

When a publisher sets the **RETAIN** flag on a `PUBLISH`, the broker stores that message as the **retained message** for the topic name, replacing any earlier retained message. The broker also delivers the message normally to current matching subscribers.

When a **new subscription** is established whose filter matches that topic name, the broker immediately sends the stored retained message to the subscriber, flagged as retained (subject to v5 options).

```mermaid
sequenceDiagram
    participant P as Publisher
    participant B as Broker
    participant S1 as Subscriber 1 (already connected)
    participant S2 as Subscriber 2 (subscribes later)
    P->>B: PUBLISH plant1/line2/pump1/state "online" RETAIN=1 QoS1
    B->>B: Store retained message for topic
    B-->>P: PUBACK
    B-->>S1: PUBLISH state "online" (normal delivery)
    Note over S2: Time passes; publisher may be offline
    S2->>B: SUBSCRIBE plant1/+/+/state
    B-->>S2: SUBACK
    B-->>S2: PUBLISH state "online" RETAIN=1 (stored message)
```

#### Rules and Behavior

| Behavior | Detail |
| --- | --- |
| Storage granularity | At most **one** retained message per topic name |
| Replacement | A new `PUBLISH` with `RETAIN=1` to the same topic replaces the stored message |
| Clearing | Publish a **zero-length payload** with `RETAIN=1` to that topic; the broker deletes the stored message (and does not itself retain the empty one) |
| Non-retained publish | A `PUBLISH` with `RETAIN=0` does **not** affect the stored retained message |
| Delivery to new subscribers | Sent on subscribe for each matching topic, with the RETAIN flag set to 1 |
| Delivery to existing subscribers | Forwarded as a normal message; in v3.1.1 the RETAIN flag is cleared, in v5 it depends on **Retain As Published** |
| QoS of stored message | Stored with the QoS it was published with, then delivered at the minimum of stored QoS and subscription QoS |
| Persistence | Retained messages are expected to survive until replaced or cleared; whether they survive a **broker restart** depends on broker persistence settings |
| Session independence | Retained messages are independent of client sessions, including the publisher's |
| Wildcard subscriptions | A wildcard subscribe receives **all** retained messages on matching topics, which can be a burst |
| Message expiry (v5) | A retained message published with a **Message Expiry Interval** expires and is removed after that interval; the remaining time is adjusted on delivery |
| `$SYS` topics | Brokers often publish statistics as retained messages, implementation-specific |

#### Retained Message vs. Normal Message

| Aspect | Normal (non-retained) | Retained |
| --- | --- | --- |
| Stored by broker after delivery | No | Yes, last one per topic |
| New subscriber sees it | Only if published after the subscription | Immediately on subscribe |
| Covers "current state" | No | Yes |
| History | No | No (only the latest value) |
| Memory impact | Transient | Persistent per topic |
| Typical use | Events, telemetry samples | State, status, configuration, last-known value |

#### v5.0 Retain Handling and Options

MQTT v5 adds per-subscription options that control retained delivery:

| Option | Values | Effect |
| --- | --- | --- |
| **Retain Handling** | 0: send retained at subscribe time | Default behavior |
|  | 1: send retained only if the subscription did not already exist | Avoids re-sending on resubscribe |
|  | 2: do not send retained messages at subscribe time | Client wants only future messages |
| **Retain As Published** | 0 or 1 | If 1, the RETAIN flag on forwarded messages is kept as published; if 0, it is cleared for delivery to existing subscribers |
| **No Local** | 0 or 1 | If 1, the broker does not deliver a client's own publishes back to it (important for bridges to prevent loops) |

#### Retained Messages and Last Will

The **Last Will and Testament (LWT)** message can itself be retained (`will_retain = true`). Combining LWT and retained messages produces the standard **presence pattern**:

```plaintext
CONNECT:   will_topic   = plant1/line2/pump1/state
           will_payload = "offline"
           will_retain  = true
           will_qos     = 1
after CONNACK:
  PUBLISH plant1/line2/pump1/state "online" RETAIN=1 QoS1
```

- Normal operation: the retained value on the topic is `online`.
- Abnormal disconnect: the broker publishes the will, and the retained value becomes `offline`.
- Orderly shutdown: the client publishes `offline` (retained) itself before `DISCONNECT`, because the will is **not** sent after a normal disconnect (in v3.1.1).
- A new subscriber always sees the latest presence state immediately.

#### Retained Message Lifecycle

```mermaid
stateDiagram-v2
    [*] --> NoRetained
    NoRetained --> Retained: PUBLISH RETAIN=1, payload non-empty
    Retained --> Retained: PUBLISH RETAIN=1, payload non-empty (replace)
    Retained --> Retained: PUBLISH RETAIN=0 (stored value unchanged)
    Retained --> NoRetained: PUBLISH RETAIN=1, zero-length payload (clear)
    Retained --> NoRetained: Message Expiry Interval elapsed (v5)
    Retained --> NoRetained: Broker admin purge
    Retained --> Retained: Broker restart with persistence enabled
    Retained --> NoRetained: Broker restart without persistence
```

### Topic Design for Industrial Systems

#### Design Principles

| Principle | Rationale |
| --- | --- |
| Hierarchy from general to specific | Enables prefix wildcards and prefix-based ACLs |
| Stable, bounded levels | Controls topic-tree growth and retained-store size |
| Identity in the topic | Enables broker-side authorization without parsing payloads |
| Separate data types by level (`telemetry`, `state`, `cmd`, `config`, `event`) | Lets ACLs and wildcards target categories |
| No high-cardinality or unbounded levels (timestamps, sequence numbers, random IDs) | Prevents unbounded memory growth |
| Lowercase, ASCII, no spaces, `-` or `_` within levels | Portability and case-sensitivity safety |
| Avoid leading and trailing `/` | Prevents accidental empty levels |
| Put message semantics in payload or v5 properties, not extra topic levels | Keeps the tree compact |
| Keep depth moderate (commonly 4 to 8 levels) | Readability and matching cost |
| Do not include client IDs in topics unless identity binding is required | Reduces churn when devices are replaced |

#### ISA-95-Style Namespace Example

| Level | Example Value | Meaning |
| --- | --- | --- |
| 1 | `acme` | Enterprise |
| 2 | `manila` | Site |
| 3 | `packaging` | Area |
| 4 | `line2` | Line |
| 5 | `filler01` | Cell or asset |
| 6 | `telemetry` / `state` / `cmd` | Message class |
| 7 | `speed` | Signal |

```plaintext
acme/manila/packaging/line2/filler01/telemetry/speed
acme/manila/packaging/line2/filler01/state
acme/manila/packaging/line2/filler01/cmd/setpoint
acme/manila/packaging/line2/filler01/config/recipe
```

#### Useful Subscription Patterns

| Goal | Filter |
| --- | --- |
| All telemetry for one line | `acme/manila/packaging/line2/+/telemetry/#` |
| Presence of every asset on a line | `acme/manila/packaging/line2/+/state` |
| Speed of all fillers across lines | `acme/manila/packaging/+/filler+/telemetry/speed` *(invalid: `filler+` is not a whole level)* |
| Corrected: speed on all lines for a named asset | `acme/manila/packaging/+/filler01/telemetry/speed` |
| Every command to one asset | `acme/manila/packaging/line2/filler01/cmd/#` |
| Everything under a site (use with care) | `acme/manila/#` |
| Load-balanced analytics consumer | `$share/analytics/acme/+/+/+/+/telemetry/#` |

#### Topic-per-Signal vs. Payload-per-Asset

| Approach | Example | Advantages | Disadvantages |
| --- | --- | --- | --- |
| **Topic per signal** | `.../filler01/telemetry/speed` with payload `{"v":1500}` | Fine-grained ACLs and filters; retained last value per signal; simple consumers | More topics, more messages, no atomic snapshot |
| **Payload per asset** | `.../filler01/telemetry` with payload `{"speed":1500,"temp":72}` | Fewer messages; atomic snapshot of related values | Coarse filtering; one retained message holds all signals; consumers parse more |
| **Hybrid** | Retained snapshot topic plus per-signal event topics | Balanced | Duplication and consistency care |

### Retained Messages: Use Cases and Anti-Patterns

#### Appropriate Uses

| Use Case | Retained Topic Example | Notes |
| --- | --- | --- |
| **Device presence** | `.../filler01/state` = `online` or `offline` | Combine with LWT |
| **Last known value of slow signals** | `.../tank1/level` | Only for signals that change slowly or stay valid until changed |
| **Configuration and setpoints** | `.../filler01/config/recipe` | New subscribers get current configuration |
| **Device metadata / birth info** | `.../filler01/info` (firmware, model) | Small, rarely changing |
| **Desired state** | `.../valve7/desired` | Device applies it on reconnect |
| **Broker statistics** | `$SYS/...` | Broker-managed |

#### Anti-Patterns

| Anti-Pattern | Problem | Better Approach |
| --- | --- | --- |
| Retaining high-rate telemetry | Stale values look current after the source stops; constant store churn | Do not retain; include a timestamp; use presence topics |
| Retaining **events** or alarms | A new subscriber replays an old event as if it were new | Publish events non-retained; retain only the current alarm **state** |
| Retaining **commands** | A reconnecting device re-executes a stale command | Publish commands non-retained with QoS 1 and persistent sessions, or use expiry (v5) |
| Retained messages on unbounded topic names | Permanent memory growth | Bound topic cardinality; clear obsolete topics |
| Relying on retained messages as history | Only the last value is kept | Use a historian, time-series database, or log-based system |
| Forgetting to clear retained messages for decommissioned devices | Ghost state in the topic tree | Publish zero-length retained payloads on decommissioning |
| Retained message without a timestamp | Consumers cannot judge freshness | Include a source timestamp in the payload |
| Subscribing to `#` with many retained topics | Burst of retained deliveries on connect | Narrow the filter; use Retain Handling in v5 |

**Key Points**

- A retained value says "this was the last thing published", not "this is currently true". Always pair it with a **timestamp** or **presence signal** so consumers can judge freshness.
- A retained message is delivered to a subscriber **regardless of how old it is**, unless a v5 expiry interval applies.
- Retained state is **per broker**. In bridged or clustered deployments, consistency depends on the bridge or cluster implementation. [Inference: behavior is implementation-dependent]

### Access Control by Topic

Because topics are the unit of routing, brokers implement authorization as **ACLs on topic filters**.

| Dimension | Description |
| --- | --- |
| **Publish permission** | Which topic names a client may publish to |
| **Subscribe permission** | Which topic filters a client may subscribe to |
| **Retain permission** | Some brokers allow restricting who may publish retained messages [Unverified: broker-specific] |
| **Identity substitution** | Patterns using placeholders for client ID or username (for example `%c`, `%u` in Mosquitto) |

Example (Mosquitto-style ACL, syntax varies by broker):

```plaintext
# Each device may only publish in its own subtree and read its own commands
pattern write acme/manila/packaging/line2/%u/telemetry/#
pattern write acme/manila/packaging/line2/%u/state
pattern read  acme/manila/packaging/line2/%u/cmd/#

# Analytics: read telemetry and state only
user analytics
topic read acme/manila/+/+/+/telemetry/#
topic read acme/manila/+/+/+/state

# SCADA: write commands only
user scada
topic write acme/manila/+/+/+/cmd/#
```

**Security considerations**

- A client allowed to subscribe to `#` can read the entire namespace. Restrict wildcard subscription rights.
- A client allowed to publish with `RETAIN=1` can **overwrite the stored state** for any topic it can publish to, including presence topics. Restrict write access accordingly.
- The topic name itself is **not encrypted** inside TLS-protected links from the broker's perspective: the broker sees all topics and payloads. Do not place secrets in topic names.
- Topic names are visible in broker logs and metrics, so avoid sensitive identifiers.

### Practical Example: Retained State and Wildcards (Python, paho-mqtt)

The example uses `paho-mqtt` 2.x conventions with MQTT v5. Callback signatures and constants differ between versions.

**Device: presence via LWT and retained state**

```python
import json, time
import paho.mqtt.client as mqtt

BROKER, PORT = "broker.plant.local", 8883
BASE = "acme/manila/packaging/line2/filler01"

c = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                client_id="filler01", protocol=mqtt.MQTTv5)
c.tls_set(ca_certs="ca.pem", certfile="client.pem", keyfile="client.key")

# Retained offline will, published by the broker on abnormal disconnect
c.will_set(f"{BASE}/state", payload="offline", qos=1, retain=True)

def on_connect(client, userdata, flags, reason_code, properties):
    if reason_code == 0:
        client.publish(f"{BASE}/state", "online", qos=1, retain=True)
        # Retained static info (small, rarely changing)
        info = {"model": "F-200", "fw": "3.2.1"}
        client.publish(f"{BASE}/info", json.dumps(info), qos=1, retain=True)

c.on_connect = on_connect
c.connect(BROKER, PORT, keepalive=30)
c.loop_start()

try:
    while True:
        # High-rate telemetry: NOT retained, includes a source timestamp
        sample = {"ts": int(time.time() * 1000), "v": 1498.7, "unit": "rpm"}
        c.publish(f"{BASE}/telemetry/speed", json.dumps(sample), qos=0, retain=False)
        time.sleep(1)
finally:
    c.publish(f"{BASE}/state", "offline", qos=1, retain=True).wait_for_publish()
    c.disconnect()
    c.loop_stop()
```

**Monitor: wildcard subscriptions and retained handling**

```python
import paho.mqtt.client as mqtt
from paho.mqtt.subscribeoptions import SubscribeOptions

def on_connect(client, userdata, flags, reason_code, properties):
    # 1) Presence of every asset on line2: single-level wildcard.
    #    Retain Handling 0 -> send retained state immediately on subscribe.
    client.subscribe(
        "acme/manila/packaging/line2/+/state",
        options=SubscribeOptions(qos=1, retainHandling=0))

    # 2) All telemetry under line2: multi-level wildcard.
    #    Retain Handling 2 -> skip retained messages, only live data.
    client.subscribe(
        "acme/manila/packaging/line2/+/telemetry/#",
        options=SubscribeOptions(qos=0, retainHandling=2))

def on_message(client, userdata, msg):
    flag = "RETAINED" if msg.retain else "live"
    print(f"[{flag}] {msg.topic} = {msg.payload.decode()}")

m = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                client_id="line2-monitor", protocol=mqtt.MQTTv5)
m.tls_set(ca_certs="ca.pem")
m.username_pw_set("monitor", "use-a-secret-store")
m.on_connect = on_connect
m.on_message = on_message
m.connect("broker.plant.local", 8883, keepalive=30)
m.loop_forever()
```

**Output** (conceptual): On connect the monitor immediately prints `[RETAINED] .../filler01/state = online` (and any other assets' retained state), then prints `[live] .../telemetry/speed = {...}` once per second. If `filler01` loses its connection, the broker publishes the retained will and the monitor prints `[live] .../filler01/state = offline`.

### Practical Example: Clearing Retained Messages

```bash
# Clear the retained message for one topic (zero-length payload, retain flag set)
mosquitto_pub -h broker.plant.local -p 8883 --cafile ca.pem \
  --cert client.pem --key client.key \
  -t 'acme/manila/packaging/line2/filler01/state' -r -n

# List retained messages under a subtree (retained messages arrive immediately;
# -W limits the wait time in seconds)
mosquitto_sub -h broker.plant.local -p 8883 --cafile ca.pem \
  --cert client.pem --key client.key \
  -t 'acme/manila/packaging/line2/#' -v --retained-only -W 3
```

`-r` sets the retain flag and `-n` sends a null (zero-length) payload. Option names such as `--retained-only` depend on the client version. [Unverified: availability across Mosquitto releases]

### Broker Resource Considerations

| Resource | Driver | Mitigation |
| --- | --- | --- |
| **Topic tree memory** | Number of distinct topics (published and subscribed) | Bound topic cardinality; avoid per-message unique topics |
| **Retained store size** | Number of retained topics times payload size | Keep retained payloads small; clear decommissioned topics; set limits |
| **Subscription table** | Number of subscriptions and wildcard complexity | Prefer specific filters; limit wildcard subscriptions per client |
| **Retained delivery bursts** | Wildcard subscribe over many retained topics | Use v5 Retain Handling; stagger reconnects; narrow filters |
| **Persistence I/O** | Writing retained state to disk | Tune autosave intervals; use fast storage |
| **Matching CPU** | Depth and number of wildcard branches | Keep hierarchy moderate; avoid wildcard-heavy fan-out |

Approximate retained store memory:

$$M_{retained} \approx \sum_{t=1}^{N_{topics}} \left( L_{topic,t} + L_{payload,t} + O_{meta} \right)$$

where $L_{topic,t}$ is the topic name length, $L_{payload,t}$ the retained payload size, and $O_{meta}$ the per-entry broker overhead (properties, QoS, timestamps). [Inference: $O_{meta}$ is implementation-specific and should be measured]

Retained delivery burst on a wildcard subscribe is proportional to the number of matching retained topics $N_{ret}$ and their average size $\bar{S}$:

$$B_{burst} \approx N_{ret} \cdot (\bar{S} + H)$$

where $H$ is the per-packet header overhead.

### Interaction with Sparkplug B and OPC UA PubSub

| Protocol | Topic Handling | Retained Usage |
| --- | --- | --- |
| **Sparkplug B** | Fixed namespace `spBv1.0/<group>/<message_type>/<edge_node>[/<device>]` | Generally **not** retained for data; `STATE` messages use retained and LWT; births and deaths follow Sparkplug rules, not generic retained design |
| **OPC UA PubSub over MQTT** | Configurable topic scheme via `QueueName` and metadata topic settings | Metadata messages are commonly published retained so late subscribers obtain DataSet structure; data messages are not [Unverified: exact retain settings depend on configuration and implementation] |
| **Unified Namespace (UNS) designs** | Hierarchical enterprise topic tree | Often use retained messages for last-known values per topic, which requires careful freshness handling |

### Design Checklist

1. **Define the namespace**: hierarchy, level meanings, allowed characters, and naming rules.
2. **Separate message classes**: `telemetry`, `state`, `event`, `cmd`, `config`, `info`.
3. **Decide what is retained**: only state, presence, configuration, and metadata; never events or commands.
4. **Include timestamps** in retained payloads so consumers can assess freshness.
5. **Pair presence with LWT** and retained online/offline state.
6. **Define wildcard policy**: which clients may use `+` and `#`, and at which depth.
7. **Write ACLs on topic patterns**, including permission to publish retained messages.
8. **Bound cardinality**: no timestamps, counters, or random IDs in topic levels.
9. **Plan retained cleanup**: clear topics on device decommissioning; use v5 message expiry where suitable.
10. **Control subscribe bursts**: narrow filters, use Retain Handling, stagger client start-up.
11. **Plan bridging behavior**: topic remapping, loop prevention (`No Local` in v5), and retained propagation.
12. **Monitor**: retained message count, topic count, subscription count, and memory.
13. **Test**: late subscriber, broker restart with persistence, abnormal disconnect, retained clear, wildcard edge cases.

### Common Pitfalls

**Key Points**

- **Using wildcards in `PUBLISH`** topics, which is a protocol violation and causes disconnection.
- **Partial-level wildcards** such as `filler+` or `line2#`, which are invalid filters.
- **Expecting `#` to match `$SYS` topics**: filters beginning with a wildcard skip `$`-prefixed topics.
- **Forgetting that `a/b/#` matches `a/b`** itself, which surprises users expecting only deeper levels.
- **Leading or trailing slashes** creating unintended empty levels (`/a/b` differs from `a/b`).
- **Case mismatches** (`Line2` versus `line2`) producing silent non-delivery.
- **Retaining telemetry or commands**, so stale data or a stale command reaches new subscribers.
- **Stale retained presence**: a device dies in a way that does not trigger the will (for example a broker restart losing the will), leaving `online` retained forever. Use freshness timestamps or heartbeat topics as a cross-check.
- **Not clearing retained messages** for removed devices, leaving ghost entries.
- **Assuming retained messages are history**: only the last value per topic exists.
- **Unbounded topic growth** from per-message identifiers in topic names.
- **Subscribing to `#`** in production, causing floods and unintended data exposure.
- **Retained bursts at reconnect** when many clients resubscribe to broad wildcards simultaneously.
- **Overlapping subscriptions** producing duplicate deliveries that the application does not deduplicate.
- **Assuming retained state is identical across bridged or clustered brokers**; propagation depends on the implementation. [Inference]
- **Secrets or personal data in topic names**, which are visible to the broker and in logs.

### Comparison: MQTT Topics vs. Other Routing Models

| Aspect | MQTT Topics | AMQP Exchanges and Routing Keys | Kafka Topics | OPC UA Address Space |
| --- | --- | --- | --- | --- |
| Creation | Implicit on first use | Explicit exchange and queue declaration | Explicit (or auto-create) topic with partitions | Nodes defined by the server model |
| Hierarchy | `/`-separated levels | Dotted routing keys (`a.b.c`) with `*` and `#` | Flat names (hierarchy by convention) | Typed node graph with references |
| Wildcards | `+` and `#` in filters | `*` and `#` in topic exchange bindings | Regex subscription in some clients | Browse and filter services |
| Last-value state | Retained message per topic | Not native | Log compaction (keeps latest per key) | Current `Value` attribute |
| History | No | Queue-based, transient | Yes, offset-based replay | Via `HistoryRead` |
| Schema | None | None (message properties) | Optional schema registry | Rich type system |
| Access control | Topic ACLs on the broker | Permissions on exchanges and queues | ACLs on topics and groups | Roles and permissions on nodes |

### Conclusion

MQTT topics form a flat-looking but conventionally hierarchical namespace that is created implicitly and matched level by level. Topic names identify where a message is published, topic filters with the `+` and `#` wildcards select what a subscriber receives, and ACLs on these patterns define who may publish and subscribe. Retained messages add a last-value store at the broker, which gives late-joining subscribers immediate state and makes presence and configuration patterns straightforward. Used carefully, they complement live telemetry; used indiscriminately, they leave stale data, unbounded memory growth, and misleading state. Good designs fix the topic hierarchy early, restrict retained messages to state-like data with timestamps, pair presence with Last Will, apply least-privilege topic ACLs, and plan cleanup and burst behavior for retained content.

**Related Topics**

- MQTT Architecture and Broker Model
- MQTT Quality of Service levels and session persistence
- MQTT v5 properties: message expiry, topic aliases, subscription identifiers, and user properties
- MQTT shared subscriptions and consumer load balancing
- MQTT Last Will and Testament and presence design
- MQTT Sparkplug B topic namespace and state management
- Unified Namespace (UNS) topic governance and schema design
- Topic-based access control design for multi-tenant brokers
- Broker bridging, topic remapping, and retained message propagation
- Retained message and session observability with `$SYS` metrics
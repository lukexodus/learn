## Quality of Service Concepts


### Overview

**Quality of Service (QoS)** is the set of measurable guarantees, preferences, and constraints that govern *how* data is delivered between communicating components, as opposed to *what* data is delivered. A QoS specification answers questions such as:

- How quickly must a sample arrive (latency, deadline)?
- How much variation in arrival time is tolerable (jitter)?
- May samples be lost, and how many in a row (reliability, loss tolerance)?
- Must samples arrive in order, and may duplicates occur (ordering, delivery semantics)?
- Does a late-joining participant need previously published state (durability)?
- How much data can flow, and what happens when a consumer is slower than a producer (throughput, history, resource limits, back-pressure)?
- Which flows win when resources are scarce (priority, scheduling)?
- How does a consumer learn that a producer has failed (liveliness, heartbeat)?

In robotics and automation, a single machine or production cell carries traffic with sharply different requirements on shared infrastructure: microsecond-scale cyclic servo setpoints, safety signals, camera and lidar streams of tens of megabytes per second, latched configuration, diagnostics, and firmware updates. QoS is the discipline of **classifying these flows, stating their requirements precisely, mapping the requirements onto mechanisms at every layer, and verifying that the mapping holds under load and fault conditions**.

**Key Points**

- QoS is a **contract**: producers *offer* a level of service, consumers *request* one, and the communication infrastructure either matches them or refuses to connect (in negotiated models such as DDS) or silently degrades (in non-negotiated models).
- QoS is **end-to-end**. A guarantee at the network layer is meaningless if a Linux scheduler delays the callback that consumes the packet by 20 ms.
- Different data **semantics** require different QoS: a "latest value" stream (joint state) and an "every sample matters" stream (a discrete command) should not share a profile.
- **Average latency is not a design metric** for real-time systems. Percentiles and worst-case bounds are.
- QoS mechanisms **do not replace functional safety measures**. Safety-rated communication uses dedicated safety protocols and analysis (see the safety section).
- Behavior of specific QoS policies and defaults can vary by middleware vendor, version, and platform. Verify against the documentation of the exact version in use.

### QoS Dimensions

| Dimension | Definition | Typical robotics concern |
| --- | --- | --- |
| **Latency** | Time from sample generation (or send) to availability at the consumer | Control loop delay budget; perception-to-actuation time |
| **Jitter** | Variation in latency or in inter-arrival/period | Phase noise in cyclic control; synchronization of multi-axis motion |
| **Throughput / bandwidth** | Data rate sustained over time | Camera, lidar, point-cloud streams; fleet telemetry uplink |
| **Reliability / loss** | Probability and pattern (isolated vs. bursty) of undelivered samples | Missed commands vs. tolerable missed sensor frames |
| **Ordering** | Whether samples are delivered in the order produced | Trajectory waypoints; event sequences |
| **Delivery semantics** | At-most-once, at-least-once, exactly-once | Idempotence of motion commands; billing/audit events |
| **Freshness / timeliness** | Age of the newest data a consumer holds; expiry of stale data | Preventing control on stale state |
| **Durability / availability of history** | Whether late joiners or restarted nodes receive past samples | Latched maps, robot description, mode state |
| **Liveliness** | Detection of failed or silent producers | Watchdog triggering safe stop |
| **Priority** | Relative precedence under contention | Control over logging; safety over everything |
| **Resource limits** | Bounds on queue depth, memory, and instance count | Bounded memory on embedded targets |
| **Determinism** | Predictability of timing across repeated executions | Isochronous motion control |
| **Security overhead** | Latency and throughput cost of authentication and encryption | Trade-off on constrained hardware |

### The QoS Stack

QoS mechanisms exist at every layer from application logic down to the physical link. A requirement stated at one layer must be supported by mechanisms at all layers beneath it.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 410" width="780" height="410" font-family="Helvetica, Arial, sans-serif" font-size="12.5">
<rect x="0" y="0" width="780" height="410" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#1f2937">QoS Mechanisms Across the Communication Stack (svg_diagram)</text>
<rect x="20" y="45" width="170" height="56" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="105" y="68" text-anchor="middle" font-weight="bold" fill="#1e3a8a">Application</text>
<text x="105" y="86" text-anchor="middle" fill="#1e3a8a">requirements + degradation</text>
<rect x="200" y="45" width="520" height="56" rx="8" fill="#eff6ff" stroke="#1d4ed8" />
<text x="460" y="68" text-anchor="middle" fill="#1e3a8a">Deadlines, freshness limits, (m,K) miss tolerance, safe-state policy,</text>
<text x="460" y="86" text-anchor="middle" fill="#1e3a8a">real-time thread priorities, bounded memory</text>
<rect x="20" y="111" width="170" height="56" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="105" y="134" text-anchor="middle" font-weight="bold" fill="#14532d">Middleware</text>
<text x="105" y="152" text-anchor="middle" fill="#14532d">negotiated contracts</text>
<rect x="200" y="111" width="520" height="56" rx="8" fill="#f0fdf4" stroke="#15803d" />
<text x="460" y="134" text-anchor="middle" fill="#14532d">DDS / ROS 2 QoS policies, MQTT QoS 0/1/2, OPC UA subscription parameters,</text>
<text x="460" y="152" text-anchor="middle" fill="#14532d">gRPC deadlines, history depth, liveliness, ownership</text>
<rect x="20" y="177" width="170" height="56" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="105" y="200" text-anchor="middle" font-weight="bold" fill="#78350f">Transport</text>
<text x="105" y="218" text-anchor="middle" fill="#78350f">delivery + flow control</text>
<rect x="200" y="177" width="520" height="56" rx="8" fill="#fffbeb" stroke="#b45309" />
<text x="460" y="200" text-anchor="middle" fill="#78350f">UDP (best effort) vs TCP (retransmission, ordering, head-of-line blocking),</text>
<text x="460" y="218" text-anchor="middle" fill="#78350f">QUIC, congestion control, RTPS reliability (heartbeat/ACKNACK)</text>
<rect x="20" y="243" width="170" height="56" rx="8" fill="#fce7f3" stroke="#be185d" />
<text x="105" y="266" text-anchor="middle" font-weight="bold" fill="#831843">Network</text>
<text x="105" y="284" text-anchor="middle" fill="#831843">classification + queuing</text>
<rect x="200" y="243" width="520" height="56" rx="8" fill="#fdf2f8" stroke="#be185d" />
<text x="460" y="266" text-anchor="middle" fill="#831843">DiffServ DSCP marking, per-hop behavior, policing/shaping,</text>
<text x="460" y="284" text-anchor="middle" fill="#831843">multicast control, routing and path redundancy</text>
<rect x="20" y="309" width="170" height="56" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="105" y="332" text-anchor="middle" font-weight="bold" fill="#4c1d95">Link / Physical</text>
<text x="105" y="350" text-anchor="middle" fill="#4c1d95">time + scheduling</text>
<rect x="200" y="309" width="520" height="56" rx="8" fill="#f5f3ff" stroke="#6d28d9" />
<text x="460" y="332" text-anchor="middle" fill="#4c1d95">802.1Q PCP, TSN (802.1AS, Qbv, Qci, CB, preemption), fieldbus cycles,</text>
<text x="460" y="350" text-anchor="middle" fill="#4c1d95">Wi-Fi WMM/EDCA, 5G QoS flows</text>
<line x1="750" y1="50" x2="750" y2="362" stroke="#374151" stroke-width="2" marker-end="url(#qarrow)" />
<text x="390" y="394" text-anchor="middle" fill="#4b5563">End-to-end QoS holds only if every layer supports the requirement</text>
</svg>

### Quantitative Foundations

#### Latency Decomposition

End-to-end latency is the sum of contributions from several stages:

$$L_{e2e} = L_{sample} + L_{ser} + L_{queue} + L_{tx} + L_{prop} + L_{deser} + L_{sched} + L_{proc}$$

| Term | Meaning | Notes |
| --- | --- | --- |
| $L_{sample}$ | Sensor acquisition and driver delay | Includes exposure time, buffering in the driver |
| $L_{ser}$, $L_{deser}$ | Serialization and deserialization | Depends on encoding and message size |
| $L_{queue}$ | Queuing delay in host stacks and switches | Dominant source of variability under load |
| $L_{tx}$ | Transmission (serialization onto the wire) | $L_{tx} = 8S/R$ for $S$ bytes at $R$ bit/s |
| $L_{prop}$ | Propagation delay | About 5 ns per meter in copper or fiber |
| $L_{sched}$ | Operating system scheduling and executor wake-up delay | Often the hidden term |
| $L_{proc}$ | Computation in the consumer | Controller or perception cost |

Worked values for a maximum-size Ethernet frame (1500 byte payload; 1538 byte on-wire footprint including preamble, header, FCS, and inter-frame gap):

- At 1 Gbit/s: $L_{tx} = 8 \times 1538 / 10^9 \approx 12.3\ \mu s$
- At 100 Mbit/s: $L_{tx} = 8 \times 1538 / 10^8 \approx 123\ \mu s$
- Propagation over 100 m of cable: about $0.5\ \mu s$

A frame that arrives just before a time-critical frame can therefore block it for up to one maximum-frame transmission time per hop unless preemption or scheduled gating is used.

#### Jitter

Several definitions are in use. State which one a requirement uses.

- **Peak-to-peak latency jitter**: $J_{pp} = L_{max} - L_{min}$
- **Period jitter**: deviation of the measured period from the nominal period, $\Delta T_k = (t_{k+1} - t_k) - T_{nom}$
- **Interarrival jitter estimator (RFC 3550, used in RTP)**: $J_k = J_{k-1} + \left(|D_k| - J_{k-1}\right)/16$, where $D_k$ is the difference in relative transit time between consecutive packets

#### Queuing Delay and Utilization

For a single-server queue with Poisson arrivals at rate $\lambda$ and exponential service at rate $\mu$ (the M/M/1 model), the mean time in system is:

$$W = \frac{1}{\mu - \lambda}$$

Take a service rate of $\mu = 10{,}000$ packets/s:

| Arrival rate $\lambda$ | Utilization $\rho = \lambda/\mu$ | Mean time in system $W$ |
| --- | --- | --- |
| 5,000 pkt/s | 0.50 | 0.2 ms |
| 8,000 pkt/s | 0.80 | 0.5 ms |
| 9,500 pkt/s | 0.95 | 2 ms |
| 9,900 pkt/s | 0.99 | 10 ms |

Delay grows nonlinearly as utilization approaches 1. [Inference] Periodic robot traffic is far more regular than Poisson arrivals, so M/M/1 overestimates delay for scheduled flows, but the qualitative lesson (keep headroom, isolate critical flows from bursty ones) remains valid for shared links.

#### Deterministic Bounds with Network Calculus

When traffic is constrained by an **arrival curve** (a token bucket with burst $b$ and rate $r$) and a node offers a **rate-latency service curve** (rate $R$, latency $T$), with $r \le R$, then:

$$D_{max} \le T + \frac{b}{R} \qquad B_{max} \le b + rT$$

where $D_{max}$ is the worst-case delay and $B_{max}$ the worst-case backlog. Example: a flow with burst $b = 3000$ bytes through a 1 Gbit/s link with a node latency of $T = 20\ \mu s$ has $D_{max} \le 20\ \mu s + (24{,}000\ \text{bit} / 10^9\ \text{bit/s}) = 20\ \mu s + 24\ \mu s = 44\ \mu s$ at that hop. Bounds add across hops in a way that depends on the analysis method (summing per-hop bounds is simple but pessimistic).

#### Loss, Retransmission, and Residual Loss

With independent per-attempt loss probability $p$ and up to $n$ transmission attempts, the residual loss probability is $p^n$ and the expected number of transmissions with unlimited retries is $1/(1-p)$.

| Per-attempt loss $p$ | Attempts $n$ | Residual loss $p^n$ |
| --- | --- | --- |
| 0.01 | 1 | $10^{-2}$ |
| 0.01 | 3 | $10^{-6}$ |
| 0.05 | 3 | $1.25 \times 10^{-4}$ |
| 0.05 | 5 | $3.1 \times 10^{-7}$ |

Each additional attempt costs time (at least about one round trip, or a retransmission timeout), so reliability is purchased with latency. The independence assumption often fails: wireless and congested-link losses are typically **bursty** (commonly modeled with Gilbert–Elliott channels), which makes residual loss worse than $p^n$ suggests.

#### Weakly-Hard Loss and Deadline Models

Control loops often tolerate occasional deadline misses. A **weakly-hard $(m, K)$ constraint** states that at most $m$ deadlines may be missed in any window of $K$ consecutive activations. For example, $(1, 10)$ allows one miss in any ten consecutive cycles. Such a constraint is a far more useful QoS requirement for a controller than "reliable delivery" or "best effort," because it can be derived from control-theoretic stability analysis and tested directly.

#### Freshness and Age of Information

Define the **age** at time $t$ as $\Delta(t) = t - u(t)$, where $u(t)$ is the generation time of the newest update received. For periodic updates with period $T$ and constant delay $D$, age follows a sawtooth between $D$ and $D + T$, so the time-average age is:

$$\bar{\Delta} = D + \frac{T}{2}$$

Age combines latency and sampling period into one measure of how stale the consumer's view is. Retransmitting an old sample can raise delivery reliability while *increasing* age, which is the wrong trade for latest-value data.

#### Bandwidth-Delay Product

For a reliable windowed transport, the data in flight needed to fill a path is:

$$BDP = R \times RTT$$

For $R = 100\ \text{Mbit/s}$ and $RTT = 20\ \text{ms}$: $BDP = 2\ \text{Mbit} = 250\ \text{kB}$. Window or buffer sizes smaller than this limit throughput on long-latency links (for example a cloud uplink from a mobile robot).

### Data Semantics Drive QoS Selection

Before choosing any policy, classify what the consumer needs from the stream.

| Semantics | Description | Examples | Suitable QoS direction |
| --- | --- | --- | --- |
| **Latest value (state)** | Only the newest sample matters; older ones are obsolete | Joint states, pose estimates, sensor frames | Best effort or reliable with small queue; shallow history; deadline; avoid retransmitting stale data |
| **Every sample (event/command)** | Each sample has distinct meaning | Discrete commands, alarms, trajectory waypoints, audit events | Reliable delivery; deeper or unbounded history; ordering; idempotent handling |
| **Latched state** | Value changes rarely; late joiners need the current value | Map, robot description, operating mode, calibration | Reliable plus durable (transient-local), history depth 1 |
| **Bulk transfer** | Large, loss-intolerant, latency-insensitive | Firmware images, map uploads, recorded logs | Dedicated reliable transport, rate-limited, low priority; often out of band |
| **Heartbeat / liveness** | Presence signal | Watchdog feeds, node alive messages | Periodic with liveliness lease; loss means failure |

### DDS QoS Policies

The **Data Distribution Service (DDS)** is an OMG standard for data-centric publish–subscribe middleware. It defines an extensive set of QoS policies attached to *entities* (topics, publishers/data writers, subscribers/data readers). Some policies apply at the topic, writer, and reader; others at publisher, subscriber, or participant level.

| Policy | Purpose | Key parameters |
| --- | --- | --- |
| **RELIABILITY** | Best-effort vs. acknowledged delivery | `BEST_EFFORT`, `RELIABLE` (with `max_blocking_time` on writers) |
| **DURABILITY** | Whether samples are retained for late joiners | `VOLATILE`, `TRANSIENT_LOCAL`, `TRANSIENT`, `PERSISTENT` |
| **HISTORY** | How many samples are kept per instance | `KEEP_LAST` with `depth`, or `KEEP_ALL` |
| **RESOURCE_LIMITS** | Memory bounds | `max_samples`, `max_instances`, `max_samples_per_instance` |
| **DEADLINE** | Maximum interval between samples of an instance | `period`; violations raise status events |
| **LATENCY_BUDGET** | Hint of acceptable delivery delay | `duration`; allows the middleware to batch; a hint, not a guarantee |
| **LIFESPAN** | Expiry time of a sample | `duration`; expired samples are discarded |
| **LIVELINESS** | Detecting failed writers | Kind: `AUTOMATIC`, `MANUAL_BY_PARTICIPANT`, `MANUAL_BY_TOPIC`; `lease_duration` |
| **OWNERSHIP** | Single-writer vs. shared-writer instances | `SHARED`, `EXCLUSIVE` plus `OWNERSHIP_STRENGTH` |
| **DESTINATION_ORDER** | Ordering by reception or source time | `BY_RECEPTION_TIMESTAMP`, `BY_SOURCE_TIMESTAMP` |
| **PRESENTATION** | Coherent/ordered access across instances | `access_scope`, `coherent_access`, `ordered_access` |
| **PARTITION** | Logical partitioning of communication | Partition name strings |
| **TIME_BASED_FILTER** | Reader-side minimum separation of samples | `minimum_separation` |
| **TRANSPORT_PRIORITY** | Hint for transport-level priority | Integer; mapping to DSCP or similar is implementation-specific |
| **WRITER_DATA_LIFECYCLE** | Auto-disposal of unregistered instances | `autodispose_unregistered_instances` |

Further policies (for example user, topic, and group data, entity factory, and reader data lifecycle) carry metadata or lifecycle behavior rather than delivery quality.

#### Request-versus-Offered (RxO) Matching

DDS performs **QoS matching** at discovery: a writer *offers* QoS and a reader *requests* QoS. For policies that are subject to RxO checking, the offer must be at least as strong as the request, otherwise the endpoints do not communicate and an *incompatible QoS* status is raised on both sides.

| Policy | Compatibility rule (offered vs. requested) |
| --- | --- |
| RELIABILITY | Offered ≥ requested, with `RELIABLE` > `BEST_EFFORT` |
| DURABILITY | Offered ≥ requested, with `VOLATILE` < `TRANSIENT_LOCAL` < `TRANSIENT` < `PERSISTENT` |
| DEADLINE | Offered period ≤ requested period |
| LATENCY_BUDGET | Offered duration ≤ requested duration |
| LIVELINESS | Offered kind ≥ requested kind (`AUTOMATIC` < `MANUAL_BY_PARTICIPANT` < `MANUAL_BY_TOPIC`) and offered lease ≤ requested lease |
| OWNERSHIP | Kinds must be identical |
| DESTINATION_ORDER | Offered kind ≥ requested kind (`BY_RECEPTION_TIMESTAMP` < `BY_SOURCE_TIMESTAMP`) |
| PRESENTATION | Offered access scope ≥ requested, and coherent/ordered access offered if requested |

A small model of the matching logic makes the rules concrete:

```python
import math

RELIABILITY = {"BEST_EFFORT": 0, "RELIABLE": 1}
DURABILITY = {"VOLATILE": 0, "TRANSIENT_LOCAL": 1, "TRANSIENT": 2, "PERSISTENT": 3}

def check_rxo(offered: dict, requested: dict) -> list[str]:
    """Return a list of incompatibility reasons (empty list means compatible)."""
    problems = []
    if RELIABILITY[offered["reliability"]] < RELIABILITY[requested["reliability"]]:
        problems.append("RELIABILITY: offered weaker than requested")
    if DURABILITY[offered["durability"]] < DURABILITY[requested["durability"]]:
        problems.append("DURABILITY: offered weaker than requested")
    if offered.get("deadline_ms", math.inf) > requested.get("deadline_ms", math.inf):
        problems.append("DEADLINE: offered period longer than requested")
    return problems

writer = {"reliability": "BEST_EFFORT", "durability": "VOLATILE"}                   # deadline: infinite
reader = {"reliability": "RELIABLE", "durability": "VOLATILE", "deadline_ms": 20}

print(check_rxo(writer, reader))
```

**Output**

```text
['RELIABILITY: offered weaker than requested', 'DEADLINE: offered period longer than requested']
```

This is the pattern behind the most common field failure: a best-effort sensor driver publishing to a subscriber that requested reliable delivery, which produces *no connection and no data* rather than an error in the data path.

### ROS 2 QoS

ROS 2 exposes a subset of DDS QoS policies through a `QoSProfile` and applies them uniformly to topics, services, and actions, independent of the middleware implementation selected (via the RMW layer).

| ROS 2 setting | Values | Notes |
| --- | --- | --- |
| `history` | `KEEP_LAST`, `KEEP_ALL` | `KEEP_LAST` uses `depth` |
| `depth` | Integer | Queue size for `KEEP_LAST` |
| `reliability` | `RELIABLE`, `BEST_EFFORT` |  |
| `durability` | `VOLATILE`, `TRANSIENT_LOCAL` | `TRANSIENT_LOCAL` makes a publisher retain samples for late joiners |
| `deadline` | Duration | Maximum expected period between messages |
| `lifespan` | Duration | Message expiry |
| `liveliness` | `AUTOMATIC`, `MANUAL_BY_TOPIC` | Behavior of liveliness assertion |
| `liveliness_lease_duration` | Duration | Time before an entity is considered not alive |

ROS 2 provides predefined profiles. The commonly cited characteristics are listed below. [Version-dependent: confirm values for the ROS 2 distribution in use.]

| Profile | Reliability | Durability | History | Typical use |
| --- | --- | --- | --- | --- |
| **Default** | Reliable | Volatile | Keep last, depth 10 | General topics |
| **Sensor data** | Best effort | Volatile | Keep last, small depth (5) | High-rate sensor streams |
| **Services** | Reliable | Volatile | Keep last, depth 10 | Request/response |
| **Parameters** | Reliable | Volatile | Keep last, larger depth | Parameter services |
| **System default** | Defers to the middleware's default |  |  | Compatibility with the RMW implementation |

#### ROS 2 Compatibility Matrices

Reliability:

| Publisher | Subscriber | Result |
| --- | --- | --- |
| Reliable | Reliable | Reliable |
| Reliable | Best effort | Best effort |
| Best effort | Best effort | Best effort |
| Best effort | Reliable | **No connection** |

Durability:

| Publisher | Subscriber | Result |
| --- | --- | --- |
| Transient local | Transient local | Transient local (late joiners receive retained samples) |
| Transient local | Volatile | Volatile (no retained samples delivered) |
| Volatile | Volatile | Volatile |
| Volatile | Transient local | **No connection** |

Deadline, lifespan, and liveliness follow the same offered-must-be-at-least-as-strong principle as DDS.

#### Example: Python (rclpy)

```python
import rclpy
from rclpy.node import Node
from rclpy.duration import Duration
from rclpy.qos import (QoSProfile, QoSHistoryPolicy, QoSReliabilityPolicy,
                       QoSDurabilityPolicy, QoSLivelinessPolicy)
# Module name differs by distribution: rclpy.qos_event (older) / rclpy.event_handler (newer).
from rclpy.qos_event import SubscriptionEventCallbacks
from sensor_msgs.msg import JointState


class JointStateMonitor(Node):
    def __init__(self):
        super().__init__("joint_state_monitor")

        # Latest-value state stream at 100 Hz: only fresh data matters.
        state_qos = QoSProfile(
            history=QoSHistoryPolicy.KEEP_LAST,
            depth=1,
            reliability=QoSReliabilityPolicy.BEST_EFFORT,
            durability=QoSDurabilityPolicy.VOLATILE,
            deadline=Duration(seconds=0.02),                 # expect a sample every <= 20 ms
            liveliness=QoSLivelinessPolicy.AUTOMATIC,
            liveliness_lease_duration=Duration(seconds=0.1),
        )

        callbacks = SubscriptionEventCallbacks(
            deadline=self.on_deadline_missed,
            liveliness=self.on_liveliness_changed,
            incompatible_qos=self.on_incompatible_qos,
            message_lost=self.on_message_lost,
        )

        self.create_subscription(
            JointState, "joint_states", self.on_state, state_qos,
            event_callbacks=callbacks,
        )

    def on_state(self, msg: JointState):
        pass  # control/monitoring logic

    def on_deadline_missed(self, info):
        self.get_logger().warn(f"Deadline missed (total={info.total_count})")

    def on_liveliness_changed(self, info):
        self.get_logger().warn(f"Alive publishers: {info.alive_count}")

    def on_incompatible_qos(self, info):
        self.get_logger().error(f"Incompatible QoS (total={info.total_count})")

    def on_message_lost(self, info):
        self.get_logger().warn(f"Messages lost (total={info.total_count})")


def main():
    rclpy.init()
    rclpy.spin(JointStateMonitor())

if __name__ == "__main__":
    main()
```

#### Example: C++ (rclcpp)

```cpp
#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/joint_state.hpp>

class JointStateMonitor : public rclcpp::Node {
public:
  JointStateMonitor() : Node("joint_state_monitor") {
    auto qos = rclcpp::QoS(rclcpp::KeepLast(1))
                   .best_effort()
                   .durability_volatile()
                   .deadline(rclcpp::Duration::from_seconds(0.02));

    rclcpp::SubscriptionOptions options;
    options.event_callbacks.deadline_callback =
        [this](rclcpp::QOSDeadlineRequestedInfo &info) {
          RCLCPP_WARN(get_logger(), "Deadline missed (total=%d)", info.total_count);
        };
    options.event_callbacks.incompatible_qos_callback =
        [this](rclcpp::QOSRequestedIncompatibleQoSInfo &info) {
          RCLCPP_ERROR(get_logger(), "Incompatible QoS (total=%d)", info.total_count);
        };

    sub_ = create_subscription<sensor_msgs::msg::JointState>(
        "joint_states", qos,
        [this](sensor_msgs::msg::JointState::ConstSharedPtr) { /* process */ },
        options);
  }

private:
  rclcpp::Subscription<sensor_msgs::msg::JointState>::SharedPtr sub_;
};
```

#### Inspecting QoS at Runtime

```bash
ros2 topic info /joint_states --verbose
ros2 topic hz /joint_states
ros2 topic bw /joint_states
```

**Output** (abridged and illustrative; exact format varies by distribution)

```text
Type: sensor_msgs/msg/JointState
Publisher count: 1

Node name: arm_driver
Topic type: sensor_msgs/msg/JointState
Endpoint type: PUBLISHER
QoS profile:
  Reliability: BEST_EFFORT
  Durability: VOLATILE
  Deadline: 20000000 nanoseconds
  Liveliness: AUTOMATIC
```

Comparing the offered profile of the publisher with the requested profile of each subscriber is the first diagnostic step for "no data" problems.

### MQTT QoS

**MQTT** is a lightweight publish–subscribe protocol over TCP, widely used for telemetry and fleet connectivity. Its QoS levels govern the delivery handshake between a client and the broker (and between the broker and each subscriber), not end-to-end publisher-to-subscriber guarantees.

| QoS | Name | Handshake | Guarantee | Cost |
| --- | --- | --- | --- | --- |
| 0 | At most once | `PUBLISH` | Delivery attempted once; loss possible; no duplicates | Lowest overhead |
| 1 | At least once | `PUBLISH`, `PUBACK` | Delivered one or more times; duplicates possible | One acknowledgment |
| 2 | Exactly once | `PUBLISH`, `PUBREC`, `PUBREL`, `PUBCOMP` | Delivered once, protocol-level | Four-packet handshake, per-message state |

The effective QoS of a delivered message is the **minimum** of the QoS used to publish and the QoS granted to the subscription.

```mermaid
sequenceDiagram
    participant P as Publisher
    participant B as Broker
    P->>B: PUBLISH (QoS 2, packet id 7)
    B-->>P: PUBREC (7)
    P->>B: PUBREL (7)
    B-->>P: PUBCOMP (7)
    Note over P,B: Broker forwards the message to subscribers per their own granted QoS
```

Related MQTT features that act as QoS tools:

- **Retained messages**: the broker keeps the last message per topic and delivers it to new subscribers (analogous to a durability policy of one latched sample).
- **Last Will and Testament**: the broker publishes a predefined message if a client disconnects ungracefully (analogous to liveliness loss notification).
- **Keep-alive interval**: bounds the time to detect a silent client.
- **Persistent sessions** (clean-session / session-expiry settings): queued messages for offline subscribers at QoS 1 and 2.
- **MQTT 5 additions**: message expiry interval (a lifespan), receive-maximum (flow control), topic aliases, shared subscriptions, and user properties.

Because MQTT runs on TCP, a single lost segment can delay all later messages on that connection (head-of-line blocking), which matters for latency-sensitive flows on lossy wireless links.

### OPC UA and Other Industrial Models

**OPC UA** subscriptions expose QoS-like parameters at the subscription and monitored-item level:

| Parameter | Effect |
| --- | --- |
| `publishingInterval` | Rate at which the server sends notification messages |
| `samplingInterval` | Rate at which the server samples a monitored item |
| `queueSize` and `discardOldest` | How many changes are buffered between publishes and which are dropped on overflow |
| Filters (for example data-change deadband) | Suppress insignificant changes to save bandwidth |
| `lifetimeCount` and `maxKeepAliveCount` | Detection of lost subscriptions and keep-alive cadence |

OPC UA **PubSub** (publisher/subscriber, with UDP-based UADP and MQTT mappings) supports one-to-many data distribution and can be deployed over TSN-enabled networks for deterministic delivery. [Inference] Whether a given deployment achieves hard real-time behavior depends on the end-device implementation, the network configuration, and the host scheduling, not on OPC UA itself.

Dedicated industrial networks such as EtherCAT and PROFINET achieve determinism architecturally: a fixed cyclic schedule, hardware-assisted frame processing, and (for EtherCAT) distributed clocks for synchronization. Their QoS is mostly "configured by construction" through the cycle time and process-data mapping rather than negotiated per flow.

### RPC QoS: Deadlines, Retries, and Back-Pressure

Request/response interactions (gRPC, ROS 2 services and actions) need QoS expressed differently from streaming:

| Concept | Description | Guideline |
| --- | --- | --- |
| **Deadline / timeout** | Absolute time by which a call must complete | Set on every robot-facing call; propagate remaining deadline to downstream calls |
| **Retries** | Re-issuing failed calls | Only for **idempotent** operations or with request identifiers for de-duplication |
| **Back-pressure** | Slowing the producer when the consumer cannot keep up | Use stream flow control; avoid unbounded client-side queues |
| **Keepalive** | Detecting dead connections | Tune ping intervals so failure detection fits the safety timeline |
| **Cancellation** | Aborting calls whose result is no longer useful | Cancel on mode change or timeout to release resources |

A motion command that is retried after a timeout may be executed twice if the first attempt actually succeeded. Commands that move hardware should carry sequence numbers or be defined as "set target state" (idempotent) rather than "move by delta".

### Transport Layer Effects

| Transport | QoS characteristics | Robotics implications |
| --- | --- | --- |
| **UDP** | No retransmission, no ordering, no congestion control (application must provide) | Low latency for state streams; middleware (for example RTPS) adds optional reliability |
| **TCP** | Retransmission, ordering, congestion control; head-of-line blocking; Nagle's algorithm may delay small writes | Suitable for bulk and RPC; disable Nagle (`TCP_NODELAY`) for small latency-sensitive messages; avoid for loss-prone wireless control streams |
| **QUIC** | Multiplexed streams without cross-stream head-of-line blocking; built-in TLS | Attractive for multi-stream cloud connectivity; check implementation maturity on embedded targets |
| **Shared memory / intra-process** | Avoids network and often serialization | Lowest latency and CPU for co-located components |

**Message fragmentation**: a message larger than the path MTU (about 1500 bytes on standard Ethernet) is fragmented either by IP or by the middleware. With UDP, loss of any fragment loses the whole message, so loss probability for a large message scales approximately as $1 - (1-p)^N$ for $N$ fragments. Large sensor data over lossy links therefore needs either reliable delivery, smaller messages, or forward error correction.

### Network-Layer and Link-Layer QoS

#### Classification and Marking

| Mechanism | Field | Scope |
| --- | --- | --- |
| **IEEE 802.1Q PCP** | 3-bit Priority Code Point in the VLAN tag (values 0–7) | Layer 2 |
| **DiffServ DSCP** | 6-bit field in the IP header (for example EF = 46 for expedited forwarding) | Layer 3 |
| **Wi-Fi WMM** | Access categories (voice, video, best effort, background) with EDCA contention parameters | Wireless |

Switches and routers may re-mark or ignore markings by policy. Verify end to end with packet captures; a single device that resets DSCP to zero silently removes prioritization.

Priority queuing improves latency for high-priority classes but **cannot eliminate blocking by a frame already in transmission**, and it does not by itself bound latency under bursts. It also risks starving low-priority traffic unless shaped.

#### Time-Sensitive Networking (TSN)

**Time-Sensitive Networking** is a family of IEEE 802.1 (and 802.3) standards that add time synchronization, scheduled transmission, reliability, and stream management to standard Ethernet.

| Standard | Function |
| --- | --- |
| **IEEE 802.1AS** (gPTP) | Time synchronization across bridges and end stations |
| **IEEE 802.1Qbv** | Time-aware shaper: per-queue gates opened and closed on a cyclic schedule |
| **IEEE 802.1Qav** | Credit-based shaper for bandwidth-limited streams |
| **IEEE 802.1Qbu / 802.3br** | Frame preemption: express frames interrupt preemptable frames |
| **IEEE 802.1Qci** | Per-stream filtering and policing (protects against misbehaving talkers) |
| **IEEE 802.1CB** | Frame replication and elimination for seamless redundancy |
| **IEEE 802.1Qcc** | Stream reservation and network configuration (centralized and distributed models) |
| **IEC/IEEE 60802** | Industrial automation TSN profile (check current publication status) |

**Time-aware shaping example.** Consider a 1 ms network cycle at 1 Gbit/s with three traffic classes:

| Window (offset within cycle) | Open gates | Purpose |
| --- | --- | --- |
| 0 – 100 µs | Class 7 only | Isochronous control traffic |
| 100 – 112.3 µs | None (guard band) | Lets any in-flight frame finish before the next protected window |
| 112.3 – 700 µs | Classes 4–6 | Soft real-time streams |
| 700 – 1000 µs | Classes 0–3 | Best effort and bulk |

The guard band must cover the transmission time of the largest frame that could still be in flight when the protected window opens, about 12.3 µs at 1 Gbit/s for a maximum-size frame (about 123 µs at 100 Mbit/s). Frame preemption can shrink this guard band at the cost of added complexity. Correct operation requires all devices on the path to share synchronized time (802.1AS) and consistent schedules.

#### Wireless and Cellular

Wireless links add variable capacity, interference, handover, and contention. Typical mitigations:

- Use best-effort, small-depth, latest-value semantics for state streams over Wi-Fi rather than reliable delivery, to avoid queue growth (bufferbloat) and stale data after a stall.
- Apply WMM access categories for time-sensitive flows and avoid broadcast/multicast-heavy discovery on busy access points.
- For 5G, use QoS flows with a defined 5G QoS Identifier (5QI), distinguishing guaranteed-bit-rate and non-guaranteed flows. 3GPP specifies delay and reliability targets for URLLC service classes; [Unverified] achievable end-to-end figures depend on deployment, spectrum, and core-network placement, so validate on the actual installation.

### Compute-Side QoS

Network QoS does not help if the host cannot service packets and callbacks on time.

| Source of delay | Mitigation |
| --- | --- |
| General-purpose scheduling latency | Real-time kernel (for example PREEMPT_RT), `SCHED_FIFO`/`SCHED_DEADLINE` for critical threads, CPU isolation and affinity |
| Page faults and allocation | Lock memory (`mlockall`), preallocate message pools, avoid dynamic allocation in the control path |
| Interrupt and softirq processing | Pin NIC interrupts away from critical cores; tune interrupt coalescing |
| Executor contention (ROS 2) | Separate callback groups and executors for critical and non-critical work; avoid blocking calls in callbacks |
| Serialization cost | Bounded types, fixed-size messages, zero-copy or intra-process transport for large payloads |
| Priority inversion | Priority-inheritance mutexes; avoid sharing locks between real-time and non-real-time threads |
| CPU frequency and power states | Fix frequency governor and limit deep idle states on timing-critical cores |

### End-to-End Latency Budget

An explicit budget turns a deadline into stage-by-stage targets that can each be measured and enforced. The following is an illustrative budget for a 10 ms sensor-to-actuator deadline:

| Stage | Budget (ms) |
| --- | --- |
| Sensor sampling and driver | 1.0 |
| Serialization | 0.2 |
| Network transport (one switched hop) | 0.3 |
| Deserialization and executor wake-up | 0.5 |
| Controller computation | 2.0 |
| Command serialization and transport | 0.5 |
| Drive interpolation and actuation latch | 1.0 |
| **Subtotal** | **5.5** |
| Margin for jitter and load | 4.5 |
| **Total** | **10.0** |

Allocate margin deliberately and verify the *worst observed* value of each stage, not its average.

### Traffic Classification for a Robot Cell

The following mapping is a design guideline rather than a standard. [Inference] Exact numbers depend on the control architecture, the physical process, and the chosen middleware and network.

| Class | Examples | Typical period / deadline | Loss tolerance | Middleware direction | Network direction |
| --- | --- | --- | --- | --- | --- |
| **Isochronous control** | Servo setpoints, fieldbus cyclic data | 0.1–4 ms | Very low (often at most 1 missed cycle) | Fieldbus or TSN-scheduled streams; often outside general pub/sub | Scheduled windows (TSN) or dedicated fieldbus; highest priority |
| **Safety** | Emergency stop, safety I/O | Defined by the safety function | Defined by the safety standard | Safety protocol with black channel | Highest priority; redundant paths where required |
| **Soft real-time control** | Joint states, velocity commands, transforms | 5–50 ms | Occasional loss acceptable | Small history depth, deadline, liveliness; reliable or best effort per semantics | Elevated priority (for example PCP 4–5 or DSCP EF/AF4x) |
| **Sensor streaming** | Camera, lidar, depth | 10–100 ms | Frames may be dropped | Best effort, depth 1–5, possibly intra-process or shared memory | Mid priority; rate-limited |
| **Latched state / configuration** | Maps, robot description, operating mode | Event-driven | None | Reliable plus durable, depth 1 | Normal priority |
| **Diagnostics and logging** | Metrics, log streams | Seconds | Tolerant | Best effort or reliable with bounded history | Best effort or lower-than-best-effort class |
| **Bulk transfer** | Firmware, map upload, bag files | N/A | None | Out-of-band (HTTP, SFTP) | Scavenger class, rate-limited |

### QoS Design Methodology

```mermaid
flowchart TD
    A["Inventory data flows"] --> B["Classify semantics: latest value, every sample, latched, bulk"]
    B --> C["Specify per-flow requirements: period, size, deadline, jitter, loss, ordering, criticality"]
    C --> D["Map to middleware QoS and transport"]
    D --> E["Map to network classes: PCP, DSCP, TSN schedule"]
    E --> F["Allocate compute resources: priorities, cores, memory"]
    F --> G["Analyze: latency budget, utilization, worst-case bounds"]
    G --> H["Test under load and impairment"]
    H --> I{"Requirements met?"}
    I -->|"No"| D
    I -->|"Yes"| J["Deploy with runtime QoS monitoring and degradation policy"]
```

**Flow specification template**

| Field | Example |
| --- | --- |
| Name | `joint_states` |
| Producer / consumers | Arm driver / motion controller, safety monitor, recorder |
| Payload size | 172 bytes |
| Rate or arrival model | 1 kHz periodic |
| End-to-end deadline | 2 ms |
| Maximum jitter | 200 µs |
| Loss tolerance | $(1, 10)$ weakly-hard |
| Ordering | Required |
| Semantics | Latest value |
| Late-joiner need | No |
| Criticality | Safety-relevant monitoring |
| Failure behavior | Controller enters hold state after 3 missed periods |

### Failure Handling and Graceful Degradation

QoS defines what "healthy" looks like; the architecture must also define what happens when it is violated.

| Detection mechanism | Violation signal | Typical response |
| --- | --- | --- |
| Deadline policy / missed-period counter | Samples later than period | Hold last command, reduce speed, raise diagnostic |
| Liveliness lease expiry | Producer silent | Treat as failed; switch to redundant source or safe state |
| Incompatible QoS event | Endpoints will never exchange data | Log and fail startup checks (configuration error) |
| Message-lost event | Sequence gap | Count and compare against $(m, K)$ budget |
| Transport disconnect / keepalive failure | Connection down | Reconnect with backoff; stop motion if timeout exceeds the safe interval |
| Resource-limit hit (queue overflow) | Samples discarded | Drop oldest for state streams; raise alarm for command streams |

A common pattern chains these: **liveliness or deadline loss → watchdog → defined safe state** (for example controlled stop, speed limit, or hold position). The timeouts must be chosen so that detection time plus reaction time fits inside the process safety time.

### Measurement and Monitoring

Use percentile statistics and histograms. Mean latency hides exactly the tail events that cause control failures.

```python
import numpy as np

def latency_report(send_ns: np.ndarray, recv_ns: np.ndarray) -> dict:
    lat_ms = (recv_ns - send_ns) / 1e6
    periods_ms = np.diff(send_ns) / 1e6
    return {
        "p50_ms": float(np.percentile(lat_ms, 50)),
        "p99_ms": float(np.percentile(lat_ms, 99)),
        "p99.9_ms": float(np.percentile(lat_ms, 99.9)),
        "max_ms": float(lat_ms.max()),
        "jitter_pp_ms": float(lat_ms.max() - lat_ms.min()),
        "period_jitter_std_ms": float(periods_ms.std()),
    }
```

This computation is valid only if sender and receiver timestamps share a synchronized clock (for example PTP-disciplined hardware clocks); otherwise measure round-trip time with a single clock.

**Tools and techniques**

| Purpose | Tool or technique |
| --- | --- |
| Topic rate and bandwidth in ROS 2 | `ros2 topic hz`, `ros2 topic bw` |
| Scheduling latency | `cyclictest` under representative load |
| Throughput and loss on a link | `iperf3` |
| Impairment emulation (delay, jitter, loss) | Linux `tc netem` |
| Packet-level inspection and marking verification | Wireshark / `tcpdump` |
| Time synchronization | `ptp4l` / `phc2sys` (linuxptp) |
| Network simulation | ns-3, OMNeT++ (with INET), vendor TSN tools |
| Capture and replay | MCAP or rosbag recordings for regression tests |

Impairment emulation example:

```bash
# Add 10 ms delay with 2 ms jitter and 1% loss on eth0 (requires root; test networks only)
sudo tc qdisc add dev eth0 root netem delay 10ms 2ms loss 1%

# Remove the impairment
sudo tc qdisc del dev eth0 root
```

Test under three conditions: nominal load, peak load with all flows active, and fault conditions (link degradation, producer restart, switch failover). Verify both the QoS contract (no incompatible-QoS events) and the quantitative requirements (tail latency, miss ratio).

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Reliable delivery on a lossy wireless link for state streams | Retransmissions inflate latency; queues grow; consumer acts on stale data | Best effort with shallow history for latest-value data |
| Deep history on a "latest value" stream | Consumer processes a backlog of obsolete samples after a stall | History depth 1 (or a small depth) plus deadline monitoring |
| Best-effort publisher with reliable subscriber | No connection, no error in the data path | Match QoS; log incompatible-QoS events; check at startup |
| Volatile publisher with transient-local subscriber | Same silent mismatch for durability | Align durability on latched topics |
| Ignoring clock domains in latency measurements | Meaningless or negative latencies | Synchronize clocks or measure round trips |
| Assuming priority queuing bounds latency | Blocking by in-flight frames and bursts still occurs | Shaping, preemption, or scheduled windows; compute bounds |
| Unbounded queues anywhere in the path | Hidden delay growth under overload | Bound queues; prefer dropping stale data to delaying it |
| DSCP or PCP re-marked by an intermediate device | Priority silently lost | Verify with captures at the receiver |
| Large messages over lossy UDP | Whole-message loss from a single fragment loss | Smaller messages, reliable delivery, or compression/downsampling |
| Heavy logging or bag recording on the control network | Starves control traffic | Separate VLAN or physical network; low-priority class; rate limits |
| Discovery traffic storms in large DDS deployments | Startup latency and bandwidth spikes | Discovery servers, partitions, static peers, or domain segmentation |
| Treating QoS as a safety mechanism | Hazardous dependency on non-safety-rated channel | Use safety-rated protocols and independent monitoring |

### Security and Safety Interactions

- **Encryption and authentication add cost.** Message signing and encryption (for example DDS-Security, SROS 2, TLS, MACsec) increase per-message CPU time and, for some modes, message size. Include this in the latency budget and measure on target hardware.
- **Availability is a QoS goal under attack.** Per-stream policing (such as 802.1Qci), rate limiting, and authenticated discovery protect critical flows from flooding by a misbehaving or compromised node.
- **Functional safety is separate from QoS.** For safety-rated functions, communication typically relies on safety protocols (for example Safety over EtherCAT, PROFIsafe, CIP Safety) that implement a **black channel**: the underlying network is treated as untrusted, and the safety layer detects corruption, delay, loss, repetition, and misordering with its own counters, timeouts, and CRCs. Ordinary QoS settings reduce the frequency of faults but do not constitute evidence for a safety integrity level. [Inference] Using general-purpose middleware inside a safety lifecycle requires qualification evidence for that component and an assessment appropriate to the project.

### Selecting QoS Quickly: Practical Defaults

| Situation | Starting point |
| --- | --- |
| High-rate sensor stream, consumer wants the newest frame | Best effort, volatile, keep last 1–5 |
| State at 50–1000 Hz feeding a controller | Best effort or reliable with depth 1; deadline slightly above period; liveliness lease of a few periods |
| Discrete commands or events | Reliable, keep last with adequate depth (or keep all with resource limits), idempotent handling |
| Configuration or map needed by late joiners | Reliable, transient local, depth 1 |
| Telemetry to the cloud over unreliable links | MQTT QoS 1 with message expiry, or best-effort UDP with buffering at the edge |
| Cyclic servo control between controller and drives | Fieldbus or TSN scheduled traffic, not best-effort IP |
| Bulk data | Separate channel, rate-limited, lowest class |

Treat these as starting points to be validated against measurements, not as final configurations.

### Conclusion

Quality of Service turns vague expectations ("it should be fast and reliable") into explicit, testable contracts spanning application semantics, middleware policies, transport behavior, network classification and scheduling, and host resource management. The central ideas are to **classify data by semantics** (latest value, every sample, latched, bulk), **express requirements quantitatively** (periods, deadlines, tail latency, jitter, weakly-hard loss budgets), **match offered and requested QoS** so endpoints connect predictably, **enforce isolation and bounds** (priority, shaping, TSN schedules, bounded queues), and **define degradation behavior** for when the contract is violated. Verification through worst-case analysis and tail-focused measurement under load and fault conditions is what separates a configured system from a dependable one.

### Related Topics

**Related Topics**

- Data Distribution Service (DDS) architecture and RTPS reliability protocol
- ROS 2 QoS profiles, QoS overrides, and QoS events
- Time-Sensitive Networking (IEEE 802.1AS, Qbv, Qci, CB, Qcc) configuration
- Real-time Linux (PREEMPT_RT), `SCHED_DEADLINE`, and executor design
- Network calculus and worst-case delay analysis
- Weakly-hard real-time control and control–scheduling co-design
- Fieldbus determinism: EtherCAT distributed clocks, PROFINET IRT
- OPC UA PubSub over TSN
- MQTT 5 features for edge-to-cloud telemetry
- Clock synchronization: PTP, gPTP, and hardware timestamping
- Zero-copy and shared-memory transports
- Communication security overhead: DDS-Security, SROS 2, TLS, MACsec
- Safety communication protocols and the black-channel principle
- Runtime QoS monitoring, observability, and fault injection
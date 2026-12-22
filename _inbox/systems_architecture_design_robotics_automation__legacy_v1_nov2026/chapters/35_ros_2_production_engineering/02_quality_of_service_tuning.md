## Quality of Service Tuning


### Overview

**Quality of Service (QoS)** is the set of per-endpoint policies that govern how ROS 2 delivers data between publishers and subscriptions (and between service servers and clients). Each policy controls one aspect of delivery, such as reliability or history. A group of policies forms a **QoS profile**.

ROS 2 can be tuned to be as reliable as TCP or as best-effort as UDP, with many states in between. QoS profiles can be specified for publishers, subscriptions, service servers and clients. Predefined profiles exist for common use cases, and individual policies can be adjusted when a profile does not fit. [ros](https://docs.ros.org/en/lyrical/Concepts/Intermediate/About-Quality-of-Service-Settings.html)[ros](https://docs.ros.org/en/lyrical/Concepts/Intermediate/About-Quality-of-Service-Settings.html)

Tuning QoS means matching delivery semantics to the nature of each data stream (a 1 kHz control command, a camera image, a static map, a diagnostics heartbeat), while keeping publisher and subscriber profiles compatible, memory bounded, and failures observable.

**Key Points**

- QoS profiles are configured independently for publishers and subscriptions, and requested and offered profiles can be incompatible. This is a failure mode that must be designed for. [ros](https://docs.ros.org/en/lyrical/Concepts/Intermediate/About-Quality-of-Service-Settings.html)
- Incompatibility produces silence rather than an obvious error: endpoints do not connect and no data flows.
- The same QoS can behave differently under different middleware implementations. The middleware (the layer that performs discovery, serialization, and transport, selected through the RMW interface) interprets policies, and "system default" values come from the vendor.
- Tuning is empirical. Choose a starting profile by data class, then validate with measurements under realistic load, loss, and restarts.

### QoS Policies Reference

| Policy | Values | Controls |
| --- | --- | --- |
| **History** | `KEEP_LAST`, `KEEP_ALL` | Whether to retain only the most recent samples or all of them (bounded by middleware resource limits) |
| **Depth** | Integer, used with `KEEP_LAST` | Number of samples retained per endpoint queue |
| **Reliability** | `RELIABLE`, `BEST_EFFORT` | Whether lost samples are retransmitted |
| **Durability** | `VOLATILE`, `TRANSIENT_LOCAL` | Whether a publisher stores samples for late-joining subscriptions |
| **Deadline** | Duration | Maximum expected interval between consecutive samples |
| **Lifespan** | Duration | How long a sample remains valid before it is discarded |
| **Liveliness** | `AUTOMATIC`, `MANUAL_BY_TOPIC` | How an endpoint proves it is alive |
| **Lease duration** | Duration | How long an endpoint may go without asserting liveliness before being considered dead |
| **Avoid ROS namespace conventions** | Boolean | Disables ROS topic-name prefixing (rarely needed) |

History, depth, and lifespan do not affect whether endpoints match. Reliability, durability, deadline, liveliness, and lease duration do.

#### Common predefined profiles

Typical values are listed below for orientation. Exact depths and defaults vary by distribution and API, so verify them in your target version.

| Profile | History / depth | Reliability | Durability | Typical use |
| --- | --- | --- | --- | --- |
| Default | `KEEP_LAST`, 10 | `RELIABLE` | `VOLATILE` | General topics |
| Sensor data | `KEEP_LAST`, small (about 5) | `BEST_EFFORT` | `VOLATILE` | High-rate sensor streams |
| Services default | `KEEP_LAST`, 10 | `RELIABLE` | `VOLATILE` | Service requests and replies |
| Parameters | `KEEP_LAST`, large (about 1000) | `RELIABLE` | `VOLATILE` | Parameter services |
| System default | Vendor-defined | Vendor-defined | Vendor-defined | Defer to middleware (behavior differs per vendor) |

In `rclcpp`, equivalent helper classes include `rclcpp::SensorDataQoS`, `rclcpp::ServicesQoS`, `rclcpp::ParametersQoS`, and `rclcpp::SystemDefaultsQoS`. In `rclpy`, they include `qos_profile_sensor_data`, `qos_profile_services_default`, `qos_profile_parameters`, and `qos_profile_system_default`.

### Compatibility: The Request-Offer Model

A publisher **offers** a QoS level. A subscription **requests** one. Endpoints connect only if the offer is at least as strong as the request for every policy that participates in matching.

Write the strength ordering for a policy $x$ as $\succeq_x$. Two endpoints match if and only if:

$$\forall x \in \{\text{reliability, durability, deadline, liveliness, lease}\}:\quad O_x \succeq_x R_x$$

where $O_x$ is the offered setting and $R_x$ is the requested setting.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img">
<title>Reliability and Durability Compatibility Matrices (svg_diagram)</title>
<rect x="0" y="0" width="720" height="300" fill="#ffffff" stroke="#333333" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#000000">Reliability and Durability Compatibility Matrices (svg_diagram)</text>
<text x="240" y="62" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#000000">Reliability</text>
<text x="590" y="62" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#000000">Durability</text>
<g font-family="sans-serif" font-size="10" fill="#000000" text-anchor="middle">
<text x="185" y="92">Sub RELIABLE</text>
<text x="295" y="92">Sub BEST_EFFORT</text>
<text x="535" y="92">Sub TRANSIENT_LOCAL</text>
<text x="645" y="92">Sub VOLATILE</text>
</g>
<g font-family="sans-serif" font-size="10" fill="#000000" text-anchor="end">
<text x="124" y="134">Pub RELIABLE</text>
<text x="124" y="194">Pub BEST_EFFORT</text>
<text x="474" y="134">Pub TRANSIENT_LOCAL</text>
<text x="474" y="194">Pub VOLATILE</text>
</g>
<rect x="130" y="100" width="110" height="60" fill="#bbf7d0" stroke="#166534" />
<text x="185" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Connects</text>
<rect x="240" y="100" width="110" height="60" fill="#bbf7d0" stroke="#166534" />
<text x="295" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Connects</text>
<rect x="130" y="160" width="110" height="60" fill="#fecaca" stroke="#7f1d1d" />
<text x="185" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">No match</text>
<rect x="240" y="160" width="110" height="60" fill="#bbf7d0" stroke="#166534" />
<text x="295" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Connects</text>
<rect x="480" y="100" width="110" height="60" fill="#bbf7d0" stroke="#166534" />
<text x="535" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Connects</text>
<rect x="590" y="100" width="110" height="60" fill="#bbf7d0" stroke="#166534" />
<text x="645" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Connects</text>
<rect x="480" y="160" width="110" height="60" fill="#fecaca" stroke="#7f1d1d" />
<text x="535" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">No match</text>
<rect x="590" y="160" width="110" height="60" fill="#bbf7d0" stroke="#166534" />
<text x="645" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Connects</text>
<text x="360" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Rule: the offer must be at least as strong as the request.</text>
<text x="360" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">When endpoints connect, behavior follows the weaker side (for example RELIABLE pub to BEST_EFFORT sub is best-effort).</text>
</svg>

| Policy | Publisher offers | Subscriber requests | Result |
| --- | --- | --- | --- |
| Reliability | `RELIABLE` | `RELIABLE` or `BEST_EFFORT` | Connects |
| Reliability | `BEST_EFFORT` | `BEST_EFFORT` | Connects |
| Reliability | `BEST_EFFORT` | `RELIABLE` | **Incompatible** |
| Durability | `TRANSIENT_LOCAL` | `TRANSIENT_LOCAL` or `VOLATILE` | Connects |
| Durability | `VOLATILE` | `VOLATILE` | Connects |
| Durability | `VOLATILE` | `TRANSIENT_LOCAL` | **Incompatible** |
| Deadline | Offered period $\le$ requested period |  | Connects |
| Liveliness | `MANUAL_BY_TOPIC` offered | `AUTOMATIC` or `MANUAL_BY_TOPIC` requested | Connects |
| Liveliness | `AUTOMATIC` offered | `MANUAL_BY_TOPIC` requested | **Incompatible** |
| Lease duration | Offered lease $\le$ requested lease |  | Connects |

For recording and playback with rosbag2, only the reliability and durability policies affect whether publishers and subscribers are compatible. That is a simplification that holds when deadline, liveliness, and lease are left at their defaults. [ros](https://docs.ros.org/en/lyrical/How-To-Guides/Overriding-QoS-Policies-For-Recording-And-Playback.html)

**Design consequence.** A publisher's offer constrains every possible subscriber. A `BEST_EFFORT` publisher cannot serve subscribers that request `RELIABLE`. A `RELIABLE` publisher serves both kinds but pays for retransmission. Sensor drivers conventionally publish `BEST_EFFORT` and rely on consumers using the sensor-data profile. Tools that must receive everything, such as recorders, adapt their requested QoS.

### Tuning Methodology

```mermaid
flowchart TD
    A["Classify the data stream"] --> B{"Is a stale or late sample useless?"}
    B -->|Yes| C["BEST_EFFORT, KEEP_LAST depth 1-2, set deadline and lifespan"]
    B -->|No| D{"Must every sample arrive?"}
    D -->|Yes| E["RELIABLE, KEEP_LAST with sized depth or KEEP_ALL with limits"]
    D -->|No| F["RELIABLE or BEST_EFFORT, moderate depth"]
    E --> G{"Do late joiners need the last value?"}
    F --> G
    C --> G
    G -->|Yes| H["TRANSIENT_LOCAL on the publisher, depth sized to retained history"]
    G -->|No| I["VOLATILE"]
    H --> J["Verify compatibility with every subscriber"]
    I --> J
    J --> K["Add QoS event handlers and monitoring"]
    K --> L["Load test under loss, jitter and restarts, then pin the profile"]
```

**Step 1: Classify each stream.** For every topic, answer these questions:

1. What is the publish rate $f$ and the sample size $S$?
2. Is only the latest value meaningful (state, commands), or must history be preserved (events, logs)?
3. What is the maximum acceptable age of a sample?
4. Do late-joining or restarted subscribers need the last value?
5. Is the link reliable (same host, wired) or lossy (Wi-Fi, WAN)?

**Step 2: Pick a starting profile** (heuristics, to be validated by measurement):

| Data class | Reliability | Durability | History / depth | Deadline / lifespan | Notes |
| --- | --- | --- | --- | --- | --- |
| High-rate sensor stream (lidar, IMU) | `BEST_EFFORT` | `VOLATILE` | `KEEP_LAST`, 1 to 5 | Deadline slightly above period | Consumers need the sensor-data profile |
| Large images and point clouds | `BEST_EFFORT` (often) | `VOLATILE` | `KEEP_LAST`, 1 to 2 | Optional lifespan | Large reliable samples can stall on lossy links |
| Control command | `BEST_EFFORT` or `RELIABLE` | `VOLATILE` | `KEEP_LAST`, 1 | Deadline and lifespan near control period | Stale commands can be harmful |
| State estimate, odometry | `RELIABLE` or `BEST_EFFORT` | `VOLATILE` | `KEEP_LAST`, small | Deadline at 1.5 to 3 periods | Choose by consumer tolerance |
| Latched config (map, robot description) | `RELIABLE` | `TRANSIENT_LOCAL` | `KEEP_LAST`, 1 | None | Publisher must offer transient-local |
| Discrete events and triggers | `RELIABLE` | `VOLATILE` or `TRANSIENT_LOCAL` | `KEEP_LAST`, 10 to 100 | None | Size depth for bursts |
| Logs and diagnostics | `RELIABLE` | `VOLATILE` | `KEEP_LAST`, 10 to 100 | None | Avoid unbounded `KEEP_ALL` |
| Transform streams | Reliable with larger depth for dynamic; transient-local for static | Per type | Larger depth for dynamic | None | Many nodes consume these; keep defaults unless measured |

**Step 3: Size depth, deadline, and lifespan** with the formulas below.

**Step 4: Validate and monitor** (QoS events, topic statistics, load tests).

### Sizing Formulas

**Queue depth.** To absorb a consumer stall of up to $T_{stall}$ seconds without dropping samples from a stream published at rate $f$:

$$D \ge \lceil f \cdot T_{stall} \rceil$$

For a 100 Hz stream and a tolerated 250 ms stall, $D \ge 25$. This ignores burstiness and processing jitter, so add margin and verify.

**Staleness cost of depth.** If a consumer is slower than the producer, the queue fills, and each new sample waits behind up to $D$ others. With per-sample service time $T_s$, the worst-case queueing delay is approximately:

$$T_{queue} \approx D \cdot T_s$$

A larger depth therefore trades lower loss for higher latency. For control loops that care only about the freshest value, use depth 1.

**Memory footprint (approximation).** For history depth $D$, sample size $S$, and $n_{sub}$ matched subscriptions, the retained data scales roughly as:

$$M \approx D \cdot S \cdot (1 + n_{sub})$$

Real usage depends on middleware caches, resource limits, and whether samples are shared in memory. For large messages such as images, high depth multiplies quickly. At $S = 6$ MB and $D = 10$, a publisher history alone is about 60 MB, per endpoint.

**Deadline.** As a starting point, set the deadline to a multiple of the nominal period:

$$T_{deadline} = \frac{m}{f}, \quad m \approx 1.5\text{ to }3$$

Too tight a deadline produces false alarms from ordinary jitter. Too loose a deadline hides stalls.

**Lifespan.** Set the lifespan to the maximum age at which a sample is still useful, for example a few control periods for commands. Samples older than the lifespan are discarded rather than delivered.

**Reliable delivery cost.** With independent packet loss probability $p$ and ignoring protocol overhead, the expected number of transmissions per sample is:

$$E[N] = \frac{1}{1-p}$$

At $p = 0.2$, this is 1.25 transmissions per sample on average, with a tail of retransmission round trips that appears as latency spikes. This tail is why reliable delivery is risky for time-critical control over lossy links.

### Applying QoS in Code

**Example** (C++ with `rclcpp`): a control command stream and a latched configuration topic.

```cpp
#include <chrono>
#include <memory>

#include "rclcpp/rclcpp.hpp"
#include "std_msgs/msg/string.hpp"

using namespace std::chrono_literals;

class QosDemo : public rclcpp::Node
{
public:
  QosDemo() : Node("qos_demo")
  {
    // Control command: freshest value only, tolerate loss, bound staleness
    auto cmd_qos = rclcpp::QoS(rclcpp::KeepLast(1))
      .best_effort()
      .durability_volatile()
      .deadline(rclcpp::Duration(50ms))
      .lifespan(rclcpp::Duration(200ms));

    rclcpp::PublisherOptions pub_opts;
    pub_opts.event_callbacks.deadline_callback =
      [this](rclcpp::QOSDeadlineOfferedInfo & info) {
        RCLCPP_WARN(get_logger(), "Offered deadline missed (total %d)", info.total_count);
      };
    pub_opts.event_callbacks.incompatible_qos_callback =
      [this](rclcpp::QOSOfferedIncompatibleQoSInfo & info) {
        RCLCPP_WARN(get_logger(), "Incompatible QoS with a subscriber (total %d)",
          info.total_count);
      };
    cmd_pub_ = create_publisher<std_msgs::msg::String>("cmd", cmd_qos, pub_opts);

    // Latched configuration: late joiners get the last value
    auto latched_qos = rclcpp::QoS(rclcpp::KeepLast(1)).reliable().transient_local();
    config_pub_ = create_publisher<std_msgs::msg::String>("robot_config", latched_qos);

    // Subscription: events and external QoS overrides
    rclcpp::SubscriptionOptions sub_opts;
    sub_opts.event_callbacks.deadline_callback =
      [this](rclcpp::QOSDeadlineRequestedInfo & info) {
        RCLCPP_WARN(get_logger(), "Requested deadline missed (total %d)", info.total_count);
      };
    sub_opts.event_callbacks.message_lost_callback =
      [this](rclcpp::QOSMessageLostInfo & info) {
        RCLCPP_WARN(get_logger(), "Messages lost (total %d)", info.total_count);
      };
    // Allow depth, history and reliability to be changed from a parameter file
    sub_opts.qos_overriding_options =
      rclcpp::QosOverridingOptions::with_default_policies();

    cmd_sub_ = create_subscription<std_msgs::msg::String>(
      "cmd_in", rclcpp::QoS(rclcpp::KeepLast(5)).best_effort(),
      [this](std_msgs::msg::String::ConstSharedPtr) {}, sub_opts);
  }

private:
  rclcpp::Publisher<std_msgs::msg::String>::SharedPtr cmd_pub_;
  rclcpp::Publisher<std_msgs::msg::String>::SharedPtr config_pub_;
  rclcpp::Subscription<std_msgs::msg::String>::SharedPtr cmd_sub_;
};
```

The message-lost event depends on RMW support, so behavior varies by middleware and distribution.

**Example** (Python with `rclpy`):

```python
import rclpy
from rclpy.node import Node
from rclpy.duration import Duration
from rclpy.qos import (QoSProfile, ReliabilityPolicy, DurabilityPolicy,
                       HistoryPolicy, LivelinessPolicy)
from rclpy.event_handler import PublisherEventCallbacks, SubscriptionEventCallbacks
from rclpy.qos_overriding_options import QoSOverridingOptions
from std_msgs.msg import String


class QosDemo(Node):
    def __init__(self):
        super().__init__('qos_demo')

        cmd_qos = QoSProfile(
            history=HistoryPolicy.KEEP_LAST,
            depth=1,
            reliability=ReliabilityPolicy.BEST_EFFORT,
            durability=DurabilityPolicy.VOLATILE,
            deadline=Duration(seconds=0, nanoseconds=50_000_000),
            lifespan=Duration(seconds=0, nanoseconds=200_000_000),
            liveliness=LivelinessPolicy.AUTOMATIC)

        pub_cbs = PublisherEventCallbacks(
            deadline=lambda info: self.get_logger().warn(
                f'Offered deadline missed ({info.total_count})'),
            incompatible_qos=lambda info: self.get_logger().warn(
                f'Incompatible QoS ({info.total_count})'))
        self.cmd_pub = self.create_publisher(
            String, 'cmd', cmd_qos, event_callbacks=pub_cbs)

        latched = QoSProfile(
            history=HistoryPolicy.KEEP_LAST, depth=1,
            reliability=ReliabilityPolicy.RELIABLE,
            durability=DurabilityPolicy.TRANSIENT_LOCAL)
        self.config_pub = self.create_publisher(String, 'robot_config', latched)

        sub_cbs = SubscriptionEventCallbacks(
            deadline=lambda info: self.get_logger().warn(
                f'Requested deadline missed ({info.total_count})'))
        self.cmd_sub = self.create_subscription(
            String, 'cmd_in', self.on_cmd,
            QoSProfile(depth=5, reliability=ReliabilityPolicy.BEST_EFFORT),
            event_callbacks=sub_cbs,
            qos_overriding_options=QoSOverridingOptions.with_default_policies())

    def on_cmd(self, msg):
        pass
```

In older distributions the event-handler module was named `rclpy.qos_event`. Check the module path for your target distribution.

### External QoS Overrides

Hard-coding QoS makes deployment tuning require a rebuild. QoS overriding options let operators change selected policies per topic through parameters, with no code change. The node must opt in (as in the examples above). Overrides are read when the endpoint is created, so they do not apply to already-running endpoints.

**Example** (parameter file):

```yaml
qos_demo:
  ros__parameters:
    qos_overrides:
      /cmd_in:
        subscription:
          reliability: reliable
          depth: 10
```

```bash
ros2 run my_pkg qos_demo --ros-args --params-file qos_overrides.yaml
```

The exact parameter naming and the set of overridable policies depend on the client library and distribution.

### Command-Line Tooling

**Inspect the QoS of live endpoints:**

```bash
ros2 topic info /scan --verbose
```

The verbose output lists every publisher and subscription on the topic with its reliability, durability, history, depth, deadline, lifespan, and liveliness settings. This is the first tool to use when a topic appears connected but delivers nothing.

**Match QoS from the command line.** The ROS tutorials show that the CLI tools accept QoS flags: `ros2 topic pub` accepts `--qos-durability transient_local`, and `ros2 topic echo` accepts `--qos-reliability best_effort`. ROS 2 publishers request volatile durability by default. [ros](https://docs.ros.org/en/lyrical/How-To-Guides/Overriding-QoS-Policies-For-Recording-And-Playback.html)[ros](https://docs.ros.org/en/lyrical/How-To-Guides/Overriding-QoS-Policies-For-Recording-And-Playback.html)

```bash
# Publish a latched-style topic
ros2 topic pub -r 0.1 --qos-durability transient_local /talker std_msgs/String "data: Hello"

# Echo a best-effort topic with a matching request
ros2 topic echo --qos-reliability best_effort /talker std_msgs/String
```

**Record and replay with explicit QoS.** rosbag2 adapts its requested and offered QoS when recording and playing data to avoid dropped messages, and during playback it tries to preserve the policy originally offered by the topic. When explicit settings are needed, override files are passed with `--qos-profile-overrides-path`, in a YAML dictionary keyed by topic name with per-policy key/value pairs. [ros](https://docs.ros.org/en/lyrical/How-To-Guides/Overriding-QoS-Policies-For-Recording-And-Playback.html)[ros](https://docs.ros.org/en/lyrical/How-To-Guides/Overriding-QoS-Policies-For-Recording-And-Playback.html)

```yaml
# overrides.yaml
/scan:
  reliability: best_effort
  durability: volatile
  depth: 5
```

```bash
ros2 bag record -a -o my_bag --qos-profile-overrides-path overrides.yaml
ros2 bag play --qos-profile-overrides-path overrides.yaml my_bag
```

Verify the accepted keys against the schema in the documentation for your distribution.

### QoS Events and Observability

Endpoints can report QoS-related events through callbacks, and the middleware typically logs warnings for the most common ones.

| Event | Side | Meaning |
| --- | --- | --- |
| Incompatible QoS (offered or requested) | Publisher or subscription | Endpoints were discovered but cannot match; the last incompatible policy is reported |
| Deadline missed | Publisher (offered) or subscription (requested) | Expected sample interval exceeded |
| Liveliness lost or changed | Publisher or subscription | Remote endpoint stopped or resumed asserting liveliness |
| Message lost | Subscription | Samples were dropped before delivery (RMW-dependent) |

**Example** (a lightweight loss probe, Python):

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from std_msgs.msg import Int64


class LossProbe(Node):
    """Counts gaps in a monotonically increasing sequence number."""
    def __init__(self):
        super().__init__('loss_probe')
        self.last = None
        self.received = 0
        self.lost = 0
        self.create_subscription(Int64, 'seq', self.on_seq, qos_profile_sensor_data)
        self.create_timer(5.0, self.report)

    def on_seq(self, msg):
        if self.last is not None and msg.data > self.last + 1:
            self.lost += msg.data - self.last - 1
        self.last = msg.data
        self.received += 1

    def report(self):
        total = self.received + self.lost
        rate = (self.lost / total) if total else 0.0
        self.get_logger().info(f'received={self.received} lost={self.lost} loss={rate:.2%}')
```

Combine event handlers, topic statistics, `ros2 topic hz`, `ros2 topic delay`, and `ros2 topic bw` with distributed tracing (for example `ros2_tracing`) to separate network loss from application backlog.

### Interaction With the Middleware

ROS 2 maps its QoS policies onto the middleware's own. This has several tuning implications:

- **System defaults differ by vendor.** The system-default profile defers to the middleware's settings. For reproducible behavior, set policies explicitly.
- **Depth and resource limits.** `KEEP_ALL` is bounded by middleware resource limits, and their defaults differ. Prefer `KEEP_LAST` with a sized depth unless you have configured limits.
- **Vendor XML configuration** can override or extend ROS-provided QoS (for example, Fast DDS exposes a setting that lets XML profiles override ROS QoS). Using it makes behavior depend on deployment files, so version them with the application.
- **Transport interaction.** Large reliable samples over UDP are fragmented, and loss of any fragment affects the whole sample. For lossy links, combine `BEST_EFFORT` with smaller messages, compression, or a router-based or TCP-capable middleware.
- **Shared memory and intra-process paths** impose constraints on supported policies (for example around durability) that vary by distribution and middleware.

### Services, Actions, and Parameters

- Service servers and clients take QoS profiles too. Defaults are reliable and volatile. Changing a service to best-effort risks losing requests or replies, which usually breaks the call/response contract.
- An action combines services (goal, cancel, result) with topics (feedback, status). The status stream typically uses a transient-local style profile so late joiners can see current goals. Defaults can be overridden per action when creating clients and servers, but override only with a clear reason.
- Parameter services and the parameter-events topic use dedicated profiles with large depths to avoid dropping updates during bursts.

### Choosing Between Reliable and Best-Effort

| Factor | Favors `RELIABLE` | Favors `BEST_EFFORT` |
| --- | --- | --- |
| Sample value over time | Every sample matters (events, commands that must arrive) | Only the freshest sample matters (sensor frames, streaming state) |
| Link quality | Wired, same host | Wi-Fi, congested or long links |
| Latency sensitivity | Tolerates retransmission delay | Retransmission delay is worse than loss |
| Sample size | Small | Large (fragmentation magnifies loss) |
| Subscriber set | Includes subscribers that request `RELIABLE` | All subscribers accept best-effort |
| Resource use | Writers retain samples until acknowledged | Lower memory and network overhead |

A reliable publisher feeding a slow subscriber can apply backpressure on its history and cause latency growth. Monitor queue depth and end-to-end age rather than assuming reliability means freshness.

### Debugging QoS Problems

```mermaid
flowchart TD
    A["No data on a topic"] --> B["ros2 topic info -v: publishers and subscriptions listed?"]
    B -->|No| C["Check domain ID, discovery range, RMW and namespaces"]
    B -->|Yes| D["Compare reliability and durability: offer at least request?"]
    D -->|No| E["Fix: change subscription request or publisher offer"]
    D -->|Yes| F["Compare deadline, liveliness and lease"]
    F -->|Incompatible| E
    F -->|Compatible| G["Data flows but late or missing?"]
    G --> H["Check depth, lifespan, history and consumer processing time"]
    H --> I["Check loss: sequence probe, topic hz, network counters"]
    I --> J["Adjust QoS, message size, executor and transport; retest"]
```

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Both endpoints visible, no data | Reliability or durability mismatch | Compare profiles with `ros2 topic info -v`; read QoS-incompatibility warnings |
| Late-joining subscriber misses the last value | Publisher offers `VOLATILE` | Offer `TRANSIENT_LOCAL` with depth at least 1 |
| Subscription connects but delivery is bursty | Deep queue with slow consumer, or reliable retransmission | Reduce depth, check callback duration, consider best-effort |
| Frequent dropped sensor frames | Reliable large messages on lossy link, or small depth | Use sensor-data QoS, shrink messages, enlarge buffers |
| Recorded bag is empty for a topic | Recorder request incompatible with the offer | Override QoS for recording (see the overrides section) |
| Deadline events constantly fire | Deadline too tight, or real stalls | Relax to a multiple of the period, then investigate stalls |
| Behavior changes between RMWs | Vendor defaults and system-default policies | Set all relevant policies explicitly |

### Production Checklist

1. Every topic's QoS is chosen deliberately, documented, and kept in one shared place (a QoS constants header or module).
2. Publisher offers and all consumers' requests are checked for compatibility, including tools such as recorders and visualizers.
3. Deadline, lifespan, and liveliness are set for safety-relevant streams, and event handlers feed logs or diagnostics.
4. Depth is sized from rate and tolerated stall, and memory is estimated for large messages.
5. Overridable policies are exposed through QoS overriding options so operators can tune without rebuilding.
6. Load tests cover packet loss, latency injection, subscriber restarts, late joiners, and mixed host topologies.
7. The middleware implementation and its configuration are pinned and tested together with the QoS profiles.

### Common Pitfalls

1. **Using the default profile everywhere.** Default reliable delivery with moderate depth is wrong for high-rate sensors and for latched data.
2. **Large depth as a fix for loss.** It increases latency and memory without fixing the cause, which may be a slow consumer or lossy link.
3. **Forgetting that incompatibility is silent.** Always check endpoint QoS when no data arrives.
4. **Transient-local without sizing history.** Late joiners receive only as many samples as the retained depth.
5. **Assuming QoS overrides apply at runtime.** They take effect when endpoints are created.
6. **Tight deadlines.** Normal jitter triggers constant events, which trains operators to ignore them.
7. **Mixed middleware or inconsistent vendor settings.** The same policy values can behave differently.
8. **Best-effort for services.** Dropping a request or reply breaks call semantics.

### Verification Notes

- The description of QoS profiles as combinations of policies, their applicability to publishers, subscriptions, services, and clients, independent configuration, the incompatibility caveat, and the rosbag2 and CLI override behavior come from the ROS 2 documentation as of October 2026.
- Predefined-profile depths, the exact override parameter naming, event-callback availability (especially message-lost), module paths, and middleware interpretation of "system default" are version-dependent. Behavior may vary by distribution, client library, and RMW implementation, so verify against your target versions.
- Sizing formulas and heuristic starting profiles are engineering guidance, not guarantees. Validate them by measurement on target hardware and networks.

**Conclusion**

QoS tuning is the discipline of matching delivery semantics to each data stream while keeping endpoints compatible and failures visible. The core moves are: classify streams, pick starting profiles by data class, size depth, deadline, and lifespan from rate and tolerated stall, expose overrides for operators, and monitor QoS events and end-to-end loss. Because incompatibility is silent and defaults interact with the chosen middleware, production systems benefit from explicit profiles, tested combinations, and pinned configuration.

**Related Topics**

- Middleware (RMW) selection and vendor-specific QoS and transport configuration
- Discovery tuning for large fleets and Wi-Fi networks
- Zero-copy and loaned messages for large data
- Executors, callback groups, and consumer-side latency
- Topic statistics, `ros2_tracing`, and latency measurement
- rosbag2 recording, storage, and QoS override strategies
- Real-time design for control loops (priorities, memory, scheduling)
- SROS 2 and the overhead of encrypted transport on QoS budgets
- Message design and compression for bandwidth-constrained links
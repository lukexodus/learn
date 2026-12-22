## Quality of Service Policies


### Overview

**Quality of Service (QoS)** policies in ROS 2 are a set of configurable settings that control how data is delivered between publishers and subscribers (and between service clients and servers). They are inherited from the DDS specification, and ROS 2 exposes them uniformly across RMW (ROS Middleware Interface) implementations, although support for individual policies varies by implementation.

QoS is what allows ROS 2 to serve very different traffic types with one API: lossy high-rate sensor streams, guaranteed command delivery, and static data that late-joining nodes must still receive.

| Concept | Description |
| --- | --- |
| QoS profile | A bundle of policy values supplied when creating a publisher, subscription, service, client, or action endpoint |
| Policy | A single delivery setting (for example, reliability or durability) |
| Request-versus-offered model | Publishers *offer* a QoS, subscribers *request* one; the middleware matches them |
| Compatibility | A publisher and subscriber connect only if the offered QoS satisfies the requested QoS |
| QoS event | Notification of incompatible QoS, missed deadlines, lost liveliness, or message loss |

### QoS Policy Reference

| Policy | Values | Purpose |
| --- | --- | --- |
| **History** | `KEEP_LAST`, `KEEP_ALL` | How samples are stored in the endpoint's queue |
| **Depth** | Integer | Queue size when history is `KEEP_LAST` |
| **Reliability** | `RELIABLE`, `BEST_EFFORT` | Whether lost samples are retransmitted |
| **Durability** | `VOLATILE`, `TRANSIENT_LOCAL` | Whether a publisher retains samples for late-joining subscribers |
| **Deadline** | Duration | Maximum expected interval between consecutive samples |
| **Lifespan** | Duration | Age after which a sample is considered expired and discarded |
| **Liveliness** | `AUTOMATIC`, `MANUAL_BY_TOPIC` | How the system decides an entity is still alive |
| **Lease duration** | Duration | Time within which liveliness must be asserted |
| **Avoid ROS namespace conventions** | Boolean | Bypasses ROS-specific topic-name prefixing conventions in the underlying middleware |

`SYSTEM_DEFAULT` is also available for several policies, meaning "defer to the RMW implementation's default". Because the actual defaults differ by RMW, avoid relying on it when behavior must be reproducible.

### Policy Details

#### History and Depth

- `KEEP_LAST` with depth $N$ stores at most $N$ samples. When the queue is full, the oldest sample is dropped.
- `KEEP_ALL` stores every sample, subject to the middleware's resource limits. Combined with `RELIABLE`, a slow subscriber can cause the publisher to block or memory to grow. [Unverified] Exact blocking versus dropping behavior under resource exhaustion varies by RMW implementation.

```mermaid
flowchart LR
    P["Publisher"] -->|"sample 1..N"| Q["Subscriber queue<br/>KEEP_LAST depth=3"]
    Q --> D["Dropped: oldest sample<br/>when queue is full"]
    Q --> C["Callback consumes<br/>oldest remaining sample"]
```

Queue depth trade-offs:

| Depth | Effect |
| --- | --- |
| 1 | Always the latest value; minimal latency; drops under bursts |
| 5 to 10 | Tolerates short callback delays |
| Large | Absorbs bursts but can hide overload and add latency |

A common rule of thumb is that the queue should cover the longest expected callback stall multiplied by the message rate. Treat this as a heuristic, not a guarantee.

#### Reliability

| Value | Behavior |
| --- | --- |
| `RELIABLE` | The middleware retransmits lost samples until they are acknowledged or resources are exhausted; can add latency and memory pressure |
| `BEST_EFFORT` | Samples are sent once; lost samples are not retransmitted; lower latency and overhead |

Use `BEST_EFFORT` for high-rate data where only the newest sample matters (lidar, camera, IMU). Use `RELIABLE` for commands, events, and state that must not be silently lost.

#### Durability

| Value | Behavior |
| --- | --- |
| `VOLATILE` | No samples are kept for late joiners; subscribers only see data published after they connect |
| `TRANSIENT_LOCAL` | The publisher retains its last samples (up to its history depth) and delivers them to late-joining subscribers |

`TRANSIENT_LOCAL` is the ROS 2 equivalent of the ROS 1 "latched" topic, and is the standard choice for static data such as maps, robot descriptions, and `/tf_static`. The retained data lives in the **publisher**; if the publisher process exits, the retained samples are gone.

#### Deadline

A deadline declares the maximum period between samples.

- A publisher's deadline is missed if it fails to publish within the period.
- A subscriber's deadline is missed if it does not receive a sample within the period.

A missed deadline does not stop communication; it raises a QoS event that the application may handle.

#### Lifespan

The lifespan is the maximum age of a sample. Samples older than the lifespan are dropped and are not delivered to subscribers. This is useful for commands whose value expires quickly (for example, velocity commands older than 200 ms should not be executed late).

#### Liveliness and Lease Duration

| Liveliness | Meaning |
| --- | --- |
| `AUTOMATIC` | The middleware considers the entity alive as long as its node is running |
| `MANUAL_BY_TOPIC` | The application must explicitly assert liveliness (by publishing or by calling an assert function) within each lease period |

The lease duration is the window within which liveliness must be asserted. If it lapses, a liveliness-lost event is raised on subscribers. This provides a watchdog for publishers that are running but stuck.

### QoS Compatibility

A connection is created only if the publisher's offered QoS is at least as strong as the subscriber's requested QoS. When incompatible, both sides receive a QoS-incompatibility event, and ROS 2 typically logs a warning such as a "New publisher discovered on topic ... offering incompatible QoS" message.

#### Reliability

| Publisher offers | Subscriber requests | Result |
| --- | --- | --- |
| `RELIABLE` | `RELIABLE` | Connects, reliable delivery |
| `RELIABLE` | `BEST_EFFORT` | Connects, best-effort delivery |
| `BEST_EFFORT` | `BEST_EFFORT` | Connects, best-effort delivery |
| `BEST_EFFORT` | `RELIABLE` | **Does not connect** |

#### Durability

| Publisher offers | Subscriber requests | Result |
| --- | --- | --- |
| `TRANSIENT_LOCAL` | `TRANSIENT_LOCAL` | Connects; late-joiner history delivered |
| `TRANSIENT_LOCAL` | `VOLATILE` | Connects; no history delivered |
| `VOLATILE` | `VOLATILE` | Connects |
| `VOLATILE` | `TRANSIENT_LOCAL` | **Does not connect** |

#### Other Policies

| Policy | Compatibility rule |
| --- | --- |
| Deadline | Publisher's deadline period must be less than or equal to the subscriber's |
| Lifespan | Not part of the compatibility check |
| Liveliness | Publisher's kind must be at least as strong as the subscriber's (`MANUAL_BY_TOPIC` is stronger than `AUTOMATIC`) |
| Lease duration | Publisher's lease must be less than or equal to the subscriber's |
| History and depth | Not part of the compatibility check |

```mermaid
flowchart TD
    A["Publisher and Subscriber discovered"] --> B{"Reliability:<br/>pub offers >= sub requests?"}
    B -- No --> X["Incompatible: no connection<br/>QoS event on both sides"]
    B -- Yes --> C{"Durability:<br/>pub offers >= sub requests?"}
    C -- No --> X
    C -- Yes --> D{"Deadline:<br/>pub period <= sub period?"}
    D -- No --> X
    D -- Yes --> E{"Liveliness kind and lease<br/>compatible?"}
    E -- No --> X
    E -- Yes --> F["Connected"]
```

### Predefined Profiles

| Profile | Reliability | Durability | History | Depth | Typical use |
| --- | --- | --- | --- | --- | --- |
| Default (`qos_profile_default`) | Reliable | Volatile | Keep last | 10 | General topics |
| Sensor data (`qos_profile_sensor_data`) | Best effort | Volatile | Keep last | 5 | High-rate sensor streams |
| Services (`qos_profile_services_default`) | Reliable | Volatile | Keep last | 10 | Service requests and responses |
| Parameters (`qos_profile_parameters`) | Reliable | Volatile | Keep last | 1000 | Parameter services |
| Parameter events (`qos_profile_parameter_events`) | Reliable | Volatile | Keep all | n/a | `/parameter_events` |
| System default | Defers to RMW | Defers to RMW | Defers to RMW | Defers to RMW | Explicit RMW defaults |

[Unverified] The exact depth values and members of predefined profiles have changed across distributions; check the `rmw/qos_profiles.h` header of your distribution.

#### Common Custom Patterns

| Pattern | Settings |
| --- | --- |
| Static "latched" data (maps, descriptions) | `RELIABLE`, `TRANSIENT_LOCAL`, `KEEP_LAST`, depth 1 |
| Sensor stream | `BEST_EFFORT`, `VOLATILE`, `KEEP_LAST`, depth 1 to 5 |
| Control commands | `RELIABLE`, `VOLATILE`, `KEEP_LAST`, depth 1 to 10, optional lifespan |
| Events or logs that must not be lost | `RELIABLE`, `VOLATILE` or `TRANSIENT_LOCAL`, `KEEP_ALL` or deep `KEEP_LAST` |
| Heartbeat or watchdog | `RELIABLE`, `MANUAL_BY_TOPIC` liveliness, short lease |

### Configuring QoS in Code

#### Python

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import (
    QoSProfile, QoSReliabilityPolicy, QoSDurabilityPolicy,
    QoSHistoryPolicy, QoSLivelinessPolicy, qos_profile_sensor_data,
)
from rclpy.duration import Duration
from sensor_msgs.msg import LaserScan
from nav_msgs.msg import OccupancyGrid


class QosDemo(Node):
    def __init__(self):
        super().__init__('qos_demo')

        # Sensor stream: best effort, small queue
        self.scan_sub = self.create_subscription(
            LaserScan, 'scan', self.on_scan, qos_profile_sensor_data)

        # Latched-style map publisher
        map_qos = QoSProfile(
            history=QoSHistoryPolicy.KEEP_LAST,
            depth=1,
            reliability=QoSReliabilityPolicy.RELIABLE,
            durability=QoSDurabilityPolicy.TRANSIENT_LOCAL,
        )
        self.map_pub = self.create_publisher(OccupancyGrid, 'map', map_qos)

        # Command stream with deadline, lifespan, and liveliness
        cmd_qos = QoSProfile(
            history=QoSHistoryPolicy.KEEP_LAST,
            depth=5,
            reliability=QoSReliabilityPolicy.RELIABLE,
            durability=QoSDurabilityPolicy.VOLATILE,
            deadline=Duration(seconds=0, nanoseconds=100_000_000),   # 100 ms
            lifespan=Duration(seconds=0, nanoseconds=200_000_000),   # 200 ms
            liveliness=QoSLivelinessPolicy.AUTOMATIC,
            liveliness_lease_duration=Duration(seconds=1),
        )
        from geometry_msgs.msg import Twist
        self.cmd_pub = self.create_publisher(Twist, 'cmd_vel', cmd_qos)

    def on_scan(self, msg):
        pass
```

The integer shorthand `create_publisher(Msg, 'topic', 10)` is equivalent to a profile with `KEEP_LAST`, depth 10, and otherwise default policies.

#### C++

```cpp
#include "rclcpp/rclcpp.hpp"
#include "sensor_msgs/msg/laser_scan.hpp"
#include "nav_msgs/msg/occupancy_grid.hpp"
#include "geometry_msgs/msg/twist.hpp"

class QosDemo : public rclcpp::Node
{
public:
  QosDemo() : Node("qos_demo")
  {
    // Sensor stream
    scan_sub_ = create_subscription<sensor_msgs::msg::LaserScan>(
      "scan", rclcpp::SensorDataQoS(),
      [this](sensor_msgs::msg::LaserScan::ConstSharedPtr) {});

    // Latched-style map
    auto map_qos = rclcpp::QoS(rclcpp::KeepLast(1)).reliable().transient_local();
    map_pub_ = create_publisher<nav_msgs::msg::OccupancyGrid>("map", map_qos);

    // Command stream with deadline, lifespan, liveliness
    auto cmd_qos = rclcpp::QoS(rclcpp::KeepLast(5))
      .reliable()
      .durability_volatile()
      .deadline(std::chrono::milliseconds(100))
      .lifespan(std::chrono::milliseconds(200))
      .liveliness(RMW_QOS_POLICY_LIVELINESS_AUTOMATIC)
      .liveliness_lease_duration(std::chrono::seconds(1));
    cmd_pub_ = create_publisher<geometry_msgs::msg::Twist>("cmd_vel", cmd_qos);
  }

private:
  rclcpp::Subscription<sensor_msgs::msg::LaserScan>::SharedPtr scan_sub_;
  rclcpp::Publisher<nav_msgs::msg::OccupancyGrid>::SharedPtr map_pub_;
  rclcpp::Publisher<geometry_msgs::msg::Twist>::SharedPtr cmd_pub_;
};
```

Convenience classes: `rclcpp::SensorDataQoS()`, `rclcpp::SystemDefaultsQoS()`, `rclcpp::ServicesQoS()`, `rclcpp::ParametersQoS()`, `rclcpp::ParameterEventsQoS()`, and `rclcpp::QoS(KeepLast(n))` with chained modifiers.

### QoS Events

Event callbacks notify the application of QoS-related conditions.

| Event | Raised when |
| --- | --- |
| Incompatible QoS | A matched endpoint requests or offers an incompatible policy |
| Deadline missed (publisher or subscriber) | Sample interval exceeded the deadline |
| Liveliness lost (publisher) | Publisher failed to assert liveliness within the lease |
| Liveliness changed (subscriber) | A matched publisher became alive or not alive |
| Message lost (subscriber) | The middleware reports samples dropped before delivery (availability varies by RMW) |

#### Python

```python
from rclpy.qos_event import SubscriptionEventCallbacks, PublisherEventCallbacks  # module path may differ by distribution
from std_msgs.msg import String

def on_deadline(event):
    node.get_logger().warn(f'deadline missed: total={event.total_count} delta={event.total_count_change}')

def on_incompatible(event):
    node.get_logger().error(f'incompatible QoS, last policy kind={event.last_policy_kind}')

sub = node.create_subscription(
    String, 'chatter', cb,
    QoSProfile(depth=10, deadline=Duration(seconds=1)),
    event_callbacks=SubscriptionEventCallbacks(
        deadline=on_deadline,
        incompatible_qos=on_incompatible))
```

[Unverified] The module path (`rclpy.qos_event` versus `rclpy.event_handler`) and class names were reorganized in later distributions; consult the documentation for your distribution.

#### C++

```cpp
rclcpp::SubscriptionOptions sub_opts;
sub_opts.event_callbacks.deadline_callback =
  [this](rclcpp::QOSDeadlineRequestedInfo & info) {
    RCLCPP_WARN(get_logger(), "deadline missed, total=%d", info.total_count);
  };
sub_opts.event_callbacks.incompatible_qos_callback =
  [this](rclcpp::QOSRequestedIncompatibleQoSInfo & info) {
    RCLCPP_ERROR(get_logger(), "incompatible QoS, policy=%d", info.last_policy_kind);
  };

auto sub = create_subscription<std_msgs::msg::String>(
  "chatter", rclcpp::QoS(10).deadline(std::chrono::seconds(1)),
  [](std_msgs::msg::String::ConstSharedPtr) {}, sub_opts);
```

### Inspecting and Overriding QoS

#### CLI Inspection

```bash
ros2 topic info /scan --verbose         # lists each endpoint with its QoS profile
ros2 topic echo /scan --qos-reliability best_effort --qos-durability volatile
ros2 topic echo /map --qos-durability transient_local --qos-reliability reliable
ros2 topic pub --qos-reliability reliable --qos-durability transient_local \
  /map nav_msgs/msg/OccupancyGrid "{}"
ros2 topic hz /scan
ros2 doctor --report
```

`ros2 topic echo` adapts to the publisher's QoS automatically in recent distributions, but specifying the flags explicitly removes ambiguity when debugging. [Unverified] Automatic QoS adaptation in CLI tools varies by distribution.

#### Overriding QoS via Parameters

Nodes can opt in to parameter-based QoS overrides, exposing each endpoint's policies as parameters (for example, `qos_overrides./scan.subscription.reliability`).

```python
from rclpy.qos_overriding_options import QoSOverridingOptions

sub = node.create_subscription(
    LaserScan, 'scan', cb, qos_profile_sensor_data,
    qos_overriding_options=QoSOverridingOptions.with_default_policies())
```

```cpp
rclcpp::SubscriptionOptions opts;
opts.qos_overriding_options = rclcpp::QosOverridingOptions::with_default_policies();
auto sub = create_subscription<sensor_msgs::msg::LaserScan>(
  "scan", rclcpp::SensorDataQoS(), cb, opts);
```

```yaml
/**:
  ros__parameters:
    qos_overrides:
      /scan:
        subscription:
          reliability: best_effort
          depth: 5
          history: keep_last
```

Override parameters are **read-only at runtime**: they are applied when the endpoint is created. Only endpoints created with overriding options enabled honor them.

#### Overriding QoS for `ros2 bag`

```yaml
# qos_overrides.yaml
/tf_static:
  history: keep_last
  depth: 1
  reliability: reliable
  durability: transient_local
/scan:
  reliability: best_effort
```

```bash
ros2 bag record -a --qos-profile-overrides-path qos_overrides.yaml
ros2 bag play my_bag --qos-profile-overrides-path qos_overrides.yaml
```

Without overrides, a recorder may fail to match a publisher with unusual QoS, and a player may publish with QoS that subscribers reject.

### QoS for Services and Actions

- Services use a services QoS profile (reliable, volatile) for both requests and responses. Endpoint QoS can be supplied on creation (`create_service(..., qos_profile=...)`), although the default is appropriate in nearly all cases.
- Actions use separate QoS for the goal, result, cancel, feedback, and status endpoints. By default, feedback uses the default topic profile and status uses a transient-local profile so that late-joining clients see current goal states. Client libraries allow passing action-specific QoS options on creation.
- Parameter services use the parameters profile; `/parameter_events` uses the parameter-events profile.

### Design Trade-offs

| Goal | Preferred policy | Cost |
| --- | --- | --- |
| Lowest latency for streaming data | `BEST_EFFORT`, depth 1 | Missed samples under loss |
| No lost commands | `RELIABLE` | Possible head-of-line delay on lossy links |
| Late joiners get last value | `TRANSIENT_LOCAL` on the publisher | Publisher retains memory; data lost if publisher dies |
| Protect against stale commands | Lifespan | Samples silently dropped after expiry |
| Detect stalled publishers | Deadline or liveliness with lease | Requires event handling logic |
| Survive bursts | Larger depth | Added latency, hidden overload |

#### Wireless and Lossy Networks

Reliable delivery over Wi-Fi with high-rate data (images, point clouds) can cause retransmission storms, latency growth, and publisher stalls. Common mitigations:

- Use `BEST_EFFORT` for bulk data.
- Reduce data size (compressed transports) and rate.
- Choose or tune the RMW (for example, transport and fragmentation settings).
- Consider a Discovery Server or unicast configuration to limit discovery traffic.

[Inference] Behavior under loss depends strongly on the RMW, its transport settings, and network conditions; measure with representative payloads.

### Debugging Workflow

```mermaid
flowchart TD
    A["Subscriber receives nothing"] --> B["ros2 topic list -t<br/>Is the topic present with the right type?"]
    B --> C["ros2 topic info TOPIC --verbose<br/>Compare publisher and subscriber QoS"]
    C --> D{"Reliability or durability<br/>incompatible?"}
    D -- Yes --> E["Align QoS: make subscriber<br/>less strict, or publisher stronger"]
    D -- No --> F{"Same domain, namespace,<br/>and remaps?"}
    F -- No --> G["Fix ROS_DOMAIN_ID, namespace, remapping"]
    F -- Yes --> H["Check deadline/liveliness events,<br/>queue depth, and executor load"]
```

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| No data; log warns about incompatible QoS | `BEST_EFFORT` publisher with `RELIABLE` subscriber, or `VOLATILE` publisher with `TRANSIENT_LOCAL` subscriber | Match or relax the subscriber's policies |
| Late subscriber never sees the map | Publisher is `VOLATILE`, or subscriber is `VOLATILE` | Use `TRANSIENT_LOCAL` on both sides |
| RViz shows nothing for a sensor topic | RViz subscribes `RELIABLE` while the sensor publishes `BEST_EFFORT` | Set the RViz display's reliability to best effort |
| Bag recording misses a topic | Recorder QoS mismatched with publisher | Supply QoS overrides |
| Growing latency and memory | `RELIABLE` with `KEEP_ALL` or a deep queue and a slow consumer | Reduce depth, use `BEST_EFFORT`, fix consumer speed |
| Messages dropped under load | Small queue depth with a bursty publisher or busy executor | Increase depth modestly, optimize callbacks, use a multi-threaded executor |
| Spurious deadline-missed events | Deadline shorter than the real publish jitter | Loosen the deadline |
| Liveliness lost while node runs | `MANUAL_BY_TOPIC` without assertions | Publish or assert within the lease |
| Transient-local data lost after restart | Retained data lives in the publisher | Republish on start or persist elsewhere |
| Overrides have no effect | Endpoint not created with overriding options, or YAML key path mismatch | Enable overriding options; check the parameter names with `ros2 param list` |

### Testing QoS Behavior

```python
import time
import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, QoSReliabilityPolicy, QoSDurabilityPolicy
from std_msgs.msg import String


def test_transient_local_delivers_to_late_joiner():
    rclpy.init()
    pub_node = Node('pub_node')
    sub_node = Node('sub_node')

    qos = QoSProfile(depth=1,
                     reliability=QoSReliabilityPolicy.RELIABLE,
                     durability=QoSDurabilityPolicy.TRANSIENT_LOCAL)
    pub = pub_node.create_publisher(String, 'latched', qos)
    msg = String(); msg.data = 'retained'
    pub.publish(msg)

    received = []
    sub_node.create_subscription(String, 'latched', lambda m: received.append(m.data), qos)

    end = time.time() + 3.0
    while time.time() < end and not received:
        rclpy.spin_once(pub_node, timeout_sec=0.05)
        rclpy.spin_once(sub_node, timeout_sec=0.05)

    assert received == ['retained']
    pub_node.destroy_node(); sub_node.destroy_node()
    rclpy.shutdown()


def test_incompatible_qos_does_not_connect():
    rclpy.init()
    pub_node = Node('pub_node')
    sub_node = Node('sub_node')

    pub = pub_node.create_publisher(
        String, 'chatter', QoSProfile(depth=1, reliability=QoSReliabilityPolicy.BEST_EFFORT))
    received = []
    sub_node.create_subscription(
        String, 'chatter', lambda m: received.append(m),
        QoSProfile(depth=1, reliability=QoSReliabilityPolicy.RELIABLE))

    end = time.time() + 2.0
    while time.time() < end:
        pub.publish(String(data='x'))
        rclpy.spin_once(pub_node, timeout_sec=0.05)
        rclpy.spin_once(sub_node, timeout_sec=0.05)

    assert received == []
    pub_node.destroy_node(); sub_node.destroy_node()
    rclpy.shutdown()
```

Tests that depend on discovery timing can be flaky; allow a bounded wait for endpoint matching before asserting.

### RMW-Specific Notes

- Different RMW implementations (for example, Fast DDS, Cyclone DDS, Connext, Zenoh-based) implement QoS semantics with small differences in defaults, resource limits, and supported events.
- Loaned messages (zero-copy) depend on QoS and message type; fixed-size messages and compatible history and durability settings are typically required. [Unverified] Specific restrictions vary by RMW.
- Intra-process communication has its own constraints: some durability and history configurations are restricted, and behavior may differ from inter-process delivery.
- Middleware-level XML or environment configuration (for example, Fast DDS profiles) can change buffer sizes and transport behavior beyond what the ROS 2 QoS API exposes.

### Best Practices

**Key Points**

- Choose QoS by data semantics: sensor streams best effort, commands and state reliable, static data reliable plus transient local.
- Use predefined profiles (`SensorDataQoS`, `ParametersQoS`, and so on) as a starting point instead of ad hoc values.
- Keep queue depth small and intentional; a deep queue is not a substitute for a fast callback.
- Match QoS deliberately between publishers and subscribers; document the QoS contract of each topic in the interface documentation.
- Make subscribers as permissive as their use case allows (for example, `BEST_EFFORT` for display tools) so that they connect to the widest range of publishers.
- Use lifespan for commands that become dangerous when stale.
- Use deadline and liveliness events to detect stalled publishers, and handle the events explicitly.
- Enable QoS overriding options on reusable nodes so deployments can tune QoS without recompiling.
- Supply QoS overrides when recording and replaying bags of mixed-QoS systems.
- Check the real, effective QoS with `ros2 topic info --verbose` rather than assuming.
- Measure latency and loss on the target network and RMW before finalizing a QoS configuration.

### Conclusion

QoS policies give ROS 2 a precise vocabulary for describing how data should move through the system: how much to buffer, whether to retransmit, whether late joiners receive history, and how to detect stalls. Because publishers offer and subscribers request, correct behavior depends on compatible pairs, and most "no data" failures trace back to a reliability or durability mismatch. Selecting profiles by data semantics, inspecting endpoints with `ros2 topic info --verbose`, handling QoS events, and exposing overrides for deployment-time tuning make communication predictable across simulation, lab, and field environments.

### Related Topics

- DDS and RMW implementations: Fast DDS, Cyclone DDS, Connext, and Zenoh-based RMW configuration
- Discovery Server and network tuning for wireless and multi-host systems
- Loaned messages, intra-process communication, and zero-copy transport
- `ros2 bag` recording and playback with QoS overrides
- `image_transport` and compressed transports for bandwidth-constrained links
- Executors, callback groups, and real-time considerations affecting queue behavior
- Topic statistics and message-lost monitoring
- `tf2` QoS settings (`/tf` versus `/tf_static`)
- Lifecycle nodes and watchdog patterns using liveliness
- SROS 2 security and its interaction with QoS and discovery
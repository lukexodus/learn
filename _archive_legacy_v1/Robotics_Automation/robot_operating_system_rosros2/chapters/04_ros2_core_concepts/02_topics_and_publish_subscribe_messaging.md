## Topics and Publish Subscribe Messaging

### Overview

Topics are ROS2's primary mechanism for many-to-many, asynchronous, decoupled data flow — the wire connecting publishers and subscribers in the computation graph, discussed structurally in the preceding material. This section addresses topics specifically: message type definitions, the publisher/subscriber API, Quality of Service (QoS) policies governing delivery guarantees, and the compatibility rules that determine whether a publisher and subscriber can actually communicate despite matching topic names.

### Message Types and `.msg` Files

A topic's message type is defined in a `.msg` file, a simple field-list IDL (Interface Definition Language) compiled by `rosidl` into native bindings for each supported language.

**Example — a custom `.msg` file**

```plaintext
# DetectionArray.msg
std_msgs/Header header
Detection[] detections
```

```plaintext
# Detection.msg
string label
float32 confidence
geometry_msgs/Point position
```

**Key Points**

- Message fields can be primitive types (`int32`, `float64`, `string`, `bool`), fixed or variable-length arrays (`Detection[]`, `float64[3]`), or nested message types from the same or another package (`geometry_msgs/Point`), letting complex structured data compose from simpler, reusable building blocks.
- Including `std_msgs/Header` (containing a timestamp and frame ID) is a near-universal convention for any message representing sensor data or anything tied to a coordinate frame, since downstream consumers (TF, synchronization utilities) rely on it for temporal and spatial context.

### Publishers and Subscribers

**Example — C++ publisher and subscriber**

```cpp
// Publisher
auto publisher = node->create_publisher<sensor_msgs::msg::Image>("camera/image_raw", 10);
publisher->publish(image_msg);

// Subscriber
auto subscription = node->create_subscription<sensor_msgs::msg::Image>(
  "camera/image_raw", 10,
  [](sensor_msgs::msg::Image::SharedPtr msg) {
    // process msg
  });
```

**Example — Python equivalents**

```python
# Publisher
self.publisher_ = self.create_publisher(Image, 'camera/image_raw', 10)
self.publisher_.publish(image_msg)

# Subscriber
self.subscription_ = self.create_subscription(
    Image, 'camera/image_raw', self.callback, 10)
```

**Key Points**

- The integer argument (`10` above) historically represented queue depth alone, but in the current QoS-aware API it is shorthand for a default QoS profile with that history depth — passing an explicit `rclcpp::QoS` or `rclpy.qos.QoSProfile` object instead exposes the full set of configurable policies described below.
- A topic can have any number of publishers and any number of subscribers simultaneously (true many-to-many), with no requirement that exactly one of each exist — multiple nodes can legitimately publish to the same topic (e.g., several diagnostic sources publishing to a shared `/diagnostics` topic) and multiple nodes can independently subscribe to the same data.

### Quality of Service (QoS) Policies

QoS policies govern *how* messages are delivered — not just *that* they are delivered — and are one of ROS2's most consequential differences from ROS1's topic model, inherited directly from the underlying DDS standard.

**Key Points**

| Policy | Options | Effect |
| --- | --- | --- |
| **Reliability** | `Reliable` / `Best Effort` | `Reliable` guarantees delivery via acknowledgment and retransmission; `Best Effort` sends without guarantee, favoring lower latency and overhead |
| **Durability** | `Volatile` / `Transient Local` | `Volatile` delivers only to subscribers already present when a message is published; `Transient Local` also delivers the last N messages to *late-joining* subscribers |
| **History** | `Keep Last (N)` / `Keep All` | `Keep Last` retains only the most recent N samples in the queue; `Keep All` retains every sample up to resource limits |
| **Depth** | Integer | The N value used by `Keep Last` |
| **Deadline** | Duration | Expected maximum interval between messages; violation is reported to the application, not enforced by dropping data |
| **Liveliness** | `Automatic` / `Manual by Topic` | Governs how a publisher's "still alive" status is asserted and detected by subscribers |

**Example — configuring QoS explicitly (C++)**

```cpp
rclcpp::QoS qos_profile(rclcpp::KeepLast(10));
qos_profile.reliable();
qos_profile.durability_volatile();

auto publisher = node->create_publisher<sensor_msgs::msg::LaserScan>(
  "scan", qos_profile);
```

**Example — a sensor-data profile vs a critical-command profile**

```cpp
// High-rate sensor data: prioritize low latency, tolerate occasional loss
auto sensor_qos = rclcpp::SensorDataQoS();  // Best Effort, Keep Last small depth

// Robot state / commands: guarantee delivery even at cost of latency
auto reliable_qos = rclcpp::QoS(10).reliable().durability_volatile();
```

**Key Points**

- `rclcpp::SensorDataQoS()` is a predefined profile (Best Effort, small Keep-Last depth, Volatile durability) commonly used for high-frequency sensor streams (LiDAR scans, camera images), where an occasional dropped message is preferable to the latency cost of guaranteed retransmission.
- Transient Local durability is the standard choice for topics like `/tf_static` or a robot's URDF-derived description, where a late-joining subscriber (a newly-launched RViz2 instance, for example) needs the most recent value immediately, without waiting for the publisher to happen to republish it.

### QoS Compatibility Rules

**This is one of the most common sources of "silent" communication failures in ROS2**: a publisher and subscriber with matching topic name and message type will still fail to connect if their QoS policies are incompatible, and this failure produces no error message — data simply never arrives.

**Key Points**

- The general compatibility rule is that a subscriber's requested QoS must be **equal to or less demanding than** the publisher's offered QoS for each policy: a `Reliable` subscriber cannot connect to a `Best Effort` publisher (the subscriber is asking for a guarantee the publisher does not offer), but a `Best Effort` subscriber *can* connect to a `Reliable` publisher (asking for less than what's offered is fine).
- This asymmetry is a frequent debugging trap: code that "worked" against one publisher may silently fail to receive any data when pointed at a different publisher using a stricter or looser QoS profile, with the graph (`rqt_graph`, `ros2 topic list`) showing what looks like a normal, connected topology.

```mermaid
flowchart TD
    A["Publisher: Reliable"] -->|"compatible"| B["Subscriber: Reliable"]
    A -->|"compatible"| C["Subscriber: Best Effort"]
    D["Publisher: Best Effort"] -->|"compatible"| E["Subscriber: Best Effort"]
    D -->|"INCOMPATIBLE - no data delivered"| F["Subscriber: Reliable"]
```

**Example — diagnosing a QoS mismatch**

```bash
ros2 topic info /scan --verbose
```



```
Type: sensor_msgs/msg/LaserScan
Publisher count: 1
Node name: lidar_driver
Endpoint type: PUBLISHER
QoS profile:
  Reliability: BEST_EFFORT
  Durability: VOLATILE
  ...

Subscription count: 1
Node name: my_subscriber
Endpoint type: SUBSCRIPTION
QoS profile:
  Reliability: RELIABLE
  ...
```

The `--verbose` flag surfaces each endpoint's actual QoS profile side-by-side, which is the standard first diagnostic step when a subscription appears registered (visible in `ros2 topic info`) but is receiving no messages.

### Message Filters and Synchronization

**Key Points**

- When a node needs data from multiple topics *correlated by timestamp* (e.g., synchronizing a camera image with a LiDAR scan taken at approximately the same instant), the `message_filters` package provides synchronization policies (`ExactTime`, `ApproximateTime`) that buffer and match messages across topics before invoking a combined callback, rather than requiring the application to implement this buffering and matching logic manually.
- `ApproximateTime` synchronization is the more commonly used variant in practice, since sensors on different hardware/drivers rarely produce exactly-matching timestamps even when logically simultaneous; it uses a sliding-window matching algorithm to find the closest available match within a configurable tolerance.

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| Subscriber callback never fires despite topic appearing in `ros2 topic list` | QoS incompatibility (e.g., `Reliable` subscriber vs `Best Effort` publisher) | Check `ros2 topic info --verbose`; match or relax the subscriber's QoS |
| Late-joining subscriber misses important one-time data (e.g., static transforms) | `Volatile` durability used for data that should persist for late joiners | Use `Transient Local` durability on the publisher (and subscriber) for this topic |
| High-rate sensor topic causes noticeable latency or backpressure | `Reliable` QoS chosen for a high-frequency stream where occasional loss is acceptable | Switch to `Best Effort` / `SensorDataQoS()` for high-rate, loss-tolerant sensor data |
| Camera and LiDAR data processed together appear misaligned in time | No timestamp synchronization performed before combining data | Use `message_filters` with `ApproximateTime` synchronization |
| Publisher publishes to `/robot1/scan` intending namespace isolation, but a listener elsewhere still receives it | Absolute topic name (leading `/`) used, bypassing namespace | Use relative topic names so namespace prefixing applies |

**Next Steps**

- **Services and Actions: Request/Response and Long-Running Task Patterns**
- **Writing Custom `.msg` Interfaces and `rosidl` Code Generation**
- **`message_filters`: Time Synchronization Across Multiple Topics**
- **TF2: Coordinate Frame Transforms and `/tf` vs `/tf_static`**
- **Component Composition and Intra-Process Zero-Copy Messaging**
## Intra Process Communication and Zero Copy Transport


### Overview

Robotics workloads move large, high-rate payloads: camera frames, point clouds, occupancy grids, and tensors. Under the default ROS 2 publish/subscribe path, each message is serialized, copied through one or more buffers, and deserialized. For small messages this cost is negligible. For multi-megabyte sensor data at 30 Hz or more it dominates CPU use, memory bandwidth, and end-to-end latency.

ROS 2 offers three complementary mechanisms to avoid or reduce copies:

- **Intra-process communication (IPC)** in `rclcpp` hands message pointers between nodes in the same OS process, bypassing the middleware.
- **Loaned messages** let the publisher write directly into middleware-owned memory (for example a shared-memory chunk), enabling zero-copy between processes on one host.
- **Type adaptation** lets a node publish and subscribe with an application-native type (for example `cv::Mat` or a GPU buffer handle) so conversion to a ROS message happens only when unavoidable.

> Behavior, defaults, and feature support vary by ROS 2 distribution, RMW implementation, and DDS vendor version. Statements tagged [Unverified] should be checked against the documentation and source of the exact versions you deploy.

**Key Points**

- IPC works only between nodes in the same process (for example composable nodes in one container) and only for topics.
- IPC is zero-copy only when message ownership is transferred correctly (publish a `std::unique_ptr`, consume with `const` shared pointers or a single owning subscriber).
- Inter-process zero-copy requires an RMW and DDS that support loaning, plus fixed-size ("plain") message types.
- Standard `sensor_msgs/Image` and `PointCloud2` are variable-size, so they cannot be loaned in most DDS implementations. They benefit from IPC but not from loaned-message zero-copy.
- Always verify the path actually taken, with pointer addresses, tracing, and benchmarks, instead of assuming.

---

### Copy Cost Model

#### Default Path (Different Processes)

For a publisher and subscriber in separate processes using the default RMW path, a message typically undergoes:

1. Allocation and population of the message in the publisher's memory.
2. Serialization to CDR (a copy into a serialization buffer).
3. Transport: a kernel socket copy for UDP, or a copy into a shared-memory segment for an SHM transport.
4. Reception into a receive buffer.
5. Deserialization into a new message object in the subscriber.

Let $S$ be the message size in bytes, $f$ the publish rate, and $c$ the number of full-size copies on the path. The memory traffic is approximately:

$$B_{\text{mem}} \approx 2\,c\,S\,f$$

where the factor 2 accounts for reading the source and writing the destination of each copy. With effective copy throughput $\beta$ (bytes per second), end-to-end latency is approximately:

$$L \approx t_{\text{alloc}} + t_{\text{ser}}(S) + c\,\frac{S}{\beta} + t_{\text{deser}}(S) + t_{\text{sched}}$$

Zero-copy transports remove the terms that grow with $S$, leaving $L \approx t_{\text{alloc}} + t_{\text{notify}} + t_{\text{sched}}$, which is nearly independent of message size.

**Example**

An uncompressed 1920x1080 RGB8 frame has $S = 6{,}220{,}800$ bytes (about 5.93 MiB). At $f = 30$ Hz, one copy moves about 178 MiB/s in each direction. With $c = 5$ copies, the memory traffic is roughly $2 \cdot 5 \cdot 178 \approx 1780$ MiB/s (about 1.74 GiB/s) for a single subscriber, and it grows with each additional subscriber on the network path. If the effective copy rate is an assumed $\beta = 10$ GB/s (illustrative, hardware-dependent), each copy costs about 0.62 ms, so five copies add roughly 3 ms of latency and consume significant CPU time.

#### Transport Tiers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 290" width="800" height="290" role="img" aria-labelledby="tiers-title">
<title id="tiers-title">Transport tiers and copy counts (svg_diagram)</title>
<text x="10" y="20" font-size="14" font-weight="bold" fill="currentColor">Tier 1: same process (rclcpp intra-process)</text>

<rect x="10" y="32" width="120" height="40" rx="6" fill="none" stroke="currentColor" />

<text x="70" y="57" font-size="13" text-anchor="middle" fill="currentColor">Publisher</text>

<line x1="130" y1="52" x2="330" y2="52" stroke="currentColor" marker-end="url(#arr)" />

<text x="135" y="46" font-size="11" fill="currentColor">pointer handoff via ring buffer</text>

<rect x="330" y="32" width="120" height="40" rx="6" fill="none" stroke="currentColor" />

<text x="390" y="57" font-size="13" text-anchor="middle" fill="currentColor">Subscriber</text>

<text x="470" y="57" font-size="13" fill="currentColor">0 copies (ownership rules apply)</text>

<text x="10" y="102" font-size="14" font-weight="bold" fill="currentColor">Tier 2: same host, loaned message (fixed-size types)</text>

<rect x="10" y="112" width="120" height="40" rx="6" fill="none" stroke="currentColor" />

<text x="70" y="137" font-size="13" text-anchor="middle" fill="currentColor">Publisher</text>

<line x1="130" y1="132" x2="230" y2="132" stroke="currentColor" marker-end="url(#arr)" />

<rect x="230" y="112" width="170" height="40" rx="6" fill="none" stroke="currentColor" />

<text x="315" y="137" font-size="13" text-anchor="middle" fill="currentColor">shared memory chunk</text>

<line x1="400" y1="132" x2="500" y2="132" stroke="currentColor" marker-end="url(#arr)" />

<rect x="500" y="112" width="120" height="40" rx="6" fill="none" stroke="currentColor" />

<text x="560" y="137" font-size="13" text-anchor="middle" fill="currentColor">Subscriber</text>

<text x="635" y="137" font-size="13" fill="currentColor">0 copies</text>

<text x="10" y="182" font-size="14" font-weight="bold" fill="currentColor">Tier 3: default path (serialization and transport)</text>

<rect x="10" y="192" width="100" height="40" rx="6" fill="none" stroke="currentColor" />

<text x="60" y="217" font-size="13" text-anchor="middle" fill="currentColor">Publisher</text>

<line x1="110" y1="212" x2="150" y2="212" stroke="currentColor" marker-end="url(#arr)" />

<rect x="150" y="192" width="110" height="40" rx="6" fill="none" stroke="currentColor" />

<text x="205" y="217" font-size="13" text-anchor="middle" fill="currentColor">CDR serialize</text>

<line x1="260" y1="212" x2="300" y2="212" stroke="currentColor" marker-end="url(#arr)" />

<rect x="300" y="192" width="110" height="40" rx="6" fill="none" stroke="currentColor" />

<text x="355" y="217" font-size="13" text-anchor="middle" fill="currentColor">UDP or SHM</text>

<line x1="410" y1="212" x2="450" y2="212" stroke="currentColor" marker-end="url(#arr)" />

<rect x="450" y="192" width="120" height="40" rx="6" fill="none" stroke="currentColor" />

<text x="510" y="217" font-size="13" text-anchor="middle" fill="currentColor">CDR deserialize</text>

<line x1="570" y1="212" x2="610" y2="212" stroke="currentColor" marker-end="url(#arr)" />

<rect x="610" y="192" width="100" height="40" rx="6" fill="none" stroke="currentColor" />

<text x="660" y="217" font-size="13" text-anchor="middle" fill="currentColor">Subscriber</text>

<text x="10" y="262" font-size="13" fill="currentColor">Serialization plus at least two full-size copies per hop; cost grows with message size</text>

</svg>

#### Choosing a Tier

```mermaid
flowchart TD
    A[Publisher and subscriber placement] --> B{Same process?}
    B -- yes --> C[rclcpp intra-process: publish a unique_ptr]
    B -- no --> D{Same host?}
    D -- yes --> E{Fixed-size plain type and RMW supports loans?}
    E -- yes --> F[Loaned message: Fast DDS data sharing or Cyclone DDS with iceoryx]
    E -- no --> G[Shared-memory transport: serialization plus one copy into segment]
    D -- no --> H[Network transport: serialization, fragmentation, buffer tuning]
```

| Scenario | Preferred mechanism | Copies of payload | Constraints |
| --- | --- | --- | --- |
| Same process | rclcpp IPC | 0 with correct ownership | `rclcpp` only, topics only |
| Same host, fixed-size type | Loaned message over SHM | 0 | RMW and DDS support, plain types |
| Same host, variable-size type | SHM transport | Typically 1 plus (de)serialization | Matching SHM configuration |
| Different hosts | UDP or TCP | Several plus fragmentation | Kernel buffer and MTU tuning |

---

### Intra-Process Communication in rclcpp

#### Mechanism

Each `rclcpp::Context` owns an `IntraProcessManager`. When IPC is enabled for a publisher and a subscription, the manager matches them by topic name and QoS. Publishing a message places a pointer (shared or unique) into a per-subscription ring buffer, signals the executor through a guard condition, and the executor later takes the message from the buffer and invokes the callback. The callback therefore runs in the executor, not inline inside `publish()`.

The publisher calls into the RMW only if at least one non-IPC subscription (a subscriber in another process, or one with IPC disabled) exists for the topic. If every subscriber is intra-process, no serialization and no DDS traffic occur [implementation detail; confirm for your distro]. If the RMW also delivers a message from a same-process publisher to an IPC-enabled subscription, `rclcpp` filters the duplicate using the publisher GID [Unverified; internal behavior may change between releases].

```mermaid
sequenceDiagram
    participant P as Publisher
    participant M as IntraProcessManager
    participant B as Subscription ring buffer
    participant E as Executor
    participant S as Subscriber callback
    participant R as RMW and DDS
    P->>M: publish(std::unique_ptr message)
    M->>B: enqueue pointer (shared or owned)
    M->>E: trigger guard condition
    opt inter-process subscribers exist
        M->>R: serialize and publish via RMW
    end
    E->>B: take message
    E->>S: invoke callback
```

#### Enabling IPC

IPC is configured per node, with optional per-endpoint overrides.

**Node-level (C++)**

```cpp
rclcpp::NodeOptions options;
options.use_intra_process_comms(true);
auto node = std::make_shared<MyNode>(options);
```

**Per-endpoint override (C++)**

```cpp
rclcpp::PublisherOptions pub_opts;
pub_opts.use_intra_process_comm = rclcpp::IntraProcessSetting::Enable;   // or Disable / NodeDefault

rclcpp::SubscriptionOptions sub_opts;
sub_opts.use_intra_process_comm = rclcpp::IntraProcessSetting::Enable;

auto pub = node->create_publisher<MsgT>("topic", rclcpp::QoS(5), pub_opts);
auto sub = node->create_subscription<MsgT>("topic", rclcpp::QoS(5), callback, sub_opts);
```

**Composable nodes (launch)**

```python
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode


def generate_launch_description():
    container = ComposableNodeContainer(
        name="ipc_container",
        namespace="",
        package="rclcpp_components",
        executable="component_container",
        composable_node_descriptions=[
            ComposableNode(
                package="ipc_demo",
                plugin="ipc_demo::Producer",
                name="producer",
                extra_arguments=[{"use_intra_process_comms": True}],
            ),
            ComposableNode(
                package="ipc_demo",
                plugin="ipc_demo::Consumer",
                name="consumer",
                extra_arguments=[{"use_intra_process_comms": True}],
            ),
        ],
        output="screen",
    )
    return LaunchDescription([container])
```

**Command line**

```bash
ros2 run rclcpp_components component_container
ros2 component load /ComponentManager ipc_demo ipc_demo::Producer -e use_intra_process_comms:=true
ros2 component load /ComponentManager ipc_demo ipc_demo::Consumer -e use_intra_process_comms:=true
```

Both the publisher's node and the subscriber's node must have IPC enabled, and they must share the same process and context.

#### Ownership Semantics

Zero-copy IPC depends on how the message is published and how each subscriber receives it.

**Publish overloads**

| Call | Effect on IPC path |
| --- | --- |
| `publish(std::unique_ptr<MsgT>)` | Ownership moves into the manager. No copy is needed if consumers do not require exclusive ownership. |
| `publish(const MsgT &)` | `rclcpp` allocates and copies the message first, then proceeds as above. One full copy at publish time. |
| `publish(MsgT &&)` or by value | Moves into a newly allocated message where supported, with at least one allocation. |
| `publish(LoanedMessage<MsgT> &&)` | Loaned path. See the loaned-message section for IPC interaction. |

**Subscriber callback signatures**

| Callback parameter | Meaning |
| --- | --- |
| `const MsgT &` | Read-only access. Shared handling, no ownership required. |
| `std::shared_ptr<const MsgT>` | Shared read-only ownership. |
| `std::unique_ptr<MsgT>` | Exclusive ownership. Allows in-place mutation, but forces copies when several subscribers need ownership. |

Typical copy behavior when the publisher publishes a `std::unique_ptr`:

| Subscribers on the topic | Copies (typical) |
| --- | --- |
| All use `const` or shared signatures | 0. The unique pointer is promoted to a `shared_ptr` once. |
| Exactly one uses `std::unique_ptr`, none else | 0. Ownership transfers directly. |
| Several use `std::unique_ptr` | One copy for every owning subscriber except the last. |
| Mix of owning and shared | Owning subscribers receive copies as above. The shared group may add one more. |

The exact copy counts depend on the `rclcpp` version and are an implementation detail [Unverified]. Verify by logging pointer addresses (below) or by inspecting `rclcpp/experimental/intra_process_manager.hpp` for your distro.

#### QoS Interaction

- The **history depth** of the subscription's QoS sets the ring-buffer capacity. When the buffer is full, the oldest message is overwritten (for `KEEP_LAST`).
- `KEEP_ALL` history is rejected for intra-process endpoints in `rclcpp` releases I am aware of [Unverified for the latest releases].
- Older distros accepted only volatile durability for intra-process. Newer distros support transient-local semantics in IPC [Unverified; confirm for your distro].
- Deadline, liveliness, and lifespan policies are enforced by the middleware. Whether they apply to messages that bypass the middleware is implementation-specific [Unverified]. Do not rely on them for IPC-only topics without testing.
- Reliability settings control DDS behavior. In IPC, delivery to a bounded buffer is effectively local and lossless unless the buffer overflows.

#### What Does Not Use IPC

- **Services and clients** communicate through the RMW even within one process.
- **`rclpy`** nodes do not use `rclcpp`'s intra-process manager [as of releases I am aware of; verify for your distro].
- A topic is delivered over the RMW as well whenever any inter-process subscriber exists. A command-line tool such as `ros2 topic echo` is itself an inter-process subscriber, so running it forces serialization and DDS publishing and changes performance while you measure.

#### Complete Example: Producer and Consumer in One Container

**`src/producer.cpp`**

```cpp
#include <chrono>
#include <memory>
#include <utility>

#include "rclcpp/rclcpp.hpp"
#include "rclcpp_components/register_node_macro.hpp"
#include "sensor_msgs/msg/image.hpp"

namespace ipc_demo
{

class Producer : public rclcpp::Node
{
public:
  explicit Producer(const rclcpp::NodeOptions & options)
  : Node("producer", options)
  {
    pub_ = create_publisher<sensor_msgs::msg::Image>("image", rclcpp::QoS(rclcpp::KeepLast(5)));
    timer_ = create_wall_timer(std::chrono::milliseconds(33), [this]() {
        auto msg = std::make_unique<sensor_msgs::msg::Image>();
        msg->header.stamp = now();
        msg->width = 1920;
        msg->height = 1080;
        msg->encoding = "rgb8";
        msg->step = 1920 * 3;
        msg->data.resize(static_cast<size_t>(msg->step) * msg->height);

        // Capture the address before ownership moves into the middleware.
        const void * addr = static_cast<const void *>(msg.get());
        RCLCPP_INFO(get_logger(), "published frame %zu at %p", seq_++, addr);

        pub_->publish(std::move(msg));   // msg must not be used after this line
      });
  }

private:
  rclcpp::Publisher<sensor_msgs::msg::Image>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
  size_t seq_{0};
};

}  // namespace ipc_demo

RCLCPP_COMPONENTS_REGISTER_NODE(ipc_demo::Producer)
```

**`src/consumer.cpp`**

```cpp
#include <memory>

#include "rclcpp/rclcpp.hpp"
#include "rclcpp_components/register_node_macro.hpp"
#include "sensor_msgs/msg/image.hpp"

namespace ipc_demo
{

class Consumer : public rclcpp::Node
{
public:
  explicit Consumer(const rclcpp::NodeOptions & options)
  : Node("consumer", options)
  {
    // Read-only shared access: compatible with zero-copy delivery to many consumers.
    sub_ = create_subscription<sensor_msgs::msg::Image>(
      "image", rclcpp::QoS(rclcpp::KeepLast(5)),
      [this](sensor_msgs::msg::Image::ConstSharedPtr msg) {
        RCLCPP_INFO(
          get_logger(), "received %ux%u frame at %p",
          msg->width, msg->height, static_cast<const void *>(msg.get()));
      });
  }

private:
  rclcpp::Subscription<sensor_msgs::msg::Image>::SharedPtr sub_;
};

}  // namespace ipc_demo

RCLCPP_COMPONENTS_REGISTER_NODE(ipc_demo::Consumer)
```

**`CMakeLists.txt` (relevant portion)**

```cmake
find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(rclcpp_components REQUIRED)
find_package(sensor_msgs REQUIRED)

add_library(ipc_components SHARED src/producer.cpp src/consumer.cpp)
ament_target_dependencies(ipc_components rclcpp rclcpp_components sensor_msgs)

rclcpp_components_register_nodes(ipc_components
  "ipc_demo::Producer"
  "ipc_demo::Consumer")

install(TARGETS ipc_components
  ARCHIVE DESTINATION lib
  LIBRARY DESTINATION lib
  RUNTIME DESTINATION bin)

ament_package()
```

**Output**

If the pointer addresses printed by the producer and the consumer match, the payload was handed over without a copy. Illustrative log lines (addresses vary):

```text
[producer]: published frame 0 at 0x5598d0a1b2c0
[consumer]: received 1920x1080 frame at 0x5598d0a1b2c0
```

If the addresses differ, a copy occurred. Check that IPC is enabled on both nodes, that the publisher used `std::unique_ptr`, that both nodes live in the same container, and whether another consumer requires ownership.

#### Executors and Scheduling

- IPC subscriptions are serviced by the executor. Delivery latency therefore includes executor wake-up and callback-group scheduling, not just pointer handoff.
- A single-threaded container serializes all callbacks, which is simple and avoids races but limits throughput. Multi-threaded containers (`component_container_mt`) allow parallel callbacks. Place producers and slow consumers in separate callback groups to avoid head-of-line blocking.
- A newer `EventsExecutor` (in `rclcpp::experimental`) reduces executor overhead for some workloads [Unverified for your distro and its IPC integration].

#### Allocators and Real-Time Constraints

`std::make_unique` allocates from the heap at every publish, which can cause latency spikes. For deterministic behavior:

- Provide a custom allocator through `rclcpp::PublisherOptionsWithAllocator` and `rclcpp::SubscriptionOptionsWithAllocator`.
- Use a pooled or real-time allocator (for example TLSF through `tlsf_cpp`) and pre-allocate message pools.
- Pre-size variable-length fields (such as `data` vectors) outside the real-time loop.

---

### Type Adaptation

REP-2007 (type adaptation) lets a publisher or subscriber use a custom C++ type that is convertible to and from a ROS message type. In IPC, the custom type is passed directly with no conversion. Conversion to the ROS message happens only when a message must go through the RMW, for example to an inter-process subscriber.

This is valuable when the application-native representation (for example `cv::Mat`, an Eigen matrix, a GPU buffer handle) is expensive to convert to and from a ROS message.

```cpp
#include <string>
#include "rclcpp/rclcpp.hpp"
#include "rclcpp/type_adapter.hpp"
#include "std_msgs/msg/string.hpp"

template<>
struct rclcpp::TypeAdapter<std::string, std_msgs::msg::String>
{
  using is_specialized = std::true_type;
  using custom_type = std::string;
  using ros_message_type = std_msgs::msg::String;

  static void convert_to_ros_message(const custom_type & source, ros_message_type & destination)
  {
    destination.data = source;
  }

  static void convert_to_custom(const ros_message_type & source, custom_type & destination)
  {
    destination = source.data;
  }
};

using StringAdapter = rclcpp::TypeAdapter<std::string, std_msgs::msg::String>;

// Publisher and subscription use the adapted type
auto pub = node->create_publisher<StringAdapter>("chatter", 10);
auto sub = node->create_subscription<StringAdapter>(
  "chatter", 10, [](const std::string & msg) { /* use msg directly */ });
```

A convenience macro, `RCLCPP_USING_CUSTOM_TYPE_AS_ROS_MESSAGE_TYPE(CustomType, RosMsgType)`, is available in `rclcpp` for declaring the adapter alias in some versions [verify for your distro].

Type adaptation requires an `rclcpp` version that implements REP-2007 (Humble or newer, to my knowledge). REP-2009 (type negotiation) extends the idea so endpoints can agree on the best representation, but its implementation status varies by distro and ecosystem [Unverified].

---

### Loaned Messages and Inter-Process Zero Copy

#### Concept

A **loaned message** is a message buffer owned by the middleware. The publisher borrows it, fills it in place, and returns it by publishing. For a shared-memory transport, the buffer lives in a shared-memory segment, so a subscriber in another process on the same host can read the same bytes without any copy or serialization.

```mermaid
sequenceDiagram
    participant P as Publisher process
    participant SHM as Shared memory segment
    participant S as Subscriber process
    P->>SHM: borrow_loaned_message() returns chunk
    P->>SHM: fill message fields in place
    P->>SHM: publish(std::move(loaned)) hands chunk to middleware
    SHM-->>S: notify (chunk reference, not payload)
    S->>SHM: read via loaned take
    S->>SHM: release chunk when done
```

#### Message Type Requirements

Loaning generally requires **fixed-size ("plain") types**: a type whose in-memory layout contains no pointers, strings, or variable-length sequences, including in nested messages. If the layout is not self-contained, another process cannot interpret the bytes at a different virtual address.

- Allowed: primitives, fixed-size arrays (`uint8[N]`), nested fixed-size messages (for example `builtin_interfaces/Time`).
- Not allowed: `string`, unbounded sequences, and bounded sequences (`uint8[<=N]`) in C++ because they map to variable-length containers [verify with `can_loan_messages()` for your types].
- Common consequence: `std_msgs/Header` contains a `string frame_id`, so messages that embed it are not plain. Standard `sensor_msgs/Image` and `PointCloud2` are also not plain.

For zero-copy sensor transport, define a custom fixed-size message:

```text
# my_msgs/msg/FixedFrame.msg
uint64 sequence
builtin_interfaces/Time stamp
uint32 width
uint32 height
uint8[6220800] data     # static array: 1920 x 1080 x 3
```

The static size wastes memory for smaller frames, so choose a maximum frame size and carry the actual dimensions in separate fields.

#### API

```cpp
// Publisher side
auto pub = node->create_publisher<my_msgs::msg::FixedFrame>("frame", rclcpp::QoS(5));

if (pub->can_loan_messages()) {
  auto loaned = pub->borrow_loaned_message();     // LoanedMessage<FixedFrame>
  auto & msg = loaned.get();                      // reference into middleware-owned memory
  msg.sequence = seq++;
  msg.stamp = node->now();
  msg.width = 1920;
  msg.height = 1080;
  fill_frame(msg.data.data(), msg.data.size());   // write directly into shared memory
  pub->publish(std::move(loaned));                // do not touch loaned afterwards
} else {
  // Middleware or type cannot loan: fall back to a normal message.
  auto msg = std::make_unique<my_msgs::msg::FixedFrame>();
  // ... populate ...
  pub->publish(std::move(msg));
}
```

Key behaviors:

- `can_loan_messages()` reports whether the RMW and type support loaning. If not, `borrow_loaned_message()` falls back to a heap allocation inside `rclcpp`, which is correct but gives no zero-copy benefit.
- On the subscription side, `rclcpp` uses the RMW's loaned-take where available, so the subscriber sees a pointer into the shared segment. The subscriber should treat the message as read-only and finish with it promptly, because the middleware reuses the chunk once it is released.
- Combining loaned publishing and intra-process on the same publisher was unsupported in some `rclcpp` releases (an exception was thrown) [Unverified; confirm for your distro]. If that applies, disable IPC on that publisher through `IntraProcessSetting::Disable` and let the middleware handle local delivery.

#### Fast DDS

Fast DDS has two distinct same-host mechanisms, and they differ in cost:

| Mechanism | Payload handling | Type constraint |
| --- | --- | --- |
| **SHM transport** (builtin, enabled by default alongside UDP) | Serialize, copy into a shared-memory segment, deserialize in the receiver | Any type |
| **Data sharing** | The writer's history buffers live in shared memory and readers access samples in place | Plain types only |

Data sharing is zero-copy, but several conditions must hold. Common ones are plain data types, compatible history and memory policies, and no security or other features that conflict with it [Unverified. Exact conditions and defaults vary by Fast DDS version; consult the Fast DDS data-sharing documentation for your version].

An illustrative XML profile for enabling data sharing (element placement and the profile-name matching rules used by `rmw_fastrtps_cpp` vary by version [Unverified]):

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<profiles xmlns="http://www.eprosima.com/XMLSchemas/fastRTPS_Profiles">
  <data_writer profile_name="/frame">
    <qos>
      <data_sharing>
        <kind>AUTOMATIC</kind>
      </data_sharing>
    </qos>
    <historyMemoryPolicy>PREALLOCATED</historyMemoryPolicy>
  </data_writer>

  <data_reader profile_name="/frame">
    <qos>
      <data_sharing>
        <kind>AUTOMATIC</kind>
      </data_sharing>
    </qos>
  </data_reader>
</profiles>
```

```bash
export RMW_IMPLEMENTATION=rmw_fastrtps_cpp
export FASTRTPS_DEFAULT_PROFILES_FILE=/etc/robot/fastdds_datasharing.xml
export RMW_FASTRTPS_USE_QOS_FROM_XML=1
```

Practical notes:

- Processes must run on the same host and share access to the shared-memory directory (typically `/dev/shm`). In containers, share the IPC namespace (`ipc: host` or a shared IPC namespace) and use consistent user IDs, otherwise discovery can succeed while data delivery silently fails.
- To force the plain UDP path (for diagnosis or when SHM misbehaves), restrict the builtin transports. Recent Fast DDS releases provide an environment variable such as `FASTDDS_BUILTIN_TRANSPORTS=UDPv4` [Unverified for older versions], or define a UDP-only transport profile in XML.

#### Cyclone DDS with iceoryx

Cyclone DDS can use Eclipse iceoryx for shared-memory delivery. The usual requirements are:

1. Cyclone DDS built with iceoryx support, and `rmw_cyclonedds_cpp` built against it.
2. The iceoryx **RouDi** daemon running on the host. It owns and manages the shared-memory pools.
3. Shared memory enabled in the Cyclone DDS configuration.
4. Fixed-size message types, so the loan path is taken.

**Cyclone DDS configuration**

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<CycloneDDS xmlns="https://cdds.io/config"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="https://cdds.io/config https://raw.githubusercontent.com/eclipse-cyclonedds/cyclonedds/master/etc/cyclonedds.xsd">
  <Domain id="any">
    <SharedMemory>
      <Enable>true</Enable>
      <LogLevel>info</LogLevel>
    </SharedMemory>
  </Domain>
</CycloneDDS>
```

Additional queue and history tuning elements exist in the shared-memory section [Unverified naming and defaults per version; validate against the XSD of your installed Cyclone DDS].

**RouDi memory pool configuration (TOML)**

```toml
[general]
version = 1

[[segment]]

[[segment.mempool]]
size = 128
count = 10000

[[segment.mempool]]
size = 16384
count = 1000

[[segment.mempool]]
size = 6291456      # 6 MiB: must cover payload plus chunk header overhead
count = 16
```

**Launching**

```bash
iox-roudi -c /etc/iceoryx/roudi_config.toml &
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
export CYCLONEDDS_URI=file:///etc/robot/cyclonedds_shm.xml
ros2 run my_pkg camera_node
```

Size the pools deliberately. The pool for the largest message must accommodate the payload plus per-chunk header overhead, and the chunk count must cover the publisher history depth, in-flight samples, and subscriber queue depths. Exhausting a pool causes loan failures [behavior varies by version].

#### Other Middleware

RTI Connext (through `rmw_connextdds`) offers its own zero-copy and flat-data features, and `rmw_zenoh_cpp` has shared-memory support whose configuration and maturity depend on the release [both Unverified; consult each project's documentation]. GPU-oriented frameworks combine type adaptation with negotiated device-memory representations to avoid host copies, and their guarantees are framework-specific.

#### Security and Isolation

- IPC bypasses the middleware entirely, so DDS access control and encryption (SROS2) do not mediate traffic between nodes in the same process. Treat the process as a single trust domain.
- Shared-memory transports and data sharing may be incompatible with enabled DDS security in some implementations [Unverified]. Check before combining them.
- Shared-memory segments are protected by OS permissions. Misconfigured permissions can expose or block data between users and containers.

---

### Verification and Benchmarking

Never assume a zero-copy path is active. Verify at multiple levels.

#### 1. Pointer-Identity Test (IPC)

Log the message address in the publisher (before the move) and in each subscriber, as in the earlier example. Identical addresses prove IPC handoff without a copy.

#### 2. Capability and Subscriber-Count Checks

```cpp
RCLCPP_INFO(get_logger(), "can loan: %d", pub_->can_loan_messages());
RCLCPP_INFO(get_logger(), "total subs: %zu, intra-process subs: %zu",
  pub_->get_subscription_count(), pub_->get_intra_process_subscription_count());
```

If `get_subscription_count()` exceeds `get_intra_process_subscription_count()`, at least one subscriber is reached through the RMW, and serialization occurs for that path.

#### 3. System-Level Checks

```bash
ros2 topic info /frame --verbose      # endpoints, QoS, node names
ros2 topic hz /frame                  # note: adds an inter-process subscriber
ros2 topic bw /frame                  # likewise; perturbs the measurement
ls -l /dev/shm                        # shared-memory files created by Fast DDS (naming varies by version)
sudo tcpdump -i lo -n udp             # should show little or no payload traffic when SHM or IPC is used
```

Because `ros2 topic hz` and `ros2 topic bw` join as inter-process subscribers, they can force the publisher to serialize and publish through the RMW. Prefer in-process timing or tracing when measuring zero-copy behavior.

#### 4. Tracing

`ros2_tracing` instruments `rclcpp` and the RMW with LTTng tracepoints, including intra-process publish events (for example `ros2:rclcpp_intra_publish`) [tracepoint availability varies by distro].

```bash
ros2 trace --session-name ipc_bench --list
# Run the workload, stop the session, and analyze with tracetools_analysis
```

#### 5. Benchmark Methodology

- Compare configurations (UDP, SHM transport, data sharing or iceoryx, IPC) at several message sizes, for example 1 KiB, 64 KiB, 1 MiB, 8 MiB.
- Record latency distributions (median, 99th percentile, maximum) and CPU utilization, not only means.
- Pin processes to CPU cores and fix CPU frequency scaling for repeatable results.
- Warm up before measuring to exclude first-message effects such as shared-memory setup and discovery.
- Use dedicated tools such as `performance_test` (Apex.AI) for transport comparisons, and report the RMW, DDS version, and kernel version alongside results.

A useful derived figure is the speedup relative to the serialized path:

$$\text{speedup}(S) = \frac{L_{\text{default}}(S)}{L_{\text{zero-copy}}(S)}$$

Expect the speedup to grow with $S$ because the zero-copy latency is nearly flat, while the default path grows roughly linearly in $S$.

---

### Pitfalls and Design Guidelines

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Publishing `const MsgT &` | One hidden full copy per publish | Publish a `std::unique_ptr` |
| Using a message after `std::move` into `publish` | Undefined behavior (null or reused pointer) | Capture needed data (for example the address or sequence number) before the move |
| Mutating a message after publishing a shared pointer | Data races with consumers | Treat published messages as immutable |
| Several subscribers using `std::unique_ptr` callbacks | Hidden copies for all but one owner | Use `ConstSharedPtr` or `const &` unless mutation is required |
| One node has IPC enabled and the peer does not | Messages go through the RMW and are serialized | Enable IPC on both, via container-wide launch arguments |
| Components split across containers | No IPC, because the process boundary separates the nodes | Co-locate high-bandwidth producer and consumer chains |
| Variable-size types (`Image`, `PointCloud2`) with loaned messages | `can_loan_messages()` returns false and a heap fallback is used | Use IPC for these types, or define fixed-size custom messages |
| Slow consumer in a shared callback group | Ring buffer overflow and dropped frames | Separate callback groups, increase depth, use a multi-threaded executor |
| Loan buffers held too long by a subscriber | Pool or history exhaustion, publisher stalls or loan failures | Release promptly and copy out only what must outlive the callback |
| Pool undersized for the largest message | Loan failures or silent fallback | Size shared-memory pools for payload plus overhead |
| Monitoring tools attached during tests | Forced inter-process delivery changes the behavior under test | Measure with in-process instrumentation or tracing |
| Containers without shared IPC namespace | SHM or data-sharing discovery succeeds but data never arrives | Share the IPC namespace and permissions, or fall back to UDP |

**Design guidelines**

- Co-locate latency-critical pipelines (camera driver, rectification, detector) in one composable-node container and enable IPC for it.
- Use one process per fault-isolation domain, and rely on loaned messages (fixed-size types) or the SHM transport between those processes on the same host.
- Choose message types early. Retrofitting fixed-size types into a pipeline built on `sensor_msgs/Image` is costly.
- Make the transport configuration explicit in version control (launch arguments, XML, RouDi TOML) and test the fallback path, because zero-copy is an optimization that must degrade gracefully.

---

### Troubleshooting Matrix

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Pointer addresses differ between publisher and subscriber | IPC not enabled on both nodes, different processes or contexts, or an owning-subscriber copy | Node options, container membership, callback signatures |
| `can_loan_messages()` is false | Variable-size type, RMW without loan support, or shared memory not enabled | Type definition, `RMW_IMPLEMENTATION`, DDS configuration |
| Topic listed but no data with shared memory | IPC namespace, permissions, or user ID mismatch across containers | `ipc: host`, `/dev/shm` ownership, run as same user |
| Loan failures under load | Pool exhaustion or large history depth | RouDi pool sizes, history depth, subscriber hold times |
| Latency unchanged after enabling IPC | Another subscriber is inter-process, forcing serialization, or the executor is the bottleneck | Subscriber counts, tracing, executor and callback-group layout |
| Exception on publish with IPC and loaned message | Unsupported combination in the installed `rclcpp` | Disable IPC on that publisher |
| Exception at endpoint creation with IPC | Unsupported QoS (for example `KEEP_ALL`) | Use `KEEP_LAST` with an explicit depth |
| Frames dropped intermittently | Ring buffer overflow with small QoS depth | Increase depth, split callback groups |

---

**Conclusion**

Zero-copy in ROS 2 is a layered set of mechanisms with different scopes. `rclcpp` intra-process communication eliminates copies and serialization between nodes in one process, provided messages are published as `std::unique_ptr` and consumed with non-owning signatures. Loaned messages extend zero-copy across processes on a host when the RMW supports it and the message type is fixed-size. Type adaptation removes conversion overhead by keeping application-native types on the intra-process path. Each mechanism has structural constraints (same process, plain types, matching shared-memory configuration, supported QoS), so a robust design combines them with a tested fallback to serialized transport and verifies the active path with pointer checks, tracing, and benchmarks on the target hardware.

**Related Topics**

- Composable nodes, component containers, and executor and callback-group design
- Quality of Service profiles and their interaction with intra-process buffers
- REP-2007 type adaptation and REP-2009 type negotiation
- Fast DDS data sharing and SHM transport internals
- Eclipse iceoryx architecture, RouDi configuration, and memory pool sizing
- Real-time allocators, memory pre-allocation, and lock-free message pools
- `ros2_tracing` and `tracetools_analysis` for latency analysis
- GPU and accelerator zero-copy pipelines (device-memory type adaptation)
- SROS2 security and its interaction with shared-memory transports
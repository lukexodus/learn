## Intra Process Communication

### Overview

Intra-process communication (IPC) is a ROS2 optimization that allows publishers and subscribers residing in the **same process** to exchange messages without going through the DDS middleware's serialization and transport layer. When two nodes communicating over a topic happen to live in the same process — most commonly because they were loaded as **composable nodes** into a shared component container — ROS2 can detect this and route the message directly in memory, skipping serialization, deserialization, and network-stack overhead entirely.

### Why It Matters

Standard pub/sub delivery, even between two nodes on the same machine, normally serializes a message to the DDS wire format, hands it to the middleware for transport (including loopback network stack traversal for same-host delivery), and deserializes it on arrival. For high-frequency, large-payload topics — camera images, point clouds, large sensor arrays — this serialization round-trip is a measurable latency and CPU cost. Intra-process communication bypasses this path entirely when eligible, delivering messages via a direct pointer/reference hand-off instead.

```mermaid
flowchart LR
    A[Publisher.publish] --> B{Same process as subscriber?}
    B -->|No| C[Serialize -> DDS transport -> Deserialize]
    B -->|Yes, IPC enabled| D[Direct memory hand-off, no serialization]
    C --> E[Subscriber callback]
    D --> E
```

### Enabling Intra-Process Communication

IPC requires that both the publishing and subscribing nodes be loaded into the **same component container process**, and that intra-process communication be explicitly enabled on the node(s) involved:

```cpp
rclcpp::NodeOptions options;
options.use_intra_process_comms(true);

auto node = std::make_shared<MyNode>(options);
```

Both the publishing node and the subscribing node must have `use_intra_process_comms(true)` set, and both must be added to the same executor/container for the optimization to actually apply — if either node lives in a separate process (even on the same machine), standard DDS transport is used regardless of this setting.

### Composable Nodes as the Delivery Mechanism

IPC is architecturally tied to **composable nodes** (`rclcpp_components`) — plugins that implement a node as a shared library, loadable into a running **component container** process rather than compiled into a standalone executable. Multiple composable nodes loaded into the same container are, by construction, in the same OS process, making them IPC-eligible.

```bash
# Launch an empty component container
ros2 run rclcpp_components component_container

# Load composable nodes into it
ros2 component load /ComponentManager my_package my_package::PublisherComponent
ros2 component load /ComponentManager my_package my_package::SubscriberComponent
```

Or, more commonly, composition is expressed declaratively in a launch file using `ComposableNodeContainer`:

```python
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode

container = ComposableNodeContainer(
    name='my_container',
    namespace='',
    package='rclcpp_components',
    executable='component_container',
    composable_node_descriptions=[
        ComposableNode(
            package='my_package',
            plugin='my_package::PublisherComponent',
            name='publisher_node',
            extra_arguments=[{'use_intra_process_comms': True}]),
        ComposableNode(
            package='my_package',
            plugin='my_package::SubscriberComponent',
            name='subscriber_node',
            extra_arguments=[{'use_intra_process_comms': True}]),
    ],
)
```

### Message Ownership Semantics: unique_ptr vs shared_ptr

The actual zero-copy behavior in `rclcpp` depends on how the message is passed to `publish()` and how the subscription callback declares its parameter type:

```cpp
// Publishing with unique_ptr enables true zero-copy transfer
auto msg = std::make_unique<std_msgs::msg::String>();
msg->data = "hello";
publisher_->publish(std::move(msg));
```

```cpp
// Subscriber callback accepting a const shared_ptr can share the same
// underlying allocation with the publisher when IPC is active
void callback(const std_msgs::msg::String::ConstSharedPtr msg) { ... }
```

Passing a message via `std::unique_ptr` and `std::move()` signals exclusive ownership transfer, which the intra-process manager can hand off directly to a single subscriber with **zero copies**. If multiple subscribers exist on the same topic within the process, the message may need to be copied (once) for the extra subscriber(s), since ownership cannot be exclusively transferred to more than one recipient — the exact copy/no-copy outcome depends on subscriber count and callback parameter type combinations.

### Verifying IPC Is Actually Active

There is no runtime error if IPC fails to engage — a misconfigured setup (e.g., nodes accidentally loaded into separate containers, or `use_intra_process_comms` left at its default `false`) silently falls back to standard DDS transport with no warning. Verification typically relies on:

- Confirming both nodes appear under the **same** `component_container` process via `ros2 component list`
- Profiling/benchmarking observed latency or CPU usage against the expected zero-copy baseline
- Instrumentation or logging inside the publisher/subscriber to confirm message pointer identity when both sides are under the developer's control

### IPC Eligibility Requirements Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">IPC Eligibility (svg_diagram)</text>
<rect x="140" y="40" width="360" height="45" class="box" />
<text x="155" y="60" class="txt">Component Container Process</text>
<text x="155" y="75" class="txt">(single OS process)</text>
<rect x="160" y="100" width="140" height="50" class="box" />
<text x="170" y="120" class="txt">PublisherComponent</text>
<text x="170" y="135" class="txt">use_intra_process</text>
<text x="170" y="148" class="txt">_comms(true)</text>
<rect x="340" y="100" width="140" height="50" class="box" />
<text x="350" y="120" class="txt">SubscriberComponent</text>
<text x="350" y="135" class="txt">use_intra_process</text>
<text x="350" y="148" class="txt">_comms(true)</text>
<line x1="300" y1="125" x2="340" y2="125" stroke="#38bdf8" />
<text x="305" y="118" class="txt">direct</text>
<rect x="20" y="180" width="600" height="35" class="box" />
<text x="30" y="203" class="txt">unique_ptr + std::move() -&gt; zero-copy hand-off to single subscriber</text>
<rect x="20" y="225" width="600" height="35" class="box" />
<text x="30" y="248" class="txt">Multiple subscribers -&gt; copy required for additional recipients</text>
<rect x="20" y="270" width="600" height="25" class="box" />
<text x="30" y="288" class="txt">Different process -&gt; standard DDS serialization, IPC does not apply</text>
</svg>

### rclpy and Intra-Process Communication

[Unverified] Intra-process communication as described above is primarily a documented and actively used `rclcpp` (C++) feature tied to `rclcpp_components`. Equivalent first-class support and idioms in `rclpy` are less standardized in common usage patterns, so any Python-side intra-process optimization claims should be verified directly against the current `rclpy` documentation for the target ROS2 distribution rather than assumed to mirror the C++ API one-to-one.

### Common Pitfalls

- Setting `use_intra_process_comms(true)` on only one of the two nodes (publisher or subscriber), silently falling back to standard DDS transport with no error
- Loading nodes intended to communicate via IPC into **separate** component container processes, which defeats the same-process requirement despite both having IPC enabled individually
- Publishing via `shared_ptr` when multiple subscribers exist and expecting automatic zero-copy for all of them — only exclusive-ownership `unique_ptr` transfer to a single recipient guarantees true zero-copy
- Assuming IPC eliminates all overhead — the intra-process manager still performs bookkeeping (subscription matching, queuing) even when serialization is skipped, so it is a significant but not zero-cost optimization
- Mixing composable-node and standalone-executable node deployment for what should be a tightly coupled, high-bandwidth pair, missing the IPC optimization opportunity entirely due to a packaging/deployment choice rather than an API limitation

[Inference] The precise conditions under which the intra-process manager chooses to copy versus directly hand off a message (interacting with QoS history depth, multiple subscription counts, and buffer management) are implementation details of the underlying `rclcpp` intra-process manager that have been refined across ROS2 releases, so exact zero-copy guarantees for a given topology should be confirmed against the specific ROS2 distribution's release notes rather than assumed to be stable across versions.

**Related Topics**

- Composable Nodes and `rclcpp_components` Plugin Architecture
- Component Containers and Dynamic Loading (`ros2 component`)
- QoS History Depth Interaction with Intra-Process Buffering
- Zero-Copy Transport via Loaned Messages (DDS-level, distinct from IPC)
- Launch File Composition Patterns for Component Containers
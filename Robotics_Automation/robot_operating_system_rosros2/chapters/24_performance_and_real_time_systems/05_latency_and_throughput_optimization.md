## Latency and Throughput Optimization

### Overview

Latency and throughput optimization in ROS 2 addresses two related but distinct performance metrics for robotic systems. Latency is the time delay between a message being published and being received/processed at a subscriber. Throughput is the volume of messages or data a system can move through the pipeline per unit time. Real-time robotic control loops (e.g., joint servoing, obstacle avoidance) are typically latency-sensitive, while perception pipelines (e.g., point cloud processing, camera streaming) are often throughput-sensitive. Optimizing one can sometimes degrade the other, so tuning requires understanding the application's dominant constraint.

### Key Points

- ROS 2 is built on DDS (Data Distribution Service), and most latency/throughput characteristics trace back to the DDS implementation (Fast DDS, Cyclone DDS, RTI Connext) and its QoS (Quality of Service) configuration.
- Latency sources include: serialization/deserialization overhead, DDS discovery and transport, executor scheduling, callback queuing, and middleware-level copies.
- Throughput bottlenecks typically arise from large message sizes, excessive copying, single-threaded executors, and network/transport saturation.
- Zero-copy transport (loaned messages) and intra-process communication can substantially reduce both latency and CPU overhead for large messages within a single process.

### QoS Tuning for Performance

QoS policies directly affect latency and throughput behavior:

- **Reliability**: `RELIABLE` guarantees delivery with acknowledgment/retransmission overhead, increasing worst-case latency. `BEST_EFFORT` reduces latency and overhead but permits message loss — preferred for high-frequency sensor streams like LiDAR or camera data.
- **History**: `KEEP_LAST` with a small depth bounds memory and avoids queue buildup; `KEEP_ALL` can cause unbounded latency under load.
- **Durability**: `VOLATILE` avoids the overhead of storing/replaying messages for late-joining subscribers; `TRANSIENT_LOCAL` adds bookkeeping cost.
- **Deadline and Liveliness**: Used to detect and react to missed publishing rates rather than directly improving latency, but misconfigured deadlines can trigger unnecessary QoS event callbacks that consume CPU.

```python
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy, DurabilityPolicy

sensor_qos = QoSProfile(
    reliability=ReliabilityPolicy.BEST_EFFORT,
    history=HistoryPolicy.KEEP_LAST,
    depth=1,
    durability=DurabilityPolicy.VOLATILE
)
```

A `depth=1` with `BEST_EFFORT` is a common pattern for high-rate sensor topics: it discards stale data instead of queuing it, which bounds latency at the cost of occasional drops.

### Executors and Callback Scheduling

The choice of executor governs how callbacks are scheduled and directly affects latency under concurrent load.

- **SingleThreadedExecutor**: Processes callbacks sequentially in one thread. Simple and deterministic but a long-running callback blocks all others, inflating latency for unrelated topics.
- **MultiThreadedExecutor**: Distributes callbacks across a thread pool, improving throughput for independent callback groups but introducing scheduling and synchronization overhead.
- **Callback Groups**: `MutuallyExclusiveCallbackGroup` serializes related callbacks (useful for shared-state safety); `ReentrantCallbackGroup` allows concurrent execution of the same callback, which can improve throughput for stateless, parallelizable work.
- **StaticSingleThreadedExecutor**: Avoids the dynamic entity-lookup overhead of the default executor by pre-building its data structures at startup, reducing per-spin latency. [Inference: the exact latency improvement is implementation- and workload-dependent and should be benchmarked for a given system.]

```mermaid
flowchart LR
    A[Publisher Node] -->|DDS Transport| B[Subscriber Callback Queue]
    B --> C{Executor Type}
    C -->|SingleThreaded| D[Sequential Processing]
    C -->|MultiThreaded| E[Parallel Callback Groups]
    D --> F[Higher tail latency<br/>under contention]
    E --> G[Higher throughput,<br/>added sync overhead]
```

### Intra-Process Communication and Zero-Copy

When publisher and subscriber exist in the same process (common with ROS 2 component composition), intra-process communication (IPC) bypasses the DDS network stack entirely, passing a pointer/message ownership directly between callbacks. This eliminates serialization and network transport latency almost entirely.

```cpp
rclcpp::NodeOptions options;
options.use_intra_process_comms(true);
auto node = std::make_shared<MyComponentNode>(options);
```

For cross-process, same-host communication, DDS implementations such as Cyclone DDS and Fast DDS support **loaned messages** (zero-copy), which use shared memory transport to avoid the copy from publisher to subscriber for large messages (e.g., images, point clouds). This requires:

1. A shared-memory-capable DDS vendor configuration (e.g., Fast DDS with SHM transport, or Cyclone DDS with Iceoryx).
2. Fixed-size or bounded message types (dynamically sized types complicate loan management).
3. Publisher/subscriber code using `publisher->borrow_loaned_message()` APIs where supported.

[Unverified: loaned message API maturity and default availability vary by ROS 2 distribution and DDS vendor version; consult the specific distribution's release notes before depending on it in production.]

### Serialization Overhead

Message (de)serialization is a measurable cost, especially for large or deeply nested message types. Options to reduce it:

- Prefer flat, primitive-heavy message definitions over deeply nested or variable-length structures where the application tolerates it.
- Use `rmw_fastrtps_cpp` or `rmw_cyclonedds_cpp` with CDR (Common Data Representation) — both are standard and roughly comparable in overhead for typical message sizes; benchmark for message-size-specific workloads.
- For extreme cases, custom `TypeAdapter` types (rclcpp) allow a user-defined in-memory type to be mapped directly to the ROS message wire format, skipping intermediate conversions.

### Real-Time Considerations

For deterministic latency (not just low average latency), ROS 2 supports integration with real-time operating patterns:

- **PREEMPT_RT kernel patch**: Applied to the Linux kernel to bound scheduling jitter for time-critical threads.
- **Thread priority and CPU affinity**: `sched_setscheduler` with `SCHED_FIFO` or `SCHED_RR`, combined with `pthread_setaffinity_np` or `taskset`, isolates control-loop threads from OS jitter and other process contention.
- **CPU isolation**: The `isolcpus` kernel boot parameter and `cset shield` reserve cores exclusively for real-time threads.
- **Avoiding dynamic memory allocation** in hot paths (control loop callbacks) prevents allocator-induced latency spikes; pre-allocate buffers and use fixed-capacity containers.

```mermaid
flowchart TD
    A[Real-Time Control Thread] --> B[SCHED_FIFO Priority]
    A --> C[CPU Affinity - Isolated Core]
    A --> D[Pre-allocated Memory Pool]
    B --> E[Bounded Scheduling Jitter]
    C --> E
    D --> E
    E --> F[Deterministic Latency]
```

### Measuring Latency and Throughput

Empirical measurement should precede optimization:

- `ros2 topic hz <topic>`: Measures publishing frequency (throughput proxy).
- `ros2 topic bw <topic>`: Measures bandwidth consumption.
- `ros2 topic delay <topic>`: Measures latency using message header timestamps (requires a populated `Header.stamp`).
- **`ros2_tracing` / LTTng**: Kernel- and userspace-level tracing for fine-grained latency breakdown across DDS, executor, and callback boundaries.
- Custom timestamping: Embedding a `builtin_interfaces/Time` stamp at message creation and comparing against `now()` at the subscriber callback gives an application-level round-trip or one-way latency figure.

```bash
ros2 topic hz /camera/image_raw
ros2 topic delay /camera/image_raw
```

### Network-Level Optimization

For multi-host systems:

- Use a dedicated network segment or VLAN for DDS traffic to avoid contention with unrelated traffic.
- Tune DDS discovery to avoid multicast storms on large networks; consider `ROS_DISCOVERY_SERVER` (a centralized discovery mode available in newer ROS 2 distributions) to replace default peer-to-peer discovery, reducing discovery-phase network overhead in large fleets.
- Adjust UDP socket buffer sizes (`net.core.rmem_max`, `net.core.wmem_max` on Linux) to avoid packet drops under high throughput.
- Set `ROS_DOMAIN_ID` distinctly per logical system to avoid cross-talk and unnecessary discovery traffic between unrelated robots on the same network.

### Example: Diagnosing a Latency Bottleneck

```mermaid
flowchart TD
    A[Symptom: High end-to-end latency] --> B{Measure with ros2 topic delay}
    B --> C{Latency spikes correlated with load?}
    C -->|Yes| D[Check executor type and<br/>callback group configuration]
    C -->|No, constant offset| E[Check QoS reliability<br/>and serialization cost]
    D --> F[Switch to MultiThreadedExecutor<br/>or ReentrantCallbackGroup]
    E --> G[Switch to BEST_EFFORT<br/>or enable intra-process/zero-copy]
    F --> H[Re-measure with ros2_tracing]
    G --> H
```

### Common Pitfalls

- Defaulting to `RELIABLE` + `KEEP_ALL` for high-frequency sensor topics, causing unbounded queue growth under transient subscriber slowness.
- Using a `SingleThreadedExecutor` for nodes with both a fast control-loop callback and a slow, blocking service callback in the same callback group.
- Ignoring `Header.stamp` population, making latency unmeasurable via standard tools.
- Assuming zero-copy is automatically active; it requires explicit configuration of both the DDS layer and message bounded-ness.

**Related Topics**

- DDS QoS Policies Deep Dive
- ROS 2 Executors and Callback Groups
- Real-Time Linux (PREEMPT_RT) Integration
- `ros2_tracing` and Performance Profiling
- Zero-Copy and Shared Memory Transport (Iceoryx)
- Multi-Robot Discovery Server Configuration
- Component Composition and Intra-Process Communication
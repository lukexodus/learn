## Zero Copy Transport and Memory Management

### Overview

Zero-copy transport in ROS2 eliminates redundant memory copies when passing messages between publishers and subscribers, particularly for large messages (images, point clouds) where serialization and copying dominate latency and CPU cost. Two complementary mechanisms achieve this: **intra-process communication** (same-process pub/sub sharing memory directly) and **loaned messages with shared-memory transport** (cross-process, via DDS shared-memory transports such as Iceoryx or Fast DDS's SHM transport).

### The Cost of Copying

**Key Points**

- A conventional publish involves: serializing the message into a byte buffer, copying it into the DDS send queue, transmitting (via loopback socket or shared memory), then deserializing into a new message object on the subscriber side — at minimum two copies plus a serialization/deserialization pass.
- For a 1920x1080 RGB image (~6.2 MB), this copy-and-serialize overhead can dominate end-to-end latency, especially at high publish rates, since the per-message copy cost scales with message size rather than remaining constant.

### Intra-Process Communication (IPC)

When publisher and subscriber exist in the same process (e.g., composed into the same `rclcpp::Component` container), ROS2 can bypass DDS serialization entirely and pass a pointer to the message.

**Enabling intra-process comms**

```cpp
rclcpp::NodeOptions options;
options.use_intra_process_comms(true);
auto node = std::make_shared<rclcpp::Node>("my_node", options);
```

**Publishing with a unique_ptr to enable move semantics**

```cpp
auto msg = std::make_unique<sensor_msgs::msg::Image>();
// ... populate msg ...
publisher_->publish(std::move(msg));
```

**Key Points**

- Passing `std::move(msg)` allows the middleware to transfer ownership of the message object directly to a single subscriber without copying, when there is exactly one subscriber taking ownership.
- If multiple subscribers exist on the same intra-process topic, the message is copied for all but (at most) one recipient, since only one can take exclusive ownership of the original object.
- Intra-process comms require composing nodes into the same process (via `rclcpp_components` or a manually constructed executor with multiple nodes), which is an architectural decision made at deployment/launch time rather than a per-message toggle in isolation.

### Cross-Process Zero-Copy: Loaned Messages

For nodes in separate processes, `rclcpp` supports **loaned messages**, where the middleware pre-allocates message memory in a shared-memory region and the publisher writes directly into that region, avoiding a serialize-then-copy step.

**Publishing with a loaned message**

```cpp
auto loaned_msg = publisher_->borrow_loaned_message();
loaned_msg.get().data = compute_sensor_data();
publisher_->publish(std::move(loaned_msg));
```

**Key Points**

- Loaned messages require both the RMW implementation and the underlying DDS vendor to support the loaning API; not all RMW/DDS combinations do. Checking availability at runtime:

```cpp
if (publisher_->can_loan_messages()) {
    // use loaned message path
}
```

- The message type must typically be a "plain old data" (POD)-compatible / bounded type for zero-copy to apply cleanly; messages with unbounded sequences (e.g., variable-length strings/arrays) may not be fully loanable depending on the RMW implementation. [Inference — exact type constraints are RMW-implementation-specific; verify against the active RMW's documentation before relying on loaning for a given message type.]

### Shared-Memory DDS Transports

**Eclipse iceoryx (via rmw_cyclonedds or rmw_iceoryx)**

Iceoryx provides a true zero-copy shared-memory transport underneath DDS, using a shared-memory pool managed by a central broker (`RouDi`) rather than per-message socket transmission.

**Setup**

```bash
sudo apt install ros-<distro>-rmw-cyclonedds-cpp iceoryx-posh
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
```

**Starting the Iceoryx daemon**

```bash
iox-roudi &
```

**Cyclone DDS configuration for shared memory** (`cyclonedds.xml`)

```xml
<CycloneDDS>
  <Domain>
    <SharedMemory>
      <Enable>true</Enable>
    </SharedMemory>
  </Domain>
</CycloneDDS>
```

```bash
export CYCLONEDDS_URI=file:///path/to/cyclonedds.xml
```

**Fast DDS SHM transport**

Fast DDS includes a built-in shared-memory transport descriptor that can be enabled via an XML profile without requiring a separate daemon:

```xml
<transport_descriptors>
  <transport_descriptor>
    <transport_id>shm_transport</transport_id>
    <type>SHM</type>
  </transport_descriptor>
</transport_descriptors>
```

### Data Flow Comparison

```mermaid
flowchart TD
    subgraph Conventional
    A1[Publisher] -->|serialize| A2[Copy to Socket Buffer]
    A2 -->|transmit| A3[Copy to Receive Buffer]
    A3 -->|deserialize| A4[Subscriber Copy]
    end
    subgraph Zero-Copy Shared Memory
    B1[Publisher] -->|write directly| B2[Shared Memory Region]
    B2 -->|pointer handoff| B3[Subscriber reads in place]
    end
```

### Measuring the Improvement

Comparing latency with `ros2_tracing` publish-to-callback measurements or a simple round-trip benchmark node is the standard way to validate zero-copy configuration is actually active, since misconfiguration commonly falls back silently to conventional transport.

```bash
ros2 topic hz /large_image_topic
ros2 topic bw /large_image_topic
```

A configuration achieving genuine zero-copy typically shows bandwidth (`ros2 topic bw`) reporting the raw message size while CPU usage for the publish/subscribe path remains flat regardless of message size, in contrast to conventional transport where CPU cost scales with message size due to the copy/serialize steps.

### Common Pitfalls

- **Assuming zero-copy is automatic**: Enabling `use_intra_process_comms(true)` or a shared-memory RMW does not guarantee zero-copy for every message; passing a message by shared reference (not `unique_ptr`) or having multiple subscribers can silently fall back to copying.
- **Iceoryx RouDi not running**: If `iox-roudi` isn't started before the ROS2 nodes, `rmw_cyclonedds_cpp` with shared memory enabled will typically fail to establish shared-memory transport and may fall back to network transport or fail node startup, depending on configuration. [Unverified — exact fallback behavior varies by RMW/Cyclone DDS version.]
- **Mixing intra-process and inter-process subscribers on the same topic**: Since only one intra-process subscriber can receive the moved (non-copied) message, applications expecting uniform zero-copy behavior across all subscribers may be surprised when some subscribers still incur a copy.
- **Message type incompatibility with loaning**: Attempting to loan a message type containing unbounded sequences on an RMW that doesn't support it will silently fall back to standard allocation without necessarily raising an error, depending on implementation. [Inference — verify against the specific RMW's release notes for the message types actually loanable.]

### Related Topics

- ROS2 Executors and Callback Groups (composition and node containers)
- QoS Profiles and Compatibility in ROS2
- ros2_tracing and Performance Analysis
- Real Time Operating System Considerations
- DDS Vendor Comparison (Fast DDS, Cyclone DDS, Connext)
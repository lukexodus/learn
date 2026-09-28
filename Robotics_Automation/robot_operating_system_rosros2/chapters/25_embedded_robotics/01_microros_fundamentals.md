## micro-ROS Fundamentals


### Overview

micro-ROS extends the ROS 2 ecosystem to microcontrollers (MCUs) with kilobytes of RAM and no general-purpose operating system. It preserves the ROS 2 programming model — nodes, publishers, subscribers, services, actions, parameters — while adapting the middleware stack to run within the memory, processing, and real-time constraints of embedded hardware. It is designed for devices like motor controllers, IMU boards, and sensor nodes that need to participate as first-class ROS 2 graph members rather than being bridged through a serial protocol translator.

### Architecture

micro-ROS is not a shrunk-down ROS 2 build; it replaces or adapts several layers of the standard stack:

- **micro-ROS Client**: The application-facing API layer (`rclc`), a C API built on top of `rcl` (the same core client library layer ROS 2 itself uses), providing a lighter-weight alternative to `rclcpp`/`rclpy` for resource-constrained targets.
- **micro-XRCE-DDS Client**: Runs on the microcontroller. Implements the OMG DDS-XRCE (DDS for eXtremely Resource Constrained Environments) protocol, a lightweight proxy protocol standardized by the Object Management Group specifically for constrained devices.
- **micro-XRCE-DDS Agent**: Runs on a more capable host (a Linux SBC, a PC, or even a microprocessor-class device) with a full DDS implementation. It acts as a proxy, translating XRCE-DDS messages from the client into standard DDS traffic on the regular ROS 2 network.
- **Transport layer**: Serial (UART), UDP, TCP, or CAN-FD connect the client to the agent, depending on hardware capability.

```mermaid
flowchart LR
    subgraph MCU[Microcontroller]
        A[Application Code] --> B[rclc API]
        B --> C[micro-ROS Client<br/>rcl + micro-XRCE-DDS Client]
    end
    subgraph HOST[Host / SBC]
        D[micro-XRCE-DDS Agent] --> E[Standard DDS Middleware]
        E --> F[ROS 2 Graph]
    end
    C -->|Serial / UDP / TCP / CAN-FD| D
```

This agent-client architecture means the microcontroller never runs a full DDS stack directly; the agent does the heavy lifting (discovery, QoS enforcement, serialization to standard DDS) on its behalf, then exposes the microcontroller's topics/services as ordinary ROS 2 entities to the rest of the graph.

### Key Points

- micro-ROS nodes appear in `ros2 node list` and their topics in `ros2 topic list` exactly like any other ROS 2 node, once the agent is bridging them — the rest of the graph is unaware it's talking to an MCU.
- Supported platforms include ARM Cortex-M-based boards (e.g., STM32, NXP, ESP32 in some configurations) through integration with **FreeRTOS**, **Zephyr**, or vendor-specific RTOS/HAL layers via a "micro-ROS component" per platform.
- Memory usage is configurable and static-allocation-friendly: `rclc` and the underlying `micro-XRCE-DDS` client are designed to avoid dynamic memory allocation after initialization, which is critical on MCUs without heap fragmentation tolerance.
- micro-ROS supports a subset of standard ROS 2 message types and interfaces; custom message packages can be cross-compiled for the target, subject to memory constraints.

### rclc Executor

Unlike `rclcpp`'s executor model, `rclc` provides an explicit, statically-configured executor suited to embedded determinism:

```c
rclc_executor_t executor;
rclc_executor_init(&executor, &support.context, num_handles, &allocator);
rclc_executor_add_subscription(&executor, &subscriber, &msg, &subscription_callback, ON_NEW_DATA);
rclc_executor_add_timer(&executor, &timer);

while (1) {
    rclc_executor_spin_some(&executor, RCL_MS_TO_NS(100));
}
```

The number of handles (subscriptions, timers, services) is fixed at initialization time, and `spin_some` is typically called from a bounded loop or RTOS task rather than an unbounded `spin()`, giving predictable per-iteration timing suited to real-time embedded loops.

### Publisher/Subscriber Example

```c
#include <rcl/rcl.h>
#include <rclc/rclc.h>
#include <rclc/executor.h>
#include <std_msgs/msg/int32.h>

rcl_publisher_t publisher;
std_msgs__msg__Int32 msg;

void timer_callback(rcl_timer_t *timer, int64_t last_call_time) {
    msg.data++;
    rcl_publish(&publisher, &msg, NULL);
}

void app_main(void) {
    rcl_allocator_t allocator = rcl_get_default_allocator();
    rclc_support_t support;
    rclc_support_init(&support, 0, NULL, &allocator);

    rcl_node_t node;
    rclc_node_init_default(&node, "micro_ros_publisher", "", &support);

    rclc_publisher_init_default(
        &publisher, &node,
        ROSIDL_GET_MSG_TYPE_SUPPORT(std_msgs, msg, Int32),
        "micro_ros_topic");

    rcl_timer_t timer;
    rclc_timer_init_default(&timer, &support, RCL_MS_TO_NS(1000), timer_callback);

    rclc_executor_t executor;
    rclc_executor_init(&executor, &support.context, 1, &allocator);
    rclc_executor_add_timer(&executor, &timer);

    while (1) {
        rclc_executor_spin_some(&executor, RCL_MS_TO_NS(100));
    }
}
```

### Setting Up the Agent

The agent runs on the host machine and is typically launched via a Docker image or built from source:

```bash
docker run -it --rm --net=host microros/micro-ros-agent:jazzy serial --dev /dev/ttyUSB0 -b 115200
```

Or over UDP for network-connected boards (e.g., ESP32 with Wi-Fi):

```bash
docker run -it --rm --net=host microros/micro-ros-agent:jazzy udp4 --port 8888
```

Once connected, the agent creates a session with the client and mirrors its entities into the DDS domain, after which standard ROS 2 CLI tools (`ros2 topic echo`, `ros2 topic list`) observe the microcontroller's publications directly.

### Build Systems and SDK Integration

- **micro_ros_setup**: A ROS 2 package providing colcon-integrated workflows to build the micro-ROS firmware library for a target platform and generate a cross-compiled static library consumable by the MCU's own build system (PlatformIO, STM32CubeIDE, ESP-IDF, Zephyr's `west`).
- **micro_ros_platformio**: A PlatformIO library wrapper allowing micro-ROS to be added as a dependency in a standard PlatformIO `platformio.ini` project, simplifying the ESP32/Arduino-class workflow.
- **Zephyr integration**: micro-ROS ships as a Zephyr module, integrable via `west` manifests, aligning with Zephyr's own static-configuration philosophy.

### QoS and Reliability on Constrained Transports

DDS-XRCE supports a "best-effort" and "reliable" stream distinction similar to standard DDS QoS, but reliability comes at a proportionally higher cost on low-bandwidth transports like UART:

- Reliable streams on serial transport add retransmission and acknowledgment overhead, which can dominate available bandwidth at typical UART baud rates (115200–921600 bps).
- Best-effort streams are preferred for high-rate telemetry (IMU, encoder ticks) where occasional loss is tolerable.
- [Inference: exact throughput ceilings depend on baud rate, message size, and MCU clock speed, and should be benchmarked per deployment rather than assumed from generic figures.]

### Time Synchronization

Because the microcontroller typically lacks a reliable real-time clock, micro-ROS provides a time synchronization mechanism between client and agent (`rmw_uros_sync_session`), aligning the MCU's epoch time with the host's ROS time so that published message timestamps are meaningful within the broader ROS 2 graph.

```c
rmw_uros_sync_session(1000);  // synchronize with 1000ms timeout
int64_t time_ms = rmw_uros_epoch_millis();
```

### Common Pitfalls

- Attempting to use dynamically-sized message types (e.g., `std_msgs/String` with unbounded length, or arrays) without accounting for the static memory allocation model — these require careful buffer sizing or bounded array configuration at code generation time.
- Exceeding the fixed handle count passed to `rclc_executor_init`, which silently fails to register additional entities rather than growing dynamically.
- Running the agent and client with mismatched micro-ROS distribution versions (the client firmware and agent should track the same ROS 2 distribution release, e.g., both built against Jazzy).
- Underestimating serial transport bandwidth limits when publishing large or high-frequency messages, leading to session timeouts or dropped reliable-stream retransmissions.

**Related Topics**

- DDS-XRCE Protocol Specification
- `rclc` Executor and Static Memory Patterns
- FreeRTOS and Zephyr Integration for ROS 2
- Real-Time Control Loops on Microcontrollers
- Cross-Compilation Workflows for Embedded ROS 2
- Time Synchronization in Distributed Robotic Systems
- Serial and CAN-FD Transport Configuration
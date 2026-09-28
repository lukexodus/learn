## Running ROS2 on Microcontrollers


### Overview

Standard ROS 2 (`rclcpp`/`rclpy` on top of a full DDS implementation) assumes a general-purpose OS (Linux, sometimes Windows/macOS) with megabytes of RAM, dynamic memory allocation, and POSIX networking. Microcontrollers (MCUs) — devices with kilobytes to low megabytes of RAM, no MMU, and often no OS or only an RTOS — cannot host this stack directly. Running ROS 2 functionality on microcontrollers therefore means one of two approaches: adapting the ROS 2 client library stack itself to run natively on the MCU (the micro-ROS approach), or bridging a non-ROS microcontroller application to the ROS 2 graph via a serial/network protocol translated on a host computer. This item covers both approaches and the practical tradeoffs between them.

### Why Standard ROS 2 Doesn't Fit

- **Memory**: Full DDS implementations (Fast DDS, Cyclone DDS) allocate dynamically for discovery, message buffers, and history caches — often requiring several megabytes, well beyond typical MCU RAM (32 KB–512 KB class devices).
- **OS dependency**: `rcl`/`rclcpp` rely on POSIX threading, sockets, and dynamic library loading, none of which exist on bare-metal or minimal RTOS environments.
- **Real-time determinism**: Standard DDS discovery and reliability protocols are not designed for hard real-time, bounded-jitter execution on single-core, low-clock-speed MCUs.
- **Power constraints**: Battery-powered embedded nodes often need aggressive sleep/wake cycling incompatible with an always-on DDS participant.

### Approach 1: micro-ROS (Native Stack on MCU)

micro-ROS adapts the ROS 2 client library layer (`rcl`) with a lightweight C API (`rclc`) and replaces the DDS middleware with the DDS-XRCE (eXtremely Resource Constrained Environments) protocol, an OMG standard designed for this exact class of device. A host-side agent process translates XRCE-DDS traffic into standard DDS, making the MCU appear as a normal participant in the ROS 2 graph.

```mermaid
flowchart LR
    subgraph MCU[Microcontroller]
        A[User Application] --> B[rclc API]
        B --> C[micro-XRCE-DDS Client]
    end
    subgraph Host[Host Computer / SBC]
        D[micro-XRCE-DDS Agent] --> E[Standard DDS / ROS 2 Graph]
    end
    C -->|Serial/UDP/TCP/CAN-FD| D
```

Key characteristics:

- Nodes, topics, services, and parameters behave like standard ROS 2 entities from the graph's perspective.
- Requires an RTOS or HAL integration layer (FreeRTOS, Zephyr, ESP-IDF, or vendor SDKs) to provide timing and I/O primitives.
- Uses static memory allocation patterns to avoid heap fragmentation on constrained targets.
- Requires a persistent connection (serial, UDP, TCP, or CAN-FD) to a running agent process; without the agent, the MCU has no DDS presence.

This is the standard, actively maintained path for "real" ROS 2 participation from an MCU and is the approach documented under the formal micro-ROS project umbrella.

### Approach 2: Bridge/Gateway Pattern (Non-ROS Firmware + Translator)

An alternative — often used before micro-ROS matured, and still common for simple sensor/actuator boards — runs plain, non-ROS firmware on the MCU (Arduino-style loop, bare HAL code, or vendor SDK) that communicates over a simple serial or network protocol. A separate ROS 2 node on a host computer parses that protocol and republishes the data as ROS 2 topics/services.

```mermaid
flowchart LR
    A[MCU Firmware<br/>Custom Serial Protocol] -->|UART/USB| B[Host-Side ROS 2 Node<br/>Protocol Parser]
    B --> C[Standard ROS 2 Topics/Services]
```

Common implementations:

- Custom framed serial protocols (e.g., start byte + length + payload + checksum) parsed with `pyserial` or a C++ serial library in a dedicated bridge node.
- `rosserial` (ROS 1 era) — largely superseded by micro-ROS in ROS 2 and not actively maintained for ROS 2 targets; mentioned here for historical/migration context only.
- Protocols like MAVLink, bridged via `mavros`, for flight-controller-class MCUs (e.g., Pixhawk/ArduPilot/PX4 boards) where the controller already speaks a well-established protocol.

Tradeoffs versus micro-ROS: simpler firmware (no ROS 2 build system on the MCU), but loses native QoS semantics, requires hand-written translation code, and does not expose the MCU as a first-class, independently-introspectable ROS 2 node — the bridge node is the only thing the graph sees.

### Choosing Between Approaches

| Factor | micro-ROS | Bridge/Gateway |
| --- | --- | --- |
| MCU exposed as native ROS 2 node | Yes | No (bridge node proxies it) |
| Firmware complexity | Higher (ROS 2 build integration) | Lower (custom protocol only) |
| QoS control at the MCU | Native DDS-XRCE QoS | None; bridge node decides |
| Best fit | New designs, tight ROS 2 integration | Legacy firmware, simple sensors, existing protocols (MAVLink) |
| Maintenance status | Actively developed | Ecosystem-dependent; `rosserial` deprecated for ROS 2 |

### Toolchain and Build Integration (micro-ROS path)

- **micro_ros_setup**: ROS 2/colcon package that builds the micro-ROS firmware library against a target board definition and produces a static library for the MCU toolchain to link.
- **PlatformIO**: `micro_ros_platformio` integrates micro-ROS as a library dependency for ESP32/Arduino-class boards via a standard `platformio.ini`.
- **Zephyr**: micro-ROS ships as a `west`-manageable Zephyr module for boards already using the Zephyr RTOS.
- **Vendor SDKs**: STM32CubeIDE, ESP-IDF, and similar SDKs can incorporate the micro-ROS static library directly into an existing embedded project structure.

### Minimal micro-ROS Firmware Skeleton

```c
#include <rcl/rcl.h>
#include <rclc/rclc.h>
#include <rclc/executor.h>

void app_main(void) {
    rcl_allocator_t allocator = rcl_get_default_allocator();
    rclc_support_t support;
    rclc_support_init(&support, 0, NULL, &allocator);

    rcl_node_t node;
    rclc_node_init_default(&node, "mcu_node", "", &support);

    // Register publishers, subscriptions, timers here

    rclc_executor_t executor;
    rclc_executor_init(&executor, &support.context, 1, &allocator);

    while (1) {
        rclc_executor_spin_some(&executor, RCL_MS_TO_NS(100));
    }
}
```

### Transport Selection

| Transport | Typical Use Case | Notes |
| --- | --- | --- |
| UART/Serial | USB-tethered boards (ESP32, STM32 dev boards) | Simple, widely supported; bandwidth-limited |
| UDP/TCP | Wi-Fi-enabled MCUs (ESP32) | Enables wireless nodes; subject to network reliability |
| CAN-FD | Automotive/industrial actuator networks | Deterministic, multi-drop; requires CAN-FD capable hardware |

### Real-Time and Resource Constraints

- Firmware loops should avoid blocking calls and unbounded-time operations inside executor callbacks to preserve control-loop timing.
- Static allocation (fixed-size message buffers, bounded arrays) is preferred over heap allocation to avoid fragmentation on long-running embedded deployments.
- Interrupt service routines (ISRs) should hand off data to the main loop/executor via lock-free queues or RTOS primitives rather than calling ROS 2 client functions directly from interrupt context. [Inference: calling rcl-layer functions from ISR context is generally unsafe across RTOS integrations, though exact behavior depends on the specific RTOS and HAL used.]

### Common Pitfalls

- Assuming any MCU can run "full" ROS 2 — the micro-ROS agent/client split is required rather than compiling `rclcpp` for bare metal.
- Choosing `rosserial`-style bridges for new ROS 2 designs when micro-ROS is the actively maintained path with native QoS support.
- Underestimating flash/RAM budget: even micro-ROS's reduced footprint must be validated against a specific MCU's available memory, especially with multiple publishers/subscribers and custom message types.
- Neglecting agent-client version alignment, since micro-ROS client firmware and the host agent should be built against the same ROS 2 distribution.

**Related Topics**

- micro-ROS Fundamentals
- DDS-XRCE Protocol and Agent-Client Model
- FreeRTOS and Zephyr RTOS Integration
- MAVLink and `mavros` Bridging
- Real-Time Constraints in Embedded Control Loops
- Custom Serial Protocol Design for Robotics
- Cross-Compilation and Embedded Build Systems
## micro-ROS for Microcontroller Integration


### Overview

micro-ROS extends the ROS2 client library stack down to resource-constrained microcontrollers (MCUs) — devices with kilobytes of RAM and no general-purpose OS — by replacing the standard DDS middleware with a lightweight client-server protocol and constraining memory allocation to static, precompiled pools. It allows an MCU running FreeRTOS, Zephyr, or NuttX to participate as a first-class ROS2 node: publishing, subscribing, offering services, and using actions, indistinguishable at the graph level from a full Linux-based node. micro-ROS supports three popular open-source real-time operating systems (RTOS): FreeRTOS, Zephyr, and NuttX, and can be ported to any RTOS that comes with a POSIX interface. [micro-ROS](https://micro.vulcanexus.org/docs/overview/features/)

### Why Standard ROS2 Middleware Doesn't Fit MCUs

Standard ROS2 relies on a full DDS implementation (Fast DDS, Cyclone DDS, etc.) for discovery, QoS negotiation, and data distribution — a stack that assumes megabytes of RAM, dynamic heap allocation, and often a POSIX-complete OS. These assumptions don't hold on typical MCU targets (Cortex-M class chips with tens to a few hundred KB of RAM). micro-ROS addresses this by substituting a purpose-built micro-DDS protocol and disallowing runtime heap growth after initialization.

### Architecture: Client–Agent Model

```mermaid
flowchart LR
    subgraph MCU["Microcontroller (XRCE Client)"]
        APP[User Application] --> RCLC[rclc]
        RCLC --> RCL[rcl]
        RCL --> RMW[rmw_microxrcedds]
        RMW --> XRCEC[Micro XRCE-DDS Client]
    end
    XRCEC <==Serial / UDP / TCP==> AGENT
    subgraph Host["Linux Host (XRCE Agent)"]
        AGENT[micro-ROS Agent] --> DDS[Full DDS Global Data Space]
    end
    DDS --> N1[Standard ROS2 Node]
    DDS --> N2[Standard ROS2 Node]
```

**Key Points**

- The MCU runs an **XRCE Client**; a separate, more capable host (Linux SBC, Raspberry Pi, PC) runs the **micro-ROS Agent**, which acts as a proxy/gateway connecting low-resource devices to a server, called the XRCE Agent, which acts on behalf of its clients in the DDS Global-Data-Space [GitHub](https://github.com/micro-ROS/micro-ros.github.io/blob/master/_docs/concepts/middleware/Micro_XRCE-DDS/index.md)
- The underlying wire protocol, eProsima Micro XRCE-DDS, implements the OMG DDS-XRCE standard, giving resource-constrained devices access to the DDS Global-Data-Space without running DDS locally [GitHub](https://github.com/micro-ROS/micro-ros.github.io/blob/master/_docs/concepts/middleware/Micro_XRCE-DDS/index.md)
- From the perspective of any full-stack ROS2 node, topics/services/actions exposed by an MCU client are indistinguishable from those of any other node — the Agent transparently bridges the two protocol domains

### Client Library Stack on the MCU

```mermaid
flowchart TD
    A[rclc — C Client Library] --> B[rcl — ROS Client Library core]
    B --> C[rmw_microxrcedds — RMW implementation]
    C --> D[Micro XRCE-DDS Client + Micro-CDR serialization]
```

**Key Points**

- The client API of micro-ROS, written in C, is based on the standard ROS2 Client Support Library (rcl) plus rclc, a set of extensions and convenience functions optimized for MCUs, and after an initialization phase can run without any dynamic memory allocations [micro-ROS](https://micro.vulcanexus.org/docs/overview/features/)
- rclc additionally provides execution mechanisms for implementing well-proven scheduling patterns from embedded systems engineering — notably the **executor**, which polls timers, subscriptions, and services in a single-threaded, deterministic loop suited to bare-metal/RTOS scheduling [micro-ROS](https://micro.vulcanexus.org/docs/overview/features/)
- rmw_microxrcedds wraps eProsima's Micro XRCE-DDS client to communicate with the DDS world, defining the same middleware abstraction interface (written in C) used by upper layers of the ROS2 stack [GitHub](https://github.com/micro-ROS/rmw_microxrcedds)

### Static Memory Model

MCU targets cannot tolerate unbounded heap growth or fragmentation over long uptimes, so micro-ROS resolves all major entity counts at compile time.

**Key Points**

- micro-ROS prioritizes static memory over dynamic memory to optimize the memory footprint of applications, at the cost of a precompile tuning step the developer must perform [GitHub](https://github.com/micro-ROS/micro-ROS.github.io/blob/master/_docs/tutorials/advanced/microxrcedds_rmw_configuration/index.md)
- This RMW implementation tries to fully rely on static memory allocations, which leads to an upper bound on allocations configured by the user before the build process [GitHub](https://github.com/micro-ROS/rmw_microxrcedds)
- rmw_microxrcedds manages memory via independent memory pools for each kind of rcl/rclc entity, sized through CMake flags — for example, a flag controlling the pool size for the publisher entity type [GitHub](https://github.com/micro-ROS/micro-ROS.github.io/blob/master/_docs/tutorials/advanced/microxrcedds_rmw_configuration/index.md)

Representative CMake/`colcon.meta` configuration flags include settings for the maximum number of Micro XRCE-DDS sessions, maximum number of nodes, maximum number of topic publishers, maximum number of topic subscriptions, maximum number of service servers, maximum number of service clients, and maximum number of topics for an application: [GitHub](https://github.com/micro-ROS/rmw_microxrcedds)

```yaml
# colcon.meta (excerpt)
{
  "names": {
    "rmw_microxrcedds": {
      "cmake-args": [
        "-DRMW_UXRCE_MAX_NODES=1",
        "-DRMW_UXRCE_MAX_PUBLISHERS=5",
        "-DRMW_UXRCE_MAX_SUBSCRIPTIONS=5",
        "-DRMW_UXRCE_MAX_SERVICE_SERVERS=1",
        "-DRMW_UXRCE_MAX_SERVICE_CLIENTS=1",
        "-DRMW_UXRCE_MAX_TOPICS=-1",
        "-DRMW_UXRCE_TRANSPORT=udp"
      ]
    }
  }
}
```

`RMW_UXRCE_MAX_TOPICS=-1` triggers the derived default noted in the RMW documentation, where the topic pool size is computed from publisher and subscription counts rather than set independently.

### Transport Options

In contrast to IoT middleware such as MQTT or CoAP, which are bound to a single transport layer, XRCE supports multiple transport protocols natively; the latest version of Micro XRCE-DDS supports UDP, TCP, and a custom Serial transport protocol. The middleware additionally comes with built-in support for serial transports, UDP over Ethernet, Wi-Fi, 6LoWPAN, and Bluetooth. [GitHub](https://github.com/micro-ROS/micro-ros.github.io/blob/master/_docs/concepts/middleware/Micro_XRCE-DDS/index.md)[micro-ROS](https://micro.vulcanexus.org/docs/overview/features/)

**Key Points**

- Serial (UART) is the typical choice for MCU-to-single-host setups (e.g., an STM32 or ESP32 connected via USB-serial to a companion computer)
- UDP/TCP suit MCUs with network connectivity (Wi-Fi-enabled boards, Ethernet-attached industrial controllers)
- Micro XRCE-DDS exposes a transport interface for both Agent and Client, allowing custom transports to be implemented straightforwardly, which makes porting to new platforms and adding new transports a seamless task [GitHub](https://github.com/micro-ROS/micro-ros.github.io/blob/master/_docs/concepts/middleware/Micro_XRCE-DDS/index.md)

### Minimal micro-ROS Application (C, rclc)

```c
#include <rcl/rcl.h>
#include <rclc/rclc.h>
#include <rclc/executor.h>
#include <std_msgs/msg/int32.h>

rcl_publisher_t publisher;
std_msgs__msg__Int32 msg;

void timer_callback(rcl_timer_t * timer, int64_t last_call_time)
{
    (void) last_call_time;
    if (timer != NULL) {
        msg.data++;
        rcl_publish(&publisher, &msg, NULL);
    }
}

int main(void)
{
    rcl_allocator_t allocator = rcl_get_default_allocator();
    rclc_support_t support;
    rclc_support_init(&support, 0, NULL, &allocator);

    rcl_node_t node;
    rclc_node_init_default(&node, "mcu_node", "", &support);

    rclc_publisher_init_default(
        &publisher, &node,
        ROSIDL_GET_MSG_TYPE_SUPPORT(std_msgs, msg, Int32),
        "mcu_counter");

    rcl_timer_t timer;
    const unsigned int timer_period_ms = 1000;
    rclc_timer_init_default(
        &timer, &support, RCL_MS_TO_NS(timer_period_ms), timer_callback);

    rclc_executor_t executor;
    rclc_executor_init(&executor, &support.context, 1, &allocator);
    rclc_executor_add_timer(&executor, &timer);

    msg.data = 0;
    while (true) {
        rclc_executor_spin_some(&executor, RCL_MS_TO_NS(100));
    }
}
```

**Key Points**

- `rclc_support_init` replaces `rclc_init`/`rclc_context` boilerplate found in later API revisions; exact function names are version-dependent across micro-ROS releases
- `rclc_executor_spin_some` performs one polling pass with a timeout, appropriate for cooperative scheduling inside an RTOS task rather than `rclc_executor_spin`'s blocking loop
- All entities (`publisher`, `timer`, `executor`) are stack/static-allocated handles bound to preallocated pools sized by the RMW build flags above

### Agent Deployment (Host Side)

```bash
# Install and run the micro-ROS Agent (Docker, standard method)
docker run -it --rm -v /dev:/dev --privileged \
  microros/micro-ros-agent:humble serial --dev /dev/ttyUSB0 -b 115200

# UDP variant
docker run -it --rm --net=host \
  microros/micro-ros-agent:humble udp4 --port 8888
```

```bash
# Building the Agent from source in a colcon workspace
mkdir -p microros_ws/src
cd microros_ws
git clone -b humble https://github.com/micro-ROS/micro-ROS-Agent src/micro-ROS-Agent
git clone -b humble https://github.com/micro-ROS/micro_ros_msgs src/micro_ros_msgs
rosdep install --from-paths src --ignore-src -y
colcon build
source install/setup.bash
ros2 run micro_ros_agent micro_ros_agent serial --dev /dev/ttyUSB0
```

### Firmware Integration Paths

**Key Points**

- **micro_ros_platformio**: PlatformIO library integration, common for ESP32/Arduino-class boards, bundling rclc + rmw_microxrcedds prebuilt for the target
- **micro_ros_espidf_component**: ESP-IDF component wrapping the same stack for ESP32 native builds — this integration has historically required careful version alignment between IDF and the bundled Micro-CDR/XRCE-DDS-Client libraries, as build failures from mismatched serialization library versions are a recurring issue reported against this component
- **Zephyr module**: native Zephyr module integration for Zephyr-based targets (Nordic, STM32 via Zephyr HAL)
- **FreeRTOS-based vendor SDKs** (STM32Cube, NXP MCUXpresso): micro-ROS is built as a static library linked against the vendor's FreeRTOS port, with the transport layer implemented against the vendor's HAL for UART/Ethernet

### System Composition Example

```mermaid
flowchart LR
    MCU1["STM32: motor encoder + IMU driver (micro-ROS, serial)"] --> Agent
    MCU2["ESP32: LED/servo controller (micro-ROS, UDP)"] --> Agent
    Agent["micro-ROS Agent (Raspberry Pi)"] --> DDS[DDS Global Data Space]
    DDS --> Nav[Nav2 stack]
    DDS --> Ctrl[ros2_control managers]
```

**Key Points**

- A common pattern places sensor/actuator drivers directly on MCUs close to the hardware (reducing wiring complexity and offloading low-level timing from the main compute unit), while higher-level planning/control nodes run on a companion computer
- Multiple MCUs can connect to a single Agent simultaneously over independent transports (one serial, one UDP), each appearing as distinct nodes in the same ROS2 graph
- QoS on micro-ROS topics is more constrained than full DDS QoS — reliability and history depth are typically limited by the small buffer sizes configured in the static memory pools, so best-effort, shallow-history profiles are standard for high-rate sensor topics originating from MCU clients [Inference]

### Distribution Compatibility Considerations

**Key Points**

- micro-ROS release branches track ROS2 distribution names (foxy, galactic, humble, etc.), and the Agent, client libraries, and firmware integration must be built against matching branches — mismatched distro branches between Agent and Client are a common source of discovery or serialization failures
- Because the static memory pool sizes are baked in at MCU firmware compile time, any change to topic/service/action counts in the application requires a firmware rebuild and reflash, unlike a standard ROS2 node where such changes only require a package rebuild

---

**Related Topics**

- ros2_control hardware interfaces and their interaction with micro-ROS-based actuator nodes
- rclc executor scheduling patterns (semantics of `spin_some` vs. callback-triggered execution) for real-time determinism
- QoS profile constraints under DDS-XRCE compared to full RTPS/DDS
- Cross-compilation toolchains and CI for embedded ROS2 firmware
- Time synchronization between Agent and Client clocks for sensor timestamp accuracy
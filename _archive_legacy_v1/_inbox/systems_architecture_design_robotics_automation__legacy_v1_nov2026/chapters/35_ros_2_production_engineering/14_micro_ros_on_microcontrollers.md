## Micro ROS on Microcontrollers


### Overview

**micro-ROS** brings the ROS 2 programming model (nodes, publishers, subscriptions, services, timers, parameters, lifecycle) to resource-constrained microcontrollers (MCUs) running a real-time operating system (RTOS) or bare metal. A typical robot has a hard-real-time layer (motor current loops, encoder reads, IMU sampling, safety I/O) running on MCUs. A micro-ROS node on that MCU makes the firmware a first-class participant in the ROS 2 graph without hand-written serial protocols.

It does this by replacing the full DDS stack on the device with a lightweight client. The client speaks **DDS-XRCE** (DDS for eXtremely Resource Constrained Environments, an OMG standard) to an **agent** process running on a more capable host. The agent creates the corresponding DDS entities on the MCU's behalf and relays data between the XRCE session and the regular ROS 2 graph.

Release names, option names, and API signatures change between ROS 2 distributions and micro-ROS releases. Behavior described here may vary by version, so verify against the documentation of the distribution you target (the client library and the agent should be built for the same ROS 2 distribution).

This item covers:

- The XRCE architecture and the micro-ROS software stack
- Build and integration workflows
- The `rclc` programming model with a complete firmware example
- Connection management and custom transports
- Static memory configuration and bandwidth budgeting
- Time synchronization, real-time behavior, and testing
- Security, production patterns, and alternatives

### Why micro-ROS

| Need | Without micro-ROS | With micro-ROS |
| --- | --- | --- |
| Expose a sensor or actuator MCU to ROS 2 | Custom serial protocol, bridge node, hand-written serialization | Standard topics, services, and message types |
| Use standard tooling (`ros2 topic`, rviz, rosbag2) | Only after writing a bridge | Works directly on MCU-published topics |
| Reuse message definitions across MCU and PC | Duplicate structs and parsers | Generated C types from the same `.msg` files |
| Mixed-transport fleets (serial, UDP, CAN, BLE via custom transport) | Per-link bridge code | One client API, pluggable transport |
| Deterministic low-level control | Often tied to PC timing | Control loop stays on the MCU, ROS 2 is the supervisory layer |

Limits to plan for:

- micro-ROS is not a hard-real-time transport. The control loop must not depend on a round trip through the agent.
- The MCU depends on an agent. There is no direct DDS discovery from the MCU.
- RAM and flash budgets are real constraints, and configuration is mostly compile-time.

### Core Concepts

#### DDS-XRCE vs. Full DDS (RTPS)

| Aspect | Full DDS (RTPS) | DDS-XRCE |
| --- | --- | --- |
| Model | Peer-to-peer, brokerless | Client–agent (proxy) |
| Discovery | Dynamic, multicast or unicast | None on the client, the agent handles it |
| Footprint | Large (stacks, history, discovery state) | Small client library |
| Transport | UDP/shared memory typically | UDP, TCP, serial, custom |
| Entity creation | Local on the participant | Client requests creation, agent instantiates DDS entities |
| Typical device | Linux or RTOS-class application processors | Cortex-M-class MCUs and similar |

#### XRCE Terms

| Term | Meaning |
| --- | --- |
| **Client** | The MCU-side library (Micro XRCE-DDS Client) |
| **Agent** | Host-side process that proxies the client into the DDS/ROS 2 world |
| **Session** | A logical connection between one client (identified by a client key) and an agent |
| **Client key** | Identifier of the client. It must be unique per client connected to the same agent |
| **Stream** | Ordered channel in a session, either best-effort or reliable, with its own buffers |
| **Object / entity** | Participant, topic, publisher, subscriber, data writer, data reader, requester, replier created through the session |
| **MTU** | Maximum transmission unit of the transport, which sets stream buffer chunk size |
| **Reliable stream** | Acknowledgement and retransmission at the XRCE level, with history buffers |
| **Best-effort stream** | No retransmission, lowest latency and memory |

Streams provide reliability between client and agent only. End-to-end reliability from MCU to a ROS 2 subscriber also depends on the QoS used on the DDS side of the agent.

#### Client Entities Map to ROS 2 Concepts

A micro-ROS **node** maps to a DDS participant (configurable) on the agent side, each **publisher** to a DDS publisher plus data writer plus topic, and so on. The agent runs the ROS 2 middleware (commonly Fast DDS) so ROS 2 nodes on the network see the MCU node as a normal node.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 440" width="100%" role="img" aria-labelledby="mr1">
<title id="mr1">micro-ROS Client–Agent Architecture (svg_diagram)</title>
<rect x="0" y="0" width="960" height="440" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">micro-ROS Client–Agent Architecture (svg_diagram)</text>
<rect x="20" y="40" width="420" height="350" rx="8" fill="#f7f9fc" stroke="#4a7fb5" />
<text x="230" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Microcontroller (firmware)</text>
<rect x="40" y="68" width="380" height="38" rx="6" fill="#eaf6ea" stroke="#4f9a4f" />
<text x="230" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Application: control loop, drivers, ISRs, node logic</text>
<rect x="40" y="112" width="380" height="38" rx="6" fill="#fdf1e0" stroke="#c98a2b" />
<text x="230" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">rclc: executor, init helpers, parameters, lifecycle</text>
<rect x="40" y="156" width="380" height="38" rx="6" fill="#fdf1e0" stroke="#c98a2b" />
<text x="230" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">rcl + rcutils + rosidl (static C message types)</text>
<rect x="40" y="200" width="380" height="38" rx="6" fill="#fdf1e0" stroke="#c98a2b" />
<text x="230" y="224" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">rmw_microxrcedds (static pools, config at build time)</text>
<rect x="40" y="244" width="380" height="38" rx="6" fill="#e8f1fb" stroke="#4a7fb5" />
<text x="230" y="268" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Micro XRCE-DDS Client (session, streams, serialization)</text>
<rect x="40" y="288" width="380" height="38" rx="6" fill="#f5eefa" stroke="#8a5cb0" />
<text x="230" y="312" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Transport: serial (framed) / UDP / TCP / custom (CAN, SPI, BLE)</text>
<rect x="40" y="332" width="380" height="38" rx="6" fill="#f2f2f2" stroke="#777777" />
<text x="230" y="356" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">RTOS (FreeRTOS, Zephyr, NuttX) or bare metal + HAL</text>
<rect x="470" y="262" width="100" height="90" rx="8" fill="#f5eefa" stroke="#8a5cb0" />
<text x="520" y="298" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">Link</text>
<text x="520" y="316" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">UART / USB-CDC</text>
<text x="520" y="332" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Wi-Fi / Ethernet</text>
<rect x="600" y="230" width="150" height="150" rx="8" fill="#fdf1e0" stroke="#c98a2b" />
<text x="675" y="256" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">micro-ROS Agent</text>
<text x="675" y="282" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">XRCE agent core</text>
<text x="675" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Proxy DDS entities</text>
<text x="675" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Session and stream</text>
<text x="675" y="336" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">management</text>
<rect x="780" y="230" width="160" height="150" rx="8" fill="#eaf6ea" stroke="#4f9a4f" />
<text x="860" y="256" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">ROS 2 graph</text>
<text x="860" y="282" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Nav2, ros2_control,</text>
<text x="860" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">rviz2, rosbag2, other</text>
<text x="860" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">nodes over the ROS 2</text>
<text x="860" y="336" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">middleware (DDS)</text>
<line x1="440" y1="307" x2="468" y2="307" stroke="#555555" stroke-width="2" marker-end="url(#ma)" />
<line x1="572" y1="307" x2="598" y2="307" stroke="#555555" stroke-width="2" marker-end="url(#ma)" />
<line x1="752" y1="307" x2="778" y2="307" stroke="#555555" stroke-width="2" marker-end="url(#ma)" />
<rect x="470" y="60" width="470" height="130" rx="8" fill="#fafafa" stroke="#bbbbbb" />
<text x="705" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Deployment notes</text>
<text x="705" y="106" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Agent host: PC, SBC, or gateway (Linux, container, systemd service)</text>
<text x="705" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Serial: one agent instance per port. UDP/TCP: one agent, many clients</text>
<text x="705" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Each client needs a unique client key (session identity)</text>
<text x="705" y="166" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Agent and client library should target the same ROS 2 distribution</text>
<rect x="20" y="404" width="920" height="26" rx="6" fill="#fafafa" stroke="#bbbbbb" />
<text x="480" y="422" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Hard-real-time loops stay in firmware. ROS 2 interaction is supervisory, with soft-real-time latency through the agent.</text>
</svg>

**Key Points (architecture)**

- The MCU has no DDS discovery or RTPS stack. The agent is the proxy, and the client only holds a session.
- The `rmw_microxrcedds` layer lets the standard `rcl` API run on top of XRCE, so the application code looks like ROS 2 C code (`rclc`).
- Resource limits (entities, history, stream sizes) are fixed at build time through static pools.
- The agent is a single point of dependency and a trust boundary. Plan for its restart and loss.

### Software Stack Components

| Component | Role |
| --- | --- |
| **Micro XRCE-DDS Client** (eProsima) | XRCE protocol client, sessions, streams, transport abstraction |
| **Micro XRCE-DDS Agent** | Host-side proxy |
| **rmw_microxrcedds** | ROS 2 middleware layer binding `rcl` to the XRCE client |
| **rcl / rcutils / rosidl_typesupport_microxrcedds** | Core client library pieces, C message types, serialization |
| **rclc** | C convenience API: node and entity initialization helpers, executor, trigger and semantics options, parameter server, lifecycle |
| **micro_ros_utilities** | Helpers for allocating message memory (strings, sequences) |
| **micro_ros_setup** | Build tool that fetches and cross-builds the client library in a firmware workspace |
| **Platform integrations** | Component or library wrappers for Arduino, PlatformIO, ESP-IDF, Raspberry Pi Pico SDK, STM32CubeMX utilities, Zephyr module, and others |
| **micro_ros_msgs / extra packages** | Messages (for example diagnostic or entity-info messages) and a place to add your own message packages |

### Platform and Hardware Support

| Category | Examples (not exhaustive, verify support lists) |
| --- | --- |
| **RTOS** | FreeRTOS, Zephyr, NuttX |
| **Frameworks** | Arduino, PlatformIO, ESP-IDF, Raspberry Pi Pico SDK, STM32 toolchains |
| **Typical boards** | STM32 families, ESP32, Teensy, Raspberry Pi Pico, Arduino Portenta-class boards, Renesas, Olimex STM32 evaluation boards |
| **Transports** | Serial (UART, USB-CDC), UDP (Wi-Fi, Ethernet), TCP, custom |

Sizing guidance: micro-ROS targets 32-bit MCUs. Exact flash and RAM needs depend heavily on the configuration (number of entities, MTU, history, message types), RTOS, and compiler options. Measure your own build rather than relying on generic figures [Inference]. Expect a typical configuration to need on the order of tens of KB of RAM and a few hundred KB of flash, but do not treat these as guarantees.

### Build and Integration

#### Path A: micro_ros_setup (firmware workspace)

```bash
# Host (ROS 2 sourced). Replace <distro> with your ROS 2 distribution.
source /opt/ros/<distro>/setup.bash
mkdir uros_ws && cd uros_ws
git clone -b <distro> https://github.com/micro-ROS/micro_ros_setup.git src/micro_ros_setup
sudo apt update && rosdep update
rosdep install --from-paths src --ignore-src -y
colcon build
source install/local_setup.bash

# Create firmware workspace for an RTOS and a supported platform
ros2 run micro_ros_setup create_firmware_ws.sh freertos <platform>
ros2 run micro_ros_setup configure_firmware.sh <app> -t serial   # or: -t udp -i <agent-ip> -p 8888
ros2 run micro_ros_setup build_firmware.sh
ros2 run micro_ros_setup flash_firmware.sh

# Build the agent on the host (alternative: Docker image)
ros2 run micro_ros_setup create_agent_ws.sh
ros2 run micro_ros_setup build_agent.sh
```

Platform names, app names, and flags depend on the release. Use `ros2 run micro_ros_setup create_firmware_ws.sh` without arguments or read the project documentation for the supported list.

#### Path B: PlatformIO Library

```ini
; platformio.ini (keys are provided by the micro_ros_platformio library; verify for your version)
[env:esp32]
platform = espressif32
board = esp32dev
framework = arduino
monitor_speed = 115200
lib_deps =
    https://github.com/micro-ROS/micro_ros_platformio
board_microros_distro = humble
board_microros_transport = wifi        ; or: serial
board_microros_user_meta = colcon.meta ; optional: custom memory configuration
```

#### Memory Configuration via `colcon.meta`

Resource limits are compile-time options passed to the client library and RMW. The snippet shows typical keys. Option names and defaults vary by version, so check the documentation of your release.

```json
{
  "names": {
    "tracetools": {
      "cmake-args": [
        "-DTRACETOOLS_DISABLED=ON",
        "-DTRACETOOLS_STATUS_CHECKING_TOOL=OFF"
      ]
    },
    "rmw_microxrcedds": {
      "cmake-args": [
        "-DRMW_UXRCE_MAX_NODES=1",
        "-DRMW_UXRCE_MAX_PUBLISHERS=4",
        "-DRMW_UXRCE_MAX_SUBSCRIPTIONS=4",
        "-DRMW_UXRCE_MAX_SERVICES=1",
        "-DRMW_UXRCE_MAX_CLIENTS=1",
        "-DRMW_UXRCE_MAX_HISTORY=4",
        "-DRMW_UXRCE_STREAM_HISTORY=4"
      ]
    },
    "microxrcedds_client": {
      "cmake-args": [
        "-DUCLIENT_PROFILE_UDP=OFF",
        "-DUCLIENT_PROFILE_SERIAL=ON",
        "-DUCLIENT_PROFILE_STREAM_FRAMING=ON"
      ]
    }
  }
}
```

### Agent Deployment

```bash
# Docker (image tag matches the ROS 2 distribution)
docker run -it --rm --net=host microros/micro-ros-agent:<distro> \
    udp4 --port 8888 -v6

# Serial
docker run -it --rm --device=/dev/ttyACM0 microros/micro-ros-agent:<distro> \
    serial --dev /dev/ttyACM0 -b 921600 -v6

# Native build
ros2 run micro_ros_agent micro_ros_agent serial --dev /dev/ttyACM0 -b 921600
```

Production service pattern (systemd, illustrative):

```ini
# /etc/systemd/system/micro-ros-agent.service
[Unit]
Description=micro-ROS Agent (serial)
After=network.target

[Service]
User=robot
Environment=ROS_DOMAIN_ID=7
ExecStart=/usr/bin/docker run --rm --net=host --device=/dev/ttyACM0 \
    microros/micro-ros-agent:<distro> serial --dev /dev/ttyACM0 -b 921600
Restart=always
RestartSec=2

[Install]
WantedBy=multi-user.target
```

Use stable device names (udev rules such as `/dev/serial/by-id/...`) so a re-enumerated USB device does not change the path. The agent and the ROS 2 graph must share the same `ROS_DOMAIN_ID` and middleware settings.

### Programming Model with rclc

#### Executor and Entity Lifecycle

`rclc` provides a single-threaded, static-memory executor. The application registers handles (timers, subscriptions, services) with fixed capacity, then calls `rclc_executor_spin_some()` repeatedly from the micro-ROS task.

| API Area | Purpose |
| --- | --- |
| `rclc_support_init`, `rclc_node_init_default` | Context and node |
| `rclc_publisher_init_default` / `_best_effort` | Publisher with reliable or best-effort QoS |
| `rclc_subscription_init_default` / `_best_effort` | Subscription |
| `rclc_timer_init_default` | Timer (newer releases may provide an `..._default2` variant with an autostart argument [Unverified]) |
| `rclc_executor_init`, `rclc_executor_add_*`, `rclc_executor_spin_some` | Executor |
| `rclc_executor_set_trigger`, `rclc_executor_set_semantics` | Trigger conditions and execution semantics |
| `rclc_parameter_server_init_default` | Parameter server |
| `rclc_lifecycle_*` | Lifecycle node support |

#### Example: Firmware with Publisher, Subscriber, Timer, and Reconnection

The listing is board-agnostic. `board_led_set()` and `board_millis()` are placeholders for your HAL, and transport setup is shown in a later section. Message and API names follow the common Humble-style `rclc` API.

```c
#include <stdbool.h>
#include <stdint.h>

#include <rcl/rcl.h>
#include <rcl/error_handling.h>
#include <rclc/rclc.h>
#include <rclc/executor.h>
#include <rmw_microros/rmw_microros.h>
#include <std_msgs/msg/int32.h>

extern void board_led_set(bool on);
extern uint32_t board_millis(void);

typedef enum {
  WAITING_AGENT,
  AGENT_AVAILABLE,
  AGENT_CONNECTED,
  AGENT_DISCONNECTED
} agent_state_t;

static rcl_allocator_t allocator;
static rclc_support_t support;
static rcl_node_t node;
static rcl_publisher_t counter_pub;
static rcl_subscription_t led_sub;
static rcl_timer_t timer;
static rclc_executor_t executor;

static std_msgs__msg__Int32 counter_msg;
static std_msgs__msg__Int32 led_msg;

static void timer_callback(rcl_timer_t * t, int64_t last_call_time)
{
  (void) last_call_time;
  if (t != NULL) {
    (void) rcl_publish(&counter_pub, &counter_msg, NULL);   // return code: handle in production
    counter_msg.data++;
  }
}

static void led_callback(const void * msgin)
{
  const std_msgs__msg__Int32 * m = (const std_msgs__msg__Int32 *) msgin;
  board_led_set((m->data & 1) != 0);
}

static void destroy_entities(void)
{
  rmw_context_t * rmw_context = rcl_context_get_rmw_context(&support.context);
  // Do not block waiting for the agent when tearing down a dead session
  (void) rmw_uros_set_context_entity_destroy_session_timeout(rmw_context, 0);

  (void) rcl_publisher_fini(&counter_pub, &node);
  (void) rcl_subscription_fini(&led_sub, &node);
  (void) rcl_timer_fini(&timer);
  (void) rclc_executor_fini(&executor);
  (void) rcl_node_fini(&node);
  (void) rclc_support_fini(&support);
}

static bool create_entities(void)
{
  allocator = rcl_get_default_allocator();

  if (rclc_support_init(&support, 0, NULL, &allocator) != RCL_RET_OK) { return false; }
  if (rclc_node_init_default(&node, "mcu_node", "", &support) != RCL_RET_OK) { return false; }

  if (rclc_publisher_init_default(
        &counter_pub, &node,
        ROSIDL_GET_MSG_TYPE_SUPPORT(std_msgs, msg, Int32),
        "mcu/counter") != RCL_RET_OK) { return false; }

  if (rclc_subscription_init_default(
        &led_sub, &node,
        ROSIDL_GET_MSG_TYPE_SUPPORT(std_msgs, msg, Int32),
        "mcu/led") != RCL_RET_OK) { return false; }

  if (rclc_timer_init_default(
        &timer, &support, RCL_MS_TO_NS(100), timer_callback) != RCL_RET_OK) { return false; }

  // Two handles: one timer, one subscription
  if (rclc_executor_init(&executor, &support.context, 2, &allocator) != RCL_RET_OK) { return false; }
  if (rclc_executor_add_timer(&executor, &timer) != RCL_RET_OK) { return false; }
  if (rclc_executor_add_subscription(
        &executor, &led_sub, &led_msg, &led_callback, ON_NEW_DATA) != RCL_RET_OK) { return false; }

  counter_msg.data = 0;
  return true;
}

// Run from an RTOS task (or the main loop on bare metal)
void microros_task(void * arg)
{
  (void) arg;
  agent_state_t state = WAITING_AGENT;
  uint32_t last_ping_ms = 0;

  for (;;) {
    switch (state) {
      case WAITING_AGENT:
        // 100 ms timeout, 1 attempt
        state = (rmw_uros_ping_agent(100, 1) == RMW_RET_OK) ? AGENT_AVAILABLE : WAITING_AGENT;
        break;

      case AGENT_AVAILABLE:
        if (create_entities()) {
          state = AGENT_CONNECTED;
          last_ping_ms = board_millis();
        } else {
          destroy_entities();
          state = WAITING_AGENT;
        }
        break;

      case AGENT_CONNECTED:
        // Ping periodically, not on every spin, to limit overhead
        if ((board_millis() - last_ping_ms) >= 500u) {
          last_ping_ms = board_millis();
          if (rmw_uros_ping_agent(100, 1) != RMW_RET_OK) {
            state = AGENT_DISCONNECTED;
            break;
          }
        }
        (void) rclc_executor_spin_some(&executor, RCL_MS_TO_NS(10));
        break;

      case AGENT_DISCONNECTED:
        destroy_entities();
        state = WAITING_AGENT;
        break;
    }
  }
}
```

**Design notes:**

- The control loop (motor PID, safety) should run in its own higher-priority task or timer interrupt, not inside an `rclc` callback. The micro-ROS task only exchanges data with it through lock-free or mutex-protected shared state.
- Handle counts passed to `rclc_executor_init` must match the number of handles added. Unlike a PC executor, there is no dynamic growth.
- `rcl_publish` return codes should be checked. In a reliable stream, publishing blocks or fails when the stream history is full. Treat failures as a signal to inspect stream sizing or link health.
- `rclc_support_init` on a dead link blocks until the session times out. This is why the state machine pings first.

#### Reconnection State Machine

```mermaid
stateDiagram-v2
    [*] --> WAITING_AGENT
    WAITING_AGENT --> AGENT_AVAILABLE : ping OK
    AGENT_AVAILABLE --> AGENT_CONNECTED : entities created
    AGENT_AVAILABLE --> WAITING_AGENT : creation failed, cleanup
    AGENT_CONNECTED --> AGENT_DISCONNECTED : ping failed
    AGENT_DISCONNECTED --> WAITING_AGENT : entities destroyed
```

Agent restarts typically invalidate the session, so the client recreates its entities after reconnecting rather than resuming silently [Inference: verify for your agent version]. The pattern above gives a deterministic recovery path. While disconnected, the firmware keeps running its local control logic and decides how to degrade (for example hold the last setpoint for a bounded time, then stop).

#### Session and Entity Setup Sequence

```mermaid
sequenceDiagram
    participant C as MCU (XRCE Client)
    participant A as micro-ROS Agent
    participant D as DDS / ROS 2 graph

    C->>A: CREATE_CLIENT (client key, session)
    A-->>C: STATUS OK
    C->>A: CREATE participant / topic / publisher / writer
    A->>D: Instantiate DDS entities
    A-->>C: STATUS OK
    loop Publish
        C->>A: WRITE_DATA (reliable or best-effort stream)
        A->>D: Publish on topic
    end
    D->>A: Data for subscribed topic
    A->>C: DATA on input stream
    C->>A: HEARTBEAT / ACKNACK (reliable stream)
```

### Transports

| Transport | Characteristics | Typical Use |
| --- | --- | --- |
| **Serial (UART, USB-CDC)** | Byte stream, needs framing, bounded by baud rate | Direct board-to-computer link, simple and robust |
| **UDP** | Packet-oriented, Wi-Fi or Ethernet, no framing | Wireless or networked MCUs |
| **TCP** | Reliable stream, more overhead | Links where UDP is blocked |
| **Custom** | You supply open, close, read, write | CAN, SPI, RS-485, BLE, radio links, shared memory with a co-processor |

**Framing** (HDLC-style byte stuffing in the client library) must be enabled for stream-oriented links such as serial and disabled for packet-oriented links. The setting in firmware and the agent's transport mode must agree.

#### Custom Transport Skeleton

```c
#include <uxr/client/transport.h>
#include <rmw_microros/rmw_microros.h>

static bool my_open(struct uxrCustomTransport * t)  { /* init hardware, DMA, queues */ return true; }
static bool my_close(struct uxrCustomTransport * t) { /* release hardware */ return true; }

static size_t my_write(struct uxrCustomTransport * t,
                       const uint8_t * buf, size_t len, uint8_t * err)
{
  // Send len bytes. Return number of bytes written, set *err on failure.
  size_t written = hw_send(buf, len);
  if (written != len) { *err = 1; }
  return written;
}

static size_t my_read(struct uxrCustomTransport * t,
                      uint8_t * buf, size_t len, int timeout_ms, uint8_t * err)
{
  // Block up to timeout_ms waiting for data. Return bytes read (0 on timeout).
  return hw_recv(buf, len, timeout_ms);
}

void microros_transport_init(void * hw_handle)
{
  // framing = true for byte-stream links such as UART, false for packet links
  rmw_uros_set_custom_transport(true, hw_handle, my_open, my_close, my_write, my_read);
}
```

Call this before creating the support structure. Enable the custom-transport profile in the client build configuration. A custom read should honor the timeout, because the client's session loop relies on it for timing. A DMA or interrupt-driven UART with a ring buffer avoids loss at high baud rates.

### Memory Management

#### Where Memory Goes

| Region | Contents | Controlled By |
| --- | --- | --- |
| **Flash** | Client library, rcl and rclc, message type support, application | Linker, build flags, message set |
| **Static pools (RAM)** | Entity pools in `rmw_microxrcedds` (nodes, publishers, subscriptions, services, clients) | `RMW_UXRCE_MAX_*` options |
| **Stream buffers (RAM)** | XRCE input/output stream history | MTU × history depth, reliable and best-effort streams |
| **Message buffers** | Your message instances, strings, sequences | Application, `micro_ros_utilities` |
| **Heap** | `rcl` and `rclc` allocations through the allocator (executor handles, support, names) | RTOS heap size, allocator choice |
| **Task stacks** | micro-ROS task, control tasks | RTOS configuration |

#### Stream Buffer Sizing

A stream stores up to $H$ buffers of MTU bytes, so:

$$M_{stream} = MTU \times H$$

Reliable streams keep both an output history (for retransmission) and an input history (for ordered delivery). With $MTU = 512$ B and $H = 4$:

$$M_{reliable\ out} = 512 \times 4 = 2048\ \text{B}, \qquad M_{reliable\ in} = 2048\ \text{B}$$

Adding a best-effort output stream of one MTU buffer gives roughly 4.6 KB for stream buffers in this configuration [Inference: exact layout and bookkeeping overhead depend on the version].

**Important constraint:** a single serialized message that does not fit in one MTU is fragmented across the stream history. In a reliable stream, the largest message you can send is bounded by roughly $MTU \times H$. In a best-effort stream, a message larger than the MTU may not be deliverable. Size messages and streams together, or reduce message size.

#### Heap Fragmentation

Create entities once at startup where possible. A repeated destroy-and-create cycle on reconnection allocates and frees small blocks and can fragment the heap over weeks of uptime. Mitigations:

- Use an RTOS allocator with good fragmentation behavior, or a pool allocator supplied through `rcl_allocator_t`.
- Monitor the minimum free heap (for example `xPortGetMinimumEverFreeHeapSize()` in FreeRTOS) in soak tests that force many reconnections.
- Keep the reconnection path covered by a long-running test.

#### Messages with Strings and Sequences

Generated C message types use dynamic-capacity structures for strings and unbounded sequences. The application must provide the backing memory, otherwise serialization fails or truncates.

```c
#include <micro_ros_utilities/type_utilities.h>
#include <micro_ros_utilities/string_utilities.h>
#include <sensor_msgs/msg/joint_state.h>

static sensor_msgs__msg__JointState js;

bool init_joint_state(void)
{
  micro_ros_utilities_memory_conf_t conf = {0};
  conf.max_string_capacity = 24;                 // chars per string
  conf.max_basic_type_sequence_capacity = 6;     // doubles in position[], velocity[], effort[]
  conf.max_ros2_type_sequence_capacity = 6;      // elements in name[]

  bool ok = micro_ros_utilities_create_message_memory(
      ROSIDL_GET_MSG_TYPE_SUPPORT(sensor_msgs, msg, JointState), &js, conf);
  if (!ok) { return false; }

  js.header.frame_id = micro_ros_string_utilities_set(js.header.frame_id, "base_link");
  js.name.size = 6;
  for (size_t i = 0; i < js.name.size; ++i) {
    js.name.data[i] = micro_ros_string_utilities_init_with_size(24);
  }
  return true;
}
```

Prefer fixed-size, flat custom messages for high-rate data, because they avoid dynamic allocation on hot paths entirely.

### Bandwidth and Latency Budgeting

#### Link Throughput

For an 8N1 UART, each byte takes 10 bit times (start + 8 data + stop):

$$B_{eff} = \frac{baud}{10}\ \text{B/s}$$

HDLC-style framing adds overhead: the worst case, where every byte needs escaping, doubles the frame size, but typical payloads expand only slightly. The XRCE and stream headers add a fixed per-message overhead [Inference: tens of bytes depending on message type].

**Worked example:** `sensor_msgs/Imu` published at 100 Hz. The CDR-serialized size with a short `frame_id` is about 320 B (header, orientation, angular velocity, linear acceleration, and three 9-element covariance matrices of doubles). Assuming about 30 B of combined XRCE and framing overhead per message:

$$R_{msg} \approx (320 + 30)\ \text{B} \times 100\ \text{Hz} = 35\ \text{kB/s}$$

| Baud | $B_{eff}$ | Utilization for $R_{msg}$ |
| --- | --- | --- |
| 115200 | 11.52 kB/s | about 304% (does not fit) |
| 921600 | 92.16 kB/s | about 38% |
| 3000000 | 300 kB/s | about 12% |

At 115200 baud the stream would need roughly one third of the data rate or rate reduction (publish at 30 Hz, or zero the unused covariance fields and use a compact custom message). Keep sustained utilization well below 100% so that retransmissions and bursts from other topics do not stall the stream.

#### End-to-End Latency

$$L_{e2e} = L_{ser} + L_{queue} + L_{link} + L_{agent} + L_{dds} + L_{sub}$$

| Term | Meaning |
| --- | --- |
| $L_{ser}$ | Serialization and stream write on the MCU |
| $L_{queue}$ | Waiting for the micro-ROS task to be scheduled and the executor to run |
| $L_{link}$ | Transmission time, for serial about $\frac{N_{bytes}}{B_{eff}}$ |
| $L_{agent}$ | Agent processing and forwarding |
| $L_{dds}$ | DDS publish and delivery to subscribers |
| $L_{sub}$ | Subscriber executor delay on the ROS 2 side |

A 350 B frame at 921600 baud spends about $350 / 92160 \approx 3.8$ ms on the wire. Latency has a long tail under load or retransmission, so measure percentiles ($p_{99}$) and not just means. The serial transmission term is deterministic, while Wi-Fi adds variable jitter.

#### Executor Response Time

Because the `rclc` executor is single-threaded and run-to-completion, one spin pass processes ready handles in order, so a rough bound for a ready handle's wait is:

$$R_i \lesssim \sum_{j} C_j$$

where $C_j$ is the callback execution time of handle $j$ plus the time of one `spin_some` iteration's transport I/O [Inference: ordering and trigger semantics are configurable]. Keep callbacks short and move heavy computation to separate tasks.

### Time Synchronization

MCU clocks drift and start at boot. To stamp messages with a time consistent with the ROS 2 host, synchronize the session time with the agent:

```c
// After the session is established:
rmw_uros_sync_session(1000);                      // timeout in ms

int64_t now_ns = rmw_uros_epoch_nanos();          // synchronized epoch time

std_msgs__msg__Header h;
h.stamp.sec     = (int32_t)(now_ns / 1000000000LL);
h.stamp.nanosec = (uint32_t)(now_ns % 1000000000LL);
```

The synchronization uses an NTP-like exchange. With client send time $t_1$, agent receive $t_2$, agent send $t_3$, client receive $t_4$:

$$\theta = \frac{(t_2 - t_1) + (t_3 - t_4)}{2}$$

The offset estimate is only as accurate as the link's delay symmetry, so asymmetric or jittery links (Wi-Fi) give worse results. Re-synchronize periodically (for example every few seconds or minutes) because the MCU oscillator drifts. For sensor fusion that needs sub-millisecond alignment, timestamp at the source with a hardware timer capture and apply a calibrated offset instead of relying only on session sync.

### Real-Time Behavior

| Layer | Guidance |
| --- | --- |
| **Control loops** | Run in a high-priority task or timer ISR on the MCU. Do not call `rcl_publish` from an ISR, because the client is not designed for it |
| **micro-ROS task** | Medium priority, stack sized from measured high-water mark, with the executor spinning at a bounded period |
| **Thread safety** | The XRCE client is generally not thread-safe unless the multithread profile is enabled [Unverified: verify the option and its limits]. Use a single task for all `rcl` and `rclc` calls |
| **Data exchange** | Pass data between control tasks and the micro-ROS task through queues, double buffers, or atomics, with bounded blocking |
| **Priorities** | The micro-ROS task must not starve the transport driver tasks, and the control loop must preempt the micro-ROS task |
| **Blocking calls** | Avoid long `rclc_support_init` or `rmw_uros_sync_session` calls on the normal path, since they block while the agent is slow |

`rclc` executor options:

```c
// Process inputs only when all subscriptions have new data (sensor-fusion style trigger)
rclc_executor_set_trigger(&executor, rclc_executor_trigger_all, NULL);

// Logical Execution Time semantics: read inputs at the start of a pass,
// run callbacks, publish outputs at the end of the pass
rclc_executor_set_semantics(&executor, RCLC_SEMANTICS_LOGICAL_EXECUTION_TIME);
```

Trigger and semantics names and availability depend on the `rclc` version, so check the headers. These options help make timing deterministic and data consistent, but they do not make the agent link hard-real-time.

**Architecture guidance:** use the MCU for deterministic work and the ROS 2 interface for setpoints, state reporting, and configuration. A typical split is a 1 to 10 kHz control loop on the MCU consuming a velocity setpoint that arrives by topic at 10 to 100 Hz, plus a watchdog that zeros the output if setpoints stop arriving.

### Parameters, Services, Lifecycle, and Actions

| Feature | micro-ROS Support Notes |
| --- | --- |
| **Services (server)** | Available through `rclc_service_*` with static request and response buffers |
| **Services (client)** | Available through `rclc_client_*` |
| **Parameters** | `rclc_parameter_server_init_default` provides a parameter server for runtime tuning (for example PID gains). Enables `ros2 param set` on the MCU node. The number of parameters is bounded at build time |
| **Lifecycle** | `rclc_lifecycle` provides managed-node state handling (configure, activate, deactivate), useful for startup sequencing |
| **Actions** | Support depends on the client library version [Unverified]. For long-running behaviors, check availability before designing around them |

Each service, client, and parameter consumes entity-pool slots (a parameter server internally uses several services and a publisher), so account for them in the `RMW_UXRCE_MAX_*` configuration.

```c
// Runtime-tunable gain (illustrative; verify API for your version)
rclc_parameter_server_t param_server;
rclc_parameter_server_init_default(&param_server, &node);
rclc_add_parameter(&param_server, "kp", RCLC_PARAMETER_DOUBLE);
rclc_parameter_set_double(&param_server, "kp", 1.2);
// The executor must include the parameter server's handles
rclc_executor_add_parameter_server(&executor, &param_server, on_parameter_changed);
```

### Custom Message Types

Add message packages to the firmware workspace so the same `.msg` definitions generate both the C types for the MCU and the C++/Python types for the host.

```bash
# micro_ros_setup flow: place the package in the extra packages folder, then rebuild
cp -r my_robot_msgs firmware/mcu_ws/extra_packages/
ros2 run micro_ros_setup build_firmware.sh
```

Design messages for the MCU:

- Prefer fixed-size arrays and primitive fields (for example `float32[6] joint_pos`) over unbounded sequences and strings.
- Keep messages smaller than the MTU where possible.
- Version message packages and keep the host and MCU in sync, because a type mismatch results in entity creation or data failures.

### QoS and Reliability

| Choice | Behavior | Use For |
| --- | --- | --- |
| **Best-effort publisher/subscription** | No XRCE retransmission, lowest memory and latency | High-rate sensor streams where freshness beats completeness |
| **Reliable publisher/subscription** | Acknowledged stream, retransmission, history buffers | Commands, configuration, events |
| **Sensor-data style QoS on the host** | Matches best-effort publishers | Subscribers of MCU sensor topics |

The DDS-side QoS of the proxy entities should be compatible with your ROS 2 subscribers. A reliable subscriber will not match a best-effort publisher. Check with `ros2 topic info -v <topic>` and fix mismatches deliberately.

### Security

- The XRCE client on typical MCU builds does not provide DDS-Security (SROS2) end-to-end [Unverified: confirm for your version and any secured transport profile]. The agent is the point where the link meets the ROS 2 graph.
- Treat the MCU link as part of the trust boundary. For serial links, physical access control is the main protection. For UDP and TCP over untrusted networks, put the traffic inside a VPN or an encrypted tunnel, or implement an authenticated, encrypted custom transport (for example with an MCU-supported TLS or a lightweight AEAD scheme) [Inference].
- Run the agent with least privilege, bind UDP listeners to the intended interface, and restrict access with host firewall rules.
- Validate commands in firmware (range limits, rate limits, watchdog) so a malformed or malicious message cannot drive actuators to unsafe states.
- Personnel-safety functions must not depend on micro-ROS or the agent link. Use independent safety-rated hardware and logic.

### Power Considerations

- The micro-ROS task needs the transport active, which limits deep sleep. For battery devices, batch data and use a lower publish rate.
- Reconnection (agent discovery, entity creation) costs time and energy, so avoid reconnecting frequently. A duty-cycled design may prefer a custom transport that keeps a lightweight link alive.
- Radio-based transports (Wi-Fi) dominate energy use. Measure current in representative traffic patterns instead of estimating.

### Testing and Debugging

#### Bring-Up Checklist

```bash
# 1. Agent running with verbose logging
ros2 run micro_ros_agent micro_ros_agent serial --dev /dev/ttyACM0 -b 921600 -v6

# 2. Node and topics visible
ros2 node list
ros2 topic list
ros2 topic info -v /mcu/counter

# 3. Data flows
ros2 topic echo /mcu/counter
ros2 topic hz /mcu/counter

# 4. Command path works
ros2 topic pub --once /mcu/led std_msgs/msg/Int32 "{data: 1}"
```

**Output** (illustrative):

```text
$ ros2 node list
/mcu_node

$ ros2 topic hz /mcu/counter
average rate: 9.998
        min: 0.099s max: 0.101s std dev: 0.00041s window: 51
```

#### Automated Rate and Jitter Check (CI or Hardware-in-the-Loop)

```python
#!/usr/bin/env python3
"""Subscribe to an MCU topic and verify its rate and maximum inter-arrival gap."""
import sys
import time

import numpy as np
import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy
from std_msgs.msg import Int32


class RateCheck(Node):
    def __init__(self, topic: str):
        super().__init__("mcu_rate_check")
        qos = QoSProfile(reliability=ReliabilityPolicy.BEST_EFFORT,
                         history=HistoryPolicy.KEEP_LAST, depth=10)
        self.stamps = []
        self.create_subscription(Int32, topic, self._cb, qos)

    def _cb(self, _msg):
        self.stamps.append(time.monotonic())


def main():
    topic, expected_hz, duration_s = sys.argv[1], float(sys.argv[2]), float(sys.argv[3])
    rclpy.init()
    node = RateCheck(topic)
    end = time.monotonic() + duration_s
    while time.monotonic() < end:
        rclpy.spin_once(node, timeout_sec=0.05)
    t = np.asarray(node.stamps)
    if len(t) < 5:
        print("FAIL: too few messages")
        sys.exit(1)
    gaps = np.diff(t)
    rate = 1.0 / gaps.mean()
    print(f"rate={rate:.2f} Hz  p99 gap={np.percentile(gaps, 99)*1e3:.1f} ms  "
          f"max gap={gaps.max()*1e3:.1f} ms")
    ok = abs(rate - expected_hz) / expected_hz < 0.05 and gaps.max() < 3.0 / expected_hz
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
```

Run it as `python3 rate_check.py /mcu/counter 10 30`. The timings include host-side scheduling jitter, so use a quiet host and treat the result as an end-to-end check rather than a firmware-only measurement.

#### Measuring Time on the MCU

For firmware-side timing, instrument with a hardware cycle counter or a GPIO toggle observed on a logic analyzer. ros2_tracing is not available on MCUs, and builds typically disable the tracing library through `colcon.meta` (see the earlier configuration).

```c
// Cortex-M3/M4/M7 only (DWT is not present on Cortex-M0/M0+)
static inline void cyccnt_enable(void) {
  CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
  DWT->CTRL        |= DWT_CTRL_CYCCNTENA_Msk;
}

uint32_t t0 = DWT->CYCCNT;
rcl_publish(&counter_pub, &counter_msg, NULL);
uint32_t cycles = DWT->CYCCNT - t0;     // convert with SystemCoreClock
```

#### Common Debugging Signals

| Observation | Likely Cause |
| --- | --- |
| Node never appears | Wrong transport settings, baud mismatch, framing mismatch, agent not running, wrong `ROS_DOMAIN_ID` |
| Entities fail to create | Pool limits too small (`RMW_UXRCE_MAX_*`), type support missing, agent and client distribution mismatch |
| Publishes stall on a reliable stream | Stream history full, link too slow, or lost acknowledgements |
| Garbled or lost frames on serial | Missing framing, UART overruns at high baud, no DMA or ring buffer |
| Works for minutes, then freezes | Agent timeout without reconnection logic, heap exhaustion, stack overflow |
| Subscriber receives nothing | QoS incompatibility, wrong topic name or type |
| Timestamps drift | No time synchronization, or stale synchronization |

### Production Patterns

| Pattern | Description |
| --- | --- |
| **Pin versions** | Lock the ROS 2 distribution, micro-ROS libraries, agent image tag, and toolchain version together, and rebuild all of them at once |
| **Agent supervision** | Run the agent under systemd or an orchestrator with automatic restart, and monitor its logs |
| **Firmware reconnection tests** | Kill and restart the agent repeatedly in HIL tests and verify recovery without a reset |
| **Soak tests** | Run multi-day tests that track heap minimum, stack high-water marks, and message rate |
| **Watchdog** | Hardware watchdog in firmware, plus a software "setpoint timeout" that brings actuators to a safe state |
| **Configuration as code** | Keep `colcon.meta` and transport settings in version control, and record the effective configuration in the firmware build metadata |
| **Firmware identification** | Publish a version topic or parameter so the host can verify that firmware and message definitions match |
| **Bandwidth budgets** | Document per-topic rates and sizes, and compute link utilization as part of design review |
| **Gateway topology** | One agent per MCU (serial) or per subnet (UDP) next to the robot computer, to keep latency low and failure domains small |

### Alternatives and Trade-offs

| Option | Characteristics | Consider When |
| --- | --- | --- |
| **micro-ROS (XRCE)** | ROS 2 API on the MCU, agent-based, static memory | You want the standard ROS 2 data model on MCUs |
| **Zenoh-pico and ROS 2 Zenoh middleware** | Lightweight Zenoh client for constrained devices, with a router or bridge on the host | You already use Zenoh in the ROS 2 stack [Unverified: check current ROS 2 integration status] |
| **Custom serial protocol + bridge node** | Minimal footprint, full control | Very small MCUs, fixed simple interfaces |
| **CAN / CANopen / fieldbus + ros2_control hardware interface** | Deterministic industrial buses | Motor drives and industrial I/O |
| **Full ROS 2 on an embedded Linux or RTOS-class SoC** | Complete DDS stack | The device has enough resources and needs peer-to-peer discovery |
| **EtherCAT with ros2_control** | Deterministic, synchronized servo control | Multi-axis, hard real-time motion |

**Common trade-offs:**

- **Convenience vs. footprint:** micro-ROS gives ROS 2 semantics at the cost of flash, RAM, and an agent.
- **Flexibility vs. determinism:** the link and agent add jitter, so keep control loops local.
- **Static vs. dynamic memory:** static pools give predictability but require careful sizing and rebuilds to change.
- **Reliable vs. best-effort:** reliable streams cost memory and can block when the link degrades, so reserve them for data that must arrive.

### Design Guidance

1. **Define the interface first:** decide topics, message types, rates, and QoS, and compute link bandwidth before choosing the transport.
2. **Keep the MCU authoritative for safety and fast control,** and treat ROS 2 messages as setpoints and telemetry.
3. **Size the memory pools to what you use,** with margin, and verify with a worst-case test (all entities active, maximum message sizes).
4. **Implement the reconnection state machine from the start,** and test it by restarting the agent and unplugging the link.
5. **Use best-effort for streaming sensors and reliable for commands and configuration.**
6. **Prefer fixed-size messages,** and avoid dynamic allocation in steady state.
7. **Synchronize time deliberately** and decide which timestamps are trusted.
8. **Measure on target:** stack high-water marks, heap minimum, message latency percentiles, and CPU load.
9. **Isolate the micro-ROS task** from real-time work and keep callbacks short.
10. **Document and version** the firmware, message packages, and agent together.

### Common Pitfalls

1. Mixing ROS 2 distributions between the firmware client library and the agent, causing session or type failures.
2. Mismatched framing settings (framing on one side, off on the other), which looks like a silent link.
3. Undersized static pools, which makes entity creation fail with unhelpful errors.
4. Publishing messages larger than the stream can carry, or using a reliable stream whose history fills up.
5. No reconnection logic, so the node disappears permanently after one agent restart.
6. Calling `rcl` or `rclc` from multiple tasks or from ISRs without the required thread-safety configuration.
7. Running the control loop inside a ROS callback, so its timing inherits link and executor jitter.
8. Unbounded sequences and strings without allocated backing memory, which causes truncated or failed serialization.
9. Underestimating serial throughput (forgetting 10 bits per byte, framing, and protocol overhead).
10. Skipping time synchronization and then fusing MCU data with host data using unsynchronized clocks.
11. Heap fragmentation from repeated reconnections that is only discovered after days of uptime.
12. Depending on micro-ROS or the agent link for safety-critical functions.

**Key Points**

- micro-ROS runs the ROS 2 API (`rclc`) on MCUs and connects them to the ROS 2 graph through DDS-XRCE and a host-side agent. The MCU does not run a full DDS stack.
- Resource use is controlled at build time through static entity pools, stream MTU and history, and message memory. Size them from measured needs and test the worst case.
- Choose the transport to fit the link: framed serial, UDP or TCP, or a custom transport for fieldbuses and radios.
- Budget bandwidth explicitly. For UART, $B_{eff} = baud/10$ before protocol overhead, and message rate times serialized size must leave headroom.
- Implement and test reconnection (ping, create, destroy) so the firmware recovers from agent loss, and keep control loops and safety functions independent of the link.
- Use best-effort QoS for streaming sensors and reliable QoS for commands, and keep messages small and fixed-size.
- Synchronize time with the agent when stamps matter, and re-synchronize periodically.
- Pin versions across firmware, libraries, and agent, and validate with hardware-in-the-loop and soak tests.

**Conclusion**

micro-ROS makes MCUs first-class ROS 2 participants without forcing a full middleware stack onto constrained hardware. Its client–agent design, static memory model, and `rclc` executor suit sensor, actuator, and low-level controller nodes. The cost is an agent dependency, link-induced latency, and the need to configure memory carefully. A robust deployment keeps deterministic control and safety logic on the MCU, budgets bandwidth and memory up front, implements automatic reconnection, uses compact message definitions, and validates everything with long-running hardware tests. Option names, APIs, and supported platforms change between releases, so confirm details against the documentation for the distribution and boards you ship.

**Related Topics**

- DDS-XRCE protocol internals and the Micro XRCE-DDS Agent options
- `rclc` executor semantics, triggers, and logical execution time
- FreeRTOS, Zephyr, and NuttX integration and scheduling configuration
- Custom transports for CAN, SPI, RS-485, and BLE
- ros2_control hardware interfaces for MCU-driven actuators
- Real-time Linux and PREEMPT_RT on the agent host
- Time synchronization (PTP, chrony) and sensor timestamping
- Zenoh-pico and rmw_zenoh for constrained devices
- Memory-safe and deterministic firmware design (static allocation, pools)
- Over-the-air firmware updates and fleet version management
- Functional safety (ISO 13849, IEC 61508) and independent safety controllers
- Hardware-in-the-loop testing and simulation of MCU nodes
- QoS tuning for sensor and command traffic across lossy links
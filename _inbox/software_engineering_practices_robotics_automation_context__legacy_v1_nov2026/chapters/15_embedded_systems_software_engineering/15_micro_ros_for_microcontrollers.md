## micro-ROS for Microcontrollers


### Overview

**micro-ROS** brings the ROS 2 programming model (nodes, topics, services, parameters, timers, executors) to resource-constrained microcontrollers (MCUs). A full ROS 2 stack assumes a POSIX-like OS, a DDS implementation, and hundreds of MB of RAM. micro-ROS replaces that stack with a client that runs in tens to hundreds of KB of RAM on an RTOS or bare metal, and delegates DDS participation to a **micro-ROS Agent** running on a more capable host.

It is used in robotics and automation to place hard-real-time or low-level I/O tasks (motor control, IMU sampling, encoder reading, safety interlocks, actuator drivers) on dedicated MCUs while still exposing them as first-class ROS 2 nodes to the rest of the system.

**Key Points**

- micro-ROS is a stack: an MCU-side client library plus a host-side agent. The MCU does not speak DDS/RTPS directly.
- The wire protocol between client and agent is **DDS-XRCE** (DDS for eXtremely Resource Constrained Environments, an OMG standard), implemented by eProsima's **Micro XRCE-DDS**.
- The C client API is **rclc**, which sits on top of the ROS 2 client support library `rcl`, using the middleware layer `rmw_microxrcedds`.
- Memory is mostly statically configured at build time, so you size pools (nodes, publishers, subscriptions, history) before compiling.
- Supported build targets include FreeRTOS, Zephyr, NuttX, and several vendor SDKs and Arduino-style integrations. The exact supported ROS 2 distributions and boards are version dependent; check the project's repositories for the current matrix.

### Architecture

The MCU hosts a **client** that opens an XRCE **session** with an **agent**. The agent creates DDS entities (participants, publishers, subscribers, topics) on the client's behalf, so the agent acts as a proxy. To ROS 2 nodes on the network, the MCU appears as an ordinary node.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img">
<title>micro-ROS Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold">micro-ROS Architecture (svg_diagram)</text>
<rect x="20" y="45" width="230" height="255" rx="8" fill="#eef6ff" stroke="#2b6cb0" stroke-width="2" />
<text x="135" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Microcontroller (Client)</text>
<rect x="40" y="80" width="190" height="30" fill="#ffffff" stroke="#2b6cb0" />
<text x="135" y="100" text-anchor="middle" font-family="sans-serif" font-size="12">Application (control loop)</text>
<rect x="40" y="118" width="190" height="30" fill="#ffffff" stroke="#2b6cb0" />
<text x="135" y="138" text-anchor="middle" font-family="sans-serif" font-size="12">rclc (executor, helpers)</text>
<rect x="40" y="156" width="190" height="30" fill="#ffffff" stroke="#2b6cb0" />
<text x="135" y="176" text-anchor="middle" font-family="sans-serif" font-size="12">rcl + rmw_microxrcedds</text>
<rect x="40" y="194" width="190" height="30" fill="#ffffff" stroke="#2b6cb0" />
<text x="135" y="214" text-anchor="middle" font-family="sans-serif" font-size="12">Micro XRCE-DDS Client</text>
<rect x="40" y="232" width="190" height="30" fill="#ffffff" stroke="#2b6cb0" />
<text x="135" y="252" text-anchor="middle" font-family="sans-serif" font-size="12">Transport (UART/UDP/custom)</text>
<rect x="290" y="45" width="180" height="255" rx="8" fill="#fff7e6" stroke="#b7791f" stroke-width="2" />
<text x="380" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">micro-ROS Agent</text>
<rect x="305" y="90" width="150" height="40" fill="#ffffff" stroke="#b7791f" />
<text x="380" y="115" text-anchor="middle" font-family="sans-serif" font-size="12">XRCE-DDS Agent</text>
<rect x="305" y="145" width="150" height="40" fill="#ffffff" stroke="#b7791f" />
<text x="380" y="170" text-anchor="middle" font-family="sans-serif" font-size="12">DDS entity proxies</text>
<rect x="305" y="200" width="150" height="40" fill="#ffffff" stroke="#b7791f" />
<text x="380" y="225" text-anchor="middle" font-family="sans-serif" font-size="12">ROS 2 middleware (rmw)</text>
<rect x="510" y="45" width="230" height="255" rx="8" fill="#f0fff4" stroke="#2f855a" stroke-width="2" />
<text x="625" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">ROS 2 Graph (DDS)</text>
<rect x="530" y="90" width="190" height="40" fill="#ffffff" stroke="#2f855a" />
<text x="625" y="115" text-anchor="middle" font-family="sans-serif" font-size="12">Nav2 / SLAM / planners</text>
<rect x="530" y="145" width="190" height="40" fill="#ffffff" stroke="#2f855a" />
<text x="625" y="170" text-anchor="middle" font-family="sans-serif" font-size="12">ros2 CLI / rviz2</text>
<rect x="530" y="200" width="190" height="40" fill="#ffffff" stroke="#2f855a" />
<text x="625" y="225" text-anchor="middle" font-family="sans-serif" font-size="12">Other ROS 2 nodes</text>
<line x1="250" y1="170" x2="290" y2="170" stroke="#333" stroke-width="2" />
<text x="270" y="160" text-anchor="middle" font-family="sans-serif" font-size="10">XRCE</text>
<line x1="470" y1="170" x2="510" y2="170" stroke="#333" stroke-width="2" />
<text x="490" y="160" text-anchor="middle" font-family="sans-serif" font-size="10">DDS</text>
<text x="380" y="318" text-anchor="middle" font-family="sans-serif" font-size="11">Client and agent exchange XRCE messages over serial, UDP, TCP, or a custom transport</text>
</svg>

### Core Components

| Component | Role | Notes |
| --- | --- | --- |
| **Micro XRCE-DDS Client** | Implements the XRCE protocol on the MCU | Written in C, designed for small memory footprint |
| **Micro XRCE-DDS Agent** | Bridges XRCE sessions into the DDS/ROS 2 world | Runs on Linux/host, usually a single-board computer or PC |
| **rmw_microxrcedds** | ROS 2 middleware implementation that maps `rmw` calls to XRCE | Statically sized entity pools |
| **rcl** | ROS 2 client support library in C | Same layer used by full ROS 2 |
| **rclc** | Convenience C API and executor for MCUs | Node, publisher, subscription, timer, service, client, parameter server, executor |
| **micro_ros_utilities** | Helpers for dynamic message fields (strings, sequences) | Allocates message memory from type support and size hints |
| **micro_ros_setup** | ROS 2 package with scripts to build agent and firmware | Wraps colcon and per-platform toolchains |
| **Platform integrations** | Prebuilt or buildable modules for Arduino, ESP-IDF, Pico SDK, Zephyr, and others | Each ships a static library or module plus transport glue |

### Supported Platforms and Build Integration

micro-ROS is built as a cross-compiled static library (`libmicroros.a`) using colcon and a per-platform CMake toolchain file, then linked into the firmware.

| Target | Typical integration |
| --- | --- |
| **FreeRTOS** (for example STM32, Olimex boards) | `micro_ros_setup` firmware workspace |
| **Zephyr** | `micro_ros_zephyr_module` used as a Zephyr module |
| **NuttX** | Firmware workspace with NuttX apps |
| **Arduino-compatible** (Teensy, Portenta, ESP32 via Arduino core, and others) | `micro_ros_arduino` prebuilt library |
| **ESP32 (ESP-IDF)** | `micro_ros_espidf_component` |
| **Raspberry Pi Pico (Pico SDK)** | `micro_ros_raspberrypi_pico_sdk` |
| **Host (Linux)** | Firmware workspace target `host`, useful for testing and CI |

[Unverified] The list of officially maintained boards and RTOS versions changes between releases; consult the repository READMEs before starting a new port.

### Setting Up the Toolchain

#### Build the Agent

The agent runs on the host that connects to the MCU (for example a Raspberry Pi or robot PC).

```bash
source /opt/ros/$ROS_DISTRO/setup.bash

mkdir -p ~/microros_ws/src && cd ~/microros_ws
git clone -b $ROS_DISTRO https://github.com/micro-ROS/micro_ros_setup.git src/micro_ros_setup

sudo apt update && rosdep update
rosdep install --from-paths src --ignore-src -y

colcon build
source install/local_setup.bash

ros2 run micro_ros_setup create_agent_ws.sh
ros2 run micro_ros_setup build_agent.sh
source install/local_setup.bash
```

#### Run the Agent

```bash
# Serial (UART / USB CDC)
ros2 run micro_ros_agent micro_ros_agent serial --dev /dev/ttyACM0 -b 115200

# UDP over Wi-Fi/Ethernet
ros2 run micro_ros_agent micro_ros_agent udp4 --port 8888

# Docker alternative with increased verbosity
docker run -it --rm --net=host microros/micro-ros-agent:$ROS_DISTRO udp4 --port 8888 -v6
```

Increase verbosity (`-v6`) when debugging session creation, since the agent then logs create/delete requests from the client.

#### Build Firmware with micro_ros_setup

```bash
ros2 run micro_ros_setup create_firmware_ws.sh freertos olimex-stm32-e407
ros2 run micro_ros_setup configure_firmware.sh int32_publisher -t udp -i 192.168.1.100 -p 8888
ros2 run micro_ros_setup build_firmware.sh
ros2 run micro_ros_setup flash_firmware.sh
```

The exact platform and app names depend on the workspace contents; list available options with `ros2 run micro_ros_setup create_firmware_ws.sh` (no arguments).

### Client API Lifecycle (rclc)

Every micro-ROS application follows the same order:

1. Get an allocator (`rcl_get_default_allocator()`).
2. Initialize a **support** object (`rclc_support_init`), which opens the session with the agent.
3. Create a **node**.
4. Create **publishers**, **subscriptions**, **services**, **clients**, and **timers**.
5. Create an **executor** with a fixed number of handles and add entities to it.
6. Spin (`rclc_executor_spin_some` or `rclc_executor_spin`).
7. On shutdown, finalize entities in reverse order.

The executor is the rclc scheduler. It stores a fixed array of handles at creation time so it performs no dynamic allocation while spinning.

**Example: Timer-Driven Publisher**

```c
#include <stdio.h>
#include <unistd.h>

#include <rcl/rcl.h>
#include <rcl/error_handling.h>
#include <rclc/rclc.h>
#include <rclc/executor.h>
#include <std_msgs/msg/int32.h>

#define RCCHECK(fn)     { rcl_ret_t rc = (fn); if (rc != RCL_RET_OK) { error_loop(); } }
#define RCSOFTCHECK(fn) { rcl_ret_t rc = (fn); if (rc != RCL_RET_OK) { /* log, continue */ } }

static rcl_publisher_t publisher;
static std_msgs__msg__Int32 msg;

static void error_loop(void) { while (1) { usleep(100000); } }

static void timer_callback(rcl_timer_t *timer, int64_t last_call_time)
{
  (void) last_call_time;
  if (timer != NULL) {
    RCSOFTCHECK(rcl_publish(&publisher, &msg, NULL));
    msg.data++;
  }
}

void app_main(void)
{
  rcl_allocator_t allocator = rcl_get_default_allocator();
  rclc_support_t support;
  rcl_node_t node;
  rcl_timer_t timer;
  rclc_executor_t executor;

  RCCHECK(rclc_support_init(&support, 0, NULL, &allocator));
  RCCHECK(rclc_node_init_default(&node, "int32_publisher_rclc", "", &support));

  RCCHECK(rclc_publisher_init_default(
    &publisher, &node,
    ROSIDL_GET_MSG_TYPE_SUPPORT(std_msgs, msg, Int32),
    "std_msgs_msg_Int32"));

  RCCHECK(rclc_timer_init_default(&timer, &support, RCL_MS_TO_NS(1000), timer_callback));

  RCCHECK(rclc_executor_init(&executor, &support.context, 1, &allocator));
  RCCHECK(rclc_executor_add_timer(&executor, &timer));

  msg.data = 0;
  while (1) {
    rclc_executor_spin_some(&executor, RCL_MS_TO_NS(100));
    usleep(10000);
  }
}
```

Depending on the rclc version, `rclc_timer_init_default` may be deprecated in favor of a variant that takes an explicit autostart argument (commonly named `rclc_timer_init_default2`). [Unverified] Check the headers of the version you build against.

**Output**

On the host, after starting the agent and resetting the board:

```bash
ros2 node list
# /int32_publisher_rclc

ros2 topic list
# /parameter_events
# /rosout
# /std_msgs_msg_Int32

ros2 topic echo /std_msgs_msg_Int32
# data: 0
# ---
# data: 1
# ---
```

**Example: Subscriber and Service**

```c
#include <std_msgs/msg/int32.h>
#include <example_interfaces/srv/add_two_ints.h>

static rcl_subscription_t sub;
static std_msgs__msg__Int32 sub_msg;

static rcl_service_t service;
static example_interfaces__srv__AddTwoInts_Request  req;
static example_interfaces__srv__AddTwoInts_Response res;

static void sub_callback(const void *msgin)
{
  const std_msgs__msg__Int32 *m = (const std_msgs__msg__Int32 *) msgin;
  led_set(m->data > 0);
}

static void service_callback(const void *request, void *response)
{
  const example_interfaces__srv__AddTwoInts_Request *rq = request;
  example_interfaces__srv__AddTwoInts_Response *rs = response;
  rs->sum = rq->a + rq->b;
}

/* setup, after node creation */
RCCHECK(rclc_subscription_init_default(
  &sub, &node, ROSIDL_GET_MSG_TYPE_SUPPORT(std_msgs, msg, Int32), "led_cmd"));

RCCHECK(rclc_service_init_default(
  &service, &node, ROSIDL_GET_SRV_TYPE_SUPPORT(example_interfaces, srv, AddTwoInts), "add_two_ints"));

/* executor must have room for 2 handles */
RCCHECK(rclc_executor_init(&executor, &support.context, 2, &allocator));
RCCHECK(rclc_executor_add_subscription(&executor, &sub, &sub_msg, &sub_callback, ON_NEW_DATA));
RCCHECK(rclc_executor_add_service(&executor, &service, &req, &res, service_callback));
```

Callbacks run inside `rclc_executor_spin_some`, so a long-running callback delays every other handle. Keep callbacks short and push heavy work to a separate RTOS task or an interrupt-driven pipeline.

### Memory Configuration

Because `rmw_microxrcedds` uses static pools, entity counts and buffer sizes are configured when building the library, typically through a `colcon.meta` file.

```json
{
  "names": {
    "rmw_microxrcedds": {
      "cmake-args": [
        "-DRMW_UXRCE_MAX_NODES=1",
        "-DRMW_UXRCE_MAX_PUBLISHERS=5",
        "-DRMW_UXRCE_MAX_SUBSCRIPTIONS=5",
        "-DRMW_UXRCE_MAX_SERVICES=2",
        "-DRMW_UXRCE_MAX_CLIENTS=1",
        "-DRMW_UXRCE_MAX_HISTORY=4",
        "-DRMW_UXRCE_TRANSPORT=custom"
      ]
    },
    "microxrcedds_client": {
      "cmake-args": [
        "-DUCLIENT_PROFILE_MULTITHREAD=OFF"
      ]
    }
  }
}
```

Key parameters (names and defaults are version dependent):

- `RMW_UXRCE_MAX_*`: upper bound on nodes, publishers, subscriptions, services, and clients. Creating more than the pool allows makes the creation call fail.
- `RMW_UXRCE_MAX_HISTORY`: number of buffered messages per entity for reliable communication.
- `RMW_UXRCE_TRANSPORT`: selects the built-in transport (`serial`, `udp`, `custom`).
- **MTU and stream history**: the reliable stream buffer is roughly $\text{MTU} \times \text{history}$ bytes per stream. Larger messages need either a larger MTU or fragmentation, which increases RAM use.

#### Message Memory for Dynamic Fields

Fixed-size messages such as `std_msgs/Int32` need no extra work. Messages with strings or sequences (`std_msgs/String`, `sensor_msgs/Range` header `frame_id`, `Float32MultiArray`) need their buffers provided by you.

```c
#include <std_msgs/msg/string.h>

static char text_buffer[64];
static std_msgs__msg__String str_msg;

void init_string_msg(void)
{
  str_msg.data.data = text_buffer;
  str_msg.data.capacity = sizeof(text_buffer);
  str_msg.data.size = 0;
}
```

The `micro_ros_utilities` package offers `micro_ros_utilities_create_message_memory(...)` with a configuration struct that sets per-field capacities, and `micro_ros_string_utilities_set(...)` for string assignment. These allocate through the configured allocator, so on hard-real-time targets prefer static buffers.

### Transports

The client library separates the protocol from the transport. Built-in options include serial (UART with HDLC-style framing), UDP, and TCP. The **custom transport** hook covers everything else (USB CDC, SPI, CAN gateways, BLE serial, RS-485).

```c
#include <rmw_microros/rmw_microros.h>
#include <uxr/client/transport.h>

static bool my_open(struct uxrCustomTransport *t)  { uart_init(115200); return true; }
static bool my_close(struct uxrCustomTransport *t) { uart_deinit(); return true; }

static size_t my_write(struct uxrCustomTransport *t, const uint8_t *buf,
                       size_t len, uint8_t *err)
{
  size_t n = uart_write_bytes(buf, len);
  *err = (n == len) ? 0 : 1;
  return n;
}

static size_t my_read(struct uxrCustomTransport *t, uint8_t *buf,
                      size_t len, int timeout_ms, uint8_t *err)
{
  size_t n = uart_read_bytes_timeout(buf, len, timeout_ms);
  *err = 0;
  return n;
}

/* Register BEFORE rclc_support_init */
rmw_uros_set_custom_transport(
  true,          /* framing enabled: use for stream-oriented links like UART */
  NULL,          /* user parameters passed to callbacks */
  my_open, my_close, my_write, my_read);
```

Use framing (`true`) for byte streams that can lose or merge boundaries (UART, USB CDC). Use `false` for packet-oriented links that already preserve message boundaries.

For network transports, set the agent address at runtime through rmw init options:

```c
rcl_init_options_t init_options = rcl_get_zero_initialized_init_options();
RCCHECK(rcl_init_options_init(&init_options, allocator));

rmw_init_options_t *rmw_options = rcl_init_options_get_rmw_init_options(&init_options);
RCCHECK(rmw_uros_options_set_udp_address("192.168.1.100", "8888", rmw_options));

RCCHECK(rclc_support_init_with_options(&support, 0, NULL, &init_options, &allocator));
```

The same options object can set the ROS domain ID (`rcl_init_options_set_domain_id`).

### Quality of Service

`rclc` provides initializers that select QoS:

| Initializer suffix | Behavior | Use case |
| --- | --- | --- |
| `_default` | Reliable | Commands, configuration, services |
| `_best_effort` | No retransmission, lower overhead | High-rate sensor streams, where the latest sample matters most |

Reliable streams keep messages in the history buffer until acknowledged, which costs RAM and can stall under packet loss. Best-effort avoids this and lowers latency variance. For a control topic like `cmd_vel`, best-effort combined with a watchdog on the MCU is often preferred, since a stale command is worse than a dropped one.

The QoS of the micro-ROS endpoint must be compatible with its ROS 2 peers. A best-effort publisher cannot satisfy a reliable subscriber, which appears as silent non-delivery.

### Executor Semantics and Real-Time Behavior

The rclc executor is designed for deterministic execution:

- **Static handle table**: fixed at `rclc_executor_init`.
- **Handle order**: handles are processed in the order they were added, which makes priority explicit.
- **Trigger conditions**: `rclc_executor_set_trigger` with `rclc_executor_trigger_all`, `rclc_executor_trigger_any`, `rclc_executor_trigger_one`, or a custom function decides when a spin cycle runs callbacks, enabling sensor-fusion style "run when all inputs are fresh" logic.
- **Logical Execution Time (LET)**: `rclc_executor_set_semantics(&executor, RCLCPP_EXECUTOR_LOGICAL_EXECUTION_TIME)` [Unverified: exact constant name varies by version] reads all inputs at the start of the cycle, then executes callbacks, then writes outputs, which gives data-consistent, repeatable behavior.

On an RTOS, a common structure is:

- A high-priority task or timer interrupt running the hardware control loop (for example a 1 kHz PID), completely independent of ROS.
- A lower-priority **micro-ROS task** that spins the executor and exchanges data with the control task through a queue, mutex-protected struct, or double buffer.

This keeps closed-loop timing independent of network jitter and agent availability.

### Time Synchronization

MCUs often lack a wall clock. micro-ROS can synchronize with the agent's clock:

```c
/* Synchronize once after the session is established (timeout in ms) */
rmw_uros_sync_session(1000);

if (rmw_uros_epoch_synchronized()) {
  int64_t now_ns = rmw_uros_epoch_nanos();
  msg.header.stamp.sec     = (int32_t)(now_ns / 1000000000LL);
  msg.header.stamp.nanosec = (uint32_t)(now_ns % 1000000000LL);
}
```

Re-synchronize periodically because MCU oscillators drift. The achievable accuracy depends on transport latency and jitter, so serial links at low baud rates give coarser sync than Ethernet. [Inference] Millisecond-level accuracy is typical for well-behaved links, but measure on your hardware.

### Parameters

`rclc` includes a parameter server so ROS 2 tools (`ros2 param get/set`) can tune the MCU at runtime:

```c
#include <rclc_parameter/rclc_parameter.h>

static rclc_parameter_server_t param_server;

static bool on_param_changed(const Parameter *old_param, const Parameter *new_param, void *ctx)
{
  (void) ctx;
  if (new_param == NULL) return true;
  if (strcmp(new_param->name.data, "kp") == 0) {
    pid_set_kp(new_param->value.double_value);
  }
  return true;   /* accept */
}

RCCHECK(rclc_parameter_server_init_default(&param_server, &node));
RCCHECK(rclc_add_parameter(&param_server, "kp", RCLC_PARAMETER_DOUBLE));
RCCHECK(rclc_parameter_set_double(&param_server, "kp", 1.2));

/* The parameter server occupies several executor handles */
RCCHECK(rclc_executor_init(&executor, &support.context,
                           RCLC_EXECUTOR_PARAMETER_SERVER_HANDLES + 1, &allocator));
RCCHECK(rclc_executor_add_parameter_server(&executor, &param_server, on_param_changed));
```

Parameter servers add both RAM use and executor handles, so budget for them in `colcon.meta` (the parameter services count against the service pool).

### Connection Management

The agent and MCU can each restart independently. A robust client must detect loss of the agent and recreate its entities. The standard pattern is a state machine driven by `rmw_uros_ping_agent`.

```mermaid
stateDiagram-v2
    [*] --> WAITING_AGENT
    WAITING_AGENT --> AGENT_AVAILABLE: ping ok
    WAITING_AGENT --> WAITING_AGENT: ping failed
    AGENT_AVAILABLE --> AGENT_CONNECTED: entities created
    AGENT_AVAILABLE --> WAITING_AGENT: creation failed, destroy partial entities
    AGENT_CONNECTED --> AGENT_CONNECTED: ping ok, spin executor
    AGENT_CONNECTED --> AGENT_DISCONNECTED: ping failed
    AGENT_DISCONNECTED --> WAITING_AGENT: entities destroyed
```

```c
#include <uxr/client/util/time.h>   /* uxr_millis() */

#define EXECUTE_EVERY_N_MS(MS, X) do { \
  static volatile int64_t init = -1; \
  if (init == -1) { init = uxr_millis(); } \
  if (uxr_millis() - init > (MS)) { X; init = uxr_millis(); } \
} while (0)

typedef enum { WAITING_AGENT, AGENT_AVAILABLE, AGENT_CONNECTED, AGENT_DISCONNECTED } agent_state_t;

static agent_state_t state = WAITING_AGENT;

static bool create_entities(void);    /* support, node, pubs, subs, timer, executor */
static void destroy_entities(void);   /* finalize in reverse order */

void micro_ros_task(void *arg)
{
  (void) arg;
  while (1) {
    switch (state) {
      case WAITING_AGENT:
        EXECUTE_EVERY_N_MS(500,
          state = (rmw_uros_ping_agent(100, 1) == RMW_RET_OK) ? AGENT_AVAILABLE : WAITING_AGENT);
        break;

      case AGENT_AVAILABLE:
        state = create_entities() ? AGENT_CONNECTED : WAITING_AGENT;
        if (state == WAITING_AGENT) { destroy_entities(); }
        break;

      case AGENT_CONNECTED:
        EXECUTE_EVERY_N_MS(200,
          state = (rmw_uros_ping_agent(100, 1) == RMW_RET_OK) ? AGENT_CONNECTED : AGENT_DISCONNECTED);
        if (state == AGENT_CONNECTED) {
          rclc_executor_spin_some(&executor, RCL_MS_TO_NS(100));
        }
        break;

      case AGENT_DISCONNECTED:
        destroy_entities();
        state = WAITING_AGENT;
        break;
    }
  }
}
```

On loss of connection, the MCU should enter a **safe state** (for example zero motor output) rather than holding the last command.

### Robotics Example: Differential Drive Base Controller

This node runs on an MCU that drives two motors and reads an ultrasonic sensor. It subscribes to velocity commands, publishes range readings, and stops the motors if commands stop arriving.

```c
#include <string.h>
#include <rcl/rcl.h>
#include <rclc/rclc.h>
#include <rclc/executor.h>
#include <geometry_msgs/msg/twist.h>
#include <sensor_msgs/msg/range.h>
#include <uxr/client/util/time.h>
#include <rmw_microros/rmw_microros.h>

#define CMD_TIMEOUT_MS 500

static rcl_subscription_t cmd_sub;
static rcl_publisher_t    range_pub;
static rcl_timer_t        ctrl_timer;

static geometry_msgs__msg__Twist cmd_msg;
static sensor_msgs__msg__Range   range_msg;
static char frame_id_buf[24] = "ultrasonic_link";

static volatile int64_t last_cmd_ms;

/* Hardware-specific functions supplied by the application */
extern void   motors_set_twist(float linear_x, float angular_z);
extern void   motors_stop(void);
extern float  ultrasonic_read_m(void);

static void cmd_vel_cb(const void *msgin)
{
  const geometry_msgs__msg__Twist *m = (const geometry_msgs__msg__Twist *) msgin;
  motors_set_twist((float) m->linear.x, (float) m->angular.z);
  last_cmd_ms = uxr_millis();
}

static void control_timer_cb(rcl_timer_t *timer, int64_t last_call_time)
{
  (void) last_call_time;
  if (timer == NULL) { return; }

  if (uxr_millis() - last_cmd_ms > CMD_TIMEOUT_MS) {
    motors_stop();                       /* command watchdog */
  }

  range_msg.range = ultrasonic_read_m();
  if (rmw_uros_epoch_synchronized()) {
    int64_t ns = rmw_uros_epoch_nanos();
    range_msg.header.stamp.sec     = (int32_t)(ns / 1000000000LL);
    range_msg.header.stamp.nanosec = (uint32_t)(ns % 1000000000LL);
  }
  rcl_publish(&range_pub, &range_msg, NULL);
}

bool create_entities(void)
{
  rcl_allocator_t allocator = rcl_get_default_allocator();
  static rclc_support_t support;
  static rcl_node_t node;

  if (rclc_support_init(&support, 0, NULL, &allocator) != RCL_RET_OK) return false;
  if (rclc_node_init_default(&node, "base_mcu", "", &support) != RCL_RET_OK) return false;

  if (rclc_subscription_init_best_effort(
        &cmd_sub, &node,
        ROSIDL_GET_MSG_TYPE_SUPPORT(geometry_msgs, msg, Twist), "cmd_vel") != RCL_RET_OK) return false;

  if (rclc_publisher_init_best_effort(
        &range_pub, &node,
        ROSIDL_GET_MSG_TYPE_SUPPORT(sensor_msgs, msg, Range), "ultrasonic/range") != RCL_RET_OK) return false;

  if (rclc_timer_init_default(&ctrl_timer, &support, RCL_MS_TO_NS(50), control_timer_cb) != RCL_RET_OK) return false;

  range_msg.header.frame_id.data     = frame_id_buf;
  range_msg.header.frame_id.size     = strlen(frame_id_buf);
  range_msg.header.frame_id.capacity = sizeof(frame_id_buf);
  range_msg.radiation_type = sensor_msgs__msg__Range__ULTRASOUND;
  range_msg.field_of_view  = 0.26f;
  range_msg.min_range      = 0.02f;
  range_msg.max_range      = 4.0f;

  if (rclc_executor_init(&executor, &support.context, 2, &allocator) != RCL_RET_OK) return false;
  rclc_executor_add_subscription(&executor, &cmd_sub, &cmd_msg, &cmd_vel_cb, ON_NEW_DATA);
  rclc_executor_add_timer(&executor, &ctrl_timer);

  rmw_uros_sync_session(500);
  last_cmd_ms = uxr_millis();
  return true;
}
```

Verify from the ROS 2 side:

```bash
ros2 topic pub -r 10 /cmd_vel geometry_msgs/msg/Twist "{linear: {x: 0.2}, angular: {z: 0.0}}"
ros2 topic hz /ultrasonic/range
```

The `cmd_vel` and `ultrasonic/range` topics are visible to any ROS 2 node, so a navigation stack can consume the range data and command the base without knowing that an MCU is involved.

### Bandwidth and Latency Budgeting

Serial links are frequently the bottleneck. Estimate required throughput from message size and rate:

$$B = \sum_{i} f_i \cdot (S_i + O)$$

where $f_i$ is the publish rate of topic $i$ in Hz, $S_i$ is its serialized payload size in bytes, and $O$ is per-message protocol overhead (XRCE headers, framing, and, for reliable streams, acknowledgements).

For a UART using 8N1 framing, each byte costs 10 bits on the wire, so the minimum baud rate satisfies:

$$\text{baud} \ge 10 \cdot B$$

**Example:** a 50 Hz IMU topic with a 300-byte payload and roughly 30 bytes of overhead gives $B = 50 \cdot 330 = 16500$ bytes/s, so $\text{baud} \ge 165000$. A 115200 baud link is insufficient; 921600 baud or USB CDC would be appropriate. [Inference] Real overhead varies with QoS and fragmentation, so leave a margin of at least 30 to 50 percent and confirm with measurement.

Large messages such as `nav_msgs/Odometry` contain two 36-element `float64` covariance arrays (about 576 bytes for covariance alone), so they can exceed the MTU and be fragmented. Prefer compact custom messages or `Float32MultiArray` for high-rate telemetry, and publish full-fidelity messages at lower rates.

### Custom Messages

Custom `.msg` and `.srv` types can be added by placing the interface package in the firmware workspace's `extra_packages` directory (for `micro_ros_setup`) or the equivalent folder for the platform integration, then rebuilding the library. The same package must exist on the host so the ROS 2 side can decode the type. Keep messages fixed-size where possible: bounded arrays (`float32[6]`) avoid dynamic allocation, whereas unbounded sequences and strings require you to supply buffers.

### Debugging and Testing

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Node never appears in `ros2 node list` | Agent not running, wrong port/device, or wrong baud | Run agent with `-v6`; check the session-create log lines |
| `rclc_support_init` fails | Transport not registered before init, or agent unreachable | Register custom transport first; verify with `rmw_uros_ping_agent` |
| Creation of the N-th publisher fails | Pool limit reached | Increase `RMW_UXRCE_MAX_PUBLISHERS` and rebuild the library |
| Data flows one way only | QoS incompatibility | Match reliable vs best-effort on both sides |
| Messages truncated or dropped | MTU/history too small, or bandwidth exceeded | Raise MTU or history, lower rate, or raise baud rate |
| Random resets or hard faults | Stack overflow in micro-ROS task | Increase task stack; measure high-water mark |
| Stale timestamps | Clock not synchronized | Call `rmw_uros_sync_session` and re-sync periodically |
| Works on USB but not after reboot | Agent holds an old session for the same client key | Restart the agent, or set a unique client key with `rmw_uros_options_set_client_key` |

**Host-side inspection tools**

```bash
ros2 node list
ros2 topic list -t
ros2 topic hz /ultrasonic/range
ros2 topic bw /ultrasonic/range
ros2 topic delay /some/stamped_topic
ros2 doctor --report
```

**Testing strategy**

- **Host build**: compile the application logic against the `host` firmware target and run it as a Linux process talking to a local agent over UDP. This enables CI tests with `launch_testing` and `pytest` without hardware.
- **Hardware-in-the-loop**: run the real firmware against a scripted ROS 2 test node that publishes commands and asserts on responses.
- **Fault injection**: kill the agent mid-run, unplug the transport, and flood the topic to verify the reconnection state machine and safe-state behavior.

### Security and Safety Considerations

- The XRCE client-to-agent link should be treated as **trusted-network only**. [Inference] The protocol does not provide the DDS-Security suite that full ROS 2 nodes can use, so protect the link physically (wired serial, isolated VLAN) or by tunneling (VPN, WireGuard) where the MCU supports it.
- The agent is a single point of failure and a bridge into the DDS graph. Run it with minimal privileges and restrict which hosts can reach its UDP/TCP port.
- Never let safety-critical behavior depend on network delivery. Emergency stops, current limits, and end-stop protection belong in MCU firmware or hardware, not in ROS 2 callbacks.
- Implement command watchdogs and a defined safe state for agent loss, as shown in the base controller example.
- Behavior of timing, memory limits, and reconnection may vary by platform, RTOS version, and micro-ROS release; validate on the target hardware and configuration.

### Best Practices

- Decouple the hardware control loop from the micro-ROS spin task; exchange data through thread-safe buffers.
- Size all pools and buffers in `colcon.meta` to what the application needs and no more; monitor free heap and stack high-water marks.
- Prefer static or pre-allocated message buffers; avoid allocating inside callbacks.
- Choose best-effort QoS for high-rate sensor data and reliable for commands, configuration, and services.
- Use unique, meaningful topic and node names, and namespaces that match the robot's structure.
- Keep callbacks short, and never block on the transport inside a callback.
- Implement the reconnection state machine from the start, not as a later addition.
- Pin the micro-ROS release and ROS 2 distribution for both agent and firmware, since mismatches cause hard-to-diagnose failures.
- Log the agent output during bring-up; it is usually the fastest way to see why a session failed.

**Conclusion**

micro-ROS lets MCU firmware participate in a ROS 2 system using familiar concepts while respecting tight memory and real-time budgets. The key design elements are the client/agent split over DDS-XRCE, statically sized middleware pools, the deterministic rclc executor, and careful transport, QoS, and reconnection handling. Used with a clear separation between the hardware control loop and the ROS-facing task, it provides a practical way to integrate low-level robot hardware into a larger ROS 2 architecture.

**Related Topics**

- Micro XRCE-DDS protocol internals: sessions, streams, and object creation
- DDS and RTPS fundamentals, and DDS-XRCE standard (OMG)
- rclc executor: trigger conditions and Logical Execution Time semantics
- ROS 2 QoS profiles and compatibility rules
- FreeRTOS and Zephyr task design for mixed-criticality firmware
- Custom transports: USB CDC, SPI, CAN, and BLE bridging
- Real-time scheduling analysis for embedded ROS 2 (response-time analysis)
- ros2_control hardware interfaces bridging to micro-ROS devices
- CI for embedded ROS 2: host-target builds and hardware-in-the-loop
- Alternative approaches: rosserial (legacy), Zenoh-based bridges, and Zenoh-Pico
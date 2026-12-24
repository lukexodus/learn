## Embedded RTOS Landscape: FreeRTOS and Zephyr


Robots rarely run on a single computer. A Linux-class application processor handles perception, planning, and networking, while microcontrollers (MCUs) and real-time cores close motor loops, read encoders and IMUs, talk over CAN or EtherCAT, and enforce safe states. Those MCUs usually run a small embedded real-time operating system (RTOS). **FreeRTOS** and **Zephyr** are the two most widely used open-source choices. FreeRTOS is a compact kernel with a large ecosystem of vendor ports, and Zephyr is a full embedded platform with a device model, native networking and Bluetooth stacks, and a Linux-style build and configuration system.

### Role of an Embedded RTOS in Robotics

| Layer | Typical hardware | Typical OS | Typical functions |
| --- | --- | --- | --- |
| Application compute | Arm Cortex-A, x86, GPU module | Linux, optionally with PREEMPT_RT | Perception, SLAM, planning, ROS 2 nodes |
| Real-time core(s) on the same SoC | Cortex-M / Cortex-R cores next to Cortex-A | Zephyr, FreeRTOS, vendor RTOS | Fast control loops, fieldbus, safety monitoring |
| Standalone MCU | Cortex-M, RISC-V, ESP32, etc. | FreeRTOS, Zephyr | Motor driver, battery management, sensor hub, gripper controller |
| Dedicated safety controller | Lockstep MCU, safety PLC | Certified RTOS or bare metal | Emergency stop, safe torque off, speed monitoring |

An RTOS on an MCU provides what a bare-metal super-loop lacks:

- **Preemptive priority scheduling**, so urgent work runs first regardless of what lower-priority code is doing.
- **Structured concurrency**, with threads, queues, semaphores, and timers instead of hand-rolled state machines.
- **Isolation of timing concerns**, so a slow telemetry path does not delay the control loop.
- **Portability and reuse** of middleware such as networking stacks, file systems, and bootloaders.

The trade-offs are RAM and flash overhead, context-switch cost, and the need to reason about priorities, shared data, and stack sizes.

### The Embedded RTOS Landscape

| System | Nature | Notes |
| --- | --- | --- |
| **FreeRTOS** | Kernel plus libraries | Very widely ported, MIT-licensed, stewarded by Amazon Web Services (AWS) |
| **Zephyr** | Full RTOS platform | Linux Foundation project, Apache 2.0, devicetree and Kconfig driven |
| Eclipse ThreadX | Kernel plus middleware | Formerly Azure RTOS, now open source under the Eclipse Foundation |
| NuttX | POSIX-oriented RTOS | Used in the PX4 flight stack; supported by micro-ROS |
| RTEMS | POSIX-oriented RTOS | Common in space and some industrial systems |
| RT-Thread | RTOS plus component ecosystem | Strong in Asia-Pacific markets |
| VxWorks, QNX, INTEGRITY, PikeOS | Commercial RTOSes / separation kernels | Safety certification, long-term vendor support, mixed-criticality partitioning |
| SAFERTOS | Commercial FreeRTOS-derived kernel | Pre-certified for functional safety; check the vendor's current certificates |

Selection among open-source options in practice is usually driven by chip vendor SDKs, connectivity requirements (Bluetooth Low Energy, Thread, Wi-Fi), team experience, certification needs, and long-term maintenance policy.

### FreeRTOS

#### Overview and Governance

FreeRTOS has been developed since the early 2000s and is distributed under the MIT license. It is a small preemptive kernel with optional libraries for networking, cloud connectivity, and security. Amazon Web Services maintains it and publishes long-term support (LTS) releases:

- The FreeRTOS 202604 LTS release bundles kernel version 11.3.0, with LTS support running until 30 April 2028. [github](https://github.com/FreeRTOS/FreeRTOS-LTS)
- LTS releases provide feature stability, security updates, and critical bug fixes for two years, and an Extended Maintenance Plan (EMP) can add up to ten further years of security patches and critical fixes. [amazon](https://aws.amazon.com/about-aws/whats-new/2026/04/freertos-lts/)[github](https://github.com/FreeRTOS/FreeRTOS-LTS)
- Kernel 11.3.0 adds new hardware ports and security hardening, and reduces the number of MPU regions FreeRTOS claims, leaving more hardware regions for application-level memory protection. [amazon](https://aws.amazon.com/about-aws/whats-new/2026/04/freertos-lts/)
- The release's libraries are verified for memory safety and MISRA-C compliance, and it adds MQTT v5.0 support in coreMQTT and year-2038 readiness in coreSNTP. [amazon](https://aws.amazon.com/about-aws/whats-new/2026/04/freertos-lts/)

Release numbers, support windows, and contents change over time, so check the FreeRTOS LTS page before committing to a version.

#### Source Layout and Portability

The core kernel is a handful of C files (`tasks.c`, `queue.c`, `list.c`, plus optional `timers.c`, `event_groups.c`, `stream_buffer.c`). Hardware dependence is isolated in a **port layer** (context switch, tick timer, critical sections) and a **heap implementation**. Per-project behavior is set in `FreeRTOSConfig.h`.

```c
/* FreeRTOSConfig.h (excerpt, illustrative; names and defaults vary by version and port) */
#define configUSE_PREEMPTION               1
#define configUSE_TIME_SLICING             1
#define configTICK_RATE_HZ                 ( 1000 )
#define configMAX_PRIORITIES               ( 8 )
#define configMINIMAL_STACK_SIZE           ( 128 )          /* in WORDS, not bytes */
#define configTOTAL_HEAP_SIZE              ( 32 * 1024 )
#define configSUPPORT_STATIC_ALLOCATION    1
#define configSUPPORT_DYNAMIC_ALLOCATION   1
#define configUSE_MUTEXES                  1
#define configUSE_TASK_NOTIFICATIONS       1
#define configCHECK_FOR_STACK_OVERFLOW     2
#define configASSERT( x ) if( ( x ) == 0 ) { taskDISABLE_INTERRUPTS(); for( ;; ); }
```

#### Scheduling Model

- **Fixed-priority preemptive scheduling**: the highest-priority ready task runs. A **higher number means higher priority**, and priority 0 is reserved for the idle task.
- **Optional time slicing** among ready tasks of equal priority, and a **cooperative mode** for simple systems.
- **Tickless idle** reduces wake-ups for low-power designs.
- **Symmetric multiprocessing (SMP)** is supported in the mainline kernel from the 11.x series via the `configNUMBER_OF_CORES` setting. Details depend on version and port.

#### Inter-Task Communication and Synchronization

| Primitive | Use |
| --- | --- |
| Queues | Copy-based message passing between tasks and from ISRs |
| Binary / counting semaphores | Event signaling and resource counting |
| Mutexes (with priority inheritance) | Mutual exclusion of shared resources; recursive variants available |
| Task notifications | Lightweight, per-task signaling that is faster and smaller than semaphores |
| Event groups | Waiting on combinations of event bits |
| Stream and message buffers | Byte or message streams, typically one writer and one reader |
| Software timers | Callbacks run in a timer daemon task (they must not block) |

Binary semaphores do not provide priority inheritance. Use a mutex when protecting a shared resource.

#### Memory Management

FreeRTOS offers several heap implementations (`heap_1` through `heap_5`) with different properties: allocation-only, allocate and free, coalescing free blocks, and multiple memory regions. It also supports fully static allocation, where the application supplies the memory for tasks, queues, and semaphores. Real-time practice is to allocate everything at startup and avoid runtime allocation in control paths.

On parts with a Memory Protection Unit (MPU), MPU-enabled ports allow tasks to run unprivileged with restricted memory regions, created through the restricted-task APIs.

#### Interrupts

Kernel calls from interrupt handlers must use the `...FromISR` variants. On Arm Cortex-M, interrupts are split by priority threshold:

- Interrupts at or below the configured maximum API-call priority may use `FromISR` APIs and are masked during kernel critical sections.
- Interrupts above that threshold are never masked by the kernel, giving the lowest latency, but they must not call any FreeRTOS API.

Misconfiguring this threshold is a classic source of rare crashes. Enable `configASSERT` during development, since the port layer checks the interrupt priority on API entry.

#### Example: Periodic Sampling and Control

```c
#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"

typedef struct { uint32_t t_us; int32_t pos; } EncoderSample;

static QueueHandle_t xSampleQ;
static TaskHandle_t  xCtlTask;

/* board-specific helpers, assumed to exist */
extern uint32_t micros(void);
extern int32_t  read_encoder(void);
extern float    pid_step(const EncoderSample *s);
extern void     write_pwm(float duty);

static void vSamplerTask(void *arg)
{
    (void)arg;
    TickType_t last = xTaskGetTickCount();
    for (;;) {
        EncoderSample s = { .t_us = micros(), .pos = read_encoder() };
        xQueueOverwrite(xSampleQ, &s);            /* length-1 queue: keep only the latest */
        xTaskNotifyGive(xCtlTask);
        xTaskDelayUntil(&last, pdMS_TO_TICKS(1)); /* drift-free 1 kHz (needs a 1 ms tick) */
    }
}

static void vControlTask(void *arg)
{
    (void)arg;
    EncoderSample s;
    for (;;) {
        ulTaskNotifyTake(pdTRUE, portMAX_DELAY);  /* block until a new sample is signaled */
        xQueuePeek(xSampleQ, &s, 0);
        write_pwm(pid_step(&s));
    }
}

int main(void)
{
    board_init();
    xSampleQ = xQueueCreate(1, sizeof(EncoderSample));
    xTaskCreate(vSamplerTask, "sample", 256, NULL, 3, NULL);
    xTaskCreate(vControlTask, "ctl",    512, NULL, 4, &xCtlTask);
    vTaskStartScheduler();
    for (;;) { }
}
```

Points to note:

- Stack depths are in **words**, not bytes.
- `xTaskDelayUntil` against a running wake time avoids the drift of repeated `vTaskDelay` calls.
- API details such as `xTaskDelayUntil` availability vary across kernel versions. Check the documentation for the version in use.

#### Ecosystem

FreeRTOS libraries include a TCP/IP stack (FreeRTOS-Plus-TCP), MQTT, HTTP, JSON, PKCS#11, and over-the-air update components. Many silicon vendors bundle FreeRTOS in their SDKs, and Espressif's ESP-IDF uses a FreeRTOS variant adapted for its multi-core chips. The kernel can also run as a Linux or Windows simulator for host-side testing.

### Zephyr

#### Overview and Release Process

Zephyr is an open-source RTOS hosted by the Linux Foundation. It originated from the Virtuoso RTOS lineage and Wind River's Rocket, and its initial release was on 26 July 2016. [Wikipedia](https://en.wikipedia.org/wiki/Zephyr_(operating_system))

Release status at the time of writing:

- Version 4.4.0 was released on 14 April 2026, and it was the first release under the project's new twice-yearly cadence. [Wikipedia](https://en.wikipedia.org/wiki/Zephyr_(operating_system))[zephyrproject](https://www.zephyrproject.org/announcements/)
- The next planned release is 4.5, targeted for October 2026, so confirm the current version before starting a project. [nordicsemi](https://nrfconnectdocs.nordicsemi.com/ncs/latest/zephyr/releases/index.html)
- Stable releases are supported for two release cycles, roughly a year. Long-term support (LTS) releases are published every 2.5 to 3 years and maintained independently for about five years. [zephyrproject](https://docs.zephyrproject.org/latest/releases/index.html)
- Zephyr 3.7 is the LTS release (LTS3) listed as currently supported. [zephyrproject](https://docs.zephyrproject.org/latest/releases/index.html)

Because of API evolution between releases (for example, the board and hardware-model reorganization in the 4.x series), plan for migration effort when moving between non-LTS versions.

#### Architecture

Zephyr is organized as layers that are configured at build time:

| Layer | Content |
| --- | --- |
| Kernel | Threads, scheduler, ISRs, timers, synchronization, memory slabs and heaps, optional userspace |
| Device model and drivers | Uniform driver APIs for GPIO, SPI, I2C, UART, CAN, ADC, PWM, sensors, and more |
| Devicetree | Hardware description (pins, buses, peripherals), with application overlays |
| Kconfig | Compile-time feature selection (`prj.conf`, `menuconfig`) |
| Subsystems | Networking (IPv4/IPv6, TCP/UDP, sockets, MQTT, CoAP, LwM2M), Bluetooth (host and controller), USB, file systems, logging, shell, settings, power management, inter-processor communication, state machines, zbus message bus |
| Tooling | `west` meta-tool, CMake build, Twister test runner, Zephyr SDK toolchains, `native_sim` for host-side execution |

The build and configuration flow resembles Linux kernel development: the application selects a board, merges Kconfig fragments and devicetree overlays, and CMake produces a single firmware image.

#### Scheduling Model

- **Priority-based, with a cooperative/preemptible split.** A **lower number means higher priority**. Negative priorities are cooperative threads, which are never preempted by other threads. Non-negative priorities are preemptible. The idle thread has the lowest priority.
- **Selectable ready-queue implementations** (simple list, scalable red-black tree, multi-queue) trade footprint against scaling.
- **Optional time slicing** among preemptible threads of equal priority.
- **Optional deadline scheduling** to order same-priority threads by deadline (EDF-style), via per-thread deadlines.
- **SMP** support for multi-core targets.
- **Priority inheritance** is built into `k_mutex`.
- **Zero-latency interrupts** can be declared so that selected interrupts are not masked by kernel critical sections (they must not call kernel APIs).

```mermaid
flowchart LR
    A["Cooperative threads: negative priority, never preempted by threads"] --> B["Preemptible threads: 0 is highest, larger numbers are lower"]
    B --> C["Idle thread: lowest priority"]
```

The diagram below contrasts the priority-number conventions of the two kernels, a frequent source of porting mistakes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" font-family="Arial, Helvetica, sans-serif">
<title>Priority Numbering Conventions: FreeRTOS vs Zephyr (svg_diagram)</title>
<rect width="900" height="300" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Priority Numbering Conventions: FreeRTOS vs Zephyr (svg_diagram)</text>
<text x="40" y="70" font-size="14" font-weight="bold" fill="#111111">FreeRTOS: higher number = higher priority</text>
<rect x="60" y="86" width="780" height="34" fill="#bfdbfe" stroke="#334155" />
<text x="70" y="108" font-size="12" fill="#111111">0 (idle task, lowest)</text>
<text x="830" y="108" text-anchor="end" font-size="12" fill="#111111">configMAX_PRIORITIES - 1 (highest)</text>
<line x1="60" y1="138" x2="840" y2="138" stroke="#334155" stroke-width="2" marker-end="url(#ar)" />
<text x="450" y="156" text-anchor="middle" font-size="12" fill="#111111">increasing urgency</text>
<text x="40" y="196" font-size="14" font-weight="bold" fill="#111111">Zephyr: lower number = higher priority</text>
<rect x="60" y="212" width="260" height="34" fill="#fde68a" stroke="#334155" />
<rect x="320" y="212" width="520" height="34" fill="#bbf7d0" stroke="#334155" />
<text x="70" y="234" font-size="12" fill="#111111">cooperative: most negative = highest</text>
<text x="330" y="234" font-size="12" fill="#111111">preemptible: 0 = highest ... larger = lower (idle lowest)</text>
<line x1="840" y1="264" x2="60" y2="264" stroke="#334155" stroke-width="2" marker-end="url(#ar)" />
<text x="450" y="284" text-anchor="middle" font-size="12" fill="#111111">increasing urgency (right to left)</text>
</svg>

#### Synchronization and Communication

| Primitive | Use |
| --- | --- |
| `k_sem`, `k_mutex`, `k_condvar` | Counting semaphores, mutexes with priority inheritance, condition variables |
| `k_msgq`, `k_fifo`/`k_lifo`, `k_queue`, `k_pipe`, `k_mbox` | Message passing and data queues |
| `k_event`, `k_poll` | Event flags and multi-object waiting |
| `k_work`, `k_work_delayable` | Deferred work run in a work-queue thread |
| `k_timer` | Timer callbacks (run in interrupt context, so keep them short) |
| zbus | Publish/subscribe message bus between threads and subsystems |
| IPC service (OpenAMP/RPMsg backends) | Communication with other cores or an application processor |

Objects can be declared statically with macros such as `K_SEM_DEFINE`, `K_MSGQ_DEFINE`, and `K_THREAD_DEFINE`, avoiding runtime allocation.

#### Memory Protection and Userspace

On MPU- or MMU-equipped targets, enabling userspace lets threads run unprivileged with memory domains and kernel-object permissions, and system calls cross a privilege boundary. Hardware stack protection and stack canaries help detect overflows. These features add overhead and configuration work, and availability depends on the architecture and SoC.

#### Safety Program

The Zephyr Safety Committee's stated goal is certification to IEC 61508 at SIL 3 / Systematic Capability 3 for a limited source scope. A recent paper describes the effort as following the IEC 61508 Route 3S pathway with a Safety-Element-out-of-Context scope. A program that is working toward certification is not a certified product, so verify the current status and the exact certified scope with the project and a certification body before relying on it for a safety function. [zephyrproject](https://docs.zephyrproject.org/3.5.0/safety/safety_overview.html)[ceur-ws](https://ceur-ws.org/Vol-4184/paper6.pdf)

#### Example: Periodic Control Thread and Command Queue

```c
#include <zephyr/kernel.h>

#define CTRL_PERIOD_US 1000

struct cmd { float target_vel; };
K_MSGQ_DEFINE(cmd_q, sizeof(struct cmd), 4, 4);

/* board-specific helpers, assumed to exist */
extern int   receive_cmd(struct cmd *c);          /* blocks on UART/CAN/micro-ROS */
extern float read_velocity(void);
extern void  write_pwm(float duty);
extern float pid_step(float target, float measured);

static void control_thread(void *p1, void *p2, void *p3)
{
    ARG_UNUSED(p1); ARG_UNUSED(p2); ARG_UNUSED(p3);

    struct cmd cur = { 0 };
    int64_t next = k_uptime_ticks();
    const int64_t period = k_us_to_ticks_ceil64(CTRL_PERIOD_US);

    for (;;) {
        next += period;
        k_sleep(K_TIMEOUT_ABS_TICKS(next));       /* absolute deadline: no cumulative drift */

        (void)k_msgq_get(&cmd_q, &cur, K_NO_WAIT); /* take newest command if any */
        write_pwm(pid_step(cur.target_vel, read_velocity()));
    }
}

static void comms_thread(void *p1, void *p2, void *p3)
{
    ARG_UNUSED(p1); ARG_UNUSED(p2); ARG_UNUSED(p3);

    struct cmd c;
    for (;;) {
        if (receive_cmd(&c) == 0) {
            while (k_msgq_put(&cmd_q, &c, K_NO_WAIT) != 0) {
                struct cmd old;
                (void)k_msgq_get(&cmd_q, &old, K_NO_WAIT);  /* queue full: drop oldest */
            }
        }
    }
}

K_THREAD_DEFINE(ctrl_tid,  1024, control_thread, NULL, NULL, NULL, K_PRIO_PREEMPT(1), 0, 0);
K_THREAD_DEFINE(comms_tid, 2048, comms_thread,   NULL, NULL, NULL, K_PRIO_PREEMPT(5), 0, 0);
```

A matching `prj.conf` fragment:

```plaintext
# prj.conf (illustrative)
CONFIG_SYS_CLOCK_TICKS_PER_SEC=10000   # 100 us tick resolution for sub-ms periods
CONFIG_TIMESLICING=n                   # strict priority behavior between equal threads
CONFIG_THREAD_ANALYZER=y               # stack and CPU usage reports
CONFIG_THREAD_STACK_INFO=y
CONFIG_LOG=y
CONFIG_LOG_MODE_DEFERRED=y             # keep log formatting out of the control path
```

Typical workflow with the `west` tool (board names and options vary by release):

```bash
west init -m https://github.com/zephyrproject-rtos/zephyr --mr v4.4.0 my-workspace
cd my-workspace && west update
west build -b nucleo_f446re app           # build for a board
west build -t menuconfig                  # interactive Kconfig
west flash                                # program the target
west twister -T tests/                    # run tests in simulation or on hardware
```

The control thread uses priority `K_PRIO_PREEMPT(1)`, which is higher than the comms thread at `K_PRIO_PREEMPT(5)` because lower numbers win. The default `main()` thread runs at priority 0 and is blocked or idle in this design.

### Side-by-Side Comparison

| Aspect | FreeRTOS | Zephyr |
| --- | --- | --- |
| Scope | Kernel plus optional libraries | Kernel, drivers, device model, protocol stacks, tooling |
| License | MIT | Apache 2.0 |
| Stewardship | Amazon Web Services | Linux Foundation project with community governance |
| Hardware description | Vendor HAL / BSP and `FreeRTOSConfig.h` | Devicetree and Kconfig |
| Build system | Any (Make, CMake, vendor IDE) | CMake with `west` |
| Priority convention | Higher number = higher priority | Lower number = higher priority; negative = cooperative |
| Scheduling extras | Time slicing, cooperative mode, SMP in 11.x | Time slicing, deadline ordering, multiple queue backends, SMP |
| Memory protection | MPU ports with restricted tasks | Userspace with memory domains on MPU/MMU targets |
| Networking / Bluetooth | FreeRTOS-Plus-TCP or lwIP; Bluetooth via vendor stacks | Native IP stack and Bluetooth host and controller |
| POSIX support | Add-on POSIX layer | POSIX subsystem |
| Support model | 2-year LTS releases plus optional extended maintenance | Twice-yearly releases plus ~5-year LTS branches |
| Footprint | Very small kernel [Inference: configuration-dependent] | Larger baseline that scales down by configuration [Inference: configuration-dependent] |
| Learning curve | Low for the kernel; porting and drivers are vendor-specific | Higher up front (devicetree, Kconfig, west), then consistent across boards |
| Host-side testing | Simulator ports, unit-test frameworks | `native_sim`, Twister, ztest |
| Safety path | Commercial derivative (SAFERTOS) | Community certification program in progress |
| micro-ROS | Supported | Supported |

### Schedulability and Timing Budget on an MCU

For fixed-priority preemptive scheduling, the rate-monotonic utilization test and response-time analysis apply in the same way on an MCU as on any single core. For independent periodic tasks with execution times $C_i$ and periods $T_i$, the total utilization is $U = \sum_i C_i / T_i$. The Liu and Layland sufficient bound is $U \le n(2^{1/n} - 1)$. The exact test is the fixed-point response time:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

Here $B_i$ is blocking by lower-priority tasks (for example, through a critical section) and $hp(i)$ is the set of higher-priority tasks.

**Example: a four-task robot joint controller**

| Task | Period $T$ | WCET $C$ | Priority (shorter period = higher) | Response time $R$ |
| --- | --- | --- | --- | --- |
| Velocity / torque control | 1 ms | 0.1 ms | Highest | 0.1 ms |
| State estimation | 5 ms | 0.5 ms | 2nd | 0.6 ms |
| Communications (CAN / micro-ROS) | 20 ms | 2 ms | 3rd | 2.8 ms |
| Telemetry and logging | 100 ms | 5 ms | Lowest | 8.9 ms |

Total utilization is $U = 0.1 + 0.1 + 0.1 + 0.05 = 0.35$, well below the four-task bound of about $0.757$, and every response time is far below its period. This calculation ignores interrupt service time, tick overhead, context switches, and blocking, which must be added to the $C_i$ and $B_i$ terms on real hardware.

**Key design rules**

- Run the innermost current loop (often 10–20 kHz field-oriented control) in a **timer-driven interrupt**, not a task, and keep the ISR short and deterministic.
- Run the outer velocity and position loops in a high-priority task or thread, and keep communication, logging, and diagnostics at lower priorities.
- Never perform blocking I/O, dynamic allocation, or formatted logging in a control path.
- Use priority-inheritance mutexes for shared data, and keep critical sections short and bounded.

### Firmware Architecture for a Robot Joint

```mermaid
flowchart TB
    subgraph ISR["Interrupt level"]
        A["PWM / ADC timer ISR: current loop"]
        B["Encoder capture ISR"]
        C["CAN RX ISR"]
    end
    subgraph HIGH["High-priority tasks"]
        D["Velocity and position loop, 1 kHz"]
        E["State estimator, 200 Hz"]
    end
    subgraph LOW["Lower-priority tasks"]
        F["Communications: CAN / micro-ROS / UART"]
        G["Telemetry and logging"]
        H["Diagnostics and watchdog supervisor"]
    end
    B --> E
    A --> D
    C --> F
    E --> D
    F -->|"commands via queue"| D
    D -->|"status via queue"| G
    H -.->|"monitors task liveness"| D
    H -.-> F
```

### Integrating with ROS 2: micro-ROS and Alternatives

micro-ROS brings ROS 2 concepts (nodes, publishers, subscribers, services, parameters) to MCUs through the XRCE-DDS protocol and a client library (`rclc`) with its own executor. An agent process on a Linux host bridges the MCU to the DDS data space. Per the micro-ROS documentation, it is supported on FreeRTOS, Zephyr, and NuttX, in addition to Linux and Windows, and its project setup tooling lists the Humble, Iron, Jazzy, Kilted, and Rolling ROS 2 distributions as supported. Verify distribution and board support against the current documentation. [ros](https://micro.ros.org/docs/overview/rtos)[github](https://github.com/micro-ROS/micro_ros_setup/pull/780/files)

A minimal client skeleton, with error handling omitted and the transport (serial, UDP, custom) configured separately because it is platform-specific:

```c
#include <rcl/rcl.h>
#include <rclc/rclc.h>
#include <rclc/executor.h>
#include <std_msgs/msg/int32.h>

static rcl_publisher_t pub;
static std_msgs__msg__Int32 msg;

static void timer_cb(rcl_timer_t *timer, int64_t last_call_time)
{
    (void)last_call_time;
    if (timer != NULL) {
        msg.data++;
        rcl_publish(&pub, &msg, NULL);
    }
}

void microros_task(void)
{
    rcl_allocator_t allocator = rcl_get_default_allocator();
    rclc_support_t support;
    rclc_support_init(&support, 0, NULL, &allocator);

    rcl_node_t node;
    rclc_node_init_default(&node, "mcu_node", "", &support);

    rclc_publisher_init_default(&pub, &node,
        ROSIDL_GET_MSG_TYPE_SUPPORT(std_msgs, msg, Int32), "mcu_counter");

    rcl_timer_t timer;
    rclc_timer_init_default(&timer, &support, RCL_MS_TO_NS(100), timer_cb);

    rclc_executor_t exec;
    rclc_executor_init(&exec, &support.context, 1, &allocator);
    rclc_executor_add_timer(&exec, &timer);

    rclc_executor_spin(&exec);   /* runs forever in this task */
}
```

Design guidance for ROS 2 connectivity on an MCU:

- Run the micro-ROS task at **lower priority than control loops**, and pass commands and status through bounded queues so network stalls cannot block control.
- Prefer small, fixed-size messages and static allocation, and bound middleware memory use in the build configuration.
- Treat the agent link (serial or UDP) as a failure-prone path. Implement a command timeout in the control task that drives the actuator to a safe state when commands stop arriving.
- Lightweight alternatives and complements exist, such as Zenoh-based clients and fieldbus gateways (CAN, EtherCAT, Modbus). Check the platform support of each.
- On a heterogeneous SoC, Zephyr or FreeRTOS on the real-time core can exchange data with Linux over shared memory and RPMsg (OpenAMP), keeping ROS 2 on the Linux side.

### Measuring Timing on an MCU

Reliable numbers come from the target hardware, not from a simulator.

**Cycle counter (Cortex-M3/M4/M7 with the DWT unit)**

```c
#include "core_cm4.h"   /* or the device CMSIS header */

static inline void cyccnt_init(void)
{
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
    DWT->CYCCNT = 0;
    DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;
}

static inline uint32_t cyccnt(void) { return DWT->CYCCNT; }
```

Measure the elapsed cycles between an interrupt's hardware trigger (for example, a timer capture value) and the first line of the handler, or between a task wake-up and its first statement, then convert using the core clock. The DWT unit is not present on all cores.

**Other techniques**

- Toggle a GPIO at the start and end of the code path and measure with a logic analyzer or oscilloscope. This captures true jitter including hardware effects.
- Use RTOS trace tooling: FreeRTOS trace hooks with Tracealyzer or SEGGER SystemView, and Zephyr's tracing subsystem with the same tools or CTF output.
- Use run-time statistics and stack high-water-mark APIs (FreeRTOS) or the thread analyzer (Zephyr) to check CPU use and stack headroom.
- Run for hours, at maximum load, with all peripherals (DMA, communications) active, and record the maximum along with percentiles.

**Common MCU jitter sources** [Inference: magnitude depends on the part]: flash wait states and cache misses, DMA and bus contention, long interrupt handlers, interrupt-masking critical sections, clock-source instability, and logging or printing in the control path.

### Choosing Between FreeRTOS and Zephyr

```mermaid
flowchart TD
    A["New MCU or real-time-core project"] --> B{"Chip vendor SDK already built around one RTOS?"}
    B -- "Yes" --> C["Start with the vendor's RTOS unless a requirement rules it out"]
    B -- "No" --> D{"Need native BLE / Thread / Wi-Fi / USB stacks and a uniform driver model?"}
    D -- "Yes" --> E["Zephyr"]
    D -- "No" --> F{"Very small flash/RAM or minimal-kernel need?"}
    F -- "Yes" --> G["FreeRTOS"]
    F -- "No" --> H{"Need long-term LTS branch and multi-board portability?"}
    H -- "Yes" --> E
    H -- "No" --> I["Either: decide on team experience and ecosystem"]
    E --> J{"Safety function involved?"}
    G --> J
    C --> J
    I --> J
    J -- "Yes" --> K["Use certified components or a safety controller; do not rely on community status"]
    J -- "No" --> L["Define task set, measure under load, add runtime monitors"]
```

Considerations beyond the flowchart:

- **Vendor alignment.** Some vendor SDKs are built on one RTOS (for example, Nordic's nRF Connect SDK is based on Zephyr, and ESP-IDF is based on a FreeRTOS variant). Fighting the vendor's default adds cost.
- **Multi-board portfolios.** Zephyr's devicetree and driver model make porting across many boards uniform, whereas FreeRTOS portability is mainly at the kernel level.
- **Existing code base.** A FreeRTOS code base with vendor HAL drivers can be cheaper to extend than to migrate.
- **Abstraction layers.** The CMSIS-RTOS2 API, POSIX layers, or a thin in-house wrapper reduce lock-in. Zephyr also provides a CMSIS-RTOS v2 compatibility layer.
- **Maintenance horizon.** Compare FreeRTOS's two-year LTS with optional extended maintenance against Zephyr's LTS branches and its non-LTS churn, and plan security-patch intake accordingly.
- **Certification.** For safety-rated functions, consider certified commercial kernels or a separate safety controller, and check the current certification status of any open-source option.

### Common Pitfalls

**FreeRTOS**

- Stack sizes are given in words, so a value that looks like a byte count is four times too small on a 32-bit core.
- Calling a non-`FromISR` API from an interrupt, or running an API-calling interrupt above the allowed priority threshold, causes rare faults.
- Using `vTaskDelay` for periodic work accumulates drift. Use `xTaskDelayUntil`.
- Using a binary semaphore instead of a mutex loses priority inheritance.
- Blocking inside a software-timer callback stalls all timers, since they share one daemon task.
- Heap fragmentation under repeated allocate and free.

**Zephyr**

- Assuming higher numbers mean higher priority.
- Cooperative threads that do not yield starve everything else.
- Kconfig dependencies that silently disable a feature, or a devicetree overlay that does not match the board, so check the generated configuration.
- Timer resolution is limited by the system tick, so set `CONFIG_SYS_CLOCK_TICKS_PER_SEC` appropriately for sub-millisecond periods.
- Logging in immediate mode inside time-critical code.
- API and board-naming changes between releases, which increase the cost of tracking non-LTS versions.

**Both**

- Choosing priorities without analysis, then discovering at integration time that deadlines fail under peak load.
- Servicing the hardware watchdog from a low-priority idle path that hides starvation of important tasks. Design the watchdog supervisor so every critical task must check in.
- Doing heavy work or blocking calls in interrupt handlers.
- Ignoring clock accuracy, since an internal oscillator can change loop timing and communication baud rates with temperature.
- Testing only on the bench at light load.

### Verification and Testing

- **Host-side simulation.** Zephyr's `native_sim` and FreeRTOS's POSIX or Windows simulator ports allow unit and logic tests on a development machine, though not timing validation.
- **Test frameworks.** ztest and Twister for Zephyr, and common unit-test frameworks for FreeRTOS.
- **Static analysis.** MISRA C or CERT C checkers, `clang-tidy`, `cppcheck`, and compiler warnings as errors.
- **Hardware-in-the-loop.** Inject sensor signals and fault conditions, and measure actuator outputs with instruments.
- **Runtime checks.** Stack watermarks, assertion handlers, deadline-miss counters, and watchdogs wired into the fault-handling path.
- **Regression gates.** Record worst-case measured latencies and stack usage in continuous integration for hardware test benches, and fail on regression.

**Key Points**

- FreeRTOS is a compact kernel with a broad vendor ecosystem and an AWS-maintained LTS model, and Zephyr is a full platform with a device model, native stacks, and Linux-style tooling.
- Priority conventions are opposite: FreeRTOS uses higher numbers for higher priority, and Zephyr uses lower numbers (with negative values for cooperative threads).
- Fixed-priority analysis (utilization bounds and response-time analysis) applies directly to both, but interrupt, tick, and blocking overheads must be included.
- Keep the fastest control loop in interrupt or high-priority context, and isolate communications, logging, and ROS 2 connectivity at lower priority behind bounded queues.
- Version, LTS, and certification status change over time, so verify them before committing a product to a specific release.

**Related Topics**

- Fixed-Priority Scheduling and Response-Time Analysis
- Priority Inheritance and Ceiling Protocols on MCUs
- Cortex-M Interrupt Architecture and NVIC Priority Grouping
- Devicetree and Kconfig Configuration in Zephyr
- FreeRTOS Memory Management Schemes and Static Allocation
- MPU and Userspace Isolation on Microcontrollers
- micro-ROS Architecture, XRCE-DDS, and the Agent
- OpenAMP and RPMsg for Linux and RTOS Inter-Core Communication
- Bootloaders and Secure Firmware Update (MCUboot, OTA)
- Fieldbus Stacks for Robotics: CAN, CANopen, EtherCAT
- Functional Safety Standards for Embedded Software (IEC 61508, ISO 26262)
- Tracing and Profiling Embedded RTOS Applications
## FreeRTOS, Zephyr, and VxWorks


FreeRTOS, Zephyr, and VxWorks are three widely deployed Real-Time Operating Systems (RTOS) in Cyber-Physical Systems (CPS) and Industry 4.0 devices. An RTOS is an operating system whose scheduler and services have bounded, analyzable latencies, so that tasks meet their deadlines deterministically. The three differ in governance, footprint, certification story, and target hardware: FreeRTOS is a minimal MIT-licensed kernel for microcontrollers, Zephyr is a feature-rich Linux Foundation RTOS built around devicetree and Kconfig, and VxWorks is Wind River's commercial RTOS aimed at safety- and mission-critical systems.

**Key Points**

- All three provide fixed-priority preemptive scheduling, inter-task communication primitives, and mutexes with priority inheritance. Each uses different APIs and a different priority numbering direction.
- FreeRTOS is the smallest and simplest option, and it is a kernel plus libraries, not a full platform.
- Zephyr is a full platform (drivers, networking, Bluetooth, USB, CAN, Modbus, logging, shell) with a strong build and configuration system.
- VxWorks is a commercial, certifiable RTOS with memory-protected processes, multicore support, and mixed-criticality partitioning.
- Selection depends on hardware class, certification needs, licensing, ecosystem, and lifecycle commitments, not only on kernel latency.

### Position of the Three RTOSes in CPS

A typical Industry 4.0 system combines several compute tiers:

| Tier | Typical hardware | Typical OS role |
| --- | --- | --- |
| Sensor / actuator node | Cortex-M0 to M4, small RISC-V | Bare-metal or a small RTOS (FreeRTOS, Zephyr) |
| Drive / motion / PLC controller | Cortex-M7, Cortex-R, dual-core MCU or MPU | RTOS with hard deadlines (FreeRTOS, Zephyr, VxWorks) |
| Robot / machine controller, avionics, medical | Multicore MPU (Cortex-A, x86, PowerPC) | Commercial RTOS or RTOS plus Linux (VxWorks, Zephyr on Cortex-R/A) |
| Edge gateway | Cortex-A, x86 | Linux (often with a real-time extension) or VxWorks |

The RTOS provides deterministic task scheduling, deferred interrupt handling, and bounded-latency synchronization. Fieldbus stacks, motion loops, and safety monitors rely on those properties.

### Architecture Overview

(svg_diagram) Typical software stacks of the three RTOSes:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="11">
<rect width="760" height="330" fill="#ffffff" />
<text x="380" y="18" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Typical Software Stacks (svg_diagram)</text>
<text x="130" y="42" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">FreeRTOS</text>
<text x="380" y="42" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Zephyr</text>
<text x="630" y="42" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">VxWorks</text>
<rect x="20" y="54" width="220" height="46" fill="#dbe7fb" stroke="#5b8def" stroke-width="2" />
<text x="130" y="81" text-anchor="middle" fill="#222222">Application tasks + ISRs</text>
<rect x="20" y="106" width="220" height="46" fill="#dbe7fb" stroke="#5b8def" stroke-width="2" />
<text x="130" y="133" text-anchor="middle" fill="#222222">coreMQTT, coreHTTP, PKCS11, TCP</text>
<rect x="20" y="158" width="220" height="46" fill="#dbe7fb" stroke="#5b8def" stroke-width="2" />
<text x="130" y="185" text-anchor="middle" fill="#222222">Kernel: tasks, queues, timers</text>
<rect x="20" y="210" width="220" height="46" fill="#dbe7fb" stroke="#5b8def" stroke-width="2" />
<text x="130" y="237" text-anchor="middle" fill="#222222">Port layer + heap_1..heap_5</text>
<rect x="20" y="262" width="220" height="46" fill="#dbe7fb" stroke="#5b8def" stroke-width="2" />
<text x="130" y="289" text-anchor="middle" fill="#222222">MCU / MPU hardware</text>
<rect x="270" y="54" width="220" height="46" fill="#dff0d8" stroke="#5cb85c" stroke-width="2" />
<text x="380" y="81" text-anchor="middle" fill="#222222">Application threads</text>
<rect x="270" y="106" width="220" height="46" fill="#dff0d8" stroke="#5cb85c" stroke-width="2" />
<text x="380" y="133" text-anchor="middle" fill="#222222">Subsystems: net, BLE, USB, CAN</text>
<rect x="270" y="158" width="220" height="46" fill="#dff0d8" stroke="#5cb85c" stroke-width="2" />
<text x="380" y="185" text-anchor="middle" fill="#222222">Kernel + syscalls (k_* objects)</text>
<rect x="270" y="210" width="220" height="46" fill="#dff0d8" stroke="#5cb85c" stroke-width="2" />
<text x="380" y="237" text-anchor="middle" fill="#222222">Drivers + devicetree + HALs</text>
<rect x="270" y="262" width="220" height="46" fill="#dff0d8" stroke="#5cb85c" stroke-width="2" />
<text x="380" y="289" text-anchor="middle" fill="#222222">SoC / board hardware</text>
<rect x="520" y="54" width="220" height="46" fill="#fcefd6" stroke="#f0ad4e" stroke-width="2" />
<text x="630" y="81" text-anchor="middle" fill="#222222">Kernel tasks + RTPs (user mode)</text>
<rect x="520" y="106" width="220" height="46" fill="#fcefd6" stroke="#f0ad4e" stroke-width="2" />
<text x="630" y="133" text-anchor="middle" fill="#222222">Middleware: IPNET, file systems</text>
<rect x="520" y="158" width="220" height="46" fill="#fcefd6" stroke="#f0ad4e" stroke-width="2" />
<text x="630" y="185" text-anchor="middle" fill="#222222">Kernel + POSIX + SMP/AMP</text>
<rect x="520" y="210" width="220" height="46" fill="#fcefd6" stroke="#f0ad4e" stroke-width="2" />
<text x="630" y="237" text-anchor="middle" fill="#222222">VSB layers + BSP + drivers</text>
<rect x="520" y="262" width="220" height="46" fill="#fcefd6" stroke="#f0ad4e" stroke-width="2" />
<text x="630" y="289" text-anchor="middle" fill="#222222">Hardware / optional hypervisor</text>
</svg>

### FreeRTOS

**Overview.** FreeRTOS is a small, portable, MIT-licensed real-time kernel for microcontrollers, originally created by Richard Barry and now stewarded by Amazon Web Services. The kernel itself is a handful of C files (`tasks.c`, `queue.c`, `list.c`, `timers.c`, `event_groups.c`, `stream_buffer.c`) plus a hardware-specific *port layer*. Higher-level functionality (MQTT, HTTP, TLS/PKCS#11, TCP/IP, OTA) comes from separate libraries.

**Current release line.** FreeRTOS 202604 LTS, released in May 2026, ships kernel v11.3.0 with new hardware ports, security hardening, and expanded Memory Protection Unit (MPU) support, and offers two years of security updates and critical bug fixes. AWS also sells an Extended Maintenance Plan that extends fixes on a chosen LTS version for up to an additional ten years. Release names and support dates change over time, so check the FreeRTOS LTS page for the current state. [amazon](https://aws.amazon.com/about-aws/whats-new/2026/04/freertos-lts/)[github](https://github.com/FreeRTOS/FreeRTOS-LTS)

**Scheduler.**

- Fixed-priority preemptive scheduling, with optional time slicing among equal-priority tasks (`configUSE_TIME_SLICING`).
- An optional cooperative mode (`configUSE_PREEMPTION = 0`).
- *Higher number means higher priority*, with `tskIDLE_PRIORITY` (0) reserved for the idle task.
- An optional tickless idle mode for low power (`configUSE_TICKLESS_IDLE`).
- Symmetric multiprocessing (SMP) support exists in the mainline kernel in recent versions. Port support varies, so verify for your target.

**Primitives.**

| Category | APIs |
| --- | --- |
| Tasks | `xTaskCreate`, `xTaskCreateStatic`, `vTaskDelay`, `vTaskDelayUntil` |
| Queues | `xQueueCreate`, `xQueueSend`, `xQueueReceive` |
| Semaphores / mutexes | `xSemaphoreCreateBinary`, `xSemaphoreCreateCounting`, `xSemaphoreCreateMutex`, `xSemaphoreCreateRecursiveMutex` |
| Lightweight signaling | Direct-to-task notifications (`xTaskNotify`, `ulTaskNotifyTake`) |
| Others | Event groups, stream buffers, message buffers, software timers (run in a daemon task) |
| ISR variants | Functions with the `FromISR` suffix, used from interrupt handlers |

**Priority inheritance.** The Priority Inheritance Protocol (PIP) temporarily raises the priority of a lock holder to that of the highest-priority task blocked on the lock, which bounds priority inversion. FreeRTOS applies it to *mutexes* only. Binary semaphores have no owner and no inheritance. Behavior when a task holds several mutexes at once is version-dependent [Unverified], so check the kernel source for your version.

**Memory management.** Five reference allocators (`heap_1` to `heap_5`), where `heap_4` (coalescing) and `heap_5` (multiple memory regions) are the common choices. Static allocation (`configSUPPORT_STATIC_ALLOCATION`) removes the heap entirely for safety-oriented designs.

**Protection and safety.** MPU-enabled ports allow restricted tasks (`xTaskCreateRestricted`) on supported Cortex-M devices. The open-source kernel itself is not a safety-certified product. SAFERTOS, a separate commercial derivative from WITTENSTEIN, is the certified option in that family.

**Example: periodic control loop.** The program runs a 1 ms control task fed by an ADC interrupt, with a low-priority supervisor updating a shared setpoint under a mutex.

```c
/* FreeRTOSConfig.h (excerpt) */
#define configUSE_PREEMPTION                         1
#define configUSE_TIME_SLICING                       1
#define configTICK_RATE_HZ                           1000
#define configMAX_PRIORITIES                         8
#define configMINIMAL_STACK_SIZE                     128
#define configTOTAL_HEAP_SIZE                        (32 * 1024)
#define configUSE_MUTEXES                            1
#define configUSE_TASK_NOTIFICATIONS                 1
#define configSUPPORT_STATIC_ALLOCATION              1
#define configSUPPORT_DYNAMIC_ALLOCATION             1
#define configCHECK_FOR_STACK_OVERFLOW               2
#define configUSE_MALLOC_FAILED_HOOK                 1
#define configASSERT(x) do { if ((x) == 0) { taskDISABLE_INTERRUPTS(); for (;;); } } while (0)

/* Cortex-M interrupt priority setup (4 priority bits assumed) */
#define configPRIO_BITS                              4
#define configLIBRARY_LOWEST_INTERRUPT_PRIORITY      15
#define configLIBRARY_MAX_SYSCALL_INTERRUPT_PRIORITY 5
#define configKERNEL_INTERRUPT_PRIORITY \
    (configLIBRARY_LOWEST_INTERRUPT_PRIORITY << (8 - configPRIO_BITS))
#define configMAX_SYSCALL_INTERRUPT_PRIORITY \
    (configLIBRARY_MAX_SYSCALL_INTERRUPT_PRIORITY << (8 - configPRIO_BITS))
```

```c
/* main.c */
#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"
#include "semphr.h"

extern int32_t adc_read_result(void);
extern void    dac_write(int32_t value);
extern int32_t pid_step(int32_t setpoint, int32_t sample);
extern int32_t compute_setpoint(void);
extern void    board_init(void);

#define CTRL_PERIOD_MS 1

static QueueHandle_t     xSampleQ;
static SemaphoreHandle_t xStateMutex;
static int32_t           lSetpoint;     /* protected by xStateMutex */

/* The ISR priority must be numerically >= configLIBRARY_MAX_SYSCALL_INTERRUPT_PRIORITY
   (i.e., equal or lower urgency) to be allowed to call FromISR APIs. */
void ADC_IRQHandler(void)
{
    BaseType_t xWoken = pdFALSE;
    int32_t lRaw = adc_read_result();
    xQueueOverwriteFromISR(xSampleQ, &lRaw, &xWoken);   /* keep only the newest sample */
    portYIELD_FROM_ISR(xWoken);
}

static void vControlTask(void *pv)
{
    TickType_t xLastWake = xTaskGetTickCount();
    int32_t lSample = 0, lSetLocal = 0;

    for (;;) {
        vTaskDelayUntil(&xLastWake, pdMS_TO_TICKS(CTRL_PERIOD_MS)); /* drift-free period */
        (void)xQueuePeek(xSampleQ, &lSample, 0);                    /* non-blocking read */

        if (xSemaphoreTake(xStateMutex, pdMS_TO_TICKS(1)) == pdTRUE) {
            lSetLocal = lSetpoint;                                  /* short critical section */
            xSemaphoreGive(xStateMutex);
        }
        dac_write(pid_step(lSetLocal, lSample));
    }
}

static void vSupervisorTask(void *pv)
{
    for (;;) {
        int32_t lNew = compute_setpoint();
        xSemaphoreTake(xStateMutex, portMAX_DELAY);
        lSetpoint = lNew;
        xSemaphoreGive(xStateMutex);
        vTaskDelay(pdMS_TO_TICKS(100));
    }
}

int main(void)
{
    board_init();
    xSampleQ    = xQueueCreate(1, sizeof(int32_t));   /* length 1 is required for xQueueOverwrite */
    xStateMutex = xSemaphoreCreateMutex();            /* mutex: priority inheritance */
    configASSERT(xSampleQ != NULL && xStateMutex != NULL);

    xTaskCreate(vControlTask,    "ctrl", 256, NULL, configMAX_PRIORITIES - 1, NULL);
    xTaskCreate(vSupervisorTask, "sup",  512, NULL, tskIDLE_PRIORITY + 1,     NULL);
    vTaskStartScheduler();                            /* does not return if heap suffices */
    for (;;) { }
}
```

**Build integration (CMake).**

```cmake
set(FREERTOS_HEAP "4" CACHE STRING "" FORCE)
set(FREERTOS_PORT "GCC_ARM_CM4F" CACHE STRING "" FORCE)

add_library(freertos_config INTERFACE)
target_include_directories(freertos_config SYSTEM INTERFACE ${CMAKE_CURRENT_LIST_DIR}/include)

add_subdirectory(FreeRTOS-Kernel)
target_link_libraries(app PRIVATE freertos_kernel)
```

**Common FreeRTOS pitfalls**

- Stack sizes are in *words* (`StackType_t`), not bytes.
- On Cortex-M, an interrupt with a priority number below `configMAX_SYSCALL_INTERRUPT_PRIORITY` (more urgent) must not call FreeRTOS APIs.
- `vTaskDelay` measures from the call, so loops that must be periodic should use `vTaskDelayUntil`.
- Dynamic allocation can fragment the heap, so allocate at startup or use static allocation.
- Enable stack-overflow and malloc-failed hooks during development.

### Zephyr

**Overview.** Zephyr is an open-source (Apache 2.0) RTOS hosted by the Linux Foundation, with a broad membership of silicon vendors and software companies. It is designed as a complete embedded platform rather than a bare kernel, and it targets hardware ranging from small microcontrollers to application-class processors across Arm, RISC-V, x86, and other architectures.

**Release process.** Zephyr 4.4, announced on April 14, 2026, was the first release under the project's new twice-yearly cadence. The project's latest-release metadata lists 4.4.0 as of April 2026. The project also designates long-term-support lines (the latest is called LTS3, based on the 3.7 release). Check the Zephyr release plan for the current version, as a newer release may have appeared since this was written. [zephyrproject](https://www.zephyrproject.org/announcements/)[Wikipedia](https://en.wikipedia.org/wiki/Zephyr_(operating_system))

**Build and configuration system.**

- **West** is the meta-tool for workspace management, building, flashing, and debugging.
- **CMake** (with Ninja) drives the build, and **Kconfig** selects features through `prj.conf` and `CONFIG_*` symbols.
- **Devicetree** describes hardware (pins, buses, peripherals) separately from code, and board support follows the board-qualifier syntax such as `nrf52840dk/nrf52840`.
- **Modules** pull vendor HALs and third-party libraries into the workspace via the west manifest.
- **Twister** is the test runner, and `west build -t rom_report` / `ram_report` give footprint breakdowns.

**Scheduler and threads.**

- *Lower number means higher priority.* Negative priorities (`K_PRIO_COOP(n)`) are cooperative (never preempted by other threads), and non-negative priorities (`K_PRIO_PREEMPT(n)`) are preemptible.
- Scheduler algorithms are selectable (simple, scalable, multi-queue), with optional time slicing, optional Earliest Deadline First ordering among equal priorities (`CONFIG_SCHED_DEADLINE`), and SMP (`CONFIG_SMP`).
- **User mode** (`CONFIG_USERSPACE`): threads can run unprivileged with memory domains and kernel-object permissions, using the MPU or MMU. System calls cross the privilege boundary.

**Kernel objects.**

| Category | APIs |
| --- | --- |
| Threads | `K_THREAD_DEFINE`, `k_thread_create`, `k_msleep`, `k_sleep` |
| Synchronization | `k_sem`, `k_mutex` (priority inheritance), `k_condvar`, `k_event`, `k_poll` |
| Data passing | `k_msgq`, `k_fifo`, `k_lifo`, `k_pipe`, `k_mbox`, `zbus` |
| Time | `k_timer`, `k_work` and `k_work_delayable` (work queues) |
| Memory | `k_heap`, `k_mem_slab`, `k_malloc` |

**Platform services.**

- **Connectivity:** IPv4/IPv6 and BSD-style sockets, TLS, MQTT, CoAP, LwM2M, Bluetooth LE (including Mesh), OpenThread, USB device and host, CAN bus with ISO-TP, Modbus, and CANopen support.
- **System services:** logging, shell, tracing, power management, file systems, the MCUboot bootloader integration for secure updates, and Linkable Loadable Extensions (LLEXT).
- **Time synchronization:** gPTP (IEEE 802.1AS) support.
- Industrial protocol stacks beyond the above (for example EtherCAT or OPC UA) are typically supplied by third parties or modules, and their maturity varies [Unverified].

**Safety.** The Zephyr project has an ongoing safety and certification effort. The status for specific standards (such as IEC 61508) changes over time [Unverified], so confirm with the project and your vendor before relying on it.

**Example: same control application on Zephyr.**

`prj.conf`:



```
CONFIG_LOG=y
CONFIG_ASSERT=y
CONFIG_THREAD_NAME=y
CONFIG_THREAD_ANALYZER=y
CONFIG_THREAD_ANALYZER_AUTO=y
CONFIG_SYS_CLOCK_TICKS_PER_SEC=1000
```

`src/main.c`:

```c
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>

LOG_MODULE_REGISTER(ctrl, LOG_LEVEL_INF);

#define STACK_SIZE 1024
#define PRIO_CTRL  1      /* lower number = higher priority */
#define PRIO_SENS  5
#define PRIO_SUP   10

extern int32_t adc_read(void);
extern void    dac_write(int32_t value);
extern int32_t pid_step(int32_t setpoint, int32_t sample);
extern int32_t compute_setpoint(void);

K_MSGQ_DEFINE(sample_q, sizeof(int32_t), 8, 4);
K_MUTEX_DEFINE(state_lock);            /* k_mutex: priority inheritance */
K_SEM_DEFINE(cycle_sem, 0, 1);

static int32_t setpoint;               /* protected by state_lock */

static void cycle_cb(struct k_timer *timer) { k_sem_give(&cycle_sem); } /* ISR context */
K_TIMER_DEFINE(cycle_timer, cycle_cb, NULL);

static void control_fn(void *p1, void *p2, void *p3)
{
    int32_t sample = 0, set_local = 0;

    k_timer_start(&cycle_timer, K_MSEC(1), K_MSEC(1));
    for (;;) {
        k_sem_take(&cycle_sem, K_FOREVER);
        (void)k_msgq_get(&sample_q, &sample, K_NO_WAIT);   /* keep last sample if empty */

        if (k_mutex_lock(&state_lock, K_MSEC(1)) == 0) {
            set_local = setpoint;
            k_mutex_unlock(&state_lock);
        }
        dac_write(pid_step(set_local, sample));
    }
}

static void sensor_fn(void *p1, void *p2, void *p3)
{
    for (;;) {
        int32_t s = adc_read();
        (void)k_msgq_put(&sample_q, &s, K_NO_WAIT);        /* drops when full */
        k_msleep(1);
    }
}

static void supervisor_fn(void *p1, void *p2, void *p3)
{
    for (;;) {
        int32_t v = compute_setpoint();
        k_mutex_lock(&state_lock, K_FOREVER);
        setpoint = v;
        k_mutex_unlock(&state_lock);
        k_msleep(100);
    }
}

K_THREAD_DEFINE(ctrl_tid, STACK_SIZE, control_fn,    NULL, NULL, NULL, PRIO_CTRL, 0, 0);
K_THREAD_DEFINE(sens_tid, STACK_SIZE, sensor_fn,     NULL, NULL, NULL, PRIO_SENS, 0, 0);
K_THREAD_DEFINE(sup_tid,  STACK_SIZE, supervisor_fn, NULL, NULL, NULL, PRIO_SUP,  0, 0);
```

`CMakeLists.txt`:

```cmake
cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(ctrl_demo)
target_sources(app PRIVATE src/main.c)
```

**Workspace setup and build (follow the current Getting Started guide for details).**



```
python3 -m venv ~/zephyrproject/.venv
source ~/zephyrproject/.venv/bin/activate
pip install west
west init ~/zephyrproject
cd ~/zephyrproject && west update
west zephyr-export
pip install -r zephyr/scripts/requirements.txt
# install the Zephyr SDK as described in the documentation, then:
west build -p always -b nrf52840dk/nrf52840 ctrl_demo
west flash
```

**Output** (expected behavior). With `CONFIG_THREAD_ANALYZER_AUTO=y`, the log periodically prints per-thread stack usage and CPU load. The 1 ms control thread should dominate CPU use among the three, and the supervisor should show near-zero load.

**Common Zephyr pitfalls**

- Priority direction is the opposite of FreeRTOS, and negative values are cooperative.
- `K_MSEC(1)` is rounded to the configured tick rate, so set `CONFIG_SYS_CLOCK_TICKS_PER_SEC` appropriately for sub-10 ms periods.
- Kernel API usage from user-mode threads requires granting object permissions and registering memory domains.
- Devicetree and Kconfig errors surface at build time, so read the build log from the first error.
- Migration between releases may need code and configuration changes, so read the migration guides when upgrading.

### VxWorks

**Overview.** VxWorks is a commercial, proprietary RTOS from Wind River, first released in 1987. Wind River is a wholly owned subsidiary of Aptiv, and VxWorks 7, introduced in 2014, was re-engineered for modularity so that the kernel is separate from middleware, applications, and other packages. VxWorks 7 releases carry a year-month label (for example 24.03, 25.03), and Wind River publishes new releases through its customer portals, so check Wind River for the current release. [Wikipedia](https://en.wikipedia.org/wiki/VxWorks)

Typical domains include aerospace and defense, industrial automation and robotics, medical devices, rail, and automotive. The Mars Pathfinder lander mentioned in public post-mortems ran VxWorks.

**Kernel and execution model.**

- **Kernel tasks** run in kernel mode and share the kernel address space. They are fast, with no isolation.
- **Real-Time Processes (RTPs)** are user-mode processes with their own protected address spaces (MMU-based), created with `rtpSpawn`. A fault in an RTP does not corrupt the kernel.
- **Scheduling:** priority-based preemptive, with *priority 0 highest and 255 lowest*, and optional round-robin time slicing among equal priorities. SMP (with CPU affinity) and asymmetric multiprocessing (AMP) configurations are supported.
- **POSIX:** extensive POSIX threads and real-time API support, plus the native Wind libraries.

**Build and configuration.**

- **VxWorks Source Build (VSB)** configures and builds the kernel layers from source, and a **VxWorks Image Project (VIP)** assembles the bootable image and application.
- Development uses Wind River Workbench (Eclipse-based) or the command line (`vxprj`), and a simulator target for host-based testing.
- Toolchain choices include the Wind River Diab compiler and LLVM- and GCC-based toolchains. Language support includes C/C++ and, in recent releases, Rust and Python [Unverified for any specific version], so confirm for your release.

**Services.**

| Category | APIs / features |
| --- | --- |
| Tasks | `taskSpawn`, `taskDelay`, `taskPrioritySet`, `taskDelete` |
| Semaphores | `semBCreate` (binary), `semCCreate` (counting), `semMCreate` (mutex) |
| Priority inheritance | `semMCreate(SEM_Q_PRIORITY | SEM_INVERSION_SAFE)`. The flag must be set explicitly, and it requires a priority-ordered wait queue |
| Communication | Message queues (`msgQLib`), pipes, events, signals |
| Timing | Watchdog timers (`wdLib`), POSIX timers |
| Networking | Dual-stack IP networking, with IEEE 1588 PTP and TSN features available in supported configurations |
| Safety | Certification-oriented product variants and evidence packages (such as VxWorks 653 for ARINC 653 partitioned avionics) |
| Virtualization | Helix Virtualization Platform for mixed-criticality consolidation |

Certification evidence (DO-178C, IEC 61508, ISO 26262, and others) is offered for specific products and versions and configurations, not for every VxWorks build, so confirm the scope with Wind River.

**Example: same control application on VxWorks.**

```c
#include <vxWorks.h>
#include <taskLib.h>
#include <semLib.h>
#include <msgQLib.h>
#include <wdLib.h>
#include <sysLib.h>
#include <stdio.h>

#define CTRL_PRIO   50     /* 0 = highest, 255 = lowest */
#define SENSOR_PRIO 100
#define SUP_PRIO    200

extern int  adc_read(void);
extern void dac_write(int value);
extern int  pid_step(int setpoint, int sample);
extern int  compute_setpoint(void);

static SEM_ID   stateMutex;
static SEM_ID   cycleSem;
static MSG_Q_ID sampleQ;
static WDOG_ID  cycleWd;
static int      cycleTicks;
static int      setpoint;       /* protected by stateMutex */

/* Watchdog routines run at interrupt level and are one-shot, so re-arm each time. */
static void cycleIsr(_Vx_usr_arg_t arg)
{
    wdStart(cycleWd, cycleTicks, (FUNCPTR)cycleIsr, 0);
    semGive(cycleSem);
}

static void controlTask(void)
{
    int sample = 0, setLocal = 0;

    for (;;) {
        semTake(cycleSem, WAIT_FOREVER);
        /* On ERROR (queue empty) the previous sample value is kept. */
        (void)msgQReceive(sampleQ, (char *)&sample, sizeof(sample), NO_WAIT);

        if (semTake(stateMutex, 1) == OK) {          /* wait at most 1 tick */
            setLocal = setpoint;
            semGive(stateMutex);
        }
        dac_write(pid_step(setLocal, sample));
    }
}

static void sensorTask(void)
{
    for (;;) {
        int s = adc_read();
        (void)msgQSend(sampleQ, (char *)&s, sizeof(s), NO_WAIT, MSG_PRI_NORMAL);
        taskDelay(1);
    }
}

static void supervisorTask(void)
{
    for (;;) {
        int v = compute_setpoint();
        semTake(stateMutex, WAIT_FOREVER);
        setpoint = v;
        semGive(stateMutex);
        taskDelay(sysClkRateGet() / 10);             /* roughly 100 ms */
    }
}

STATUS appStart(void)
{
    stateMutex = semMCreate(SEM_Q_PRIORITY | SEM_INVERSION_SAFE | SEM_DELETE_SAFE);
    cycleSem   = semBCreate(SEM_Q_PRIORITY, SEM_EMPTY);
    sampleQ    = msgQCreate(8, sizeof(int), MSG_Q_PRIORITY);
    cycleWd    = wdCreate();
    if (stateMutex == NULL || cycleSem == NULL || sampleQ == NULL || cycleWd == NULL)
        return ERROR;

    cycleTicks = sysClkRateGet() / 1000;             /* 1 ms; needs a system clock of 1 kHz or more */
    if (cycleTicks < 1) cycleTicks = 1;              /* otherwise the period silently becomes one tick */

    taskSpawn("tCtrl",   CTRL_PRIO,   VX_FP_TASK, 8192, (FUNCPTR)controlTask,
              0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
    taskSpawn("tSensor", SENSOR_PRIO, VX_FP_TASK, 8192, (FUNCPTR)sensorTask,
              0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
    taskSpawn("tSup",    SUP_PRIO,    VX_FP_TASK, 8192, (FUNCPTR)supervisorTask,
              0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

    return wdStart(cycleWd, cycleTicks, (FUNCPTR)cycleIsr, 0);
}
```

Useful target-shell commands during bring-up (names and output formats vary by release):



```
-> appStart
-> i            # list tasks with priorities and states
-> semShow      # inspect semaphore state and pending tasks
-> checkStack   # report stack usage per task
```

**Common VxWorks pitfalls**

- Forgetting `SEM_INVERSION_SAFE` on a mutex leaves it without priority inheritance.
- Priority numbers run opposite to FreeRTOS: a *smaller* number is *more* urgent.
- The default system clock rate may be low (tens to hundreds of Hz), so set it with `sysClkRateSet` or in the configuration if you need millisecond timing.
- Kernel-mode tasks are not memory-isolated, so prefer RTPs for application code that does not need direct kernel access.
- Watchdog callbacks run in interrupt context and may only call interrupt-safe routines.

### Side-by-Side Comparison

| Attribute | FreeRTOS | Zephyr | VxWorks |
| --- | --- | --- | --- |
| License | MIT | Apache 2.0 | Commercial, proprietary |
| Governance | Open source, stewarded by AWS | Linux Foundation project, vendor and community members | Wind River (Aptiv subsidiary) |
| Scope | Kernel plus optional libraries | Full embedded platform | Full commercial platform |
| Priority order | Higher number = higher priority | Lower number = higher priority; negative = cooperative | 0 = highest, 255 = lowest |
| Scheduling | Preemptive fixed priority, optional time slicing, optional cooperative mode | Preemptive and cooperative threads, optional time slicing, optional deadline ordering | Preemptive priority, optional round robin |
| Multicore | SMP support in recent kernels (port-dependent) | SMP supported | SMP and AMP |
| Memory protection | Optional MPU ports | User mode with MPU/MMU and memory domains | RTPs on MMU, plus partitioning in VxWorks 653 |
| Mutex priority inheritance | Mutexes only | `k_mutex` | `SEM_INVERSION_SAFE` mutex semaphores |
| POSIX | Optional wrapper libraries (subset) | POSIX API subset | Extensive POSIX support |
| Typical hardware | MCUs | MCUs to small application processors | Embedded MPUs and multicore SoCs |
| Configuration | `FreeRTOSConfig.h` | Kconfig and devicetree | VSB / VIP layers, Workbench |
| Safety certification | Kernel not certified; SAFERTOS is separate | Effort ongoing [Unverified current status] | Certification evidence for specific products |
| Long-term maintenance | LTS releases plus paid extension plan | LTS lines | Commercial support contracts |

**Concept mapping (rough equivalents; semantics differ in details)**

| Concept | FreeRTOS | Zephyr | VxWorks |
| --- | --- | --- | --- |
| Create a task | `xTaskCreate` / `xTaskCreateStatic` | `K_THREAD_DEFINE` / `k_thread_create` | `taskSpawn` |
| Periodic delay | `vTaskDelayUntil` | `k_timer` + `k_sem`, or `k_sleep` | `wdStart` + `semGive`, or `taskDelay` |
| Message queue | `xQueueSend` / `xQueueReceive` | `k_msgq_put` / `k_msgq_get` | `msgQSend` / `msgQReceive` |
| Mutex | `xSemaphoreCreateMutex` | `k_mutex` | `semMCreate` |
| Binary / counting semaphore | `xSemaphoreCreateBinary` / `Counting` | `k_sem` | `semBCreate` / `semCCreate` |
| Event flags | Event groups | `k_event` | `eventLib` |
| ISR to task signaling | `xSemaphoreGiveFromISR`, `vTaskNotifyGiveFromISR` | `k_sem_give` (ISR-safe) | `semGive` from an ISR |
| Software timer | `xTimerCreate` | `k_timer` | `wdLib`, POSIX timers |

### Real-Time Analysis with RTOS Overhead

The system tick sets timing granularity:

$$T_{tick} = \frac{1}{f_{tick}}$$

A 1 kHz tick gives 1 ms resolution for delays and timeouts. Response-time analysis for fixed-priority tasks should include the kernel's own costs. With $C_{cs}$ as the context-switch cost, $C_{tick}$ as the tick-handler cost, and $B_i$ as the blocking time from lower-priority tasks:

$$R_i = C_i + 2\,C_{cs} + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil \left(C_j + 2\,C_{cs}\right) + \left\lceil \frac{R_i}{T_{tick}} \right\rceil C_{tick}$$

Here $hp(i)$ is the set of higher-priority tasks, $C_i$ is the WCET of task $i$, and $T_j$ is the period of task $j$. This is a common formulation, and exact overhead accounting depends on the kernel and port.

A first-order RAM budget is:

$$M_{RAM} = M_{kernel} + \sum_{i} S_i + \sum_{q} \left(n_q \cdot s_q + M_{ctl}\right) + M_{heap}$$

where $S_i$ is the stack of task $i$, $n_q$ and $s_q$ are the depth and item size of queue $q$, and $M_{ctl}$ is per-object control-block overhead.

**Measuring real-time behavior.** On Cortex-M3/M4/M7, the DWT cycle counter gives cycle-accurate timestamps (not available on Cortex-M0/M0+):

```c
CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
DWT->CYCCNT = 0;
DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;
uint32_t t0 = DWT->CYCCNT;
/* ... code under test ... */
uint32_t cycles = DWT->CYCCNT - t0;
```

Other approaches include toggling a GPIO and measuring with a logic analyzer, and using trace tools such as Percepio Tracealyzer, SEGGER SystemView, Zephyr's tracing subsystem, and Wind River's system analysis tools. Measured numbers depend on hardware, clock, compiler, and configuration, so always benchmark on the target.

### Selection Guidance for CPS and Industry 4.0

```mermaid
flowchart TD
    A["Start: define target and requirements"] --> B{"Certification required (DO-178C, IEC 61508, ISO 26262)?"}
    B -- Yes --> C{"Mixed criticality or memory-protected processes needed?"}
    C -- Yes --> D["VxWorks (certification variants) or a certified RTOS from another vendor"]
    C -- No --> E["SAFERTOS, VxWorks Cert, or a vendor-certified RTOS"]
    B -- No --> F{"Hardware class?"}
    F -- "Small MCU, minimal footprint" --> G["FreeRTOS"]
    F -- "MCU or small MPU with rich connectivity" --> H["Zephyr"]
    F -- "Multicore MPU, hard real-time plus isolation" --> I["VxWorks or Zephyr (SMP / user mode)"]
    G --> J{"Need broad driver and protocol stack out of the box?"}
    J -- Yes --> H
    J -- No --> K["FreeRTOS plus vendor HAL and libraries"]
```

| Criterion | Questions to ask |
| --- | --- |
| Hardware | Is the SoC supported by the RTOS and its vendor HAL? Single core, SMP, or AMP? MPU or MMU available? |
| Certification | Which standard and integrity level? Does the vendor provide evidence for the exact version and configuration? |
| Licensing and cost | Open source with in-house support, or a commercial contract with vendor support? |
| Lifecycle | How long must the product be maintained? Is there LTS support, and what is the upgrade effort between releases? |
| Connectivity | Are MQTT, Modbus, CAN/CANopen, TSN, or OPC UA required natively, or via third-party stacks? |
| Security (e.g., IEC 62443) | Secure boot, signed updates, TLS, and key storage support? |
| Team skills | Is the team more comfortable with a simple kernel plus own architecture, or with a configuration-driven platform? |
| Tooling | Debugging, tracing, test infrastructure, and CI integration? |

**Industry 4.0 integration patterns**

- **Sensor and actuator nodes** typically run FreeRTOS or Zephyr, publishing data via MQTT or exposing Modbus or CAN interfaces.
- **Controllers** with hard deadlines and isolation needs may use VxWorks or Zephyr on Cortex-R or Cortex-A cores, often alongside a general-purpose OS on other cores or under a hypervisor.
- **Secure over-the-air updates** use mechanisms such as MCUboot (Zephyr) or the AWS-provided OTA libraries (FreeRTOS), or vendor update frameworks (VxWorks).
- **Observability** exports task statistics, stack watermarks, and deadline-miss counters to a monitoring backend, which supports condition monitoring in a digital-twin setup.

### Best Practices

1. Pick one priority convention in your team's documentation and translate carefully when porting between kernels.
2. Keep ISRs short and defer work to threads using semaphores, notifications, or queues.
3. Use mutexes with priority inheritance for mutual exclusion (not binary semaphores), and keep critical sections short.
4. Allocate memory at startup, or use static allocation, to avoid fragmentation and nondeterministic allocation time.
5. Measure worst-case stack usage with the tools of your RTOS and leave margin.
6. Enable assertions, stack-overflow detection, and watchdogs during development and keep them in production where possible.
7. Isolate application code (MPU, user mode, RTPs) from critical services when the hardware allows it.
8. Pin down versions and configurations in CI, and re-run timing tests after every kernel or toolchain upgrade.

**Conclusion**

FreeRTOS, Zephyr, and VxWorks cover the main ground of real-time operating systems in CPS. FreeRTOS gives a minimal, widely ported kernel with a large ecosystem. Zephyr adds a full open-source platform with strong hardware abstraction and connectivity. VxWorks provides a commercial, certifiable platform with process isolation and mixed-criticality features. The right choice follows from hardware, certification, lifecycle, and connectivity requirements, and the real-time behavior of the final system must be verified on the target through measurement and analysis.

**Related Topics**

- Real-time scheduling algorithms: Rate-Monotonic, Deadline-Monotonic, and Earliest Deadline First
- Interrupt handling, latency, and deferred processing in an RTOS
- Inter-task communication and synchronization patterns
- Memory management and memory protection in embedded systems
- Linux with PREEMPT_RT and hybrid Linux-plus-RTOS architectures
- Hypervisors and mixed-criticality partitioning (ARINC 653, Helix)
- Other RTOSes: Azure RTOS/ThreadX, QNX, RTEMS, NuttX, INTEGRITY
- Functional safety standards and RTOS certification (IEC 61508, ISO 26262, DO-178C)
- Secure boot and over-the-air updates for embedded devices
- RTOS tracing, profiling, and latency benchmarking
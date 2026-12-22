## Real Time Operating Systems (FreeRTOS, Zephyr, QNX, VxWorks, RTEMS)


A Real-Time Operating System (RTOS) is an operating system whose primary design goal is **temporal determinism**: the system must produce correct results within bounded, predictable time. In robotics and automation, that covers servo loops, safety interlocks, sensor fusion pipelines, fieldbus stacks, and motion planners that command actuators. This reference covers RTOS theory and then five widely deployed systems: FreeRTOS, Zephyr, QNX Neutrino, VxWorks, and RTEMS.

> Version-dependent statements (release numbers, certification status, licensing terms, Kconfig symbols, API signatures) reflect the state of these projects at the time of writing. Behavior may vary by version, board support package (BSP), and configuration. Verify against the vendor or project documentation for the release you deploy.

---

### 1. Real-Time Fundamentals

#### 1.1 Classes of Real-Time Requirements

| Class | Consequence of a missed deadline | Robotics/automation example |
| --- | --- | --- |
| Hard | Catastrophic or unacceptable failure | Motor current loop, emergency stop, brake release |
| Firm | Late result is worthless, but the system survives | Camera frame for visual servoing |
| Soft | Quality degrades gradually | Telemetry upload, UI refresh, logging |

**Real-time does not mean fast.** It means predictable. A system that always responds in 900 µs is real-time for a 1 ms deadline. A system that averages 50 µs but occasionally takes 5 ms is not.

#### 1.2 Timing Metrics

| Metric | Definition |
| --- | --- |
| Interrupt latency | Time from the hardware interrupt request to the first instruction of the ISR |
| Dispatch (scheduling) latency | Time from a task becoming ready to it actually executing |
| Context-switch time | Time to save one task's context and restore another's |
| Jitter | Variation in the period or latency of a repeating event |
| WCET | Worst-Case Execution Time of a code path |
| Response time | Time from release of a job to its completion |

End-to-end latency from an external event to a task's reaction decomposes as:

$$L_{total} = L_{irq} + L_{isr} + L_{sched} + L_{ctx}$$

where $L_{irq}$ is interrupt latency, $L_{isr}$ is ISR execution time, $L_{sched}$ is the delay before the scheduler runs the woken task, and $L_{ctx}$ is context-switch time.

Periodic jitter for measured periods $t_k$ against a nominal period $T$ is commonly reported as:

$$J = \max_k |t_k - T|$$

#### 1.3 RTOS vs General-Purpose OS

| Aspect | RTOS | General-purpose OS (default configuration) |
| --- | --- | --- |
| Scheduling goal | Bounded latency, priority-driven | Throughput and fairness |
| Priority handling | Strict priority preemption, priority inheritance or ceiling | Fair-share with dynamic priorities |
| Memory | Often static or pooled allocation, MMU/MPU optional | Virtual memory, demand paging, overcommit |
| Kernel preemption | Fully preemptible design goal | Varies by configuration |
| Footprint | Kilobytes to tens of megabytes | Tens of megabytes to gigabytes |
| Timing analysis | Designed to support WCET/schedulability analysis | Generally not designed for hard bounds |

**Adjacent option:** Linux with the `PREEMPT_RT` patch set (merged into mainline as of Linux 6.12) offers soft-to-firm and, with careful tuning, some hard real-time behavior on application-class processors. It is a separate design point from the five RTOSes in this reference. Worst-case latency depends on hardware (caches, SMIs, DMA), driver quality, and tuning.

#### 1.4 Core Kernel Services

1. **Scheduler**: selects which task runs (fixed-priority preemptive is the dominant model).
2. **Tasks/threads/processes**: units of concurrency with their own stack and context.
3. **Synchronization and IPC**: mutexes, semaphores, queues, event flags, message passing, mailboxes.
4. **Timers and time services**: system tick, software timers, high-resolution clocks.
5. **Interrupt management**: nested interrupts, deferred processing.
6. **Memory management**: static pools, heaps, MPU/MMU protection.
7. **Device and I/O framework**: driver models, resource managers.

#### 1.5 Kernel Architecture Models

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 420" width="820" height="420" role="img" aria-label="RTOS kernel architecture models (svg_diagram)">
<title>RTOS Kernel Architecture Models (svg_diagram)</title>
<rect x="0" y="0" width="820" height="420" fill="#ffffff" stroke="#cccccc" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">RTOS Kernel Architecture Models (svg_diagram)</text>
<text x="205" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Library / Monolithic Kernel</text>
<text x="205" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">FreeRTOS, Zephyr, RTEMS, VxWorks kernel mode</text>
<rect x="30" y="95" width="350" height="44" fill="#dbeafe" stroke="#1e3a8a" />
<text x="205" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Application tasks / threads</text>
<rect x="30" y="149" width="350" height="44" fill="#dcfce7" stroke="#166534" />
<text x="205" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Middleware: TCP/IP, file system, protocol stacks</text>
<rect x="30" y="203" width="350" height="44" fill="#fef9c3" stroke="#854d0e" />
<text x="205" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device drivers</text>
<rect x="30" y="257" width="350" height="44" fill="#fed7aa" stroke="#9a3412" />
<text x="205" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Kernel: scheduler, IPC, timers, memory</text>
<rect x="30" y="311" width="350" height="44" fill="#e5e7eb" stroke="#374151" />
<text x="205" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hardware: CPU, MPU/MMU, interrupt controller, timers</text>
<text x="205" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Shared address space by default; a wild pointer</text>
<text x="205" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">in any layer can corrupt the kernel</text>
<text x="615" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Microkernel</text>
<text x="615" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">QNX Neutrino</text>
<rect x="436" y="95" width="84" height="88" fill="#dbeafe" stroke="#1e3a8a" />
<text x="478" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Application</text>
<text x="478" y="151" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">process</text>
<rect x="528" y="95" width="84" height="88" fill="#dcfce7" stroke="#166534" />
<text x="570" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">File system</text>
<text x="570" y="151" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">manager</text>
<rect x="620" y="95" width="84" height="88" fill="#dcfce7" stroke="#166534" />
<text x="662" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Network</text>
<text x="662" y="151" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">manager</text>
<rect x="712" y="95" width="84" height="88" fill="#fef9c3" stroke="#854d0e" />
<text x="754" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Driver</text>
<text x="754" y="151" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">process</text>
<line x1="478" y1="183" x2="478" y2="230" stroke="#111111" stroke-width="1.5" />
<line x1="570" y1="183" x2="570" y2="230" stroke="#111111" stroke-width="1.5" />
<line x1="662" y1="183" x2="662" y2="230" stroke="#111111" stroke-width="1.5" />
<line x1="754" y1="183" x2="754" y2="230" stroke="#111111" stroke-width="1.5" />
<text x="615" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111" stroke="#ffffff" stroke-width="4" paint-order="stroke">synchronous message passing</text>
<rect x="436" y="230" width="360" height="60" fill="#fed7aa" stroke="#9a3412" />
<text x="616" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Microkernel (procnto): scheduler, IPC,</text>
<text x="616" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">interrupt redirection, timers</text>
<rect x="436" y="311" width="360" height="44" fill="#e5e7eb" stroke="#374151" />
<text x="616" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hardware: CPU, MMU, interrupt controller, timers</text>
<text x="615" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Drivers and services run as isolated user-space</text>
<text x="615" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">processes; a fault is contained by the MMU</text>
</svg>

**Key Points**

- **Library/monolithic kernels** (FreeRTOS, Zephyr, RTEMS) link the kernel with the application into one image. This gives minimal overhead and a tiny footprint, and it can run on MCUs without an MMU. Optional MPU-based isolation exists in each.
- **VxWorks** offers a monolithic kernel mode plus **Real-Time Processes (RTPs)**, MMU-protected user-space processes, so it is a hybrid.
- **QNX Neutrino** is a true **microkernel**. Filesystems, network stacks, and drivers are user-space processes talking via message passing, which brings fault isolation and restartability at the cost of IPC overhead.

---

### 2. Real-Time Scheduling Theory

#### 2.1 Task Model

A periodic task $\tau_i$ is characterized by:

- $C_i$: worst-case execution time
- $T_i$: period
- $D_i$: relative deadline (often $D_i = T_i$)
- $P_i$: priority

Task utilization is $U_i = C_i / T_i$.

#### 2.2 Fixed-Priority Scheduling: Rate-Monotonic (RM)

Under RM, shorter period means higher priority. For $n$ independent periodic tasks with $D_i = T_i$, a sufficient (not necessary) schedulability test is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

As $n \to \infty$ the bound approaches $\ln 2 \approx 0.693$.

#### 2.3 Dynamic-Priority Scheduling: Earliest Deadline First (EDF)

EDF always runs the job with the nearest absolute deadline. For independent preemptive periodic tasks with $D_i = T_i$ on a single processor, EDF is schedulable if and only if:

$$\sum_{i=1}^{n} \frac{C_i}{T_i} \le 1$$

Zephyr and RTEMS provide EDF-style scheduling options. FreeRTOS, QNX, and VxWorks are primarily fixed-priority systems.

#### 2.4 Exact Analysis: Response-Time Analysis (RTA)

For fixed-priority preemptive scheduling, the response time of task $i$ is the fixed point of:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

where $hp(i)$ is the set of higher-priority tasks and $B_i$ is the worst-case blocking from lower-priority tasks holding shared resources. Iterate from $R_i^{(0)} = C_i$ until the value stops changing. The task is schedulable if $R_i \le D_i$.

**Example**

Three tasks, RM priorities, no blocking:

| Task | $C$ (ms) | $T=D$ (ms) | Priority (RM) |
| --- | --- | --- | --- |
| $\tau_1$ (current loop supervisor) | 1 | 4 | Highest |
| $\tau_2$ (joint controller) | 2 | 6 | Medium |
| $\tau_3$ (trajectory interpolator) | 3 | 12 | Lowest |

Total utilization: $U = 1/4 + 2/6 + 3/12 \approx 0.833$. The RM bound for $n=3$ is $3(2^{1/3}-1) \approx 0.780$. Since $0.833 > 0.780$, the utilization test is inconclusive, so use RTA.

- $R_1 = 1$ ms.
- $R_2$: start at 2, then $2 + \lceil 2/4 \rceil \cdot 1 = 3$, then $2 + \lceil 3/4 \rceil \cdot 1 = 3$. Converged: $R_2 = 3$ ms $\le 6$.
- $R_3$: start at 3, then $3 + 1\cdot1 + 1\cdot2 = 6$, then $3 + 2\cdot1 + 1\cdot2 = 7$, then $3 + 2\cdot1 + 2\cdot2 = 9$, then $3 + 3\cdot1 + 2\cdot2 = 10$, then $3 + 3\cdot1 + 2\cdot2 = 10$. Converged: $R_3 = 10$ ms $\le 12$.

**Output**

All three tasks meet their deadlines even though the utilization bound test was inconclusive.

#### 2.5 Priority Inversion and Its Remedies

**Priority inversion** occurs when a high-priority task $H$ blocks on a resource held by a low-priority task $L$, and a medium-priority task $M$ preempts $L$, indirectly delaying $H$ for an unbounded time.

| Protocol | Mechanism | Property |
| --- | --- | --- |
| Priority Inheritance (PIP) | $L$ temporarily inherits the priority of the highest-priority waiter | Bounds inversion. Does not by itself prevent deadlock. |
| Priority Ceiling (PCP / Immediate Ceiling) | Each resource has a ceiling equal to the highest priority of any user | Bounds blocking to one critical section per job and prevents deadlock for properly declared resource usage |

In 1997 the Mars Pathfinder lander, which ran VxWorks, suffered repeated resets traced to priority inversion involving a mutex shared through a bus-management task. It was resolved by enabling priority inheritance on that mutex. All five RTOSes provide inheritance-capable mutexes, but configuration and defaults differ.

**Key Points**

- Use **mutexes with inheritance/ceiling** (not plain binary semaphores) to protect shared data.
- Binary semaphores are for **signaling**, not mutual exclusion; they carry no owner and no inheritance.
- Keep critical sections short. The blocking term $B_i$ grows with critical section length.

#### 2.6 Scheduler Characteristics and Priority Conventions

| RTOS | Default policy | Other options | Priority numbering |
| --- | --- | --- | --- |
| FreeRTOS | Fixed-priority preemptive, optional time slicing among equal priorities | Cooperative mode, SMP support in kernel V11 and later | `0` = idle, higher number = higher priority |
| Zephyr | Priority-based, preemptible or cooperative threads | Time slicing, EDF among equal priorities (`CONFIG_SCHED_DEADLINE`), multiple ready-queue implementations, SMP | Lower number = higher priority. Negative values = cooperative. |
| QNX | Fixed-priority preemptive | `SCHED_FIFO`, `SCHED_RR`, sporadic server, Adaptive Partitioning Scheduler | Higher number = higher priority. Unprivileged processes are limited to a lower range by default (verify per release). |
| VxWorks | Priority-based preemptive, optional round-robin | POSIX policies, SMP scheduling, ARINC 653 partition scheduling (VxWorks 653) | `0` = highest, `255` = lowest |
| RTEMS | Deterministic priority scheduler | Simple priority, EDF, CBS, priority SMP, strong APA, and others | Classic API: `1` = highest, `255` = lowest. The POSIX API uses the inverse mapping. |

**Task state machine (common to all five in some form):**

```mermaid
stateDiagram-v2
    [*] --> Ready: task created
    Ready --> Running: scheduler picks highest priority
    Running --> Ready: preempted or yields
    Running --> Blocked: waits on queue, semaphore, delay
    Blocked --> Ready: event arrives or timeout expires
    Running --> Suspended: explicit suspend
    Ready --> Suspended: explicit suspend
    Blocked --> Suspended: explicit suspend
    Suspended --> Ready: explicit resume
```

---

### 3. Interrupts and Deferred Processing

Real-time designs keep ISRs short and hand the work to a task at an appropriate priority (the "top half / bottom half" pattern):

1. The ISR acknowledges the hardware, captures minimal data (for example a timestamp and status register), and signals a task.
2. A high-priority handler task performs the actual processing under scheduler control.

| RTOS | ISR-to-task signaling | Key rule |
| --- | --- | --- |
| FreeRTOS | `xQueueSendFromISR`, `xSemaphoreGiveFromISR`, `vTaskNotifyGiveFromISR`, `portYIELD_FROM_ISR` | Only `...FromISR` APIs in ISRs. On Cortex-M, ISRs calling them must have priority numerically at or above `configMAX_SYSCALL_INTERRUPT_PRIORITY`. |
| Zephyr | `k_sem_give`, `k_msgq_put` with `K_NO_WAIT`, `k_work_submit`, `IRQ_CONNECT` / `irq_connect_dynamic` | Kernel APIs callable from ISRs are documented as "ISR-safe". "Direct ISRs" (`IRQ_DIRECT_CONNECT`) bypass kernel entry/exit overhead but must manage rescheduling manually. |
| QNX | `InterruptAttachEvent` (kernel delivers an event, so no user code runs at interrupt level), or `InterruptAttach` (a handler runs in interrupt context) | `InterruptAttachEvent` masks the interrupt source until the driver calls `InterruptUnmask`. |
| VxWorks | `intConnect` (or VxBus interrupt APIs), then `semGive`, `msgQSend` with `NO_WAIT` | ISRs must not call blocking routines. |
| RTEMS | `rtems_interrupt_handler_install`, `rtems_event_send`, `rtems_message_queue_send` | Only directives documented as ISR-safe may be used. The Interrupt Server provides a task context for deferred work. |

**Cortex-M note:** NVIC priority values are numerically inverted (lower number = higher urgency), and only the upper `__NVIC_PRIO_BITS` bits are implemented. This is a frequent source of FreeRTOS configuration bugs.

---

### 4. FreeRTOS

#### 4.1 Overview

- **Type:** Compact, portable RTOS kernel (library model). Runs on dozens of architectures (Arm Cortex-M/R/A, RISC-V, Xtensa, and more).
- **License:** MIT. Maintained by AWS with the open-source community. Long-term-support releases exist.
- **Kernel features:** Tasks, queues, counting/binary semaphores, mutexes (with inheritance), recursive mutexes, event groups, direct-to-task notifications, stream/message buffers, software timers (run in a timer service task), tickless idle, optional MPU ports, static allocation, and SMP support in kernel V11 and later.
- **Not part of the kernel:** File systems, networking (FreeRTOS+TCP, coreMQTT and other libraries), drivers, and logging are separate libraries or vendor HALs.
- **Scale:** Kernel flash footprint is typically in the single-digit-KB range in minimal configurations [Inference: varies with port, compiler, and options].

#### 4.2 Configuration (`FreeRTOSConfig.h`)

```c
/* Scheduler behavior */
#define configUSE_PREEMPTION                       1
#define configUSE_TIME_SLICING                     1
#define configTICK_RATE_HZ                         ((TickType_t)1000)
#define configMAX_PRIORITIES                       8
#define configMINIMAL_STACK_SIZE                   ((uint16_t)128)   /* words, not bytes */
#define configUSE_16_BIT_TICKS                     0

/* Synchronization features */
#define configUSE_MUTEXES                          1
#define configUSE_RECURSIVE_MUTEXES                0
#define configUSE_COUNTING_SEMAPHORES              1
#define configUSE_TASK_NOTIFICATIONS               1
#define configUSE_TIMERS                           1
#define configTIMER_TASK_PRIORITY                  (configMAX_PRIORITIES - 3)
#define configTIMER_QUEUE_LENGTH                   8
#define configTIMER_TASK_STACK_DEPTH               256

/* Memory */
#define configSUPPORT_DYNAMIC_ALLOCATION           1
#define configSUPPORT_STATIC_ALLOCATION            1
#define configTOTAL_HEAP_SIZE                      ((size_t)(32 * 1024))

/* Robustness */
#define configCHECK_FOR_STACK_OVERFLOW             2
#define configUSE_MALLOC_FAILED_HOOK               1
#define configASSERT(x)                            do { if ((x) == 0) { taskDISABLE_INTERRUPTS(); for (;;) {} } } while (0)

/* Cortex-M interrupt priority configuration (4 implemented priority bits) */
#define configPRIO_BITS                            4
#define configLIBRARY_LOWEST_INTERRUPT_PRIORITY    15
#define configLIBRARY_MAX_SYSCALL_INTERRUPT_PRIORITY 5
#define configKERNEL_INTERRUPT_PRIORITY \
        (configLIBRARY_LOWEST_INTERRUPT_PRIORITY << (8 - configPRIO_BITS))
#define configMAX_SYSCALL_INTERRUPT_PRIORITY \
        (configLIBRARY_MAX_SYSCALL_INTERRUPT_PRIORITY << (8 - configPRIO_BITS))
```

**Heap schemes** (choose one source file in the build):

| Scheme | Behavior | Typical use |
| --- | --- | --- |
| `heap_1` | Allocate only, never free | Fully static systems |
| `heap_2` | Free supported, no coalescing | Legacy, generally superseded by `heap_4` |
| `heap_3` | Wraps C library `malloc`/`free` | Requires a thread-safe libc |
| `heap_4` | First fit with coalescing | Common default |
| `heap_5` | Like `heap_4`, spans multiple non-contiguous memory regions | Multi-RAM SoCs |

For deterministic long-running systems, prefer **static allocation** (`xTaskCreateStatic`, `xQueueCreateStatic`, and so on). It avoids fragmentation and heap exhaustion at runtime. When `configSUPPORT_STATIC_ALLOCATION` is set, the application must also supply `vApplicationGetIdleTaskMemory()` (and `vApplicationGetTimerTaskMemory()` when timers are enabled).

#### 4.3 Example: Periodic Control Task with Mailbox and ISR Notification

```c
#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"
#include "semphr.h"

#define CONTROL_PERIOD_MS   1
#define CONTROL_TASK_PRIO   (configMAX_PRIORITIES - 2)
#define ADC_TASK_PRIO       (configMAX_PRIORITIES - 1)
#define COMMS_TASK_PRIO     (tskIDLE_PRIORITY + 2)
#define CONTROL_STACK_WORDS 256

typedef struct {
    float target_position;
    float max_velocity;
} MotionCmd_t;

typedef struct {
    float position;
    float velocity;
    uint32_t deadline_misses;
} Telemetry_t;

static QueueHandle_t     xCmdMailbox;   /* length-1 queue used as "latest value" mailbox */
static SemaphoreHandle_t xTelemMutex;   /* mutex: priority inheritance enabled */
static TaskHandle_t      xAdcTask;
static Telemetry_t       g_telem;

/* --- ISR: DMA transfer complete for current sensing --- */
void DMA1_Stream0_IRQHandler(void)
{
    BaseType_t xHigherPriorityTaskWoken = pdFALSE;
    /* clear DMA flag here (hardware specific) */
    vTaskNotifyGiveFromISR(xAdcTask, &xHigherPriorityTaskWoken);
    portYIELD_FROM_ISR(xHigherPriorityTaskWoken);
}

/* --- Highest priority: deferred ADC processing --- */
static void vAdcTask(void *pvParameters)
{
    (void)pvParameters;
    for (;;) {
        ulTaskNotifyTake(pdTRUE, portMAX_DELAY);   /* clear count on exit */
        /* process current samples, run inner current loop step */
    }
}

/* --- Periodic control loop --- */
static void vControlTask(void *pvParameters)
{
    (void)pvParameters;
    TickType_t xLastWake = xTaskGetTickCount();
    MotionCmd_t cmd = {0};

    for (;;) {
        /* Absolute-time delay: no cumulative drift from execution time */
        vTaskDelayUntil(&xLastWake, pdMS_TO_TICKS(CONTROL_PERIOD_MS));

        /* Peek does not remove the item, so the latest command is reused each cycle */
        (void)xQueuePeek(xCmdMailbox, &cmd, 0);

        /* ... compute PID/feedforward using cmd ... */

        /* Bounded wait: never block a control loop indefinitely */
        if (xSemaphoreTake(xTelemMutex, pdMS_TO_TICKS(1)) == pdTRUE) {
            g_telem.position += 0.0f;   /* update shared telemetry */
            xSemaphoreGive(xTelemMutex);
        } else {
            g_telem.deadline_misses++;  /* record and degrade gracefully */
        }
    }
}

/* --- Low priority: command reception --- */
static void vCommsTask(void *pvParameters)
{
    (void)pvParameters;
    for (;;) {
        MotionCmd_t incoming;
        /* blocking receive from UART/CAN driver would be here */
        xQueueOverwrite(xCmdMailbox, &incoming);   /* valid only for length-1 queues */
        vTaskDelay(pdMS_TO_TICKS(10));
    }
}

int main(void)
{
    /* hardware init ... */
    xCmdMailbox = xQueueCreate(1, sizeof(MotionCmd_t));
    xTelemMutex = xSemaphoreCreateMutex();
    configASSERT(xCmdMailbox && xTelemMutex);

    xTaskCreate(vAdcTask,     "adc",  CONTROL_STACK_WORDS, NULL, ADC_TASK_PRIO,     &xAdcTask);
    xTaskCreate(vControlTask, "ctrl", CONTROL_STACK_WORDS, NULL, CONTROL_TASK_PRIO, NULL);
    xTaskCreate(vCommsTask,   "comm", CONTROL_STACK_WORDS, NULL, COMMS_TASK_PRIO,   NULL);

    vTaskStartScheduler();   /* does not return unless heap is insufficient */
    for (;;) {}
}
```

**Key Points**

- `vTaskDelayUntil` gives fixed-period execution, whereas `vTaskDelay` gives a relative delay that accumulates drift.
- The tick period bounds timing resolution. With `configTICK_RATE_HZ = 1000`, periodic jitter of up to one tick is possible. For sub-millisecond loops, drive the control step from a hardware timer ISR that notifies a task.
- `xSemaphoreCreateMutex()` provides priority inheritance. `xSemaphoreCreateBinary()` does not.
- Enable `configCHECK_FOR_STACK_OVERFLOW` and monitor `uxTaskGetStackHighWaterMark()` during testing.

#### 4.4 Ecosystem

- **FreeRTOS-Plus / libraries:** TCP, MQTT, OTA, corePKCS11.
- **SafeRTOS** (WITTENSTEIN high integrity systems) is a separately licensed, safety-certified relative. It was originally derived from FreeRTOS concepts and carries independent certification evidence (verify current certificates with the vendor).
- **Tracing:** Percepio Tracealyzer and SEGGER SystemView integrate through trace macros.

---

### 5. Zephyr

#### 5.1 Overview

- **Type:** Scalable, open-source RTOS under the Linux Foundation, Apache 2.0 licensed. Targets constrained MCUs through multi-core SoCs.
- **Architecture:** Kernel plus a large in-tree ecosystem: devicetree hardware description, Kconfig configuration, CMake and `west` meta-tool, driver model, Bluetooth LE stack, IP networking, USB, CAN, file systems, logging, shell, and MCUboot integration.
- **Hardware description:** **Devicetree** describes board and SoC peripherals. **Kconfig** selects features. This "hardware described in data, features selected by configuration" model makes applications portable across hundreds of boards.
- **Threading model:** Preemptible and cooperative threads, workqueues (`k_work`), timers, message queues, FIFOs/LIFOs, pipes, mutexes, semaphores, condition variables, events, and `k_poll` for multiplexing.
- **Protection:** Optional user-mode threads with MPU/MMU-enforced memory domains, kernel object permissions, and system-call boundaries (`CONFIG_USERSPACE`), plus stack protection.
- **SMP:** Supported on multiple architectures.
- **Release model:** Regular time-based releases (major 4.x series at the time of writing) with periodic Long-Term Support (LTS) releases. Verify the currently supported LTS.
- **Safety:** The project has an active safety working group working toward certification-oriented processes. [Unverified: current status and scope of formal certification should be confirmed with the project.]

#### 5.2 Scheduler Details

- Priorities: **cooperative** threads have negative priorities and are never preempted by other threads (only by ISRs). **Preemptible** threads have priorities `0` and above. A lower number means a higher priority.
- Ready-queue implementations selectable by Kconfig: simple list (`SCHED_DUMB`), red-black tree (`SCHED_SCALABLE`), and multi-queue (`SCHED_MULTIQ`), trading footprint against scalability with many threads.
- `CONFIG_TIMESLICING` enables round-robin among equal-priority preemptible threads.
- `CONFIG_SCHED_DEADLINE` lets `k_thread_deadline_set()` order equal-priority threads by deadline (EDF-style tie-breaking within a priority level).
- `CONFIG_TICKLESS_KERNEL` avoids periodic tick interrupts when idle, which reduces power. Verify the default for your target.

#### 5.3 Example Application

**Project layout**

```text
rt_control/
├── CMakeLists.txt
├── prj.conf
└── src/
    └── main.c
```

**`CMakeLists.txt`**

```cmake
cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(rt_control)

target_sources(app PRIVATE src/main.c)
```

**`prj.conf`**

```ini
CONFIG_LOG=y
CONFIG_THREAD_NAME=y
CONFIG_INIT_STACKS=y
CONFIG_STACK_SENTINEL=y
CONFIG_THREAD_ANALYZER=y
CONFIG_THREAD_ANALYZER_AUTO=y
CONFIG_THREAD_ANALYZER_AUTO_INTERVAL=5
```

Kconfig symbol names and defaults can change between Zephyr releases. Check the Kconfig search page for your version.

**`src/main.c`**

```c
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>

LOG_MODULE_REGISTER(rt_control, LOG_LEVEL_INF);

#define CONTROL_STACK_SIZE 1024
#define CONTROL_PRIO       2      /* preemptible, higher urgency */
#define COMMS_STACK_SIZE   1024
#define COMMS_PRIO         7      /* lower urgency */

struct motion_cmd {
	float target;
	float vmax;
};

/* Queue: 8 messages of struct motion_cmd, 4-byte alignment */
K_MSGQ_DEFINE(cmd_q, sizeof(struct motion_cmd), 8, 4);
K_MUTEX_DEFINE(telem_lock);            /* supports priority inheritance */
K_SEM_DEFINE(tick_sem, 0, 1);          /* released by timer expiry (ISR context) */

static struct k_timer ctrl_timer;
static uint32_t deadline_misses;

static void ctrl_timer_expiry(struct k_timer *timer)
{
	ARG_UNUSED(timer);
	k_sem_give(&tick_sem);             /* ISR-safe */
}

static void control_thread(void *p1, void *p2, void *p3)
{
	ARG_UNUSED(p1); ARG_UNUSED(p2); ARG_UNUSED(p3);
	struct motion_cmd cmd = { 0 };

	while (1) {
		/* Bounded wait: if the tick is late by more than 2 ms, record it */
		if (k_sem_take(&tick_sem, K_MSEC(2)) != 0) {
			deadline_misses++;
			continue;
		}

		/* Non-blocking fetch of the newest command, keep the old one if none */
		(void)k_msgq_get(&cmd_q, &cmd, K_NO_WAIT);

		/* ... control law using cmd ... */

		if (k_mutex_lock(&telem_lock, K_MSEC(1)) == 0) {
			/* update shared telemetry */
			k_mutex_unlock(&telem_lock);
		}
	}
}

static void comms_thread(void *p1, void *p2, void *p3)
{
	ARG_UNUSED(p1); ARG_UNUSED(p2); ARG_UNUSED(p3);
	struct motion_cmd incoming = { .target = 0.0f, .vmax = 1.0f };

	while (1) {
		/* Drop the oldest command if the queue is full so newest data wins */
		while (k_msgq_put(&cmd_q, &incoming, K_NO_WAIT) != 0) {
			k_msgq_purge(&cmd_q);
		}
		k_msleep(10);
	}
}

/* Statically defined threads start automatically at boot (delay 0) */
K_THREAD_DEFINE(control_tid, CONTROL_STACK_SIZE, control_thread,
		NULL, NULL, NULL, CONTROL_PRIO, 0, 0);
K_THREAD_DEFINE(comms_tid, COMMS_STACK_SIZE, comms_thread,
		NULL, NULL, NULL, COMMS_PRIO, 0, 0);

int main(void)
{
	k_timer_init(&ctrl_timer, ctrl_timer_expiry, NULL);
	k_timer_start(&ctrl_timer, K_MSEC(1), K_MSEC(1));   /* initial delay, period */
	LOG_INF("control loop started");
	k_sleep(K_FOREVER);
	return 0;
}
```

**Build and run on QEMU (no hardware required)**

```bash
west init ~/zephyrproject
cd ~/zephyrproject && west update
west zephyr-export
pip install -r zephyr/scripts/requirements.txt

west build -p always -b qemu_cortex_m3 path/to/rt_control
west build -t run
```

**Output**

Illustrative console output (exact format and values vary by version and target):

```text
*** Booting Zephyr OS build v4.x ***
[00:00:00.010,000] <inf> rt_control: control loop started
[00:00:05.010,000] <inf> thread_analyzer: control_tid : STACK: unused 640 usage 384 / 1024 (37 %)
```

Timing measured under QEMU does not represent real hardware timing. Validate real-time behavior on target hardware.

**Key Points**

- Statically defined kernel objects (`K_MSGQ_DEFINE`, `K_MUTEX_DEFINE`, `K_THREAD_DEFINE`) are placed at build time, which suits deterministic systems and userspace permission assignment.
- Work that must run outside ISR context but need not be a dedicated thread belongs in a **workqueue** (`k_work_submit`).
- Use `CONFIG_THREAD_ANALYZER` and stack sentinels during development to size stacks.

---

### 6. QNX Neutrino RTOS

#### 6.1 Overview

- **Vendor/license:** BlackBerry QNX; commercial licensing (with non-commercial and evaluation offerings in recent SDP releases [Unverified: terms change, so check current QNX licensing]).
- **Architecture:** Microkernel with a process manager combined in the `procnto` binary. The microkernel handles thread scheduling, IPC, interrupt redirection, and timers. Everything else, including filesystems, network stack, graphics, and drivers, runs as separate MMU-protected user-space processes called **resource managers**.
- **POSIX:** Strong POSIX API compliance (pthreads, `mqueue`, signals), so Linux-oriented C/C++ code ports relatively readily.
- **Native IPC:** Synchronous message passing (`MsgSend`, `MsgReceive`, `MsgReply`), pulses (asynchronous small messages), and events.
- **Safety:** QNX offers a product line (QNX OS for Safety) certified against standards such as IEC 61508 (SIL 3) and ISO 26262 (ASIL D) [version-dependent: confirm the certificate scope for your release].
- **Robotics context:** Used in industrial, medical, and automotive robots. QNX is a supported platform for ROS 2 in some distributions (verify current support tier).

#### 6.2 Key Mechanisms

**Message passing and priority inheritance.** When a client `MsgSend`s to a server, the client blocks (SEND-blocked, then REPLY-blocked). By default the server thread receiving the message runs at the **client's priority**, so priority is inherited across process boundaries. This avoids inversion across the client/server relationship.

**Scheduling policies:** `SCHED_FIFO`, `SCHED_RR`, `SCHED_SPORADIC` (budgeted execution to contain overruns), and `SCHED_OTHER`.

**Adaptive Partitioning Scheduler (APS):** Guarantees minimum CPU shares (budgets) to groups of threads (partitions) under overload while allowing idle budget to be reallocated. It is useful for containing runaway non-critical workloads (for example perception) so that motion control retains guaranteed CPU time.

**Timing:** The system clock period is configurable via `ClockPeriod()`; default and achievable resolution depend on BSP and version.

**Avoiding page-fault jitter:** Lock critical memory with `mlockall(MCL_CURRENT | MCL_FUTURE)` when the target uses demand-paged memory.

#### 6.3 Example: Message-Passing Server and Client

**Server**

```c
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <errno.h>
#include <sys/neutrino.h>
#include <sys/dispatch.h>

typedef struct {
    uint16_t type;
    float    target;
} cmd_msg_t;

typedef struct {
    int32_t status;
    float   measured;
} reply_msg_t;

/* Receive buffer must accommodate messages AND pulses */
typedef union {
    uint16_t       type;
    struct _pulse  pulse;
    cmd_msg_t      cmd;
} recv_buf_t;

int main(void)
{
    name_attach_t *attach = name_attach(NULL, "motion_server", 0);
    if (attach == NULL) {
        perror("name_attach");
        return EXIT_FAILURE;
    }

    for (;;) {
        recv_buf_t buf;
        int rcvid = MsgReceive(attach->chid, &buf, sizeof(buf), NULL);

        if (rcvid == -1) {
            perror("MsgReceive");
            continue;
        }

        if (rcvid == 0) {
            /* A pulse: e.g. _PULSE_CODE_DISCONNECT from name_attach machinery */
            continue;
        }

        /* A regular message from a client, which is now REPLY-blocked */
        reply_msg_t rep = { .status = EOK, .measured = 0.0f };
        if (buf.type == 1) {
            /* handle "set target" using buf.cmd.target */
            rep.measured = buf.cmd.target;      /* placeholder */
        } else {
            rep.status = ENOSYS;
        }
        MsgReply(rcvid, rep.status, &rep, sizeof(rep));
    }
}
```

**Client**

```c
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <sys/neutrino.h>
#include <sys/dispatch.h>

typedef struct { uint16_t type; float target; } cmd_msg_t;
typedef struct { int32_t status; float measured; } reply_msg_t;

int main(void)
{
    int coid = name_open("motion_server", 0);
    if (coid == -1) { perror("name_open"); return EXIT_FAILURE; }

    cmd_msg_t   cmd = { .type = 1, .target = 1.57f };
    reply_msg_t rep;

    if (MsgSend(coid, &cmd, sizeof(cmd), &rep, sizeof(rep)) == -1) {
        perror("MsgSend");
    } else {
        printf("status=%d measured=%f\n", rep.status, rep.measured);
    }

    name_close(coid);
    return EXIT_SUCCESS;
}
```

#### 6.4 Example: User-Space Interrupt Handling

```c
#include <sys/neutrino.h>
#include <sys/siginfo.h>
#include <hw/inout.h>

#define ENCODER_IRQ 42   /* hardware and BSP specific */

int main(void)
{
    struct sigevent ev;
    SIGEV_INTR_INIT(&ev);

    ThreadCtl(_NTO_TCTL_IO, 0);                 /* request I/O privileges */
    int id = InterruptAttachEvent(ENCODER_IRQ, &ev, 0);

    for (;;) {
        InterruptWait(0, NULL);                 /* block until the IRQ fires */
        /* read device registers, capture timestamp, run handler logic */
        InterruptUnmask(ENCODER_IRQ, id);       /* re-enable the source */
    }
}
```

Because `InterruptAttachEvent` runs no user code at interrupt level, the kernel's non-preemptible interrupt window stays small and the handling code runs as a normal, priority-scheduled thread.

**Key Points**

- Write drivers and services as **resource managers** (using the `resmgr_*` framework) so that clients access them with standard POSIX `open`/`read`/`write`/`devctl`.
- Choose server thread-pool sizes and priorities deliberately. A single-threaded server serializes all clients and can add delay.
- Use APS or `SCHED_SPORADIC` to bound the impact of misbehaving lower-criticality code.

---

### 7. VxWorks

#### 7.1 Overview

- **Vendor/license:** Wind River (commercial). One of the longest-standing RTOSes in aerospace, defense, industrial control, and robotics. It has been used on multiple Mars rovers and other spacecraft.
- **Architecture:** Modular; the kernel is configured through VxWorks Source Build (VSB) and VxWorks Image Project (VIP) layers. VxWorks 7 reorganized it into a componentized platform.
- **Execution models:**
  - **Kernel tasks:** Run in a shared kernel address space (fast, less protected).
  - **Real-Time Processes (RTPs):** User-space processes with MMU isolation, with POSIX-style APIs.
- **Multiprocessing:** SMP and AMP support, and a hypervisor product for mixed-criticality consolidation.
- **Safety:** Certification-oriented editions exist (for example VxWorks Cert Platform, and VxWorks 653 for ARINC 653 partitioned avionics, aimed at DO-178C evidence). [Unverified: exact certifiable configurations and versions change, so confirm with the vendor.]
- **Tooling:** Wind River Workbench/Studio, host and target shells, system viewers.

#### 7.2 Core Programming Model

| Concept | API | Notes |
| --- | --- | --- |
| Task creation | `taskSpawn(name, prio, options, stack, entry, arg1..arg10)` | Priority `0` is highest. Use `VX_FP_TASK` for tasks using floating point (kernel tasks). |
| Binary semaphore | `semBCreate`, `semTake`, `semGive` | Signaling |
| Mutex | `semMCreate(SEM_Q_PRIORITY | SEM_INVERSION_SAFE | SEM_DELETE_SAFE)` | Priority inheritance requires `SEM_Q_PRIORITY` queuing plus `SEM_INVERSION_SAFE` |
| Message queue | `msgQCreate`, `msgQSend`, `msgQReceive` | Supports `NO_WAIT` and `WAIT_FOREVER`, priority or FIFO wait queues |
| Watchdog timer | `wdCreate`, `wdStart` | Callback runs in interrupt context and is one-shot, so re-arm inside the callback for periodic behavior |
| Clock | `sysClkRateSet`, `sysClkRateGet`, `tickGet` | Tick rate selects timing granularity. Verify supported ranges on your BSP. |
| Interrupts | `intConnect` / VxBus APIs | ISR code must be non-blocking |

#### 7.3 Example: Periodic Control Task Driven by Watchdog

```c
#include <vxWorks.h>
#include <taskLib.h>
#include <semLib.h>
#include <msgQLib.h>
#include <wdLib.h>
#include <sysLib.h>
#include <stdio.h>

#define CTRL_PRIO      50     /* 0 = highest, so 50 is fairly urgent */
#define COMMS_PRIO     150
#define CTRL_STACK     16384
#define CTRL_PERIOD_MS 1

typedef struct { float target; float vmax; } MotionCmd;

static MSG_Q_ID cmdQ;
static SEM_ID   tickSem;
static SEM_ID   telemMutex;
static WDOG_ID  periodWd;
static volatile unsigned long missedTicks;

/* Runs in interrupt context (system clock ISR) */
static void periodIsr(_Vx_usr_arg_t arg)
{
    (void)arg;
    if (semGive(tickSem) != OK) {
        missedTicks++;
    }
    /* Re-arm for next period */
    wdStart(periodWd, (int)((CTRL_PERIOD_MS * sysClkRateGet()) / 1000 > 0 ?
            (CTRL_PERIOD_MS * sysClkRateGet()) / 1000 : 1),
            (FUNCPTR)periodIsr, 0);
}

static void controlTask(void)
{
    MotionCmd cmd = {0};
    for (;;) {
        if (semTake(tickSem, sysClkRateGet() / 100 + 1) == ERROR) {
            /* timeout: watchdog callback stopped, escalate to safe state */
            continue;
        }
        (void)msgQReceive(cmdQ, (char *)&cmd, sizeof(cmd), NO_WAIT);

        /* ... control law ... */

        if (semTake(telemMutex, sysClkRateGet() / 1000 + 1) == OK) {
            /* update shared telemetry */
            semGive(telemMutex);
        }
    }
}

STATUS startControl(void)
{
    sysClkRateSet(1000);   /* 1 kHz system tick; check BSP limits */

    cmdQ       = msgQCreate(8, sizeof(MotionCmd), MSG_Q_PRIORITY);
    tickSem    = semBCreate(SEM_Q_PRIORITY, SEM_EMPTY);
    telemMutex = semMCreate(SEM_Q_PRIORITY | SEM_INVERSION_SAFE | SEM_DELETE_SAFE);
    periodWd   = wdCreate();

    if (!cmdQ || !tickSem || !telemMutex || !periodWd) {
        return ERROR;
    }

    if (taskSpawn("tControl", CTRL_PRIO, VX_FP_TASK, CTRL_STACK,
                  (FUNCPTR)controlTask, 0,0,0,0,0,0,0,0,0,0) == TASK_ID_ERROR) {
        return ERROR;
    }

    return wdStart(periodWd, 1, (FUNCPTR)periodIsr, 0);
}
```

**Target shell diagnostics**

```text
-> startControl
-> i                 # list tasks with priority, state, PC
-> ti tControl       # detailed information for one task
-> checkStack        # stack usage summary
```

Shell commands and headers vary with VxWorks version and whether you use the kernel shell or the C interpreter.

**Key Points**

- Always set `SEM_INVERSION_SAFE` (with `SEM_Q_PRIORITY`) on mutexes protecting data shared across priorities.
- Forgetting `VX_FP_TASK` on kernel tasks that use floating-point causes corrupted FPU state. It is a classic VxWorks defect pattern.
- Prefer RTPs for application code that needs isolation, and reserve kernel mode for drivers and tightly coupled timing code.

---

### 8. RTEMS

#### 8.1 Overview

- **Type:** Open-source RTOS (Real-Time Executive for Multiprocessor Systems), with heritage in aerospace and defense. Widely used in space flight software, physics facilities, and networking gear.
- **License:** Permissive BSD-2-Clause for most of the code base, with exceptions on some third-party components (verify per component).
- **APIs:** A native **Classic API**, a **POSIX** API (PSE51-oriented profile), and C11/C++ threads. `libbsd` provides a FreeBSD-derived network and USB stack.
- **Architecture:** Library model with a static, link-time configuration. Applications declare resource counts using `CONFIGURE_*` macros and the executive pre-allocates its workspace.
- **Multiprocessing:** SMP support with several SMP-aware schedulers, plus legacy multiprocessing (distributed object) support.
- **Schedulers:** Deterministic Priority (default), Simple Priority, Priority SMP, EDF, CBS (Constant Bandwidth Server), Strong APA, and others.
- **Analysis features:** The **Rate Monotonic Manager** provides built-in period management and statistics (deadline misses, min/max/mean execution time per period), which directly supports RMS-style analysis.
- **Tooling:** RTEMS Source Builder (RSB) builds cross toolchains, the `rtems` repository uses a Waf-based build for BSPs and applications, and `rtems-tester` runs tests on simulators and hardware. Release series 6.x is current at the time of writing (verify the latest release).

#### 8.2 Static Resource Configuration

RTEMS requires you to declare the maximum number of kernel objects the application will use. Creating an object beyond the configured limit fails (for example with `RTEMS_TOO_MANY`), which is a common beginner error.

| Macro | Purpose |
| --- | --- |
| `CONFIGURE_APPLICATION_NEEDS_CLOCK_DRIVER` | Include the tick/clock driver |
| `CONFIGURE_APPLICATION_NEEDS_CONSOLE_DRIVER` | Include the console driver |
| `CONFIGURE_MAXIMUM_TASKS` | Task table size |
| `CONFIGURE_MAXIMUM_SEMAPHORES` | Semaphore table size |
| `CONFIGURE_MAXIMUM_MESSAGE_QUEUES` | Message queue table size |
| `CONFIGURE_MAXIMUM_PERIODS` | Rate monotonic period objects |
| `CONFIGURE_MICROSECONDS_PER_TICK` | Tick length |
| `CONFIGURE_RTEMS_INIT_TASKS_TABLE` | Use a generated Init task table |
| `CONFIGURE_INIT` | Instantiate the configuration in this compilation unit |

#### 8.3 Example: Rate-Monotonic Periodic Task

```c
#include <rtems.h>
#include <stdio.h>
#include <stdlib.h>

rtems_task Init(rtems_task_argument argument);
rtems_task ControlTask(rtems_task_argument argument);

#define CONFIGURE_APPLICATION_NEEDS_CLOCK_DRIVER
#define CONFIGURE_APPLICATION_NEEDS_CONSOLE_DRIVER
#define CONFIGURE_MICROSECONDS_PER_TICK     1000        /* 1 ms tick */
#define CONFIGURE_MAXIMUM_TASKS             4
#define CONFIGURE_MAXIMUM_PERIODS           2
#define CONFIGURE_MAXIMUM_SEMAPHORES        2
#define CONFIGURE_RTEMS_INIT_TASKS_TABLE
#define CONFIGURE_INIT
#include <rtems/confdefs.h>

rtems_task ControlTask(rtems_task_argument argument)
{
    rtems_id           period_id;
    rtems_status_code  sc;
    uint32_t           misses = 0;

    (void)argument;

    sc = rtems_rate_monotonic_create(rtems_build_name('C', 'T', 'R', 'L'), &period_id);
    if (sc != RTEMS_SUCCESSFUL) {
        printf("rate monotonic create failed: %s\n", rtems_status_text(sc));
        rtems_task_exit();
    }

    for (;;) {
        /* Blocks until the start of the next 5-tick period. The first call starts the period. */
        sc = rtems_rate_monotonic_period(period_id, 5);
        if (sc == RTEMS_TIMEOUT) {
            misses++;               /* previous period overran its deadline */
        }

        /* ... control law for this period ... */

        if ((misses != 0) && (misses % 100 == 0)) {
            printf("deadline misses: %u\n", (unsigned)misses);
        }
    }
}

rtems_task Init(rtems_task_argument argument)
{
    rtems_id           tid;
    rtems_status_code  sc;

    (void)argument;

    sc = rtems_task_create(
        rtems_build_name('C', 'T', 'R', 'L'),
        10,                                   /* priority: 1 = highest in Classic API */
        RTEMS_MINIMUM_STACK_SIZE * 2,
        RTEMS_DEFAULT_MODES,
        RTEMS_DEFAULT_ATTRIBUTES,
        &tid);
    if (sc != RTEMS_SUCCESSFUL) { exit(1); }

    sc = rtems_task_start(tid, ControlTask, 0);
    if (sc != RTEMS_SUCCESSFUL) { exit(1); }

    rtems_task_exit();   /* Init is no longer needed */
}
```

**Example: Mutex with Priority Inheritance**

```c
rtems_id lock;
rtems_status_code sc = rtems_semaphore_create(
    rtems_build_name('L', 'O', 'C', 'K'),
    1,                                     /* initial count: unlocked */
    RTEMS_BINARY_SEMAPHORE | RTEMS_PRIORITY | RTEMS_INHERIT_PRIORITY,
    0,
    &lock);
```

`RTEMS_PRIORITY_CEILING` may be used instead of inheritance when a ceiling priority is supplied, allowing the resource's ceiling to be declared explicitly.

**Build outline** (BSP names, prefixes, and Waf options vary by RTEMS version):

```bash
# 1. Build a cross toolchain and RTEMS kernel for a BSP with the RTEMS Source Builder
cd rsb/rtems
../source-builder/sb-set-builder --prefix=$HOME/rtems/6 6/rtems-arm

# 2. Configure and build the application against the installed BSP
cd ~/rt_control_app
./waf configure --rtems=$HOME/rtems/6 --rtems-bsps=arm/xilinx_zynq_a9_qemu
./waf
```

**Key Points**

- Set `CONFIGURE_MAXIMUM_*` limits explicitly and check every `rtems_status_code`.
- The Rate Monotonic Manager gives per-period statistics through `rtems_rate_monotonic_get_statistics`, which can validate WCET assumptions on target hardware.
- Prefer the Classic API for deterministic, embedded-style designs and the POSIX API where portability with Linux/QNX code matters.

---

### 9. Cross-RTOS Comparison

| Attribute | FreeRTOS | Zephyr | QNX Neutrino | VxWorks | RTEMS |
| --- | --- | --- | --- | --- | --- |
| Kernel model | Library (monolithic) | Library with optional userspace | Microkernel | Monolithic kernel plus RTPs | Library (monolithic) |
| License | MIT | Apache 2.0 | Commercial | Commercial | Mostly BSD-2-Clause |
| Typical target | Small to mid MCUs | MCUs to small SoCs | Application processors (Arm, x86) | MCUs to multicore SoCs | MCUs to multicore SoCs, radiation-hardened parts |
| MMU process isolation | No (optional MPU) | Optional memory domains and userspace | Yes (core design) | Yes (RTPs) | Limited. Typically no MMU-based process model. |
| POSIX support | Partial via add-on layers | POSIX subset (`CONFIG_POSIX_API`) | Extensive | Extensive (PSE52-class in VxWorks 7 [verify]) | PSE51-oriented profile |
| Native IPC | Queues, notifications, buffers | Queues, FIFO, pipes, `k_poll` | Message passing, pulses | Message queues, sockets | Classic message queues, events |
| Priority inversion control | Inheritance on mutexes | Inheritance on `k_mutex` | Inheritance across messages and mutexes | Inheritance via `SEM_INVERSION_SAFE` | Inheritance and ceiling |
| Scheduling extras | Time slicing | EDF ties, timeslicing, SMP | Sporadic, APS | POSIX policies, SMP, ARINC 653 (VxWorks 653) | EDF, CBS, SMP schedulers |
| Networking | Add-on (FreeRTOS+TCP, lwIP) | In-tree IP, BLE, CAN, USB | Native stack (io-sock) | Integrated stack | libbsd (FreeBSD-derived) |
| Certification path | SafeRTOS relative, community efforts | Safety working group [status varies] | QNX OS for Safety | Cert editions and 653 | Qualification efforts within the ecosystem [verify] |
| Configuration | `FreeRTOSConfig.h` | Kconfig and devicetree | Build files and startup scripts | VSB/VIP | `CONFIGURE_*` macros |

**Object mapping across systems**

| Concept | FreeRTOS | Zephyr | QNX | VxWorks | RTEMS |
| --- | --- | --- | --- | --- | --- |
| Task | `xTaskCreate` | `k_thread_create` / `K_THREAD_DEFINE` | `pthread_create`, `spawn` | `taskSpawn` | `rtems_task_create` |
| Queue | `xQueueCreate` | `k_msgq` | `mq_open`, `MsgSend` | `msgQCreate` | `rtems_message_queue_create` |
| Binary sem | `xSemaphoreCreateBinary` | `k_sem` | `sem_init`, pulses | `semBCreate` | `rtems_semaphore_create` |
| Mutex with PI | `xSemaphoreCreateMutex` | `k_mutex` | `PTHREAD_PRIO_INHERIT` mutex | `semMCreate` + `SEM_INVERSION_SAFE` | `RTEMS_INHERIT_PRIORITY` |
| Event flags | `xEventGroupCreate` | `k_event` | Pulses, condvars | `eventLib` | `rtems_event_send` |
| Timer | `xTimerCreate` | `k_timer` | `timer_create` | `wdCreate`, POSIX timers | `rtems_timer_create` |
| Periodic | `vTaskDelayUntil` | `k_timer` + `k_sem`, `k_work_delayable` | Timer plus pulse | `wdStart` re-arm, POSIX timer | Rate monotonic |

---

### 10. Robotics and Automation System Design

#### 10.1 Typical Hybrid Architecture

Modern robots partition work by timing criticality:

- **Microcontroller layer (FreeRTOS or Zephyr):** motor drive (current loops at tens of kHz, often ISR-driven), encoder decoding, joint position/velocity loops (about 1 kHz), safety monitoring.
- **Application processor layer (QNX, VxWorks, or Linux with PREEMPT_RT):** trajectory generation, kinematics, fieldbus master (for example EtherCAT), perception, planning, and ROS 2 nodes.
- **Bridge:** CAN/CAN FD, EtherCAT, SPI, UART, or **micro-ROS** (ROS 2 client library for microcontrollers, with FreeRTOS, Zephyr, and other RTOS ports).

```mermaid
flowchart LR
    subgraph HL["Application processor: QNX or VxWorks or Linux PREEMPT_RT with ROS 2"]
        P["Perception"] --> PL["Motion planning"]
        PL --> TC["ros2_control controller manager"]
    end
    subgraph LL["Real-time MCU: FreeRTOS or Zephyr"]
        CL["Joint control loop 1 kHz"] --> FOC["Current loop ISR 20 kHz"]
        SAFE["Safety watchdog task"]
    end
    TC -- "EtherCAT or CAN FD or micro-ROS over UART" --> CL
    FOC --> DRV["Motor driver and encoder"]
    DRV --> FOC
    SAFE --> DRV
```

#### 10.2 Design Rules for Deterministic Control Software

1. **Rank tasks by deadline and criticality**, then assign priorities (rate-monotonic as a starting point) and verify with response-time analysis, including blocking terms.
2. **Give safety supervision a path independent of the main control task** (separate task or hardware watchdog kicked only when all monitored tasks report health).
3. **Allocate all memory at initialization.** After startup, avoid `malloc`/`free` on real-time paths.
4. **Bound every wait.** Use finite timeouts on queues, mutexes, and semaphores, and define a safe-state action for each timeout.
5. **Keep ISRs minimal** and defer processing to tasks.
6. **Isolate non-real-time work.** Logging, networking, and UI belong in low-priority tasks or lower-criticality partitions or processes.
7. **Use monotonic clocks and absolute-time periodic waits** (`vTaskDelayUntil`, `TIMER_ABSTIME`, rate monotonic periods) to avoid cumulative drift.
8. **Prevent starvation by design.** A high-priority task must block or delay each cycle; a busy-wait high-priority loop starves lower priorities on a strictly priority-scheduled kernel.
9. **Use hardware protection.** Enable MPU/MMU where the RTOS supports it so that low-criticality faults cannot corrupt control state.
10. **Instrument from day one.** Track periodic jitter, deadline misses, stack high-water marks, and CPU load.

---

### 11. Measuring Real-Time Behavior

#### 11.1 Methods

| Method | What it measures | Notes |
| --- | --- | --- |
| GPIO toggle plus logic analyzer or oscilloscope | End-to-end latency and jitter, including hardware effects | Least intrusive, an independent time reference |
| Cycle counter (Cortex-M DWT `CYCCNT`) | Fine-grained execution and latency timing | Not present on Cortex-M0/M0+. On Cortex-M7 the counter may need unlock steps. |
| RTOS tracing (Tracealyzer, SystemView, Zephyr tracing subsystem, QNX System Profiler, VxWorks System Viewer) | Scheduling timeline, blocking, preemption | Adds overhead. Confirm tracing does not perturb timing beyond tolerance. |
| Built-in statistics (RTEMS Rate Monotonic, FreeRTOS run-time stats, Zephyr thread analyzer) | Execution and period statistics | Resolution depends on the configured time base |
| Stress testing | Behavior under worst-case load | Load CPU, memory bus, DMA, and interrupts concurrently while measuring |

#### 11.2 Example: Cycle-Counter Jitter Probe (Cortex-M)

```c
#include "stm32f4xx.h"   /* provides CoreDebug and DWT definitions */

typedef struct {
    uint32_t last;
    uint32_t max_dev;
    uint32_t min_dev;
} JitterProbe_t;

static inline void dwt_init(void)
{
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
    DWT->CYCCNT = 0;
    DWT->CTRL |= DWT_CTRL_CYCCNTENA_Msk;
}

/* Call once per periodic activation. expected_cycles = f_cpu * period_seconds */
static void jitter_sample(JitterProbe_t *p, uint32_t expected_cycles)
{
    uint32_t now   = DWT->CYCCNT;
    uint32_t delta = now - p->last;              /* unsigned subtraction is wrap-safe */
    p->last = now;

    uint32_t dev = (delta > expected_cycles) ? (delta - expected_cycles)
                                             : (expected_cycles - delta);
    if (dev > p->max_dev) { p->max_dev = dev; }
    if (dev < p->min_dev) { p->min_dev = dev; }
}
```

Report the maximum observed deviation over long runs (hours, under load). A short test with typical load does not establish a worst-case bound. Measured maxima are evidence, not proof.

---

### 12. Selecting an RTOS

```mermaid
flowchart TD
    A["Define timing, safety, hardware, and licensing requirements"] --> B{"Need MMU-isolated processes, POSIX, or rich OS services?"}
    B -- "No" --> C{"Priority: smallest footprint or richest built-in ecosystem?"}
    C -- "Smallest footprint and simplest kernel" --> D["FreeRTOS"]
    C -- "Rich drivers, connectivity, hardware portability" --> E["Zephyr"]
    B -- "Yes" --> F{"Formal certification and commercial support required?"}
    F -- "Yes" --> G["QNX or VxWorks"]
    F -- "No, open source preferred" --> H{"Space or research heritage, static configuration?"}
    H -- "Yes" --> I["RTEMS"]
    H -- "No" --> J["Zephyr with userspace, or Linux PREEMPT_RT"]
```

**Decision factors**

| Factor | Questions to answer |
| --- | --- |
| Timing | Worst-case latency budget, tick resolution, jitter tolerance |
| Hardware | MCU or MPU class, MMU presence, core count, vendor BSP availability |
| Isolation | Must a fault in one component be contained? |
| Safety and certification | Target standard (IEC 61508, ISO 26262, DO-178C, IEC 62304, ISO 13849), qualification kit availability |
| Ecosystem | Networking, fieldbus, filesystems, middleware, ROS 2 integration |
| Licensing and cost | Royalty terms, source access, long-term support commitments |
| Team skills | Existing POSIX experience, toolchain familiarity |
| Longevity | Product lifecycle (multi-decade lifespans favor long-term-supported platforms) |

---

### 13. Safety and Certification Context

Robotics and automation products often fall under functional safety standards:

| Standard | Domain |
| --- | --- |
| IEC 61508 | General functional safety (SIL 1 to 4) |
| ISO 13849 / IEC 62061 | Machinery safety (including industrial robots) |
| ISO 10218 / ISO/TS 15066 | Industrial and collaborative robot safety |
| ISO 26262 | Automotive (ASIL A to D) |
| DO-178C | Airborne software |
| IEC 62304 | Medical device software |

Practical implications:

- An RTOS chosen for a safety function should provide **evidence** (certificates, safety manuals, qualification kits) for the specific version, configuration, and hardware you ship. A generic claim that an RTOS "supports" a standard is not sufficient.
- **Freedom from interference** requires spatial isolation (MPU/MMU), temporal isolation (budgets, partitions, sporadic servers), and monitored communication.
- Use certified or qualified toolchains where required, and keep the RTOS configuration minimal to reduce verification scope.

---

### 14. Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Hard fault or scheduler corruption on FreeRTOS after an interrupt | Non-`FromISR` API called from ISR, or ISR priority higher than `configMAX_SYSCALL_INTERRUPT_PRIORITY` | Use `FromISR` variants and correct NVIC priority values |
| Control loop stalls while lower tasks run | Binary semaphore used as mutex (no inheritance), leading to priority inversion | Use inheritance mutexes and shorten critical sections |
| Starvation of low-priority tasks | High-priority task busy-waits or never blocks | Block on events or timers each cycle |
| Random crashes after long runtime | Stack overflow or heap fragmentation | Stack watermarks, overflow hooks, static allocation |
| Periodic jitter about equal to one tick | Timing derived from tick with coarse resolution | Hardware timer ISR notifying a task, or a higher tick rate |
| Zephyr thread never preempted | Negative (cooperative) priority chosen unintentionally | Use non-negative priorities unless cooperative behavior is intended |
| Zephyr logging causes overflow | Insufficient stack for logging or deferred mode misconfigured | Increase stack, configure log mode and buffers |
| QNX loop shows occasional multi-millisecond stalls | Page faults or low-priority server thread handling a high-priority client | `mlockall`, tune server priorities and thread pools |
| VxWorks floating-point values corrupt across tasks | Task spawned without `VX_FP_TASK` | Set `VX_FP_TASK` on tasks using the FPU |
| RTEMS object creation fails | `CONFIGURE_MAXIMUM_*` too small | Increase limits and check status codes |
| Unexpected deadline misses only under load | DMA, cache, or bus contention not covered by the timing model | Measure on target under worst-case load and include interference in analysis |

---

### 15. Hands-On Exercises

1. **Priority inversion demo:** Implement three tasks (high, medium, low) sharing a resource on FreeRTOS or Zephyr. First use a binary semaphore and observe the inversion in a trace, then switch to an inheritance mutex and compare the high-priority task's latency.
2. **Schedulability analysis:** Take five periodic tasks from a robot arm (current loop, position loop, safety monitor, trajectory interpolator, telemetry). Compute utilization, apply the RM bound, then run response-time analysis with blocking terms. Verify with a target measurement.
3. **Jitter comparison:** Toggle a GPIO from a 1 kHz periodic task and record jitter on an oscilloscope under idle and heavy interrupt load. Repeat with `vTaskDelayUntil` versus a hardware-timer-triggered notification.
4. **QNX resource manager:** Write a resource manager exposing `/dev/motor0` with `devctl` commands, and measure round-trip latency from a client at different priorities.
5. **RTEMS rate monotonic:** Run two rate-monotonic tasks with intentionally overrunning execution time and use `rtems_rate_monotonic_get_statistics` to detect deadline misses.
6. **Zephyr userspace:** Convert a control thread to a user-mode thread with a memory domain and verify that an out-of-bounds write triggers a contained fault.

---

**Conclusion**

RTOS selection and use is fundamentally about predictable timing and controlled interaction between concurrent activities. FreeRTOS and Zephyr occupy the microcontroller space (FreeRTOS for minimal, widely ported kernels and Zephyr for a broader, configuration-driven ecosystem with strong hardware support). QNX and VxWorks serve higher-assurance, MMU-protected, commercially supported systems, and RTEMS serves open-source, statically configured systems with strong aerospace heritage and built-in rate-monotonic tooling. The RTOS supplies the mechanisms (priorities, inheritance, timers, isolation), but correct real-time behavior still depends on analysis (utilization and response-time), disciplined design (bounded waits, deferred interrupt work, static allocation), and measurement on target hardware under worst-case load.

**Related Topics**

- Worst-Case Execution Time (WCET) analysis and measurement-based timing
- Mixed-criticality scheduling and time/space partitioning (ARINC 653, hypervisors)
- Linux `PREEMPT_RT`, Xenomai, and co-kernel real-time approaches
- ROS 2 real-time executors and micro-ROS
- EtherCAT, CAN FD, and Time-Sensitive Networking (TSN) for deterministic communication
- Priority ceiling protocols and multicore locking (MSRP, MrsP)
- Hardware-in-the-loop (HIL) testing and real-time simulation
- Functional safety software architectures (watchdogs, monitors, safe states, redundancy)
- Real-time tracing and profiling toolchains
- Bootloaders, secure boot, and OTA update strategies for RTOS-based robots
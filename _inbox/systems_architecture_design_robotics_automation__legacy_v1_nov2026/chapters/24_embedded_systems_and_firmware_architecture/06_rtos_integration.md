## RTOS Integration


### Scope and Architectural Role

A **real-time operating system (RTOS)** provides deterministic scheduling, inter-task communication, and timing services on top of a microcontroller. In robotics and automation firmware, it lets independent concerns (current loops, estimation, communications, supervision) run as separate tasks with bounded, analyzable timing, instead of being interleaved by hand in a super-loop.

**Integration** is the work of fitting an RTOS into the rest of the firmware architecture: porting it to the core, wiring interrupts to the kernel, assigning priorities, sizing stacks, choosing communication primitives, configuring the kernel, and verifying that timing holds under load.

**Key Points**

- "Real-time" means *bounded, predictable response*, not "fast." An RTOS is chosen for deterministic worst-case behavior.
- The RTOS owns *task scheduling*. Interrupt handlers still own *hardware acknowledgment*. The boundary between the two (ISR-to-task handoff) is the most error-prone part of integration.
- Priority assignment, stack sizing, and shared-resource protocol choice determine schedulability. They must be derived from analysis and verified by measurement.
- Hard-deadline paths (current control, safety reactions) are frequently kept in hardware or high-priority ISRs *outside* RTOS control, with the RTOS handling everything with looser deadlines.
- Kernel configuration, port layer, and interrupt priority setup are device-specific. Verify them against the kernel version and the target's reference manual.

### Foundational Concepts

- **Task (thread):** an independent unit of execution with its own stack and saved context, scheduled by the kernel.
- **Scheduler:** selects which ready task runs. Most embedded RTOSes use **fixed-priority preemptive** scheduling, optionally with round-robin time slicing among equal-priority tasks.
- **Context switch:** saving one task's CPU state and restoring another's. On Cortex-M it is typically performed in the `PendSV` exception, with `SVC` used to start the first task and `SysTick` (or another timer) supplying the tick.
- **Tick:** a periodic timer interrupt that advances kernel time and unblocks timed-out tasks. **Tickless idle** suppresses the tick during idle periods to save power.
- **Task states:** *Running*, *Ready*, *Blocked* (waiting for time or an object), *Suspended*.
- **Determinism:** the property that scheduling latency and execution time have a known upper bound.
- **Priority inversion:** a high-priority task is delayed by a lower-priority task holding a shared resource, aggravated when a medium-priority task preempts the holder.
- **Kernel object:** a queue, semaphore, mutex, event group, timer, or similar construct managed by the RTOS.

### RTOS Landscape

| RTOS | Character | Typical robotics use |
| --- | --- | --- |
| **FreeRTOS** | Small, widely ported, MIT-licensed kernel; broad ecosystem; also AWS-maintained distributions | General microcontroller firmware, micro-ROS targets |
| **Zephyr** | Full RTOS framework with devicetree, Kconfig, drivers, networking, and subsystems | Larger projects wanting a unified HAL and build system |
| **ThreadX (Eclipse ThreadX)** | Compact, deterministic kernel with safety-certification heritage | Products requiring certified or certifiable kernels (verify the current certificate scope and licensing) |
| **RTEMS** | POSIX-oriented, used in space and high-reliability systems | Higher-end processors, SMP |
| **NuttX** | POSIX/ANSI-like API, Unix-style structure | PX4 autopilot stack and POSIX-style porting |
| **Mbed OS, RT-Thread, embOS, SafeRTOS, QNX** | Various commercial and open options | Verify the current maintenance status and licensing of each before selection |
| **CMSIS-RTOS2** | Standard API layer (not a kernel) over FreeRTOS, RTX, and others | Portability across kernels on Arm Cortex-M |

Selection criteria: certification needs, memory footprint, available drivers and protocol stacks, toolchain and debug support, licensing, long-term maintenance, and team familiarity. Version-specific behavior (API names, configuration options) differs between releases and should be confirmed in the documentation of the version in use.

### Integration Architecture

```mermaid
flowchart TD
    subgraph HW["Hardware"]
        TIM["Timers / PWM"]
        PER["Peripherals + DMA"]
        SAFE["Hardware safety: break input, STO, watchdog"]
    end
    subgraph ISRL["Interrupt Layer"]
        HP["Zero-latency ISRs (above kernel priority): current loop, e-stop"]
        KI["Kernel-aware ISRs (at or below max syscall priority): DMA done, UART idle, GPIO"]
    end
    subgraph KRN["RTOS Kernel"]
        SCH["Scheduler + tick"]
        IPC["Queues, semaphores, notifications, event groups, mutexes"]
        SWT["Software timers"]
    end
    subgraph TASKS["Tasks"]
        T1["Control task (high priority)"]
        T2["Estimation / sensor fusion"]
        T3["Comms task (CAN, UART, network)"]
        T4["Supervisor / state machine"]
        T5["Logging / housekeeping (low priority)"]
        IDLE["Idle task / hooks"]
    end
    HW --> ISRL
    HP -. "no kernel calls" .-> HW
    KI -- "FromISR APIs" --> IPC
    IPC --> SCH
    SCH --> TASKS
    SAFE -. "independent of kernel" .-> HW
```

Core principles:

1. **Layering:** application code reaches the kernel through an OS abstraction layer (OSAL) or a standard API such as CMSIS-RTOS2, so it can be tested on a host and ported to another kernel.
2. **Two interrupt classes:** interrupts that never call the kernel (highest priority, minimal latency) and interrupts that do (bounded by the kernel's maximum system-call priority).
3. **Hardware safety is kernel-independent:** protection must survive a crashed scheduler.
4. **Event-driven tasks:** tasks block on kernel objects and are woken by ISRs or other tasks, with no polling and no busy-wait.

### Porting and Kernel Configuration

#### Port Layer Responsibilities

A port provides the processor- and compiler-specific pieces: context save/restore, tick setup, critical-section macros, first-task launch, and stack initialization. On Cortex-M, the port uses `SVC`, `PendSV`, and `SysTick` handlers, and the vector table must route those exceptions to the kernel's handlers.

```c
/* FreeRTOSConfig.h excerpt (Cortex-M4F, illustrative values; verify option names per kernel version) */
#define configUSE_PREEMPTION                      1
#define configCPU_CLOCK_HZ                        (SystemCoreClock)
#define configTICK_RATE_HZ                        1000
#define configMAX_PRIORITIES                      8
#define configMINIMAL_STACK_SIZE                  128          /* in words */
#define configTOTAL_HEAP_SIZE                     (24 * 1024)
#define configUSE_MUTEXES                         1
#define configUSE_RECURSIVE_MUTEXES               0
#define configUSE_TASK_NOTIFICATIONS              1
#define configCHECK_FOR_STACK_OVERFLOW            2
#define configUSE_MALLOC_FAILED_HOOK              1
#define configASSERT(x)                           do { if (!(x)) fault_assert(__FILE__, __LINE__); } while (0)

/* Cortex-M interrupt priorities: lower numeric value = higher urgency */
#define configPRIO_BITS                           __NVIC_PRIO_BITS
#define configLIBRARY_LOWEST_INTERRUPT_PRIORITY   ((1U << configPRIO_BITS) - 1U)
#define configLIBRARY_MAX_SYSCALL_INTERRUPT_PRIORITY  3
#define configKERNEL_INTERRUPT_PRIORITY           (configLIBRARY_LOWEST_INTERRUPT_PRIORITY << (8 - configPRIO_BITS))
#define configMAX_SYSCALL_INTERRUPT_PRIORITY      (configLIBRARY_MAX_SYSCALL_INTERRUPT_PRIORITY << (8 - configPRIO_BITS))
```

Critical configuration decisions:

| Setting | Guidance |
| --- | --- |
| **Tick rate** | 1 kHz is a common default. Higher rates improve timing granularity but raise overhead: tick overhead scales linearly with rate. Use hardware timers, not the tick, for sub-millisecond timing |
| **Preemption** | Preemptive for mixed-deadline systems. Cooperative only for very simple designs |
| **Time slicing** | Disable when equal-priority tasks should run to block, if determinism matters more than fairness |
| **Memory allocation scheme** | For high-reliability systems, prefer static allocation (static task/queue creation) so that heap exhaustion cannot occur at run time |
| **Stack overflow checking** | Enable (method 2 in FreeRTOS checks a pattern fill). Pair with MPU guards where available |
| **Assertions and hooks** | Route assertions and malloc-failure hooks to the fault manager and safe-state logic |
| **Interrupt priority grouping** | All bits as preemption priority (no sub-priority bits), which is what Cortex-M kernel ports typically assume |

#### Cortex-M Interrupt Priority Rules (Kernel-Aware vs Zero-Latency)

```mermaid
flowchart LR
    A["Priority 0-2: Zero-latency ISRs. MUST NOT call any kernel API. Never masked by the kernel's critical sections"]
    B["Priority 3 (max syscall): Highest priority allowed to call FromISR APIs"]
    C["Priority 4-14: Kernel-aware ISRs. May call FromISR APIs"]
    D["Priority 15: PendSV and SysTick, lowest priority"]
    A --> B --> C --> D
```

- The kernel masks interrupts in its critical sections by raising `BASEPRI` to the max-syscall priority, not by disabling all interrupts. ISRs numerically lower than that threshold (higher urgency) are *not* masked, so they keep their latency, but they must never call kernel functions.
- An ISR that calls a `...FromISR` function at a priority numerically *lower* than the max-syscall value can corrupt kernel data structures. Enabling `configASSERT` in the port catches many such mistakes at run time.
- `PendSV` and `SysTick` run at the lowest priority so that context switches never delay any other interrupt.

#### Memory Model and Linker Considerations

- **Static vs dynamic kernel objects:** static creation APIs take caller-provided buffers, so total RAM is known at link time.
- **Heap schemes:** if a heap is used, prefer one that never fragments (allocation-only schemes) for objects created once at boot, and avoid creating and deleting objects at run time in long-lived systems.
- **Stacks:** each task has a private stack. The ISR/exception stack is a separate main stack (MSP) on Cortex-M.
- **Placement:** time-critical task code and DMA buffers may belong in specific memory regions. Define sections in the linker script and verify DMA-reachability and cache attributes on devices with caches.

### Task Design

#### Decomposition Principles

| Principle | Guidance |
| --- | --- |
| **One task per independent timing or blocking concern** | A periodic control loop, a blocking comms receiver, a supervisor state machine |
| **Group by rate and deadline** | Fast, hard-deadline work in the highest-priority tasks, with background work lower |
| **Minimize task count** | Each task costs stack RAM and scheduling overhead. Merge tasks that share timing and data |
| **Avoid tasks as "functions"** | Do not create a task just to run a function once. Use a software timer callback or a call |
| **Block, do not poll** | Tasks should wait on a queue, notification, event group, or delay-until |
| **Own resources** | A resource (peripheral, bus) is owned by one task (a *gatekeeper*) and accessed via messages, avoiding shared-resource locking |

#### Periodic Task Pattern (Drift-Free)

```c
void control_task(void *arg)
{
    TickType_t last_wake = xTaskGetTickCount();
    const TickType_t period = pdMS_TO_TICKS(2);          /* 500 Hz */

    for (;;) {
        vTaskDelayUntil(&last_wake, period);             /* fixed phase, no cumulative drift */
        uint32_t t0 = DWT->CYCCNT;

        control_step();                                  /* bounded work */

        uint32_t cycles = DWT->CYCCNT - t0;
        if (cycles > g_wcet_cycles) g_wcet_cycles = cycles;   /* track worst-case */
    }
}
```

`vTaskDelayUntil` measures from the previous wake time and so avoids drift. `vTaskDelay` measures from the current time and accumulates drift. Tick-based delays have a resolution of one tick. For higher-rate loops, trigger the task from a hardware timer through a task notification.

#### Event-Driven Task Pattern (ISR to Task Notification)

```c
static TaskHandle_t g_imu_task;

void EXTI9_5_IRQHandler(void)                 /* priority numerically >= max syscall priority */
{
    BaseType_t woken = pdFALSE;
    EXTI->PR = EXTI_PR_PR7;                   /* clear flag */
    vTaskNotifyGiveFromISR(g_imu_task, &woken);
    portYIELD_FROM_ISR(woken);                /* switch immediately if a higher-priority task woke */
}

void imu_task(void *arg)
{
    for (;;) {
        ulTaskNotifyTake(pdTRUE, pdMS_TO_TICKS(20));   /* data-ready or timeout */
        if (/* notified */ true) imu_read_and_publish();
        else                      imu_timeout_fault();
    }
}
```

Direct-to-task notifications are lighter than queues or binary semaphores for one-to-one signalling [Inference: the exact savings depend on kernel version and port, so measure]. Always give a blocked-wait a timeout where a missing event indicates a fault.

#### Task Priority Assignment

**Rate-monotonic (RM)** assignment gives higher priority to shorter periods. For $n$ independent periodic tasks with execution time $C_i$ and period $T_i$, the Liu and Layland sufficient schedulability bound is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n}-1\right)$$

The bound tends to $\ln 2 \approx 0.693$ as $n \to \infty$. It is sufficient but not necessary, so exceeding it does not prove failure. Use **response-time analysis** for a definitive check. The worst-case response time $R_i$ of task $i$, with blocking time $B_i$ and the set $hp(i)$ of higher-priority tasks, is the smallest fixed point of:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

The task meets its deadline if $R_i \le D_i$. $C_j$ must include kernel overhead (context switches, tick processing) and time stolen by interrupts, so include ISR execution as additional high-priority "tasks" in the analysis.

**Example priority table (illustrative):**

| Task | Priority (higher = more urgent) | Period / trigger | Notes |
| --- | --- | --- | --- |
| `ctrl_vel` (velocity/position loop) | 6 | 1 ms periodic | Hard-ish deadline, bounded work |
| `imu` | 5 | Data-ready, about 400 Hz | Event-driven |
| `estimator` | 4 | 5 ms periodic | Sensor fusion |
| `comms_can` | 3 | RX event | Parses frames, forwards events |
| `supervisor` | 3 | Events + 10 ms tick | State machine, fault management |
| `log` | 1 | Background | Never blocks higher tasks |
| Idle | 0 | n/a | Runs hooks, enters low power |

#### Priority Assignment Pitfalls

- **Too many priority levels** complicate analysis. Four to eight is common.
- **Equal priorities** invoke round-robin time slicing, which makes timing less predictable unless intended.
- **CPU-bound background task at high priority** starves the rest. Verify with a runtime-statistics view.
- **Idle-task starvation** prevents low-power entry and housekeeping (such as freeing deleted-task memory in some kernels).

### Inter-Task Communication and Synchronization

| Primitive | Semantics | Best use | Cautions |
| --- | --- | --- | --- |
| **Task notification** | One-to-one lightweight signal or value | ISR-to-task wakeups | One receiver per task. Some kernels limit it to a single pending value per notification index |
| **Binary semaphore** | Signal (event) | Event synchronization | No ownership, so no priority inheritance |
| **Counting semaphore** | Counts events or resources | Resource pools, event counting | Can lose count on overflow |
| **Mutex** | Mutual exclusion with ownership and (usually) priority inheritance | Protecting shared resources | Never from an ISR. Hold briefly. Avoid nested locks |
| **Queue** | Copies fixed-size messages, FIFO | Passing data and commands between tasks | Size and item width fixed at creation. Define overflow policy |
| **Stream/message buffer** | Variable-length byte stream (single writer, single reader) | UART/DMA byte streams into parser task | Single producer and single consumer only |
| **Event group / flags** | Bitmask synchronization | Waiting for combinations of conditions | Bit width is kernel-specific. Avoid use from ISRs where the kernel defers the work |
| **Software timer** | Callback after delay or period | Timeouts and watchdog-style supervision | Callback runs in the timer service task. Must not block |
| **Mailbox / overwrite queue** | Latest-value semantics | Sensor snapshot publishing | Use when consumers need the freshest value, not history |

#### Choosing Between Shared Memory and Messages

- **Messages (queues)** keep ownership clear and avoid locks. Prefer them for commands and events.
- **Shared data with a mutex** suits state read by many tasks, with brief critical sections.
- **Lock-free single-writer snapshot** (sequence counter or double buffer) suits high-rate sensor data read by a higher-priority consumer that must never block.

```c
/* Single-writer seqlock snapshot for multi-field state */
typedef struct { float pos, vel, cur; } joint_state_t;
static volatile uint32_t g_seq;
static joint_state_t     g_state;

void publish_state(const joint_state_t *s)       /* single writer */
{
    g_seq++;  __DMB();                           /* odd = write in progress */
    g_state = *s;
    __DMB();  g_seq++;                           /* even = stable */
}

bool read_state(joint_state_t *out)              /* any reader, non-blocking, bounded retry */
{
    for (int i = 0; i < 4; i++) {
        uint32_t s0 = g_seq;
        if (s0 & 1U) continue;
        __DMB();
        *out = g_state;
        __DMB();
        if (s0 == g_seq) return true;
    }
    return false;                                /* caller handles staleness */
}
```

A reader running at higher priority than the writer can spin on an odd sequence number only for the bounded retry count shown here, so the retry limit and the "stale" fallback are essential. Sequence-counter correctness depends on the single-writer assumption and on the memory-ordering behavior of the target, so validate on hardware.

#### Gatekeeper Pattern for Shared Peripherals

One task owns a bus or output (for example the logging UART or an I²C bus), and all other tasks send it request messages. This removes mutexes and their priority-inversion hazards from the shared peripheral path and serializes access by construction.

```c
typedef struct { uint8_t dev_addr; uint8_t reg; uint8_t len; uint8_t data[16]; TaskHandle_t reply_to; } i2c_req_t;
static QueueHandle_t g_i2c_q;

void i2c_gatekeeper(void *arg)
{
    i2c_req_t r;
    for (;;) {
        if (xQueueReceive(g_i2c_q, &r, portMAX_DELAY) == pdTRUE) {
            hal_status_t st = i2c_do_transfer(&r, 5);          /* bounded timeout */
            if (r.reply_to) xTaskNotify(r.reply_to, (uint32_t)st, eSetValueWithOverwrite);
        }
    }
}
```

### Priority Inversion and Resource Protocols

**The scenario:** low-priority task L holds a mutex. High-priority task H blocks on it. Medium-priority task M (not using the mutex) preempts L. H is delayed for as long as M runs, which is unbounded in principle.

```mermaid
sequenceDiagram
    participant L as Task L (low)
    participant M as Task M (medium)
    participant H as Task H (high)
    L->>L: take mutex
    H->>H: becomes ready, preempts L
    H->>L: attempts mutex, blocks
    M->>M: becomes ready, preempts L
    Note over H,M: H waits on L, but M runs instead of L (unbounded inversion)
    Note over L,H: With priority inheritance, L runs at H's priority until it releases the mutex, so M cannot preempt it
```

| Protocol | Mechanism | Properties |
| --- | --- | --- |
| **Priority inheritance (PIP)** | Holder temporarily inherits the priority of the highest-priority waiter | Bounds inversion. Does not prevent deadlock. Commonly the default for RTOS mutexes |
| **Priority ceiling (PCP / ICPP)** | Each resource has a ceiling equal to the highest priority of any user. A task taking the resource runs at the ceiling | Prevents deadlock and chained blocking (a task is blocked at most once). Requires static knowledge of resource users. Availability is kernel-dependent |
| **Avoid sharing** | Gatekeeper tasks, message passing, lock-free structures | Removes the problem rather than managing it |

Practical rules: use **mutexes** (not binary semaphores) for mutual exclusion, hold locks for short bounded time, never block while holding a lock, avoid nested locking (or enforce a global lock ordering), and never take a mutex from an ISR. Priority inheritance in some kernels is one level deep only (the holder inherits from direct waiters), so verify the behavior for chained blocking.

With blocking, the blocking term $B_i$ in the response-time equation is bounded by the longest critical section of any lower-priority task that can block task $i$ (under PIP and PCP analysis, each with its own rules).

### ISR-to-Task Handoff and Deferred Processing

Rules for integration with the interrupt layer:

1. **Keep ISRs short.** Acknowledge hardware, move or index data (ideally via DMA), and signal a task.
2. **Use only `...FromISR` variants** inside ISRs, and always pass and honor the "higher priority task woken" flag with a yield-from-ISR call.
3. **Respect the max syscall priority** (see the interrupt-priority diagram above).
4. **Do not use blocking calls** or time delays in an ISR.
5. **Defer heavy work** to a task. When the work must run in the timer-service context, use the kernel's deferred-function mechanism (for FreeRTOS, `xTimerPendFunctionCallFromISR`).
6. **Bound ISR rates.** A noisy or faulty signal that triggers an interrupt storm can starve all tasks. Use hardware filtering, rate limiters, or disable the source after a threshold and raise a fault.

**Example: DMA half/complete notification to a processing task**

```c
extern TaskHandle_t g_proc_task;
extern volatile uint8_t g_ready_half;            /* 0 = first half, 1 = second half */
extern volatile uint32_t g_overruns;

void DMA2_Stream0_IRQHandler(void)
{
    BaseType_t woken = pdFALSE;
    uint32_t isr = DMA2->LISR;

    if (isr & DMA_LISR_HTIF0) { DMA2->LIFCR = DMA_LIFCR_CHTIF0; g_ready_half = 0; }
    if (isr & DMA_LISR_TCIF0) { DMA2->LIFCR = DMA_LIFCR_CTCIF0; g_ready_half = 1; }

    /* Notification value as a bitmask lets the task detect missed halves */
    xTaskNotifyFromISR(g_proc_task, 1UL << g_ready_half, eSetBits, &woken);
    portYIELD_FROM_ISR(woken);
}

void proc_task(void *arg)
{
    for (;;) {
        uint32_t bits;
        xTaskNotifyWait(0, 0xFFFFFFFFU, &bits, portMAX_DELAY);
        if (bits == 0x3U) g_overruns++;           /* both halves pending: processing too slow */
        if (bits & 0x1U) process(&buf[0]);
        if (bits & 0x2U) process(&buf[HALF]);
    }
}
```

### Stack Sizing and Memory Safety

| Technique | Description |
| --- | --- |
| **Pattern fill + high-water mark** | The kernel fills new stacks with a known pattern and reports the minimum remaining space (`uxTaskGetStackHighWaterMark` in FreeRTOS). Measure under worst-case load |
| **Overflow hooks** | Kernel checks the stack guard at context switch. Overflow detection is *after the fact* and only catches overruns that reach the check points |
| **MPU stack guards** | A memory protection unit region at the stack bottom faults immediately on overflow. Kernel ports with MPU support (or Zephyr userspace) can isolate tasks |
| **Static analysis** | Compiler `-fstack-usage` plus call-graph tools estimate worst-case depth. Indirect calls and recursion limit precision |
| **Margin** | Leave measured margin (commonly tens of percent). Re-measure after every significant code change |

Stack budget per task includes: the task's own call depth, the context frame saved on interrupt entry (and FPU frame if the FPU is used), and the deepest nested ISR contribution on devices where ISRs run on the task stack (on Cortex-M with MSP/PSP split, ISRs use the main stack, which must be sized for all nested exceptions).

```c
#include <stdio.h>
void report_stacks(void)
{
    /* Illustrative diagnostics: pull high-water marks into telemetry */
    UBaseType_t ctrl_free = uxTaskGetStackHighWaterMark(g_ctrl_task);   /* words */
    telemetry_u32("stk.ctrl_min_free_words", (uint32_t)ctrl_free);
}
```

**FPU context:** on Cortex-M4F/M7, tasks that use floating point need the FPU context saved. Kernel ports handle this with lazy stacking. Tasks that never use the FPU should not be marked as FPU users (kernel-dependent), to save context-switch time and stack. Floating-point use inside ISRs adds exception-entry cost [Inference: magnitude is core- and configuration-specific, so measure].

### Timing, Tick, and Time Services

- **Tick granularity** limits `vTaskDelay`-class timing resolution. For finer control, use hardware timer interrupts or a timer-triggered notification.
- **Tickless idle** stops the periodic tick in idle for power saving. The kernel must be informed how long it slept so that time stays correct, and wake-up sources (RTC, LPTIM) must remain powered.
- **Time base for software:** expose a single monotonic microsecond counter (hardware timer) through the HAL for timestamps, independent of the tick.
- **Software timers** run callbacks in a dedicated timer-service task whose priority and queue depth are configuration parameters. A blocking or slow callback delays all other timers.
- **Wrap-safe arithmetic:** 32-bit tick counters wrap (about 49.7 days at 1 kHz). Compare using unsigned subtraction (`(uint32_t)(now - start) >= span`).

**Jitter sources to measure:**

| Source | Mitigation |
| --- | --- |
| Interrupt masking (kernel critical sections) | Keep kernel critical sections short. Keep time-critical ISRs above the kernel threshold |
| Higher-priority task or ISR activity | Response-time analysis and priority tuning |
| Tick quantization | Hardware-timer-triggered tasks |
| Flash wait states and cache misses | Place hot code in RAM/ITCM, lock cache lines (device-dependent) |
| Bus contention from DMA | Arbitration priorities, buffer placement |
| Scheduler and context-switch overhead | Reduce task count and unnecessary switches |

### Integration with Control Loops and Safety

#### Hard Real-Time Loops Alongside the Kernel

For the fastest loops (field-oriented control at kilohertz to tens of kilohertz), the common arrangement is:

- A **hardware timer** triggers ADC sampling by DMA or hardware trigger.
- An **ISR above the kernel threshold** runs the current loop, calls no kernel APIs, and communicates with tasks through lock-free single-word or seqlock-protected data.
- Tasks (velocity loop, supervisor) write setpoints and configuration through double-buffered structures that the ISR swaps in at a safe boundary.

This keeps the fast loop's jitter independent of kernel critical sections, at the cost of the ISR being outside the kernel's scheduling and debugging view. Account for its CPU use explicitly in the response-time analysis.

#### Supervisor, Watchdog, and Fault Containment

- A **supervisor task** receives liveness heartbeats from critical tasks and feeds the hardware watchdog only when all heartbeats arrive on time (each task increments a counter or sets an event-group bit each period).
- **Do not feed the watchdog from the idle task or a timer ISR**, because those continue to run even when critical tasks are stuck.
- A **fault manager** classifies faults (recoverable, degraded, safe-stop) and drives the system state machine. Kernel hooks (stack overflow, malloc failure, assertion) call into it.
- **Safe state on fatal errors:** the HardFault and assertion handlers should de-energize actuators through the lowest-level driver and not rely on the scheduler.
- **Hardware safety remains authoritative:** emergency stop, safe torque off, and break inputs work independent of the RTOS. Functional-safety certification (IEC 61508, ISO 13849) imposes process and architecture requirements beyond this reference, and a general-purpose kernel build is not automatically suitable for safety functions, so check the kernel's certification status where required.

```c
void supervisor_task(void *arg)
{
    const uint32_t ALL_ALIVE = (HB_CTRL | HB_IMU | HB_COMMS);
    for (;;) {
        EventBits_t bits = xEventGroupWaitBits(g_hb, ALL_ALIVE, pdTRUE, pdTRUE, pdMS_TO_TICKS(20));
        if ((bits & ALL_ALIVE) == ALL_ALIVE) {
            iwdg_refresh();                              /* all tasks reported in time */
        } else {
            fault_report(FAULT_TASK_STALL, (uint32_t)(~bits & ALL_ALIVE));
            /* do not refresh: allow reset, or enter safe stop first */
        }
    }
}
```

### Integration with Other Firmware Layers

| Layer | Integration guidance |
| --- | --- |
| **HAL / drivers** | Drivers expose blocking calls with timeouts built on kernel primitives, plus non-blocking calls with callbacks. Document ISR-safety and thread-safety of each function. Wrap RTOS calls in an OSAL |
| **Interrupt layer** | Use only `FromISR` APIs. Respect the max syscall priority. Keep zero-latency ISRs kernel-free |
| **State machines** | Run each state machine as an active object: a task with a private queue and run-to-completion dispatch. ISRs and other tasks post events |
| **DMA** | Notify tasks from half/complete interrupts. Define buffer ownership and cache maintenance |
| **Communication stacks** | Run protocol stacks in dedicated tasks with bounded queues. Size network buffers statically. Establish fault behavior on link loss |
| **Logging** | Route through a low-priority task and a ring buffer. Never log from time-critical ISRs |
| **Storage / OTA** | Flash erase can stall the bus for milliseconds on some devices. Schedule it so it cannot starve time-critical code or confirm the stall behavior in the device manual |
| **Power management** | Idle hook enters sleep (`WFI`). Tickless idle and peripheral clock gating coordinate with the kernel |

#### OSAL Sketch

```c
/* osal.h: thin portability layer used by drivers and services */
typedef struct osal_mutex osal_mutex_t;

osal_mutex_t *osal_mutex_create_static(void *storage);
int  osal_mutex_lock(osal_mutex_t *m, uint32_t timeout_ms);
void osal_mutex_unlock(osal_mutex_t *m);
int  osal_event_post_from_isr(void *obj, uint32_t bits);   /* returns yield-needed flag */
uint32_t osal_time_ms(void);
void osal_delay_until(uint32_t *last_ms, uint32_t period_ms);
```

Implement it once per kernel (FreeRTOS, Zephyr, CMSIS-RTOS2, POSIX for host tests). Application and driver code then compile unchanged on the host with a POSIX port for simulation and unit testing.

### Zephyr Integration Notes

Zephyr integrates the kernel, HAL, build system, and drivers in one framework [verify details against the installed Zephyr version]:

- **Threads** are defined statically with `K_THREAD_DEFINE` or created at run time. Priorities can be *cooperative* (negative) or *preemptible* (non-negative).
- **Kernel objects:** `k_msgq`, `k_sem`, `k_mutex` (priority inheritance), `k_event`, `k_poll`, work queues (`k_work`), and `k_timer`.
- **Devicetree and Kconfig** describe hardware and select features. Applications use devicetree aliases and driver APIs, not register addresses.
- **ISRs** use `IRQ_CONNECT` or devicetree-driven connection and may use zero-latency interrupts (`IRQ_ZERO_LATENCY`) on supporting architectures, which bypass kernel entry (they must not call kernel APIs).

```c
#include <zephyr/kernel.h>

K_MSGQ_DEFINE(cmd_q, sizeof(struct cmd), 16, 4);

void ctrl_thread(void *p1, void *p2, void *p3)
{
    int64_t next = k_uptime_get();
    for (;;) {
        next += 2;                                   /* 2 ms period */
        control_step();
        k_sleep(K_TIMEOUT_ABS_MS(next));             /* absolute wake time, drift-free */
    }
}
K_THREAD_DEFINE(ctrl, 1024, ctrl_thread, NULL, NULL, NULL, 2 /* priority */, 0, 0);
```

### Observability and Verification

| Technique | What it provides |
| --- | --- |
| **Runtime statistics** | Per-task CPU time and counts (kernel stats facilities) to detect starvation and unexpected load |
| **Trace tools (for example SEGGER SystemView, Percepio Tracealyzer, ETM/SWO trace)** | Timeline of tasks, ISRs, and kernel events for latency and inversion diagnosis |
| **GPIO toggling + logic analyzer** | Independent, low-intrusion measurement of task and ISR timing |
| **DWT cycle counter** | Cycle-accurate execution-time measurement on Cortex-M3 and above |
| **Stack watermark reports** | Measured stack margins in telemetry |
| **Assertions** (`configASSERT`) | Catch invalid priorities, ISR misuse, and API misuse early |
| **Host simulation (POSIX port)** | Logic testing of tasks and message flow without hardware |
| **Fault injection** | Stall a task, flood a queue, or hold a pin to verify watchdog and safe-state behavior |
| **Schedulability analysis** | Response-time analysis with measured WCETs and interrupt load |
| **Stress and soak tests** | Long-duration tests at worst-case load, covering tick-counter wrap and rare races |

**Output** (illustrative runtime-statistics excerpt)

```text
Task        Prio  CPU%   StackMinFree(words)
ctrl_vel     6    18.2   142
imu          5     6.1   210
estimator    4    21.5    96
comms_can    3     4.7   180
supervisor   3     0.9   220
log          1     3.3   310
IDLE         0    45.3    --
ISR load (fast current loop, measured via DWT): 24.0%
```

Values are illustrative. Measure on the target under worst-case load, and re-measure after every change.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Calling non-ISR API from an ISR | Random corruption, hard faults, assertion failures | Use `FromISR` variants only, and enable kernel assertions |
| ISR priority numerically below the max syscall threshold calling the kernel | Intermittent, hard-to-reproduce kernel corruption | Correct priority configuration and verify at start-up |
| Priority grouping with sub-priority bits | Kernel port misbehaves or asserts | All bits as preemption priority |
| Missing yield after `FromISR` wake | Wake-up delayed until the next tick | Pass the woken flag to yield-from-ISR |
| Binary semaphore used as mutex | Unbounded priority inversion | Use a mutex with priority inheritance |
| Blocking while holding a mutex | Latency spikes, deadlocks | Hold locks briefly. Never block inside |
| Stack overflow | Corrupted data, faults far from the cause | Size from measurement, enable overflow checks and MPU guards |
| `vTaskDelay` for periodic work | Cumulative drift | `vTaskDelayUntil` or hardware-timer-triggered notification |
| Busy-wait in a task | Starved lower-priority tasks, wasted power | Block on kernel objects |
| Task starvation by CPU-bound high-priority task | Lower tasks (and watchdog supervisor) never run | Priority analysis, runtime stats, time budgeting |
| Heap fragmentation or exhaustion | Allocation failures after long uptime | Static allocation, create objects only at init |
| Unbounded queues or ignoring send failures | Silent data loss | Bounded queues, handle and count failures |
| Software timer callback blocks | All timers delayed | Callbacks only post events and return |
| Watchdog fed from idle or timer context | Hung application not detected | Supervisor with per-task liveness |
| Kernel critical section too long | Jitter on kernel-aware interrupts | Shorten sections, move time-critical ISRs above the threshold |
| Interrupt storm | System appears hung, tasks never run | Hardware filtering, ISR rate limiting |
| Race on shared data without protection | Torn reads, rare glitches | Messages, mutexes, or single-writer lock-free structures |
| Using the tick as a precise time base | Timing error up to one tick | Hardware timer for fine timing |
| Mixing blocking driver calls and ISR context | Deadlock or crash | Document and assert execution context per function |
| Assuming the RTOS makes the system real-time | Deadlines missed under load | Measure WCET and verify schedulability |

### Design Checklist

- [ ] Kernel choice is justified by certification, footprint, ecosystem, and licensing requirements
- [ ] Tick rate, preemption, and allocation scheme are chosen deliberately and documented
- [ ] Interrupt priorities are partitioned into zero-latency and kernel-aware classes, and the boundary is asserted at start-up
- [ ] Each task has a documented purpose, priority, period or trigger, stack budget, and measured WCET
- [ ] Response-time analysis includes ISR load, kernel overhead, and blocking terms
- [ ] Every blocking wait has a timeout with defined fault behavior
- [ ] Shared resources use ownership (gatekeeper), mutexes with priority inheritance, or lock-free single-writer structures
- [ ] ISRs use only `FromISR` APIs and yield correctly
- [ ] Kernel objects are created statically or at initialization only
- [ ] Stack overflow detection and measured margins are in place
- [ ] The watchdog is fed by a supervisor that validates task liveness
- [ ] Hardware safety functions operate independently of the kernel
- [ ] An OSAL or standard API isolates the application from the kernel
- [ ] Trace, runtime statistics, and fault injection are part of the test plan
- [ ] Kernel and port versions are pinned and recorded

**Conclusion**

RTOS integration turns a set of peripherals and algorithms into a schedulable system. The kernel supplies preemptive priority scheduling and communication primitives, but determinism comes from the surrounding design: a clean split between kernel-free and kernel-aware interrupts, event-driven tasks with measured execution times, priorities validated by response-time analysis, ownership or inheritance protocols that bound blocking, bounded queues and statically sized memory, and a supervisor that proves liveness before feeding the watchdog. Hardware safety paths stay independent of the scheduler, and an abstraction layer keeps the application portable and testable on a host. Verified with trace tools, runtime statistics, and fault injection under worst-case load, this structure yields robotic firmware whose timing behavior is understood and defended, not assumed.

**Related Topics**

- Real-time scheduling theory (rate-monotonic, earliest-deadline-first, response-time and utilization analysis)
- Worst-case execution time (WCET) analysis and measurement-based timing
- Multicore and asymmetric multiprocessing (AMP/SMP) RTOS deployment
- Memory protection unit (MPU) task isolation and userspace models
- Zephyr devicetree, Kconfig, and driver model in depth
- micro-ROS and DDS-XRCE integration on RTOS targets
- Mixed-criticality systems and hypervisor-based partitioning
- Safety-certified kernels and IEC 61508 / ISO 13849 compliance workflows
- Low-power design with tickless idle and wake-source management
- Hardware-in-the-loop and host-simulation testing of RTOS-based firmware
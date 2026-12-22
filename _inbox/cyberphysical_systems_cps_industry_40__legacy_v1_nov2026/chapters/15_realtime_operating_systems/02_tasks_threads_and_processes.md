## Tasks, Threads, and Processes


A **Cyber-Physical System (CPS)** couples computation with physical processes through sensors and actuators, and **Industry 4.0** applies that coupling to connected, automated manufacturing. A **Real-Time Operating System (RTOS)** is a kernel built to give bounded, analyzable timing to the work it schedules. That work is organized into schedulable units of execution called **tasks**, **threads**, and **processes**. The three terms overlap in everyday use, but they differ in memory ownership, isolation, and cost. Choosing the right abstraction determines how a CPS node splits sensing, control, and communication, and how well a fault in one function is contained.

### Terminology and Core Definitions

**Key Points**

- A **thread** is the smallest unit of execution the scheduler dispatches. It has its own program counter, register set, and stack.
- A **process** is a container that owns an address space and resources (file descriptors, memory mappings), and holds one or more threads.
- A **task** is the RTOS-native term for a schedulable unit of work. In many microcontroller RTOSes (for example FreeRTOS, VxWorks, and RTEMS Classic API) a task is effectively a thread running in a single shared address space. In control and automation contexts, "task" can also mean a *periodic job definition* in a PLC runtime.
- Vocabulary differs by product. Zephyr calls its schedulable unit a *thread*, FreeRTOS calls it a *task*, and POSIX systems have both *processes* and *threads*.

| Concept | Owns Own Stack | Owns Own Address Space | Typical RTOS Context |
| --- | --- | --- | --- |
| Task (flat RTOS) | Yes | No (shared with all tasks) | FreeRTOS, ThreadX, RTEMS, VxWorks (kernel mode) |
| Thread | Yes | No (shared within its process) | POSIX threads, Zephyr threads, QNX threads |
| Process | Yes (per thread) | Yes (with an MMU) | QNX, Linux with PREEMPT_RT, VxWorks RTPs |
| MPU-restricted task | Yes | Partially (MPU regions limit access) | FreeRTOS-MPU, Zephyr user mode |

A **Memory Management Unit (MMU)** provides virtual address translation, which is what makes full per-process address spaces possible. A **Memory Protection Unit (MPU)** is a simpler, lower-cost block found on many microcontrollers that enforces access permissions on a small number of physical-address regions but does not translate addresses.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" role="img" aria-label="Comparison of a flat RTOS task memory model with a process-based memory model">
<title>Task and Process Memory Models (svg_diagram)</title>
<rect x="0" y="0" width="780" height="400" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#12263a">Task and Process Memory Models (svg_diagram)</text>
<rect x="20" y="50" width="340" height="330" rx="8" fill="#f4f8fc" stroke="#2b5d8a" stroke-width="2" />
<text x="190" y="75" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#12263a">Flat RTOS: tasks in one address space</text>
<rect x="40" y="90" width="300" height="50" rx="5" fill="#dcebfa" stroke="#2b5d8a" />
<text x="190" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Kernel + code + globals + heap (shared)</text>
<rect x="40" y="155" width="90" height="100" rx="5" fill="#e6f2e0" stroke="#3f7a2e" />
<text x="85" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Task A</text>
<text x="85" y="200" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">TCB</text>
<text x="85" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">own stack</text>
<rect x="145" y="155" width="90" height="100" rx="5" fill="#e6f2e0" stroke="#3f7a2e" />
<text x="190" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Task B</text>
<text x="190" y="200" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">TCB</text>
<text x="190" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">own stack</text>
<rect x="250" y="155" width="90" height="100" rx="5" fill="#e6f2e0" stroke="#3f7a2e" />
<text x="295" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Task C</text>
<text x="295" y="200" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">TCB</text>
<text x="295" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">own stack</text>
<text x="190" y="285" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Fast switching, cheap communication</text>
<text x="190" y="305" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Any task can overwrite any memory</text>
<text x="190" y="325" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">(unless an MPU restricts access)</text>
<rect x="400" y="50" width="360" height="330" rx="8" fill="#fdf8ec" stroke="#a87b00" stroke-width="2" />
<text x="580" y="75" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#12263a">Process model: MMU-isolated spaces</text>
<rect x="415" y="90" width="160" height="190" rx="6" fill="#ffffff" stroke="#a87b00" />
<text x="495" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#12263a">Process 1</text>
<rect x="425" y="120" width="140" height="35" rx="4" fill="#fdf1d6" stroke="#a87b00" />
<text x="495" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Code, data, heap</text>
<rect x="425" y="165" width="62" height="50" rx="4" fill="#e6f2e0" stroke="#3f7a2e" />
<text x="456" y="195" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Thread 1a</text>
<rect x="503" y="165" width="62" height="50" rx="4" fill="#e6f2e0" stroke="#3f7a2e" />
<text x="534" y="195" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Thread 1b</text>
<text x="495" y="245" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Threads share the</text>
<text x="495" y="262" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">process memory</text>
<rect x="595" y="90" width="150" height="190" rx="6" fill="#ffffff" stroke="#a87b00" />
<text x="670" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#12263a">Process 2</text>
<rect x="605" y="120" width="130" height="35" rx="4" fill="#fdf1d6" stroke="#a87b00" />
<text x="670" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Code, data, heap</text>
<rect x="605" y="165" width="130" height="50" rx="4" fill="#e6f2e0" stroke="#3f7a2e" />
<text x="670" y="195" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Thread 2a</text>
<rect x="415" y="295" width="330" height="40" rx="5" fill="#f3e1f0" stroke="#8a3f7e" />
<text x="580" y="320" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Kernel + IPC (messages, shared memory)</text>
<text x="580" y="360" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">A faulty process cannot corrupt another</text>
</svg>

### The Task Control Block and Execution Context

The kernel represents every task or thread with a **Task Control Block (TCB)**, sometimes called a thread control block. It holds the bookkeeping the scheduler needs and is usually allocated alongside the task's stack.

| TCB Field | Purpose |
| --- | --- |
| Saved stack pointer | Locates the saved register context while the task is not running |
| Priority (current and base) | Used by the scheduler; the current priority can be raised by priority inheritance |
| State | Running, ready, blocked, suspended, and similar |
| Event or delay information | Which object or timeout the task is blocked on |
| Name and ID | Diagnostics and tracing |
| Stack base and size | Stack overflow checking and high-water-mark measurement |
| Thread-local storage pointer(s) | Per-task data such as `errno` or C-library reentrancy state |
| Run-time statistics | CPU time accounting when enabled |

The **execution context** of a task is the CPU state needed to resume it: general registers, the program counter, the status register, and, if used, floating-point registers. A **context switch** saves the context of the outgoing task and restores that of the incoming task.

#### Context Switch on an Arm Cortex-M Core

The Cortex-M architecture splits the switch between hardware and software:

1. On exception entry, hardware automatically pushes `R0-R3`, `R12`, `LR`, `PC`, and `xPSR` onto the active stack. That is an 8-word (32-byte) frame. If the floating-point unit (FPU) context is active, an extended frame of 26 words (104 bytes) is pushed instead.
2. The kernel typically requests the switch by pending the **PendSV** exception, configured at the lowest interrupt priority so it runs only after all other interrupt handlers finish.
3. The PendSV handler saves the software-visible registers (`R4-R11`, and `S16-S31` when FPU state is in use) onto the outgoing task's stack, stores the stack pointer in the TCB, calls the scheduler to select the next task, loads that task's stack pointer, restores its registers, and returns from the exception. Hardware then pops the remaining registers and resumes the new task.

Tasks usually run on the **Process Stack Pointer (PSP)**, while the kernel and interrupt handlers run on the **Main Stack Pointer (MSP)**. This keeps interrupt stack usage separate from per-task stacks in common ports. Exact register-saving details vary by port and kernel version.

```mermaid
sequenceDiagram
    participant A as Task A (running)
    participant HW as Cortex-M hardware
    participant P as PendSV handler
    participant S as Scheduler
    participant B as Task B (ready)
    A->>HW: Interrupt or yield request
    HW->>A: Push R0-R3, R12, LR, PC, xPSR
    HW->>P: Enter PendSV (lowest priority)
    P->>A: Save R4-R11 to A's stack, store SP in A's TCB
    P->>S: Select highest-priority ready task
    S-->>P: Task B
    P->>B: Load B's SP, restore R4-R11
    P->>HW: Exception return
    HW->>B: Pop hardware frame, resume B
```

#### Context Switch Cost

If $\delta$ is the worst-case cost of one context switch (including scheduler selection), a common modeling approximation charges each job with two switches, one on entry and one on completion:

$$C_i' = C_i + 2\delta$$

The inflated utilization is then:

$$U' = \sum_{i=1}^{n} \frac{C_i + 2\delta}{T_i}$$

Here $C_i$ is the worst-case execution time of task $i$ and $T_i$ is its period. The periodic tick also consumes CPU time. If each tick interrupt costs $t_{tick}$ and the tick frequency is $f_{tick}$, the fraction of CPU consumed by the tick is:

$$U_{tick} = t_{tick} \cdot f_{tick}$$

For example, a 3 µs tick handler at 1 kHz consumes $0.003 \cdot 1 = 0.3\%$ of the CPU. [Unverified: actual context-switch and tick costs depend on core, clock, cache and memory configuration, RTOS port, and compiler options. Measure them on the target hardware.] This is a modeling aid, since preemption patterns can add switches beyond two per job.

### Task States and Lifecycle

Most RTOS kernels model a task as a state machine. The FreeRTOS states are shown below, and other kernels use similar sets with different names.

| State | Meaning |
| --- | --- |
| Running | Currently executing on a CPU core |
| Ready | Able to run, waiting for the CPU because a higher or equal priority task runs |
| Blocked | Waiting for a timeout or an event (queue data, semaphore, notification) |
| Suspended | Explicitly removed from scheduling until resumed; not waiting on any timeout |
| Deleted | Terminated, awaiting memory cleanup (in FreeRTOS, performed by the idle task) |

```mermaid
stateDiagram-v2
    [*] --> Ready: task created
    Ready --> Running: scheduler selects task
    Running --> Ready: preempted or yields
    Running --> Blocked: delay or wait on event
    Blocked --> Ready: event arrives or timeout expires
    Running --> Suspended: suspend
    Ready --> Suspended: suspend
    Blocked --> Suspended: suspend
    Suspended --> Ready: resume
    Running --> Deleted: delete
    Deleted --> [*]: resources reclaimed
```

**Key Points**

- Real-time tasks should spend most of their time **Blocked**. A task that busy-waits (polls in a loop without blocking) wastes CPU and starves lower-priority tasks.
- Blocking calls in deadline-bearing tasks should carry a **timeout**, so a missing event is detected instead of causing an indefinite wait.
- Deleting a task does not automatically release resources the task acquired (mutexes, buffers, peripheral handles). The application must release them first.
- On kernels that defer cleanup, deleted-task memory is freed only when the cleanup context (such as the idle task) gets CPU time. If higher-priority tasks never yield the CPU, memory is not reclaimed.

### Creating Tasks and Threads

#### FreeRTOS: Dynamic and Static Creation

```c
#include "FreeRTOS.h"
#include "task.h"

static void vSensorTask(void *pvParameters)
{
    (void)pvParameters;
    TickType_t xLastWake = xTaskGetTickCount();
    for (;;) {
        vTaskDelayUntil(&xLastWake, pdMS_TO_TICKS(10));   /* absolute-time periodic release */
        /* read sensor, process */
    }
}

void app_start(void)
{
    TaskHandle_t xHandle = NULL;
    BaseType_t rc = xTaskCreate(vSensorTask,          /* entry function */
                                "sensor",             /* name for diagnostics */
                                256,                  /* stack depth in WORDS, not bytes */
                                NULL,                 /* parameter */
                                tskIDLE_PRIORITY + 2, /* priority: higher number = more urgent */
                                &xHandle);
    configASSERT(rc == pdPASS);
    vTaskStartScheduler();
}
```

The stack depth parameter is measured in stack-width words (`StackType_t`), so 256 on a 32-bit port means 1024 bytes. For static allocation (no heap), enable `configSUPPORT_STATIC_ALLOCATION` and supply the memory:

```c
static StackType_t  xSensorStack[256];
static StaticTask_t xSensorTCB;

TaskHandle_t h = xTaskCreateStatic(vSensorTask, "sensor", 256, NULL,
                                   tskIDLE_PRIORITY + 2, xSensorStack, &xSensorTCB);
```

With static allocation enabled, the application must also provide the memory for the idle task (and the timer task if software timers are used) through callback functions such as `vApplicationGetIdleTaskMemory()`. Static allocation makes memory use visible at link time and removes heap-failure paths, which suits long-running industrial devices.

#### Zephyr: Threads

```c
#include <zephyr/kernel.h>

#define SENSOR_STACK_SIZE 1024
#define SENSOR_PRIORITY   5          /* lower number = higher priority in Zephyr */

static void sensor_thread(void *p1, void *p2, void *p3)
{
    ARG_UNUSED(p1); ARG_UNUSED(p2); ARG_UNUSED(p3);
    int64_t next = k_uptime_get();
    for (;;) {
        next += 10;                                  /* absolute deadline in ms */
        /* read sensor, process */
        k_sleep(K_TIMEOUT_ABS_MS(next));             /* avoid cumulative drift */
    }
}

K_THREAD_DEFINE(sensor_tid, SENSOR_STACK_SIZE, sensor_thread,
                NULL, NULL, NULL, SENSOR_PRIORITY, 0, 0);
```

`K_THREAD_DEFINE` creates the thread statically at build time and starts it at boot (a start delay of `0`). Zephyr thread priorities can be *cooperative* (negative values, never preempted by other threads) or *preemptible* (non-negative values). API names and macros vary by Zephyr version.

#### POSIX Threads on a Real-Time Linux System

```c
#define _GNU_SOURCE
#include <pthread.h>
#include <sched.h>
#include <stdio.h>
#include <string.h>

static void *rt_thread(void *arg)
{
    (void)arg;
    /* periodic real-time work */
    return NULL;
}

int main(void)
{
    pthread_attr_t attr;
    struct sched_param sp = { .sched_priority = 80 };   /* 1..99, higher = more urgent */

    pthread_attr_init(&attr);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED); /* without this, policy attributes are ignored */
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
    pthread_attr_setschedparam(&attr, &sp);
    pthread_attr_setstacksize(&attr, 256 * 1024);

    pthread_t t;
    int rc = pthread_create(&t, &attr, rt_thread, NULL);
    if (rc != 0) {
        fprintf(stderr, "pthread_create: %s\n", strerror(rc));
        return 1;
    }
    pthread_join(t, NULL);
    pthread_attr_destroy(&attr);
    return 0;
}
```

Compile with `-pthread`. Requesting a real-time policy usually requires elevated privilege (for example `CAP_SYS_NICE` or a suitable `RLIMIT_RTPRIO`), so `pthread_create` can fail with `EPERM` otherwise.

#### Priority Numbering Conventions

The direction of "urgent" differs between kernels, which is a frequent source of porting errors.

| Kernel | Numeric Range (typical) | More Urgent Means |
| --- | --- | --- |
| FreeRTOS | 0 to `configMAX_PRIORITIES - 1` | Higher number |
| Zephyr | Negative (cooperative) and non-negative (preemptible) | Lower number |
| Linux `SCHED_FIFO` / `SCHED_RR` | 1 to 99 | Higher number |
| VxWorks | 0 to 255 | Lower number |

### Stack Management

Every thread needs its own stack because each holds independent call frames, local variables, and its saved context. Stack memory is the dominant RAM cost of a multitasking design on a microcontroller.

#### Sizing

A task's required stack can be estimated as:

$$S_i = S_{ctx} + S_{calls,i} + S_{isr,i} + S_{margin}$$

where $S_{ctx}$ is the saved context (on a Cortex-M with the FPU, on the order of 200 bytes including hardware- and software-saved registers [Inference: the exact value depends on the port and on whether lazy FPU stacking is active]), $S_{calls,i}$ is the deepest call chain of task $i$ (including library calls), $S_{isr,i}$ is interrupt stack usage if interrupts run on the task stack, and $S_{margin}$ is a safety margin. On ports where interrupts use a separate stack (such as MSP on Cortex-M), $S_{isr,i}$ is zero for the task but the shared interrupt stack must be sized for the worst nesting depth.

The total RAM budget of the multitasking portion of the system is:

$$M_{tasks} = \sum_{i=1}^{n} \left( S_i + M_{TCB,i} \right) + S_{isr}$$

**Key Points**

- Formatted-output routines (`printf`-family), floating-point conversion, recursion, large local arrays, and some cryptographic or protocol libraries can need hundreds of bytes to several kilobytes of stack. [Unverified: figures are library- and compiler-dependent. Use static analysis or measurement.]
- Large buffers belong in static memory or a pool, not on the stack.
- Compiler options that emit per-function stack usage (for example GCC's `-fstack-usage`) support static stack-depth analysis. Indirect calls and recursion defeat it and need manual bounds.

#### Detecting Overflow

| Technique | How It Works | Limitation |
| --- | --- | --- |
| Stack-pointer check at context switch | Kernel verifies the saved stack pointer lies within bounds | Misses an overflow that occurred and recovered between switches |
| Stack canary pattern | Stack filled with a known pattern; kernel checks the pattern at the stack end | Misses writes that skip the guard words |
| MPU guard region | An inaccessible region below the stack triggers a fault on overflow | Needs MPU support and region alignment |
| High-water mark | Scan for the deepest unused-pattern boundary | Reports usage after the fact, only for paths exercised |

In FreeRTOS, `configCHECK_FOR_STACK_OVERFLOW` set to `1` enables the stack-pointer check and `2` adds the pattern check, with `vApplicationStackOverflowHook()` called on detection. `uxTaskGetStackHighWaterMark()` returns the minimum amount of free stack (in words) the task has had since it started. A common practice is to run worst-case workloads, read the high-water marks, and then add margin.

### Task Design Patterns

| Pattern | Description | Typical Use in CPS |
| --- | --- | --- |
| Periodic task | Released at a fixed interval using an absolute-time delay | Control loops, sensor sampling |
| Event-driven task | Blocks on a queue, semaphore, or notification and runs when signaled | Message handling, alarms |
| Deferred interrupt handler | The ISR does minimal work and signals a task for the rest | DMA-complete processing, fieldbus frames |
| Gatekeeper task | A single task exclusively owns a resource; others send it requests | UART, display, flash, shared bus |
| Producer-consumer pipeline | Stages connected by bounded queues | Acquire, filter, publish |
| Supervisor / monitor task | Checks other tasks' liveness and feeds a watchdog | Fault detection |
| Run-to-completion task | Does bounded work and returns to blocking, never loops internally | Predictable response |

**Key Points**

- Keep ISRs short. Move processing to a task so the scheduler can bound and order it.
- A **gatekeeper** removes the need for a mutex around a shared device and avoids priority inversion on that device.
- Bounded queues give back-pressure and a defined overflow policy (drop, overwrite, or block with timeout).
- Avoid creating one task per request or message under load, since thread creation consumes memory and time and can fail.

### Communication and Synchronization Between Tasks

Tasks in the same address space exchange data through kernel objects:

| Mechanism | Use |
| --- | --- |
| Queue / message queue | Copy-based data transfer with bounded depth |
| Direct-to-task notification | Lightweight signal or counter to one specific task |
| Binary or counting semaphore | Event signaling or resource counting |
| Mutex | Mutual exclusion over shared data |
| Event group / flags | Wait on combinations of events |
| Shared memory plus lock | Large data; the lock protects consistency |

**Priority inversion** is a situation where a high-priority task waits on a resource held by a low-priority task that a medium-priority task keeps preempting. The remedy is a mutex with **priority inheritance** (the lock holder temporarily takes the priority of its highest waiter) or a **priority ceiling** protocol. In FreeRTOS, mutexes from `xSemaphoreCreateMutex()` implement priority inheritance and binary semaphores do not. On POSIX, set the mutex protocol:

```c
pthread_mutexattr_t ma;
pthread_mutexattr_init(&ma);
pthread_mutexattr_setprotocol(&ma, PTHREAD_PRIO_INHERIT);
pthread_mutex_t m;
pthread_mutex_init(&m, &ma);
```

Mutexes must not be taken from interrupt handlers. Use interrupt-safe API variants (names ending in `FromISR` in FreeRTOS) for signaling from interrupts.

#### Shared Data Hazards

A **race condition** occurs when the result depends on the unsynchronized interleaving of tasks. A multi-word value (for example a 64-bit timestamp, a struct, or a floating-point value on a core without atomic access) can be read half-updated if a preemption occurs mid-write. Protect such data with a mutex, a short critical section, or a lock-free single-writer scheme with defined memory ordering.

A function is **reentrant** if multiple tasks can call it concurrently without corrupting shared state, which requires that it uses only its arguments and its own stack. Library functions that use hidden static state (for example some `strtok` or `errno` implementations) need per-task state. FreeRTOS supports a per-task C-library reentrancy structure when configured for Newlib (`configUSE_NEWLIB_REENTRANT`). Behavior varies by C library and port.

### Processes and Isolation

A flat-memory RTOS runs every task in one address space with full access to everything. A bug in a low-criticality task (a wild pointer, a stack overflow) can silently corrupt a high-criticality one. Isolation techniques, from lightest to heaviest:

| Level | Mechanism | What It Protects | Cost |
| --- | --- | --- | --- |
| Flat tasks | None | Nothing | Lowest |
| MPU-restricted tasks | Per-task MPU regions, privileged/unprivileged modes | Task memory from other tasks; kernel from tasks | Small RAM and switch overhead; region alignment constraints |
| MMU processes | Virtual address spaces per process | Full memory isolation, fault containment | Larger memory use (page tables) and higher switch cost |
| Hypervisor partitions | Hardware virtualization with time/space partitions | Whole OS instances | Highest complexity |
| Containers | Namespaces and cgroups on a shared kernel | Resource and view isolation (not kernel faults) | Moderate; shares one kernel |

```mermaid
flowchart TD
    A["New function in the CPS node"] --> B{"Does the hardware have an MMU?"}
    B -- Yes --> C{"Must a fault in this function be contained?"}
    B -- No --> D{"Does the MCU have an MPU?"}
    C -- Yes --> E["Separate process with explicit IPC"]
    C -- No --> F["Thread within an existing process"]
    D -- Yes --> G{"Must memory be protected from other tasks?"}
    D -- No --> H["Flat task with careful review, tests, and watchdog"]
    G -- Yes --> I["MPU-restricted (unprivileged) task"]
    G -- No --> H
```

#### MPU-Restricted Tasks

Where an MPU is available, kernels can run application tasks in an unprivileged CPU mode and grant each task access only to its own stack and a few declared regions. FreeRTOS provides this in its MPU ports through `xTaskCreateRestricted()`, and Zephyr offers user-mode threads with memory domains.

```c
/* FreeRTOS-MPU style (details vary by port and kernel version) */
static StackType_t xSensorStack[512] __attribute__((aligned(2048)));  /* MPU stack alignment: size is a power of two */
static uint8_t     ucSensorBuf[256] __attribute__((aligned(256)));

static const TaskParameters_t xSensorParams =
{
    .pvTaskCode     = vSensorTask,
    .pcName         = "sensor",
    .usStackDepth   = 512,                          /* words */
    .pvParameters   = NULL,
    .uxPriority     = tskIDLE_PRIORITY + 2,         /* OR with portPRIVILEGE_BIT to run privileged */
    .puxStackBuffer = xSensorStack,
    .xRegions       =
    {
        { ucSensorBuf, sizeof(ucSensorBuf),
          portMPU_REGION_READ_WRITE | portMPU_REGION_EXECUTE_NEVER },
        { 0, 0, 0 },
        { 0, 0, 0 }
    }
};

TaskHandle_t xHandle;
xTaskCreateRestricted(&xSensorParams, &xHandle);
```

On Armv7-M MPUs, regions generally must be a power-of-two size and aligned to their size, which constrains buffer layout. An unprivileged task cannot call privileged operations directly and enters the kernel through system calls. Constraints and structure names vary by architecture, port, and kernel version.

#### Processes on an MMU-Based System

With an MMU, each process has a private virtual address space. A crash in one process terminates only that process, and a supervisor can restart it. Processes communicate through explicit IPC:

| IPC Mechanism | Characteristics |
| --- | --- |
| Pipes and sockets (including UNIX domain) | Simple, copy-based, kernel-mediated |
| POSIX message queues | Prioritized, bounded messages |
| Shared memory plus a synchronization object | Zero-copy; requires careful locking |
| Synchronous message passing (microkernel style, as in QNX) | Sender blocks until reply; supports priority inheritance across the message |

A typical deployment on a Linux-based industrial gateway runs the real-time control process under `SCHED_FIFO` with locked memory, supervised by the init system. This example is a `systemd` unit:

```ini
[Unit]
Description=Real-time control process

[Service]
ExecStart=/opt/cps/bin/controld
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=70
CPUAffinity=2
LimitMEMLOCK=infinity
LimitRTPRIO=99
Restart=on-failure
WatchdogSec=2

[Install]
WantedBy=multi-user.target
```

The `WatchdogSec=` setting expects the service to send keep-alive notifications through the `sd_notify` mechanism. Directive availability depends on the `systemd` version. Pinning to a dedicated core (`CPUAffinity`) is often paired with kernel-level core isolation to reduce interference. [Unverified: the latency benefit of core isolation depends on hardware and kernel configuration, so measure it.]

### Threads Versus Processes: Trade-offs

| Criterion | Threads / Flat Tasks | Processes |
| --- | --- | --- |
| Context-switch cost | Lower (no address-space change) | Higher (page-table switch, possible TLB effects) |
| Communication cost | Low (shared memory) | Higher (IPC, copying, or explicit shared mappings) |
| Memory overhead | Low (stack + TCB) | Higher (page tables, separate heap and libraries) |
| Fault containment | Poor without an MPU | Strong |
| Timing predictability | Easier to analyze | Added variability from virtual memory (for example page faults) unless memory is locked |
| Update granularity | Whole image | Individual processes can be updated and restarted |
| Typical hardware | Microcontrollers | Application processors and SoCs |

**Key Points**

- On real-time Linux, lock process memory (`mlockall`) and pre-fault stacks so page faults cannot delay a deadline-bearing thread.
- Prefer one process per *fault-containment domain* (for example control, protocol stack, user interface) rather than one per function.
- A mixed design is common: a safety or control process with strict isolation, plus a gateway process hosting less critical threads.

### Tasks in Industrial Automation Runtimes

PLC and soft-PLC runtimes built around the IEC 61131-3 model expose their own notion of a *task*: a configuration object that triggers one or more *programs* on a schedule or an event, with an assigned priority. Runtimes such as CODESYS offer task types like cyclic, freewheeling, and event-triggered. The runtime maps these onto underlying RTOS tasks or threads. The scan-cycle behavior and watchdog on the PLC task correspond directly to the periodic-task and deadline-monitoring concepts above. Details vary by vendor and version.

### Worked Example: Multi-Task Condition-Monitoring Node

This FreeRTOS example builds a motor-condition node with four tasks: a high-priority acquisition task released by an ADC DMA-complete interrupt, a control task, a communications gatekeeper, and a low-priority monitor. It shows deferred interrupt handling, bounded queues with defined overflow behavior, a mutex with priority inheritance for shared configuration, and runtime diagnostics. Hardware-access functions are placeholders to be implemented per board, and API names follow FreeRTOS, so verify against the kernel version in use.

**Example**

```c
#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"
#include "semphr.h"
#include <stdint.h>
#include <stdio.h>

#define PRIO_MONITOR  (tskIDLE_PRIORITY + 1)
#define PRIO_COMMS    (tskIDLE_PRIORITY + 1)
#define PRIO_CONTROL  (tskIDLE_PRIORITY + 3)
#define PRIO_ACQ      (tskIDLE_PRIORITY + 4)

typedef struct { TickType_t tick; int32_t value; } sample_t;
typedef struct { TickType_t tick; int32_t value; int32_t command; } telemetry_t;

static TaskHandle_t      xAcqHandle;
static QueueHandle_t     xSampleQ;     /* acquisition -> control, length 8 */
static QueueHandle_t     xTxQ;         /* control -> comms, length 16 */
static SemaphoreHandle_t xCfgMutex;    /* priority-inheriting mutex */

static int32_t  gain_q8 = 256;         /* shared configuration (Q8 fixed point), mutex-protected */
static volatile uint32_t ulDroppedSamples = 0;
static volatile uint32_t ulDroppedTelemetry = 0;
static volatile uint32_t ulAcqTimeouts = 0;

/* Platform-specific placeholders */
extern int32_t adc_read_latest(void);
extern void    adc_dma_clear_flag(void);
extern void    actuator_write(int32_t command);
extern void    link_send(const telemetry_t *t);
extern int32_t link_poll_config(int32_t *new_gain_q8);   /* returns nonzero if updated */

/* Interrupt handler: do minimal work, then wake the acquisition task */
void ADC_DMA_Complete_IRQHandler(void)
{
    BaseType_t xWoken = pdFALSE;
    adc_dma_clear_flag();
    vTaskNotifyGiveFromISR(xAcqHandle, &xWoken);
    portYIELD_FROM_ISR(xWoken);
}

/* Event-driven, highest priority: runs once per DMA-complete event */
static void vAcqTask(void *pv)
{
    (void)pv;
    for (;;) {
        uint32_t n = ulTaskNotifyTake(pdTRUE, pdMS_TO_TICKS(20));  /* bounded wait */
        if (n == 0) {
            ulAcqTimeouts++;               /* expected event did not arrive: handle fault */
            continue;
        }
        sample_t s = { xTaskGetTickCount(), adc_read_latest() };
        if (xQueueSend(xSampleQ, &s, 0) != pdPASS) {   /* zero timeout: never block here */
            ulDroppedSamples++;
        }
    }
}

/* Event-driven control: processes samples, uses shared configuration */
static void vControlTask(void *pv)
{
    (void)pv;
    sample_t s;
    for (;;) {
        if (xQueueReceive(xSampleQ, &s, pdMS_TO_TICKS(50)) != pdPASS) {
            actuator_write(0);             /* no data within timeout: fail to a safe output */
            continue;
        }

        int32_t g = 256;
        if (xSemaphoreTake(xCfgMutex, pdMS_TO_TICKS(2)) == pdPASS) {
            g = gain_q8;
            xSemaphoreGive(xCfgMutex);
        }                                  /* on timeout, fall back to a safe default gain */

        int32_t cmd = (s.value * g) >> 8;
        actuator_write(cmd);

        telemetry_t t = { s.tick, s.value, cmd };
        if (xQueueSend(xTxQ, &t, 0) != pdPASS) {
            ulDroppedTelemetry++;
        }
    }
}

/* Gatekeeper: sole owner of the communication link */
static void vCommsTask(void *pv)
{
    (void)pv;
    telemetry_t t;
    for (;;) {
        if (xQueueReceive(xTxQ, &t, pdMS_TO_TICKS(100)) == pdPASS) {
            link_send(&t);
        }
        int32_t newGain;
        if (link_poll_config(&newGain)) {
            xSemaphoreTake(xCfgMutex, portMAX_DELAY);
            gain_q8 = newGain;
            xSemaphoreGive(xCfgMutex);
        }
    }
}

/* Low-priority diagnostics (vTaskList suspends the scheduler briefly: use for debugging) */
static void vMonitorTask(void *pv)
{
    (void)pv;
    static char buf[512];
    for (;;) {
        vTaskDelay(pdMS_TO_TICKS(5000));
        vTaskList(buf);
        printf("Name          State Prio  HWM  Num\r\n%s", buf);
        printf("drops: samples=%lu telemetry=%lu acq_timeouts=%lu\r\n",
               (unsigned long)ulDroppedSamples,
               (unsigned long)ulDroppedTelemetry,
               (unsigned long)ulAcqTimeouts);
    }
}

void app_start(void)
{
    xSampleQ  = xQueueCreate(8,  sizeof(sample_t));
    xTxQ      = xQueueCreate(16, sizeof(telemetry_t));
    xCfgMutex = xSemaphoreCreateMutex();      /* priority inheritance */

    configASSERT(xSampleQ && xTxQ && xCfgMutex);

    xTaskCreate(vAcqTask,     "acq",  384, NULL, PRIO_ACQ,     &xAcqHandle);
    xTaskCreate(vControlTask, "ctrl", 384, NULL, PRIO_CONTROL, NULL);
    xTaskCreate(vCommsTask,   "comm", 512, NULL, PRIO_COMMS,   NULL);
    xTaskCreate(vMonitorTask, "mon",  512, NULL, PRIO_MONITOR, NULL);

    vTaskStartScheduler();
}
```

The configuration needs `configUSE_TRACE_FACILITY` and `configUSE_STATS_FORMATTING_FUNCTIONS` set to `1` for `vTaskList()`.

**Output**

An illustrative console print from the monitor task (values depend on the build and workload):

```text
Name          State Prio  HWM  Num
mon           X     1     301  4
comm          B     1     388  3
ctrl          B     3     212  2
acq           B     4     257  1
IDLE          R     0     109  5
drops: samples=0 telemetry=3 acq_timeouts=0
```

In `vTaskList()` output the state letters are `X` (running), `R` (ready), `B` (blocked), `S` (suspended), and `D` (deleted). The `HWM` column is the stack high-water mark in words, meaning the minimum free stack observed.

**Design Notes**

- **Priority assignment**: the acquisition task is highest because its input comes from a hardware event with the tightest latency requirement. The communications task is lowest among the working tasks because delayed telemetry is tolerable.
- **Priority inheritance in action**: if the comms task holds `xCfgMutex` while the control task needs it, the comms task temporarily inherits the control task's priority, so a medium-priority task cannot extend the control task's wait.
- **Bounded waits everywhere**: every blocking call in a deadline-bearing task has a timeout and a defined fallback, so a missing event becomes a handled fault.
- **Defined overflow policy**: queue sends from critical tasks use zero timeout and count drops, so a slow consumer cannot stall the producer.
- **Stack sizes**: the sizes above are illustrative. Derive real values from static analysis and measured high-water marks under worst-case load, and then add margin.
- **Watchdog**: a production design would add a supervisor that feeds the hardware watchdog only when every critical task has reported progress.

### Diagnostics and Observability

| Technique | Information Gained |
| --- | --- |
| Stack high-water marks | Actual stack usage versus allocation |
| Run-time statistics (per-task CPU share) | Which tasks consume CPU; detect runaway tasks |
| RTOS trace tools (for example Percepio Tracealyzer, SEGGER SystemView) | Timeline of task switches, ISRs, and kernel-object events |
| GPIO toggling at task entry and exit | True execution time and jitter measured externally with a logic analyzer or oscilloscope |
| Kernel-aware debugger views | Task list, states, and stack contents at a breakpoint |
| Fault handlers (hard fault, MPU fault) with logged context | Post-mortem cause analysis |

Instrumentation consumes CPU time and can change timing, so keep it lightweight in time-critical paths.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Stack too small | Corruption or fault, often intermittent | Measure high-water marks; enable overflow detection; add margin |
| Passing a pointer to a local variable to another task | Dangling pointer after the creator's frame ends | Pass by value through a queue, or use static or pooled memory |
| Busy-wait polling in a task | CPU starvation of lower-priority tasks | Block on events with timeouts |
| Blocking in an ISR or using non-ISR API from an ISR | Kernel assertion or corruption | Use ISR-safe API variants; defer work to a task |
| Shared data without synchronization | Torn reads, race conditions | Mutex, critical section, or single-writer design |
| Binary semaphore used as a mutex | Unbounded priority inversion | Use a priority-inheritance or ceiling mutex |
| Equal-priority tasks assumed to run to completion | Time-slicing interleaves them unexpectedly | Set explicit priorities; control time slicing configuration |
| Deleting a task that holds resources | Leaked mutexes or buffers; possible deadlock | Release resources before deletion; use a request-to-terminate flag |
| Creating tasks dynamically at runtime under load | Heap exhaustion; nondeterministic timing | Create tasks at startup; prefer static allocation |
| Assuming a higher number means higher priority on every kernel | Priorities inverted when porting | Check the kernel's convention |
| Too many tasks | RAM waste and switching overhead | Merge related work; consolidate into event-driven tasks |
| Same-process faults on MMU systems from page faults in real-time threads | Latency spikes | Lock memory and pre-fault stacks |
| Relying on process isolation for timing isolation | One process can still starve others of CPU | Combine with scheduling policy, budgets, and cgroup limits |

**Conclusion**

Tasks, threads, and processes are the units through which an RTOS turns a CPS design into schedulable work. Tasks and threads sharing one address space give fast switching and cheap communication, which suits microcontrollers. Processes with MMU-enforced address spaces add fault containment at the price of memory and latency. MPU-restricted tasks sit between the two. Sound designs keep tasks mostly blocked on events with bounded timeouts, size stacks from measurement and analysis, defer interrupt work to tasks, use priority-inheriting mutexes and gatekeeper tasks for shared resources, and choose isolation according to the consequence of a fault. Context-switch costs and tick overhead enter the timing analysis as additional execution time, and all of it must be validated on the target hardware.

**Related Topics**

- Scheduling algorithms: fixed-priority, rate-monotonic, and earliest-deadline-first
- Response-time analysis including context-switch and blocking terms
- Priority inversion, priority inheritance, and priority ceiling protocols
- Inter-process communication in real-time systems: message passing and shared memory
- Interrupt handling, deferred processing, and latency measurement
- Memory management in RTOS: static allocation, pools, and fragmentation
- MPU configuration and privilege separation on Arm Cortex-M
- Multicore real-time scheduling, core affinity, and interference
- Hypervisors and mixed-criticality partitioning
- Containers and cgroups for real-time workloads on edge gateways
- Watchdog design and supervised task health monitoring
- IEC 61131-3 task configuration in soft-PLC runtimes
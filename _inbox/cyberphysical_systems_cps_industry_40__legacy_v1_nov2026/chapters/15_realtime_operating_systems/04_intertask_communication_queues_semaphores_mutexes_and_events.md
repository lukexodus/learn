## Inter-Task Communication: Queues, Semaphores, Mutexes, and Events


A **Cyber-Physical System (CPS)** couples computation with physical processes through sensors and actuators, and **Industry 4.0** applies that coupling to connected, automated manufacturing. A **Real-Time Operating System (RTOS)** is a kernel built to give bounded, analyzable timing to the work it schedules. That work is split into concurrent **tasks** (schedulable units of execution, each with its own stack and priority). Tasks must exchange data, signal events, and share devices without corrupting state or violating deadlines. RTOS kernels provide **inter-task communication (ITC)** and **synchronization** objects for this purpose: **queues**, **semaphores**, **mutexes**, and **event groups (event flags)**, along with lighter-weight primitives such as direct task notifications. Choosing the right primitive determines whether a design is deterministic, free of priority inversion, and analyzable for worst-case timing.

### Why Communication and Synchronization Are Needed

**Key Points**

- Tasks in a flat RTOS share one address space, so shared data is easy to access and just as easy to corrupt.
- A **race condition** occurs when the result depends on the unsynchronized interleaving of tasks or interrupts.
- A **critical section** is a code region that accesses a shared resource and must not be executed concurrently by more than one context.
- Two distinct needs exist and call for different primitives:
  - **Synchronization**: one context waits for something to happen (an event, a data arrival, a completed transfer).
  - **Mutual exclusion**: only one context at a time may use a resource.
- Using the wrong primitive for the need is a leading source of subtle RTOS bugs (for example, using a binary semaphore for mutual exclusion).

| Need | Typical Primitive |
| --- | --- |
| Pass data from producer to consumer | Queue (or stream/message buffer) |
| Signal that an event occurred | Binary semaphore, task notification, or event flag |
| Count resources or events | Counting semaphore |
| Protect a shared resource or data structure | Mutex |
| Wait for a combination of conditions | Event group (event flags) |
| One task owns a device exclusively | Gatekeeper task plus a queue |

### Classification of Primitives

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" width="820" height="400" role="img" aria-label="Overview of inter-task communication primitives and how they are used">
<title>Inter-Task Communication Primitives (svg_diagram)</title>
<rect x="0" y="0" width="820" height="400" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#12263a">Inter-Task Communication Primitives (svg_diagram)</text>
<rect x="20" y="50" width="240" height="320" rx="8" fill="#f4f8fc" stroke="#2b5d8a" stroke-width="2" />
<text x="140" y="75" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#12263a">Data transfer</text>
<rect x="40" y="95" width="200" height="50" rx="5" fill="#dcebfa" stroke="#2b5d8a" />
<text x="140" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Queue / mailbox</text>
<rect x="40" y="155" width="200" height="50" rx="5" fill="#dcebfa" stroke="#2b5d8a" />
<text x="140" y="185" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Stream / message buffer</text>
<rect x="40" y="215" width="200" height="50" rx="5" fill="#dcebfa" stroke="#2b5d8a" />
<text x="140" y="245" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Shared memory + lock</text>
<text x="140" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Moves information</text>
<text x="140" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">between contexts</text>
<rect x="290" y="50" width="240" height="320" rx="8" fill="#fdf8ec" stroke="#a87b00" stroke-width="2" />
<text x="410" y="75" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#12263a">Signaling</text>
<rect x="310" y="95" width="200" height="50" rx="5" fill="#fdf1d6" stroke="#a87b00" />
<text x="410" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Binary semaphore</text>
<rect x="310" y="155" width="200" height="50" rx="5" fill="#fdf1d6" stroke="#a87b00" />
<text x="410" y="185" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Counting semaphore</text>
<rect x="310" y="215" width="200" height="50" rx="5" fill="#fdf1d6" stroke="#a87b00" />
<text x="410" y="245" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Event group / flags</text>
<rect x="310" y="275" width="200" height="40" rx="5" fill="#fdf1d6" stroke="#a87b00" />
<text x="410" y="300" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Task notification</text>
<text x="410" y="345" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Tells a context that something happened</text>
<rect x="560" y="50" width="240" height="320" rx="8" fill="#f9eef7" stroke="#8a3f7e" stroke-width="2" />
<text x="680" y="75" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#12263a">Mutual exclusion</text>
<rect x="580" y="95" width="200" height="50" rx="5" fill="#f3e1f0" stroke="#8a3f7e" />
<text x="680" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Mutex (priority inheritance)</text>
<rect x="580" y="155" width="200" height="50" rx="5" fill="#f3e1f0" stroke="#8a3f7e" />
<text x="680" y="185" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Recursive mutex</text>
<rect x="580" y="215" width="200" height="50" rx="5" fill="#f3e1f0" stroke="#8a3f7e" />
<text x="680" y="245" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Critical section / lock</text>
<text x="680" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Protects shared resources</text>
<text x="680" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">and data structures</text>
</svg>

### Blocking Behavior and Timeouts

Nearly every ITC call can **block** the calling task: the task enters the Blocked state until the operation can complete or a timeout expires. The scheduler then runs other ready tasks, so blocking costs no CPU time while it waits.

**Key Points**

- Every blocking call in a deadline-bearing task should specify a **finite timeout** and handle the timeout result. An infinite wait hides a missing event as a hang.
- Calls made from an **interrupt service routine (ISR)** must never block. Kernels provide separate ISR-safe variants (in FreeRTOS, names ending in `FromISR`; in Zephyr, a zero timeout with `K_NO_WAIT`).
- When several tasks wait on the same object, kernels typically wake the **highest-priority waiter** first (and, among equal priorities, the longest waiter). Some kernels allow FIFO ordering instead. The behavior varies by kernel and configuration.
- A **timeout of zero** converts a blocking call into a non-blocking attempt (a poll), which is the standard choice for producers that must never stall.

```mermaid
stateDiagram-v2
    [*] --> Running
    Running --> Blocked: take / receive / wait (object not available)
    Blocked --> Ready: object available (highest-priority waiter first)
    Blocked --> Ready: timeout expires (call returns failure)
    Ready --> Running: scheduler selects task
    Running --> Ready: preempted by higher-priority task
```

### Queues

A **queue** (also called a message queue or mailbox, depending on the kernel) is a bounded first-in-first-out (FIFO) buffer of fixed-size items that tasks and interrupts use to pass data. In most RTOSes the queue **copies** items by value into the queue storage, so the sender's variable can be reused immediately and no pointer into the sender's stack is left dangling.

#### Characteristics

| Aspect | Description |
| --- | --- |
| Capacity | Fixed number of items (the queue length), chosen at creation |
| Item size | Fixed per queue (an item can be a struct, or a pointer for large payloads) |
| Ordering | FIFO by default; many kernels allow sending to the front (urgent messages) |
| Blocking | Senders can block when full; receivers can block when empty |
| Memory | Storage allocated dynamically at creation, or supplied statically |
| ISR use | ISR-safe send and receive variants exist |

#### Copy Versus Reference

| Method | Advantage | Risk |
| --- | --- | --- |
| Copy by value (default) | Safe ownership; no lifetime issues | Cost grows with item size; copies at both send and receive |
| Send a pointer (reference) | Constant-time transfer for large payloads | Ownership and lifetime must be managed explicitly |

When sending pointers, adopt an ownership rule: exactly one task owns a buffer at any time, and ownership transfers with the message. Buffers should come from a **fixed-size block pool** so allocation time is bounded. Never send a pointer to a local (stack) variable, because the sender's frame may be gone by the time the receiver reads it.

#### Queue Sizing

The minimum queue length to absorb a burst without loss can be estimated as follows. Let the producer emit bursts of $B$ items at peak rate $\lambda_p$ (items per second), and let the consumer drain at rate $\mu_c$ (items per second) with $\mu_c < \lambda_p$ during the burst. The backlog accumulated over a burst lasting $t_b = B / \lambda_p$ is:

$$Q_{min} \approx B \left( 1 - \frac{\mu_c}{\lambda_p} \right)$$

rounded up, plus margin for scheduling jitter. For example, a burst of $B = 40$ items arriving at 2000 items/s while the consumer drains 500 items/s gives $Q_{min} \approx 40 \times (1 - 0.25) = 30$ items. If the *sustained* arrival rate exceeds the sustained service rate, no finite queue prevents eventual overflow, and the design needs a drop policy, rate control, or more consumer capacity. [Inference: this is a first-order estimate that ignores scheduling jitter and assumes constant rates, so validate by measurement.]

The worst-case time an item spends queued (queueing delay) for a queue of length $Q$ served at period $T_c$ by a periodic consumer handling one item per release is bounded by:

$$W_{max} \le Q \cdot T_c$$

This bound matters for firm and hard real-time data paths, where stale data is worse than no data.

#### Overflow Policies

| Policy | Behavior | Typical Use |
| --- | --- | --- |
| Block with timeout | Producer waits for space, then fails | Non-critical producers that can tolerate delay |
| Drop newest | Send fails when full; count the drop | Telemetry, logging |
| Overwrite oldest (length-1 "mailbox") | Newest value always available | Latest-sample sensor data (firm real-time) |
| Reject and signal fault | Treat overflow as an error condition | Command queues where loss is unsafe |

#### FreeRTOS Queue API

```c
#include "FreeRTOS.h"
#include "queue.h"

typedef struct {
    TickType_t tick;
    int32_t    value;
} sample_t;

QueueHandle_t xQ = xQueueCreate(8, sizeof(sample_t));   /* 8 items, copied by value */

/* Task context */
sample_t s = { xTaskGetTickCount(), 123 };
if (xQueueSend(xQ, &s, pdMS_TO_TICKS(10)) != pdPASS) {   /* block up to 10 ms */
    /* queue full: apply the overflow policy */
}

sample_t r;
if (xQueueReceive(xQ, &r, pdMS_TO_TICKS(50)) == pdPASS) {
    /* use r */
} else {
    /* timeout: no data within 50 ms */
}

/* Interrupt context */
BaseType_t xWoken = pdFALSE;
xQueueSendFromISR(xQ, &s, &xWoken);
portYIELD_FROM_ISR(xWoken);        /* request a context switch if a higher-priority task woke */

/* Length-1 queue as a "latest value" mailbox */
QueueHandle_t xMail = xQueueCreate(1, sizeof(sample_t));
xQueueOverwrite(xMail, &s);        /* valid only for queues of length 1 */
xQueuePeek(xMail, &r, 0);          /* read without removing */
```

The `xWoken` flag and `portYIELD_FROM_ISR()` pattern ensures that if the ISR unblocked a task of higher priority than the one it interrupted, a context switch occurs on ISR exit rather than at the next tick. Exact macro behavior varies by port.

#### Queue Sets and Multiple Sources

A task that must wait on several queues or semaphores at once can use a **queue set** (FreeRTOS), `k_poll()` (Zephyr), or `select()`-style calls (POSIX). A simpler and often more analyzable alternative is a **single input queue carrying tagged messages**:

```c
typedef enum { MSG_SENSOR, MSG_COMMAND, MSG_TIMER } msg_type_t;

typedef struct {
    msg_type_t type;
    union {
        struct { int32_t value; }   sensor;
        struct { uint8_t code; }    command;
    } u;
} msg_t;
```

All producers send to one queue, and the consumer dispatches on `type`. This gives a single point for ordering, back-pressure, and diagnostics.

#### Streams and Message Buffers

For byte streams (UART data) or variable-length messages, kernels provide specialized objects. FreeRTOS **stream buffers** carry a continuous byte stream and **message buffers** carry variable-length messages. Both are designed for exactly **one writer and one reader**, and the kernel documentation specifies the single-producer, single-consumer restriction as a requirement for correctness. Multiple writers need external protection such as a mutex or a critical section.

### Semaphores

A **semaphore** is a kernel object holding a non-negative integer count, with two operations: **give** (also called post, signal, or V) increments the count, and **take** (also called wait, pend, or P) decrements it, blocking if the count is zero. Semaphores were introduced by Dijkstra as a synchronization primitive. In RTOS use, they come in two main forms.

| Type | Count Range | Primary Purpose |
| --- | --- | --- |
| **Binary semaphore** | 0 or 1 | Signaling an event from an ISR or task to a task |
| **Counting semaphore** | 0 to a configured maximum | Counting events or managing a pool of identical resources |

#### Binary Semaphore for Event Signaling (Deferred Interrupt Handling)

The standard use is **deferred interrupt processing**: the ISR does the minimum (clears the hardware flag) and gives a semaphore, and a task blocked on that semaphore performs the longer processing under scheduler control.

```c
SemaphoreHandle_t xDataReady;

void init(void)
{
    xDataReady = xSemaphoreCreateBinary();      /* created in the "empty" (0) state */
}

void DMA_Complete_IRQHandler(void)
{
    BaseType_t xWoken = pdFALSE;
    dma_clear_flag();
    xSemaphoreGiveFromISR(xDataReady, &xWoken);
    portYIELD_FROM_ISR(xWoken);
}

void vProcessTask(void *pv)
{
    for (;;) {
        if (xSemaphoreTake(xDataReady, pdMS_TO_TICKS(100)) == pdPASS) {
            process_buffer();                    /* long work runs at task level */
        } else {
            handle_missing_event();              /* DMA did not complete in time */
        }
    }
}
```

A binary semaphore **does not queue multiple events**. If the ISR gives the semaphore twice before the task takes it once, the second give has no effect and one event is lost. When every event matters, use a counting semaphore or a queue.

#### Counting Semaphore

A counting semaphore supports two patterns:

1. **Counting events**: each give records one event, and the handler takes once per event. The count records how many events are outstanding, up to the configured maximum.
2. **Managing a resource pool**: the count is initialized to the number of free resources (for example 4 DMA channels). A task takes before using one and gives when finished. Once the count reaches zero, further takers block.

```c
SemaphoreHandle_t xPool = xSemaphoreCreateCounting(4, 4);   /* max 4, initial 4 (all free) */

if (xSemaphoreTake(xPool, pdMS_TO_TICKS(20)) == pdPASS) {
    int ch = allocate_channel();     /* a counting semaphore only tracks quantity; assignment needs its own data structure */
    use_channel(ch);
    release_channel(ch);
    xSemaphoreGive(xPool);
}
```

A counting semaphore tracks *how many* resources are free, not *which* ones. Selecting the specific resource requires a separate protected data structure.

#### Semaphore Properties That Differ From Mutexes

| Property | Semaphore | Mutex |
| --- | --- | --- |
| Ownership | None: any task or ISR can give | The task that took it must give it |
| Priority inheritance | Not provided | Provided by most RTOS mutexes |
| Intended use | Signaling, counting | Mutual exclusion |
| Use from ISR | Give is allowed (ISR variant) | Not permitted |
| Recursive acquisition | Not applicable | Available in recursive variants |

#### Rendezvous (Task Synchronization)

Two semaphores can synchronize two tasks so that each waits for the other to reach a point (a **rendezvous**):

```c
SemaphoreHandle_t xAArrived, xBArrived;    /* both created binary, initially empty */

void vTaskA(void *pv)
{
    for (;;) {
        do_phase_one_A();
        xSemaphoreGive(xAArrived);
        xSemaphoreTake(xBArrived, portMAX_DELAY);   /* wait for B */
        do_phase_two_A();
    }
}

void vTaskB(void *pv)
{
    for (;;) {
        do_phase_one_B();
        xSemaphoreGive(xBArrived);
        xSemaphoreTake(xAArrived, portMAX_DELAY);   /* wait for A */
        do_phase_two_B();
    }
}
```

Each task gives its own semaphore **before** taking the other's, so neither can deadlock waiting while holding the other up. Reversing the order (take then give) would deadlock both tasks.

### Mutexes

A **mutex** (mutual exclusion lock) protects a shared resource so that only one task at a time executes the critical section guarded by it. Unlike a semaphore, a mutex has **ownership**: the task that locks it is the only one permitted to unlock it, and the kernel records the owner. This ownership information is what enables priority inheritance.

#### Priority Inversion and Protocols

**Priority inversion** occurs when a high-priority task is blocked waiting for a resource held by a low-priority task, while a medium-priority task preempts the low-priority holder. The high-priority task is then delayed by a lower-priority one for an unbounded time.

```mermaid
sequenceDiagram
    participant L as Low priority task
    participant M as Medium priority task
    participant H as High priority task
    Note over L: Locks mutex
    Note over H: Becomes ready, preempts Low
    H->>L: Tries to lock mutex (blocks)
    Note over L: Resumes, still holds the mutex
    Note over M: Becomes ready, preempts Low
    Note over H,M: Without inheritance: High waits while Medium runs
    Note over M: Finishes
    Note over L: Resumes, unlocks mutex
    Note over H: Acquires mutex, runs
```

| Protocol | Mechanism | Properties |
| --- | --- | --- |
| **Priority Inheritance (PI)** | The lock holder temporarily takes the priority of the highest-priority waiter | Bounds blocking, transitive through chains of locks; does not prevent deadlock; may allow chained blocking |
| **Priority Ceiling Protocol (PCP)** | Each mutex has a ceiling priority; a task may lock only if its priority exceeds the ceilings of locks held by others | Prevents deadlock; a task is blocked at most once per release by one critical section |
| **Immediate Ceiling / Priority Protect** | The holder runs at the mutex's ceiling priority as soon as it locks | Simple to implement; prevents deadlock for the covered resources; blocking at most one critical section |

In FreeRTOS, mutexes created with `xSemaphoreCreateMutex()` implement priority inheritance, while binary semaphores do not. POSIX exposes the protocol through `PTHREAD_PRIO_INHERIT` and `PTHREAD_PRIO_PROTECT` mutex attributes. Zephyr's `k_mutex` implements priority inheritance. Protocol support and details vary by kernel and version.

#### Blocking Time in Schedulability Analysis

When priority inheritance or a ceiling protocol is used, the worst-case blocking time $B_i$ of task $i$ enters response-time analysis:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

Here $C_i$ is the worst-case execution time, $hp(i)$ is the set of higher-priority tasks, and $T_j$ is the period of task $j$. Under the immediate ceiling protocol, a simplified bound is that $B_i$ equals the longest critical section, among lower-priority tasks, on any resource whose ceiling is at least the priority of task $i$. Keeping critical sections short therefore directly reduces $B_i$. [Inference: precise blocking bounds depend on the protocol and on nested locking patterns, so verify against the analysis method in use.]

#### FreeRTOS Mutex API

```c
SemaphoreHandle_t xCfgMutex = xSemaphoreCreateMutex();   /* priority inheritance */

typedef struct { int32_t kp; int32_t ki; int32_t kd; } pid_cfg_t;
static pid_cfg_t g_cfg;

int cfg_update(const pid_cfg_t *n)
{
    if (xSemaphoreTake(xCfgMutex, pdMS_TO_TICKS(5)) != pdPASS) {
        return -1;                           /* could not lock in time: report, do not hang */
    }
    g_cfg = *n;                              /* keep the critical section short */
    xSemaphoreGive(xCfgMutex);
    return 0;
}

int cfg_snapshot(pid_cfg_t *out)
{
    if (xSemaphoreTake(xCfgMutex, pdMS_TO_TICKS(5)) != pdPASS) {
        return -1;
    }
    *out = g_cfg;
    xSemaphoreGive(xCfgMutex);
    return 0;
}
```

A control task that needs consistent parameters should copy them out under the lock (a snapshot) and then work on its private copy, so the lock is not held during computation.

#### Recursive Mutexes

A **recursive mutex** can be locked repeatedly by the task that already holds it, and it is released only after an equal number of unlock calls. It exists for call paths in which a function that holds a lock calls another function that locks the same mutex. In FreeRTOS this uses `xSemaphoreCreateRecursiveMutex()` with `xSemaphoreTakeRecursive()` and `xSemaphoreGiveRecursive()`. Heavy reliance on recursive mutexes can indicate unclear lock ownership, so restructuring so that internal functions assume the lock is already held is usually clearer.

#### Deadlock

A **deadlock** is a state in which tasks wait on each other forever. It requires four conditions simultaneously (the Coffman conditions): mutual exclusion, hold and wait, no preemption of held resources, and circular wait. Break at least one:

| Technique | Condition Broken |
| --- | --- |
| Lock ordering (always acquire locks in one global order) | Circular wait |
| Acquire all needed locks at once, or none | Hold and wait |
| Timeouts on lock acquisition, with release and retry | No preemption |
| Priority ceiling protocol | Circular wait (for covered resources) |
| Avoid nested locks (use a gatekeeper task instead) | Hold and wait |

```c
/* Deadlock-prone: opposite lock orders */
void taskA(void) { take(mutexX); take(mutexY); /* ... */ give(mutexY); give(mutexX); }
void taskB(void) { take(mutexY); take(mutexX); /* ... */ give(mutexX); give(mutexY); }

/* Fix: both tasks take X before Y */
```

#### Mutex Rules in RTOS Practice

**Key Points**

- Do not take a mutex from an ISR. A mutex has an owner task and can cause the caller to block, and neither applies to an interrupt.
- Hold a mutex for the shortest time possible and never across a blocking call (such as a long delay or a queue wait) unless unavoidable.
- A task must unlock only the mutexes it locked. Giving a mutex from a different task is invalid.
- Use a timeout and handle the failure path. A lock that cannot be acquired within the budget is a detectable fault.
- Do not use a mutex for event signaling between tasks. Use a semaphore, notification, or event group, which have no ownership requirement.

#### Critical Sections and Scheduler Locking

For very short accesses to data shared with an **ISR**, a mutex cannot be used. Alternatives:

| Mechanism | Scope | Cost |
| --- | --- | --- |
| Disable interrupts (global or up to a priority mask) | Excludes both tasks and ISRs | Adds interrupt latency for the duration; keep to a few instructions |
| Scheduler lock (suspend task switching) | Excludes other tasks only; interrupts still run | Delays higher-priority task wake-ups for the duration |
| Atomic operations | Single variables | Lowest cost; only for operations the hardware supports atomically |
| Lock-free single-producer, single-consumer ring buffer | One writer, one reader | No blocking; needs correct memory ordering |

```c
taskENTER_CRITICAL();              /* masks interrupts at or below the configured kernel priority on many ports */
shared_counter++;                  /* keep to a handful of instructions */
taskEXIT_CRITICAL();
```

On Arm Cortex-M ports, FreeRTOS critical sections typically mask interrupts at or below `configMAX_SYSCALL_INTERRUPT_PRIORITY`, while interrupts of higher priority stay enabled and must not call kernel APIs. Behavior varies by port. The time spent with interrupts masked adds to worst-case interrupt latency:

$$L_{irq,max} = L_{hw} + \max\left( t_{cs,max},\ t_{isr,higher} \right)$$

where $t_{cs,max}$ is the longest interrupt-masked section in the system and $t_{isr,higher}$ is the longest running higher-priority ISR. [Inference: this is a simplified model that ignores nesting and tail-chaining, so measure on the target.]

### Event Groups (Event Flags)

An **event group** (event flags, event bits) is a set of bits, each representing a condition, held in a kernel object. Tasks can wait for **any** or **all** of a chosen subset of bits, and other contexts set bits to signal conditions. This is useful when a task depends on a combination of independent events.

#### Characteristics

| Aspect | Description |
| --- | --- |
| Representation | A word of flags (FreeRTOS reserves some high bits for kernel use, so usable bits are 8 on 16-bit-tick configurations or 24 on 32-bit-tick configurations) |
| Wait semantics | Wait for ANY of the bits or ALL of the bits; optionally clear the bits on exit |
| Broadcast | Setting a bit can release multiple waiting tasks at once |
| Memory | No queuing of repeated sets: a bit is simply set or clear |
| ISR use | Setting bits from an ISR is supported through a deferred call to the timer daemon task in some kernels (FreeRTOS `xEventGroupSetBitsFromISR`), which adds latency and requires the timer task to run |

Because a bit records only "set" or "clear," event groups do not count occurrences. If an event can occur twice before the waiter runs, one occurrence is lost.

#### FreeRTOS Event Group Example

```c
#include "FreeRTOS.h"
#include "event_groups.h"

#define EVT_SENSOR_READY   (1u << 0)
#define EVT_NET_UP         (1u << 1)
#define EVT_CALIBRATED     (1u << 2)
#define EVT_ALL_READY      (EVT_SENSOR_READY | EVT_NET_UP | EVT_CALIBRATED)

static EventGroupHandle_t xEvt;

void init(void) { xEvt = xEventGroupCreate(); }

/* Various tasks set their bit when their stage completes */
void sensor_driver_ready(void) { xEventGroupSetBits(xEvt, EVT_SENSOR_READY); }
void network_connected(void)   { xEventGroupSetBits(xEvt, EVT_NET_UP); }
void calibration_done(void)    { xEventGroupSetBits(xEvt, EVT_CALIBRATED); }

/* Application task waits for ALL three before starting normal operation */
void vAppTask(void *pv)
{
    EventBits_t bits = xEventGroupWaitBits(
        xEvt,
        EVT_ALL_READY,          /* bits to wait for */
        pdFALSE,                /* do not clear on exit (these are state flags) */
        pdTRUE,                 /* wait for ALL bits */
        pdMS_TO_TICKS(30000));  /* timeout */

    if ((bits & EVT_ALL_READY) == EVT_ALL_READY) {
        run_normal_operation();
    } else {
        report_startup_fault(bits);      /* the returned bits show which stage is missing */
    }
    vTaskDelete(NULL);
}
```

#### Event Group as a Barrier

`xEventGroupSync()` implements a **barrier**: each task sets its own bit and waits until all participating bits are set, then all are released together. This is used when several tasks must finish a phase before any starts the next (for example, parallel sample acquisition before a fusion step).

#### Events Versus Semaphores Versus Queues

| Question | Best Choice |
| --- | --- |
| Must each occurrence be counted or carry data? | Queue or counting semaphore |
| Is it a single state or latched condition ("system is initialized")? | Event flag |
| Must a task wait for a logical AND or OR of several conditions? | Event group |
| Is it one producer signaling one consumer, one occurrence at a time? | Binary semaphore or task notification |
| Must several tasks be released simultaneously by one occurrence? | Event group (broadcast) |

### Direct-to-Task Notifications

Many kernels provide a lightweight per-task signaling mechanism that avoids creating a separate kernel object. In FreeRTOS, each task has a notification value (one or more 32-bit words, depending on configuration) that other contexts can update with `xTaskNotifyGive()`, `xTaskNotify()`, or ISR variants, and the task reads with `ulTaskNotifyTake()` or `xTaskNotifyWait()`.

| Use as | Mechanism |
| --- | --- |
| Binary semaphore | `xTaskNotifyGive()` / `ulTaskNotifyTake(pdTRUE, ...)` |
| Counting semaphore | `xTaskNotifyGive()` / `ulTaskNotifyTake(pdFALSE, ...)` |
| Event flags | `xTaskNotify(..., eSetBits)` / `xTaskNotifyWait()` |
| Single-value mailbox | `xTaskNotify(..., eSetValueWithOverwrite)` |

Notifications use less RAM and generally run faster than the equivalent semaphore or event group, according to the FreeRTOS documentation (the speedup depends on port and configuration). Their limitations are that the **receiver must be a single, known task** (multiple tasks cannot wait on the same notification), and that a notification cannot be sent to a task from an ISR in a way that buffers data beyond the notification value. They are an efficient choice for ISR-to-task wake-up.

```c
static TaskHandle_t xRxTask;

void UART_RX_IRQHandler(void)
{
    BaseType_t xWoken = pdFALSE;
    uart_clear_irq();
    vTaskNotifyGiveFromISR(xRxTask, &xWoken);
    portYIELD_FROM_ISR(xWoken);
}

void vRxTask(void *pv)
{
    for (;;) {
        uint32_t n = ulTaskNotifyTake(pdFALSE, pdMS_TO_TICKS(100));   /* returns the count, decrements by one */
        if (n == 0) { handle_timeout(); continue; }
        while (n--) { handle_one_event(); }
    }
}
```

### Cross-Kernel API Comparison

API names differ between kernels, but the concepts map closely.

| Concept | FreeRTOS | Zephyr | POSIX / Linux | CMSIS-RTOS2 |
| --- | --- | --- | --- | --- |
| Message queue | `xQueueCreate`, `xQueueSend`, `xQueueReceive` | `k_msgq_*`, `k_fifo_*`, `k_queue_*` | `mq_open`, `mq_send`, `mq_receive` | `osMessageQueue*` |
| Binary / counting semaphore | `xSemaphoreCreateBinary`, `xSemaphoreCreateCounting` | `k_sem_init`, `k_sem_give`, `k_sem_take` | `sem_init`, `sem_post`, `sem_wait` | `osSemaphore*` |
| Mutex | `xSemaphoreCreateMutex` (priority inheritance) | `k_mutex_*` (priority inheritance) | `pthread_mutex_*` (with `PTHREAD_PRIO_INHERIT`) | `osMutex*` (with `osMutexPrioInherit`) |
| Event flags | `xEventGroup*` | `k_event_*` | Condition variables (`pthread_cond_*`) approximate this | `osEventFlags*` |
| Task notification | `xTaskNotify*` | `k_poll_signal` (related) | Signals / `eventfd` (approximate) | `osThreadFlags*` |

A short Zephyr example for contrast:

```c
#include <zephyr/kernel.h>

K_MSGQ_DEFINE(sample_q, sizeof(int32_t), 8, 4);    /* item size, length, alignment */
K_SEM_DEFINE(data_ready, 0, 1);                    /* initial 0, limit 1 (binary) */
K_MUTEX_DEFINE(cfg_lock);

void producer(void)
{
    int32_t v = read_sensor();
    if (k_msgq_put(&sample_q, &v, K_NO_WAIT) != 0) {
        /* full: drop and count */
    }
    k_sem_give(&data_ready);
}

void consumer(void)
{
    int32_t v;
    if (k_sem_take(&data_ready, K_MSEC(100)) == 0 &&
        k_msgq_get(&sample_q, &v, K_NO_WAIT) == 0) {
        k_mutex_lock(&cfg_lock, K_MSEC(5));
        apply_config(v);
        k_mutex_unlock(&cfg_lock);
    }
}
```

Exact macro and API signatures vary by Zephyr version, so check the documentation for the version in use.

### Design Patterns

| Pattern | Primitives | Description |
| --- | --- | --- |
| Deferred interrupt handler | ISR gives semaphore or notification; task takes | Keeps ISRs short; moves work under scheduler control |
| Producer-consumer pipeline | Bounded queues between stages | Back-pressure and bounded buffering |
| Gatekeeper | One task owns a resource; clients send requests via a queue | Removes the need for a mutex on that resource and avoids priority inversion on it |
| Request-reply | Request queue plus a per-client reply queue or semaphore | Synchronous call across tasks |
| Latest-value mailbox | Length-1 queue with overwrite | Sensor data for firm real-time consumers |
| Barrier / rendezvous | Event group sync, or paired semaphores | Phase synchronization |
| Resource pool | Counting semaphore plus protected free list | Limited identical resources |
| Readers-writer access | Mutex plus reader count, or per-reader snapshot copies | Many reads, rare writes |
| Supervisor heartbeat | Each task sets an event bit; the supervisor checks all bits before feeding the watchdog | Liveness monitoring |

```mermaid
flowchart LR
    ISR["ADC DMA ISR"] -->|"notify"| ACQ["Acquisition task"]
    ACQ -->|"queue: samples"| CTRL["Control task"]
    CTRL -->|"queue: telemetry"| GK["Comms gatekeeper task"]
    GK --> LINK["Serial or network link"]
    CFG["Config task"] -->|"mutex-protected snapshot"| CTRL
    ACQ -.->|"event bit: alive"| SUP["Supervisor task"]
    CTRL -.->|"event bit: alive"| SUP
    GK -.->|"event bit: alive"| SUP
    SUP --> WDT["Hardware watchdog"]
```

### Worked Example: Request-Reply Gatekeeper With Supervisor

This FreeRTOS example builds a shared **SPI flash** service. A gatekeeper task is the only code that touches the device. Client tasks send requests through a queue and wait for a reply on a per-request semaphore, and a supervisor monitors liveness through an event group. It shows queues for data and requests, a binary semaphore for completion, a mutex for a small shared statistics structure, and event bits for heartbeat supervision. Hardware access functions are placeholders to be implemented per board, and API names follow FreeRTOS, so verify against the kernel version in use.

**Example**

```c
#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"
#include "semphr.h"
#include "event_groups.h"
#include <stdint.h>
#include <string.h>

#define PRIO_SUPERVISOR  (tskIDLE_PRIORITY + 1)
#define PRIO_CLIENT      (tskIDLE_PRIORITY + 2)
#define PRIO_FLASH       (tskIDLE_PRIORITY + 3)

#define HB_FLASH   (1u << 0)
#define HB_CLIENT  (1u << 1)
#define HB_ALL     (HB_FLASH | HB_CLIENT)

typedef enum { OP_READ, OP_WRITE } flash_op_t;

typedef struct {
    flash_op_t        op;
    uint32_t          addr;
    uint8_t          *buf;        /* caller-owned; valid until the reply semaphore is given */
    uint16_t          len;
    SemaphoreHandle_t done;       /* given by the gatekeeper on completion */
    int32_t          *result;     /* caller-owned result slot */
} flash_req_t;

static QueueHandle_t      xFlashQ;       /* requests to the gatekeeper */
static SemaphoreHandle_t  xStatsMutex;   /* protects stats */
static EventGroupHandle_t xHeartbeat;

static struct { uint32_t reads; uint32_t writes; uint32_t errors; } stats;

/* Platform-specific placeholders */
extern int32_t spi_flash_read(uint32_t addr, uint8_t *buf, uint16_t len);
extern int32_t spi_flash_write(uint32_t addr, const uint8_t *buf, uint16_t len);
extern void    wdt_feed(void);

/* Gatekeeper: sole owner of the SPI flash device */
static void vFlashTask(void *pv)
{
    (void)pv;
    flash_req_t req;

    for (;;) {
        if (xQueueReceive(xFlashQ, &req, pdMS_TO_TICKS(500)) == pdPASS) {
            int32_t rc;
            if (req.op == OP_READ) rc = spi_flash_read(req.addr, req.buf, req.len);
            else                   rc = spi_flash_write(req.addr, req.buf, req.len);

            *req.result = rc;

            if (xSemaphoreTake(xStatsMutex, pdMS_TO_TICKS(2)) == pdPASS) {
                if (rc != 0)                 stats.errors++;
                else if (req.op == OP_READ)  stats.reads++;
                else                         stats.writes++;
                xSemaphoreGive(xStatsMutex);
            }
            xSemaphoreGive(req.done);        /* wake the client */
        }
        xEventGroupSetBits(xHeartbeat, HB_FLASH);   /* alive even when idle (queue timeout) */
    }
}

/* Client API: synchronous read with timeout */
int32_t flash_read_sync(uint32_t addr, uint8_t *buf, uint16_t len, TickType_t timeout)
{
    int32_t result = -1;
    flash_req_t req = {
        .op = OP_READ, .addr = addr, .buf = buf, .len = len,
        .done = xSemaphoreCreateBinary(), .result = &result
    };
    if (req.done == NULL) return -2;

    int32_t rc = -3;                                   /* queue full or timed out */
    if (xQueueSend(xFlashQ, &req, timeout) == pdPASS) {
        if (xSemaphoreTake(req.done, timeout) == pdPASS) {
            rc = result;
        } else {
            rc = -4;   /* timed out waiting for completion; the gatekeeper may still hold pointers into
                          buf and result. A production design must handle this case explicitly
                          (see Design Notes) rather than returning and reusing those buffers. */
        }
    }
    /* When rc == -4, do not delete the semaphore or reuse buf/result until the request is known to be complete. */
    if (rc != -4) {
        vSemaphoreDelete(req.done);
    }
    return rc;
}

/* Example client */
static void vClientTask(void *pv)
{
    (void)pv;
    static uint8_t page[256];
    for (;;) {
        int32_t rc = flash_read_sync(0x1000, page, sizeof(page), pdMS_TO_TICKS(50));
        if (rc == 0) {
            /* use data */
        }
        xEventGroupSetBits(xHeartbeat, HB_CLIENT);
        vTaskDelay(pdMS_TO_TICKS(100));
    }
}

/* Supervisor: feeds the watchdog only if all tasks reported since the last check */
static void vSupervisorTask(void *pv)
{
    (void)pv;
    for (;;) {
        vTaskDelay(pdMS_TO_TICKS(1000));
        EventBits_t bits = xEventGroupClearBits(xHeartbeat, HB_ALL);   /* returns bits before clearing */
        if ((bits & HB_ALL) == HB_ALL) {
            wdt_feed();
        }
        /* else: do not feed; the watchdog resets the system */
    }
}

void app_start(void)
{
    xFlashQ     = xQueueCreate(8, sizeof(flash_req_t));
    xStatsMutex = xSemaphoreCreateMutex();
    xHeartbeat  = xEventGroupCreate();
    configASSERT(xFlashQ && xStatsMutex && xHeartbeat);

    xTaskCreate(vFlashTask,      "flash", 512, NULL, PRIO_FLASH,      NULL);
    xTaskCreate(vClientTask,     "cli",   512, NULL, PRIO_CLIENT,     NULL);
    xTaskCreate(vSupervisorTask, "sup",   256, NULL, PRIO_SUPERVISOR, NULL);

    vTaskStartScheduler();
}
```

**Output**

Expected behavior (design intent, verify by test):

```text
Client read request  -> queued -> gatekeeper reads flash -> semaphore given -> client resumes
Flash busy / queue full -> client send times out after 50 ms and receives rc = -3
Gatekeeper hung      -> HB_FLASH bit not set -> supervisor stops feeding the watchdog -> reset
Client hung          -> HB_CLIENT bit not set -> same supervisor response
```

**Design Notes**

- **Gatekeeper instead of a mutex on the device**: only one task ever touches the SPI flash, so no lock is needed on the device and no priority inversion can arise on it. Request ordering and back-pressure are visible in one queue.
- **Queue carries a request descriptor by value**, including pointers to caller-owned buffers. The pointer rule is that the caller must keep `buf` and `result` valid until the completion semaphore is given. The timeout path (`rc == -4`) is the dangerous case, because the gatekeeper may still write into `buf` and `result` after the client gave up. Robust options are: have the client wait without timeout once a request is accepted (with the gatekeeper's own bounded operation time guaranteeing completion), allocate request buffers from a pool owned by the gatekeeper and copy results back only if the client is still waiting, or add a cancellation flag checked by the gatekeeper.
- **Per-request semaphore creation** in `flash_read_sync` calls the allocator on every request, which is not deterministic. In a production design, use a statically allocated semaphore per client task (or the client's task notification) instead of creating and deleting one per call.
- **Heartbeat via event bits**: the supervisor clears all bits atomically and checks which were set. `xEventGroupClearBits()` returns the value of the group before clearing, so no set is lost between read and clear.
- **Mutex scope**: `xStatsMutex` guards only short counter updates and uses a 2 ms timeout. If the mutex cannot be taken, the update is skipped rather than blocking the gatekeeper. Simple counters could also use atomic increments, which avoid the lock entirely.
- **Priorities**: the gatekeeper has a higher priority than its clients so requests are served promptly. Because clients block on a semaphore and the gatekeeper is the only holder of the device, no inheritance chain is involved. Where a client must receive priority treatment, consider priority-ordered requests or priority inheritance through a mutex-protected request slot.
- Production safety functions require independent mechanisms beyond application-level supervision. [Inference: requirements depend on the applicable standard and risk assessment.]

### Memory, Determinism, and Cost Considerations

| Concern | Guidance |
| --- | --- |
| Dynamic creation | Create all ITC objects at startup. Runtime creation and deletion consumes heap and has nondeterministic timing. |
| Static allocation | Use the kernel's static creation APIs (for example `xQueueCreateStatic`) so memory use is visible at link time and no heap-failure path exists. |
| Queue memory | Roughly `length * item_size` plus a small kernel header per queue. [Unverified: header size varies by kernel and configuration.] |
| Copy cost | Time to copy an item scales with its size. For large items, queue a pointer to a pooled buffer. |
| Interrupt-masked time | Kernel queue and semaphore operations briefly mask interrupts or lock the scheduler internally. [Unverified: the duration depends on the port and item size, so measure it for worst-case latency analysis.] |
| Waiter lists | Operations on an object with many waiting tasks can take longer, since the kernel must find the highest-priority waiter. |

The CPU cost of passing messages can be folded into the sender's and receiver's execution budgets:

$$C_{send} = C_{call} + C_{copy}(s), \qquad C_{copy}(s) \approx c_0 + c_1 s$$

where $s$ is the item size in bytes, $c_0$ is the fixed per-call overhead, and $c_1$ is the per-byte copy cost. Measure $c_0$ and $c_1$ on the target to obtain defensible worst-case bounds. [Inference: the linear model is a first-order approximation that ignores cache effects.]

### Common Failure Modes and Debugging

| Failure Mode | Symptom | Cause |
| --- | --- | --- |
| Priority inversion | A high-priority task misses deadlines intermittently | Binary semaphore used for mutual exclusion, or no inheritance protocol |
| Deadlock | Tasks permanently Blocked, watchdog resets | Circular lock acquisition order, or nested locks with no timeout |
| Lost events | Occasional missed interrupt handling | Binary semaphore or event bit used where every occurrence matters |
| Queue overflow | Dropped messages, stale data | Consumer too slow, queue too short, or no flow control |
| Dangling pointer | Corrupted data after sending a pointer | Pointer to a stack variable or buffer reused before the receiver finished |
| Unbounded wait | Task hangs when an event never arrives | `portMAX_DELAY` or an equivalent infinite timeout in a deadline-bearing task |
| Kernel assertion or hard fault | Crash when signaling from an interrupt | Non-ISR API called from an ISR, or an ISR above the kernel-safe priority calling kernel APIs |
| Missed wake-up | A task never wakes despite a send | Forgetting `portYIELD_FROM_ISR` delays the switch to the next tick, or signaling the wrong object |
| Starvation | Low-priority tasks never run | A high-priority task polls or loops without blocking |

Diagnostic aids include RTOS-aware debuggers that list tasks and the objects they are blocked on, trace tools (Percepio Tracealyzer, SEGGER SystemView) that show send, receive, and take events on a timeline, queue-registry names for readable debug views, and counters for drops and timeouts as shown in the worked examples. Instrumentation consumes CPU time, so keep it light in time-critical paths.

### Selection Guide

```mermaid
flowchart TD
    A["Contexts must coordinate"] --> B{"Is data being transferred?"}
    B -- Yes --> C{"One reader and one writer, byte stream or variable messages?"}
    C -- Yes --> D["Stream or message buffer"]
    C -- No --> E["Queue (copy small items, pass pooled pointers for large)"]
    B -- No --> F{"Protecting a shared resource?"}
    F -- Yes --> G{"Can a single task own the resource?"}
    G -- Yes --> H["Gatekeeper task plus queue"]
    G -- No --> I["Mutex with priority inheritance or ceiling"]
    F -- No --> J{"Waiting for a combination of conditions?"}
    J -- Yes --> K["Event group"]
    J -- No --> L{"Must every occurrence be counted?"}
    L -- Yes --> M["Counting semaphore or queue"]
    L -- No --> N{"Single known receiver task?"}
    N -- Yes --> O["Task notification"]
    N -- No --> P["Binary semaphore"]
```

| Requirement | Primitive | Watch Out For |
| --- | --- | --- |
| ISR wakes one task | Task notification or binary semaphore | Events are not queued |
| ISR delivers data | Queue (ISR variant) or ring buffer plus notification | Queue length versus burst size |
| Protect shared struct between tasks | Mutex | Hold time; deadlock; never in an ISR |
| Protect variable shared with an ISR | Short critical section or atomic | Interrupt latency impact |
| Wait for several conditions | Event group | Bits do not count occurrences |
| Limited pool of N identical resources | Counting semaphore plus free list | Semaphore tracks quantity, not identity |
| Serialize access to a device | Gatekeeper task | Request ownership and timeout handling |
| Liveness supervision | Event bits plus watchdog | Bits must be cleared and checked atomically |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using a binary semaphore as a mutex | Unbounded priority inversion; no ownership check | Use a priority-inheriting mutex |
| Using a mutex for signaling | Invalid ownership; undefined behavior on some kernels | Use a semaphore, notification, or event group |
| Taking a mutex in an ISR | Kernel assertion or corruption | Defer to a task, or use a critical section for tiny updates |
| Sending a pointer to a local variable | Dangling reference | Copy by value, or use pooled buffers with a clear ownership rule |
| Infinite timeouts in deadline-bearing tasks | Silent hangs | Use finite timeouts with a defined fallback |
| Ignoring the return value of send/take | Silent data loss or unprotected access | Check results and count failures |
| Calling a non-ISR API from an ISR | Corruption or fault | Use `FromISR` variants and respect kernel interrupt priorities |
| Holding a mutex across a blocking call | Long blocking for other tasks | Release before blocking; copy data out under the lock |
| Nested locks in inconsistent order | Deadlock | Global lock ordering or a gatekeeper |
| Queue too short for bursts | Dropped data | Size from burst analysis and verify with stress tests |
| Event bits expected to count | Lost occurrences | Use a queue or counting semaphore |
| Multiple writers on a stream buffer | Corrupted stream | One writer only, or add external locking |
| Forgetting the yield-from-ISR request | Added latency until the next tick | Always propagate the woken flag |
| Per-message dynamic allocation | Nondeterministic timing, fragmentation | Pre-allocated pools and static creation |
| Releasing a resource from a different task than the owner | Mutex invariants broken | Give mutexes only from the locking task |

**Conclusion**

Queues, semaphores, mutexes, and event groups each solve a distinct coordination problem. Queues transfer data with bounded buffering and a defined overflow policy. Semaphores signal events and count resources, with binary semaphores suited to ISR-to-task wake-up and counting semaphores to tracking quantity. Mutexes provide ownership-based mutual exclusion, and with priority inheritance or ceiling protocols they keep blocking time bounded and analyzable. Event groups let tasks wait on combinations of conditions and support barriers and supervision. Direct task notifications offer a lighter alternative for single-receiver signaling. Robust CPS software uses the primitive that matches the actual need, keeps critical sections short, bounds every wait with a timeout, defines what happens on overflow or timeout, prefers gatekeeper tasks over scattered locking, and validates worst-case latency and blocking on the target hardware.

**Related Topics**

- Priority inheritance and priority ceiling protocols in depth
- Response-time analysis with blocking and interrupt interference
- Lock-free data structures and memory ordering on multicore processors
- Message-passing IPC in microkernel RTOSes
- Condition variables and monitors
- Software timers and the timer daemon task
- Interrupt handling and deferred processing
- Memory pools and deterministic allocation
- POSIX real-time extensions: message queues, semaphores, and signals
- Multicore synchronization: spinlocks, inter-processor interrupts, and cache coherence effects
- Deadlock detection and avoidance in embedded systems
- Watchdog and supervision architectures
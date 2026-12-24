## Design Patterns for Embedded and Real Time Software


### Scope and Context

Design patterns for embedded and real-time software are reusable solutions to recurring problems in systems that interact with physical hardware under **timing, memory, power, and reliability constraints**. In robotics and automation, these patterns govern how sensor acquisition, control loops, actuator drivers, safety supervision, and communication stacks are organized on microcontrollers, PLCs, RTOS-based controllers, and embedded Linux platforms.

Key differences from general-purpose software design:

- **Determinism over throughput**: A late correct answer is often a wrong answer (deadline semantics).
- **Static resource budgets**: Memory (often KBs), CPU cycles, stack depth, and energy are bounded and analyzed at design time.
- **Hardware coupling**: Interrupts, DMA, registers, and peripherals shape the architecture.
- **Fault tolerance and safety**: Watchdogs, redundancy, and safe states are architectural concerns, not afterthoughts.

**Real-time terminology refresher:**

- **Hard real-time**: Missing a deadline is a system failure (e.g., motor current loop, airbag deployment).
- **Firm real-time**: A late result is discarded but the system survives (e.g., dropped video frame in vision-guided picking).
- **Soft real-time**: Late results degrade quality (e.g., UI updates, telemetry logging).
- **Jitter**: Variation in the timing of a periodic event around its nominal period.
- **WCET (Worst-Case Execution Time)**: Upper bound on the time a task takes to execute on given hardware.

---

### 1. Pattern Landscape Overview

```mermaid
flowchart TD
    A[Embedded & Real-Time Patterns] --> B[Structural / Architectural]
    A --> C[Concurrency & Scheduling]
    A --> D[Hardware Interaction]
    A --> E[Memory Management]
    A --> F[Safety & Reliability]
    A --> G[Communication & Data Flow]

    B --> B1[Layered / HAL]
    B --> B2[Superloop]
    B --> B3[Component / Port-Adapter]

    C --> C1[Cyclic Executive]
    C --> C2[Preemptive Priority RTOS]
    C --> C3[Active Object]
    C --> C4[Event-Driven / State Machine]

    D --> D1[Interrupt Service Routine + Deferred Work]
    D --> D2[Polling / Hybrid]
    D --> D3[DMA Double Buffer]
    D --> D4[Hardware Proxy / Driver]

    E --> E1[Static Allocation]
    E --> E2[Memory Pool]
    E --> E3[Ring Buffer]

    F --> F1[Watchdog]
    F --> F2[Heartbeat / Monitor]
    F --> F3[Safe State / Fail-Safe]
    F --> F4[Redundancy: Homogeneous / Heterogeneous]

    G --> G1[Publish-Subscribe]
    G --> G2[Message Queue / Mailbox]
    G --> G3[Blackboard]
    G --> G4[Command Pattern]
```

---

### 2. Structural and Architectural Patterns

#### 2.1 Superloop (Foreground/Background)

A single infinite loop calls tasks sequentially (background), while interrupts handle time-critical events (foreground).

```c
volatile bool tick_flag = false;

void SysTick_Handler(void) { tick_flag = true; }   // foreground

int main(void) {
    hw_init();
    for (;;) {                                      // background
        if (tick_flag) {
            tick_flag = false;
            read_sensors();
            run_control();
            write_actuators();
        }
        low_priority_housekeeping();
    }
}
```

**Key Points**

- Simplest possible architecture; minimal RAM and no scheduler overhead.
- Worst-case latency equals the longest task in the loop; adding features degrades timing of everything.
- Shared variables between ISR and loop must be `volatile` and, when multi-byte, accessed atomically.
- Suitable for small sensor nodes, simple motor controllers; poorly suited to systems with many independent timing requirements.

#### 2.2 Layered Architecture and Hardware Abstraction Layer (HAL)

Software is separated into layers: application, middleware/services, drivers, HAL, hardware. Upper layers depend only on the abstract interface below.

```plaintext
Application (motion planner, state machine)
Services (control loops, filters, comms protocol)
Device Drivers (IMU, encoder, motor driver IC)
HAL (GPIO, SPI, I2C, PWM, ADC, timers)
Hardware / MCU registers
```

**Key Points**

- Enables portability across MCU families and host-based simulation (compile the application against a mock HAL).
- Costs: indirection overhead, potentially larger code size. Mitigate with inlining, link-time optimization, or compile-time binding.
- Avoid "layer bridging" that lets the application touch registers directly, which erodes testability.

#### 2.3 Port and Adapter for Hardware (Hardware Proxy)

A hardware proxy encapsulates register-level details behind an object or struct of function pointers.

```c
typedef struct {
    int  (*init)(void *ctx);
    int  (*read)(void *ctx, uint8_t *buf, size_t len);
    int  (*write)(void *ctx, const uint8_t *buf, size_t len);
} bus_ops_t;

typedef struct { bus_ops_t ops; void *ctx; } bus_t;

// Driver for an IMU depends only on bus_t, not on SPI or I2C.
int imu_read_accel(imu_t *imu, vec3f_t *out) {
    uint8_t raw[6];
    if (imu->bus.ops.read(imu->bus.ctx, raw, sizeof raw) != 0) return -1;
    *out = decode_accel(raw);
    return 0;
}
```

**Key Points**

- Allows swapping SPI/I2C/UART implementations and injecting fakes in unit tests.
- Function pointer tables may prevent inlining; in C++ use templates or CRTP for zero-cost static polymorphism.

---

### 3. Concurrency and Scheduling Patterns

#### 3.1 Cyclic Executive (Time-Triggered Schedule)

Tasks run in a fixed, precomputed schedule divided into **minor cycles** (frames) inside a **major cycle** (hyperperiod).

Example with task periods 10 ms, 20 ms, 40 ms and a 10 ms minor cycle, giving a 40 ms major cycle:

| Frame (10 ms) | Tasks executed |
| --- | --- |
| 0 | T10, T20, T40 |
| 1 | T10 |
| 2 | T10, T20 |
| 3 | T10 |

The major cycle is $H = \text{lcm}(T_1, T_2, \dots, T_n)$ and the minor cycle is typically chosen so that it divides all periods and is at least as long as the longest task.

**Key Points**

- Fully deterministic, no preemption, no shared-data races between tasks.
- Rigid: adding a task or changing a period requires rebuilding the schedule.
- Common in safety-critical avionics and industrial controllers (certification-friendly).

#### 3.2 Preemptive Fixed-Priority Scheduling (RTOS)

Tasks have static priorities; the scheduler always runs the highest-priority ready task.

**Rate-Monotonic Scheduling (RMS)** assigns higher priority to shorter periods. For $n$ independent periodic tasks with utilization $U_i = C_i / T_i$ (execution time over period), a sufficient (not necessary) schedulability test is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

As $n \to \infty$, the bound approaches $\ln 2 \approx 0.693$.

**Exact test (response-time analysis)** for task $i$:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

iterated until convergence; schedulable if $R_i \le D_i$. Here $B_i$ is the blocking time from lower-priority tasks holding shared resources and $hp(i)$ is the set of higher-priority tasks.

**Example**

Three tasks: $(C,T) = (1,4), (2,6), (3,12)$ ms.

$$U = \tfrac{1}{4} + \tfrac{2}{6} + \tfrac{3}{12} = 0.25 + 0.333 + 0.25 = 0.833$$

The RMS bound for $n=3$ is about $0.780$, so the sufficient test fails. Response-time analysis is needed: for the lowest-priority task, $R = 3 + \lceil R/4 \rceil \cdot 1 + \lceil R/6 \rceil \cdot 2$. Starting with $R=3$: $R=3+1+2=6$; $R=3+2+2=7$; $R=3+2+4=9$; $R=3+3+4=10$; $R=3+3+4=10$ (converged). $10 \le 12$, so it is schedulable.

**Earliest Deadline First (EDF)** is dynamic-priority and schedulable on a single processor iff $U \le 1$ (for implicit deadlines), but has less predictable overload behavior and is less commonly supported by commercial RTOS kernels.

#### 3.3 Priority Inversion and Resource-Sharing Protocols

**Priority inversion** occurs when a high-priority task blocks on a resource held by a low-priority task that is preempted by a medium-priority task.

```mermaid
sequenceDiagram
    participant L as Low (holds mutex)
    participant M as Medium
    participant H as High
    L->>L: Lock mutex
    H->>H: Becomes ready, preempts L
    H->>L: Tries to lock mutex (blocks)
    L->>L: Resumes
    M->>M: Becomes ready, preempts L
    Note over H,M: H is indirectly blocked by M (unbounded inversion)
    M->>M: Completes
    L->>L: Unlocks mutex
    H->>H: Finally runs
```

Solutions:

- **Priority Inheritance Protocol (PIP)**: The lock holder temporarily inherits the priority of the highest-priority blocked task. Bounds inversion but does not prevent deadlock or chained blocking.
- **Priority Ceiling Protocol (PCP) / Immediate Ceiling**: Each resource has a ceiling equal to the highest priority of any task that may lock it; a task locking it runs at that ceiling. Prevents deadlock (single-processor) and limits blocking to at most one critical section.

**Key Points**

- Most RTOS mutexes (FreeRTOS mutex, Zephyr `k_mutex`, VxWorks) support priority inheritance; verify the configuration option is enabled, since it is sometimes optional.
- The 1997 Mars Pathfinder resets are the canonical real-world example of unbounded priority inversion.
- Keep critical sections short; prefer message passing over shared state where possible.

#### 3.4 Active Object

Each active object owns a thread (or task) and an event queue; other components communicate with it only by posting events asynchronously. Internal behavior is typically a state machine that processes one event to completion at a time.

```c
typedef struct {
    QueueHandle_t queue;
    TaskHandle_t  task;
    state_t       state;
} gripper_ao_t;

static void gripper_task(void *arg) {
    gripper_ao_t *ao = arg;
    event_t e;
    for (;;) {
        if (xQueueReceive(ao->queue, &e, portMAX_DELAY) == pdTRUE) {
            gripper_dispatch(ao, &e);   // run-to-completion
        }
    }
}

bool gripper_post(gripper_ao_t *ao, const event_t *e) {
    return xQueueSend(ao->queue, e, 0) == pdTRUE;   // non-blocking, may fail if full
}
```

**Key Points**

- Eliminates most explicit locking: state is private to the object's thread.
- Run-to-completion semantics require handlers that never block.
- Queue sizing must be analyzed against worst-case event bursts; define an overflow policy (drop oldest, drop newest, fault).
- Frameworks: QP/C and QP/C++ (Quantum Leaps), Zephyr message queues, ROS 2 executors follow related ideas.

#### 3.5 Event-Driven Finite State Machines

State machines model modes of operation such as `IDLE`, `HOMING`, `RUNNING`, `FAULT`, `E_STOP`.

Common implementations:

1. **Switch/case**: Simple, good for small FSMs.
2. **State table**: Array indexed by `[state][event]` giving next state and action; easy to verify for completeness.
3. **State pattern (function pointer per state)**: Extensible, low overhead.
4. **Hierarchical State Machines (HSM / Statecharts)**: Substates inherit transitions from superstates, reducing duplication (for example, any substate of `OPERATIONAL` reacts to `E_STOP` uniformly).

```c
typedef enum { ST_IDLE, ST_HOMING, ST_RUN, ST_FAULT, ST_COUNT } state_id_t;
typedef enum { EV_START, EV_HOMED, EV_FAULT, EV_RESET, EV_COUNT } event_id_t;

typedef struct { state_id_t next; void (*action)(void); } trans_t;

static const trans_t table[ST_COUNT][EV_COUNT] = {
    [ST_IDLE]   = { [EV_START] = {ST_HOMING, begin_homing} },
    [ST_HOMING] = { [EV_HOMED] = {ST_RUN, enable_drive},
                    [EV_FAULT] = {ST_FAULT, safe_stop} },
    [ST_RUN]    = { [EV_FAULT] = {ST_FAULT, safe_stop} },
    [ST_FAULT]  = { [EV_RESET] = {ST_IDLE, clear_faults} },
};
```

Entries left zero-initialized indicate "event ignored in this state"; make the ignore-or-error policy explicit.

---

### 4. Hardware Interaction Patterns

#### 4.1 Interrupt Service Routine with Deferred Processing (Top Half / Bottom Half)

The ISR does the minimum: acknowledge hardware, capture data, signal a task. Longer processing happens in task context.

```c
void UART_IRQHandler(void) {
    BaseType_t woken = pdFALSE;
    uint8_t b = UART->DR;                       // clear the interrupt source
    xQueueSendFromISR(rx_queue, &b, &woken);    // hand off
    portYIELD_FROM_ISR(woken);                  // switch immediately if needed
}
```

**Key Points**

- Use only ISR-safe API variants (`...FromISR` in FreeRTOS) inside handlers.
- Keep ISRs short and bounded; avoid `printf`, dynamic allocation, and blocking calls.
- Nested-interrupt configurations require care with priorities; on Cortex-M, RTOS-aware interrupts must stay at or below the kernel's maximum syscall priority.
- Mask/unmask discipline: critical sections lengthen worst-case interrupt latency.

#### 4.2 Polling vs Interrupt vs Hybrid

| Approach | Strengths | Weaknesses | Typical use |
| --- | --- | --- | --- |
| Polling | Deterministic, simple, no ISR concurrency | Wastes CPU and power | Fast, high-rate status registers; tight control loops |
| Interrupt-driven | Efficient, low latency | Unpredictable interleaving, priority design needed | Sporadic events (limit switch, comms) |
| Hybrid (interrupt to wake, then poll) | Balances both | More complex | High-rate peripherals with bursty traffic |

#### 4.3 DMA with Double (Ping-Pong) Buffering

DMA fills one buffer while the CPU processes the other, swapping on half-transfer/transfer-complete interrupts.

```mermaid
flowchart LR
    ADC[ADC / Sensor] -->|DMA| BA[Buffer A]
    ADC -->|DMA| BB[Buffer B]
    BA -->|CPU processes while B fills| P[Filter / Control]
    BB -->|CPU processes while A fills| P
```

**Key Points**

- Processing must finish within one buffer fill time, or data is overwritten (overrun).
- On cores with data caches (Cortex-M7, Cortex-A), ensure cache coherency: place DMA buffers in non-cacheable regions or perform explicit clean/invalidate operations.
- Ideal for current sampling in motor control, audio, and high-rate IMU streams.

#### 4.4 Ring (Circular) Buffer

A fixed-size FIFO with head and tail indices; wait-free for a single producer and single consumer when index updates are properly ordered.

```c
typedef struct {
    uint8_t  buf[256];              // power of two for cheap wrap
    volatile uint16_t head;         // written by producer
    volatile uint16_t tail;         // written by consumer
} ring_t;

static inline bool ring_put(ring_t *r, uint8_t v) {
    uint16_t next = (r->head + 1) & 255;
    if (next == r->tail) return false;   // full
    r->buf[r->head] = v;
    r->head = next;                      // publish after data write
    return true;
}

static inline bool ring_get(ring_t *r, uint8_t *v) {
    if (r->head == r->tail) return false; // empty
    *v = r->buf[r->tail];
    r->tail = (r->tail + 1) & 255;
    return true;
}
```

**Key Points**

- Safe for one producer (ISR) and one consumer (task) on single-core MCUs when index accesses are atomic; on multicore or weakly ordered architectures, add memory barriers or use C11 atomics with acquire/release semantics.
- Multiple producers or consumers require locks or a different structure.

---

### 5. Memory Management Patterns

#### 5.1 Static Allocation

All objects are allocated at compile time or during initialization, and never freed. Avoids fragmentation, allocation failure at runtime, and non-deterministic allocator timing. Mandated or strongly recommended by MISRA C, AUTOSAR, and many safety standards (`malloc` after init is commonly prohibited).

#### 5.2 Memory Pool (Fixed-Block Allocator)

Preallocated blocks of one size are handed out from a free list in $O(1)$ time with no fragmentation.

```c
typedef struct block { struct block *next; } block_t;
typedef struct { block_t *free; } pool_t;

void pool_init(pool_t *p, void *mem, size_t block_sz, size_t n) {
    p->free = NULL;
    for (size_t i = 0; i < n; i++) {
        block_t *b = (block_t *)((uint8_t *)mem + i * block_sz);
        b->next = p->free;
        p->free = b;
    }
}
void *pool_alloc(pool_t *p) {
    // must be protected by a critical section if shared
    block_t *b = p->free;
    if (b) p->free = b->next;
    return b;
}
void pool_free(pool_t *p, void *ptr) {
    block_t *b = ptr;
    b->next = p->free;
    p->free = b;
}
```

Commonly used to allocate message/event objects passed through queues.

#### 5.3 Stack Sizing

Each RTOS task has its own stack; worst-case usage must cover the deepest call chain plus interrupt frames. Techniques: static analysis (compiler `-fstack-usage`, tools like `puncover`), stack painting with high-water-mark checks at runtime, and MPU-based stack guard regions.

---

### 6. Communication and Data-Flow Patterns

#### 6.1 Message Queue / Mailbox

Decouples producers from consumers with bounded buffering; supports blocking with timeout.

**Design decisions**: queue depth, copy-by-value vs pass-by-pointer (with pool ownership transfer), overflow policy, and timeout handling.

#### 6.2 Publish-Subscribe

Publishers emit typed topics; subscribers register interest. In embedded systems, this is often implemented with statically registered subscriber tables to maintain determinism.

```mermaid
flowchart LR
    IMU[IMU Driver] -->|imu/data| BUS((Topic Bus))
    ENC[Encoder Driver] -->|wheel/odom| BUS
    BUS --> EKF[State Estimator]
    BUS --> LOG[Logger]
    EKF -->|pose| BUS
    BUS --> NAV[Motion Controller]
```

Related middleware: ROS 2 (DDS-based), micro-ROS for MCUs (with XRCE-DDS), Zephyr zbus, and QP publish-subscribe. QoS settings (reliability, history depth, deadline) map to real-time requirements.

#### 6.3 Blackboard / Shared Data Store

A shared structure holds the latest state (setpoints, estimates, faults). Readers need consistent snapshots.

Patterns for consistency:

- **Mutex-protected struct**: Simple, but can block.
- **Double buffering with pointer swap**: Writer fills a shadow copy and atomically swaps a pointer or index.
- **Sequence lock (seqlock)**: Writer increments a counter before and after writing; readers retry if the counter is odd or changed. Reader never blocks the writer.

```c
typedef struct { volatile uint32_t seq; pose_t data; } seq_pose_t;

pose_t seq_read(const seq_pose_t *s) {
    pose_t copy; uint32_t a, b;
    do {
        a = s->seq;
        __DMB();                 // memory barrier
        copy = s->data;
        __DMB();
        b = s->seq;
    } while ((a & 1) || a != b);
    return copy;
}
```

#### 6.4 Command Pattern

Encapsulates a request as an object (command ID, parameters, timestamp, source). Enables queuing, logging, replay, validation, and arbitration between sources (teleoperation, autonomy, safety layer).

---

### 7. Control Loop Patterns

#### 7.1 Periodic Sample–Compute–Actuate

A timer-triggered task executes: read sensors, compute control law, write actuators, with the timing from a hardware timer rather than software delays to reduce jitter.

A discrete PID controller:

$$u[k] = K_p e[k] + K_i T_s \sum_{j=0}^{k} e[j] + \frac{K_d}{T_s}\left(e[k] - e[k-1]\right)$$

where $T_s$ is the sampling period and $e[k] = r[k] - y[k]$.

```c
float pid_step(pid_t *c, float ref, float meas, float dt) {
    float e = ref - meas;
    c->integral += e * dt;
    // anti-windup: clamp integral
    c->integral = clampf(c->integral, -c->i_max, c->i_max);
    float d = (e - c->prev_e) / dt;
    c->prev_e = e;
    float u = c->kp * e + c->ki * c->integral + c->kd * d;
    return clampf(u, c->u_min, c->u_max);
}
```

**Key Points**

- Use a hardware timer interrupt or a high-priority periodic task; avoid `delay()` loops.
- Use `vTaskDelayUntil`-style absolute-time delays (rather than relative delays) to avoid cumulative drift.
- Include anti-windup, output saturation, and derivative filtering.
- Measure jitter and execution time in situ (GPIO toggle plus logic analyzer, or cycle counters such as the Cortex-M DWT `CYCCNT`).

#### 7.2 Cascaded Control Loops with Rate Separation

Common in servo drives and robot joints: an inner current (torque) loop at high rate (for example 10–40 kHz), a velocity loop at a lower rate (1–5 kHz), and a position loop lower still (100 Hz–1 kHz). Inner loops should be at least several times faster than outer loops to preserve loop separation.

```mermaid
flowchart LR
    TP[Trajectory Planner ~100 Hz] --> PL[Position Loop ~1 kHz]
    PL --> VL[Velocity Loop ~5 kHz]
    VL --> CL[Current Loop ~20 kHz]
    CL --> PWM[PWM / Power Stage]
    PWM --> M[Motor]
    M --> ENC[Encoder / Current Sense]
    ENC --> CL
    ENC --> VL
    ENC --> PL
```

#### 7.3 Time-Triggered vs Event-Triggered Architectures

| Aspect | Time-Triggered | Event-Triggered |
| --- | --- | --- |
| Activation | Global clock/schedule | Occurrence of events |
| Predictability | High | Lower; depends on event arrival |
| Flexibility | Lower | Higher |
| Analysis | Simpler | Requires arrival-rate models |
| Examples | TTEthernet, FlexRay static segment, cyclic executive | CAN, interrupt-driven RTOS |

---

### 8. Safety and Reliability Patterns

#### 8.1 Watchdog Timer

A hardware timer resets the system (or triggers a safe state) if not periodically serviced ("kicked").

**Better practice: Windowed and supervised watchdog.**

- **Windowed**: Kick must occur inside a time window, catching runaway loops that kick too often.
- **Task-supervised**: Each critical task reports a checkpoint; a supervisor kicks the hardware watchdog only when all tasks have reported within their deadlines. Avoid kicking from a timer ISR, which masks task starvation.

```c
static uint32_t alive_mask;
#define ALL_TASKS (TASK_CTRL | TASK_COMMS | TASK_SAFETY)

void task_checkpoint(uint32_t bit) { atomic_or(&alive_mask, bit); }

void supervisor_task(void *arg) {
    for (;;) {
        vTaskDelay(pdMS_TO_TICKS(50));
        if ((atomic_load(&alive_mask) & ALL_TASKS) == ALL_TASKS) {
            atomic_store(&alive_mask, 0);
            wdt_kick();
        } // else: let watchdog expire -> reset / safe state
    }
}
```

#### 8.2 Heartbeat and Health Monitoring

Nodes periodically emit heartbeat messages (for example, CANopen heartbeat, ROS 2 liveliness QoS). A monitor declares a node failed after missing $N$ consecutive heartbeats and triggers a degradation or safe-stop policy.

#### 8.3 Safe State and Fail-Safe Design

Define for each system the safe state (for example, drive torque off with brakes engaged, gripper holds or releases depending on the hazard analysis). Design so that loss of power, comms, or software supervision drives outputs to the safe state (de-energize-to-trip or spring-return brakes).

**Emergency stop chain**: Hardware-level E-stop paths should not depend solely on software. Standards such as ISO 13850 (emergency stop) and ISO 13849-1 (safety-related control system performance levels) and IEC 61508 / IEC 62061 (functional safety, SIL) inform architecture.

#### 8.4 Redundancy Patterns

- **Homogeneous redundancy** (same design duplicated): Protects against random hardware faults, not systematic design faults.
- **Heterogeneous / diverse redundancy**: Different implementations or hardware guard against common-cause and systematic faults.
- **Dual-channel with cross-monitoring (1oo2, 2oo2, 2oo3 voting)**: Two or three channels compare outputs; mismatches trigger safe state or majority voting.
- **Monitor-Actuator pattern (Sanity Check / Safety Bag)**: A simpler independent monitor validates the outputs of a complex controller against bounds and forces a safe action on violation.

```mermaid
flowchart LR
    S[Sensors] --> MAIN[Main Controller<br/>complex, performance-oriented]
    S --> MON[Safety Monitor<br/>simple, verified]
    MAIN -->|proposed command| MON
    MON -->|validated command| ACT[Actuators]
    MON -->|violation| SAFE[Safe State]
```

#### 8.5 Defensive Programming Patterns

- **Range and plausibility checks** on sensor inputs (rate-of-change limits, cross-sensor consistency).
- **CRC/checksum and sequence counters** on messages to detect corruption, loss, and replay.
- **Timeouts on all blocking operations** (no `portMAX_DELAY` on safety-relevant waits).
- **Assertions and fault handlers** that log cause and transition to safe state.
- **Memory protection (MPU)** to isolate safety-critical tasks from non-critical ones.
- **Stack canaries and RAM/flash self-tests** at startup and periodically.

---

### 9. Power Management Patterns

- **Race-to-sleep**: Do work quickly, then enter low-power mode.
- **Tickless idle**: The RTOS suppresses periodic tick interrupts when idle and wakes on the next scheduled timeout.
- **Peripheral clock gating and duty cycling** of sensors and radios.
- **Event-based wake-up** from low-power modes via GPIO, RTC, or comparator.

**Key Points**

- Wake-up latency and peripheral state retention must be included in real-time analysis.
- Verify that DMA and communication peripherals behave correctly across sleep transitions (behavior varies by MCU family and vendor HAL version).

---

### 10. Update, Configuration, and Lifecycle Patterns

- **Bootloader with dual-bank (A/B) firmware**: Update the inactive bank, verify signature and CRC, switch, and roll back automatically if the new image fails to confirm health.
- **Configuration store with versioning and CRC** in NVM (flash/EEPROM), with wear-leveling awareness.
- **Initialization sequencing**: Explicit staged startup (hardware, drivers, services, application), with dependencies ordered and failures mapped to defined degraded modes.

---

### 11. Language and Implementation Considerations

| Concern | C | C++ | Rust | Ada/SPARK |
| --- | --- | --- | --- | --- |
| Static polymorphism | Function pointers, macros | Templates, CRTP, `constexpr` | Traits, generics | Generics |
| Memory safety | Manual, MISRA C guidance | RAII, avoid exceptions/RTTI in constrained targets | Ownership and borrow checking | Strong typing, contracts, formal proof |
| Concurrency model | RTOS APIs | RTOS APIs, `std::atomic` | `Send`/`Sync` traits, RTIC, Embassy | Ravenscar profile, protected objects |
| Typical standards | MISRA C:2012, CERT C | MISRA C++, AUTOSAR C++14 | Emerging guidelines, ecosystem-specific | DO-178C, EN 50128 |

Choose based on certification requirements, toolchain availability, team expertise, and target constraints; the trade-offs are project-specific.

---

### 12. Worked Example: Mobile Robot Motor Controller Firmware

**Requirements**: Two wheel motors, 1 kHz velocity loop, 100 Hz command interface over CAN, hard E-stop input, 10 ms command timeout, safe stop on fault.

**Pattern selection**

| Requirement | Pattern applied |
| --- | --- |
| 1 kHz velocity loop, low jitter | Timer-triggered periodic task at highest application priority; hardware-timer-synchronized encoder capture |
| Encoder and current sampling | DMA with double buffering; ISR signals task |
| CAN commands | ISR top half pushes frame to ring buffer/queue; comms Active Object decodes |
| Operating modes | Hierarchical state machine (`INIT`, `IDLE`, `RUN`, `FAULT`, `E_STOP`) |
| Command timeout | Heartbeat/deadline monitor drives transition to safe stop |
| E-stop | Hardware-level torque cut plus GPIO interrupt to FSM |
| Shared state (setpoints, telemetry) | Blackboard with seqlock/double buffer |
| Fault detection | Windowed, task-supervised watchdog; plausibility checks on current and velocity |
| Memory | Static allocation; message pool for CAN events |

```mermaid
flowchart TD
    subgraph ISR Context
        T1[Timer 1kHz ISR] --> SIG[Signal Control Task]
        CANISR[CAN RX ISR] --> RQ[Ring Buffer / Queue]
        DMAISR[ADC DMA Half/Full ISR] --> SIG
        ESTOP[E-Stop GPIO ISR] --> FSM
    end
    subgraph Tasks
        SIG --> CTRL[Control Task - Priority High]
        RQ --> COMMS[Comms Active Object - Priority Med]
        FSM[Mode FSM Active Object - Priority High]
        SUP[Supervisor / Watchdog - Priority Med]
        LOGT[Telemetry / Logging - Priority Low]
    end
    COMMS -->|setpoint| BB[(Blackboard)]
    BB --> CTRL
    CTRL --> PWM[PWM Output]
    FSM -->|enable / disable| CTRL
    SUP --> WDT[Hardware Watchdog]
    CTRL --> BB
    BB --> LOGT
```

**Timing budget sketch** (illustrative numbers, must be measured on the actual target [Unverified]):

| Task | Period | WCET | Utilization |
| --- | --- | --- | --- |
| Control | 1 ms | 0.20 ms | 0.20 |
| Mode FSM | event-driven, min interarrival 5 ms | 0.05 ms | 0.01 |
| Comms | 10 ms | 0.30 ms | 0.03 |
| Supervisor | 50 ms | 0.05 ms | 0.001 |
| Logging | 100 ms | 2.00 ms | 0.02 |

Total utilization is approximately 0.26, leaving margin for interrupt overhead and blocking.

---

### 13. Anti-Patterns and Common Pitfalls

- **Doing heavy work in ISRs**: Inflates interrupt latency and jitter for everything else.
- **Unprotected shared data**: Torn reads/writes on multi-word variables; missing `volatile`/atomics.
- **Dynamic allocation in real-time paths**: Non-deterministic timing and fragmentation.
- **Unbounded blocking calls** and unbounded queues/retries.
- **Kicking the watchdog from a timer ISR**: Hides task starvation.
- **Busy-wait delays**: Waste CPU and destroy schedulability assumptions.
- **Ignoring priority inversion** by using non-inheriting locks between tasks of different priorities.
- **Assuming average-case timing**: Real-time guarantees require worst-case analysis.
- **Tight coupling to vendor HAL** in application code, blocking portability and simulation.
- **Missing safe-state design**: Faults propagate into unsafe actuator commands.
- **Untested overload behavior**: Verify what happens when deadlines are missed, queues fill, or comms drop.

---

### 14. Verification and Validation Techniques

- **Static analysis**: MISRA checking, stack usage, WCET analysis tools (for example, aiT, Chronos-style analyzers).
- **Timing measurement**: Logic analyzer with GPIO markers, trace tools (SEGGER SystemView, Tracealyzer, ARM ETM/ITM), cycle counters.
- **Unit testing on host** using HAL mocks; **hardware-in-the-loop (HIL)** testing for closed-loop behavior.
- **Fault injection**: Sensor dropouts, corrupted frames, forced task stalls, brown-out.
- **Model-based design and code generation** (for example, Simulink/Embedded Coder, statecharts) with back-to-back testing.
- **Coverage metrics**: Statement, branch, and MC/DC (required at high safety integrity levels in aviation, per DO-178C, and commonly applied elsewhere).

Behavior of schedulers, interrupt controllers, and peripherals varies by MCU, RTOS version, and configuration; validate assumptions on the target hardware.

---

**Key Points**

- Choose the simplest scheduling architecture that meets timing needs (superloop, cyclic executive, preemptive RTOS), and justify with analysis, not intuition.
- Keep ISRs minimal and defer work to tasks; use lock-free ring buffers or queues for handoff.
- Prefer message passing and Active Objects over shared mutable state; when sharing is unavoidable, use priority-inheriting mutexes, seqlocks, or double buffering.
- Allocate statically or from fixed-block pools; analyze stack and queue depths at design time.
- Treat safety mechanisms (supervised watchdog, plausibility checks, independent monitor, defined safe state) as first-class architecture elements.
- Measure worst-case timing on real hardware and test overload and fault paths.

**Related Topics**

- Real-Time Operating Systems: FreeRTOS, Zephyr, VxWorks, QNX, RTEMS
- Scheduling Theory: RMS, EDF, response-time analysis, mixed-criticality scheduling
- ROS 2 Real-Time Design, micro-ROS, and DDS QoS
- Functional Safety Standards: IEC 61508, ISO 13849, ISO 26262, DO-178C
- Hierarchical State Machines and Statechart Frameworks (QP, SCXML)
- Fieldbus and Deterministic Networking: CAN/CANopen, EtherCAT, PROFINET, TSN
- Model-Based Design and Automatic Code Generation for Controllers
- AUTOSAR Classic and Adaptive Platforms
- Rust and Ada/SPARK for Embedded Systems
- Hardware-in-the-Loop Testing and Digital Twins
## Firmware Architecture Patterns (Super Loop, Event Driven, RTOS Based)


### Overview

A **firmware architecture pattern** defines how a microcontroller program organizes concurrency, timing, and control flow. It determines how work is triggered (polling, interrupts, events, timers), how work is scheduled (fixed order, queue order, priority preemption), and how work units communicate (shared variables, queues, notifications, mutexes).

Three patterns cover most embedded and robotics firmware:

| Pattern | Core idea | Scheduling | Typical use |
| --- | --- | --- | --- |
| **Super Loop** (superloop, main loop, foreground/background) | One infinite loop calls functions in a fixed order; interrupts set flags or fill buffers | Static, cooperative, no kernel | Small sensor nodes, simple actuators, bootloaders |
| **Event Driven** | Interrupts and timers post **events** to queues; a dispatcher runs handlers or state machines to completion | Queue order (FIFO or priority), cooperative or preemptive | Reactive devices, UI, protocol stacks, state-heavy controllers |
| **RTOS Based** | A kernel schedules independent **tasks** (threads) with priorities and provides IPC primitives | Preemptive priority-based (commonly), optional time slicing | Multi-rate robot controllers, connectivity stacks, mixed-criticality firmware |

**Key Points**

- These patterns are points on a spectrum. Real firmware is frequently hybrid (for example, a hard-real-time control ISR plus an RTOS for everything else).
- The deciding factors are **timing determinism**, **concurrency complexity**, **resource budget** (flash, RAM, CPU), **team scale**, **certification and safety needs**, and **power constraints**.
- Every pattern still depends on **interrupt service routines (ISRs)**: short, hardware-triggered handlers that preempt normal code. ISR discipline (short, non-blocking, deferring work) applies to all three patterns.
- Quantitative claims (context-switch cost, footprint) depend on the MCU, compiler, optimization level, and kernel configuration. Treat figures given here as order-of-magnitude guidance and measure on the target.

### Architecture Selection Map

```mermaid
flowchart TD
    A["Start: list tasks, rates, deadlines, WCETs"] --> B{"Total work small and all deadlines much longer than the sum of task times?"}
    B -- Yes --> C["Super Loop (polling or timer-tick cooperative)"]
    B -- No --> D{"Behavior dominated by modes, protocols, and asynchronous inputs?"}
    D -- Yes --> E{"Any task blocks, or hard deadlines shorter than longest handler?"}
    E -- No --> F["Event Driven (queue + run-to-completion state machines)"]
    E -- Yes --> G["RTOS Based (preemptive tasks) or Event Driven + preemptive kernel"]
    D -- No --> H{"Multiple rates, blocking I/O, third-party stacks (TCP/IP, USB, BLE)?"}
    H -- Yes --> G
    H -- No --> I{"Hard-real-time loop under 100 microsecond jitter budget?"}
    I -- Yes --> J["Hybrid: dedicated timer ISR for control + super loop or RTOS for the rest"]
    I -- No --> C
```

### Foundational Concepts

**Interrupt service routine (ISR).** A function the hardware invokes when an interrupt line fires, preempting the running code. Cortex-M and similar cores use a priority-based interrupt controller, so a higher-priority ISR may preempt a lower-priority one.

**Latency, jitter, determinism.**

- **Response latency** is the time from an event occurring to the start (or completion) of its handling.
- **Jitter** is the variation in the period or latency of a recurring activity.
- A system is **deterministic** when worst-case latency can be bounded analytically or by measurement.

**WCET.** The worst-case execution time $C_i$ of a task or handler $i$, measured or analyzed under worst-case input and cache or flash wait-state conditions.

**Hard vs soft real-time.** A hard deadline miss is a system failure (a motor current loop that stalls, for example). A soft deadline miss degrades quality (a delayed log line).

**Cooperative vs preemptive.** Cooperative systems switch work only at points the code chooses (function return, explicit yield). Preemptive systems let the scheduler or hardware interrupt running work at arbitrary instruction boundaries, which introduces data races on shared state.

**Critical section.** A region of code that accesses shared state and must not be interrupted by another context that touches the same state. Implementations include interrupt masking, mutexes, and atomic operations.

### Running Example

All three patterns below implement the same **motor controller node** for a mobile robot or manipulator joint:

| Activity | Period | WCET $C$ | Utilization $C/T$ | Deadline | Criticality |
| --- | --- | --- | --- | --- | --- |
| Current/velocity control step (encoder read, PID, PWM update) | 1 ms | 0.2 ms | 0.20 | 1 ms | Hard |
| IMU sampling and filtering | 5 ms | 0.5 ms | 0.10 | 5 ms | Firm |
| Command/telemetry communications (UART or CAN) | 20 ms | 1.0 ms | 0.05 | 20 ms | Soft |
| Diagnostics and logging | 100 ms | 2.0 ms | 0.02 | 100 ms | Soft |

Total utilization:

$$U = \sum_{i=1}^{n}\frac{C_i}{T_i} = 0.20 + 0.10 + 0.05 + 0.02 = 0.37$$

Asynchronous inputs include a command byte arriving on a UART, a fault line from the motor driver, and an emergency-stop input.

### Pattern Structures

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 345" width="720" height="345" role="img" font-family="Helvetica, Arial, sans-serif">
<title>Firmware Architecture Structures (svg_diagram)</title>
<rect width="720" height="345" fill="#ffffff" stroke="#cccccc" />
<text x="10" y="20" font-size="13" font-weight="bold" fill="#222222">Firmware Architecture Structures (svg_diagram)</text>
<rect x="10" y="35" width="225" height="295" rx="6" fill="#f7f9fc" stroke="#3367d6" />
<text x="122" y="55" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">Super Loop</text>
<rect x="25" y="68" width="195" height="34" rx="4" fill="#e8f0fe" stroke="#3367d6" />
<text x="122" y="89" font-size="11" text-anchor="middle" fill="#111111">ISRs: timer tick, UART RX</text>
<line x1="122" y1="102" x2="122" y2="128" stroke="#555555" stroke-width="1.5" marker-end="url(#arr)" />
<text x="130" y="119" font-size="9" fill="#333333">flags / buffers</text>
<rect x="25" y="130" width="195" height="170" rx="4" fill="#ffffff" stroke="#3367d6" stroke-dasharray="4 3" />
<text x="122" y="146" font-size="10" text-anchor="middle" fill="#333333">main(): for(;;)</text>
<rect x="40" y="154" width="165" height="26" rx="3" fill="#e8f0fe" stroke="#3367d6" />
<text x="122" y="171" font-size="11" text-anchor="middle" fill="#111111">poll inputs</text>
<rect x="40" y="187" width="165" height="26" rx="3" fill="#e8f0fe" stroke="#3367d6" />
<text x="122" y="204" font-size="11" text-anchor="middle" fill="#111111">run control step</text>
<rect x="40" y="220" width="165" height="26" rx="3" fill="#e8f0fe" stroke="#3367d6" />
<text x="122" y="237" font-size="11" text-anchor="middle" fill="#111111">service comms</text>
<rect x="40" y="253" width="165" height="26" rx="3" fill="#e8f0fe" stroke="#3367d6" />
<text x="122" y="270" font-size="11" text-anchor="middle" fill="#111111">update outputs</text>
<text x="122" y="293" font-size="9" text-anchor="middle" fill="#555555">repeat forever (fixed order)</text>
<rect x="247" y="35" width="225" height="295" rx="6" fill="#f7fbf7" stroke="#2e7d32" />
<text x="359" y="55" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">Event Driven</text>
<rect x="262" y="68" width="195" height="34" rx="4" fill="#e8f5e9" stroke="#2e7d32" />
<text x="359" y="89" font-size="11" text-anchor="middle" fill="#111111">ISRs / timers post events</text>
<line x1="359" y1="102" x2="359" y2="128" stroke="#555555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="262" y="130" width="195" height="34" rx="4" fill="#e8f5e9" stroke="#2e7d32" />
<text x="359" y="151" font-size="11" text-anchor="middle" fill="#111111">Event queue (ring buffer)</text>
<line x1="359" y1="164" x2="359" y2="190" stroke="#555555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="262" y="192" width="195" height="34" rx="4" fill="#e8f5e9" stroke="#2e7d32" />
<text x="359" y="213" font-size="11" text-anchor="middle" fill="#111111">Dispatcher: get, then dispatch</text>
<line x1="359" y1="226" x2="359" y2="252" stroke="#555555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="262" y="254" width="195" height="40" rx="4" fill="#e8f5e9" stroke="#2e7d32" />
<text x="359" y="271" font-size="11" text-anchor="middle" fill="#111111">State machines / handlers</text>
<text x="359" y="285" font-size="9" text-anchor="middle" fill="#333333">run-to-completion</text>
<text x="359" y="314" font-size="9" text-anchor="middle" fill="#555555">queue empty: sleep (WFI)</text>
<rect x="484" y="35" width="226" height="295" rx="6" fill="#fffaf5" stroke="#e65100" />
<text x="597" y="55" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">RTOS Based</text>
<rect x="499" y="68" width="196" height="34" rx="4" fill="#fff3e0" stroke="#e65100" />
<text x="597" y="89" font-size="11" text-anchor="middle" fill="#111111">ISR: notify / queue (FromISR)</text>
<line x1="597" y1="102" x2="597" y2="128" stroke="#555555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="499" y="130" width="196" height="40" rx="4" fill="#fff3e0" stroke="#e65100" />
<text x="597" y="147" font-size="11" text-anchor="middle" fill="#111111">Kernel scheduler</text>
<text x="597" y="161" font-size="9" text-anchor="middle" fill="#333333">preemptive, fixed priority</text>
<line x1="597" y1="170" x2="597" y2="194" stroke="#555555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="499" y="196" width="196" height="26" rx="3" fill="#fff3e0" stroke="#e65100" />
<text x="597" y="213" font-size="11" text-anchor="middle" fill="#111111">control_task (priority 4)</text>
<rect x="499" y="228" width="196" height="26" rx="3" fill="#fff3e0" stroke="#e65100" />
<text x="597" y="245" font-size="11" text-anchor="middle" fill="#111111">imu_task (priority 3)</text>
<rect x="499" y="260" width="196" height="26" rx="3" fill="#fff3e0" stroke="#e65100" />
<text x="597" y="277" font-size="11" text-anchor="middle" fill="#111111">comms_task (priority 2)</text>
<rect x="499" y="292" width="196" height="26" rx="3" fill="#fff3e0" stroke="#e65100" />
<text x="597" y="309" font-size="11" text-anchor="middle" fill="#111111">idle task (priority 0)</text>
</svg>

### Pattern 1: Super Loop

#### Structure

After hardware initialization, `main()` enters an infinite loop that calls each activity in a fixed order. There is no scheduler. Variants differ in how the loop is paced.

| Variant | Description | Timing quality |
| --- | --- | --- |
| **Pure polling** | Loop spins as fast as possible, polling status registers | Unpredictable period; latency depends on loop length |
| **Foreground/background** | ISRs (foreground) capture data and set flags; the loop (background) processes them | Interrupt latency is bounded; background latency equals loop time |
| **Time-triggered cooperative** | A timer ISR increments a tick; the loop runs each task when its period elapses | Predictable if every task completes in less time than the tick budget |
| **Hardware-paced** | Loop blocks on a timer flag or sleeps (`WFI`) until the next tick | Low jitter on the loop start; low power |

#### Worst-case latency

For polled work in a loop where each pass executes tasks with execution times $C_1 \ldots C_n$, an event that occurs just after its handler was checked waits for an entire pass:

$$L_{max} = \sum_{i=1}^{n} C_i + \text{(ISR time stolen during the pass)}$$

In the running example, one pass costs $0.2 + 0.5 + 1.0 + 2.0 = 3.7$ ms. A 1 ms control step cannot be driven from the loop. The control step must either move into a timer ISR (hybrid) or the architecture must change. This calculation is the standard test for whether a super loop is adequate.

#### Foreground/background example

The following code uses placeholder hardware names (`uart_rx_byte()`, `pwm_set()`, `encoder_read()`, `imu_read()`, `board_init()`); substitute your vendor HAL or register-level code.

```c
#include <stdint.h>
#include <stdbool.h>

/* ---------- Shared state between ISR (foreground) and loop (background) ---------- */
#define RX_BUF_SIZE 64u               /* power of two */
static volatile uint8_t  rx_buf[RX_BUF_SIZE];
static volatile uint32_t rx_head, rx_tail;   /* head: ISR writes; tail: loop reads */
static volatile uint32_t g_tick_ms;          /* 32-bit aligned read is atomic on Cortex-M; not on 8/16-bit MCUs */

void SysTick_Handler(void)   { g_tick_ms++; }

void USART2_IRQHandler(void) {
    uint8_t b = uart_rx_byte();              /* reading clears the interrupt flag */
    uint32_t next = (rx_head + 1u) & (RX_BUF_SIZE - 1u);
    if (next != rx_tail) {                   /* drop byte if full; count overruns in real code */
        rx_buf[rx_head] = b;
        rx_head = next;
    }
}

/* ---------- Background tasks: must be short and non-blocking ---------- */
static void task_control(void)  { /* read encoder, PID, pwm_set() */ }
static void task_imu(void)      { /* read and filter IMU */ }
static void task_comms(void)    { /* drain rx_buf, parse frames, queue telemetry */ }
static void task_logger(void)   { /* write diagnostics to non-blocking sink */ }

/* ---------- Time-triggered cooperative scheduler ---------- */
typedef struct {
    void (*fn)(void);
    uint32_t period_ms;
    uint32_t next_due_ms;
} sched_entry_t;

static sched_entry_t table[] = {
    { task_control,   2u,  0u },   /* control moved to 2 ms here for illustration */
    { task_imu,       5u,  0u },
    { task_comms,    20u,  0u },
    { task_logger,  100u,  0u },
};

int main(void) {
    board_init();
    for (;;) {
        uint32_t now = g_tick_ms;
        for (uint32_t i = 0; i < sizeof table / sizeof table[0]; i++) {
            /* Wrap-safe comparison: valid while the lateness is below 2^31 ms */
            if ((int32_t)(now - table[i].next_due_ms) >= 0) {
                table[i].next_due_ms += table[i].period_ms;
                table[i].fn();
            }
        }
        /* Optional: __WFI() here to sleep until the next interrupt */
    }
}
```

**Output**

Behavior on a hypothetical target (illustrative, not measured):

- `task_control` runs every 2 ms only if the full pass of tasks that are due in that tick completes before the next control deadline. When `task_comms` and `task_logger` coincide with `task_control` (every 100 ms), the control step starts late by up to $1.0 + 2.0 = 3.0$ ms. This is the **jitter** introduced by a cooperative scheduler.
- Advancing `next_due_ms` by the period (rather than setting it from `now`) preserves long-run average rate but causes a burst of catch-up executions after an overrun.

#### Strengths

- Minimal flash and RAM overhead; no kernel to certify, port, or configure.
- Fully transparent control flow; straightforward to trace with a debugger or logic analyzer.
- No task-level races: background functions never preempt one another. Races occur only between ISRs and the loop.
- Suited to formal analysis when every code path has a known WCET.

#### Weaknesses and pitfalls

- **Latency coupling.** Every function's WCET affects every other function's latency. Adding a feature can silently break an unrelated deadline.
- **No blocking.** A function that waits for hardware (a flash erase, an I2C transaction) stalls the entire system unless it is restructured as a state machine.
- **Shared-data hazards.** Multi-byte variables written in an ISR and read in the loop can tear on architectures where the access is not a single instruction. Use critical sections or atomics for any non-atomic shared data.
- **Missing `volatile`.** Without `volatile` (or proper atomics), the compiler may cache a flag in a register and the loop never sees ISR updates. Note that `volatile` provides no atomicity or ordering for multi-word data.
- **Flag loss.** A boolean flag cannot represent two events that occur before the loop services it. Use counters or queues when events must not be dropped.
- **Fat ISRs.** Doing the real work inside the ISR blocks lower-priority interrupts and defeats the purpose of the foreground/background split.

### Pattern 2: Event Driven

#### Structure

Activities are modeled as responses to **events**. Event sources (ISRs, timers, other handlers) **post** small event records onto a queue. A **dispatcher** removes events one at a time and invokes the associated handler or state machine. Each handler runs **to completion** (it must return before the next event is dispatched), which removes handler-level races. When the queue is empty, the CPU sleeps.

**Refresher: finite state machine (FSM).** An FSM is a model with a finite set of states, where events trigger transitions between states and optionally execute actions. Firmware commonly implements FSMs as a `switch` over `(state, event)` or as a transition table. A **hierarchical state machine (HSM)** nests states so child states inherit handling from parents, which avoids duplicating transitions such as "emergency stop" across every state.

**Refresher: active object.** An active object encapsulates a state machine, its own event queue, and a dedicated thread or priority. Other objects communicate with it only by posting events asynchronously. Frameworks such as Quantum Leaps QP implement this model for bare-metal and RTOS targets.

#### Core design rules

1. **Events are data, not calls.** Producers do not know which handlers consume the event.
2. **Run-to-completion (RTC).** A handler never blocks, never loops waiting for hardware, and finishes within a bounded time.
3. **Post from ISRs, process in the dispatcher.** ISRs do minimal work (clear the interrupt, capture a timestamp or byte, post an event).
4. **Time is an event.** Timeouts and periodic work are posted as timer events, rather than busy-waiting.
5. **Bounded queues.** Size queues from worst-case burst rates and define an explicit overflow policy (drop newest, drop oldest, fault).

#### Worst-case latency

For a single FIFO queue with RTC handlers, an event may wait for the handler already executing plus every event queued ahead of it:

$$L_{max} \le \max_j C_j + \sum_{k \in \text{queued ahead}} C_k$$

With a priority-ordered queue (or separate queues per priority), the latency of the highest-priority event is bounded by the longest single handler:

$$L_{max}^{high} \le B + \sum_{h \in hp} C_h$$

where $B = \max_j C_j$ is the longest lower-priority handler that could be mid-execution (the **blocking** term) and $hp$ is the set of higher-priority events that can arrive meanwhile. A non-preemptive dispatcher therefore requires that $B$ be smaller than the tightest deadline, which is the pattern's central constraint.

#### Example: event queue and state machine

```c
#include <stdint.h>
#include <stdbool.h>

typedef enum {
    EVT_NONE = 0,
    EVT_CONTROL_TICK,     /* periodic, from timer ISR */
    EVT_CMD_RX,           /* complete command frame parsed */
    EVT_ESTOP,            /* emergency stop input asserted */
    EVT_DRIVER_FAULT,     /* motor driver fault line */
    EVT_ENABLE_TIMEOUT    /* soft timer expired */
} event_id_t;

typedef struct {
    event_id_t id;
    uint32_t   arg;       /* small payload; pass pointers only to statically allocated pools */
} event_t;

/* ---------- Bounded ring-buffer queue with ISR-safe critical sections ---------- */
#define EVQ_SIZE 16u                       /* power of two */
typedef struct {
    event_t  buf[EVQ_SIZE];
    volatile uint32_t head;                /* next write */
    volatile uint32_t tail;                /* next read  */
    volatile uint32_t dropped;             /* overflow counter, exported for diagnostics */
} evq_t;

static evq_t q;

/* Interrupt masking helpers: on Cortex-M, PRIMASK save/restore.
   Provided by the platform layer; placeholders here. */
extern uint32_t irq_save(void);
extern void     irq_restore(uint32_t state);

bool evq_post(const event_t *e) {          /* callable from ISRs and handlers */
    uint32_t s = irq_save();
    uint32_t next = (q.head + 1u) & (EVQ_SIZE - 1u);
    bool ok = (next != q.tail);
    if (ok) { q.buf[q.head] = *e; q.head = next; }
    else    { q.dropped++; }
    irq_restore(s);
    return ok;
}

static bool evq_get(event_t *out) {
    uint32_t s = irq_save();
    bool ok = (q.head != q.tail);
    if (ok) { *out = q.buf[q.tail]; q.tail = (q.tail + 1u) & (EVQ_SIZE - 1u); }
    irq_restore(s);
    return ok;
}

/* ---------- Motor controller state machine ---------- */
typedef enum { ST_DISABLED, ST_ENABLED, ST_FAULT } mc_state_t;
static mc_state_t state = ST_DISABLED;

static void enter_state(mc_state_t s) {
    /* exit actions */
    if (state == ST_ENABLED) { /* pwm_disable(); */ }
    state = s;
    /* entry actions */
    if (s == ST_ENABLED)      { /* pwm_enable(); pid_reset(); */ }
    else if (s == ST_FAULT)   { /* pwm_disable(); latch_fault(); */ }
}

static void mc_dispatch(const event_t *e) {
    /* Global transitions handled first (the role of a parent state in an HSM) */
    if (e->id == EVT_ESTOP || e->id == EVT_DRIVER_FAULT) {
        if (state != ST_FAULT) enter_state(ST_FAULT);
        return;
    }
    switch (state) {
    case ST_DISABLED:
        if (e->id == EVT_CMD_RX && e->arg == 1u /* enable */) enter_state(ST_ENABLED);
        break;
    case ST_ENABLED:
        if (e->id == EVT_CONTROL_TICK)                   { /* run_control_step(); */ }
        else if (e->id == EVT_CMD_RX && e->arg == 0u)    enter_state(ST_DISABLED);
        break;
    case ST_FAULT:
        if (e->id == EVT_CMD_RX && e->arg == 2u /* clear fault */) enter_state(ST_DISABLED);
        break;
    }
}

/* ---------- ISRs: do the minimum, post an event ---------- */
void TIM6_IRQHandler(void) {
    /* clear timer flag */
    event_t e = { EVT_CONTROL_TICK, 0u };
    (void)evq_post(&e);
}
void EXTI15_10_IRQHandler(void) {          /* e-stop and driver fault inputs */
    /* clear pending flags, read which line fired */
    event_t e = { EVT_ESTOP, 0u };
    (void)evq_post(&e);
}

/* ---------- Dispatcher loop with race-free sleep ---------- */
int main(void) {
    board_init();
    for (;;) {
        event_t e;
        if (evq_get(&e)) {
            mc_dispatch(&e);
        } else {
            uint32_t s = irq_save();
            if (q.head == q.tail) {
                __WFI();                   /* wake on pending interrupt, then run ISR after restore */
            }
            irq_restore(s);
        }
    }
}
```

**Key Points** (race-free sleep)

- Checking "queue empty" and then executing `WFI` without masking interrupts creates a **lost-wakeup race**: an ISR could post an event between the check and the sleep, leaving the event unprocessed until the next unrelated interrupt.
- On Cortex-M cores, `WFI` returns when an interrupt becomes pending even if it is masked by `PRIMASK`, and the handler executes when interrupts are re-enabled. This makes the "mask, check, `WFI`, unmask" idiom safe on those cores. Other architectures have different sleep semantics, so verify the core documentation.

**Output**

Representative event trace (illustrative):

```text
t=0.000 ms  state=DISABLED  <- EVT_CMD_RX(arg=1)        -> ENABLED (entry: pwm_enable)
t=1.000 ms  state=ENABLED   <- EVT_CONTROL_TICK         run_control_step()
t=2.000 ms  state=ENABLED   <- EVT_CONTROL_TICK         run_control_step()
t=2.340 ms  state=ENABLED   <- EVT_DRIVER_FAULT         -> FAULT   (exit: pwm_disable)
t=3.000 ms  state=FAULT     <- EVT_CONTROL_TICK         ignored
```

#### Table-driven state machines

For many states and events, a transition table reduces branching complexity and aids review:

```c
typedef struct {
    mc_state_t from;
    event_id_t evt;
    bool     (*guard)(const event_t *);   /* NULL = always */
    void     (*action)(const event_t *);  /* NULL = none  */
    mc_state_t to;
} transition_t;
```

A dispatcher scans the table for `(state, event)`, checks the guard, runs the action, and transitions. Tables are easy to verify and to generate from a model, but they hide control flow from simple debuggers and can cost more flash than a hand-coded `switch`. [Inference] The trade-off typically favors tables once the transition count grows beyond a couple of dozen.

#### Timers as events

A software timer service maintains a sorted list or wheel of pending timeouts driven by the tick ISR. When a timer expires, the service posts the timer's event, so timeouts reach handlers through the same queue as every other event. Cancel or re-arm timers on state exit to avoid stale timeout events reaching a state that no longer expects them. Include a generation or sequence tag in timeout events to discard stale ones.

#### Strengths

- Natural fit for reactive, mode-heavy systems such as robot behavior supervisors and protocol handlers.
- RTC semantics remove handler-level data races, and shared state needs protection only at the queue boundary.
- Low memory footprint when run on a single stack, since there are no per-task stacks.
- Power-friendly: the CPU sleeps whenever the queue is empty.
- Testable: feed a recorded event sequence into the dispatcher and assert on state and outputs, with no hardware required.

#### Weaknesses and pitfalls

- **Blocking breaks everything.** One handler that blocks or runs long delays all other events, so long operations must be split into multiple events.
- **Latency is bounded by the longest handler** (see the bound above). A non-preemptive dispatcher cannot meet a deadline shorter than $B$.
- **"Spaghetti of events".** Without a disciplined state machine design, causality becomes hard to follow. Document events, ownership, and allowed senders.
- **Queue overflow and unbounded growth.** Define and test overflow policy. Posting from handlers to their own queue can livelock if mis-designed.
- **Event ordering assumptions.** FIFO ordering across multiple queues is not guaranteed. Do not rely on cross-queue order.
- **Payload lifetime.** Pointers in events must reference memory that outlives the handler (static pools, not stack variables).

### Pattern 3: RTOS Based

#### Structure

A **real-time operating system (RTOS)** kernel schedules multiple **tasks** (threads), each with its own stack, priority, and context. The kernel provides:

- **Scheduler**: typically **preemptive, fixed-priority** for deterministic response, optionally with round-robin time slicing among equal priorities.
- **Synchronization and IPC**: queues, semaphores, mutexes, event groups/flags, direct-to-task notifications, timers, and stream/message buffers.
- **Timekeeping**: a periodic **tick** interrupt (some kernels support tickless operation).
- **Memory services**: static allocation (preferred in safety work) or heap allocators.

Examples of widely used RTOS kernels include FreeRTOS, Zephyr, Eclipse ThreadX, and NuttX. API names below follow FreeRTOS; other kernels offer equivalents with different names and semantics.

#### Scheduling model

Under preemptive fixed-priority scheduling, the highest-priority **ready** task always runs. A task is in one of these states: **Running**, **Ready**, **Blocked** (waiting on time or an object), or **Suspended**. A task that never blocks starves every lower-priority task, so every task except possibly the lowest-priority one must block as part of normal operation.

**Rate-monotonic assignment.** For periodic tasks with deadlines equal to periods, assign higher priority to shorter periods. Under the usual idealized assumptions (independent tasks, negligible overhead, preemption at any point), $n$ tasks are schedulable if:

$$U = \sum_{i=1}^{n}\frac{C_i}{T_i} \le n\left(2^{1/n}-1\right)$$

This bound is **sufficient but not necessary**. It tends to $\ln 2 \approx 0.693$ as $n \to \infty$. For $n = 4$ the bound is $4(2^{1/4}-1) \approx 0.757$, and the example has $U = 0.37$, which passes.

**Exact response-time analysis.** The worst-case response time $R_i$ of task $i$ satisfies the recurrence:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

where $hp(i)$ is the set of higher-priority tasks, and $B_i$ is the longest time $i$ can be blocked by lower-priority tasks (through shared resources, or through kernel critical sections). Iterate from $R_i^{(0)} = C_i + B_i$ until the value stops changing. Task $i$ meets its deadline if $R_i \le D_i$.

Applying this to the running example with $B_i = 0$ and zero context-switch cost (rate-monotonic priorities):

| Task | $C$ (ms) | $T$ (ms) | Iteration to fixed point | $R$ (ms) | Deadline met |
| --- | --- | --- | --- | --- | --- |
| control | 0.2 | 1 | $0.2$ | 0.2 | Yes |
| imu | 0.5 | 5 | $0.5 \to 0.7 \to 0.7$ | 0.7 | Yes |
| comms | 1.0 | 20 | $1.0 \to 1.7 \to 1.9 \to 1.9$ | 1.9 | Yes |
| logger | 2.0 | 100 | $2.0 \to 3.7 \to 4.3 \to 4.5 \to 4.5$ | 4.5 | Yes |

Real analysis must add context-switch overhead, tick-ISR time, ISR interference, and blocking terms. The control task, which was infeasible at 1 ms in the super loop (3.7 ms pass time), meets its deadline here because it preempts everything else.

#### Example: FreeRTOS motor controller

```c
#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"
#include "semphr.h"

/* ---------- Priorities: higher number = higher priority (FreeRTOS convention) ---------- */
#define PRIO_CONTROL  (tskIDLE_PRIORITY + 4)
#define PRIO_IMU      (tskIDLE_PRIORITY + 3)
#define PRIO_COMMS    (tskIDLE_PRIORITY + 2)
#define PRIO_LOGGER   (tskIDLE_PRIORITY + 1)

static TaskHandle_t      s_control_task;
static QueueHandle_t     s_cmd_queue;      /* comms -> control */
static QueueHandle_t     s_rx_queue;       /* UART ISR -> comms */
static SemaphoreHandle_t s_params_mutex;   /* protects PID gains shared by comms and control */

typedef struct { float kp, ki, kd; } pid_params_t;
static pid_params_t g_params = { 1.0f, 0.1f, 0.0f };

typedef struct { int32_t target_velocity; uint8_t enable; } cmd_t;

/* ---------- ISRs: defer work to tasks using the *FromISR API variants ---------- */
void TIM6_IRQHandler(void) {
    BaseType_t woken = pdFALSE;
    /* clear timer interrupt flag */
    vTaskNotifyGiveFromISR(s_control_task, &woken);   /* counts pending ticks */
    portYIELD_FROM_ISR(woken);                        /* switch immediately if control is now highest */
}

void USART2_IRQHandler(void) {
    BaseType_t woken = pdFALSE;
    uint8_t b = uart_rx_byte();
    xQueueSendFromISR(s_rx_queue, &b, &woken);        /* drop on full; count in real code */
    portYIELD_FROM_ISR(woken);
}

/* ---------- Control task: periodic, hard deadline, event-triggered by the timer ISR ---------- */
static void control_task(void *arg) {
    (void)arg;
    cmd_t cmd = {0};
    uint32_t overruns = 0;
    for (;;) {
        /* Block until at least one tick notification. Returns the count of ticks since last take. */
        uint32_t ticks = ulTaskNotifyTake(pdTRUE, pdMS_TO_TICKS(5));
        if (ticks == 0u) { /* timer died: no ticks within 5 ms */ enter_safe_state(); continue; }
        if (ticks > 1u)  { overruns += ticks - 1u; }  /* missed deadlines are measurable */

        (void)xQueueReceive(s_cmd_queue, &cmd, 0);    /* non-blocking: latest command wins */

        pid_params_t p;
        if (xSemaphoreTake(s_params_mutex, 0) == pdTRUE) {  /* never block the hard task here */
            p = g_params;
            xSemaphoreGive(s_params_mutex);
        } else {
            p = g_params;  /* [Inference] unsafe if params can tear; use a double buffer in production */
        }
        run_control_step(&p, &cmd);
    }
}

/* ---------- Comms task: blocks on incoming bytes ---------- */
static void comms_task(void *arg) {
    (void)arg;
    uint8_t b;
    for (;;) {
        if (xQueueReceive(s_rx_queue, &b, portMAX_DELAY) == pdTRUE) {
            cmd_t cmd;
            if (frame_parser_feed(b, &cmd)) {
                (void)xQueueOverwrite(s_cmd_queue, &cmd);   /* length-1 queue: keep newest */
            }
        }
    }
}

/* ---------- IMU task: strictly periodic using vTaskDelayUntil ---------- */
static void imu_task(void *arg) {
    (void)arg;
    TickType_t last = xTaskGetTickCount();
    for (;;) {
        vTaskDelayUntil(&last, pdMS_TO_TICKS(5));           /* fixed-rate, drift-free */
        imu_sample_and_filter();
    }
}

static void logger_task(void *arg) {
    (void)arg;
    for (;;) {
        vTaskDelay(pdMS_TO_TICKS(100));
        write_diagnostics();
    }
}

int main(void) {
    board_init();                                     /* includes setting ISR priorities (see notes) */
    s_rx_queue     = xQueueCreate(64, sizeof(uint8_t));
    s_cmd_queue    = xQueueCreate(1,  sizeof(cmd_t));
    s_params_mutex = xSemaphoreCreateMutex();         /* FreeRTOS mutexes implement priority inheritance */

    xTaskCreate(control_task, "ctrl", 256, NULL, PRIO_CONTROL, &s_control_task);
    xTaskCreate(imu_task,     "imu",  256, NULL, PRIO_IMU,     NULL);
    xTaskCreate(comms_task,   "comm", 384, NULL, PRIO_COMMS,   NULL);
    xTaskCreate(logger_task,  "log",  384, NULL, PRIO_LOGGER,  NULL);

    vTaskStartScheduler();                            /* does not return if heap is sufficient */
    for (;;) { }
}
```

**Key Points** (RTOS API usage)

- **Notify-from-ISR to a waiting task** is a lightweight alternative to a binary semaphore for a single consumer. The notification counter lets the task detect missed ticks.
- **Use `...FromISR` variants inside ISRs**, and finish with `portYIELD_FROM_ISR` so a newly unblocked higher-priority task runs without waiting for the next tick.
- On Cortex-M ports, ISRs that call kernel APIs must have an interrupt priority that is **not more urgent** than the kernel's configured maximum syscall priority (`configMAX_SYSCALL_INTERRUPT_PRIORITY`). Interrupts more urgent than that threshold run unmasked by the kernel but must never call kernel APIs. This is the usual place to put a very-low-jitter control ISR. Exact priority-number semantics depend on the port and the number of implemented priority bits, so check the port documentation.
- `vTaskDelayUntil` produces a fixed-rate period; `vTaskDelay` produces "delay since call," which accumulates drift.
- A task's stack depth in `xTaskCreate` is measured in **words**, not bytes, in FreeRTOS. Other kernels use bytes.

**Output**

Representative runtime statistics (illustrative values, hardware-dependent):

```text
Task      State  Prio  StackHWM  CPU%
ctrl      B      4     142       21.0
imu       B      3     167       10.2
comm      B      2     201        5.3
log       B      1     233        2.1
IDLE      R      0      60       61.4
```

#### Deferred interrupt processing

The standard RTOS structure splits interrupt handling in two. The **ISR** performs only time-critical hardware work (clear the flag, read a data register, or start a DMA) and then signals a **handler task** via a notification, semaphore, or queue. The **task** performs parsing, filtering, or protocol work at a controlled priority. This keeps interrupt latency low for other sources and keeps RTOS-aware code in task context where blocking is legal.

#### Priority inversion

**Priority inversion** occurs when a high-priority task is blocked on a resource held by a low-priority task, while a medium-priority task preempts the low-priority holder, which delays the release of the resource. The high-priority task effectively waits behind the medium-priority one.

| Time | Event | Effect |
| --- | --- | --- |
| $t_0$ | Low task locks mutex M | Low running |
| $t_1$ | High task becomes ready, tries to take M | High blocks on M |
| $t_2$ | Medium task becomes ready | Medium preempts Low |
| $t_3$ | Medium runs for a long time | High is delayed indirectly by Medium |
| $t_4$ | Medium finishes; Low resumes, releases M | High finally runs |

Mitigations:

- **Priority inheritance**: while Low holds a mutex that High waits on, Low temporarily runs at High's priority. FreeRTOS mutexes (not binary semaphores) implement this.
- **Priority ceiling protocols**: the resource has a ceiling equal to the highest priority of any task that uses it. Support varies by kernel.
- **Design avoidance**: do not share locks with hard-real-time tasks. Use message passing, lock-free single-writer structures, or double buffering for data exchanged with the control task.

Inheritance bounds the inversion but does not remove blocking, so the term $B_i$ in the response-time equation must account for the longest critical section of any lower-priority task sharing a resource with task $i$.

#### Deadlock

Deadlock arises when tasks hold resources while waiting for each other. A standard prevention rule is a global **lock-ordering** convention (always acquire mutex A before mutex B), combined with timeouts on lock acquisition and short critical sections. Never take a mutex from an ISR; mutexes require task context.

#### Memory and stack management

- **Stacks.** Each task needs a stack sized for its deepest call chain plus the context-save frame plus nested-ISR usage (on ports that run ISRs on the task stack). Measure high-water marks (`uxTaskGetStackHighWaterMark`) under stress tests, and enable overflow detection (`configCHECK_FOR_STACK_OVERFLOW`). Add a safety margin.
- **Heap.** Dynamic allocation after initialization can fragment the heap and has non-deterministic timing. Safety-oriented designs allocate all kernel objects statically (`xTaskCreateStatic`, `xQueueCreateStatic`) and avoid `malloc` at runtime.
- **MPU.** Where the MCU has a memory protection unit, protected-task kernel variants can isolate tasks so that a fault in a logging task cannot corrupt the control task. Availability depends on the kernel and port.

#### Power management

A kernel can sleep when only the idle task is ready. A **tickless idle** mode suppresses the periodic tick during long idle periods and programs a timer to wake for the next scheduled timeout, reducing wakeups. Tickless support and its timing accuracy are port-dependent, and entering deep sleep states interacts with peripherals such as DMA and clocks, so validate wake latency against deadlines.

#### Strengths

- **Decoupled timing.** Priorities isolate the timing of urgent tasks from the execution time of lower-priority work, so the response time of a high-priority task depends only on higher-priority load plus bounded blocking.
- **Natural modeling of concurrency.** Blocking I/O, protocol stacks, and independent activities map to separate tasks.
- **Ecosystem.** Middleware (TCP/IP, USB, file systems, BLE stacks, and robotics middleware such as micro-ROS on supported kernels) is commonly built for RTOS environments.
- **Scalability.** Teams can own tasks independently, and features can be added without recomputing a single loop's timing, provided the schedulability analysis is repeated.

#### Weaknesses and pitfalls

- **Concurrency bugs.** Races, deadlocks, priority inversion, and stack overflows are common failure modes and are often non-reproducible.
- **Resource overhead.** Each task consumes stack RAM, kernel objects consume RAM, and context switching consumes CPU. [Inference] On small Cortex-M devices, context-switch overhead is typically on the order of microseconds, which is negligible at 1 kHz control rates but matters at tens of kilohertz.
- **Tick quantization.** Timing through `vTaskDelay` is quantized to the tick period. Use hardware timers and ISRs for sub-tick precision.
- **Priority misassignment.** Making a chatty task high priority, or giving every task the same priority, defeats the design. Assign priorities by deadline (rate-monotonic or deadline-monotonic) and validate through analysis and measurement.
- **Busy-wait in a task.** A high-priority task spinning on a flag starves lower-priority tasks. Always block on a kernel object.
- **Calling the wrong API in the wrong context.** Calling blocking APIs inside ISRs, or non-`FromISR` APIs from interrupts, produces corruption or asserts. Enable kernel assertions during development.
- **Certification cost.** Using an RTOS in safety-critical products can require qualified kernels or additional evidence. Requirements depend on the applicable standard and the kernel vendor.

### Hybrid Architectures

Production robotics firmware often combines patterns to match the timing requirement of each subsystem.

| Hybrid | Structure | Rationale |
| --- | --- | --- |
| **ISR-driven inner loop + RTOS outer system** | High-priority timer/ADC ISR runs the current loop (tens of kHz); RTOS tasks handle supervision, comms, and logging | Minimal jitter for the innermost loop, without kernel overhead on its path |
| **Active objects on an RTOS** | Each subsystem is an active object (a task with a queue and a state machine); communication occurs only through events | Combines preemptive timing isolation with RTC state-machine clarity |
| **Event dispatcher inside one task** | A single "application" task runs an event dispatcher for all state-heavy logic, while other tasks handle drivers | Limits the concurrency surface to the queue boundary |
| **Super loop inside an RTOS task** | A legacy polling module wrapped in a low-priority task | Gradual migration of existing code |
| **Super loop + one control ISR** | Timer ISR runs the control step; the loop handles everything else | Simple, deterministic, small; common on 8/16-bit and low-end 32-bit MCUs |

**Guideline.** Keep the hardest deadline path as short and as independent as possible, ideally in an ISR or a top-priority task that does not share locks with anything else.

### Comparison

| Criterion | Super Loop | Event Driven | RTOS Based |
| --- | --- | --- | --- |
| Kernel footprint | None | Small (queue + dispatcher) | Kernel code plus per-task stacks |
| RAM usage | Lowest | Low (single stack) | Higher (stack per task) [Inference: scales with task count] |
| Worst-case latency | Sum of loop work | Longest handler plus queued work | Higher-priority interference plus blocking |
| Timing isolation between features | None | Weak (non-preemptive) | Strong (preemptive priorities) |
| Blocking operations | Not allowed | Not allowed in handlers | Allowed in tasks |
| Concurrency hazards | ISR/loop only | ISR/queue boundary | Task/task, task/ISR, inversion, deadlock |
| Analyzability | Simple (sum of WCETs) | Moderate | Requires response-time analysis |
| Power gating | Easy (sleep when idle) | Easy (sleep when queue empty) | Supported (idle hook, tickless) |
| Scalability to many features | Poor | Good with disciplined FSMs | Good |
| Third-party middleware | Limited | Limited | Broad |
| Debug visibility | Simple trace | Event log replay | Needs task-aware tools |

### Cross-Cutting Concerns

#### Watchdogs and supervision

A **watchdog timer (WDT)** resets the MCU if firmware fails to service it within a deadline. Robust patterns avoid servicing the watchdog from a timer ISR (which keeps running even if the application is hung). Instead, each critical activity reports **liveness** (a checkpoint bit or counter), and a supervisor (the dispatcher loop or a high-priority task) kicks the hardware watchdog only when every required checkpoint has been set within its expected window.

```c
#define ALIVE_CONTROL  (1u << 0)
#define ALIVE_IMU      (1u << 1)
#define ALIVE_COMMS    (1u << 2)
#define ALIVE_ALL      (ALIVE_CONTROL | ALIVE_IMU | ALIVE_COMMS)

static volatile uint32_t alive_bits;     /* update with atomic OR or in a critical section */

void supervisor_poll(void) {             /* called every 10 ms from the loop/dispatcher/task */
    uint32_t s = irq_save();
    uint32_t bits = alive_bits;
    alive_bits = 0;
    irq_restore(s);
    if (bits == ALIVE_ALL) { wdt_kick(); }
    /* else: let the WDT expire to force a reset into a known-safe output state */
}
```

For actuators, configure the hardware so that outputs default to a **safe state** on reset (brakes engaged, PWM disabled), independent of firmware.

#### Interrupt design rules (all patterns)

1. Keep ISRs short and bounded; no loops waiting on hardware, no floating-point or heavy math unless the FPU context policy permits it.
2. Clear the interrupt source correctly; some peripherals require a read-after-write to flush the write buffer before return. Consult the device reference manual.
3. Assign interrupt priorities deliberately and document the map. Equal or incorrectly nested priorities cause surprising preemption.
4. Protect multi-word data shared with ISRs. Use single-writer/single-reader ring buffers, double buffering, or critical sections of bounded length.
5. Count dropped events, overruns, and missed ticks, and expose them in diagnostics.

#### Shared data between contexts

| Technique | Best for | Notes |
| --- | --- | --- |
| Disable interrupts briefly | Short updates of a few words | Adds to worst-case interrupt latency; keep to a few instructions |
| Atomic operations / LDREX-STREX | Counters, flags | Architecture- and compiler-specific |
| Single-producer/single-consumer ring buffer | Byte streams, sample streams | Safe without locks if indices are written by exactly one side and ordering is enforced (memory barriers where required) |
| Double buffering / seqlock | Multi-word telemetry or parameters read by a hard task | Reader never blocks; writer swaps a pointer or version atomically |
| RTOS queue | Task-to-task messages | Copy-by-value semantics keep ownership clear |
| RTOS mutex | Shared peripherals or data structures in task context | Priority inheritance where supported; never in ISRs |

#### Testing and observability

- **Host-based unit tests.** Isolate application logic (state machines, parsers, PID) from hardware through a thin hardware-abstraction layer, and run it on the host with deterministic event injection.
- **Timing measurement.** Toggle a GPIO at task or ISR entry and exit and capture with a logic analyzer. Alternatively use the Cortex-M DWT cycle counter [availability depends on the core] or an RTOS trace tool to measure execution time and jitter.
- **Stress tests.** Saturate comms and inject faults while verifying control-task deadlines, queue drop counters, and stack high-water marks.
- **Static analysis.** Use MISRA-oriented or similar rule sets, stack-depth analysis tools, and compiler warnings as errors.
- **Event/trace recording.** A compact ring-buffer trace of events and task switches supports post-mortem analysis after a watchdog reset.

### Migration Path

Systems commonly evolve along the spectrum as requirements grow:

1. **Polling super loop** (prototype).
2. **Foreground/background super loop** (ISRs capture data; loop processes).
3. **Timer-tick cooperative scheduler** (periodic tasks with a fixed table).
4. **Event-driven dispatcher with state machines** (introduce queues and explicit states when logic complexity grows).
5. **Preemptive RTOS** (introduce when blocking I/O, middleware, or deadline isolation is required).
6. **Hybrid** (move the hardest loop into a dedicated ISR or top-priority task while organizing the rest as active objects).

Signals that the current pattern is exhausted: new features change unrelated timing, handlers need to wait for hardware, a third-party stack requires blocking calls, or measured jitter on the hard task exceeds its budget.

### Common Anti-Patterns

| Anti-pattern | Consequence | Remedy |
| --- | --- | --- |
| Doing real work in ISRs | Starves other interrupts; unpredictable latency | Defer to loop, dispatcher, or task |
| Blocking delay loops (`delay_ms()`) in a cooperative system | Freezes all other activities | Replace with timers/events or move to a blocking RTOS task |
| Sharing flags without `volatile` or atomics | Compiler caches value; lost updates | Use `volatile` for ISR flags, atomics or critical sections for compound data |
| Unbounded queues or `malloc` in event paths | Heap exhaustion, non-deterministic latency | Static pools with a defined overflow policy |
| All tasks at one priority | No timing isolation, unpredictable response | Assign priorities from deadlines and verify with analysis |
| Kicking the watchdog from a timer ISR | Hung application keeps resetting the watchdog | Kick from a supervisor that checks liveness of every critical activity |
| Calling blocking APIs from ISRs | Kernel corruption or hard fault | Use `FromISR` APIs and defer blocking work to tasks |
| Ignoring stack depth | Silent memory corruption | Measure high-water marks; enable overflow detection |

**Conclusion**

The three firmware architecture patterns trade simplicity against timing isolation and concurrency capability. A **super loop** gives minimal overhead and complete transparency, and it is adequate when the sum of all task times is comfortably shorter than the tightest deadline. An **event-driven** design replaces polling with queued events and run-to-completion state machines, which suits reactive, mode-heavy systems, but a non-preemptive dispatcher still bounds latency by the longest handler. An **RTOS** adds preemptive priority scheduling, blocking primitives, and middleware compatibility, and in exchange requires disciplined handling of priorities, shared resources, stack memory, and schedulability analysis. Most production robotics firmware ends up hybrid, with the tightest control loop isolated in an ISR or top-priority task and the remaining behavior organized as events or tasks. Selection should rest on computed worst-case latencies, measured jitter on the target, and the team's ability to verify concurrency behavior.

**Related Topics**

- Real-time scheduling theory: rate-monotonic, deadline-monotonic, EDF, and response-time analysis with blocking
- Interrupt controller architecture (NVIC priority grouping, tail-chaining) and latency analysis
- Hierarchical state machines and statecharts (UML, SCXML) with code generation
- Active-object frameworks (QP/C, QP/C++) and the actor model in embedded systems
- FreeRTOS, Zephyr, ThreadX, and NuttX kernel internals and porting
- Priority inversion mitigations: priority inheritance, priority ceiling protocol, lock-free design
- Memory-safe and static-allocation strategies for safety-critical firmware
- Low-power design: tickless idle, sleep modes, and wake-latency budgets
- Hardware abstraction layers and driver design for portable firmware
- micro-ROS and the integration of microcontrollers into ROS 2 systems
- Firmware testing: host-based unit tests, hardware-in-the-loop, and trace-based timing validation
- Functional safety standards (IEC 61508, ISO 26262, ISO 13849) and their effect on architecture choices
- Bootloaders, secure boot, and over-the-air firmware update architectures
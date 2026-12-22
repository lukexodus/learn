## Firmware Architecture Patterns


### Purpose and Scope

Firmware architecture is the organization of embedded code into components, together with the execution model that schedules them, the data flow between them, the ownership of resources, and the behavior under failure. In Cyber-Physical Systems (CPS) and Industry 4.0 devices, firmware closes the loop between a physical process and computation: it samples sensors, computes, drives actuators, and communicates with supervisory systems. Timing correctness, fault behavior, and updatability therefore matter as much as functional correctness.

An architecture pattern is a reusable solution to a recurring structural or behavioral problem. Real firmware combines several patterns, for example a layered structure, a preemptive RTOS for concurrency, state machines for mode logic, and a watchdog supervisor for fault detection.

**Key Points**

- Select the simplest execution model that meets the timing requirements with margin. Complexity costs verification effort, memory, and failure modes.
- Architecture is driven by quality attributes: timing determinism, resource limits, safety, security, updatability, testability, and power.
- Specific API names, register behavior, and limits vary between MCU families, RTOS versions, and toolchains. Verify them against the documentation of the parts in use.

### Architecture Drivers

| Driver | Question to answer | Typical architectural consequence |
| --- | --- | --- |
| Timing | Which activities have deadlines, and how tight are they relative to the longest code path? | Interrupt-driven hardware triggering, priority assignment, dedicated control ISR or high-priority task |
| Resources | How much flash, RAM, and CPU headroom exist? | Static allocation, cooperative scheduling for very small parts, removing an RTOS |
| Safety | What happens on a fault, and what is the safe state? | Watchdog supervision, redundancy, partitioning, safe-state-by-default outputs |
| Security | What must be protected, and who may update the device? | Secure boot, signed updates, protected debug ports, isolation |
| Updatability | Must the device be updated in the field, and how safely? | Bootloader, dual-slot images, rollback, versioned persistent data |
| Testability | Can logic be verified without hardware? | Hardware abstraction, dependency inversion, host-based unit tests |
| Power | What is the energy budget? | Event-driven design, tickless idle, sleep-state management |
| Longevity | How long will the product be maintained? | Portable layers, documented interfaces, pinned toolchains |

### Pattern Catalog

| Pattern | Intent | Section |
| --- | --- | --- |
| Layered architecture with HAL | Isolate hardware dependence and enable portability and testing | Layered Structure |
| Superloop (foreground/background) | Simplest execution model: a main loop plus interrupts | Execution Models |
| Cooperative / time-triggered scheduler | Deterministic run-to-completion tasks without preemption | Execution Models |
| Preemptive RTOS tasks | Priority-based concurrency with bounded response time | Execution Models |
| State machine (flat, table-driven, hierarchical) | Make mode logic explicit and verifiable | Event-Driven Design |
| Active object | Encapsulate state and an event queue in one thread of control | Event-Driven Design |
| Publish/subscribe and message passing | Decouple producers from consumers | Communication Patterns |
| Ring buffer and double buffering | Move data between contexts and rates safely | Communication Patterns |
| Sense-compute-actuate control loop | Fixed-period closed-loop control | Control Loop Architecture |
| Static allocation and memory pools | Deterministic memory behavior | Memory Architecture |
| Watchdog supervisor and safe state | Detect hangs and fail safely | Dependability |
| Bootloader with dual-slot update | Update safely in the field | Boot and Update |
| Versioned persistent records | Survive power loss and format evolution | Boot and Update |
| Partitioning and monitor channel | Contain faults and separate criticalities | Dependability |

### Layered Structure

The layered pattern groups code by abstraction level, so that each layer depends only on the layer beneath it, and only through a defined interface.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 470" width="100%" role="img" aria-labelledby="layTitle">
<title id="layTitle">Layered Firmware Architecture (svg_diagram)</title>
<rect x="0" y="0" width="860" height="470" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Layered Firmware Architecture (svg_diagram)</text>
<rect x="30" y="50" width="530" height="55" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="295" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Application</text>
<text x="295" y="92" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">state machines, control algorithms, supervision logic</text>
<rect x="30" y="115" width="530" height="55" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="295" y="137" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Services and Middleware</text>
<text x="295" y="157" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">RTOS, logging, protocol stacks (Modbus, CANopen, MQTT), storage</text>
<rect x="30" y="180" width="530" height="55" rx="6" fill="#fff4e0" stroke="#333333" />
<text x="295" y="202" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Device Drivers</text>
<text x="295" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">sensors, motor drivers, transceivers, external flash</text>
<rect x="30" y="245" width="530" height="55" rx="6" fill="#fde8e8" stroke="#333333" />
<text x="295" y="267" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">HAL / Port Layer</text>
<text x="295" y="287" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">GPIO, UART, SPI, I2C, ADC, timer, DMA interfaces</text>
<rect x="30" y="310" width="530" height="55" rx="6" fill="#f3e8fd" stroke="#333333" />
<text x="295" y="332" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Vendor SDK and Registers</text>
<text x="295" y="352" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">CMSIS, vendor low-level drivers, peripheral registers</text>
<rect x="30" y="375" width="530" height="55" rx="6" fill="#eeeeee" stroke="#333333" />
<text x="295" y="397" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Hardware</text>
<text x="295" y="417" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">MCU, sensors, actuators, power stage</text>
<line x1="580" y1="55" x2="580" y2="425" stroke="#333333" stroke-width="2" marker-end="url(#layArr)" />
<line x1="605" y1="425" x2="605" y2="55" stroke="#333333" stroke-width="2" marker-end="url(#layArr)" />
<text x="580" y="447" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">calls</text>
<text x="608" y="462" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">events</text>
<rect x="640" y="50" width="200" height="380" rx="8" fill="#f5f5f5" stroke="#333333" stroke-width="2" />
<text x="740" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Dependency Rules</text>
<text x="652" y="108" font-family="sans-serif" font-size="11" fill="#111111">Upper layers call down</text>
<text x="652" y="126" font-family="sans-serif" font-size="11" fill="#111111">through interfaces (headers).</text>
<text x="652" y="156" font-family="sans-serif" font-size="11" fill="#111111">Lower layers report up with</text>
<text x="652" y="174" font-family="sans-serif" font-size="11" fill="#111111">callbacks, queues, or events.</text>
<text x="652" y="204" font-family="sans-serif" font-size="11" fill="#111111">Only the HAL/port layer</text>
<text x="652" y="222" font-family="sans-serif" font-size="11" fill="#111111">includes vendor headers.</text>
<text x="652" y="252" font-family="sans-serif" font-size="11" fill="#111111">Drivers depend on HAL</text>
<text x="652" y="270" font-family="sans-serif" font-size="11" fill="#111111">interfaces, not on registers.</text>
<text x="652" y="300" font-family="sans-serif" font-size="11" fill="#111111">Swap the port layer to move</text>
<text x="652" y="318" font-family="sans-serif" font-size="11" fill="#111111">to a new MCU or to a host</text>
<text x="652" y="336" font-family="sans-serif" font-size="11" fill="#111111">test build.</text>
</svg>

#### Layer Responsibilities

| Layer | Responsibility | Should not |
| --- | --- | --- |
| Application | Product behavior: modes, control laws, diagnostics policy | Touch registers or vendor types |
| Services and middleware | Reusable infrastructure: scheduling, logging, protocol stacks, parameter storage | Contain product-specific decisions |
| Device drivers | Talk to external components through HAL interfaces | Assume a specific MCU |
| HAL / port layer | Abstract MCU peripherals with a small, stable interface | Leak vendor types upward |
| Vendor SDK | Register definitions and vendor low-level code | Be called directly from the application |

The terms differ across vendors. A Board Support Package (BSP) usually bundles clock, pin, and board-specific initialization, while a vendor HAL or low-level (LL) library provides peripheral access. The pattern stays the same: isolate the dependency.

#### Dependency Inversion in C

The interface is owned by the consumer (for example a driver or protocol stack), and the port layer implements it. A table of function pointers (an operations table) provides this in plain C.

**Example**

```c
/* hal_uart.h: interface owned by the layer above */
#include <stddef.h>
#include <stdint.h>

typedef enum { HAL_OK = 0, HAL_ERR_BUSY, HAL_ERR_TIMEOUT, HAL_ERR_PARAM } hal_status_t;

typedef struct hal_uart hal_uart_t;

typedef struct {
    hal_status_t (*write)(hal_uart_t *self, const uint8_t *buf, size_t len, uint32_t timeout_ms);
    hal_status_t (*read) (hal_uart_t *self, uint8_t *buf, size_t len, uint32_t timeout_ms);
} hal_uart_ops_t;

struct hal_uart {
    const hal_uart_ops_t *ops;
    void *ctx;                 /* port-specific state, opaque to users */
};
```

```c
/* modbus_rtu.c: a protocol stack that never names a vendor peripheral */
#include "hal_uart.h"

hal_status_t modbus_send(hal_uart_t *u, const uint8_t *frame, size_t len)
{
    if (u == NULL || u->ops == NULL || frame == NULL || len == 0U) {
        return HAL_ERR_PARAM;
    }
    return u->ops->write(u, frame, len, 10U);
}
```

```c
/* test/fake_uart.c: host build, records what was sent */
#include <string.h>
#include "hal_uart.h"

static uint8_t g_sent[256];
static size_t  g_sent_len;

static hal_status_t fake_write(hal_uart_t *self, const uint8_t *buf, size_t len, uint32_t t)
{
    (void)self; (void)t;
    if (len > sizeof g_sent) { return HAL_ERR_PARAM; }
    memcpy(g_sent, buf, len);
    g_sent_len = len;
    return HAL_OK;
}

static hal_status_t fake_read(hal_uart_t *self, uint8_t *buf, size_t len, uint32_t t)
{
    (void)self; (void)buf; (void)len; (void)t;
    return HAL_ERR_TIMEOUT;
}

const hal_uart_ops_t FAKE_UART_OPS = { fake_write, fake_read };
```

The same `modbus_send` links against a vendor-backed port on the target and against the fake on a developer PC.

**Key Points**

- Compile-time binding (link a different port file per build) costs no indirection. Run-time binding (operations tables) costs one indirect call and allows several implementations in one build.
- Keep HAL interfaces small and semantic (`uart_write`) rather than register-shaped (`set_bit_7`). Semantic interfaces survive MCU changes.
- Add timeouts to every blocking HAL call, because an unbounded wait on hardware is a latent system hang.

### Execution Models

#### Model Overview

| Model | Concurrency | Response time behavior | Typical fit | Main limitation |
| --- | --- | --- | --- | --- |
| Superloop with ISRs | One main loop plus interrupt handlers | Bounded by the longest loop pass for polled work, ISR-fast for interrupt work | Small, few activities | Loop time grows as features are added |
| Cooperative scheduler | Run-to-completion tasks in a dispatcher | Bounded by the longest task | Small to mid-size, hard jitter limits | One slow task delays all others |
| Time-triggered cooperative | Tasks released from a static, tick-driven table | Highly predictable, low jitter | Periodic control and monitoring | Sporadic events need polling or ISRs |
| Preemptive RTOS | Priority-scheduled tasks | Bounded per priority by analysis | Many activities with mixed rates | Shared-state hazards, stack per task, tuning |
| Event-driven (active objects) | Event queues and run-to-completion handlers, with or without an RTOS | Bounded by the longest handler per object | Reactive, mode-heavy systems | Needs discipline on event design |
| Asymmetric multiprocessing | Separate cores with separate software | Independent per core | Hard real-time plus rich connectivity | Inter-core communication and debugging complexity |

#### Superloop (Foreground/Background)

Interrupt handlers (foreground) capture events quickly. The main loop (background) performs the processing.

**Example**

```c
#include <stdbool.h>
#include <stdint.h>

volatile uint32_t g_ms;              /* incremented in SysTick_Handler */
volatile bool     g_adc_ready;       /* set by the ADC interrupt       */

void SysTick_Handler(void) { g_ms++; }

int main(void)
{
    board_init();
    uint32_t next_ctrl_ms = g_ms;

    for (;;) {
        uint32_t now = g_ms;                         /* 32-bit aligned read is atomic on Cortex-M */
        if ((int32_t)(now - next_ctrl_ms) >= 0) {    /* wraparound-safe comparison */
            next_ctrl_ms += 10U;
            control_step();
        }
        if (g_adc_ready) {
            g_adc_ready = false;
            filter_sample();
        }
        comms_poll();
        watchdog_service();
    }
}
```

The wraparound-safe comparison `(int32_t)(now - deadline) >= 0` remains correct when the counter overflows, provided the intervals compared are shorter than half the counter range.

The worst-case latency for work handled in the background is approximately one full loop pass:

$$L_{bg,wc} \approx \sum_{i=1}^{N} C_i$$

**Example**

With four background activities of 2 ms, 5 ms, 1 ms, and 0.5 ms, a polled event can wait about $2+5+1+0.5 = 8.5$ ms before being handled. Adding a 10 ms activity raises the bound to 18.5 ms for every other activity, which is the characteristic scaling problem of this pattern.

Use this model when the activity count is small and timing margins are generous, or when interrupts alone handle everything time-critical.

#### Cooperative and Time-Triggered Scheduler

A cooperative scheduler runs tasks to completion in a dispatcher, so tasks never preempt each other. In the time-triggered form, a timer tick releases tasks from a static table, which gives a fixed, inspectable schedule.

**Example**

```c
#include <stddef.h>
#include <stdint.h>

typedef struct {
    void     (*run)(void);
    uint32_t period_ms;
    uint32_t next_ms;       /* initialized to the phase offset */
    uint32_t budget_us;     /* declared execution budget       */
    uint32_t worst_us;      /* observed maximum                */
} ttc_task_t;

extern volatile uint32_t g_ms;
extern uint32_t now_us(void);                        /* hardware timer read */
extern void overrun_hook(size_t index, uint32_t us);

static ttc_task_t s_tasks[] = {
    { control_step,   5U,   0U,  800U, 0U },
    { comms_poll,    10U,   1U, 1500U, 0U },
    { housekeeping, 100U,   2U, 3000U, 0U },
};

void ttc_dispatch(void)
{
    uint32_t now = g_ms;
    for (size_t i = 0; i < sizeof s_tasks / sizeof s_tasks[0]; i++) {
        ttc_task_t *t = &s_tasks[i];
        if ((int32_t)(now - t->next_ms) >= 0) {
            t->next_ms += t->period_ms;              /* catch-up policy: see notes */
            uint32_t t0 = now_us();
            t->run();
            uint32_t dt = now_us() - t0;
            if (dt > t->worst_us)  { t->worst_us = dt; }
            if (dt > t->budget_us) { overrun_hook(i, dt); }
        }
    }
}
```

The main loop calls `ttc_dispatch()` and then sleeps until the next tick (`__WFI()` on Cortex-M, using the standard pattern of checking the tick flag with interrupts masked before sleeping, so a tick cannot be missed).

**Key Points**

- Phase offsets (`next_ms` initial values) spread releases across ticks so that not all tasks start in the same tick.
- Budgets with overrun detection turn a silent timing fault into a visible one.
- Decide the overrun policy explicitly: `next_ms += period` makes a late task run repeatedly to catch up, while `next_ms = now + period` skips missed releases. For control tasks, skipping with a fault counter is often safer than a burst of catch-up executions.
- The schedulability condition is simple: in each tick, the sum of the execution times of the tasks released in that tick must fit in the tick, with margin. The maximum task execution time also sets the response time of the most urgent activity, because nothing preempts a running task.

#### Preemptive RTOS Tasks

A preemptive kernel always runs the highest-priority ready task, and an interrupt can make a higher-priority task ready and cause an immediate context switch on return. Common choices include FreeRTOS, Zephyr, Eclipse ThreadX (formerly Azure RTOS ThreadX), RTEMS, and commercial kernels such as VxWorks, embOS, and QNX. Feature sets, licensing, and certification evidence differ.

**Schedulability analysis.** For periodic tasks with period $T_i$ and worst-case execution time $C_i$, processor utilization is

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

For rate-monotonic priority assignment (shorter period means higher priority) with deadlines equal to periods, the Liu and Layland sufficient bound is

$$U \le n\left(2^{1/n} - 1\right)$$

This bound approaches about 0.693 as $n$ grows. It is sufficient but not necessary, so a task set above the bound may still be schedulable. The exact test is response-time analysis, which iterates

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

starting from $R_i^{(0)} = C_i + B_i$ until convergence. Here $hp(i)$ is the set of higher-priority tasks and $B_i$ is the blocking time from lower-priority tasks (resource locks, non-preemptible sections, and interrupt-disabled regions). Task $i$ meets its deadline if $R_i \le D_i$. Interrupt handlers and kernel overhead add further interference terms.

**Example**

Three tasks with rate-monotonic priorities and no blocking:

| Task | $T_i$ (ms) | $C_i$ (ms) |
| --- | --- | --- |
| $\tau_1$ | 5 | 1 |
| $\tau_2$ | 10 | 2 |
| $\tau_3$ | 20 | 4 |

Utilization is $0.2 + 0.2 + 0.2 = 0.6$, below the bound $3(2^{1/3}-1) \approx 0.78$, so the set is schedulable.

The exact analysis agrees:

- $R_1 = 1$ ms.
- $R_2$: start at 2, then $2 + \lceil 2/5 \rceil \cdot 1 = 3$, then $2 + \lceil 3/5 \rceil \cdot 1 = 3$. So $R_2 = 3$ ms.
- $R_3$: start at 4, then $4 + \lceil 4/5 \rceil \cdot 1 + \lceil 4/10 \rceil \cdot 2 = 7$, then $4 + \lceil 7/5 \rceil \cdot 1 + \lceil 7/10 \rceil \cdot 2 = 8$, then $4 + \lceil 8/5 \rceil \cdot 1 + \lceil 8/10 \rceil \cdot 2 = 8$. So $R_3 = 8$ ms, within its 20 ms deadline.

The $C_i$ values must be measured or analyzed worst cases, not averages. [Inference] Measured maxima from finite tests approximate but do not prove the true worst case.

**Example: FreeRTOS structure**

FreeRTOS uses a higher number for higher priority, and task stack depth is specified in words, not bytes.

```c
#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"

#define CONTROL_PERIOD_TICKS  pdMS_TO_TICKS(5)

typedef struct { TickType_t t; float meas; float u; } log_rec_t;

static QueueHandle_t s_log_q;
static TaskHandle_t  s_comm_task;
static uint32_t      s_log_drops;

static void control_task(void *arg)
{
    (void)arg;
    TickType_t last = xTaskGetTickCount();
    for (;;) {
        vTaskDelayUntil(&last, CONTROL_PERIOD_TICKS);      /* fixed period, no drift */

        float meas = sensor_read();                        /* bounded time, non-blocking */
        float u    = pi_step(&g_pi, g_setpoint, meas);
        actuator_write(u);

        log_rec_t rec = { xTaskGetTickCount(), meas, u };
        if (xQueueSend(s_log_q, &rec, 0) != pdTRUE) {      /* never block the control loop */
            s_log_drops++;
        }
        wd_checkin(WD_CONTROL);
    }
}

void UART_IDLE_IRQHandler(void)                            /* deferred interrupt processing */
{
    BaseType_t woken = pdFALSE;
    uart_clear_idle_flag();
    vTaskNotifyGiveFromISR(s_comm_task, &woken);
    portYIELD_FROM_ISR(woken);
}

static void comm_task(void *arg)
{
    (void)arg;
    for (;;) {
        (void)ulTaskNotifyTake(pdTRUE, pdMS_TO_TICKS(100)); /* timeout keeps check-ins alive */
        process_frames();
        wd_checkin(WD_COMM);
    }
}

static void log_task(void *arg)
{
    (void)arg;
    log_rec_t rec;
    for (;;) {
        if (xQueueReceive(s_log_q, &rec, portMAX_DELAY) == pdTRUE) {
            log_write(&rec);
        }
    }
}

int main(void)
{
    board_init();
    s_log_q = xQueueCreate(32, sizeof(log_rec_t));
    configASSERT(s_log_q != NULL);

    xTaskCreate(control_task, "ctrl", 512, NULL, 4, NULL);
    xTaskCreate(comm_task,    "comm", 512, NULL, 2, &s_comm_task);
    xTaskCreate(log_task,     "log",  384, NULL, 1, NULL);
    vTaskStartScheduler();
    for (;;) { }
}
```

On Cortex-M ports, any interrupt that calls a `...FromISR` function must be assigned a priority that is not numerically lower than the kernel's configured maximum system-call priority (`configMAX_SYSCALL_INTERRUPT_PRIORITY`), otherwise kernel data structures can be corrupted. Consult the port documentation for the exact rule.

**RTOS Design Rules**

- Assign priorities by deadline and period (rate-monotonic or deadline-monotonic), not by perceived importance.
- Keep the high-priority control task free of blocking calls other than its own periodic delay.
- Allocate all kernel objects at start-up, and use static-allocation APIs where certification or fragmentation concerns apply.
- Measure stack high-water marks and keep margin. Combine compiler stack-usage reports (`-fstack-usage`), runtime high-water marks, and overflow checks (MPU guard regions or canaries).
- Prefer task notifications or queues over shared globals for hand-off between contexts.

#### Priority Inversion

Priority inversion occurs when a high-priority task waits for a resource held by a low-priority task that is itself preempted by a medium-priority task.

| Step | Event |
| --- | --- |
| 1 | Low-priority task L takes a mutex |
| 2 | High-priority task H becomes ready, tries to take the mutex, and blocks |
| 3 | Medium-priority task M becomes ready and preempts L |
| 4 | H is delayed for as long as M runs, which is unbounded by anything H controls |

Countermeasures:

- **Priority inheritance:** L temporarily runs at H's priority while holding the mutex. FreeRTOS mutexes (`xSemaphoreCreateMutex`) implement inheritance, while binary semaphores do not.
- **Priority ceiling protocols:** the resource has a ceiling priority, which bounds blocking to one critical section and avoids deadlock among resources using the same protocol. Support depends on the RTOS.
- **Design-level avoidance:** eliminate shared resources between tasks of very different priorities, or give a resource a single owner task (see the Active Object pattern).

### Event-Driven Design

#### Finite State Machines

A finite state machine (FSM) models behavior as states, events, transitions, and actions. It makes operating modes (idle, start-up, running, fault) explicit, reviewable, and testable.

| Style | Description | Use |
| --- | --- | --- |
| Nested switch | `switch(state)` with inner `switch(event)` | Small machines |
| Table-driven | A state-by-event transition table | Medium machines, easy review, data-driven |
| Hierarchical (statechart) | States nest and inherit transitions from parent states | Complex modes with shared behavior (for example "any state on fault goes to Fault") |

**Example**

A pump controller with the modes Idle, Priming, Running, and Fault.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Priming: START
    Priming --> Running: PRESSURE_OK
    Priming --> Idle: STOP
    Priming --> Fault: TIMEOUT
    Running --> Idle: STOP
    Idle --> Fault: FAULT
    Priming --> Fault: FAULT
    Running --> Fault: FAULT
    Fault --> Idle: RESET
```

```c
#include <stddef.h>

typedef enum { ST_IDLE, ST_PRIMING, ST_RUNNING, ST_FAULT, ST_COUNT } state_t;
typedef enum { EV_START, EV_PRESSURE_OK, EV_STOP, EV_FAULT, EV_RESET, EV_TIMEOUT, EV_COUNT } fsm_event_t;

typedef struct {
    state_t next;
    void  (*action)(void);        /* NULL means: event ignored in this state */
} transition_t;

static void act_start_priming(void) { valve_open(); pump_set_speed(PUMP_LOW); timer_start(PRIME_TIMEOUT_MS); }
static void act_run(void)           { timer_cancel(); pump_set_speed(PUMP_NOMINAL); }
static void act_stop(void)          { timer_cancel(); pump_stop(); valve_close(); }
static void act_enter_fault(void)   { timer_cancel(); pump_stop(); valve_close(); alarm_raise(); }
static void act_reset(void)         { alarm_clear(); }

static const transition_t TT[ST_COUNT][EV_COUNT] = {
    [ST_IDLE]    = { [EV_START]       = { ST_PRIMING, act_start_priming } },
    [ST_PRIMING] = { [EV_PRESSURE_OK] = { ST_RUNNING, act_run },
                     [EV_STOP]        = { ST_IDLE,    act_stop },
                     [EV_TIMEOUT]     = { ST_FAULT,   act_enter_fault } },
    [ST_RUNNING] = { [EV_STOP]        = { ST_IDLE,    act_stop } },
    [ST_FAULT]   = { [EV_RESET]       = { ST_IDLE,    act_reset } },
};

static state_t g_state = ST_IDLE;

void fsm_dispatch(fsm_event_t ev)
{
    if (ev == EV_FAULT) {                     /* global transition, like a parent state */
        if (g_state != ST_FAULT) {
            act_enter_fault();
            g_state = ST_FAULT;
        }
        return;
    }
    const transition_t *t = &TT[g_state][ev];
    if (t->action == NULL) {                  /* unspecified entries are zero-initialized */
        return;
    }
    t->action();
    g_state = t->next;
}
```

**Key Points**

- Every defined transition must carry a non-NULL action (use a no-op function if nothing happens). Unspecified table entries are zero-initialized, and a zero `next` would silently mean the first state.
- Dispatch events to completion: an action must not call `fsm_dispatch` recursively. Post a new event instead.
- Make the safe behavior the target of the global fault transition, and keep action functions short and non-blocking.
- Use timeouts (as events) for every state that waits on the physical world, because a sensor or actuator can fail to respond.

#### Active Object

An active object combines private state, an event queue, and one thread of control that processes events one at a time with run-to-completion semantics. Other code interacts with it only by posting events to its queue. Because only one thread touches the object's state, shared-state locking inside the object is unnecessary, and this avoids most priority inversion and race problems.

```mermaid
flowchart LR
    ISR["ISR: capture data, post event"] --> Q1[("Event queue A")]
    TMR["Timer service: post timeout events"] --> Q1
    Q1 --> AO1["Active object A: run-to-completion handler"]
    AO1 -->|"publish"| BUS["Event dispatcher"]
    BUS --> Q2[("Event queue B")]
    Q2 --> AO2["Active object B: run-to-completion handler"]
    AO2 -->|"command"| DRV["Driver and actuator"]
```

**Example**

```c
#include <stdbool.h>
#include <stdint.h>
#include "FreeRTOS.h"
#include "queue.h"
#include "task.h"

typedef struct { uint16_t sig; uint32_t param; } evt_t;

typedef struct ao ao_t;
typedef void (*ao_handler_t)(ao_t *self, const evt_t *e);

struct ao {
    QueueHandle_t q;
    ao_handler_t  handler;
    void         *state;            /* private data of the concrete object */
};

static void ao_task(void *arg)
{
    ao_t *self = (ao_t *)arg;
    evt_t e;
    for (;;) {
        if (xQueueReceive(self->q, &e, portMAX_DELAY) == pdTRUE) {
            self->handler(self, &e);            /* run to completion, never blocks long */
        }
    }
}

bool ao_post(ao_t *self, const evt_t *e)
{
    return xQueueSend(self->q, e, 0) == pdTRUE; /* false means queue full: count and handle */
}

bool ao_post_from_isr(ao_t *self, const evt_t *e, BaseType_t *woken)
{
    return xQueueSendFromISR(self->q, e, woken) == pdTRUE;
}

void ao_start(ao_t *self, const char *name, UBaseType_t prio, uint16_t stack_words, size_t depth)
{
    self->q = xQueueCreate((UBaseType_t)depth, sizeof(evt_t));
    configASSERT(self->q != NULL);
    xTaskCreate(ao_task, name, stack_words, self, prio, NULL);
}
```

Frameworks such as QP (Quantum Platform) provide production-grade active objects with hierarchical state machines, and Zephyr and other RTOSes offer comparable message-queue and work-queue primitives. The pattern can also run without an RTOS, on a cooperative kernel that always runs the highest-priority non-empty queue to completion.

**Key Points**

- Events carry data by value (small structs) or by pointers into a pool with a clear ownership rule. Never post pointers to stack variables.
- Size queues from the worst-case event burst. Decide what to do on overflow (see the overflow policy table below) and count overflows.
- A handler that blocks for a long time stalls that object's queue. Long operations should be split into steps driven by events.

### Communication Patterns

#### Interrupt-to-Task Hand-off

Keep interrupt service routines (ISRs) short. The ISR captures data or a timestamp, clears the hardware flag, and signals a task. The task does the real work.

| Rule | Reason |
| --- | --- |
| Clear the source, capture data, and signal only | Keeps interrupt latency low for other interrupts |
| No blocking calls, no dynamic allocation, no formatted printing | Unbounded time and non-reentrancy |
| Mark shared variables `volatile`, and protect multi-word updates | `volatile` stops the compiler caching a value but provides neither atomicity nor ordering between cores |
| Use only interrupt-safe RTOS calls (`...FromISR`) | Kernel data structures are not safe to modify from arbitrary contexts |
| Document every interrupt priority in one table | Prevents accidental priority conflicts |
| Measure worst-case ISR duration and nesting depth | They feed the interference term in schedulability analysis and the stack size |

On Cortex-M, an aligned 32-bit load or store is atomic, but read-modify-write sequences such as `x++` are not. Use critical sections or atomic operations for those.

#### Single-Producer Single-Consumer Ring Buffer

A ring buffer moves a byte or record stream between an ISR (or DMA) and a task without locks, provided exactly one context writes `head` and exactly one writes `tail`.

**Example**

```c
#include <stdatomic.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

typedef struct {
    uint8_t      *buf;
    size_t        mask;        /* size - 1, size must be a power of two */
    atomic_size_t head;        /* written only by the producer */
    atomic_size_t tail;        /* written only by the consumer */
} rb_t;

bool rb_put(rb_t *r, uint8_t b)
{
    size_t h = atomic_load_explicit(&r->head, memory_order_relaxed);
    size_t n = (h + 1U) & r->mask;
    if (n == atomic_load_explicit(&r->tail, memory_order_acquire)) {
        return false;                                   /* full */
    }
    r->buf[h] = b;
    atomic_store_explicit(&r->head, n, memory_order_release);
    return true;
}

bool rb_get(rb_t *r, uint8_t *b)
{
    size_t t = atomic_load_explicit(&r->tail, memory_order_relaxed);
    if (t == atomic_load_explicit(&r->head, memory_order_acquire)) {
        return false;                                   /* empty */
    }
    *b = r->buf[t];
    atomic_store_explicit(&r->tail, (t + 1U) & r->mask, memory_order_release);
    return true;
}
```

One slot stays unused to distinguish full from empty, so the capacity is `size - 1`. The acquire/release ordering makes the pattern correct on multi-core targets as well. Verify that your toolchain provides lock-free atomics for `size_t` on the target.

#### Double Buffering and DMA Ping-Pong

Two buffers alternate roles: the hardware (DMA) fills one while software processes the other. Many DMA controllers provide half-transfer and transfer-complete interrupts on one circular buffer for the same purpose. The processing time per buffer must satisfy

$$C_{proc} < \frac{N_{samples}}{f_s}$$

**Example**

With a 48 kHz sample rate and 256-sample half-buffers, each half arrives every $256/48000 \approx 5.33$ ms, so processing a half-buffer must finish in well under 5.33 ms, including interrupt and scheduling overhead.

#### Publish/Subscribe and Queue Overflow Policy

An event bus decouples producers from consumers: a producer publishes a typed event, and every subscriber receives a copy or a reference. Keep the subscriber table static, and bound the fan-out.

| Overflow policy | Behavior | Suitable for |
| --- | --- | --- |
| Drop newest | Discard the incoming event, count it | Telemetry, logs |
| Drop oldest | Overwrite the oldest entry | Latest-value-wins data (sensor readings) |
| Block with timeout | Producer waits up to a bound | Non-real-time producers only |
| Escalate to fault | Treat overflow as a system error | Commands and safety-relevant events |

Choose the policy per event type, and never use unbounded blocking in a real-time producer.

### Control Loop Architecture

The core CPS pattern is the periodic sense-compute-actuate loop. Its key properties are a fixed sampling period, low jitter, bounded latency from sensing to actuation, and deterministic behavior on overrun.

#### Timing Budget

End-to-end delay between a physical event and the actuator response is approximately

$$L_{e2e} = L_{sense} + L_{release} + C_{ctrl} + L_{actuate}$$

where $L_{sense}$ is sensor and acquisition latency, $L_{release}$ is the wait from data availability to the start of the control computation, $C_{ctrl}$ is the computation time, and $L_{actuate}$ is the time until the output takes effect. Sampling jitter is $J = L_{max} - L_{min}$ of the release time.

A pure delay $\tau$ adds phase lag $\Delta\phi = \omega_c \tau$ radians at the loop's crossover frequency $\omega_c$, which reduces phase margin. A zero-order hold at the output adds an effective extra delay of about $T_s/2$.

**Example**

For a loop with crossover at 100 Hz, a 10 kHz sampling rate ($T_s = 100\ \mu s$), and 200 µs of measured computation and I/O delay:

- $\omega_c = 2\pi \cdot 100 \approx 628$ rad/s.
- Total delay $\tau \approx 200 + 50 = 250\ \mu s$.
- Phase lag $\approx 628 \times 0.00025 \approx 0.157$ rad $\approx 9.0°$.

Control engineers commonly choose the sampling rate at 10 to 30 times the closed-loop bandwidth. The exact choice depends on the plant, the controller design, and the available margin, so take the target from the control design, not from a rule of thumb alone.

#### Fixed-Period Trigger Chain

For the tightest loops, let hardware, not software, define the period:

1. A hardware timer triggers the ADC at a fixed rate.
2. The ADC result transfers by DMA, and a completion interrupt fires.
3. The control computation runs in that interrupt (short loops) or in a dedicated top-priority task released by it.
4. The output is written to a preloaded (shadow) register, such as a PWM compare register, that takes effect at the next timer update event.

**Example**

```c
typedef struct {
    float kp, ki, dt;
    float out_min, out_max;
    float integ;
} pi_t;

/* PI controller with conditional-integration anti-windup */
float pi_step(pi_t *c, float sp, float meas)
{
    float err  = sp - meas;
    float p    = c->kp * err;
    float cand = c->integ + c->ki * err * c->dt;
    float u    = p + cand;

    if (u > c->out_max) {
        u = c->out_max;
        if (err < 0.0f) { c->integ = cand; }     /* integrate only in the unwinding direction */
    } else if (u < c->out_min) {
        u = c->out_min;
        if (err > 0.0f) { c->integ = cand; }
    } else {
        c->integ = cand;
    }
    return u;
}

void DMA_ADC_TC_IRQHandler(void)                 /* fires at a fixed rate from a timer-triggered ADC */
{
    uint32_t t0 = DWT->CYCCNT;
    dma_clear_tc_flag();

    float i_meas = adc_to_amps(s_adc_buf[0]);
    float duty   = pi_step(&s_current_pi, g_i_ref, i_meas);
    pwm_set_duty_shadow(duty);                   /* applied at the next PWM update event */

    uint32_t cyc = DWT->CYCCNT - t0;
    if (cyc > g_isr_cycles_max) { g_isr_cycles_max = cyc; }
}
```

The DWT cycle counter exists on Cortex-M3/M4/M7/M33 but not on Cortex-M0/M0+. On cores with a floating-point unit, using floating-point in an interrupt adds FPU context-save cost, so measure it.

#### Multi-Rate Cascade

| Loop (illustrative) | Typical rate | Typical placement |
| --- | --- | --- |
| Inner current or torque loop | 10 to 40 kHz | Hardware-triggered ISR |
| Velocity loop | 1 to 5 kHz | High-priority task or ISR divisor |
| Position or process loop | 100 Hz to 1 kHz | Periodic task |
| Supervisory logic, interlocks, mode management | 10 to 100 Hz | Lower-priority periodic task or state machine |
| Communication, logging, diagnostics | Event-driven | Lowest priorities |

Each outer loop must run slower than the loop it commands, and handoff between rates must be explicit (a latest-value buffer or a hold), so the fast loop never reads half-updated data.

#### Logical Execution Time and Time-Triggered Architectures

The Logical Execution Time (LET) pattern fixes the moment inputs are read and outputs are published at the task's period boundaries, regardless of when the computation actually executes inside the period. This makes the observable timing independent of scheduling jitter and execution-time variation, at the cost of adding up to one period of latency. Time-triggered architectures extend this idea across nodes using a global schedule and synchronized clocks.

### Memory Architecture

#### Static Allocation

Firmware that must run for years commonly avoids `malloc` and `free` after start-up, because heap fragmentation and allocation failure are hard to bound and to test. Preferred approaches:

- Allocate all objects statically (file-scope or `static` storage), sized at design time.
- Use fixed-block memory pools for message or buffer objects that have dynamic lifetimes.
- If a heap is unavoidable, allocate only during initialization and never free.

**Example**

```c
#include <stddef.h>
#include <stdint.h>

#define POOL_BLOCKS  16U
#define BLOCK_SIZE   64U

typedef union block {
    union block *next;               /* valid while the block is free */
    uint8_t      data[BLOCK_SIZE];   /* valid while the block is in use */
} block_t;

static block_t  s_pool[POOL_BLOCKS];
static block_t *s_free;

void pool_init(void)
{
    s_free = NULL;
    for (size_t i = 0; i < POOL_BLOCKS; i++) {
        s_pool[i].next = s_free;
        s_free = &s_pool[i];
    }
}

void *pool_alloc(void)
{
    critical_enter();                /* short, bounded: mask interrupts or take a lock */
    block_t *b = s_free;
    if (b != NULL) { s_free = b->next; }
    critical_exit();
    return b;                        /* NULL means exhausted: handle explicitly */
}

bool pool_free(void *p)
{
    block_t *b = (block_t *)p;
    if (b < &s_pool[0] || b > &s_pool[POOL_BLOCKS - 1U]) {
        return false;                /* pointer does not belong to this pool */
    }
    critical_enter();
    b->next = s_free;
    s_free = b;
    critical_exit();
    return true;
}
```

Allocation and free take constant time, and fragmentation is impossible because all blocks have equal size. Alignment follows the union's strictest member, so add an alignment specifier if blocks hold types with stricter alignment, such as `double` on some targets.

#### Sizing Stacks and Buffers

| Item | Method |
| --- | --- |
| Task stack | Static worst-case call depth from compiler stack-usage output, plus context-save frame, plus interrupt nesting frames, plus margin, then confirm with runtime high-water marks |
| Main (interrupt) stack | Worst-case ISR nesting depth times the largest frame |
| Queues and ring buffers | Worst-case burst rate times worst-case consumer delay |
| Pools | Maximum simultaneously live objects plus margin |

Use the linker map and the section sizes (`.text`, `.data`, `.bss`) in continuous integration with a failing threshold, so that unnoticed memory growth becomes a build error.

### Dependability

#### Watchdog Supervisor

A naive design kicks the watchdog from a timer interrupt. The timer keeps running even if every task is hung, so the watchdog never fires. A task-aware supervisor requires each monitored activity to prove progress before the hardware watchdog is serviced.

**Example**

```c
#include <stdatomic.h>
#include <stdint.h>

#define WD_CONTROL  (1UL << 0)
#define WD_COMM     (1UL << 1)
#define WD_LOG      (1UL << 2)
#define WD_ALL      (WD_CONTROL | WD_COMM | WD_LOG)

static atomic_uint_fast32_t s_alive;

void wd_checkin(uint32_t bit)                       /* called by each monitored task */
{
    atomic_fetch_or(&s_alive, bit);
}

void wd_supervisor_tick(void)                       /* called every 100 ms by a supervisor task */
{
    uint32_t bits = (uint32_t)atomic_exchange(&s_alive, 0U);
    if ((bits & WD_ALL) == WD_ALL) {
        iwdg_kick();                                /* every activity showed progress */
    } else {
        retained_ram_log_wd_fault(bits);            /* record who was missing */
        safe_state_enter();                         /* drive outputs safe, then let reset occur */
    }
}
```

**Key Points**

- Use an independent watchdog with its own clock so that a failure of the main clock does not disable it. A windowed watchdog also catches a runaway loop that kicks too often.
- Record the cause of each reset (reset-status register and a record in retained RAM or persistent memory) so that field failures can be diagnosed.
- In the debugger, freeze the watchdog through the vendor debug-freeze setting. Do not disable it in production builds to ease debugging.
- Check-ins from a task that blocks waiting for events must use timeouts (see `ulTaskNotifyTake` above), otherwise idle periods look like hangs.

#### Safe State and Fail-Safe Design

- Define the safe state for every actuator (valve closed, motor torque off, brake applied) and design the hardware so that reset or loss of the processor produces it, for example by pull-down resistors on gate-driver inputs and normally-closed valves.
- Keep the code path into the safe state short, free of dynamic memory, and independent of the subsystem that failed.
- Validate inputs with plausibility checks (range, rate of change, cross-comparison between redundant sensors) before using them.
- Separate fault detection from fault reaction: detection should be cheap and periodic, and reaction should follow a documented policy (latch and alarm, retry, degrade).

#### Redundancy and Partitioning Patterns

| Pattern | Idea | Notes |
| --- | --- | --- |
| Command and monitor channels | A second, independent channel checks the main channel's outputs and can force the safe state | Independence of monitor hardware or software matters for the safety argument |
| Dual-channel comparison (1oo2) | Two channels must agree, or the system goes safe | Improves safety, reduces availability |
| Triple modular redundancy (2oo3) | Majority vote of three channels | Improves availability and fault masking, increases cost |
| Lockstep cores | Two cores execute the same code, hardware compares outputs | Available on some safety-oriented MCUs |
| Diverse redundancy | Different implementations or hardware for the redundant channels | Guards against common-cause design faults |
| Memory protection (MPU) | Restrict each task to its own memory regions, isolating faults | Protects against wild pointers, not against logic errors |
| Runtime self-tests | Periodic RAM tests, flash CRC, clock monitoring, ADC reference checks | Coverage and timing depend on the device and the safety target |

Standards such as IEC 61508, ISO 13849, ISO 26262, and IEC 62443 constrain both architecture and development process. An architecture pattern alone does not establish compliance, and the required evidence depends on the standard and the integrity level.

### Boot and Update

#### Bootloader and Dual-Slot Layout

A field-updatable device needs a small, protected bootloader and two application slots, so that an update can be written and tested while the known-good image remains intact.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 480" width="100%" role="img" aria-labelledby="memTitle">
<title id="memTitle">Dual-Slot Flash Layout, Illustrative 1 MB Device (svg_diagram)</title>
<rect x="0" y="0" width="860" height="480" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Dual-Slot Flash Layout, Illustrative 1 MB Device (svg_diagram)</text>
<rect x="130" y="45" width="320" height="55" fill="#fde8e8" stroke="#333333" />
<text x="290" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Bootloader (64 KB)</text>
<text x="290" y="86" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">write-protected if hardware allows</text>
<rect x="130" y="100" width="320" height="40" fill="#fff4e0" stroke="#333333" />
<text x="290" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Boot state (32 KB)</text>
<rect x="130" y="140" width="320" height="105" fill="#e6f4ea" stroke="#333333" />
<text x="290" y="188" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Slot A (400 KB)</text>
<text x="290" y="206" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">header + application image</text>
<rect x="130" y="245" width="320" height="105" fill="#e8f0fe" stroke="#333333" />
<text x="290" y="293" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Slot B (400 KB)</text>
<text x="290" y="311" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">header + application image</text>
<rect x="130" y="350" width="320" height="50" fill="#f3e8fd" stroke="#333333" />
<text x="290" y="380" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Parameter store (64 KB)</text>
<rect x="130" y="400" width="320" height="50" fill="#eeeeee" stroke="#333333" />
<text x="290" y="430" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Reserved: crash log, factory data (64 KB)</text>
<text x="120" y="55" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">0x00000</text>
<text x="120" y="110" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">0x10000</text>
<text x="120" y="150" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">0x18000</text>
<text x="120" y="255" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">0x7C000</text>
<text x="120" y="360" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">0xE0000</text>
<text x="120" y="410" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">0xF0000</text>
<text x="120" y="450" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">0x100000</text>
<line x1="450" y1="72" x2="480" y2="72" stroke="#333333" />
<text x="490" y="76" font-family="sans-serif" font-size="11" fill="#111111">Verifies images, selects slot, handles rollback</text>
<line x1="450" y1="120" x2="480" y2="120" stroke="#333333" />
<text x="490" y="124" font-family="sans-serif" font-size="11" fill="#111111">Active slot, pending flag, trial counter</text>
<line x1="450" y1="192" x2="480" y2="192" stroke="#333333" />
<text x="490" y="196" font-family="sans-serif" font-size="11" fill="#111111">Running or fallback image</text>
<line x1="450" y1="297" x2="480" y2="297" stroke="#333333" />
<text x="490" y="301" font-family="sans-serif" font-size="11" fill="#111111">Staging slot for the next image</text>
<line x1="450" y1="375" x2="480" y2="375" stroke="#333333" />
<text x="490" y="379" font-family="sans-serif" font-size="11" fill="#111111">Versioned records, two copies</text>
<line x1="450" y1="425" x2="480" y2="425" stroke="#333333" />
<text x="490" y="429" font-family="sans-serif" font-size="11" fill="#111111">Survives updates</text>
</svg>

Flash sizing for this scheme follows

$$S_{flash} \ge S_{boot} + S_{state} + 2\,S_{app} + S_{params} + S_{reserve}$$

**Example**

With $S_{boot} = 64$ KB, $S_{state} = 32$ KB, $S_{app} = 400$ KB, $S_{params} = 64$ KB, and $S_{reserve} = 64$ KB, the total is $64 + 32 + 800 + 64 + 64 = 1024$ KB, exactly filling a 1 MB device. Slot and region boundaries must align with the flash's erase-sector layout, which varies by device.

Two common operating modes exist. In **execute-in-place (XIP) dual-bank** designs, the bootloader jumps to whichever slot is active, and the application is linked for the address of its slot (or is position-independent). In **swap** designs, the bootloader swaps or copies the new image into the primary slot, which trades update time and flash wear for a single link address. MCUboot is an open-source reference bootloader that supports both styles and image signing, and many RTOS ecosystems integrate it.

#### Image Header and Verification

```c
#include <stdint.h>

typedef struct {
    uint32_t magic;             /* identifies a valid image header           */
    uint32_t header_version;
    uint32_t image_size;        /* bytes following the header                */
    uint32_t image_version;     /* monotonic, enables rollback protection    */
    uint32_t load_addr;
    uint8_t  image_hash[32];    /* for example SHA-256 over the image        */
    uint8_t  signature[64];     /* for example ECDSA P-256 or Ed25519        */
    uint32_t header_crc;        /* detects accidental header corruption      */
} fw_header_t;
```

- A CRC detects accidental corruption but not tampering. Authenticity needs a digital signature verified with a public key held in the bootloader (or in a hardware root of trust).
- A monotonic version, optionally backed by a hardware counter, blocks installation of older, vulnerable images.
- The bootloader should validate the header fields (size within slot bounds, reset vector inside the image) before using any of them.

#### Jumping to the Application (Cortex-M)

```c
#include <stdint.h>

typedef void (*entry_fn_t)(void);

void boot_jump(uint32_t app_base)
{
    uint32_t msp   = *(volatile uint32_t *)(app_base);          /* initial stack pointer */
    uint32_t reset = *(volatile uint32_t *)(app_base + 4U);     /* reset handler address */

    /* validate that msp points into RAM and reset lies inside the image before this point */
    __disable_irq();
    /* stop SysTick, disable and clear pending interrupts, deinitialize peripherals */
    SCB->VTOR = app_base;                                       /* relocate the vector table */
    __set_MSP(msp);
    ((entry_fn_t)reset)();
}
```

This sequence is Cortex-M specific. Other architectures use different mechanisms, and some parts have additional requirements such as cache invalidation or MPU reconfiguration.

#### Update State Flow

```mermaid
flowchart TD
    A["Reset"] --> B["Bootloader reads boot state"]
    B --> C{"Update pending in trial?"}
    C -- "Yes, trial count within limit" --> D["Verify trial slot header, hash, signature"]
    C -- "Yes, trial count exceeded" --> R["Mark trial slot bad, select previous slot"]
    C -- "No" --> E["Verify active slot"]
    D -- "Valid" --> F["Increment trial counter, boot trial slot"]
    D -- "Invalid" --> R
    E -- "Valid" --> G["Boot active slot"]
    E -- "Invalid" --> R
    R --> H{"Previous slot valid?"}
    H -- "Yes" --> G
    H -- "No" --> I["Enter recovery mode: serial or USB download"]
    F --> J["Application runs self-test and health check"]
    J -- "Pass" --> K["Application confirms image, clears pending flag"]
    J -- "Fail or watchdog reset" --> A
```

**Key Points**

- Never erase the only working image. Write the new image to the inactive slot, verify it, and only then change the boot state.
- Use a boot trial counter so that a new image that crashes on start-up is rolled back automatically.
- The application, not the bootloader, confirms a new image after its own health checks (communications up, control loop running, sensors plausible).
- Plan for power loss at every step. Boot-state updates must be atomic, typically a single-record write with a CRC or a two-copy scheme.

#### Persistent Parameters

Store configuration and calibration as versioned, checksummed records, using two alternating copies or a log-structured format, so that an interrupted write leaves the previous record intact.

```c
#include <stdint.h>

typedef struct {
    uint32_t magic;          /* record type identifier                      */
    uint16_t schema_version; /* changes when the layout changes             */
    uint16_t length;         /* payload bytes                               */
    uint32_t sequence;       /* increments on each write, newest valid wins */
    uint8_t  payload[56];    /* application-defined parameters              */
    uint32_t crc32;          /* over all preceding fields                   */
} param_record_t;
```

At start-up, read both copies, discard those with a bad CRC, pick the highest valid `sequence`, and migrate older `schema_version` values forward. Keep wear in mind: flash endurance is limited, so avoid writing frequently changing values (counters, logs) to a single location.

### Power Architecture

Event-driven designs suit low-power operation because the processor sleeps whenever no event is pending.

- Use the idle hook (or a tickless idle mode, where supported) to enter a sleep state such as wait-for-interrupt. Deeper states save more energy but increase wake-up latency and may disable peripherals or clocks.
- List the wake sources and the worst-case wake-up latency of each sleep state, and verify that the latency fits the tightest deadline.
- Gate clocks and power domains of unused peripherals, and keep DMA transfers running across sleep where the device supports it.
- Average current is the time-weighted sum of the active and sleep currents:

$$I_{avg} = D \cdot I_{active} + (1 - D) \cdot I_{sleep}$$

where $D$ is the fraction of time the CPU is active.

**Example**

With $I_{active} = 12$ mA, $I_{sleep} = 20\ \mu A$, and a duty cycle $D = 2\ \%$:

$$I_{avg} = 0.02 \times 12\ \text{mA} + 0.98 \times 0.02\ \text{mA} \approx 0.24 + 0.0196 \approx 0.26\ \text{mA}$$

The active-time fraction dominates, so shortening processing time usually saves more energy than reducing sleep current.

### Testability and Verification Architecture

| Level | Technique | What it verifies |
| --- | --- | --- |
| Unit (host) | Unity with CMock or Ceedling, GoogleTest, fake HAL implementations | Logic, state machines, protocol parsers |
| Integration (target) | On-target test runners, RTOS-aware tests | Drivers, timing, interrupt interactions |
| Simulation | Renode, QEMU, vendor simulators | Boot flow and peripheral behavior without hardware |
| Hardware-in-the-loop (HIL) | Real controller connected to a plant simulator | Closed-loop behavior, fault injection |
| Timing analysis | DWT cycle counter, instruction trace, GPIO markers and a logic analyzer, static WCET tools | Worst-case execution time and jitter |
| Static analysis | Compiler warnings as errors, MISRA C checkers, stack-usage and call-graph analysis | Coding-rule violations and latent defects |
| Fault injection | Forced sensor faults, corrupted images, power interruption | Safe-state and recovery behavior |

Patterns that make this practical:

- Keep the state machine, the control algorithms, and the protocol parsers free of hardware types. They then compile unchanged for the host.
- Inject time (a clock interface) rather than reading the hardware timer directly, so tests can advance time deterministically.
- Put all assertions under an explicit policy: in development they stop the system, and in production they route to fault handling and logging.
- Preserve diagnostic data at failure (fault registers, stacked program counter, task states) in retained memory for post-mortem analysis.

### Industry 4.0 Integration Patterns

| Concern | Pattern | Notes |
| --- | --- | --- |
| Protocol diversity (Modbus, CANopen, EtherCAT, PROFINET, OPC UA, MQTT) | Transport abstraction below protocol stacks, protocol adapters above a neutral internal data model | Swapping a protocol should not touch control code |
| Decoupling control from connectivity | Control runs at fixed priority on isolated resources, connectivity runs at lower priority and exchanges data through latest-value buffers or queues | A network stall must never stall the control loop |
| Unreliable uplinks | Store-and-forward buffering with bounded storage and explicit loss policy | Avoid unbounded RAM growth when the network is down |
| Time alignment across devices | Synchronized clocks (NTP or IEEE 1588 PTP where supported) and timestamps at the point of sampling | Timestamp at acquisition, not at transmission |
| Remote configuration and updates | Signed, versioned updates and parameter sets with rollback | Device identity and authentication are part of the design |
| Digital twin and condition monitoring | Edge feature extraction, with telemetry sent at a lower rate than control | Bandwidth and flash-wear budgets apply |
| Mixed MCU and Linux systems | Hard real-time control on the microcontroller or a real-time core, rich connectivity and analytics on the Linux side, joined by a defined message interface | Shared-memory interfaces need explicit ownership rules and memory barriers |
| Security | Secure boot, protected debug ports, least-privilege task separation, secure storage of keys | Industrial security guidance such as IEC 62443 addresses device and lifecycle requirements |

**Key Points**

- A common structure is a small, real-time control firmware that exposes only a narrow, validated command and telemetry interface, and a separate communications component that adapts it to fieldbus and cloud protocols.
- The network-facing part is the larger attack surface, so isolation (separate core, MPU partition, or separate MCU) limits the damage from a compromise.

### Anti-Patterns

| Anti-pattern | Problem | Remedy |
| --- | --- | --- |
| Application logic inside ISRs | Long interrupt latency, hard-to-test code | Capture and signal in the ISR, process in a task |
| Busy-wait delays in control paths | Wasted CPU, hidden blocking | Timers, events, or hardware triggers |
| Unprotected shared globals | Torn reads, races | Queues, atomics, or a single owner task |
| `malloc` and `free` at run time | Fragmentation and allocation failure | Static allocation and pools |
| Unbounded waits on hardware | System hangs | Timeouts on every wait, with fault handling |
| Vendor headers included everywhere | Non-portable, untestable code | HAL boundary |
| One giant task doing everything | No priority control, long response times | Split by timing requirement |
| Priorities assigned by importance | Missed deadlines | Rate-monotonic or deadline-monotonic assignment |
| Unconditional watchdog kick in a timer ISR | Watchdog cannot detect hung tasks | Supervisor that requires progress evidence |
| Ignored return codes and full queues | Silent data loss | Check, count, and handle every failure |
| Unversioned persistent data and protocols | Breakage on update | Schema versions and migration |
| Floating-point and formatted printing in ISRs | Unbounded, non-reentrant, or slow | Fixed-size binary log records handled outside the ISR |

### Choosing an Architecture

```mermaid
flowchart TD
    A["Start: list activities, rates, and deadlines"] --> B{"Few activities, generous timing margins?"}
    B -- "Yes" --> C["Superloop with interrupts"]
    B -- "No" --> D{"Longest task short compared with tightest deadline?"}
    D -- "Yes" --> E["Cooperative or time-triggered scheduler"]
    D -- "No" --> F{"Complex reactive behavior with many event sources?"}
    F -- "Yes" --> G["Preemptive RTOS with active objects and state machines"]
    F -- "No" --> H["Preemptive RTOS with rate-monotonic tasks"]
    C --> I{"Safety or mixed criticality?"}
    E --> I
    G --> I
    H --> I
    I -- "Yes" --> J["Add partitioning: MPU, separate safety MCU or core, monitor channel"]
    I -- "No" --> K["Layered HAL, tests, watchdog supervisor, update path"]
    J --> K
```

Practical guidance:

- Start from the tightest deadline and the longest code path. If the longest non-preemptible path already threatens the deadline, cooperative scheduling is ruled out.
- Move the hardest real-time loop into a hardware-triggered ISR or a dedicated core when jitter requirements are at the microsecond scale.
- Adopt an RTOS when the number of independent activities, blocking interactions, or third-party stacks makes a hand-built scheduler the riskier choice, not merely because it is fashionable.
- Decide the update, security, and safe-state strategy at the start. These are the hardest concerns to retrofit.

### Review Checklist

- Every activity has a period or event source, a deadline, a measured worst-case execution time, and an assigned priority or slot.
- Every interrupt has a documented priority, a measured worst-case duration, and a defined hand-off to a task.
- Every shared variable has a single writer or an explicit protection mechanism.
- All buffers, queues, and pools are sized from worst-case analysis, and overflow policies are explicit.
- Hardware waits have timeouts, and each failure maps to a defined reaction.
- Outputs default to the safe state on reset and on watchdog expiry.
- Hardware access is confined to the HAL, and logic compiles and is tested on a host.
- The update path is signed, power-fail-safe, and rollback-capable, and persistent data is versioned.
- Stack, flash, and RAM usage are tracked in continuous integration with failing thresholds.

**Conclusion**

Firmware architecture for CPS and Industry 4.0 is the discipline of matching an execution model, a structural organization, and a failure strategy to the timing and risk profile of the physical process. A layered structure with a thin hardware abstraction keeps code portable and testable. The execution model, ranging from a superloop through a time-triggered scheduler to a preemptive RTOS with active objects, should be chosen by analysis of deadlines and worst-case execution times. Explicit state machines, fixed-period control loops, static memory, task-aware watchdog supervision, and a safe-state-by-default design provide predictable behavior under fault, while a signed dual-slot update mechanism and versioned persistent data sustain the product over its service life. Register-level details, RTOS APIs, and certification requirements vary by platform and standard, so verify them against the documentation for the specific devices and tools.

**Related Topics**

- Real-time scheduling theory: deadline-monotonic analysis, EDF, resource-sharing protocols, and worst-case execution time analysis
- Hierarchical state machines and statechart frameworks (QP and UML state semantics)
- RTOS internals: context switching, tick handling, interrupt priority configuration, and memory protection (MPU) tasks
- Hardware abstraction and driver models: Zephyr device model, CMSIS, and embedded Rust HAL traits
- Secure boot, MCUboot, hardware roots of trust, and secure update design
- Functional safety software architecture: IEC 61508, ISO 13849, ISO 26262, and freedom from interference
- Digital control implementation: fixed-point arithmetic, discretization, and anti-windup variants
- Fieldbus and industrial protocol stacks: CANopen, Modbus, EtherCAT, PROFINET, and OPC UA
- Heterogeneous multicore design and inter-core communication (OpenAMP, RPMsg)
- Low-power firmware design: tickless idle, energy profiling, and sleep-state management
- Host-based and hardware-in-the-loop testing, fault injection, and continuous integration for firmware
- Coding standards and static analysis: MISRA C, CERT C, and defensive programming policy
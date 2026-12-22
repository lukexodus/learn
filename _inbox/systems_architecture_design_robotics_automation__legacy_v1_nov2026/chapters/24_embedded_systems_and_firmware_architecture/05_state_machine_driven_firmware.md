## State Machine Driven Firmware


### Scope and Architectural Role

Robotics and automation firmware is inherently *reactive*: it must respond to sensor events, commands, timeouts, and faults, and the correct response depends on what the system has already done. A **finite state machine (FSM)** makes that history explicit. Instead of scattering `if (flag_a && !flag_b)` logic across loops and ISRs, the firmware declares a finite set of *states*, the *events* it accepts, and the *transitions* and *actions* that connect them. The resulting structure is analyzable, testable, and reviewable against a safety specification.

**Key Points**

- A state machine is a *model of behavior* first and a code pattern second. The diagram or table is the authoritative specification, and the code is a faithful encoding of it.
- State machines replace implicit state (combinations of flags, counters, and "mode" variables) with a single explicit state variable per machine. This eliminates entire classes of impossible-combination bugs.
- Run-to-completion (RTC) semantics, where one event is fully processed before the next is dispatched, remove most concurrency hazards inside a machine.
- Hierarchical and concurrent (orthogonal) state machines scale the approach to real robots without the state-explosion problem of flat FSMs.
- Safety behavior (e-stop, fault, safe-stop) belongs in the state model as first-class states with explicit, reviewable entry conditions, and must be backed by hardware safety mechanisms rather than relying on the state machine alone.

### Foundational Concepts

- **State:** a condition of the system during which it exhibits a defined behavior and waits for events (for example `IDLE`, `HOMING`, `RUNNING`, `FAULT`).
- **Event (trigger):** an occurrence that may cause a transition (limit switch hit, command received, timer expired, fault flag asserted).
- **Transition:** a change from a source state to a target state, optionally guarded and with an associated action.
- **Guard:** a boolean condition evaluated when an event arrives. The transition fires only if the guard is true.
- **Action:** code executed on a transition, on state entry, on state exit, or while in a state (do/activity).
- **Entry/exit actions:** code run every time a state is entered or left regardless of which transition caused it. They are the correct place for setup and teardown such as enabling or disabling a driver stage.
- **Extended state (context):** data variables (counters, setpoints) that accompany the state machine. They allow a small number of states to model large behavior spaces.
- **Run-to-completion (RTC):** the rule that an event is processed to completion (guards, exit, transition action, entry) before the next event is taken from the queue.
- **Mealy vs Moore machines:** a Moore machine's outputs depend only on the current state. A Mealy machine's outputs depend on the state and the input event. Most embedded designs mix both: outputs on entry/exit are Moore-style, and transition actions are Mealy-style.

Formally, a deterministic FSM is the tuple:

$$M = (S, E, \delta, s_0, A)$$

where $S$ is the finite set of states, $E$ the set of events, $\delta : S \times E \rightarrow S$ the transition function, $s_0 \in S$ the initial state, and $A$ the set of actions associated with transitions or states.

### Why State Machines Suit Embedded Robotics

| Property | Benefit in firmware |
| --- | --- |
| **Explicit behavior space** | Every state and event combination is either handled or deliberately ignored, which exposes unhandled cases at review time |
| **Bounded execution** | Each dispatch performs a bounded amount of work, which fits real-time constraints |
| **Low memory footprint** | A state variable and a transition table can fit in a few bytes of RAM and a modest amount of flash |
| **Testability** | The machine is a pure function of (state, event, context), so it can be tested on a host with scripted event sequences |
| **Traceability** | States and transitions map directly to requirements and hazard analyses |
| **Determinism** | Same inputs and same initial state produce the same behavior, aiding debugging and certification |

### Reference Architecture

```mermaid
flowchart LR
    subgraph Sources["Event Sources"]
        ISR["ISRs: timers, GPIO, DMA, comms"]
        TSK["Tasks: sensors, protocol parsers"]
        TMR["Software timers / timeouts"]
    end
    Q["Event Queue (bounded, prioritized)"]
    D["Dispatcher (run-to-completion loop)"]
    subgraph FSMs["State Machines"]
        SM1["Mode / Supervisor FSM"]
        SM2["Axis / Actuator FSM"]
        SM3["Comms / Link FSM"]
    end
    ACT["Actions: drivers, HAL calls, outputs"]
    Sources --> Q
    Q --> D
    D --> SM1
    D --> SM2
    D --> SM3
    SM1 -- "posts events" --> Q
    SM2 -- "posts events" --> Q
    SM3 -- "posts events" --> Q
    SM1 --> ACT
    SM2 --> ACT
    SM3 --> ACT
```

Core principles of this architecture:

1. **ISRs and tasks produce events; they do not run state logic.** An ISR posts a small event record to a queue and returns.
2. **One dispatcher (or one thread per active object) consumes events** and invokes the owning machine, guaranteeing RTC semantics.
3. **Actions call the driver/HAL layer** and never block indefinitely.
4. **Machines communicate by posting events to each other**, not by reading each other's state variables.

### Implementation Patterns in C

#### Pattern 1: Nested `switch` (Enumerated State and Event)

The simplest pattern. Suitable for small machines with few states.

```c
typedef enum { ST_IDLE, ST_HOMING, ST_READY, ST_RUNNING, ST_FAULT } state_t;
typedef enum { EV_START, EV_HOME_DONE, EV_STOP, EV_LIMIT_HIT, EV_FAULT, EV_RESET } event_id_t;

typedef struct {
    state_t  state;
    uint32_t homing_timeout_ms;
} axis_t;

void axis_dispatch(axis_t *a, event_id_t ev)
{
    switch (a->state) {
    case ST_IDLE:
        if (ev == EV_START) { motor_enable(true); start_homing(); a->state = ST_HOMING; }
        break;
    case ST_HOMING:
        if (ev == EV_HOME_DONE)      { a->state = ST_READY; }
        else if (ev == EV_FAULT)     { motor_enable(false); a->state = ST_FAULT; }
        break;
    case ST_READY:
        if (ev == EV_START)          { begin_motion(); a->state = ST_RUNNING; }
        break;
    case ST_RUNNING:
        if (ev == EV_STOP)           { halt_motion(); a->state = ST_READY; }
        else if (ev == EV_LIMIT_HIT || ev == EV_FAULT) { motor_enable(false); a->state = ST_FAULT; }
        break;
    case ST_FAULT:
        if (ev == EV_RESET)          { a->state = ST_IDLE; }
        break;
    default:
        motor_enable(false); a->state = ST_FAULT;    /* corrupted state: fail safe */
        break;
    }
}
```

**Weakness:** duplicated exit actions (note `motor_enable(false)` repeated), easy to forget an exit action on one path, and growth is unwieldy. The `default` branch handles state-variable corruption by driving to a safe state.

#### Pattern 2: State-Transition Table (Data-Driven)

The behavior is data. The table can be reviewed against a specification, checked automatically for completeness, and placed in flash (`const`).

```c
typedef bool (*guard_fn)(const axis_t *a, const event_t *e);
typedef void (*action_fn)(axis_t *a, const event_t *e);

typedef struct {
    state_t    from;
    event_id_t event;
    guard_fn   guard;     /* NULL means always true */
    action_fn  action;    /* NULL means no action */
    state_t    to;
} transition_t;

static const transition_t TABLE[] = {
    /* from        event          guard         action          to */
    { ST_IDLE,    EV_START,      NULL,         act_begin_home, ST_HOMING  },
    { ST_HOMING,  EV_HOME_DONE,  NULL,         NULL,           ST_READY   },
    { ST_HOMING,  EV_FAULT,      NULL,         act_disable,    ST_FAULT   },
    { ST_READY,   EV_START,      g_in_limits,  act_begin_move, ST_RUNNING },
    { ST_RUNNING, EV_STOP,       NULL,         act_halt,       ST_READY   },
    { ST_RUNNING, EV_FAULT,      NULL,         act_disable,    ST_FAULT   },
    { ST_RUNNING, EV_LIMIT_HIT,  NULL,         act_disable,    ST_FAULT   },
    { ST_FAULT,   EV_RESET,      g_fault_clear,NULL,           ST_IDLE    },
};

void axis_dispatch(axis_t *a, const event_t *e)
{
    for (size_t i = 0; i < sizeof TABLE / sizeof TABLE[0]; i++) {
        const transition_t *t = &TABLE[i];
        if (t->from == a->state && t->event == e->id &&
            (t->guard == NULL || t->guard(a, e))) {
            if (t->action) t->action(a, e);
            a->state = t->to;
            return;                      /* first match wins; order encodes priority */
        }
    }
    /* Unhandled event: ignore or log, depending on policy */
    stats_unhandled(a->state, e->id);
}
```

The linear scan is $O(N_{transitions})$. For large tables, use a 2D array indexed `[state][event]` (constant time, more flash) as shown next.

```c
typedef struct { action_fn action; state_t next; } cell_t;
static const cell_t TT[ST_COUNT][EV_COUNT] = {
    [ST_IDLE]    = { [EV_START]  = { act_begin_home, ST_HOMING } },
    [ST_HOMING]  = { [EV_HOME_DONE] = { NULL, ST_READY }, [EV_FAULT] = { act_disable, ST_FAULT } },
    /* ... */
};

void dispatch(axis_t *a, event_id_t ev)
{
    const cell_t *c = &TT[a->state][ev];
    if (c->action || c->next != 0) {      /* cell populated (use an explicit sentinel in production) */
        if (c->action) c->action(a, NULL);
        a->state = c->next;
    }
}
```

The 2D form has a pitfall: a zero-initialized entry is indistinguishable from "go to state 0" unless the enum reserves `0` as an invalid sentinel (`ST_NONE = 0`). Use an explicit sentinel in production code.

#### Pattern 3: State-Handler Functions (State as Function Pointer)

Each state is a function that takes an event and returns the next state or a status. This is the foundation of many compact frameworks.

```c
typedef struct fsm fsm_t;
typedef enum { RET_HANDLED, RET_TRAN, RET_IGNORED } ret_t;
typedef ret_t (*state_fn)(fsm_t *f, const event_t *e);

struct fsm { state_fn current; state_fn target; /* context ... */ };

#define TRAN(f, s)  ((f)->target = (s), RET_TRAN)

static ret_t st_idle(fsm_t *f, const event_t *e)
{
    switch (e->id) {
    case SIG_ENTRY: motor_enable(false); return RET_HANDLED;
    case SIG_START: return TRAN(f, st_homing);
    default:        return RET_IGNORED;
    }
}

void fsm_dispatch(fsm_t *f, const event_t *e)
{
    ret_t r = f->current(f, e);
    if (r == RET_TRAN) {
        f->current(f, &EV_EXIT);            /* run exit of old state */
        f->current = f->target;
        f->current(f, &EV_ENTRY);           /* run entry of new state */
    }
}
```

This pattern places entry and exit actions in the state handler, so they execute on every path into or out of the state, which removes the duplicated-cleanup weakness of Pattern 1.

#### Pattern 4: Hierarchical State Machine (HSM)

A flat FSM suffers **state explosion** when many states share common behavior. For example, every operating state should respond to `EV_ESTOP` identically. In a flat design, that transition is duplicated in every state. In a hierarchical machine, states nest: a child state inherits its parent's transitions unless it overrides them.

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> Operational: self_test_ok
    Init --> Fault: self_test_fail
    state Operational {
        [*] --> Idle
        Idle --> Homing: cmd_home
        Homing --> Ready: home_done
        Ready --> Running: cmd_run
        Running --> Ready: cmd_stop
        Homing --> Ready: timeout_skip
    }
    Operational --> SafeStop: estop
    Operational --> Fault: fault
    SafeStop --> Operational: estop_released_and_reset
    Fault --> Init: reset_cmd
```

Here `estop` and `fault` are declared once on the `Operational` superstate and apply to every substate. Events not handled by a substate **bubble up** to its parent. On a transition, the framework runs exit actions from the source up to the least common ancestor (LCA), then entry actions down to the target.

Transition execution order for an HSM transition from source state $S_{src}$ to target $S_{tgt}$ with least common ancestor $L$:

$$\text{exit}(S_{src}) \rightarrow \dots \rightarrow \text{exit}(\text{child of } L) \rightarrow \text{action} \rightarrow \text{entry}(\text{child of } L) \rightarrow \dots \rightarrow \text{entry}(S_{tgt})$$

**Example (minimal HSM dispatcher using parent pointers):**

```c
typedef struct state state_node_t;
struct state {
    const state_node_t *parent;
    ret_t (*handler)(fsm_t *f, const event_t *e);
};

void hsm_dispatch(fsm_t *f, const event_t *e)
{
    const state_node_t *s = f->current;
    ret_t r;
    do {
        r = s->handler(f, e);                 /* try to handle in the current state */
        if (r != RET_IGNORED) break;
        s = s->parent;                        /* bubble up to superstate */
    } while (s != NULL);

    if (r == RET_TRAN) hsm_transition(f, f->current, f->target);  /* exit/entry along the path */
}
```

`hsm_transition` computes the LCA by walking parent chains, runs exits upward, then entries downward. Open-source frameworks such as QP/C (Quantum Leaps) implement this with additional guarantees. Verify framework behavior and licensing against the version used.

#### Pattern 5: Orthogonal Regions and Concurrent Machines

Independent aspects of a robot (drive mode, communication link, battery status) evolve concurrently. Modeling them as one flat machine multiplies the states, producing $|S_1| \times |S_2| \times |S_3|$ combinations. Instead, use **separate machines or orthogonal regions** that communicate through events.

| Modeling choice | State count (3 aspects with 5, 4, 3 states) |
| --- | --- |
| Single flat FSM (Cartesian product) | $5 \times 4 \times 3 = 60$ |
| Three independent machines | $5 + 4 + 3 = 12$ |

#### Pattern 6: Active Objects (Event-Driven Concurrency)

An **active object** combines a state machine, a private event queue, and a thread of execution. Other contexts interact with it only by posting events, never by calling its internals. This provides lock-free (by design) encapsulation of state and run-to-completion semantics per object.

```c
typedef struct {
    fsm_t        fsm;
    QueueHandle_t queue;       /* RTOS queue of event_t */
    TaskHandle_t  task;
} active_obj_t;

static void ao_task(void *arg)
{
    active_obj_t *ao = arg;
    event_t e;
    for (;;) {
        if (xQueueReceive(ao->queue, &e, portMAX_DELAY) == pdTRUE) {
            fsm_dispatch(&ao->fsm, &e);          /* RTC: one event fully processed */
        }
    }
}

bool ao_post(active_obj_t *ao, const event_t *e)           /* task context */
{
    return xQueueSend(ao->queue, e, 0) == pdTRUE;         /* never block; count failures */
}

bool ao_post_isr(active_obj_t *ao, const event_t *e)       /* ISR context */
{
    BaseType_t woken = pdFALSE;
    bool ok = (xQueueSendFromISR(ao->queue, e, &woken) == pdTRUE);
    portYIELD_FROM_ISR(woken);
    return ok;
}
```

Queue sizing must be derived from worst-case event arrival rate and worst-case dispatch time. A full queue is a fault condition and must be counted, not silently ignored.

### Event Handling and Timing

#### Event Queue Design

| Design choice | Guidance |
| --- | --- |
| **Bounded capacity** | Dynamic growth is unacceptable in real-time systems. Size from analysis and report overflow |
| **Event payload** | Small fixed-size records (ID plus a few words), or pointers into statically allocated pools |
| **Priority** | Safety events (fault, e-stop) either use a separate high-priority queue or are posted to the front of the queue |
| **Ordering** | FIFO within a priority level, so the sequence of events is preserved |
| **Overflow policy** | Define per-event: drop-newest, drop-oldest, or escalate to a fault. Never silently drop commands |
| **ISR posting** | Use ISR-safe APIs only, and keep the ISR to "post and return" |

Queue sizing sketch: for an event type arriving at maximum rate $\lambda$ (events/s) and a dispatcher that can stall for at most $T_{stall}$ seconds:

$$N_{queue} \ge \lceil \lambda \, T_{stall} \rceil + \text{margin}$$

#### Timeouts and Time-Driven Transitions

Time is an event source. Do not use blocking `delay()` calls inside states. Instead, use one of the following patterns:

1. **Time events:** entering a state arms a one-shot software timer that posts `EV_TIMEOUT` when it expires. Exiting the state disarms the timer.
2. **Tick-based counters:** a periodic tick event decrements a counter held in the machine's context. At zero, the state reacts.
3. **Timestamp comparison:** record `t_enter = time_now_ms()` on entry and compare with a wrap-safe subtraction.

```c
/* Wrap-safe elapsed-time check; valid for spans below 2^31 ms */
static inline bool elapsed_ms(uint32_t now, uint32_t start, uint32_t span)
{
    return (uint32_t)(now - start) >= span;
}

static ret_t st_homing(fsm_t *f, const event_t *e)
{
    switch (e->id) {
    case SIG_ENTRY: f->t_enter = time_now_ms(); start_homing(); return RET_HANDLED;
    case SIG_TICK:
        if (elapsed_ms(time_now_ms(), f->t_enter, HOMING_TIMEOUT_MS)) {
            return TRAN(f, st_fault_homing_timeout);
        }
        return RET_HANDLED;
    case SIG_HOME_DONE: return TRAN(f, st_ready);
    default:            return RET_IGNORED;
    }
}
```

Every state that waits on an external response should have a timeout transition. A state that can wait forever is a latent hang.

#### Debouncing, Filtering, and Hysteresis in the Event Layer

Raw signals should be conditioned before becoming events: debounce mechanical switches over a time window, apply hysteresis to analog thresholds to avoid chattering, and require *N consecutive confirmations* for fault conditions where false trips are costly. The conditioning logic generates clean events. The state machine should not contain raw-signal filtering.

### Safety-Oriented State Machine Design

**Required design properties for the supervisory (mode) machine:**

1. **Completeness:** every (state, event) pair has a defined response, which may be an explicit "ignore" documented as intentional.
2. **Determinism:** at most one transition is enabled for any (state, event, guard) combination. Guard overlap is a defect.
3. **Reachability and liveness:** every state is reachable from the initial state, and every non-terminal state has an exit path (including a timeout).
4. **Safe-state reachability:** from every state there exists a transition to a defined safe state on a fault event.
5. **Fail-safe default:** an invalid state variable value (memory corruption, cosmic upset) leads to the safe state, not to undefined behavior.
6. **No automatic restart from fault:** leaving `FAULT` requires an explicit, validated recovery action (operator reset plus verification that the cause has cleared).
7. **Entry actions establish safe outputs:** a state's entry action sets actuator outputs to the values required in that state, so outputs never depend on which path led there.

**Typical supervisory state set for a mobile or manipulator robot:**

| State | Entry actions | Permitted events | Exit conditions |
| --- | --- | --- | --- |
| `INIT` | Run self-test, load calibration, outputs de-energized | self-test result | pass → `STANDBY`, fail → `FAULT` |
| `STANDBY` | Actuator power stage disabled, brake engaged | enable command, config | enable accepted → `ARMED` |
| `ARMED` | Power stage enabled at zero command, watchdog monitoring on | motion commands, disable | command → `ACTIVE`, disable → `STANDBY` |
| `ACTIVE` | Control loops running within limits | setpoints, stop, limit events | stop → `ARMED`, fault → `FAULT`, estop → `SAFE_STOP` |
| `SAFE_STOP` | Controlled deceleration, then brake and torque off | e-stop released and reset | reset sequence → `STANDBY` |
| `FAULT` | Torque off, brake engaged, fault code latched | reset (guarded by cause cleared) | validated reset → `INIT` |

**State-machine-level safety does not replace hardware safety.** E-stop circuits, safe torque off (STO), and watchdogs must function even if the firmware state machine is hung or corrupted. The state machine then *reports and coordinates* those mechanisms. Applicable functional-safety standards (such as IEC 61508 or ISO 13849) impose process, diagnostic-coverage, and architecture requirements beyond the content in this reference.

#### State Variable Integrity

For safety-relevant machines, protect the state variable against corruption:

```c
typedef struct {
    uint32_t state;
    uint32_t state_inv;      /* bitwise complement of state */
} safe_state_t;

static inline void set_state(safe_state_t *s, uint32_t v) { s->state = v; s->state_inv = ~v; }

static inline bool state_valid(const safe_state_t *s)
{
    return (s->state ^ s->state_inv) == 0xFFFFFFFFu && s->state < ST_COUNT;
}
```

Check `state_valid()` at each dispatch. On failure, force the safe output configuration through the lowest-level driver and latch a fault. This detects many (not all) single-event corruptions. Diagnostic coverage must be established by analysis for the specific target.

### Worked Example: Motor Axis Supervisor

#### Requirements

- Axis must be homed before accepting motion commands.
- Over-current or position-limit violation immediately disables the drive.
- A command not acknowledged within 50 ms is treated as a communication fault.
- Fault recovery requires an explicit reset command and cleared fault flags.

#### State Diagram

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> Homing: EV_ENABLE
    Homing --> Ready: EV_HOME_DONE
    Homing --> Fault: EV_TIMEOUT / EV_OVERCURRENT
    Ready --> Moving: EV_MOVE [target within limits]
    Ready --> Disabled: EV_DISABLE
    Moving --> Ready: EV_MOVE_DONE
    Moving --> Ready: EV_STOP
    Moving --> Fault: EV_OVERCURRENT / EV_LIMIT / EV_TIMEOUT
    Fault --> Disabled: EV_RESET [faults cleared]
```

#### Implementation (table-driven with entry/exit semantics)

```c
typedef enum { S_DISABLED, S_HOMING, S_READY, S_MOVING, S_FAULT, S_COUNT } s_t;
typedef enum { E_ENABLE, E_DISABLE, E_HOME_DONE, E_MOVE, E_MOVE_DONE, E_STOP,
               E_OVERCURRENT, E_LIMIT, E_TIMEOUT, E_RESET, E_COUNT } e_t;

typedef struct { e_t id; float target_rad; } ev_t;

typedef struct {
    s_t      state;
    uint32_t t_enter_ms;
    float    min_rad, max_rad;
    uint8_t  fault_flags;
} axis_ctx_t;

/* Entry/exit actions indexed by state */
static void on_entry(axis_ctx_t *c, s_t s)
{
    c->t_enter_ms = time_now_ms();
    switch (s) {
    case S_DISABLED: drive_enable(false); brake_engage(true);  break;
    case S_HOMING:   brake_engage(false); drive_enable(true); homing_start(); break;
    case S_READY:    velocity_cmd(0.0f); break;
    case S_MOVING:   motion_start(); break;
    case S_FAULT:    drive_enable(false); brake_engage(true); fault_latch(c->fault_flags); break;
    default: break;
    }
}
static void on_exit(axis_ctx_t *c, s_t s)
{
    if (s == S_MOVING) motion_stop();
    (void)c;
}

static bool in_limits(const axis_ctx_t *c, const ev_t *e)
{
    return e->target_rad >= c->min_rad && e->target_rad <= c->max_rad;
}

static void transition(axis_ctx_t *c, s_t to)
{
    on_exit(c, c->state);
    c->state = to;
    on_entry(c, to);
}

void axis_handle(axis_ctx_t *c, const ev_t *e)
{
    /* Global (superstate-like) rules first: highest priority */
    if (e->id == E_OVERCURRENT || e->id == E_LIMIT) {
        if (c->state != S_FAULT && c->state != S_DISABLED) {
            c->fault_flags |= (e->id == E_OVERCURRENT) ? FAULT_OC : FAULT_LIMIT;
            transition(c, S_FAULT);
        }
        return;
    }

    switch (c->state) {
    case S_DISABLED:
        if (e->id == E_ENABLE) transition(c, S_HOMING);
        break;
    case S_HOMING:
        if (e->id == E_HOME_DONE) transition(c, S_READY);
        else if (e->id == E_TIMEOUT) { c->fault_flags |= FAULT_HOME_TO; transition(c, S_FAULT); }
        break;
    case S_READY:
        if (e->id == E_MOVE && in_limits(c, e)) { set_target(e->target_rad); transition(c, S_MOVING); }
        else if (e->id == E_DISABLE) transition(c, S_DISABLED);
        break;
    case S_MOVING:
        if (e->id == E_MOVE_DONE || e->id == E_STOP) transition(c, S_READY);
        else if (e->id == E_TIMEOUT) { c->fault_flags |= FAULT_CMD_TO; transition(c, S_FAULT); }
        break;
    case S_FAULT:
        if (e->id == E_RESET && fault_sources_clear()) { c->fault_flags = 0; transition(c, S_DISABLED); }
        break;
    default:
        c->fault_flags |= FAULT_BAD_STATE;
        transition(c, S_FAULT);
        break;
    }
}
```

**Output** (illustrative event trace for a host-side test)

```text
t=0     state=DISABLED  ev=E_ENABLE       -> HOMING    [drive on, brake released]
t=1820  state=HOMING    ev=E_HOME_DONE    -> READY
t=1900  state=READY     ev=E_MOVE(1.20)   -> MOVING    [within limits]
t=2310  state=MOVING    ev=E_OVERCURRENT  -> FAULT     [drive off, brake on, flags=OC]
t=2500  state=FAULT     ev=E_RESET        (ignored: fault source still active)
t=3100  state=FAULT     ev=E_RESET        -> DISABLED  [flags cleared]
```

### Integrating State Machines with Control Loops

State machines coordinate; they should not execute high-rate numeric control. A common partition:

| Concern | Where it runs | Rate |
| --- | --- | --- |
| Current/torque loop | Timer ISR or high-priority task, no state-machine dispatch inside | kHz range |
| Velocity/position loop | Periodic task | hundreds of Hz to 1 kHz |
| Supervisory and mode FSMs | Event-driven active objects | Event-driven, with a slow periodic tick (for example 10 to 100 Hz) |
| Behavior and mission logic | Lowest-priority active object | Event-driven |

The FSM selects *which* controller, setpoint source, and limits are active (configuration), while the control loop executes the math with those parameters. Mode changes should be applied at loop-cycle boundaries to avoid mid-cycle inconsistency, which is commonly done by having the FSM write to a double-buffered configuration struct that the loop swaps in at the start of its next period.

```c
typedef struct { float kp, ki, kd; float limit; bool enabled; } ctrl_cfg_t;
static ctrl_cfg_t cfg_buf[2];
static volatile uint8_t cfg_active;          /* index read by the control loop */

void fsm_apply_cfg(const ctrl_cfg_t *next)   /* called from FSM action */
{
    uint8_t inactive = (uint8_t)(cfg_active ^ 1U);
    cfg_buf[inactive] = *next;               /* fill the inactive copy */
    __DMB();                                 /* order data before index publish */
    cfg_active = inactive;                   /* single-word atomic publish */
}
```

The loop reads `cfg_buf[cfg_active]` once at the start of each cycle. This sketch assumes a single writer (the FSM) and a single reader (the loop). A writer that publishes twice within one loop period could modify the copy the loop is still reading, so rate-limit or version the updates if that can occur.

### Behavior Trees and Alternatives

For high-level autonomy (navigation, task selection, manipulation sequences), other formalisms complement FSMs:

| Formalism | Strength | Weakness | Typical use |
| --- | --- | --- | --- |
| **Flat FSM** | Simple, minimal overhead | State explosion | Drivers, protocols, simple modes |
| **Hierarchical FSM (statechart)** | Shared behavior, reduces duplication | More complex runtime | Supervisory logic, device modes |
| **Behavior tree** | Modular composition and reactivity, easy to reorder tasks | Less suited to strict safety interlocks, tick-driven overhead | Mission and task-level behavior |
| **Petri net** | Concurrency and resource modeling | Tooling and learning curve | Manufacturing workflow, resource contention |
| **Sequential function chart (SFC)** | Familiar to PLC engineers | Weaker for complex reactive logic | Industrial sequencing |

A pragmatic architecture uses a **statechart for supervisory safety and mode logic** and, where needed, a behavior tree or planner above it that requests mode changes through events. The statechart retains authority to refuse requests that violate interlocks.

### Tooling, Code Generation, and Verification

#### Modeling and Generation Tools

| Tool/Framework | Type | Notes |
| --- | --- | --- |
| **QP/C, QP/C++ (Quantum Leaps)** | Active-object framework with hierarchical state machines | Small footprint, RTC semantics, supports bare metal and RTOS. Check license terms for the intended use |
| **SMC (State Machine Compiler)** | Generates code from a textual FSM description | Multiple target languages |
| **YAKINDU / itemis CREATE** | Statechart modeling and code generation | Commercial tool, verify current licensing |
| **UML/SysML statechart tools** | Visual modeling with export | Generated code quality varies by tool |
| **Stateflow (MATLAB/Simulink)** | Statechart simulation and C generation | Common in model-based design workflows |
| **Boost.SML, `tinyfsm` and similar C++ libraries** | Compile-time FSM libraries | Template-heavy, check compiler and size impact |
| **Rust `enum` state machines, typestate pattern** | Illegal transitions rejected at compile time | See below |

The generated-code approach keeps the diagram as the single source of truth. Verify that the generator's output meets the project's coding standard (for example MISRA C) and that generator versions are pinned.

#### Typestate Pattern in Rust (Illustrative)

```rust
struct Disabled;  struct Homing;  struct Ready;

struct Axis<S> { _s: core::marker::PhantomData<S> }

impl Axis<Disabled> {
    fn new() -> Self { Axis { _s: core::marker::PhantomData } }
    fn enable(self) -> Axis<Homing> { /* drive_enable(true) */ Axis { _s: core::marker::PhantomData } }
}
impl Axis<Homing> {
    fn home_done(self) -> Axis<Ready> { Axis { _s: core::marker::PhantomData } }
}
impl Axis<Ready> {
    fn move_to(&mut self, _rad: f32) { /* only callable in Ready */ }
}
```

Calling `move_to` on `Axis<Disabled>` fails to compile. This enforces transition legality statically for compile-time-known sequences, but it does not by itself handle runtime events or asynchronous faults, so it is usually combined with a runtime enum machine for event-driven behavior.

#### Verification Techniques

| Technique | What it checks |
| --- | --- |
| **Table completeness check (script)** | Every (state, event) cell is defined or explicitly ignored |
| **Guard-overlap analysis** | No two enabled transitions for the same (state, event) |
| **Reachability analysis (graph traversal)** | No orphan states, and a path to the safe state from every state |
| **Host unit tests with event scripts** | Behavior against scenarios, including fault injection |
| **Property-based / randomized event fuzzing** | Invariants hold under arbitrary event sequences (for example "outputs de-energized whenever state ∈ {FAULT, DISABLED}") |
| **Model checking (for example SPIN, NuSMV, TLA+)** | Safety properties ("never moves while in FAULT") and liveness properties |
| **Coverage measurement** | State, transition, and (for safety systems) MC/DC coverage targets set by the applicable standard |
| **Hardware-in-the-loop (HIL)** | Timing, event races, and real fault behavior |

**Example: invariant check in a randomized host test**

```c
for (int iter = 0; iter < 1000000; iter++) {
    ev_t e = { .id = (e_t)(rand() % E_COUNT), .target_rad = rand_float(-5.0f, 5.0f) };
    axis_handle(&ctx, &e);

    /* Invariant: torque must be off in DISABLED and FAULT */
    if (ctx.state == S_DISABLED || ctx.state == S_FAULT) {
        assert(!mock_drive_enabled());
    }
    /* Invariant: state is always valid */
    assert(ctx.state < S_COUNT);
}
```

Randomized testing finds unexpected event orderings but does not prove absence of defects. Combine it with formal analysis for safety-critical machines.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Implicit state via flags | Impossible flag combinations, hard-to-reproduce bugs | One explicit state variable per machine |
| State logic in ISRs | Long ISRs, races, hard-to-test behavior | ISRs post events only |
| Blocking `delay()` in a state | Machine stops responding to faults during the delay | Time events and non-blocking timeouts |
| Missing exit actions | Resources left enabled after a transition | Exit/entry actions in the framework, not on individual transitions |
| Duplicated common transitions | Fixing e-stop behavior in 9 places and missing a 10th | Hierarchical states, global rules at the top of the dispatcher |
| Overlapping guards | Behavior depends on table order | Guard-overlap analysis and exclusive guards |
| Unbounded event queue or silent drop | Memory exhaustion or lost commands | Bounded queues with overflow counters and policies |
| Machine reads another machine's state | Tight coupling, race conditions | Communicate by events |
| Re-entrancy (dispatching from within an action) | Stack growth, inconsistent state | Post events to the queue instead of calling dispatch recursively |
| State explosion in a flat FSM | Unmanageable tables | Hierarchy and orthogonal regions |
| No default / invalid-state handling | Undefined behavior after corruption | Fail-safe default and state-variable integrity check |
| Automatic recovery from fault | Robot restarts motion unexpectedly | Explicit, guarded reset only |
| Zero-initialized table cells treated as valid transitions | Phantom transitions to state 0 | Reserve 0 as an invalid sentinel |
| Mode change mid-control-cycle | Glitch or transient in actuator command | Apply configuration at loop boundaries |
| Relying on the FSM as the only safety mechanism | Unsafe behavior if the firmware hangs | Independent hardware safety path and watchdog |

### Design Checklist

- [ ] The state diagram or table is the reviewed specification, and the code is traceable to it
- [ ] Every state has defined entry actions that establish required output values
- [ ] Every waiting state has a timeout or another guaranteed exit
- [ ] Every (state, event) pair is handled or deliberately ignored and documented
- [ ] Fault and e-stop events are handled at the highest level of the hierarchy
- [ ] Fault recovery requires an explicit and guarded reset
- [ ] ISRs only post events, and the queue is bounded with overflow policy and counters
- [ ] Machines exchange events, not shared state
- [ ] The state variable has integrity protection where safety requires it
- [ ] Hardware-level safety mechanisms operate independently of the state machine
- [ ] Host tests cover all transitions and include randomized invariant checks
- [ ] Generated code, framework, and tool versions are pinned

**Conclusion**

State machine driven firmware converts reactive robot behavior into an explicit, finite, reviewable model: states define what the system is doing, events define what can happen, and transitions with guards and actions define the system's response. Hierarchical statecharts remove duplicated behavior, active objects with run-to-completion semantics remove most concurrency hazards, and table-driven or generated implementations keep the specification and code aligned. Combined with bounded event queues, non-blocking timeouts, fail-safe defaults, independent hardware safety mechanisms, and systematic verification (host-based simulation, invariant testing, and formal analysis where warranted), this approach produces firmware that is predictable, testable, and maintainable across the lifetime of a robotic product.

**Related Topics**

- Active object frameworks and event-driven RTOS design (QP, Zephyr work queues, FreeRTOS queues and notifications)
- UML statechart semantics (history states, orthogonal regions, deferred events, completion transitions)
- Behavior trees and task planning for robot autonomy (BehaviorTree.CPP, py_trees)
- Formal verification of state machines (model checking with SPIN, NuSMV, TLA+)
- Functional safety lifecycle and safety-related state machine design (IEC 61508, ISO 13849)
- Communication protocol state machines (CANopen NMT, Modbus, MAVLink link management)
- Fault management, diagnostics, and degraded-mode operation
- Model-based design and code generation (Stateflow, YAKINDU)
- Watchdog supervision and program-flow monitoring
- Hardware-in-the-loop test automation for state-driven firmware
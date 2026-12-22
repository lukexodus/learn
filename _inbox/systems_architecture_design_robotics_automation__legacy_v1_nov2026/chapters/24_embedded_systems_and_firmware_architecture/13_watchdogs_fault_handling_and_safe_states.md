## Watchdogs, Fault Handling and Safe States


### Scope and Motivation

Robots and automation equipment turn firmware decisions into physical energy: motor torque, heater power, valve position, gripper force. When firmware hangs, computes garbage, or loses a sensor, the machine does not simply "show an error"; it keeps applying whatever its outputs were last set to. Dependable embedded design therefore rests on three cooperating layers:

- **Detection**: noticing that something is wrong (watchdogs, plausibility checks, processor exceptions, self-tests).
- **Reaction**: moving the machine to a **safe state** within a bounded time, ideally by mechanisms that do not depend on the failed component.
- **Recovery**: restarting, degrading, or staying latched in a safe state, with enough recorded evidence to diagnose the cause.

**Disclaimer:** this is an engineering-pattern reference, not a compliance guide. Claims of conformity to safety standards require the standard's lifecycle, independent assessment, and the device vendor's safety manual. Register names, flags, and timings below are shown for common devices (mainly STM32 and Arm Cortex-M) and vary by family, silicon revision, and toolchain; verify against the reference manual and test on the target.

**Key Points**

- A watchdog detects **lack of timing progress**, not incorrect results. A control loop that runs on time but computes the wrong torque is invisible to it.
- The **safe state is defined by the hazard**, not by convention. "Outputs off" is safe for a heater but hazardous for a vertical axis without a brake or an aerial vehicle in flight.
- **React first, reset as a backstop.** Software should drive outputs safe the moment a fault is confirmed; the watchdog covers the case where software can no longer act.
- **Hardware defaults must be safe.** Many MCU pins float during reset, so external pulls and de-energize-to-safe circuitry protect the machine when firmware is not running.
- The safety mechanisms need their own diagnostics: an undetected failed watchdog is a latent fault.

---

### Terminology and Fault Models

#### Fault, Error, Failure

A widely used dependability chain (Avizienis, Laprie, Randell, Landwehr):

- **Fault**: the underlying cause (a bit flip, a broken wire, a software defect).
- **Error**: the incorrect internal state the fault produces (a corrupted variable, a wrong sensor value).
- **Failure**: the externally visible deviation from the specified service (the arm moves when it must not).

Detection aims to catch an error before it propagates into a failure; reaction aims to contain the failure's consequences.

#### Fault Classes

| Class | Nature | Typical robotics examples | Primary countermeasures |
| --- | --- | --- | --- |
| Transient | Occurs once, then disappears | Single-event upset in RAM, EMI glitch on a bus, brief brown-out | ECC, retries, reset-and-restart, input filtering |
| Intermittent | Appears and disappears repeatedly | Loose connector, marginal timing, cracked cable | Debounced detection with latching, counters, trending |
| Permanent | Persists until repaired | Stuck-at pin, open or short circuit, failed sensor, flash wear-out | Diagnostics, redundancy, latching safe state |
| Systematic | Deterministic given the triggering conditions | Software defect, specification error, integer overflow | Process, review, static analysis, testing, diversity |
| Random hardware | Statistical in nature | Component aging, random bit failures | Diagnostic coverage, redundancy, failure-rate analysis |

#### Failure Semantics

| Term | Meaning | Example |
| --- | --- | --- |
| Fail-safe | On failure the system enters a state that is safe for the identified hazard | Spring-applied brake engages when power is lost |
| Fail-silent / fail-stop | The node stops producing outputs rather than producing wrong ones | Drive disables its power stage |
| Fail-passive | Output is held at a neutral value | Valve returns to centered position |
| Fail-degraded | Reduced capability continues | Speed and torque limited ("limp mode") |
| Fail-operational | Full or near-full function continues after a failure | Redundant flight controller takes over |

Choosing among these is a hazard analysis outcome, not an implementation detail.

---

### Safe States

#### Defining the Safe State

For each hazard, state precisely: (1) what condition is safe, (2) how the system reaches it, (3) the time allowed, and (4) what is required to leave it. A safe-state definition that says only "stop" is incomplete.

Questions that shape the definition:

- Does removing power create a hazard (falling load, coasting inertia, loss of balance)?
- Does holding position create a hazard (a stalled motor overheating, a gripper pinching)?
- Must the machine stop immediately, or is a controlled deceleration safer (to avoid dropping a part or tipping a mobile base)?
- What may restart the machine: automatic recovery, or only an explicit operator action?

#### Safe-Stop Functions for Motion

IEC 61800-5-2 defines safety functions for power drive systems; they are the vocabulary most servo drives and robot controllers use.

| Function | Meaning |
| --- | --- |
| STO (Safe Torque Off) | Energy that can produce torque is removed from the motor; no active braking |
| SS1 (Safe Stop 1) | Controlled deceleration, then STO when a speed or time limit is reached |
| SS2 (Safe Stop 2) | Controlled deceleration, then a monitored standstill with power still applied (SOS) |
| SBC (Safe Brake Control) | Safe control of the holding or service brake |
| SLS (Safely Limited Speed) | Speed is monitored and must not exceed a limit |
| SOS (Safe Operating Stop) | Position is monitored at standstill with power available |

IEC 60204-1 stop categories relate to these:

- **Category 0**: immediate removal of power to the actuators (uncontrolled stop).
- **Category 1**: controlled stop with power available to reach standstill, then power removed.
- **Category 2**: controlled stop with power left available at standstill.

An emergency stop must be category 0 or 1. The emergency-stop function is conventionally implemented in hardware or a safety-rated controller so that it does not depend on general-purpose application firmware; firmware typically monitors the E-stop chain rather than being the only thing that executes it.

#### Safe State by Actuator Type

| Actuator / system | Common safe state | Caveat |
| --- | --- | --- |
| Brushless / servo motor, horizontal axis | STO, optionally with dynamic braking | Coasting distance may be unacceptable at high inertia |
| Servo axis with gravity load | Apply spring-applied holding brake, then STO | STO alone lets the load fall; the brake must be fail-safe (applied when de-energized) |
| Mobile robot drive | Controlled deceleration, then brake or torque off | On a slope, "off" may roll away; brake behavior is hazard-dependent |
| Gripper | Hold (retain part) or release (avoid pinch) | Depends on whether dropped parts or trapped limbs are the worse outcome |
| Pneumatic / hydraulic valve | Spring-return to a vent or hold position | The mechanical default must match the hazard analysis |
| Heater / laser / welder | Output off | Verify with an independent over-temperature cutoff |
| Self-balancing robot, multirotor | Controlled landing or lowering; "motors off" may itself be the hazard | Safe state is a behavior, not a de-energized condition |

#### Hardware-Enforced Safe Defaults

Firmware is not running during reset, boot, brown-out, or after a crash. Many MCUs leave pins as floating inputs after reset, so the hardware itself must hold outputs safe:

- Pull-down or pull-up resistors on gate-driver enable and brake lines so the default level is the safe level.
- **De-energize-to-trip** logic: power is required to maintain the unsafe (active) state, so loss of power, wire break, or a stuck MCU removes it.
- Spring-applied brakes, normally-closed contactors, and spring-return valves.
- An independent hardware overcurrent comparator wired to the gate-driver enable, not routed through software.
- Hardware shutdown inputs on PWM peripherals: advanced-control timers on STM32 provide a **break input** that forces the PWM outputs inactive without CPU involvement, and TI C2000 ePWM modules provide a **trip-zone** mechanism. Configure these as latching where possible, and avoid options that re-enable outputs automatically (such as the automatic output enable feature on some timers; device-dependent).

#### Response-Time Budget

A fault is hazardous only if the machine reaches a dangerous condition before the reaction completes. The governing relation:

$$T_{det} + T_{react} \le T_{safe}$$

where $T_{det}$ is the worst-case time to detect the fault, $T_{react}$ the time to reach the safe state after detection, and $T_{safe}$ the time available before the hazard develops (called the process safety time, or fault tolerant time interval in ISO 26262).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 270" width="720" height="270" role="img" aria-label="Fault reaction timeline from fault occurrence to safe state">
<rect width="720" height="270" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Fault Reaction Timeline (svg_diagram)</text>
<line x1="100" y1="64" x2="560" y2="64" stroke="#333333" stroke-width="1.5" />
<line x1="100" y1="58" x2="100" y2="70" stroke="#333333" stroke-width="1.5" />
<line x1="560" y1="58" x2="560" y2="70" stroke="#333333" stroke-width="1.5" />
<text x="330" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">T_safe: time available before the hazard develops</text>
<rect x="100" y="104" width="200" height="36" fill="#fde68a" stroke="#333333" />
<rect x="300" y="104" width="120" height="36" fill="#a7d8f0" stroke="#333333" />
<rect x="420" y="104" width="260" height="36" fill="#c7e9c0" stroke="#333333" />
<text x="200" y="127" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">T_det (detection)</text>
<text x="360" y="127" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">T_react</text>
<text x="550" y="127" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safe state held (latched)</text>
<line x1="100" y1="80" x2="100" y2="164" stroke="#333333" stroke-width="1.5" />
<line x1="300" y1="96" x2="300" y2="164" stroke="#333333" stroke-width="1.5" />
<line x1="420" y1="96" x2="420" y2="184" stroke="#333333" stroke-width="1.5" />
<line x1="560" y1="80" x2="560" y2="164" stroke="#c0392b" stroke-width="2" stroke-dasharray="5 4" />

<text x="100" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Fault occurs</text>

<text x="300" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Fault detected</text>

<text x="420" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">Safe state reached</text>

<text x="560" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#c0392b`">Hazard onset if no reaction</text>

<line x1="40" y1="224" x2="684" y2="224" stroke="#333333" stroke-width="1.5" />
<polygon points="690,224 680,219 680,229" fill="#333333" />
<text x="690" y="242" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">time</text>
<text x="360" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Requirement: T_det + T_react &lt;= T_safe</text>
</svg>

For a watchdog-based detection path, a simplified worst-case model [Inference: simplified, assumes a periodic supervisor] is:

$$T_{det,max} \approx T_{wdt} + T_{s} + T_{cp}$$

where $T_{wdt}$ is the hardware watchdog timeout, $T_s$ the supervisor period, and $T_{cp}$ the longest interval between check-ins of a monitored task. The reaction time $T_{react}$ must not include boot time: outputs must already be safe by hardware default when the reset occurs, and must stay safe until startup self-tests pass.

---

### Watchdog Fundamentals

#### Purpose and Limits

A watchdog is a timer that resets the system (or raises an alarm) unless software periodically proves it is making progress. It reliably catches:

- Infinite loops and deadlocks.
- Tasks starved by a runaway higher-priority task or interrupt storm.
- A CPU stuck in a fault state or waiting on a peripheral that never responds.

It does **not** catch:

- Wrong but timely computation (bad gains, corrupted setpoints, bit flips in data).
- Faults in peripherals or sensors.
- A hang that occurs while the watchdog is being serviced by independent code (for example, a timer ISR that keeps kicking it).

Watchdogs are therefore one layer in a set that includes plausibility checks, redundancy, and hardware protections.

#### Taxonomy

| Type | Mechanism | Strength | Weakness |
| --- | --- | --- | --- |
| Independent hardware watchdog (internal) | Down-counter on a separate low-speed oscillator; reset on expiry | Survives main-clock failure; cannot be stopped once started on many devices | Shares die, supply, and reset with the CPU; loose timeout accuracy |
| Window watchdog | Refresh is valid only inside a time window | Also catches a runaway loop that kicks too early or too often | Needs tighter timing discipline |
| External watchdog / supervisor IC | Separate device monitors a heartbeat pin, may also monitor voltage | Independent of the MCU's clock, supply, and reset logic; can drive a safety output | Extra component and board area |
| Question-and-answer watchdog | Monitor asks a challenge; firmware computes the answer within a time window | Detects stuck or incorrectly sequenced execution, not only liveness | More complex; typically in safety MCU or PMIC combinations |
| Software / task watchdog | A supervisor checks that tasks reached checkpoints | Fine-grained, per-task | Runs on the same CPU, so it needs a hardware watchdog behind it |
| OS-level watchdog | Operating system service restarts a process or node | Suits Linux-based robot computers | Not suitable alone for hard real-time safety |

#### Independent Hardware Watchdog (STM32 Example)

On STM32 devices the independent watchdog (IWDG) is a 12-bit down-counter clocked from the internal low-speed oscillator (LSI) through a prescaler. A common timeout relation is:

$$T_{wdt} = \frac{(RLR + 1)\cdot P}{f_{LSI}}$$

where $RLR$ is the reload value (0 to 4095), $P$ the prescaler (4 to 256), and $f_{LSI}$ the LSI frequency. The exact expression differs slightly between families, and the LSI nominal frequency (about 32 to 40 kHz) has a wide tolerance, often tens of percent. Do not rely on the IWDG for precise timing; choose the timeout with margin.

**Example**

With $f_{LSI} = 32$ kHz, $P = 32$, and $RLR = 999$:

$$T_{wdt} = \frac{1000 \cdot 32}{32000} = 1.0\ \text{s (nominal)}$$

```c
/* HAL-style initialization (STM32F4-class; fields vary by family, e.g. a Window field exists on some) */
IWDG_HandleTypeDef hiwdg;

void wdt_init(void) {
    hiwdg.Instance       = IWDG;
    hiwdg.Init.Prescaler = IWDG_PRESCALER_32;
    hiwdg.Init.Reload    = 999;
    HAL_IWDG_Init(&hiwdg);               /* starts the watchdog; it cannot be stopped afterwards */
}
static inline void hw_wdt_kick(void) { HAL_IWDG_Refresh(&hiwdg); }

/* Register-level equivalent */
void wdt_init_regs(void) {
    IWDG->KR  = 0xCCCC;                  /* start */
    IWDG->KR  = 0x5555;                  /* unlock PR and RLR */
    IWDG->PR  = 3;                       /* prescaler /32 */
    IWDG->RLR = 999;
    while (IWDG->SR != 0) { }            /* wait for register update */
    IWDG->KR  = 0xAAAA;                  /* reload counter */
}
```

Design notes:

- Many devices offer an option-byte setting that starts the watchdog automatically at reset (a "hardware watchdog" mode), so firmware that never reaches its init code cannot run unmonitored. Treat the option bytes as part of the release configuration and check them in production.
- Debug "freeze while halted" settings stop the counter only while a debugger halts the core; make sure the production image does not depend on them.
- Behavior in sleep and stop modes is device-dependent; on some devices a started IWDG keeps running in low-power modes.

#### Window Watchdog

A window watchdog also resets the system when it is refreshed **too early**. On STM32 the WWDG is a 7-bit down-counter clocked from the peripheral bus clock; a reset occurs when the counter rolls from 0x40 to 0x3F, or when it is refreshed while the counter is still above the window register value. A typical timeout relation is:

$$T_{WWDG} = T_{PCLK} \cdot 4096 \cdot 2^{WDGTB} \cdot (T[5:0] + 1)$$

(family-dependent; confirm in the reference manual). Because it derives from the bus clock it is more accurate than the IWDG but fails along with the main clock. Many devices also offer an early-wakeup interrupt shortly before expiry, which is useful for logging state but must never be used to kick the watchdog.

The refresh condition forms a window:

$$T_{min} \le t_{since\ last\ refresh} \le T_{max}$$

A runaway loop that kicks every few microseconds violates $T_{min}$ and is caught.

#### External Supervisors and Question-and-Answer Monitoring

Dedicated watchdog or supervisor ICs add independence that an on-die watchdog cannot provide: a separate oscillator, a separate supply monitor, and an output that can directly drive the gate-driver enable, a safety relay, or the MCU reset. Windowed variants exist. In question-and-answer schemes the monitor sends a challenge, and the firmware must return a correct function of it within a window, which detects stuck-at behavior of the kicking logic and incorrect program sequencing. Safety microcontrollers and automotive PMICs commonly pair this with a dedicated safety state machine (device-specific).

#### Platform Notes

| Platform | Mechanism | Notes |
| --- | --- | --- |
| AVR (8-bit) | Watchdog timer on an internal oscillator | Can generate a reset or an interrupt; a fuse can force it always on |
| ESP32 (ESP-IDF) | Task watchdog (`esp_task_wdt_add`, `esp_task_wdt_reset`), interrupt watchdog, RTC watchdog | Task watchdog supervises registered tasks, including idle tasks if configured |
| Zephyr | `wdt_install_timeout`, `wdt_setup`, `wdt_feed` | Hardware-independent API; options such as pausing while halted by a debugger |
| Embedded Linux | `/dev/watchdog`, systemd `WatchdogSec` with `sd_notify` heartbeats | Good for restarting the robot application; hard real-time safety is normally delegated to a separate MCU |
| ROS 2 / DDS | Liveliness QoS with a lease duration | Detects a silent publisher at the middleware level; not a substitute for an actuator-side timeout |

#### Kicking Strategy and Anti-Patterns

**Correct pattern:** exactly one place in the firmware calls the hardware kick, and only after every required condition has been verified (all monitored tasks checked in, program flow valid, no critical fault pending).

Anti-patterns:

- Kicking from a **timer ISR**: the ISR keeps running while the main program is dead, so the watchdog never fires.
- Kicking from the **idle hook only**: this detects total starvation but not the death of a single task.
- Kicking inside a **long blocking routine** "to be safe" (a flash erase loop, a busy-wait), which masks a hang inside that routine.
- Disabling the watchdog for debugging in a way that survives into release builds.
- A kick that also clears a fault flag, so the evidence is lost.

---

### Supervising Software

```mermaid
flowchart LR
    T1[Control task] -->|checkpoint| S[Supervisor task]
    T2[Comms task] -->|checkpoint| S
    T3[Sensor task] -->|checkpoint| S
    F[Flow monitor] --> S
    S -->|all checks pass| K[Kick hardware watchdog]
    S -->|any check fails| R[Fault manager reaction]
    R --> O[Disable power stage and apply brake]
    K --> W[Hardware watchdog]
    W -->|timeout| RST[System reset]
    RST --> O
    X[External watchdog or safety monitor] -->|watches heartbeat output| O
```

#### Alive Supervision

Each monitored entity increments a checkpoint counter. Once per supervision cycle, the supervisor checks that the number of increments falls inside an expected range, which detects both a task that is too slow or dead and one that runs too often. This mirrors the "alive supervision" concept in the AUTOSAR Watchdog Manager.

```c
#include <stdint.h>
#include <stdbool.h>

typedef struct {
    volatile uint16_t count;       /* written only by the monitored task */
    uint16_t last;                 /* supervisor's snapshot */
    uint16_t min_per_cycle;
    uint16_t max_per_cycle;
    uint8_t  tolerated_failures;   /* consecutive bad cycles allowed */
    uint8_t  failed_cycles;
} alive_sup_t;

enum { ENT_CONTROL, ENT_COMMS, ENT_SENSOR, N_ENTITIES };
static alive_sup_t g_sup[N_ENTITIES];

static inline void sup_checkpoint(unsigned id) { g_sup[id].count++; }   /* single writer per entity */

/* Called once per supervision cycle; returns false if any entity is out of tolerance */
bool sup_evaluate_cycle(void) {
    bool all_ok = true;
    for (unsigned i = 0; i < N_ENTITIES; ++i) {
        alive_sup_t *s = &g_sup[i];
        uint16_t now   = s->count;                       /* aligned 16-bit read */
        uint16_t delta = (uint16_t)(now - s->last);      /* wrap-safe */
        s->last = now;
        if (delta < s->min_per_cycle || delta > s->max_per_cycle) {
            if (++s->failed_cycles > s->tolerated_failures) all_ok = false;
        } else {
            s->failed_cycles = 0;
        }
    }
    return all_ok;
}
```

Using a snapshot-and-difference scheme avoids clearing the counter, so the writer and the supervisor never race on a read-modify-write.

#### Logical (Program Flow) Supervision

Alive supervision cannot tell that steps ran in the wrong order or that a step was skipped. Flow supervision validates the sequence of checkpoints against an allowed graph:

```c
typedef enum { CP_ADC_DONE, CP_CTRL_DONE, CP_PWM_UPDATED, CP_COUNT } cp_t;
static const uint8_t k_next[CP_COUNT] = { CP_CTRL_DONE, CP_PWM_UPDATED, CP_ADC_DONE };

static volatile uint8_t g_expected = CP_ADC_DONE;
static volatile bool    g_flow_fault;

void flow_checkpoint(cp_t cp) {            /* call at each step of the control cycle */
    if (cp != g_expected) g_flow_fault = true;
    g_expected = k_next[cp];
}
```

The supervisor treats `g_flow_fault` as a condition that blocks the hardware kick and raises a fault.

#### RTOS Task Supervision

A FreeRTOS event group makes a compact supervisor: each task sets its bit at the end of a healthy cycle, and a supervisor task waits for all bits.

```c
#define BIT_CONTROL (1u << 0)
#define BIT_COMMS   (1u << 1)
#define BIT_SENSOR  (1u << 2)
#define ALL_BITS    (BIT_CONTROL | BIT_COMMS | BIT_SENSOR)
#define WD_PERIOD_MS 200

static EventGroupHandle_t g_alive;         /* xEventGroupCreate() at startup */

void control_task(void *arg) {
    for (;;) {
        run_control_cycle();
        xEventGroupSetBits(g_alive, BIT_CONTROL);
        vTaskDelayUntil(&wake, pdMS_TO_TICKS(1));
    }
}

void wd_supervisor_task(void *arg) {
    for (;;) {
        EventBits_t b = xEventGroupWaitBits(g_alive, ALL_BITS,
                                            pdTRUE,     /* clear on exit when condition met */
                                            pdTRUE,     /* wait for all bits */
                                            pdMS_TO_TICKS(WD_PERIOD_MS));
        if ((b & ALL_BITS) == ALL_BITS && !g_flow_fault) {
            hw_wdt_kick();
        } else {
            fault_assess(F_SUPERVISION, true);   /* react now; do NOT kick */
        }
    }
}
```

Design notes:

- Give the supervisor a priority **below** the safety-critical tasks. If a runaway high-priority task starves it, the missing kick is the intended detection of CPU starvation.
- Event-group bits are limited (24 usable with a 32-bit tick type on common ports).
- Enable stack overflow checking (`configCHECK_FOR_STACK_OVERFLOW`) and implement the hook; the check is a safety net and does not guarantee catching every overflow. Also implement `vApplicationMallocFailedHook` and a `configASSERT` that goes to the same "force safe, record, reset" path as processor faults.

#### Watchdog Self-Test

The watchdog is itself a safety mechanism and can fail silently (a stuck-at fault in the kick path, a misconfigured option byte). A common startup test:

1. At power-on reset, write a "watchdog test pending" marker (with a magic value) into retained memory or a backup register, with outputs held safe.
2. Start the watchdog with a short timeout and deliberately stop kicking it.
3. After the reset, read the reset-cause flags. If the cause is a watchdog reset **and** the marker is present, the test passed; clear the marker and continue.
4. If the system never resets, or resets with an unexpected cause, enter a latched safe mode.

Safety-rated designs often also require periodic retesting at a defined interval.

---

### Fault Detection Mechanisms

| Domain | Mechanism | Detects |
| --- | --- | --- |
| Power | Brown-out reset, programmable voltage detector, external power-good supervisor, rail monitoring through the ADC | Undervoltage, supply dips, regulator failure |
| Clock | Clock security system (switches to an internal oscillator and raises an interrupt on crystal failure on many MCUs), frequency cross-check against an independent clock | Crystal stop, drift |
| CPU | Lockstep dual-core (Cortex-R and some automotive MCUs), startup register tests, instruction-set tests | CPU computation faults |
| Flash | Boot-time and background CRC over the image, ECC where available | Corrupted program or constants |
| RAM | March tests, ECC (single-error correction, double-error detection) on some devices, redundant storage (value plus bitwise inverse) for critical variables, stack canaries | Stuck bits, bit flips, overflow |
| Memory protection | MPU guard region below the stack, no-execute data regions | Stack overflow, wild pointers |
| Peripherals | Read-back of output registers, ADC reference check, internal temperature sensor | Configuration upsets, reference drift |
| Sensors | Range, rate-of-change, cross-channel, and model-based plausibility checks | Stuck, open, short, drifting sensors |
| Communication | CRC, sequence counter, timeout, heartbeat | Corruption, repetition, loss, delay, resequencing |
| Control | Following-error, overcurrent, overspeed, overtemperature (including an $I^2t$ thermal model), stall detection | Mechanical jam, driver fault, runaway |

A **March C-** RAM test (about $10n$ operations for $n$ cells) applies, in order: ascending write 0; ascending read 0 then write 1; ascending read 1 then write 0; descending read 0 then write 1; descending read 1 then write 0; read 0. It is typically run destructively at startup and non-destructively in blocks in the background.

#### Control-Level Monitors

A following-error monitor trips when the actual position or speed departs from the reference by more than a limit for longer than a debounce time:

```c
typedef struct { int32_t limit; uint16_t max_ticks; uint16_t ticks; } follow_mon_t;

bool follow_error(follow_mon_t *m, int32_t ref, int32_t act) {
    int64_t e = (int64_t)ref - (int64_t)act;
    if (e < 0) e = -e;                               /* 64-bit avoids INT32_MIN overflow */
    if (e > m->limit) { if (m->ticks < m->max_ticks) m->ticks++; }
    else              { m->ticks = 0; }
    return m->ticks >= m->max_ticks;                 /* true = fault condition present */
}
```

#### Sensor Plausibility

```c
typedef struct { int32_t min, max, max_step, prev; } plaus_t;

bool plausible(plaus_t *p, int32_t v) {
    int64_t step = (int64_t)v - p->prev;
    if (step < 0) step = -step;
    bool ok = (v >= p->min && v <= p->max) && (step <= p->max_step);
    p->prev = v;
    return ok;
}

bool crosscheck(int32_t a, int32_t b, int32_t tol) {   /* redundant channels */
    int64_t d = (int64_t)a - (int64_t)b;
    if (d < 0) d = -d;
    return d <= tol;
}
```

For analog process signals, **live-zero** signaling (4 to 20 mA instead of 0 to 20 mA) makes a broken wire distinguishable from a valid zero; NAMUR NE43 defines failure-signaling ranges outside the 3.8 to 20.5 mA measuring range.

#### Communication Faults

For networked commands (CAN, EtherCAT, serial, ROS bridges), a lower-layer CRC does not protect against stale, repeated, or reordered messages. EN 50159 lists these threats: corruption, repetition, deletion, insertion, resequencing, delay, and masquerade. A **deadman** (command timeout) with a sequence counter addresses the common ones; safety-rated "black channel" protocols such as FSoE (Safety over EtherCAT), PROFIsafe, and CANopen Safety add formal protection.

```c
typedef struct { uint32_t last_valid_ms, timeout_ms; uint8_t last_seq; bool seq_init; } cmd_link_t;

bool cmd_accept(cmd_link_t *l, uint32_t now_ms, uint8_t seq, bool crc_ok) {
    if (!crc_ok) return false;
    if (l->seq_init) {
        uint8_t d = (uint8_t)(seq - l->last_seq);
        if (d == 0 || d > 8) return false;           /* repeated or implausible jump */
    }
    l->seq_init = true; l->last_seq = seq; l->last_valid_ms = now_ms;
    return true;
}

bool cmd_timed_out(cmd_link_t *l, uint32_t now_ms) {
    bool t = (uint32_t)(now_ms - l->last_valid_ms) > l->timeout_ms;
    if (t) l->seq_init = false;                      /* allow a restarted sender to resynchronize */
    return t;
}
```

On timeout, the typical reaction is to ramp the velocity command to zero (a controlled stop), then latch if the link does not return. For CAN, also handle **bus-off**: a node that exceeds its transmit error threshold disconnects itself, and the application must decide whether to recover automatically or latch a fault.

---

### Processor Exceptions (Cortex-M)

#### Exception Model

Armv7-M and Armv8-M cores provide configurable fault exceptions in addition to HardFault:

- **MemManage**: MPU violation or illegal memory access.
- **BusFault**: error response on an instruction or data bus transfer.
- **UsageFault**: undefined instruction, invalid state, unaligned access (if trapped), divide by zero (if trapped), coprocessor not available.
- **SecureFault** (Armv8-M with the Security Extension).
- **HardFault**: catch-all; also the escalation target.

Armv6-M cores (Cortex-M0 and M0+) have only HardFault and NMI, without the detailed status registers.

A configurable fault **escalates** to HardFault if it is disabled, or if it occurs while handling an exception of equal or higher priority. A fault while executing the HardFault (or NMI) handler puts the core into **lockup**; whether lockup resets the system depends on whether the device wires the LOCKUP signal to reset (device-dependent), which is one more reason to keep an independent watchdog running.

System control block registers (Armv7-M addresses):

| Register | Address | Purpose |
| --- | --- | --- |
| CCR | 0xE000ED14 | `DIV_0_TRP`, `UNALIGN_TRP` enable bits |
| SHCSR | 0xE000ED24 | Enable MemManage, BusFault, UsageFault handlers |
| CFSR | 0xE000ED28 | Combined MemManage, BusFault, UsageFault status |
| HFSR | 0xE000ED2C | HardFault status (`VECTTBL` bit 1, `FORCED` bit 30, `DEBUGEVT` bit 31) |
| MMFAR | 0xE000ED34 | Faulting address for MemManage (if valid) |
| BFAR | 0xE000ED38 | Faulting address for BusFault (if valid) |

Selected CFSR bits:

| Bit | Name | Meaning |
| --- | --- | --- |
| 0 | IACCVIOL | Instruction access violation (MemManage) |
| 1 | DACCVIOL | Data access violation (MemManage) |
| 7 | MMARVALID | MMFAR holds a valid address |
| 8 | IBUSERR | Instruction bus error |
| 9 | PRECISERR | Precise data bus error (stacked PC points at the faulting instruction) |
| 10 | IMPRECISERR | Imprecise data bus error (PC may not match; BFAR not valid) |
| 12 | STKERR | Bus fault on exception stacking (often stack overflow) |
| 15 | BFARVALID | BFAR holds a valid address |
| 16 | UNDEFINSTR | Undefined instruction |
| 17 | INVSTATE | Invalid EPSR state (for example, branching to an ARM-state address) |
| 18 | INVPC | Invalid PC load on exception return |
| 19 | NOCP | Coprocessor access (such as FPU) when disabled |
| 24 | UNALIGNED | Unaligned access with trapping enabled |
| 25 | DIVBYZERO | Integer divide by zero with trapping enabled |

**Example**

A captured `CFSR = 0x00008200` has bit 9 (PRECISERR) and bit 15 (BFARVALID) set: a precise data-bus fault with a valid address in BFAR. A `CFSR = 0x02000000` indicates `DIVBYZERO`.

#### Handler with Crash Dump

A fault handler must be short, must not depend on the RTOS, heap, or interrupts, and must **first** put the outputs into a safe state. It then records evidence in memory that survives a reset, and resets (or spins so the watchdog resets).

```c
#include <stdint.h>
#include "cmsis_device.h"   /* provides SCB, NVIC_SystemReset, __DSB */

#define CRASH_MAGIC 0xC0A5D00Du

typedef struct {
    uint32_t magic;
    uint32_t r0, r1, r2, r3, r12, lr, pc, psr;
    uint32_t cfsr, hfsr, mmfar, bfar;
} crash_dump_t;

/* Placed in a NOLOAD section that startup code does not clear */
__attribute__((section(".noinit"))) volatile crash_dump_t g_crash;

void HardFault_Handler(void) __attribute__((naked));
void HardFault_Handler(void) {
    __asm volatile (
        "tst   lr, #4        \n"    /* EXC_RETURN bit 2: which stack was in use */
        "ite   eq            \n"
        "mrseq r0, msp       \n"
        "mrsne r0, psp       \n"
        "b     hardfault_c   \n"
    );
}

__attribute__((used)) void hardfault_c(uint32_t *stk) {
    hw_force_safe_outputs();                       /* register-level only */
    g_crash.r0 = stk[0]; g_crash.r1 = stk[1]; g_crash.r2 = stk[2]; g_crash.r3 = stk[3];
    g_crash.r12 = stk[4]; g_crash.lr = stk[5]; g_crash.pc = stk[6]; g_crash.psr = stk[7];
    g_crash.cfsr = SCB->CFSR;  g_crash.hfsr = SCB->HFSR;
    g_crash.mmfar = SCB->MMFAR; g_crash.bfar = SCB->BFAR;
    g_crash.magic = CRASH_MAGIC;
    __DSB();
    NVIC_SystemReset();                            /* debug builds: __BKPT(0) instead */
}

static inline void hw_force_safe_outputs(void) {
    TIM1->BDTR &= ~TIM_BDTR_MOE;     /* PWM outputs leave the active state (disabled or idle level,
                                        depending on OSSI/idle configuration) */
    /* Also drive gate-driver enable to its inactive level and engage the brake output via
       GPIO BSRR writes; pins and polarity are board-specific. */
}
```

Linker and startup notes:



```
.noinit (NOLOAD) : { *(.noinit*) } > RAM
```

- Retained RAM contents after a watchdog or software reset are normally preserved but are **not guaranteed** after a power loss or brown-out. Protect the dump with a magic value plus a CRC and treat an invalid dump as absent.
- If the fault was caused by a stack overflow, the handler's own stack (MSP) may be unusable. Use a separate, adequately sized main stack with an MPU guard region where the MPU is available (it is optional on many cores).
- With the FPU active, the stacked frame is larger when the extended frame is used, but R0-R3, R12, LR, PC, and xPSR remain at the same offsets.
- Enable `DIV_0_TRP` (and optionally `UNALIGN_TRP`) in `SCB->CCR` and the individual fault handlers in `SHCSR` so errors are caught as distinct faults instead of silently producing zero or a wrong value.

**Output**



```
CFSR  = 0x00008200   PRECISERR + BFARVALID
BFAR  = 0x00000000   data access through a null pointer
PC    = 0x08004A3C   address of the faulting instruction (precise fault)
LR    = 0x08004A1B   caller context
```

---

### Fault Management Architecture

#### Reaction Classes

A table-driven design keeps the policy reviewable and separate from the detection code:

| Class | Reaction | Typical faults | Notes |
| --- | --- | --- | --- |
| Log | Record only | Minor out-of-range readings | No state change |
| Warn | Raise a warning, optionally derate | Moderate over-temperature, low battery | Auto-clears when the condition ends |
| Controlled stop | Ramp to standstill, then torque off and brake (SS1 style) | Following error, command timeout, high temperature | Escalates to immediate off if standstill is not reached in time |
| Immediate off | Remove torque and apply brake at once (STO) | Overcurrent, encoder failure, supervision failure | Latched; hardware trip where possible |
| Hardware trip | Independent circuitry removes power without firmware | Overcurrent comparator, E-stop chain | Firmware only observes and reports |

#### System State Machine

```mermaid
stateDiagram-v2
    [*] --> INIT
    INIT --> STANDBY: self-test passed
    INIT --> FAULT: self-test failed
    STANDBY --> RUN: enable command and no stop-class fault
    STANDBY --> FAULT: immediate-off fault
    RUN --> STANDBY: disable command
    RUN --> STOPPING: controlled-stop fault
    RUN --> FAULT: immediate-off fault
    STOPPING --> FAULT: standstill, stop timeout, or immediate-off fault
    FAULT --> STANDBY: operator reset and conditions cleared
```

Design rules embodied here:

- Fault states are **latched**: leaving FAULT requires an explicit reset command and the underlying condition to have cleared.
- Every path into FAULT passes through the safe outputs, and FAULT re-asserts them every cycle (idempotent).
- Controlled stops carry an **escalation timer**: if standstill is not reached in time, the system falls through to immediate off.
- A fault cannot be cleared by the same code path that detects it.

#### Fault Manager Implementation

```c
#include <stdint.h>
#include <stdbool.h>

typedef enum { REACT_LOG, REACT_WARN, REACT_CONTROLLED_STOP, REACT_IMMEDIATE_OFF } reaction_t;
typedef enum { F_OVERCURRENT, F_OVERTEMP, F_FOLLOW_ERR, F_ENCODER, F_CMD_TIMEOUT,
               F_SUPERVISION, F_UNDERVOLT, N_FAULTS } fault_id_t;

typedef struct { reaction_t reaction; uint16_t debounce_ms; bool latching; } fault_cfg_t;

static const fault_cfg_t k_cfg[N_FAULTS] = {
    [F_OVERCURRENT] = { REACT_IMMEDIATE_OFF,    0, true  },
    [F_OVERTEMP]    = { REACT_CONTROLLED_STOP, 100, true  },
    [F_FOLLOW_ERR]  = { REACT_CONTROLLED_STOP,  50, true  },
    [F_ENCODER]     = { REACT_IMMEDIATE_OFF,    5, true  },
    [F_CMD_TIMEOUT] = { REACT_CONTROLLED_STOP,  0, false },
    [F_SUPERVISION] = { REACT_IMMEDIATE_OFF,    0, true  },
    [F_UNDERVOLT]   = { REACT_WARN,            20, false },
};

typedef struct { uint16_t timer_ms; bool active; } fault_rt_t;
static fault_rt_t g_rt[N_FAULTS];
static int g_first_fault = -1;               /* first-fault capture aids root-cause analysis */
#define TICK_MS 1

/* Monitors call this every TICK_MS with the instantaneous condition (level-based). */
void fault_assess(fault_id_t id, bool condition_present) {
    fault_rt_t *r = &g_rt[id];
    if (condition_present) {
        if (r->timer_ms < UINT16_MAX - TICK_MS) r->timer_ms += TICK_MS;
        if (!r->active && r->timer_ms >= k_cfg[id].debounce_ms) {
            r->active = true;
            if (g_first_fault < 0) g_first_fault = (int)id;
            if (k_cfg[id].reaction == REACT_IMMEDIATE_OFF) power_stage_off();   /* act at once */
        }
    } else {
        r->timer_ms = 0;
        if (r->active && !k_cfg[id].latching) r->active = false;
    }
}

static reaction_t worst_active_reaction(void) {
    reaction_t w = REACT_LOG;
    for (int i = 0; i < N_FAULTS; ++i)
        if (g_rt[i].active && k_cfg[i].reaction > w) w = k_cfg[i].reaction;
    return w;
}

/* A latched fault clears only when its condition is gone (timer_ms == 0). */
bool faults_try_clear(void) {
    bool clean = true;
    for (int i = 0; i < N_FAULTS; ++i) {
        if (g_rt[i].timer_ms != 0) clean = false;
        else g_rt[i].active = false;
    }
    if (clean) g_first_fault = -1;
    return clean;
}

typedef enum { ST_INIT, ST_STANDBY, ST_RUN, ST_STOPPING, ST_FAULT } sys_state_t;
static sys_state_t g_state = ST_INIT;
static uint32_t g_stop_deadline_ms;
#define STOP_TIMEOUT_MS  500
#define STANDSTILL_RPM   5

void sys_step(uint32_t now_ms, bool enable_cmd, bool reset_cmd, int32_t speed_rpm) {
    reaction_t w = worst_active_reaction();
    bool standstill = (speed_rpm > -STANDSTILL_RPM && speed_rpm < STANDSTILL_RPM);

    switch (g_state) {
    case ST_INIT:
        g_state = selftest_passed() ? ST_STANDBY : ST_FAULT;
        break;
    case ST_STANDBY:
        if (w == REACT_IMMEDIATE_OFF)                         g_state = ST_FAULT;
        else if (enable_cmd && w < REACT_CONTROLLED_STOP)   { power_stage_on(); g_state = ST_RUN; }
        break;
    case ST_RUN:
        if (w == REACT_IMMEDIATE_OFF) {
            power_stage_off(); brake_apply(); g_state = ST_FAULT;
        } else if (w == REACT_CONTROLLED_STOP) {
            g_stop_deadline_ms = now_ms + STOP_TIMEOUT_MS; g_state = ST_STOPPING;
        } else if (!enable_cmd) {
            power_stage_off(); brake_apply(); g_state = ST_STANDBY;
        }
        break;
    case ST_STOPPING:
        velocity_ref_ramp_to_zero();
        if (w == REACT_IMMEDIATE_OFF || standstill ||
            (int32_t)(now_ms - g_stop_deadline_ms) >= 0) {
            power_stage_off(); brake_apply(); g_state = ST_FAULT;
        }
        break;
    case ST_FAULT:
        power_stage_off();                                    /* re-assert every cycle */
        if (reset_cmd && faults_try_clear()) g_state = ST_STANDBY;
        break;
    }
}
```

The `(int32_t)(now_ms - deadline) >= 0` comparison is wrap-safe for a free-running 32-bit millisecond counter. In a real system, `fault_assess` may be called from interrupt context, so protect shared state (or restrict who writes which field) according to the architecture, and consider whether a critical-section is needed on cores without atomic read-modify-write instructions.

#### Degraded Modes

When stopping is more hazardous than continuing at reduced capability, a degraded mode replaces the stop: limit speed, torque, or workspace, disable non-essential functions, and alert the operator. Define entry and exit criteria as carefully as for the stop path, and set a maximum duration after which the system stops or hands over control.

---

### Reset, Boot and Recovery

#### Reset Cause

Read the reset-cause flags early, then clear them. Several flags can be set at the same time (on STM32 a power-on reset also sets the pin-reset flag), so test the more specific causes first.

```c
typedef enum { RST_POR, RST_BOR, RST_PIN, RST_SOFT, RST_IWDG, RST_WWDG, RST_UNKNOWN } reset_cause_t;

reset_cause_t reset_cause_read_and_clear(void) {      /* STM32 HAL; flags differ by family */
    reset_cause_t c = RST_UNKNOWN;
    if      (__HAL_RCC_GET_FLAG(RCC_FLAG_IWDGRST)) c = RST_IWDG;
    else if (__HAL_RCC_GET_FLAG(RCC_FLAG_WWDGRST)) c = RST_WWDG;
    else if (__HAL_RCC_GET_FLAG(RCC_FLAG_SFTRST))  c = RST_SOFT;
    else if (__HAL_RCC_GET_FLAG(RCC_FLAG_BORRST))  c = RST_BOR;
    else if (__HAL_RCC_GET_FLAG(RCC_FLAG_PORRST))  c = RST_POR;
    else if (__HAL_RCC_GET_FLAG(RCC_FLAG_PINRST))  c = RST_PIN;
    __HAL_RCC_CLEAR_RESET_FLAGS();
    return c;
}
```

#### Boot Flow

```mermaid
flowchart TD
    A[Reset released] --> B[Outputs held safe by hardware defaults]
    B --> C[Read and clear reset cause]
    C --> D{Cause POR or BOR?}
    D -- Yes --> E[Initialize retained state]
    D -- No --> F{Watchdog or fault reset?}
    F -- Yes --> G[Increment abnormal reset counter and log crash dump]
    F -- No --> H[Normal restart]
    E --> I[Start watchdog]
    G --> I
    H --> I
    I --> J[Run startup self-tests]
    J --> K{Tests pass and counter below limit?}
    K -- Yes --> L[Enter STANDBY]
    K -- No --> M[Enter latched FAULT or SAFE MODE with outputs disabled]
    L --> N[After healthy run time clear abnormal reset counter]
```

#### Reset-Loop Protection

A fault that survives a reset (a stuck sensor, a corrupted configuration) turns a watchdog into a **boot loop** that repeatedly energizes outputs for a moment on every cycle. Count abnormal resets in retained memory and refuse to enable the power stage after a limit:

```c
#define BOOT_MAGIC            0xB007B007u
#define MAX_ABNORMAL_RESETS   3
#define HEALTHY_TIME_MS       60000u

typedef struct { uint32_t magic; uint32_t abnormal_resets; } boot_state_t;
__attribute__((section(".noinit"))) volatile boot_state_t g_boot;

void boot_policy(void) {
    reset_cause_t c = reset_cause_read_and_clear();
    bool crash_valid = (g_crash.magic == CRASH_MAGIC);

    if (c == RST_POR || c == RST_BOR || g_boot.magic != BOOT_MAGIC) {
        g_boot.magic = BOOT_MAGIC;                 /* retained RAM cannot be trusted */
        g_boot.abnormal_resets = 0;
        g_crash.magic = 0;
    } else if (c == RST_IWDG || c == RST_WWDG || (c == RST_SOFT && crash_valid)) {
        g_boot.abnormal_resets++;
    }

    if (g_boot.abnormal_resets >= MAX_ABNORMAL_RESETS) {
        enter_safe_mode();                         /* outputs disabled; comms and diagnostics only */
    }
}

/* Call from the run state once the system has behaved for HEALTHY_TIME_MS */
void boot_mark_healthy(void) { g_boot.abnormal_resets = 0; }
```

In a production design, protect the retained structures with a CRC as well as a magic value.

#### Startup Self-Tests

| Test | Purpose | Notes |
| --- | --- | --- |
| CPU register / flag tests | Detect stuck bits in the core | Often supplied in vendor self-test libraries (such as "Class B" libraries for IEC 60730) |
| Flash CRC | Verify image integrity | Compare to a stored CRC; may be time-sliced to limit boot delay |
| RAM March test | Detect stuck cells | Destructive; run before the C runtime relies on the memory |
| Clock verification | Confirm oscillator frequency against an independent source | Detects crystal failure or wrong PLL setup |
| Watchdog self-test | Confirm the watchdog can reset the system | See the self-test procedure above |
| ADC reference and offset check | Detect analog front-end faults | Use known internal references or injected test levels |
| Gate-driver and shutdown-path test | Confirm the hardware trip actually removes drive | Test with the load disconnected or the power stage unenergized, as the design allows |

Keep outputs disabled until all required tests pass, and bound the total boot time so it fits the system's availability needs.

#### Firmware Update Interplay

- Flash erase and write operations can block the CPU for long periods (device-dependent, up to seconds for large sectors). Either size the watchdog timeout for the worst case during update mode or service the watchdog at safe, bounded points; never disable it.
- Use image validation (signature or CRC) before jumping to a new image.
- With A/B slots, mark the new image "pending", boot it, and **confirm** it only after the system has run healthily; if the new image resets abnormally the bootloader rolls back.
- Keep outputs safe throughout bootloader execution.

---

### Redundancy Architectures

Detection by one channel cannot cover failures of that channel. Common patterns, using "MooN" notation (M channels out of N must agree or act):

| Architecture | Behavior | Safety / availability trade-off |
| --- | --- | --- |
| 1oo1 | Single channel | Cheapest; a dangerous channel fault is not covered without strong diagnostics |
| 1oo2 | Either channel can trigger the safe state | High safety; a fault in one channel causes a spurious trip (lower availability) |
| 2oo2 | Both channels must agree to operate | Safety depends on the design; availability is low |
| 1oo2D | 1oo2 with diagnostics that identify the failed channel | Improved availability compared to plain 1oo2 |
| 2oo3 | Majority voting | Tolerates one failed channel with continued operation |

Practical forms in robotics and automation:

- **Dual-channel safety circuits**: two independent shutdown paths (for example, two STO inputs on a drive), cross-monitored.
- **Main plus monitor processor**: a second, simpler processor checks the main controller's outputs and can independently remove power. The automotive three-level monitoring concept (function level, monitoring level, controller-monitoring level) is a well-known example.
- **Lockstep cores**: identical cores execute the same code with a delay and comparator logic; mismatches raise a fault.
- **Diverse redundancy**: different sensors, algorithms, or even teams and tools, to reduce common-cause failures.

Quantifying the diagnostics in standards-based work uses the **diagnostic coverage**:

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

where $\lambda_{DD}$ is the rate of dangerous failures detected by diagnostics and $\lambda_{DU}$ the rate of dangerous failures that remain undetected.

---

### Standards Landscape

These are pointers for orientation; editions change, so check the current versions and the applicable regional requirements.

| Standard | Domain |
| --- | --- |
| IEC 61508 | Functional safety of electrical/electronic/programmable systems (SIL 1 to 4) |
| ISO 13849-1 | Safety-related parts of machinery control systems (Performance Levels a to e, categories B, 1 to 4) |
| IEC 62061 | Functional safety of machinery control systems |
| IEC 61800-5-2 | Safety functions of adjustable-speed drives (STO, SS1, SS2, SLS, ...) |
| IEC 60204-1 | Electrical equipment of machines (stop categories) |
| ISO 13850 | Emergency stop function |
| ISO 10218 series | Industrial robots; collaborative operation is covered by ISO/TS 15066 and related updates |
| ISO 26262 | Automotive functional safety (ASIL levels, fault tolerant time interval) |
| IEC 60730 (Annex H) | Automatic electrical controls; software classes with self-test requirements |
| EN 50159 | Safety-related communication; defines transmission threats |
| MISRA C, CERT C | Coding standards that reduce systematic software faults |

---

### Testing and Validation

Safety mechanisms that have never been triggered cannot be trusted. Inject faults and measure the outcome, including the **time** from fault to safe output (with an oscilloscope or logic analyzer on the actual safety output, not only a software log).

| Fault injected | Method | Expected outcome |
| --- | --- | --- |
| Control task runaway | Insert an infinite loop in the control task | Supervisor stops kicking; outputs safe; watchdog reset within budget |
| Supervisor starvation | Raise a task's priority and spin | Watchdog reset; reset cause shows watchdog |
| Deadlock | Create a mutex cycle in a test build | Missing checkpoint detected |
| Stack overflow | Recurse deliberately | MPU, canary, or RTOS hook fires; safe state entered |
| Null dereference, bad pointer | Access address 0 or unmapped memory | BusFault or MemManage captured, crash dump valid |
| Divide by zero | Divide by a zero variable with `DIV_0_TRP` set | UsageFault captured |
| Encoder unplugged | Disconnect or short the signal | Encoder fault latches; immediate off |
| Following-error condition | Block the shaft or apply load | Controlled stop, escalation if needed |
| CAN bus-off / link loss | Disconnect the bus, flood with errors | Command timeout reaction; defined recovery |
| Brown-out | Lower the supply with a programmable source | Reset, outputs safe throughout, no spurious motion |
| Clock loss | Remove or disturb the crystal | Clock fault detected; defined reaction |
| Flash corruption | Alter a byte in a test image | Boot CRC fails; latched safe mode |
| Watchdog disabled | Build a variant that never starts it | Release gate or option-byte check catches it |
| Power cut during flash update | Cut power mid-write | Bootloader detects invalid image; rollback or recovery |

Additional practices:

- **Host-side testing**: compile the fault manager and arithmetic-heavy monitors for the PC and test with unit tests, including boundary values (`INT32_MIN`, wrap-around timers, simultaneous faults). Run with `-fsanitize=undefined` to catch signed overflow and invalid shifts that wrap silently on the target.
- **Hardware-in-the-loop**: simulate sensor failures, load changes, and communication faults against the real controller.
- **Coverage**: track statement, branch, and for higher integrity levels MC/DC coverage of the reaction logic.
- **Release gates in CI**: verify option bytes (hardware watchdog enabled, read-out protection set), confirm that debug-freeze settings are not relied on, and check that assertions route to the safe-state path.
- **Field data**: log reset causes, abnormal reset counts, and first-fault IDs to detect issues that appear only after long operation.

---

### Common Pitfalls

- Kicking the watchdog from an ISR or a periodic timer, so it never detects a dead main program.
- Using the watchdog as the only protection and assuming it detects wrong results.
- Releasing outputs during boot before self-tests pass, or leaving pins floating through reset.
- Treating "all outputs off" as universally safe (vertical axes, balancing platforms, aerial vehicles).
- Relying on the IWDG's timing accuracy; the internal oscillator tolerance is large.
- Unbounded boot loops after a persistent fault.
- Clearing a latched fault automatically when its condition disappears.
- Fault handlers that call RTOS services, allocate memory, or print, and then fault again.
- Trusting retained RAM after a power-up without magic and CRC validation.
- Misreading imprecise bus faults: the stacked PC may not be the faulting instruction and BFAR is not valid.
- Debounce times so long that $T_{det} + T_{react} > T_{safe}$.
- Safety timeouts that include variable delays, such as waiting on a slow communication retry.
- Never testing the diagnostics themselves; a stuck comparator or watchdog is a latent fault.
- Enabling an automatic output re-enable feature on a PWM peripheral, which defeats a latched trip.
- Using the same sensor, supply, or clock for both the control function and its monitor, creating a common-cause failure.
- Mixing up the safe state for emergency stop (hardware path) with the firmware's own stop behavior.

**Conclusion**

Dependable robotic and automation firmware combines independent layers: hardware defaults that keep outputs safe when software is not running, fast hardware or software trips that remove energy on severe faults, supervised software that detects stalls and sequencing errors, plausibility checks that catch wrong-but-timely values, and a latched fault state machine that does not restart on its own. The watchdog is the last line of defense against loss of control, not the first; effective designs react the moment a fault is confirmed, bound the total response time against the hazard's time budget, preserve evidence for diagnosis, avoid boot loops, and verify every mechanism, including the watchdog itself, through deliberate fault injection.

**Related Topics**

- Functional safety lifecycle: hazard analysis and risk assessment, HARA, FMEA, FTA
- Safe Torque Off hardware design and dual-channel safety circuits
- Brake control and dynamic braking in servo and mobile-robot drives
- Cortex-M MPU configuration and memory protection for task isolation
- ECC, lockstep cores, and safety MCU architectures
- Black-channel safety communication: FSoE, PROFIsafe, CANopen Safety
- Bootloader design: A/B partitions, signed images, and rollback
- Brown-out and power-fail handling, including state saving
- RTOS design for determinism: priority assignment, deadline monitoring, worst-case execution time
- Fault injection frameworks and hardware-in-the-loop test benches
- Runtime verification and online monitors for robotic control software
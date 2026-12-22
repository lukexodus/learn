## Power Management Software


### Purpose and Scope

Power management software controls when and how an embedded system spends energy. In Cyber-Physical Systems (CPS) and Industry 4.0 devices, such as battery-powered wireless sensor nodes, energy-harvesting condition monitors, handheld instruments, and always-on edge gateways, energy is a design constraint alongside timing and safety. Power management firmware decides which clocks run, which peripherals are powered, which voltage and frequency the core uses, when the processor sleeps, and how the system reacts to brown-out, thermal stress, or a depleted battery.

The central tension in a CPS is that the physical process does not pause for the power manager. A sleeping node must still wake in time to sample a fast-changing signal, service a safety interlock, or answer a fieldbus master. Power management is therefore a timing problem as much as an energy problem.

**Key Points**

- Energy is the integral of power over time. Most savings come from reducing the time spent in high-power states, not from shaving current inside them.
- Every low-power state has an entry cost, an exit latency, and a set of retained resources. A state is only worth entering if the expected idle time exceeds its break-even time.
- Wake-up latency must fit the tightest deadline that can occur while the system sleeps.
- Register names, sleep-state semantics, current figures, and API details vary by MCU family, RTOS, and version. Verify them against the device reference manual and datasheet.

### Power Fundamentals

#### CMOS Power Model

Power consumption of a digital CMOS device is commonly modeled as the sum of dynamic and static components:

$$P = P_{dyn} + P_{static} = \alpha C V^2 f + V I_{leak}$$

where $\alpha$ is the switching activity factor, $C$ is the switched capacitance, $V$ is the supply voltage, $f$ is the clock frequency, and $I_{leak}$ is the leakage current. Leakage grows with temperature and, in smaller process nodes, becomes a large share of idle power.

Because dynamic power scales with $V^2 f$ and the minimum stable voltage typically falls with frequency, lowering frequency and voltage together is very effective. Lowering frequency alone reduces power but not energy per task, because the task takes proportionally longer and static power keeps flowing:

$$E_{task} = P \cdot t = P \cdot \frac{N_{cycles}}{f}$$

**Example**

A task needs $N_{cycles} = 2\times10^{6}$ cycles. Compare two operating points of an illustrative device:

| Operating point | $f$ | $V$ | $P_{active}$ (illustrative) | $t$ | $E_{task}$ |
| --- | --- | --- | --- | --- | --- |
| High | 80 MHz | 1.2 V | 24 mW | 25 ms | 0.600 mJ |
| Low | 20 MHz | 0.9 V | 5 mW | 100 ms | 0.500 mJ |

The low point saves energy here because voltage dropped along with frequency. If voltage could not drop, the energy per task would be nearly unchanged, and static power during the longer run could make it worse. This is why "race to idle" (run fast, then sleep deeply) often wins when the sleep state is much cheaper than active-mode static power, while dynamic voltage and frequency scaling (DVFS) wins when voltage scales with frequency and sleep states are shallow. The better choice depends on measured device data.

#### Average Current and Battery Life

For a duty-cycled system with phases $i$ of duration $t_i$ and current $I_i$ over a period $T$:

$$I_{avg} = \frac{\sum_i I_i t_i}{T}, \qquad t_{life} = \frac{C_{batt} \cdot \eta}{I_{avg}}$$

where $C_{batt}$ is usable capacity and $\eta$ is a derating factor for temperature, self-discharge, cutoff voltage, and pulse-load effects.

**Example**

A wireless vibration sensor wakes every 60 s:

| Phase | Current | Duration |
| --- | --- | --- |
| Sleep (RAM retained, RTC running) | 3 µA | 59.0 s |
| Wake, sensor settle | 2 mA | 5 ms |
| Sample and compute | 6 mA | 20 ms |
| Radio transmit | 12 mA | 15 ms |

Charge per period:

- Sleep: $3\,\mu\text{A} \times 59\,\text{s} = 177\,\mu\text{C}$
- Settle: $2\,\text{mA} \times 5\,\text{ms} = 10\,\mu\text{C}$
- Compute: $6\,\text{mA} \times 20\,\text{ms} = 120\,\mu\text{C}$
- Transmit: $12\,\text{mA} \times 15\,\text{ms} = 180\,\mu\text{C}$

Total is $487\,\mu\text{C}$ per 60 s, so $I_{avg} \approx 8.1\,\mu\text{A}$. With a 2400 mAh cell and $\eta = 0.7$:

$$t_{life} = \frac{2400\ \text{mAh} \times 0.7}{0.0081\ \text{mA}} \approx 207{,}000\ \text{h} \approx 23.7\ \text{years}$$

This figure exceeds the battery's shelf life and ignores self-discharge and pulse-load limits, so a real design would be limited by those effects rather than by this arithmetic. The example shows that the radio and compute phases dominate: they contribute about 62 % of the charge while occupying under 0.1 % of the time. [Inference] The same structure holds for most duty-cycled nodes, so optimizing the active phases usually pays off more than trimming sleep current below a few microamps.

### Power States and Domains

#### Typical Power State Hierarchy

Names differ between vendors, but most MCUs offer a hierarchy similar to the following (shown as a generic model, not a specific device):

| State | CPU | Peripherals | RAM | Typical wake sources | Relative exit latency |
| --- | --- | --- | --- | --- | --- |
| Run (full speed) | Executing | All available | Retained | n/a | n/a |
| Run (reduced frequency/voltage) | Executing | Available | Retained | n/a | Microseconds (scaling transition) |
| Sleep / wait-for-interrupt | Clock stopped | Clocked, configurable | Retained | Any enabled interrupt | Sub-microsecond to a few microseconds |
| Stop / deep sleep | Clock stopped | Most clocks gated, selected low-speed blocks alive | Retained | RTC, external pin, selected low-power peripherals | Microseconds to hundreds of microseconds |
| Standby / hibernate | Off | Mostly off | Partially or not retained | RTC alarm, wake pin, reset | Milliseconds (near a full restart) |
| Shutdown / ship mode | Off | Off | Not retained | Dedicated wake pin or power cycle | Full boot |

Deeper states save more power but retain less, wake slower, and may require re-initialization of peripherals and clocks after wake-up. In the deepest states, software restarts from the reset vector and must decide from a reset-cause register whether it is a cold boot or a wake-up.

#### Power Domains and Clock Gating

Modern SoCs partition logic into power domains that can be switched off independently, and gate clocks per peripheral.

- **Clock gating** stops the clock to an idle peripheral, removing its dynamic power while preserving its register state.
- **Power gating** removes power from a domain, removing its static power too, but loses state unless it is saved and restored.
- **Retention** keeps selected SRAM banks or registers powered at a reduced voltage while the rest is off.
- **Always-on domain** holds the RTC, wake logic, and (on some devices) a low-power sensor controller or co-processor.

Power management software should own the rule "a peripheral clock is enabled only while a client holds a reference to it," which leads directly to the reference-counting pattern described later.

### Power State Machine

System-level power behavior is best modeled as an explicit state machine, so every transition has a defined entry condition, action list, and timeout.

```mermaid
stateDiagram-v2
    [*] --> Boot
    Boot --> Active: init complete
    Active --> Idle: no pending work
    Idle --> Active: interrupt or timer event
    Idle --> DeepSleep: idle time above break-even and no wake-lock held
    DeepSleep --> Active: wake source fires, restore clocks
    DeepSleep --> Standby: long idle, state saved to retained memory
    Standby --> Boot: wake from reset path
    Active --> LowBattery: battery below warning threshold
    LowBattery --> Active: charger connected or voltage recovers
    LowBattery --> SafeShutdown: battery below critical threshold
    Active --> ThermalThrottle: temperature above limit
    ThermalThrottle --> Active: temperature below limit minus hysteresis
    SafeShutdown --> [*]: outputs safe, state saved, power removed
```

**Key Points**

- Use hysteresis on all threshold-based transitions (low battery, thermal). Without it, noise on the measurement makes the system oscillate between states.
- Transition into `SafeShutdown` must drive actuators to their safe state before power is lost, and must complete within the energy remaining in the bulk capacitance (see the hold-up calculation later).
- Treat a wake-up from `Standby` as a boot path with restored context, not as a function return.

### Power Management Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 480" width="100%" role="img" aria-labelledby="pmTitle">
<title id="pmTitle">Power Management Software Architecture (svg_diagram)</title>
<rect x="0" y="0" width="880" height="480" fill="#ffffff" />
<text x="440" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Power Management Software Architecture (svg_diagram)</text>
<rect x="30" y="50" width="560" height="60" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="310" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Application and Tasks</text>
<text x="310" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">acquire and release wake-locks, declare latency needs, request peripherals</text>
<rect x="30" y="125" width="560" height="60" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="310" y="149" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Power Manager (policy)</text>
<text x="310" y="169" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">state machine, idle governor, latency constraints, battery and thermal policy</text>
<rect x="30" y="200" width="560" height="60" rx="6" fill="#fff4e0" stroke="#333333" />
<text x="310" y="224" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Device Power Framework</text>
<text x="310" y="244" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">per-device suspend and resume, clock and regulator reference counts</text>
<rect x="30" y="275" width="560" height="60" rx="6" fill="#fde8e8" stroke="#333333" />
<text x="310" y="299" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Power HAL (mechanism)</text>
<text x="310" y="319" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">enter sleep state, set clock tree, set voltage scale, configure wake sources</text>
<rect x="30" y="350" width="560" height="60" rx="6" fill="#eeeeee" stroke="#333333" />
<text x="310" y="374" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Hardware</text>
<text x="310" y="394" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">PMU, clock controller, regulators, RTC, fuel gauge, load switches</text>
<rect x="630" y="50" width="220" height="360" rx="8" fill="#f5f5f5" stroke="#333333" stroke-width="2" />
<text x="740" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Inputs to Policy</text>
<text x="645" y="104" font-family="sans-serif" font-size="11" fill="#111111">Next timer expiry (RTOS)</text>
<text x="645" y="128" font-family="sans-serif" font-size="11" fill="#111111">Held wake-locks</text>
<text x="645" y="152" font-family="sans-serif" font-size="11" fill="#111111">Latency constraints</text>
<text x="645" y="176" font-family="sans-serif" font-size="11" fill="#111111">Battery voltage and state of charge</text>
<text x="645" y="200" font-family="sans-serif" font-size="11" fill="#111111">Temperature</text>
<text x="645" y="224" font-family="sans-serif" font-size="11" fill="#111111">Supply and brown-out events</text>
<text x="645" y="248" font-family="sans-serif" font-size="11" fill="#111111">Harvested power estimate</text>
<text x="645" y="272" font-family="sans-serif" font-size="11" fill="#111111">Host commands (sleep, reboot)</text>
<text x="740" y="316" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Principle</text>
<text x="645" y="338" font-family="sans-serif" font-size="11" fill="#111111">Policy decides what and when.</text>
<text x="645" y="356" font-family="sans-serif" font-size="11" fill="#111111">Mechanism decides how, per MCU.</text>
<line x1="310" y1="110" x2="310" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#pmArr)" />
<line x1="310" y1="185" x2="310" y2="200" stroke="#333333" stroke-width="2" marker-end="url(#pmArr)" />
<line x1="310" y1="260" x2="310" y2="275" stroke="#333333" stroke-width="2" marker-end="url(#pmArr)" />
<line x1="310" y1="335" x2="310" y2="350" stroke="#333333" stroke-width="2" marker-end="url(#pmArr)" />
<line x1="630" y1="155" x2="592" y2="155" stroke="#333333" stroke-width="2" marker-end="url(#pmArr)" />
</svg>

The separation of **policy** (when and which state) from **mechanism** (how to enter it on this MCU) allows the same policy code to be reused across devices and tested on a host with a fake power HAL.

### Idle Governor and Break-Even Time

#### Break-Even Analysis

Entering a sleep state $s$ costs transition energy and saves power only while asleep. Let $P_{idle}$ be the power of the shallow idle state, $P_s$ the power in state $s$, $E_{trans,s}$ the total energy of entering and leaving $s$, and $t_{exit,s}$ the exit latency. The break-even time is the idle duration at which deep sleep uses the same energy as staying in shallow idle:

$$t_{BE,s} = \frac{E_{trans,s}}{P_{idle} - P_s}$$

Enter state $s$ only when the predicted idle time satisfies both

$$t_{idle,pred} > t_{BE,s} \qquad \text{and} \qquad t_{exit,s} \le t_{lat,max}$$

where $t_{lat,max}$ is the tightest latency constraint currently registered by any client.

**Example**

For an illustrative device: $P_{idle} = 1.5\ \text{mW}$, deep-sleep power $P_s = 0.02\ \text{mW}$, and entering plus leaving costs $E_{trans,s} = 15\ \mu\text{J}$ (clock restart, PLL relock, peripheral restore):

$$t_{BE,s} = \frac{15\ \mu\text{J}}{1.5\ \text{mW} - 0.02\ \text{mW}} \approx 10.1\ \text{ms}$$

If the next RTOS timer expires in 4 ms, deep sleep would cost more energy than staying in shallow idle. If it expires in 500 ms, deep sleep is clearly worthwhile, provided its exit latency (say 300 µs) fits the most demanding registered latency constraint.

#### Idle Governor Logic

The idle governor selects a state when the scheduler has nothing to run. Inputs are the time to the next known event (the next RTOS timer or scheduled alarm) and the current latency constraint.

```c
#include <stdbool.h>
#include <stdint.h>

typedef struct {
    const char *name;
    uint32_t    exit_latency_us;     /* time to resume execution         */
    uint32_t    break_even_us;       /* minimum worthwhile residency     */
    void      (*enter)(void);        /* power HAL entry function         */
} pm_state_t;

/* Ordered from shallowest to deepest. Values are illustrative. */
static const pm_state_t PM_STATES[] = {
    { "WFI",   2U,      0U, pm_enter_wfi   },
    { "STOP",  300U, 10100U, pm_enter_stop },
    { "STDBY", 8000U, 400000U, pm_enter_standby },
};

extern uint32_t pm_latency_limit_us(void);   /* tightest registered constraint  */
extern bool     pm_wake_lock_held(void);     /* any client forbids deep sleep   */

const pm_state_t *pm_select_state(uint32_t time_to_next_event_us)
{
    if (pm_wake_lock_held()) {
        return &PM_STATES[0];                /* stay in shallow sleep */
    }
    uint32_t limit = pm_latency_limit_us();
    const pm_state_t *best = &PM_STATES[0];

    for (size_t i = 1; i < sizeof PM_STATES / sizeof PM_STATES[0]; i++) {
        const pm_state_t *s = &PM_STATES[i];
        if (s->exit_latency_us <= limit &&
            time_to_next_event_us > s->break_even_us + s->exit_latency_us) {
            best = s;                        /* deepest state that still pays off */
        }
    }
    return best;
}
```

**Key Points**

- A governor that uses only the next known timer cannot foresee unscheduled wake-ups (external interrupts). Prediction heuristics (for example, an exponentially weighted average of past idle durations) can reduce wrong guesses but add complexity. [Inference] For deterministic CPS firmware, basing decisions on known timers plus explicit latency constraints is usually easier to verify.
- A wrong deep-sleep choice costs energy; a wrong choice that violates a latency constraint costs correctness. Bias toward correctness.

### Tickless Idle and RTOS Integration

A periodic RTOS tick (for example every 1 ms) wakes the CPU thousands of times per second even when nothing is ready to run. **Tickless idle** suppresses the tick while idle and programs a low-power timer to wake the CPU at the next scheduled event. On wake-up, the kernel corrects its tick count by the elapsed time.

Requirements for correct tickless operation:

- A timer that keeps running in the chosen sleep state (for example an RTC or low-power timer), and a known relationship between its clock and the kernel tick.
- Correction of the kernel time base after wake-up, including the case where the wake-up was caused by an interrupt before the programmed expiry.
- Atomic entry: the check "nothing is ready" and the sleep instruction must not be separated by an interrupt that would make a task ready, or the wake-up would be missed until the next event.

**Example: FreeRTOS tickless hook skeleton**

FreeRTOS supports `configUSE_TICKLESS_IDLE` set to 2 for a user-provided `portSUPPRESS_TICKS_AND_SLEEP` implementation. The structure below shows the required steps. Timer programming, time conversion, and the sleep call are port- and device-specific.

```c
#include "FreeRTOS.h"
#include "task.h"

extern void     lptim_start_oneshot_us(uint32_t us);
extern uint32_t lptim_stop_and_elapsed_us(void);
extern void     pm_sleep_until_interrupt(void);   /* WFI or deeper, chosen by governor */

void vPortSuppressTicksAndSleep(TickType_t expected_idle_ticks)
{
    /* Clamp to the range the wake-up timer can represent */
    if (expected_idle_ticks > MAX_SUPPRESSED_TICKS) {
        expected_idle_ticks = MAX_SUPPRESSED_TICKS;
    }

    uint32_t idle_us = (uint32_t)expected_idle_ticks * (1000000UL / configTICK_RATE_HZ);

    __disable_irq();
    __DSB(); __ISB();

    if (eTaskConfirmSleepModeStatus() == eAbortSleep) {
        __enable_irq();                           /* a task became ready: do not sleep */
        return;
    }

    /* Stop the tick source, arm the low-power wake-up timer */
    systick_stop();
    lptim_start_oneshot_us(idle_us);

    pm_sleep_until_interrupt();                   /* pending interrupts still wake the core
                                                     even with IRQs masked via PRIMASK */

    uint32_t slept_us = lptim_stop_and_elapsed_us();
    uint32_t slept_ticks = slept_us / (1000000UL / configTICK_RATE_HZ);
    if (slept_ticks > expected_idle_ticks) {
        slept_ticks = expected_idle_ticks;
    }

    vTaskStepTick(slept_ticks);                   /* correct the kernel tick count */
    systick_restart();
    __enable_irq();                               /* pending ISR runs now */
}
```

On Cortex-M, executing `WFI` with interrupts masked by PRIMASK still wakes the core when an interrupt becomes pending, and the interrupt handler then runs once PRIMASK is cleared. This property is what makes the check-then-sleep sequence race-free. Other architectures need their own equivalent, so consult the architecture manual.

Other RTOSes provide comparable features: Zephyr has a tickless kernel and a built-in power management subsystem with system and device power states, and several commercial kernels offer low-power idle hooks. Naming and configuration differ between versions.

### Wake Sources and Wake-Up Latency

#### Choosing Wake Sources

| Wake source | Typical use | Notes |
| --- | --- | --- |
| RTC alarm or low-power timer | Periodic sampling, scheduled transmission | Clock accuracy of a 32 kHz crystal or RC oscillator determines timing drift |
| GPIO edge | Button, sensor data-ready, fieldbus activity | Debounce and glitch filtering matter; a noisy line can cause repeated wake-ups |
| Low-power UART or comparator | Wake on received character or analog threshold | Available only on some devices and states |
| Sensor interrupt (accelerometer motion, threshold) | Event-driven sampling | Moves detection into the sensor, allowing the MCU to sleep longer |
| Radio event | Wake on packet or scheduled listen window | Radio duty cycle often dominates system energy |
| Watchdog or supervisor timer | Safety wake-up to verify liveness | Independent clock source is preferable |
| External host or PMIC | Command from supervisory controller | Must be defined in the system power protocol |

#### Wake-Up Latency Budget

The time from the physical event to the first useful instruction is

$$t_{wake} = t_{detect} + t_{osc} + t_{PLL} + t_{reg} + t_{restore} + t_{isr}$$

covering wake-logic detection, oscillator startup, PLL lock, voltage regulator settling, peripheral context restore, and interrupt entry. Crystal oscillators often take milliseconds to stabilize, while internal RC oscillators start in microseconds but are less accurate. Many devices therefore wake on a fast internal oscillator and switch to the crystal or PLL only when needed.

**Example**

A sensor interrupt must be serviced within 2 ms. If the deep-sleep exit path needs $t_{detect}=20\ \mu s$, $t_{osc}=1.2\ \text{ms}$ (crystal), $t_{PLL}=150\ \mu s$, $t_{reg}=50\ \mu s$, $t_{restore}=100\ \mu s$, and $t_{isr}=5\ \mu s$, the total is about 1.53 ms, which fits with about 23 % margin. Wake on the internal RC oscillator instead and $t_{osc}$ falls to tens of microseconds, at the price of lower clock accuracy until the crystal stabilizes.

### Clock and Voltage Management

#### Dynamic Voltage and Frequency Scaling

DVFS selects an operating point (frequency and voltage pair) based on current load. The key rules are:

- **Raise voltage before raising frequency**, and **lower frequency before lowering voltage**, so the core never runs at a frequency its supply cannot support.
- Flash wait states usually depend on frequency and voltage, and must be updated in the right order with the clock change.
- Peripherals clocked from the scaled tree (UART baud rate, SPI clock, timers) change behavior when frequency changes. The driver layer must reconfigure them, or they must be fed from an independent clock.
- Scaling transitions take time, during which the core may stall, so a DVFS policy that switches too often wastes the energy it tries to save.

```c
typedef enum { PM_OPP_LOW, PM_OPP_MID, PM_OPP_HIGH, PM_OPP_COUNT } pm_opp_t;

typedef struct {
    uint32_t hz;
    uint32_t volt_range;       /* device-specific voltage scale setting */
    uint32_t flash_wait;       /* wait states required at this frequency */
} opp_t;

static const opp_t OPP[PM_OPP_COUNT] = {     /* illustrative values */
    [PM_OPP_LOW]  = { 16000000UL, VSCALE_LOW,  0U },
    [PM_OPP_MID]  = { 48000000UL, VSCALE_MID,  1U },
    [PM_OPP_HIGH] = { 96000000UL, VSCALE_HIGH, 3U },
};

static pm_opp_t s_current = PM_OPP_LOW;

bool pm_set_opp(pm_opp_t target)
{
    if (target == s_current) { return true; }

    if (target > s_current) {                /* going faster */
        if (!hal_set_voltage_scale(OPP[target].volt_range)) { return false; }
        hal_set_flash_wait(OPP[target].flash_wait);
        hal_switch_sysclk(OPP[target].hz);
    } else {                                 /* going slower */
        hal_switch_sysclk(OPP[target].hz);
        hal_set_flash_wait(OPP[target].flash_wait);
        (void)hal_set_voltage_scale(OPP[target].volt_range);
    }
    s_current = target;
    pm_notify_clock_change(OPP[target].hz);  /* let drivers recompute baud, timers */
    return true;
}
```

The load metric for a scaling policy is typically CPU utilization over a window. A simple hysteresis rule raises the operating point when utilization exceeds an upper threshold and lowers it below a lower threshold. For a hard real-time task set, prefer a statically verified operating point whose worst-case response times meet all deadlines, because a governor reacting to average load can miss a deadline during a burst.

#### Clock Tree Discipline

- Keep a documented map of which peripherals use which clock sources and their enable conditions.
- Disable unused oscillators and PLLs; a running PLL or high-speed crystal can cost more than the CPU in a low-activity mode.
- Use the lowest frequency that meets timing for each peripheral. Some peripherals (timers, UART) can run from a slow always-on clock.
- Select clock sources that remain active in the chosen sleep state for any peripheral expected to operate while the CPU sleeps.

### Peripheral and Device Power Management

#### Reference-Counted Resources

A shared clock, regulator, or load switch must stay on while any client needs it. A reference count makes this safe:

```c
#include <stdatomic.h>
#include <stdint.h>

typedef struct {
    atomic_int   refs;
    void       (*on)(void);
    void       (*off)(void);
    uint32_t     settle_us;           /* time before the resource is usable */
} pm_resource_t;

void pm_resource_get(pm_resource_t *r)
{
    if (atomic_fetch_add(&r->refs, 1) == 0) {
        r->on();
        delay_us(r->settle_us);       /* or schedule a ready event instead of blocking */
    }
}

void pm_resource_put(pm_resource_t *r)
{
    int old = atomic_fetch_sub(&r->refs, 1);
    if (old == 1) {
        r->off();
    } else if (old <= 0) {
        atomic_store(&r->refs, 0);    /* unbalanced put: log as a defect */
        pm_log_defect(r);
    }
}
```

In a multi-threaded system, the first-get and last-put transitions must also be serialized against each other, for example with a lock or critical section around the on/off action, otherwise a `put` turning the resource off can race with a concurrent `get`. The atomic counter alone does not cover that window.

#### Device Suspend and Resume Contract

Each driver should implement a small power interface so the framework can suspend devices before a deep state and resume them after:

```c
typedef enum { DEV_ACTIVE, DEV_SUSPENDED } dev_power_t;

typedef struct {
    int (*suspend)(void *ctx);     /* save registers, stop DMA, gate clock */
    int (*resume)(void *ctx);      /* restore registers, restart clock     */
    bool (*busy)(void *ctx);       /* true forbids suspend (transfer active) */
} dev_pm_ops_t;
```

**Key Points**

- Suspend order is the reverse of the dependency order: stop consumers before the devices they depend on. Resume in dependency order.
- A `busy` check must cover in-flight DMA and pending FIFO contents, otherwise data is lost on entry to a state that stops the peripheral clock.
- Runtime power management (suspending an idle device while the system stays active) and system sleep (suspending everything) share the same driver interface.

#### Sensor and Actuator Power

External components often dominate the budget.

- **Power the sensor only for the measurement.** Use a load switch or GPIO-driven supply, wait for the datasheet's settling time, sample, then switch off. Account for inrush current and for leakage paths through I/O pins into an unpowered device, which can partially power it or disturb its bus.
- **Use sensor-side features** such as FIFO buffering, threshold interrupts, and autonomous wake-on-motion, so the MCU wakes less often.
- **Sample at the rate the physics requires**, not faster. Oversampling in hardware (decimation inside the ADC or sensor) can reduce MCU wake-ups.
- **Manage pull-ups and bias networks**, because a resistive divider or pull-up held low draws constant current. Switch them or use higher values where signal integrity allows.
- **Unused pins** should be configured to a defined state (per the datasheet recommendation) to avoid floating inputs that draw shoot-through current.

### Wake Locks and Latency Constraints

Clients need a way to tell the power manager "do not sleep deeply now" and "I need a response within X microseconds."

```c
#include <stdatomic.h>
#include <stdint.h>

#define PM_MAX_CLIENTS  8U
#define PM_NO_LIMIT     UINT32_MAX

static atomic_uint s_wake_locks;                 /* bitmask, one bit per client */
static atomic_uint s_latency_us[PM_MAX_CLIENTS]; /* per-client latency request  */

void pm_wake_lock_acquire(unsigned client)  { atomic_fetch_or (&s_wake_locks,  1U << client); }
void pm_wake_lock_release(unsigned client)  { atomic_fetch_and(&s_wake_locks, ~(1U << client)); }
bool pm_wake_lock_held(void)                { return atomic_load(&s_wake_locks) != 0U; }

void pm_latency_request(unsigned client, uint32_t us)  { atomic_store(&s_latency_us[client], us); }
void pm_latency_release(unsigned client)               { atomic_store(&s_latency_us[client], PM_NO_LIMIT); }

uint32_t pm_latency_limit_us(void)
{
    uint32_t m = PM_NO_LIMIT;
    for (unsigned i = 0; i < PM_MAX_CLIENTS; i++) {
        uint32_t v = atomic_load(&s_latency_us[i]);
        if (v < m) { m = v; }
    }
    return m;                                     /* the tightest constraint wins */
}
```

Initialize every `s_latency_us` entry to `PM_NO_LIMIT` at start-up. A wake lock is held for the duration of an activity that cannot tolerate deep sleep, for example a UART reception in progress, a motor ramp, or an active radio window. Forgetting to release a wake lock is the most common cause of a device that never sleeps, so the framework should expose the holder list for diagnostics and apply watchdog-style timeouts in development builds.

### Battery, Supply, and Thermal Management

#### Battery Monitoring

| Method | How it works | Limits |
| --- | --- | --- |
| Voltage lookup | Map open-circuit voltage to state of charge (SoC) using a discharge curve | Inaccurate under load and temperature, flat curve regions for some chemistries |
| Coulomb counting | Integrate current over time | Drift accumulates, needs periodic recalibration and capacity tracking |
| Fuel gauge IC | Combines voltage, current, temperature, and a cell model | Needs correct configuration and learning cycles |
| Impedance or model-based estimation | Estimates SoC and health from dynamic response | Higher computation and characterization effort |

Coulomb counting follows

$$SoC(t) = SoC(t_0) - \frac{1}{C_{batt}} \int_{t_0}^{t} \eta_c \, I(\tau)\, d\tau$$

where $I$ is positive on discharge and $\eta_c$ is the charge efficiency (taken as 1 on discharge). Voltage under load drops by $I \cdot R_{int}$, so low-battery decisions should use a filtered voltage and, where possible, compensate for load current, to avoid triggering a shutdown on a transient radio burst.

Policy thresholds with hysteresis typically define: normal, warning (reduce activity, increase reporting interval), critical (save state, notify, enter safe shutdown), and recovery (resume only after voltage rises above the warning threshold plus a margin, or a charger is detected).

#### Brown-Out and Hold-Up Energy

When the supply fails, the system needs time to reach a safe state and commit critical data. The energy available in a bulk capacitor $C$ between the brown-out detection voltage $V_{det}$ and the minimum operating voltage $V_{min}$ is

$$E_{avail} = \tfrac{1}{2} C \left(V_{det}^2 - V_{min}^2\right)$$

and the hold-up time at power $P_{load}$ is approximately

$$t_{hold} = \frac{E_{avail}}{P_{load}}$$

**Example**

With $C = 470\ \mu\text{F}$, $V_{det} = 4.5\ \text{V}$, $V_{min} = 3.0\ \text{V}$, and a load of 150 mW during the shutdown sequence:

$$E_{avail} = 0.5 \times 470\times10^{-6} \times (20.25 - 9.0) \approx 2.64\ \text{mJ}$$



$$t_{hold} \approx \frac{2.64\ \text{mJ}}{150\ \text{mW}} \approx 17.6\ \text{ms}$$

The shutdown routine (drive outputs safe, write the critical record to flash or FRAM, stop radios) must finish within this time with margin, and must avoid operations with long or unbounded duration, such as a flash sector erase that may take tens of milliseconds on some devices. The regulator's efficiency, the real load profile, and capacitor tolerance and aging all change the result, so validate on hardware. A common design is to pre-erase a record area and keep the power-fail handler limited to a short program operation or to a non-volatile RAM write.

```c
void PVD_IRQHandler(void)                     /* programmable voltage detector or brown-out warning */
{
    pvd_clear_flag();
    actuators_to_safe_state();                /* first: physical safety */
    radio_abort();                            /* stop high-current loads */
    nv_commit_critical_record_fast();         /* short, pre-erased, bounded-time write */
    g_power_fail = true;
    /* then wait for reset or recovery; do not start new long operations */
}
```

#### Thermal Management

Junction temperature depends on dissipated power and thermal resistance:

$$T_j = T_a + P \cdot R_{\theta,JA}$$

Firmware typically reads an on-die or board temperature sensor and applies a throttling policy: above a soft threshold, reduce frequency or duty cycle and lower radio or motor power; above a hard threshold, shut down non-essential loads and enter a protective state. Use separate rising and falling thresholds (hysteresis) and a filtered reading, and keep safety-relevant protection independent of the application (hardware comparators or a separate monitor where the risk warrants it).

Low temperatures matter too: battery capacity and internal resistance degrade in the cold, which shortens runtime and raises the chance of brown-out during pulse loads, so low-battery thresholds may need temperature compensation.

### Energy Harvesting and Intermittent Computing

Energy-harvesting nodes (solar, vibration, thermal, RF) operate from a storage element (capacitor or supercapacitor) charged at a variable, often small rate. Power management becomes an energy-budgeting problem.

For a storage capacitor charged between $V_{low}$ and $V_{high}$, the energy available for an operation is

$$E_{op} = \tfrac{1}{2} C \left(V_{high}^2 - V_{low}^2\right) \cdot \eta_{conv}$$

where $\eta_{conv}$ is the efficiency of the converter feeding the load. The node can run one operation of energy cost $E_{task}$ per charge cycle only if $E_{op} \ge E_{task}$, and the achievable rate is bounded by harvested power:

$$f_{max} \approx \frac{P_{harv}}{E_{task}}$$

**Example**

With $C = 0.1\ \text{F}$, $V_{high} = 3.6\ \text{V}$, $V_{low} = 2.2\ \text{V}$, and $\eta_{conv} = 0.8$:

$$E_{op} = 0.5 \times 0.1 \times (12.96 - 4.84) \times 0.8 \approx 0.325\ \text{J}$$

If a measure-and-transmit cycle costs 15 mJ and the harvester delivers an average 100 µW, the sustainable rate is about $100\ \mu\text{W} / 15\ \text{mJ} \approx 0.0067\ \text{s}^{-1}$, or roughly one cycle every 150 s, regardless of how much energy is stored. Storage size determines how large a burst or outage the node survives, while harvested power determines the long-run average.

Design patterns for harvesting systems:

- **Energy-aware scheduling:** choose task rate and quality (sampling rate, transmit power, payload size) from the current stored energy and the harvest estimate.
- **Wait for enough energy:** start an expensive operation only when the storage voltage exceeds a threshold that guarantees completion, using a supervisor IC or a comparator wake-up.
- **Checkpointing for intermittent execution:** when power can vanish mid-computation, save progress to non-volatile memory (FRAM is well suited because of fast, low-energy, high-endurance writes), and make every checkpoint commit atomic so a power loss cannot leave half-written state.
- **Maximum power point tracking:** some harvesters need their operating point tuned by the converter, which is often handled by a dedicated power management IC rather than MCU firmware.

### Power and Timing in Safety-Relevant CPS

- **Do not let power management weaken the safety function.** Sleep states must never disable a watchdog, a monitor channel, or an interlock input that the safety argument relies on. Check which peripherals and clocks stay alive in each state.
- **Independent watchdog behavior in sleep** varies: some devices freeze it in low-power modes, others keep running, and some allow configuration. A watchdog that halts during sleep cannot detect a failure to wake. Use a wake-up timer with a bounded interval so the firmware can verify liveness, and confirm behavior on the target device.
- **Fail-safe outputs on power loss:** define actuator behavior when the MCU loses power or resets (pull-down resistors, normally closed valves, brake-on-power-loss), because the firmware will not run to do it.
- **Deterministic wake paths:** the code path from wake-up to restored operation must be bounded and tested, including the case of repeated wake-ups during restore.
- **Fault-injection tests:** test brown-out at every point of the sleep-entry, wake-up, and flash-write sequences.

### Power Management Across Heterogeneous Systems

Industry 4.0 gateways often combine an application processor running Linux with a microcontroller core or separate MCU for real-time control.

- **Linux power management** provides CPU idle states (cpuidle), frequency scaling (cpufreq), runtime PM for devices, and system suspend (suspend-to-RAM or suspend-to-idle). Embedded devices often rely on runtime PM and idle states rather than full suspend, because wake-up latency and peripheral resume reliability matter.
- **Coordinate with the real-time core:** define a protocol for requesting sleep, acknowledging readiness, and waking the peer, with timeouts on every handshake so a silent peer cannot hang the sequence.
- **Power sequencing:** rails must come up and go down in the order specified by the SoC and peripheral datasheets. A power management IC (PMIC) with a driver in firmware or the bootloader usually enforces this, and the sequence should be captured in code and in documentation.
- **Wake-on-LAN, wake-on-CAN, and wake-on-RS-485** let a sleeping device respond to bus traffic through transceivers with low-power listening modes, at the cost of added standby current and the need to filter unwanted wake-up frames.

### Measurement and Profiling

Power management cannot be tuned by reasoning alone, and estimates frequently miss the dominant consumer.

| Tool or method | Measures | Notes |
| --- | --- | --- |
| Source-measure unit or precision power analyzer | Current over a wide dynamic range | Needed to resolve both microamp sleep and milliamp active currents |
| Current-sense amplifier with oscilloscope | Current waveforms and event timing | Watch the burden voltage, which can disturb the target |
| Dedicated power profilers (for example, vendor evaluation-board profilers) | Energy per event, long captures | Correlate with GPIO markers |
| Shunt resistor and ADC | Low-cost monitoring | Limited dynamic range and accuracy |
| Firmware counters | Time spent per power state | Validates that the device reaches the intended states |
| Logic analyzer with GPIO markers | Timing of sleep entry, wake-up, and active phases | Correlate with current captures |

Practical guidance:

- **Measure with debug interfaces disconnected or configured for low power.** A connected debug probe, or debug logic kept alive in sleep, can add substantial current and hide the true sleep consumption. Some devices require specific settings to allow sleep with the debugger attached.
- **Mark phases with GPIO toggles** so the current trace can be annotated by phase and integrated per phase.
- **Measure at the battery terminals or supply input** to include regulator quiescent current and leakage of external components, not only the MCU.
- **Check for leakage paths:** floating inputs, pull-ups to a powered rail from an unpowered device, LED indicators, voltage divider loads, and level shifters.
- **Expect surprises.** A deep-sleep current far above the datasheet figure usually traces to a peripheral left enabled, a pin state, an active wake-source comparator, or the regulator's quiescent current rather than to the core.

**Example: time-in-state accounting**

```c
typedef struct {
    uint32_t enter_count;
    uint64_t total_us;
} pm_stat_t;

static pm_stat_t s_stats[PM_STATE_COUNT];
static uint32_t  s_t_enter_us;

void pm_stat_enter(pm_state_id_t s)    { s_t_enter_us = rtc_now_us(); s_stats[s].enter_count++; }
void pm_stat_exit(pm_state_id_t s)     { s_stats[s].total_us += (uint32_t)(rtc_now_us() - s_t_enter_us); }
```

Time in each state, combined with per-state current measurements, gives a software estimate of average current that can be compared with the bench measurement. A large mismatch indicates an unmodeled consumer.

### Wireless Duty Cycling

For many CPS nodes the radio is the largest consumer, so protocol configuration is a power management topic.

- **Duty cycle** $D_{radio} = t_{on}/T$ directly scales average radio current. Schedule transmit and receive windows, and batch data into fewer, larger transmissions, since each wake-up has a fixed overhead (oscillator startup, synchronization, connection setup).
- **Connection and advertising intervals** (for example in Bluetooth Low Energy) trade latency against energy: longer intervals reduce current and increase response delay. Slave latency lets a peripheral skip connection events when it has nothing to send.
- **Low-power wide-area options** (LoRaWAN, NB-IoT, LTE-M) provide sleep mechanisms with different latency and energy trade-offs, such as Class A operation in LoRaWAN or PSM and eDRX in cellular IoT, where the network negotiates timers. Available modes depend on the network and module.
- **Transmit power and data rate** change energy per bit: a higher data rate shortens airtime and often lowers energy per message, while higher transmit power increases current and range.
- **Time-slotted protocols** (for example TSCH in IEEE 802.15.4e and 6TiSCH) coordinate wake-ups across nodes to reduce idle listening, at the cost of requiring time synchronization.

Energy per message can be estimated as

$$E_{msg} = V \left( I_{startup} t_{startup} + I_{tx} t_{air} + I_{rx} t_{rx} \right) + E_{proc}$$

where $t_{air}$ depends on payload size, data rate, and protocol overhead. Report intervals chosen from this equation, together with the process dynamics the data must track, set the node's battery life.

### Power-Fail-Safe Data and Flash Considerations

Sleep transitions and brown-outs interact with non-volatile storage.

- **Never start a flash erase or long write as power is failing.** Erase times can be long relative to hold-up time.
- **Write critical state atomically:** use a two-copy scheme or a log with CRC, so an interrupted write leaves the previous valid record.
- **Limit write frequency:** flash endurance is finite, so avoid saving frequently changing values on every wake-up. Keep counters in retained RAM and write them out occasionally or on power-fail warning.
- **Use retention memory** (backup registers or retained SRAM, where available) for small pieces of state that must survive deep sleep without flash wear.
- **Flash supply sensitivity:** some devices restrict flash programming at low supply voltages, so the power-fail handler must check that the operation is permitted at the current voltage.

### Testing and Verification

| Test | What it verifies |
| --- | --- |
| Sleep-state coverage | Every state is entered, every wake source wakes the system, and the time-in-state counters match expectation |
| Wake-up latency measurement | Logic analyzer capture from the physical event to the first output response, across temperature and supply voltage |
| Latency-constraint tests | A registered constraint prevents entry to a state that would violate it |
| Wake-lock leak detection | Idle soak test in which any held wake lock is reported and the expected sleep current is reached |
| Brown-out injection | Supply ramped down at different rates, at every phase of sleep entry, wake, and flash write |
| Repeated cycling (soak) | Thousands of sleep and wake cycles, looking for resource leaks, clock drift, and peripheral lock-ups |
| Current regression in CI | Automated current measurement in a hardware-in-the-loop rig, with a failing threshold for regressions |
| Temperature extremes | Oscillator startup, leakage growth, and battery behavior at the ends of the specified range |
| Host-based policy tests | Governor, state machine, and battery policy logic tested against a fake power HAL and simulated time |

Because leakage and oscillator startup vary with temperature and part-to-part spread, a design that meets its energy budget at room temperature with one sample still needs margin. [Inference] A margin of at least 20 to 30 % on average current is a common engineering practice, but the right figure depends on the application and the confidence in the measurements.

### Security Considerations

- **Low-power states can bypass protections.** Verify that debug access, memory protection, and secure-world configuration are preserved or re-established on wake-up from each state, because a resume path that skips configuration steps can leave the device exposed.
- **Retained memory may expose secrets.** Clear or encrypt keys held in retention RAM if the device's threat model includes physical access, and know which memories are erased on reset versus retained.
- **Power-analysis side channels:** current and timing variations can leak information about cryptographic operations. Countermeasures are device- and algorithm-specific and go beyond the scope of basic power management.
- **Wake-up as an attack surface:** a wake source that triggers on unauthenticated input (radio, bus frames) enables battery-exhaustion attacks, so filter wake-ups in hardware where possible and rate-limit the work done on unauthenticated events.
- **Secure boot on every wake path:** a device that resets on wake-up from standby goes through the boot chain each time, which adds latency and energy that must be included in the budget.

### Anti-Patterns

| Anti-pattern | Problem | Remedy |
| --- | --- | --- |
| Polling loops and busy-wait delays | CPU runs at full power doing nothing | Use interrupts, timers, and events with sleep between them |
| Fixed periodic tick while idle | Thousands of unnecessary wake-ups per second | Tickless idle with a low-power timer |
| Entering deep sleep without checking break-even and latency | Wastes energy or misses deadlines | Governor using break-even time and latency constraints |
| Leaving peripherals or clocks enabled "just in case" | Constant background power | Reference-counted resources, enable on demand |
| Unreleased wake locks | Device never reaches deep sleep | Holder tracking, timeouts in development, soak tests |
| Floating or badly configured unused pins | Leakage and shoot-through current | Configure all pins to a defined state |
| Measuring with the debugger attached | Hides the true sleep current | Measure standalone, with debug in low-power configuration |
| Low-battery shutdown on an instantaneous voltage | False shutdowns during current bursts | Filtered, load-compensated measurement with hysteresis |
| Flash erase or long write in the power-fail handler | Corrupted data, incomplete shutdown | Pre-erased areas, bounded short writes, hold-up budget |
| Disabling the watchdog during sleep to "save power" | Loses detection of wake-up failure | Wake periodically and verify liveness, confirm watchdog behavior on the device |
| Assuming datasheet typical values | Field units draw more | Measure across samples, temperature, and supply voltage, then add margin |
| Changing clocks without updating dependent peripherals | Wrong baud rates, timer periods, ADC timing | Clock-change notification to drivers |
| Mixing policy and mechanism in one module | Unportable and untestable | Power manager (policy) over a power HAL (mechanism) |

### Design Workflow

```mermaid
flowchart TD
    A["Define energy budget: battery, harvest, lifetime target"] --> B["List activities, rates, deadlines, latency limits"]
    B --> C["Choose power states and wake sources for each idle condition"]
    C --> D["Compute break-even times and wake-up latency budgets"]
    D --> E["Design policy: state machine, governor, wake locks, battery and thermal rules"]
    E --> F["Implement power HAL and device suspend and resume"]
    F --> G["Instrument: GPIO markers, time-in-state counters"]
    G --> H["Measure current per phase on hardware"]
    H --> I{"Average current within budget and margin?"}
    I -- "No" --> J["Find dominant consumer: active phases, leakage, radio, wake-ups"]
    J --> E
    I -- "Yes" --> K["Test: brown-out injection, latency, soak, temperature"]
    K --> L["Add current regression check to CI"]
```

### Review Checklist

- The energy budget (battery capacity, derating, harvest rate, lifetime target) is written down and traceable to a measured average current.
- Every power state has a documented entry condition, retained resources, wake sources, exit latency, and break-even time.
- The tightest deadline that can occur during sleep is compared with the worst-case wake-up latency across temperature and voltage.
- Clocks, regulators, and peripherals are reference counted, and unused ones are off.
- Wake locks and latency constraints have owners, and a soak test confirms that none leak.
- Low-battery, brown-out, and thermal handling use filtered measurements with hysteresis, and the shutdown path fits within the hold-up energy.
- Actuators reach a safe state on reset, brown-out, and power loss without relying on firmware that may not be running.
- Watchdog and safety monitors remain effective in every low-power state that the safety argument allows.
- Non-volatile data is written atomically and with bounded time, and write frequency respects flash endurance.
- Debug, memory protection, and secure configuration are verified after wake-up from each state.
- Power measurements use a standalone target, cover both sleep and active ranges, and include margin for part-to-part and temperature variation.

**Conclusion**

Power management software is the layer that turns a hardware's power capabilities into a controlled energy budget without sacrificing the timing and safety obligations of a CPS. Its core elements are an explicit power state model, a governor that chooses states using break-even time and latency constraints, tickless idle integrated with the RTOS, reference-counted clocks and peripherals, battery, brown-out, and thermal policy, and energy-aware design for harvesting and wireless duty cycling. Because the dominant consumers are frequently not the ones expected, measurement on real hardware, with instrumentation in firmware and current regression in continuous integration, is essential. Specific states, registers, current figures, and RTOS interfaces differ by platform and version, so verify them against the relevant reference manuals and datasheets.

**Related Topics**

- Low-power MCU architectures: power domains, retention SRAM, autonomous peripherals, and sensor controllers
- RTOS tickless operation and power frameworks (FreeRTOS, Zephyr PM subsystem, and commercial kernels)
- Linux power management: cpuidle, cpufreq, runtime PM, and suspend modes
- Battery technology, charging algorithms, fuel gauging, and battery protection circuits
- Energy harvesting, MPPT, and intermittent computing with non-volatile processors
- Low-power wireless protocols: BLE, IEEE 802.15.4 and 6TiSCH, LoRaWAN, NB-IoT, and LTE-M power behavior
- Power sequencing and PMIC programming for multi-rail SoCs
- Power profiling and measurement methodology, including sub-microamp current measurement
- Thermal management and derating in industrial environments
- Functional safety of power supply monitoring: voltage supervisors, brown-out detection, and safe torque off
- Secure low-power design: wake-up authentication, retained-key protection, and side-channel resistance
- Real-time scheduling under power constraints: DVFS with deadline guarantees
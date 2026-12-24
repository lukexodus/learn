## Low Power Design


### Scope and Architectural Role

Battery-powered and energy-constrained robots (mobile platforms, drones, wearable exoskeletons, field sensor nodes, remote actuators) are limited by *energy*, not by peak power. Low power design is the discipline of minimizing the energy consumed per unit of useful work while still meeting latency, safety, and reliability requirements. In firmware, it spans hardware selection, clock and voltage management, peripheral gating, sleep-state architecture, interrupt- and DMA-driven operation, radio duty cycling, and measurement.

**Key Points**

- The goal is to minimize **energy per task**, not instantaneous current. A faster clock that finishes sooner and then sleeps can use less total energy than a slow clock that runs longer ("race to sleep"), but this depends on the device's static-power and wake-up costs and must be measured.
- Average power is dominated by **duty cycle**: for most sensing and communication nodes, the sleep current and the wake-up overhead matter more than the active current.
- Low power is an *architectural* property. It requires event-driven firmware (no polling, no busy-waiting), autonomous peripherals (timers, DMA, comparators that work without the CPU), and an RTOS or scheduler that knows when it may sleep.
- Every sleep state trades **wake-up latency, retained state, and available wake sources** against current. The correct state is the deepest one whose latency and retention still satisfy the deadline.
- In robotics, low power modes must never compromise safety: the safety path (e-stop, brake engagement, fault detection) must remain functional, or the system must be in a state where it is inherently safe, in every power mode.
- Current figures, register names, and mode semantics are device-specific. Verify against the target's datasheet and reference manual, and always measure on the real board.

### Foundational Concepts

- **Dynamic power:** power consumed when transistors switch. Proportional to switching activity, capacitance, supply voltage squared, and clock frequency.
- **Static (leakage) power:** power consumed even when nothing switches. Grows with temperature and with smaller process geometries, and is reduced by power gating and lower voltage.
- **Active mode / Run mode:** the CPU executes instructions.
- **Sleep (idle) mode:** CPU clock stopped, peripherals and RAM retained and running as configured. Fast wake-up.
- **Deep sleep / Stop mode:** most clocks stopped, SRAM and registers retained, selected wake sources active.
- **Standby / Shutdown / Hibernate:** most or all of the core powered down, with limited or no RAM retention. Wake-up behaves like a (partial) reset.
- **Wake source:** an event that returns the device to run mode (RTC alarm, low-power timer, GPIO edge, comparator, communication peripheral address match, watchdog).
- **Retention:** SRAM or register contents preserved across a low-power state.
- **Duty cycle:** fraction of time spent in the active state, $D = t_{active}/T$.
- **Race to sleep:** finish work at high speed, then enter the deepest suitable sleep state.
- **Tickless idle:** an RTOS suppresses its periodic tick while idle so the device can stay asleep.
- **DVFS (dynamic voltage and frequency scaling):** adjusting clock and core voltage together to match workload.
- **Power domain:** a region of the chip with independently controllable supply or clock.

### Power and Energy Fundamentals

#### CMOS Power Model

$$P_{dyn} = \alpha \, C_{eff} \, V_{DD}^{2} \, f$$



$$P_{total} = P_{dyn} + P_{static} = \alpha \, C_{eff} \, V_{DD}^{2} \, f + V_{DD} \, I_{leak}$$

where $\alpha$ is the switching activity factor, $C_{eff}$ the effective switched capacitance, $V_{DD}$ the supply voltage, $f$ the clock frequency, and $I_{leak}$ the leakage current. Consequences:

1. Lowering $V_{DD}$ yields a *quadratic* reduction in dynamic power, which is why DVFS and low-voltage run modes are effective (the minimum voltage is bounded by the maximum frequency the silicon supports at that voltage).
2. Lowering $f$ reduces power linearly but extends execution time. Energy for a fixed computation of $N$ cycles is:

$$E_{dyn} = P_{dyn} \cdot t = \alpha \, C_{eff} \, V_{DD}^{2} \, f \cdot \frac{N}{f} = \alpha \, C_{eff} \, V_{DD}^{2} \, N$$

so dynamic energy per task is independent of frequency at fixed voltage. The benefit of running faster comes from reducing the time over which static power and the always-on system (regulators, memory, radio) are paid.

#### Energy, Duty Cycle, and Average Current

For a device alternating between an active phase and a sleep phase with period $T$:

$$I_{avg} = \frac{I_{active} \, t_{active} + I_{sleep} \, (T - t_{active}) + Q_{wake}/1}{T}$$

where $Q_{wake}$ is the *extra charge* consumed by each wake-up transition (clock settling, regulator ramp, flash wake, peripheral re-initialization, radio calibration). A more practical form combines all transitions:

$$I_{avg} = \frac{\sum_{k} I_k \, t_k + \sum_{j} Q_{trans,j}}{T}$$

Battery lifetime estimate for capacity $C_{bat}$ (mAh), usable fraction $\eta_{use}$ (accounting for cutoff voltage, temperature, and aging), and average current $I_{avg}$ (mA):

$$t_{life} \approx \frac{C_{bat} \, \eta_{use}}{I_{avg}} \ \text{hours}$$

**Example (illustrative numbers, not measurements):** a sensor node wakes once per second for 4 ms at 8 mA, with 3 µA sleep current and 15 µC wake overhead per cycle.

$$I_{avg} = \frac{(8\ \text{mA})(0.004\ \text{s}) + (0.003\ \text{mA})(0.996\ \text{s}) + 0.015\ \text{mC}}{1\ \text{s}} = 0.032 + 0.00299 + 0.015 \approx 0.050\ \text{mA}$$

With a 2000 mAh cell and $\eta_{use} = 0.8$, $t_{life} \approx 2000 \times 0.8 / 0.050 = 32000$ h ($\approx 3.7$ years). In this example the wake overhead is nearly a third of the budget, which is why avoiding unnecessary wake-ups matters more than shaving microamps from sleep current. Note that self-discharge, battery shelf life, and regulator quiescent current set a practical ceiling that the formula above does not include.

#### Break-Even Time for Sleep States

A deeper sleep state is only beneficial if the device stays in it long enough to repay the entry and exit energy. For states with sleep power $P_s$, idle power $P_i$ (the shallower alternative), and transition energy $E_{tr}$:

$$t_{break-even} = \frac{E_{tr}}{P_i - P_s}$$

If the expected idle interval is shorter than $t_{break-even}$, the deeper state *costs* energy. RTOS tickless-idle implementations use a minimum idle threshold for this reason.

#### Energy Per Operation

Use **energy per task** (µJ per sensor read, per control cycle, per transmitted packet) as the engineering metric. Convert measured power traces to energy by integration:

$$E = \int_{0}^{T} V(t) \, I(t) \, dt \approx V_{DD} \sum_{n} I_n \, \Delta t$$

### Power Management Architecture

```mermaid
flowchart TD
    subgraph SRC["Energy Source"]
        BAT["Battery / supercap / harvester"]
        REG["Regulators: buck, LDO, load switches"]
    end
    subgraph MCU["Microcontroller"]
        CORE["CPU core"]
        CLK["Clock tree: HSE/HSI/LSE/LSI, PLL, gating"]
        PD["Power domains / retention RAM"]
        AON["Always-on: RTC, LP timer, wake logic"]
        PER["Peripherals: ADC, DMA, comms, timers"]
    end
    subgraph SW["Firmware Power Manager"]
        POL["Policy: select deepest allowed state"]
        LOCK["Constraint registry: peripheral/latency locks"]
        TL["Tickless idle / next-event calculation"]
    end
    subgraph EXT["External Loads"]
        SEN["Sensors"]
        RAD["Radio"]
        ACT["Actuators / drivers"]
    end
    BAT --> REG --> MCU
    REG --> EXT
    SW --> CLK
    SW --> PD
    SW --> PER
    SW -- "load switch enables" --> EXT
    AON -- "wake event" --> SW
    EXT -- "interrupt / data-ready" --> AON
```

Principal layers:

1. **Hardware power tree:** battery, regulator topology, and switchable rails determine floor consumption. The best firmware cannot compensate for a regulator with 100 µA of quiescent current in a 5 µA design.
2. **Power manager (firmware service):** a single module owns sleep decisions. Drivers and tasks register *constraints* ("UART transfer in progress: no deep sleep," "need wake-up latency under 1 ms") and the manager selects the deepest state permitted by all constraints.
3. **Peripheral drivers:** expose enable/disable and clock-gating interfaces and declare their low-power requirements.
4. **Scheduler integration:** the RTOS idle hook (or super-loop) calls the power manager when there is no ready work.

### Hardware Power Tree Design

| Element | Low-power consideration |
| --- | --- |
| **Regulator type** | Switching (buck) regulators are efficient at moderate-to-high load but may have higher quiescent current and lower light-load efficiency unless they offer a burst or pulse-skipping mode. LDOs have simple operation and low noise, with efficiency equal to $V_{out}/V_{in}$ in the linear region, so they waste power when the input is much higher than the output |
| **Quiescent current ($I_Q$)** | Dominant at sleep. Select regulators with $I_Q$ in the low-µA or sub-µA range for always-on rails |
| **Load switches** | Cut power to sensors, radios, and drivers entirely during sleep. Account for inrush, rail settling time, and re-initialization energy after power restore |
| **Rail partitioning** | Group loads by usage pattern so entire rails can be disabled |
| **Battery chemistry and voltage** | Cell voltage curve, internal resistance (voltage sag at high pulse current), and temperature affect usable capacity. Brownout thresholds should be set with transmit and motor-start sag in mind |
| **Pull-ups and dividers** | Static current through resistive dividers and pull-ups can exceed MCU sleep current. Use high-value resistors, switched dividers, or FET-gated measurement paths |
| **LEDs and indicators** | Duty-cycle or disable in low-power modes |
| **Leakage in external devices** | Sensors, level shifters, and flash chips have their own standby currents. Check datasheets and use their shutdown modes |
| **I/O pin states** | Floating inputs can draw current from shoot-through. Configure unused pins as analog or driven outputs per the vendor's recommendation, and avoid pins that drive current into powered-down external devices (back-powering through ESD diodes) |

Linear regulator efficiency and dissipation, for input $V_{in}$, output $V_{out}$, and load current $I_{L}$:

$$\eta_{LDO} \approx \frac{V_{out}}{V_{in}}, \qquad P_{diss} = (V_{in} - V_{out}) \, I_{L}$$

### MCU Power Modes

Typical modes (naming differs by vendor, and the table is a conceptual guide):

| Mode class | CPU | Clocks | RAM | Wake sources | Wake latency | Typical use |
| --- | --- | --- | --- | --- | --- | --- |
| **Run (high-performance)** | Running | Full speed, PLL | Retained | n/a | n/a | Computation bursts |
| **Run (low-power / reduced frequency)** | Running | Reduced frequency and voltage | Retained | n/a | n/a | Light workloads, communications at low rate |
| **Sleep / Idle (WFI/WFE)** | Halted | CPU clock off, peripheral clocks on | Retained | Any enabled interrupt | Microsecond-scale or less | Waiting between events at short intervals |
| **Deep sleep / Stop** | Halted | Main oscillators and PLL off, low-speed clock optionally on | Retained | RTC, LP timer, GPIO/EXTI, some comms | Tens to hundreds of µs (oscillator restart dominates) | Periodic wake with state preserved |
| **Standby** | Off | Nearly all off | Partial or none (some devices keep a small retention RAM) | RTC, wake pins, watchdog | Roughly a reset sequence (hundreds of µs to ms) | Long idle, state in backup registers |
| **Shutdown / Hibernate** | Off | Off | None | Wake pin, possibly RTC | Full boot | Storage or ship mode |

On Cortex-M, the architecture provides `WFI` (wait for interrupt) and `WFE` (wait for event) instructions, and `SCB->SCR` bits (`SLEEPDEEP`, `SLEEPONEXIT`, `SEVONPEND`) select the sleep depth. The mapping from `SLEEPDEEP` to a specific vendor mode is device-specific and is typically completed by vendor power-control registers.

```c
/* Cortex-M: enter sleep (illustrative; deep-sleep mapping is vendor-specific) */
static inline void cpu_sleep(void)
{
    SCB->SCR &= ~SCB_SCR_SLEEPDEEP_Msk;     /* shallow sleep */
    __DSB();
    __WFI();
    __ISB();
}

static inline void cpu_deep_sleep(void)
{
    SCB->SCR |= SCB_SCR_SLEEPDEEP_Msk;      /* deep sleep; vendor PWR registers select Stop/Standby */
    __DSB();
    __WFI();
    SCB->SCR &= ~SCB_SCR_SLEEPDEEP_Msk;     /* restore for next call */
    __ISB();
}
```

**Pitfall on wake from deep sleep:** the clock tree typically restarts from a default fast internal oscillator. The firmware must re-enable the PLL and external oscillator (if required), reconfigure flash wait states for the new frequency, and restore any peripheral state that was lost, *before* resuming timing-sensitive operation.

### Clock, Voltage, and Frequency Management

| Technique | Mechanism | Notes |
| --- | --- | --- |
| **Clock gating** | Enable only the clocks of peripherals in use | Disabled peripherals lose register access. Reconfigure after re-enable where state is not retained |
| **Frequency scaling** | Choose the lowest frequency that meets the deadline, or race to sleep, based on measured energy | Flash wait states, peripheral timing, and USB or radio clocking constrain the options |
| **Voltage scaling (DVFS, voltage range selection)** | Lower core voltage at lower frequency | Switching between ranges has ordering rules (raise voltage before raising frequency, lower frequency before lowering voltage) and settling time |
| **Oscillator choice** | Low-speed crystal (32.768 kHz) for RTC and wake timing, internal RC for fast start, crystal for accuracy | Crystal start-up time and energy matter for short duty cycles. Internal RC trades accuracy for wake speed |
| **PLL usage** | Disable the PLL in low-activity phases | PLL lock time adds to wake latency |
| **Multi-core / heterogeneous** | Small low-power core handles sensing and wake logic, large core wakes for heavy compute | Typical in modern IoT and robotics SoCs. Define inter-core protocols and shared-memory ownership |
| **Memory power** | Retain only needed SRAM banks, put unused banks in power-down | Retention current scales with retained size on many devices |
| **Flash power** | Execute from flash with cache, or shut down flash during sleep (device option), and use prefetch carefully | Flash wake time contributes to latency |

Ordering rule for scaling (for voltage $V$ and frequency $f$ with required $V_{min}(f)$):

- Increase: raise $V$ → wait for regulator ready → raise $f$
- Decrease: lower $f$ → lower $V$

Violating this order can cause timing failures and undefined behavior.

```c
/* Illustrative clock scaling sequence (names are placeholders for vendor-specific operations) */
void set_performance(perf_level_t lvl)
{
    if (lvl == PERF_HIGH) {
        pwr_set_voltage_range(VRANGE_HIGH);   /* raise voltage first */
        pwr_wait_vos_ready();
        flash_set_wait_states(WS_HIGH);       /* more wait states before raising f */
        clock_switch_to_pll_hz(80000000U);
    } else {
        clock_switch_to_hsi_hz(4000000U);     /* lower frequency first */
        flash_set_wait_states(WS_LOW);
        pwr_set_voltage_range(VRANGE_LOW);    /* then lower voltage */
    }
    time_base_reconfigure(clock_get_hz());    /* keep RTOS tick, UART baud, timers consistent */
}
```

After any frequency change, recompute dependent timings: baud-rate dividers, SysTick reload, timer prescalers, ADC sampling times, and PWM periods.

### Firmware Architecture for Low Power

#### Event-Driven Design

The most effective software technique is eliminating the need for the CPU to be awake except when there is work.

| Anti-pattern | Low-power replacement |
| --- | --- |
| Polling a flag in a loop | Interrupt or event wake plus sleep |
| `delay_ms()` busy-wait | Timer interrupt with sleep, or an RTOS blocking delay |
| Periodic 1 kHz tick when idle | Tickless idle, wake only at the next scheduled event |
| CPU copies data byte by byte | DMA transfers with a completion interrupt |
| CPU samples ADC at a fixed rate | Timer-triggered ADC and DMA into a buffer, with a wake only per block |
| Software debounce loop | Hardware input filter and a single edge interrupt |
| Polling a sensor at a high rate for a rare event | Sensor internal threshold or motion-detect interrupt wakes the MCU |
| Keeping the radio in receive mode | Scheduled receive windows (duty cycling) |

#### Sleep-on-Exit and Run-to-Completion

Interrupt-driven designs can use `SLEEPONEXIT` so that returning from the final ISR automatically re-enters sleep without executing main-loop code, reducing wake overhead. Event-driven active objects (see state-machine and RTOS patterns) naturally support this: the idle context calls the power manager whenever all event queues are empty.

```c
/* Super-loop event-driven skeleton */
volatile uint32_t g_events;               /* bitmask set by ISRs */

int main(void)
{
    system_init();
    for (;;) {
        uint32_t ev;
        __disable_irq();
        ev = g_events;
        g_events = 0U;
        if (ev == 0U) {
            power_enter_idle();           /* WFI executed with interrupts masked; pending IRQ still wakes the core */
        }
        __enable_irq();
        if (ev & EV_SENSOR)  handle_sensor();
        if (ev & EV_COMMS)   handle_comms();
        if (ev & EV_TIMER)   handle_timer();
    }
}
```

The check-then-sleep sequence runs with interrupts masked so that an interrupt arriving *between* "no work" and `WFI` is not lost. On Cortex-M, `WFI` wakes on a pending enabled interrupt even while `PRIMASK` is set, and the ISR then executes after interrupts are re-enabled. This is the standard race-free idiom, but verify the behavior on the target core.

#### RTOS Tickless Idle

A periodic tick prevents deep sleep. Tickless idle programs a low-power timer for the next scheduled event and stops the tick.

```c
/* FreeRTOS tickless idle configuration (illustrative; verify option names for the kernel version) */
#define configUSE_TICKLESS_IDLE                    2   /* 2 = application-provided port hook (custom) */
#define configEXPECTED_IDLE_TIME_BEFORE_SLEEP      5   /* minimum idle ticks to justify sleeping (break-even) */

void vPortSuppressTicksAndSleep(TickType_t xExpectedIdleTime)
{
    uint32_t sleep_us = (uint32_t)xExpectedIdleTime * (1000000UL / configTICK_RATE_HZ);

    __disable_irq();
    if (eTaskConfirmSleepModeStatus() == eAbortSleep) { __enable_irq(); return; }

    lptim_arm_wakeup_us(sleep_us);        /* low-power timer on the 32 kHz clock */
    power_manager_enter_deepest_allowed(sleep_us);

    uint32_t slept_us = lptim_elapsed_us();
    __enable_irq();
    vTaskStepTick((TickType_t)(slept_us / (1000000UL / configTICK_RATE_HZ)));  /* correct kernel time */
}
```

The kernel's notion of time must be corrected after sleep (`vTaskStepTick`), and wake-up latency must be subtracted from the programmed sleep time so tasks are not late. Zephyr provides power management and tickless kernel options configured through Kconfig, and its power-management subsystem selects states through a policy that considers the next scheduled event [verify against the installed Zephyr version].

#### Power Manager with Constraint Locks

```c
typedef enum { PM_RUN = 0, PM_SLEEP, PM_STOP, PM_STANDBY, PM_STATE_COUNT } pm_state_t;

static volatile uint8_t pm_block_count[PM_STATE_COUNT];   /* locks that forbid a state or deeper */

void pm_block(pm_state_t deepest_forbidden)   { atomic_inc_u8(&pm_block_count[deepest_forbidden]); }
void pm_unblock(pm_state_t deepest_forbidden) { atomic_dec_u8(&pm_block_count[deepest_forbidden]); }

static pm_state_t pm_deepest_allowed(uint32_t idle_us)
{
    if (pm_block_count[PM_SLEEP] != 0U)                     return PM_RUN;     /* some driver forbids any sleep */
    if (pm_block_count[PM_STOP]  != 0U || idle_us < STOP_BREAK_EVEN_US)    return PM_SLEEP;
    if (pm_block_count[PM_STANDBY] != 0U || idle_us < STANDBY_BREAK_EVEN_US) return PM_STOP;
    return PM_STANDBY;
}

/* Driver usage: UART transmit in DMA must keep clocks running */
void uart_tx_start(const uint8_t *buf, size_t n)
{
    pm_block(PM_STOP);          /* stop mode would halt the UART clock */
    dma_uart_tx(buf, n);
}
void uart_tx_done_isr(void) { pm_unblock(PM_STOP); }
```

Locks are the standard defense against the classic bug where the system sleeps in the middle of a peripheral transaction. Use counters (not booleans) so that independent drivers can hold locks concurrently.

#### Saving and Restoring State Across Sleep

| State | Retained in Stop? | Retained in Standby? | Strategy |
| --- | --- | --- | --- |
| CPU registers, SRAM | Usually yes | Usually no (device-dependent) | Stack and globals are preserved in Stop. After Standby, treat wake as reset |
| Peripheral registers | Often retained but device-specific | Lost | Save a shadow copy in RAM or backup registers, and reinitialize |
| Backup/RTC registers, retention RAM | Yes | Yes (powered by backup domain, device-dependent) | Store minimal state (mode, counters, last-known position) |
| External components | Depends on rail control | Depends | Re-initialize after power restore. Use bring-up timing from datasheets |
| Time of day | Yes via RTC | Yes via RTC (with backup supply) | Use RTC as the long-term time base |

After standby wake, the firmware's startup path should check the reset/wake-source flags to distinguish power-on reset from standby wake, then restore state from backup storage. Validate stored state with a CRC and a version field, and fall back to safe defaults if invalid.

### Peripheral-Level Techniques

| Peripheral | Low-power technique |
| --- | --- |
| **ADC** | Power down between conversions, use a hardware trigger plus DMA, lower resolution or sample rate where acceptable, use oversampling in hardware, use an analog watchdog or comparator to wake only on threshold crossing |
| **DMA** | Move data without CPU wake-ups, batch transfers, wake only at half or complete. Verify the DMA can run in the chosen sleep mode (it often cannot in deep Stop on many devices) |
| **UART** | Use a low-power UART (clocked from the 32 kHz oscillator) if available. Wake on start bit or address match. Keep baud rates compatible with the low-speed clock |
| **SPI / I²C** | Use the lowest practical clock that still meets throughput. Enable only during transactions. Choose I²C pull-up values mindful of static current ($I = V_{DD}/R_{pull}$ while the line is low) |
| **Timers** | Use low-power timers (LPTIM, RTC wake-up) for scheduling in deep sleep. Use hardware capture and compare to avoid CPU timestamping |
| **GPIO** | Set unused pins to analog or a defined level. Avoid floating inputs. Prefer edge interrupts over level interrupts that stay asserted |
| **Comparators / analog front-end** | Autonomous threshold detection wakes the core only on events |
| **Watchdog** | Independent watchdog usually runs from a low-speed oscillator. Keep it consistent with sleep periods (the refresh interval must exceed the longest sleep, or wake periodically to refresh). Some devices let the watchdog be paused in debug or sleep modes, which must not be relied upon in production |
| **Radio (BLE, LoRa, Wi-Fi, 802.15.4)** | Dominant consumer on most connected nodes (see radio section) |
| **Display and LEDs** | Dim, duty-cycle, or disable in low-power states |
| **Flash and external memory** | Use deep power-down commands for SPI flash (with wake-up delay), batch writes, avoid frequent erase cycles |
| **Sensors** | Use built-in low-power or wake-on-motion modes, FIFO batching with watermark interrupts, lower output data rates, and one-shot conversions |

**Sensor FIFO batching example:** instead of waking at 400 Hz for each IMU sample, configure the sensor's FIFO to buffer samples and interrupt the MCU every 32 samples (about 80 ms at 400 Hz). The MCU wakes at 12.5 Hz instead of 400 Hz, reads the burst in one transaction, and returns to sleep. The wake rate falls by the batching factor, so wake overhead $Q_{wake}$ per sample falls proportionally.

### Timer-Triggered ADC with DMA While the CPU Sleeps

```c
/* Illustrative: LPTIM triggers ADC, DMA fills a buffer, CPU wakes once per block.
   Peripheral names and low-power DMA support are device-specific; verify in the reference manual. */
#define BLOCK_SAMPLES 64U
static uint16_t adc_block[BLOCK_SAMPLES];
volatile bool block_ready;

void sampling_start(void)
{
    pm_block(PM_STOP);                         /* if DMA/ADC cannot run in Stop on this device */
    adc_dma_start_circular(adc_block, BLOCK_SAMPLES, TRIG_LPTIM1);
    lptim_start_periodic_hz(1000U);            /* 1 kHz sample trigger */
}

void DMA_TC_IRQHandler(void)                   /* once per BLOCK_SAMPLES samples */
{
    dma_clear_tc_flag();
    block_ready = true;                        /* wake the main context */
}
```

The CPU wakes about $1000/64 \approx 15.6$ times per second rather than 1000 times per second. If the chosen device supports DMA and the ADC in a deeper low-power mode, the `pm_block` can be relaxed and the CPU sleeps through the sampling interval; verify support and measure.

### Duty Cycling Sensors and Communication

#### Radio Energy Model

For a transmission of $L$ bits at bit rate $R_b$ with transmit current $I_{tx}$ and supply $V$:

$$E_{tx} = V \, I_{tx} \, \frac{L}{R_b} + E_{startup} + E_{overhead}$$

where $E_{startup}$ covers oscillator and synthesizer settling, calibration, and any listen-before-talk or handshake cost. For short payloads, protocol overhead and radio start-up often dominate. Consequences:

1. **Batch data** into fewer, larger transmissions when latency allows, to amortize startup and header overhead.
2. **Shorten the on-air time** with compact encodings (binary, delta, quantized values) and appropriate data rates (a higher rate shortens airtime but needs more link margin and typically more receive current).
3. **Minimize receive time.** Receive current is comparable to or higher than transmit current on many radios, and idle listening is a common energy sink. Use scheduled wake windows, wake-on-radio or low-power listening, or connection intervals with slave latency (BLE).
4. **Tune protocol parameters:** BLE advertising interval and connection interval, Wi-Fi power-save modes (DTIM interval), LoRaWAN class A operation (receive windows only after an uplink), Thread sleepy end devices, and Zigbee end-device poll intervals each trade latency for energy.

Illustrative comparison of how a connection or advertising interval affects average current, using $I_{avg} \approx I_{sleep} + (E_{event}/V)/T_{interval}$ (event energy and numbers are example inputs only):

| Interval | Event charge (µC) | Average current contribution |
| --- | --- | --- |
| 100 ms | 20 | 200 µA |
| 1 s | 20 | 20 µA |
| 10 s | 20 | 2 µA |

Lengthening the interval by $10\times$ reduces the contribution by $10\times$. Choose the longest interval that meets the application's latency requirement, and confirm the radio stack's real per-event charge by measurement.

### Power Budgeting Workflow

1. **Define the mission profile:** operating modes (idle, sensing, communicating, moving), their durations, and their fraction of time.
2. **Characterize each mode's current** from datasheets as a first estimate, then replace with measurements.
3. **Compute $I_{avg}$ and $t_{life}$** with margins for temperature, battery aging, and sag.
4. **Identify the dominant consumers** (usually the highest product of current × time) and attack those first.
5. **Set a power budget per subsystem** and enforce it with tests and CI-level power regression checks where possible.
6. **Iterate with measurement** after each change.

| Mode (example robot sensor node) | Current | Time fraction | Contribution |
| --- | --- | --- | --- |
| Deep sleep | 4 µA | 0.9890 | 3.96 µA |
| Wake + sensor read | 3 mA | 0.0080 | 24 µA |
| Radio TX burst | 18 mA | 0.0010 | 18 µA |
| Radio RX window | 12 mA | 0.0020 | 24 µA |
| **Average** |  | 1.0000 | **≈ 70 µA** |

The table values are illustrative inputs, not measured results. In this example, wake and read, TX, and RX contribute comparably, so optimizing sleep current alone would yield little improvement.

### Measurement and Profiling

Power must be measured, not assumed. Datasheet values are typical conditions, and real systems differ because of pin states, peripherals left enabled, temperature, and external components.

| Technique | Resolution / use | Notes |
| --- | --- | --- |
| **Multimeter in series** | Average current in steady states | Burden voltage and autoranging transients distort pulsed loads |
| **Shunt resistor + oscilloscope** | Transient current profiles | Choose the shunt to balance voltage drop and signal level |
| **Source-measure unit (SMU)** | Wide dynamic range, nA to A, with fast sampling | Suited to sleep-to-active transitions |
| **Dedicated power analyzers / profilers** (for example Nordic PPK2, Joulescope, and similar) | Current profile with integrated charge and energy over time | Verify specifications and supported ranges for the tool in use |
| **Coulomb counter / fuel gauge IC** | In-system average and cumulative consumption | Limited bandwidth and resolution at the lowest currents |
| **Logic analyzer with GPIO markers** | Correlate firmware events with current traces | Toggle a pin at state changes to align firmware activity with the power trace |
| **On-chip energy monitors** | Some SoCs include energy-aware debug or monitoring blocks | Availability is device-specific |

Practical considerations:

- **Isolate the debugger:** SWD/JTAG probes can power parts of the system or keep the device out of deep sleep (some devices keep debug clocks running when a debugger is attached). Measure with the debug connection removed or configured for low-power debug.
- **Measure the whole system,** including regulators, sensors, and pull-ups, not only the MCU supply pin.
- **Capture long enough** to include rare events (retries, radio re-association, flash writes).
- **Check temperature dependence:** leakage rises with temperature.
- **Automate regression:** record energy per scenario and fail the build when a change increases it beyond a threshold.

**Example: integrate a captured current trace to energy and average current (host-side script)**

```python
import numpy as np

def energy_and_avg(t_s, i_a, v_supply):
    """t_s: timestamps (s), i_a: current samples (A), v_supply: volts."""
    dt = np.diff(t_s)
    charge = np.sum(0.5 * (i_a[1:] + i_a[:-1]) * dt)      # coulombs (trapezoidal)
    energy = v_supply * charge                             # joules
    avg_current = charge / (t_s[-1] - t_s[0])              # amperes
    return energy, avg_current
```

### Low Power in Robotics and Safety-Critical Contexts

| Concern | Guidance |
| --- | --- |
| **Safety path remains functional** | E-stop sensing, brake control, and fault detection must work in every mode, either by staying powered (always-on domain) or by designing the unpowered state to be safe (brakes engaged by default, drivers disabled by hardware pull-downs) |
| **Actuator power domains** | Motor drivers and gate drivers draw significant quiescent current. Disable them via enable pins and power switches when idle, and confirm that disabling leaves the mechanism in a safe state (brake holds load, no free-fall of a vertical axis) |
| **Wake latency vs. response time** | A safety reaction that must occur within a deadline cannot depend on a wake sequence slower than that deadline. Keep hardware-level detection (comparators, break inputs) active, with firmware waking only for reporting and recovery |
| **Watchdog behavior in sleep** | Ensure the watchdog configuration is consistent with the longest sleep interval and that wake-and-refresh logic is supervised. A watchdog stopped in sleep is a safety gap |
| **State retention integrity** | Verify retained RAM or backup registers (CRC, redundancy) after wake, since low-voltage retention can corrupt data |
| **Brownout behavior** | Radio transmission and motor start cause supply sag. Set brownout thresholds and bulk capacitance so the MCU does not reset under peak load, and design the response to brownout (orderly safe stop) |
| **Battery protection** | Monitor state of charge, enforce low-battery behavior (reduce functionality, safe stop, then shutdown), and protect against deep discharge that damages cells. A low-battery shutdown must itself leave the robot in a safe state |
| **Thermal interaction** | Lower power reduces heat, but aggressive duty cycling can induce thermal cycling. Monitor temperature-dependent leakage in enclosed designs |
| **Mode-transition testing** | Test every transition (including abort paths: wake interrupted during entry, power fault during wake) and verify that no transition leaves outputs undefined |
| **Functional safety** | Low-power logic that participates in safety functions (wake supervision, power sequencing) falls within the scope of safety analysis, and diagnostics should be defined for it (IEC 61508 and ISO 13849 contexts). Specific obligations depend on the product and jurisdiction |

#### Robot Power-State Machine

```mermaid
stateDiagram-v2
    [*] --> Boot
    Boot --> Standby_Safe: self_test_ok
    Standby_Safe --> Armed: enable_cmd [battery_ok, estop_clear]
    Armed --> Active: motion_cmd
    Active --> Armed: motion_done
    Armed --> Idle_Low_Power: inactivity_timeout
    Idle_Low_Power --> Armed: wake_event (comms / sensor / button)
    Idle_Low_Power --> Standby_Safe: long_inactivity
    Standby_Safe --> Shutdown: low_battery_critical
    Active --> Standby_Safe: estop / fault
    Shutdown --> Boot: charger_connected / wake_pin
```

In `Standby_Safe` and `Idle_Low_Power`, actuators are de-energized and brakes engaged by default. The always-on domain monitors e-stop, battery voltage, and wake sources. The `Armed` state keeps drivers powered at zero command for fast response, and its power cost must be budgeted explicitly.

### Software Techniques for Reducing Active Energy

| Technique | Effect | Caution |
| --- | --- | --- |
| **Compiler optimization (`-Os`/`-O2`)** | Fewer instructions and cycles | Re-measure, since optimization changes timing and flash access patterns |
| **Algorithmic efficiency** | Fewer cycles per result (for example integer or fixed-point math on cores without an FPU) | Verify numerical accuracy and overflow behavior |
| **Use hardware accelerators** | CRC, AES, hash, DSP/MAC instructions, and FPU are far more energy-efficient than software loops | Confirm accelerator availability in the chosen power mode |
| **Execute from RAM or cache vs flash** | Flash reads consume more energy per access on many devices, but RAM retention and size may cost more | Measure for the specific part |
| **Data locality and minimize memory traffic** | Fewer accesses to energy-expensive memories | Memory power differs by type and device |
| **Lower sample and control rates where the plant allows** | Fewer wake-ups and computations | Verify stability margins and sensor aliasing limits |
| **Event-triggered (not time-triggered) sampling and control** | Update only when the signal changes by a threshold | Requires analysis of stability and worst-case latency |
| **Batching and coalescing wake-ups** | Align multiple periodic tasks to shared wake times | Introduces bounded timing jitter that must be acceptable (timer coalescing or slack) |
| **Avoid dynamic allocation and heavy logging** | Reduces CPU time and flash writes | Retain essential diagnostics |
| **Compress or reduce data volume before transmission** | Shorter radio time | Compression CPU cost must be less than radio savings |

Timer coalescing example: if sensor A needs a 1.0 s period with 50 ms of tolerance and logging needs a 1.0 s period with 200 ms of tolerance, align both to the same wake instant, so the system wakes once per second instead of twice, saving one set of wake overhead per period.

### Power State Selection Logic

```mermaid
flowchart TD
    A["Idle context entered: no ready work"] --> B{"Any constraint lock forbids sleep?"}
    B -- "yes" --> R["Stay in Run (or WFI-only light sleep)"]
    B -- "no" --> C["Compute time to next scheduled event (idle_us)"]
    C --> D{"idle_us above Stop break-even?"}
    D -- "no" --> S["Sleep (WFI)"]
    D -- "yes" --> E{"Stop-forbidding lock held? Retention needed? Wake latency within deadline?"}
    E -- "yes" --> S
    E -- "no" --> F{"idle_us above Standby break-even and state restorable?"}
    F -- "no" --> ST["Stop mode"]
    F -- "yes" --> SB["Standby: save state, arm wake sources"]
    R --> W["Wake event"]
    S --> W
    ST --> W
    SB --> W
    W --> X["Restore clocks, reinitialize lost peripherals, correct kernel time, resume"]
```

### Illustration: Power Profile Over One Duty Cycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" role="img">
<title>Duty-cycle current profile (svg_diagram)</title>
<rect x="0" y="0" width="900" height="360" fill="#ffffff" />
<text x="20" y="28" font-family="monospace" font-size="16" fill="#111111">Duty-cycle current profile (svg_diagram)</text>
<line x1="70" y1="300" x2="860" y2="300" stroke="#333333" stroke-width="2" />
<line x1="70" y1="50" x2="70" y2="300" stroke="#333333" stroke-width="2" />
<text x="14" y="60" font-family="monospace" font-size="11" fill="#111111">I (mA)</text>
<text x="820" y="322" font-family="monospace" font-size="11" fill="#111111">time</text>

<polyline fill="none" stroke="`#1a5fb4`" stroke-width="2.5" points="70,296 150,296 150,260 175,260 175,150 215,150 215,200 260,200 260,296 560,296 560,260 585,260 585,150 625,150 625,200 670,200 670,296 860,296" />

<rect x="150" y="260" width="25" height="40" fill="#e8f0fe" opacity="0.8" />
<rect x="175" y="150" width="40" height="150" fill="#fde8e8" opacity="0.8" />
<rect x="215" y="200" width="45" height="100" fill="#fff4e0" opacity="0.8" />

<text x="125" y="250" font-family="monospace" font-size="10" fill="`#111111`">wake</text>

<text x="125" y="238" font-family="monospace" font-size="10" fill="`#111111`">overhead</text>

<text x="178" y="140" font-family="monospace" font-size="10" fill="`#111111`">radio TX</text>

<text x="215" y="190" font-family="monospace" font-size="10" fill="`#111111`">RX window</text>

<text x="330" y="285" font-family="monospace" font-size="11" fill="`#111111`">deep sleep (microamps)</text>

<line x1="150" y1="335" x2="670" y2="335" stroke="#333333" stroke-width="1" stroke-dasharray="4,3" />
<text x="330" y="352" font-family="monospace" font-size="11" fill="#111111">period T (one wake cycle)</text>
</svg>

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Debugger attached during measurement | Sleep current appears far higher than the datasheet | Measure with the debugger disconnected or in low-power debug mode |
| Floating or mis-configured GPIO | Elevated sleep current, temperature-dependent drift | Configure unused pins per vendor guidance, avoid pins that drive externally powered-down parts |
| Pull-up or divider static current | Hundreds of µA through resistors | Higher resistance, switched dividers, FET-gated sensing |
| Sleeping during a peripheral transaction | Corrupted UART or SPI transfer, DMA stalls | Constraint locks released only on completion |
| Lost interrupt between check and `WFI` | Device sleeps with pending work | Mask interrupts during the check and rely on `WFI` waking with a pending interrupt |
| Wake-up not accounted in timing | Late task execution after sleep | Subtract wake latency from sleep duration, correct kernel time |
| Clocks not restored after Stop | Wrong baud rates, timing errors, slow execution on the default clock | Explicit clock re-initialization routine, and recompute dependent timings |
| Peripheral state lost in deep modes | Peripheral inoperative after wake | Shadow registers and re-initialization sequence |
| Assuming RAM retention in Standby | Garbage state after wake | Check wake-source flags, restore from backup storage with a CRC |
| Watchdog interval shorter than sleep | Spurious resets during sleep | Wake periodically to refresh, or use a watchdog that is configured for the sleep period (supervised) |
| Sleeping when break-even is not met | Higher energy than staying in a shallower state | Enforce minimum idle thresholds |
| Excessive wake-ups from noisy interrupt source | High average current despite low sleep current | Hardware filtering, rate limiting, sensor-side thresholds |
| Radio left in receive or high-duty advertising | Radio dominates the budget | Duty cycling, longer intervals, scheduled windows |
| Regulator quiescent current ignored | Floor current higher than the MCU's sleep current | Select low-$I_Q$ regulators, switch off unused rails |
| Brownout from transmit or motor-start sag | Resets at low charge or low temperature | Bulk capacitance, higher brownout margin, current-limited start-up |
| Safe state not guaranteed by hardware when MCU sleeps | Actuator motion or brake release during low-power mode | Hardware defaults (pull-downs, brake engaged when unpowered), always-on safety monitoring |
| Optimizing only what is easy to measure | Large consumers unexamined | Build a mode-by-mode budget and attack the dominant term |
| No regression testing of energy | Gradual increase in consumption across releases | Automated energy measurement in CI or release testing |
| Over-aggressive duty cycling of mechanical parts or batteries | Wear, thermal stress, voltage-droop faults | Evaluate component limits and add hysteresis to mode transitions |

### Design Checklist

- [ ] Mission profile and power budget defined per mode, with target battery life and margin for temperature and aging
- [ ] Hardware power tree reviewed: low-$I_Q$ regulators, switchable rails, controlled I/O states, no static leakage paths
- [ ] Sleep-state hierarchy defined, with wake latency, retention, and wake sources documented for each state
- [ ] Firmware is event-driven, with no polling or busy-waiting, and tickless idle (or equivalent) is configured
- [ ] Power manager with constraint locks prevents sleep during active transactions
- [ ] Break-even times measured and enforced for each sleep transition
- [ ] Clock, voltage, and flash wait-state sequencing verified for all transitions, and timing-dependent peripherals reconfigured after frequency changes
- [ ] DMA, hardware triggers, comparators, and sensor FIFOs offload the CPU wherever possible
- [ ] Radio duty cycle, advertising or connection intervals, and payload sizes optimized and measured end to end
- [ ] State retention and restoration validated, with CRC and fallback to safe defaults
- [ ] Safety functions remain operative (or the unpowered state is inherently safe) in every power mode, and watchdog behavior is verified across sleep
- [ ] Brownout thresholds and bulk capacitance validated under worst-case load transients and low temperature
- [ ] Energy measured on real hardware with the debugger disconnected, covering rare events, with automated regression checks
- [ ] Every power-mode transition (including aborted ones) tested for correct and safe behavior

**Conclusion**

Low power design is an end-to-end discipline in which energy per task, not peak speed, is the figure of merit. The hardware power tree sets the floor through regulator quiescent current, switchable rails, and clean I/O states. The MCU's sleep hierarchy provides the levers, and a firmware power manager uses constraint locks, break-even analysis, and tickless scheduling to select the deepest state that still meets every deadline and retention requirement. Event-driven architecture, DMA, hardware triggers, sensor batching, and radio duty cycling keep the CPU and radio idle for as long as possible, while measurement on real hardware with proper tooling closes the loop between model and reality. In robotics the same mechanisms must be subordinate to safety: hardware defaults and always-on monitoring keep actuators in a safe state in every mode, watchdogs and brownout behavior are verified across sleep, and every mode transition is tested, so that extended battery life never costs predictable and safe behavior.

**Related Topics**

- Energy harvesting and power-path management (solar, vibration, supercapacitor storage, MPPT)
- Battery management systems: fuel gauging, state-of-charge estimation, protection, and chemistry selection
- Wake-on-radio, BLE, LoRaWAN, and Thread power-optimization techniques
- Multi-core and heterogeneous low-power architectures (always-on sensor hubs, big.LITTLE-style SoCs)
- Motor driver and actuator power management (regenerative braking, standby torque, gate-driver sleep)
- RTOS power-management frameworks (Zephyr PM, FreeRTOS tickless, CMSIS-RTOS2 power hooks)
- Power-aware scheduling and event-triggered control theory
- Thermal design and temperature-dependent leakage modeling
- Power sequencing, supervisors, and brownout design
- Energy profiling toolchains and automated power regression testing
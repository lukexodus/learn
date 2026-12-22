## Low Power Design Techniques


### Purpose and Scope

**Low-power design** is the discipline of minimizing the energy an embedded system consumes to do its job, subject to latency, throughput, safety, and reliability constraints. It spans silicon selection, clock and voltage management, firmware architecture, peripheral use, radio and sensor duty cycling, and power-supply and board design.

In robotics and automation, power is a first-order constraint because:

- Mobile robots, drones, wearables, and inspection crawlers run from batteries. Runtime and mission range depend on the energy budget of *every* subsystem, not just the drive motors.
- Sensor nodes, tags, asset trackers, and wireless I/O modules in industrial automation are often expected to run for months or years on a primary cell or energy harvester.
- Thermal limits in sealed enclosures cap sustained dissipation. Less heat also means fewer thermal derating and reliability problems.
- Motor drives, compute modules (SoMs, GPUs), and radios have very different power profiles. A system-level power architecture must coordinate them.
- Standby and idle energy dominate in duty-cycled devices; a robot that sits docked 90% of the time still pays its idle budget continuously.

**Key Points**

- **Energy, not power, is what drains a battery.** Reducing instantaneous power helps only if it does not stretch execution time enough to cancel the gain.
- The dominant strategy for event-driven devices is **race-to-sleep**: finish work quickly, then enter the deepest sleep state that the wake-up latency permits.
- Average current is set by the **duty cycle** and by the *sleep* current, which is often orders of magnitude below active current. Small leakages matter.
- Measure before optimizing. Firmware, board, and datasheet figures often disagree; behavior described here varies by silicon vendor, process node, and firmware stack, so validate on your target.

---

### Power and Energy Fundamentals

#### CMOS power components

For a digital CMOS circuit, total power is approximately the sum of dynamic, short-circuit, and static (leakage) components:

$$P_{total} = P_{dyn} + P_{sc} + P_{leak}$$

**Dynamic power** comes from charging and discharging load capacitance:

$$P_{dyn} = \alpha\, C_L\, V_{DD}^2\, f$$

where $\alpha$ is the switching activity factor, $C_L$ the switched capacitance, $V_{DD}$ the supply voltage, and $f$ the clock frequency.

**Static (leakage) power** is:

$$P_{leak} = V_{DD}\, I_{leak}$$

Leakage grows steeply with temperature and with smaller process geometries. [Inference] On modern low-geometry parts, leakage can dominate at low duty cycle and high temperature, which is why deep-sleep modes that power-gate or retain minimal state matter.

**Consequences**

- Power scales **quadratically with voltage** and **linearly with frequency**. Lowering voltage is the strongest lever, but a lower voltage also limits the maximum stable frequency.
- **Energy per operation** for a fixed task is $E = P \cdot t$. Since $t \propto 1/f$ for a compute-bound task, dynamic energy per task depends on $V_{DD}^2$ but not on $f$ alone:

$$E_{task,dyn} = \alpha\, C_L\, V_{DD}^2\, N_{cycles}$$

Slowing the clock at a fixed voltage does not reduce dynamic energy per task; it only lowers power while extending runtime, and leakage energy then *increases* because the device stays on longer. Savings come from lowering the voltage together with the frequency (DVFS) or from sleeping.

#### Battery capacity and lifetime

Average current over a period is the time-weighted mean of the state currents:

$$I_{avg} = \sum_i I_i\, D_i, \qquad \sum_i D_i = 1$$

where $D_i$ is the fraction of time in state $i$. Approximate battery life:

$$t_{life} \approx \frac{C_{batt}\cdot \eta_{usable}}{I_{avg}}$$

where $C_{batt}$ is capacity (for example in mAh) and $\eta_{usable}$ accounts for derating from temperature, discharge rate, cut-off voltage, aging, and self-discharge.

**Example**

A wireless sensor node has three states:

| State | Current | Duty |
| --- | --- | --- |
| Deep sleep | 2 µA | 99.0% |
| Sensor read + compute | 3 mA | 0.9% |
| Radio transmit | 12 mA | 0.1% |

$$I_{avg} = 0.99(0.002) + 0.009(3) + 0.001(12) = 0.00198 + 0.027 + 0.012 \approx 0.041\ \mathrm{mA} = 41\ \mu\mathrm{A}$$

For a 1000 mAh cell with 80% usable capacity:

$$t_{life} \approx \frac{1000 \times 0.8}{0.041} \approx 19{,}500\ \mathrm{h} \approx 2.2\ \mathrm{years}$$

The sleep current contributes only about 5% of the total here. The 0.9% sensor-and-compute phase dominates, so shortening it (faster clock, race-to-sleep, cheaper algorithm) is the better lever than lowering sleep current further. Perform this breakdown for your own duty cycles before choosing what to optimize.

```mermaid
flowchart TD
    A["Define energy budget and lifetime target"] --> B["Measure current per state and duty cycle"]
    B --> C["Compute energy share per state"]
    C --> D{"Largest contributor?"}
    D -->|"Active compute"| E["Race-to-sleep, DVFS, efficient algorithms, hardware offload"]
    D -->|"Radio / sensors"| F["Reduce on-time, batch, lower rate, duty-cycle peripherals"]
    D -->|"Sleep current"| G["Deeper sleep mode, power-gate rails, fix leakage paths"]
    D -->|"Regulators / board"| H["Better converter, remove always-on loads"]
    E --> I["Re-measure and iterate"]
    F --> I
    G --> I
    H --> I
```

---

### Power Management Hierarchy

Low-power systems apply techniques at several layers. Savings compound, and problems at a lower layer can defeat optimizations above it.

| Layer | Techniques |
| --- | --- |
| **System / architecture** | Partition into always-on and gated domains, choose a low-power MCU for supervision plus a high-performance processor that sleeps, energy harvesting, power sequencing |
| **Silicon / SoC** | Clock gating, power gating, multi-threshold cells, voltage/frequency scaling, retention memory, low-power peripherals |
| **Firmware / OS** | Sleep-mode selection, tickless scheduling, event-driven design, interrupt-driven wake-up, DMA, duty cycling, algorithm efficiency |
| **Board / analog** | Efficient regulators, load switches, low-leakage components, pull-resistor sizing, sensor and radio power gating |
| **Application / protocol** | Batching, low-rate reporting, reduced radio airtime, adaptive sampling, sleep-aware communication protocols |

---

### Processor Low-Power Modes

Most MCUs offer a ladder of states trading **wake-up latency** and **retained state** against **sleep current**. Names and behavior are vendor-specific.

| Generic mode | What stays on | Typical wake sources | Wake latency (order of magnitude) | Relative current |
| --- | --- | --- | --- | --- |
| Run (full speed) | Everything | n/a | n/a | Highest |
| Run (reduced clock) | Everything at a lower frequency | n/a | Immediate | Lower |
| Sleep / wait-for-interrupt | CPU clock stopped; peripherals and clocks run | Any enabled interrupt | Cycles to microseconds | Moderate |
| Stop / deep sleep | Main clocks off; SRAM and registers retained; low-frequency oscillator and selected peripherals on | RTC, GPIO edge, low-power UART/timer, comparator | Microseconds to tens of microseconds | Low |
| Standby / hibernate | Most SRAM lost or partially retained; backup domain (RTC, backup registers) on | RTC alarm, wake pins, reset | Hundreds of microseconds to milliseconds; boot re-executes | Very low |
| Shutdown / off | Only wake logic powered | Wake pin, sometimes RTC | Full cold boot | Lowest |

[Unverified] Latency and current figures vary widely by part and configuration; consult the datasheet's electrical-characteristics tables and the reference manual's power-control chapter.

#### Cortex-M sleep primitives

On Arm Cortex-M cores, the architecture provides:

- `WFI` (Wait For Interrupt): halts the core until an interrupt (or debug event) occurs.
- `WFE` (Wait For Event): halts until an event, which can be set by `SEV`, by an interrupt, or by some peripherals; useful in multi-core and low-latency wake patterns.
- `SCB->SCR.SLEEPDEEP`: selects whether the core requests *sleep* or *deep sleep*; the vendor's power controller then decides which low-power state the device enters.
- `SCB->SCR.SLEEPONEXIT`: after an interrupt handler returns, the core immediately goes back to sleep, allowing a purely interrupt-driven design with no main loop.

```c
#include <stdint.h>
/* CMSIS device header provides SCB, __WFI, __disable_irq, etc. */

static inline void enter_sleep(void)
{
    SCB->SCR &= ~SCB_SCR_SLEEPDEEP_Msk;   /* light sleep */
    __DSB();
    __WFI();
}

static inline void enter_deep_sleep(void)
{
    SCB->SCR |= SCB_SCR_SLEEPDEEP_Msk;    /* vendor PWR registers must also select the exact mode */
    __DSB();
    __WFI();
    SCB->SCR &= ~SCB_SCR_SLEEPDEEP_Msk;
}
```

**Pitfall: the sleep-entry race.** If an interrupt fires between "check for pending work" and `WFI`, the system may sleep with work pending. The standard remedy on Cortex-M: `WFI` wakes on a *pending* interrupt even when interrupts are globally masked by `PRIMASK`, so disable interrupts, check the condition, execute `WFI`, then re-enable interrupts.

```c
#include <stdbool.h>
extern volatile bool work_pending;

void idle_until_work(void)
{
    __disable_irq();
    if (!work_pending) {
        __DSB();
        __WFI();        /* wakes on pending interrupt even though PRIMASK is set */
    }
    __enable_irq();      /* the handler now runs */
}
```

---

### Clock Management

- **Clock gating:** disable the clock to unused peripherals. Most MCUs expose per-peripheral enable bits (for example RCC/CCM/SYSCTL registers). Gating removes dynamic power for that block; the configuration registers may lose state or become inaccessible, so reinitialize when re-enabling.
- **Frequency selection:** run at the lowest frequency that meets deadlines when leakage is small; run at high frequency and sleep more (race-to-sleep) when the platform has a high fixed overhead or significant leakage. The break-even depends on the device, so measure both.
- **Oscillator choice:** internal RC oscillators start faster and use less power than crystals but have worse accuracy. Low-frequency 32.768 kHz crystals keep the RTC running at microamp or sub-microamp levels. PLLs consume significant power and take time to lock, which adds wake-up latency and energy.
- **Clock domains:** peripherals such as low-power UART, timers, and comparators can run from the low-frequency clock and operate while the main clock is stopped.
- **Tickless operation:** a periodic 1 kHz RTOS tick wakes the core 1000 times per second. Tickless idle programs a timer for the next needed event and suppresses ticks in between.

---

### Voltage and Frequency Scaling (DVFS)

Since $P_{dyn} \propto V_{DD}^2 f$, lowering voltage and frequency together provides super-linear power savings. Because $f_{max}$ rises roughly with $V_{DD}$ above the threshold voltage, an approximate scaling relation is $P \propto f^3$ for the idealized case. [Inference] Real devices deviate from the cubic model because of leakage, fixed overheads, and discrete operating points.

$$E_{task} \propto V_{DD}^2 \cdot N_{cycles}$$

At an operating point $(V_1, f_1)$ versus $(V_2, f_2)$ with $V_2 < V_1$:

$$\frac{E_2}{E_1} \approx \left(\frac{V_2}{V_1}\right)^2 \quad \text{(dynamic energy only)}$$

For example, a task moved from 1.2 V to 1.0 V at proportionally lower frequency reduces dynamic energy by about $1 - (1.0/1.2)^2 \approx 31\%$, while runtime rises by the frequency ratio, so leakage energy grows. Net benefit requires checking both terms.

**Implementation notes**

- MCUs typically expose discrete **performance/voltage ranges** (for example "range 1 / range 2" or "boost / normal / low-power run") selected via power-control registers. Order of operations matters: **raise voltage before raising frequency; lower frequency before lowering voltage.**
- Application processors (Linux-class) use DVFS governors (for example `schedutil`, `ondemand`, `powersave`) through the kernel `cpufreq` framework and Operating Performance Points (OPPs) defined in the device tree.
- Real-time systems must ensure deadlines are met at every operating point; frequency changes can stall the core, and PLL relock and regulator settling introduce transition latency.

---

### Peripheral and Memory Power Management

#### Peripherals

- **Enable only what is needed** and gate the rest. Disable ADC reference and bias circuits when idle; many ADCs, op-amps, and comparators draw significant static current when enabled.
- **DMA** moves data without waking the CPU. Combined with a timer trigger and ADC, a sampling chain can capture blocks of data into RAM while the CPU sleeps, waking only when a buffer is full (or a threshold condition fires).
- **Peripheral event/trigger systems** (for example event routers, "PPI/DPPI", "PRS", "event system") let peripherals trigger each other without CPU involvement.
- **Low-power peripherals with autonomous operation:** comparators with window detection, low-power timers, and low-power UART or I²C address match can wake the CPU only on interesting events.
- **Communication interfaces:** SPI and I²C should be disabled between transactions. Pull-up resistors on I²C bus lines draw current whenever a line is held low; size them for the bus capacitance but no smaller than necessary. UART receivers can wake on start-bit or address match.

#### GPIO

- **Floating inputs** can oscillate and draw shoot-through current in CMOS input buffers. Configure unused pins per the vendor guidance (commonly analog mode or output driven low, or input with pull).
- **Pin state in sleep:** outputs driving loads or pulled-up lines leak current. Set pins to a state that avoids current paths to off-powered components (for example, a powered-down sensor's I²C pins, which can back-power the sensor through its ESD diodes).
- **Safe-state pins for actuators:** in robots, low-power modes must keep motor enables, brakes, and safety-related outputs in their defined safe state. A GPIO reconfigured to analog or high impedance during sleep may float an enable line unless an external pull resistor defines it.

#### Memory

- **SRAM retention:** in deep sleep, retaining more RAM costs more current (often per-bank retention options exist). Retain only the banks that hold state you need on wake.
- **Flash:** some devices allow flash power-down in sleep or run-from-RAM in low-power modes. Wake-from-flash-power-down adds latency.
- **External memory:** external flash/PSRAM/DRAM draws standby current. DRAM self-refresh keeps contents at nontrivial power; consider whether suspend-to-RAM or a full shutdown with fast boot is better.
- **Non-volatile storage of state:** saving to flash/FRAM before power-off avoids retention cost but consumes write energy and endurance.

---

### Firmware Architecture for Low Power

#### Event-driven, interrupt-driven design

The CPU should be asleep unless there is work. A polling loop (`while (!flag) {}`) keeps the core active and is the most common low-power bug.

```c
#include <stdint.h>
#include <stdbool.h>

typedef enum { EVT_NONE = 0, EVT_TIMER, EVT_SENSOR_READY, EVT_RX } event_t;

static volatile uint32_t event_flags;      /* bit mask of pending events */

void post_event(event_t e)                 /* callable from ISR */
{
    __disable_irq();
    event_flags |= (1u << e);
    __enable_irq();
}

int main(void)
{
    system_init();
    for (;;) {
        __disable_irq();
        uint32_t pending = event_flags;
        event_flags = 0;
        if (pending == 0) {
            enter_sleep_atomic();          /* WFI with PRIMASK set, see sleep-entry race */
        }
        __enable_irq();

        if (pending & (1u << EVT_TIMER))        handle_timer();
        if (pending & (1u << EVT_SENSOR_READY)) handle_sensor();
        if (pending & (1u << EVT_RX))           handle_rx();
    }
}
```

`enter_sleep_atomic()` executes `WFI` and returns after the wake-up interrupt is pending; interrupts are then re-enabled by the loop so the ISR can run and post events. Adapt the pattern to your RTOS's idle hook if you use one.

#### Race-to-sleep

Complete work at the highest efficient speed, then sleep deeply. The rule of thumb is favorable when the platform's sleep current is much lower than active current, and transition overhead is small compared to the sleep interval.

**Break-even sleep time:** entering a low-power state costs transition energy $E_{trans}$ (saving/restoring state, oscillator restart, PLL relock). Sleeping is worthwhile only if the idle interval $T_{idle}$ satisfies:

$$T_{idle} > T_{be} = \frac{E_{trans}}{P_{idle} - P_{sleep}}$$

where $P_{idle}$ is the power in the shallower idle state and $P_{sleep}$ in the deeper state. A power manager should choose the deepest state whose break-even time is less than the predicted idle time and whose exit latency meets the next deadline.

```c
typedef struct {
    const char *name;
    uint32_t exit_latency_us;
    uint32_t break_even_us;
    void (*enter)(void);
} power_state_t;

/* Ordered from shallowest to deepest. */
extern const power_state_t states[];
extern const unsigned n_states;

const power_state_t *pick_state(uint32_t predicted_idle_us, uint32_t latency_budget_us)
{
    const power_state_t *best = &states[0];
    for (unsigned i = 1; i < n_states; i++) {
        if (states[i].break_even_us < predicted_idle_us &&
            states[i].exit_latency_us <= latency_budget_us) {
            best = &states[i];
        }
    }
    return best;
}
```

#### RTOS support

- **Tickless idle** (FreeRTOS `configUSE_TICKLESS_IDLE`, Zephyr `CONFIG_TICKLESS_KERNEL`, RTX and others): the kernel computes the time until the next scheduled task and programs a low-power timer.
- **Idle hooks / power-management subsystems:** Zephyr's power management (`CONFIG_PM`) supports device-level runtime PM and system-level low-power states with policy hooks; FreeRTOS uses `vPortSuppressTicksAndSleep` (port-specific) and the idle hook. [Unverified] Exact config names and behavior depend on the kernel version; check the documentation of your release.
- **Wake-lock or constraint APIs:** subsystems declare that they need the CPU or a peripheral clock alive (for example during a DMA transfer), and the power manager avoids states that would violate the constraint.
- **Timer coalescing:** align periodic tasks so that they run together instead of waking the CPU multiple times per period.
- **Priority and preemption:** frequent ISR wake-ups from noisy sources can defeat low-power design. Debounce or filter in hardware.

#### Zephyr device runtime power management (illustrative)

```c
#include <zephyr/pm/device.h>
#include <zephyr/device.h>

int read_sensor_low_power(const struct device *sensor)
{
    int rc = pm_device_runtime_get(sensor);     /* powers up / resumes the device */
    if (rc < 0) { return rc; }

    rc = do_measurement(sensor);

    (void)pm_device_runtime_put(sensor);        /* allows suspend when unused */
    return rc;
}
```

[Unverified] API availability and required Kconfig options (for example `CONFIG_PM_DEVICE`, `CONFIG_PM_DEVICE_RUNTIME`) depend on the Zephyr release and driver support; confirm in the documentation for your version.

#### Efficient algorithms and data handling

- **Fewer cycles equals less energy** for a given operating point. Use integer or fixed-point arithmetic on FPU-less parts, table lookups where memory is cheap, and hardware accelerators (CRC, AES, DSP/MAC units, CORDIC) for the same work at lower energy per operation.
- **Compiler optimization:** `-Os`/`-O2` and link-time optimization typically reduce both code size and cycles; profile for energy, not only for speed, since a faster algorithm may use more peak current. Loop unrolling that increases flash accesses may increase energy on flash-wait-state systems.
- **Flash accelerators and caches:** instruction caches reduce flash accesses and energy per instruction on many parts. [Inference] Effects vary by device and access pattern.
- **Avoid busy-wait delays;** use timers with sleep.
- **Batching:** process or transmit data in bursts instead of continuously. Batching amortizes the wake-up and radio start-up energy over many samples.
- **Adaptive sampling:** reduce the sampling rate when the signal is quiet, and raise it when events occur (bounded by safety requirements).

---

### Duty Cycling Sensors and Actuators

Sensors, radios, and compute modules dominate power in many robots, so duty cycling them is usually more valuable than tuning the MCU.

| Component | Techniques |
| --- | --- |
| IMU / accelerometer | Use hardware FIFO with watermark interrupt; lower output data rate; motion-detect wake-on-motion mode |
| Cameras | Trigger on demand; use lower resolution/frame rate; power-gate the sensor between captures; use low-power always-on motion sensors to gate the camera |
| LiDAR / ToF / ultrasonic | Reduce scan rate; disable spinning components when stationary |
| Encoders and Hall sensors | Use low-power modes; sample at reduced rates when the axis is idle |
| Current / voltage monitors | Use conversion-ready alerts and threshold interrupts; power-cycle if supported |
| Motor drivers | De-energize (disable output stage, engage brake if required) when idle; use sleep pins on driver ICs |
| Displays and indicators | Reduce backlight and LED duty; use PWM; turn off when not needed |

**Motor and actuator considerations**

- Holding torque against gravity costs continuous current in DC and stepper motors; mechanical brakes, worm gears, or lock-out modes can hold position at zero electrical power. Verify safety requirements before de-energizing any axis.
- Regenerative braking recovers energy when decelerating, at the cost of bus-voltage management (brake choppers, bus capacitors, or battery charge limits).
- Efficient motor control (field-oriented control, proper commutation, minimized switching losses, appropriate PWM frequency and dead time) reduces losses directly. Motion planning that reduces peak accelerations and idle holding reduces energy at the system level.

#### Load switching and power gating on the board

Use a **load switch** or a regulator with an enable pin to cut power to an entire subsystem. Considerations:

- **Inrush current:** turning on capacitive loads can cause supply droop and resets. Use slew-rate-controlled load switches.
- **Backfeed and ESD-diode paths:** signals from a powered MCU can leak into an unpowered device through its input protection diodes. Place buffers, tri-state lines, or isolation switches, or drive the signals low before removing power.
- **Sequencing:** some ICs require ordered rail-up and rail-down.
- **Quiescent current of the gate itself:** the load switch, its pull-down resistors, and any level shifters draw power. Confirm that the overhead is less than the savings.

---

### Wireless Communication Power

Radios frequently dominate the energy budget of connected robots and sensor nodes.

**Key techniques**

- **Minimize airtime:** smaller payloads, compact encoding (CBOR, Protocol Buffers, custom binary), and delta encoding reduce transmit time. Energy per transmission is roughly $E = P_{tx} \cdot t_{air}$ plus wake-up and protocol overhead.
- **Batching and lower reporting rates:** transmit aggregated data less often.
- **Sleep-aware protocols:**
  - Bluetooth Low Energy uses connection intervals, slave latency, and advertising intervals to control duty cycle. Longer connection intervals and slave latency reduce average current at the cost of latency.
  - Wi-Fi power save (DTIM intervals, target wake time in newer standards) lets stations sleep between beacons.
  - Cellular IoT modes (LTE-M, NB-IoT) offer PSM (Power Saving Mode) and eDRX (extended Discontinuous Reception) to sleep for long periods. [Unverified] Network operator support and timer limits vary by carrier and region.
  - LoRaWAN Class A devices open receive windows only after their own uplink, giving low average power.
  - Thread/Zigbee/802.15.4 use sleepy end devices that poll a parent.
- **Transmit power and data rate:** lowering transmit power saves energy but may require retransmissions in poor links; a higher data rate shortens airtime but reduces sensitivity. The optimum depends on link conditions.
- **Avoid retries and keep-alives:** persistent connections and frequent keep-alive pings prevent deep sleep. Prefer connectionless reporting where suitable.
- **Time synchronization:** scheduled wake-up (TDMA-style) avoids idle listening, but requires accurate low-power clocks (32 kHz crystals are common).

**Worked comparison**

Suppose a device reports 20 bytes every 60 seconds.

- **Option A (always connected, frequent keep-alive):** the radio wakes every second; average current is dominated by wake-up and listen windows.
- **Option B (report-and-sleep):** wake once per minute, transmit, and sleep.

If a wake-plus-transmit event costs 15 ms at 10 mA and sleep draws 3 µA:

$$I_{avg} \approx \frac{(0.015\ \mathrm{s})(10\ \mathrm{mA})}{60\ \mathrm{s}} + 0.003\ \mathrm{mA} \approx 0.0025 + 0.003 = 0.0055\ \mathrm{mA} \approx 5.5\ \mu\mathrm{A}$$

Option A, with 60 wake-ups per minute of even 2 ms at 10 mA each, would draw about $(0.002 \times 60 \times 10)/60 = 0.02\ \mathrm{mA}$ from the wake-ups alone. Figures here are illustrative; real radios add start-up ramp, calibration, and protocol overhead. Measure your stack.

---

### Power Supply and Board-Level Design

#### Regulator choice

| Regulator type | Efficiency behavior | Noise | Quiescent current | Best for |
| --- | --- | --- | --- | --- |
| Linear (LDO) | $\eta \approx V_{out}/V_{in}$; wasteful at large drop | Very low | Ranges from sub-µA to tens of µA in ultra-low-Iq parts | Small loads, small dropouts, noise-sensitive analog |
| Buck (step-down switching) | Typically 85–95% at moderate load; falls at very light load unless PFM/burst mode | Switching ripple | Ultra-low-Iq parts are available in the nA–µA range | Large step-downs, moderate to high currents |
| Boost / buck-boost | Depends on ratio and load | Switching ripple | Varies | Battery voltage below or around the rail voltage |
| Switched-capacitor | Good at fixed ratios | Moderate | Low | Fixed-ratio conversion |

Light-load efficiency and **quiescent current** ($I_Q$) matter most for duty-cycled devices, where the regulator's own consumption during sleep can exceed the MCU's. Choose regulators with low $I_Q$ and light-load modes (PFM, burst, or "pulse skip"). Consider whether a linear regulator's dropout at end-of-battery voltage matches the rail requirements.

Linear regulator dissipation: $P_{LDO} = (V_{in} - V_{out})\, I_{load}$. For a 3.7 V cell feeding 1.8 V at 10 mA, the dissipation is 19 mW, against 18 mW delivered, roughly 49% efficiency.

#### Passive and analog considerations

- **Pull-up/pull-down resistors** create constant current paths when the line is at the opposing level: $I = V/R$. Larger resistances reduce current but slow edges and increase noise susceptibility.
- **Voltage dividers** for battery monitoring draw continuous current; use high-value resistors with a sampling capacitor, or switch the divider with a MOSFET only during measurement.
- **Capacitor leakage:** electrolytic and some ceramic capacitors have leakage that matters in nA-scale designs. Select low-leakage parts for always-on rails and timing paths.
- **LEDs:** an indicator LED at 1 mA over a 1000 mAh battery consumes it in about 1000 hours (about 42 days), so power-indicator LEDs are a real cost in long-life designs.
- **Reverse-polarity and protection circuits:** diodes and their leakage add losses; use ideal-diode MOSFET controllers where the drop matters.
- **Layout:** shorter high-current paths reduce resistive loss; guard traces and clean layouts prevent leakage currents on high-impedance nodes.

#### Battery and energy harvesting

- **Battery chemistry:** primary lithium (Li-SOCl₂, Li-MnO₂) has very low self-discharge and suits multi-year nodes, but limited peak current, so add a buffer capacitor for radio bursts. Li-ion/LiPo suits rechargeable robots; protect with a battery management system (BMS) providing over/under-voltage, over-current, and temperature protection.
- **Voltage droop under load:** internal resistance combined with pulse loads can drop the voltage below the brown-out threshold. Check the worst-case with cold temperature and end-of-life resistance.
- **State-of-charge estimation:** coulomb counting, voltage-based estimation, or fuel-gauge ICs. Voltage-only estimation is inaccurate under load and varies with temperature and chemistry.
- **Energy harvesting** (solar, thermal, vibration, RF): requires ultra-low-power startup circuits, maximum power point tracking (MPPT) where applicable, and an energy buffer (supercapacitor or thin-film battery). Intermittent computing techniques (checkpointing state to non-volatile memory before power failure) support devices whose energy supply is unreliable.

#### Brown-out and supply supervision

Low-power systems must handle low-voltage conditions predictably: use the brown-out detector or a supervisory IC, keep actuator drivers in safe state below the minimum operating voltage, and avoid boot loops caused by a radio burst pulling the rail below the reset threshold.

---

### System-Level Architecture for Robots

Complex robots use **multiple processors with different power profiles**:

- A small always-on **supervisor MCU** monitors the battery, e-stop, wake events, and low-rate sensors while the main compute module is off or suspended.
- A high-performance **compute module** (Linux SoM, GPU module) runs perception and planning and is powered up only when required, or is placed in a suspend or low-power state.
- **Motor controllers** are powered with the actuator bus and are kept in a defined safe state when the bus is off.

```mermaid
flowchart LR
    B["Battery + BMS"] --> S["Always-on rail (ultra-low-Iq regulator)"]
    B --> P["Switched main rail (load switch / PMIC)"]
    S --> M["Supervisor MCU (always on)"]
    M -->|"enable"| P
    P --> C["Compute module (Linux / ROS 2)"]
    P --> R["Radios and sensors"]
    B --> D["Motor bus (contactor / e-stop chain)"]
    D --> A["Motor drivers and actuators"]
    M -->|"safe-state control"| A
    E["Wake sources: RTC, e-stop, charger detect, button, radio wake"] --> M
```

**Linux-class compute modules**

- Use the kernel's **runtime PM** for peripherals and **system suspend** (`suspend-to-RAM`, `s2idle`) or a deeper hibernation when idle.
- Reduce CPU frequency via `cpufreq` governors; use CPU hotplug or idle states (`cpuidle`) for cores that are not needed.
- Gate unused peripherals in the device tree, disable unused regulators, and prefer low-power display and USB configuration. USB devices and cameras that stay powered can dominate a suspended system's consumption; verify with a power meter.
- ROS 2 nodes that poll or run high-rate timers keep cores awake. Lifecycle nodes can deactivate subsystems that are not needed; reduce publishing rates and QoS-driven traffic when idle. [Inference] The energy benefit depends on the workload and DDS configuration, so measure.
- Wake latency for a suspended SoM may be seconds; robots requiring fast responsiveness should keep the compute module in a shallower state or wake it via the supervisor MCU on an early trigger.

**Safety and reliability**

- Low-power states must not defeat **safety functions**. Watchdogs, e-stop monitoring, and brake control need defined behavior in every power state. The independent watchdog often continues in sleep; window watchdogs and some peripherals may stop. Confirm behavior in the reference manual.
- Wake-up sources that are also safety inputs (e-stop, bump sensors) should use hardware paths that do not depend on software that is asleep.
- Document and test transitions between power states, including failure of a wake-up (stuck asleep), brownouts during transitions, and repeated rapid wake/sleep cycles.
- Safety-related and functional-safety standards (for example the IEC 61508 and ISO 13849 families) constrain how safety functions are implemented; consult the applicable standards for your product.

---

### Measurement and Profiling

Estimation from datasheets is a starting point; **measured current** reveals leakage paths, misconfigured pins, and unexpected wake-ups.

**Tools**

| Tool | Use |
| --- | --- |
| Bench multimeter (µA range) | Steady-state sleep current; watch for burden voltage and autoranging glitches |
| Source-measure unit (SMU) | Accurate current with programmable supply, wide dynamic range |
| Dedicated power analyzers (for example Nordic PPK2, Otii Arc, Joulescope class devices) | Time-resolved current profiles from nA to amps; energy integration; digital-line correlation with firmware states |
| Oscilloscope with current probe or shunt | Fast transients (radio bursts, inrush, motor phases) |
| On-chip energy modes / monitors | Some MCUs and PMICs expose current or energy counters [Unverified: device-specific] |

**Method**

1. Measure **sleep current first** with all peripherals in their intended sleep configuration and debugger disconnected. A connected debug probe often adds current or prevents deep sleep on some parts.
2. Correlate with **GPIO markers**: toggle a pin at the start and end of each firmware phase and capture it with the current trace to attribute energy per phase.
3. Integrate current over a full cycle to get **charge per cycle** (µC) and average current:

$$Q_{cycle} = \int_0^{T} i(t)\,dt, \qquad I_{avg} = \frac{Q_{cycle}}{T}$$

4. Compare with the model. Discrepancies point to leakage paths, wrong pin states, or unexpected wake-ups.
5. Repeat across temperature, supply voltage, and battery state.

**Common measurement mistakes:** insufficient bandwidth or sampling rate that misses short bursts; burden voltage of the ammeter causing brown-out; ignoring the current of test equipment attached to signal lines; measuring with the debugger attached; not averaging over a full duty cycle.

---

### Worked Example: Low-Power Periodic Sensing Node

**Requirement:** read a temperature and vibration sensor every 10 seconds, compute a summary, and transmit once per minute. Target one-year life on a 1000 mAh cell.

**Budget:** $1000\ \mathrm{mAh} \times 0.8 / 8760\ \mathrm{h} \approx 91\ \mu\mathrm{A}$ average, ignoring margin for self-discharge.

**Design choices**

- The RTC (32 kHz crystal) wakes the MCU every 10 s from deep sleep with RAM retention limited to the needed banks.
- The sensor is powered from a GPIO-controlled load switch, or uses its own low-power mode, and is read by DMA over SPI into a buffer.
- Six samples are accumulated, and the radio wakes once per minute for a single short packet.
- Unused pins configured to the state recommended by the vendor; debug disabled in production.

```c
#include <stdint.h>
#include <stdbool.h>

#define SAMPLES_PER_REPORT 6

static uint16_t samples[SAMPLES_PER_REPORT];
static uint8_t  sample_count;

/* Called from the RTC alarm interrupt every 10 s */
void rtc_alarm_isr(void)
{
    rtc_clear_alarm();
    rtc_schedule_next(10);       /* seconds */
    post_event(EVT_TIMER);
}

static void handle_timer(void)
{
    sensor_power(true);                  /* load switch on */
    wait_sensor_startup_us(2000);        /* use a low-power timer, not a busy loop, if the wait is long */
    samples[sample_count++] = sensor_read();
    sensor_power(false);                 /* load switch off; pins set to non-leaking state */

    if (sample_count == SAMPLES_PER_REPORT) {
        payload_t p = summarize(samples, SAMPLES_PER_REPORT);
        radio_send_and_sleep(&p);        /* power radio up, transmit, power down */
        sample_count = 0;
    }
}
```

**Estimated budget** (illustrative numbers):

| Phase | Current | Duration per cycle (60 s) | Charge |
| --- | --- | --- | --- |
| Deep sleep | 3 µA | ~59.7 s | 179 µC |
| 6 × sensor + CPU | 2.5 mA | 6 × 6 ms = 36 ms | 90 µC |
| Radio TX event | 12 mA | 25 ms | 300 µC |
| Wake-up overhead | 1.5 mA | 6 × 3 ms = 18 ms | 27 µC |
| **Total** |  |  | **≈ 596 µC** |

$$I_{avg} \approx \frac{596\ \mu\mathrm{C}}{60\ \mathrm{s}} \approx 9.9\ \mu\mathrm{A}$$

That is well inside the 91 µA budget, so the design has margin for battery self-discharge, temperature effects, retransmissions, and firmware growth. Here the radio event accounts for about half of the charge, so payload size and retry policy are the highest-leverage optimizations. [Inference] Real values will differ; validate with a measured profile.

---

### Common Pitfalls

- **Debugger attached during measurement,** hiding true sleep behavior, or leaving debug clocks enabled in production so the device never enters the deepest mode.
- **Floating or wrongly-configured GPIO** causing leakage in sleep.
- **Back-powering** a switched-off peripheral through I²C/SPI/UART lines and ESD diodes, so the "off" device draws current or partially powers up.
- **Polling loops and busy-wait delays** that keep the CPU at full power.
- **Periodic RTOS tick** preventing deep sleep; missing tickless configuration.
- **Sleep-entry race conditions,** causing missed wake-up events or extra latency.
- **Regulator quiescent current larger than the load** in sleep; choosing an LDO with tens of µA of $I_Q$ for a µA-scale system.
- **Ignoring pull-up resistor current** on lines held low in sleep.
- **Assuming lower clock always saves energy;** at fixed voltage it stretches runtime and raises leakage energy.
- **Radio keep-alives and short connection intervals** that prevent long sleep.
- **Battery voltage droop** during radio or motor bursts, causing brown-outs and reboot loops that burn energy.
- **Power-state transitions that break safety functions,** such as floating enable lines or disabled watchdogs.
- **Optimizing without measuring,** or measuring at a single condition; power varies with temperature, voltage, and battery age.
- **Neglecting wake-up cost:** frequent short sleeps can use more energy than staying idle because of oscillator restart and state restore.
- **Leaving development features in production:** verbose logging over UART, LEDs, and debug pins draw current and wake the CPU.

---

**Conclusion**

Low-power design is an energy-budget exercise: model the states and duty cycles, find the dominant consumers, and attack them in order. Effective systems combine deep-sleep architecture, event-driven and DMA-assisted firmware, clock and peripheral gating, voltage and frequency scaling where it pays off, aggressive duty cycling of sensors and radios, low-quiescent-current power supplies, and a system architecture that keeps only a small supervisor awake. Every optimization must be verified by measuring real current profiles and must preserve safe actuator states and safety-function behavior in every power mode.

**Related Topics**

- Power-aware scheduling and dynamic power management policies in real-time systems
- Wake-up sources, retention, and boot flow on specific MCU families
- Energy-aware RTOS configuration (tickless idle, Zephyr PM, FreeRTOS low-power)
- BLE, LoRaWAN, and cellular IoT power-saving protocol details
- Battery management systems, fuel gauging, and charging design
- Energy harvesting and intermittent computing
- Linux suspend, runtime PM, `cpuidle`, and `cpufreq` on robot compute modules
- Power integrity, PMIC design, and power-sequencing
- Thermal design and derating for sealed robot enclosures
- Energy-efficient motor control and motion planning
- Functional safety implications of low-power states and watchdog behavior
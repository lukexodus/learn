## Low Power Design and Energy Harvesting


### Introduction

**Low-power design** is the set of hardware, firmware, and system techniques that minimize the energy an embedded device consumes per useful task, so it meets a battery-life, thermal, or energy-budget target. **Energy harvesting** (also called energy scavenging) captures small amounts of ambient energy (light, heat, vibration, radio-frequency fields, flow) and converts it into electrical power, extending or eliminating battery dependence.

In Cyber-Physical Systems (CPS) and Industry 4.0 deployments, vast numbers of wireless sensor nodes monitor vibration, temperature, pressure, position, and asset location in places where cabling or battery replacement is expensive or unsafe. A node that draws microamps on average and harvests energy from its surroundings can run for the life of the equipment it monitors.

> Current draws, efficiencies, harvest yields, and register or API names in this reference are representative. They vary by silicon vendor, device revision, process corner, temperature, firmware, and environment. Verify against datasheets and measure on the target hardware.

**Key Points**

- Energy, not power alone, determines battery life: $E=\int P\,dt$. A device that is ultra-low-power in sleep but wakes too often or stays awake too long still drains its battery.
- Embedded nodes are **duty-cycled**. Average power is dominated by the active fraction, the sleep-mode leakage, and the wake-up overhead. Radio transmission is frequently the largest single energy consumer.
- Dynamic power scales with $CV^{2}f$, so lowering voltage is the most effective lever (quadratic), followed by frequency and switching activity. Leakage grows with temperature and lower thresholds.
- **Race-to-idle** (finish fast, then sleep deeply) is often optimal, but not always. Validate with measurement.
- Harvesting yields microwatts to milliwatts in most embedded settings, far below the peak power of the load. A **storage element** (capacitor, supercapacitor, thin-film or rechargeable battery) and a **power-management IC (PMIC)** bridge the gap.
- Design for **energy neutrality**: over a period, harvested energy must equal or exceed consumed energy, with buffer capacity covering gaps.
- Measuring low currents accurately (nanoamps to amps, with bursts) needs specialized instruments. Multimeters and ordinary shunts mislead.

---

### Power and Energy Fundamentals

#### Power Components in CMOS Logic

Total power in a digital circuit is the sum of dynamic, short-circuit, and static (leakage) components.

$$P_{total}=\underbrace{\alpha\,C\,V_{DD}^{2}\,f}_{\text{dynamic}}+\underbrace{V_{DD}\,I_{sc}}_{\text{short-circuit}}+\underbrace{V_{DD}\,I_{leak}}_{\text{static}}$$

Here $\alpha$ is the switching activity factor, $C$ is the effective switched capacitance, $V_{DD}$ is the supply voltage, $f$ is the clock frequency, $I_{sc}$ is the short-circuit current during transitions, and $I_{leak}$ is the leakage current.

| Component | Main Driver | Main Levers |
| --- | --- | --- |
| Dynamic | Switching activity, capacitance, supply voltage, clock frequency | Lower $V_{DD}$, clock gating, lower frequency, reduce toggling |
| Short-circuit | Slow input edges | Sharper edges, matched drive strengths |
| Leakage (subthreshold, gate, junction) | Threshold voltage, temperature, supply voltage, transistor size | Power gating, high-threshold cells, lower temperature, lower $V_{DD}$, body bias |

Leakage rises roughly exponentially with temperature. A part that sleeps at 1 µA at 25 °C may draw several times more at 85 °C [Inference: the exact factor depends on the process and device].

#### Energy per Task

Energy consumed by a task with average power $P$ over time $t$ is $E=P\,t$. For a fixed amount of work, lowering frequency reduces power but lengthens execution. If static power is significant, the total energy can increase.

For a core with dynamic power $P_{dyn}=k\,f\,V^{2}$ and static power $P_{st}$, completing $W$ clock cycles of work at frequency $f$ takes $t=W/f$:

$$E=\left(k\,V^{2}f+P_{st}\right)\frac{W}{f}=k\,V^{2}W+\frac{P_{st}\,W}{f}$$

The first term is independent of frequency at fixed voltage, and the second shrinks as frequency rises. This is why **race-to-idle** works when static power (including the rest of the system that stays powered) is large. If lowering the frequency also permits lowering the voltage, the first term falls too (quadratically), so dynamic voltage and frequency scaling (DVFS) can win. The best operating point is often an intermediate one.

**Example** (illustrative): a task needs $W=2\times10^{6}$ cycles. At 48 MHz, $P=6\ \text{mW}$. At 16 MHz at the same voltage, $P=2.5\ \text{mW}$ (the dynamic part falls by 3×, and a 1 mW static floor remains).

| Setting | Time | Energy |
| --- | --- | --- |
| 48 MHz | $2\times10^{6}/48\times10^{6}=41.7$ ms | $6\ \text{mW}\times41.7\ \text{ms}=250\ \mu\text{J}$ |
| 16 MHz | 125 ms | $2.5\ \text{mW}\times125\ \text{ms}=312.5\ \mu\text{J}$ |

The faster setting wins here because the static floor dominates at low speed. The faster run also lets the device return to deep sleep sooner.

#### Duty Cycling and Average Power

For a device that alternates between states, the average power is the time-weighted sum:

$$P_{avg}=\sum_i D_i\,P_i,\qquad \sum_i D_i=1$$

where $D_i$ is the fraction of time in state $i$. For a periodic task with period $T$, active time $t_a$, active power $P_a$, and sleep power $P_s$:

$$P_{avg}=P_s+\frac{t_a}{T}\left(P_a-P_s\right)+\frac{E_{wake}}{T}$$

$E_{wake}$ is the extra energy spent on each wake-up (oscillator start-up, regulator settling, peripheral re-initialization).

**Example** (illustrative sensor node at 3 V): sleep 2 µA, sensing 3 mA for 10 ms, radio transmission 15 mA for 6 ms, once every 60 s, with negligible wake overhead.

| State | Current | Duration per cycle | Charge (µC) |
| --- | --- | --- | --- |
| Sleep | 2 µA | ≈ 59.984 s | 119.97 |
| Sense | 3 mA | 10 ms | 30 |
| Transmit | 15 mA | 6 ms | 90 |
| **Total per cycle** |  | 60 s | **≈ 240** |

Average current is $240\ \mu\text{C}/60\ \text{s}=4.0\ \mu\text{A}$. The sleep term is half of the total, even though the device is asleep 99.97% of the time, so both sleep current and event cost matter.

#### Battery Lifetime

$$t_{life}=\frac{C_{batt}\,\eta_{use}}{I_{avg}}$$

where $C_{batt}$ is the capacity (mAh) and $\eta_{use}$ is the usable fraction after derating for temperature, self-discharge, cutoff voltage, and pulse-load effects. With a 1000 mAh cell, $\eta_{use}=0.7$, and $I_{avg}=4\ \mu\text{A}$:

$$t_{life}=\frac{1000\times0.7}{0.004}=175{,}000\ \text{h}\approx20\ \text{years}$$

That exceeds the cell's shelf life. Self-discharge (often 1–3% per year for lithium primary cells [Inference: chemistry-dependent]) and passivation effects then limit life, not the load.

---

### Power States and System Architecture

#### Typical MCU Power Modes

Power-mode names differ by vendor. The table shows the general hierarchy.

| Mode (generic) | CPU | Clocks | RAM | Typical Current Order of Magnitude | Wake-up Latency |
| --- | --- | --- | --- | --- | --- |
| Run | Executing | All active | Retained | Hundreds of µA/MHz to mA | None |
| Sleep (CPU halted) | Halted | Peripherals keep running | Retained | Hundreds of µA | Cycles |
| Deep sleep / Stop | Halted | Most clocks stopped, low-speed clock optionally on | Retained | Microamps | Microseconds |
| Standby | Off | Low-speed clock and RTC only | Partly or not retained | Hundreds of nA to low µA | Tens to hundreds of µs or ms |
| Shutdown / hibernate | Off | Wake pin or RTC alarm only | Lost | Tens of nA | Full boot |

Examples of vendor naming: Arm Cortex-M use `WFI`/`WFE` (wait for interrupt/event) and `SLEEPDEEP`. STM32 families offer Sleep, Stop, Standby, and Shutdown. TI MSP430 uses LPM0–LPM4.5. Nordic nRF52 uses System ON and System OFF with a low-power wake-up comparator. Always consult the reference manual for which peripherals and memory survive each mode.

```mermaid
stateDiagram-v2
    [*] --> Boot
    Boot --> Run: Init complete
    Run --> Sleep: Idle, short wait
    Run --> DeepSleep: Idle, long wait
    Sleep --> Run: Any interrupt
    DeepSleep --> Run: RTC, GPIO, comparator wake
    DeepSleep --> Standby: No state needed
    Standby --> Boot: Wake event, reinitialize
    Run --> [*]: Shutdown
```

#### Break-Even Time for Sleep Modes

A deeper sleep mode saves power but costs energy to enter and leave. It pays off only if the idle period is longer than the **break-even time**.

$$t_{BE}=\frac{E_{trans}}{P_{shallow}-P_{deep}}$$

where $E_{trans}$ is the extra energy to enter and exit the deep mode relative to the shallow mode, and $P_{shallow}$, $P_{deep}$ are the two sleep powers. If an idle gap is shorter than $t_{BE}$, stay in the shallower mode.

**Example** (illustrative): the deep mode costs 30 µJ of extra transition energy, the shallow mode draws 300 µW and the deep mode 6 µW:

$$t_{BE}=\frac{30\ \mu\text{J}}{300-6\ \mu\text{W}}\approx102\ \text{ms}$$

Idle gaps shorter than about 100 ms should use the shallow mode.

#### Power Domains and Always-On Islands

Modern SoCs split the chip into **power domains**. A small always-on domain (RTC, wake-up logic, a few registers) stays powered while the rest is gated off. Some devices add a **sensor hub** or ultra-low-power coprocessor that samples and pre-filters data while the main core sleeps, waking it only on significant events.

```mermaid
flowchart LR
    subgraph AON["Always-on domain"]
        RTC["RTC and wake timer"]
        WUP["Wake-up logic and comparators"]
        RET["Retention registers"]
    end
    subgraph LP["Low-power sensing domain"]
        SH["Sensor hub core"]
        ADC["Low-rate ADC"]
    end
    subgraph MAIN["Main compute domain (power gated)"]
        CPU["CPU cores"]
        RAD["Radio and MAC"]
        NPU["Accelerators"]
    end
    RTC --> WUP
    ADC --> SH
    SH -->|"Event of interest"| WUP
    WUP -->|"Enable power switch"| MAIN
    RET -.->|"Restore context"| CPU
```

---

### Hardware Techniques

| Technique | How It Saves Power | Notes |
| --- | --- | --- |
| Clock gating | Stops the clock to idle logic blocks, removing dynamic power | Automatic in many synthesis flows, peripherals have enable bits |
| Power gating | Cuts supply to idle domains, removing leakage too | Needs state retention or restore, isolation cells, and wake-up time |
| Voltage scaling (DVS/DVFS) | Lowers $V_{DD}$ along with frequency | Quadratic dynamic-power benefit, constrained by minimum voltage for a given frequency |
| Multi-threshold cells | High-threshold cells reduce leakage in non-critical paths | Design-time choice |
| Near-threshold and sub-threshold operation | Runs logic near the transistor threshold voltage for very low energy per operation | Low speed, higher variability, used in ultra-low-energy cores |
| Body biasing | Adjusts threshold voltage dynamically | Available on some processes (for example, FD-SOI) |
| Low-power oscillators and clock trees | 32.768 kHz crystal for timekeeping, fast-start RC oscillators | Crystal start-up time and accuracy trade off against power |
| Peripheral autonomy (DMA, event systems) | Peripherals trigger each other without waking the CPU | Example: timer triggers ADC, DMA stores results, CPU wakes only when the buffer is full |
| Hardware accelerators | Fixed-function cryptography, filtering, or neural-network blocks use less energy per operation than software | Discussed in the accelerator topic of this chapter series |
| Low-leakage memory | Retention SRAM modes, non-volatile memory (FRAM, MRAM) | FRAM offers fast, low-energy writes and instant-on behavior |
| Asynchronous and event-driven logic | No global clock, activity only when data arrives | Niche, specialized tools |

#### Memory and Energy

Memory accesses often cost more energy than arithmetic. An off-chip DRAM access is typically orders of magnitude more expensive than an on-chip register or small-SRAM access (the ratio depends on process and interface). Design guidance:

- Keep hot data and code in on-chip SRAM or tightly coupled memory.
- Use retention modes that keep only the needed SRAM banks powered.
- Prefer flash/FRAM execute-in-place settings appropriate for the wait states at the chosen frequency.
- Reduce data width and precision where accuracy allows (for example, INT8 or fixed-point instead of floating point).

#### Supply and Regulation

| Regulator Type | Efficiency Characteristics | Typical Use |
| --- | --- | --- |
| Linear (LDO) | Efficiency $\approx V_{out}/V_{in}$, low noise, simple, low quiescent current parts exist | Small voltage drops, noise-sensitive analog |
| Buck (step-down) converter | High efficiency (often over 85–90% at moderate load), switching noise | Main rail from a higher battery voltage |
| Boost / buck-boost | Generates output above or across the input range | Single-cell batteries, harvesters with variable input |
| Switched-capacitor converter | Efficient at fixed ratios, no inductor | Compact, low-power step-down or step-up |

Two points dominate low-power supply design:

1. **Quiescent current ($I_Q$)** of the regulator. A 50 µA quiescent draw would overwhelm a 2 µA sleep budget. Use regulators with nanoamp-class $I_Q$ or switch the regulator to a low-power mode during sleep.
2. **Light-load efficiency.** Many converters are efficient at tens of mA but poor at microamps. Look for PFM or burst modes and read the efficiency curve at your actual sleep and active loads.

An LDO's power loss is $P_{loss}=(V_{in}-V_{out})\,I_{load}$. Dropping 3.6 V to 1.8 V at 10 mA wastes 18 mW, and energy efficiency is about 50%.

---

### Firmware and Software Techniques

#### Principles

- **Default to sleep.** The CPU should run only while it has work. The idle loop or RTOS idle task enters a low-power mode.
- **Be event-driven.** Wake on interrupts (timer, GPIO, comparator, radio event) rather than polling.
- **Batch work.** Collect several samples and process or transmit them together to amortize wake-up and radio-start costs.
- **Minimize peripheral and clock use.** Disable unused peripherals and their clocks, and set unused GPIO pins to a defined low-leakage state (for example, analog mode or output low) so floating inputs do not draw current.
- **Avoid busy-wait delays.** Use timers and sleep.
- **Keep the radio off as much as possible.** Shorter packets, less frequent transmission, and lower transmit power (as link margin permits) save energy.
- **Choose algorithms by energy.** Fewer memory accesses and fixed-point arithmetic often beat faster-but-hungrier floating-point code.
- **Compiler optimization.** `-Os` or `-O2`, link-time optimization, and placing hot code in fast memory can reduce cycles. Measure, because the most energy-efficient setting is not always the smallest or fastest.

#### Event-Driven Sleep Loop on a Cortex-M Core

The pattern below uses the CMSIS intrinsics `__WFI` and `__disable_irq`. The disable-then-check-then-sleep sequence closes a race in which an interrupt could arrive between checking a flag and executing the sleep instruction. A pending interrupt still wakes the core from `WFI` even while interrupts are globally masked.

**Example**

```c
#include <stdint.h>
#include "cmsis_compiler.h"   /* via the device header: __WFI, __disable_irq, __enable_irq */

extern volatile uint32_t event_flags;          /* set by ISRs */
#define EV_SAMPLE_DUE   (1u << 0)
#define EV_TX_DONE      (1u << 1)

static void enter_sleep_if_idle(void)
{
    __disable_irq();
    if (event_flags == 0u) {
        SCB->SCR |= SCB_SCR_SLEEPDEEP_Msk;     /* select deep sleep, verify mode semantics in the manual */
        __DSB();
        __WFI();                               /* wakes on a pending interrupt even though IRQs are masked */
    }
    __enable_irq();                            /* the ISR now executes */
}

int main(void)
{
    system_init_low_power();                   /* clocks, GPIO states, peripheral gating */
    for (;;) {
        uint32_t ev;
        __disable_irq();
        ev = event_flags;
        event_flags = 0u;
        __enable_irq();

        if (ev & EV_SAMPLE_DUE) { sample_and_store(); }
        if (ev & EV_TX_DONE)    { radio_power_down(); }
        enter_sleep_if_idle();
    }
}
```

On Arm Cortex-M, `SLEEPONEXIT` returns the core to sleep automatically after an ISR finishes, which saves the cost of returning to the main loop when the ISR does all the work.

#### Peripheral-Driven Sampling with DMA (Pseudocode)

Letting hardware move data avoids waking the CPU for every sample.

```plaintext
Timer (low-power clock) --trigger--> ADC --sample--> DMA --> RAM buffer
CPU sleeps until the DMA "buffer full" interrupt, then processes the whole block and sleeps again.
```

A block of $N$ samples at rate $f_s$ wakes the CPU once per $N/f_s$ seconds rather than $f_s$ times per second, which reduces wake-up energy overhead by a factor of $N$.

#### RTOS Tickless Idle

A periodic system tick wakes the CPU every tick even when no task is ready. **Tickless idle** suppresses the tick during idle periods and programs a low-power timer for the next scheduled event. In FreeRTOS this is enabled with `configUSE_TICKLESS_IDLE`, and ports commonly require a low-power timer and a custom `portSUPPRESS_TICKS_AND_SLEEP` implementation. Zephyr enables a tickless kernel through its power-management and `CONFIG_TICKLESS_KERNEL` options. Exact option names vary by version.

#### Wireless Communication Energy

The radio is usually the dominant energy consumer, so protocol and parameter choices matter most.

| Technology | Typical Range and Rate | Energy Notes |
| --- | --- | --- |
| Bluetooth Low Energy (BLE) | Tens of meters, up to about 2 Mb/s PHY | Short connection events, connection interval and peripheral latency control the duty cycle, advertising for discovery |
| IEEE 802.15.4 (Zigbee, Thread, WirelessHART, ISA100.11a) | Tens of meters, 250 kb/s | Mesh networks, industrial variants use time-slotted channel hopping |
| LoRa / LoRaWAN | Kilometers, low kb/s | Very low average power, Class A devices open brief receive windows only after an uplink |
| NB-IoT / LTE-M | Cellular coverage, low rates | Power-saving mode (PSM) and extended DRX cut idle power, network configuration dominates |
| Wi-Fi | Tens of meters, high rates | High peak power, use target wake time (TWT) and long beacon intervals where supported |
| Sub-GHz proprietary | Hundreds of meters | Low power, simple stacks |
| Backscatter / ambient RF | Short range | Microwatt-class, reflects existing signals rather than generating them |

Energy per bit is the key metric:

$$E_{bit}=\frac{P_{tx}\,t_{packet}}{N_{bits}}=\frac{P_{tx}}{R}$$

where $R$ is the data rate. Higher data rates shorten the on-air time, which often reduces energy per bit even when the instantaneous transmit power is higher, provided the link budget allows it. Overhead (preamble, headers, synchronization, acknowledgments, and oscillator start-up) can exceed the payload energy for small packets, so batching payloads helps.

**Example** (illustrative): a radio draws 10 mA at 3 V (30 mW) while transmitting. A 40-byte packet (320 bits) at 250 kb/s takes 1.28 ms of air time, so $E\approx30\ \text{mW}\times1.28\ \text{ms}=38.4\ \mu\text{J}$, or 0.12 µJ per bit. Adding 1 ms of start-up at 6 mA (18 mW) adds 18 µJ, so overhead is about a third of the total.

Other radio techniques: transmit only when the measured value changes beyond a threshold (send-on-delta), aggregate data at gateways or cluster heads, use wake-up radios (a nanowatt-to-microwatt receiver that wakes the main radio), and compress or edge-process data before sending.

#### Edge Processing to Save Energy

Processing locally and sending only results can be cheaper than transmitting raw data, because the radio cost per bit often exceeds the computation cost per sample. Whether it pays off depends on the algorithm and the radio: compare the energy of computing a feature against the energy saved by transmitting fewer bits.

---

### Energy Harvesting

#### System Architecture

A harvesting system has five parts: the **transducer** that converts ambient energy to electricity, an **input conditioning and power-management stage** (rectifier, maximum-power-point tracking, voltage boost), an **energy store**, **output regulation**, and the **load** with its energy-aware firmware.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img" aria-labelledby="eh-title">
<title id="eh-title">Energy Harvesting Node Architecture (svg_diagram)</title>
<rect width="640" height="360" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Energy Harvesting Node Architecture (svg_diagram)</text>
<rect x="20" y="60" width="100" height="70" fill="#fde68a" stroke="#333333" stroke-width="1.5" />
<text x="70" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Transducer</text>
<text x="70" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PV, TEG,</text>
<text x="70" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">piezo, RF</text>
<rect x="160" y="60" width="130" height="70" fill="#dbeafe" stroke="#333333" stroke-width="1.5" />
<text x="225" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Harvester PMIC</text>
<text x="225" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Rectifier, MPPT,</text>
<text x="225" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">cold-start, boost</text>
<rect x="330" y="60" width="110" height="70" fill="#bbf7d0" stroke="#333333" stroke-width="1.5" />
<text x="385" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Energy store</text>
<text x="385" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Capacitor, supercap,</text>
<text x="385" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">thin-film battery</text>
<rect x="480" y="60" width="140" height="70" fill="#e9d5ff" stroke="#333333" stroke-width="1.5" />
<text x="550" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Output regulation</text>
<text x="550" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Buck / LDO,</text>
<text x="550" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">undervoltage lockout</text>
<line x1="120" y1="95" x2="158" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#eha)" />
<line x1="290" y1="95" x2="328" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#eha)" />
<line x1="440" y1="95" x2="478" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#eha)" />
<rect x="430" y="200" width="190" height="80" fill="#fecaca" stroke="#333333" stroke-width="1.5" />
<text x="525" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Load: MCU, sensors, radio</text>
<text x="525" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Energy-aware scheduling,</text>
<text x="525" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">duty cycling</text>
<line x1="550" y1="130" x2="550" y2="198" stroke="#333333" stroke-width="1.5" marker-end="url(#eha)" />
<polyline points="385,130 385,165 160,165 160,240 100,240" fill="none" stroke="#333333" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#eha)" />
<rect x="20" y="215" width="80" height="50" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="60" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Storage</text>
<text x="60" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">status (V_store)</text>
<polyline points="60,265 60,310 525,310 525,282" fill="none" stroke="#333333" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#eha)" />
<text x="290" y="328" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Dashed path: storage voltage informs the firmware's energy-aware scheduling</text>
<text x="320" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Solid path: harvested energy flows to the store, then through regulation to the load</text>
</svg>

#### Energy Sources and Typical Yields

Figures are order-of-magnitude estimates for small embedded transducers, and real yields vary with placement, environment, and conversion efficiency.

| Source | Transducer | Typical Power Density or Yield | Characteristics |
| --- | --- | --- | --- |
| Indoor light | Photovoltaic (PV) cell (amorphous silicon, organic, dye-sensitized, or GaAs-class cells tuned for indoor spectra) | Roughly 10–100 µW/cm² at typical office illuminance | Varies by lighting hours, spectrum, and orientation |
| Outdoor light | PV cell | Around 10–100 mW/cm² in full sun | Highest density, varies by weather, season, and dust |
| Thermal gradient | Thermoelectric generator (TEG, Seebeck effect) | Tens of µW/cm² to several mW/cm² depending on $\Delta T$ | Needs a sustained temperature difference (hot pipe, motor housing, body heat) |
| Vibration | Piezoelectric, electromagnetic, or electrostatic generator | Tens of µW to a few mW per device | Resonant harvesters tuned to the machine's dominant frequency, narrow bandwidth |
| RF (ambient) | Antenna plus rectifier (rectenna) | Nanowatts to a few µW at typical distances from ambient sources | Very low, strongly distance-dependent |
| RF (dedicated transmitter) | Rectenna with a purpose-built power transmitter | Microwatts to milliwatts at short range, limited by emission regulations | Controllable source, used by some RFID and wireless-power systems |
| Flow (air, fluid) | Micro-turbine with generator | Microwatts to milliwatts | Needs steady flow, mechanical wear |
| Motion and human kinetic | Electromagnetic or piezoelectric generators | Microwatts to milliwatts | Intermittent |
| Electromagnetic field near conductors | Current-transformer harvester on power lines or motor cables | Up to milliwatts or more, depending on the current | Well suited to industrial condition monitoring on energized conductors |

#### Photovoltaic Harvesting

Harvested power is approximately:

$$P_{PV}=A\,\eta\,G$$

where $A$ is the cell area, $\eta$ is the conversion efficiency at the operating spectrum and illuminance, and $G$ is the irradiance. A PV cell's maximum power point depends on irradiance and temperature, so harvesters use **Maximum Power Point Tracking (MPPT)**. Many small harvester ICs use the **fractional open-circuit voltage** method: the IC periodically disconnects the cell, measures its open-circuit voltage $V_{OC}$, and regulates the input to about $k\,V_{OC}$, with $k$ commonly near 0.7–0.8 for silicon-type cells [Inference: check the harvester IC and cell datasheets].

**Example** (illustrative): a 4 cm² indoor PV cell with 12% efficiency at an irradiance of about 0.5 W/m² (well-lit office, roughly 150–250 lux, depending on the source spectrum):

$$P\approx4\times10^{-4}\ \text{m}^2\times0.12\times0.5\ \text{W/m}^2=24\ \mu\text{W}$$

Over 10 lit hours per day, that yields $24\ \mu\text{W}\times36{,}000\ \text{s}\approx0.86\ \text{J}$ per day, before conversion and storage losses.

#### Thermoelectric Harvesting

A thermoelectric generator (TEG) produces an open-circuit voltage proportional to the temperature difference:

$$V_{oc}=N\,\alpha_S\,\Delta T$$

where $N$ is the number of thermocouple pairs, $\alpha_S$ is the effective Seebeck coefficient per pair, and $\Delta T$ is the temperature difference across the TEG. When the load resistance equals the TEG's internal resistance $R_{int}$, the matched-load power is:

$$P_{max}=\frac{V_{oc}^{2}}{4\,R_{int}}$$

Only a fraction of the temperature difference appears across the thermoelectric element itself, because thermal resistances of the heat sink and contacts consume part of it. Low voltages (tens to hundreds of millivolts) require a specialized ultra-low-voltage boost converter capable of starting from 20 mV or so.

**Example** (illustrative): $V_{oc}=200\ \text{mV}$ and $R_{int}=2\ \Omega$ give $P_{max}=0.2^{2}/(4\times2)=5\ \text{mW}$.

#### Vibration Harvesting

A resonant harvester behaves like a mass-spring-damper system. The mechanical resonance frequency is:

$$f_{0}=\frac{1}{2\pi}\sqrt{\frac{k}{m}}$$

The maximum extractable power under ideal conditions, at resonance with matched electrical damping, is commonly modeled as:

$$P_{max}=\frac{m\,a^{2}}{8\,\omega_{0}\,\zeta_{e}}$$

where $m$ is the proof mass, $a$ is the base acceleration amplitude, $\omega_{0}=2\pi f_{0}$, and $\zeta_{e}$ is the electrical damping ratio (equal to the mechanical damping ratio at the matched optimum). Power scales with the square of acceleration and falls off rapidly when the excitation frequency differs from $f_0$, so the harvester must be matched to the machine's dominant vibration frequency (for example, 50 or 60 Hz line frequency harmonics on motors). Broadband designs (nonlinear, frequency-tuned, or multi-resonator) trade peak output for bandwidth.

#### Radio-Frequency Harvesting

The power received by an antenna at distance $d$ from a transmitter follows the Friis free-space equation:

$$P_{r}=P_{t}\,G_{t}\,G_{r}\left(\frac{\lambda}{4\pi d}\right)^{2}$$

The rectifier conversion efficiency drops sharply at low input power (below tens of microwatts), and **cold start** can fail because the rectifier's diode thresholds are not exceeded. RF harvesting therefore suits very low-energy tasks or short-range dedicated power transmission, within regulatory limits on radiated power.

#### Power Conditioning and Harvester ICs

Dedicated harvester PMICs solve problems a generic regulator cannot:

| Function | Purpose |
| --- | --- |
| Cold start | Begins operating from very low voltage and an empty store, often with a lower-efficiency start-up circuit |
| Maximum power point tracking | Adapts the input load to the transducer's optimum |
| Boost or buck-boost conversion | Raises the low transducer voltage to a usable storage and rail voltage |
| Storage management | Charging limits, overvoltage protection, and undervoltage lockout |
| Output power-good or threshold signal | Tells the MCU when enough energy has accumulated |
| Multi-source input or source switching | Combines different transducers (for example, solar and thermal) |

The harvest-then-burst behavior arises naturally: energy accumulates in a capacitor until a voltage threshold is reached, then the load runs a burst of work until the voltage falls to a lower threshold, and the cycle repeats.

#### Energy Storage

| Storage Type | Characteristics | Considerations |
| --- | --- | --- |
| Ceramic or tantalum capacitor | Microfarads to millifarads, negligible leakage for small values, high peak current | Low energy density, good for burst buffering |
| Supercapacitor (electric double-layer capacitor) | Millifarads to farads, high cycle life, charges and discharges quickly | Higher leakage than ordinary capacitors, limited voltage per cell (around 2.5–2.7 V), voltage decays during discharge, equivalent series resistance limits high-current bursts |
| Lithium-ion capacitor | Hybrid, higher energy density than a supercapacitor, wide voltage window | Specialized charging limits |
| Thin-film solid-state battery | Microamp-hours to hundreds of microamp-hours, low self-discharge | Low peak current, small capacity |
| Rechargeable lithium-ion or lithium-polymer cell | High energy density | Charging temperature limits, finite cycle life, charge-controller complexity, safety in hazardous areas |
| Primary cell as backup | High energy density, hybrid systems keep a primary cell to cover long harvest gaps | Not rechargeable, replacement cost remains |

Energy stored in a capacitor, and the usable fraction between an operating window $V_{max}$ and $V_{min}$, are:

$$E=\tfrac{1}{2}CV^{2},\qquad E_{usable}=\tfrac{1}{2}C\left(V_{max}^{2}-V_{min}^{2}\right)$$

**Example** (illustrative): a 100 mF supercapacitor operated between 3.6 V (after a boost stage) and 2.2 V would exceed a single cell's rated voltage, so take a 1 F capacitor organized as a single cell at 2.5 V and run the system between 2.5 V and 1.8 V:

$$E_{usable}=\tfrac{1}{2}\times1\times(2.5^{2}-1.8^{2})=\tfrac{1}{2}\times(6.25-3.24)=1.505\ \text{J}$$

Supercapacitor leakage can be tens of microamps initially, which can rival the harvested current in very low-power systems, so check the leakage specification after the conditioning period.

**Example** (illustrative): a capacitor holds enough energy for a burst of $E_{burst}=200\ \mu\text{J}$ (a radio packet plus sampling) at 3.0 V with a minimum operating voltage of 2.0 V. The required capacitance, ignoring converter losses, is:

$$C\ge\frac{2E_{burst}}{V_{max}^{2}-V_{min}^{2}}=\frac{2\times200\times10^{-6}}{9-4}=80\ \mu\text{F}$$

In practice, add margin of 2× or more for converter efficiency, capacitor tolerance, aging, and equivalent series resistance voltage drop under the burst current.

#### Energy Budgeting and Neutrality

A sound design computes the energy balance over the worst-case period the device must survive without harvest (for example, weekends of darkness or a machine stopped for maintenance).

$$E_{harv}\,\eta_{chain}\ge E_{load}+E_{leak}$$



$$C_{store}\ge\frac{2\,P_{load,avg}\,t_{gap}}{\eta_{out}\left(V_{max}^{2}-V_{min}^{2}\right)}$$

where $t_{gap}$ is the longest interval without harvest and $\eta_{out}$ is the output-path efficiency.

**Example** (illustrative): the sensor node from earlier draws an average of 4 µA at 3 V, which is 12 µW. Assume harvesting stops for 2 days ($t_{gap}=172{,}800$ s) and the store works between 3.6 V and 2.2 V with $\eta_{out}=0.8$:

$$C\ge\frac{2\times12\times10^{-6}\times172{,}800}{0.8\times(12.96-4.84)}=\frac{4.147}{6.50}\approx0.64\ \text{F}$$

A supercapacitor of about 1 F (with appropriate cell balancing or a voltage-limiting strategy if stacked) would bridge the gap, and its leakage must be included in the calculation.

#### Energy-Aware Firmware for Intermittent Power

Because harvested energy is variable, firmware adapts its workload to the energy available.

| Strategy | Description |
| --- | --- |
| Energy-level-based duty cycling | Shorten the reporting interval when the store is full and lengthen it when it is low |
| Power-neutral or energy-neutral scheduling | Adjust task rates so consumption tracks the harvest on average |
| Graceful degradation | Drop optional tasks (high-rate sampling, extra radio retries, logging) when energy is scarce |
| Brown-out awareness | Detect falling supply voltage and save critical state to non-volatile memory before power is lost |
| Checkpointing (intermittent computing) | Periodically persist program state in non-volatile memory (for example, FRAM) so computation can resume after a power failure instead of restarting |
| Wait-for-threshold start | Sleep in an ultra-low-power state until the capacitor reaches the "enough for a full task" voltage |

**Example:** adaptive reporting interval based on storage voltage, with hysteresis-free bands kept simple.

```c
#include <stdint.h>

#define V_FULL_MV    3300u
#define V_GOOD_MV    2900u
#define V_LOW_MV     2500u
#define V_CRIT_MV    2200u   /* keep above the regulator and radio minimum */

extern uint32_t read_store_mv(void);      /* ADC read of a divider or PMIC status output */
extern void     radio_send_report(void);
extern void     save_state_nvm(void);

uint32_t next_interval_s(uint32_t v_mv)
{
    if (v_mv >= V_FULL_MV) return 10u;      /* energy-rich: report often */
    if (v_mv >= V_GOOD_MV) return 60u;
    if (v_mv >= V_LOW_MV)  return 300u;
    return 1800u;                           /* conserve: rare reports */
}

void on_timer_wake(void)
{
    uint32_t v = read_store_mv();
    if (v < V_CRIT_MV) {
        save_state_nvm();                   /* protect data, skip radio use */
        schedule_wake(next_interval_s(v));
        return;
    }
    radio_send_report();
    schedule_wake(next_interval_s(read_store_mv()));
}
```

Transmitting drops the storage voltage, so the firmware re-reads it after the burst. Measure the voltage under load carefully because the equivalent series resistance of the store causes a transient dip.

#### Intermittent Computing

On devices that lose power frequently (battery-free sensors), the program counter and volatile memory are lost at each outage. **Checkpointing** systems copy live registers and memory to non-volatile memory (FRAM or flash) at chosen points and restore them after the next power-up. Task-based programming models split the program into atomic tasks whose results commit to non-volatile memory only when a task completes, which keeps state consistent even if power fails mid-task. The design must ensure that re-executing a partly completed task is safe (idempotent or transactional updates).

---

### Industry 4.0 Application Patterns

| Use Case | Harvest Source | Design Notes |
| --- | --- | --- |
| Vibration condition monitoring on motors and pumps | Piezoelectric or electromagnetic harvester tuned to machine frequency, or a thermoelectric generator on the hot housing | Wake on schedule or on a vibration threshold, compute features locally (RMS, FFT peaks), transmit summaries |
| Steam-trap and pipe temperature monitoring | TEG across the pipe-to-ambient gradient | Stable, continuous source, size the heat sink carefully |
| Power cable and busbar monitoring | Current-transformer harvester | Steady power while the load current flows, plan for zero-load periods |
| Asset tracking in warehouses | Indoor PV with BLE or LoRa, or backscatter tags | Ultra-low duty cycle, location events batched |
| Building and factory environment sensing (temperature, humidity, air quality, occupancy) | Indoor PV | Reporting interval adapts to lighting schedule |
| Wireless push-button and switch | Kinetic (piezo or electromagnetic) energy per press | Energy per press is tens to hundreds of microjoules, enough for a short radio frame |
| Tire, rotating-shaft, and moving-part sensors | Rotational or vibration harvesting | Slip rings unavailable, batteries hard to replace |
| Hazardous areas | Intrinsically safe energy storage and harvesting | Certification limits stored energy and surface temperature, consult the applicable standards (for example, IEC 60079) |
| Remote field equipment (pipelines, tanks, agricultural sites) | Outdoor PV plus supercapacitor or battery | Seasonal and weather margins dominate sizing |

#### Worked System Example: Vibration-Powered Wireless Motor Monitor

A node attaches to a motor housing and reports the vibration spectrum summary every minute.

```mermaid
flowchart LR
    V["Motor vibration at about 50 Hz harmonics"] --> P["Resonant piezo harvester"]
    P --> H["Harvester PMIC: rectifier and boost"]
    H --> S["Supercapacitor store"]
    S --> R["Regulator to 1.8 V rail"]
    R --> M["Low-power MCU with sensor hub"]
    M --> A["Accelerometer in low-power mode"]
    M --> T["BLE radio burst"]
    S -. "Voltage threshold signal" .-> M
```

Energy budget (illustrative):

| Item | Value |
| --- | --- |
| Harvester output at motor vibration | about 100 µW average |
| Sleep, RTC, and accelerometer wake-on-motion | about 3 µW |
| Measurement burst: 20 ms of accelerometer sampling and feature extraction at about 2 mA, 1.8 V | about 72 µJ |
| BLE advertising or short connection event | about 100 µJ |
| Reporting interval | 60 s |

Energy per cycle: $72+100=172\ \mu\text{J}$ plus $3\ \mu\text{W}\times60\ \text{s}=180\ \mu\text{J}$ of sleep, totaling about 352 µJ per minute, or about 5.9 µW average. Even with conversion losses of 50%, about 12 µW is needed against about 100 µW harvested, leaving margin. The margin allows shorter reporting intervals when the motor is running, and the store covers the periods when the motor is idle.

---

### Measurement and Validation

Measuring low-power devices is difficult because current spans many orders of magnitude (nanoamps in sleep, tens of milliamps in radio bursts) and changes within microseconds.

| Method | Strengths | Limitations |
| --- | --- | --- |
| Bench multimeter with a series shunt | Simple | Range switching and burden voltage distort bursty loads, averaging hides peaks |
| Source-measure unit (SMU) | Very wide dynamic range, sets the supply voltage | Sample rate may be limited for fast bursts |
| Dedicated low-power analyzers (for example, Nordic Power Profiler Kit II, Qoitech Otii, Keysight and similar instruments) | Autoranging, fast sampling, synchronized with GPIO markers, energy integration | Cost, instrument-specific software |
| Oscilloscope with a sense resistor or current probe | Shows fast transients | Limited resolution at microamp levels, use a high-side amplifier for wide dynamic range |
| On-chip or PMIC fuel gauge and energy counters | In-field monitoring | Coarse resolution |

**Good practices**

- Toggle a spare GPIO at the start and end of each firmware phase and record it with the current, so each energy contribution can be attributed to code.
- Integrate current over a full duty cycle to get energy per cycle. Averaging over several cycles reduces noise.
- Measure at the temperatures, supply voltages, and radio conditions of the deployment. Sleep current at 25 °C is optimistic.
- Disconnect debug probes before measuring sleep current, because the debug interface and pull-ups can leak significant current.
- Verify the state of unused pins, external pull-ups, and sensor supplies, which commonly hide microamp-level leakage.
- Characterize the harvester separately: measure harvested power versus the real ambient conditions over days, not just bench conditions.
- Model with conservative assumptions: derate the harvest for dust, shading, and seasonal variation, and derate storage for aging and temperature.

---

### Reliability, Safety, and Security

#### Reliability

- Supercapacitors and batteries age, and capacity and equivalent series resistance degrade with temperature and time. Size with end-of-life values, and plan operating-temperature limits for charging.
- Brown-out behavior: a slowly collapsing supply can leave the MCU, flash, or sensors in undefined states. Use a supply supervisor or the MCU's brown-out detector, and design non-volatile writes so a power loss mid-write cannot corrupt stored data (for example, write-then-validate schemes).
- Harvesters in industrial settings face oil, dust, vibration, and temperature cycling. Verify ingress protection, connector reliability, and mechanical fatigue.
- Harvest variability means functions needing guaranteed operation must have guaranteed energy, for example a primary-cell backup or a minimum energy reserve reserved for safety-related reporting.

#### Safety

- Lithium cells and large capacitors store energy that can cause heat or sparks if short-circuited. Use protection circuits (current limiting, overvoltage and undervoltage protection, thermal limits).
- In explosive atmospheres, stored energy and surface temperature must satisfy the protection concept's limits (for example, intrinsic safety), and certification is required.
- Do not use harvested-power availability as the only input to a safety function. Safety functions require deterministic, guaranteed power and defined failure behavior.

#### Security

| Threat | Mitigation |
| --- | --- |
| Power-analysis side channels (the current waveform leaks cryptographic operations) | Constant-time code, hardware crypto engines with side-channel countermeasures, noise injection |
| Energy-depletion attacks (an attacker forces frequent wake-ups or radio use to drain the battery) | Rate limiting, authenticated wake-up, ignoring unauthenticated requests, sleeping through unauthorized traffic |
| Tampering with intermittent-computing state in non-volatile memory | Authenticated or encrypted checkpoints, integrity checks on restore |
| Insecure over-the-air updates that consume scarce energy | Energy check before update, resumable signed updates, rollback protection |
| Spoofed wake-up signals (for wake-up radios) | Address filtering and authentication in the wake-up receiver where available |

Cryptographic operations cost energy. Hardware accelerators (AES, SHA, elliptic-curve engines) typically use far less energy per operation than software, which makes security practical on small energy budgets.

---

### Design Methodology and Checklist

```mermaid
flowchart TD
    A["Define task, reporting interval, and lifetime or energy target"] --> B["Estimate load energy per cycle and sleep power"]
    B --> C{"Battery only can meet lifetime"}
    C -- Yes --> D["Size battery with derating, select low-leakage parts"]
    C -- No --> E["Survey ambient energy at the install site"]
    E --> F["Select transducer, harvester PMIC, and storage"]
    F --> G["Compute energy balance and worst-case gap"]
    G --> H{"Energy neutral with margin"}
    H -- No --> I["Reduce load, raise harvest area, enlarge storage, or add backup cell"]
    I --> B
    H -- Yes --> D
    D --> J["Build prototype, measure with marker GPIOs"]
    J --> K{"Measured power meets budget"}
    K -- No --> L["Find leaks: pins, regulators, radio settings, wake-ups"]
    L --> J
    K -- Yes --> M["Validate in field conditions over full temperature and seasonal range"]
```

| Area | Checklist Item |
| --- | --- |
| Architecture | Is the MCU's deepest mode compatible with the wake-up latency and state-retention needs? |
| Supply | Is the regulator's quiescent current below a small fraction of the sleep budget? Is light-load efficiency acceptable? |
| Pins | Are all unused pins and external components in a defined low-leakage state? |
| Clocks | Are unused clocks and peripherals gated? Is a low-power timer driving wake-ups? |
| Software | Are there any polling loops or busy waits? Is tickless idle enabled in the RTOS? |
| Radio | Are packets batched, payloads minimized, connection parameters tuned, and retries bounded? |
| Harvest | Is yield derated for installation conditions? Is cold start verified from an empty store? |
| Storage | Does the store cover the longest harvest gap with end-of-life margins, and is its leakage accounted for? |
| Brown-out | Is state saved safely on power loss and restored correctly afterward? |
| Validation | Is energy measured per cycle in the field, across temperature, for weeks? |

---

### Common Pitfalls

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Optimizing active power while ignoring sleep current | Battery life far shorter than computed | Compute charge per cycle, measure real sleep current with all peripherals and pins configured |
| Regulator quiescent current too high | Sleep current dominated by the regulator | Choose a nanoamp-class regulator or bypass it in sleep |
| Floating or badly biased GPIO | Microamp-level leakage | Set unused pins to analog mode or a driven level, avoid contention with external pull-ups |
| Debugger or programmer attached during measurement | Misleadingly high sleep current | Disconnect the debug link, use a dedicated measurement setup |
| Underestimating radio start-up and protocol overhead | Energy per packet much higher than payload suggests | Measure complete radio events including oscillator start and acknowledgments |
| Sleeping in a deep mode for gaps shorter than break-even | Higher energy than the shallow mode | Compute break-even time, choose the mode by expected idle duration |
| Using peak ambient conditions for harvest sizing | Node browns out in darkness or at low vibration | Design for the worst-case and average yield, with storage margin |
| Ignoring supercapacitor leakage and equivalent series resistance | Store never fills, voltage sags under burst | Check leakage at operating voltage and temperature, add a burst-buffer capacitor |
| Harvester cold-start failure | System never starts from an empty store | Verify cold-start voltage and power at the lowest harvest level, add a start-up reserve |
| Not handling brown-out | Corrupted non-volatile data, stuck firmware | Supply supervisor, atomic or journaled writes, verified restore |
| Frequent wake-ups from noisy sensors or interrupts | Higher than expected average current | Use thresholds and filtering in hardware, batch data |
| Timer drift and clock choice ignored | Lost synchronization or excess listening time in wireless protocols | Budget clock accuracy, guard times, and crystal start-up energy |
| Overlooking temperature | Leakage and self-discharge higher, harvest lower | Characterize over the full industrial range |
| Energy-depletion attack surface | Battery drains under hostile traffic | Authenticate wake-ups and rate-limit responses |

---

**Conclusion**

Low-power design treats energy as the primary resource: choose a platform with deep, fast-wake sleep modes, keep the device asleep almost all the time, batch and minimize the most expensive operation (usually the radio), and verify everything with instruments that resolve nanoamps and microsecond bursts. Energy harvesting extends that discipline: it replaces a fixed battery with a flow of ambient energy that is small, variable, and site-specific, so the design must be justified by an energy balance that includes conversion losses, storage leakage, and the longest interval without harvest. Robust systems pair the harvester with a properly sized store, an energy-aware scheduler, brown-out-safe state handling, and security measures against energy-depletion and side-channel attacks. Safety functions should not depend on harvested power alone.

**Related Topics**

- Dynamic voltage and frequency scaling and power-management frameworks (Linux runtime power management, Zephyr power management)
- Ultra-low-power wireless protocols (BLE connection parameters, LoRaWAN Class A operation, NB-IoT PSM and eDRX, wake-up radios)
- Maximum power point tracking algorithms and harvester IC selection
- Battery chemistry, fuel gauging, and battery-management systems
- Supercapacitor sizing, leakage, and balancing
- Intermittent computing and non-volatile processors (FRAM and MRAM-based systems)
- Backscatter communication and ambient RF power transfer
- Power-analysis side channels and low-energy cryptography
- TinyML and always-on sensing for energy-constrained devices
- Intrinsic safety and hazardous-area certification for harvesting nodes
- Energy measurement tooling, power profiling, and energy-aware software development
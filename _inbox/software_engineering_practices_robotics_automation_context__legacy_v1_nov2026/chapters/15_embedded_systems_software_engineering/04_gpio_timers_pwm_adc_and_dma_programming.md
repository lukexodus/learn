## GPIO, Timers, PWM, ADC, and DMA Programming


### 1. Overview and Motivation

Microcontroller peripherals are the interface between firmware and the physical world. Five peripheral families account for most of the I/O in robotics and automation controllers:

- **GPIO (General-Purpose Input/Output)**: digital pins for switches, limit sensors, enable lines, LEDs, and chip selects.
- **Timers/counters**: hardware counters that generate time bases, capture input edges, and drive outputs without CPU intervention.
- **PWM (Pulse-Width Modulation)**: timer outputs whose duty cycle encodes an analog quantity, used for motor drives, servos, heaters, and dimming.
- **ADC (Analog-to-Digital Converter)**: converts voltages (current shunts, potentiometers, thermistors, battery voltage) into integers.
- **DMA (Direct Memory Access)**: a bus master that moves data between peripherals and memory without CPU involvement.

These peripherals are **memory-mapped**: each register has a fixed address in the peripheral region of the address space, and firmware reads and writes it like a variable. The peripheral's behavior is entirely determined by the values written to those registers. Because register semantics are vendor-specific, this reference uses **STM32 (ARM Cortex-M, CMSIS register-level style)** for concrete code and notes the general pattern that transfers to other families (NXP, TI, Microchip, Nordic, ESP32, RISC-V parts). Register names, bit positions, and reset values must always be confirmed against the device reference manual.

**Key Points**

- A peripheral is unusable until its **clock is enabled** and, for pins, the **pin function is configured**.
- Hardware offloading (timer-triggered ADC, ADC-to-memory DMA, PWM with hardware dead-time) yields deterministic timing that software loops cannot match.
- Correct register access requires attention to `volatile`, read-modify-write races, write-1-to-clear semantics, and bus write latency.
- The typical high-performance chain is: **timer event → ADC trigger → DMA transfer → interrupt or half-transfer callback → control algorithm → PWM compare update**.

### 2. Memory-Mapped Register Access

#### 2.1 The access model

A peripheral register is declared as a `volatile` pointer or struct member so the compiler does not cache, reorder away, or eliminate accesses.

```c
#include <stdint.h>

#define GPIOA_BASE   0x40020000UL
#define GPIOA_ODR    (*(volatile uint32_t *)(GPIOA_BASE + 0x14UL))

GPIOA_ODR |= (1UL << 5);     /* read-modify-write: set PA5 */
GPIOA_ODR &= ~(1UL << 5);    /* clear PA5 */
```

CMSIS device headers wrap this in register structs (`GPIOA->ODR`, `TIM1->CCR1`), with `_Pos` and `_Msk` macros for bit fields.

#### 2.2 Register access idioms

| Idiom | Description | Caveat |
| --- | --- | --- |
| Read-modify-write (`REG |= mask`) | Changes selected bits, preserves others | Not atomic: an interrupt that modifies the same register between read and write loses an update |
| Bit-set/reset register (`BSRR`) | Write-only register: writing bit $n$ sets pin $n$, writing bit $n+16$ resets it | Atomic, no read-modify-write required |
| Bit-banding / bit-band alias (Cortex-M3/M4) | Each bit in a region maps to a word address | Not available on Cortex-M0/M7/M33 and later, so it is not portable |
| Write-1-to-clear (W1C) status flags | Writing 1 clears the flag, writing 0 has no effect | Using `|=` on a W1C register can clear other pending flags unintentionally |
| Read-to-clear flags | Reading a data or status register clears the flag | Debugger register views can clear flags as a side effect |
| Reserved bits | Must be preserved or written as documented | Writing arbitrary values to reserved bits may be undefined |

#### 2.3 Clock gating

Nearly every peripheral is clock-gated by default to save power. Accessing a peripheral register with its clock disabled typically returns zero or raises a bus fault, depending on the device.

```c
RCC->AHB1ENR |= RCC_AHB1ENR_GPIOAEN;   /* enable GPIOA clock */
(void)RCC->AHB1ENR;                    /* dummy read: ensures the write has taken effect
                                          before the next peripheral access on some parts */
```

The dummy read after a clock-enable write is recommended in some vendor errata to cover a short delay before the peripheral becomes accessible.

### 3. GPIO

#### 3.1 Pin architecture

Each GPIO pin contains an input buffer, an output driver, and configurable resistors, all behind a multiplexer that selects between GPIO function and alternate peripheral functions.

```mermaid
flowchart LR
    subgraph PIN["GPIO pin internals (typical)"]
        IN["Input data register IDR"]
        SCH["Schmitt trigger"]
        PUPD["Pull-up / pull-down"]
        OUT["Output data register ODR"]
        DRV["Output driver: push-pull or open-drain"]
        AF["Alternate function mux"]
    end
    PAD["Physical pad"] --> PUPD
    PUPD --> SCH --> IN
    OUT --> DRV
    AF --> DRV
    DRV --> PAD
    ANALOG["Analog path to ADC/DAC"] --- PAD
```

#### 3.2 Pin modes

| Mode | Use | Notes |
| --- | --- | --- |
| Input floating | External signal drives the line | Never leave unconnected inputs floating in production, since noise causes spurious toggling and extra current |
| Input with pull-up/pull-down | Buttons, open-collector sensors | Internal resistors are weak (tens of kΩ) and may be inadequate for noisy environments |
| Output push-pull | LEDs, enable lines, logic-level signals | Actively drives both high and low |
| Output open-drain | I²C, shared interrupt lines, level shifting | Drives low only; requires an external or internal pull-up |
| Alternate function | UART, SPI, timer outputs | Selected by an alternate-function number per pin |
| Analog | ADC/DAC/comparator inputs | Disconnects the digital buffer, which avoids leakage and shoot-through when the pin sits near mid-rail |

Output **speed/slew rate** settings trade edge sharpness against electromagnetic emissions and ringing. Use the slowest setting that meets timing.

#### 3.3 Configuration example

```c
void gpio_init_example(void)
{
    RCC->AHB1ENR |= RCC_AHB1ENR_GPIOAEN | RCC_AHB1ENR_GPIOCEN;

    /* PA5: push-pull output, low speed, no pull (status LED) */
    GPIOA->MODER   = (GPIOA->MODER & ~(3UL << (5U * 2U))) | (1UL << (5U * 2U));
    GPIOA->OTYPER &= ~(1UL << 5U);
    GPIOA->OSPEEDR &= ~(3UL << (5U * 2U));
    GPIOA->PUPDR   &= ~(3UL << (5U * 2U));

    /* PC13: input with pull-up (limit switch, active low) */
    GPIOC->MODER &= ~(3UL << (13U * 2U));
    GPIOC->PUPDR  = (GPIOC->PUPDR & ~(3UL << (13U * 2U))) | (1UL << (13U * 2U));
}

static inline void led_on(void)  { GPIOA->BSRR = (1UL << 5U);        }  /* atomic set   */
static inline void led_off(void) { GPIOA->BSRR = (1UL << (5U + 16U)); }  /* atomic reset */
static inline int  limit_hit(void) { return (GPIOC->IDR & (1UL << 13U)) == 0U; }
```

#### 3.4 Input conditioning: debouncing and filtering

Mechanical contacts bounce for typically 1 to 20 ms. Common software approaches:

- **Sampling counter**: sample at a fixed tick (e.g., 1 kHz) and accept a state change after $N$ consecutive identical samples.
- **Shift-register filter**: shift each sample into a byte and accept a transition when the byte is `0x00` or `0xFF`.
- **Interrupt plus timer**: the edge interrupt starts a one-shot timer, and the state is sampled when it expires.

```c
typedef struct { uint8_t history; uint8_t stable; } debounce_t;

/* Call at a fixed rate, e.g., 1 kHz */
void debounce_update(debounce_t *d, uint8_t raw)
{
    d->history = (uint8_t)((d->history << 1) | (raw & 1U));
    if (d->history == 0xFFU) d->stable = 1U;
    else if (d->history == 0x00U) d->stable = 0U;
}
```

Hardware options (RC filter with Schmitt trigger, digital input glitch filters on some MCUs) reduce CPU load and protect against electrical noise.

#### 3.5 External interrupts (EXTI)

GPIO lines can be routed to an external interrupt controller with rising, falling, or both-edge triggers. On STM32 the routing is selected in `SYSCFG->EXTICR`, and each EXTI line accepts only one port's pin of the same index at a time (PA0 and PB0 cannot both drive line 0). Pending flags are cleared by writing 1 to `EXTI->PR` (`PR1` on newer parts). Refer to the vendor manual for the exact register set.

#### 3.6 Electrical considerations for automation

- **Never exceed** the pin's absolute maximum current and voltage. GPIO pins typically source or sink only a few to tens of mA. Use transistors, MOSFET drivers, or optocouplers for relays, solenoids, and 24 V industrial I/O.
- **5 V tolerance** is pin- and device-specific (often marked "FT" in datasheets).
- Add **series resistors and protection** (TVS, clamp diodes) on lines leaving the enclosure.
- Configure unused pins as analog or output-low per vendor recommendation to reduce noise and consumption.
- Set **safe reset states** using external pull resistors for actuator-enable pins, since GPIO pins are high-impedance until firmware configures them.

### 4. Timers and Counters

#### 4.1 Basic timer architecture

A timer consists of a **prescaler**, a **counter**, an **auto-reload register**, and (on general-purpose and advanced timers) **capture/compare channels**.

$$f_{CNT} = \frac{f_{TIMCLK}}{PSC + 1}$$



$$f_{update} = \frac{f_{CNT}}{ARR + 1} = \frac{f_{TIMCLK}}{(PSC + 1)(ARR + 1)}$$

where $PSC$ is the prescaler register value and $ARR$ is the auto-reload value. The counter counts from 0 to $ARR$ and then generates an **update event** (UEV), reloading and optionally raising an interrupt or DMA request.

```mermaid
flowchart LR
    CLK["Timer input clock TIMxCLK"] --> PSC["Prescaler /(PSC+1)"]
    PSC --> CNT["Counter CNT"]
    ARR["Auto-reload ARR"] --> CMP1{"CNT == ARR?"}
    CNT --> CMP1
    CMP1 -->|"yes"| UEV["Update event: reload, interrupt, DMA request, TRGO"]
    CCR["Capture/Compare CCRx"] --> CMP2{"CNT == CCRx?"}
    CNT --> CMP2
    CMP2 --> OC["Output compare: toggle, set, clear, PWM"]
```

**Timer clock subtlety**: on STM32, if the APB prescaler is not 1, the timer input clock is typically doubled relative to the APB bus clock. Always compute from the actual `TIMxCLK` frequency the clock tree provides. Errors here are a frequent cause of "PWM frequency is off by 2x".

#### 4.2 Timer modes

| Mode | Function | Robotics use |
| --- | --- | --- |
| Time base / periodic interrupt | Fixed-rate update events | Control-loop scheduler, sampling clock |
| Output compare | Change output pin state when CNT matches CCR | Precise pulse generation, stepper step signals |
| PWM output | Automatic set/clear at compare and reload | Motor drive, servo, heater |
| Input capture | Latch CNT on external edge | Pulse width and frequency measurement, ultrasonic echo, tachometer |
| PWM input | Two capture channels measure period and duty | RC receiver signals, PWM-encoded sensors |
| Encoder interface | Counts quadrature A/B edges in hardware | Position and velocity from incremental encoders |
| One-pulse mode | Generates a single pulse after a trigger | Trigger delays, watchdog-style outputs |
| Master/slave triggering | One timer's update or compare event (TRGO) triggers or gates another | Synchronized multi-axis loops, ADC triggering |
| Counting modes | Up, down, center-aligned (up/down) | Center-aligned PWM for motor control |

#### 4.3 Periodic timer with interrupt

```c
/* 1 kHz system tick using TIM6 (basic timer), assuming TIM6CLK = 84 MHz */
void tim6_init_1khz(void)
{
    RCC->APB1ENR |= RCC_APB1ENR_TIM6EN;
    TIM6->PSC = 84U - 1U;              /* 84 MHz / 84 = 1 MHz counter clock */
    TIM6->ARR = 1000U - 1U;            /* 1 MHz / 1000 = 1 kHz update */
    TIM6->EGR = TIM_EGR_UG;            /* force update to load PSC/ARR shadow registers */
    TIM6->SR  = 0U;                    /* clear the flag set by the forced update */
    TIM6->DIER |= TIM_DIER_UIE;
    NVIC_SetPriority(TIM6_DAC_IRQn, 5U);
    NVIC_EnableIRQ(TIM6_DAC_IRQn);
    TIM6->CR1 |= TIM_CR1_CEN;
}

void TIM6_DAC_IRQHandler(void)
{
    if (TIM6->SR & TIM_SR_UIF) {
        TIM6->SR = ~TIM_SR_UIF;        /* clear flag */
        g_ms_ticks++;
    }
}
```

**Preload and shadow registers**: PSC, ARR, and CCR normally have shadow registers, and new values take effect at the next update event. Setting `ARPE` (auto-reload preload) and `OCxPE` (output compare preload) prevents a mid-cycle write from producing a glitched period or pulse. Writing `EGR.UG` forces an immediate update at initialization.

#### 4.4 Input capture: pulse width and frequency

```c
/* TIM2 CH1 captures rising edges; period = difference of successive captures */
static volatile uint32_t s_last, s_period_ticks;

void TIM2_IRQHandler(void)
{
    if (TIM2->SR & TIM_SR_CC1IF) {
        uint32_t now = TIM2->CCR1;             /* reading CCR1 clears CC1IF */
        s_period_ticks = now - s_last;         /* unsigned arithmetic handles counter wraparound */
        s_last = now;
    }
}
```

Unsigned subtraction produces the correct elapsed count across a counter overflow as long as no more than one full counter period passes between captures. For very low input frequencies, count overflow events or extend the counter width with chained timers. Also watch for **capture overrun** (`CCxOF`) when interrupts are serviced slower than the input rate.

Frequency from a measured period:

$$f_{in} = \frac{f_{CNT}}{\Delta N}$$

where $\Delta N$ is the tick difference between successive captures.

#### 4.5 Quadrature encoder interface

In encoder mode the timer counter increments or decrements according to the phase relationship of channels A and B, providing hardware position tracking with no CPU load.

```c
void encoder_init(void)
{
    /* TIM3 CH1/CH2 on PA6/PA7, alternate function configured elsewhere */
    RCC->APB1ENR |= RCC_APB1ENR_TIM3EN;
    TIM3->SMCR = (TIM3->SMCR & ~TIM_SMCR_SMS) | 3U;   /* encoder mode 3: count on both TI1 and TI2 edges */
    TIM3->CCMR1 = (1U << 0) | (1U << 8);              /* CC1S=01, CC2S=01: inputs mapped to TI1, TI2 */
    TIM3->CCMR1 |= (0x3U << 4) | (0x3U << 12);        /* input filters, sample-count dependent */
    TIM3->ARR = 0xFFFFU;
    TIM3->CR1 |= TIM_CR1_CEN;
}

int32_t encoder_position(void)          /* extend 16-bit hardware counter to 32-bit */
{
    static uint16_t last;
    static int32_t  total;
    uint16_t now = (uint16_t)TIM3->CNT;
    total += (int16_t)(now - last);     /* signed 16-bit difference handles wrap in both directions */
    last = now;
    return total;
}
```

The extension function must be called often enough that the encoder cannot move more than half the counter range (32767 counts) between calls.

Velocity estimation options:

- **Fixed-window counting (M method)**: $\omega \approx \Delta N_{counts} / T_s$, best at high speed.
- **Period measurement (T method)**: time between encoder edges, best at low speed.
- **Combined M/T method**: switches or blends both.

Angular velocity from encoder counts, where $N_{ppr}$ is the pulses per revolution and the decoding multiplier is 4 for x4 quadrature:

$$\omega = \frac{2\pi \cdot \Delta N}{4 N_{ppr} \cdot T_s}$$

#### 4.6 Timer synchronization and triggering

The **trigger output (TRGO)** of a master timer can be programmed to emit on update, compare, or enable. Slave timers or the ADC can use it as a trigger. This creates deterministic, jitter-free chains without software.

```mermaid
flowchart LR
    T1["Advanced timer TIM1: center-aligned PWM"] -->|"TRGO / CC4 event"| ADCT["ADC external trigger"]
    ADCT --> ADCC["ADC converts current sense"]
    ADCC -->|"DMA request"| DMA["DMA writes samples to RAM"]
    DMA -->|"transfer-complete IRQ"| ISR["Control ISR"]
    ISR -->|"update CCRx"| T1
```

### 5. PWM

#### 5.1 Fundamentals

PWM produces a periodic square wave whose average value is proportional to duty cycle $D$:

$$D = \frac{t_{on}}{T_{pwm}} = \frac{CCR}{ARR + 1}$$

(for edge-aligned up-counting PWM mode 1, where the output is high while $CNT < CCR$).

$$V_{avg} = D \cdot V_{supply}$$



$$f_{pwm} = \frac{f_{TIMCLK}}{(PSC + 1)(ARR + 1)}$$

**Resolution** in bits for a given frequency:

$$N_{bits} = \log_2 (ARR + 1)$$

so raising $f_{pwm}$ at a fixed timer clock reduces resolution.

**Example**

For $f_{TIMCLK} = 168$ MHz, $PSC = 0$, and a target $f_{pwm} = 20$ kHz:

$$ARR + 1 = \frac{168 \times 10^6}{20 \times 10^3} = 8400$$

For a center-aligned mode (up/down counting), the effective period is $2 \cdot ARR$ counts, so the frequency halves for the same ARR, and $ARR$ should be $4200$ to reach 20 kHz. Resolution in edge-aligned mode is about $\log_2(8400) \approx 13.0$ bits.

**Output**

```plaintext
Edge-aligned:    ARR+1 = 8400, resolution ~ 13.04 bits, duty step = 1/8400 = 0.0119 %
Center-aligned:  ARR   = 4200, effective period = 8400 counts, 20 kHz
```

#### 5.2 Edge-aligned versus center-aligned

| Property | Edge-aligned | Center-aligned |
| --- | --- | --- |
| Counter direction | Up (or down) only | Up then down |
| Pulse position | All channels rise together | Pulses centered on the period midpoint |
| Harmonics | More low-order content | Lower, better-balanced current ripple in multi-phase drives |
| ADC sampling | Sample point placement more constrained | Sampling at counter peak or valley captures the average current cleanly |
| Typical use | LEDs, servos, heaters | BLDC/PMSM/three-phase inverters |

#### 5.3 PWM configuration example

```c
/* TIM1 CH1 on PA8, 20 kHz, edge-aligned PWM mode 1, TIM1CLK = 168 MHz */
void pwm_init(void)
{
    RCC->APB2ENR |= RCC_APB2ENR_TIM1EN;
    /* GPIO PA8 set to alternate function AF1 elsewhere */

    TIM1->PSC  = 0U;
    TIM1->ARR  = 8400U - 1U;
    TIM1->CCR1 = 0U;                                      /* start at 0 % duty */

    TIM1->CCMR1 = (TIM1->CCMR1 & ~TIM_CCMR1_OC1M) | (6U << TIM_CCMR1_OC1M_Pos);  /* PWM mode 1 */
    TIM1->CCMR1 |= TIM_CCMR1_OC1PE;                        /* preload CCR1 */
    TIM1->CR1   |= TIM_CR1_ARPE;                           /* preload ARR */
    TIM1->CCER  |= TIM_CCER_CC1E;                          /* enable channel output */
    TIM1->BDTR  |= TIM_BDTR_MOE;                           /* main output enable (advanced timers only) */
    TIM1->EGR    = TIM_EGR_UG;
    TIM1->CR1   |= TIM_CR1_CEN;
}

void pwm_set_duty(float duty)                              /* 0.0 .. 1.0 */
{
    if (duty < 0.0f) duty = 0.0f;
    if (duty > 1.0f) duty = 1.0f;
    TIM1->CCR1 = (uint32_t)(duty * (float)(TIM1->ARR + 1U));
}
```

The main-output-enable bit (`MOE`) is a common omission on advanced timers, which leaves outputs silent even with everything else configured.

#### 5.4 Advanced PWM features for power electronics

- **Complementary outputs with dead-time insertion**: a half-bridge with two switches must never conduct both simultaneously (shoot-through). The timer generates `CHx` and `CHxN` outputs with a programmable dead-time $t_{dead}$ between one turning off and the other turning on.

$$t_{dead} \ge t_{off,max} - t_{on,min} + t_{margin}$$

where $t_{off,max}$ is the worst-case turn-off delay of the switch and driver, $t_{on,min}$ is the minimum turn-on delay, and $t_{margin}$ is a safety allowance (all from the power stage datasheets).

- **Break input**: an external hardware signal (overcurrent comparator, safety relay, e-stop) forces PWM outputs to a programmed idle state within nanoseconds, independent of software. The break state must be chosen so the power stage is off, and re-enabling should be an explicit software action.
- **Register preload and update synchronization**: with several channels, load new compare values into preload registers and apply them together at the update event so all phases change coherently.
- **Repetition counter**: fires update events every $N+1$ periods, allowing lower-rate control ISRs with high-rate PWM.
- **Output polarity** (`CCxP`, `CCxNP`) and **idle state** (`OISx`, `OISxN`) settings determine active-high/low behavior and the pin state during break or when disabled.

#### 5.5 Servo and hobby-class PWM

Standard RC servos expect a pulse every 20 ms (50 Hz), with a 1.0 to 2.0 ms pulse width mapping to the travel range (typical, but check the servo datasheet, since some extend to 0.5 to 2.5 ms).

```c
/* 50 Hz, 1 us per tick: PSC = 84-1 (TIM clock 84 MHz), ARR = 20000-1 */
void servo_set_us(uint16_t pulse_us)
{
    if (pulse_us < 1000U) pulse_us = 1000U;
    if (pulse_us > 2000U) pulse_us = 2000U;
    TIM4->CCR1 = pulse_us;              /* 1 tick = 1 us, so CCR equals pulse width in us */
}
```

#### 5.6 PWM frequency selection

| Load | Typical frequency | Reasoning |
| --- | --- | --- |
| RC servo | 50 Hz | Protocol-defined |
| Small brushed DC motor | 1 to 20 kHz | Above audible range at 20 kHz, higher lowers current ripple but raises switching loss |
| BLDC/PMSM inverter | 8 to 40 kHz | Balance of ripple, audible noise, switching loss, and control-loop rate |
| LED dimming | 200 Hz to several kHz | Avoid visible flicker and camera banding |
| Heaters | Low frequency, often slow-cycle or phase control | Thermal inertia allows slow switching |

These are typical ranges rather than rules, and the correct value depends on the power stage and load inductance.

### 6. ADC

#### 6.1 Conversion fundamentals

Most MCU ADCs are **successive-approximation (SAR)** converters. An $N$-bit ADC with reference voltage $V_{REF}$ has resolution (one least significant bit) of:

$$LSB = \frac{V_{REF}}{2^N}$$

and the digital code for input $V_{in}$ is:

$$code = \left\lfloor \frac{V_{in}}{V_{REF}} \cdot 2^N \right\rfloor$$

The inverse (with a mid-code offset omitted for simplicity):

$$V_{in} \approx \frac{code}{2^N} \cdot V_{REF}$$

**Example**

A 12-bit ADC with $V_{REF} = 3.3$ V has $LSB = 3.3 / 4096 \approx 0.806$ mV. A reading of 2048 corresponds to about 1.65 V.

**Nyquist criterion**: to avoid aliasing, the sample rate $f_s$ must satisfy:

$$f_s > 2 f_{max}$$

where $f_{max}$ is the highest frequency component present in the signal. In practice an analog **anti-aliasing low-pass filter** ahead of the ADC removes content above $f_s/2$, and sampling rates of several times the signal bandwidth are common.

**Conversion time** is the sum of the sampling time and the conversion cycles:

$$t_{conv} = \frac{N_{sample} + N_{conv}}{f_{ADCCLK}}$$

For STM32 12-bit conversion, $N_{conv} = 12$ cycles (verify per family), and $N_{sample}$ is selectable (for example 3 to 480 cycles).

#### 6.2 Source impedance and sampling time

The ADC input is a small **sample-and-hold capacitor** $C_{ADC}$ (pF range) charged through the source resistance $R_{source}$ plus the internal switch resistance. For the capacitor to settle to within half an LSB:

$$t_{sample} \ge (R_{source} + R_{ADC}) \cdot C_{ADC} \cdot \ln(2^{N+1})$$

High-impedance sources (thermistor dividers with large resistors) need long sampling times or a **buffer amplifier**, or the reading will be too low and dependent on the previous channel (crosstalk between multiplexed channels). A small capacitor at the pin acts as a charge reservoir and reduces the source impedance seen during sampling.

#### 6.3 Conversion modes

| Mode | Behavior | Use |
| --- | --- | --- |
| Single conversion | One channel, one sample per trigger | Occasional readings |
| Continuous | Restarts automatically | Free-running monitoring |
| Scan | Converts a sequence of channels in order | Multi-sensor acquisition |
| Discontinuous | Converts subsets of the sequence per trigger | Interleaving with other tasks |
| Regular versus injected groups | Regular: normal sequence. Injected: higher-priority conversion that interrupts the regular sequence | Injected channels for time-critical current sampling, regular channels for background monitoring |
| External trigger | Timer or pin event starts conversion | Deterministic sampling synchronized to PWM |
| Simultaneous / dual / triple | Multiple ADCs convert at the same instant | Sample two or three motor phase currents at the same instant |
| Oversampling (hardware) | Accumulate and shift $M$ samples | Adds resolution, reduces noise |

**Oversampling and decimation**: averaging $M = 4^k$ samples and right-shifting by $k$ yields $k$ additional effective bits, provided the input contains noise of at least about 1 LSB rms and is otherwise stationary over the window.

$$N_{eff} = N + \frac{1}{2}\log_2 M$$

#### 6.4 Calibration and accuracy

- **Offset and gain error** are corrected by calibrating (many parts provide a self-calibration routine to run after power-up, and some require re-running after temperature changes).
- **Reference accuracy** limits absolute accuracy. If the ADC uses the supply as reference, supply variation appears directly in readings. Many parts expose an internal reference channel (`VREFINT`) with a factory-calibrated value, allowing runtime computation of the actual supply voltage.

$$V_{DDA} = 3.3\,\text{V} \cdot \frac{VREFINT\_CAL}{VREFINT\_DATA}$$

Here `VREFINT_CAL` is the factory value measured at a stated $V_{DDA}$ (3.3 V on many STM32 devices, so confirm with the datasheet) and `VREFINT_DATA` is the runtime reading.

- **Noise reduction**: separate analog and digital ground return paths, decouple $V_{DDA}$, avoid switching digital pins near analog inputs, and schedule sampling away from PWM switching edges.

#### 6.5 Single-channel polled example

```c
void adc1_init(void)
{
    RCC->APB2ENR |= RCC_APB2ENR_ADC1EN;
    /* PA0 set to analog mode in GPIOA->MODER (0b11) */
    ADC1->SQR3  = 0U;                                        /* first conversion: channel 0 */
    ADC1->SMPR2 = (ADC1->SMPR2 & ~ADC_SMPR2_SMP0) | (4U << ADC_SMPR2_SMP0_Pos); /* 84 cycles on this family */
    ADC1->CR2  |= ADC_CR2_ADON;                              /* power on; allow stabilization time per datasheet */
}

uint16_t adc1_read(void)
{
    ADC1->CR2 |= ADC_CR2_SWSTART;
    while (!(ADC1->SR & ADC_SR_EOC)) { /* bounded wait in real code */ }
    return (uint16_t)ADC1->DR;                               /* reading DR clears EOC */
}
```

Polling loops in production code should be bounded by a timeout so that a peripheral fault cannot hang the system.

#### 6.6 Converting to engineering units

```c
/* Thermistor divider: Vin -> NTC -> node -> R_fixed -> GND. Beta model. */
float adc_to_temp_c(uint16_t code)
{
    const float VREF = 3.3f, R_FIXED = 10000.0f;
    const float R0 = 10000.0f, T0 = 298.15f, BETA = 3950.0f;

    float v = ((float)code / 4095.0f) * VREF;
    if (v <= 0.001f || v >= (VREF - 0.001f)) return NAN;    /* open/short detection */
    float r_ntc = R_FIXED * (VREF - v) / v;                 /* NTC on the high side: v = VREF * R_FIXED/(R_FIXED+R_NTC) */
    float inv_t = (1.0f / T0) + (logf(r_ntc / R0) / BETA);
    return (1.0f / inv_t) - 273.15f;
}
```

Also apply plausibility limits and open/short-circuit detection for safety-relevant sensors, since a disconnected sensor often produces a mid-scale or rail reading that looks valid.

### 7. DMA

#### 7.1 Purpose and architecture

DMA offloads bulk data movement from the CPU. A DMA controller is an independent bus master with **channels or streams**, each configured with a source, a destination, a transfer count, and a trigger (request) from a peripheral or software.

```mermaid
flowchart TB
    CPU["CPU core"] --- BUS["Bus matrix / interconnect"]
    DMA["DMA controller"] --- BUS
    BUS --- FLASH["Flash"]
    BUS --- SRAM["SRAM"]
    BUS --- PER["Peripherals: ADC, SPI, UART, TIM"]
    PER -->|"DMA request line"| DMA
    DMA -->|"Transfer complete / half / error IRQ"| CPU
```

#### 7.2 Transfer parameters

| Parameter | Meaning | Common settings |
| --- | --- | --- |
| Direction | Peripheral-to-memory, memory-to-peripheral, memory-to-memory | ADC results: P2M. UART TX: M2P |
| Source/destination address | Base addresses | Peripheral data register, RAM buffer |
| Increment mode | Whether the address advances after each transfer | Memory: increment. Peripheral data register: fixed |
| Data width | Byte, half-word, word | Match the peripheral register (12-bit ADC uses half-word) |
| Transfer count (NDTR) | Number of data items | Buffer length in elements, not bytes |
| Mode | Normal (one-shot) or circular (wraps automatically) | Circular for continuous streaming |
| Priority | Arbitration among channels | Higher for time-critical streams |
| FIFO / burst | Buffering and burst transfers on some controllers | Improves bus efficiency, adds alignment constraints |
| Interrupts | Half-transfer (HT), transfer-complete (TC), transfer-error (TE) | HT and TC enable double-buffered processing |

#### 7.3 Circular ADC-to-memory example

```c
#define N_CH        3U
#define N_SAMPLES   64U                    /* per channel, per half-buffer processing window */
static volatile uint16_t adc_buf[N_CH * N_SAMPLES * 2U];   /* double-buffer via HT/TC halves */

void adc_dma_init(void)
{
    RCC->AHB1ENR |= RCC_AHB1ENR_DMA2EN;

    DMA2_Stream0->CR &= ~DMA_SxCR_EN;                          /* disable before configuring */
    while (DMA2_Stream0->CR & DMA_SxCR_EN) { }

    DMA2_Stream0->PAR  = (uint32_t)&ADC1->DR;                  /* peripheral address */
    DMA2_Stream0->M0AR = (uint32_t)adc_buf;                    /* memory address */
    DMA2_Stream0->NDTR = sizeof(adc_buf) / sizeof(adc_buf[0]); /* items, not bytes */

    DMA2_Stream0->CR = (0U << DMA_SxCR_CHSEL_Pos)              /* request mapping: ADC1 */
| DMA_SxCR_MINC                           /* increment memory address */
| (1U << DMA_SxCR_PSIZE_Pos)              /* peripheral size: half-word */
| (1U << DMA_SxCR_MSIZE_Pos)              /* memory size: half-word */
| DMA_SxCR_CIRC                           /* circular mode */
| (2U << DMA_SxCR_PL_Pos)                 /* high priority */
| DMA_SxCR_HTIE | DMA_SxCR_TCIE;          /* half and full transfer interrupts */

    ADC1->CR1 |= ADC_CR1_SCAN;
    ADC1->CR2 |= ADC_CR2_DMA | ADC_CR2_DDS;                    /* DMA requests continue in circular mode */
    NVIC_SetPriority(DMA2_Stream0_IRQn, 2U);
    NVIC_EnableIRQ(DMA2_Stream0_IRQn);
    DMA2_Stream0->CR |= DMA_SxCR_EN;
}

void DMA2_Stream0_IRQHandler(void)
{
    if (DMA2->LISR & DMA_LISR_HTIF0) {
        DMA2->LIFCR = DMA_LIFCR_CHTIF0;                        /* clear half-transfer flag */
        process_block(&adc_buf[0], (N_CH * N_SAMPLES));        /* first half is stable */
    }
    if (DMA2->LISR & DMA_LISR_TCIF0) {
        DMA2->LIFCR = DMA_LIFCR_CTCIF0;
        process_block(&adc_buf[N_CH * N_SAMPLES], (N_CH * N_SAMPLES));   /* second half */
    }
}
```

The half-transfer/transfer-complete pair gives **ping-pong** buffering: while DMA fills one half, the CPU processes the other. The processing time for one block must be shorter than the DMA fill time of the other half, or data is overwritten.

The channel selection (`CHSEL`), stream assignments, and register names above are specific to one STM32 family. Other families use a request multiplexer (DMAMUX) or different naming, so consult the device reference manual for valid stream/channel/request mappings.

#### 7.4 Cache coherency and memory placement

On cores with data caches (Cortex-M7 and some M33 configurations) and on systems with multiple bus masters, the CPU cache and the DMA can see different data.

- **DMA writes to memory, CPU reads**: invalidate the D-cache lines covering the buffer before reading (`SCB_InvalidateDCache_by_Addr`).
- **CPU writes to memory, DMA reads**: clean the D-cache lines before starting the transfer (`SCB_CleanDCache_by_Addr`).
- Alternatively, place DMA buffers in a **non-cacheable MPU region** or in memory not cached by the core.
- DMA buffers may need specific **alignment** (for example 32-byte cache-line alignment on Cortex-M7) so that invalidation does not discard adjacent variables.
- Some RAM regions are not reachable by every DMA controller (for example tightly coupled or core-coupled memory on certain parts). A buffer placed there by the linker will silently fail to transfer. Use a linker section attribute to place DMA buffers in an accessible bank.

```c
__attribute__((section(".dma_ram"), aligned(32)))
static uint16_t adc_buf_safe[256];
```

#### 7.5 Peripheral-DMA use cases beyond ADC

| Use case | Direction | Benefit |
| --- | --- | --- |
| UART receive with idle-line detection | P2M circular | Variable-length frames without per-byte interrupts |
| UART/SPI transmit of large buffers | M2P | Frees the CPU during transmission |
| SPI sensor burst reads (IMU) | P2M | Deterministic sample capture with timer trigger |
| Timer-triggered GPIO/BSRR writes | M2P | Software-free stepper pulse patterns, LED strip waveforms |
| DMA to timer `CCR` or `DMAR` burst registers | M2P | Waveform tables and arbitrary PWM patterns (sine tables, DShot protocol) |
| DAC waveform output from a table | M2P circular | Signal generation |
| Memory-to-memory copy | M2M | Large block copies (behavior varies with device) |

**Output**

```plaintext
UART RX with DMA + IDLE interrupt (conceptual flow):
1. DMA fills circular buffer as bytes arrive
2. IDLE line interrupt fires after a gap in traffic
3. ISR computes bytes received = BUF_SIZE - NDTR (relative to last position)
4. Bottom half parses the frame from the buffer region
```

### 8. Putting It Together: Synchronized Current-Sensing Motor Control Loop

The most common combined use of all five peripherals is a field-oriented or six-step motor control loop.

**Design**

1. **Timer** `TIM1` runs in center-aligned mode at 20 kHz and generates a **TRGO** event at the counter valley (the instant when all low-side switches are on and phase currents are sampled without switching noise).
2. **ADC** conversion is triggered by that event, using injected (or dual-simultaneous) channels for phase currents A and B, with a sampling time set from the source impedance.
3. **DMA** or the ADC's end-of-injected-conversion interrupt delivers results.
4. The **control ISR** (highest priority) reads the currents, computes the control law, and writes new `CCR1..CCR3` values into preload registers.
5. **PWM** outputs with dead-time apply the new duty cycles at the next update event.
6. **GPIO** provides the driver enable line, fault input (routed also to the timer break input), and status LEDs.

```mermaid
sequenceDiagram
    participant TIM as TIM1 (center-aligned)
    participant ADC as ADC (injected, dual)
    participant ISR as Control ISR
    participant PWM as PWM outputs
    TIM->>ADC: TRGO at counter valley
    ADC->>ADC: Simultaneous sample of phase currents
    ADC->>ISR: End-of-conversion interrupt
    ISR->>ISR: Clarke/Park transform, PI controllers, inverse transform
    ISR->>PWM: Write CCR1..CCR3 (preloaded)
    TIM->>PWM: Update event applies new duty cycles
```

```c
void ADC_IRQHandler(void)                       /* injected end-of-conversion */
{
    if (ADC1->SR & ADC_SR_JEOC) {
        ADC1->SR = ~ADC_SR_JEOC;

        int32_t ia = (int32_t)ADC1->JDR1 - g_offset_a;   /* remove measured zero-current offset */
        int32_t ib = (int32_t)ADC2->JDR1 - g_offset_b;

        foc_step(ia, ib, encoder_angle(), &duty_a, &duty_b, &duty_c);

        TIM1->CCR1 = duty_a;                              /* preloaded: applied at next update event */
        TIM1->CCR2 = duty_b;
        TIM1->CCR3 = duty_c;
    }
}
```

Practical details:

- **Measure the current-sense zero offset** at startup with the bridge disabled and average many samples.
- **Delay the sampling instant** to skip ringing after switch transitions. Use a separate compare channel (`CCR4`) to place the ADC trigger.
- **Bound the ISR execution time** below a fraction of the 50 µs period, and verify with a GPIO toggle or the cycle counter.
- **Use the break input** for overcurrent protection so shutdown does not depend on software response time.

### 9. Best Practices and Common Pitfalls

**Key Points**

- **Peripheral clock not enabled**: reads return zero and writes have no effect. This is the leading cause of a "dead" peripheral.
- **Pin alternate function not set**: the peripheral is configured correctly but the pin is still in GPIO mode.
- **Read-modify-write on shared registers** from both the main context and an ISR. Prefer atomic set/reset registers, or protect with a critical section.
- **Clearing flags with `|=` on write-1-to-clear registers**, which clears unrelated flags.
- **Forgetting `EGR.UG`** after changing `PSC` with preload enabled, so the old prescaler stays in effect until the next update.
- **`MOE` not set** on advanced timers, or **idle-state** configured such that the outputs are active at break.
- **Timer clock doubling** miscalculated, giving the wrong frequency.
- **ADC source impedance too high** or sampling time too short, causing inaccurate and channel-dependent results.
- **No anti-alias filter**, so high-frequency noise aliases into the measurement band.
- **DMA buffer size in bytes instead of items**, or width mismatch between peripheral and memory.
- **DMA buffer in unreachable memory or cached without maintenance** (Cortex-M7 class).
- **Reading the DMA buffer while DMA is writing it**, giving torn samples. Use half-transfer/transfer-complete double buffering.
- **Enabling a DMA stream before clearing its stale flags**, so an old transfer-complete flag triggers an immediate spurious interrupt. Clear flags before `EN`.
- **Unbounded busy-wait loops** on status flags, allowing a hardware fault to hang the system.
- **Floating-point in the fastest ISR** without accounting for the FPU context-stacking cost. [Inference] Fixed-point math is often preferred in the innermost motor-control loop on cores without hardware floating point, though the trade-off depends on the device.
- **Power-up state of outputs**: pins are high-impedance until configured, so external pull-downs are needed on gate-driver enables.

### 10. Portability and Abstraction Layers

Register-level code is fast and transparent but not portable. Common abstraction levels:

| Layer | Example | Trade-off |
| --- | --- | --- |
| Direct register access (CMSIS) | `TIM1->CCR1 = x;` | Maximum control, no portability |
| Vendor low-level (LL) drivers | STM32 LL, NXP MCUXpresso peripheral drivers | Thin, near-register efficiency, still vendor-specific |
| Vendor HAL | STM32 HAL, TI DriverLib | Convenient, higher overhead and less visibility into timing |
| Cross-vendor HAL | Zephyr device API, Mbed OS, Arduino API, Rust `embedded-hal` | Portable application code, some feature loss for advanced peripherals |
| Application-level driver interface | Your own `motor_pwm_set_duty()` | Hides hardware from control code, enables host-side simulation and unit tests |

A recommended structure for robotics firmware is to isolate hardware access behind a **hardware abstraction layer (HAL) interface** with functions such as `pwm_set_duty()`, `adc_read_current()`, and `gpio_write()`. The control algorithm depends only on that interface, so it can be unit-tested on a host machine with mocks and reused across MCU families.

```c
typedef struct {
    void   (*pwm_set_duty)(uint8_t ch, float duty);
    float  (*adc_read_phase_current)(uint8_t phase);
    void   (*gpio_write)(uint8_t pin, uint8_t level);
    uint32_t (*time_us)(void);
} hal_ops_t;
```

### 11. Exercises

1. Configure a general-purpose timer to produce a 1 kHz, 25% duty PWM signal and verify frequency and duty on an oscilloscope. Then change the prescaler and ARR to trade frequency against resolution and record the effective bits.
2. Implement input capture to measure the period of a 50 Hz to 5 kHz square wave, handling counter overflow, and report the frequency in Hz.
3. Read a quadrature encoder using timer encoder mode, extend the 16-bit counter to 32 bits, and compute angular velocity with both the M and T methods. Compare noise at low and high speed.
4. Configure ADC scan mode over three channels with circular DMA and half/full transfer interrupts, and verify no samples are lost by toggling a GPIO in the callback.
5. Compute the required sampling time for a 12-bit ADC reading a 47 kΩ source, given $C_{ADC} = 4$ pF and $R_{ADC} = 1$ kΩ, and confirm the result experimentally.
6. Build a complementary PWM half-bridge output with dead-time, verify the dead-time with a two-channel oscilloscope, and configure a break input that forces both outputs inactive.
7. Design a timer-triggered ADC sample at the center of a center-aligned PWM period and demonstrate the reduction in current-measurement noise compared with free-running sampling.

**Conclusion**

GPIO, timers, PWM, ADC, and DMA form the hardware toolkit that turns a microcontroller into a real-time controller. GPIO sets the electrical interface and safe pin states, timers supply precise time bases and event capture, PWM delivers controllable power, the ADC observes the analog world, and DMA moves data without stealing CPU cycles. The strongest designs chain these peripherals in hardware, with a timer event triggering the ADC, DMA collecting the samples, and a bounded interrupt updating the PWM compare registers, so that timing does not depend on software scheduling. Register layouts, clock-tree details, DMA mappings, and electrical limits vary by vendor and device, so always confirm them against the reference manual, datasheet, and errata for the specific part.

**Related Topics**

- Serial communication peripherals: UART, SPI, I²C, and CAN programming
- Motor control algorithms: Clarke/Park transforms, field-oriented control, and PI current loops
- Sensor interfacing: current shunts, encoders, IMUs, and analog front-end design
- Interrupt priority design and deferred processing for peripheral events
- Digital signal processing on MCUs: FIR/IIR filtering, fixed-point arithmetic, CMSIS-DSP
- DAC and waveform generation
- Low-power design: peripheral clock gating, sleep modes, and DMA-driven wake-up
- Hardware abstraction layers and driver architecture for portable firmware
- Watchdogs, brown-out detection, and safe-state hardware mechanisms
- Timer-based stepper motor control and trapezoidal motion profiles
- Cache coherency and MPU configuration for DMA buffers
- Hardware-in-the-loop testing and peripheral simulation
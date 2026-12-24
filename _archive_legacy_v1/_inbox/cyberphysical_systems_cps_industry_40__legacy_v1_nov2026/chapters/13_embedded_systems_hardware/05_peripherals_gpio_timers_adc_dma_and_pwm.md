## Peripherals: GPIO, Timers, ADC, DMA, and PWM


Microcontroller peripherals are on-chip hardware blocks that let the CPU interact with the physical world and offload repetitive work. In cyber-physical systems (CPS) they form the boundary between software and plant: **GPIO** reads and drives digital signals, **timers** measure and generate time, **ADCs** convert analog quantities into numbers, **PWM** synthesizes analog-like outputs from digital pulses, and **DMA** moves data without CPU intervention. This reference covers the architecture, configuration model, timing math, and design patterns of each, and shows how they combine into deterministic sensing and actuation pipelines.

---

### Peripheral Architecture Fundamentals

Peripherals are **memory-mapped**: each has a block of **registers** at fixed addresses on a peripheral bus (for example APB1/APB2 on STM32, or the peripheral bus of an AVR or RP2040). Software configures and controls them by reading and writing these registers.

**Key Points**

- **Register classes:** control registers (enable, mode), status registers (flags), data registers (input/output values), and configuration registers (prescalers, channel selection).
- **Clock gating:** most MCUs disable the clock to unused peripherals to save power. The peripheral's clock must be enabled (for example via an `RCC` register on STM32) before its registers can be used.
- **Interrupts and events:** a peripheral signals the CPU through an interrupt request (IRQ) routed through an interrupt controller such as the ARM NVIC. Many MCUs also support **hardware event routing** (for example a timer triggering an ADC conversion) without CPU involvement.
- **Pin multiplexing:** a physical pin can serve several functions (GPIO, timer channel, ADC input, UART, and so on). An **alternate function (AF)** selection register chooses which peripheral owns the pin.
- **Volatile access:** in C, registers are accessed through `volatile` pointers so the compiler does not cache or reorder accesses.

```c
#define REG32(addr)  (*(volatile uint32_t *)(addr))
REG32(0x40020014) |= (1u << 5);   /* set bit 5 of a hypothetical output data register */
```

```mermaid
flowchart LR
    CPU["CPU core"] --- BUS["Peripheral bus"]
    BUS --- GPIO["GPIO"]
    BUS --- TIM["Timers / PWM"]
    BUS --- ADC["ADC"]
    DMA["DMA controller"] --- BUS
    DMA --- SRAM["SRAM"]
    TIM -- "trigger event" --> ADC
    ADC -- "DMA request" --> DMA
    TIM -- "channel output" --> PIN["Pin via AF mux"]
    GPIO --- PIN
    NVIC["Interrupt controller"] --> CPU
    TIM -- "IRQ" --> NVIC
    DMA -- "IRQ" --> NVIC
```

---

### GPIO (General-Purpose Input/Output)

#### Function

GPIO pins are software-controlled digital pins. Each pin can typically be configured as a digital **input**, digital **output**, **alternate function**, or **analog** (Schmitt trigger disconnected, for ADC use).

#### Output Structures

| Mode | Description | Typical use |
| --- | --- | --- |
| Push-pull | A PMOS pulls high and an NMOS pulls low, so the pin actively drives both levels. | LEDs, logic signals, gate drivers |
| Open-drain | Only the NMOS pulls low. The high level comes from an external (or internal) pull-up resistor. | I²C, wired-AND buses, level shifting |
| Pull-up / pull-down | Weak internal resistor (commonly 20 to 50 kΩ) sets the idle input level. | Buttons, unused inputs |
| Drive strength / slew rate | Selectable output current and edge speed. | EMI control versus speed |

#### Input Considerations

- **Floating inputs** pick up noise and can cause spurious transitions and extra supply current. Always use a pull resistor or a defined driver.
- **Schmitt-trigger inputs** add hysteresis for slowly changing or noisy signals.
- **Voltage tolerance:** some pins are 5 V tolerant and some are not. Injecting current beyond the datasheet limit can damage the device.
- **Mechanical switch bounce** produces multiple transitions over a few milliseconds. Handle with RC filtering, software debounce (sampling at a fixed period and requiring a stable state for N samples), or a timer-based state machine.

#### Current Limits and LED Sizing

Per-pin source/sink current is limited (often 4 to 25 mA depending on device), and there is also a total limit per port or package. A series resistor for an LED is:

$$R = \frac{V_{DD} - V_F}{I_F}$$

**Example:** $V_{DD} = 3.3\,\text{V}$, red LED $V_F \approx 2.0\,\text{V}$, $I_F = 5\,\text{mA}$ gives $R = 1.3/0.005 = 260\,\Omega$, so a standard 270 Ω resistor.

Loads beyond the pin rating (relays, motors, solenoids) need a transistor or MOSFET driver, and inductive loads need a flyback diode.

#### Register Model

A typical GPIO port has these registers (names vary by vendor):

| Register | Role |
| --- | --- |
| Mode (`MODER`/`DDR`) | Input, output, alternate function, analog |
| Output type (`OTYPER`) | Push-pull or open-drain |
| Speed (`OSPEEDR`) | Slew-rate selection |
| Pull (`PUPDR`) | Pull-up/pull-down |
| Input data (`IDR`/`PIN`) | Sampled pin state |
| Output data (`ODR`/`PORT`) | Output latch |
| Set/reset (`BSRR`) | Atomic bit set/clear without read-modify-write |
| Alternate function (`AFR`) | Selects the peripheral routed to the pin |

**Atomic access:** a read-modify-write on `ODR` (`ODR |= mask`) is not atomic and can be corrupted if an interrupt modifies the same port in between. A set/reset register such as `BSRR` writes only the intended bits in a single bus transaction, which avoids this race.

#### Example (STM32 register level)

```c
/* Configure PA5 as push-pull output, PC13 as input with pull-up (STM32F4-style) */
RCC->AHB1ENR |= RCC_AHB1ENR_GPIOAEN | RCC_AHB1ENR_GPIOCEN;   /* enable port clocks */

GPIOA->MODER   = (GPIOA->MODER & ~(3u << (5*2))) | (1u << (5*2));  /* 01 = output */
GPIOA->OTYPER &= ~(1u << 5);                                        /* push-pull */
GPIOA->OSPEEDR &= ~(3u << (5*2));                                   /* low speed */

GPIOC->MODER  &= ~(3u << (13*2));                                   /* 00 = input */
GPIOC->PUPDR   = (GPIOC->PUPDR & ~(3u << (13*2))) | (1u << (13*2)); /* 01 = pull-up */

GPIOA->BSRR = (1u << 5);          /* PA5 high (atomic set) */
GPIOA->BSRR = (1u << (5 + 16));   /* PA5 low (atomic reset) */
uint32_t pressed = !(GPIOC->IDR & (1u << 13));  /* active-low button */
```

**Output:** PA5 toggles under software control, and `pressed` is 1 while the button pulls PC13 low. Register names and field layouts are family specific.

#### External Interrupts

Pins can be routed to an edge-detect unit (for example STM32 EXTI) that raises an interrupt on rising, falling, or both edges. Edge interrupts support wake-up from low-power modes. [Inference] In noisy or bouncing environments, an unfiltered edge interrupt can fire repeatedly and overload the CPU, so combine it with hardware filtering or a timer-based debounce.

---

### Timers and Counters

#### Basic Counter Model

A timer is a hardware counter clocked from a peripheral clock, optionally divided by a **prescaler**. The counter counts up, down, or up/down until it reaches an **auto-reload** value, then wraps and generates an **update event**.

The timer tick frequency and overflow (update) frequency are:

$$f_{tick} = \frac{f_{clk}}{PSC + 1}, \qquad f_{update} = \frac{f_{clk}}{(PSC + 1)(ARR + 1)}$$

**Example:** $f_{clk} = 84\,\text{MHz}$, target 1 kHz update. Choose $PSC = 83$ (giving 1 MHz tick) and $ARR = 999$:

$$f_{update} = \frac{84\times10^{6}}{84 \times 1000} = 1000\,\text{Hz}$$

The resolution (tick period) is $1\,\mu s$ and the maximum period with a 16-bit counter is $65536$ ticks. Timers with 32-bit counters extend this range.

#### Timer Types

| Type | Features | Typical use |
| --- | --- | --- |
| Basic | Counter with update interrupt, no pins | Periodic scheduling, DAC or ADC triggering |
| General-purpose | Adds capture/compare channels, PWM, encoder interface | Generic timing, PWM, measurement |
| Advanced-control | Adds complementary outputs, dead-time insertion, break input, repetition counter | Motor drives, power converters |
| Low-power | Runs from a low-speed clock in deep sleep | Wake-up, RTC-like ticks |
| Watchdog | Resets the MCU if not serviced in time | Fault recovery |
| SysTick / RTOS tick | Core-integrated down-counter | Operating system time base |

#### Timer Modes

- **Periodic interrupt (time base):** fixed-rate update event for control loops and scheduling.
- **Input capture:** a hardware event (pin edge) copies the counter value into a capture register. Pulse width and frequency are computed from differences of captured values, with no software jitter from interrupt latency. Period and frequency:

$$T = \frac{\Delta N}{f_{tick}}, \qquad f = \frac{f_{tick}}{\Delta N}$$

where $\Delta N$ is the difference between two captures. Handle counter wraparound with unsigned subtraction.

- **Output compare:** when the counter equals a compare register, the pin toggles, sets, or clears, or an interrupt is raised. Used for precise one-shot pulses and waveform generation.
- **One-pulse mode:** generates a single output pulse of programmed delay and width on a trigger.
- **Encoder interface:** hardware decodes quadrature A/B signals into an up/down count, used for motor position and speed. With four-fold decoding, counts per revolution are $4 \times \text{PPR}$.
- **Master/slave synchronization:** one timer's output triggers or gates another, allowing phase-aligned multi-timer systems.
- **Pulse counting (external clock mode):** counts external pulses, for example flow-meter or tachometer signals.

#### Example: 1 kHz Periodic Interrupt (STM32F4-style)

```c
RCC->APB1ENR |= RCC_APB1ENR_TIM2EN;   /* enable TIM2 clock */
TIM2->PSC = 83;                        /* 84 MHz / 84 = 1 MHz tick */
TIM2->ARR = 999;                       /* 1000 ticks = 1 ms */
TIM2->DIER |= TIM_DIER_UIE;            /* update interrupt enable */
TIM2->CR1  |= TIM_CR1_CEN;             /* start counter */
NVIC_EnableIRQ(TIM2_IRQn);

void TIM2_IRQHandler(void) {
    if (TIM2->SR & TIM_SR_UIF) {
        TIM2->SR &= ~TIM_SR_UIF;       /* clear flag first */
        control_loop_step();           /* keep short and bounded */
    }
}
```

**Output:** `control_loop_step()` runs once every millisecond. The effective timer clock on many STM32 parts is doubled when the APB prescaler is not 1, so verify the real $f_{clk}$ in the clock tree.

#### Example: Input Capture Frequency Measurement

```c
volatile uint32_t last_capture = 0, period_ticks = 0;

void TIM3_IRQHandler(void) {           /* capture event on channel 1 */
    if (TIM3->SR & TIM_SR_CC1IF) {
        uint32_t now = TIM3->CCR1;     /* reading CCR1 clears the flag */
        period_ticks = (uint32_t)(now - last_capture);  /* wrap-safe for same-width unsigned math */
        last_capture = now;
    }
}
/* frequency_Hz = 1e6 / period_ticks, assuming a 1 MHz tick */
```

#### Timer Design Considerations

- **Jitter:** hardware-generated outputs (PWM, output compare) have essentially zero software jitter, whereas software-toggled GPIO inherits interrupt latency and preemption jitter.
- **Quantization:** the timer resolution limits the achievable frequency and duty steps.
- **Synchronization of shared counters:** reading a 32-bit value on a 16-bit bus or 8-bit core may require atomic access protection.

---

### PWM (Pulse-Width Modulation)

#### Principle

PWM produces a rectangular wave of fixed frequency whose **duty cycle** $D$ (fraction of the period the signal is high) encodes the commanded value. Loads with low-pass behavior (motor inductance, LED persistence, an RC filter) respond to the **average**:

$$V_{avg} = D \cdot V_{high}, \qquad D = \frac{t_{on}}{T}$$

#### Timer-Based Generation

In **edge-aligned** PWM mode, the counter runs from 0 to $ARR$. The output is high while $CNT < CCR$ and low otherwise (for PWM mode 1, active-high polarity):

$$f_{PWM} = \frac{f_{clk}}{(PSC + 1)(ARR + 1)}, \qquad D = \frac{CCR}{ARR + 1}$$

In **center-aligned** mode, the counter counts up then down, and the effective PWM frequency is halved for the same $ARR$:

$$f_{PWM} = \frac{f_{clk}}{2\,(PSC + 1)\,ARR}$$

Center-aligned PWM places switching edges symmetrically around the period center, which reduces harmonic content and aligns current sampling, which is useful for motor control.

#### Resolution

For $PSC = 0$, the number of distinct duty levels is $ARR + 1$, and the resolution in bits is:

$$N_{bits} = \log_2\!\left(\frac{f_{clk}}{f_{PWM}}\right)$$

**Example:** $f_{clk} = 84\,\text{MHz}$, $f_{PWM} = 20\,\text{kHz}$ gives $84\times10^6/20\times10^3 = 4200$ levels, so $N_{bits} \approx 12.0$. Raising the PWM frequency reduces resolution, which is the central trade-off.

#### Choosing the PWM Frequency

| Application | Typical frequency | Rationale |
| --- | --- | --- |
| LED dimming | 200 Hz to a few kHz or more | Above visible flicker and camera-banding concerns |
| Hobby servo | 50 Hz, 1 to 2 ms pulse | Pulse width encodes angle |
| DC motor drive | 10 to 30 kHz | Above audible range, limits current ripple |
| Switch-mode power converter | 100 kHz to MHz | Smaller inductors and capacitors |
| Class-D audio / DAC via RC filter | Tens to hundreds of kHz | Filterable carrier |

Higher switching frequency increases switching losses in the power stage, and lower frequency increases ripple and audible noise.

#### PWM as a DAC

An RC low-pass filter with cutoff well below $f_{PWM}$ turns PWM into an analog voltage:

$$f_c = \frac{1}{2\pi RC}$$

Ripple falls as $f_c/f_{PWM}$ shrinks, at the cost of slower response.

#### Advanced PWM for Power Electronics

- **Complementary outputs with dead-time:** in a half-bridge, the high-side and low-side switches must never conduct simultaneously (shoot-through). Advanced timers insert a programmable **dead-time** between one switch turning off and the other turning on, set from gate-driver turn-off delay and device switching times.
- **Break input:** a hardware fault input (for example from an overcurrent comparator) forces outputs into a safe state within nanoseconds, without software.
- **Repetition counter and synchronized updates:** **preload** (shadow) registers ensure that a new $CCR$ or $ARR$ takes effect only at the period boundary, which avoids glitched or truncated pulses.
- **Three-phase generation:** three center-aligned channels with 120° phase relationships are used for BLDC/PMSM drives with space-vector or sinusoidal modulation.

#### Example: 20 kHz, 25% Duty PWM (STM32F4-style)

```c
RCC->AHB1ENR |= RCC_AHB1ENR_GPIOAEN;
RCC->APB1ENR |= RCC_APB1ENR_TIM2EN;

/* PA0 to alternate function 1 (TIM2_CH1) */
GPIOA->MODER  = (GPIOA->MODER & ~(3u << 0)) | (2u << 0);
GPIOA->AFR[0] = (GPIOA->AFR[0] & ~(0xFu << 0)) | (1u << 0);

TIM2->PSC   = 0;
TIM2->ARR   = 4199;                              /* 84 MHz / 4200 = 20 kHz */
TIM2->CCR1  = 1050;                              /* 1050/4200 = 25% */
TIM2->CCMR1 = (6u << TIM_CCMR1_OC1M_Pos)         /* PWM mode 1 */
| TIM_CCMR1_OC1PE;                   /* preload enable */
TIM2->CCER |= TIM_CCER_CC1E;                     /* enable output */
TIM2->CR1  |= TIM_CR1_ARPE | TIM_CR1_CEN;
TIM2->EGR  |= TIM_EGR_UG;                        /* load shadow registers */

/* Update duty at runtime (takes effect at next period) */
void pwm_set_duty(float d) { TIM2->CCR1 = (uint32_t)(d * (TIM2->ARR + 1)); }
```

**Output:** PA0 carries a 20 kHz square wave with 25% duty. A 3.3 V supply gives an average of about 0.825 V.

---

### ADC (Analog-to-Digital Converter)

#### Conversion Fundamentals

An ADC maps an analog input voltage to an $N$-bit code. With reference voltage $V_{REF}$:

$$LSB = \frac{V_{REF}}{2^{N}}, \qquad \text{code} = \left\lfloor \frac{V_{in}}{V_{REF}}\, 2^{N} \right\rfloor, \qquad V_{in} \approx \text{code}\times LSB$$

**Example:** a 12-bit ADC with $V_{REF} = 3.3\,\text{V}$ has $LSB = 3.3/4096 \approx 0.806\,\text{mV}$. A reading of 2048 corresponds to about 1.65 V.

The ideal quantization error is $\pm \tfrac12 LSB$, and the ideal signal-to-quantization-noise ratio for a full-scale sine is:

$$SQNR \approx 6.02\,N + 1.76\ \text{dB}$$

Real converters achieve fewer **effective number of bits (ENOB)** because of noise and distortion:

$$ENOB = \frac{SINAD - 1.76}{6.02}$$

#### Common Architectures

| Architecture | Characteristics | Typical embedded use |
| --- | --- | --- |
| SAR (successive approximation) | Binary search with a DAC and comparator, 8 to 18 bits, up to several MSPS | The default on-chip MCU ADC |
| Sigma-delta ($\Sigma\Delta$) | Oversampling and noise shaping, high resolution (16 to 24 bits), lower bandwidth | Precision sensors, load cells, thermocouples |
| Pipeline | Very high speed, moderate resolution | Imaging, communications |
| Flash | Parallel comparators, fastest, low resolution | Specialized high-speed |
| Dual-slope/integrating | Excellent noise rejection, slow | Multimeters |

A SAR conversion takes roughly $N$ comparison cycles plus sampling time, so conversion time is:

$$t_{conv} \approx \frac{t_{sample} + N \cdot T_{ADCCLK}}{1}$$

with the sampling time given in ADC clock cycles in many MCUs (for example, 3 to 480 cycles on STM32F4).

#### Sampling and Signal Conditioning

- **Nyquist criterion:** the sample rate $f_s$ must exceed twice the highest signal frequency $f_{max}$ of interest:

$$f_s > 2 f_{max}$$

- **Aliasing:** components above $f_s/2$ fold into the band of interest and cannot be removed afterward. An **anti-alias low-pass filter** (analog) must precede the ADC. Practical designs choose $f_s$ several times $f_{max}$ and place the filter cutoff accordingly.
- **Sample-and-hold (S/H):** the input is charged onto a small internal capacitor $C_{S/H}$ through the source resistance and internal switch resistance. The sampling time must allow settling to within $\tfrac12 LSB$:

$$t_{sample} \ge (R_{source} + R_{ADC})\, C_{S/H}\, \ln\!\left(2^{N+1}\right)$$

**Example:** $R_{source} = 10\,\text{k}\Omega$, $R_{ADC} = 1\,\text{k}\Omega$, $C_{S/H} = 8\,\text{pF}$, $N = 12$: $t_{sample} \ge 11\,\text{k}\Omega \times 8\,\text{pF} \times \ln(8192) \approx 88\,\text{ns} \times 9.01 \approx 0.79\,\mu s$. High-impedance sources need longer sampling time or a buffer (op-amp follower) in front of the ADC. Internal values vary by device, so use the datasheet.

- **Reference stability:** the ADC result is ratiometric to $V_{REF}$, so noise or drift on $V_{REF}$ appears directly in the result. Use a clean reference, decoupling capacitors, and a separate analog supply pin (VDDA/VSSA) with proper filtering and ground layout.

#### Error Sources

| Error | Description | Mitigation |
| --- | --- | --- |
| Offset | Constant shift of the transfer curve | Calibration (measure zero input) |
| Gain | Slope error relative to ideal | Two-point calibration |
| INL / DNL | Integral / differential non-linearity, code-dependent errors | Choose a better part, oversampling with dither |
| Noise | Thermal and reference noise | Averaging, filtering, layout |
| Crosstalk between channels | Residual charge when multiplexing | Longer sampling time, buffer, discard first sample |
| Temperature drift | Reference and offset drift | Recalibrate, use temperature sensor |

Two-point calibration corrects offset and gain: measure codes at two known inputs, then apply

$$x_{corr} = \frac{x_{raw} - x_{low}}{x_{high} - x_{low}}\,(y_{high} - y_{low}) + y_{low}$$

#### Oversampling and Averaging

Averaging $M = 4^{k}$ samples of uncorrelated noise (with at least about 1 LSB of noise present) improves resolution by about $k$ bits when the sum is right-shifted by $k$ (decimated) rather than merely divided:

$$N_{eff} \approx N + \tfrac12\log_2 M$$

**Example:** 256 samples of a 12-bit ADC yield about 16 bits of effective resolution, at the cost of $256\times$ lower output rate. This works only if noise is present and uncorrelated, and it does not fix offset or gain errors.

#### Operating Modes

- **Single conversion / continuous conversion:** one shot per trigger or free-running.
- **Scan mode:** sequentially converts a programmed list of channels (a **regular group**).
- **Injected channels:** a high-priority group that preempts regular conversions on a trigger, used for time-critical measurements such as motor phase currents.
- **Hardware triggers:** a timer event (update, compare, or PWM-synchronous event) starts the conversion, giving a precisely uniform sample period with zero software jitter.
- **Analog watchdog:** hardware compares results to high/low thresholds and raises an event, useful for overcurrent or over-voltage protection without CPU load.
- **Multi-ADC (dual/triple) modes:** simultaneous or interleaved sampling for multi-phase measurements.
- **Differential inputs and programmable-gain amplifiers (PGA):** available on some devices for small signals.

#### Converting Sensor Readings

A common conversion for an NTC thermistor in a voltage divider uses the Steinhart–Hart or simplified beta equation:

$$\frac{1}{T} = \frac{1}{T_0} + \frac{1}{\beta}\ln\frac{R}{R_0}$$

with $T$ and $T_0$ in kelvin. Linear sensors (for example 4 to 20 mA current loops through a shunt resistor) convert as $I = V_{shunt}/R_{shunt}$.

#### Example: Polled Single Conversion (STM32F4-style)

```c
RCC->APB2ENR |= RCC_APB2ENR_ADC1EN;
GPIOA->MODER |= (3u << (1*2));                 /* PA1 to analog mode */

ADC1->SMPR2 = (ADC1->SMPR2 & ~(7u << 3)) | (4u << 3);  /* channel 1: 84 cycles */
ADC1->SQR3  = 1;                                /* first conversion = channel 1 */
ADC1->CR2  |= ADC_CR2_ADON;                     /* power on ADC */

uint16_t adc_read(void) {
    ADC1->CR2 |= ADC_CR2_SWSTART;               /* software start */
    while (!(ADC1->SR & ADC_SR_EOC)) { }        /* wait for end of conversion */
    return (uint16_t)ADC1->DR;                  /* reading DR clears EOC */
}

float adc_volts(void) { return adc_read() * (3.3f / 4096.0f); }
```

**Output:** `adc_volts()` returns the PA1 voltage, with an ideal resolution of about 0.8 mV, limited in practice by noise and reference quality.

---

### DMA (Direct Memory Access)

#### Purpose

A **DMA controller** is a bus master that copies data between memory and peripherals (or memory to memory) independently of the CPU. It removes the per-sample interrupt and copy overhead, which frees CPU cycles and gives predictable throughput.

**Interrupt-driven versus DMA cost.** If each ADC sample requires an interrupt with $C_{ISR}$ cycles of overhead at a sample rate $f_s$ and CPU clock $f_{CPU}$, the CPU load is:

$$\text{Load}_{IRQ} = \frac{f_s \cdot C_{ISR}}{f_{CPU}}$$

**Example:** $f_s = 200\,\text{kHz}$, $C_{ISR} = 100$ cycles, $f_{CPU} = 100\,\text{MHz}$ gives $20\%$ of the CPU consumed. With DMA and a half-transfer/full-transfer interrupt on 512-sample buffers, interrupts occur at $f_s/256 \approx 781\,\text{Hz}$ (two per buffer), so the same overhead falls to roughly $0.08\%$ before processing work.

#### Architecture

- **Channels/streams:** independent transfer engines, each with a source, destination, and request line.
- **Request mapping:** each peripheral (ADC, timer, UART, SPI) raises a DMA request when it needs service. The controller maps requests to channels through fixed tables or a configurable multiplexer (for example DMAMUX).
- **Arbitration and priority:** when several channels request the bus, software-configurable priority levels (and then channel order) decide service order. The DMA also arbitrates with the CPU on the bus matrix.
- **FIFO and burst transfers:** some DMA controllers buffer data and emit **burst** transfers (for example 4 or 8 beats) to improve bus efficiency.

#### Transfer Parameters

| Parameter | Options and meaning |
| --- | --- |
| Direction | Peripheral to memory, memory to peripheral, memory to memory |
| Source / destination address | Base addresses |
| Address increment | Increment memory pointer, keep peripheral pointer fixed (for a data register) |
| Data width | Byte, half-word, word, for source and destination independently |
| Transfer count (`NDTR`) | Number of data items to transfer |
| Mode | Normal (stops at count) or circular (reloads and repeats) |
| Priority | Low to very high |
| Interrupts | Half-transfer (HT), transfer-complete (TC), transfer-error (TE) |

#### Common Patterns

- **Circular buffer with double buffering (ping-pong):** in circular mode, the half-transfer interrupt signals that the first half is full while the DMA fills the second half, and the transfer-complete interrupt signals the reverse. The CPU processes one half while DMA writes the other, so no samples are lost if processing finishes within one half-buffer period:

$$t_{process} < \frac{N_{buf}/2}{f_s}$$

- **Timer-triggered ADC to DMA to memory:** a timer update event starts each conversion, the ADC end-of-conversion raises a DMA request, and DMA stores the result in SRAM. This yields jitter-free periodic sampling with negligible CPU load.
- **Memory to peripheral streaming:** DMA feeds PWM duty-cycle values (for example a sine table for audio or motor waveforms) or SPI/DAC output buffers. A timer DMA request per update event advances through the table.
- **UART/SPI/I²C bulk transfer:** DMA moves frames while the CPU idles, often combined with an idle-line interrupt to detect variable-length UART frames.
- **Memory-to-memory copy:** block moves (for example framebuffers), though the CPU might be faster for small copies.
- **Scatter-gather / linked-list descriptors:** on controllers that support them, chain multiple transfers without CPU intervention.

```mermaid
sequenceDiagram
    participant TIM as Timer (TRGO)
    participant ADC as ADC
    participant DMA as DMA (circular)
    participant MEM as SRAM buffer
    participant CPU as CPU
    loop every sample period
        TIM->>ADC: trigger conversion
        ADC->>DMA: end-of-conversion request
        DMA->>MEM: store sample, advance pointer
    end
    DMA-->>CPU: half-transfer interrupt
    CPU->>MEM: process first half
    DMA-->>CPU: transfer-complete interrupt
    CPU->>MEM: process second half
```

#### Example: Timer-Triggered ADC with Circular DMA (STM32F4-style)

```c
#define N 512
static volatile uint16_t buf[N];

/* ADC1 is triggered by TIM2 TRGO, DMA2 Stream0 Channel0 serves ADC1 */
RCC->AHB1ENR |= RCC_AHB1ENR_DMA2EN;

DMA2_Stream0->CR  = 0;                           /* disable stream before configuring */
while (DMA2_Stream0->CR & DMA_SxCR_EN) { }
DMA2_Stream0->PAR  = (uint32_t)&ADC1->DR;        /* peripheral address (fixed) */
DMA2_Stream0->M0AR = (uint32_t)buf;              /* memory address (incrementing) */
DMA2_Stream0->NDTR = N;                          /* number of items */
DMA2_Stream0->CR   = (0u << DMA_SxCR_CHSEL_Pos)  /* channel 0 */
| DMA_SxCR_MINC               /* increment memory */
| DMA_SxCR_CIRC               /* circular mode */
| (1u << DMA_SxCR_PSIZE_Pos)  /* 16-bit peripheral */
| (1u << DMA_SxCR_MSIZE_Pos)  /* 16-bit memory */
| DMA_SxCR_HTIE | DMA_SxCR_TCIE;
DMA2_Stream0->CR  |= DMA_SxCR_EN;
NVIC_EnableIRQ(DMA2_Stream0_IRQn);

ADC1->CR2 |= ADC_CR2_DMA | ADC_CR2_DDS;          /* DMA requests, continue after last */

void DMA2_Stream0_IRQHandler(void) {
    if (DMA2->LISR & DMA_LISR_HTIF0) { DMA2->LIFCR = DMA_LIFCR_CHTIF0; process(&buf[0],   N/2); }
    if (DMA2->LISR & DMA_LISR_TCIF0) { DMA2->LIFCR = DMA_LIFCR_CTCIF0; process(&buf[N/2], N/2); }
}
```

**Output:** `buf` is continuously refilled at the timer-defined sample rate, and `process()` is called once per half-buffer. Register layout and channel mapping vary by device family. A full working setup also needs the ADC trigger configuration (external trigger source and edge) and the timer `TRGO` output selection.

#### DMA Pitfalls

- **Cache coherency:** on cores with a data cache (for example Cortex-M7 or Cortex-A), DMA writes to RAM bypass the cache. Software must **invalidate** the cache lines before reading DMA-written data and **clean** them before DMA reads CPU-written data, or place buffers in non-cacheable memory (configured through the MPU).
- **Alignment and width:** addresses must match the configured data width. Misaligned transfers can fault or be silently corrupted.
- **Memory region accessibility:** some DMA controllers cannot reach all RAM regions (for example tightly coupled memory) or certain domains.
- **Bus contention:** heavy DMA traffic can stall CPU accesses to the same memory, so worst-case execution time analysis should include DMA interference. [Inference] The impact depends on bus matrix arbitration and memory layout.
- **Overrun and data integrity:** if the consumer does not process the half-buffer before it is overwritten, data is lost silently in circular mode. Monitor transfer-error and ADC overrun flags.
- **Volatile buffers:** declare DMA-shared buffers `volatile` (or use proper barriers) so the compiler does not optimize away re-reads.

---

### Integrated Example: Closed-Loop Motor Current and Speed Control

This example combines all five peripherals in a typical CPS actuator.

1. **PWM (advanced timer):** center-aligned three-phase or H-bridge PWM at 20 kHz with dead-time and a hardware break input for overcurrent.
2. **ADC:** injected channels sample phase or shunt current at the PWM center (where switching noise is lowest), triggered by the timer's compare event.
3. **DMA:** transfers slower background measurements (bus voltage, temperature) into a circular buffer without CPU load.
4. **Timers:** an encoder-interface timer counts rotor position, and a basic timer at 1 kHz schedules the outer speed loop. A second period of 50 µs (the PWM rate) schedules the inner current loop.
5. **GPIO:** enable/fault pins, brake, and status LEDs, plus an external interrupt from a fault comparator.

```mermaid
flowchart TD
    ENC["Encoder interface timer"] --> SPD["Speed estimate 1 kHz"]
    SPD --> PI1["Speed PI controller"]
    PI1 --> PI2["Current PI controller 20 kHz"]
    SHUNT["Shunt amplifier"] --> ADC["ADC injected channels"]
    TRG["PWM center trigger"] --> ADC
    ADC --> PI2
    PI2 --> PWM["Advanced timer PWM with dead-time"]
    PWM --> DRV["Gate driver and power stage"]
    DRV --> MOT["Motor"]
    MOT --> ENC
    OC["Overcurrent comparator"] -- "break input" --> PWM
    BG["Bus voltage, temperature"] --> DMA["DMA circular buffer"]
    DMA --> MON["Monitoring task"]
```

**Key Points**

- The critical path (trigger, ADC, control computation, PWM update) runs at a fixed hardware-defined rate, and the DMA and GPIO handle non-critical work.
- Latency budget of the current loop:

$$t_{loop} = t_{ADC} + t_{ISR,entry} + t_{compute} + t_{update} < T_{PWM}$$

For a 20 kHz PWM, all of this must fit within 50 µs.

- Hardware protection (break input, analog watchdog) does not depend on software execution and therefore covers software faults.

---

### Design Guidelines and Common Pitfalls

| Topic | Guideline |
| --- | --- |
| Clocking | Verify actual peripheral clock frequencies in the clock tree (prescalers, timer clock doubling) before computing timer and ADC parameters. |
| Shared pins | Check the alternate-function table to avoid pin conflicts between peripherals. |
| Interrupt design | Keep ISRs short, clear flags correctly, and defer heavy computation to tasks or main-loop code. |
| Determinism | Prefer hardware triggers (timer to ADC, timer to DMA) over software-initiated actions for jitter-sensitive paths. |
| Analog quality | Separate analog and digital grounds sensibly, decouple VDDA and VREF, filter inputs, and avoid switching GPIOs near ADC inputs during sampling. |
| Power | Disable unused peripheral clocks, use DMA with CPU sleep, and configure unused GPIOs as analog or pulled inputs to cut leakage. |
| Safety | Use watchdog timers, analog watchdogs, break inputs, and redundant sensing for safety-related functions (for example IEC 61508 or ISO 13849 contexts). |
| Portability | Wrap registers behind a hardware abstraction layer (HAL, LL drivers, CMSIS) so application code is independent of vendor register maps. |
| Verification | Validate timing with an oscilloscope or logic analyzer by toggling a debug pin, and do not rely only on computed values. |

**Conclusion**

GPIO, timers, PWM, ADC, and DMA are the core hardware building blocks of embedded CPS firmware. GPIO gives direct digital access, timers supply precise and jitter-free time, PWM turns timers into actuator drive signals, the ADC digitizes sensor signals, and DMA transports data without CPU cost. The strongest designs connect these blocks through hardware triggers so that sampling and actuation run deterministically while the CPU handles supervisory and computational work. Register names, limits, and timing values in this reference follow STM32-style devices as an example and differ across vendors and families, so always confirm details in the reference manual and datasheet of the target device.

**Related Topics**

- Serial peripherals: UART, SPI, I²C, and CAN controllers
- Interrupt handling, NVIC priorities, and latency analysis
- Digital-to-analog converters (DAC) and waveform generation
- Watchdog timers, brown-out detection, and fail-safe design
- Motor control: field-oriented control and space-vector PWM
- Sensor interfacing and signal conditioning: op-amps, filters, and isolation
- Low-power modes and peripheral wake-up sources
- Hardware abstraction layers and driver design (CMSIS, LL, Zephyr, Arduino core)
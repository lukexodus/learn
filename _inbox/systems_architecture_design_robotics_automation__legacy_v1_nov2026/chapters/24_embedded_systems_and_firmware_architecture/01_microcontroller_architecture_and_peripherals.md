## Microcontroller Architecture and Peripherals


### Overview

A **microcontroller unit (MCU)** is a single integrated circuit that combines a processor core, volatile and non-volatile memory, clock and power infrastructure, and a set of on-chip **peripherals** (timers, communication controllers, converters, and general-purpose I/O) so that it can sense, compute, and actuate with minimal external components. In robotics and automation, MCUs form the **real-time layer** of the system: they close motor current and velocity loops, read encoders and sensors, run gripper and tool controllers, drive fieldbus nodes, and enforce safety-relevant behavior.

This differs from a **microprocessor (MPU/application processor)**, which typically relies on external RAM, storage, and support chips and runs a rich operating system. MCUs favor **deterministic timing, low latency, low power, integrated peripherals, and low cost**, while MPUs favor raw compute throughput and software ecosystem.

**Key Points**

- An MCU is a *system on a chip* built around a core, a memory system, a bus interconnect, a clock and reset tree, a power domain structure, and peripherals mapped into the address space.
- Real-time performance depends less on core clock speed than on **interrupt latency, bus contention, memory wait states, DMA offload, and peripheral hardware features** (for example, hardware-triggered ADC sampling synchronized to PWM).
- Peripherals are controlled through **memory-mapped registers**. Firmware configures them by writing registers, and they signal the core through **interrupts** or **DMA requests**.
- Selecting an MCU is a matching exercise between task requirements (control loop rate, I/O count, communication interfaces, safety, power, cost) and the device's cores, memories, and peripheral set.
- Specific capabilities, register names, and electrical limits differ by vendor and part number. Always confirm them against the device datasheet, reference manual, and errata.

### System Block Architecture

```mermaid
flowchart TB
    subgraph CORE[Processor Core Complex]
        CPU[CPU Core: ALU, Registers, Pipeline]
        FPU[FPU / DSP Extensions]
        NVIC[Interrupt Controller]
        MPU[Memory Protection Unit]
        DBG[Debug and Trace Unit]
    end
    subgraph MEM[Memory System]
        FLASH[Flash / NVM]
        SRAM[SRAM]
        TCM[Tightly Coupled Memory]
        CACHE[Cache optional]
        BKP[Backup SRAM / Registers]
    end
    subgraph BUS[Interconnect]
        MATRIX[Bus Matrix / Crossbar]
        AHB[High-Speed Bus]
        APB[Peripheral Bus]
        DMA[DMA Controller]
    end
    subgraph PER[Peripherals]
        GPIO[GPIO]
        TIM[Timers / PWM]
        ADC[ADC / DAC / Comparators]
        COMM[UART / SPI / I2C / CAN / Ethernet / USB]
        SEC[CRC / Crypto / RNG]
    end
    subgraph SYS[System Infrastructure]
        CLK[Clock Tree / PLL]
        RST[Reset Controller]
        PWR[Power Management]
        WDT[Watchdogs]
    end
    CPU --> MATRIX
    DMA --> MATRIX
    MATRIX --> FLASH
    MATRIX --> SRAM
    MATRIX --> AHB
    AHB --> APB
    APB --> PER
    PER -->|Interrupts| NVIC
    PER -->|DMA requests| DMA
    NVIC --> CPU
    CLK --> CORE
    CLK --> PER
    PWR --> CORE
    WDT --> RST
```

### Processor Core Architecture

#### Instruction Set Architecture and Core Families

| Family | Characteristics | Typical Robotics Use |
| --- | --- | --- |
| **ARM Cortex-M (M0/M0+, M3, M4, M7, M23, M33, M55, M85)** | 32-bit RISC, Thumb/Thumb-2 instruction set, integrated nested vectored interrupt controller; M4/M7 and above offer FPU and DSP instructions | General motor control, sensor hubs, gripper and tool controllers, fieldbus nodes |
| **ARM Cortex-R (R4, R5, R52)** | Real-time, high-performance, supports lockstep operation for safety | Safety-critical drives, automotive-grade controllers |
| **RISC-V (various vendor implementations)** | Open ISA, modular extensions | Growing use in cost-sensitive and custom designs |
| **Xtensa, ARC, and other vendor cores** | Vendor-specific, often used in wireless SoCs | Connected sensors and IoT-style nodes |
| **8051, AVR, PIC (8/16-bit)** | Simple, low-cost, deterministic | Small peripherals, legacy products, simple I/O expanders |
| **DSP and DSC (digital signal controllers)** | Hardware multiply-accumulate, specialized control peripherals | High-performance motor control and power conversion |

[Inference] Exact availability and extension sets change across vendor product lines, so confirm the core revision and optional features on the specific part.

#### Core Components

- **Register file:** a small set of fast storage locations (general-purpose registers, program counter, stack pointer, status register).
- **ALU and multiplier/divider:** integer arithmetic and logic; hardware multiply is single-cycle on many modern cores, while division may take several cycles.
- **Floating-point unit (FPU):** single-precision (and on some cores double-precision) hardware floating point. Without an FPU, floating-point math falls back to software emulation that is much slower, which matters for control loops with coordinate transforms.
- **DSP extensions (SIMD, saturating arithmetic, MAC):** accelerate filters, FFTs, and vector operations.
- **Pipeline:** overlaps instruction fetch, decode, and execute. Deeper pipelines raise clock rate but increase branch penalties and can influence timing variability.
- **Interrupt controller (for example, NVIC on Cortex-M):** supports priority levels, preemption, tail-chaining, and fast context saving to bound interrupt latency.
- **Memory protection unit (MPU):** restricts memory access regions by privilege level, useful for isolating tasks and containing faults.
- **Privilege levels:** privileged and unprivileged execution separate operating-system or safety code from application code.
- **Debug and trace:** SWD or JTAG ports, breakpoints, watchpoints, and (on some parts) instruction or data trace for profiling.

#### Harvard vs. von Neumann

- **Von Neumann:** a single memory space and bus for code and data, which is simple but creates contention.
- **Harvard:** separate instruction and data buses, allowing simultaneous fetch and data access. Most modern MCUs use a **modified Harvard** arrangement internally (separate buses or caches), while presenting a unified address map to the programmer.

#### Performance Metrics

Throughput depends on clock frequency $f_{clk}$ and instructions per cycle (IPC):

$$\text{Throughput (MIPS)} \approx \frac{f_{clk}\ [\text{MHz}] \times \text{IPC}}{1}$$

Benchmarks such as DMIPS/MHz or CoreMark/MHz allow comparisons, although control workloads depend heavily on memory access patterns and peripheral interaction, so a benchmark score is only a rough guide. Always profile the actual control loop on target hardware.

**Example:** a control loop that needs 800 cycles of computation per iteration at a 20 kHz loop rate requires

$$f_{min} = 800 \times 20{,}000 = 16\ \text{MHz}$$

of pure compute. Adding interrupt overhead, memory wait states, and peripheral access time, a design typically leaves a large margin (commonly 2x to 3x or more [Inference: depends on worst-case analysis]).

### Memory Architecture

#### Memory Types

| Memory | Volatility | Typical Use | Characteristics |
| --- | --- | --- | --- |
| **Flash (NOR)** | Non-volatile | Program code, constants, configuration | Fast reads, slower writes, page-erase granularity, limited endurance (commonly on the order of 10^4 to 10^5 erase cycles [Inference: varies by device]) |
| **SRAM** | Volatile | Variables, stack, heap, buffers | Fast, no refresh, relatively large per bit area |
| **TCM (tightly coupled memory)** | Volatile | Time-critical code and data | Zero or low-wait-state access without cache variability |
| **EEPROM / emulated EEPROM** | Non-volatile | Parameters, calibration | Byte or small-block rewrite; often emulated in flash |
| **FRAM / MRAM (on some parts)** | Non-volatile | Frequent logging, fast writes | High endurance and fast write |
| **OTP / eFuse** | Non-volatile, write-once | Keys, trim values, device configuration | Irreversible |
| **ROM (boot ROM)** | Non-volatile, factory-programmed | Bootloader, factory test | Not modifiable |
| **Backup SRAM / registers** | Retained on battery or backup supply | Keep state across main power loss | Small |
| **External memory (QSPI flash, SDRAM, PSRAM)** | Varies | Large data, graphics, execute-in-place | Higher latency; needs a memory controller and careful timing |

#### Memory Map

Cortex-M devices use a single 32-bit address space (4 GiB) partitioned into regions for code, SRAM, peripherals, external memory, and system control. Peripheral registers appear as ordinary addresses, which is why firmware can configure hardware through pointer writes. The exact layout is documented in the reference manual.

```c
/* Illustrative memory-mapped register access (addresses are placeholders). */
#include <stdint.h>

#define PERIPH_BASE   0x40000000UL
#define GPIOA_BASE    (PERIPH_BASE + 0x00020000UL)

typedef struct {
    volatile uint32_t MODER;    /* mode register */
    volatile uint32_t OTYPER;   /* output type */
    volatile uint32_t ODR;      /* output data */
    volatile uint32_t IDR;      /* input data */
} GPIO_TypeDef;

#define GPIOA ((GPIO_TypeDef *)GPIOA_BASE)

void led_toggle(void) {
    GPIOA->ODR ^= (1u << 5);   /* `volatile` forces a real access every time */
}
```

The `volatile` qualifier tells the compiler that the value can change outside program control and that every access has side effects, preventing it from caching or reordering the access away.

#### Flash Access and Wait States

Flash is slower than the core at high clock rates, so devices insert **wait states** and often provide a **prefetch buffer or instruction cache** (sometimes called an accelerator) to hide latency. The consequence is that execution time of the same code can differ depending on whether a given fetch hits or misses the buffer. For hard real-time sections:

- Place critical interrupt handlers and control loops in **TCM or SRAM** (when available) to obtain deterministic timing.
- Use **cache lockdown** or memory-region attributes when the device supports them.
- Measure worst-case execution time (WCET) with the cache and prefetch configuration used in production.

#### Flash Programming Considerations

- Flash must be **erased before writing**, and erase operates on pages or sectors, so updating a small parameter requires either rewriting a block or using a wear-leveling scheme.
- During erase or program on some devices, **code execution from the same flash bank can stall**, so dual-bank devices allow executing from one bank while programming the other, enabling safe firmware updates.
- Endurance and data retention are finite, so frequently updated data (for example, counters) should be stored with wear-leveling or in FRAM or backup memory.
- Protect against power loss during writes using journaling, double-buffered records with sequence numbers and checksums, or atomic commit patterns.

#### Cache, DMA Coherency, and Memory Barriers

On cores with data caches (for example, Cortex-M7), DMA transfers can bypass the cache, leading to **stale or inconsistent data** unless buffers are placed in non-cacheable regions or the cache is explicitly cleaned and invalidated around DMA operations. Memory barrier instructions (DMB, DSB, ISB on ARM) ensure ordering of memory accesses, and are needed after configuring certain system registers.

#### Stack, Heap, and Memory Safety

- **Stack** holds return addresses, local variables, and saved context during interrupts. Overflow corrupts adjacent memory. Use a stack canary, MPU guard region, or a stack-usage analysis tool.
- **Heap** use (dynamic allocation) introduces fragmentation and non-deterministic timing, so many embedded systems avoid it after initialization, or use fixed-size memory pools.
- **Static analysis** and linker map files help verify memory use against the available RAM and flash.

### Bus Architecture and DMA

#### Interconnect

A **bus matrix** (crossbar) lets multiple masters (CPU, DMA controllers, Ethernet or USB DMA) access multiple slaves (flash, SRAM banks, peripherals) concurrently, provided they target different slaves. Contention occurs when two masters target the same slave, in which case an arbiter serializes them, which adds latency. Design guidance:

- Place DMA buffers and CPU working data in **different SRAM banks** where possible.
- Peripheral buses (APB) typically run slower than the core bus (AHB) and have prescalers, so peripheral register access takes more core cycles than SRAM access.

#### Direct Memory Access (DMA)

DMA moves data between peripherals and memory (or memory to memory) without CPU involvement. A transfer is configured by source address, destination address, element count, data width, increment modes, and trigger.

Typical DMA uses in robotics firmware:

| Use | Description |
| --- | --- |
| **ADC sampling** | Peripheral-triggered conversions streamed into a circular buffer |
| **UART/SPI/I2C transfers** | Move frames between buffer and peripheral |
| **Encoder or timer capture** | Record timestamps without per-event interrupts |
| **PWM pattern update** | Update duty-cycle arrays synchronously |
| **Memory-to-memory copy** | Large buffer moves |
| **Display or communication offload** | Ethernet, USB, and SD host controllers |

**Modes:** one-shot, circular (continuous ring buffer), double-buffer (ping-pong, so the CPU processes one half while DMA fills the other), and scatter-gather (linked descriptors).

CPU load saved by DMA can be estimated. For a UART at baud rate $B$ with 10 bits per byte, interrupt-per-byte handling occurs at

$$f_{irq} = \frac{B}{10}$$

**Example:** at 921,600 baud, $f_{irq} = 92{,}160$ interrupts per second. At roughly 200 cycles per interrupt (entry, handler, exit), this consumes $\approx 18.4$ MHz of CPU capacity, which DMA with idle-line or half/full-transfer interrupts reduces to a small fraction.

```c
/* Illustrative ADC + DMA circular buffering with half/complete callbacks. */
#define N_SAMPLES 64
static volatile uint16_t adc_buf[N_SAMPLES * 2];  /* ping-pong */

void on_dma_half_complete(void) { process(&adc_buf[0], N_SAMPLES); }
void on_dma_complete(void)      { process(&adc_buf[N_SAMPLES], N_SAMPLES); }
```

### Clocking, Reset, and Power

#### Clock Sources and Distribution

| Source | Characteristics |
| --- | --- |
| **Internal RC oscillator (HSI/LSI)** | No external parts; lower accuracy (percent-level) and temperature drift |
| **External crystal oscillator (HSE)** | High accuracy and stability; needed for USB, Ethernet, and precise timing |
| **External clock input** | Used when a system clock is provided from elsewhere |
| **PLL (phase-locked loop)** | Multiplies a reference to a higher system clock |
| **Low-speed 32.768 kHz crystal (LSE)** | Real-time clock and low-power timekeeping |

The PLL output frequency is

$$f_{VCO} = f_{ref}\cdot\frac{N}{M}, \qquad f_{SYS} = \frac{f_{VCO}}{P}$$

where $M$ is the input divider, $N$ the multiplier, and $P$ the output divider. Each configuration must keep $f_{VCO}$ and $f_{SYS}$ within the device's permitted ranges, and flash wait states must be raised as frequency rises.

Clocks are distributed to the core and peripherals through **prescalers and clock gates**. Disabling clocks of unused peripherals reduces power, and a peripheral whose clock is off typically does not respond to register accesses. A common bug is forgetting to enable a peripheral's clock before configuring it.

**Clock security:** many MCUs include a **clock security system** that detects crystal failure and falls back to an internal oscillator, which is valuable in industrial environments.

#### Reset Sources

| Reset | Cause |
| --- | --- |
| **Power-on reset (POR)** | Supply ramps up from zero |
| **Brown-out reset (BOR)** | Supply dips below a threshold |
| **External reset pin** | Manual or supervisor-driven |
| **Watchdog reset** | Software failed to service the watchdog |
| **Software reset** | Firmware-requested |
| **Lockup / fault reset** | Unrecoverable core fault |

A **reset-cause register** lets firmware determine why the last reset occurred, which supports diagnostics and safe recovery behavior (for example, entering a safe state after a watchdog reset instead of resuming normal operation blindly).

#### Power Modes

| Mode | Behavior | Wake Sources |
| --- | --- | --- |
| **Run** | Core and peripherals active | n/a |
| **Sleep** | Core clock stopped, peripherals running | Any interrupt |
| **Stop / Deep sleep** | Most clocks stopped, SRAM retained | Selected interrupts, RTC, external pin |
| **Standby / Shutdown** | Most of the chip off, minimal retention | Wake-up pins, RTC, reset |

Dynamic power scales approximately as

$$P_{dyn} \approx C_{eff}\,V_{DD}^{2}\,f$$

so lowering frequency and supply voltage reduces power quadratically in voltage and linearly in frequency. Robotics nodes that must remain responsive (for example, safety monitors) usually avoid deep power states, while battery-powered mobile robots use them aggressively between tasks.

**Power supply design considerations:** decoupling capacitors close to each supply pin, separate analog supply filtering for ADC accuracy, supervisor circuits, and sequencing where multiple rails exist (core, I/O, analog).

### Interrupts and Exceptions

#### Interrupt Mechanism

When a peripheral raises an interrupt request, the interrupt controller prioritizes it, the core finishes or aborts the current instruction, saves context (registers) to the stack, and fetches the handler address from the **vector table**. After the handler returns, the context is restored.

#### Latency Components

$$t_{latency} = t_{sync} + t_{arbitration} + t_{context\ save} + t_{vector\ fetch} + t_{pipeline\ refill}$$

On Cortex-M cores, hardware stacking brings entry latency to a small number of cycles in the best case (commonly cited as about 12 cycles for many cores [Inference: depends on core variant and memory wait states]), but worst-case latency grows with:

- Higher-priority interrupts that preempt or run just before.
- Long critical sections where interrupts are masked.
- Flash wait states or cache misses on handler code.
- Multi-cycle instructions that must complete (for example, load/store multiple, division on some cores).

#### Priority and Preemption

Priorities are grouped into **preemption priority** and **sub-priority** (device-dependent). A higher-priority interrupt can preempt a lower-priority handler (nesting). Design rules:

- Give the **tightest-deadline interrupts the highest priority** (for example, the current-control PWM interrupt), subject to analysis.
- Keep handlers **short**: capture data, set flags, and defer heavy processing to the main loop or an RTOS task.
- Avoid blocking calls, dynamic allocation, and long loops in handlers.
- Protect shared data with atomic operations, disabling interrupts briefly, or lock-free structures (single-producer, single-consumer ring buffers).
- Shared variables modified in handlers must be declared `volatile`, and multi-word updates need atomicity protection.

```c
/* Illustrative single-producer/single-consumer ring buffer for ISR -> main-loop data. */
#define RB_SIZE 128u  /* power of two */
typedef struct {
    volatile uint32_t head;  /* written by producer (ISR) */
    volatile uint32_t tail;  /* written by consumer (main) */
    uint8_t buf[RB_SIZE];
} ring_t;

static inline int rb_put(ring_t *r, uint8_t v) {
    uint32_t next = (r->head + 1u) & (RB_SIZE - 1u);
    if (next == r->tail) return 0;          /* full */
    r->buf[r->head] = v;
    r->head = next;                          /* publish after data write */
    return 1;
}

static inline int rb_get(ring_t *r, uint8_t *v) {
    if (r->tail == r->head) return 0;        /* empty */
    *v = r->buf[r->tail];
    r->tail = (r->tail + 1u) & (RB_SIZE - 1u);
    return 1;
}
```

[Inference] On cores with weaker memory ordering or when buffers span cached regions, memory barriers or non-cacheable placement may also be needed for correctness.

#### Fault Exceptions

Faults (hard fault, bus fault, memory-management fault, usage fault) signal illegal operations such as invalid memory access, unaligned access where unsupported, undefined instructions, and stack overflow. Production firmware should install fault handlers that **record diagnostic data** (stacked registers, fault status registers) to non-volatile or retained memory and then drive outputs to a **safe state** before resetting.

### GPIO

**General-purpose I/O** pins are configurable as digital inputs, outputs, alternate-function (routed to a peripheral), or analog.

| Mode / Feature | Description |
| --- | --- |
| **Input (floating, pull-up, pull-down)** | Reads logic level; pull resistors define the state when undriven |
| **Push-pull output** | Actively drives high and low |
| **Open-drain output** | Pulls low, relies on an external pull-up for high; used for wired-AND buses such as I2C |
| **Alternate function** | Pin multiplexed to a peripheral (UART TX, PWM output, etc.) |
| **Analog mode** | Disconnects digital buffers for ADC/DAC use and lowers leakage |
| **Slew-rate / drive-strength control** | Trades edge speed against EMI and ringing |
| **Schmitt-trigger inputs** | Hysteresis for noisy inputs |
| **External interrupt (EXTI)** | Edge- or level-triggered interrupt from a pin |

**Design considerations:**

- **Voltage levels:** logic thresholds, 3.3 V versus 5 V tolerance (check whether pins are 5 V tolerant), and level shifting when interfacing to other voltage domains.
- **Current limits:** per-pin and per-package source and sink limits. Use a transistor or driver for LEDs, relays, and solenoids.
- **Debouncing:** mechanical switches and some sensors bounce, handled in hardware (RC filter, Schmitt trigger) or software (sample-and-confirm).
- **Protection:** series resistors, TVS diodes, and opto-isolation for industrial inputs, since field wiring brings surges and ground offsets.
- **Atomic bit operations:** use bit-set/reset registers (such as BSRR on some families) so that output changes do not need read-modify-write sequences vulnerable to interrupts.
- **Safe state at reset:** pins are usually high-impedance at reset, so external pull resistors should hold actuators and enables in a safe state until firmware configures them.

### Timers and PWM

Timers are among the most important peripherals in robotics and automation.

#### Basic Timer Operation

A timer is a counter driven by a prescaled clock. For a timer clock $f_{tim}$, prescaler $PSC$, and auto-reload value $ARR$, the update (overflow) frequency in up-counting mode is

$$f_{update} = \frac{f_{tim}}{(PSC + 1)(ARR + 1)}$$

**Example:** $f_{tim} = 168\ \text{MHz}$, $PSC = 0$, desired PWM frequency 20 kHz:

$$ARR + 1 = \frac{168{,}000{,}000}{20{,}000} = 8400 \Rightarrow ARR = 8399$$

The achievable **duty-cycle resolution** is then $\log_2(8400) \approx 13.0$ bits. Raising the PWM frequency lowers resolution for a fixed timer clock.

#### Timer Modes

| Mode | Function | Robotics Use |
| --- | --- | --- |
| **Output compare / PWM** | Generates edges at count match | Motor drive, servo pulses, heater control |
| **Input capture** | Latches the counter on an input edge | Pulse width, frequency, and period measurement (for example, ultrasonic echo, tachometer) |
| **Encoder interface (quadrature)** | Counts up/down from two phase signals | Position and velocity from incremental encoders |
| **One-pulse mode** | Single output pulse after a trigger | Precise strobes, triggering |
| **Basic/time base** | Periodic interrupt | Control loop scheduling, RTOS tick |
| **Complementary PWM with dead-time** | Paired outputs with insertion delay | Half-bridge and three-phase inverters |
| **Break/fault input** | Hardware shutdown of outputs | Overcurrent and emergency stop protection |
| **Synchronization / master-slave** | Timers triggered or reset together | Multi-axis phase alignment |
| **Trigger output (TRGO)** | Event signals other peripherals | Timed ADC sampling |
| **Watchdog timers** | Reset on missed service | Fault supervision |
| **Real-time clock (RTC)** | Calendar and low-power timekeeping | Timestamps, scheduled wake-up |

#### Counting Modes and PWM Alignment

- **Edge-aligned (up-counting):** the pulse starts at the counter reset and ends at the compare value. Simpler, but multiple channels switch at the same edge.
- **Center-aligned (up/down counting):** the pulse is symmetric around the middle of the period, giving lower harmonic content and enabling clean current sampling at the period center, where switching noise is minimal.

For center-aligned PWM the period is $T = 2\cdot ARR / f_{tim}$ (with the prescaler applied), so the compare registers should be updated according to the device's preload and update-event behavior to avoid glitches.

#### Dead-Time Insertion

In half-bridge power stages, turning off one switch and turning on the other at the same instant risks **shoot-through** (both conducting, shorting the supply). Dead-time $t_{dead}$ delays the turn-on of each switch after the other turns off. It must exceed the switch turn-off time plus gate-driver delay variation, and it distorts the output voltage slightly:

$$\Delta V \approx V_{DC}\cdot\frac{t_{dead}}{T_{PWM}}$$

(compensated in high-performance drives).

#### Quadrature Encoder Interface

Two square-wave channels A and B, 90° apart, encode direction and position. A hardware encoder mode counts all four edges (4x decoding), so counts per revolution (CPR) is four times the encoder's lines per revolution (PPR):

$$\text{CPR} = 4 \times \text{PPR}$$

Position is the counter value (with overflow handling), and velocity is estimated by differentiating position over a fixed sample time (good at high speed) or by measuring time between edges (good at low speed), or by combining both (M/T method).

$$\omega \approx \frac{2\pi\,\Delta N}{\text{CPR}\cdot\Delta t}$$

**Example:** a 1000 PPR encoder yields 4000 counts per revolution. At a 10 kHz sampling rate ($\Delta t = 100\ \mu\text{s}$), one count per sample corresponds to $\omega = \dfrac{2\pi}{4000 \times 10^{-4}} \approx 15.7\ \text{rad/s}$ (about 150 rpm), which shows the **speed quantization** of simple differencing, which is why low-speed control often uses period-based measurement.

#### Pseudocode: Timer Configuration for Center-Aligned PWM

```c
/* Illustrative (vendor-neutral) center-aligned PWM configuration. */
typedef struct {
    uint32_t timer_clk_hz;
    uint32_t pwm_freq_hz;
    uint16_t dead_time_ns;
} pwm_cfg_t;

void pwm_init(const pwm_cfg_t *c) {
    /* Center-aligned: period counts = timer_clk / (2 * pwm_freq) */
    uint32_t arr = c->timer_clk_hz / (2u * c->pwm_freq_hz) - 1u;

    timer_set_mode(TIM1, COUNT_CENTER_ALIGNED);
    timer_set_prescaler(TIM1, 0);
    timer_set_period(TIM1, arr);
    timer_enable_preload(TIM1);                 /* update compare on period boundary */
    timer_set_dead_time_ns(TIM1, c->dead_time_ns);
    timer_enable_break_input(TIM1, BREAK_POLARITY_HIGH);  /* hardware fault shutdown */
    timer_set_trigger_output(TIM1, TRGO_ON_UPDATE);       /* trigger ADC at period center */
    timer_enable_outputs(TIM1);
    timer_start(TIM1);
}
```

### Analog Peripherals

#### ADC (Analog-to-Digital Converter)

An ADC converts an analog voltage to a digital code. The ideal resolution of an $N$-bit converter with reference $V_{ref}$ is

$$\text{LSB} = \frac{V_{ref}}{2^{N}}$$

**Example:** a 12-bit ADC with $V_{ref} = 3.3\ \text{V}$ has LSB $= 3.3 / 4096 \approx 0.806\ \text{mV}$.

| Architecture | Characteristics | Typical Use |
| --- | --- | --- |
| **SAR (successive approximation)** | Medium speed, moderate-to-high resolution, low latency | General-purpose MCU ADCs, motor current sensing |
| **Sigma-delta** | High resolution, lower bandwidth, built-in filtering | Precision sensing, load cells, energy metering |
| **Pipeline** | Very high speed | Rare in general MCUs |
| **Flash** | Highest speed, low resolution | Specialized |

**Key specifications and considerations:**

- **Sampling time and source impedance:** the sample-and-hold capacitor must charge through the source impedance within the sampling window, otherwise readings are inaccurate. High-impedance sensors need a buffer amplifier or longer sample times.
- **Effective number of bits (ENOB):** real converters achieve fewer effective bits than nominal resolution due to noise and distortion.
- **Offset, gain error, INL/DNL:** calibrate when accuracy matters (many devices include a calibration routine and factory trim values).
- **Reference voltage:** accuracy depends on the reference, and a noisy supply used as a reference degrades results. Use a dedicated reference or ratiometric measurement where appropriate.
- **Oversampling and averaging:** averaging $2^{2k}$ samples increases resolution by about $k$ bits for uncorrelated noise [Inference: needs noise dithering and sufficiently white noise].
- **Simultaneous sampling:** for three-phase current measurement, sampling multiple channels at the same instant avoids phase skew, which some MCUs support with dual or multiple ADC units.
- **Trigger sources:** hardware triggers from timers synchronize sampling to the PWM cycle.
- **Anti-aliasing:** an analog low-pass filter before the ADC limits aliasing. The sample rate must exceed twice the highest signal frequency of interest (Nyquist), and practical designs oversample.
- **Conversion modes:** single, continuous, scan (multiple channels in sequence), injected (high-priority conversions that interrupt regular ones), and DMA-assisted.

The conversion from a code $D$ to a measured voltage and then to a physical quantity (for example, current through a shunt resistor $R_{sh}$ with amplifier gain $G$ and offset bias $V_{bias}$):

$$I = \frac{\dfrac{D}{2^{N}}\,V_{ref} - V_{bias}}{G\,R_{sh}}$$

#### DAC (Digital-to-Analog Converter)

A DAC produces an analog voltage from a digital code, used for setpoints, reference signals, analog output channels, and waveform generation. Considerations include output buffer settling time, resolution, output impedance, and update triggering (timer or DMA-driven waveforms).

#### Comparators and Op-Amps

On-chip comparators provide fast, hardware-level threshold detection (for example, **cycle-by-cycle overcurrent protection** that trips a timer break input without CPU involvement), and integrated programmable-gain amplifiers condition small signals such as shunt voltages. Hardware protection paths are preferable to software for fast faults because they do not depend on interrupt latency.

#### Temperature Sensor, Internal Reference, and VBAT Monitoring

Internal channels allow measuring die temperature, the internal reference (to infer the actual supply voltage), and the backup battery, supporting self-diagnostics and ADC compensation.

### Communication Peripherals

| Interface | Type | Typical Rates | Topology | Typical Robotics Use |
| --- | --- | --- | --- | --- |
| **UART/USART** | Asynchronous serial | Up to several Mbit/s | Point-to-point | Debug console, RS-232/RS-485 devices, GPS, modules |
| **SPI** | Synchronous serial, full-duplex | Up to tens of MHz | Master with chip-select per slave | IMUs, encoders, ADCs, flash, displays, motor drivers |
| **I2C** | Synchronous serial, 2-wire, half-duplex | 100 kHz, 400 kHz, 1 MHz (and higher modes) | Multi-drop addressed bus | Low-speed sensors, EEPROMs, I/O expanders |
| **CAN / CAN-FD** | Differential, multi-master, message-based | Up to 1 Mbit/s (classic), several Mbit/s (FD data phase) | Bus with termination | Distributed robot joints, drives, vehicles |
| **LIN** | Single-wire, master-slave | Up to about 20 kbit/s | Bus | Low-cost body or auxiliary nodes |
| **Ethernet MAC (with external PHY)** | Packet-based | 10/100 Mbit/s and above | Star/line (switched) | Industrial Ethernet, EtherCAT, PROFINET, EtherNet/IP |
| **USB (device/host/OTG)** | Host-managed | Full-speed 12 Mbit/s to high-speed 480 Mbit/s | Tiered star | Configuration, firmware update, data transfer |
| **SDIO / SD/MMC** | Memory card interface | Tens of MB/s | Point-to-point | Data logging |
| **QSPI / OSPI** | Quad/octal SPI | Tens to hundreds of MB/s | Point-to-point | External flash, execute-in-place |
| **I2S / SAI** | Audio serial | Audio rates | Point-to-point | Microphones, speech, audio |
| **SWD/JTAG** | Debug | Several MHz | Debug probe | Programming and debugging |
| **RS-485 (via UART with transceiver)** | Differential serial | Up to several Mbit/s | Multi-drop | Modbus RTU, industrial serial |

#### UART Details

Frame format: start bit, 5–9 data bits, optional parity, 1–2 stop bits. For 8N1, effective payload throughput is $0.8 \times$ the baud rate. Baud-rate accuracy depends on the clock; a mismatch above a few percent between the two ends can cause framing errors, and the error depends on the divider granularity, so check the achievable baud error in the reference manual. Features such as FIFOs, hardware flow control (RTS/CTS), idle-line detection, and DMA support reduce CPU load.

#### SPI Details

Four lines: SCLK, MOSI, MISO, and chip select. Four modes (CPOL, CPHA) define clock polarity and sampling edge, and master and slave must agree. SPI is fast, simple, and well suited to sensors needing deterministic, high-rate reads. Considerations: signal integrity at high clock rates (short traces, series termination), one chip select per slave, and DMA with hardware chip-select management for tight timing.

#### I2C Details

Open-drain lines with pull-ups. The rise time limits speed and bus capacitance:

$$t_r \approx 0.8473\,R_{pu}\,C_{bus}$$

(10% to 90% rise time for an RC charge). The pull-up value must be small enough to meet the rise-time requirement and large enough to stay within the sink current limit. Features include clock stretching, multi-master arbitration, 7-bit and 10-bit addressing, and repeated start. Bus lockup (a slave holding SDA low) is a known field failure, handled by clocking out nine pulses and generating a stop condition, or by power-cycling the device.

#### CAN Details

CAN uses **differential signaling with arbitration by message identifier** (lower ID wins, non-destructively), a bit-stuffing and CRC-protected frame, and automatic acknowledgment and error handling. The nominal bit time is divided into segments (sync, propagation, phase segments 1 and 2) set by a prescaler and time quanta:

$$t_{bit} = (1 + t_{seg1} + t_{seg2})\cdot t_q, \qquad \text{sample point} = \frac{1 + t_{seg1}}{1 + t_{seg1} + t_{seg2}}$$

All nodes must use compatible bit timing, a termination resistor (commonly 120 Ω) at both bus ends, and a transceiver. CAN-FD raises payload (up to 64 bytes) and allows a faster data phase. Hardware **acceptance filters** discard irrelevant messages without CPU involvement, and message mailboxes or FIFOs buffer frames. Bus-off handling and error counters should be monitored in firmware.

#### Ethernet and Industrial Ethernet

An Ethernet MAC on the MCU connects to an external PHY through MII, RMII, or RGMII. Real-time industrial protocols such as EtherCAT require either a specialized slave controller or a suitable MAC with a stack, and timing features (hardware timestamping per IEEE 1588) support synchronization. Link-layer determinism depends on the protocol and hardware design, and not on the MCU alone.

#### Protocol Selection Guide

| Need | Suitable Choice |
| --- | --- |
| Short on-board link to a sensor, high speed | SPI |
| Several slow sensors with few pins | I2C |
| Robust multi-node bus in electrically noisy environments | CAN / CAN-FD, RS-485 |
| Deterministic high-rate motion network | EtherCAT or other industrial Ethernet |
| Debug console, simple modules | UART |
| PC interface and updates | USB |
| High-bandwidth memory | QSPI/OSPI |

### Protection, Safety, and Supervision Peripherals

| Peripheral | Function |
| --- | --- |
| **Independent watchdog (IWDG)** | Runs from a separate low-speed oscillator and resets the MCU if not refreshed in time, so it keeps functioning even if the main clock fails |
| **Window watchdog (WWDG)** | Requires refresh within a time window (not too early, not too late), detecting runaway code that refreshes in a tight loop |
| **CRC unit** | Hardware CRC for memory and message integrity checks |
| **Flash ECC / SRAM parity or ECC** | Error detection and correction for memory faults, with error flags and interrupts |
| **Memory protection unit (MPU)** | Access control between code regions |
| **Clock security system** | Detects clock failure and switches source |
| **Brown-out detector** | Resets or alerts on supply droop |
| **Lockstep dual-core (on safety MCUs)** | Two cores execute identical code, and a comparator detects divergence |
| **Hardware safety peripherals (voltage monitors, built-in self-test, safety timers)** | Support functional safety diagnostic coverage |
| **Break/fault inputs on PWM timers** | Hardware shutdown of motor outputs |
| **Safe torque off (STO) interface support** | Independent hardware path to disable power stage (external to the MCU in many designs) |
| **Cryptographic accelerators, secure boot, TrustZone-style isolation, RNG, unique ID** | Secure firmware and communication |

**Watchdog usage guidance:** service the watchdog from a place that proves system health (for example, after all critical tasks report progress), not from a timer interrupt that would continue to run even if the main application hung. Treat a watchdog reset as a fault event, log it, and drive outputs to a safe state.

### Putting It Together: Motor Control Peripheral Chain

A representative use that shows several peripherals cooperating in hardware: a brushless motor drive using field-oriented control.

```mermaid
flowchart LR
    T[Advanced Timer: Center-Aligned PWM] -->|TRGO at period center| A[ADC: Simultaneous Phase Current Sampling]
    A -->|End-of-conversion| D[DMA]
    D --> M[SRAM Sample Buffer]
    A -->|Interrupt| I[Current-Loop ISR]
    E[Encoder Timer / Hall Inputs] --> I
    I -->|Clarke, Park, PI, inverse Park| W[Compare Register Update]
    W --> T
    T --> G[Gate Driver and Inverter]
    C[Comparator: Overcurrent] -->|Break| T
    I --> L[Main Loop / RTOS: Velocity and Position Loops, CAN Commands]
```

**Sequence per PWM period:**

1. The timer reaches the center of the PWM period and generates a trigger output.
2. The ADC samples phase currents at that instant (minimal switching noise).
3. The conversion-complete interrupt (or DMA transfer-complete) starts the current-loop interrupt.
4. The ISR reads the encoder or estimator angle, computes the control law, and writes new compare values.
5. The timer applies the new values at the next update event (preload).
6. In parallel, hardware overcurrent comparators can force a break event without waiting for software.

**Timing budget:** with a 20 kHz PWM, the period is 50 µs. If the current-loop ISR needs 12 µs, CPU utilization from this ISR is $12/50 = 24\%$, leaving the rest for communication handling, velocity and position loops, and diagnostics. The budget must include the worst case, including interference from other interrupts.

### MCU Selection Procedure

1. **Define the control and I/O requirements:** loop rates, number of axes, sensor and actuator counts, required resolution, communication interfaces and protocols.
2. **Estimate compute load:** cycles per control iteration, including worst-case branches, math (floating-point versus fixed-point), filters, and communications stack overhead, with margin.
3. **Choose the core class:** FPU and DSP needs, lockstep or safety requirements, security features, and whether multi-core partitioning is helpful.
4. **Check memory:** flash for firmware plus a second image for updates (dual bank or external), RAM for stacks, buffers, and protocol stacks, and non-volatile storage for parameters and logs.
5. **Match peripherals:** number of advanced timers and complementary outputs, ADC count, channels and simultaneous sampling, DAC, comparators, CAN/CAN-FD channels, Ethernet, USB, and SPI/I2C/UART instances. Check **pin multiplexing conflicts**, since not every peripheral combination can be routed at once.
6. **Evaluate real-time features:** DMA channels and request mapping, TCM, hardware triggers between peripherals, interrupt count and priorities.
7. **Consider the environment:** temperature grade, EMC robustness, supply range, and I/O voltage levels.
8. **Consider functional safety and security needs:** certification support packages, diagnostic features, secure boot, and update mechanisms.
9. **Evaluate ecosystem and lifecycle:** toolchain, debug probes, RTOS and driver support, vendor longevity commitments, supply availability, and cost.
10. **Prototype and measure:** use an evaluation board to measure actual ISR time, jitter, and ADC noise before committing.

### Initialization and Firmware Considerations

#### Typical Startup Sequence

1. Reset, then the core loads the initial stack pointer and reset vector from the vector table.
2. Startup code initializes `.data` (copy from flash to RAM) and `.bss` (zero), and optionally sets up TCM or caches.
3. System initialization configures clocks, flash wait states, and power regulators.
4. Application initialization enables peripheral clocks, configures GPIO alternate functions, sets up peripherals, DMA, and interrupts.
5. Outputs are held in a safe state until configuration completes.
6. The main loop or RTOS scheduler starts.

#### Configuration Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Peripheral clock not enabled | Register writes ignored | Enable clock first; verify by reading back |
| Wrong pin alternate-function mapping | Peripheral not connected to the expected pin | Check the datasheet alternate-function table |
| Flash wait states too low for the clock | Hard faults or random crashes | Set wait states before raising frequency |
| Interrupt not enabled at both the peripheral and the controller | Handler never fires | Enable at both levels; clear pending flags |
| Failing to clear the interrupt flag | Handler re-enters continuously | Clear the source flag per the manual |
| Race on shared variables | Corrupted data | `volatile`, atomic access, critical sections |
| DMA/cache incoherency | Stale data | Non-cacheable buffers or cache maintenance |
| Unaligned or wrong-width register access | Faults or incorrect behavior | Use the register width given in the manual |
| Floating-point in ISR without context handling | Corrupted FPU state or extra latency | Configure lazy stacking correctly or avoid FPU in ISRs |
| Unused pins left floating | Excess power, noise, and spurious behavior | Configure as analog, or output low, or pulled input |

#### Fixed-Point vs. Floating-Point

On cores without an FPU, fixed-point arithmetic (for example, Q15 or Q31 formats) is much faster than software floating point. On cores with an FPU, single-precision floating point is generally efficient and simplifies control code, although **mixing double-precision constants** into expressions can silently invoke slow software routines on single-precision-only FPUs, so use `f` suffixes and compile-time flags carefully.

### Debugging, Profiling, and Verification

- **SWD/JTAG debugging:** breakpoints, watchpoints, register inspection, and flash programming.
- **Trace (ITM/ETM and similar):** low-overhead event logging and instruction trace on parts that support it.
- **Cycle counters (for example, DWT on Cortex-M):** measure ISR execution time and jitter.
- **GPIO toggling and logic analyzer or oscilloscope:** measure real-time behavior externally, such as ISR duration (set a pin at entry, clear at exit).
- **Static analysis and coding standards (for example, MISRA C):** reduce defect classes in safety-related and industrial firmware.
- **Hardware-in-the-loop (HIL) testing:** exercise control firmware against a simulated plant.
- **Fault injection:** verify watchdog, brown-out, and error-handling paths actually bring the system to a safe state.
- **Worst-case execution time and schedulability analysis:** for hard real-time guarantees, combine measured and analyzed timing with priorities and blocking.

### Safety and Standards

- **Functional safety:** MCUs used in safety functions (for example, safe motor monitoring, safe stop) should be assessed against relevant standards, such as IEC 61508, ISO 13849-1, IEC 62061, ISO 26262 (automotive), and IEC 61800-5-2 (safety functions in adjustable speed drives), with vendor-supplied safety manuals and diagnostic coverage data (verify current editions and applicability).
- **Safe-state design:** define outputs at reset, brown-out, and fault, using external pull resistors or hardware shutdown paths so that a hung MCU does not leave an actuator energized.
- **Independence:** safety-critical protection should not rely only on the same software that may be faulty. Use hardware comparators, independent watchdogs, and separate shutdown channels.
- **EMC and ESD:** industrial environments require input protection, filtering, grounding strategy, and compliance with EMC standards (for example, the IEC 61000-4 series, verify applicable parts).
- **Security:** secure boot, authenticated updates, and debug-port lockdown protect connected robots from tampering.
- **Behavior disclaimer:** timing, electrical limits, memory endurance, and peripheral behavior vary by device and silicon revision, and must be confirmed from the datasheet, reference manual, errata, and validated on target hardware.

### Common Failure Modes and Mitigations

| Failure | Likely Cause | Mitigation |
| --- | --- | --- |
| Random resets | Brown-out, watchdog timeout, supply noise, stack overflow | Check reset-cause register, improve decoupling, add stack guard, review watchdog servicing |
| Jittery control loop | Interrupt contention, flash wait states, cache misses, long critical sections | Prioritize ISRs, use TCM, shorten handlers, measure with cycle counter |
| Noisy ADC readings | Reference noise, layout coupling, switching noise at sample instant, insufficient sampling time | Sample at the PWM center, filter, buffer high-impedance sources, ground and layout improvements |
| Lost serial data | Interrupt latency, overrun, no DMA or FIFO | Use DMA, larger buffers, hardware flow control |
| CAN bus-off | Wrong bit timing, missing termination, wiring faults | Verify timing and termination, handle bus-off recovery |
| I2C lockup | Slave stuck holding SDA | Bus recovery sequence, timeouts, power cycling the slave |
| Flash corruption | Power loss during write, endurance exceeded | Journaling, power-fail detection, wear leveling |
| Shoot-through in the bridge | Insufficient dead-time, gate driver mismatch | Correct dead-time, hardware interlocks, tests with current limiting |
| Missed encoder counts | Input noise, too-fast edges, counter overflow handling errors | Input filters, hardware encoder mode, overflow tracking |
| Peripheral does not work | Clock disabled, wrong pin mux, reset state not cleared | Verify enable bits, pin mapping, and reset release |
| Hard fault on access | Unmapped address, unaligned access, MPU violation | Capture fault registers, validate pointers, check memory map |
| Thermal shutdown or drift | High power dissipation, inadequate cooling | Reduce clock, thermal design, derate |

### Example Application Scenarios

**Example 1: Gripper controller node**

A Cortex-M4 MCU with an FPU drives a BLDC finger motor using a complementary-PWM timer and phase current ADC sampling synchronized to the PWM center. A SPI magnetic encoder provides position, a CAN-FD interface carries commands from the arm controller, and an independent watchdog and a hardware overcurrent comparator provide protection. A fingertip force sensor is read through an I2C or SPI front end with DMA.

**Example 2: Multi-axis servo drive**

A high-performance MCU or DSC with several advanced timers, multiple simultaneous-sampling ADC units, and an EtherCAT slave interface closes current loops at 20–40 kHz and velocity/position loops at lower rates. Quadrature encoder interfaces and absolute-encoder serial interfaces provide feedback, while dual-core or lockstep features support safe-torque-off monitoring.

**Example 3: Sensor hub for a mobile robot**

A low-power MCU aggregates IMU (SPI), wheel encoders (timer encoder mode), ultrasonic sensors (input capture), and battery voltage (ADC) and forwards fused data over UART or CAN to a main computer. DMA-driven reads keep CPU load low, and stop-mode sleep between samples extends battery life.

**Example 4: Process-tool controller (dispensing)**

An MCU controls a metering pump with PWM and a pressure sensor through the ADC, runs a PI loop at 1 kHz, receives start/stop and flow setpoints over fieldbus, and adjusts flow in proportion to a speed signal from the robot using a timer capture input. A window watchdog and brown-out reset ensure safe shutdown of the valve on faults.

### Conclusion

Microcontroller architecture and peripherals define what a robotic or automated system can do in real time. The core, memory system, and bus matrix set raw capability and determinism. Clocking, reset, and power structures set robustness and energy behavior. Interrupts and DMA decouple time-critical events from CPU load. Timers, ADCs, and communication controllers turn physical signals and network messages into data the firmware can use, and protection and safety peripherals keep failures contained. Strong designs treat the MCU as a coordinated system, using hardware features (synchronized triggers, hardware break inputs, DMA, acceptance filters) to guarantee timing and safety, while verifying behavior through measurement. Device-specific details change by vendor, family, and silicon revision, so reference manuals, datasheets, errata, and on-target validation are essential.

**Related Topics**

- Real-Time Operating Systems and Scheduling
- Interrupt Handling and Latency Analysis
- Bootloaders and Firmware Update Mechanisms
- Motor Control Firmware (FOC, Trapezoidal Commutation)
- Industrial Fieldbus and Real-Time Ethernet (CAN, EtherCAT)
- Sensor Interfacing and Signal Conditioning
- Memory Management and Linker Scripts
- Watchdogs, Fault Handling, and Functional Safety Firmware
- Low-Power Design and Power Management
- Embedded Security and Secure Boot
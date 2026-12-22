## Microcontroller Families: ARM Cortex-M, RISC-V, and AVR


### Overview

A **microcontroller unit (MCU)** integrates a processor core, non-volatile memory (Flash), volatile memory (SRAM), clocking, and peripherals (GPIO, timers, ADC, serial interfaces) on a single die. In Cyber-Physical Systems (CPS) and Industry 4.0, MCUs form the sensing, actuation, and local-control layer: they sample sensors, run control loops, speak fieldbus and IoT protocols, and enforce deterministic timing.

Three architecture families dominate the landscape:

| Attribute | ARM Cortex-M | RISC-V | AVR (8-bit, Microchip) |
| --- | --- | --- | --- |
| Word size | 32-bit | 32-bit (RV32) typical; 64-bit (RV64) exists | 8-bit data path |
| ISA model | Proprietary, licensed (Arm Ltd.) | Open standard (RISC-V International), modular | Proprietary (Microchip/Atmel) |
| Architecture style | Load/store RISC, Thumb/Thumb-2 | Load/store RISC, base + extensions | Modified Harvard RISC, 8-bit |
| Typical clock | 16 MHz – 600+ MHz | 16 MHz – 400+ MHz | 1 – 24 MHz (some to 32 MHz) |
| Interrupt model | NVIC (integrated) | CLINT/PLIC/CLIC (implementation-defined) | Simple vector table, flat priorities |
| Ecosystem maturity | Very mature (CMSIS, vendor SDKs) | Rapidly growing, fragmented | Mature, hobbyist-heavy (Arduino) |
| Typical use | Industrial control, motor drive, IoT, safety | Custom silicon, IoT, research, cost-sensitive | Simple control, education, legacy |

**Key Points**

- Architecture (ISA) and microarchitecture (core implementation) are distinct: Arm and RISC-V define ISAs; vendors (ST, NXP, Espressif, SiFive, Microchip) build silicon around them.
- ISA choice affects toolchain, licensing cost, ecosystem, safety certification pathways, and long-term supply risk.
- Peripheral set, memory, power, and vendor support often matter more than raw core performance.

### Fundamental Architecture Concepts

#### Harvard vs. Von Neumann

- **Von Neumann**: single address space and bus for code and data.
- **Harvard**: separate code and data buses/memories, allowing simultaneous instruction fetch and data access.
- **Modified Harvard**: separate buses internally, but a unified address view or mechanisms to read constants from code memory.

Classic AVR is a strict Harvard design (separate address spaces for Flash program memory and SRAM data memory). Cortex-M uses a modified Harvard design (separate I-Code and D-Code buses, unified 4 GB address map). RISC-V implementations vary: small cores often use a unified memory map with separate instruction/data ports.

#### RISC Principles

All three families follow a load/store RISC philosophy: arithmetic operates on registers, and memory is accessed only via explicit load/store instructions.

#### Performance Metrics

Throughput is commonly estimated from:

$$\text{Execution time} = \frac{\text{Instruction count} \times \text{CPI}}{f_{clk}}$$

where $\text{CPI}$ is cycles per instruction and $f_{clk}$ is the clock frequency. Common benchmark metrics include CoreMark/MHz and DMIPS/MHz. Published figures depend on compiler, flags, and memory configuration, so they should be compared only under matched conditions.

Power is approximated for CMOS logic by dynamic power:

$$P_{dyn} \approx \alpha C V_{DD}^{2} f_{clk}$$

where $\alpha$ is the switching activity factor, $C$ the switched capacitance, and $V_{DD}$ the supply voltage. Static (leakage) power adds to this and dominates in deep-sleep modes.

### ARM Cortex-M

#### Family Overview

Cortex-M cores are Arm's microcontroller-profile ("M-profile") processors, designed for deterministic, low-latency, low-power embedded control. Arm licenses the core design; silicon vendors integrate it with their own memory and peripherals.

| Core | Architecture | Key Features | Typical Application |
| --- | --- | --- | --- |
| Cortex-M0 / M0+ | Armv6-M | Thumb + small Thumb-2 subset, 2-stage pipeline (M0+), very low power | Sensors, simple controllers |
| Cortex-M3 | Armv7-M | Full Thumb-2, hardware divide, NVIC, optional MPU | General control |
| Cortex-M4 | Armv7E-M | M3 + DSP instructions (SIMD, MAC), optional single-precision FPU | Motor control, audio, filtering |
| Cortex-M7 | Armv7E-M | Superscalar 6-stage pipeline, optional double-precision FPU, caches, TCM | High-performance control, HMI |
| Cortex-M23 | Armv8-M Baseline | TrustZone for Armv8-M, small footprint | Secure IoT endpoints |
| Cortex-M33 | Armv8-M Mainline | TrustZone, DSP, optional FPU | Secure general-purpose IoT |
| Cortex-M55 | Armv8.1-M | Helium (M-profile Vector Extension, MVE) | Edge ML / DSP |
| Cortex-M85 | Armv8.1-M | Helium, highest M-profile performance | High-performance edge ML |

[Unverified] Exact feature availability (FPU, MPU, caches, TCM size) is configured by the silicon vendor and varies per part; always consult the specific device datasheet and reference manual.

#### Programmer's Model

- 16 core registers: R0–R12 (general purpose), R13 (SP, with MSP/PSP banking), R14 (LR), R15 (PC).
- Special registers: xPSR (program status), PRIMASK/FAULTMASK/BASEPRI (interrupt masking), CONTROL (privilege and stack selection).
- Two operating modes: **Thread mode** and **Handler mode**; two privilege levels: **privileged** and **unprivileged**.
- Two stack pointers: **Main Stack Pointer (MSP)** typically for exceptions/OS kernel and **Process Stack Pointer (PSP)** typically for application tasks, which is the basis for RTOS context switching.

#### Thumb-2 Instruction Set

Thumb-2 mixes 16-bit and 32-bit instructions, delivering good code density with near-ARM-state performance. Cortex-M cores execute only Thumb/Thumb-2 (no legacy 32-bit ARM state).

#### Nested Vectored Interrupt Controller (NVIC)

The NVIC is tightly coupled to the core and provides:

- Configurable priority levels (number of implemented priority bits is vendor-defined).
- Priority grouping (preemption priority vs. sub-priority).
- Tail-chaining and late-arrival optimization, reducing back-to-back interrupt latency.
- Automatic hardware stacking and unstacking of context (R0–R3, R12, LR, PC, xPSR) on exception entry/exit.

Interrupt entry latency on Cortex-M3/M4 is nominally 12 cycles with zero-wait-state memory; it varies with core, memory wait states, and bus contention.

#### Memory Map

The Armv7-M/Armv8-M architecture defines a fixed 4 GB address layout:

| Region | Typical Address Range | Purpose |
| --- | --- | --- |
| Code | 0x0000_0000 – 0x1FFF_FFFF | Flash, boot memory |
| SRAM | 0x2000_0000 – 0x3FFF_FFFF | On-chip RAM, bit-band region (M3/M4) |
| Peripheral | 0x4000_0000 – 0x5FFF_FFFF | Device peripherals |
| External RAM | 0x6000_0000 – 0x9FFF_FFFF | External memory |
| External Device | 0xA000_0000 – 0xDFFF_FFFF | External devices |
| Private Peripheral Bus | 0xE000_0000 – 0xE00F_FFFF | NVIC, SysTick, SCB, debug |
| Vendor-specific | 0xE010_0000 – 0xFFFF_FFFF | Vendor use |

#### Debug and Trace

- **SWD (Serial Wire Debug)** (2-pin) and JTAG interfaces via the Debug Access Port.
- **Breakpoint unit (FPB)**, **Data Watchpoint and Trace (DWT)**, **Instrumentation Trace Macrocell (ITM)**, and optional **Embedded Trace Macrocell (ETM)** for instruction trace.
- **CoreSight** is Arm's debug and trace architecture.

#### Security and Safety Features

- **MPU (Memory Protection Unit)**: region-based access control for tasks (optional on many parts).
- **TrustZone for Armv8-M** (M23/M33/M55/M85): hardware-enforced Secure and Non-secure worlds with fast transitions.
- **Pointer Authentication and Branch Target Identification (PACBTI)** on Armv8.1-M cores (availability varies by core and implementation).
- Safety-oriented variants (e.g., Cortex-M7 in lockstep configurations, Arm "Fusa"-designated cores) are offered by some vendors for IEC 61508 / ISO 26262 contexts.

#### Software Ecosystem

- **CMSIS (Cortex Microcontroller Software Interface Standard)**: core access, DSP, NN, RTOS API (CMSIS-RTOS2), device headers.
- Toolchains: GCC (arm-none-eabi-gcc), LLVM/Clang, Arm Compiler 6, IAR EWARM, Keil MDK.
- RTOS support: FreeRTOS, Zephyr, Azure RTOS (ThreadX), RTX, Mbed OS (status varies).
- Vendor families: STMicroelectronics STM32, NXP LPC/i.MX RT/Kinetis, Microchip SAM, Renesas RA, TI MSPM0/Tiva, Nordic nRF52/nRF53/nRF91, Infineon PSoC/XMC.

**Example: Minimal Cortex-M GPIO Blink (CMSIS-style, STM32F4)**

```c
#include "stm32f4xx.h"

static void delay(volatile uint32_t n) {
    while (n--) { __NOP(); }
}

int main(void) {
    /* Enable GPIOA clock */
    RCC->AHB1ENR |= RCC_AHB1ENR_GPIOAEN;

    /* PA5 as general-purpose output */
    GPIOA->MODER &= ~(3U << (5 * 2));
    GPIOA->MODER |=  (1U << (5 * 2));

    for (;;) {
        GPIOA->ODR ^= (1U << 5);   /* toggle PA5 */
        delay(500000);
    }
}
```

**Output**

PA5 toggles at a rate determined by clock configuration and compiler optimization level (behavior may vary by board and clock setup).

**Example: SysTick-Based Periodic Interrupt**

```c
#include "stm32f4xx.h"

volatile uint32_t ms_ticks = 0;

void SysTick_Handler(void) {
    ms_ticks++;
}

int main(void) {
    SystemCoreClockUpdate();
    /* 1 ms tick */
    SysTick_Config(SystemCoreClock / 1000U);

    for (;;) {
        /* application loop */
    }
}
```

`SysTick_Config()` loads the reload register, enables the SysTick interrupt, and starts the counter; the handler name must match the vector table entry.

### RISC-V

#### Philosophy and Governance

RISC-V is an **open, royalty-free ISA** originating at UC Berkeley and now stewarded by **RISC-V International**. Anyone may implement the ISA without license fees, though specific core implementations (e.g., from SiFive, Andes, Codasip, or open-source projects) may be commercial or open-source with their own licenses.

#### Modular ISA Structure

RISC-V consists of a mandatory **base integer ISA** plus optional **standard extensions**:

| Name | Description |
| --- | --- |
| RV32I / RV64I / RV128I | Base integer ISA (32/64/128-bit) |
| RV32E | Embedded base with 16 registers (reduced area) |
| M | Integer multiply/divide |
| A | Atomic operations |
| F / D / Q | Single/double/quad-precision floating point |
| C | Compressed 16-bit instructions (code density) |
| Zicsr | Control and Status Register instructions |
| Zifencei | Instruction-fetch fence |
| B (Zba/Zbb/Zbc/Zbs) | Bit manipulation |
| V | Vector extension |
| P | Packed-SIMD / DSP (status varies) |

The common shorthand **RV32IMAC** denotes a 32-bit core with base integer, multiply/divide, atomics, and compressed instructions. **G** historically denotes the general-purpose bundle (IMAFD plus Zicsr/Zifencei).

[Unverified] Ratification status of individual extensions evolves; consult the current RISC-V International specification for the authoritative list.

#### Privilege Architecture

- **Machine mode (M-mode)**: highest privilege, mandatory; used by firmware.
- **Supervisor mode (S-mode)**: for OS kernels (optional).
- **User mode (U-mode)**: for applications (optional).
- Typical bare-metal MCUs implement M-mode only, or M + U for isolation.
- **Physical Memory Protection (PMP)** provides region-based memory protection analogous to the Cortex-M MPU.

#### Programmer's Model

- 32 integer registers x0–x31 ($x0$ hardwired to zero); RV32E has x0–x15.
- ABI names: ra (return address), sp, gp, tp, t0–t6 (temporaries), s0–s11 (saved), a0–a7 (arguments).
- No condition flags register; comparisons are fused into branch instructions.
- Control and Status Registers (CSRs) such as `mstatus`, `mtvec`, `mepc`, `mcause`, `mie`, `mip`.

#### Interrupts and Exceptions

The base specification defines machine-level traps via `mtvec`, `mepc`, and `mcause`. Interrupt controllers are implementation-defined:

- **CLINT (Core-Local Interruptor)**: software and timer interrupts.
- **PLIC (Platform-Level Interrupt Controller)**: external interrupt prioritization and routing.
- **CLIC (Core-Local Interrupt Controller)**: lower-latency, vectored, preemptive interrupt scheme aimed at microcontrollers.
- **ECLIC** and vendor-specific controllers (e.g., on Nuclei or GigaDevice parts).

Because interrupt latency and behavior depend on the implementation, porting RTOS code between RISC-V MCUs may require controller-specific adaptation.

#### Ecosystem and Silicon

- Vendors and examples: Espressif (ESP32-C3/C6/H2), GigaDevice (GD32V), WCH (CH32V), SiFive (FE310, E-series), Microchip (PolarFire SoC), Renesas, Telink, Andes cores, Raspberry Pi RP2350 (includes Hazard3 RISC-V cores alongside Arm cores).
- Toolchains: GCC (riscv32-unknown-elf / riscv-none-elf), LLVM/Clang, IAR, Rust (`riscv32imc-unknown-none-elf` target family).
- RTOS: FreeRTOS, Zephyr, RT-Thread, NuttX.
- Debug: RISC-V Debug Specification with JTAG-based debug module; OpenOCD support.

**Example: RISC-V Assembly (RV32I) Summation Loop**

```asm
# a0 = n, returns sum 1..n in a0
sum_to_n:
    li   t0, 0          # sum = 0
    li   t1, 1          # i = 1
loop:
    bgt  t1, a0, done   # if i > n goto done
    add  t0, t0, t1     # sum += i
    addi t1, t1, 1      # i++
    j    loop
done:
    mv   a0, t0
    ret
```

**Example: Minimal RISC-V Trap Setup (Bare-Metal C)**

```c
#include <stdint.h>

extern void trap_handler(void);

static inline void write_mtvec(uintptr_t addr) {
    __asm__ volatile ("csrw mtvec, %0" :: "r"(addr));
}

static inline void enable_machine_interrupts(void) {
    uintptr_t mstatus_mie = (1u << 3);
    __asm__ volatile ("csrs mstatus, %0" :: "r"(mstatus_mie));
}

void init_traps(void) {
    write_mtvec((uintptr_t)trap_handler);  /* direct mode: low 2 bits = 0 */
    enable_machine_interrupts();
}
```

The `mtvec` base address must meet alignment requirements (mode bits occupy the low bits); a vector-mode setup uses a different encoding and alignment.

### AVR

#### Family Overview

AVR is an 8-bit RISC microcontroller architecture introduced by Atmel (now Microchip Technology). It is widely known through the **Arduino** platform (ATmega328P on Uno/Nano, ATmega2560 on Mega).

| Sub-family | Examples | Notes |
| --- | --- | --- |
| tinyAVR | ATtiny85, ATtiny412, ATtiny1616 | Small pin count, low cost |
| megaAVR | ATmega328P, ATmega2560, ATmega4809 | Most common, richer peripherals |
| AVR Dx | AVR128DA/DB, AVR64DD | Newer, higher performance, advanced analog, event system |
| XMEGA | ATxmega series | DMA, crypto, faster peripherals |
| AVR32 | (legacy) | 32-bit, discontinued, unrelated to 8-bit ISA |

#### Architecture

- **Modified Harvard**: separate program (Flash) and data (SRAM) address spaces; `LPM` instruction reads constants from Flash.
- **32 general-purpose 8-bit registers** (R0–R31), with R26–R31 forming 16-bit pointer pairs **X, Y, Z**.
- Most instructions execute in **one clock cycle**, giving near 1 MIPS/MHz and highly predictable timing.
- 2-stage pipeline (fetch/execute).
- Status register **SREG** (flags: I, T, H, S, V, N, Z, C).
- 16-bit instruction words (mostly), 8-bit ALU.

#### Memory

| Memory | Purpose | Typical Size (ATmega328P) |
| --- | --- | --- |
| Flash | Program storage | 32 KB |
| SRAM | Data, stack, heap | 2 KB |
| EEPROM | Non-volatile data | 1 KB |

Limited SRAM requires careful memory discipline: avoid dynamic allocation, store constant tables in Flash using `PROGMEM`.

#### Interrupts

A simple vector table with fixed priorities (lower vector address = higher priority). Interrupts do not nest by default: hardware clears the global interrupt flag on entry, and nesting requires explicitly re-enabling it.

#### Peripherals (megaAVR example)

- GPIO ports with data direction (DDRx), output (PORTx), and input (PINx) registers.
- 8/16-bit timers with PWM, input capture, output compare.
- 10-bit ADC, analog comparator.
- USART, SPI, I²C (TWI).
- Watchdog timer, brown-out detector, sleep modes.
- Newer AVR parts add an **Event System** and **Configurable Custom Logic (CCL)** for peripheral-to-peripheral signaling without CPU intervention.

#### Toolchain

- **avr-gcc** with **avr-libc**, **AVRDUDE** for programming.
- **Microchip Studio** / MPLAB X, **PlatformIO**, **Arduino IDE**.
- Programming interfaces: ISP (SPI-based), debugWIRE, PDI, UPDI (newer parts).

**Example: AVR GPIO Blink (avr-gcc, ATmega328P)**

```c
#define F_CPU 16000000UL
#include <avr/io.h>
#include <util/delay.h>

int main(void) {
    DDRB |= (1 << DDB5);          /* PB5 as output */
    for (;;) {
        PORTB ^= (1 << PORTB5);   /* toggle PB5 */
        _delay_ms(500);
    }
}
```

**Example: Timer1 CTC Interrupt (ATmega328P, 1 Hz at 16 MHz)**

```c
#define F_CPU 16000000UL
#include <avr/io.h>
#include <avr/interrupt.h>

ISR(TIMER1_COMPA_vect) {
    PORTB ^= (1 << PORTB5);
}

int main(void) {
    DDRB |= (1 << DDB5);

    TCCR1A = 0;
    TCCR1B = (1 << WGM12) | (1 << CS12) | (1 << CS10);  /* CTC, prescaler 1024 */
    OCR1A  = 15624;                                      /* 16e6/1024 - 1 */
    TIMSK1 = (1 << OCIE1A);

    sei();
    for (;;) { }
}
```

The compare value follows from:

$$\text{OCR1A} = \frac{f_{CPU}}{N \cdot f_{out}} - 1 = \frac{16\times10^{6}}{1024 \cdot 1} - 1 = 15624$$

where $N$ is the prescaler and $f_{out}$ the desired interrupt rate.

### Comparative Analysis

#### Interrupt Handling

| Feature | Cortex-M | RISC-V | AVR |
| --- | --- | --- | --- |
| Controller | NVIC (architecturally defined) | CLINT/PLIC/CLIC (implementation-defined) | Simple, fixed vector table |
| Hardware context save | Automatic (8 registers) | Software (typically) unless vendor-specific fast-interrupt support | Software (ISR prologue by compiler) |
| Nesting | Native, priority-based | Depends on controller (CLIC supports preemption) | Manual re-enable |
| Latency | Low, well specified | Implementation-dependent | Low, deterministic at low clocks |

#### Code Density and Performance

- Cortex-M Thumb-2 and RISC-V with the C extension both reduce code size relative to fixed-width 32-bit encodings.
- AVR 8-bit arithmetic on 16/32-bit values requires multiple instructions, so 32-bit math is expensive.
- [Inference] For computation-heavy 32-bit workloads, Cortex-M or RV32 cores will generally outperform AVR per clock, but results depend on the compiler, memory system, and workload.

#### Ecosystem and Risk

| Dimension | Cortex-M | RISC-V | AVR |
| --- | --- | --- | --- |
| Licensing | Per-core licensing / royalties to Arm via silicon vendor | Royalty-free ISA | Proprietary, single vendor |
| Vendor choice | Very broad | Growing, many small/regional vendors | Microchip only |
| Tooling maturity | Excellent | Good and improving | Excellent for classic parts |
| Safety certification | Established tool qualification and certified RTOS options | Emerging | Limited |
| Long-term trend | Dominant in industrial MCUs | Growing in cost-sensitive and custom silicon | Stable, legacy and education |

### Selection Criteria for CPS and Industry 4.0

#### Decision Factors

1. **Real-time requirements**: hard deadlines, jitter tolerance, interrupt latency.
2. **Computational load**: control law complexity, DSP, ML inference, floating-point needs.
3. **Memory**: Flash/SRAM footprint including RTOS, protocol stacks (TLS, MQTT, OPC UA), OTA update space.
4. **Peripherals**: PWM resolution, ADC channels/speed, CAN/CAN-FD, Ethernet (TSN-capable?), USB, SPI/I²C count.
5. **Connectivity**: integrated Wi-Fi/BLE/802.15.4 (e.g., Espressif, Nordic) versus external modules.
6. **Power budget**: active current per MHz, sleep modes, wake-up time.
7. **Security**: secure boot, hardware crypto, TrustZone/PMP, key storage, lifecycle management.
8. **Functional safety**: IEC 61508 / ISO 13849 / ISO 26262 suitability; lockstep cores, ECC, safety manuals.
9. **Supply chain and lifecycle**: longevity commitments (typically 10–15 years for industrial parts, vendor-dependent), second sources.
10. **Tooling and team skill**: debuggers, compilers, existing code base, RTOS support.

#### Typical Matches

| Application | Likely Choice | Rationale |
| --- | --- | --- |
| Servo/BLDC motor control with FOC | Cortex-M4/M7/M33 | FPU, DSP, advanced timers, mature libraries |
| Industrial gateway / protocol conversion | Cortex-M7 / M33 | Ethernet, TLS, memory capacity |
| Wireless sensor node | Cortex-M0+/M33, RISC-V with BLE/Wi-Fi | Low power, integrated radio |
| Cost-sensitive smart-home/IoT device | RISC-V (e.g., ESP32-C series) | Integrated connectivity, low cost |
| Simple relay/actuator controller, legacy panel | AVR | Simplicity, robustness, low cost |
| Prototyping and education | AVR (Arduino), Cortex-M, RISC-V dev boards | Accessibility |
| Safety-rated controller | Lockstep Cortex-M / Cortex-R, certified MCUs | Diagnostic coverage, safety documentation |

### Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Arial, sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">MCU Family Positioning (svg_diagram)</text>
<line x1="60" y1="380" x2="720" y2="380" stroke="#333" stroke-width="2" />
<line x1="60" y1="380" x2="60" y2="50" stroke="#333" stroke-width="2" />
<text x="390" y="408" text-anchor="middle">Relative Performance and Complexity (conceptual, not to scale)</text>
<text x="20" y="215" transform="rotate(-90 20 215)" text-anchor="middle">Ecosystem and Feature Breadth</text>
<rect x="90" y="300" width="130" height="60" fill="#fde4c8" stroke="#a65e00" rx="6" />
<text x="155" y="326" text-anchor="middle" font-weight="bold">AVR (8-bit)</text>
<text x="155" y="344" text-anchor="middle">ATtiny / ATmega</text>
<rect x="260" y="230" width="150" height="60" fill="#d6e8ff" stroke="#1f5fa8" rx="6" />
<text x="335" y="256" text-anchor="middle" font-weight="bold">Cortex-M0+/M3</text>
<text x="335" y="274" text-anchor="middle">Low-power, general</text>
<rect x="260" y="130" width="150" height="60" fill="#d6e8ff" stroke="#1f5fa8" rx="6" />
<text x="335" y="156" text-anchor="middle" font-weight="bold">Cortex-M4/M7/M33</text>
<text x="335" y="174" text-anchor="middle">DSP, FPU, TrustZone</text>
<rect x="450" y="200" width="150" height="60" fill="#d8f5d8" stroke="#2c7a2c" rx="6" />
<text x="525" y="226" text-anchor="middle" font-weight="bold">RV32IMC cores</text>
<text x="525" y="244" text-anchor="middle">IoT, cost-sensitive</text>
<rect x="450" y="90" width="150" height="60" fill="#d8f5d8" stroke="#2c7a2c" rx="6" />
<text x="525" y="116" text-anchor="middle" font-weight="bold">RV32/64 + F/D/V</text>
<text x="525" y="134" text-anchor="middle">Application-class, custom</text>

<text x="380" y="66" text-anchor="middle" font-size="11" fill="#555">Positions are illustrative and vary by vendor and part</text>

</svg>

### Boot and Startup Flow

```mermaid
flowchart TD
    A[Power-On Reset] --> B[Read Reset Vector]
    B --> C{Architecture}
    C -->|Cortex-M| D[Load MSP from vector 0, PC from vector 1]
    C -->|RISC-V| E[PC set to implementation-defined reset address]
    C -->|AVR| F[PC = 0x0000, jump to RESET vector]
    D --> G[Reset_Handler: copy .data, zero .bss]
    E --> G
    F --> G
    G --> H[System clock and peripheral init]
    H --> I[Call main]
    I --> J[Application / RTOS scheduler]
```

Steps common to all three families:

1. **Reset vector fetch**: Cortex-M reads the initial stack pointer and reset handler address from the vector table's first two words; RISC-V jumps to a reset address defined by the platform; AVR begins at address 0x0000, which holds a jump to the reset routine.
2. **C runtime initialization**: copy initialized `.data` from Flash to SRAM, zero `.bss`, set up the stack.
3. **Clock tree and peripheral setup**: configure PLLs, bus prescalers, GPIO alternate functions.
4. **Hand-off to `main()`** or an RTOS kernel start.

### Example: Linker and Startup Considerations

**Example: Cortex-M Vector Table Fragment**

```c
extern uint32_t _estack;
void Reset_Handler(void);
void NMI_Handler(void)      __attribute__((weak, alias("Default_Handler")));
void HardFault_Handler(void) __attribute__((weak, alias("Default_Handler")));
void SysTick_Handler(void)  __attribute__((weak, alias("Default_Handler")));

__attribute__((section(".isr_vector")))
const void *vector_table[] = {
    &_estack,
    Reset_Handler,
    NMI_Handler,
    HardFault_Handler,
    /* ... device-specific entries ... */
};
```

### Power Management

| Mechanism | Cortex-M | RISC-V | AVR |
| --- | --- | --- | --- |
| Idle instruction | `WFI` / `WFE` | `WFI` | `SLEEP` |
| Sleep depth | Sleep / Deep sleep (SCR register), vendor stop/standby modes | Implementation-specific | Idle, ADC noise reduction, power-down, standby, power-save |
| Clock gating | Vendor peripheral enable registers | Vendor-specific | Power Reduction Register (PRR) |
| Wake sources | Interrupts, events, RTC | Interrupts, platform-specific | External interrupts, watchdog, timers |

Average current for a duty-cycled node can be estimated as:

$$I_{avg} = \frac{I_{active} t_{active} + I_{sleep} t_{sleep}}{t_{active} + t_{sleep}}$$

Battery life then follows from capacity divided by $I_{avg}$, ignoring self-discharge and temperature effects.

### Real-Time and RTOS Considerations

- **Context switching**: Cortex-M uses PendSV for deferred context switches and SysTick for the scheduler tick; RISC-V uses machine timer interrupts (`mtime`/`mtimecmp`) and software interrupts; AVR ports typically use a hardware timer and save all 32 registers, which is comparatively costly.
- **Determinism**: AVR's single-cycle instructions and absence of caches yield highly predictable timing. Cortex-M7 caches and branch prediction improve average speed but complicate worst-case execution time (WCET) analysis; tightly coupled memory (TCM) restores determinism for critical code.
- **Schedulability**: for rate-monotonic scheduling of $n$ periodic tasks, the classic sufficient CPU utilization bound is

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

where $C_i$ is worst-case execution time and $T_i$ is the period of task $i$.

### Migration and Portability

**Key Points**

- Use a hardware abstraction layer (HAL) such as CMSIS-Driver, Zephyr device model, or vendor HALs to isolate peripheral access.
- Avoid architecture-specific inline assembly outside a small, well-tested port layer.
- Watch for **endianness** (all three are little-endian in typical configurations), **alignment rules**, and **data type size differences** (`int` is 16-bit on AVR, 32-bit on Cortex-M and RV32).
- On AVR, constants default to SRAM unless placed in Flash; on Cortex-M and RISC-V, `const` data normally resides in Flash and is directly addressable.
- Floating-point: AVR has no hardware FPU (software emulation is slow); Cortex-M4F/M7/M33 and RISC-V F/D cores provide single/double precision hardware, but a mismatch between the hardware and the compiler's float ABI flag (`-mfloat-abi`, `-mabi`) causes link or runtime failures.

### Common Pitfalls

- Assuming a "Cortex-M4" part has an FPU; it is optional, so verify with the datasheet.
- Overlooking that two "RISC-V" chips may have different interrupt controllers, CSR sets, and extension support, so binaries are not generally portable between them.
- Exceeding AVR SRAM through string literals, deep recursion, or dynamic allocation.
- Neglecting flash wait states and clock configuration on high-frequency Cortex-M parts, which causes unexpected performance drops or faults.
- Sharing variables between ISRs and main code without `volatile` and atomic access (multi-byte accesses are not atomic on AVR).

### Conclusion

ARM Cortex-M provides the most mature, broadly supported 32-bit platform for industrial CPS, with strong real-time, security, and safety ecosystems. RISC-V offers an open, extensible ISA that is rapidly gaining ground in cost-sensitive, connectivity-focused, and custom-silicon designs, at the price of a more fragmented software and certification landscape. AVR remains a robust, deterministic, and simple 8-bit option well suited to low-complexity control tasks and education. Selection should be driven by requirements for timing, computation, memory, security, safety, connectivity, and supply-chain resilience rather than by architecture preference alone.

### Related Topics

- Safety Microcontrollers and Lockstep Cores
- Arm Cortex-R and Cortex-A profiles for real-time and application processing
- Other MCU architectures: Xtensa (ESP32), MSP430, PIC, 8051, Renesas RX/RH850, Infineon TriCore
- Real-Time Operating Systems (FreeRTOS, Zephyr, ThreadX) and scheduling
- Memory Protection Units, TrustZone, and PMP for isolation
- Bootloaders, secure boot, and over-the-air (OTA) firmware updates
- Debug and trace tooling (SWD, JTAG, CoreSight, OpenOCD)
- DSP and TinyML on Cortex-M (CMSIS-DSP, CMSIS-NN, Helium)
- Peripheral interfacing: ADC, PWM, CAN-FD, SPI, I²C, Ethernet TSN
- Power optimization and energy harvesting for wireless sensor nodes
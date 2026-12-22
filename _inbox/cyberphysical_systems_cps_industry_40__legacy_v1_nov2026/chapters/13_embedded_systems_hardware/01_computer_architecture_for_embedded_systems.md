## Computer Architecture for Embedded Systems


### Scope and System Context

Computer architecture for embedded systems is the organization of processors, memories, buses, interrupt logic, clocks, and peripherals into a single device that meets real-time, power, cost, and safety constraints. In Cyber-Physical Systems (CPS) and Industry 4.0, these devices sit between physical processes (sensors and actuators) and networks (fieldbuses, industrial Ethernet, cloud gateways), so their architecture decides three things:

- **Timing determinism**: how consistently and quickly the device reacts to physical events.
- **Resource efficiency**: how much computation, memory, and energy are available per task.
- **Trustworthiness**: how well the hardware isolates faults and defends against attack.

**Key Points**

- Embedded architecture is driven by constraints (deterministic latency, milliwatt budgets, kilobytes of memory), not by peak throughput.
- Most microcontrollers (MCUs) are System-on-Chip (SoC) devices that integrate CPU core, on-chip Flash and SRAM, DMA, timers, analog blocks, and communication peripherals on one die.
- Performance depends on the whole path: instruction set, pipeline, memory wait states, bus contention, and interrupt behavior.
- Hardware features such as the Memory Protection Unit (MPU), Error Correcting Code (ECC), lockstep cores, and TrustZone-style isolation support functional safety and cybersecurity.
- Exact features, addresses, and cycle counts vary by vendor and silicon revision, so the device reference manual and datasheet are authoritative.

### Fundamental Building Blocks

| Block | Role |
| --- | --- |
| CPU core | Fetches, decodes, and executes instructions |
| Register file | Fastest storage, holds operands and processor state |
| On-chip memory | Flash or ROM for code and constants, SRAM for variables and stacks |
| Bus interconnect | Connects masters (CPU, DMA) to slaves (memory, peripherals) |
| Interrupt controller | Prioritizes and dispatches asynchronous events |
| DMA controller | Moves data without CPU involvement |
| Peripherals | Timers, ADC/DAC, GPIO, serial interfaces, network controllers |
| Clock and reset logic | Generates clocks, sequences resets, controls power states |
| Debug and trace | Breakpoints, single stepping, cycle counting, trace output |

```mermaid
flowchart TB
    subgraph CORE["CPU Subsystem"]
        CPU["CPU Core with optional FPU and DSP"]
        NVIC["Interrupt Controller"]
        MPU["Memory Protection Unit"]
        DBG["Debug and Trace"]
    end
    subgraph MEM["Memory"]
        FLASH["Flash with Prefetch or Cache"]
        SRAM["SRAM Banks"]
        TCM["Tightly Coupled Memory"]
    end
    MTX["Bus Matrix"]
    DMA["DMA Controllers"]
    APBH["Bridge to High-Speed Peripherals"]
    APBL["Bridge to Low-Speed Peripherals"]
    PER1["Timers, ADC, PWM"]
    PER2["UART, SPI, I2C, CAN"]
    CLK["Clock and Reset Control"]
    PWR["Power Management"]
    CPU --> MTX
    DMA --> MTX
    MTX --> FLASH
    MTX --> SRAM
    MTX --> APBH
    MTX --> APBL
    APBH --> PER1
    APBL --> PER2
    CPU --- TCM
    NVIC --- CPU
    MPU --- CPU
    DBG --- CPU
    CLK -.-> CPU
    CLK -.-> PER1
    CLK -.-> PER2
    PWR -.-> CLK
```

### Instruction Set Architectures and Core Families

An Instruction Set Architecture (ISA) is the contract between software and hardware. It defines registers, instruction encodings, addressing modes, and exception behavior.

**RISC and CISC**

- **RISC (Reduced Instruction Set Computer)**: load/store architecture, fixed or simple instruction formats, many registers, regular pipelining. ARM and RISC-V are RISC designs.
- **CISC (Complex Instruction Set Computer)**: variable-length instructions, memory operands, and specialized instructions. The 8051 and x86 lineages are CISC.
- Modern implementations blur the line, and 8051-class cores are still common in low-cost devices.

**Code density**: ARM Thumb-2 mixes 16-bit and 32-bit instructions, and RISC-V offers the compressed (C) extension with 16-bit encodings. Both reduce Flash footprint and instruction fetch bandwidth, which matters when Flash is the largest cost item.

| Family | Typical use | Notes |
| --- | --- | --- |
| 8-bit (AVR, PIC, 8051) | Simple control, very low cost | Small register sets, limited addressing |
| ARM Cortex-M0 / M0+ | Low-power, low-cost 32-bit | ARMv6-M, 3-stage (M0) or 2-stage (M0+) pipeline, no DSP extensions |
| ARM Cortex-M3 | General control | ARMv7-M, 3-stage pipeline, Thumb-2 |
| ARM Cortex-M4 | Motor control, audio, sensor fusion | ARMv7E-M, DSP instructions, optional single-precision FPU |
| ARM Cortex-M7 | High-performance control and signal processing | 6-stage superscalar dual-issue pipeline, optional caches and TCM, optional FPU |
| ARM Cortex-M23 / M33 | Secure IoT and industrial | ARMv8-M with TrustZone, M33 adds DSP and optional FPU |
| ARM Cortex-M55 | Machine learning at the edge | ARMv8.1-M with Helium (M-Profile Vector Extension) |
| ARM Cortex-R | Safety-critical real-time | Real-time profile, often with lockstep, TCM, ECC, MPU |
| ARM Cortex-A | Application processors | MMU-based, runs Linux or other rich OS |
| RISC-V (RV32I, RV32IMC, and others) | Open ISA MCUs and accelerators | Modular extensions, vendor-specific interrupt and peripheral designs |
| Xtensa and other configurable cores | Wireless SoCs and DSP-heavy designs | Configurable instruction extensions |

**RISC-V modularity**: a base integer ISA (RV32I) plus optional standard extensions: M (multiply/divide), A (atomics), F/D (floating point), C (compressed). Privilege levels (machine, supervisor, user) and Physical Memory Protection (PMP) provide isolation. Interrupt controllers (for example CLINT, PLIC, CLIC) differ between implementations.

### Memory Architecture Models

**Von Neumann and Harvard**

| Property | Von Neumann | Harvard |
| --- | --- | --- |
| Memory | Single address space for code and data | Separate code and data memories |
| Buses | One shared path | Independent instruction and data paths |
| Throughput | One access per cycle on the shared path | Simultaneous instruction fetch and data access |
| Flexibility | Code can be treated as data, simple | Better bandwidth, needs mechanisms to read constants from code memory |
| Typical use | Simple cores, application processors | DSPs, AVR, many MCU cores |

Most modern MCUs use a **modified Harvard** architecture. The core has separate instruction and data bus interfaces (for example, ICode, DCode, and System buses in Cortex-M3/M4) to a unified address space. Software sees a single memory map, while hardware supports parallel fetch and data access.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-weight="bold" fill="currentColor">Von Neumann and Harvard Architectures (svg_diagram)</text>
<text x="190" y="60" text-anchor="middle" font-weight="bold" fill="currentColor">Von Neumann</text>
<rect x="30" y="100" width="100" height="90" fill="none" stroke="currentColor" stroke-width="2" />
<text x="80" y="150" text-anchor="middle" fill="currentColor">CPU</text>
<rect x="250" y="100" width="110" height="90" fill="none" stroke="currentColor" stroke-width="2" />
<text x="305" y="140" text-anchor="middle" fill="currentColor">Unified Memory</text>
<text x="305" y="160" text-anchor="middle" fill="currentColor" font-size="11">code + data</text>
<line x1="130" y1="145" x2="250" y2="145" stroke="currentColor" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="190" y="135" text-anchor="middle" fill="currentColor" font-size="11">single bus</text>
<text x="190" y="235" text-anchor="middle" fill="currentColor" font-size="11">one access at a time</text>
<line x1="380" y1="50" x2="380" y2="270" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" />
<text x="570" y="60" text-anchor="middle" font-weight="bold" fill="currentColor">Harvard</text>
<rect x="410" y="115" width="100" height="100" fill="none" stroke="currentColor" stroke-width="2" />
<text x="460" y="170" text-anchor="middle" fill="currentColor">CPU</text>
<rect x="620" y="80" width="120" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="680" y="108" text-anchor="middle" fill="currentColor">Instruction</text>
<text x="680" y="126" text-anchor="middle" fill="currentColor">Memory</text>
<rect x="620" y="190" width="120" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="680" y="218" text-anchor="middle" fill="currentColor">Data</text>
<text x="680" y="236" text-anchor="middle" fill="currentColor">Memory</text>
<line x1="510" y1="140" x2="620" y2="110" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="510" y1="190" x2="620" y2="220" stroke="currentColor" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="545" y="115" text-anchor="middle" fill="currentColor" font-size="11">instruction bus</text>
<text x="545" y="215" text-anchor="middle" fill="currentColor" font-size="11">data bus</text>
<text x="570" y="275" text-anchor="middle" fill="currentColor" font-size="11">simultaneous fetch and data access</text>
</svg>

### Processor Microarchitecture

**Pipelining** overlaps instruction stages (fetch, decode, execute, and for larger cores memory access and write-back) so that in the ideal case one instruction completes per cycle.

- **Hazards**: structural (shared resource), data (read-after-write dependency), and control (branches). Cores handle them through forwarding, stalls, and branch prediction.
- **Branch penalty**: small MCU cores have shallow pipelines, so a taken branch costs a few cycles. Deeper pipelines (such as the 6-stage Cortex-M7) use branch prediction to hide the penalty.
- **In-order versus out-of-order**: microcontroller cores are almost always in-order, since out-of-order execution costs area, power, and timing predictability. Application-class cores (for example Cortex-A) may use out-of-order execution.
- **Superscalar issue**: the Cortex-M7 can issue two instructions per cycle under suitable conditions, which increases throughput at the cost of more variable timing.

**Performance equation**:

$$T_{cpu} = \frac{IC \times CPI}{f_{clk}}$$

where $IC$ is the instruction count, $CPI$ is the average cycles per instruction, and $f_{clk}$ is the core clock frequency. Each factor can be improved by different means:

- $IC$ by better compilers, denser or more specialized instructions (multiply-accumulate, SIMD, bit manipulation).
- $CPI$ by pipeline design, memory speed, and cache behavior.
- $f_{clk}$ by process technology, but higher frequency raises dynamic power and may require Flash wait states.

**Effective CPI with memory stalls**:

$$CPI_{eff} = CPI_{ideal} + \frac{\text{memory accesses}}{\text{instruction}} \times \text{miss rate} \times \text{miss penalty}$$

**Example**: with $CPI_{ideal} = 1.0$, $1.3$ memory accesses per instruction, a $5\%$ miss rate, and a $20$-cycle penalty:

$$CPI_{eff} = 1.0 + 1.3 \times 0.05 \times 20 = 2.3$$

Average memory access time follows the same structure:

$$AMAT = t_{hit} + m \times t_{penalty}$$

**Amdahl's law** bounds the gain from accelerating a fraction $p$ of the workload by a factor $s$ (for example with a hardware multiplier, DSP instruction, or accelerator):

$$S = \frac{1}{(1-p) + \frac{p}{s}}$$

Accelerating $60\%$ of the workload by $10\times$ gives $S = 1/(0.4 + 0.06) \approx 2.2$.

**Common compute extensions**:

| Feature | Purpose |
| --- | --- |
| Hardware multiply and divide | Control loops, fixed-point math |
| DSP instructions (SIMD within a register, saturating arithmetic, MAC) | Filters, transforms, motor control |
| FPU (single or double precision) | Floating-point control and signal processing without software emulation |
| Vector extensions (for example Helium) | Machine learning and signal processing on MCUs |
| Bit-manipulation and CORDIC/trigonometric accelerators (vendor-specific) | Field-oriented control, communications |
| Hardware crypto and random number generators | Secure boot, encrypted communications |

### Programmer's Model (Cortex-M Example)

**Registers**

| Register | Function |
| --- | --- |
| R0 to R12 | General purpose (R0 to R7 are the "low" registers usable by most 16-bit Thumb instructions) |
| R13 (SP) | Stack pointer, banked into Main Stack Pointer (MSP) and Process Stack Pointer (PSP) |
| R14 (LR) | Link register, holds return address (and exception return codes) |
| R15 (PC) | Program counter |
| xPSR | Program status: flags, exception number, and execution state bits |
| Special registers | PRIMASK, FAULTMASK, BASEPRI (not on all cores), CONTROL |

**Modes and privilege**

- **Thread mode** runs application code. **Handler mode** runs exception handlers and always uses the MSP.
- Thread mode can be privileged or unprivileged (set through the CONTROL register). Unprivileged code cannot access most system control registers and is subject to MPU restrictions.
- A typical RTOS uses PSP for task stacks and MSP for the kernel and interrupt context.

**Alignment and endianness**

- Cortex-M cores are little-endian in nearly all implementations. Network protocols use big-endian byte order, so byte swapping is common in communication stacks.
- Cortex-M3/M4/M7 support unaligned single loads and stores (configurable to fault), while Cortex-M0/M0+ fault on unaligned accesses.

### Memory Hierarchy and Technologies

```mermaid
flowchart TD
    REG["Registers - 0 to 1 cycle"]
    TCM["Tightly Coupled Memory - deterministic, 0 wait states"]
    CACHE["Instruction and Data Caches - optional"]
    SRAM["On-chip SRAM - typically 0 to 1 wait states"]
    FLASH["On-chip Flash - wait states rise with clock"]
    EXT["External Memory - QSPI Flash, SDRAM, PSRAM"]
    REG --> TCM
    TCM --> CACHE
    CACHE --> SRAM
    SRAM --> FLASH
    FLASH --> EXT
```

| Technology | Volatile | Typical role | Characteristics (typical, device-dependent) |
| --- | --- | --- | --- |
| SRAM | Yes | Stack, heap, variables, buffers | Fast, no refresh, larger cell area, unlimited endurance |
| DRAM (SDRAM) | Yes | Large buffers, frame buffers, application processors | Dense and cheap per bit, needs refresh controller, higher latency |
| NOR Flash | No | Code storage, execute-in-place | Fast random reads, slow erase in blocks, endurance roughly $10^4$ to $10^5$ cycles |
| NAND Flash | No | Bulk storage (eMMC, SD) | Dense, needs bad-block management and ECC, page-based |
| EEPROM | No | Small configuration data | Byte-erasable, endurance roughly $10^5$ to $10^6$ cycles |
| FRAM | No | Frequently updated non-volatile data | Very high endurance, fast writes |
| MRAM | No | Non-volatile working memory | High endurance, fast, higher cost per bit |

**Flash wait states**: Flash access time does not scale with core frequency, so at higher clock rates the CPU must wait extra cycles.

$$N_{wait} = \left\lceil \frac{t_{acc}}{T_{clk}} \right\rceil - 1$$

**Example** (illustrative access time): $t_{acc} = 30\ ns$ and $f_{clk} = 168\ MHz$ ($T_{clk} \approx 5.95\ ns$) give $\lceil 5.04 \rceil - 1 = 5$ wait states. Vendors add prefetch buffers, instruction caches, or "adaptive real-time accelerators" to recover most of the lost performance for sequential code, but branch-heavy code and data reads from Flash can still stall.

**Determinism techniques**:

- Place time-critical ISRs and control loops in TCM or zero-wait-state SRAM.
- Use lock-down or preloading of cache lines where supported.
- Keep DMA and CPU traffic on separate bus matrix paths where possible.

**Cortex-M standard memory map (architectural regions)**

| Address range | Typical use |
| --- | --- |
| 0x0000_0000 to 0x1FFF_FFFF | Code (Flash, boot alias) |
| 0x2000_0000 to 0x3FFF_FFFF | SRAM |
| 0x4000_0000 to 0x5FFF_FFFF | Peripherals |
| 0x6000_0000 to 0x9FFF_FFFF | External RAM |
| 0xA000_0000 to 0xDFFF_FFFF | External devices |
| 0xE000_0000 to 0xFFFF_FFFF | Private peripheral bus and system control (NVIC, SysTick, MPU, debug) |

Specific Flash and SRAM base addresses (for example Flash at 0x0800_0000 with an alias at 0x0000_0000) are vendor-defined.

**Memory-mapped I/O**: peripheral registers occupy addresses in the memory map. They are accessed with ordinary loads and stores, and the `volatile` qualifier in C prevents the compiler from optimizing away or reordering accesses.

**Bit-banding** (present on some Cortex-M3/M4 devices, not on M0/M0+/M7/M33) maps each bit in a region to a word-sized alias address, enabling atomic single-bit operations:

$$\text{alias} = \text{alias\_base} + (\text{byte\_offset} \times 32) + (\text{bit\_number} \times 4)$$

with alias bases of 0x2200_0000 (SRAM) and 0x4200_0000 (peripherals).

```c
#include <stdint.h>

#define REG32(addr) (*(volatile uint32_t *)(addr))

#define BITBAND_SRAM(addr, bit) \
    ((volatile uint32_t *)(0x22000000u + \
      (((uint32_t)(addr) - 0x20000000u) << 5) + ((uint32_t)(bit) << 2)))

#define BITBAND_PERIPH(addr, bit) \
    ((volatile uint32_t *)(0x42000000u + \
      (((uint32_t)(addr) - 0x40000000u) << 5) + ((uint32_t)(bit) << 2)))

/* Example: set bit 3 of a peripheral register atomically (where supported) */
/* *BITBAND_PERIPH(0x40020014u, 3) = 1u; */
```

**Startup and linker organization**

Linker scripts map program sections to memory:

| Section | Contents | Load location | Run location |
| --- | --- | --- | --- |
| `.isr_vector` | Vector table | Flash | Flash |
| `.text` | Code and read-only data | Flash | Flash |
| `.data` | Initialized variables | Flash (load image) | SRAM (copied at startup) |
| `.bss` | Zero-initialized variables | None | SRAM (zeroed at startup) |
| Heap and stack | Dynamic allocation and call stack | None | SRAM |

```mermaid
flowchart TD
    A["Power-on or Reset"] --> B["Load initial SP from vector table entry 0"]
    B --> C["Load initial PC from vector table entry 1 - Reset Handler"]
    C --> D["Copy .data initial values from Flash to SRAM"]
    D --> E["Zero .bss in SRAM"]
    E --> F["System init - clocks, Flash wait states, FPU enable"]
    F --> G["C runtime init - static constructors, libc setup"]
    G --> H["Call main"]
```

```c
#include <stdint.h>

extern uint32_t _sidata, _sdata, _edata, _sbss, _ebss, _estack;
extern void SystemInit(void);
extern void __libc_init_array(void);
extern int  main(void);

void Reset_Handler(void)
{
    uint32_t *src = &_sidata;
    uint32_t *dst = &_sdata;

    while (dst < &_edata) { *dst++ = *src++; }   /* copy .data */
    for (dst = &_sbss; dst < &_ebss; )           /* zero .bss  */
    {
        *dst++ = 0u;
    }

    SystemInit();
    __libc_init_array();
    (void)main();
    for (;;) { }
}
```

```plaintext
MEMORY
{
  FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 512K
  SRAM  (rwx) : ORIGIN = 0x20000000, LENGTH = 128K
}

SECTIONS
{
  .isr_vector : { KEEP(*(.isr_vector)) } > FLASH
  .text       : { *(.text*) *(.rodata*) } > FLASH
  _sidata = LOADADDR(.data);
  .data       : { _sdata = .; *(.data*) _edata = .; } > SRAM AT > FLASH
  .bss        : { _sbss = .; *(.bss*) *(COMMON) _ebss = .; } > SRAM
  _estack = ORIGIN(SRAM) + LENGTH(SRAM);
}
```

The addresses, section names, and symbol conventions above are typical but vendor toolchain templates differ.

### Bus Architecture and Interconnect

The Advanced Microcontroller Bus Architecture (AMBA) family from Arm is the dominant on-chip interconnect standard, and many non-Arm SoCs follow similar patterns.

| Bus | Character | Typical use |
| --- | --- | --- |
| APB (Advanced Peripheral Bus) | Simple, non-pipelined, low power | Low-bandwidth peripheral registers |
| AHB / AHB-Lite | Pipelined, burst transfers, single-edge clocking | Memories, DMA, high-speed peripherals |
| AXI (Advanced eXtensible Interface) | Separate read/write address and data channels, outstanding transactions, out-of-order completion | High-performance SoCs, application processors, FPGA SoCs |
| AXI-Stream | Unidirectional streaming without addresses | Data pipelines, DSP and FPGA fabric |

**Bus matrix**: a multi-layer interconnect lets several masters (CPU instruction bus, CPU data bus, DMA controllers) access different slaves at the same time. Contention occurs only when two masters target the same slave, and an arbiter (fixed priority or round-robin) then decides who proceeds.

**Practical consequences**:

- CPU accesses to a peripheral bridge take several cycles because of bridge latency and clock ratios (peripheral clocks are often divided from the core clock).
- Heavy DMA traffic to a shared SRAM bank can delay CPU accesses. Splitting buffers across SRAM banks reduces interference.
- Write buffers can delay the visible effect of a store. Reading back a peripheral register, or using a data synchronization barrier, may be needed to ensure a write took effect before continuing.

### Interrupts and Exceptions

An **exception** is any event that redirects execution to a handler: reset, faults, system calls, and interrupts. An **interrupt** is an asynchronous exception from a peripheral or external pin.

**Nested Vectored Interrupt Controller (NVIC)** (Cortex-M): a controller integrated in the core that provides vectored dispatch, per-interrupt priority, nesting, and low-latency entry.

- **Priority**: lower numeric value means higher priority. The number of implemented priority bits is vendor-defined (commonly 3 to 4 bits, up to 8).
- **Priority grouping** splits the priority field into preemption priority (decides whether an interrupt can preempt a running handler) and subpriority (breaks ties among pending interrupts).
- **Automatic stacking**: on entry, hardware pushes R0 to R3, R12, LR, PC, and xPSR (8 words). With an FPU and active floating-point context, an extended frame of 26 words is used, and lazy stacking defers the FP register save until an FP instruction runs in the handler.
- **Latency**: 12 cycles from zero-wait-state memory on Cortex-M3/M4, and roughly 15 to 16 cycles on Cortex-M0/M0+. Wait states, bus contention, and multi-cycle instructions increase it.
- **Tail-chaining**: when another interrupt is pending at handler exit, the core skips unstacking and restacking and jumps to the next handler in about 6 cycles (Cortex-M3/M4).
- **Late arrival**: a higher-priority interrupt arriving during the stacking phase of a lower-priority one takes over the entry sequence.
- **Vector table**: an array of handler addresses. On Cortex-M3 and later it can be relocated with the Vector Table Offset Register (VTOR), which supports bootloaders and firmware updates.

**Worst-case response** of a task or ISR is not just hardware latency:

$$t_{resp} = t_{latency} + t_{blocking} + \sum_{j \in hp} t_{ISR,j} + t_{ISR}$$

where $t_{blocking}$ covers periods with interrupts masked or non-preemptible sections, and $hp$ is the set of higher-priority sources that can preempt.

**Interrupt load per source**:

$$U_i = \frac{t_{ISR,i}}{T_{event,i}}, \qquad U_{total} = \sum_i U_i$$

**Example**: a UART at $115200\ baud$ with 10 bits per character produces $11520$ characters per second, one interrupt every $86.8\ \mu s$. At $f_{clk} = 48\ MHz$ an ISR of 300 cycles including entry and exit takes $6.25\ \mu s$, so $U = 6.25 / 86.8 \approx 7.2\%$ of CPU time. DMA or FIFO buffering reduces this load.

**Example: control loop cycle budget**

$$N_{cycles} = \frac{f_{clk}}{f_{ctrl}}$$

At $f_{clk} = 168\ MHz$ and a $20\ kHz$ control loop, $N_{cycles} = 8400$ cycles per period. If the control ISR needs 3000 cycles, its load is $3000/8400 \approx 35.7\%$, leaving the remainder for communication, diagnostics, and background work.

```c
#include "cmsis_device.h"   /* vendor CMSIS header providing NVIC and BASEPRI access */

void interrupts_configure(void)
{
    NVIC_SetPriorityGrouping(3u);                     /* all implemented bits as preemption (4-bit case) */
    NVIC_SetPriority(TIM1_UP_IRQn, 0u);               /* control loop: highest priority */
    NVIC_SetPriority(USART2_IRQn,  5u);               /* communications: lower priority */
    NVIC_EnableIRQ(TIM1_UP_IRQn);
    NVIC_EnableIRQ(USART2_IRQn);
}

/* Protect data shared with interrupts of priority >= 3 (numerically) while leaving
   more urgent interrupts, such as the control loop at priority 0, running. */
static inline uint32_t enter_critical_below(uint32_t prio)
{
    uint32_t old = __get_BASEPRI();
    __set_BASEPRI(prio << (8u - __NVIC_PRIO_BITS));
    return old;
}
static inline void exit_critical(uint32_t old) { __set_BASEPRI(old); }
```

`BASEPRI` exists on ARMv7-M and later. Cortex-M0/M0+ only have `PRIMASK`, which masks all configurable interrupts. Header names and IRQ identifiers are vendor-specific.

**Sharing data with an ISR**

```c
#include <stdint.h>
#include <stdbool.h>

#define RB_SIZE 64u   /* must be a power of two */

typedef struct {
    volatile uint32_t head;   /* written by producer (ISR) */
    volatile uint32_t tail;   /* written by consumer (main) */
    uint8_t buf[RB_SIZE];
} ring_t;

static inline bool rb_put(ring_t *r, uint8_t b)      /* producer side */
{
    uint32_t h = r->head;
    uint32_t n = (h + 1u) & (RB_SIZE - 1u);
    if (n == r->tail) { return false; }              /* full */
    r->buf[h] = b;
    __DMB();                                          /* publish data before index */
    r->head = n;
    return true;
}

static inline bool rb_get(ring_t *r, uint8_t *b)     /* consumer side */
{
    uint32_t t = r->tail;
    if (t == r->head) { return false; }              /* empty */
    *b = r->buf[t];
    __DMB();
    r->tail = (t + 1u) & (RB_SIZE - 1u);
    return true;
}
```

The pattern is lock-free for exactly one producer and one consumer on a single core when 32-bit index accesses are atomic. Multiple producers or consumers, multi-core systems, or DMA-written buffers need additional synchronization, and cache maintenance where caches are present. Cores with exclusive-access instructions (`LDREX`/`STREX` on Cortex-M3 and later) support atomic read-modify-write, while Cortex-M0/M0+ rely on masking interrupts.

### Direct Memory Access (DMA)

A DMA controller is a bus master that performs transfers between peripherals and memory (or memory to memory) without executing instructions.

- **Transfer types**: peripheral-to-memory (ADC samples, UART receive), memory-to-peripheral (DAC output, SPI transmit, PWM duty tables), memory-to-memory.
- **Modes**: single transfer, circular (continuous buffers), double-buffer (ping-pong), scatter-gather via linked descriptors.
- **Triggers**: peripheral request lines, timers, or software.
- **Completion signaling**: half-transfer and transfer-complete interrupts let software process one half of a buffer while DMA fills the other.
- **Data coherency**: on cores with a data cache (for example Cortex-M7), a buffer written by DMA may differ from what the cache holds. Use non-cacheable memory regions (configured through the MPU) or explicit cache clean and invalidate operations.

**Hardware-triggered sampling**: routing a timer output directly to an ADC trigger and letting DMA collect results removes CPU-dependent jitter from the sampling instant, which is important for control loops and measurement accuracy.

### Clocking, Reset, and Power Architecture

**Clock tree**

- **Sources**: internal RC oscillators (fast start, lower accuracy), external crystal or resonator (accurate), low-frequency 32.768 kHz crystal for real-time clocks, and Phase-Locked Loops (PLLs) that multiply a reference to the core frequency.
- **Distribution**: dividers and multiplexers derive core, bus, and peripheral clocks. Peripheral clocks can be gated off individually.
- **Trade-offs**: a PLL needs lock time and consumes power. Crystal start-up may take milliseconds. Clock security systems detect failure of the external oscillator and switch to a backup source.

**Dynamic power** of CMOS logic:

$$P_{dyn} = \alpha\,C\,V_{DD}^2\,f$$

where $\alpha$ is the switching activity, $C$ the switched capacitance, $V_{DD}$ the supply voltage, and $f$ the clock frequency. Static (leakage) power adds to this and rises with temperature and with smaller process geometries.

**Example**: lowering the core voltage from $1.2\ V$ to $1.0\ V$ at the same frequency scales dynamic power by $(1.0/1.2)^2 \approx 0.69$, a reduction of about $31\%$. Dynamic voltage and frequency scaling (DVFS) exploits this, since a lower frequency permits a lower voltage.

**Energy per task**: $E = P \times t$. Running fast and then sleeping ("race to sleep") often beats running slowly when sleep power is very low, but the result depends on wake-up energy, leakage, and peripheral requirements.

**Low-power modes** (names and capabilities differ by vendor):

| Mode class | CPU | Clocks and SRAM | Typical wake-up sources | Wake-up time |
| --- | --- | --- | --- | --- |
| Run | Executing | All enabled | n/a | n/a |
| Sleep (wait for interrupt) | Halted | Peripherals and clocks running | Any enabled interrupt | Very short (cycles) |
| Deep sleep / Stop | Halted | Main clocks stopped, SRAM retained | GPIO, RTC, some peripherals | Microseconds to tens of microseconds |
| Standby / Shutdown | Off | Most SRAM lost, minimal domains powered | Reset, wake-up pins, RTC | Longer, restarts through reset path |

Cores expose `WFI` (wait for interrupt) and `WFE` (wait for event) instructions to enter sleep states.

**Reset and supervision**

- Reset sources include power-on, brown-out detection, external pin, watchdog, software request, and lockup.
- **Watchdog timers** reset the system if software fails to service them in time. Windowed watchdogs also detect a service that happens too early, and an independent watchdog on its own clock covers main-clock failures.
- **Brown-out detectors** and voltage supervisors prevent operation, and especially Flash writes, at unsafe supply voltages.

### Peripheral Architecture

| Peripheral | Function | Architectural notes |
| --- | --- | --- |
| GPIO | Digital input and output | Pin multiplexing assigns alternate functions, slew rate and pull-up settings affect signal integrity and EMI |
| Timers | Time base, PWM, input capture, quadrature decode | Dead-time insertion and break inputs support power stage safety |
| ADC / DAC | Analog interface | Sampling time, resolution, reference stability, trigger sources, and simultaneous sampling matter for accuracy |
| Comparators, op-amps | Fast analog protection and conditioning | Route directly to timer break inputs without CPU involvement |
| UART, SPI, I2C | Board-level serial links | Different speed, pin-count, and multi-device trade-offs |
| CAN, CAN FD, LIN | Robust in-vehicle and industrial bus | Hardware message filtering and error handling |
| Ethernet MAC, USB | High-bandwidth networking and host interfaces | Need DMA, dedicated buffers, and PHY components |
| RTC | Timekeeping with backup power | Runs in low-power domains |
| CRC, crypto, RNG | Integrity and security support | Offload from CPU |

Peripheral event systems (called by various names by vendors) connect one peripheral's output to another's trigger input without CPU intervention, which reduces both latency and jitter.

### Real-Time Behavior and Determinism

- **Hard real-time**: missing a deadline is a failure (motor current loops, protection). **Soft real-time**: occasional misses degrade quality (user interface, logging).
- **Worst-Case Execution Time (WCET)** analysis needs predictable hardware. Caches, branch predictors, Flash prefetch, and bus contention complicate it, while TCM and simple in-order pipelines simplify it.
- **Jitter** sources include interrupt masking, higher-priority interrupts, wait-state variation, and DMA contention.
- **Timer-based measurement**: the Data Watchpoint and Trace (DWT) unit on Cortex-M3/M4/M7 includes a cycle counter for accurate profiling.

```c
#include "cmsis_device.h"
#include <stdint.h>

static inline void cyccnt_init(void)
{
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;   /* enable trace and DWT block */
    DWT->CYCCNT = 0u;
    DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;              /* start cycle counter */
}

extern void work_under_test(void);

uint32_t measure_cycles(void)
{
    uint32_t t0 = DWT->CYCCNT;
    work_under_test();
    return DWT->CYCCNT - t0;   /* unsigned subtraction handles counter wrap */
}
```

Some devices (for example certain Cortex-M7 parts) require unlocking the DWT through its lock access register before use, and Cortex-M0/M0+ have no DWT cycle counter. Measurements also depend on cache state, wait states, and interrupt activity, so measure under representative conditions and repeat.

**Relationship to scheduling**: a real-time operating system (RTOS) adds a scheduler, context switching (typically using the PendSV and SysTick exceptions on Cortex-M), and synchronization primitives. Hardware determinism is the foundation of any schedulability guarantee.

### Memory Protection and Privilege

The **Memory Protection Unit (MPU)** restricts access to address regions by privilege level, and marks regions as non-executable or read-only. It has no address translation, unlike an MMU. Violations raise a MemManage fault (or HardFault).

Typical uses:

- **Stack overflow detection**: a small no-access guard region at the bottom of each stack.
- **Task isolation** in an RTOS: each task can access only its own memory and permitted peripherals.
- **Execute-never** on data regions to block code injection.
- **Cache and buffer attributes**: mark DMA buffers as non-cacheable or write-through.

```c
#include "cmsis_device.h"
#include <stdint.h>

/* ARMv7-M MPU: place a 32-byte no-access guard region at the stack limit.
   guard_base must be aligned to the region size (32 bytes). */
void mpu_stack_guard(uint32_t guard_base)
{
    ARM_MPU_Disable();
    MPU->RNR  = 0u;                                   /* select region 0 */
    MPU->RBAR = guard_base & 0xFFFFFFE0u;             /* region base address */
    MPU->RASR = (1u << 28)                            /* XN: execute never */
| (0u << 24)                            /* AP = 000: no access */
| (4u << 1)                             /* SIZE = 4 -> 2^(4+1) = 32 bytes */
| 1u;                                   /* enable region */
    ARM_MPU_Enable(MPU_CTRL_PRIVDEFENA_Msk);          /* default map for privileged code */
}
```

MPU register layouts differ between ARMv7-M and ARMv8-M (which uses base/limit registers), the number of regions is implementation-defined, and the details should be taken from the core and device documentation.

### Multi-Core and Heterogeneous Architectures

| Architecture | Description | Example use |
| --- | --- | --- |
| Symmetric multiprocessing (SMP) | Identical cores share memory and an OS | Application processors, gateways |
| Asymmetric multiprocessing (AMP) | Different cores or roles, often with separate software images | Cortex-A running Linux plus Cortex-M running real-time control |
| Dual-core MCU | Two MCU cores (for example M7 and M4, or M33 and M0+) on one die | Control on one core, communications or radio on the other |
| MCU plus accelerator | NPU, DSP, crypto engine, or hardware filter block | Edge inference, vibration analysis, secure communications |
| FPGA SoC | Processor system plus programmable logic | Custom deterministic I/O, fast control loops, protocol bridges |

**Inter-core communication** typically uses shared memory regions with hardware semaphores or mailboxes and inter-processor interrupts. Software frameworks (for example OpenAMP-style messaging with remoteproc) provide standardized channels. Cache coherency, memory ordering, and boot sequencing are the main design issues.

**Industry 4.0 edge pattern**: a real-time MCU domain handles sensing, control, and safety functions with hard deadlines, while an application processor domain handles networking (OPC UA, MQTT, TSN), analytics, and updates. The two are coupled through well-defined interfaces so that a fault in the high-level domain cannot stop safety functions.

### Processor Classes and Selection

| Class | Strengths | Limitations | Typical role |
| --- | --- | --- | --- |
| MCU | Integrated peripherals, low power, deterministic, low cost | Limited memory and compute | Sensors, actuators, drives, controllers |
| MPU / application SoC | High performance, MMU, rich OS support | Higher power, external memory, less deterministic | Gateways, HMI, edge analytics |
| DSP | Efficient signal processing, MAC-centric | Less general-purpose software ecosystem | Audio, radar, motor and power control |
| FPGA / SoC FPGA | Custom parallel logic, deterministic timing | Design complexity, cost, power | Fast I/O, protocol bridging, custom accelerators |
| ASIC | Optimized cost and power at volume | High non-recurring cost, no changes after tape-out | High-volume dedicated products |

**Selection checklist**

1. **Performance**: cycle budget of the critical loops, with margin. Include worst-case interrupt load.
2. **Memory**: Flash for code, updates (dual-bank for safe over-the-air update), and constants, and SRAM for stacks, heap, buffers, and DMA.
3. **Peripherals**: number and type of timers, ADC channels and resolution, communication interfaces, and pin availability after multiplexing.
4. **Power**: active current per MHz, sleep currents, wake-up time, and battery or thermal budget.
5. **Real-time features**: TCM, priority interrupt handling, hardware triggering and event routing.
6. **Safety and security**: lockstep, ECC, MPU, watchdogs, secure boot, key storage, debug lock, and available certification evidence.
7. **Ecosystem**: toolchain, debugger, RTOS support, libraries, documentation, and long-term availability (important for industrial lifetimes of 10 to 15 years or more).
8. **Environment**: temperature grade, EMC behavior, and qualification (AEC-Q100 for automotive, industrial ranges).

### Safety and Security Architecture

**Functional safety hardware features** (for standards such as IEC 61508 and ISO 26262):

- **Lockstep cores**: two cores run the same instructions with a small delay, and a comparator detects divergence. Cortex-R and safety-oriented MCU families implement this.
- **ECC on Flash and SRAM**: single-error correction and double-error detection, usually with error interrupts or fault flags.
- **Built-in self test (BIST)**: memory and logic tests at startup or during runtime.
- **Independent watchdogs and clock monitors**, plus voltage and temperature monitors.
- **Redundant peripherals and diagnostic coverage** for ADC, timers, and communication.
- **Freedom from interference** through MPU and separated memory regions between safety and non-safety software.

Diagnostic coverage figures and safety integrity levels are properties of the certified device and safety manual, not of the architecture alone.

**Cybersecurity hardware features**:

- **Secure boot** with an immutable root of trust (boot ROM) that verifies firmware signatures before execution.
- **TrustZone-style isolation** (ARMv8-M) that splits the system into secure and non-secure worlds with separate memory and peripheral access.
- **Hardware crypto accelerators**, true random number generator, and protected key storage (secure elements, one-time programmable memory).
- **Debug port protection** (readout protection levels, debug authentication) and anti-tamper features.
- **Fault injection and side-channel resistance**: glitching of clock, voltage, or laser attacks can bypass checks, so security-critical designs use countermeasures and hardened parts. [Inference] The effectiveness of these countermeasures depends on the specific device and attack model.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Ignoring Flash wait states after raising the clock | Hard faults or wrong data | Set wait states before increasing frequency |
| Missing `volatile` on shared or hardware-mapped variables | Compiler optimizes away accesses | Declare volatile, use atomic and barrier primitives |
| Long ISRs with low-priority-critical work | Jitter, missed deadlines | Keep ISRs short, defer work to tasks |
| Priority inversion and unbounded interrupt masking | Unpredictable latency | Use `BASEPRI`, bounded critical sections, priority-aware synchronization |
| DMA and cache incoherency | Stale or corrupted data | Non-cacheable buffers or explicit cache maintenance |
| Stack overflow | Silent memory corruption | MPU guard regions, stack painting, static analysis |
| Unaligned access on cores that fault | HardFault | Use packed-structure access helpers or `memcpy` |
| Peripheral clock not enabled | Registers read as zero and writes are ignored | Enable the peripheral clock before use |
| Write buffer delay after register write | Later code runs before the effect | Read-back or barrier instructions where required |
| Underestimated interrupt load | CPU saturation | Compute $U_{total}$ with worst-case rates |
| Debug port left open in production | Firmware extraction, tampering | Enable readout protection and debug authentication |

**Conclusion**

Embedded computer architecture is the discipline of matching processor core, memory system, interconnect, interrupt handling, and power management to the timing, energy, safety, and cost demands of a CPS. The central tools are quantitative: cycle budgets from the performance equation, interrupt load and response calculations, wait-state and cache analysis, and power estimates from $P_{dyn} = \alpha C V_{DD}^2 f$. Good designs place time-critical work in deterministic memory, use DMA and hardware triggering to cut CPU-dependent jitter, protect memory and privilege with the MPU, and rely on ECC, watchdogs, lockstep, and secure boot where safety and security require them. In Industry 4.0 systems, MCUs typically own the real-time and safety domain, while higher-level processors or SoCs provide networking and analytics, and a clear architectural boundary keeps the two from interfering.

**Related Topics**

- ARM Cortex-M assembly and calling conventions (AAPCS)
- RISC-V privileged architecture, PMP, and interrupt controllers
- Cache design, coherency, and cache maintenance for DMA
- Flash memory controllers, wear leveling, and dual-bank firmware update
- AMBA AHB, APB, and AXI protocol details
- RTOS scheduling, context switching, and schedulability analysis
- Worst-case execution time analysis and timing verification
- Low-power design, energy profiling, and power-state management
- Peripheral design: ADC sampling theory, timer PWM generation, and event routing
- Memory protection, TrustZone-M, and secure boot chains
- Functional safety hardware: lockstep, ECC, and diagnostic coverage
- FPGA SoC architecture and hardware acceleration
- Edge AI accelerators and neural network inference on microcontrollers
- Bootloaders, linker scripts, and startup code design
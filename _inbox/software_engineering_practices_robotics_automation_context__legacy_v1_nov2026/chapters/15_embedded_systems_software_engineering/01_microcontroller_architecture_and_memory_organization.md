## Microcontroller Architecture and Memory Organization


### Overview

A **microcontroller unit (MCU)** is a single integrated circuit that combines a processor core, on-chip memory, clocking and reset logic, and peripherals (timers, ADCs, communication interfaces, GPIO) so that it can run a dedicated control program with few or no external components. In robotics and automation, MCUs sit at the boundary between software and the physical world. They run motor-control loops, read encoders and IMUs, drive actuators, monitor safety inputs, and speak fieldbus protocols such as CAN, RS-485, and EtherCAT to higher-level compute.

Understanding MCU architecture and memory organization is foundational for embedded software engineering, because most embedded defects that are hard to diagnose (stack overflows, misaligned accesses, cache-coherency faults, DMA corruption, boot failures, flash-wear problems, and timing jitter) originate in how code and data are placed in memory and how the core, bus fabric, and peripherals interact.

**Why it matters in robotics and automation**

- **Deterministic timing:** a current-control loop running at 20 kHz has a 50 µs period. Where code executes from (flash with wait states, tightly coupled memory, or cached external memory) directly affects jitter.
- **Safety:** a corrupted stack, a wild pointer into a peripheral register, or an unprotected write to flash can command an actuator unexpectedly.
- **Resource limits:** kilobytes of RAM must hold stacks, buffers, and state for real-time tasks.
- **Longevity and field updates:** firmware images must be updated safely in the field, which depends on flash layout, bootloaders, and power-loss behavior.
- **Portability across MCU families:** the same design principles apply across Arm Cortex-M, RISC-V, AVR, PIC, and others, though specifics differ.

Concrete register names, addresses, sizes, and timings in this reference are illustrative. Consult the specific device's datasheet, reference manual, and errata, because behavior varies by vendor, part number, and silicon revision.

---

### Architectural Building Blocks

#### Block Diagram of a Typical MCU

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" role="img" aria-labelledby="mcu-block-title">
<title id="mcu-block-title">Generic MCU Block Diagram (svg_diagram)</title>
<rect width="760" height="460" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Generic MCU Block Diagram (svg_diagram)</text>
<rect x="20" y="44" width="720" height="396" rx="10" fill="#f8f8f8" stroke="#888888" />
<rect x="40" y="64" width="150" height="90" rx="8" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="115" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f3a5a">CPU Core</text>
<text x="115" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Registers, ALU</text>
<text x="115" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">NVIC, SysTick, MPU</text>
<rect x="40" y="184" width="150" height="70" rx="8" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="115" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f3a5a">DMA Controller</text>
<text x="115" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Bus master</text>
<rect x="250" y="64" width="240" height="190" rx="8" fill="#fff4e0" stroke="#c88a1d" />
<text x="370" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5a3d0a">Bus Matrix / Interconnect</text>
<text x="370" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Arbitrates masters (CPU, DMA)</text>
<text x="370" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">to slaves (memories, bridges)</text>
<text x="370" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Instruction bus · Data bus</text>
<text x="370" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">System bus · Peripheral bridges</text>
<rect x="550" y="64" width="170" height="60" rx="8" fill="#e9f7ec" stroke="#3f8f52" />
<text x="635" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f4a2b">Flash (NVM)</text>
<text x="635" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Code, constants</text>
<rect x="550" y="134" width="170" height="60" rx="8" fill="#e9f7ec" stroke="#3f8f52" />
<text x="635" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f4a2b">SRAM</text>
<text x="635" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Data, stack, heap</text>
<rect x="550" y="204" width="170" height="50" rx="8" fill="#e9f7ec" stroke="#3f8f52" />
<text x="635" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">TCM / Backup / EEPROM</text>
<rect x="40" y="290" width="330" height="130" rx="8" fill="#f3e8fb" stroke="#7a4fa3" />
<text x="205" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#3d2359">Peripherals (memory-mapped)</text>
<text x="205" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">GPIO · Timers/PWM · ADC/DAC</text>
<text x="205" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">UART · SPI · I2C · CAN</text>
<text x="205" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Ethernet · USB · Watchdog</text>
<rect x="400" y="290" width="320" height="130" rx="8" fill="#fdeaea" stroke="#b34a4a" />
<text x="560" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5a1f1f">System Services</text>
<text x="560" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Clock tree · PLL · Oscillators</text>
<text x="560" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Reset · Brown-out · Power modes</text>
<text x="560" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Debug (SWD/JTAG) · Boot logic</text>
<line x1="192" y1="110" x2="248" y2="110" stroke="#555555" stroke-width="2" marker-end="url(#mcu-arr)" />
<line x1="192" y1="220" x2="248" y2="200" stroke="#555555" stroke-width="2" marker-end="url(#mcu-arr)" />
<line x1="492" y1="94" x2="548" y2="94" stroke="#555555" stroke-width="2" marker-end="url(#mcu-arr)" />
<line x1="492" y1="164" x2="548" y2="164" stroke="#555555" stroke-width="2" marker-end="url(#mcu-arr)" />
<line x1="492" y1="230" x2="548" y2="230" stroke="#555555" stroke-width="2" marker-end="url(#mcu-arr)" />
<line x1="370" y1="256" x2="250" y2="288" stroke="#555555" stroke-width="2" marker-end="url(#mcu-arr)" />
</svg>

The core, DMA engines, and other bus masters issue transactions through an interconnect to memories and peripherals. Nearly everything the software touches, including memory, peripheral registers, and often debug and system-control blocks, appears as addresses in one or more address spaces.

#### CPU Core

The core fetches, decodes, and executes instructions. Key architectural characteristics:

| Characteristic | Description | Why It Matters |
| --- | --- | --- |
| Word size (8/16/32/64-bit) | Width of registers and native arithmetic | Affects arithmetic cost, addressable range, and code size |
| Instruction set architecture (ISA) | Instruction encoding and semantics (Arm Thumb-2, RISC-V RV32IMAC, AVR, PIC, etc.) | Determines compiler output, available instructions (DSP, atomic, FPU) |
| Pipeline depth | Stages between fetch and retire | Affects branch penalties and interrupt latency |
| Register file | General-purpose and special registers | Determines calling convention and context-switch cost |
| Optional units | FPU, DSP extensions, MPU/PMP, cache, trigonometric or CORDIC accelerators | Determines what control math can run in hardware |
| Endianness | Byte order in memory (most MCU cores are little-endian) | Matters for protocol parsing and shared data formats |
| Privilege levels | Privileged and unprivileged modes | Enables separation of RTOS kernel and application |

**Common MCU core families (illustrative, not exhaustive)**

| Family | Word Size | Typical Use |
| --- | --- | --- |
| AVR (8-bit) | 8 | Simple sensors, hobby and low-cost controllers |
| PIC / MSP430 | 8/16 | Ultra-low-power and cost-sensitive devices |
| Arm Cortex-M0/M0+ | 32 | Low-power, small-footprint control |
| Arm Cortex-M3/M4/M7/M33/M55 | 32 | Motor control, sensor fusion, connectivity, DSP, and ML at the edge |
| Arm Cortex-R | 32 | Real-time, safety-critical, lockstep-capable |
| RISC-V (RV32 and RV64 variants) | 32/64 | Open ISA cores, growing vendor adoption |
| Xtensa and others | 32 | Wireless-oriented SoCs |

#### Harvard vs. von Neumann Architectures

| Aspect | von Neumann | Harvard | Modified Harvard |
| --- | --- | --- | --- |
| Address spaces | One shared space for code and data | Separate spaces for code and data | One address space, but separate buses/caches |
| Simultaneous fetch and data access | No (one bus) | Yes | Yes (on separate buses) |
| Typical parts | Some classic cores | AVR, classic PIC | Most Cortex-M and modern RISC-V MCUs |
| Software consequence | Code is data | Special instructions or attributes to read constants from program memory | Uniform pointers, with concurrent instruction and data fetch |

On a pure Harvard MCU such as AVR, a string literal lives in flash, so reading it needs `pgm_read_byte()` or the `PROGMEM` mechanism. On a modified Harvard MCU such as Cortex-M, flash and RAM share one address map, so normal pointers work for both.

#### CISC vs. RISC in MCUs

Most modern 32-bit MCUs use RISC-style, load/store architectures: arithmetic operates on registers, and separate load and store instructions move data. Older 8-bit parts often have more irregular instruction sets. Code size, instruction timing, and compiler support differ accordingly.

#### Bus Fabric and Masters

Modern MCUs contain multiple **bus masters** (CPU instruction and data ports, DMA controllers, sometimes Ethernet or USB controllers) that share the memories and peripherals through a **bus matrix** or crossbar. Arm's AMBA family (AHB, APB, and newer AXI variants) is common. Typical implications:

- A **fast bus** (AHB/AXI) connects the core, memories, and DMA. A **slower peripheral bus** (APB) connects most peripherals through bridges, so peripheral register accesses take more cycles than SRAM accesses.
- When the CPU and DMA access the same memory bank in the same cycle, the arbiter stalls one of them. Partitioning buffers across banks or across separate SRAM regions can reduce contention.
- Writes to peripheral registers may be **posted** (buffered) so that a subsequent instruction proceeds before the write reaches the peripheral. Barrier instructions or a read-back may be needed for ordering.

#### Clocking, Reset, and Power

- **Oscillators:** internal RC oscillators start fast but drift with temperature. Crystals and external oscillators give better accuracy. Motor control, UART baud rates, and CAN timing depend on clock accuracy.
- **PLL and clock tree:** a PLL multiplies a reference clock to produce the core clock, and dividers derive bus and peripheral clocks. Peripheral clocks are commonly **gated by default** and must be enabled in a clock-control register before the peripheral responds.
- **Reset sources:** power-on, brown-out, watchdog, software, external pin, and lockup resets. Reading the reset-cause register at boot is a standard diagnostic.
- **Power modes:** run, sleep, stop/deep sleep, and standby. Which memories retain state, and how long wake-up takes, vary by part.

The core-clock frequency, the bus clock divisors, and flash wait states are linked. Running the core faster than the flash can supply instructions requires inserting wait states:

$$t_{\text{fetch}} = \left(1 + W\right) \cdot \frac{1}{f_{\text{CPU}}}$$

where $W$ is the number of flash wait states and $f_{\text{CPU}}$ is the core frequency. Caches or an accelerator (such as a prefetch buffer) can hide much of this penalty for sequential code, but branches and data reads from flash still expose it.

---

### Memory Types

#### Volatile and Non-Volatile Memory

| Type | Volatile | Typical Use in MCUs | Key Traits |
| --- | --- | --- | --- |
| Mask ROM | No | Boot ROM, factory routines | Read-only, fixed at manufacture |
| Flash (NOR) | No | Program code, constants, configuration | Erase by sector/page, program by word or line; finite endurance |
| EEPROM | No | Small persistent settings | Byte-erasable, higher endurance in many parts |
| FRAM / MRAM (some parts) | No | Frequently written persistent data | Fast writes, high endurance |
| SRAM | Yes | Variables, stack, heap, buffers | Fast, no refresh, area-expensive |
| DRAM/SDRAM (external) | Yes | Large buffers, frame stores | Needs a controller and refresh; slower access |
| Registers | Yes | Core and peripheral state | Fastest, memory-mapped in peripheral cases |
| OTP / eFuse | No | Keys, trim values, lock bits | Program-once bits |

#### Flash Memory Characteristics

Flash organization strongly influences firmware design:

- **Erase granularity:** flash is erased in sectors or pages (for example, 2 KB to 128 KB depending on part) and erased bits read as 1. Programming can change a 1 to a 0. To change a 0 back to 1, the entire sector must be erased.
- **Program granularity:** many devices program in units such as 32-bit words, 64-bit double-words, or larger lines. Programming the same location twice without an erase is unsupported on many parts, and some use ECC that makes it invalid.
- **Endurance:** each sector tolerates a limited number of erase cycles, commonly specified in the tens of thousands to hundreds of thousands for code flash. Check the datasheet.
- **Retention:** data retention time is specified at a given temperature.
- **Wait states and prefetch:** flash is slower than the core at higher clock speeds. Vendors add prefetch buffers, instruction caches, or accelerators.
- **Stalls during erase/program:** on many single-bank devices, the CPU stalls if it fetches code from flash while an erase or program operation is running. Dual-bank devices allow executing from one bank while writing to the other, which enables safer firmware updates. Behavior is device-specific.
- **Read-while-write and ECC:** some parts add ECC to flash. Reading an erased or partially programmed location can raise a bus fault or ECC error.
- **Protection:** read-out protection (RDP), write protection, and secure regions guard intellectual property and bootloaders.

Wear leveling for frequently updated parameters is needed if the application logs data to flash. A simple approach cycles through many slots and writes new records to the next free slot:

$$\text{Lifetime writes} \approx N_{\text{slots}} \times E_{\text{cycles}}$$

where $N_{\text{slots}}$ is the number of rotating record slots (each mapped to an independently erasable region) and $E_{\text{cycles}}$ is the per-sector endurance. This is a simplified estimate that ignores erase-block sharing and controller overhead.

#### SRAM Organization

SRAM often exists as multiple **banks or regions** with different properties:

- **Main SRAM banks:** general data, connected to the bus matrix.
- **Tightly coupled memory (TCM):** low-latency memory directly attached to the core (for example, ITCM for code and DTCM for data on some Cortex-M7 parts). Access is deterministic, with no cache misses and typically no bus arbitration.
- **Backup SRAM:** retained through low-power modes or on a backup power domain.
- **Peripheral-owned RAM:** buffers dedicated to peripherals such as CAN message RAM, USB packet memory, or Ethernet descriptors.
- **Parity/ECC-protected SRAM:** used in safety-oriented parts (Cortex-R and some Cortex-M).

Each region may have distinct access rules, so a DMA channel may reach only certain RAM banks, and TCM may be unreachable from DMA on some devices. Consult the memory map and DMA connectivity tables.

#### Caches

Higher-end MCUs (for example Cortex-M7 and above) include instruction and data caches. Cache benefits are speed and lower average latency. Costs are non-determinism and coherency problems:

- **Timing jitter:** a cache miss makes execution time variable. For hard real-time control loops, put critical code and data in TCM, or lock it in the cache, where the part supports that.
- **DMA coherency:** if the CPU has cached a buffer and DMA writes new data to physical memory, the CPU can read stale cached data. If the CPU writes to a cached buffer and DMA reads memory, DMA can read stale data. Solutions include placing DMA buffers in non-cacheable regions (configured through the MPU), or explicitly cleaning and invalidating cache lines around DMA transfers, with buffers aligned to cache-line size.

---

### Memory Map and Address Spaces

#### Memory-Mapped I/O

Most MCUs use **memory-mapped I/O**: peripheral registers occupy addresses in the same space as memory, and code accesses them with normal loads and stores. This lets C code control hardware through pointers.

A generic Arm Cortex-M address map is illustrated below. Precise regions vary by architecture version and vendor.

| Address Range (illustrative) | Region | Typical Contents |
| --- | --- | --- |
| `0x0000_0000`–`0x1FFF_FFFF` | Code | Flash (often aliased at 0), boot ROM, TCM |
| `0x2000_0000`–`0x3FFF_FFFF` | SRAM | On-chip SRAM |
| `0x4000_0000`–`0x5FFF_FFFF` | Peripheral | Peripheral registers |
| `0x6000_0000`–`0x9FFF_FFFF` | External RAM | External memory interfaces |
| `0xA000_0000`–`0xDFFF_FFFF` | External device | External peripherals |
| `0xE000_0000`–`0xE00F_FFFF` | Private peripheral bus | NVIC, SysTick, SCB, MPU, debug |
| `0xE010_0000`–`0xFFFF_FFFF` | Vendor-specific | Vendor system regions |

In Arm architectures, the architectural default memory types differ by region. Peripheral and system regions are Device memory, which is not cached and preserves access ordering. Code and SRAM regions are Normal memory. These attributes determine what compilers and hardware may reorder or cache.

#### Register Access in C

A peripheral register is accessed through a **volatile** pointer so that the compiler does not optimize away or reorder the access. The addresses below are illustrative and belong to a hypothetical GPIO block.

**Example**

```c
#include <stdint.h>

/* Hypothetical GPIO peripheral register block. */
typedef struct {
    volatile uint32_t MODER;   /* 0x00: pin mode          */
    volatile uint32_t ODR;     /* 0x04: output data       */
    volatile uint32_t IDR;     /* 0x08: input data (RO)   */
    volatile uint32_t BSRR;    /* 0x0C: bit set/reset (WO)*/
} GPIO_TypeDef;

#define GPIOA_BASE   (0x40020000u)          /* illustrative base address */
#define GPIOA        ((GPIO_TypeDef *)GPIOA_BASE)

#define PIN5         (5u)

static inline void led_init(void)
{
    /* Set pin 5 to output mode (2-bit field, value 0b01). */
    uint32_t v = GPIOA->MODER;
    v &= ~(0x3u << (PIN5 * 2u));
    v |=  (0x1u << (PIN5 * 2u));
    GPIOA->MODER = v;
}

static inline void led_on(void)  { GPIOA->BSRR = (1u << PIN5); }
static inline void led_off(void) { GPIOA->BSRR = (1u << (PIN5 + 16u)); }
```

Points worth noting:

- `volatile` tells the compiler that every read and write is observable and cannot be removed, cached in a register, or merged. It does **not** provide atomicity or memory-ordering guarantees against other bus masters.
- Set/reset registers such as `BSRR` allow atomic bit changes without read-modify-write, which prevents an interrupt from corrupting a shared port register.
- Read-modify-write on a register shared with an ISR is a race unless interrupts are masked or an atomic mechanism is used.
- Some register bits are **write-1-to-clear**, **read-to-clear**, or **write-only**. Misusing them, for example with `|=`, can clear unrelated flags.

Vendors ship **CMSIS** headers (for Arm) or equivalent register definition files (SVD-derived) that define these structs. Generating register definitions from vendor SVD files reduces transcription errors.

#### Bit-Banding and Bit-Band Alias (Some Cortex-M3/M4 Parts)

Some Cortex-M3 and M4 implementations provide a **bit-band alias** region, in which each bit of a defined SRAM or peripheral region maps to its own word-sized address in an alias region. Writing 0 or 1 to the alias address atomically changes a single bit. The feature is not present in all cores (Cortex-M7 and Armv8-M implementations omit it), so portable code should use hardware set/reset registers or atomic instructions instead.

---

### Program Memory Layout

#### Sections of a Compiled Program

The compiler and linker organize code and data into **sections**, and startup code initializes runtime memory before `main()`.

| Section | Contents | Stored In | Lives In (at run time) |
| --- | --- | --- | --- |
| `.text` | Executable code | Flash | Flash (or RAM if relocated) |
| `.rodata` | Constants, string literals, lookup tables | Flash | Flash |
| `.data` | Initialized global and static variables | Flash (initial values) | RAM (copied at startup) |
| `.bss` | Zero-initialized global and static variables | Not stored | RAM (zeroed at startup) |
| Heap | Dynamically allocated memory | Not stored | RAM |
| Stack | Call frames, local variables, saved registers | Not stored | RAM |
| `.isr_vector` | Vector table (initial stack pointer, handler addresses) | Flash | Flash (or RAM if relocated) |

```mermaid
flowchart TB
    subgraph FLASH["Flash (non-volatile)"]
        V[".isr_vector"]
        T[".text (code)"]
        R[".rodata (constants)"]
        DI[".data initial values (load image)"]
    end
    subgraph RAM["SRAM (volatile)"]
        D[".data (runtime copy)"]
        B[".bss (zeroed)"]
        H["Heap (grows up)"]
        F["Free space"]
        S["Stack (grows down)"]
    end
    DI -- "startup copy loop" --> D
    B --> H
    H --> F
    F --> S
```

In a typical Cortex-M layout, the stack starts at the top of RAM and grows downward, and the heap grows upward from the end of `.bss`. If they meet, memory is corrupted. Some configurations place the stack below other regions so that an overflow triggers a fault instead of silently overwriting data.

#### Startup Sequence

When a Cortex-M MCU resets, the hardware reads the initial stack pointer from the first word of the vector table and the reset handler address from the second word. The reset handler then prepares the C runtime.

**Example**

```c
#include <stdint.h>

extern uint32_t _sidata;  /* start of .data initial values in flash */
extern uint32_t _sdata;   /* start of .data in RAM */
extern uint32_t _edata;   /* end of .data in RAM */
extern uint32_t _sbss;    /* start of .bss */
extern uint32_t _ebss;    /* end of .bss */
extern uint32_t _estack;  /* top of stack (from linker script) */

extern int main(void);
void SystemInit(void);    /* clock, flash wait states, FPU enable, etc. */

void Reset_Handler(void)
{
    /* 1. Copy initialized data from flash to RAM. */
    uint32_t *src = &_sidata;
    uint32_t *dst = &_sdata;
    while (dst < &_edata) { *dst++ = *src++; }

    /* 2. Zero the .bss section. */
    for (dst = &_sbss; dst < &_ebss; ) { *dst++ = 0u; }

    /* 3. Configure clocks, flash latency, caches, FPU. */
    SystemInit();

    /* 4. Run static constructors (C++), if any, then main(). */
    /* __libc_init_array(); */
    (void)main();

    /* 5. Trap if main() returns. */
    for (;;) { }
}

/* Vector table placed at the start of flash by the linker script. */
__attribute__((section(".isr_vector"), used))
void (* const g_vectors[])(void) = {
    (void (*)(void))(&_estack),  /* initial stack pointer */
    Reset_Handler,               /* reset handler */
    /* NMI, HardFault, and the remaining exception and IRQ handlers... */
};
```

Every global variable that appears initialized in source depends on this copy loop. If the loop is wrong, or if a linker script places `.data` inconsistently, the program starts with garbage values. Setting flash wait states and enabling clocks in `SystemInit()` before high-speed operation is an ordering requirement, because raising the core frequency before adding wait states can cause instruction-fetch errors.

#### Linker Script

The linker script assigns sections to physical memory regions and defines the symbols used by startup code.

```ld
/* Illustrative linker script fragment (GNU ld). Sizes are examples. */
MEMORY
{
    FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 512K
    SRAM  (rwx) : ORIGIN = 0x20000000, LENGTH = 128K
}

_estack = ORIGIN(SRAM) + LENGTH(SRAM);
_Min_Heap_Size  = 0x1000;
_Min_Stack_Size = 0x2000;

SECTIONS
{
    .isr_vector : { KEEP(*(.isr_vector)) } > FLASH

    .text : {
        *(.text*)
        *(.rodata*)
        . = ALIGN(4);
    } > FLASH

    _sidata = LOADADDR(.data);

    .data : {
        _sdata = .;
        *(.data*)
        . = ALIGN(4);
        _edata = .;
    } > SRAM AT> FLASH

    .bss : {
        _sbss = .;
        *(.bss*)
        *(COMMON)
        . = ALIGN(4);
        _ebss = .;
    } > SRAM

    /* Reserve space for heap and stack and fail the link if they do not fit. */
    ._user_heap_stack : {
        . = ALIGN(8);
        . = . + _Min_Heap_Size;
        . = . + _Min_Stack_Size;
        . = ALIGN(8);
    } > SRAM
}
```

The `AT> FLASH` construct gives `.data` a load address in flash and a run address in RAM. Reserving minimum heap and stack space makes the link fail when RAM is oversubscribed, which converts a run-time memory failure into a build-time failure.

#### Inspecting Memory Usage

Build tools report section sizes:

```bash
arm-none-eabi-size --format=berkeley firmware.elf
arm-none-eabi-nm --size-sort --print-size firmware.elf | tail -n 10
arm-none-eabi-objdump -h firmware.elf
```

**Output**

Illustrative output (values depend on the program):

```text
   text    data     bss     dec     hex filename
  41236     568    9204   51008    c740 firmware.elf
```

Approximate flash usage is `text + data` (the `.data` load image counts against flash), and approximate static RAM usage is `data + bss`. Stack and heap peaks are not included in the static totals and require separate analysis.

---

### Stack and Heap

#### The Stack

The stack stores return addresses, saved registers, and local variables. Every function call and every interrupt uses it. Cortex-M cores have **two stack pointers**: the Main Stack Pointer (MSP) used at reset and by exception handlers, and the Process Stack Pointer (PSP) commonly used by RTOS tasks. Each RTOS task gets its own stack, so total stack RAM scales with the task count.

**Stack sizing** must account for worst-case call depth plus interrupt nesting:

$$S_{\text{total}} = S_{\text{task}} + \sum_{k=1}^{n} S_{\text{ISR},k} + S_{\text{context}}$$

where $S_{\text{task}}$ is the task's deepest call chain, $S_{\text{ISR},k}$ is the stack used by each nested interrupt level, and $S_{\text{context}}$ is the hardware- and RTOS-saved context (a Cortex-M exception frame is 8 words, or more if the FPU context is stacked). In Cortex-M systems where tasks use PSP and exceptions use MSP, ISR stack usage is charged to the MSP, not to each task's stack.

Techniques for finding stack requirements:

- **Static analysis:** compiler options such as `-fstack-usage` produce per-function frame sizes, and call-graph tools combine them. Recursion, function pointers, and library calls make static analysis incomplete.
- **Stack painting (watermarking):** fill the stack with a known pattern at startup and inspect how much remains unmodified after exercising the system.
- **Guard regions:** place an MPU region (no-access) or a canary below the stack so an overflow triggers a fault or is detected.
- **RTOS high-water marks:** most RTOSes report the minimum free stack observed for each task.

**Example**

```c
#include <stdint.h>
#include <stddef.h>

#define STACK_FILL  0xA5A5A5A5u

extern uint32_t _sstack;  /* lowest stack address (from linker script) */
extern uint32_t _estack;  /* top of stack */

/* Call very early, before the stack is deeply used. Only paints the
   region below the current stack pointer. */
void stack_paint(void)
{
    uint32_t *p = &_sstack;
    uint32_t *sp;
    __asm volatile ("mov %0, sp" : "=r" (sp));
    /* Leave a safety margin near the live frame. */
    while (p < (sp - 16)) { *p++ = STACK_FILL; }
}

/* Returns the maximum stack bytes used so far. */
size_t stack_high_water_bytes(void)
{
    const uint32_t *p = &_sstack;
    while (p < &_estack && *p == STACK_FILL) { p++; }
    return (size_t)((const uint8_t *)&_estack - (const uint8_t *)p);
}
```

The painted-pattern approach measures only paths that were actually exercised, so it gives a lower bound on the true worst case. Combine it with static analysis and stress testing that includes interrupt storms and error paths.

#### The Heap

The heap supports dynamic allocation (`malloc`/`free`, `new`/`delete`). In embedded and safety-critical robotics firmware, dynamic allocation is often restricted because:

- **Fragmentation:** repeated allocate/free with varying sizes can leave free memory unusable, even when total free bytes are sufficient.
- **Non-deterministic timing:** allocation time can vary and may include locks.
- **Failure handling:** allocation can fail at run time, in the field, and the code must handle it.
- **Standards:** guidelines such as MISRA C restrict dynamic memory, and safety standards often require analysis of resource use.

Common practices:

1. **Allocate everything statically** at compile time.
2. **Allocate only during initialization,** then never free.
3. Use **fixed-size block pools** (memory pools), which give constant-time allocation and no external fragmentation.
4. Use **RTOS-provided static allocation APIs** (for example, static task and queue creation in FreeRTOS, `K_THREAD_DEFINE` in Zephyr).

**Example**

```c
#include <stdint.h>
#include <stddef.h>
#include <stdbool.h>

/* Fixed-block pool: constant-time alloc/free, no fragmentation.
   Not thread-safe; protect with a critical section if shared. */
#define BLOCK_SIZE   64u
#define BLOCK_COUNT  16u

typedef union block {
    union block *next;
    uint8_t      data[BLOCK_SIZE];
} block_t;

typedef struct {
    block_t  storage[BLOCK_COUNT];
    block_t *free_list;
} pool_t;

void pool_init(pool_t *p)
{
    for (size_t i = 0; i < BLOCK_COUNT - 1u; i++) {
        p->storage[i].next = &p->storage[i + 1u];
    }
    p->storage[BLOCK_COUNT - 1u].next = NULL;
    p->free_list = &p->storage[0];
}

void *pool_alloc(pool_t *p)
{
    block_t *b = p->free_list;
    if (b != NULL) { p->free_list = b->next; }
    return b;  /* NULL when exhausted; caller must handle */
}

void pool_free(pool_t *p, void *ptr)
{
    block_t *b = (block_t *)ptr;
    b->next = p->free_list;
    p->free_list = b;
}
```

Alignment of `block_t` follows from the union's members, but confirm that alignment meets the strictest requirement of the types stored in the block (for example, 8 bytes for `double` or 64-bit integers on many targets).

---

### Data Representation and Alignment

#### Alignment and Padding

Cores differ on whether **unaligned accesses** are permitted. Many Cortex-M3/M4/M7 cores support unaligned `LDR`/`STR` for normal memory (with a possible speed cost), but they do not support unaligned access for some instruction classes (for example, load/store multiple), and Cortex-M0/M0+ do not support unaligned accesses at all (they fault). Unaligned accesses to Device memory can fault as well. Always read the core's technical reference manual.

The compiler inserts **padding** into structures so members are aligned:

```c
#include <stdint.h>
#include <stdio.h>

struct A {         /* natural layout */
    uint8_t  a;    /* offset 0 */
    uint32_t b;    /* offset 4 (3 bytes padding before) */
    uint8_t  c;    /* offset 8 */
};                 /* sizeof = 12 with 4-byte alignment */

struct B {         /* reordered: largest first */
    uint32_t b;    /* offset 0 */
    uint8_t  a;    /* offset 4 */
    uint8_t  c;    /* offset 5 */
};                 /* sizeof = 8 */

int main(void)
{
    printf("sizeof(A)=%zu sizeof(B)=%zu\n", sizeof(struct A), sizeof(struct B));
    return 0;
}
```

**Output**

```text
sizeof(A)=12 sizeof(B)=8
```

Reordering members from largest to smallest reduces padding. `__attribute__((packed))` removes padding but can produce unaligned member accesses that are slow or fault on some cores, and taking a pointer to a packed member can produce misaligned pointers. For wire protocols, **serialize fields explicitly** to a byte buffer rather than casting a struct to bytes, which avoids padding, alignment, and endianness assumptions.

#### Endianness

Cortex-M and most RISC-V MCUs are little-endian, while network byte order is big-endian. Convert explicitly when parsing protocols:

```c
#include <stdint.h>

/* Read a big-endian 32-bit value from a byte buffer, independent of host endianness. */
static inline uint32_t read_be32(const uint8_t *p)
{
    return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) |
           ((uint32_t)p[2] <<  8) |  (uint32_t)p[3];
}
```

#### Atomicity and Shared Data

On a 32-bit core, an aligned 32-bit load or store is normally a single, uninterruptible bus access. A 64-bit value, however, is accessed in two operations and can be torn by an interrupt between them. Multi-word data shared between an ISR and the main loop needs protection: disable interrupts briefly, use a lock-free sequence counter, or use the core's exclusive-access instructions (`LDREX`/`STREX` on cores that provide them) or C11 atomics.

---

### Memory Protection and Fault Handling

#### Memory Protection Unit (MPU)

An MPU partitions the address space into regions with access permissions (read/write/execute, privileged versus unprivileged) and memory attributes (cacheable, bufferable, shareable). Typical uses in robotics firmware:

- **Stack guard:** mark a small region below each stack as no-access to catch overflows.
- **Null-pointer protection:** mark address 0 as no-access (on parts where flash is aliased at 0, this needs care).
- **Execute-never (XN)** for RAM and peripheral regions to reduce code-injection risk.
- **Task isolation:** in RTOSes with MPU support, restrict each task to its own memory.
- **Non-cacheable DMA regions:** configure buffers for DMA on cached cores.

Cortex-M0/M0+ may have a limited or no MPU (an optional MPU with 8 regions on M0+), while Cortex-M3/M4/M7 and Armv8-M provide one with 8 to 16 regions (implementation-defined). Armv8-M uses a base/limit region scheme rather than the power-of-two size and alignment restriction of the earlier Armv7-M MPU.

#### Faults

Cortex-M cores report errors through fault exceptions: HardFault, and on M3 and above also MemManage, BusFault, and UsageFault. Examples of triggers include:

| Fault | Typical Cause |
| --- | --- |
| MemManage | MPU violation (for example, stack guard hit) |
| BusFault | Access to an invalid or unpowered address, unclocked peripheral, ECC error |
| UsageFault | Undefined instruction, unaligned access with trapping enabled, divide-by-zero trap, invalid state |
| HardFault | Escalation of any of the above, or a fault in a fault handler |

**Example**

A HardFault handler that captures the stacked register frame helps diagnose faults. This sketch is for Cortex-M with GCC.

```c
#include <stdint.h>

typedef struct {
    uint32_t r0, r1, r2, r3, r12, lr, pc, psr;
} exc_frame_t;

/* Written to a retained RAM region so it survives reset for post-mortem. */
volatile exc_frame_t g_last_fault_frame;

void hardfault_c(const exc_frame_t *frame)
{
    g_last_fault_frame = *frame;
    /* Optionally read SCB->CFSR, HFSR, MMFAR, BFAR for cause and address. */

    /* Put outputs in a safe state, then reset or halt per system policy. */
    for (;;) { }
}

__attribute__((naked)) void HardFault_Handler(void)
{
    __asm volatile (
        "tst lr, #4        \n"  /* which stack was in use? (bit 2 of EXC_RETURN) */
        "ite eq            \n"
        "mrseq r0, msp     \n"
        "mrsne r0, psp     \n"
        "b hardfault_c     \n"
    );
}
```

In a robot, the fault policy is a safety decision: drive outputs to a safe state (for example, disable the motor driver's enable pin) before resetting. The fault handler should not rely on state that may be corrupted.

---

### Interrupts and Exceptions

#### Vector Table and NVIC

The **vector table** holds the initial stack pointer followed by the addresses of exception and interrupt handlers. In Cortex-M, the **Nested Vectored Interrupt Controller (NVIC)** prioritizes interrupts, supports preemption, and dispatches directly to the handler with automatic hardware register stacking.

Key ideas:

- **Priority and preemption:** a higher-priority interrupt can preempt a lower-priority handler. Priority bits are often fewer than the architectural maximum (the number of implemented bits is device-specific).
- **Interrupt latency:** the time from event to first handler instruction. Cortex-M cores are designed for low, predictable latency, but flash wait states, cache misses, and higher-priority interrupts extend it.
- **Tail-chaining and late arrival:** Cortex-M optimizations that skip redundant stacking when interrupts arrive back to back.
- **Relocating the vector table:** for bootloader-plus-application layouts, the application typically sets the vector table offset register (`VTOR`) to its own table. A vector table in RAM can allow runtime handler changes and can have lower latency than flash on slow-flash parts.

**Example**

```c
#include <stdint.h>

/* Illustrative: jump from a bootloader to an application at a given flash address.
   Cortex-M specific. Verify layout against your linker scripts. */
typedef void (*app_entry_t)(void);

void jump_to_application(uint32_t app_base)
{
    const uint32_t *vt = (const uint32_t *)app_base;
    uint32_t app_sp    = vt[0];
    uint32_t app_reset = vt[1];

    /* Basic sanity check: initial SP must point into RAM (illustrative range). */
    if ((app_sp & 0x2FFE0000u) != 0x20000000u) { return; }

    __asm volatile ("cpsid i");            /* disable interrupts               */
    /* Deinitialize peripherals, stop SysTick, clear pending IRQs here.        */
    *(volatile uint32_t *)0xE000ED08u = app_base;  /* SCB->VTOR                */
    __asm volatile ("msr msp, %0" :: "r"(app_sp) : );
    __asm volatile ("dsb; isb");
    ((app_entry_t)app_reset)();            /* does not return                  */
}
```

The `VTOR` address `0xE000ED08` is the architectural System Control Block register on Armv7-M, but confirm it for your core. Some cores also require the vector table to be aligned to a power-of-two boundary determined by the number of interrupts.

#### Writing Safe ISRs

- Keep handlers **short**: acknowledge the source, capture data, signal a task, and return.
- Clear the peripheral's interrupt flag **before** returning, and be aware that write buffering can delay the clear so the interrupt re-fires. A read-back of the status register (or a `DSB`) can ensure the clear has taken effect.
- Do not call blocking or non-ISR-safe RTOS APIs. Use the `...FromISR` or equivalent variants.
- Share data with thread context through `volatile` variables (for flags), ring buffers with single-producer/single-consumer discipline, or RTOS primitives.

---

### DMA and Peripheral Memory Access

**Direct Memory Access (DMA)** moves data between memory and peripherals or between memory regions without CPU involvement. In robotics firmware, DMA is typically used for ADC sampling of motor currents, UART/SPI/I2C transfers, and streaming sensor data.

Design considerations:

- **Buffer placement:** the buffer must be in memory the DMA controller can reach. Some RAM regions (such as TCM or certain low-power domains) are unreachable to some DMA controllers.
- **Alignment and size:** transfer width (byte, half-word, word) and alignment must match the DMA configuration.
- **Cache coherency:** see the Caches section. Use non-cacheable regions or cache maintenance operations.
- **Double buffering or circular mode:** process one half of the buffer while DMA fills the other, using half-transfer and transfer-complete interrupts.
- **Lifetime:** DMA reads and writes memory asynchronously, so a stack-allocated buffer that goes out of scope while a transfer is in flight leads to corruption.
- **Bus contention:** heavy DMA traffic can stall the CPU on shared memory banks.

**Example**

```c
#include <stdint.h>

#define ADC_SAMPLES 64u

/* Aligned to a typical cache line (32 B) and placed in a non-cacheable section
   defined in the linker script (illustrative section name). */
__attribute__((aligned(32), section(".dma_buffer")))
static volatile uint16_t adc_buf[ADC_SAMPLES];

/* Called from the DMA half-transfer and transfer-complete ISRs. */
void adc_dma_half_complete(void) { process_samples((const uint16_t *)&adc_buf[0],               ADC_SAMPLES / 2u); }
void adc_dma_full_complete(void) { process_samples((const uint16_t *)&adc_buf[ADC_SAMPLES / 2u], ADC_SAMPLES / 2u); }
```

`process_samples()` is assumed to be defined by the application. Casting away `volatile` for processing is acceptable only when the DMA half being processed is not being written. The half-buffer scheme above guarantees that separation as long as processing finishes before DMA wraps around, which must be verified by timing analysis.

---

### Boot Process and Bootloaders

#### Typical Boot Sequence

```mermaid
flowchart TD
    A["Power-on / reset released"] --> B["Boot configuration sampled: boot pins / option bytes / fuses"]
    B --> C{"Boot source"}
    C -- "Internal boot ROM" --> D["Vendor ROM bootloader (UART/USB/CAN DFU)"]
    C -- "User flash" --> E["Read initial SP and reset vector"]
    E --> F["Reset_Handler: copy .data, zero .bss, SystemInit"]
    F --> G["main(): peripheral init, self-tests"]
    G --> H["Start RTOS scheduler or super-loop"]
    D --> I["Program flash, then reset"]
    I --> A
```

Options for boot configuration vary widely: boot pins, option bytes, eFuses, or a boot ROM that validates a signed image. Some MCUs support **secure boot**, verifying an image's signature against a key stored in OTP or protected flash before running it.

#### Bootloader and Firmware Update Design

A robust field-updatable design divides flash into regions:

```text
+----------------------+  low address
| Bootloader (locked)  |  small, rarely updated, write-protected
+----------------------+
| Application slot A   |  running image
+----------------------+
| Application slot B   |  staging image for update
+----------------------+
| Config / calibration |  separate sectors, wear-managed
+----------------------+
| Metadata / flags     |  image state, version, CRC, boot counters
+----------------------+  high address
```

Design rules for power-loss-safe updates:

1. **Never overwrite the only working image.** Write the new image to a second slot (A/B) or use a swap scheme with recoverable progress markers.
2. **Verify integrity before activation:** check a CRC or hash, and ideally a digital signature.
3. **Mark the image as "pending," boot it, and require the application to "confirm"** after self-tests. If the application does not confirm within a boot-count or watchdog window, the bootloader reverts to the previous image.
4. **Write-protect the bootloader** using option bytes or MPU/flash protection.
5. **Store anti-rollback counters** if downgrade attacks are a concern.
6. **Keep motors and actuators disabled while updating.** Update policy should be part of the robot's safety design.

Open-source bootloaders such as MCUboot implement image slots, signature verification, and revertible swap, and are used with Zephyr and other RTOSes. Verify the current feature set in the project documentation before choosing a scheme.

**Example**

Minimal metadata structure for A/B image selection (illustrative):

```c
#include <stdint.h>

#define IMG_MAGIC 0x4D47494Du  /* "IMGM" */

typedef enum {
    IMG_EMPTY   = 0xFFFFFFFFu,  /* erased flash reads as all ones */
    IMG_PENDING = 0xFFFFFFFEu,  /* new image, not yet confirmed   */
    IMG_VALID   = 0xFFFFFFFCu,  /* confirmed by application       */
    IMG_INVALID = 0x00000000u
} img_state_t;

typedef struct {
    uint32_t magic;
    uint32_t version;
    uint32_t length;
    uint32_t crc32;
    uint32_t state;        /* transitions only clear bits: erase-free updates */
    uint32_t boot_count;
} image_header_t;
```

The state values are chosen so that each transition only clears bits (1 to 0), which lets a state change be programmed in place without erasing the sector, matching flash semantics.

---

### Memory Types in Linker Placement: Practical Techniques

#### Placing Critical Code in Fast Memory

For a hard real-time control loop, running from flash risks wait-state jitter, so critical functions can be placed in TCM or SRAM. GNU toolchains support this through section attributes and linker directives.

```c
/* Place a hot function in a dedicated section that the linker script maps to
   fast RAM (loaded from flash, copied at startup). Section name is illustrative. */
__attribute__((section(".ramfunc"), noinline))
void current_loop_step(void)
{
    /* Runs from RAM: deterministic fetch, unaffected by flash wait states
       or by flash erase/program operations in progress. */
}
```

The startup code must copy `.ramfunc` from its load address in flash to its run address in RAM, in the same way as `.data`. Functions that program or erase flash typically must run from RAM on single-bank devices, because the flash is unavailable for instruction fetch during the operation.

#### `const` and Flash Placement

Marking tables `const` lets the linker place them in `.rodata` (flash), saving RAM. Sine tables, calibration constants, and lookup tables for linearization are typical candidates.

```c
#include <stdint.h>

/* 256-entry sine table in flash (not RAM); value type and scaling are illustrative. */
static const int16_t sine_lut[256] = { /* generated at build time */ };
```

Without `const`, the table lands in `.data`, occupying both flash (the initial image) and RAM (the working copy).

#### Volatile, Const, and Memory-Mapped Read-Only Registers

A read-only status register is typically declared `const volatile`, meaning the program may not write it, but the hardware can change it at any time.

```c
#define STATUS_REG (*(const volatile uint32_t *)0x40021008u)  /* illustrative address */
```

---

### Comparing Common MCU Families

| Feature | AVR (8-bit) | Cortex-M0+ | Cortex-M4F | Cortex-M7 | RISC-V RV32 (typical) |
| --- | --- | --- | --- | --- | --- |
| Word size | 8 | 32 | 32 | 32 | 32 |
| Architecture | Harvard | Modified Harvard | Modified Harvard | Modified Harvard | Usually modified Harvard or unified |
| Typical clock (order of magnitude) | Up to tens of MHz | Tens of MHz | Roughly 100–200 MHz | Roughly 200–1000 MHz | Tens to hundreds of MHz |
| FPU | No | No | Single-precision (variant) | Single or double (variant) | Optional (F/D extensions) |
| Cache | No | No | Usually no | Optional I/D caches | Depends on implementation |
| TCM | No | No | No | Optional | Depends |
| MPU | No | Optional (M0+) | Optional | Optional | PMP (physical memory protection) |
| Typical flash | 4–256 KB | 8 KB–512 KB | 128 KB–2 MB | 512 KB–several MB | Varies |
| Typical robotics role | Simple sensor node | Low-cost peripheral controller | Motor control, sensor fusion | High-rate control, DSP, vision pre-processing | Emerging general-purpose control and edge processing |

Numbers are typical orders of magnitude, not guarantees. Specific parts vary widely. Confirm details on the target part's datasheet.

---

### Robotics-Focused Design Patterns

#### Partitioning Memory for a Motor-Control MCU

| Region | Content | Placement Rationale |
| --- | --- | --- |
| ITCM / RAM function region | Field-oriented control (FOC) inner loop, ADC ISR | Deterministic timing, immune to flash stalls |
| DTCM | Loop state, PI controller integrators, coefficients | Zero-wait access, no cache effects |
| Main SRAM | Communication buffers, logs, RTOS heap | Larger capacity, tolerates jitter |
| Non-cacheable SRAM | DMA buffers for ADC, SPI, Ethernet descriptors | Avoids cache-coherency bugs |
| Backup SRAM / retained region | Fault records, reset-cause history, odometry snapshot | Survives resets |
| Flash sectors (dedicated) | Calibration data (motor parameters, encoder offsets) | Isolated from code updates and wear-managed |

#### Worst-Case Timing Budget for a Control Loop

For a control loop at frequency $f_s$, the total worst-case execution time must fit inside the period with margin:

$$T_{\text{ISR,WCET}} + T_{\text{preempt}} + T_{\text{jitter}} \le \alpha \cdot \frac{1}{f_s}$$

where $T_{\text{ISR,WCET}}$ is the worst-case execution time of the loop body, $T_{\text{preempt}}$ is the worst-case delay from higher-priority interrupts, $T_{\text{jitter}}$ covers wait-state, cache, and arbitration variation, and $\alpha < 1$ is a margin factor chosen by the team (for example, 0.7). For $f_s = 20$ kHz, the period is 50 µs. If the budget factor is $\alpha = 0.7$, the total budget is 35 µs.

Measure WCET on the target using GPIO toggling with a logic analyzer, the DWT cycle counter (available on Cortex-M3/M4/M7 parts that implement it), or trace hardware. Measured values from test runs give observed maxima, which are lower bounds on true worst-case values unless supported by analysis.

**Example**

```c
#include <stdint.h>

/* DWT cycle counter access (Cortex-M3/M4/M7 where implemented). */
#define DEMCR       (*(volatile uint32_t *)0xE000EDFCu)
#define DWT_CTRL    (*(volatile uint32_t *)0xE0001000u)
#define DWT_CYCCNT  (*(volatile uint32_t *)0xE0001004u)

static inline void cyccnt_enable(void)
{
    DEMCR    |= (1u << 24);   /* TRCENA */
    DWT_CYCCNT = 0u;
    DWT_CTRL |= 1u;           /* CYCCNTENA */
}

volatile uint32_t g_isr_cycles_max;

void ADC_IRQHandler(void)
{
    uint32_t t0 = DWT_CYCCNT;
    /* ... control-loop body ... */
    uint32_t dt = DWT_CYCCNT - t0;   /* unsigned subtraction handles wraparound */
    if (dt > g_isr_cycles_max) { g_isr_cycles_max = dt; }
}
```

**Output**

Illustrative result at a 168 MHz core clock:

```text
g_isr_cycles_max = 5460  ->  5460 / 168e6 = 32.5 us
```

That result would fit the 35 µs budget above with little headroom. If the design later adds features, it would need optimization, a faster clock, or a lower control rate.

#### Watchdogs and Memory Integrity

- **Independent watchdog** (clocked from a separate low-speed oscillator) resets the MCU if firmware stops servicing it. Service it from a supervisor that checks the health of all critical tasks, not from a timer ISR that keeps running while the main logic is dead.
- **CRC checks** over flash at startup and periodically detect corruption. Many MCUs include a CRC peripheral.
- **RAM tests** at startup (march tests) and run-time checks are required by some safety standards (for example, IEC 61508 and IEC 60730 provide guidance for self-test routines) [Unverified for specific product certification; confirm applicable standard and clause].
- **ECC** on flash and SRAM, where available, corrects single-bit errors and detects double-bit errors. Handle ECC error interrupts explicitly.

---

### Common Pitfalls

- **Forgetting `volatile`** on ISR-shared flags or memory-mapped registers, so the compiler caches the value in a register and the loop never sees the update.
- **Assuming `volatile` gives atomicity or ordering,** which it does not.
- **Read-modify-write races** on shared peripheral registers between ISR and main code.
- **Stack overflow** from large local arrays, deep call chains, `printf`-family functions, or ISR nesting. Stack sizes are often underestimated.
- **Heap exhaustion or fragmentation** in long-running robot firmware.
- **Peripheral clock not enabled,** so register writes are silently ignored or bus-fault.
- **Raising clock speed without adjusting flash wait states.**
- **DMA with cached memory,** yielding stale data.
- **DMA buffer on the stack** or in a region the DMA cannot reach.
- **Unaligned or packed-struct access** causing faults or slow accesses, especially on Cortex-M0/M0+.
- **Misaligned or missing vector table** after relocation (wrong `VTOR` or alignment).
- **Flash write while executing from flash** on single-bank devices, causing stalls or a fault.
- **Writing configuration to flash on every change,** wearing out sectors.
- **Power loss during flash update** with no recovery path.
- **Uninitialized variables assumed to be zero** in code that bypasses the standard startup routine or places data in `.noinit`.
- **Endianness assumptions** in protocol parsing.
- **Ignoring errata.** Silicon errata frequently document memory-related quirks (DMA, flash, cache), so review them for the exact silicon revision.
- **Treating measured timing as worst-case.** Test runs rarely hit the worst path.
- **Unhandled fault exceptions,** where a `while(1)` in the HardFault handler leaves actuators in an unsafe state.

---

**Key Points**

- An MCU integrates a core, memory, bus fabric, clocking/reset logic, and memory-mapped peripherals. Most firmware bugs trace back to how these pieces interact.
- Modified Harvard designs (most Cortex-M and many RISC-V MCUs) have a single address map but separate instruction and data paths, and pure Harvard parts (AVR) need special access for constants in flash.
- Flash is erased by sector, programmed by word or line, and has limited endurance. Design settings storage, logging, and firmware updates around those constraints.
- SRAM may be split into banks, TCM, backup, and peripheral-specific regions with different access rules. Place critical code and data in the fastest deterministic memory, and place DMA buffers where the DMA can reach them and coherency is managed.
- The linker script and startup code turn source code into a running memory image: `.text` and `.rodata` live in flash, `.data` is copied from flash to RAM, `.bss` is zeroed, and the stack and heap share the remaining RAM.
- Prefer static allocation or fixed-block pools in real-time and safety-relevant firmware, size stacks using static analysis plus measured high-water marks, and protect stack boundaries with the MPU or guard patterns.
- Peripheral registers are accessed through `volatile` pointers. `volatile` prevents compiler optimizations but does not provide atomicity, ordering, or cache coherency.
- Use the MPU, fault handlers, watchdogs, CRC/ECC, and safe-state policies to make memory faults detectable and non-hazardous.
- A robust bootloader design uses image slots, integrity and signature checks, confirmation of new images, and rollback, so power loss during an update never leaves the robot unbootable.
- Always verify specifics (addresses, wait states, endurance, DMA connectivity, errata) against the datasheet, reference manual, and errata sheet for the exact part and silicon revision.

**Conclusion**

Microcontroller architecture and memory organization determine what a robot's low-level firmware can do, how predictably it behaves, and how it fails. A core with modified Harvard buses, tiered memories, a bus matrix shared by the CPU and DMA, and memory-mapped peripherals gives designers speed and flexibility, but it also creates the hazards that embedded engineers manage every day: wait-state jitter, cache coherency, stack and heap exhaustion, flash wear, misaligned accesses, and unsafe fault behavior. Engineers who can read a memory map, write a correct linker script and startup routine, budget stack and timing, and choose the right memory region for each piece of code and data build firmware that is deterministic, maintainable, and safe to update in the field.

**Related Topics**

- Arm Cortex-M architecture: exception model, NVIC, SysTick, and low-power modes
- RISC-V embedded profiles and physical memory protection (PMP)
- Linker scripts, startup files, and the C runtime (`newlib`, `picolibc`)
- CMSIS, SVD files, and hardware abstraction layers (HAL/LL/register-level access)
- Real-time operating systems: task stacks, static allocation, and MPU-based isolation (FreeRTOS, Zephyr)
- DMA engines, double-buffering, and cache maintenance
- Interrupt design, priority assignment, and latency analysis
- Timers, PWM, and ADC synchronization for motor control
- Bootloaders, MCUboot, secure boot, and OTA firmware updates
- Non-volatile data management: flash wear leveling and journaling file systems (LittleFS)
- Memory safety in embedded C/C++/Rust: MISRA C, CERT C, embedded Rust ownership model
- Static analysis for stack usage and worst-case execution time (WCET)
- Watchdogs, functional safety self-tests, and standards (IEC 61508, ISO 13849, IEC 60730)
- Debugging and tracing: SWD/JTAG, ETM/ITM, SWO, and hard fault analysis
- Communication peripherals and fieldbuses: UART, SPI, I2C, CAN/CAN-FD, EtherCAT
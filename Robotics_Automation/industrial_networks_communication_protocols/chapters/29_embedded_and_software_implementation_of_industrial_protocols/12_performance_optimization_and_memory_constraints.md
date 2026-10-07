## Performance Optimization and Memory Constraints


Industrial protocol stacks (Modbus RTU/TCP, CANopen, EtherNet/IP, PROFINET, EtherCAT SubDevices, OPC UA, MQTT) often run on microcontrollers with tens to a few hundred KiB of RAM and a few hundred KiB to a few MiB of flash. They must still meet deterministic timing: bounded latency, low jitter, and no allocation failures over years of uptime. This reference covers memory architecture, budgeting, buffer management, CPU and latency optimization, protocol stack tuning, and measurement.

> Behavior described here depends on the toolchain version, MCU family, RTOS, and protocol stack version. Treat numeric values as starting points and verify them on target hardware.

---

### Scope and Goals

Optimization for embedded industrial protocols targets four resources at once:

| Resource | Typical constraint | Failure symptom |
| --- | --- | --- |
| Flash (code + constants) | Image must fit with room for OTA/dual-bank | Link failure, no firmware update space |
| RAM (static + stacks + buffers) | Fixed SRAM, often several non-equivalent banks | Hard fault, corrupted frames, watchdog resets |
| CPU cycles | Cycle-time and ISR deadlines | Missed cycles, jitter, dropped frames |
| Determinism | Bounded worst-case execution time (WCET) | Intermittent timeouts under load |

**Key Points**

- Optimize for worst-case behavior, not average throughput. A control loop fails on its slowest cycle.
- Measure first (map files, stack high-water marks, cycle counters), then optimize.
- Prefer static allocation, bounded queues, and fixed-size pools to heap allocation in long-running devices.
- Trade flash, RAM, and CPU against each other deliberately. For example, a CRC lookup table spends flash to save cycles.

---

### Resource Classes and Target Platforms

RFC 7228 defines classes of constrained devices (informally, Class 0 is far below 10 KiB RAM and 100 KiB flash; Class 1 is roughly 10 KiB RAM and 100 KiB flash; Class 2 is roughly 50 KiB RAM and 250 KiB flash). Industrial devices span a wider range:

| Platform tier | Example cores | Typical RAM | Typical protocol workloads |
| --- | --- | --- | --- |
| Ultra-constrained | Cortex-M0/M0+, 8/16-bit MCUs | 2–32 KiB | Modbus RTU, simple CAN, IO-Link devices |
| Mid-range | Cortex-M3/M4 | 32–256 KiB | CANopen, Modbus TCP, lwIP, MQTT, EtherCAT SubDevice host MCU |
| High-end MCU | Cortex-M7, dual-core | 256 KiB–2 MiB | PROFINET RT, EtherNet/IP, TLS, OPC UA (reduced profile) |
| Application class | Cortex-A with Linux/RTOS | MiB–GiB | Full OPC UA servers, gateways, multi-protocol stacks |

Architectural features that change optimization choices:

- **Unaligned access:** Cortex-M0/M0+ fault on unaligned word access. Cortex-M3 and later generally permit unaligned `LDR`/`STR` but not multi-word loads and stores such as `LDM`/`LDRD`. This depends on configuration, so verify it in the core's technical reference manual.
- **FPU and DSP:** Often absent on M0/M3. Avoid floating point in protocol paths.
- **Caches:** Cortex-M7 has optional L1 caches, which creates DMA coherency obligations.
- **Multiple SRAM banks:** Some parts have tightly coupled memory (TCM) that is fast but not DMA-accessible from every master. This is device-specific; check the reference manual.

---

### Memory Architecture of a Protocol Stack

An embedded image is divided into sections. Flash holds `.text` (code), `.rodata` (constants), and the load image of `.data`. RAM holds initialized `.data`, zero-initialized `.bss`, the heap, and stacks.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 430" width="640" height="430" role="img">
<title>Illustrative 128 KiB SRAM Budget (svg_diagram)</title>
<rect x="0" y="0" width="640" height="430" fill="#ffffff" />
<text x="20" y="28" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Illustrative 128 KiB SRAM Budget (svg_diagram)</text>
<rect x="60" y="50" width="200" height="5" fill="#b0413e" stroke="#333333" />
<rect x="60" y="55" width="200" height="45" fill="#e8e8e8" stroke="#333333" stroke-dasharray="4 3" />
<rect x="60" y="100" width="200" height="20" fill="#c9b6e4" stroke="#333333" />
<rect x="60" y="120" width="200" height="60" fill="#9ec5e8" stroke="#333333" />
<rect x="60" y="180" width="200" height="80" fill="#a8d5a2" stroke="#333333" />
<rect x="60" y="260" width="200" height="60" fill="#f2d68a" stroke="#333333" />
<rect x="60" y="320" width="200" height="40" fill="#f4b183" stroke="#333333" />
<rect x="60" y="360" width="200" height="10" fill="#d9d9d9" stroke="#333333" />
<text x="275" y="55" font-family="sans-serif" font-size="12" fill="#111111">ISR / main stack (MSP): 2 KiB</text>
<text x="275" y="82" font-family="sans-serif" font-size="12" fill="#111111">Unallocated safety margin: 18 KiB</text>
<text x="275" y="114" font-family="sans-serif" font-size="12" fill="#111111">RTOS kernel objects / small heap: 8 KiB</text>
<text x="275" y="154" font-family="sans-serif" font-size="12" fill="#111111">RTOS task stacks: 24 KiB</text>
<text x="275" y="224" font-family="sans-serif" font-size="12" fill="#111111">TCP/IP stack (pbuf pools, PCBs, heap): 32 KiB</text>
<text x="275" y="294" font-family="sans-serif" font-size="12" fill="#111111">Frame pools and DMA buffers: 24 KiB</text>
<text x="275" y="344" font-family="sans-serif" font-size="12" fill="#111111">.bss (register map, state machines): 16 KiB</text>
<text x="275" y="368" font-family="sans-serif" font-size="12" fill="#111111">.data (initialized globals): 4 KiB</text>
<text x="60" y="44" font-family="sans-serif" font-size="11" fill="#555555">high address</text>
<text x="60" y="388" font-family="sans-serif" font-size="11" fill="#555555">low address</text>
<text x="20" y="415" font-family="sans-serif" font-size="11" fill="#555555">Sizes are example values. Real budgets come from map files and stack analysis.</text>
</svg>

**RAM budget equation**

$$M_{RAM} = M_{data} + M_{bss} + M_{heap} + M_{MSP} + \sum_{i=1}^{n} S_i + M_{margin}$$

where $S_i$ is the stack size of task $i$ and $M_{margin}$ is reserved headroom. A budget with zero margin is a defect, because worst-case stack depth, interrupt nesting, and pool exhaustion rarely coincide with your test conditions.

**Where RAM goes in a typical protocol device**

| Consumer | Notes |
| --- | --- |
| Rx/Tx frame buffers | Sized to the protocol's maximum frame, multiplied by queue depth |
| Process image / register map | Modbus holding registers, CANopen object dictionary RAM, EtherCAT process data |
| Connection state | TCP PCBs, OPC UA sessions and subscriptions, MQTT session state |
| Stacks | One per RTOS task plus the interrupt stack |
| Crypto / TLS | Often the largest transient consumer during handshakes |
| Logging and diagnostics | Easy to over-provision, so cap it explicitly |

---

### Memory Budgeting and Measurement

#### Static Footprint with Toolchain Output

**Example**

```bash
arm-none-eabi-gcc ... -Wl,-Map=firmware.map -Wl,--print-memory-usage
arm-none-eabi-size firmware.elf
arm-none-eabi-nm --size-sort --print-size --radix=d firmware.elf | tail -n 25
```

**Output** (illustrative)



```
   text    data     bss     dec     hex filename
  96412    1184   38920  136516   21544 firmware.elf
```

- Flash usage ≈ `text` + `data` = 97,596 bytes (the `.data` load image lives in flash).
- Static RAM usage ≈ `data` + `bss` = 40,104 bytes, excluding heap and stacks that the linker reserves separately.

#### Stack Depth

Stack requirement for a task:

$$S_{task} \ge S_{call\ chain} + S_{ISR\ nesting} + S_{context\ save}$$

Techniques:

- Compile with `-fstack-usage` to emit per-function `.su` files, and `-Wstack-usage=<bytes>` to warn on large frames.
- Call-graph tools combine `.su` data with the call graph for worst-case depth. Recursion and function pointers make static analysis incomplete, so MISRA C:2012 Rule 17.2 forbids recursion.
- Use run-time high-water marks (stack painting) to confirm.

**Example: stack painting for the main/interrupt stack**

```c
#include <stdint.h>
#include <stddef.h>

#define STACK_FILL_PATTERN 0xCAFEBABEU

extern uint32_t _sstack[];  /* lowest address of the stack region (linker symbol) */
extern uint32_t _estack[];  /* top of the stack region (initial MSP) */

/* Call from startup code before main(), while little of the stack is in use.
   Fill only the unused region below the current stack pointer. */
void stack_paint(void)
{
    uint32_t *p = _sstack;
    uint32_t *sp = (uint32_t *)__builtin_frame_address(0);
    while (p < sp) { *p++ = STACK_FILL_PATTERN; }
}

/* Returns bytes never touched, which is the minimum margin observed so far. */
size_t main_stack_unused_bytes(void)
{
    const uint32_t *p = _sstack;
    while (p < _estack && *p == STACK_FILL_PATTERN) { p++; }
    return (size_t)((const uint8_t *)p - (const uint8_t *)_sstack);
}
```

For FreeRTOS tasks, `uxTaskGetStackHighWaterMark()` returns the minimum free stack space ever observed, measured in stack words rather than bytes.

#### Linker-Level Guards



```
MEMORY
{
  FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 512K
  SRAM  (rwx) : ORIGIN = 0x20000000, LENGTH = 128K
}

_Min_Stack_Size = 0x800;

/* Fail the link if heap + stack reservations overrun RAM */
._user_heap_stack (NOLOAD) :
{
  . = ALIGN(8);
  PROVIDE(end = .);
  . = . + _Min_Heap_Size;
  . = . + _Min_Stack_Size;
  . = ALIGN(8);
} > SRAM
```

Making the linker fail on overflow turns a field failure into a build failure.

---

### Static Allocation and Memory Pools

#### Why Avoid the General Heap

| Problem | Effect on industrial devices |
| --- | --- |
| Fragmentation | `malloc` can fail even when total free memory is sufficient, after long uptime |
| Non-deterministic allocation time | Allocation latency varies, which harms jitter-sensitive paths |
| Hard-to-test failure paths | `NULL` returns on rare allocation failure are seldom exercised |
| Standards guidance | MISRA C:2012 Rule 21.3 prohibits `<stdlib.h>` allocation functions, and functional-safety practice generally discourages dynamic allocation |

#### Fixed-Block Pool

A pool pre-allocates N equally sized blocks. Allocation and free are O(1), fragmentation cannot occur, and exhaustion is an explicit, testable condition.

**Example**

```c
#include <stdint.h>
#include <stddef.h>
#include <stdbool.h>
#include "cmsis_compiler.h"   /* __get_PRIMASK, __disable_irq, __set_PRIMASK */

#define FRAME_POOL_BLOCKS  8U
#define FRAME_BLOCK_SIZE   260U   /* Modbus TCP maximum ADU length */

typedef struct {
    uint8_t  data[FRAME_BLOCK_SIZE];
    uint16_t len;
} frame_t;

static frame_t  s_blocks[FRAME_POOL_BLOCKS];
static frame_t *s_free[FRAME_POOL_BLOCKS];
static uint8_t  s_free_count;

void frame_pool_init(void)
{
    for (uint8_t i = 0; i < FRAME_POOL_BLOCKS; i++) {
        s_free[i] = &s_blocks[i];
    }
    s_free_count = FRAME_POOL_BLOCKS;
}

frame_t *frame_alloc(void)           /* safe from thread and ISR context */
{
    frame_t *f = NULL;
    uint32_t primask = __get_PRIMASK();
    __disable_irq();
    if (s_free_count > 0U) {
        f = s_free[--s_free_count];
        f->len = 0U;
    }
    __set_PRIMASK(primask);
    return f;                        /* NULL means pool exhausted: count it and drop */
}

void frame_free(frame_t *f)
{
    uint32_t primask = __get_PRIMASK();
    __disable_irq();
    if (s_free_count < FRAME_POOL_BLOCKS) {   /* basic overflow/double-free guard */
        s_free[s_free_count++] = f;
    }
    __set_PRIMASK(primask);
}
```

**Key Points**

- Always handle pool exhaustion explicitly, for example by incrementing a diagnostic counter and dropping the frame.
- Critical sections must be short, since interrupt masking adds to worst-case interrupt latency.
- Size pools from worst-case bursts, not averages. Expose a high-water counter to validate sizing in the field.

---

### Buffer Strategies

#### Single-Producer/Single-Consumer Ring Buffer

A ring buffer decouples an interrupt or DMA producer from a task consumer without locks, provided exactly one producer and one consumer exist and indices are updated in the correct order.

```c
#include <stdint.h>
#include <stdbool.h>

#define RB_SIZE 256U                      /* must be a power of two */
#define RB_MASK (RB_SIZE - 1U)

typedef struct {
    volatile uint16_t head;               /* written by producer only */
    volatile uint16_t tail;               /* written by consumer only */
    uint8_t buf[RB_SIZE];
} ringbuf_t;

static inline bool rb_put(ringbuf_t *rb, uint8_t b)
{
    uint16_t next = (uint16_t)((rb->head + 1U) & RB_MASK);
    if (next == rb->tail) { return false; }           /* full */
    rb->buf[rb->head] = b;
    rb->head = next;                                  /* publish after data write */
    return true;
}

static inline bool rb_get(ringbuf_t *rb, uint8_t *b)
{
    if (rb->tail == rb->head) { return false; }       /* empty */
    *b = rb->buf[rb->tail];
    rb->tail = (uint16_t)((rb->tail + 1U) & RB_MASK);
    return true;
}
```

- A power-of-two size replaces a modulo (division) with a bit mask.
- On single-core Cortex-M, `volatile` indices are generally adequate for SPSC use. On multi-core or weakly ordered systems, add memory barriers (for example `__DMB()`) or use C11 atomics.

#### DMA-Assisted Reception

Direct Memory Access (DMA) lets a peripheral move data to RAM without CPU involvement, so the CPU handles one event per frame instead of one interrupt per byte. Common patterns:

| Pattern | Use case | Notes |
| --- | --- | --- |
| UART DMA + idle-line event | Modbus RTU, serial protocols | Idle-line detection fires after roughly one character time of silence |
| Circular DMA + half/full-transfer callbacks | Continuous streams | Process one half while DMA fills the other |
| Ethernet MAC descriptor rings | Ethernet-based protocols | Descriptor count and buffer size dominate RAM cost |
| CAN mailboxes / FIFOs | CAN, CANopen | Hardware filters reduce CPU load from irrelevant IDs |

**Example (STM32 HAL; API names are vendor-specific)**

```c
#define RX_DMA_BUF_LEN 256U
static uint8_t s_rx_dma_buf[RX_DMA_BUF_LEN];

void modbus_uart_start(UART_HandleTypeDef *huart)
{
    HAL_UARTEx_ReceiveToIdle_DMA(huart, s_rx_dma_buf, RX_DMA_BUF_LEN);
}

void HAL_UARTEx_RxEventCallback(UART_HandleTypeDef *huart, uint16_t size)
{
    /* Idle-line fired: 'size' bytes are available.
       Modbus RTU needs a 3.5-character silence to delimit frames, and
       idle-line detection is only about 1 character time, so restart
       a hardware timer here and finalize the frame when it expires. */
    modbus_rx_notify_from_isr(s_rx_dma_buf, size);
}
```

#### Modbus RTU Frame Timing

Modbus RTU characters are normally 11 bits (start, 8 data, parity, stop). For baud rates up to 19,200:

$$t_{char} = \frac{11}{B}, \qquad t_{3.5} = 3.5\,t_{char}$$

Above 19,200 baud, the specification fixes the inter-character timeout at 750 µs and the inter-frame delay at 1.75 ms. The 3.5-character gap exists so that a hardware timer, not software polling, can delimit frames.

#### Zero-Copy Processing

Zero-copy means passing pointers or offsets instead of duplicating payloads between layers. In an Ethernet stack this appears as `pbuf` chains or descriptor-owned buffers. In serial stacks it appears as in-place request-to-response transformation.

**Example: in-place Modbus "Read Holding Registers" (function 0x03)**

```c
#include <stdint.h>
#include <stddef.h>

static inline uint16_t rd_be16(const uint8_t *p) { return (uint16_t)(((uint16_t)p[0] \<\< 8) | p[1]); }
static inline void     wr_be16(uint8_t *p, uint16_t v) { p[0] = (uint8_t)(v \>\> 8); p[1] = (uint8_t)v; }

static size_t mb_exception(uint8_t *pdu, uint8_t fc, uint8_t code)
{
    pdu[0] = (uint8_t)(fc | 0x80U);
    pdu[1] = code;
    return 2U;
}

/* pdu points to function code + data; buffer must hold at least 253 bytes.
   Returns the response PDU length, reusing the request buffer. */
size_t mb_read_holding(uint8_t *pdu, size_t pdu_len,
                       const uint16_t *regs, uint16_t nregs)
{
    if (pdu_len != 5U) { return mb_exception(pdu, 0x03U, 0x03U); }

    uint16_t addr = rd_be16(&pdu[1]);        /* read request fields first... */
    uint16_t qty  = rd_be16(&pdu[3]);

    if (qty < 1U || qty > 125U)              { return mb_exception(pdu, 0x03U, 0x03U); }
    if ((uint32_t)addr + qty > nregs)        { return mb_exception(pdu, 0x03U, 0x02U); }

    pdu[1] = (uint8_t)(qty * 2U);            /* ...then overwrite them with the response */
    for (uint16_t i = 0; i < qty; i++) {
        wr_be16(&pdu[2U + 2U * i], regs[addr + i]);
    }
    return 2U + (size_t)qty * 2U;
}
```

The 125-register limit follows from the 256-byte RTU ADU limit: 1 (address) + 1 (function) + 1 (byte count) + 250 (data) + 2 (CRC) = 255 bytes.

---

### Data Representation: Alignment, Endianness, and Packing

| Issue | Hazard | Mitigation |
| --- | --- | --- |
| Endianness | Modbus is big-endian on the wire, while most MCUs are little-endian | Use explicit `rd_be16`/`wr_be16` helpers, or `__REV`/`__REV16` byte-swap intrinsics on ARM |
| Unaligned access | Faults on some cores, slower on others | Access wire data bytewise or with `memcpy`, never by casting a `uint8_t *` to `uint32_t *` |
| `__attribute__((packed))` structs | Compilers may emit byte-wise access, and taking the address of a packed member can yield an unaligned pointer | Prefer explicit serialize/deserialize functions |
| Strict aliasing | Pointer casts between types can invoke undefined behavior | Use `memcpy` (compilers optimize small fixed-size copies) or unions per your coding standard |
| Bit-fields | Layout is implementation-defined | Use masks and shifts for wire formats |

**Example: bit-packed coils (Modbus packs coil 0 as the least significant bit of the first data byte)**

```c
#define COIL_COUNT 256U
static uint8_t s_coils[(COIL_COUNT + 7U) / 8U];   /* 32 bytes instead of 256 */

static inline bool coil_get(uint16_t i) { return ((s_coils[i >> 3] >> (i & 7U)) & 1U) != 0U; }
static inline void coil_set(uint16_t i, bool v)
{
    if (v) { s_coils[i >> 3] |= (uint8_t)(1U \<\< (i & 7U)); }
    else   { s_coils[i \>\> 3] &= (uint8_t)~(1U << (i & 7U)); }
}
```

---

### Flash (Code Size) Optimization

| Technique | Mechanism | Trade-off |
| --- | --- | --- |
| `-Os` | Optimize for size | Can be slower than `-O2`; measure per module |
| `-ffunction-sections -fdata-sections` with `-Wl,--gc-sections` | Linker discards unreferenced functions and data | Requires disciplined use of `KEEP()` for vectors and registered handlers |
| Link-time optimization (`-flto`) | Cross-module inlining and dead-code removal | Longer builds, harder debugging; behavior varies by compiler version |
| `--specs=nano.specs` (newlib-nano) | Smaller C library | `printf` float support must be enabled explicitly, with a flash cost |
| Avoid `printf`/`sprintf` in protocol paths | Formatting code is large | Use small hand-written hex/decimal formatters |
| `const` data in flash | Keeps tables and dictionaries out of RAM | Verify that the section placement is `.rodata`, not `.data` |
| Compile-time stack configuration | Disable unused protocol features (function codes, object types, services) | Needs a configuration header with a documented feature matrix |
| Table-driven dispatch | Replaces large `switch` chains with arrays of handlers | Table consumes flash, but indirect calls hurt static analysis |

**Key Points**

- A stack feature that is compiled in but never used still consumes flash and may allocate RAM.
- Prefer one configuration header that selects features, so size changes are reviewable.
- Leave flash for firmware update: a dual-bank scheme needs roughly half of flash, while a single-bank scheme needs a staging area or a bootloader that can recover.

---

### CPU and Latency Optimization

#### CRC Computation: A Flash/Cycle Trade-off

Modbus RTU uses CRC-16/MODBUS (reflected polynomial `0xA001`, initial value `0xFFFF`), transmitted low byte first. The standard check value for the ASCII string `"123456789"` is `0x4B37`.

| Implementation | Flash for table | Work per byte |
| --- | --- | --- |
| Bitwise | 0 bytes | 8 shift/XOR iterations |
| Nibble table | 32 bytes (16 × 2) | 2 lookups |
| Byte table | 512 bytes (256 × 2) | 1 lookup |

**Example**

```c
#include <stdint.h>
#include <stddef.h>

/* Bitwise: smallest, slowest */
uint16_t crc16_modbus_bitwise(const uint8_t *p, size_t n)
{
    uint16_t crc = 0xFFFFU;
    while (n--) {
        crc ^= *p++;
        for (uint8_t i = 0; i < 8U; i++) {
            crc = (crc & 1U) ? (uint16_t)((crc >> 1) ^ 0xA001U) : (uint16_t)(crc >> 1);
        }
    }
    return crc;
}

/* Nibble table: good balance for small MCUs */
static const uint16_t k_crc_nibble[16] = {
    0x0000, 0xCC01, 0xD801, 0x1400, 0xF001, 0x3C00, 0x2800, 0xE401,
    0xA001, 0x6C00, 0x7800, 0xB401, 0x5000, 0x9C01, 0x8801, 0x4400
};

uint16_t crc16_modbus_nibble(const uint8_t *p, size_t n)
{
    uint16_t crc = 0xFFFFU;
    while (n--) {
        crc ^= *p++;
        crc = (uint16_t)((crc >> 4) ^ k_crc_nibble[crc & 0x0FU]);
        crc = (uint16_t)((crc >> 4) ^ k_crc_nibble[crc & 0x0FU]);
    }
    return crc;
}
```

Some MCUs include a hardware CRC peripheral, but its polynomial and bit-order support varies. Check that it can produce the reflected CRC-16 variant before relying on it.

#### Interrupt Design: Top Half / Bottom Half

An Interrupt Service Routine (ISR) is code the hardware invokes asynchronously on an event. Keep ISRs short and defer work to a task:

1. **Top half (ISR):** acknowledge the hardware, record timestamp or length, move the buffer pointer into a queue or notification.
2. **Bottom half (task):** parse, validate, run application logic, and build the response.

```c
void UART_IRQHandler_frame_complete(void)
{
    BaseType_t woken = pdFALSE;
    /* ... capture frame length, switch DMA buffer ... */
    vTaskNotifyGiveFromISR(s_modbus_task, &woken);
    portYIELD_FROM_ISR(woken);
}
```

Cortex-M3/M4 interrupt entry takes on the order of a dozen cycles with zero-wait-state memory. Flash wait states, bus contention with DMA, and long critical sections elsewhere can add to this, so measure the worst case instead of relying on the datasheet figure.

#### Cache and DMA Coherency (Cortex-M7 and Cortex-A)

When data caches are enabled, the CPU and DMA can see different data:

- **Before DMA reads memory the CPU wrote (transmit):** clean the cache lines (`SCB_CleanDCache_by_Addr`).
- **Before the CPU reads memory DMA wrote (receive):** invalidate the cache lines (`SCB_InvalidateDCache_by_Addr`).
- Align buffers to the cache line size (32 bytes on Cortex-M7) and size them as a multiple of it, so that invalidation does not discard neighboring data.
- Alternatively, place DMA buffers in a region configured non-cacheable through the Memory Protection Unit (MPU).

```c
__attribute__((section(".dma_buffers"), aligned(32)))
static uint8_t s_eth_rx_buf[4][1536];
```

#### Other CPU-Level Techniques

- Replace division and modulo with shifts and masks (power-of-two sizes).
- Use integer fixed-point arithmetic instead of floating point on cores without an FPU.
- Keep hot functions and ISR vectors in the fastest memory, for example by placing them in TCM or RAM-executed sections where the device supports it.
- Avoid long `memcpy` in time-critical paths; use DMA-to-DMA transfers or zero-copy design.
- Use hardware filters (CAN acceptance filters, Ethernet MAC address and multicast filters) to cut unnecessary interrupts.

---

### Timing Budgets and Determinism

#### Cycle-Time Budget

For a cyclic exchange (for example a 1 ms process-data cycle):

$$t_{cycle} \ge t_{rx} + t_{isr} + t_{proc} + t_{tx} + t_{jitter}$$

Illustrative budget for a 1 ms cycle (values are example targets, not measurements):

| Phase | Budget |
| --- | --- |
| Receive and DMA completion | 100 µs |
| ISR and notification | 10 µs |
| Parse and validate | 60 µs |
| Application logic | 500 µs |
| Response build and transmit start | 80 µs |
| Jitter and margin | 250 µs |

#### Wire Time

For Ethernet at line rate $R$, one frame of $N_{frame}$ bytes (including the 4-byte FCS) occupies the wire for:

$$t_{wire} = \frac{8\,(N_{frame} + 8 + 12)}{R}$$

where 8 bytes are preamble and start-of-frame delimiter and 12 bytes are the inter-frame gap. For a minimum 64-byte frame at $R = 100\ \text{Mbit/s}$:

$$t_{wire} = \frac{8 \times 84}{10^{8}} = 6.72\ \mu s$$

#### Modbus RTU Transaction Time

Reading 10 holding registers at 9600 baud with 11-bit characters:

- Request: 8 bytes. Response: 1 + 1 + 1 + 20 + 2 = 25 bytes. Total 33 characters.
- Character time: $11 / 9600 \approx 1.146$ ms. Data time: $33 \times 1.146 \approx 37.8$ ms.
- Inter-frame gap: $t_{3.5} \approx 4.01$ ms, applied before the request and before the response, giving about 8 ms.
- Total ≈ 46 ms, excluding slave turnaround time.

This shows that the serial line, not firmware speed, often dominates latency in Modbus RTU. Optimization then means batching registers into fewer transactions and raising the baud rate where the physical layer allows.

#### Schedulability

For $n$ periodic tasks under rate-monotonic scheduling with computation times $C_i$ and periods $T_i$, a sufficient (not necessary) utilization bound is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

For $n = 3$ the bound is about 0.78, and it approaches $\ln 2 \approx 0.693$ as $n$ grows. $C_i$ must be the worst-case execution time, including interrupt preemption and blocking on shared resources. Failing the test does not prove infeasibility, but it signals that exact response-time analysis is required.

**Determinism Checklist**

- Bounded loops and no unbounded retries in the cyclic path.
- No blocking calls with infinite timeouts in protocol tasks.
- Priority assignment documented, with priority inversion addressed (priority inheritance mutexes).
- Logging, flash writes, and diagnostics moved to lower-priority tasks or deferred.
- Flash erase and write operations scheduled so they cannot stall instruction fetch on single-bank devices during critical cycles.

---

### Protocol Stack Tuning

#### Data Path Overview

```mermaid
flowchart LR
    W[Wire / Bus] --> P[PHY or Transceiver]
    P --> M[MAC / UART / CAN Controller]
    M -->|DMA| B[(Frame Pool or Descriptor Ring)]
    M -->|IRQ| I[ISR Top Half]
    I -->|notify or queue| T[Protocol Task]
    B --> T
    T --> D[Frame Parser and Dispatcher]
    D --> A[Application / Process Image]
    A --> R[Response Builder]
    R -->|DMA| M
```

#### lwIP Configuration (Ethernet-Based Protocols)

lwIP is a widely used embedded TCP/IP stack. The options below control its RAM footprint. Values are starting points that depend on connection count and traffic [Inference]; validate with lwIP statistics (`LWIP_STATS`) during development.

```c
/* lwipopts.h (excerpt) */
#define MEM_ALIGNMENT            4
#define MEM_SIZE                 (16 * 1024)   /* lwIP heap: used for outgoing pbufs and misc */
#define MEMP_MEM_MALLOC          0             /* use fixed pools instead of the heap */

#define MEMP_NUM_PBUF            16
#define PBUF_POOL_SIZE           16
#define PBUF_POOL_BUFSIZE        LWIP_MEM_ALIGN_SIZE(TCP_MSS + 40 + PBUF_LINK_ENCAPSULATION_HLEN + PBUF_LINK_HLEN)

#define MEMP_NUM_TCP_PCB         4             /* simultaneous client connections */
#define MEMP_NUM_TCP_PCB_LISTEN  2
#define MEMP_NUM_TCP_SEG         16

#define TCP_MSS                  536           /* small ADUs (Modbus TCP <= 260 bytes) do not need 1460 */
#define TCP_SND_BUF              (4 * TCP_MSS)
#define TCP_WND                  (4 * TCP_MSS)

#define LWIP_STATS               0             /* enable during tuning, disable in production if size matters */
```

Offload where hardware supports it: if the MAC computes IP/TCP/UDP checksums, disable the matching software checks (`CHECKSUM_GEN_*`, `CHECKSUM_CHECK_*`) to save cycles.

#### TCP Latency for Request/Response Protocols

Modbus TCP and similar request/response protocols send small segments. Interactions between Nagle's algorithm on the sender and delayed acknowledgments on the receiver can add tens of milliseconds of latency. The exact delay depends on the stack implementations on both ends. Mitigations:

- Disable Nagle on the connection (`tcp_nagle_disable(pcb)` in lwIP, `TCP_NODELAY` on sockets).
- Send each response in a single `tcp_write` call followed by `tcp_output`, instead of several small writes.
- Prefer persistent connections to avoid repeated handshakes.

#### Protocol-Specific Notes

| Protocol | Memory and performance levers |
| --- | --- |
| Modbus RTU/TCP | ADU limits: 256 bytes (RTU), 260 bytes (TCP). Size buffers exactly. Bit-pack coils. Use idle-line/timer framing. |
| CAN / CANopen | Classic CAN payload is 8 bytes (CAN FD up to 64). Use hardware acceptance filters, keep the Object Dictionary `const` in flash with only mutable values in RAM, and prefer PDOs for cyclic data because they avoid SDO overhead. |
| EtherCAT SubDevice (formerly slave) | The EtherCAT SubDevice Controller (ESC) processes frames on the fly in hardware. The host MCU handles process data and mailbox protocols, so cycle timing is governed by SM/sync interrupts and ESC memory access latency. |
| PROFINET RT / IRT | RT cycles are typically in the millisecond range on software stacks. IRT (cycles as low as 31.25 µs) relies on dedicated ASIC or FPGA support, not software. |
| EtherNet/IP | Implicit (I/O) messaging uses UDP and favors fixed-size, preallocated connection objects. Explicit messaging over TCP needs session and connection pools sized to the connection count. |
| MQTT | QoS 0 needs less per-message state than QoS 1/2, which must store messages for retransmission. Keep topic and payload buffers fixed and bounded. |
| OPC UA | Footprint is dominated by session/subscription state, address space, encoding buffers, and security. Embedded profiles (Nano and Micro Embedded Device Server) define reduced feature sets. Negotiated chunk buffer sizes (`ReceiveBufferSize`, `SendBufferSize`) and message limits (`MaxMessageSize`, `MaxChunkCount`) bound per-connection RAM; the specification sets a minimum chunk size of 8192 bytes. Build-time feature switches in open-source stacks (for example subscriptions, encryption, discovery) remove code and state, but option names vary by stack version [Unverified for any specific release]. |

#### TLS and Security Overhead

TLS often dominates peak RAM during handshakes. Typical mitigations (shown with mbedTLS names; other libraries have equivalents):

- Reduce record buffers from the default 16,384-byte maximum plaintext (`MBEDTLS_SSL_IN_CONTENT_LEN`, `MBEDTLS_SSL_OUT_CONTENT_LEN`) when peers support the Maximum Fragment Length extension (RFC 6066).
- Prefer elliptic-curve cipher suites and certificates over RSA to reduce key sizes and handshake cost.
- Limit the number of concurrent secure sessions.
- Use hardware crypto accelerators where present.
- Keep certificate chains short and store them in flash.

---

### RTOS Considerations

| Concern | Guidance |
| --- | --- |
| Task creation | Use static creation where available (`xTaskCreateStatic` in FreeRTOS, with `configSUPPORT_STATIC_ALLOCATION` enabled) so stacks and control blocks are linker-visible |
| Heap scheme | If a heap is unavoidable, choose one that coalesces free blocks (FreeRTOS `heap_4`) and set `configUSE_MALLOC_FAILED_HOOK`; do allocation only during initialization |
| Stack overflow detection | Enable the kernel's stack overflow check (`configCHECK_FOR_STACK_OVERFLOW`) and log `uxTaskGetStackHighWaterMark` periodically |
| Queues | Queue pointers or indices to pool blocks rather than copying whole frames |
| Task count | Each task costs a stack. Consolidate protocol handling into few tasks with an event-driven design |
| Priorities | Place the time-critical protocol task above diagnostics and logging, and below only truly critical ISR-deferred handlers |

**Example: static task with explicit stack**

```c
#define MODBUS_TASK_STACK_WORDS 384
static StackType_t  s_modbus_stack[MODBUS_TASK_STACK_WORDS];
static StaticTask_t s_modbus_tcb;

void app_start_tasks(void)
{
    s_modbus_task = xTaskCreateStatic(modbus_task, "mb", MODBUS_TASK_STACK_WORDS,
                                      NULL, 4, s_modbus_stack, &s_modbus_tcb);
}
```

---

### Profiling and Verification

#### Cycle Counting with the DWT

On Cortex-M3/M4/M7 the Data Watchpoint and Trace unit provides a free-running cycle counter. It is not present on Cortex-M0/M0+.

```c
#include "core_cm4.h"   /* or the device header providing CMSIS */

static inline void cyccnt_init(void)
{
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
    DWT->CYCCNT = 0;
    DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;   /* some Cortex-M7 parts also need the DWT lock register unlocked */
}

static inline uint32_t cyccnt(void) { return DWT->CYCCNT; }

uint32_t measure_parse(const uint8_t *frame, size_t n)
{
    uint32_t t0 = cyccnt();
    (void)modbus_parse(frame, n);
    return cyccnt() - t0;                   /* unsigned subtraction handles wraparound */
}
```

Record the maximum across many runs, not the mean, since WCET is what matters.

#### Measurement Toolbox

| Tool or method | Measures |
| --- | --- |
| Linker map file and `size`/`nm`/`bloaty` | Flash and static RAM by symbol |
| `-fstack-usage` and call-graph analysis | Static worst-case stack |
| Stack painting / RTOS high-water marks | Observed stack margin |
| DWT cycle counter | Execution time of code sections |
| GPIO toggling with logic analyzer or oscilloscope | ISR latency, task latency, jitter on the real hardware |
| SWO/ETM trace | Interrupt timing and execution profiles |
| Pool and queue statistics (high-water, drop counts) | Buffer sizing under real load |
| Protocol conformance and load tests | Behavior with malformed, bursty, and maximum-length frames |

**Key Points**

- Test with maximum-length frames, back-to-back bursts, and malformed input, because average traffic hides the failure cases.
- Run soak tests for days and watch heap, pool, and stack high-water marks for drift.
- Stress with simultaneous maximum connections and a concurrent firmware update to find combined peaks.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Casting `uint8_t *` buffers to wider types | Unaligned faults, aliasing undefined behavior | Use byte-wise accessors or `memcpy` |
| Doing parsing in the ISR | Long ISRs, jitter in other interrupts | Defer to a task |
| Unbounded queues or logging in the cyclic path | Priority inversion and RAM exhaustion | Bound and rate-limit |
| Ignoring cache coherency with DMA | Stale or corrupted frames only under load | Clean/invalidate or use non-cacheable regions |
| Sizing pools by average load | Frame loss under bursts | Size by worst-case burst and monitor drop counters |
| Enabling every protocol feature by default | Flash and RAM bloat | Feature matrix in a configuration header |
| Measuring performance with debug builds | Misleading cycle counts | Profile the release configuration |
| Zero margin in the RAM budget | Rare stack/pool collisions in the field | Keep an explicit margin and enforce it in the linker script |
| Trusting a length field from the wire | Buffer overruns | Validate every length and offset against the buffer size before use |

---

**Conclusion**

Performance and memory optimization in embedded industrial protocols is a budgeting discipline. Define the flash, RAM, and timing budgets, enforce them at build time through linker guards and stack analysis, and verify them at run time through high-water marks and cycle measurements. Static pools, bounded queues, DMA with deferred processing, and zero-copy parsing give predictable behavior, while compiler and linker options, table-versus-code trade-offs, and protocol-feature configuration tune the footprint. Wire timing, such as Modbus RTU frame gaps, often limits real performance more than CPU speed, so analyze the physical layer before optimizing firmware.

**Related Topics**

- Real-Time Operating Systems for Protocol Stacks (scheduling, priority inversion, mutexes)
- Worst-Case Execution Time Analysis and Response-Time Analysis
- DMA Controllers and Ethernet MAC Descriptor Management
- Cache Coherency and MPU Configuration on Cortex-M7
- lwIP Internals and Tuning
- Hardware Offload (CRC, checksum, crypto accelerators, EtherCAT SubDevice Controllers)
- Bootloaders, Dual-Bank Firmware Update, and Flash Wear
- Functional Safety Coding Standards (MISRA C, IEC 61508) and Static Analysis
- Embedded TLS and Secure Channel Footprint Reduction
- Timing Measurement with SWO/ETM Trace and Logic Analyzers
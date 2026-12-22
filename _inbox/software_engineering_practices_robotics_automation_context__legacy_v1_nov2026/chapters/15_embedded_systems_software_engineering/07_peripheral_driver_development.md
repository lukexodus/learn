## Peripheral Driver Development


### 1. Overview and Scope

A **peripheral driver** is the software module that owns one on-chip peripheral (a UART, SPI controller, timer, ADC, DMA controller, CAN controller) and exposes its function through a well-defined API. It translates between two worlds:

- **Downward**: memory-mapped registers, clock gates, reset lines, interrupt vectors, DMA request lines, and pin multiplexers, all with hardware-specific semantics and timing rules.
- **Upward**: a small set of operations (`init`, `start`, `transfer`, `stop`, `deinit`), events, and error codes that application code and higher layers can use safely.

Two related terms are worth separating:

| Term | Meaning | Example |
| --- | --- | --- |
| **Peripheral driver** | Controls an on-chip peripheral block | UART, SPI master, ADC, timer/PWM, DMA |
| **Device driver** | Controls an external IC through a peripheral driver | IMU over SPI, EEPROM over I2C, CAN transceiver |
| **Hardware abstraction layer (HAL)** | A portable interface over many peripheral drivers, so application code does not depend on one chip family | `hal_uart_write()` implemented per MCU family |

This reference concentrates on writing a peripheral driver: the register layer, lifecycle, transfer models (polling, interrupt, DMA), concurrency, error recovery, testing, and the specific concerns of robotics and automation controllers. Concrete code uses **ARM Cortex-M / STM32-style** register names. The design patterns transfer to other vendors, but bit positions, register names, reset behavior, and errata are device-specific and must be confirmed in the reference manual.

**Key Points**

- A driver is a contract: it defines who owns the peripheral, what state it is in, what may be called from an ISR, what blocks, and how errors surface.
- Correct drivers respect **hardware semantics** (write-1-to-clear flags, read-to-clear registers, clock-enable delays, register write ordering) as well as software concerns (reentrancy, ownership, timeouts).
- The three transfer models trade CPU load against complexity: **polling** is simplest, **interrupt-driven** frees the CPU between events, and **DMA** moves bulk data with almost no CPU involvement.
- A driver that cannot be tested off-target and cannot report its own health is difficult to trust in a safety-relevant machine.

### 2. Understanding the Peripheral

#### 2.1 Anatomy of a peripheral

Most peripherals share a common structure:

| Element | Function | Typical registers |
| --- | --- | --- |
| **Control** | Enable, mode selection, interrupt enables | `CR1`, `CR2`, `CFGR` |
| **Status** | Flags: ready, busy, complete, error | `SR`, `ISR` |
| **Data** | Transmit/receive data registers or FIFOs | `DR`, `TDR`, `RDR` |
| **Timing** | Prescalers, baud, bit-timing, compare values | `BRR`, `PSC`, `ARR`, `CCR` |
| **Interrupt control** | Enable/mask/pending/clear | `IER`, `ICR`, `DIER` |
| **DMA interface** | DMA request enables | `CR3`, `DMAR` |
| **Clock and reset** | Bus clock gate and reset in the clock controller | `RCC->APBxENR`, `RCC->APBxRSTR` |

Around the peripheral block sit the **interrupt controller line**, the **DMA request mapping**, the **pin alternate-function mapping**, and the **clock tree**, and each must be configured for the peripheral to work.

#### 2.2 Register access semantics

Register behavior is defined per bit field, and mistakes here cause the most subtle driver bugs.

| Access type | Meaning | Driver implication |
| --- | --- | --- |
| RW | Read/write | Read-modify-write is allowed but not atomic |
| RO | Read-only | Writes are ignored |
| WO | Write-only | Reads return undefined or zero, so keep a shadow copy if needed |
| **W1C** (write-1-to-clear) | Writing 1 clears the flag, writing 0 has no effect | Never use `|=` on a W1C register, since read-modify-write clears every set flag. Write the mask directly |
| **RC_R** (read-to-clear) | Reading the register clears the flag | A debugger register view or a stray read can consume the flag |
| **RC_W0** | Writing 0 clears | Write `~mask`, preserving other bits by writing 1 |
| Reserved | Must be left as documented | Preserve on read-modify-write, or write the documented reset value |
| Set/reset pair (e.g., `BSRR`) | Separate set and clear bits, atomic | Preferred for shared bits since it needs no read-modify-write |

#### 2.3 How to read a reference manual for a driver

1. **Block diagram and clocking**: which clock feeds the peripheral, and which bus and prescalers apply.
2. **Functional description**: the intended initialization sequence and any mandatory ordering (for example, "disable before changing configuration").
3. **Register map and bit descriptions**: access types, reset values, and write-protection rules.
4. **Interrupt and DMA tables**: event lines, which flags share a vector, and DMA request mappings.
5. **Electrical and timing characteristics** in the datasheet: maximum rates, setup/hold times.
6. **Errata sheet** for the specific silicon revision: known deviations and mandated workarounds.
7. **Application notes and vendor example code**, as hints rather than as verified truth.

### 3. The Register Access Layer

#### 3.1 Struct overlay

The standard approach is a struct whose members map to register offsets, accessed through a `volatile` pointer at the peripheral base address. Vendor headers (CMSIS device headers) already provide these.

```c
typedef struct {
    volatile uint32_t SR;      /* 0x00 status */
    volatile uint32_t DR;      /* 0x04 data */
    volatile uint32_t BRR;     /* 0x08 baud rate */
    volatile uint32_t CR1;     /* 0x0C control 1 */
    volatile uint32_t CR2;     /* 0x10 control 2 */
    volatile uint32_t CR3;     /* 0x14 control 3 */
    volatile uint32_t GTPR;    /* 0x18 guard time and prescaler */
} UART_Regs;

#define UART1 ((UART_Regs *)0x40011000UL)
_Static_assert(sizeof(UART_Regs) == 0x1CU, "register block layout mismatch");
```

`volatile` forces every access to occur as written, in program order relative to other volatile accesses. It does not order accesses relative to normal memory or guarantee that a write has reached the peripheral (see barriers below).

#### 3.2 Avoid C bit-fields for hardware registers

The layout of C bit-fields (bit order, padding, and the access width the compiler chooses) is implementation-defined. A compiler may read or write a byte or halfword where the peripheral requires a 32-bit access, or may perform an extra read-modify-write with side effects. Use masks and shifts.

```c
#define UART_CR1_UE_Pos    13U
#define UART_CR1_UE_Msk    (1UL << UART_CR1_UE_Pos)

#define REG_MODIFY(reg, clear_mask, set_mask) \
    ((reg) = (((reg) & ~(uint32_t)(clear_mask)) | (uint32_t)(set_mask)))

static inline void uart_enable(UART_Regs *r) { r->CR1 |= UART_CR1_UE_Msk; }
```

Vendor-generated headers from **CMSIS-SVD** files provide these definitions, and SVD files can also drive code generators (for example `svd2rust` in the Rust ecosystem).

#### 3.3 Ordering, barriers, and write latency

- The Cortex-M bus interface may **buffer writes**, so a store to a peripheral register can complete a few cycles after the instruction retires. Code that clears an interrupt flag and immediately returns from the ISR can see the interrupt re-enter. Following the clear with a read-back of the same peripheral, or a `__DSB()` (Data Synchronization Barrier), guarantees completion. Behavior depends on the core and bus, so verify for the target.
- After **enabling a peripheral clock**, a dummy read of the clock-enable register is commonly recommended before touching the peripheral, to cover a short delay in some families.
- `__ISB()` (Instruction Synchronization Barrier) is needed after changes that affect instruction fetch or execution context (vector table relocation, MPU changes, some FPU enable sequences).
- On systems with **data caches or multiple bus masters**, memory shared with DMA requires cache maintenance (section 8).

```c
static inline void clear_flag_and_sync(volatile uint32_t *icr, uint32_t mask)
{
    *icr = mask;                 /* W1C: write only the flag to clear */
    __DSB();                     /* ensure the write has completed before continuing */
}
```

### 4. Driver Architecture

#### 4.1 Instance handle and configuration

A driver typically defines:

- A **configuration struct** (immutable settings: baud, frame format, priorities), often `const` and placed in flash.
- A **handle/instance struct** (mutable runtime state: buffers, state, statistics, callbacks) allocated **statically**, since dynamic allocation is undesirable in deterministic firmware.
- A **hardware descriptor** tying the instance to its base address, IRQ number, clock-enable bit, DMA mapping, and pins, normally supplied by the board support package.

```c
typedef struct {
    UART_Regs   *regs;
    IRQn_Type    irq;
    void       (*clock_enable)(void);
    void       (*clock_disable)(void);
    uint32_t     pclk_hz;
} uart_hw_t;                             /* board-owned, const */

typedef struct {
    uint32_t baud;
    uint8_t  irq_priority;
} uart_config_t;                         /* application-owned, const */

#define UART_TX_SZ 256U
#define UART_RX_SZ 256U
_Static_assert((UART_TX_SZ & (UART_TX_SZ - 1U)) == 0U, "TX size must be a power of two");
_Static_assert((UART_RX_SZ & (UART_RX_SZ - 1U)) == 0U, "RX size must be a power of two");

typedef enum { UART_STATE_UNINIT, UART_STATE_READY, UART_STATE_FAULT } uart_state_t;
typedef enum { UART_EVT_RX, UART_EVT_TX_DONE, UART_EVT_ERROR } uart_event_t;

typedef struct uart uart_t;
typedef void (*uart_cb_t)(uart_t *u, uart_event_t ev, uint32_t detail, void *user);

struct uart {
    const uart_hw_t *hw;
    volatile uart_state_t state;
    uart_cb_t cb; void *cb_user;

    volatile uint16_t tx_head, tx_tail;
    volatile uint16_t rx_head, rx_tail;
    uint8_t tx_buf[UART_TX_SZ];
    uint8_t rx_buf[UART_RX_SZ];

    struct { uint32_t overrun, framing, noise, parity, rx_drop; } stats;
};
```

#### 4.2 Lifecycle state machine

```mermaid
stateDiagram-v2
    [*] --> Uninitialized
    Uninitialized --> Ready: init (clock on, reset, configure, enable IRQ)
    Ready --> Busy: start transfer
    Busy --> Ready: complete
    Busy --> Fault: hardware error, timeout
    Fault --> Ready: recover (abort, reset peripheral, re-init)
    Ready --> Uninitialized: deinit (disable IRQ, stop, clock off)
    Fault --> Uninitialized: deinit
```

Each API function should define its **legal states**. Calling `write` on an uninitialized instance should return an error (or assert in development builds), not corrupt memory or hang.

#### 4.3 Initialization sequence

A robust `init` follows a fixed order:

1. Validate arguments and state.
2. Enable the peripheral clock (and, if needed, pulse the peripheral reset to reach a known state).
3. **Disable** the peripheral before changing configuration, when the manual requires it.
4. Compute and program timing (baud, prescaler, bit timing), checking that the result is within tolerance.
5. Configure frame or mode settings, and DMA or interrupt enables.
6. Clear stale flags and pending NVIC interrupts.
7. Set the interrupt priority and enable the NVIC line.
8. Enable the peripheral.
9. Record the state as ready.

```c
hal_status_t uart_init(uart_t *u, const uart_hw_t *hw, const uart_config_t *cfg)
{
    if (!u || !hw || !cfg || cfg->baud == 0U) return HAL_ERR_PARAM;
    if (u->state != UART_STATE_UNINIT)         return HAL_ERR_BUSY;

    memset(u, 0, sizeof *u);
    u->hw = hw;

    hw->clock_enable();
    (void)hw->regs->SR;                                 /* dummy read after clock enable */

    hw->regs->CR1 = 0U;                                 /* peripheral disabled while configuring */

    uint32_t div; int32_t err_ppm;
    if (!calc_divider(hw->pclk_hz, cfg->baud, 0xFFFFU, 20000 /* 2 % */, &div, &err_ppm))
        return HAL_ERR_UNSUPPORTED;
    hw->regs->BRR = div;

    hw->regs->CR1 = UART_CR1_TE | UART_CR1_RE | UART_CR1_RXNEIE;   /* 8N1, receive interrupt on */
    NVIC_ClearPendingIRQ(hw->irq);
    NVIC_SetPriority(hw->irq, cfg->irq_priority);
    NVIC_EnableIRQ(hw->irq);
    hw->regs->CR1 |= UART_CR1_UE;

    u->state = UART_STATE_READY;
    return HAL_OK;
}
```

### 5. Computing Timing Parameters

Most peripherals derive their timing from a divider chain. The driver must compute register values from a target and verify that the achieved value is within the tolerance the protocol allows.

For a simple integer divider:

$$f_{actual} = \frac{f_{clk}}{DIV}, \qquad DIV = \operatorname{round}\left(\frac{f_{clk}}{f_{target}}\right)$$



$$error_{ppm} = \frac{f_{actual} - f_{target}}{f_{target}} \times 10^{6}$$

Integer arithmetic (parts per million) avoids floating-point in initialization code and is easy to test.

```c
bool calc_divider(uint32_t f_clk, uint32_t f_target, uint32_t max_div,
                  int32_t max_err_ppm, uint32_t *div_out, int32_t *err_ppm_out)
{
    if (f_target == 0U) return false;
    uint32_t div = (f_clk + (f_target / 2U)) / f_target;          /* round to nearest */
    if (div == 0U || div > max_div) return false;

    uint32_t actual = f_clk / div;
    int64_t  diff   = (int64_t)actual - (int64_t)f_target;
    int32_t  ppm    = (int32_t)((diff * 1000000LL) / (int64_t)f_target);

    if (ppm > max_err_ppm || ppm < -max_err_ppm) return false;    /* out of tolerance: reject */
    *div_out = div; *err_ppm_out = ppm;
    return true;
}
```

**Example**

A 84 MHz peripheral clock and a 115200 baud target:

$$DIV = \operatorname{round}\left(\frac{84\,000\,000}{115\,200}\right) = 729, \qquad f_{actual} = \frac{84\,000\,000}{729} \approx 115\,226$$



$$error_{ppm} \approx +227\ \text{ppm} \;(+0.023\,\%)$$

**Output**

```plaintext
DIV = 729, actual = 115226 baud, error = +227 ppm -> accepted (limit 20000 ppm)
```

Where timing has several fields with constraints (CAN bit timing with prescaler and segment lengths, I2C timing registers, timer prescaler plus auto-reload), the driver searches candidate combinations for the one meeting the target with the smallest error, or accepts a precomputed table generated offline by the vendor tool. Frequency errors cannot be ignored: they must be checked against the protocol's tolerance budget.

**Dead-time encoding example (advanced timer, STM32-style)**

Some registers use non-linear encodings, and the driver must convert a physical value to the encoded field. An advanced-control timer's dead-time generator encodes the delay in four ranges, each with a different resolution. Rounding *up* preserves the minimum safety margin, because a shorter dead-time than requested could permit shoot-through in a half-bridge.

```c
/* Returns the DTG field giving a dead-time of at least t_ticks (units of the dead-time clock),
   saturating at the maximum. Encoding per one STM32 family's reference manual; verify for your device. */
uint8_t dtg_encode_min(uint32_t t)
{
    if (t <= 127U)  return (uint8_t)t;                                            /* 0xxxxxxx: t * tDTS       */
    if (t <= 254U)  return (uint8_t)(0x80U | (((t + 1U)  / 2U)  - 64U));          /* 10xxxxxx: (64+x) * 2     */
    if (t <= 504U)  return (uint8_t)(0xC0U | (((t + 7U)  / 8U)  - 32U));          /* 110xxxxx: (32+x) * 8     */
    if (t <= 1008U) return (uint8_t)(0xE0U | (((t + 15U) / 16U) - 32U));          /* 111xxxxx: (32+x) * 16    */
    return 0xFFU;                                                                 /* saturate: caller should treat as error */
}
```

### 6. Transfer Models

#### 6.1 Comparison

| Model | Mechanism | CPU load | Latency | Complexity | Typical use |
| --- | --- | --- | --- | --- | --- |
| **Polling** | CPU loops on status flags | High while waiting | Lowest, deterministic per call | Lowest | Bring-up, init, rare slow operations |
| **Interrupt-driven** | Peripheral interrupts per byte, event, or FIFO threshold | Proportional to event rate | Low | Medium (buffers, ISR contract) | Low to moderate data rates, event notification |
| **DMA** | DMA controller moves data to or from memory | Minimal, only start and completion | Batch-oriented | Highest (buffers, alignment, cache, ownership) | High-rate streams, bulk transfers, ADC sample blocks |

The CPU cost of interrupt-per-byte handling scales with the data rate:

$$U_{irq} = \frac{f_{event} \cdot C_{isr}}{f_{clk}}$$

where $f_{event}$ is the interrupt rate, $C_{isr}$ is the ISR execution time in cycles (including entry and exit), and $f_{clk}$ is the core clock.

**Example**

A UART at 921600 baud, 8N1, delivers $921600 / 10 = 92160$ bytes/s. With one interrupt per byte, a 150-cycle ISR, and a 168 MHz core:

$$U_{irq} = \frac{92160 \cdot 150}{168 \times 10^{6}} \approx 0.082$$

**Output**

```plaintext
Interrupt load = 8.2 % of the CPU for one UART receive stream (before other work)
```

DMA with idle-line or half/full-transfer interrupts reduces this to a few interrupts per frame or per buffer.

#### 6.2 Polling with mandatory timeouts

Every polling loop needs a bounded wait so a hardware fault cannot hang the system.

```c
static hal_status_t wait_flag_set(volatile uint32_t *sr, uint32_t mask, uint32_t timeout_us)
{
    uint32_t start = time_us();
    while ((*sr & mask) == 0U) {
        if ((uint32_t)(time_us() - start) >= timeout_us) return HAL_ERR_TIMEOUT;   /* unsigned math handles wrap */
    }
    return HAL_OK;
}
```

#### 6.3 Interrupt-driven driver

The interrupt-driven path uses **ring buffers** between the ISR and application code. A ring buffer with exactly one producer and one consumer, and with power-of-two size, needs no lock on a single-core MCU provided each index has exactly one writer and index updates are single, aligned 32-bit (or narrower) accesses.

```c
size_t uart_write(uart_t *u, const uint8_t *data, size_t n)        /* thread context; returns bytes accepted */
{
    if (u->state != UART_STATE_READY) return 0U;

    size_t queued = 0U;
    while (queued < n) {
        uint16_t next = (uint16_t)((u->tx_head + 1U) & (UART_TX_SZ - 1U));
        if (next == u->tx_tail) break;                              /* buffer full: caller decides policy */
        u->tx_buf[u->tx_head] = data[queued++];
        u->tx_head = next;
    }

    /* CR1 is also modified by the ISR: protect the read-modify-write */
    uint32_t pm = enter_critical();
    u->hw->regs->CR1 |= UART_CR1_TXEIE;
    exit_critical(pm);
    return queued;
}

void uart_irq_handler(uart_t *u)                                    /* called from the vector table entry */
{
    UART_Regs *r = u->hw->regs;
    uint32_t sr = r->SR;

    if (sr & (UART_SR_RXNE | UART_SR_ORE)) {
        uint32_t err = sr & (UART_SR_ORE | UART_SR_FE | UART_SR_NE | UART_SR_PE);
        uint8_t  b   = (uint8_t)r->DR;                              /* reading SR then DR clears error flags on this family */
        if (err) {
            if (err & UART_SR_ORE) u->stats.overrun++;
            if (err & UART_SR_FE)  u->stats.framing++;
            if (err & UART_SR_NE)  u->stats.noise++;
            if (err & UART_SR_PE)  u->stats.parity++;
            if (u->cb) u->cb(u, UART_EVT_ERROR, err, u->cb_user);
        } else {
            uint16_t next = (uint16_t)((u->rx_head + 1U) & (UART_RX_SZ - 1U));
            if (next != u->rx_tail) { u->rx_buf[u->rx_head] = b; u->rx_head = next; }
            else                    { u->stats.rx_drop++; }
        }
    }

    if ((sr & UART_SR_TXE) && (r->CR1 & UART_CR1_TXEIE)) {
        if (u->tx_head != u->tx_tail) {
            r->DR = u->tx_buf[u->tx_tail];
            u->tx_tail = (uint16_t)((u->tx_tail + 1U) & (UART_TX_SZ - 1U));
        } else {
            r->CR1 &= ~UART_CR1_TXEIE;                              /* nothing left: stop TXE interrupts */
            if (u->cb) u->cb(u, UART_EVT_TX_DONE, 0U, u->cb_user);
        }
    }
}
```

Points worth noticing in this design:

- The ISR **always drains or clears the source** it was invoked for, so it cannot re-fire endlessly.
- Errors are **counted** and reported, never silently discarded.
- The shared control register is modified under a **critical section** on the thread side, because the ISR also performs a read-modify-write on it. Without protection, a write could be lost.
- Buffer-full policy (drop newest, drop oldest, block, or fail) is an explicit design decision, and the drop count is exposed.
- Callbacks run in **interrupt context**, so they must be short and non-blocking. Heavier processing belongs in a deferred task.

#### 6.4 The ISR contract

Document these for every driver function and callback:

| Property | Question to answer |
| --- | --- |
| Context | Callable from thread, ISR, or both? |
| Blocking | Can it block? For how long at most? |
| Reentrancy | Can two contexts call it concurrently on the same instance? On different instances? |
| Ownership | Who owns the buffer passed in, and until when? |
| Priority | Which interrupt priority levels may call it (relevant when an RTOS masks a priority band)? |

### 7. DMA Integration

DMA (Direct Memory Access) hardware is an independent bus master that copies data between peripherals and memory. Integrating it into a driver adds a second state machine and shared-memory rules.

```mermaid
sequenceDiagram
    participant App as Application task
    participant Drv as Driver
    participant DMA as DMA controller
    participant Per as Peripheral
    App->>Drv: transfer(buf, len, on_done)
    Drv->>Drv: validate, mark buffer owned by driver, cache clean if needed
    Drv->>DMA: configure source, destination, count, enable
    Drv->>Per: enable DMA request
    Per->>DMA: request per data item
    DMA->>Per: move data
    DMA-->>Drv: transfer-complete interrupt
    Drv->>Drv: cache invalidate if needed, mark buffer owned by application
    Drv-->>App: on_done(status)
```

#### 7.1 Design points

- **Resource mapping**: each peripheral request is wired to specific DMA channels or streams (or through a request multiplexer). Capture this in a table, and detect conflicts when two drivers claim one channel.
- **Buffer ownership**: while a transfer is active, the application must not modify a transmit buffer or read a receive buffer. Define and document the handoff.
- **Alignment and width**: the memory and peripheral data widths must match the peripheral register width, and burst modes impose address alignment rules.
- **Transfer count units**: most controllers count *items*, not bytes.
- **Circular mode with half/full-transfer interrupts** supports continuous streams with double-buffered processing. The consumer must finish each half before DMA overwrites it.
- **Error handling**: DMA transfer errors and FIFO errors need their own flags and recovery.
- **Stale flags**: clear the DMA channel's flags before enabling it, or a leftover completion flag triggers a false interrupt.
- **Memory accessibility**: some RAM regions (tightly coupled or core-coupled memory) are not reachable by DMA on some devices. Place DMA buffers in a suitable region through a linker section.

#### 7.2 Cache coherency

On cores with a data cache (Cortex-M7 class and some others), the CPU and DMA can hold different views of the same memory.

| Direction | Required action |
| --- | --- |
| CPU writes buffer, DMA reads it (transmit) | **Clean** (write back) the cache lines before starting DMA |
| DMA writes buffer, CPU reads it (receive) | **Invalidate** the cache lines after DMA completes, before the CPU reads |
| Both (bidirectional) | Clean before, invalidate after |

```c
#define CACHE_LINE 32U

__attribute__((aligned(CACHE_LINE), section(".dma_ram")))
static uint8_t s_rx_dma[512];                       /* aligned to a cache line, size a multiple of the line */

static inline void dma_prepare_tx(const void *p, size_t n)
{
    SCB_CleanDCache_by_Addr((uint32_t *)p, (int32_t)n);
}
static inline void dma_finish_rx(void *p, size_t n)
{
    SCB_InvalidateDCache_by_Addr((uint32_t *)p, (int32_t)n);
}
```

Buffers must be aligned and padded to whole cache lines, or invalidation can discard neighboring variables that share a line. An alternative is to place DMA buffers in a **non-cacheable MPU region**, which avoids per-transfer maintenance at some cost in CPU access speed.

### 8. Concurrency and RTOS Integration

In an RTOS environment, a driver must decide how callers wait for completion and how multiple tasks share one peripheral.

- **Completion signaling**: the ISR (or DMA-complete handler) gives a binary semaphore or sets an event flag, and the calling task blocks on it with a timeout, so the CPU is free for other tasks.
- **Mutual exclusion**: shared buses (several devices on one SPI or I2C bus) need a **mutex** around each transaction so two tasks cannot interleave. Use priority-inheritance mutexes to limit priority inversion.
- **ISR-safe primitives only** inside interrupt context (`...FromISR` variants), and only from interrupts whose priority the RTOS permits to call it.
- **Timeouts everywhere**: a blocked task waiting on a semaphore that never arrives (dead peripheral) must time out and trigger recovery.

```c
hal_status_t spi_transfer(spi_t *s, const uint8_t *tx, uint8_t *rx, size_t n, uint32_t timeout_ms)
{
    if (!osal_mutex_lock(s->lock, timeout_ms)) return HAL_ERR_BUSY;

    start_dma_transfer(s, tx, rx, n);
    bool done = osal_sem_take(s->done, timeout_ms);       /* given by the DMA-complete ISR */

    hal_status_t st = HAL_OK;
    if (!done)        { abort_transfer(s); st = HAL_ERR_TIMEOUT; }
    else if (s->err)  { st = HAL_ERR_IO; }

    osal_mutex_unlock(s->lock);
    return st;
}
```

Bare-metal designs use the same ideas with flags polled by a main loop or callbacks scheduled from a run-to-completion dispatcher.

### 9. Error Handling and Recovery

Peripherals fail in characteristic ways, and a production driver plans for them.

| Peripheral | Typical faults | Recovery approach |
| --- | --- | --- |
| UART | Overrun, framing, noise, parity, break | Count, discard the corrupt byte, resynchronize at the protocol level |
| SPI | Mode fault, overrun, CRC error, stuck busy | Abort, flush FIFOs, toggle chip select, re-init |
| I2C | NACK, arbitration lost, bus error, stuck SDA/SCL | Abort, generate STOP, run the 9-clock bus-recovery sequence, reset the peripheral |
| CAN | Error passive, bus-off, overrun of receive FIFO | Log, wait the recovery interval, restart, rate-limit retries |
| ADC | Overrun, conversion never completing, out-of-range | Restart the sequence, flag the sample as invalid |
| Timer/PWM | Break input tripped, register update missed | Hold outputs in a safe state until explicitly re-armed |
| DMA | Transfer error, FIFO error, stale flags | Disable the stream, clear flags, reconfigure |

General practices:

- **Return specific status codes** (timeout, busy, I/O error, parameter error) so callers can distinguish them.
- **Bound every retry** and back off, so a permanent fault does not flood the bus or starve other work.
- **Peripheral reset as the last resort**: pulsing the peripheral's reset line in the clock controller returns it to a known state, then the driver re-applies its configuration from the stored config struct.
- **Expose health**: keep counters (errors by type, dropped bytes, timeouts, restarts) and a `uart_get_stats()` accessor so telemetry can report them.
- **Fail safe**: for actuators, a driver fault must leave outputs in the defined safe state, not in the last commanded state.
- **Defensive checks**: validate arguments, use assertions in development builds, and choose deliberately which checks remain in production (for example, in a fast ISR-called path, validation may be done only at initialization).
- **Watchdog interplay**: the driver should not service a hardware watchdog on its own. It should report progress to a supervisor that decides when the system is healthy.

### 10. Clock, Reset, Pin, and Power Management

- **Clock gating**: enable the peripheral's bus clock in `init` and disable it in `deinit`. Check that dependent peripherals (a DMA controller, a GPIO port) are also clocked.
- **Reset**: peripherals usually have a reset bit in the clock controller. Pulse it (set then clear) to guarantee a clean state after a fault or before reconfiguration.
- **Pin configuration**: the driver either configures its pins from a hardware descriptor supplied by the board layer, or documents that the board layer must do so before `init`. The alternate-function mapping is a board fact, not a driver fact.
- **Low-power modes**: define `suspend` and `resume` operations. Before gating a clock, the driver must let in-flight work finish (for a UART, wait for the transmission-complete flag, not merely an empty data register). Some peripherals lose configuration in deep sleep, so the driver must save and restore its state, and it should document which peripheral wake-up sources it supports.
- **Clock-frequency changes**: if the system changes its core or bus clock at run time (dynamic frequency scaling), drivers that derive timing from it must be notified and recompute their dividers. Provide a callback or a re-configuration function.

### 11. Testing Peripheral Drivers

#### 11.1 Host-based testing against a fake register block

If the driver takes the register block **pointer as data** (for instance through the `uart_hw_t` descriptor) instead of hard-coding the address, a host test can hand it a struct in ordinary RAM and drive the driver logic.

```c
void test_uart_irq_pushes_received_byte(void)
{
    static UART_Regs fake_regs;                          /* ordinary RAM standing in for the peripheral */
    static const uart_hw_t hw = { .regs = &fake_regs, .irq = USART1_IRQn,
                                  .clock_enable = noop, .clock_disable = noop, .pclk_hz = 84000000U };
    static uart_t u;
    static const uart_config_t cfg = { .baud = 115200U, .irq_priority = 5U };

    TEST_ASSERT_EQUAL(HAL_OK, uart_init(&u, &hw, &cfg));

    fake_regs.SR = UART_SR_RXNE;                         /* simulate: byte received, no errors */
    fake_regs.DR = 0x5AU;
    uart_irq_handler(&u);

    TEST_ASSERT_EQUAL_UINT16(1U, (uint16_t)(u.rx_head - u.rx_tail));
    TEST_ASSERT_EQUAL_UINT8(0x5AU, u.rx_buf[u.rx_tail]);
}
```

Limits: a RAM struct does **not** reproduce side effects (read-to-clear, write-1-to-clear, FIFO behavior, timing), so such tests cover logic and state handling, not hardware truth. Test hooks that emulate side effects, or peripheral-model simulators (Renode, QEMU with device models), extend the coverage.

#### 11.2 On-target verification

| Technique | What it proves |
| --- | --- |
| **Loopback modes** (UART TX to RX, SPI MOSI to MISO, CAN loopback) | Data path and configuration without external hardware |
| **Logic analyzer / oscilloscope** | Actual bit timing, chip-select timing, PWM frequency, dead-time |
| **GPIO toggles or cycle counter** around ISRs | ISR duration and jitter |
| **Fault injection** (disconnect a line, short a bus, send malformed frames, overflow a buffer) | Error handling and recovery paths |
| **Stress tests** (sustained maximum rate, back-to-back transfers, random gaps) | Buffer sizing, race conditions, DMA edge cases |
| **Soak tests with error counters** | Long-term robustness |
| **Temperature and supply variation** | Clock tolerance, marginal timing |

#### 11.3 Review checklist

| Area | Check |
| --- | --- |
| Registers | W1C and read-to-clear handled correctly, reserved bits preserved, barriers where needed |
| Init | Clock enabled, disabled during config, stale flags cleared, correct order |
| Timing | Divider computed, error within tolerance, checked at compile time or init |
| Concurrency | Shared registers and indices protected, ISR contract documented |
| DMA | Buffer alignment, cache maintenance, ownership, channel conflicts |
| Errors | Every hardware error path handled and counted, bounded retries |
| Timeouts | No unbounded waits |
| Safety | Defined safe state on failure, outputs disabled on init |
| Power | Suspend/resume tested, no clock gating during transfers |
| Errata | Silicon errata reviewed and workarounds implemented and commented |
| Static analysis | Coding-standard rules (for example MISRA C) checked, deviations documented |

### 12. Robotics and Automation Considerations

Robotics controllers add hard real-time and safety demands to drivers:

- **Deterministic timing**: a motor-control PWM/ADC driver must guarantee that the sampling instant and the compare-register update occur at fixed phase relative to the PWM period. Prefer hardware timer triggers and DMA over software timing.
- **Thin fast-path drivers**: the current-loop ISR should call inline, minimal drivers (write three compare values, read two injected ADC results) instead of general-purpose, argument-checking APIs.
- **Preload and synchronized updates**: use shadow (preload) registers so all PWM channels update together at the timer update event, avoiding one-cycle inconsistencies between phases.
- **Hardware protection paths**: route overcurrent and e-stop signals to the timer's **break input** so outputs disable in hardware within nanoseconds. Software drivers should monitor and report, and require an explicit re-arm.
- **Safe initialization**: the PWM driver's `init` must leave every power-stage output inactive, and enabling outputs must be a separate, deliberate call made only after the rest of the system is validated.
- **Diagnostic coverage**: for safety-related functions, add plausibility checks such as verifying that an encoder counter advanced, that the ADC reading is within a plausible range, and that a periodic interrupt actually fired.
- **Encoder drivers**: extend 16-bit hardware counters to a wider position in software safely, with a defined maximum interval between updates.
- **Communication drivers**: for CAN, control transmit-mailbox ordering so a low-priority message cannot delay a high-priority one, and handle bus-off with rate-limited restarts.
- **Timestamping**: capture hardware timer values at the sampling event, not in a later task, for sensor-fusion accuracy.

**Example: a safety-conscious PWM driver interface**

```c
typedef struct {
    uint32_t pwm_hz;
    uint32_t dead_time_ns;          /* minimum dead-time requested; the driver rounds up and reports the result */
    bool     center_aligned;
} pwm3_config_t;

hal_status_t pwm3_init(pwm3_t *p, const pwm3_hw_t *hw, const pwm3_config_t *cfg,
                       uint32_t *actual_dead_time_ns);      /* outputs remain DISABLED after init */
void         pwm3_set_duty_fast(pwm3_t *p, uint16_t a, uint16_t b, uint16_t c);   /* ISR-safe, no validation */
hal_status_t pwm3_arm(pwm3_t *p);                            /* explicit enable of outputs, clears break latch */
void         pwm3_disable(pwm3_t *p);                        /* immediate output off, safe from any context */
bool         pwm3_break_active(const pwm3_t *p);             /* hardware fault input status */
```

The split between a validated setup API and an unvalidated fast-path setter, plus explicit arm and disable operations, reflects the two competing needs: safety by construction and cycle-level efficiency.

### 13. Common Pitfalls

**Key Points**

- **Clock not enabled or dummy read missing**: the peripheral appears dead, or the first access faults.
- **Wrong access to W1C or read-to-clear flags**: `|=` on a W1C register clears other pending flags, and a debugger read consumes a flag.
- **Read-modify-write races** on a control register shared between an ISR and thread code, causing lost enable or disable bits.
- **Missing `volatile`, or using C bit-fields** for registers, producing wrong access widths or optimized-away accesses.
- **Flag not cleared before ISR return, or write-buffer latency**, causing an interrupt storm or spurious re-entry.
- **Polling loops without timeouts**, turning a hardware fault into a hang.
- **Off-by-one in buffer indices or non-power-of-two masks** in ring buffers.
- **Divider rounding errors and unchecked tolerance**: baud or bit-timing errors that pass on the bench and fail across temperature.
- **Rounding dead-time or timing margins downward** instead of upward.
- **DMA misuse**: buffer size in bytes instead of items, width mismatch, unaligned buffers, buffers in unreachable RAM, missing cache maintenance, stale flags, reading a buffer while DMA writes it.
- **Callbacks that block or take mutexes in interrupt context.**
- **Hidden global state** and hard-coded base addresses, which block testing and multi-instance use.
- **Ignoring errata**: workarounds for known silicon defects omitted, or applied to the wrong silicon revision.
- **Enabling outputs during init** so actuators move before the system is ready.
- **Gating a clock or entering sleep with a transfer in flight.**
- **No health reporting**, leaving field failures undiagnosable.
- **Copying vendor example code without understanding its assumptions** (clock frequencies, pin mappings, blocking behavior).

### 14. Exercises

1. Write a register-access header for a peripheral of your choice using masks and shifts (no C bit-fields), with `_Static_assert` checks on the struct size and offsets, and a helper that safely clears write-1-to-clear flags.
2. Implement a UART driver with interrupt-driven transmit and receive ring buffers, error counters, and a callback interface. Then add DMA-based reception with idle-line detection and compare CPU load with a logic-analyzer or cycle-counter measurement.
3. Write `calc_divider()`-style helpers for an SPI prescaler and a CAN bit-timing search, with unit tests covering tolerance rejection, and verify one result on an oscilloscope.
4. Implement `dtg_encode_min()` for your timer's dead-time encoding, write table-driven tests at each range boundary, and confirm the produced dead-time on a scope.
5. Create a host-side test harness using a fake register block for a driver, and add a test hook that emulates read-to-clear and write-1-to-clear behavior.
6. Add fault handling to an I2C driver: NACK, arbitration lost, and stuck SDA, including the 9-clock recovery, with bounded retries and statistics.
7. Integrate a SPI driver with an RTOS using a mutex per bus and a completion semaphore signaled by DMA, and demonstrate correct behavior with two tasks contending for the same bus.
8. Review an existing vendor driver against the checklist in section 11.3 and list the deviations you would need to fix for use in a safety-related function.

**Conclusion**

Peripheral driver development turns a page of register descriptions into a reliable software service. The essential skills are reading hardware semantics precisely (access types, ordering rules, errata), designing a clear lifecycle and ownership model, choosing among polling, interrupt-driven, and DMA transfers according to rate and determinism needs, and making every failure path explicit through timeouts, error counters, and recovery. In robotics and automation the stakes rise: fast-path drivers must be cycle-efficient and deterministic, outputs must default to safe states, and hardware protection paths must not depend on software. Drivers that accept their hardware description as data, keep state in explicit instances, and separate validated setup from minimal fast paths are portable, testable, and maintainable. Register layouts, DMA mappings, clock behavior, and errata differ between vendors, families, and silicon revisions, so always confirm details against the reference manual, datasheet, and errata for the exact device.

**Related Topics**

- Hardware abstraction layers and board support packages built on top of peripheral drivers
- Device driver design for external sensors and actuators over SPI, I2C, and CAN
- DMA controller architecture, request multiplexing, and cache-coherency strategy
- Interrupt priority design and deferred interrupt processing
- Real-time operating systems: mutexes, semaphores, priority inheritance, and ISR-safe APIs
- Low-power design: clock gating, sleep modes, and wake-up sources
- Motor-control timer configuration: complementary PWM, dead-time, and break inputs
- Silicon errata management and workaround documentation
- Peripheral simulation and hardware-in-the-loop testing (Renode, QEMU, HIL benches)
- Static analysis and coding standards for driver code (MISRA C, CERT C)
- Functional safety diagnostics for peripherals (plausibility checks, self-tests, watchdog supervision)
- Driver frameworks in larger systems: Zephyr device model, Linux kernel drivers, and device trees
## C Language for Embedded Systems


C is the dominant systems programming language for microcontrollers and real-time firmware in robotics and automation. It provides direct memory access, predictable execution, minimal runtime overhead, and a mature toolchain ecosystem across virtually every MCU architecture (ARM Cortex-M, AVR, RISC-V, ESP32/Xtensa, PIC, and others). Behavior described below is standard C unless noted; details such as type sizes, endianness, and alignment vary by compiler and target, so always consult the toolchain and datasheet for your specific device.

### Why C for Embedded and Robotics

**Key Points**

- **Deterministic resource use:** No garbage collector, no mandatory heap, no hidden allocations.
- **Hardware proximity:** Pointers, bit manipulation, and memory-mapped I/O map directly to peripheral registers.
- **Portability of toolchains:** GCC (`arm-none-eabi-gcc`), Clang, IAR, Keil/ARMCC, and vendor compilers all target C.
- **Ecosystem:** Vendor HALs/SDKs (STM32Cube, nRF5/nRF Connect, ESP-IDF, Pico SDK), RTOSes (FreeRTOS, Zephyr, ThreadX), and middleware (micro-ROS, lwIP, FatFs) are primarily C.
- **Trade-offs:** Manual memory management, weak type safety, and undefined behavior (UB) require disciplined coding standards and static analysis.

### The Embedded Execution Model

Firmware typically runs bare-metal (a single loop plus interrupts) or under an RTOS (multiple tasks with a scheduler).

```mermaid
flowchart TD
    A[Power-on / Reset] --> B[Reset vector fetched from vector table]
    B --> C[Reset_Handler]
    C --> D[Copy .data from Flash to RAM]
    D --> E[Zero .bss]
    E --> F[Init clocks / SystemInit]
    F --> G[C runtime init: __libc_init_array]
    G --> H[main]
    H --> I{Bare-metal or RTOS?}
    I -->|Bare-metal| J[Super-loop + ISRs]
    I -->|RTOS| K[Create tasks, start scheduler]
```

**Key Points**

- The C runtime (`crt0`) is not automatically present on a freestanding target; the startup code and linker script establish it.
- Before `main()`, initialized globals must be copied from Flash to RAM (`.data`) and uninitialized/zero-initialized globals cleared (`.bss`).
- A hosted environment (with an OS and full standard library) differs from a **freestanding** environment (`-ffreestanding`), where only a subset of headers (`<stdint.h>`, `<stddef.h>`, `<stdbool.h>`, `<limits.h>`, `<float.h>`, `<stdarg.h>`) is guaranteed.

### Memory Model and Layout

#### Typical Memory Sections

| Section | Contents | Storage location | Notes |
| --- | --- | --- | --- |
| `.text` | Code | Flash | Read-only, executable |
| `.rodata` | `const` data, string literals | Flash | Read-only |
| `.data` | Initialized globals/statics | Flash (load), RAM (run) | Copied at startup |
| `.bss` | Zero-initialized globals/statics | RAM | Cleared at startup |
| Heap | `malloc` region | RAM | Often avoided or restricted |
| Stack | Locals, call frames, saved registers | RAM | Fixed size; overflow is a common fault |

#### Example: Where Variables Live

```c
#include <stdint.h>

const uint16_t lookup[4] = {10, 20, 30, 40}; // .rodata (Flash)
static uint32_t counter = 5;                 // .data (RAM, init from Flash)
static uint32_t total;                       // .bss  (RAM, zeroed)

void demo(void)
{
    uint32_t local = 0;          // stack or register
    static uint8_t buf[64];      // .bss (persistent, not on stack)
    (void)local; (void)buf;
}
```

#### Linker Script Fundamentals

A linker script maps sections to physical memory regions. This is a simplified GNU `ld` example for a Cortex-M device (addresses and sizes are illustrative and device-specific):

```c
/* linker.ld (GNU ld syntax, shown as plain text) */
MEMORY
{
  FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 512K
  RAM   (rwx) : ORIGIN = 0x20000000, LENGTH = 128K
}

SECTIONS
{
  .isr_vector : { KEEP(*(.isr_vector)) } > FLASH
  .text       : { *(.text*) *(.rodata*) . = ALIGN(4); _etext = .; } > FLASH

  _sidata = LOADADDR(.data);
  .data : { _sdata = .; *(.data*) . = ALIGN(4); _edata = .; } > RAM AT > FLASH
  .bss  : { _sbss = .; *(.bss*) *(COMMON) . = ALIGN(4); _ebss = .; } > RAM

  _estack = ORIGIN(RAM) + LENGTH(RAM);
}
```

#### Minimal Startup Code

```c
#include <stdint.h>

extern uint32_t _sidata, _sdata, _edata, _sbss, _ebss, _estack;
extern int main(void);

void Reset_Handler(void)
{
    uint32_t *src = &_sidata;
    uint32_t *dst = &_sdata;
    while (dst < &_edata) { *dst++ = *src++; }   // copy .data

    for (dst = &_sbss; dst < &_ebss; ) { *dst++ = 0; } // zero .bss

    main();
    for (;;) { }
}

__attribute__((section(".isr_vector"), used))
const void *vector_table[] = {
    &_estack,          // initial stack pointer
    Reset_Handler,     // reset vector
    /* remaining exception/IRQ handlers ... */
};
```

**Key Points**

- Stack size and heap size are fixed at link time; there is no automatic growth.
- Use the linker map file (`-Wl,-Map=out.map`) and `arm-none-eabi-size` to audit Flash/RAM usage.
- Stack overflow typically corrupts adjacent memory silently; use a Memory Protection Unit (MPU), stack canaries, or RTOS stack-watermark checks where available.

### Fixed-Width Types and Portability

Use `<stdint.h>` types instead of `int`, `long`, etc., whose sizes vary by target (`int` is 16 bits on many 8/16-bit MCUs and 32 bits on ARM Cortex-M).

```c
#include <stdint.h>
#include <stdbool.h>

uint8_t  motor_id;       // exactly 8 bits, unsigned
int16_t  encoder_delta;  // exactly 16 bits, signed
uint32_t tick_ms;        // exactly 32 bits
bool     fault_flag;     // C99 boolean
size_t   len;            // size type from <stddef.h>
```

**Key Points**

- Prefer unsigned types for bit manipulation and register values; signed overflow is undefined behavior in C, while unsigned overflow wraps modulo $2^N$.
- Be careful with implicit integer promotions: `uint8_t` operands are promoted to `int` before arithmetic.
- Use explicit suffixes (`1U`, `0xFFUL`) to avoid signed-shift pitfalls, e.g. `1U \<\< 31` rather than `1 << 31`.

### Bit Manipulation

Register-level programming relies heavily on bitwise operators.

```c
#define BIT(n)            (1UL << (n))
#define SET_BIT(reg, n)   ((reg) |=  BIT(n))
#define CLR_BIT(reg, n)   ((reg) &= ~BIT(n))
#define TOG_BIT(reg, n)   ((reg) ^=  BIT(n))
#define READ_BIT(reg, n)  (((reg) \>\> (n)) & 1UL)

// Multi-bit field: clear then set
#define MODIFY_FIELD(reg, mask, shift, val) \
    ((reg) = ((reg) & ~((mask) << (shift))) | (((val) & (mask)) << (shift)))
```

**Example: Configuring a 2-bit field**

```c
uint32_t reg = 0xFFFFFFFFu;
MODIFY_FIELD(reg, 0x3u, 4, 0x1u);  // set bits [5:4] to 0b01
```

Note that macro arguments are evaluated more than once; avoid passing expressions with side effects, or prefer `static inline` functions where type-safety matters.

### Memory-Mapped I/O and the `volatile` Qualifier

Peripherals are controlled by reading/writing registers located at fixed addresses. The `volatile` qualifier tells the compiler that a value can change outside program control (or that accesses have side effects), so accesses must not be optimized away or reordered relative to other volatile accesses.

```c
#include <stdint.h>

#define GPIOA_BASE   0x40020000UL
#define GPIOA_MODER  (*(volatile uint32_t *)(GPIOA_BASE + 0x00))
#define GPIOA_ODR    (*(volatile uint32_t *)(GPIOA_BASE + 0x14))

void led_init(void)
{
    GPIOA_MODER &= ~(0x3UL << (5 * 2));
    GPIOA_MODER |=  (0x1UL << (5 * 2));   // PA5 as output (STM32-style layout, illustrative)
}

void led_toggle(void)
{
    GPIOA_ODR ^= (1UL << 5);
}
```

#### Struct-Based Register Maps (CMSIS Style)

```c
typedef struct {
    volatile uint32_t MODER;
    volatile uint32_t OTYPER;
    volatile uint32_t OSPEEDR;
    volatile uint32_t PUPDR;
    volatile uint32_t IDR;
    volatile uint32_t ODR;
} GPIO_TypeDef;

#define GPIOA ((GPIO_TypeDef *)0x40020000UL)

GPIOA->ODR |= (1UL << 5);
```

**Key Points**

- `volatile` does **not** provide atomicity or inter-core/thread synchronization; it only constrains compiler optimization.
- Bitfield layout in structs is implementation-defined (ordering, padding); prefer explicit masks and shifts for hardware registers.
- `const volatile` is appropriate for read-only status registers.
- Cache and write-buffer behavior on higher-end cores (Cortex-M7, Cortex-A) may require memory barriers (`__DSB()`, `__ISB()`) and cache maintenance; consult the architecture reference manual.

### Pointers, Arrays, and Structures

```c
#include <stdint.h>
#include <string.h>

typedef struct {
    uint8_t  id;
    int16_t  position;
    int16_t  velocity;
    uint16_t current_mA;
} MotorState;

void copy_state(MotorState *dst, const MotorState *src)
{
    memcpy(dst, src, sizeof *dst);
}
```

**Key Points**

- **Padding and alignment:** Compilers insert padding to satisfy alignment. `sizeof(MotorState)` may exceed the sum of members.
- **Packed structs:** `__attribute__((packed))` (GCC/Clang) removes padding for wire formats but can cause unaligned access faults or slowdowns on some cores (e.g., Cortex-M0) and creates UB risk when taking member addresses.
- **Endianness:** Most ARM Cortex-M devices run little-endian, but network protocols are big-endian; serialize fields explicitly rather than casting buffers to structs.
- **Strict aliasing:** Accessing an object through a pointer of an incompatible type is UB; use `memcpy` or `union`-based type punning (permitted in C99 and later, subject to compiler documentation).

#### Safe Serialization Example

```c
static inline void put_u16_be(uint8_t *p, uint16_t v)
{
    p[0] = (uint8_t)(v >> 8);
    p[1] = (uint8_t)(v & 0xFF);
}

static inline uint16_t get_u16_be(const uint8_t *p)
{
    return (uint16_t)(((uint16_t)p[0] \<\< 8) | p[1]);
}
```

### Function Pointers and Callbacks

Function pointers enable driver abstraction, state machines, and callback registration without dynamic dispatch overhead.

```c
typedef void (*event_cb_t)(void *ctx);

typedef struct {
    event_cb_t cb;
    void      *ctx;
} Handler;

static Handler timer_handler;

void timer_register(event_cb_t cb, void *ctx)
{
    timer_handler.cb  = cb;
    timer_handler.ctx = ctx;
}

void TIM2_IRQHandler(void)
{
    if (timer_handler.cb) { timer_handler.cb(timer_handler.ctx); }
}
```

### Interrupts and Concurrency

Interrupt Service Routines (ISRs) preempt main code asynchronously. Data shared between an ISR and main code (or between RTOS tasks) requires careful handling.

```mermaid
sequenceDiagram
    participant HW as Hardware Peripheral
    participant NVIC as Interrupt Controller
    participant ISR as ISR
    participant Main as Main Loop
    Main-\>\>Main: Running normal code
    HW->>NVIC: IRQ asserted
    NVIC->>Main: Preempt (context saved)
    NVIC->>ISR: Vector to handler
    ISR->>ISR: Clear flag, set volatile flag / enqueue data
    ISR-->>Main: Return (context restored)
    Main->>Main: Poll flag, process data
```

#### Shared Flag Pattern

```c
#include <stdint.h>
#include <stdbool.h>

static volatile bool data_ready = false;
static volatile uint16_t adc_sample;

void ADC_IRQHandler(void)
{
    adc_sample = ADC1->DR;   // reading DR typically clears the flag (device-specific)
    data_ready = true;
}

int main(void)
{
    for (;;) {
        if (data_ready) {
            data_ready = false;
            process(adc_sample);
        }
    }
}
```

#### Critical Sections

Multi-word or read-modify-write accesses to shared data are not atomic on most MCUs. Protect them by briefly disabling interrupts.

```c
static inline uint32_t irq_save(void)
{
    uint32_t primask;
    __asm volatile ("mrs %0, primask\n cpsid i" : "=r"(primask) :: "memory");
    return primask;
}

static inline void irq_restore(uint32_t primask)
{
    __asm volatile ("msr primask, %0" :: "r"(primask) : "memory");
}

uint32_t read_shared_u32(volatile uint32_t *p)
{
    uint32_t state = irq_save();
    uint32_t v = *p;
    irq_restore(state);
    return v;
}
```

The inline assembly above is ARM Cortex-M specific.

**Key Points**

- Keep ISRs short: acknowledge the source, capture data, defer work to the main loop or an RTOS task.
- Avoid `printf`, `malloc`, blocking calls, and long loops inside ISRs.
- Under an RTOS, use ISR-safe APIs (e.g., FreeRTOS `xQueueSendFromISR`, `xSemaphoreGiveFromISR`) rather than the regular variants.
- C11 `<stdatomic.h>` is available on many embedded toolchains but support and lock-free guarantees vary by target; verify with your compiler documentation.
- Interrupt priority inversion and nesting behavior are architecture and configuration dependent.

### Ring Buffers (Producer/Consumer)

A single-producer, single-consumer circular buffer is a staple for UART, sensor streams, and logging.

```c
#include <stdint.h>
#include <stdbool.h>

#define RB_SIZE 64u   // power of two enables cheap masking

typedef struct {
    uint8_t buf[RB_SIZE];
    volatile uint16_t head;  // written by producer
    volatile uint16_t tail;  // written by consumer
} RingBuffer;

static inline bool rb_put(RingBuffer *rb, uint8_t byte)
{
    uint16_t next = (uint16_t)((rb->head + 1u) & (RB_SIZE - 1u));
    if (next == rb->tail) { return false; }   // full
    rb->buf[rb->head] = byte;
    rb->head = next;
    return true;
}

static inline bool rb_get(RingBuffer *rb, uint8_t *out)
{
    if (rb->head == rb->tail) { return false; } // empty
    *out = rb->buf[rb->tail];
    rb->tail = (uint16_t)((rb->tail + 1u) & (RB_SIZE - 1u));
    return true;
}
```

This is safe for one ISR producer and one main-loop consumer on single-core MCUs where 16-bit index accesses are atomic. On multi-core or weakly-ordered systems, memory barriers are required.

### Memory Management Strategies

Dynamic allocation (`malloc`/`free`) is often restricted in safety-critical firmware because of fragmentation, non-deterministic timing, and allocation failure paths.

| Strategy | Description | Use case |
| --- | --- | --- |
| Static allocation | All objects sized at compile time | Default for safety-critical code |
| Memory pools | Fixed-size block allocator | Message buffers, packets |
| Stack allocation | Automatic locals (bounded depth) | Short-lived data |
| Arena/bump allocator | Linear allocation, bulk reset | Per-cycle scratch memory |
| Heap (`malloc`) | General purpose | Limited use, init-time only |

#### Fixed-Block Memory Pool

```c
#include <stdint.h>
#include <stddef.h>

#define POOL_BLOCKS 8
#define BLOCK_SIZE  32

typedef union Block {
    union Block *next;
    uint8_t data[BLOCK_SIZE];
} Block;

static Block pool[POOL_BLOCKS];
static Block *free_list;

void pool_init(void)
{
    for (size_t i = 0; i < POOL_BLOCKS - 1; i++) { pool[i].next = &pool[i + 1]; }
    pool[POOL_BLOCKS - 1].next = NULL;
    free_list = &pool[0];
}

void *pool_alloc(void)
{
    Block *b = free_list;
    if (b) { free_list = b->next; }
    return b;
}

void pool_free(void *p)
{
    Block *b = (Block *)p;
    b->next = free_list;
    free_list = b;
}
```

This example is not thread- or ISR-safe as written; wrap with a critical section if accessed from multiple contexts.

### Peripheral Interfacing

#### GPIO

Configure direction, pull resistors, and speed; read inputs with debouncing (software or hardware).

```c
// Software debounce: require N consecutive identical samples
uint8_t debounce(uint8_t raw)
{
    static uint8_t history = 0;
    history = (uint8_t)((history << 1) | (raw & 1u));
    if (history == 0xFFu) { return 1; }
    if (history == 0x00u) { return 0; }
    return 0xFF; // unchanged/indeterminate
}
```

#### Timers and PWM (Motor and Servo Control)

PWM output frequency and duty cycle derive from the timer clock, prescaler, and auto-reload value:

$$f_{PWM} = \frac{f_{timer}}{(PSC + 1)(ARR + 1)}$$



$$D = \frac{CCR}{ARR + 1}$$

```c
// Illustrative STM32-style PWM setup: 1 kHz from an assumed 72 MHz timer clock
void pwm_init(void)
{
    TIM3->PSC  = 71;      // 72 MHz / 72 = 1 MHz counter clock
    TIM3->ARR  = 999;     // 1 MHz / 1000 = 1 kHz
    TIM3->CCR1 = 500;     // 50% duty
    TIM3->CCMR1 |= (6u << 4) | TIM_CCMR1_OC1PE;  // PWM mode 1
    TIM3->CCER  |= TIM_CCER_CC1E;
    TIM3->CR1   |= TIM_CR1_CEN;
}
```

Register names and clock values are device-specific; verify against the reference manual.

#### UART, SPI, I2C

| Bus | Wires | Topology | Typical use |
| --- | --- | --- | --- |
| UART | TX, RX (+ optional flow control) | Point-to-point | Debug console, GPS, modems |
| SPI | SCLK, MOSI, MISO, CS | Master + selected slaves | IMUs, displays, flash |
| I2C | SDA, SCL | Multi-drop, addressed | Sensors, EEPROMs |
| CAN | CANH, CANL | Multi-master bus | Automotive, industrial robots |

```c
// SPI register read (typical IMU convention: MSB=1 for read; device-specific)
uint8_t imu_read_reg(uint8_t reg)
{
    uint8_t tx[2] = { (uint8_t)(reg | 0x80u), 0x00 };
    uint8_t rx[2];
    cs_low();
    spi_transfer(tx, rx, 2);
    cs_high();
    return rx[1];
}
```

#### ADC Scaling

Converting a raw ADC code to a physical quantity:

$$V = \frac{ADC_{raw}}{2^{N} - 1} \cdot V_{ref}$$

```c
#include <stdint.h>

#define ADC_BITS 12
#define VREF_MV  3300u

uint32_t adc_to_mv(uint16_t raw)
{
    return ((uint32_t)raw * VREF_MV) / ((1u << ADC_BITS) - 1u);
}
```

### Fixed-Point Arithmetic

Many low-cost MCUs lack a floating-point unit (FPU); floating-point is then emulated in software, which is slow. Fixed-point represents fractions using integers with an implicit scale factor.

A Q15 number represents a value $x$ as an integer $X$ with $x = X / 2^{15}$.

```c
#include <stdint.h>

typedef int16_t q15_t;
#define Q15_ONE  ((q15_t)0x7FFF)

static inline q15_t q15_mul(q15_t a, q15_t b)
{
    int32_t p = (int32_t)a * (int32_t)b;   // Q30
    return (q15_t)(p >> 15);               // back to Q15
}

static inline q15_t float_to_q15(float f) { return (q15_t)(f * 32768.0f); }
```

**Key Points**

- Watch for overflow and saturation; use wider intermediates (`int32_t`, `int64_t`).
- Right-shifting negative signed values is implementation-defined in C (arithmetic shift on most compilers).
- Some cores (Cortex-M4F/M7) have single-precision FPUs; `float` is cheap there, but `double` may still be software-emulated.
- CMSIS-DSP provides optimized fixed-point and floating-point routines for ARM Cortex-M.

### Example: PID Controller in C

A discrete PID controller is a canonical robotics control primitive:

$$u[k] = K_p e[k] + K_i \sum_{j=0}^{k} e[j]\,T_s + K_d \frac{e[k] - e[k-1]}{T_s}$$

```c
#include <stdint.h>

typedef struct {
    float kp, ki, kd;
    float integral;
    float prev_error;
    float out_min, out_max;
} PID;

void pid_init(PID *p, float kp, float ki, float kd, float out_min, float out_max)
{
    p->kp = kp; p->ki = ki; p->kd = kd;
    p->integral = 0.0f; p->prev_error = 0.0f;
    p->out_min = out_min; p->out_max = out_max;
}

float pid_update(PID *p, float setpoint, float measured, float dt)
{
    float error = setpoint - measured;

    float new_integral = p->integral + error * dt;
    float derivative   = (error - p->prev_error) / dt;

    float out = p->kp * error + p->ki * new_integral + p->kd * derivative;

    // Anti-windup: only accept integral update if output is not saturated
    if (out > p->out_max)      { out = p->out_max; }
    else if (out < p->out_min) { out = p->out_min; }
    else                       { p->integral = new_integral; }

    p->prev_error = error;
    return out;
}
```

**Key Points**

- Call `pid_update` from a fixed-rate timer ISR or a periodic RTOS task so `dt` is constant.
- Guard against `dt == 0`.
- Derivative filtering (low-pass) is commonly added to reduce noise sensitivity.
- This is a minimal illustration; production controllers need tuning, filtering, and fault handling.

### Finite State Machines

State machines structure robot behavior and protocol handling in a testable way.

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> HOMING: cmd_home
    HOMING --> READY: limit_switch_hit
    READY --> MOVING: cmd_move
    MOVING --> READY: target_reached
    MOVING --> FAULT: overcurrent
    READY --> FAULT: estop
    FAULT --> IDLE: reset
```

```c
typedef enum { ST_IDLE, ST_HOMING, ST_READY, ST_MOVING, ST_FAULT } State;
typedef enum { EV_NONE, EV_HOME, EV_LIMIT, EV_MOVE, EV_DONE, EV_OVERCURRENT, EV_ESTOP, EV_RESET } Event;

State fsm_step(State s, Event e)
{
    switch (s) {
    case ST_IDLE:   if (e == EV_HOME)  { return ST_HOMING; } break;
    case ST_HOMING: if (e == EV_LIMIT) { return ST_READY;  } break;
    case ST_READY:
        if (e == EV_MOVE)  { return ST_MOVING; }
        if (e == EV_ESTOP) { return ST_FAULT;  }
        break;
    case ST_MOVING:
        if (e == EV_DONE)        { return ST_READY; }
        if (e == EV_OVERCURRENT) { return ST_FAULT; }
        break;
    case ST_FAULT:  if (e == EV_RESET) { return ST_IDLE; } break;
    default:        return ST_FAULT;
    }
    return s;
}
```

### Real-Time Scheduling Approaches

| Approach | Description | Pros | Cons |
| --- | --- | --- | --- |
| Super-loop | Single infinite loop polling flags | Simple, small | Poor timing isolation |
| Interrupt-driven | Work done in ISRs | Low latency | Hard to reason about at scale |
| Cooperative scheduler | Tasks yield voluntarily | Small, predictable | One blocked task stalls all |
| Preemptive RTOS | Priority-based scheduler | Strong timing isolation | Overhead, complexity, priority inversion |

#### FreeRTOS Task Example

```c
#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"

static QueueHandle_t sensor_q;

void sensor_task(void *arg)
{
    TickType_t last = xTaskGetTickCount();
    for (;;) {
        uint16_t sample = read_sensor();
        xQueueSend(sensor_q, &sample, 0);
        vTaskDelayUntil(&last, pdMS_TO_TICKS(10));   // fixed 100 Hz period
    }
}

void control_task(void *arg)
{
    uint16_t sample;
    for (;;) {
        if (xQueueReceive(sensor_q, &sample, portMAX_DELAY) == pdTRUE) {
            run_control(sample);
        }
    }
}

int main(void)
{
    hw_init();
    sensor_q = xQueueCreate(8, sizeof(uint16_t));
    xTaskCreate(sensor_task,  "sensor",  256, NULL, 3, NULL);
    xTaskCreate(control_task, "control", 512, NULL, 4, NULL);
    vTaskStartScheduler();
    for (;;) { }
}
```

Stack sizes in FreeRTOS are specified in words (not bytes) and their units and defaults depend on the port and configuration. Always verify with `uxTaskGetStackHighWaterMark()`.

### Power Management

- **Sleep modes:** Use `WFI` (Wait For Interrupt) or `WFE` to halt the core until an event.
- **Clock gating:** Disable unused peripheral clocks.
- **Duty cycling:** Wake, sample, transmit, sleep.
- **Tickless idle:** RTOS option that suppresses the periodic tick during idle to save power.

```c
void idle_sleep(void)
{
    __asm volatile ("wfi");   // Cortex-M: sleep until interrupt
}
```

Current draw and wake-up latency figures are device-specific and should be measured on the target hardware.

### Watchdogs and Fault Handling

A watchdog timer resets the MCU if firmware fails to service it within a timeout, recovering from hangs.

```c
void main_loop(void)
{
    for (;;) {
        do_work();
        if (system_healthy()) {
            iwdg_kick();       // service watchdog only if all checks pass
        }
    }
}
```

**Key Points**

- Kick the watchdog from a single supervisory point that verifies all critical tasks are alive, not blindly from a timer ISR.
- On Cortex-M, implement `HardFault_Handler` to capture the stacked registers (PC, LR, CFSR) to non-volatile or retained RAM for post-mortem analysis.
- Robotics safety functions (emergency stop, torque disable) should default to a safe state on reset.

### The Preprocessor, Inline Functions, and Compile-Time Checks

```c
#include <assert.h>
#include <stddef.h>

// Compile-time assertion (C11)
_Static_assert(sizeof(MotorState) <= 16, "MotorState too large for message");

// Array length helper
#define ARRAY_LEN(a) (sizeof(a) / sizeof((a)[0]))

// Feature toggles
#ifdef DEBUG_LOG
  #define LOG(...) printf(__VA_ARGS__)
#else
  #define LOG(...) ((void)0)
#endif
```

**Key Points**

- Prefer `static inline` and `enum`/`const` over function-like macros and `#define` constants where possible for type safety and debuggability.
- Use `#include` guards or `#pragma once` (widely supported but non-standard) to avoid double inclusion.
- Use `static` at file scope to limit symbol visibility (internal linkage).

### Undefined and Implementation-Defined Behavior

Common pitfalls that cause elusive embedded bugs:

| Pitfall | Consequence |
| --- | --- |
| Signed integer overflow | UB; compiler may assume it never happens |
| Out-of-bounds array access | Memory corruption |
| Uninitialized locals | Indeterminate values |
| Dereferencing `NULL` | UB (on some MCUs, address 0 is valid memory, so no fault occurs) |
| Strict aliasing violations | Miscompiled code at higher optimization levels |
| Shifting by ≥ type width | UB |
| Missing `volatile` on shared data | Compiler caches value in register; loop never sees change |
| Data races between ISR and main | Torn reads/writes |

Actual observable behavior depends on compiler version, optimization level, and target.

### Coding Standards and Static Analysis

- **MISRA C:** A widely used guideline set for safety- and reliability-critical C (editions such as MISRA C:2012 and its amendments; the standard itself is a purchased document).
- **CERT C:** Secure coding rules from SEI/CMU.
- **Barr Group Embedded C Coding Standard:** Emphasizes bug-reducing style rules for firmware.
- **Tools:** `cppcheck`, `clang-tidy`, `clang --analyze`, PC-lint/FlexeLint, Polyspace, Coverity, and compiler flags such as `-Wall -Wextra -Wconversion -Wshadow -Werror`.
- **Sanitizers:** UBSan and ASan run on host builds (unit tests compiled for x86/x64), not typically on bare-metal targets.

```plaintext
# Example GCC flags for an ARM Cortex-M4F target
arm-none-eabi-gcc -mcpu=cortex-m4 -mthumb -mfloat-abi=hard -mfpu=fpv4-sp-d16 \
  -std=c11 -Os -g3 -ffunction-sections -fdata-sections \
  -Wall -Wextra -Wconversion -Wshadow -Werror \
  -Wl,--gc-sections -Wl,-Map=firmware.map -T linker.ld \
  main.c startup.c -o firmware.elf
```

### Build Systems and Toolchain Workflow

```mermaid
flowchart LR
    A[C sources .c/.h] --> B[Preprocessor]
    B --> C[Compiler -> assembly]
    C --> D[Assembler -> object .o]
    D --> E[Linker + linker script]
    E --> F[ELF firmware.elf]
    F --> G[objcopy -> .bin / .hex]
    G --> H[Flash via SWD/JTAG/UART bootloader]
    F --> I[GDB + OpenOCD debugging]
```

**Common build tooling**

- **Make / CMake:** CMake with an ARM toolchain file is a common modern approach.
- **Vendor IDEs:** STM32CubeIDE, MCUXpresso, Keil, IAR EWARM, Espressif IDF, PlatformIO.
- **Debug hardware:** ST-Link, J-Link, CMSIS-DAP; protocols SWD or JTAG.
- **Flashing:** OpenOCD, `st-flash`, `pyocd`, `esptool.py`, vendor programmers.

**Example CMake toolchain fragment**

```plaintext
set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)
set(CMAKE_C_COMPILER arm-none-eabi-gcc)
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)
set(CMAKE_C_FLAGS_INIT "-mcpu=cortex-m4 -mthumb -mfloat-abi=hard -mfpu=fpv4-sp-d16")
```

### Hardware Abstraction and Layered Architecture

A layered design isolates hardware dependencies so application logic can be unit-tested on a host machine.

```mermaid
flowchart TD
    APP[Application: behavior, state machines] --> SVC[Services: control loops, protocols, logging]
    SVC --> DRV[Drivers: motor, IMU, encoder]
    DRV --> HAL[HAL: GPIO, SPI, I2C, UART, TIM]
    HAL --> HW[MCU registers / peripherals]
```

#### Interface via Function-Pointer Table

```c
typedef struct {
    int  (*init)(void);
    int  (*read)(uint8_t *buf, size_t len);
    int  (*write)(const uint8_t *buf, size_t len);
} SerialPort;

extern const SerialPort uart_port;   // real hardware implementation
extern const SerialPort mock_port;   // host-side test double

void telemetry_send(const SerialPort *port, const uint8_t *msg, size_t n)
{
    port->write(msg, n);
}
```

### Testing Embedded C

- **Host-based unit tests:** Compile hardware-independent modules for the PC and run with frameworks such as Unity, CMocka, or Ceedling; use mocks/fakes for HAL calls.
- **Hardware-in-the-loop (HIL):** Run firmware on the real MCU against simulated sensors/actuators.
- **Simulation/emulation:** QEMU, Renode, and vendor simulators can run firmware without hardware (peripheral coverage varies).
- **On-target assertions:** Lightweight test runners over UART/semihosting.

```c
#include "unity.h"
#include "pid.h"

void test_pid_output_clamped(void)
{
    PID p;
    pid_init(&p, 10.0f, 0.0f, 0.0f, -1.0f, 1.0f);
    float out = pid_update(&p, 100.0f, 0.0f, 0.01f);
    TEST_ASSERT_EQUAL_FLOAT(1.0f, out);
}
```

### Debugging Techniques

| Technique | Purpose |
| --- | --- |
| GDB + SWD/JTAG | Breakpoints, watchpoints, register/memory inspection |
| Semihosting / ITM / SWO | Low-overhead `printf`-style tracing |
| RTT (SEGGER) | Fast real-time logging via debug probe |
| Logic analyzer / oscilloscope | Verify bus timing, PWM, and signal integrity |
| HardFault analysis | Decode fault status registers and stacked PC |
| Map file / `nm` / `objdump` | Investigate symbol placement and code size |
| GPIO toggling | Measure ISR duration or task execution time with a scope |

### Communication with Higher-Level Robotics Software

Embedded C firmware often acts as a real-time peripheral to a higher-level computer (e.g., running ROS 2).

- **Serial framing:** Use start-of-frame markers, length fields, and CRC. Example CRC-8 routine:

```c
uint8_t crc8(const uint8_t *data, size_t len)
{
    uint8_t crc = 0x00;
    while (len--) {
        crc ^= *data++;
        for (uint8_t i = 0; i < 8; i++) {
            crc = (crc & 0x80u) ? (uint8_t)((crc << 1) ^ 0x07u) : (uint8_t)(crc << 1);
        }
    }
    return crc;
}
```

- **micro-ROS:** A ROS 2 client library for MCUs written in C (built on Micro XRCE-DDS), allowing microcontrollers to participate in ROS 2 graphs via an agent process. Supported boards and transports vary by release; check the project documentation.
- **CAN / CANopen:** Common in industrial and mobile robots for motor drives and distributed I/O.
- **Modbus RTU/TCP:** Prevalent in industrial automation.

### Comparison with Other Languages in Embedded Contexts

| Language | Strength | Consideration |
| --- | --- | --- |
| C | Ubiquitous, minimal overhead, universal toolchain support | Manual safety, UB risks |
| C++ | Abstractions (RAII, templates) with zero-overhead potential | Requires discipline (exceptions/RTTI often disabled) |
| Rust | Memory safety without GC | Younger embedded ecosystem, vendor support varies |
| MicroPython | Rapid prototyping | Higher RAM/Flash use, less deterministic timing |
| Ada/SPARK | Strong verification | Smaller community |

### Best Practices Checklist

- Use fixed-width integer types and explicit casts.
- Mark ISR-shared variables `volatile` and protect multi-step accesses with critical sections or atomics.
- Prefer static allocation; bound stack depth and verify with high-water marks.
- Enable strict compiler warnings and treat them as errors.
- Separate hardware access from logic to enable host-side testing.
- Validate all external input (sensor ranges, packet lengths, CRCs).
- Design fail-safe default states for actuators.
- Use a watchdog with meaningful health checks.
- Document register manipulations with reference-manual citations.
- Measure timing and resource usage on real hardware rather than assuming.

**Conclusion**

C remains the foundation of embedded systems for robotics and automation because it offers direct hardware control, predictable resource usage, and universal toolchain support. Mastery involves understanding the memory layout and startup sequence, safe use of `volatile`, interrupts, and fixed-width types, disciplined memory management, and layered design supported by static analysis and testing. Register names, clock values, and peripheral behavior in the examples above are illustrative and must be verified against the specific MCU reference manual and compiler documentation.

**Related Topics**

- C++ for Embedded Systems (RAII, templates, constexpr, `-fno-exceptions`)
- Rust for Embedded Systems (`embedded-hal`, RTIC, Embassy)
- RTOS Internals (scheduling, priority inversion, mutexes, message queues)
- ARM Cortex-M Architecture (NVIC, MPU, exception model)
- Bootloaders and Firmware Update (OTA, secure boot)
- DMA and Peripheral Optimization
- micro-ROS and ROS 2 Integration
- MISRA C Compliance and Static Analysis
- Control Theory Implementation (Kalman filters, motion control)
- Embedded Communication Protocols (CAN, CANopen, Modbus, EtherCAT)
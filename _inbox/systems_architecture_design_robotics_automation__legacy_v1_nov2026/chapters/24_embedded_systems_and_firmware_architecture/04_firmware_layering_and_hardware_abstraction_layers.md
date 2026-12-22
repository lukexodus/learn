## Firmware Layering and Hardware Abstraction Layers


### Scope and Architectural Role

Robotics and automation firmware outlives any single microcontroller, sensor, or motor driver. Hardware changes (silicon shortages, board revisions, sensor substitutions) while control algorithms, safety logic, and communication protocols should remain stable. **Layering** partitions firmware by rate of change and by dependence on hardware. A **Hardware Abstraction Layer (HAL)** is the boundary that hides device-specific register access and peripheral behavior behind a stable, documented software interface.

**Key Points**

- Layers constrain *dependency direction*: higher layers depend on lower layers' interfaces, never on their implementations, and lower layers never depend on higher layers.
- A HAL is a contract (functions, types, timing guarantees, error semantics), not just a wrapper. A wrapper that leaks vendor types, blocking behavior, or interrupt context assumptions is not an abstraction.
- Abstraction has a cost (call overhead, lost peripheral features, indirection). In real-time loops, the abstraction boundary should be placed where that cost is measured and acceptable.
- The goal is *testability and replaceability*: application logic should compile and run on a host PC against mock or simulated HALs.

### Foundational Concepts

- **Layer:** a group of modules with a shared level of abstraction and a defined interface to adjacent layers.
- **Strict layering:** a layer may call only the layer directly beneath it. **Relaxed layering:** a layer may call any lower layer. Embedded systems often use relaxed layering for efficiency, but each skip should be deliberate.
- **Port (interface):** a header declaring operations and types that a module requires or provides.
- **Adapter (driver/implementation):** code that implements a port for a specific target.
- **Dependency inversion:** high-level policy defines the interface it needs, and low-level modules implement it, so source-code dependency points toward the policy and not toward the hardware.
- **BSP (Board Support Package):** startup code, linker scripts, clock configuration, pin multiplexing, and board-level glue for one specific board.
- **CMSIS:** Arm's vendor-independent software interface standard for Cortex-M cores (core register access, NVIC functions, device header conventions, and optionally DSP/RTOS APIs).

### Reference Layer Model

```mermaid
flowchart TD
    APP["Application Layer: mission logic, state machines, behaviors"]
    SVC["Services/Middleware Layer: RTOS, comms stack, logging, config, parameter store"]
    DEV["Device Driver Layer: IMU, motor driver, encoder, radio, flash, display"]
    HAL["Hardware Abstraction Layer: GPIO, UART, SPI, I2C, ADC, PWM, timers, DMA, CAN"]
    LL["Low-Level Drivers / Vendor SDK / CMSIS: register access"]
    HW["Hardware: MCU, peripherals, board"]
    APP --> SVC
    APP --> DEV
    SVC --> DEV
    SVC --> HAL
    DEV --> HAL
    HAL --> LL
    LL --> HW
    BSP["BSP: startup, linker script, clocks, pinmux"] --> LL
    BSP --> HW
```

| Layer | Responsibility | Depends on | Changes when |
| --- | --- | --- | --- |
| **Application** | Behaviors, mission sequencing, control policy, safety state machine | Services, device interfaces | Product requirements change |
| **Services / Middleware** | Scheduler, message bus, protocol stacks (CAN open, MAVLink, micro-ROS), logging, parameters, bootloader interface | Device and HAL interfaces | Infrastructure or protocol changes |
| **Device Drivers** | Sensor/actuator-specific logic built on bus abstractions (an IMU driver uses `spi_xfer`, not `SPI1->DR`) | HAL interfaces | A part is replaced or revised |
| **HAL** | Uniform peripheral API with documented semantics | Vendor low-level code | MCU family changes |
| **Low-level / vendor SDK / CMSIS** | Register definitions, vendor peripheral routines | Hardware | Silicon revision, vendor updates |
| **BSP** | Board-specific init and pin assignments | Hardware, vendor SDK | Board layout changes |

**Rule of thumb:** a change of *sensor* should touch only the device driver. A change of *MCU* should touch only the HAL implementation and BSP. A change of *behavior* should touch only the application.

### Layering Rules and Dependency Direction

1. **No upward calls by direct reference.** A driver that needs to notify the application uses a registered callback, an event queue, or an RTOS primitive. The callback type is defined by the lower layer.
2. **No hardware identifiers above the HAL.** Register names, vendor `#include` headers, and chip-specific types (`GPIO_TypeDef*`) must not appear in application or service code.
3. **Pin and peripheral assignment lives in the BSP or board configuration**, not in drivers. A driver receives a *handle* or *descriptor* at init.
4. **Interfaces declare their contract**: blocking or non-blocking, ISR-safe or not, timeout semantics, reentrancy, ownership of buffers, units, and error codes.
5. **One owner per resource.** Each peripheral instance is owned by exactly one driver or service, enforced by the init API.
6. **Layer-boundary enforcement is automated**: include-path restrictions in the build system, static analysis, or dependency-check scripts, since discipline alone erodes.

### Hardware Abstraction Layer Design

#### Abstraction Granularity

| Approach | Description | Advantage | Drawback |
| --- | --- | --- | --- |
| **Register-level wrapper** | Thin functions over registers | Minimal overhead | Still hardware-shaped; weak portability |
| **Peripheral-class abstraction** | `uart_*`, `spi_*`, `gpio_*` with a common semantic model | Portable across MCUs | Lowest-common-denominator features |
| **Capability-based abstraction** | Core API plus optional capability queries/extensions | Exposes advanced features safely | More API surface |
| **Functional abstraction** | Domain-level interfaces (`motor_set_torque`, `imu_read`) | Highest application portability | Requires careful ownership of semantics |

Typical practice uses **peripheral-class abstraction beneath device drivers** and **functional abstraction above them**. Use capability queries or extension structs for platform-specific high-value features (for example advanced timer break inputs) rather than discarding them.

#### Interface Contract Elements

Every HAL function should specify:

- **Preconditions** (initialized? clock enabled? valid handle?)
- **Blocking behavior** and maximum duration
- **Thread/ISR context** in which it may be called
- **Memory ownership** of passed buffers during asynchronous operations
- **Error reporting** (return codes in a uniform enum, never silent failure)
- **Units and ranges** for all physical quantities

**Example: peripheral-class HAL header (SPI)**

```c
/* hal_spi.h -- platform-independent port */
#ifndef HAL_SPI_H
#define HAL_SPI_H

#include <stddef.h>
#include <stdint.h>

typedef enum {
    HAL_OK = 0,
    HAL_ERR_PARAM,
    HAL_ERR_BUSY,
    HAL_ERR_TIMEOUT,
    HAL_ERR_IO,
    HAL_ERR_UNSUPPORTED
} hal_status_t;

typedef enum { HAL_SPI_MODE0, HAL_SPI_MODE1, HAL_SPI_MODE2, HAL_SPI_MODE3 } hal_spi_mode_t;

typedef struct {
    uint32_t       max_hz;       /* upper bound; HAL picks nearest <= value */
    hal_spi_mode_t mode;
    uint8_t        bits;         /* word size, 8 for most devices */
} hal_spi_cfg_t;

typedef struct hal_spi hal_spi_t;            /* opaque; defined by the port */

typedef void (*hal_spi_done_cb)(void *ctx, hal_status_t result);

/* Blocking transfer. Task context only. tx or rx may be NULL. */
hal_status_t hal_spi_xfer(hal_spi_t *s, const uint8_t *tx, uint8_t *rx,
                          size_t len, uint32_t timeout_ms);

/* Non-blocking transfer. Buffers must remain valid until cb fires.
   cb runs in ISR context; it must be short and non-blocking. */
hal_status_t hal_spi_xfer_async(hal_spi_t *s, const uint8_t *tx, uint8_t *rx,
                                size_t len, hal_spi_done_cb cb, void *ctx);

hal_status_t hal_spi_configure(hal_spi_t *s, const hal_spi_cfg_t *cfg);

#endif
```

The opaque `hal_spi_t` prevents upper layers from reaching into vendor structures. Each port (`hal_spi_stm32.c`, `hal_spi_nrf.c`, `hal_spi_host_mock.c`) provides the definition.

### Implementation Patterns in C

#### Pattern 1: Link-Time Selection (Static Binding)

The build system selects exactly one implementation file per target. There is no runtime cost and no function-pointer indirection, and the compiler can inline across the boundary with LTO.

```text
hal/
  include/hal_spi.h
  ports/
    stm32f4/hal_spi.c
    nrf52/hal_spi.c
    host/hal_spi.c        # mock for PC tests
```

```cmake
# CMake sketch
set(HAL_PORT "stm32f4" CACHE STRING "HAL port directory")
add_library(hal STATIC ports/${HAL_PORT}/hal_spi.c ports/${HAL_PORT}/hal_gpio.c)
target_include_directories(hal PUBLIC include)
```

**Preferred when** the hardware is fixed at build time, which covers most embedded products.

#### Pattern 2: Function-Pointer Vtable (Runtime Binding)

Use when multiple implementations coexist at runtime (for example an IMU on internal SPI or via an I²C expander, or a simulated actuator alongside real ones).

```c
/* Bus-agnostic transport interface used by device drivers */
typedef struct bus_ops {
    hal_status_t (*write)(void *ctx, uint8_t reg, const uint8_t *buf, size_t n);
    hal_status_t (*read) (void *ctx, uint8_t reg, uint8_t *buf, size_t n);
} bus_ops_t;

typedef struct { const bus_ops_t *ops; void *ctx; } bus_t;

/* IMU driver depends only on bus_t, not on SPI or I2C */
typedef struct { bus_t bus; float accel_scale; } imu_t;

hal_status_t imu_read_accel(imu_t *d, float out_g[3])
{
    uint8_t raw[6];
    hal_status_t st = d->bus.ops->read(d->bus.ctx, 0x3B, raw, sizeof raw);
    if (st != HAL_OK) return st;
    for (int i = 0; i < 3; i++) {
        int16_t v = (int16_t)((raw[2*i] << 8) | raw[2*i + 1]);
        out_g[i] = (float)v * d->accel_scale;
    }
    return HAL_OK;
}
```

The cost is one indirect call per access, which is typically negligible against bus transaction time but should be measured in 10+ kHz loops.

#### Pattern 3: Compile-Time Polymorphism with Inline Functions or Macros

For very hot paths (GPIO toggles, PWM compare updates), declare the HAL function `static inline` in a port-specific header selected by the build, so the abstraction compiles to a single store instruction.

```c
/* hal_gpio.h */
#include "hal_gpio_port.h"   /* provides static inline hal_gpio_write()/toggle() */
```

```c
/* ports/stm32f4/hal_gpio_port.h */
static inline void hal_gpio_write(hal_pin_t p, int level)
{
    p.port->BSRR = level ? (uint32_t)p.mask : ((uint32_t)p.mask << 16);
}
```

#### Pattern 4: Descriptor Tables and Board Configuration

Pin and peripheral assignment is data, not code. Keep it in a board file.

```c
/* board_robot_v2.c */
const hal_pin_t  PIN_MOTOR_EN   = { GPIOB, GPIO_PIN_4 };
const hal_pin_t  PIN_IMU_CS     = { GPIOA, GPIO_PIN_15 };
hal_spi_t        *const BUS_IMU = &spi1_instance;   /* defined by port */
```

A board revision that moves a signal changes only this file.

#### Pattern 5: Callback and Event Inversion

Lower layers publish events. Upper layers subscribe.

```c
typedef void (*encoder_index_cb)(void *ctx, uint32_t timestamp_us);
void encoder_set_index_callback(encoder_t *e, encoder_index_cb cb, void *ctx);
```

The ISR-level callback should enqueue or notify, not compute.

#### Pattern 6: Functional (Domain) Interfaces for the Application

The application programs against the robot's logical resources:

```c
typedef struct {
    hal_status_t (*enable)(void *self, bool on);
    hal_status_t (*set_torque_nm)(void *self, float tau);
    hal_status_t (*get_state)(void *self, float *pos_rad, float *vel_rad_s);
    void *self;
} actuator_t;
```

A BLDC servo, a stepper with closed-loop encoder, and a simulated actuator all implement `actuator_t`. Control code is unchanged across them. Units (`rad`, `Nm`, `rad/s`) are encoded in the names.

### Handling Asynchrony, Concurrency, and Real-Time Constraints

An abstraction that ignores timing is unsafe in robotics. Define these policies in the HAL contract:

| Concern | Policy |
| --- | --- |
| **Blocking calls** | Provide timeouts on every blocking function. Never wait forever |
| **ISR safety** | Mark each function as `ISR-safe` or `task-only`. Name or tag them (`hal_gpio_write_isr`) if the distinction is easy to violate |
| **Reentrancy / locking** | Define whether a bus handle is guarded by a mutex inside the HAL or by the caller. Shared buses (multiple SPI devices) need arbitration |
| **Buffer ownership** | During async DMA transfers, the caller must not modify buffers. Document who frees them |
| **Latency budget** | Record worst-case duration of each HAL call under the target's clocking [Inference: measure per platform, since wait states and bus contention change results] |
| **Determinism** | Avoid dynamic allocation in HAL calls. Preallocate all handles and buffers statically |

**Example: shared bus with device-level locking**

```c
typedef struct {
    hal_spi_t *bus;
    hal_pin_t  cs;
    osMutexId_t lock;        /* RTOS mutex shared by all devices on this bus */
} spi_device_t;

hal_status_t spi_device_xfer(spi_device_t *d, const uint8_t *tx, uint8_t *rx, size_t n)
{
    if (osMutexAcquire(d->lock, 10) != osOK) return HAL_ERR_BUSY;
    hal_gpio_write(d->cs, 0);
    hal_status_t st = hal_spi_xfer(d->bus, tx, rx, n, 5);
    hal_gpio_write(d->cs, 1);
    osMutexRelease(d->lock);
    return st;
}
```

### Vendor HAL Ecosystems and the Layering Decision

| Option | Characteristics | Typical position in the stack |
| --- | --- | --- |
| **Direct register access** | Maximum control and efficiency, least portable, most error-prone | Inside the LL/port layer |
| **CMSIS** (core and device headers) | Standardized core access (NVIC, SysTick, intrinsics) and register definitions | Foundation under everything on Cortex-M |
| **Vendor HAL/LL** (STM32 HAL and LL, NXP MCUXpresso SDK, Nordic nrfx, Raspberry Pi Pico SDK, ESP-IDF) | Convenient, tested, device-specific, API shapes vary widely | Used *inside* your HAL port, not exposed above it |
| **Cross-vendor frameworks** (Zephyr device model, Mbed OS, Arduino core) | Common APIs across many boards, device-tree or board-config driven | Can serve as the HAL for the whole project |
| **Rust embedded-hal ecosystem** | Trait-based abstractions (`embedded-hal` traits) with per-chip HAL crates and async variants | Language-level HAL via traits |

**Design guidance**

- Wrap the vendor HAL inside your port so that vendor churn (API renames, deprecations) is contained. This also lets you replace the vendor HAL with LL or register code in the few places where performance requires it.
- When adopting a framework such as Zephyr, treat its device model as the HAL and write device drivers against it. The framework's API becomes the stable boundary.
- Verify vendor library behavior and API names against the version in use, since they differ between releases.

#### Zephyr as a Layered HAL Reference

Zephyr's structure illustrates the pattern at scale [verify details against the installed Zephyr version]:

- **Devicetree** describes hardware (buses, pins, peripherals, child devices) as data.
- **Kconfig** selects features and drivers at build time.
- **Driver APIs** (`gpio_pin_set_dt()`, `i2c_write_read()`, `spi_transceive()`) are generic and take `struct device *` handles resolved from devicetree nodes.
- **Out-of-tree drivers and applications** reference devicetree aliases (such as `imu0`), not pin numbers.

```c
#include <zephyr/kernel.h>
#include <zephyr/drivers/gpio.h>

static const struct gpio_dt_spec led = GPIO_DT_SPEC_GET(DT_ALIAS(led0), gpios);

int main(void)
{
    if (!gpio_is_ready_dt(&led)) return -1;
    gpio_pin_configure_dt(&led, GPIO_OUTPUT_ACTIVE);
    for (;;) { gpio_pin_toggle_dt(&led); k_msleep(500); }
}
```

#### Rust `embedded-hal` Traits (Illustrative)

```rust
use embedded_hal::spi::SpiDevice;

pub struct Imu<SPI> { spi: SPI }

impl<SPI: SpiDevice> Imu<SPI> {
    pub fn new(spi: SPI) -> Self { Self { spi } }
    pub fn who_am_i(&mut self) -> Result<u8, SPI::Error> {
        let mut buf = [0x75 | 0x80, 0x00];
        self.spi.transfer_in_place(&mut buf)?;
        Ok(buf[1])
    }
}
```

The driver is generic over any type implementing the `SpiDevice` trait, which is the Rust analogue of the C port/adapter pattern. Trait names and signatures differ across `embedded-hal` major versions, so confirm the version in use.

### Application-Layer Structure: Architectural Styles

| Style | Description | Fit |
| --- | --- | --- |
| **Super-loop (cooperative)** | Main loop polls tasks sequentially, ISRs set flags | Small systems with simple timing |
| **Time-triggered / scheduler-based** | Fixed-rate tick dispatches tasks at set periods | Deterministic control loops |
| **RTOS task-based** | Prioritized preemptive tasks with queues and mutexes | Mixed-rate, multi-function robots |
| **Event-driven / actor model** | Active objects with message queues and state machines | Reactive behaviors, protocol handling |
| **Publish/subscribe message bus** | Decoupled producers and consumers (micro-ROS, uORB-style, Zbus) | Larger systems with many sensors and consumers |

A common robotics arrangement: a high-priority **control task or ISR** runs fixed-rate loops using only HAL and device drivers, a mid-priority **estimation task** fuses sensors, and a low-priority **supervisor/behavior task** runs state machines and communications. Time-critical paths avoid crossing slow service layers.

### Cross-Cutting Concerns

These span layers and need explicit interfaces so they do not create hidden dependencies:

- **Time:** a single monotonic time source (`time_now_us()`) provided by the HAL and consumed everywhere. Never let each driver read its own timer.
- **Logging and tracing:** a logging service with compile-time levels and a back end that can be silenced or redirected (UART, SWO, RAM ring). Logging calls must be safe at the contexts where they are used.
- **Error handling:** uniform status codes plus a fault manager that classifies faults (recoverable, degrade, safe-stop) and drives the safety state machine.
- **Configuration and calibration:** a parameter store (flash, EEPROM) behind an interface, with versioning and CRC. Device drivers receive calibration through structs, not globals.
- **Assertions and fault hooks:** a project-level `ASSERT` macro that routes to the fault manager and forces a defined safe state.
- **Safety path:** hardware safety mechanisms (break inputs, STO, watchdogs) are configured in the lowest layers and reported upward. They are never solely dependent on application-layer code.

### Build System and Repository Organization

```text
firmware/
├── app/                    # application layer (portable C/C++)
│   ├── behaviors/
│   └── control/
├── services/               # RTOS glue, comms stacks, logging, params
├── drivers/                # device drivers (imu_xxx, motor_drv_xxx)
│   └── include/
├── hal/
│   ├── include/            # portable HAL headers (the contract)
│   └── ports/
│       ├── stm32f4/
│       ├── nrf52/
│       └── host/           # mock/sim port for PC builds
├── bsp/
│   ├── board_robot_v1/     # startup, linker script, pinmux, clock init
│   └── board_robot_v2/
├── third_party/            # vendor SDK, CMSIS, RTOS (pinned versions)
├── tests/
│   ├── unit/               # host-run tests against mock HAL
│   └── hil/                # hardware-in-the-loop tests
└── cmake/                  # toolchain files, target selection
```

Build practices:

- **Toolchain files per target** (`arm-none-eabi.cmake`, `host-gcc.cmake`) with one top-level selection of `BOARD` and `HAL_PORT`.
- **Include directories are scoped per layer** (`target_include_directories(... PRIVATE)` versus `PUBLIC`) so the application cannot include vendor headers.
- **Pin third-party versions** and record them. Vendor SDK updates change behavior.
- **Same application sources build for the host**, where the host port supplies mock peripherals backed by simulated models.

### Testing Strategy Across Layers

| Level | Target | What it verifies | Technique |
| --- | --- | --- | --- |
| **Unit** | Host | Algorithms, state machines, parsers, protocol framing | Mock HAL, fake time source |
| **Driver** | Host | Register-sequence correctness against datasheet | Mock bus recording transactions, scripted responses |
| **Integration (SIL)** | Host | Control loops against plant models | Simulated actuators and sensors via `actuator_t` and bus mocks |
| **HAL port** | Target | Timing, interrupt behavior, DMA | On-target tests with loopback wiring, logic analyzer |
| **HIL** | Target + simulator | Full firmware against emulated plant/sensors | Real firmware, simulated analog/digital I/O |
| **System** | Robot | Behavior under real conditions and faults | Field testing, fault injection |

**Example: mock bus for driver tests**

```c
/* tests/mock_bus.c */
typedef struct { uint8_t reg; uint8_t data[16]; size_t n; } expected_read_t;

static const expected_read_t *script; static size_t script_idx;

static hal_status_t mock_read(void *ctx, uint8_t reg, uint8_t *buf, size_t n)
{
    const expected_read_t *e = &script[script_idx++];
    ASSERT_EQ(e->reg, reg);            /* driver addressed the right register */
    ASSERT_EQ(e->n, n);
    memcpy(buf, e->data, n);
    return HAL_OK;
}
static const bus_ops_t MOCK_OPS = { .read = mock_read, .write = NULL };
```

A driver verified against a scripted bus still needs on-target validation, because bus timing, electrical behavior, and silicon errata are not modeled.

### Layer Interaction Sequence

```mermaid
sequenceDiagram
    participant APP as Application (behavior)
    participant ACT as actuator_t (functional interface)
    participant DRV as Motor driver (device layer)
    participant HAL as HAL (SPI/PWM/GPIO)
    participant HW as Hardware
    APP->>ACT: set_torque_nm(0.8)
    ACT->>DRV: convert N*m to phase current command
    DRV->>HAL: hal_spi_xfer(driver IC command)
    HAL->>HW: SPI transaction
    HW-->>HAL: status register
    HAL-->>DRV: HAL_OK
    DRV->>HAL: pwm_set_duty(...)
    HAL->>HW: update timer compare
    DRV-->>ACT: HAL_OK
    ACT-->>APP: HAL_OK
    Note over APP,HW: A hardware fault is latched by timer break logic and reported upward through a callback or event
```

### Illustration: Layer Dependency Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" width="900" height="460" role="img">
<title>Firmware layering (svg_diagram)</title>
<rect x="0" y="0" width="900" height="460" fill="#ffffff" />
<text x="20" y="30" font-family="monospace" font-size="16" fill="#111111">Firmware layering (svg_diagram)</text>
<rect x="150" y="50" width="600" height="55" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="450" y="82" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">Application: behaviors, state machines, control policy</text>
<rect x="150" y="125" width="600" height="55" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="450" y="157" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">Services: RTOS, comms, logging, parameters</text>
<rect x="150" y="200" width="600" height="55" rx="6" fill="#fff4e0" stroke="#333333" />
<text x="450" y="232" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">Device drivers: IMU, motor driver, encoder, radio</text>
<rect x="150" y="275" width="600" height="55" rx="6" fill="#fde8e8" stroke="#333333" />
<text x="450" y="307" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">HAL: GPIO, SPI, I2C, UART, ADC, PWM, timers, DMA</text>
<rect x="150" y="350" width="600" height="55" rx="6" fill="#f3e8fd" stroke="#333333" />
<text x="450" y="382" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">HAL ports: vendor SDK / LL / CMSIS / registers</text>
<rect x="780" y="125" width="100" height="205" rx="6" fill="#f5f5f5" stroke="#333333" />
<text x="830" y="215" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">BSP</text>
<text x="830" y="235" text-anchor="middle" font-family="monospace" font-size="10" fill="#111111">pinmux,</text>
<text x="830" y="250" text-anchor="middle" font-family="monospace" font-size="10" fill="#111111">clocks, boot</text>
<rect x="20" y="50" width="100" height="355" rx="6" fill="#ffffff" stroke="#333333" stroke-dasharray="5,4" />
<text x="70" y="220" text-anchor="middle" font-family="monospace" font-size="11" fill="#111111">Cross-cutting</text>
<text x="70" y="238" text-anchor="middle" font-family="monospace" font-size="10" fill="#111111">time, log,</text>
<text x="70" y="252" text-anchor="middle" font-family="monospace" font-size="10" fill="#111111">faults, assert</text>
<line x1="450" y1="105" x2="450" y2="123" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<line x1="450" y1="180" x2="450" y2="198" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<line x1="450" y1="255" x2="450" y2="273" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<line x1="450" y1="330" x2="450" y2="348" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />

<text x="450" y="435" text-anchor="middle" font-family="monospace" font-size="11" fill="`#111111`">Dependencies point downward; upward notification uses callbacks or events defined by the lower layer.</text>

</svg>

### Migration and Portability Workflow

Porting a firmware base to a new MCU, using the layered design:

1. **Freeze the HAL contract.** Confirm that the interface headers cover required semantics (timeouts, ISR safety, DMA ownership).
2. **Create the new BSP**: startup file, linker script, clock tree, pin multiplexing, memory map.
3. **Implement the HAL port** peripheral by peripheral, in dependency order: clock and time source, GPIO, UART (for logging), then timers, buses, ADC, DMA, CAN.
4. **Run the HAL port test suite** on target (loopback tests, timing measurements).
5. **Bring up device drivers** one at a time with logic-analyzer verification.
6. **Re-measure timing budgets** (interrupt latency, control-loop jitter, bus throughput), since the abstraction cost and peripheral behavior differ [Inference: new silicon can alter worst-case behavior even when the API is unchanged].
7. **Revalidate safety mechanisms** (watchdog, break inputs, brownout behavior), because these are device-specific and are not fully captured by the portable interface.

### Abstraction Costs and Trade-offs

| Cost | Detail | Mitigation |
| --- | --- | --- |
| **Call overhead** | Extra function calls or indirect jumps | Static binding, `static inline` ports, LTO |
| **Lost features** | Common-denominator APIs hide advanced peripherals | Capability queries, extension headers, or bypass in a clearly marked "platform-specific" module |
| **Code size** | Vtables, generic code paths, vendor HAL bloat | Link-time garbage collection (`-ffunction-sections -Wl,--gc-sections`), LL-based ports |
| **Timing opacity** | Wrapped calls hide worst-case latency | Document and test WCET per HAL function |
| **Leaky abstractions** | Blocking or interrupt behavior differs per port | Contract tests that every port must pass |
| **Over-engineering** | Layers with no second implementation in sight | Introduce an interface when a second implementation or a test mock is needed, not before |

A pragmatic rule: **abstract at the boundaries that actually vary or need to be tested**, and keep the fast inner loops (current control, PWM update) as close to hardware as the measured budget demands, expressed through inline port functions.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Vendor types leaking above HAL | Application won't compile for the host or another MCU | Opaque handles, scoped include paths |
| Application reading registers "just this once" | Hidden hardware dependency, untestable code | Enforce with include rules and code review |
| Global state shared between layers | Order-dependent init bugs, race conditions | Explicit handles, single owner per resource |
| Hard-coded pin numbers inside drivers | A board revision requires edits in many files | Board descriptor tables |
| Blocking calls without timeouts | Control loop stalls on a failed peripheral | Mandatory timeouts, fault escalation |
| HAL assumes task context but is called from an ISR | Deadlocks, corrupted RTOS state | Mark ISR-safe functions explicitly and assert context |
| Callback runs heavy code in ISR context | Missed deadlines | Callbacks enqueue and defer |
| Mock HAL diverges from real behavior | Tests pass, hardware fails | Contract tests run on both mock and real ports |
| Initialization order implicit | Intermittent boot failures | Explicit init sequence with dependency checks and status reporting |
| Safety logic placed only in the application layer | Fault not handled if application hangs | Hardware-enforced safe state plus independent watchdog supervision |
| Premature generalization | Unused abstraction layers add complexity | Add interfaces when a second implementation exists |
| Drivers depend on a specific RTOS API | Cannot run on bare metal or host | Use an OS abstraction layer (OSAL) for mutex, queue, delay |

### Operating System Abstraction Layer (OSAL)

When firmware must run on different RTOSes, or on the host for testing, an **OSAL** provides a thin interface to threading and synchronization primitives. CMSIS-RTOS2 is an existing standardized API for this purpose on Arm targets.

```c
/* osal.h */
typedef struct osal_mutex osal_mutex_t;
typedef struct osal_queue osal_queue_t;

osal_mutex_t *osal_mutex_create(void);
int  osal_mutex_lock(osal_mutex_t *m, uint32_t timeout_ms);
void osal_mutex_unlock(osal_mutex_t *m);

osal_queue_t *osal_queue_create(size_t item_size, size_t depth);
int  osal_queue_send(osal_queue_t *q, const void *item, uint32_t timeout_ms);
int  osal_queue_send_from_isr(osal_queue_t *q, const void *item);
int  osal_queue_recv(osal_queue_t *q, void *item, uint32_t timeout_ms);
```

Ports (FreeRTOS, Zephyr, CMSIS-RTOS2, POSIX for host) implement the interface. Drivers and services include only `osal.h`.

### Design Checklist

- [ ] Every layer has a written responsibility and a defined list of allowed dependencies
- [ ] No vendor or register-level identifiers appear above the HAL port
- [ ] All HAL functions document blocking behavior, context safety, ownership, units, and errors
- [ ] Pin/peripheral assignments live exclusively in BSP/board configuration
- [ ] Upward communication uses callbacks, events, or queues
- [ ] A host-port builds and runs unit tests for application and drivers
- [ ] Contract tests run against every HAL port
- [ ] Timing of HAL calls on hot paths is measured and recorded
- [ ] Safety mechanisms exist in hardware and are verified independently of application code
- [ ] Third-party and vendor SDK versions are pinned
- [ ] Initialization order and failure handling are explicit

**Conclusion**

Firmware layering separates policy from mechanism so that robot behavior, device-specific logic, and silicon details can evolve independently. A well-designed HAL is a documented contract that covers timing, concurrency, ownership, and error semantics, and is implemented per platform through static binding, vtables, or inline ports according to measured cost. Combined with board-level configuration, an OS abstraction layer, host-based mocks, and contract tests, this structure yields firmware that is portable across MCUs, testable without hardware, and maintainable over a multi-year product lifecycle, while still allowing performance-critical paths to stay close to the hardware.

**Related Topics**

- Bootloaders, secure boot, and firmware update (OTA/DFU) architecture
- RTOS selection, task design, and priority assignment
- Device tree and Kconfig-based hardware description (Zephyr)
- Rust embedded ecosystem (`embedded-hal`, RTIC, Embassy)
- Hardware-in-the-loop and software-in-the-loop test infrastructure
- Memory architecture: linker scripts, memory maps, MPU configuration
- Real-time communication stacks (CAN/CANopen, EtherCAT, micro-ROS)
- Functional safety architecture (IEC 61508, ISO 13849) and partitioning
- Static analysis, MISRA C compliance, and architectural conformance checking
- Power management and low-power state machines
## Hardware Abstraction Layers and Board Support Packages


### 1. Overview and Motivation

Firmware ultimately manipulates **memory-mapped registers**, hardware control points at fixed addresses whose bit fields configure clocks, pins, timers, converters, and communication peripherals. Code that touches those registers directly is fast and transparent, but it ties the application to one MCU family, one board layout, and one vendor's peripheral design. When the silicon is discontinued, a hardware revision moves a pin, or a second product needs the same control algorithm on a different MCU, tightly coupled code must be rewritten and re-verified.

Two complementary constructs manage this coupling:

- **Hardware Abstraction Layer (HAL)**: a software interface that presents hardware capabilities (digital I/O, PWM, ADC, serial buses, timers) through a stable, hardware-independent API. The HAL implementation hides register-level details behind that API.
- **Board Support Package (BSP)**: the collection of code, configuration, and build assets that adapts a software platform to one *specific board*. It contains startup code, linker scripts, clock and pin configuration, board-specific initialization, and drivers for on-board components (LEDs, buttons, sensors, external memory, transceivers).

A useful rule of thumb: the HAL answers "**what can this MCU do?**" through a uniform API, while the BSP answers "**how is this particular board wired and configured?**"

**Key Points**

- Abstraction is a trade-off. It buys portability, testability, and separation of concerns, and it costs some code size, execution time, and access to unusual hardware features.
- Layering works only when dependencies point in one direction: application code depends on abstract interfaces, and hardware-specific code implements them.
- A well-designed HAL makes the control and application code **testable on a host computer** with fake hardware, which is a major benefit for robotics software.
- The BSP is where board-specific knowledge lives (pin assignments, oscillator frequency, power sequencing, board revision differences), and it should be the only place that changes when the board changes.
- Vendor-provided HALs and open frameworks (CMSIS, STM32 HAL/LL, Zephyr, ESP-IDF, `embedded-hal`) cover much of this need, but the project still owns the abstraction boundary that its application code depends on.

### 2. Layered Software Architecture

```mermaid
flowchart TB
    APP["Application: motion control, state machines, safety logic"]
    MW["Middleware: RTOS, filesystem, protocol stacks (CANopen, Modbus, TCP/IP), motor-control library"]
    DEVDRV["Device drivers: IMU, encoder IC, gate driver, EEPROM, transceiver"]
    HAL["HAL: GPIO, UART, SPI, I2C, CAN, ADC, PWM, timer, DMA interfaces"]
    BSP["BSP: board init, pin map, clock tree, memory map, board-level services"]
    REG["Register layer: CMSIS device headers, vendor low-level drivers"]
    HW["Hardware: MCU, peripherals, board components"]
    APP --> MW
    APP --> DEVDRV
    MW --> HAL
    DEVDRV --> HAL
    HAL --> REG
    BSP --> HAL
    BSP --> REG
    REG --> HW
```

| Layer | Responsibility | Depends on | Changes when |
| --- | --- | --- | --- |
| Application | Robot behavior, control laws, safety state machine | Middleware, HAL interfaces, device-driver interfaces | Requirements change |
| Middleware | Reusable services: scheduling, protocols, filters | HAL/OS abstraction | Protocol or stack version changes |
| Device drivers | Talk to external ICs through a bus abstraction | Bus HAL interfaces | The external part changes |
| HAL | Uniform API for MCU peripherals | Register layer | The MCU family changes |
| BSP | Wiring, clocks, board init, on-board resources | HAL, register layer | The board or its revision changes |
| Register layer | Bit-level access, vendor headers | Silicon | The silicon changes |

**Dependency direction** is the essential design constraint. The application should compile against header files describing *capabilities* (`hal_pwm.h`, `hal_adc.h`) and never include a vendor header such as `stm32f4xx.h`. Enforcing this with include-path rules or a build-time check catches accidental coupling early.

### 3. Terminology and the Ecosystem

| Term | Meaning |
| --- | --- |
| **HAL** | Portable API over peripherals. Vendors ship their own (STM32 HAL, TI DriverLib), and projects often write a thinner one of their own |
| **LL (low-layer) driver** | Thin, near-register inline functions provided by a vendor, with little abstraction and low overhead |
| **CMSIS** | Arm's Cortex Microcontroller Software Interface Standard. CMSIS-Core defines core access (NVIC, SysTick, intrinsics), and CMSIS device headers define register structs. CMSIS-Driver defines generic driver APIs for UART, SPI, I2C, CAN, Ethernet, and USB. CMSIS-RTOS2 defines an RTOS API, and CMSIS-Pack packages device support |
| **SDK** | Vendor bundle of HAL, examples, middleware, and board files (MCUXpresso SDK, nRF Connect SDK, ESP-IDF) |
| **BSP** | Board-level adaptation. Vendors ship BSPs for their evaluation boards, and products need their own |
| **MCAL (AUTOSAR)** | Microcontroller Abstraction Layer in the AUTOSAR automotive architecture: standardized drivers (Port, Dio, Adc, Pwm, Gpt, Spi, Can) beneath an ECU Abstraction Layer |
| **Device tree** | A declarative hardware description (Zephyr, Linux) listing peripherals, pins, and devices, from which build tooling generates configuration |
| **OSAL** | Operating System Abstraction Layer, a portability layer over RTOS primitives (threads, mutexes, queues, timers) |
| **`embedded-hal`** | The Rust ecosystem's trait-based HAL interfaces, implemented per chip by HAL crates and consumed by platform-agnostic driver crates |

Common HAL styles and trade-offs:

| Approach | Abstraction level | Overhead | Portability | Notes |
| --- | --- | --- | --- | --- |
| Direct register access (CMSIS headers) | None | Minimal | None | Maximum control and visibility |
| Vendor LL drivers | Very low | Minimal | Vendor-specific | Good for time-critical paths |
| Vendor HAL (e.g., STM32 HAL) | Medium | Moderate, since generic handles, state machines, and argument checks add cycles and code size | Within one vendor's families, mostly | Convenient. Timing visibility varies, and behavior may vary between library versions |
| Cross-vendor framework (Zephyr, Mbed OS, Arduino API) | High | Moderate to high | Broad | Standardized APIs. Advanced peripheral features may be reachable only through vendor extensions |
| Project-owned HAL over vendor drivers | Chosen by the team | Chosen by the team | Chosen by the team | The dependable long-term boundary for product code |

### 4. Designing a HAL

#### 4.1 Design principles

1. **Program to capabilities, not chips.** Define the interface by what the application needs (`pwm_set_duty(channel, fraction)`), not by what a specific timer offers.
2. **Dependency inversion.** High-level logic depends on an abstract interface. Low-level modules implement it.
3. **Small, cohesive interfaces.** One header per peripheral class (GPIO, PWM, ADC, serial) beats a monolithic `hal.h` that forces every consumer to depend on everything.
4. **Explicit ownership and lifecycle.** Define who initializes a peripheral, how resources are claimed and released, and whether re-initialization is legal.
5. **Uniform error handling.** Return a status code (or a result type) from every operation that can fail, and define timeouts for every operation that can block.
6. **Explicit execution context.** Document whether each function is callable from an ISR, whether it can block, and whether it is thread-safe.
7. **Physical units at the boundary where practical.** Use engineering units for higher-level HAL layers (amperes, volts, radians, microseconds) and raw counts only inside the implementation, with conversion constants owned by the BSP.
8. **Capability discovery and an escape hatch.** Expose a way to query optional features, and let performance-critical code reach beneath the abstraction deliberately and visibly.

#### 4.2 Techniques to bind interface to implementation

| Technique | How it works | Pros | Cons |
| --- | --- | --- | --- |
| **Link-time polymorphism** | One header declares functions. A different `.c` file per target implements them, and the build picks which file to compile | Zero runtime overhead, simple, static analysis friendly | One implementation per firmware image. Mocking requires build-level substitution |
| **Function-pointer table (ops struct)** | A struct of pointers acts as the interface, and each implementation fills the table | Multiple implementations in one image, easy to inject fakes, runtime selection | Indirect call cost, less inlining, needs careful initialization |
| **Compile-time selection with `static inline` and macros** | Header selects an inline implementation with `#if` | Zero overhead, inlining across the boundary | Preprocessor complexity, harder to test, header pollution |
| **Opaque handle plus per-driver context** | The API takes a handle pointer and dispatches on its type | Multiple instances (UART1, UART2), encapsulated state | Allocation or static-pool decisions required |
| **Device model with device-tree binding (Zephyr)** | Devices are objects resolved at build time from the hardware description | Declarative, scalable to many boards | Framework lock-in, learning curve |

Most embedded projects combine these: link-time polymorphism for the peripheral HAL, function-pointer tables for things that genuinely vary at runtime (a sensor driver over SPI or over I2C), and `static inline` for the hottest paths.

#### 4.3 Example: a GPIO abstraction with link-time selection

```c
/* hal_gpio.h : platform-independent interface. No vendor includes. */
#ifndef HAL_GPIO_H
#define HAL_GPIO_H

#include <stdint.h>
#include <stdbool.h>

typedef enum {
    HAL_OK = 0,
    HAL_ERR_PARAM,
    HAL_ERR_BUSY,
    HAL_ERR_TIMEOUT,
    HAL_ERR_IO,
    HAL_ERR_UNSUPPORTED
} hal_status_t;

typedef enum { HAL_GPIO_INPUT, HAL_GPIO_OUTPUT_PP, HAL_GPIO_OUTPUT_OD } hal_gpio_mode_t;
typedef enum { HAL_GPIO_NOPULL, HAL_GPIO_PULLUP, HAL_GPIO_PULLDOWN } hal_gpio_pull_t;

/* Logical pin identifiers are defined by the BSP (board.h), not by the HAL */
typedef uint8_t hal_pin_t;

hal_status_t hal_gpio_configure(hal_pin_t pin, hal_gpio_mode_t mode, hal_gpio_pull_t pull);
void         hal_gpio_write(hal_pin_t pin, bool level);     /* ISR-safe, non-blocking */
bool         hal_gpio_read(hal_pin_t pin);                  /* ISR-safe, non-blocking */
void         hal_gpio_toggle(hal_pin_t pin);                /* ISR-safe, non-blocking */

#endif
```

```c
/* hal_gpio_stm32f4.c : one implementation among several */
#include "hal_gpio.h"
#include "board_pins.h"          /* BSP-owned table mapping hal_pin_t to port and bit */
#include "stm32f4xx.h"

hal_status_t hal_gpio_configure(hal_pin_t pin, hal_gpio_mode_t mode, hal_gpio_pull_t pull)
{
    if (pin >= BOARD_PIN_COUNT) return HAL_ERR_PARAM;
    const board_pin_t *p = &g_board_pins[pin];
    uint32_t pos = p->bit * 2U;

    uint32_t moder = (mode == HAL_GPIO_INPUT) ? 0U : 1U;
    p->port->MODER   = (p->port->MODER   & ~(3U << pos)) | (moder << pos);
    if (mode == HAL_GPIO_OUTPUT_OD) p->port->OTYPER |=  (1U << p->bit);
    else                            p->port->OTYPER &= ~(1U << p->bit);
    p->port->PUPDR   = (p->port->PUPDR   & ~(3U << pos)) | ((uint32_t)pull << pos);
    return HAL_OK;
}

void hal_gpio_write(hal_pin_t pin, bool level)
{
    const board_pin_t *p = &g_board_pins[pin];
    p->port->BSRR = level ? (1U << p->bit) : (1U << (p->bit + 16U));   /* atomic set or reset */
}

bool hal_gpio_read(hal_pin_t pin)
{
    const board_pin_t *p = &g_board_pins[pin];
    return (p->port->IDR & (1U << p->bit)) != 0U;
}
```

The peripheral clock enable for each port is normally handled in a board or HAL init step, and the example omits it for brevity.

#### 4.4 Example: a bus abstraction so one device driver works over SPI or I2C

Many sensors offer both SPI and I2C interfaces. Writing the sensor driver against a small bus interface, and injecting the bus, keeps the driver independent of the transport.

```c
/* hal_bus.h */
typedef struct hal_bus hal_bus_t;

struct hal_bus_ops {
    hal_status_t (*read_regs) (hal_bus_t *bus, uint8_t reg, uint8_t *buf, size_t n, uint32_t timeout_ms);
    hal_status_t (*write_regs)(hal_bus_t *bus, uint8_t reg, const uint8_t *buf, size_t n, uint32_t timeout_ms);
};

struct hal_bus {
    const struct hal_bus_ops *ops;
    void *ctx;                       /* implementation-private: I2C handle and address, or SPI handle and CS pin */
};

/* imu_driver.c : knows the sensor's register map, nothing about the transport */
#define IMU_REG_WHO_AM_I   0x75U
#define IMU_REG_ACCEL_XOUT 0x3BU

hal_status_t imu_init(hal_bus_t *bus)
{
    uint8_t id;
    hal_status_t s = bus->ops->read_regs(bus, IMU_REG_WHO_AM_I, &id, 1U, 10U);
    if (s != HAL_OK) return s;
    return (id == IMU_EXPECTED_ID) ? HAL_OK : HAL_ERR_IO;
}

hal_status_t imu_read_accel_raw(hal_bus_t *bus, int16_t out[3])
{
    uint8_t raw[6];
    hal_status_t s = bus->ops->read_regs(bus, IMU_REG_ACCEL_XOUT, raw, sizeof raw, 10U);
    if (s != HAL_OK) return s;
    for (int i = 0; i < 3; i++) out[i] = (int16_t)((raw[2*i] << 8) | raw[2*i + 1]);
    return HAL_OK;
}
```

```c
/* bus_spi.c : SPI implementation of the same interface */
typedef struct { spi_handle_t *spi; hal_pin_t cs; } spi_bus_ctx_t;

static hal_status_t spi_read_regs(hal_bus_t *bus, uint8_t reg, uint8_t *buf, size_t n, uint32_t to)
{
    spi_bus_ctx_t *c = bus->ctx;
    hal_gpio_write(c->cs, false);
    uint8_t cmd = reg | 0x80U;                          /* read bit for this family of sensors */
    hal_status_t s = spi_write(c->spi, &cmd, 1U, to);
    if (s == HAL_OK) s = spi_read(c->spi, buf, n, to);
    hal_gpio_write(c->cs, true);
    return s;
}
static const struct hal_bus_ops spi_ops = { .read_regs = spi_read_regs, /* .write_regs = ... */ };
```

The board file then builds a `hal_bus_t` with either `i2c_ops` or `spi_ops`, and the sensor driver and everything above it remain unchanged when a hardware revision changes the wiring.

### 5. Board Support Packages

#### 5.1 What a BSP contains

| Component | Contents |
| --- | --- |
| **Startup and memory** | Vector table, reset handler, linker script with the board's flash and RAM layout, external memory (SDRAM, QSPI flash) initialization |
| **Clock configuration** | Oscillator source and frequency (crystal value is a board fact), PLL settings, flash wait states, bus prescalers |
| **Pin multiplexing** | Which pins carry which peripheral function, plus electrical settings (pull, speed, open-drain) |
| **Power and reset sequencing** | Enabling power rails, regulators, and gate-driver supplies in the required order, and holding actuators in a safe state until ready |
| **Board-level drivers** | LEDs, buttons, DIP switches, board-mounted sensors, transceivers, displays, external ADCs and DACs |
| **Board description header** | Names and numbers for pins and resources (`BOARD_PIN_LED_STATUS`), electrical constants (shunt resistor value, ADC divider ratios), and feature flags |
| **Debug and console** | Which UART or RTT channel carries logs, and `printf` retargeting |
| **Bootloader interface** | Flash partition table, boot pin behavior, application slot addresses |
| **Build integration** | Toolchain flags for the exact core (`-mcpu`, `-mfpu`), linker script selection, flash and debug configuration |

#### 5.2 Directory layout

```plaintext
firmware/
├── app/                      # application logic, no vendor includes
├── middleware/               # RTOS, protocol stacks, motor-control library
├── drivers/                  # device drivers (IMU, encoder IC, gate driver)
├── hal/
│   ├── include/              # hal_gpio.h, hal_pwm.h, hal_adc.h, hal_bus.h
│   ├── stm32f4/              # implementation for one MCU family
│   ├── stm32g4/              # implementation for another
│   └── host/                 # fake implementation for host-based tests
├── bsp/
│   ├── robot_joint_v1/       # board.h, board_pins.c, board_init.c, clock.c, linker.ld
│   ├── robot_joint_v2/
│   └── common/               # shared board utilities
├── third_party/              # vendor SDK, CMSIS, pinned by version
├── tests/
└── CMakeLists.txt
```

#### 5.3 Board description header

```c
/* bsp/robot_joint_v2/board.h */
#ifndef BOARD_H
#define BOARD_H

#define BOARD_NAME               "robot_joint_v2"
#define BOARD_HSE_FREQ_HZ        8000000UL         /* external crystal: a fact about this board */
#define BOARD_SYSCLK_HZ          168000000UL

/* Logical pin identifiers used by application code */
enum board_pin {
    BOARD_PIN_LED_STATUS,
    BOARD_PIN_DRV_ENABLE,        /* gate driver enable, active high */
    BOARD_PIN_ESTOP_IN,          /* emergency stop input, active low */
    BOARD_PIN_IMU_CS,
    BOARD_PIN_COUNT
};

/* Analog front-end constants used to convert ADC counts to engineering units */
#define BOARD_SHUNT_OHMS         0.002f
#define BOARD_CSA_GAIN           20.0f
#define BOARD_VBUS_DIV_RATIO     15.0f            /* resistor divider: Vbus = Vadc * ratio */
#define BOARD_ADC_VREF_V         3.3f

#endif
```

Keeping electrical constants in the board header lets the same current-conversion code serve two board revisions with different shunt values.

#### 5.4 Board initialization sequence

The order matters. Outputs that drive power stages must be forced to a **safe state** before anything else can go wrong.

```mermaid
flowchart TD
    A["Reset_Handler: copy .data, zero .bss"] --> B["board_early_init: disable drivers, safe pin states"]
    B --> C["clock_config: oscillator, PLL, flash latency"]
    C --> D["pin_mux_init: alternate functions, pull settings"]
    D --> E["external memory init if present"]
    E --> F["peripheral clocks and HAL init"]
    F --> G["board_power_sequence: enable rails in order, wait for power-good"]
    G --> H["board_self_check: read revision straps, verify sensors respond"]
    H --> I["Start RTOS or application main loop"]
```

```c
void board_early_init(void)
{
    /* Runs before clocks are configured: force safe electrical state using minimal code */
    board_pins_set_safe_defaults();      /* gate-driver enable low, brake engaged, outputs inactive */
}

void board_init(void)
{
    board_early_init();
    clock_config();
    board_pins_init();
    hal_init();
    board_power_sequence();
    board_detect_revision();
}
```

Pins are high-impedance out of reset until firmware configures them, so external pull resistors on actuator-enable lines are a hardware complement to this software step.

#### 5.5 Handling board revisions

Products often have multiple hardware revisions in the field. Strategies:

- **Compile-time selection**: one firmware image per board revision (`BOARD=robot_joint_v2`). Simple and efficient, but multiplies the release matrix.
- **Runtime detection**: read **strap resistors** (a GPIO pattern or an ADC divider voltage) or a board ID stored in non-volatile memory at boot, then select a pin table and constants from a revision table. This supports one binary for several revisions at the cost of a small lookup structure.

```c
typedef struct {
    uint8_t  rev_id;
    float    shunt_ohms;
    hal_pin_t drv_enable_pin;
} board_rev_cfg_t;

static const board_rev_cfg_t k_revs[] = {
    { .rev_id = 1, .shunt_ohms = 0.005f, .drv_enable_pin = 4 },
    { .rev_id = 2, .shunt_ohms = 0.002f, .drv_enable_pin = 7 },
};

const board_rev_cfg_t *g_board;

void board_detect_revision(void)
{
    uint8_t straps = (uint8_t)((hal_gpio_read(PIN_REV0) ? 1U : 0U) | (hal_gpio_read(PIN_REV1) ? 2U : 0U));
    for (size_t i = 0; i < sizeof k_revs / sizeof k_revs[0]; i++)
        if (k_revs[i].rev_id == straps) { g_board = &k_revs[i]; return; }
    board_fatal("unknown board revision");   /* refuse to run: unknown wiring is unsafe */
}
```

### 6. Device-Tree-Based Platforms (Zephyr as an Example)

Zephyr and Linux describe hardware in a **device tree**, a declarative text format, and generate configuration from it. This turns much of the BSP into data.

- **Board files** describe the board's peripherals, pins, and clocks (`.dts`, `.dtsi`), plus Kconfig defaults.
- **Overlays** customize the description for a project without editing the board file.
- **Bindings** (YAML) define the properties a node type accepts and are validated at build time.
- **Drivers** implement generic APIs (`gpio`, `i2c`, `spi`, `can`, `pwm`, `adc`) and are selected by the `compatible` string in each node.

```plaintext
/* app.overlay : project-specific hardware description */
/ {
    aliases {
        led0 = &status_led;
    };
    leds {
        compatible = "gpio-leds";
        status_led: led_0 {
            gpios = <&gpioa 5 GPIO_ACTIVE_HIGH>;
        };
    };
};

&i2c1 {
    status = "okay";
    clock-frequency = <I2C_BITRATE_FAST>;

    imu: mpu6050@68 {
        compatible = "invensense,mpu6050";
        reg = <0x68>;
        int-gpios = <&gpiob 3 GPIO_ACTIVE_HIGH>;
    };
};
```

```c
#include <zephyr/kernel.h>
#include <zephyr/drivers/gpio.h>

static const struct gpio_dt_spec led = GPIO_DT_SPEC_GET(DT_ALIAS(led0), gpios);

int main(void)
{
    if (!gpio_is_ready_dt(&led)) return 0;
    gpio_pin_configure_dt(&led, GPIO_OUTPUT_ACTIVE);
    for (;;) {
        gpio_pin_toggle_dt(&led);
        k_msleep(500);
    }
}
```

Application code refers to the *alias* `led0`, not a pin number, so retargeting to another board means changing the overlay. API names and directory conventions evolve between Zephyr releases, so check the documentation for the version in use.

Other ecosystems solve the same problem differently: **ESP-IDF** uses component-based drivers and `sdkconfig`, **nRF Connect SDK** builds on Zephyr, **MCUXpresso** uses pin and clock configuration tools that generate `pin_mux.c` and `clock_config.c`, and **STM32CubeMX** generates initialization code from a graphical pin and clock configuration.

**Generated-code caution**: configuration generators overwrite files on regeneration. Keep hand-written logic outside generated files or inside the designated user-code regions, and commit both the generator project file and generated output to version control so builds are reproducible.

### 7. Build System Integration

The build system chooses the board and HAL implementation, and it must keep that choice consistent across compiler flags, linker script, and source lists.

```plaintext
# CMakeLists.txt (excerpt)
cmake_minimum_required(VERSION 3.22)

set(BOARD "robot_joint_v2" CACHE STRING "Target board (directory under bsp/)")
set(MCU_FAMILY "stm32f4"  CACHE STRING "HAL implementation directory under hal/")

project(robot_firmware C ASM)

# Board file supplies: MCU_FLAGS, LINKER_SCRIPT, and BSP source list
include(${CMAKE_SOURCE_DIR}/bsp/${BOARD}/board.cmake)

add_library(hal STATIC
    hal/${MCU_FAMILY}/hal_gpio.c
    hal/${MCU_FAMILY}/hal_pwm.c
    hal/${MCU_FAMILY}/hal_adc.c
)
target_include_directories(hal PUBLIC hal/include)
target_include_directories(hal PRIVATE third_party/cmsis third_party/${MCU_FAMILY}_hal)

add_library(bsp STATIC ${BSP_SOURCES})
target_include_directories(bsp PUBLIC bsp/${BOARD})
target_link_libraries(bsp PUBLIC hal)

add_executable(firmware.elf app/main.c app/control.c)
target_link_libraries(firmware.elf PRIVATE bsp hal)
target_link_options(firmware.elf PRIVATE -T${LINKER_SCRIPT} -Wl,--gc-sections)
```

Include-path discipline enforces layering: the application target should **not** have the vendor header directories in its include path, so an accidental `#include "stm32f4xx.h"` in application code fails to compile.

### 8. Testing and Simulation

The main payoff of a HAL for robotics teams is the ability to test control and protocol logic without hardware.

#### 8.1 Host-based unit tests with a fake HAL

Build the application and middleware for the development host, linking a `hal/host/` implementation whose functions record calls and return scripted values.

```c
/* hal/host/hal_gpio_fake.c */
static bool s_levels[BOARD_PIN_COUNT];
static unsigned s_write_count[BOARD_PIN_COUNT];

void hal_gpio_write(hal_pin_t pin, bool level) { s_levels[pin] = level; s_write_count[pin]++; }
bool hal_gpio_read(hal_pin_t pin)              { return s_levels[pin]; }

/* Test-only helpers */
void fake_gpio_set_input(hal_pin_t pin, bool level) { s_levels[pin] = level; }
unsigned fake_gpio_write_count(hal_pin_t pin)       { return s_write_count[pin]; }
```

```c
/* tests/test_estop.c (Unity-style) */
void test_estop_disables_drive_within_one_cycle(void)
{
    fake_gpio_set_input(BOARD_PIN_ESTOP_IN, true);    /* inactive: active-low input reads high */
    safety_step();
    TEST_ASSERT_TRUE(hal_gpio_read(BOARD_PIN_DRV_ENABLE) == false || safety_state() == SAFETY_ARMED);

    fake_gpio_set_input(BOARD_PIN_ESTOP_IN, false);   /* pressed */
    safety_step();
    TEST_ASSERT_FALSE(hal_gpio_read(BOARD_PIN_DRV_ENABLE));
    TEST_ASSERT_EQUAL(SAFETY_FAULT_ESTOP, safety_state());
}
```

Test doubles can also inject **faults** that are hard to trigger on real hardware: an I2C NACK, an ADC reading stuck at full scale, a CAN bus-off event, or a timeout. Fault-injection tests are valuable evidence for safety-related software.

Mocking frameworks (CMock with Unity, GoogleTest/GoogleMock for C++, Fake Function Framework) can generate fakes from HAL headers.

#### 8.2 Higher-fidelity options

| Method | What it verifies | Limits |
| --- | --- | --- |
| Host build with fake HAL | Logic, state machines, protocol parsing, numeric algorithms | No timing or real hardware behavior |
| Instruction-set simulators (QEMU, Renode) | Startup code, interrupts, peripheral models, multi-node setups | Peripheral model fidelity varies by device |
| Processor-in-the-loop | Compiled target code on a real MCU, plant simulated on a host | Needs test harness hardware |
| Hardware-in-the-loop (HIL) | Real firmware against simulated sensors and loads | Cost and setup effort |
| On-target unit tests | Timing, real peripherals | Slower iteration |

### 9. Performance and the Cost of Abstraction

Abstraction adds function-call overhead, argument validation, and sometimes generic state-machine logic. For most code this is negligible, but it matters in the innermost loops.

The fraction of a periodic ISR budget consumed by HAL overhead is:

$$overhead = \frac{N_{calls} \cdot c_{call}}{f_{clk} \cdot T_{period}}$$

where $N_{calls}$ is the number of HAL calls per period, $c_{call}$ is the average extra cycles per call, $f_{clk}$ is the core clock frequency, and $T_{period}$ is the loop period.

**Example**

A 168 MHz core runs a 20 kHz current loop, so the period is 50 µs, which equals 8400 cycles. If a generic vendor HAL adds about 25 extra cycles per call and the ISR makes 30 such calls:

$$overhead = \frac{30 \cdot 25}{8400} \approx 0.089$$

**Output**

```plaintext
HAL overhead = 750 cycles per period = 8.9 % of the 8400-cycle budget
```

The figures are illustrative. Measure the real cost on the target with the cycle counter or a GPIO toggle, since it depends on the HAL, compiler, optimization level, and memory wait states.

Ways to control cost:

- Use **`static inline` functions or LL-style calls** in the hot path, and keep the full HAL for initialization and slow paths.
- Enable **link-time optimization (LTO)** and `-O2` or `-Os` so the compiler can inline across translation units.
- Avoid **argument validation and locking** inside functions called from time-critical ISRs. Validate at initialization.
- Give time-critical peripherals (motor PWM, current ADC, encoder timer) a **thin, purpose-specific interface** (`motor_apply_duty(a, b, c)`) instead of forcing them through the generic PWM API. This is an intentional, documented abstraction break.
- Precompute register values and constants (prescalers, compare limits) at initialization.
- [Inference] A function-pointer call typically costs only a few cycles more than a direct call on Cortex-M, but it prevents inlining, and the larger cost is usually the lost optimization opportunity. Verify on the target.

### 10. Concurrency, Blocking, and the OS Abstraction

A HAL API needs a stated concurrency model.

| Style | Behavior | Suits |
| --- | --- | --- |
| **Blocking** | Call returns when the transfer completes or times out | Simple bare-metal code, initialization |
| **Non-blocking with callback** | Call starts the operation and a completion callback runs from an ISR | Low-latency bare-metal designs |
| **Asynchronous with events or futures** | Completion posts to a queue, semaphore, or event flag | RTOS-based designs |
| **Polling status** | Caller checks a status function | Cooperative schedulers |

In an RTOS, a blocking HAL call should suspend the *task* (waiting on a semaphore signaled by the completion ISR), not spin the CPU. An **OS abstraction layer (OSAL)** keeps the HAL portable across RTOSes.

```c
/* osal.h : the only RTOS-facing surface the HAL uses */
typedef struct osal_sem osal_sem_t;
osal_sem_t *osal_sem_create(void);
bool        osal_sem_take(osal_sem_t *s, uint32_t timeout_ms);
void        osal_sem_give_from_isr(osal_sem_t *s);

/* hal_i2c_rtos.c */
hal_status_t hal_i2c_read(hal_i2c_t *h, uint8_t addr, uint8_t *buf, size_t n, uint32_t to_ms)
{
    if (!osal_mutex_lock(h->bus_lock, to_ms)) return HAL_ERR_BUSY;    /* one transaction per bus */
    start_dma_read(h, addr, buf, n);
    bool ok = osal_sem_take(h->done, to_ms);                          /* ISR gives semaphore on completion */
    if (!ok) abort_transfer(h);
    osal_mutex_unlock(h->bus_lock);
    return ok ? HAL_OK : HAL_ERR_TIMEOUT;
}
```

Shared buses (several sensors on one I2C or SPI bus) need a **bus lock** so two tasks do not interleave transactions.

### 11. Robotics and Automation Considerations

- **Actuator HAL with safe defaults**: an interface such as `motor_hal_t` with `enable()`, `disable()`, `set_phase_duty()`, and `read_phase_current()` lets the control algorithm run unchanged over different power stages. Define the *disabled* state explicitly (all switches off) and make initialization and fault paths default to it.
- **Units and calibration at the boundary**: convert ADC counts to amperes and volts using BSP constants (shunt value, amplifier gain, divider ratio), and apply offset and gain calibration in one place.
- **Sensor abstraction**: define interfaces such as `imu_read(sample_t *out)` returning a timestamped sample in SI units, so the estimator does not care about the underlying chip.
- **Hardware watchdogs and fault inputs** belong in the BSP or a dedicated safety layer, since they depend on the board's wiring and reset structure.
- **Reuse across a product family**: a robot with several joint controller variants (different MCUs or power stages) benefits from one control library and per-variant BSPs.
- **Simulation-first development**: pairing a fake HAL with a plant model (motor and load dynamics) allows control-loop testing before boards exist.
- **Functional safety context**: vendor HAL code may need to be qualified, wrapped, or excluded from safety-critical paths, depending on the target standard and integrity level (for example IEC 61508 or ISO 13849). Many teams keep the safety function on a minimal, thoroughly reviewed code path that uses direct or LL access. Follow the applicable standard and its qualification requirements for reused third-party software.
- **Coding standards**: HAL and BSP code is often subject to MISRA C or similar rules. Vendor code may not comply, so isolate it and document deviations.

### 12. Maintenance, Versioning, and Portability Pitfalls

**Key Points**

- **Leaky abstractions**: peripherals differ in real semantics (DMA channel mapping, timer capabilities, ADC trigger routing, CAN filter models). A lowest-common-denominator API hides useful features, and an over-generic API hides bugs. Offer capability queries and documented extension points.
- **Vendor HAL version drift**: behavior, function names, and bug fixes change across releases. Pin the version (git submodule, vendored copy with recorded commit or version) and review release notes before upgrading. Regression-test after any update.
- **Regenerated configuration code**: tools that regenerate initialization code can silently discard manual edits.
- **Hidden global state**: HAL handles and global peripheral state make code hard to test and unsafe to call from multiple contexts. Prefer explicit context structs.
- **Pin and clock assumptions scattered through code**: magic numbers (`GPIOA`, `5`, `84000000`) in application files defeat the BSP. Route them through board definitions.
- **Silent behavior differences between boards**: a pin that is active-low on one board and active-high on another belongs in the BSP as a named, polarity-aware abstraction (`BOARD_PIN_DRV_ENABLE`), not in application conditionals.
- **Over-engineering**: an elaborate abstraction for a one-off, single-MCU prototype adds cost without payoff. Match the abstraction depth to the product's expected lifetime and variability.
- **Under-engineering**: direct register access sprinkled through application code makes later migration prohibitively expensive and makes the code untestable off-target.
- **Unclear ISR and blocking contracts**: a HAL function called from an interrupt that internally blocks or takes a mutex causes deadlocks.
- **Licensing**: vendor SDKs and third-party HALs carry different licenses (permissive, vendor-restricted). Confirm redistribution and use terms for the product.
- **Build reproducibility**: record toolchain version, HAL version, and configuration in the build metadata embedded in the firmware image.

### 13. Migration Strategy Example

Moving a product from one MCU family to another with a well-layered design:

1. Freeze the HAL header interfaces used by the application.
2. Create `hal/<newfamily>/` implementing each interface, reusing the same test suite against the host fake and then on the target.
3. Create a new BSP directory with the new board's clock tree, pin map, linker script, and constants.
4. Verify timing-critical paths (control loop ISR duration, latency) on the new target, and adjust the thin fast-path drivers.
5. Run HIL or processor-in-the-loop regression tests to compare closed-loop behavior with the old platform.
6. Retire or keep the old BSP for maintained products, sharing the application and middleware.

Portions that usually need real work are the peripheral fast paths (timers, PWM synchronization, ADC triggering, DMA), clock-tree specifics, and startup and linker files.

### 14. Exercises

1. Define `hal_pwm.h` (init, set frequency, set duty as a fraction, enable, disable) and implement it for a timer peripheral on your MCU. List which timer features (dead-time, break input, complementary outputs) the interface deliberately exposes or omits, and justify each choice.
2. Refactor a sensor driver that calls a vendor I2C function directly so it depends on the `hal_bus_t` interface. Add an SPI implementation and demonstrate the same driver working on both.
3. Write a BSP for two board revisions with different LED pins and shunt values, selecting the revision at runtime from strap resistors, with a hard failure on an unknown ID.
4. Build a host-side test environment with a fake HAL that runs your control-loop code against a simulated first-order motor model, and add fault injection for a stuck ADC reading.
5. Measure the cycle cost of a vendor HAL call versus an LL or register-level equivalent using the cycle counter, and compute the resulting overhead percentage for a 20 kHz ISR.
6. Configure the build so the application target has no vendor include directories, then confirm that an intentional vendor include in application code fails to compile.
7. Port the GPIO and PWM HAL to a second MCU family (or to a Zephyr-based board using device-tree aliases), tracking exactly which files change.

**Conclusion**

Hardware abstraction layers and board support packages divide embedded software along its most volatile boundary: the hardware. The HAL exposes a stable, capability-oriented API over peripherals, the BSP captures everything specific to one board (clocks, pins, power sequencing, revision differences), and device drivers and application code sit on top of those abstractions without knowing which silicon runs beneath them. Well-designed layering pays off in portability across MCU families, reuse across a product line, and, especially, in testability: fake HALs let control logic, protocols, and fault handling run in continuous integration long before hardware is available. The costs are real, so time-critical paths often bypass generic abstractions through thin, purpose-built interfaces, and safety-relevant code deserves special scrutiny of any vendor HAL it depends on. Specific vendor APIs, framework conventions, and toolchain behavior change over time, so confirm details against the documentation and release notes of the versions your project pins.

**Related Topics**

- Bootloaders, firmware update, and flash partitioning as part of BSP design
- Real-time operating systems and OS abstraction layers (FreeRTOS, Zephyr, CMSIS-RTOS2)
- Zephyr device tree, Kconfig, and west workspace management in depth
- AUTOSAR Classic MCAL and ECU abstraction in automotive software
- Rust `embedded-hal`, HAL crates, and platform-agnostic drivers
- Unit testing and mocking for embedded C (Unity, CMock, GoogleTest, Fake Function Framework)
- Simulation platforms: QEMU, Renode, and hardware-in-the-loop test benches
- Static analysis and coding standards for HAL code (MISRA C, CERT C)
- Build systems and toolchain management for multi-target firmware (CMake, Bazel, west)
- Safety-related software qualification of vendor libraries (IEC 61508, ISO 13849)
- Device driver design for sensors and actuators, including calibration and diagnostics
- Configuration management, versioning, and reproducible embedded builds
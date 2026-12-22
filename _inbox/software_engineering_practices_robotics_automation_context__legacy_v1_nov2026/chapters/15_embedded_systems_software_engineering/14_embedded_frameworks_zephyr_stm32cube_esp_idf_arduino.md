## Embedded Frameworks (Zephyr, STM32Cube, ESP IDF, Arduino)


### Purpose and Scope

An **embedded framework** is the software foundation that sits between application code and silicon. It typically bundles a **build system**, **startup code and linker scripts**, a **hardware abstraction layer (HAL)**, **peripheral drivers**, optionally an **RTOS** (a real-time operating system: a scheduler plus synchronization primitives that give deterministic task switching), and **middleware** (networking, filesystems, USB, security, OTA update). Choosing one is among the highest-leverage decisions in a firmware project because it shapes the build flow, portability, testing options, update strategy, and long-term maintenance cost.

This reference covers four widely used frameworks:

| Framework | Origin | One-line description |
| --- | --- | --- |
| **Arduino** | Arduino project and community | Simple C++ API (`setup()`/`loop()`) over per-board "cores"; strongest in prototyping, education, and hobbyist ecosystems |
| **STM32Cube** | STMicroelectronics | Vendor ecosystem for STM32: graphical configurator (CubeMX), HAL/LL drivers, middleware, IDE and programming tools |
| **ESP-IDF** | Espressif Systems | Official SDK for the ESP32 family: FreeRTOS-based, CMake and Kconfig build, Wi-Fi/Bluetooth stacks, OTA and security features |
| **Zephyr** | Linux Foundation open-source project | Vendor-neutral RTOS with Kconfig, devicetree, a large driver model, and many supported architectures and boards |

In robotics and automation, these frameworks appear in different roles: an ESP32 running ESP-IDF as a wireless sensor or gateway node, an STM32 running Cube HAL code as a motor or joint controller, a Zephyr-based node in a multi-vendor fleet, and Arduino-based prototypes of a mechanism before production hardware exists.

**Key Points**

- Frameworks are **layers**, not competitors at every level. Arduino cores for STM32 and ESP32 are commonly built on top of STM32Cube HAL and ESP-IDF respectively, and Zephyr reuses vendor HAL code as modules.
- The framework decides **how hardware is described** (generated init code, Kconfig menus, devicetree, or hard-coded pin numbers). That choice drives portability and reviewability.
- Every framework has trade-offs among **productivity, control, footprint, portability, and determinism**. None replaces sound architecture: keep the control and safety logic independent of the framework.
- Framework APIs, option names, default values, and supported-board lists change between releases. Details marked [Unverified] must be checked against the documentation of the exact version you pin.

---

### Framework Layers and Terminology

Each layer below can be provided by the framework, by the silicon vendor, or by your own code.

| Layer | Role |
| --- | --- |
| **Startup and linker** | Vector table, reset handler, `.data`/`.bss` initialization, memory map |
| **CMSIS / architecture support** | Arm's Cortex Microcontroller Software Interface Standard: core register access (`NVIC`, `SysTick`), intrinsics, device header conventions |
| **HAL (Hardware Abstraction Layer)** | Portable driver API for peripherals (UART, SPI, timers, ADC) that hides register details |
| **LL (Low-Layer) drivers** | Thin, near-register inline functions; less abstraction, less overhead |
| **BSP (Board Support Package)** | Board-specific definitions: pins, LEDs, external chips |
| **RTOS kernel** | Threads or tasks, scheduler, queues, semaphores, mutexes, timers |
| **Middleware** | TCP/IP, TLS, USB stacks, filesystems, bootloader, OTA, shell, logging |
| **Build and configuration system** | How code is compiled and features are selected |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img">
<title>Framework layering on vendor SDKs (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">Framework Layering on Vendor SDKs (svg_diagram)</text>
<rect x="20" y="36" width="720" height="40" fill="#cfe2f3" stroke="#333" />
<text x="380" y="61" text-anchor="middle" font-family="sans-serif" font-size="13">Application: control loops, state machines, protocol logic</text>
<line x1="130" y1="76" x2="130" y2="110" stroke="#333" marker-end="url(#arr)" />
<line x1="380" y1="76" x2="380" y2="110" stroke="#333" marker-end="url(#arr)" />
<line x1="630" y1="76" x2="630" y2="110" stroke="#333" marker-end="url(#arr)" />
<rect x="20" y="110" width="220" height="64" fill="#fff2cc" stroke="#333" />
<text x="130" y="136" text-anchor="middle" font-family="sans-serif" font-size="13">Arduino core API</text>
<text x="130" y="154" text-anchor="middle" font-family="sans-serif" font-size="10">setup(), loop(), Wire, SPI</text>
<rect x="270" y="110" width="220" height="64" fill="#d9ead3" stroke="#333" />
<text x="380" y="136" text-anchor="middle" font-family="sans-serif" font-size="13">Zephyr</text>
<text x="380" y="154" text-anchor="middle" font-family="sans-serif" font-size="10">kernel + devicetree + drivers</text>
<rect x="520" y="110" width="220" height="64" fill="#ead1dc" stroke="#333" />
<text x="630" y="136" text-anchor="middle" font-family="sans-serif" font-size="13">Direct vendor API</text>
<text x="630" y="154" text-anchor="middle" font-family="sans-serif" font-size="10">STM32 HAL/LL or ESP-IDF calls</text>
<line x1="130" y1="174" x2="130" y2="192" stroke="#666" />
<line x1="380" y1="174" x2="380" y2="192" stroke="#666" />
<line x1="630" y1="174" x2="630" y2="192" stroke="#666" />
<line x1="130" y1="192" x2="630" y2="192" stroke="#666" />
<text x="392" y="187" font-family="sans-serif" font-size="10">ports reuse vendor HAL / SDK code</text>
<line x1="225" y1="192" x2="225" y2="210" stroke="#333" marker-end="url(#arr)" />
<line x1="535" y1="192" x2="535" y2="210" stroke="#333" marker-end="url(#arr)" />
<rect x="100" y="210" width="250" height="56" fill="#f4cccc" stroke="#333" />
<text x="225" y="234" text-anchor="middle" font-family="sans-serif" font-size="13">STM32Cube HAL/LL + CMSIS</text>
<text x="225" y="252" text-anchor="middle" font-family="sans-serif" font-size="10">middleware, optional FreeRTOS</text>
<rect x="410" y="210" width="250" height="56" fill="#f4cccc" stroke="#333" />
<text x="535" y="234" text-anchor="middle" font-family="sans-serif" font-size="13">ESP-IDF components</text>
<text x="535" y="252" text-anchor="middle" font-family="sans-serif" font-size="10">FreeRTOS, lwIP, drivers, radio stacks</text>
<line x1="225" y1="266" x2="225" y2="298" stroke="#333" marker-end="url(#arr)" />
<line x1="535" y1="266" x2="535" y2="298" stroke="#333" marker-end="url(#arr)" />
<rect x="20" y="298" width="720" height="36" fill="#eeeeee" stroke="#333" />
<text x="380" y="321" text-anchor="middle" font-family="sans-serif" font-size="12">Silicon: STM32 MCU | ESP32-family SoC | other vendors via Zephyr ports and Arduino cores</text>
<text x="380" y="352" text-anchor="middle" font-family="sans-serif" font-size="10">Simplified: actual layering varies by core, board, and release</text>
</svg>

---

### Comparison at a Glance

| Dimension | Arduino | STM32Cube | ESP-IDF | Zephyr |
| --- | --- | --- | --- | --- |
| **Silicon coverage** | Many families via third-party "cores" | STM32 only | ESP32 family only | Many vendors and architectures (Arm Cortex-M/A/R, RISC-V, Xtensa, x86, others) |
| **Primary language** | C++ (Wiring-style API) | C (HAL/LL); C++ usable | C, C++ supported | C; C++ supported |
| **Build system** | Arduino builder/CLI (or PlatformIO) | CubeIDE (Eclipse-based), CMake/Makefile output, other IDEs | CMake via `idf.py` | CMake and Ninja via `west` |
| **Configuration** | Board menu plus source-level constants | CubeMX `.ioc` graphical tool generating C code | Kconfig (`sdkconfig`, `menuconfig`) | Kconfig plus devicetree |
| **RTOS** | None by default; optional | Optional (FreeRTOS via CMSIS-RTOS v2 wrapper, others) | FreeRTOS included (Espressif SMP-capable fork) | Zephyr kernel is the core of the system |
| **Hardware description** | Pin numbers defined by the core/variant | Generated init functions | Pin numbers plus SoC IO matrix | Devicetree (`.dts`, overlays) |
| **Connectivity stacks** | Via libraries | Middleware packs (USB, LwIP, mbedTLS, and others) | Wi-Fi, Bluetooth LE, lwIP, MQTT, HTTP, Thread/Zigbee on supported chips | Bluetooth, IP stack, LwM2M, CAN, USB, Thread, and others |
| **OTA / update** | Board-dependent libraries | User-built or ST packages | Built-in OTA APIs, rollback, partition tables | MCUboot integration, DFU, management protocols |
| **Testing options** | Limited built-in; PlatformIO native tests, mocks | User-provided | Unity, `pytest-embedded`, Linux-host target | `ztest`, Twister, `native_sim`, QEMU/Renode |
| **Learning curve** | Lowest | Moderate | Moderate | Steepest |
| **Typical fit** | Prototypes, education, simple products | ST-only products with tight peripheral control | Connected devices on ESP32 | Portable, long-lived, multi-vendor products |

[Unverified] Board counts, supported chips, and defaults shift between releases, so verify them on the vendor or project site before committing.

---

### Arduino

#### Architecture

Arduino provides a **hardware-independent API** (`pinMode`, `digitalWrite`, `analogRead`, `analogWrite`, `millis`, `Serial`, `Wire`, `SPI`) and a **core** that implements it for a specific microcontroller family. A board package ("platform" or "core") supplies the compiler toolchain, the core sources, variant files (pin mapping), and upload tools.

The program model is fixed. The core's `main()` calls `init()` (timer and ADC setup, and the tick source behind `millis()`), then your `setup()` once, then your `loop()` forever. `.ino` files in a sketch are concatenated and preprocessed (function prototypes are generated automatically), then compiled as C++.

| Concept | Detail |
| --- | --- |
| **Sketch** | Folder containing one `.ino` (plus optional `.h`, `.cpp` files) |
| **Core** | Board-family implementation of the Arduino API (AVR, Renesas, STM32duino, arduino-esp32, arduino-pico, Teensyduino, others) |
| **ArduinoCore-API** | Hardware-independent API layer shared by newer official cores |
| **Library** | Reusable code with `library.properties`, installed via the Library Manager or `arduino-cli lib install` |
| **FQBN** | Fully Qualified Board Name, for example `arduino:avr:uno` |

Third-party cores frequently sit on vendor SDKs. **STM32duino** wraps the STM32Cube HAL. **arduino-esp32** builds on ESP-IDF, and on ESP32 the `setup()`/`loop()` code runs inside a FreeRTOS task. [Unverified] Details vary by core version.

#### Tooling

```bash
arduino-cli core update-index
arduino-cli core install arduino:avr
arduino-cli compile --fqbn arduino:avr:uno robot_node
arduino-cli upload -p /dev/ttyACM0 --fqbn arduino:avr:uno robot_node
```

**PlatformIO** is a common alternative build front end that supports Arduino alongside the other three frameworks in this reference:

```ini
[env:nucleo_arduino]
platform = ststm32
board = nucleo_f446re
framework = arduino          ; alternatives: stm32cube, zephyr

[env:esp32s3_idf]
platform = espressif32
board = esp32-s3-devkitc-1
framework = espidf           ; alternative: arduino
```

#### Example: non-blocking command handler with a safety timeout

The pattern below avoids `delay()`, drops overlong lines safely, and forces the actuator off if commands stop arriving.

```cpp
const uint8_t  PIN_EN         = 8;
const uint8_t  PIN_PWM        = 9;
const uint32_t CMD_TIMEOUT_MS = 250;
const uint32_t LOOP_PERIOD_MS = 10;

char     line[24];
uint8_t  len = 0;
uint8_t  duty = 0;
uint32_t lastCmdMs = 0;
uint32_t lastTickMs = 0;

void setup() {
  pinMode(PIN_EN, OUTPUT);
  digitalWrite(PIN_EN, LOW);          // safe state first
  pinMode(PIN_PWM, OUTPUT);
  analogWrite(PIN_PWM, 0);
  Serial.begin(115200);
}

static void handleLine(const char *s) {
  if (s[0] == 'S') {                  // command format: "S<0..255>\n"
    int v = atoi(s + 1);
    duty = (uint8_t)constrain(v, 0, 255);
    lastCmdMs = millis();
    digitalWrite(PIN_EN, HIGH);
  }
}

void loop() {
  while (Serial.available() > 0) {
    char c = (char)Serial.read();
    if (c == '\n') {
      line[len] = '\0';
      handleLine(line);
      len = 0;
    } else if (c != '\r') {
      if (len < sizeof(line) - 1) line[len++] = c;
      else len = 0;                   // overflow: discard the partial line
    }
  }

  uint32_t now = millis();
  if (now - lastTickMs >= LOOP_PERIOD_MS) {   // unsigned subtraction is wrap-safe
    lastTickMs = now;
    if (now - lastCmdMs > CMD_TIMEOUT_MS) {   // command timeout: fail safe
      duty = 0;
      digitalWrite(PIN_EN, LOW);
    }
    analogWrite(PIN_PWM, duty);
  }
}
```

The `millis()` counter is a 32-bit millisecond count that wraps after:

$$t_{wrap} = \frac{2^{32}}{1000}\ \mathrm{s} \approx 4.295\times10^{6}\ \mathrm{s} \approx 49.7\ \text{days}$$

Interval comparisons written as `now - start` stay correct across the wrap because unsigned subtraction is modular. Comparing absolute values (`now > deadline`) breaks at the wrap. The same reasoning applies to `micros()`, which wraps about every 71.6 minutes.

#### Strengths and limits

- **Strengths:** lowest barrier to entry, huge library and community ecosystem, quick hardware bring-up, consistent API across many boards.
- **Determinism:** the core installs hidden interrupts (for example a timer interrupt for `millis()` on AVR, and serial interrupts), so timing is not fully under your control. [Inference] Tight control loops usually need hardware timers configured directly.
- **`analogWrite()` characteristics** (PWM frequency, resolution) are defined per core. On classic AVR Uno-class boards the default frequencies are about 490 Hz and 980 Hz depending on the pin, which is audible and unsuitable for many motor drivers without reconfiguring the timers. [Unverified] Check your core's documentation.
- **Memory:** the `String` class can fragment the heap on small MCUs. Prefer fixed buffers, and on AVR use `F("...")` to keep string literals in flash.
- **Library quality varies.** Many libraries use blocking calls (`delay()`, busy-wait I²C) or assume a specific core. Read the code before using it in a robot.
- **Licensing:** the Arduino core and many libraries use LGPL-style licenses, and libraries differ. Check each dependency.
- **Production concerns:** no built-in OTA, secure boot, or safety story on most cores. Treat Arduino as a strong prototyping layer and be prepared to migrate.

---

### STM32Cube

#### Ecosystem components

| Component | Purpose |
| --- | --- |
| **STM32CubeMX** | Graphical configurator: pinout, clock tree, peripherals, middleware, project generation from a `.ioc` file |
| **STM32CubeIDE** | Eclipse-based IDE with CubeMX integration, GCC toolchain, and debugger support |
| **STM32CubeIDE for VS Code** | Extension-based workflow using CMake [Unverified: check the current tool status and feature parity] |
| **STM32CubeProgrammer** | Flash programming, option bytes, read-out protection management |
| **STM32CubeMonitor** | Runtime variable monitoring and visualization |
| **STM32Cube MCU package** (for example `STM32CubeF4`, `STM32CubeH7`) | Per-family package: CMSIS, HAL and LL drivers, BSP, middleware, and example projects |
| **Expansion packages** (`X-CUBE-*`) | Additional software: sensor drivers, connectivity, motor-control, self-test libraries |
| **Motor Control SDK and Workbench** | Field-oriented control (FOC) firmware generation and tuning for STM32 [Unverified: package names and supported parts vary] |

Licenses differ per component (HAL drivers are typically BSD-3-Clause and CMSIS is Apache-2.0, while middleware licenses vary). Verify each component you ship.

#### HAL versus LL

| Aspect | HAL | LL |
| --- | --- | --- |
| Abstraction | High-level, handle-based (`UART_HandleTypeDef`) | Thin, near-register inline functions |
| Portability across STM32 families | Good | Less (per-family differences show) |
| Code size / overhead | Larger, with state machines and parameter checks | Small |
| Modes | Polling, interrupt (`_IT`), DMA (`_DMA`) | You compose them |
| Typical use | Most peripheral init and non-critical paths | Fast ISRs, tight loops, custom protocols |

```c
/* HAL: portable and readable */
HAL_GPIO_TogglePin(GPIOA, GPIO_PIN_5);

/* LL: minimal overhead */
LL_GPIO_TogglePin(GPIOA, LL_GPIO_PIN_5);
```

The HAL and LL layers can be mixed in one project, and it is common to use HAL for setup and LL inside a time-critical interrupt handler.

#### Generated project structure and the CubeMX workflow

```mermaid
flowchart TD
    A["Select MCU or board in CubeMX"] --> B["Configure pins, clock tree, peripherals, DMA, NVIC"]
    B --> C["Optional: enable middleware (FreeRTOS, USB, LwIP)"]
    C --> D["Generate code (.ioc saved in the project)"]
    D --> E["Add application code inside USER CODE regions"]
    E --> F["Build and flash (CubeIDE, CMake, or Makefile)"]
    F --> G["Change configuration? Regenerate; USER CODE regions are preserved"]
    G --> D
```

A generated `main()` follows this shape:

```c
int main(void)
{
  HAL_Init();                      /* HAL, SysTick 1 kHz time base, NVIC priority grouping */
  SystemClock_Config();            /* oscillators, PLL, bus prescalers */
  MX_GPIO_Init();
  MX_DMA_Init();                   /* generated before the peripherals that use DMA */
  MX_USART2_UART_Init();

  /* USER CODE BEGIN 2 */
  app_init();
  /* USER CODE END 2 */

  while (1) {
    /* USER CODE BEGIN 3 */
    app_poll();
    /* USER CODE END 3 */
  }
}
```

**Regeneration rules:** code written outside `USER CODE BEGIN/END` markers can be overwritten when the project is regenerated. Keep application logic in **separate files** (`app.c`, `control.c`) and call into it from the user regions. This also keeps portable logic free of CubeMX-specific headers.

#### Example: DMA-driven UART reception with idle-line detection

This is a common pattern for framed commands from a host computer or another controller: DMA fills a buffer, and the UART idle-line event tells the CPU that a burst of bytes has ended, so no per-byte interrupt is needed.

```c
#include "main.h"
#include <string.h>

extern UART_HandleTypeDef huart2;

#define RX_BUF_LEN 64u
static uint8_t rx_buf[RX_BUF_LEN];

static void start_rx(void)
{
    HAL_UARTEx_ReceiveToIdle_DMA(&huart2, rx_buf, RX_BUF_LEN);
    __HAL_DMA_DISABLE_IT(huart2.hdmarx, DMA_IT_HT);     /* skip half-transfer events */
}

void app_init(void) { start_rx(); }

/* Called from interrupt context by the HAL IRQ handler. Keep it short. */
void HAL_UARTEx_RxEventCallback(UART_HandleTypeDef *huart, uint16_t size)
{
    if (huart->Instance == USART2) {
        /* On cores with a data cache (e.g. Cortex-M7), invalidate the cache lines of
           rx_buf before reading it, and place the buffer in a cache-aligned or
           non-cacheable region. */
        frame_fifo_push_isr(rx_buf, size);              /* copy out; parse in a normal context */
        start_rx();                                      /* re-arm reception */
    }
}

void HAL_UART_ErrorCallback(UART_HandleTypeDef *huart)
{
    if (huart->Instance == USART2) { start_rx(); }      /* recover from overrun / framing errors */
}
```

`frame_fifo_push_isr` is an application function that copies bytes into a ring buffer for a task or main loop to parse.

#### RTOS integration

- CubeMX can add **FreeRTOS** through a CMSIS-RTOS v2 wrapper (`osThreadNew`, `osMessageQueueNew`, and similar calls). [Unverified] Other kernels, such as ThreadX, are offered on some packages; check the current pack list.
- FreeRTOS uses SysTick for its own tick, so ST recommends selecting a **different timebase source** (a spare hardware timer) for the HAL's `HAL_Delay()`/`HAL_GetTick()` when an RTOS is enabled. CubeMX prompts for this.
- The HAL's handle "lock" (`__HAL_LOCK`) is a simple state flag rather than an RTOS mutex. Calling the same peripheral handle from two tasks can return `HAL_BUSY` or corrupt state, so serialize access with your own mutex or a single owning task.
- Interrupt priorities must respect the FreeRTOS setting `configMAX_SYSCALL_INTERRUPT_PRIORITY`: an ISR that calls `...FromISR()` functions must have a numerically **greater or equal** priority value (that is, logically lower priority) than the configured limit on Cortex-M.

#### Strengths and limits

- **Strengths:** first-party support for every STM32 peripheral, mature documentation and reference examples, a graphical clock and pin planner (this prevents pin-mux mistakes), safety-related packages such as self-test libraries [Unverified: check which certifications apply to your part and package version], and integrated programming tools.
- **Limits:** STM32-only (a family change means rewriting the hardware layer), generated code is verbose and awkward in code review, HAL overhead and blocking calls (`HAL_MAX_DELAY`) can hurt real-time behavior, and updating a Cube package version can change generated code and behavior.
- **Robotics fit:** strong for motor controllers and sensor boards where timers, ADC-with-DMA, and complementary PWM matter. Use LL or direct register access in the innermost control ISR if HAL overhead is measurable.

---

### ESP-IDF

#### Architecture

ESP-IDF is Espressif's official development framework for the ESP32 family (ESP32, ESP32-S2, S3, C3, C6, H2, and newer parts; [Unverified] the supported-chip list depends on the release). It is built around a **component model**: every functional unit (`esp_wifi`, `driver`, `nvs_flash`, `lwip`, `mbedtls`, and your own code) is a component with its own `CMakeLists.txt`. Its kernel is **FreeRTOS**, using Espressif's modified version with symmetric multiprocessing on dual-core chips.

| Element | Detail |
| --- | --- |
| **Build** | CMake driven by the `idf.py` wrapper; toolchains installed by `install.sh`/`install.bat` and activated by `export.sh` |
| **Configuration** | Kconfig via `idf.py menuconfig`, saved to `sdkconfig` (with `sdkconfig.defaults` for team-shared settings) |
| **Entry point** | `void app_main(void)` runs inside a FreeRTOS task; it may return |
| **Error handling** | `esp_err_t` return codes; `ESP_ERROR_CHECK()` aborts on error |
| **Logging** | `ESP_LOGI/W/E(TAG, "...")` with per-tag runtime log levels |
| **Storage** | NVS (key-value store), partition tables, filesystems (SPIFFS, LittleFS, FAT via components) |
| **Networking** | Wi-Fi, Bluetooth LE (NimBLE or Bluedroid), lwIP, HTTP(S), MQTT, mDNS, and others |
| **Peripheral drivers** | GPIO, LEDC (PWM), MCPWM (motor-control PWM), PCNT (pulse counter, useful for encoders), RMT, I²C, SPI, TWAI (CAN-compatible), UART, ADC, I²S, USB |
| **Component manager** | ESP Component Registry: `idf_component.yml`, `idf.py add-dependency` |
| **Security** | Secure boot, flash encryption, secure OTA, eFuse-based settings (feature availability varies by chip) |

The driver API names and signatures changed between IDF major versions (for example, newer ADC, timer, PCNT, and MCPWM driver APIs). [Unverified] Code samples from older tutorials may not compile against current releases.

#### Project layout and workflow

```text
robot_node/
├── CMakeLists.txt
├── sdkconfig.defaults
├── partitions.csv
├── main/
│   ├── CMakeLists.txt
│   └── main.c
└── components/
    └── motion_core/           # portable logic component
```

```cmake
# CMakeLists.txt (project root)
cmake_minimum_required(VERSION 3.16)
include($ENV{IDF_PATH}/tools/cmake/project.cmake)
project(robot_node)
```

```cmake
# main/CMakeLists.txt
idf_component_register(SRCS "main.c" INCLUDE_DIRS ".")
```

```bash
# One-time install (paths and versions depend on your setup)
./install.sh esp32s3
. ./export.sh

idf.py set-target esp32s3
idf.py menuconfig
idf.py build
idf.py -p /dev/ttyUSB0 flash monitor
```

#### Example: emergency-stop input interrupt feeding a task

A hardware input triggers an ISR, which sends an event through a queue to a task that performs the reaction. The physical e-stop chain must cut actuator power in **hardware**. This software path is for notification, logging, and state handling.

```c
#include <stdint.h>
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "freertos/queue.h"
#include "driver/gpio.h"
#include "esp_log.h"
#include "esp_timer.h"

#define ESTOP_GPIO GPIO_NUM_4
static const char *TAG = "estop";
static QueueHandle_t s_evt_q;

extern void drive_outputs_safe_state(void);     /* application function */

static void IRAM_ATTR estop_isr(void *arg)
{
    uint32_t pin = (uint32_t)(uintptr_t)arg;
    BaseType_t woken = pdFALSE;
    xQueueSendFromISR(s_evt_q, &pin, &woken);
    if (woken == pdTRUE) {
        portYIELD_FROM_ISR();                   /* macro form varies by IDF version */
    }
}

static void estop_task(void *arg)
{
    uint32_t pin;
    for (;;) {
        if (xQueueReceive(s_evt_q, &pin, portMAX_DELAY) == pdTRUE) {
            drive_outputs_safe_state();
            ESP_LOGW(TAG, "E-stop asserted on GPIO %" PRIu32 " at t=%lld us",
                     pin, (long long)esp_timer_get_time());
        }
    }
}

void app_main(void)
{
    s_evt_q = xQueueCreate(8, sizeof(uint32_t));
    configASSERT(s_evt_q != NULL);

    gpio_config_t io = {
        .pin_bit_mask = 1ULL << ESTOP_GPIO,
        .mode         = GPIO_MODE_INPUT,
        .pull_up_en   = GPIO_PULLUP_ENABLE,
        .pull_down_en = GPIO_PULLDOWN_DISABLE,
        .intr_type    = GPIO_INTR_NEGEDGE,       /* normally-high input, asserted low */
    };
    ESP_ERROR_CHECK(gpio_config(&io));
    ESP_ERROR_CHECK(gpio_install_isr_service(0));
    ESP_ERROR_CHECK(gpio_isr_handler_add(ESTOP_GPIO, estop_isr, (void *)(uintptr_t)ESTOP_GPIO));

    xTaskCreate(estop_task, "estop", 4096, NULL, 10, NULL);
}
```

**Output** (representative; timestamps and formatting vary)

```text
W (5423) estop: E-stop asserted on GPIO 4 at t=5423107 us
```

The `IRAM_ATTR` attribute places the ISR in internal RAM so it can run even while the flash cache is disabled (for example during flash writes). `PRIu32` requires `#include <inttypes.h>`.

#### OTA, partitions, and rollback

ESP-IDF divides flash using a **partition table**. A dual-slot OTA layout looks like:

```csv
# Name,    Type, SubType, Offset,   Size
nvs,       data, nvs,     0x9000,   0x6000
otadata,   data, ota,     0xf000,   0x2000
phy_init,  data, phy,     0x11000,  0x1000
ota_0,     app,  ota_0,   0x20000,  1M
ota_1,     app,  ota_1,   0x120000, 1M
```

App partitions must be aligned to 64 KiB. Enable the custom table (`CONFIG_PARTITION_TABLE_CUSTOM=y`, `CONFIG_PARTITION_TABLE_CUSTOM_FILENAME="partitions.csv"`) and app rollback (`CONFIG_BOOTLOADER_APP_ROLLBACK_ENABLE=y`). After an update, the new image boots in a **pending-verify** state and must confirm itself, or the bootloader reverts on the next reset.

```c
#include "esp_ota_ops.h"

void app_confirm_if_healthy(bool healthy)
{
    const esp_partition_t *running = esp_ota_get_running_partition();
    esp_ota_img_states_t state;
    if (esp_ota_get_state_partition(running, &state) == ESP_OK &&
        state == ESP_OTA_IMG_PENDING_VERIFY) {
        if (healthy) {
            esp_ota_mark_app_valid_cancel_rollback();
        } else {
            esp_ota_mark_app_invalid_rollback_and_reboot();
        }
    }
}
```

Call it only after real health checks (motor bus enumerated, sensors reading sane values), not at the first line of `app_main`. The `esp_https_ota` component provides a higher-level HTTPS download-and-flash flow.

#### Robotics-relevant considerations

- **Tick rate.** The FreeRTOS tick frequency is set by `CONFIG_FREERTOS_HZ`. [Unverified] The default has commonly been 100 Hz, giving 10 ms granularity: `vTaskDelay(pdMS_TO_TICKS(1))` then evaluates to zero ticks and merely yields. Raise the tick rate or use hardware timers (`esp_timer`, GPTimer, MCPWM) for sub-10 ms timing.
- **Jitter sources.** Wi-Fi and Bluetooth activity, flash cache misses, and flash writes add latency. [Inference] A hard-real-time current or commutation loop generally belongs in dedicated hardware (MCPWM with hardware fault inputs) or on a separate motor-control MCU, with the ESP32 handling communication and supervision.
- **Task pinning.** On dual-core chips, `xTaskCreatePinnedToCore()` fixes a task to a core, which is useful to keep time-critical work away from the core running the radio stack. [Inference] Whether this helps depends on the workload; measure.
- **Watchdogs.** The task watchdog (TWDT) and interrupt watchdog catch stalls. Register control tasks with `esp_task_wdt_add()` and feed the watchdog from real progress checks.
- **micro-ROS.** A community-maintained ESP-IDF component exists for micro-ROS, connecting the node to a ROS 2 graph over serial or Wi-Fi transports. [Unverified] Verify current support and transport options.
- **Arduino as a component.** ESP-IDF can include the Arduino core as a component, letting a project reuse Arduino libraries while keeping IDF control of the build and configuration. [Unverified] Version compatibility between the Arduino core and the IDF release matters.

---

### Zephyr

#### Architecture

Zephyr is an open-source (Apache-2.0) RTOS and framework hosted by the Linux Foundation. It combines a configurable kernel with a large driver model, networking, Bluetooth, USB, filesystems, logging, a shell, power management, and a test framework, and it supports many architectures and hundreds of boards. [Unverified] Exact counts change each release.

Two configuration systems are central:

- **Kconfig** selects **software features** (`CONFIG_GPIO=y`, `CONFIG_LOG=y`), using the same mechanism the Linux kernel uses.
- **Devicetree** describes **hardware** (buses, peripherals, pins, aliases). A board provides a `.dts`, and applications can add `.overlay` files to modify or extend it.

```mermaid
flowchart LR
    A["prj.conf + board defconfig"] --> K["Kconfig"]
    K --> H1["autoconf.h + .config"]
    B["Board .dts + app .overlay"] --> D["Devicetree compiler"]
    D --> H2["devicetree_generated.h"]
    H1 --> C["CMake + Ninja build"]
    H2 --> C
    S["App sources + kernel, drivers, modules"] --> C
    C --> O["zephyr.elf / .bin / .hex"]
    O --> F["west flash / west debug"]
```

**Workspace management:** the `west` meta-tool manages a workspace from a manifest (`west.yml`) that pins the Zephyr repository and its **modules** (vendor HALs such as `hal_stm32` and `hal_espressif`, MCUboot, cryptography libraries, and others) to exact revisions.

```bash
pip install west
west init ~/zephyrproject
cd ~/zephyrproject && west update
west zephyr-export
pip install -r zephyr/scripts/requirements.txt
# Install the Zephyr SDK (toolchains) following the official Getting Started guide

west build -p auto -b nucleo_f446re path/to/robot_node
west flash
west build -t menuconfig          # interactive Kconfig
```

Board identifiers changed in recent releases: newer versions use `board[@revision]/qualifiers` (for example `nrf52840dk/nrf52840`), where older ones used a single name. [Unverified] Confirm the board name syntax for your release with `west boards`.

#### Application layout

```text
robot_node/
├── CMakeLists.txt
├── prj.conf
├── boards/
│   └── nucleo_f446re.overlay
└── src/
    └── main.c
```

```cmake
cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(robot_node)
target_sources(app PRIVATE src/main.c)
```

```text
# prj.conf
CONFIG_GPIO=y
CONFIG_LOG=y
CONFIG_ASSERT=y
CONFIG_THREAD_NAME=y
CONFIG_HW_STACK_PROTECTION=y
```

[Unverified] Option availability (for example `CONFIG_HW_STACK_PROTECTION`) depends on the architecture and release.

```dts
/* boards/nucleo_f446re.overlay: illustrative; node labels are board-specific */
/ {
    aliases {
        status-led = &green_led_2;
    };
};

&usart2 {
    status = "okay";
    current-speed = <921600>;
};
```

Devicetree nodes are accessed in C through macros resolved at build time: `DT_ALIAS(led0)`, `DT_NODELABEL(usart2)`, `GPIO_DT_SPEC_GET(...)`, `DEVICE_DT_GET(...)`. A misspelled node name or missing alias fails at **compile time**, not at runtime.

#### Kernel objects

| Object | API examples | Use |
| --- | --- | --- |
| Thread | `K_THREAD_DEFINE`, `k_thread_create`, `k_sleep` | Concurrent activities |
| Semaphore | `k_sem_give`, `k_sem_take` | Signaling, resource counting |
| Mutex | `k_mutex_lock`, `k_mutex_unlock` | Mutual exclusion (with priority inheritance) |
| Message queue | `K_MSGQ_DEFINE`, `k_msgq_put`, `k_msgq_get` | Copy-based fixed-size messages between threads or from ISRs |
| FIFO / LIFO | `k_fifo_put`, `k_fifo_get` | Pointer-passing queues |
| Work queue | `k_work_submit`, `K_WORK_DELAYABLE_DEFINE` | Deferring ISR work to thread context |
| Timer | `k_timer_start` | Periodic or one-shot callbacks |
| Event / poll | `k_event_post`, `k_poll` | Waiting on multiple conditions |

Zephyr also provides `zbus` (a publish/subscribe message bus), settings storage, a shell, and a logging subsystem with deferred processing.

#### Example: sampler and supervisor threads with a message queue

```c
#include <zephyr/kernel.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/logging/log.h>

LOG_MODULE_REGISTER(robot_node, LOG_LEVEL_INF);

#define SAMPLE_PERIOD_MS  10
#define CURRENT_LIMIT_MA  20000

struct sample {
    int32_t  current_mA;
    uint32_t ts_ms;
};

K_MSGQ_DEFINE(sample_q, sizeof(struct sample), 8, 4);

static const struct gpio_dt_spec led = GPIO_DT_SPEC_GET(DT_ALIAS(led0), gpios);

extern int32_t read_current_mA(void);     /* wraps an ADC or sensor driver call */
extern void    drive_disable(void);       /* drive outputs to the safe state */

static void sampler_thread(void *a, void *b, void *c)
{
    ARG_UNUSED(a); ARG_UNUSED(b); ARG_UNUSED(c);
    int64_t next = k_uptime_get();

    for (;;) {
        struct sample s = {
            .current_mA = read_current_mA(),
            .ts_ms      = (uint32_t)k_uptime_get(),
        };
        if (k_msgq_put(&sample_q, &s, K_NO_WAIT) != 0) {
            LOG_WRN("queue full, sample dropped");
        }
        next += SAMPLE_PERIOD_MS;
        k_sleep(K_TIMEOUT_ABS_MS(next));          /* absolute deadline: no drift accumulation */
    }
}

static void supervisor_thread(void *a, void *b, void *c)
{
    ARG_UNUSED(a); ARG_UNUSED(b); ARG_UNUSED(c);
    struct sample s;

    for (;;) {
        if (k_msgq_get(&sample_q, &s, K_MSEC(100)) != 0) {
            LOG_ERR("sensor timeout");
            drive_disable();
            gpio_pin_set_dt(&led, 1);
            continue;
        }
        if (s.current_mA > CURRENT_LIMIT_MA || s.current_mA < -CURRENT_LIMIT_MA) {
            LOG_ERR("overcurrent: %d mA", (int)s.current_mA);
            drive_disable();
            gpio_pin_set_dt(&led, 1);
        }
    }
}

/* In Zephyr, a numerically lower priority value is a higher priority (preemptible threads). */
K_THREAD_DEFINE(sampler_tid,    1024, sampler_thread,    NULL, NULL, NULL, 5, 0, 0);
K_THREAD_DEFINE(supervisor_tid, 1024, supervisor_thread, NULL, NULL, NULL, 6, 0, 0);

int main(void)
{
    if (!gpio_is_ready_dt(&led)) {
        LOG_ERR("LED GPIO not ready");
        return 0;
    }
    gpio_pin_configure_dt(&led, GPIO_OUTPUT_INACTIVE);
    LOG_INF("robot_node started");
    return 0;
}
```

**Output** (representative; log format and timestamps depend on configuration)

```text
[00:00:00.012,000] <inf> robot_node: robot_node started
[00:00:03.410,000] <err> robot_node: overcurrent: 21350 mA
```

Older Zephyr releases used `void main(void)`; current releases use `int main(void)`. [Unverified] Confirm against your version. The `K_TIMEOUT_ABS_MS` call gives absolute-time scheduling, which avoids the cumulative drift that `k_msleep(10)` inside a loop produces when the loop body takes non-zero time.

#### Testing, boot, and update

- **Twister** is Zephyr's test runner. It builds and runs test suites across many boards and platforms, filtering by capability. **ztest** is the assertion and test-case framework. The **`native_sim`** target compiles Zephyr applications as a host executable, so much application logic can be tested on a PC. [Unverified] `native_sim` superseded the older `native_posix` in recent releases. QEMU and Renode targets provide emulated runs.
- **MCUboot** is the standard bootloader in the Zephyr ecosystem, with swap-based or direct-XIP image modes. Signing uses `west sign` or MCUboot's `imgtool`; updates can be transferred through the management protocol (SMP/mcumgr) over serial, Bluetooth, or UDP. [Unverified] Mode names and Kconfig options vary by release.
- **Security and safety.** Zephyr integrates with Trusted Firmware-M on supported Armv8-M parts. A safety-related working group exists in the project. [Unverified] Certification status of any given release or subsystem should be checked directly before relying on it for a safety case.
- **Release model.** Zephyr publishes regular releases and designates some as long-term support (LTS). [Unverified] Check the project's release page for the current LTS line and support window.
- **micro-ROS.** Zephyr is one of the RTOSes supported by micro-ROS for connecting microcontrollers to ROS 2 graphs. [Unverified] Confirm the supported boards and transports for your target.

#### Strengths and limits

- **Strengths:** portability across vendors and architectures, hardware described in data (devicetree) rather than scattered constants, a large integrated feature set, strong CI and testing culture, active upstream community.
- **Limits:** steep learning curve (Kconfig, devicetree, CMake, west, and kernel concepts all at once), large build times and footprint compared with a bare-metal HAL project, quickly changing APIs between releases, and some vendor peripherals may be exposed less completely than through the vendor's own SDK.

---

### Cross-Framework Concerns

#### Priority conventions differ

A frequent source of bugs when moving between frameworks is the direction of priority numbers.

| Environment | Higher priority means |
| --- | --- |
| FreeRTOS (including ESP-IDF and CMSIS-RTOS v2 mapping) | **Larger** number |
| Zephyr preemptible threads | **Smaller** number (negative values are cooperative threads, which are not preempted by other threads) |
| Arm Cortex-M NVIC interrupt priority | **Smaller** number |
| Arduino | No task priorities on most cores; interrupts follow the hardware |

#### Interrupt rules

- **STM32 HAL callbacks** (`HAL_UART_RxCpltCallback`, and similar) execute in interrupt context. Do not block or call RTOS functions that lack an ISR-safe variant.
- **FreeRTOS** requires `...FromISR()` variants inside ISRs.
- **Zephyr** allows only kernel calls that are documented as ISR-safe (for example non-blocking `k_msgq_put(..., K_NO_WAIT)`, `k_sem_give`, `k_work_submit`).
- **ESP-IDF** requires ISR code and any data it touches to be in IRAM/DRAM when flagged `ESP_INTR_FLAG_IRAM` or when it must run during flash operations.
- Keep ISRs short: capture data, signal a task, and do the processing in thread context.

#### Scheduling budget

For a set of $n$ independent periodic tasks with deadlines equal to periods, under rate-monotonic priority assignment (shorter period gets higher priority), the Liu and Layland **sufficient** utilization bound is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \;\le\; n\left(2^{1/n} - 1\right)$$

where $C_i$ is the worst-case execution time and $T_i$ the period. The bound approaches $\ln 2 \approx 0.693$ as $n$ grows. Exceeding the bound does not necessarily mean a missed deadline, but staying under it guarantees schedulability under the stated assumptions.

**Example.** Three tasks on an RTOS-based framework:

| Task | $C_i$ | $T_i$ | $C_i/T_i$ |
| --- | --- | --- | --- |
| Control loop | 150 µs | 1 ms | 0.15 |
| Command handling | 400 µs | 5 ms | 0.08 |
| Telemetry | 2 ms | 100 ms | 0.02 |

$$U = 0.15 + 0.08 + 0.02 = 0.25 \;<\; 3\left(2^{1/3}-1\right) \approx 0.780$$

The margin is comfortable, but the model omits ISR time, kernel overhead, and blocking on shared resources. Add these terms, and measure $C_i$ on the target rather than estimating it. [Inference] Real systems with shared resources and interrupt load need a more detailed analysis (response-time analysis) than the simple bound.

#### Memory and footprint

| Concern | Guidance |
| --- | --- |
| **Flash / RAM use** | Bare-metal HAL projects are typically smallest; RTOS-based frameworks add kernel, driver, and logging overhead. [Unverified] Measure with your configuration, since feature selection dominates. |
| **Stack sizing** | Every RTOS thread needs its own stack. Enable the framework's stack-usage tools (FreeRTOS high-water marks, Zephyr thread analyzer and stack sentinels) and measure under worst-case load. |
| **Heap use** | Prefer static allocation for control paths. Heap fragmentation is an especially common problem with Arduino `String` and dynamic allocation in long-running nodes. |
| **Debug versus release** | Logging and assertions can double flash use. Compare release-configuration sizes when deciding whether a part fits. |

#### Power management

Each framework exposes low-power modes differently: Zephyr has a power-management subsystem and device runtime PM, ESP-IDF provides `esp_pm` with automatic light sleep and deep-sleep APIs, STM32Cube exposes the HAL low-power entry functions plus tickless idle through FreeRTOS, and Arduino support depends on the core and often requires vendor-specific libraries. The framework does not replace the need to configure pins, peripherals, and wake sources correctly.

#### Update and security features

| Feature | Arduino | STM32Cube | ESP-IDF | Zephyr |
| --- | --- | --- | --- | --- |
| Bootloader | Board-specific | ST bootloaders, user-supplied | Second-stage bootloader included | MCUboot |
| OTA transport | Libraries (for example Wi-Fi OTA on supported boards) | User-built or expansion packages | `esp_https_ota`, other components | mcumgr/SMP, DFU, LwM2M |
| Rollback | Rare | User-built | Built in (with the option enabled) | Test/confirm via MCUboot |
| Secure boot / encryption | Board-dependent | Part-dependent (TrustZone, option bytes, secure boot on certain families) | Chip-dependent secure boot and flash encryption | MCUboot signing, TF-M on supported parts |

Whatever the framework, **sign images, verify before activation, keep a recovery path, and confirm only after health checks**.

---

### Portability Strategy: Keep Logic Independent

Because frameworks differ in API, threading model, and lifecycle, isolate framework calls behind **your own small interface** and keep control, safety, and protocol logic in plain C or C++ that compiles anywhere. This also makes the logic testable on a host PC.

```c
/* include/hal_time.h : the seam your application logic depends on */
#include <stdint.h>
uint32_t hal_now_ms(void);
void     hal_delay_ms(uint32_t ms);
```

```c
/* platform/stm32cube/hal_time.c */
#include "main.h"
uint32_t hal_now_ms(void)           { return HAL_GetTick(); }
void     hal_delay_ms(uint32_t ms)  { HAL_Delay(ms); }

/* platform/esp_idf/hal_time.c */
#include "esp_timer.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
uint32_t hal_now_ms(void)           { return (uint32_t)(esp_timer_get_time() / 1000); }
void     hal_delay_ms(uint32_t ms)  { vTaskDelay(pdMS_TO_TICKS(ms)); }

/* platform/zephyr/hal_time.c */
#include <zephyr/kernel.h>
uint32_t hal_now_ms(void)           { return k_uptime_get_32(); }
void     hal_delay_ms(uint32_t ms)  { k_msleep(ms); }
```

```cpp
// platform/arduino/hal_time.cpp
#include <Arduino.h>
extern "C" uint32_t hal_now_ms(void)           { return millis(); }
extern "C" void     hal_delay_ms(uint32_t ms)  { delay(ms); }
```

The same approach applies to GPIO, PWM, ADC, CAN, and non-volatile storage. Keep the interface small, define it in terms of what your logic needs (not what the framework offers), and avoid leaking framework types (`UART_HandleTypeDef`, `struct device`, `esp_err_t`) into portable code.

**Robotics guidance**

- Structure the codebase as a **portable core library** (kinematics, controllers, state machines, protocol codecs) plus **thin platform adapters** per framework and per ROS 2 bridge.
- Test the core on a host machine and run a subset of tests on the target.
- Keep safety-related behavior (safe state on fault, watchdog policy, command timeout) in your own tested code and in **hardware**, not inside third-party libraries whose behavior may change on upgrade.

---

### Selection Guide

```mermaid
flowchart TD
    A["New robot subsystem"] --> B{"Target silicon already fixed?"}
    B -->|"ESP32 family (wireless node, gateway)"| E["ESP-IDF; Arduino component for quick prototypes"]
    B -->|"STM32 only"| S{"Need portability, upstream OTA and security stack, or a large RTOS feature set?"}
    S -->|"No: peripheral-heavy, ST tools preferred"| ST["STM32Cube HAL/LL, optional FreeRTOS"]
    S -->|"Yes"| Z1["Zephyr on STM32"]
    B -->|"Not fixed, or multi-vendor product line"| Z2["Zephyr"]
    B -->|"Prototype, teaching, one-off demo"| AR["Arduino; plan a migration path"]
    E --> V["Wrap hardware behind your own HAL header; test logic on host"]
    ST --> V
    Z1 --> V
    Z2 --> V
    AR --> V
```

| Situation | Reasonable choice | Reasoning |
| --- | --- | --- |
| Wi-Fi/BLE sensor or gateway node with OTA | ESP-IDF | Integrated radios, OTA, rollback, and security in one SDK |
| Motor or joint controller on STM32 with timers, ADC, DMA | STM32Cube HAL/LL (optionally FreeRTOS) | Vendor-tested peripheral support and pin/clock planning tools |
| Product line spanning several MCU vendors | Zephyr | One kernel, driver model, and build flow across vendors |
| Long-lived product needing signed updates and a standard bootloader | Zephyr with MCUboot, or STM32/ESP-IDF with their secure boot chains | Standardized image handling and rollback |
| Proof of concept, classroom, quick sensor trial | Arduino | Minimal setup; migrate the validated logic later |
| Mixed team, unsure of the final MCU | Any, but keep a HAL seam and host tests | Limits the cost of switching |

Criteria to weigh explicitly:

1. **Silicon commitment and supply risk:** vendor-locked frameworks are cheap to use and expensive to leave.
2. **Real-time requirements:** hard deadlines may call for bare-metal or a small RTOS plus hardware timers.
3. **Connectivity and update needs:** built-in stacks and OTA reduce integration work.
4. **Team skills and onboarding time:** Zephyr's configuration model pays off in large teams but slows small ones.
5. **Certification and safety evidence:** check available qualification artifacts and how they apply to your assurance level.
6. **Ecosystem and maintenance:** long-term support policies, release cadence, and license terms.

---

### Version Management and Reproducibility

Frameworks evolve quickly, and unpinned dependencies produce builds that work today and break next month.

| Framework | Pinning practice |
| --- | --- |
| **Arduino** | Pin the board-core version and library versions; use `arduino-cli` profiles (`sketch.yaml`) or PlatformIO `lib_deps` with exact versions |
| **STM32Cube** | Pin the MCU package version; commit the `.ioc` file and generated code; use a container with a fixed `arm-none-eabi-gcc` |
| **ESP-IDF** | Pin the IDF release (tag or container image) and component versions in `idf_component.yml` and `dependencies.lock` |
| **Zephyr** | Pin the revision in `west.yml`, use a fixed Zephyr SDK version, and keep application code out of the upstream tree |

**Practices**

- Build in **containers or reproducible toolchain installs** so CI and developers produce identical binaries.
- Record the exact framework version, configuration, and commit in the firmware's build metadata.
- Upgrade **deliberately**: read the release notes and migration guides, run the full test suite, and re-measure timing and footprint, since driver behavior and defaults can change.
- Store the ELF and symbols for every released image so field crashes can be decoded.

---

### Common Pitfalls

- **Blocking calls in control paths:** `delay()`, `HAL_Delay()`, or busy-wait polling with `HAL_MAX_DELAY` stall the loop and hide timing problems.
- **Regeneration overwriting code:** editing CubeMX-generated files outside `USER CODE` regions loses changes on the next generation.
- **HAL handles shared between tasks** without a mutex, causing `HAL_BUSY` errors and corrupted transfers.
- **Data cache and DMA:** on cores with data caches, DMA buffers need cache maintenance or non-cacheable placement.
- **Wrong priority direction** after moving code between FreeRTOS and Zephyr, or between RTOS priorities and NVIC priorities.
- **ISR misuse:** calling non-ISR-safe kernel APIs, or doing long work inside a handler.
- **Millisecond ticks that are too coarse:** an RTOS tick of 10 ms makes 1 ms delays meaningless.
- **Assuming `analogWrite()` frequencies suit the actuator**, then hearing whine or overheating a driver.
- **Ignoring flash-cache behavior on ESP32:** ISRs and data not placed in IRAM/DRAM can crash or stall during flash operations.
- **Kconfig or devicetree changes not reflected** because of stale build directories. Use a pristine build (`west build -p always`, `idf.py fullclean`) when configuration behaves unexpectedly.
- **Stack overflow in RTOS threads:** default stack sizes are often too small once logging or floating-point formatting is enabled.
- **Trusting library defaults:** third-party drivers may block, allocate memory, or assume specific timing.
- **Unpinned versions:** an automatic update to a core or component changes behavior between builds.
- **Confirming OTA images too early:** marking an update valid before real health checks defeats rollback.
- **Letting the framework leak into the application logic**, which makes host testing and future migration expensive.
- **Treating a working prototype as production firmware** without watchdogs, fault handling, update security, and a recovery path.

---

**Conclusion**

Arduino, STM32Cube, ESP-IDF, and Zephyr occupy different points on the spectrum from **simplicity** to **control and scale**. Arduino minimizes time to first result; STM32Cube gives first-party depth on one silicon family; ESP-IDF integrates connectivity, OTA, and security for the ESP32 line; and Zephyr offers a vendor-neutral RTOS with a rigorous configuration model. They overlap in practice: many Arduino cores rest on vendor SDKs, and Zephyr reuses vendor HALs. Sound projects choose a framework based on silicon commitment, real-time and connectivity needs, update and security requirements, and team skills, pin every version, and keep control and safety logic behind a small hardware interface so it can be tested on a host and moved between frameworks. Whatever the choice, actuator safety belongs in hardware and in carefully verified code, not in framework defaults.

**Related Topics**

- RTOS fundamentals: scheduling, priority inversion, and priority inheritance
- Devicetree and Kconfig in depth (bindings, overlays, configuration fragments)
- Host-based testing with Unity, CMock, ztest, and `native_sim`
- micro-ROS integration on Zephyr, FreeRTOS, ESP-IDF, and STM32
- Bootloaders (MCUboot) and secure firmware update design
- CMSIS-RTOS v2 and FreeRTOS configuration on Cortex-M
- ESP32 dual-core programming, radio coexistence, and low-power modes
- STM32 timers, ADC with DMA, and motor-control peripherals
- Static analysis and MISRA C compliance across framework code
- Continuous integration for multi-target firmware (containers, Twister, matrix builds)
- Functional safety and qualification considerations for RTOS and vendor libraries
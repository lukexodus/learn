## Host Based Unit Testing for Firmware


### Purpose and Scope

**Host-based unit testing** compiles firmware modules with a native compiler (GCC or Clang for x86-64 or Arm64) and runs them as ordinary programs on a developer PC or CI server. The hardware is replaced by test doubles (stubs, fakes, mocks) that stand in for registers, peripherals, clocks, and interrupts. No board, debug probe, or flash cycle is involved.

In robotics and automation this technique matters because:

- Control logic, protocol parsers, safety state machines, and kinematics are mostly **pure computation** wrapped around a thin hardware layer. That computation can be exercised exhaustively without a robot.
- Hardware-in-the-loop (HIL) time is scarce, and a mistake on real hardware can damage actuators or endanger people. Bugs found on the host never reach the motor.
- Fault paths (sensor dropout, CAN timeout, over-current, corrupted frames) are hard or unsafe to provoke on a real machine but trivial to inject through a fake.
- Fast feedback (milliseconds to seconds per run) makes test-driven development (TDD) practical and lets CI run thousands of tests on every commit.

**Key Points**

- Host tests verify **logic**, not **hardware behavior**. They cannot prove that timing, DMA, interrupt latency, clock trees, or electrical behavior are right.
- Testability is a **design property**: it comes from separating logic from hardware access through seams (interfaces the tests can substitute).
- A host build differs from the target build in word size, endianness handling, compiler, libc, and floating-point behavior. Design tests to expose, not hide, those differences.
- Host testing complements on-target testing and HIL testing. It does not replace them.
- Tool names, options, and generated-function conventions vary across framework versions. Verify against the documentation of the release you use.

---

### Where Host Tests Fit

Firmware verification is layered. Each layer trades speed and repeatability against realism.

```mermaid
flowchart TD
    A["Static analysis and compiler warnings (seconds)"] --> B["Host unit tests: logic, state machines, parsers (seconds)"]
    B --> C["Host integration tests: several modules plus simulated peripherals (seconds to minutes)"]
    C --> D["Emulated target: QEMU or Renode running the real binary (minutes)"]
    D --> E["On-target tests: real MCU, real peripherals (minutes)"]
    E --> F["Hardware-in-the-loop: real plant, sensors, actuators (hours)"]
```

| Property | Host unit test | Emulated target | On-target test | HIL |
| --- | --- | --- | --- | --- |
| Feedback speed | Fastest | Moderate | Slow (flash cycle) | Slowest |
| Hardware needed | None | None | Board + probe | Board + plant rig |
| Runs in CI trivially | Yes | Yes | Needs a device farm | Needs a lab rig |
| Catches logic errors | Yes | Yes | Yes | Yes |
| Catches word-size and toolchain-specific bugs | Partly | Yes | Yes | Yes |
| Catches timing, DMA, interrupt-latency, clock bugs | No | Partly | Yes | Yes |
| Catches electrical and mechanical issues | No | No | Partly | Yes |
| Fault injection ease | Excellent | Good | Poor | Poor and risky |

The feedback loop time for one edit-test cycle can be modeled as:

$$T_{fb} = T_{build} + T_{flash} + T_{run} + T_{observe}$$

A host build removes $T_{flash}$ (often the largest term on a target) and shrinks $T_{observe}$ because failures print directly to a terminal. [Inference] The size of the gain depends on project size and probe speed; measure your own loop.

**What host tests can and cannot catch**

| Catches well | Catches poorly or not at all |
| --- | --- |
| Off-by-one errors, wrong branch conditions, bad state transitions | Peripheral misconfiguration (wrong bit in a register) unless the register model is faithful |
| Buffer overruns and undefined behavior (with sanitizers) | Interrupt-versus-mainline races on real hardware |
| Integer overflow, sign, and saturation mistakes | Real-time deadline misses and jitter |
| Protocol parsing and framing errors | Cache, DMA coherency, and memory-map issues |
| Error-handling and recovery paths | Clock, power, and reset behavior |
| Numeric algorithm mistakes vs. a reference model | Compiler-specific code generation issues on the target |

---

### Designing Firmware for Testability

Testing is easy or hard depending on how the code is structured. The central idea is the **seam** (a term from Michael Feathers' *Working Effectively with Legacy Code*): a place where behavior can be substituted without editing the code under test.

**Layering**

A typical testable layout separates three layers:

1. **Application / domain logic:** control laws, state machines, protocol logic. No register access, no vendor headers.
2. **HAL interface (Hardware Abstraction Layer):** a small header declaring what the logic needs from hardware (`read_adc`, `set_pwm`, `now_ms`, `can_send`). The **header is the seam**.
3. **HAL implementations:** the real one (registers, DMA, interrupts) for the target build, and fakes for the host build.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img">
<title>Testable firmware layering (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">Testable Firmware Layering (svg_diagram)</text>
<rect x="180" y="40" width="360" height="52" fill="#cfe2f3" stroke="#333" />
<text x="360" y="63" text-anchor="middle" font-family="sans-serif" font-size="13">Application logic</text>
<text x="360" y="81" text-anchor="middle" font-family="sans-serif" font-size="10">control laws, state machines, parsers (pure C)</text>
<line x1="360" y1="92" x2="360" y2="126" stroke="#333" stroke-width="1.5" />
<polygon points="360,126 355,116 365,116" fill="#333" />
<rect x="180" y="128" width="360" height="52" fill="#fff2cc" stroke="#333" />
<text x="360" y="151" text-anchor="middle" font-family="sans-serif" font-size="13">HAL interface (header = seam)</text>
<text x="360" y="169" text-anchor="middle" font-family="sans-serif" font-size="10">hal_adc_read(), hal_pwm_set(), hal_now_ms()</text>
<line x1="270" y1="180" x2="150" y2="224" stroke="#333" stroke-width="1.5" />
<polygon points="150,224 160,216 156,226" fill="#333" />
<line x1="450" y1="180" x2="570" y2="224" stroke="#333" stroke-width="1.5" />
<polygon points="570,224 560,216 564,226" fill="#333" />
<rect x="20" y="226" width="270" height="60" fill="#d9ead3" stroke="#333" />
<text x="155" y="250" text-anchor="middle" font-family="sans-serif" font-size="13">Real HAL (target build)</text>
<text x="155" y="268" text-anchor="middle" font-family="sans-serif" font-size="10">registers, DMA, interrupts</text>
<rect x="430" y="226" width="270" height="60" fill="#f4cccc" stroke="#333" />
<text x="565" y="250" text-anchor="middle" font-family="sans-serif" font-size="13">Fake / mock HAL (host build)</text>
<text x="565" y="268" text-anchor="middle" font-family="sans-serif" font-size="10">scripted inputs, recorded outputs</text>
<text x="565" y="312" text-anchor="middle" font-family="sans-serif" font-size="10">used by the unit-test runner on the PC</text>
</svg>

**Seam types in C**

| Seam | Mechanism | Pros | Cons |
| --- | --- | --- | --- |
| **Link-time seam** | Same header, different `.c` file linked (real HAL vs. fake HAL) | Zero runtime cost; no production code change; simplest in C | One fake per test executable; per-test behavior needs settable state |
| **Function-pointer / ops-table injection** | Module receives a struct of function pointers at init | Per-test behavior; multiple instances; explicit dependencies | Small runtime indirection; more boilerplate |
| **Preprocessor seam** | `#ifdef UNIT_TEST` swaps a macro or address | Works for register base addresses and inline access | Clutters production code; test build diverges from production |
| **Linker wrapping** | GNU ld `--wrap=symbol` redirects calls to `__wrap_symbol` | Substitutes a function in legacy code without editing it | GNU-linker specific; does not intercept calls resolved within the same translation unit |
| **Compile-time polymorphism (C++)** | Templates or virtual interfaces | Type-safe; works with GoogleMock | Not applicable to pure C; care with footprint on small MCUs |

**Design rules that make code testable**

- Pass dependencies in (through parameters or an init struct) rather than reaching for globals.
- Keep **time** behind an interface (`now_ms()`), so tests advance a fake clock instead of waiting.
- Keep ISRs **thin**: the ISR reads hardware and posts data or an event, and a normal function contains the logic. Tests can then call the logic function directly.
- Return status codes or explicit result structs, so error paths are observable.
- Avoid hidden state in `static` variables inside functions; expose an `init` or `reset` so each test starts clean.
- Isolate vendor headers behind your own HAL header so host builds never include `stm32xx.h`-style files that assume the target.

---

### Frameworks and Tools

| Tool | Language | Role | Notes |
| --- | --- | --- | --- |
| **Unity** (ThrowTheSwitch) | C | Assertions, test runner macros | Small footprint, portable, can also run on the target |
| **CMock** | C | Generates mocks from headers | Typically used with Unity; produces `_Expect`, `_ExpectAndReturn`, `_IgnoreAndReturn`, callback stubs |
| **Ceedling** | Ruby-based build wrapper | Orchestrates Unity + CMock, generates runners, coverage plugins | Configuration keys differ between releases; check your version |
| **CppUTest** | C/C++ | xUnit style tests plus a mocking library and memory-leak detection | Popular in embedded TDD (used in Grenning's book) |
| **GoogleTest / GoogleMock** | C++ | Rich assertions, fixtures, parameterized tests, mocks | Wrap C headers in `extern "C"`; heavier but very capable |
| **Catch2 / doctest** | C++ | Header-light test frameworks | Good for C++ firmware libraries |
| **FFF (Fake Function Framework)** | C/C++ | Macro-generated fakes with call counts and argument history | Single header; pairs with Unity or GoogleTest |
| **cmocka** | C | Lightweight C test and mock framework | Supports mock objects and wrapped functions |
| **Trompeloeil / fakeit** | C++ | Header-only mocking | Alternatives to GoogleMock |
| **gcov / gcovr / lcov** | GCC/LLVM tooling | Coverage reporting | Requires `--coverage` compilation |
| **AddressSanitizer / UBSan** | GCC/Clang | Memory and undefined-behavior detection at runtime | Available on host, not on most MCUs |
| **libFuzzer / AFL++** | Clang / standalone | Fuzzing of parsers | Finds crashes from malformed input |

[Unverified] Feature lists, generated function names, and configuration syntax change between releases; consult the current documentation for Unity, CMock, Ceedling, CppUTest, and GoogleTest.

---

### Project Layout and Build Setup

A typical layout keeps production code and tests separate, with the HAL split into an interface and two implementations.

```text
firmware/
├── src/                    # portable application and driver logic
│   ├── motor_safety.c
│   └── crc16.c
├── include/                # public headers, including hal_*.h interfaces
│   ├── motor_safety.h
│   └── crc16.h
├── platform/               # target-only code (registers, startup, real HAL)
│   └── stm32/hal_gpio.c
├── test/
│   ├── test_crc16.c
│   ├── test_motor_safety.c
│   └── fakes/              # fake HAL implementations for the host
│       └── fake_hal_gpio.c
├── third_party/unity/      # vendored test framework
└── CMakeLists.txt          # host build (tests); the target build lives elsewhere
```

#### CMake host build with CTest

```cmake
cmake_minimum_required(VERSION 3.16)
project(fw_host_tests C)

set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
enable_testing()

add_library(unity STATIC third_party/unity/src/unity.c)
target_include_directories(unity PUBLIC third_party/unity/src)

function(add_fw_test name)
  add_executable(${name} ${ARGN})
  target_link_libraries(${name} PRIVATE unity)
  target_include_directories(${name} PRIVATE ${CMAKE_SOURCE_DIR}/include)
  target_compile_definitions(${name} PRIVATE UNIT_TEST)
  target_compile_options(${name} PRIVATE
      -Wall -Wextra -Wconversion -Wshadow -g -O0
      --coverage -fsanitize=address,undefined -fno-omit-frame-pointer)
  target_link_options(${name} PRIVATE --coverage -fsanitize=address,undefined)
  add_test(NAME ${name} COMMAND ${name})
endfunction()

add_fw_test(test_crc16         test/test_crc16.c         src/crc16.c)
add_fw_test(test_motor_safety  test/test_motor_safety.c  src/motor_safety.c)
```

**Guidelines**

- Build with the **same warning flags** you use for the target (`-Wall -Wextra -Wconversion`), plus stricter host-only flags.
- Use `-O0 -g` for debuggable, accurate coverage. Also run a job with `-O2` because optimization can expose undefined behavior that `-O0` hides.
- Compile only the modules under test plus the fakes they need, so hidden dependencies fail to link and are noticed.
- Define a macro such as `UNIT_TEST` only when a preprocessor seam is unavoidable. Prefer link-time seams.

#### Ceedling project file (illustrative)

```yaml
:project:
  :build_root: build
  :use_mocks: TRUE
  :test_file_prefix: test_

:paths:
  :test:
    - +:test/**
  :source:
    - src/**
  :include:
    - include/**

:defines:
  :test:
    - UNIT_TEST

:plugins:
  :enabled:
    - gcov
    - stdout_pretty_tests_report
```

Run with `ceedling test:all` and `ceedling gcov:all`. [Unverified] Key names and plugin names differ between Ceedling 0.x and 1.x; consult the documentation for your release.

---

### Writing Unit Tests

#### Structure: Arrange, Act, Assert

Each test sets up inputs and doubles (**arrange**), calls the code once (**act**), and checks outputs and side effects (**assert**). Name tests after behavior (`test_start_rejected_unless_armed`), not after functions.

**FIRST properties** of good unit tests: Fast, Independent, Repeatable, Self-validating, Timely.

#### Example: a pure function (CRC-16/CCITT-FALSE)

```c
/* src/crc16.c */
#include "crc16.h"

uint16_t crc16_ccitt(const uint8_t *data, size_t len)
{
    uint16_t crc = 0xFFFFu;
    for (size_t i = 0; i < len; i++) {
        crc ^= (uint16_t)((uint16_t)data[i] << 8);
        for (int b = 0; b < 8; b++) {
            crc = (crc & 0x8000u) ? (uint16_t)((crc << 1) ^ 0x1021u)
                                  : (uint16_t)(crc << 1);
        }
    }
    return crc;
}
```

```c
/* test/test_crc16.c */
#include "unity.h"
#include "crc16.h"

void setUp(void) {}
void tearDown(void) {}

void test_crc16_matches_standard_check_value(void)
{
    const uint8_t msg[] = { '1','2','3','4','5','6','7','8','9' };
    TEST_ASSERT_EQUAL_HEX16(0x29B1, crc16_ccitt(msg, sizeof msg));
}

void test_crc16_of_empty_input_is_initial_value(void)
{
    TEST_ASSERT_EQUAL_HEX16(0xFFFF, crc16_ccitt((const uint8_t *)"", 0));
}

void test_crc16_detects_single_bit_flip(void)
{
    uint8_t a[4] = { 0x01, 0x02, 0x03, 0x04 };
    uint8_t b[4] = { 0x01, 0x02, 0x03, 0x04 };
    b[2] ^= 0x10;
    TEST_ASSERT_NOT_EQUAL(crc16_ccitt(a, 4), crc16_ccitt(b, 4));
}

int main(void)
{
    UNITY_BEGIN();
    RUN_TEST(test_crc16_matches_standard_check_value);
    RUN_TEST(test_crc16_of_empty_input_is_initial_value);
    RUN_TEST(test_crc16_detects_single_bit_flip);
    return UNITY_END();
}
```

The value `0x29B1` is the published check value for CRC-16/CCITT-FALSE over the ASCII string `"123456789"`. Tests anchored to **independently published vectors** are stronger than tests that recompute the answer with the same algorithm.

Useful Unity assertions: `TEST_ASSERT_EQUAL_INT`, `TEST_ASSERT_EQUAL_UINT8_ARRAY(expected, actual, count)`, `TEST_ASSERT_EQUAL_MEMORY`, `TEST_ASSERT_EQUAL_STRING`, `TEST_ASSERT_FLOAT_WITHIN(delta, expected, actual)`, `TEST_ASSERT_TRUE`/`FALSE`, and `TEST_ASSERT_EQUAL_HEX16/32`. Unity's runner can be generated by the `generate_test_runner.rb` script (or by Ceedling) instead of writing `main()` by hand.

---

### Test Doubles

A **test double** replaces a real dependency. The vocabulary (following Gerard Meszaros' *xUnit Test Patterns*):

| Double | Behavior | Typical firmware use |
| --- | --- | --- |
| **Dummy** | Passed but never used | Filling a required pointer parameter |
| **Stub** | Returns canned values | `hal_adc_read()` returns a scripted sequence |
| **Spy** | Records calls for later inspection | Records every `set_pwm` duty value |
| **Mock** | Pre-programmed expectations that fail the test if violated | "GPIO write must happen exactly once with these arguments" |
| **Fake** | Working simplified implementation | In-RAM flash or EEPROM model; simulated UART with a FIFO |

**Choose the lightest double that works.** Over-mocking couples tests to implementation details and makes refactoring painful. Prefer state-based verification (check outputs and resulting state) over interaction-based verification, except where the **order or count of hardware calls is itself the requirement** (for example, "disable the driver before engaging the brake").

#### Hand-written fake with a call log

The worked example later in this reference uses this technique: fakes write into a log that tests inspect.

#### FFF (Fake Function Framework)

```c
#include "unity.h"
#include "fff.h"
#include "blink.h"        /* code under test; calls hal_millis() and hal_gpio_write() */

DEFINE_FFF_GLOBALS;
FAKE_VOID_FUNC(hal_gpio_write, uint8_t, bool);
FAKE_VALUE_FUNC(uint32_t, hal_millis);

void setUp(void)
{
    RESET_FAKE(hal_gpio_write);
    RESET_FAKE(hal_millis);
    FFF_RESET_HISTORY();
    blink_init();
}
void tearDown(void) {}

void test_blink_toggles_led_after_interval(void)
{
    hal_millis_fake.return_val = 500;
    blink_update();

    TEST_ASSERT_EQUAL_UINT(1, hal_gpio_write_fake.call_count);
    TEST_ASSERT_EQUAL_UINT8(LED_PIN, hal_gpio_write_fake.arg0_val);
    TEST_ASSERT_TRUE(hal_gpio_write_fake.arg1_val);
}
```

FFF fakes expose `call_count`, `argN_val`, `return_val`, `return_val_seq`, and `custom_fake`. The headers under test declare the functions (`hal_gpio_write`, `hal_millis`), and the fake definitions in the test file provide the link-time implementation.

#### CMock with Ceedling

```c
#include "unity.h"
#include "mock_hal_gpio.h"     /* CMock generates this from hal_gpio.h */
#include "led.h"

void test_led_on_drives_pin_high(void)
{
    hal_gpio_write_Expect(LED_PIN, true);
    led_on();                       /* fails if the call is missing, extra, or has wrong arguments */
}

void test_button_pressed_reads_active_low_pin(void)
{
    hal_gpio_read_ExpectAndReturn(BTN_PIN, 0);
    TEST_ASSERT_TRUE(button_is_pressed());
}
```

CMock verifies expectations at the end of each test. Cross-mock call ordering usually needs the strict-ordering option enabled in configuration. [Unverified] Option names and defaults vary by version.

#### Linker wrapping with `--wrap`

For legacy code that calls a HAL function directly and cannot be edited:

```bash
gcc -o test_legacy test_legacy.c legacy_module.c \
    -Wl,--wrap=hal_adc_read
```

```c
static int g_adc_value;

int __wrap_hal_adc_read(uint8_t channel)
{
    (void)channel;
    return g_adc_value;               /* test sets g_adc_value */
}
```

GNU ld redirects undefined references to `hal_adc_read` into `__wrap_hal_adc_read`, and `__real_hal_adc_read` reaches the original. The mechanism works on symbol references between object files; a call made inside the same translation unit that defines the function is typically not redirected.

---

### Testing Hardware-Dependent Code

#### Register access abstraction

Driver code that touches memory-mapped registers can be compiled on the host if register access goes through a pointer that tests can aim at ordinary RAM.

```c
/* include/uart_regs.h  (register layout is illustrative) */
#include <stdint.h>

typedef struct {
    volatile uint32_t SR;    /* status: bit 7 = TXE, bit 5 = RXNE */
    volatile uint32_t DR;    /* data */
    volatile uint32_t CR1;   /* control */
} uart_regs_t;

#define UART_SR_TXE   (1u << 7)
#define UART_SR_RXNE  (1u << 5)

#ifdef UNIT_TEST
extern uart_regs_t g_fake_uart1;
#define UART1 (&g_fake_uart1)
#else
#define UART1 ((uart_regs_t *)0x40011000u)   /* device-specific base address */
#endif
```

```c
/* src/uart.c */
#include "uart_regs.h"
#include <stdbool.h>

bool uart_putc(uint8_t c, uint32_t max_polls)
{
    while (!(UART1->SR & UART_SR_TXE)) {
        if (max_polls-- == 0) { return false; }   /* bounded wait = testable and safe */
    }
    UART1->DR = c;
    return true;
}
```

```c
/* test/test_uart.c */
#include "unity.h"
#include "uart_regs.h"

uart_regs_t g_fake_uart1;
bool uart_putc(uint8_t c, uint32_t max_polls);

void setUp(void)    { g_fake_uart1 = (uart_regs_t){0}; }
void tearDown(void) {}

void test_putc_writes_data_when_tx_empty(void)
{
    g_fake_uart1.SR = UART_SR_TXE;
    TEST_ASSERT_TRUE(uart_putc('A', 10));
    TEST_ASSERT_EQUAL_UINT32('A', g_fake_uart1.DR);
}

void test_putc_times_out_when_transmitter_never_ready(void)
{
    g_fake_uart1.SR = 0;
    TEST_ASSERT_FALSE(uart_putc('A', 5));
    TEST_ASSERT_EQUAL_UINT32(0, g_fake_uart1.DR);
}
```

**Limits of memory-backed register fakes**

- Real peripherals have **side effects**: reading a data register may pop a FIFO or clear a flag, writing 1 to a status bit may clear it, and some registers are write-only or read-as-zero. A plain RAM struct does not model these behaviors.
- For more realistic behavior, write a small **peripheral model** (a fake that reacts to reads and writes through accessor functions or a hook), or route accesses through `reg_read32()`/`reg_write32()` functions that tests can intercept.
- Bit-field structs have implementation-defined layout, so use masks and shifts for portability across compilers.
- Register-level tests confirm **your understanding of the datasheet**, not the silicon. Confirm real behavior on hardware.

#### Time and interrupts

- **Time:** inject `now_ms()` and advance a fake clock. Test timeouts, debouncing, and scheduling without waiting.
- **ISRs:** expose the handler body as a normal function (or call the ISR symbol directly from the test) and set up the fake peripheral state before calling it.
- **Shared state:** on hardware, an ISR can preempt mainline code between any two instructions. Wrap shared access in `enter_critical()/exit_critical()` macros that are no-ops (or counters) on the host, and test the ISR and mainline paths **sequentially in defined interleavings** (for example, "ISR fires between step 1 and step 2"). Single-threaded host tests do not discover true races.
- **Volatile and memory ordering:** the host compiler may generate different code for `volatile` and atomic operations than the target compiler, so keep concurrency logic reviewed and validated on target.

---

### Portability Pitfalls Between Host and Target

Code that passes on a 64-bit host may fail on a 32-bit MCU, and the reverse.

| Area | Host (x86-64 Linux) | Typical Cortex-M target | Mitigation |
| --- | --- | --- | --- |
| `int` size | 32-bit | 32-bit (16-bit on some 8/16-bit MCUs) | Use `<stdint.h>` fixed-width types |
| `long` size | 64-bit (LP64) | 32-bit | Avoid `long`; use `int32_t`/`int64_t` |
| Pointer size | 64-bit | 32-bit | Never store pointers in `int`; use `uintptr_t` |
| Endianness | Little | Usually little | Explicit serialization; test byte order with known frames [Inference: x86 hosts will not expose big-endian bugs, so add a big-endian emulated run if a target or peer is big-endian] |
| Struct padding and alignment | Compiler-dependent | Compiler-dependent | Serialize field by field; `static_assert(sizeof(x) == N)` |
| Floating point | SSE/AVX doubles, possible FMA contraction | Single-precision FPU or software float | Compare with tolerances; consider `-ffp-contract=off`; avoid accidental `double` |
| Signed shift / overflow | Undefined or implementation-defined behavior | Same rules, different codegen | UBSan on host; do not rely on wrap-around of signed types |
| `char` signedness | Signed on x86 | Unsigned on Arm (GCC default) | Use `uint8_t` for bytes; `-Wchar-subscripts`, `-Wconversion` |
| Stack and heap | Large | Small | Test with reduced stack (`ulimit -s`) and track stack usage on target |

**Mitigations**

- Add compile-time checks that fail the host build when assumptions are false:

```c
#include <assert.h>
#include <stdint.h>
static_assert(sizeof(uint32_t) == 4, "uint32_t must be 4 bytes");
static_assert(sizeof(frame_header_t) == 8, "frame header layout changed");
```

- Build a second host configuration with `-m32` (requires 32-bit multilib support on the host) to approximate 32-bit `long` and pointer sizes.
- Use the **same compiler family** where possible (GCC on host for GCC on target), and run the release-optimized binary too.
- Treat host tests as necessary but not sufficient. Run a subset on the actual target (Unity runs on-target with output over UART, semihosting, or RTT) or in an emulator such as QEMU or Renode. [Unverified] Emulator peripheral coverage depends on the machine model and device.

---

### Numerical Code and Reference Models

Control and estimation code (PID controllers, filters, kinematics, fixed-point routines) benefits from **golden-model comparison**:

1. Implement the algorithm in a high-level reference (Python/NumPy, MATLAB, or C `double`).
2. Generate test vectors, including edge cases (zero, full scale, saturation, sign changes).
3. Feed the same vectors to the firmware routine on the host and compare within a documented tolerance.

$$|y_{fw}[k] - y_{ref}[k]| \le \varepsilon \quad \forall k$$

Choose $\varepsilon$ from the arithmetic: half an LSB for a single rounded fixed-point operation, or a few ULPs (units in the last place) for floating point.

```c
void test_pi_controller_matches_reference_trajectory(void)
{
    /* expected[] generated offline by a double-precision reference model */
    static const float expected[] = { 0.100f, 0.195f, 0.286f, 0.372f, 0.454f };
    pi_t pi; pi_init(&pi, /*kp=*/1.0f, /*ki=*/0.1f, /*limit=*/1.0f);

    for (size_t k = 0; k < sizeof expected / sizeof expected[0]; k++) {
        float u = pi_step(&pi, /*error=*/0.1f);
        TEST_ASSERT_FLOAT_WITHIN(1e-3f, expected[k], u);
    }
}
```

The vectors above illustrate the pattern; generate real vectors from your own reference model. Also test **anti-windup and saturation behavior** explicitly (a sustained large error must not leave an integrator that needs a long time to unwind). Beware that floating-point results can differ between x86 and Arm in the last bits (fused multiply-add, extended precision, library implementations), so use tolerances for floats and exact comparisons for integers and fixed point.

---

### Worked Example: Motor Safety Supervisor

**Requirement:** a supervisor module guards a motor driver.

- On init, outputs are safe: driver disabled, brake engaged.
- A start sequence is `arm` then `start`. `start` releases the brake **before** enabling the driver.
- While running, the supervisor trips (latching a fault) if the current magnitude exceeds a limit or the host heartbeat is older than a timeout.
- On a trip, it disables the driver **before** engaging the brake.
- A fault stays latched until an explicit `reset`.
- Time is a 32-bit millisecond counter that wraps.

#### Interface and implementation

```c
/* include/motor_safety.h */
#ifndef MOTOR_SAFETY_H
#define MOTOR_SAFETY_H
#include <stdbool.h>
#include <stdint.h>

typedef enum { MS_IDLE = 0, MS_ARMED, MS_RUNNING, MS_FAULT } ms_state_t;

typedef struct {
    uint32_t (*now_ms)(void);
    void     (*set_driver_enable)(bool enable);
    void     (*set_brake)(bool engaged);
} ms_hal_t;

typedef struct {
    const ms_hal_t *hal;
    ms_state_t      state;
    uint32_t        last_heartbeat_ms;
    uint32_t        heartbeat_timeout_ms;
    int32_t         current_limit_mA;
} ms_t;

void       ms_init(ms_t *m, const ms_hal_t *hal, uint32_t timeout_ms, int32_t limit_mA);
bool       ms_arm(ms_t *m);
bool       ms_start(ms_t *m);
void       ms_heartbeat(ms_t *m);
void       ms_update(ms_t *m, int32_t current_mA);
bool       ms_reset(ms_t *m);
ms_state_t ms_state(const ms_t *m);
#endif
```

```c
/* src/motor_safety.c */
#include "motor_safety.h"

static void enter_safe_outputs(ms_t *m)
{
    m->hal->set_driver_enable(false);   /* remove drive first */
    m->hal->set_brake(true);            /* then hold the axis */
}

static void trip(ms_t *m)
{
    enter_safe_outputs(m);
    m->state = MS_FAULT;                /* latched until ms_reset() */
}

void ms_init(ms_t *m, const ms_hal_t *hal, uint32_t timeout_ms, int32_t limit_mA)
{
    m->hal = hal;
    m->heartbeat_timeout_ms = timeout_ms;
    m->current_limit_mA = limit_mA;
    m->last_heartbeat_ms = 0;
    m->state = MS_IDLE;
    enter_safe_outputs(m);
}

bool ms_arm(ms_t *m)
{
    if (m->state != MS_IDLE) { return false; }
    m->state = MS_ARMED;
    return true;
}

bool ms_start(ms_t *m)
{
    if (m->state != MS_ARMED) { return false; }
    m->last_heartbeat_ms = m->hal->now_ms();
    m->hal->set_brake(false);            /* release brake first */
    m->hal->set_driver_enable(true);     /* then enable drive */
    m->state = MS_RUNNING;
    return true;
}

void ms_heartbeat(ms_t *m)
{
    if (m->state == MS_RUNNING) { m->last_heartbeat_ms = m->hal->now_ms(); }
}

void ms_update(ms_t *m, int32_t current_mA)
{
    if (m->state != MS_RUNNING) { return; }

    int64_t mag = current_mA;            /* widen: -INT32_MIN overflows int32_t */
    if (mag < 0) { mag = -mag; }
    if (mag > (int64_t)m->current_limit_mA) { trip(m); return; }

    uint32_t elapsed = m->hal->now_ms() - m->last_heartbeat_ms;   /* modular, wrap-safe */
    if (elapsed > m->heartbeat_timeout_ms) { trip(m); }
}

bool ms_reset(ms_t *m)
{
    if (m->state != MS_FAULT) { return false; }
    m->state = MS_IDLE;
    return true;
}

ms_state_t ms_state(const ms_t *m) { return m->state; }
```

#### Tests

The fakes append one character per hardware call to a log: `E` = driver enabled, `d` = driver disabled, `B` = brake engaged, `b` = brake released. Tests then assert both **state** and **call order**.

```c
/* test/test_motor_safety.c */
#include "unity.h"
#include "motor_safety.h"
#include <stdint.h>
#include <string.h>

#define TIMEOUT_MS 100u
#define LIMIT_MA   20000

static uint32_t fake_now;
static char     seq[32];
static size_t   seq_n;

static void clear_log(void) { seq_n = 0; seq[0] = '\0'; }
static void log_ch(char c)
{
    if (seq_n < sizeof seq - 1) { seq[seq_n++] = c; seq[seq_n] = '\0'; }
}

static uint32_t fake_now_ms(void)      { return fake_now; }
static void fake_enable(bool en)       { log_ch(en  ? 'E' : 'd'); }
static void fake_brake(bool engaged)   { log_ch(engaged ? 'B' : 'b'); }

static const ms_hal_t hal = { fake_now_ms, fake_enable, fake_brake };
static ms_t m;

static void run_motor(void)
{
    TEST_ASSERT_TRUE(ms_arm(&m));
    TEST_ASSERT_TRUE(ms_start(&m));
    clear_log();
}

void setUp(void)
{
    fake_now = 1000;
    ms_init(&m, &hal, TIMEOUT_MS, LIMIT_MA);
    clear_log();
}
void tearDown(void) {}

void test_init_drives_outputs_to_safe_state(void)
{
    clear_log();
    ms_init(&m, &hal, TIMEOUT_MS, LIMIT_MA);
    TEST_ASSERT_EQUAL_INT(MS_IDLE, ms_state(&m));
    TEST_ASSERT_EQUAL_STRING("dB", seq);
}

void test_start_is_rejected_unless_armed(void)
{
    TEST_ASSERT_FALSE(ms_start(&m));
    TEST_ASSERT_EQUAL_INT(MS_IDLE, ms_state(&m));
    TEST_ASSERT_EQUAL_STRING("", seq);
}

void test_start_releases_brake_before_enabling_driver(void)
{
    TEST_ASSERT_TRUE(ms_arm(&m));
    TEST_ASSERT_TRUE(ms_start(&m));
    TEST_ASSERT_EQUAL_INT(MS_RUNNING, ms_state(&m));
    TEST_ASSERT_EQUAL_STRING("bE", seq);
}

void test_current_exactly_at_limit_is_accepted(void)
{
    run_motor();
    ms_update(&m,  LIMIT_MA);
    ms_update(&m, -LIMIT_MA);
    TEST_ASSERT_EQUAL_INT(MS_RUNNING, ms_state(&m));
    TEST_ASSERT_EQUAL_STRING("", seq);
}

void test_positive_overcurrent_trips_driver_before_brake(void)
{
    run_motor();
    ms_update(&m, LIMIT_MA + 1);
    TEST_ASSERT_EQUAL_INT(MS_FAULT, ms_state(&m));
    TEST_ASSERT_EQUAL_STRING("dB", seq);
}

void test_negative_overcurrent_trips(void)
{
    run_motor();
    ms_update(&m, -(LIMIT_MA + 1));
    TEST_ASSERT_EQUAL_INT(MS_FAULT, ms_state(&m));
}

void test_int32_min_current_trips_without_overflow(void)
{
    run_motor();
    ms_update(&m, INT32_MIN);
    TEST_ASSERT_EQUAL_INT(MS_FAULT, ms_state(&m));
}

void test_heartbeat_timeout_boundary(void)
{
    run_motor();                          /* last heartbeat = 1000 */
    fake_now = 1000 + TIMEOUT_MS;
    ms_update(&m, 0);
    TEST_ASSERT_EQUAL_INT(MS_RUNNING, ms_state(&m));   /* exactly at timeout: still ok */

    fake_now = 1000 + TIMEOUT_MS + 1;
    ms_update(&m, 0);
    TEST_ASSERT_EQUAL_INT(MS_FAULT, ms_state(&m));
}

void test_heartbeat_refresh_extends_deadline(void)
{
    run_motor();
    fake_now = 1090;
    ms_heartbeat(&m);
    fake_now = 1190;
    ms_update(&m, 0);
    TEST_ASSERT_EQUAL_INT(MS_RUNNING, ms_state(&m));

    fake_now = 1191;
    ms_update(&m, 0);
    TEST_ASSERT_EQUAL_INT(MS_FAULT, ms_state(&m));
}

void test_timeout_is_correct_across_counter_wraparound(void)
{
    fake_now = 0xFFFFFFF0u;
    run_motor();
    fake_now = 0x00000010u;               /* 32 ms later, counter wrapped */
    ms_update(&m, 0);
    TEST_ASSERT_EQUAL_INT(MS_RUNNING, ms_state(&m));

    fake_now = 0x00000060u;               /* 112 ms after the heartbeat */
    ms_update(&m, 0);
    TEST_ASSERT_EQUAL_INT(MS_FAULT, ms_state(&m));
}

void test_fault_is_latched_until_reset(void)
{
    run_motor();
    ms_update(&m, LIMIT_MA + 1);
    clear_log();

    ms_heartbeat(&m);
    ms_update(&m, 0);
    TEST_ASSERT_EQUAL_INT(MS_FAULT, ms_state(&m));
    TEST_ASSERT_EQUAL_STRING("", seq);          /* no further output activity */
    TEST_ASSERT_FALSE(ms_start(&m));

    TEST_ASSERT_TRUE(ms_reset(&m));
    TEST_ASSERT_EQUAL_INT(MS_IDLE, ms_state(&m));
}

void test_reset_is_rejected_when_not_faulted(void)
{
    TEST_ASSERT_FALSE(ms_reset(&m));
}

int main(void)
{
    UNITY_BEGIN();
    RUN_TEST(test_init_drives_outputs_to_safe_state);
    RUN_TEST(test_start_is_rejected_unless_armed);
    RUN_TEST(test_start_releases_brake_before_enabling_driver);
    RUN_TEST(test_current_exactly_at_limit_is_accepted);
    RUN_TEST(test_positive_overcurrent_trips_driver_before_brake);
    RUN_TEST(test_negative_overcurrent_trips);
    RUN_TEST(test_int32_min_current_trips_without_overflow);
    RUN_TEST(test_heartbeat_timeout_boundary);
    RUN_TEST(test_heartbeat_refresh_extends_deadline);
    RUN_TEST(test_timeout_is_correct_across_counter_wraparound);
    RUN_TEST(test_fault_is_latched_until_reset);
    RUN_TEST(test_reset_is_rejected_when_not_faulted);
    return UNITY_END();
}
```

**Output** (representative; Unity prints `file:line:name:result`, and line numbers depend on file layout)

```text
test_motor_safety.c:52:test_init_drives_outputs_to_safe_state:PASS
test_motor_safety.c:60:test_start_is_rejected_unless_armed:PASS
test_motor_safety.c:67:test_start_releases_brake_before_enabling_driver:PASS
test_motor_safety.c:75:test_current_exactly_at_limit_is_accepted:PASS
test_motor_safety.c:84:test_positive_overcurrent_trips_driver_before_brake:PASS
test_motor_safety.c:92:test_negative_overcurrent_trips:PASS
test_motor_safety.c:99:test_int32_min_current_trips_without_overflow:PASS
test_motor_safety.c:106:test_heartbeat_timeout_boundary:PASS
test_motor_safety.c:119:test_heartbeat_refresh_extends_deadline:PASS
test_motor_safety.c:132:test_timeout_is_correct_across_counter_wraparound:PASS
test_motor_safety.c:146:test_fault_is_latched_until_reset:PASS
test_motor_safety.c:165:test_reset_is_rejected_when_not_faulted:PASS

-----------------------
12 Tests 0 Failures 0 Ignored
OK
```

**What this example demonstrates**

- **Boundary tests** ("exactly at the limit" versus "one over") pin down the intended comparison operator.
- **Order-sensitive hardware requirements** are verified by the call log rather than by internal state.
- **Wrap-around** and `INT32_MIN` are classic defects that appear only with deliberately chosen inputs. `abs()` of `INT32_MIN` is undefined behavior in C, and unsigned subtraction handles counter wrap correctly.
- Safety behavior (latched fault, safe outputs on init) is checked **without any hardware**. These tests show the logic is correct; they do not show that the real driver's enable pin or brake responds in time.

---

### State Machines, Parsers, and Fuzzing

**State machines**

- Test every **state × event** pair, especially illegal ones (they should be rejected without side effects).
- Table-driven tests keep coverage complete and readable:

```c
typedef struct { ms_state_t from; const char *event; bool expect_accept; ms_state_t to; } case_t;
```

- Verify **invariants** after each transition (for example, "driver enabled implies brake released").

**Protocol parsers and framing (CAN, serial, custom binary)**

- Feed **valid frames**, **truncated frames**, **oversized lengths**, **bad checksums**, and **byte-at-a-time streaming** (split at every possible boundary).
- Assert that malformed input never writes out of bounds. Run these tests under AddressSanitizer and UBSan.

**Fuzzing**

Fuzzers generate mutated inputs and watch for crashes and sanitizer reports. A libFuzzer harness for a frame parser:

```c
#include <stdint.h>
#include <stddef.h>
#include "frame_parser.h"

int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size)
{
    frame_t out;
    (void)parse_frame(data, size, &out);   /* must never crash, hang, or trip a sanitizer */
    return 0;
}
```

```bash
clang -g -O1 -fsanitize=fuzzer,address,undefined fuzz_frame.c frame_parser.c -o fuzz_frame
./fuzz_frame corpus/ -max_total_time=60
```

Keep interesting inputs from the fuzzer as permanent regression tests in the unit test suite.

---

### Coverage, Sanitizers, and Static Analysis

#### Coverage

Compile with `--coverage` and `-O0`, run the tests, then generate reports:

```bash
gcovr -r . --branches --print-summary --html-details coverage.html
# or
lcov --capture --directory build --output-file coverage.info
genhtml coverage.info --output-directory cov_html
```

Key metrics:

$$C_{stmt} = \frac{N_{stmt,\,executed}}{N_{stmt,\,total}}, \qquad C_{branch} = \frac{N_{branch,\,taken}}{N_{branch,\,total}}$$

- **Statement coverage** is the weakest useful measure. **Branch (decision) coverage** requires each branch outcome to occur. **MC/DC** (modified condition/decision coverage) additionally shows that each condition independently affects the decision, and requires at least $n+1$ test vectors for a decision with $n$ conditions.
- High coverage shows code was **executed**, not that it was **checked**. A test with no assertions can reach 100% coverage. Pair coverage with meaningful assertions and, where affordable, **mutation testing** (tools that inject small code changes and check that tests fail).
- Functional-safety and avionics standards (for example IEC 61508, ISO 26262, DO-178C) tie required structural coverage levels to integrity level. [Unverified] Exact coverage requirements and tool-qualification rules depend on the standard, its edition, and the assurance level; consult the standard applicable to your product. Coverage from host builds may not be accepted as evidence for target behavior without additional justification.

#### Sanitizers and analyzers on the host

| Tool | Detects |
| --- | --- |
| AddressSanitizer (`-fsanitize=address`) | Buffer overflows, use-after-free, stack and global overflows |
| UndefinedBehaviorSanitizer (`-fsanitize=undefined`) | Signed overflow, invalid shifts, misaligned access, null dereference, out-of-bounds array indexing |
| MemorySanitizer (Clang) | Reads of uninitialized memory |
| Valgrind | Memory errors and leaks without recompiling (slower) |
| `-Wall -Wextra -Wconversion -Wshadow` | Suspicious constructs at compile time |
| clang-tidy / cppcheck | Static analysis of C and C++ patterns |

Sanitizers work on the host precisely because it has an MMU, a large address space, and a runtime. This is one of the strongest arguments for host testing.

---

### Continuous Integration

```mermaid
flowchart LR
    A["Commit / pull request"] --> B["Configure + build (host, warnings as errors)"]
    B --> C["Run unit tests (ASan + UBSan)"]
    C --> D["Coverage report + threshold gate"]
    D --> E["Static analysis"]
    E --> F["Cross-compile firmware (target toolchain)"]
    F --> G["Optional: emulator or HIL smoke test"]
    G --> H["Publish artifacts: test log, coverage, binaries"]
```

```yaml
name: firmware-host-tests
on: [push, pull_request]

jobs:
  host-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Install tools
        run: sudo apt-get update && sudo apt-get install -y cmake gcc gcovr
      - name: Configure
        run: cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug
      - name: Build
        run: cmake --build build -j
      - name: Test
        run: ctest --test-dir build --output-on-failure
      - name: Coverage gate
        run: gcovr -r . --branches --print-summary --fail-under-branch 80
```

[Unverified] Action versions, package names, and CLI flags change over time; confirm them against your CI provider's and tools' current documentation.

**CI practices**

- Make **the host build and the target cross-build both gate merges**, so portable logic that compiles on the host but breaks the target build is caught.
- Fail the build on **new warnings**, sanitizer findings, and coverage regressions on changed code.
- Keep unit tests **deterministic**: no wall-clock waits, no random seeds without logging, no dependence on test order.
- Archive test logs and coverage reports as build artifacts so a failing run can be diagnosed later.

---

### Test-Driven Development for Embedded Code

TDD works well in embedded C when the seams exist:

1. **Red:** write a failing test for the next small behavior.
2. **Green:** write the simplest code that passes.
3. **Refactor:** clean up while tests stay green.

Benefits specific to firmware: hardware interfaces get designed **from the caller's perspective** (small and mockable), and the "dual-target" approach (develop against fakes on the host, then confirm on the board) reduces the number of slow flash-and-debug cycles. James Grenning's *Test-Driven Development for Embedded C* (Pragmatic Bookshelf, 2011) is the standard book-length treatment of this approach. For code without tests, write **characterization tests** that record current behavior before refactoring (see Feathers, *Working Effectively with Legacy Code*).

---

### Robotics and ROS 2 Considerations

- **Split the codebase** into a hardware-independent core library (kinematics, controllers, estimators, protocol codecs) and thin adapters (MCU HAL, ROS 2 nodes). Test the core on the host with plain C or C++ frameworks.
- For Linux-class compute modules running ROS 2 C++ nodes, unit tests commonly use GoogleTest through the ROS 2 build tooling (for example the `ament_cmake_gtest` package). Test **node logic** by injecting fake publishers, subscribers, and clocks rather than spinning a full graph. [Unverified] Exact package names and macros vary by ROS 2 distribution; check the documentation for your distribution.
- Use **simulation** (physics simulators, plant models) for closed-loop testing on the host: connect the controller under test to a simple plant model in the test to check stability, overshoot, and saturation behavior over time.
- Include **fault-injection tests** for sensor dropout, stuck values, out-of-range readings, bus timeouts, and command loss. Verify the system transitions to its defined safe state.
- Keep **safety-related logic** small and simple enough to test exhaustively, and record which tests provide evidence for which safety requirement (traceability).

---

### Common Pitfalls

- **Testing the mocks:** assertions that only confirm the fake returned what the test told it to return.
- **Over-specified mocks:** locking down every call and argument, so harmless refactors break tests.
- **Global state leaking between tests:** module-level `static` variables not reset in `setUp`, causing order-dependent failures.
- **Hidden hardware dependencies:** code that includes vendor headers or touches registers directly, making the host build impossible without `#ifdef` clutter.
- **Trusting host results for target-specific behavior:** word size, alignment, endianness, floating point, and compiler code generation differ.
- **`#ifdef UNIT_TEST` sprawl** so the tested code diverges from the shipped code.
- **Ignoring undefined behavior:** relying on signed overflow, shifts of negative values, or type-punning that "works" on the host.
- **Blocking waits without timeouts** in driver code, which hang the test runner (and the robot).
- **Weak assertions:** tests that call the function but assert little, inflating coverage without adding confidence.
- **Waiting on real time:** `sleep()` in tests rather than a fake clock, producing slow and flaky suites.
- **Floating-point equality checks** instead of tolerances.
- **Mocking what you do not own without a wrapper:** mock your own HAL interface rather than a vendor library directly, so vendor changes do not ripple through all tests.
- **Skipping on-target validation** because host tests are green.

---

**Conclusion**

Host-based unit testing gives firmware teams fast, deterministic, hardware-free verification of logic: state machines, protocol parsers, controllers, and error handling. It depends on a design that isolates hardware behind seams, a build that compiles portable modules with a native toolchain, test doubles chosen at the lightest useful level, and tooling (sanitizers, coverage, fuzzing, CI) that exploits the host's resources. Its value is bounded by the differences between host and target (word size, endianness, floating point, timing, real peripheral behavior), so it works best as the first and fastest layer in a strategy that also includes emulation, on-target tests, and hardware-in-the-loop validation. In robotics, the payoff is the ability to exercise fault and safety paths thoroughly and repeatedly before any actuator is powered.

**Related Topics**

- Test-driven development and refactoring of legacy embedded C code
- Unity, CMock, and Ceedling configuration in depth
- GoogleTest and GoogleMock for C++ firmware and ROS 2 nodes
- Peripheral modeling and register-level simulators
- Emulation with QEMU and Renode for whole-firmware testing
- Hardware-in-the-loop and software-in-the-loop (SIL) test rigs
- Mutation testing and MC/DC coverage for safety-critical code
- Fuzzing embedded protocol stacks (libFuzzer, AFL++)
- Static analysis and MISRA C compliance checking
- Traceability from requirements to tests for functional safety
- Continuous integration pipelines for multi-target firmware
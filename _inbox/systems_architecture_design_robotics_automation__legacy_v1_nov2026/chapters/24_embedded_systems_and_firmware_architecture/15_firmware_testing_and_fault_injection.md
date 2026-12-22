## Firmware Testing and Fault Injection


### Overview

Firmware testing is the discipline of verifying that code running on a microcontroller or SoC behaves correctly under normal, boundary, and abnormal conditions, including conditions caused by the hardware itself. **Fault injection** is the deliberate introduction of faults (corrupted data, failed peripherals, timing violations, power loss) to observe how the system detects, tolerates, or fails because of them.

In robotics and automation, firmware sits between sensors, actuators, and higher-level control software. A motor controller that mishandles a dropped encoder signal, or a safety controller that misses an emergency stop deadline, can damage equipment or injure people. Normal-path testing is not enough: the system must be shown to behave safely when things go wrong.

**Key Points**

- Firmware testing is layered: host-based unit tests, emulation/simulation, processor-in-the-loop, hardware-in-the-loop (HIL), and system or field testing.
- Fault injection validates the *error-handling and safety paths* that normal tests rarely reach.
- Fault injection can be software-implemented (SWIFI), simulation-based, emulation-based, or hardware-implemented.
- Campaign design (fault model, fault space, sampling, outcome classification) matters as much as the injection mechanism.
- Fault-injection code must be excluded from production builds or gated so it cannot be activated in the field.

---

### Why Firmware Testing Is Different

| Constraint | Consequence for testing |
| --- | --- |
| Tight coupling to hardware registers and peripherals | Code cannot run on a developer PC without an abstraction layer or emulator |
| Real-time deadlines | Correct output at the wrong time is a failure; timing must be tested explicitly |
| Limited observability | No filesystem, often no console; observation needs debug probes, trace, or GPIO toggling |
| Resource limits (flash, RAM, stack) | Tests must fit, or run off-target; stack overflow and heap exhaustion are first-class failure modes |
| Interrupt-driven concurrency | Race conditions depend on interrupt timing and are hard to reproduce |
| Safety and reliability requirements | Standards such as IEC 61508, ISO 26262, ISO 13849, and DO-178C require evidence of fault handling |
| Field updates are costly or risky | A defect in deployed devices may need a physical recall |

---

### The Firmware Test Pyramid

Each layer up the pyramid is slower, costlier, and higher fidelity. The lower layers should hold the largest number of tests.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-labelledby="pyr-title">
<title id="pyr-title">Firmware Test Pyramid (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Firmware Test Pyramid (svg_diagram)</text>
<polygon points="320,50 280,120 360,120" fill="#f8d7da" stroke="#555" stroke-width="1.5" />
<polygon points="280,120 360,120 400,190 240,190" fill="#ffe8cc" stroke="#555" stroke-width="1.5" />
<polygon points="240,190 400,190 440,260 200,260" fill="#fff3bf" stroke="#555" stroke-width="1.5" />
<polygon points="200,260 440,260 480,330 160,330" fill="#d3f9d8" stroke="#555" stroke-width="1.5" />
<text x="320" y="106" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Field</text>
<text x="320" y="160" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">System / HIL</text>
<text x="320" y="230" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Integration (SIL / PIL / Emulation)</text>
<text x="320" y="300" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Unit (Host-Based) + Static Analysis</text>
<text x="500" y="90" font-family="sans-serif" font-size="11" fill="#444">Telemetry, canary fleets</text>
<text x="420" y="160" font-family="sans-serif" font-size="11" fill="#444">Real I/O, real timing</text>
<text x="460" y="230" font-family="sans-serif" font-size="11" fill="#444">Modeled peripherals</text>
<text x="495" y="300" font-family="sans-serif" font-size="11" fill="#444">Fast, deterministic</text>
<text x="320" y="360" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444">Fidelity and cost increase upward; test count and speed increase downward</text>
</svg>

---

### Host-Based Unit Testing

Host-based testing compiles firmware logic for the development machine (x86-64 or ARM64) and runs it with a standard test framework. It depends on isolating hardware access behind a **Hardware Abstraction Layer (HAL)**, a thin interface that hides register-level or vendor-library details from application logic.

#### Isolation Techniques

| Technique | Mechanism | Trade-off |
| --- | --- | --- |
| Dependency injection (function-pointer table) | HAL passed as a struct of function pointers | Explicit and portable; small runtime indirection cost |
| Link-time substitution | Link a fake HAL `.c` file instead of the real one | Zero runtime overhead; one fake per build |
| Linker wrapping (`--wrap`) | Redirect calls to `__wrap_symbol` | Good for adding fault injection without modifying source |
| Preprocessor seams | `#ifdef UNIT_TEST` substitutions | Simple, but pollutes production source |

#### Common Frameworks

- **Unity + CMock + Ceedling**: C-focused, small footprint, auto-generates mocks from headers.
- **CppUTest**, **GoogleTest/GoogleMock**: C++ frameworks that work with C code through `extern "C"`.
- **Embedded-target runners** (for example Unity running on the device with results over UART) for tests that must execute on real silicon.

**Example**

A motor controller step function that reads an encoder through an injected HAL, enters a fault state after three consecutive read failures, and clamps its output.

```c
/* motor_ctrl.h */
#include <stdint.h>

typedef enum { HAL_OK = 0, HAL_ERR_TIMEOUT, HAL_ERR_NACK, HAL_ERR_BUS } hal_status_t;
typedef enum { MOTOR_IDLE = 0, MOTOR_RUN, MOTOR_FAULT } motor_state_t;

typedef struct {
    hal_status_t (*read_encoder)(int32_t *rpm);
    void         (*write_pwm)(uint16_t duty);
} motor_hal_t;

typedef struct {
    const motor_hal_t *hal;
    motor_state_t      state;
    uint8_t            fault_count;
    int32_t            duty;      /* 0..MAX_DUTY */
    int32_t            kp;        /* proportional gain, scaled by 100 */
} motor_ctrl_t;

motor_state_t motor_ctrl_step(motor_ctrl_t *m, int32_t target_rpm);
```

```c
/* motor_ctrl.c */
#include "motor_ctrl.h"

#define MAX_DUTY          1000
#define FAULT_THRESHOLD   3u

motor_state_t motor_ctrl_step(motor_ctrl_t *m, int32_t target_rpm)
{
    int32_t rpm = 0;

    if (m->state == MOTOR_FAULT) {
        m->hal->write_pwm(0u);
        return MOTOR_FAULT;
    }

    if (m->hal->read_encoder(&rpm) != HAL_OK) {
        if (++m->fault_count >= FAULT_THRESHOLD) {
            m->hal->write_pwm(0u);       /* safe state: outputs off */
            m->state = MOTOR_FAULT;
        }
        return m->state;
    }
    m->fault_count = 0u;

    int32_t err = target_rpm - rpm;
    m->duty += (err * m->kp) / 100;
    if (m->duty < 0)        { m->duty = 0; }
    if (m->duty > MAX_DUTY) { m->duty = MAX_DUTY; }

    m->hal->write_pwm((uint16_t)m->duty);
    m->state = MOTOR_RUN;
    return m->state;
}
```

```c
/* test_motor_ctrl.c (Unity) */
#include "unity.h"
#include "motor_ctrl.h"

static hal_status_t fake_status;
static int32_t      fake_rpm;
static uint16_t     last_pwm;
static motor_ctrl_t m;

static hal_status_t fake_read(int32_t *rpm) { *rpm = fake_rpm; return fake_status; }
static void         fake_pwm(uint16_t d)    { last_pwm = d; }
static const motor_hal_t hal = { fake_read, fake_pwm };

void setUp(void)
{
    fake_status = HAL_OK; fake_rpm = 0; last_pwm = 0xFFFFu;
    m = (motor_ctrl_t){ .hal = &hal, .state = MOTOR_IDLE, .kp = 50 };
}
void tearDown(void) {}

void test_single_encoder_failure_does_not_trip_fault(void)
{
    fake_status = HAL_ERR_TIMEOUT;
    TEST_ASSERT_NOT_EQUAL(MOTOR_FAULT, motor_ctrl_step(&m, 1000));
}

void test_three_consecutive_failures_enter_fault_with_zero_pwm(void)
{
    fake_status = HAL_ERR_NACK;
    motor_ctrl_step(&m, 1000);
    motor_ctrl_step(&m, 1000);
    TEST_ASSERT_EQUAL(MOTOR_FAULT, motor_ctrl_step(&m, 1000));
    TEST_ASSERT_EQUAL_UINT16(0u, last_pwm);
}

void test_success_resets_fault_counter(void)
{
    fake_status = HAL_ERR_BUS;
    motor_ctrl_step(&m, 1000);
    motor_ctrl_step(&m, 1000);
    fake_status = HAL_OK;
    motor_ctrl_step(&m, 1000);
    fake_status = HAL_ERR_BUS;
    TEST_ASSERT_NOT_EQUAL(MOTOR_FAULT, motor_ctrl_step(&m, 1000));
}

void test_duty_is_clamped_to_maximum(void)
{
    fake_rpm = 0;
    for (int i = 0; i < 200; i++) { motor_ctrl_step(&m, 100000); }
    TEST_ASSERT_EQUAL_UINT16(1000u, last_pwm);
}

int main(void)
{
    UNITY_BEGIN();
    RUN_TEST(test_single_encoder_failure_does_not_trip_fault);
    RUN_TEST(test_three_consecutive_failures_enter_fault_with_zero_pwm);
    RUN_TEST(test_success_resets_fault_counter);
    RUN_TEST(test_duty_is_clamped_to_maximum);
    return UNITY_END();
}
```

**Output**



```
test_motor_ctrl.c:63:test_single_encoder_failure_does_not_trip_fault:PASS
test_motor_ctrl.c:64:test_three_consecutive_failures_enter_fault_with_zero_pwm:PASS
test_motor_ctrl.c:65:test_success_resets_fault_counter:PASS
test_motor_ctrl.c:66:test_duty_is_clamped_to_maximum:PASS

-----------------------
4 Tests 0 Failures 0 Ignored
OK
```

Notice that these tests already perform *logical* fault injection (a failing encoder). Host-based unit tests are the cheapest place to verify error-handling branches.

---

### Static Analysis and Host Sanitizers

Static and dynamic analysis catch defect classes before code reaches hardware.

| Tool class | Examples | Detects |
| --- | --- | --- |
| Coding-standard checkers | MISRA C:2012 checkers, clang-tidy, cppcheck | Undefined/unspecified behavior, unsafe constructs |
| Abstract-interpretation analyzers | Polyspace, Astrée, Frama-C | Proof of absence of certain runtime errors |
| Compiler diagnostics | `-Wall -Wextra -Wconversion -Wshadow`, `-fanalyzer` (GCC) | Type, shadowing, and some null-dereference defects |
| Stack-usage analysis | `-fstack-usage`, `puncover`, vendor tools | Worst-case stack depth |
| Host sanitizers | AddressSanitizer, UndefinedBehaviorSanitizer, ThreadSanitizer | Buffer overflow, use-after-free, signed overflow, data races (host builds only) |

Sanitizers run only on the host build, so combine them with unit tests and fuzzing for the best effect.

---

### Code Coverage and Structural Metrics

Coverage measures which parts of the code the tests exercised. Safety standards define required levels by criticality.

| Metric | Meaning |
| --- | --- |
| Statement coverage | Every statement executed at least once |
| Branch (decision) coverage | Every branch outcome taken |
| Condition coverage | Every boolean sub-expression evaluated true and false |
| MC/DC | Each condition shown to independently affect the decision outcome |

For a decision with $N$ conditions, MC/DC needs at minimum $N+1$ test vectors (unique-cause form), versus $2^N$ for exhaustive testing.

Cyclomatic complexity of a control-flow graph with $E$ edges, $N$ nodes, and $P$ connected components is:

$$V(G) = E - N + 2P$$

$V(G)$ gives an upper bound on the number of linearly independent paths, and many coding standards cap it (often around 10 to 15 per function).

**Example**

Host coverage with GCC and `lcov`:

```bash
gcc -O0 --coverage -Iinclude -Ivendor/unity \
    src/motor_ctrl.c test/test_motor_ctrl.c vendor/unity/unity.c -o test_runner
./test_runner
lcov --capture --directory . --output-file coverage.info --rc branch_coverage=1
genhtml coverage.info --output-directory coverage_html --branch-coverage
```

Coverage on-target is possible through instrumentation or trace hardware (ETM/ITM on Cortex-M, vendor trace probes). Behavior and overhead vary with toolchain and device.

---

### Emulation and Simulation

When code must run unmodified (same binary, real startup code, real peripheral register accesses), an emulator or simulator substitutes for silicon.

| Approach | Description | Tools |
| --- | --- | --- |
| Software-in-the-Loop (SIL) | Production C code compiled for the host and driven by a plant model | Simulink, custom harnesses |
| Instruction-set emulation | Run the target binary on an emulated CPU and peripherals | QEMU, Renode |
| Cycle-accurate / RTL simulation | Simulate the hardware description itself | Verilator, vendor simulators |
| Processor-in-the-Loop (PIL) | Real MCU runs the code, while the plant is simulated on a host | Vendor PIL toolchains |

**Renode** is useful for CI because it exposes scripting for peripherals, memory writes, and deterministic time.

**Example**



```
# firmware_test.resc (Renode script)
mach create "arm_ctrl"
machine LoadPlatformDescription @platforms/boards/stm32f4_discovery-kit.repl
sysbus LoadELF @build/firmware.elf

# Capture UART output for assertions
showAnalyzer sysbus.usart2

start
```

Renode's Robot Framework integration can then assert on UART output, drive GPIO, and inject memory or register changes at chosen times. Platform file names and commands vary by Renode version, so verify against the installed release.

---

### Hardware-in-the-Loop Testing

In **HIL**, the real controller hardware runs the real firmware while a test rig supplies electrical stimulus and measures outputs. A real-time plant simulator can emulate motors, sensors, or the mechanical environment.

```mermaid
flowchart LR
    TE["Test Executive (pytest / Robot Framework)"] --> PS["Programmable Power Supply / Relays"]
    TE --> DAQ["I/O Interface (DAQ, CAN/LIN adapter, GPIO)"]
    TE --> DBG["Debug Probe (SWD/JTAG)"]
    PS --> DUT["Device Under Test (MCU + Firmware)"]
    DAQ <--> DUT
    DBG <--> DUT
    PLANT["Plant Simulator (motor, sensor, load models)"] <--> DAQ
    DUT --> LOG["Logs / Trace / UART"]
    LOG --> TE
```

**Typical HIL rig components**

- **Test executive**: orchestrates tests and collects results (pytest, Robot Framework).
- **Power control**: relays or programmable supplies for brownout, power-cycle, and ramp tests.
- **Signal I/O**: DAQ cards, CAN/LIN adapters, analog and PWM generators and capturers.
- **Debug probe**: flashes firmware, reads memory, and sets breakpoints (SWD/JTAG).
- **Fault insertion unit**: switches that open or short signal lines, or force a voltage, to emulate wiring faults (open circuit, short to ground, short to supply).

**Example**

A pytest check that an emergency-stop input de-energizes the motor output within a deadline. The `rig` fixture is a project-defined wrapper around the DAQ and relays.

```python
import time
import pytest
import serial

ESTOP_DEADLINE_S = 0.010  # 10 ms requirement

@pytest.fixture
def dut():
    port = serial.Serial("/dev/ttyUSB0", 115200, timeout=1.0)
    port.write(b"reset\n")
    time.sleep(0.5)
    port.reset_input_buffer()
    yield port
    port.close()

def test_estop_disables_pwm_within_deadline(dut, rig):
    rig.set_input("ESTOP_N", high=True)       # not asserted
    dut.write(b"run 1500\n")
    rig.wait_for(lambda: rig.read_pwm_duty("MOTOR_PWM") > 0.1, timeout=1.0)

    t0 = rig.timestamp()
    rig.set_input("ESTOP_N", high=False)       # assert emergency stop
    rig.wait_for(lambda: rig.read_pwm_duty("MOTOR_PWM") == 0.0, timeout=0.1)
    latency = rig.timestamp() - t0

    assert latency <= ESTOP_DEADLINE_S, f"E-stop latency {latency*1e3:.2f} ms"
```

---

### Real-Time and Timing Testing

Timing correctness is part of functional correctness in control firmware. Key quantities:

- **Worst-Case Execution Time (WCET)**: maximum time a task can take.
- **Response time**: time from event to completed reaction.
- **Jitter**: variation in period or latency.
- **Interrupt latency**: time from hardware event to handler entry.

#### Schedulability Analysis

For $n$ periodic tasks under rate-monotonic scheduling, the Liu and Layland utilization bound guarantees schedulability when:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

where $C_i$ is the WCET and $T_i$ the period of task $i$. As $n \to \infty$ the bound approaches $\ln 2 \approx 0.693$. The bound is sufficient, not necessary. Exact response-time analysis iterates:

$$R_i^{(k+1)} = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

where $hp(i)$ is the set of higher-priority tasks, and the task meets its deadline $D_i$ if the iteration converges to $R_i \le D_i$.

#### Measuring on Cortex-M

The Data Watchpoint and Trace (DWT) cycle counter provides a low-overhead measurement on Cortex-M3/M4/M7 class cores.

```c
#include "core_cm4.h"   /* CMSIS device header */

static inline void cyc_init(void)
{
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
    DWT->CYCCNT = 0u;
    DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;
}

static inline uint32_t cyc_now(void) { return DWT->CYCCNT; }

uint32_t measure_control_step(void)
{
    uint32_t t0 = cyc_now();
    control_step();
    return cyc_now() - t0;      /* unsigned subtraction handles wraparound */
}
```

Availability varies by core (Cortex-M0/M0+ typically lack `CYCCNT`) and some parts require extra unlock steps; check the device reference manual. Measurement-based timing gives *observed* maxima, not proven WCET; static timing analysis tools or conservative margins are needed for hard guarantees.

---

### Fault Injection Fundamentals

#### Fault, Error, Failure

The standard dependability taxonomy separates three linked concepts:

- **Fault**: the underlying cause (a flipped bit, a loose connector, a software defect).
- **Error**: the part of system state that deviates from correct (a wrong variable value).
- **Failure**: the externally visible deviation from specified service (the arm moves when it should be stopped).

A fault is *activated* to become an error, and an error *propagates* to become a failure unless it is masked or detected. Fault injection experiments measure how often and how fast this chain is interrupted.

#### Fault Models

| Class | Description | Example in robotics firmware |
| --- | --- | --- |
| Transient | Occurs briefly, then disappears | Single-event upset flipping a RAM bit; EMI-induced sensor glitch |
| Intermittent | Recurs irregularly | Loose encoder connector; marginal supply |
| Permanent | Persists until repaired | Stuck-at-0 pin; failed sensor; flash cell wear-out |
| Timing | Value correct, time wrong | Late interrupt; clock drift; blocked task |
| Byzantine | Different observers see inconsistent behavior | Node on a bus sending conflicting values |

#### Where Faults Can Be Injected

| Level | Mechanism | Fidelity | Cost | Repeatability |
| --- | --- | --- | --- | --- |
| Source/binary (compile-time) | Mutation of code or data before load | Low-medium | Low | High |
| Software runtime (SWIFI) | Debugger, trap handlers, wrappers, timers | Medium | Low | High |
| Simulation / emulation | Modify state in an emulator or RTL sim | Medium-high | Medium | Very high |
| FPGA emulation | Faults in synthesized logic | High | High | High |
| Hardware (pin-level) | Open/short lines, force voltages, signal generators | High | Medium | Medium-high |
| Hardware (environmental) | Radiation, EMI, thermal, voltage/clock disturbance | Highest | High | Lower |

---

### Software-Implemented Fault Injection

SWIFI changes software-visible state or behavior without physical interference. It is flexible and inexpensive, though it cannot reach faults in unobservable hardware structures.

#### Techniques

1. **API/return-value injection**: HAL calls return errors (NACK, timeout, CRC failure).
2. **Data corruption**: modify sensor readings, message payloads, or variables (bit flips, stuck values, offsets, noise).
3. **Memory and register bit-flips**: corrupt RAM, stack, or register contents via a debugger or emulator.
4. **Control-flow faults**: skip an instruction, jump to a wrong address, or hang a task.
5. **Resource faults**: simulate heap exhaustion, queue full, mutex timeout, or stack exhaustion.
6. **Timing faults**: delay interrupts or tasks, drop or duplicate timer ticks.

#### A Gated Fault Injection Framework

A compact framework lets tests arm a fault, choose how many occurrences to skip, and choose how many to inject. It is compiled in only for test builds.

```c
/* fi.h */
#ifndef FI_H
#define FI_H
#include <stdbool.h>
#include <stdint.h>

typedef enum {
    FI_I2C_NACK = 0,
    FI_ADC_STUCK,
    FI_ENCODER_DROPOUT,
    FI_FLASH_WRITE_FAIL,
    FI_HANG_TASK,
    FI_COUNT
} fi_id_t;

#ifdef FI_ENABLED
void fi_arm(fi_id_t id, uint32_t skip, uint32_t count, uint32_t arg);
bool fi_should_inject(fi_id_t id, uint32_t *arg_out);
void fi_disarm_all(void);
#else
#define fi_arm(...)            ((void)0)
#define fi_should_inject(i, a) (false)
#define fi_disarm_all()        ((void)0)
#endif
#endif
```

```c
/* fi.c */
#ifdef FI_ENABLED
#include "fi.h"

typedef struct { bool armed; uint32_t skip; uint32_t count; uint32_t arg; } fi_slot_t;
static fi_slot_t g_fi[FI_COUNT];

void fi_arm(fi_id_t id, uint32_t skip, uint32_t count, uint32_t arg)
{
    g_fi[id] = (fi_slot_t){ true, skip, count, arg };
}

bool fi_should_inject(fi_id_t id, uint32_t *arg_out)
{
    fi_slot_t *s = &g_fi[id];
    if (!s->armed) { return false; }
    if (s->skip > 0u) { s->skip--; return false; }
    if (s->count == 0u) { s->armed = false; return false; }
    s->count--;
    if (arg_out != NULL) { *arg_out = s->arg; }
    return true;
}

void fi_disarm_all(void)
{
    for (uint32_t i = 0; i < FI_COUNT; i++) { g_fi[i].armed = false; }
}
#endif
```

#### Linker Wrapping to Inject Without Touching Production Source

GNU ld's `--wrap=symbol` redirects calls to `symbol` to `__wrap_symbol`, while `__real_symbol` reaches the original.

```bash
arm-none-eabi-gcc ... -DFI_ENABLED -Wl,--wrap=hal_i2c_read -Wl,--wrap=hal_adc_read
```

```c
/* fi_wrappers.c (test builds only) */
#include "fi.h"
#include "hal.h"

hal_status_t __real_hal_i2c_read(uint8_t addr, uint8_t *buf, size_t len);
uint16_t     __real_hal_adc_read(uint8_t channel);

hal_status_t __wrap_hal_i2c_read(uint8_t addr, uint8_t *buf, size_t len)
{
    if (fi_should_inject(FI_I2C_NACK, NULL)) {
        return HAL_ERR_NACK;
    }
    return __real_hal_i2c_read(addr, buf, len);
}

uint16_t __wrap_hal_adc_read(uint8_t channel)
{
    uint32_t stuck_value;
    if (fi_should_inject(FI_ADC_STUCK, &stuck_value)) {
        return (uint16_t)stuck_value;   /* sensor stuck at a fixed reading */
    }
    return __real_hal_adc_read(channel);
}
```

**Key Points**

- Gate injection with `FI_ENABLED` so production images contain no activation path.
- Make injection deterministic (skip/count parameters) so failures reproduce exactly.
- Log each activation with a timestamp or sequence number for later correlation.

#### Debugger-Based Bit Flips (OpenOCD + GDB)

A debugger can halt the target, flip a bit in RAM or a peripheral register, and resume.



```
# flip_bit.gdb
target extended-remote :3333
monitor reset halt
break control_loop_tick
continue

# Corrupt bit 3 of a controller state variable at a known address
set {unsigned int}0x20000100 = {unsigned int}0x20000100 ^ (1 << 3)

continue
```

Addresses come from the map file or `info address <symbol>`. In Renode, a similar effect is possible with monitor commands such as `sysbus WriteDoubleWord <address> <value>`. Exact syntax may vary by tool version.

Halting and resuming perturbs timing, so use trace-based or emulator-time injection when timing behavior is under test.

---

### Peripheral and Communication Fault Injection

| Interface | Faults to inject | Expected firmware behavior |
| --- | --- | --- |
| I2C/SPI sensor | NACK, bus hang (SDA held low), CRC error, stale data | Retry with bounded count, bus recovery, degrade or enter safe state |
| UART | Framing error, overrun, garbage bytes, truncated frames | Parser resynchronizes without buffer overrun |
| CAN | Dropped, delayed, duplicated, corrupted frames; bus-off; alive-counter stall | Timeout detection, bus-off recovery policy, safe state on loss of critical message |
| ADC/analog sensor | Stuck-at, saturation, drift, noise burst, open circuit | Plausibility check, redundancy cross-check, fault flag |
| Encoder/Hall | Missing pulses, spurious pulses, direction reversal | Stall detection, commutation fallback, torque cut |
| PWM/gate driver | Fault pin asserted, over-current signal | Immediate output disable, latched fault |
| Power | Brownout, brief interrupt, slow ramp, reset during write | Brownout detector triggers orderly shutdown; storage remains consistent |
| Clock | Failure of external crystal, drift | Clock security system falls back to internal oscillator |

For bus-level logic testing on a Linux host, SocketCAN virtual interfaces (`vcan`) plus a small gateway process (for example with `python-can`) that drops, delays, or duplicates frames between two virtual buses can emulate network faults without extra hardware. Electrical-level faults (bus-off, dominant-bit stuck) need a physical rig with a controllable transceiver.

---

### Power-Loss and Non-Volatile Memory Fault Injection

Interrupted writes to flash or EEPROM can leave corrupted configuration or firmware images. A standard method is **exhaustive crash-point sweeping** in a simulated flash driver: allow exactly $k$ write operations, simulate power loss, "reboot," and check recovery invariants, for every $k$ from 0 to the total number of writes.

```c
/* sim_flash.c (host test build) */
#include <setjmp.h>
#include <stdint.h>
#include <string.h>

jmp_buf  g_power_loss;
static uint32_t g_budget = UINT32_MAX;   /* writes allowed before "power loss" */
static uint8_t  g_flash[65536];

void sim_flash_set_budget(uint32_t n) { g_budget = n; }

int sim_flash_write(uint32_t addr, const uint8_t *data, uint32_t len)
{
    for (uint32_t i = 0; i < len; i++) {
        if (g_budget == 0u) { longjmp(g_power_loss, 1); }
        g_budget--;
        g_flash[addr + i] &= data[i];   /* flash can only clear bits without erase */
    }
    return 0;
}
```

```c
/* test_config_store.c */
void test_config_update_survives_power_loss_at_every_write(void)
{
    uint32_t total = measure_total_write_count(save_config);   /* helper */

    for (uint32_t k = 0; k <= total; k++) {
        sim_flash_reset_with_valid_config(&old_cfg);
        sim_flash_set_budget(k);

        if (setjmp(g_power_loss) == 0) {
            save_config(&new_cfg);
        }

        sim_flash_set_budget(UINT32_MAX);
        config_t loaded;
        TEST_ASSERT_TRUE_MESSAGE(load_config(&loaded), "no valid config after crash");
        TEST_ASSERT_TRUE(cfg_equal(&loaded, &old_cfg) || cfg_equal(&loaded, &new_cfg));
    }
}
```

The invariant is atomicity: after any interruption, the device holds either the complete old configuration or the complete new one, never a mixture. The same sweep applies to firmware-update (OTA) logic with dual-bank or swap-based layouts.

---

### Hardware Fault Injection and Glitch Resilience

Physical fault injection applies disturbances directly to the device:

- **Pin-level**: opening, shorting, or forcing signals through relays, switches, or a fault insertion unit.
- **Supply disturbance**: voltage dips, spikes, or ramps to test brownout handling.
- **Clock disturbance**: stopping or distorting the clock.
- **Electromagnetic or radiation exposure**: used in qualification and high-reliability programs.

Brief voltage or clock disturbances can also cause skipped instructions or corrupted comparisons, which is a concern for security-sensitive code such as boot verification. Test benches (for example the ChipWhisperer platform) let engineers evaluate how their own firmware responds. Defensive design patterns include:

- Redundant or inverted checks of critical conditions (compare a value and its complement).
- Complementary constants with large Hamming distance for state variables (avoid 0 and 1 as the only "allow/deny" encodings).
- Randomized timing before sensitive checks.
- Control-flow integrity counters verified at checkpoints.
- Enabled hardware detectors (brownout, clock security, glitch detectors) where the silicon offers them.

Susceptibility varies significantly by device and process, so conclusions drawn on one MCU do not transfer automatically to another.

---

### Fault Injection Campaign Design

A **campaign** is a systematic set of injection experiments with a defined fault model, fault space, and outcome classification.

#### Fault Space

For memory or register bit-flip campaigns the fault space can be described by:

$$|F| = |L| \times |T| \times |B|$$

where $|L|$ is the number of fault locations (addresses or registers), $|T|$ the number of injection times (instruction or cycle points in the workload), and $|B|$ the number of bit positions or fault values. This space is usually far too large to enumerate, so campaigns sample it.

#### Sample Size

For estimating a proportion (such as the fraction of faults causing silent data corruption) with margin of error $e$ at confidence level with z-score $z$:

$$n = \frac{z^2 \, p(1-p)}{e^2}$$

With the worst-case $p = 0.5$, $z = 1.96$ (95% confidence), and $e = 0.05$: $n \approx 385$. For a finite fault space of size $N$, apply the correction:

$$n' = \frac{n}{1 + \frac{n-1}{N}}$$

Random sampling assumes faults are drawn uniformly; if the real fault distribution is non-uniform (for example, weighted by physical susceptibility), weight the sampling accordingly.

#### Outcome Classification

| Outcome | Definition |
| --- | --- |
| Masked / benign | No observable effect; the fault was overwritten or unused |
| Detected, corrected | Detection mechanism caught it and correct service continued (ECC, redundancy) |
| Detected, safe state | Detected and the system entered a defined safe state |
| Silent Data Corruption (SDC) | Wrong output with no detection (the most dangerous category) |
| Hang / timeout | System stopped responding (watchdog may or may not catch it) |
| Crash / unexpected reset | Hard fault, exception, or uncontrolled reset |
| Not activated | Fault injected into state never used in the run (often excluded from coverage denominators) |

Common metrics:

$$\text{Fault Coverage} = \frac{N_{\text{detected}}}{N_{\text{activated}}} \qquad \text{SDC Rate} = \frac{N_{\text{SDC}}}{N_{\text{activated}}}$$

```mermaid
flowchart TD
    A["Define fault model and workload"] --> B["Enumerate / sample fault space"]
    B --> C["Reset target to known state"]
    C --> D["Run workload to injection point"]
    D --> E["Inject fault (location, bit, time)"]
    E --> F["Continue workload with timeout"]
    F --> G["Compare outputs vs golden run"]
    G --> H{"Classify outcome"}
    H -->|"Matches golden, no flags"| M["Masked"]
    H -->|"Fault flag / safe state"| DT["Detected"]
    H -->|"Output differs, no flag"| S["SDC"]
    H -->|"No response"| HG["Hang"]
    H -->|"Exception / reset"| CR["Crash"]
    M --> L["Log result"]
    DT --> L
    S --> L
    HG --> L
    CR --> L
    L --> N{"More experiments?"}
    N -->|"Yes"| C
    N -->|"No"| R["Compute coverage, report weaknesses"]
```

**Example**

A backend-agnostic campaign runner in Python. The `backend` object is project-specific and might wrap OpenOCD/GDB, Renode, or a HIL rig.

```python
import random
from collections import Counter
from dataclasses import dataclass

@dataclass(frozen=True)
class Fault:
    address: int
    bit: int
    inject_at_cycle: int

def classify(golden, result) -> str:
    if result.timed_out:
        return "hang"
    if result.crashed:
        return "crash"
    if result.fault_flag_raised:
        return "detected"
    if result.output == golden.output:
        return "masked"
    return "sdc"

def run_campaign(backend, golden, locations, max_cycle, n, seed=1234):
    rng = random.Random(seed)             # reproducible sampling
    tally = Counter()
    records = []
    for _ in range(n):
        f = Fault(
            address=rng.choice(locations),
            bit=rng.randrange(32),
            inject_at_cycle=rng.randrange(max_cycle),
        )
        backend.reset()
        result = backend.run_with_fault(f, timeout_s=2.0)
        outcome = classify(golden, result)
        tally[outcome] += 1
        records.append((f, outcome))
    return tally, records

def summarize(tally):
    activated = sum(v for k, v in tally.items())
    detected = tally["detected"]
    print(f"Detected: {detected/activated:.1%}  SDC: {tally['sdc']/activated:.1%}  "
          f"Hang: {tally['hang']/activated:.1%}  Masked: {tally['masked']/activated:.1%}")
```

Recording the seed and every fault tuple makes each SDC reproducible for root-cause analysis.

---

### Safety Mechanisms Validated by Fault Injection

Fault injection is the primary way to produce evidence that safety mechanisms work as claimed.

| Mechanism | What it protects against | Fault injection check |
| --- | --- | --- |
| Watchdog (independent, windowed) | Hangs, runaway code | Hang a task; block the kick; kick too early; verify reset or safe state within the timeout |
| ECC on RAM/flash | Single-bit upsets | Flip one bit (corrected) and two bits (detected, uncorrectable); verify handler action |
| Lockstep cores | CPU computation faults | Inject divergence; verify the comparator raises a fault |
| Memory Protection Unit (MPU) | Wild pointers, stack overflow into data | Write to protected region; verify fault handler runs and enters safe state |
| Stack canaries / watermarks | Stack overflow | Recurse beyond the limit; verify detection before corruption spreads |
| CRC / checksum on config and images | Corrupted storage | Flip bits in stored data; verify rejection |
| Plausibility and range checks | Sensor failure | Inject out-of-range or frozen values; verify fault flag |
| Redundant channels / voting | Single-channel failure | Corrupt one channel; verify correct output retained |
| Safe-state logic | Any detected fault | Verify outputs de-energize and stay latched until a controlled reset |

#### Triple Modular Redundancy Voting

A bitwise majority voter over three redundant values masks any single-channel corruption:

```c
static inline uint32_t tmr_vote(uint32_t a, uint32_t b, uint32_t c)
{
    return (a & b) | (a & c) | (b & c);
}
```

**Example**

```c
void test_tmr_masks_single_bit_flip_in_any_replica(void)
{
    const uint32_t v = 0xA5A5A5A5u;
    for (int bit = 0; bit < 32; bit++) {
        uint32_t bad = v ^ (1u << bit);
        TEST_ASSERT_EQUAL_HEX32(v, tmr_vote(bad, v, v));
        TEST_ASSERT_EQUAL_HEX32(v, tmr_vote(v, bad, v));
        TEST_ASSERT_EQUAL_HEX32(v, tmr_vote(v, v, bad));
    }
}
```

TMR does not protect against a common-mode fault affecting all replicas identically (for example a shared sensor or a shared software defect), so diversity and independent power or clock paths may be needed.

#### Testing a Watchdog With Task Heartbeats

A watchdog that is kicked unconditionally from a timer interrupt proves nothing. A robust design kicks it only when every monitored task has checked in.

```c
#define TASK_MASK_ALL  (TASK_CONTROL | TASK_COMMS | TASK_SAFETY)
static volatile uint32_t g_heartbeat;

void task_checkin(uint32_t task_bit) { g_heartbeat |= task_bit; }

void watchdog_service(void)            /* called periodically */
{
    if ((g_heartbeat & TASK_MASK_ALL) == TASK_MASK_ALL) {
        g_heartbeat = 0u;
        iwdg_kick();
    }
}
```

The fault injection test arms `FI_HANG_TASK` for the communications task, which makes that task spin forever, and checks that the device resets (or enters the safe state) within the watchdog timeout and that the reset cause is recorded.

#### Hardware Metrics From ISO 26262

For automotive-derived functional safety, fault injection results feed architectural metrics. With $\lambda$ denoting failure rates, the Single-Point Fault Metric is:

$$\text{SPFM} = 1 - \frac{\sum (\lambda_{SPF} + \lambda_{RF})}{\sum \lambda}$$

where $\lambda_{SPF}$ covers single-point faults and $\lambda_{RF}$ residual faults. Required SPFM targets rise with the Automotive Safety Integrity Level (commonly cited as 90%, 97%, and 99% for ASIL B, C, and D). Diagnostic coverage of each safety mechanism, often estimated or confirmed by fault injection, is an input to these calculations. Targets and definitions should be confirmed against the current edition of the standard and any industry-specific adaptation, such as machinery or robotics standards that use different metrics (for example performance levels under ISO 13849).

---

### Fuzzing Firmware

**Fuzzing** feeds large volumes of malformed or random inputs to find crashes and hangs. It is effective for parsers (command protocols, CAN payload decoders, file formats, bootloader image parsers).

- **Host fuzzing**: compile the parser for the host with a coverage-guided fuzzer (libFuzzer, AFL++), plus ASan and UBSan.
- **Emulated fuzzing**: run target binaries in QEMU-based modes (for example AFL++ QEMU mode) when the code cannot be recompiled.
- **On-target fuzzing**: send inputs over the real interface; slower, but finds hardware-specific issues.

**Example**

```c
/* fuzz_cmd_parser.c: build with clang -fsanitize=fuzzer,address,undefined */
#include <stdint.h>
#include <stddef.h>
#include "cmd_parser.h"

int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size)
{
    cmd_t out;
    (void)cmd_parse(data, size, &out);   /* must never crash, overrun, or hang */
    return 0;
}
```

```bash
clang -g -O1 -fsanitize=fuzzer,address,undefined fuzz_cmd_parser.c cmd_parser.c -o fuzz_cmd
./fuzz_cmd corpus/ -max_total_time=300
```

Fuzzing complements fault injection: fuzzing attacks the *input* boundary, while fault injection attacks *internal state and environment*.

---

### Mutation Testing

Mutation testing evaluates test-suite quality by making small code changes (mutants), such as flipping `<` to `<=` or deleting a statement, and checking whether any test fails.

$$\text{Mutation Score} = \frac{N_{\text{killed}}}{N_{\text{total}} - N_{\text{equivalent}}}$$

A surviving mutant indicates a test gap. In the earlier motor example, a mutant changing `FAULT_THRESHOLD` from 3 to 4 survives if no test checks that the third failure trips the fault. Mutation runs are slow, so they are often applied to safety-critical modules or on a schedule rather than every commit.

---

### Robotics Case Study: Joint Motor Controller

A servo joint controller reads a quadrature encoder and a current sensor, drives a PWM bridge, communicates over CAN with a supervisory controller, and has a hardware emergency-stop input.

| Injected fault | Injection point | Expected behavior | Verification level |
| --- | --- | --- | --- |
| Encoder pulses stop | HAL wrapper / HIL signal gate | Stall detected within a defined window; torque cut | Unit + HIL |
| Current sensor stuck at zero | ADC wrapper / HIL analog override | Plausibility check fails (commanded duty high, current zero); fault latched | Unit + HIL |
| Current sensor saturates high | HIL analog override | Over-current protection trips; PWM disabled | HIL |
| CAN heartbeat from supervisor stops | CAN gateway / HIL | Timeout reached; controlled deceleration or safe state per spec | SIL + HIL |
| CAN message payload bit-flip | Gateway or fuzz harness | CRC/alive counter rejects frame; no actuator command applied | Unit + fuzz |
| Control task hangs | `FI_HANG_TASK` | Watchdog reset; outputs de-energized before and during reset | HIL |
| RAM bit-flip in PID integrator | Debugger / emulator | Range check or redundant copy detects; no unbounded output | Emulator |
| Brownout during parameter save | Sim flash sweep / HIL power control | Old or new parameters valid; never corrupted | Unit + HIL |
| E-stop asserted while running | HIL digital input | PWM off within the specified deadline | HIL |
| Gate driver fault pin asserted | HIL digital input | Immediate hardware or firmware disable; fault reported | HIL |

Each row should map to a requirement, and each requirement to at least one automated test with an explicit pass criterion.

---

### Continuous Integration for Firmware Verification

```mermaid
flowchart LR
    C["Commit / Pull Request"] --> S["Static analysis + compiler warnings"]
    S --> U["Host unit tests + coverage"]
    U --> F["Fuzz smoke run (short)"]
    F --> B["Cross-compile target image"]
    B --> E["Emulator tests (Renode / QEMU)"]
    E --> FI["Emulated fault-injection campaign (sampled)"]
    FI --> H["HIL regression on hardware farm"]
    H --> R["Publish reports, gate merge"]
    R --> N["Nightly: long fuzz, large campaigns, mutation tests"]
```

**Practical guidance**

- Run fast layers (static, unit, short fuzz) on every commit; reserve long fuzzing, large campaigns, and mutation testing for nightly or scheduled runs.
- Store golden outputs and fault-campaign seeds as versioned artifacts.
- Treat any new SDC or hang from a fault campaign as a blocking defect for safety-relevant modules.
- Share HIL benches through a job queue with automatic reflash and known-state reset.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Fault-injection code left active in production | Remote or accidental fault activation | Compile-time gating; verify with a build check that FI symbols are absent in release images |
| Injecting only where it is easy | False confidence; unreached failure modes | Derive fault list from FMEA/FMEDA and hazard analysis |
| Debugger halting masks timing faults | Real-time behavior not exercised | Use emulator time injection or trace-triggered hardware injection |
| Counting "not activated" faults as detected | Inflated fault coverage | Record activation and exclude or report separately |
| Too few samples | Wide confidence intervals | Compute sample size; report intervals |
| Non-reproducible failures | Cannot debug | Seed RNGs, log fault tuples, keep golden logs |
| Testing the test mode only | Production build behaves differently | Re-run key tests on release-configuration binaries |
| Ignoring recovery | Fault detected but system never returns to service correctly | Test the full cycle: fault, detection, safe state, recovery or latch |
| Assuming emulator equals silicon | Peripheral quirks and timing differences missed | Confirm critical behavior on HIL or real hardware |

Behavior of specific toolchains, debug probes, emulators, and silicon varies with version and device, so validate any procedure above against your own target and tool versions.

---

### Conclusion

Effective firmware verification combines breadth (fast host-based tests, static analysis, and fuzzing) with depth (emulation, HIL, and systematic fault injection). Fault injection turns assumptions about error handling, watchdogs, redundancy, and safe states into measured evidence, and campaign design with clear fault models, sampling, and outcome classification keeps that evidence credible. For robotics and automation systems, where firmware faults translate into physical motion, this layered strategy is a core part of architecture, not an afterthought.

**Related Topics**

- Hardware Abstraction Layer design for testability
- Failure Modes and Effects Analysis (FMEA/FMEDA) for firmware
- Watchdog timer architectures and safe-state design
- Functional safety standards (IEC 61508, ISO 26262, ISO 13849)
- Static timing analysis and WCET estimation
- Secure boot and fault-injection attack countermeasures
- Over-the-air update safety and rollback testing
- Hardware-in-the-loop rig design and plant modeling
- Property-based testing and formal verification of embedded code
- Trace and on-target debugging (ETM, ITM, SWO)
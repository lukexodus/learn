## Component Testing with Mocked Hardware


### Overview

**Component testing** verifies one software component (a driver, a controller, a state machine, a node, a service) in isolation from the components it collaborates with. **Mocked hardware** means that the physical devices the component talks to (sensors, actuators, motor drivers, encoders, grippers, cameras, fieldbus devices, serial peripherals) are replaced by software stand-ins that the test controls and observes.

In robotics and automation, the real hardware is usually the slowest, scarcest, riskiest, and least repeatable part of the test setup. A servo can be damaged by a bad command, a robot cell may be shared by several teams, sensors return noisy data, and a physical rig cannot be reset in microseconds. Replacing the hardware boundary with a test double lets the component's logic be exercised thousands of times per second, deterministically, in continuous integration, with fault conditions that would be dangerous or impractical to produce on a real device.

The price is fidelity. A mock embodies assumptions about the device. If the assumptions are wrong, tests pass while the real system fails. Mocked-hardware testing is therefore one layer in a ladder that also includes hardware-in-the-loop and on-rig testing, and the mock itself needs to be validated against the real device.

**Key Points**

- The enabling design move is a **hardware abstraction boundary** (an interface, a port, a function-pointer table, or a header-level seam) that the component depends on instead of calling hardware directly.
- Mocks fall on a spectrum: **stubs** (canned values), **fakes** (working simplified models), **spies** (recorders), and **mocks** (call-verifying objects). Choose the least complex double that answers the test's question.
- A mock verifies the **component's logic and its use of the interface**, not the behavior of the hardware. Its fidelity must be established separately, for example through **contract tests** run against both the mock and the real device.
- Fakes with a simple physical model (a motor with inertia, a sensor with noise) allow closed-loop component tests, such as controller behavior over time.
- Mocked hardware makes **fault injection** easy: dropouts, stuck values, timeouts, bus errors, over-current, and out-of-range readings.
- Time is part of the hardware interface. Inject a clock so that timeouts, sampling periods, and settling behavior are testable without sleeping.
- Over-mocking couples tests to implementation and gives false confidence. Mock at the **boundary**, not between your own internal classes.

### Terminology

| Term | Definition |
| --- | --- |
| **Component under test (CUT)** | The unit of software whose behavior is being verified |
| **Hardware abstraction layer (HAL)** | Interface that hides device-specific access behind a defined API |
| **Port / adapter** | The interface the component depends on (port) and the implementation that connects it to a real or fake device (adapter) |
| **Test double** | Any stand-in for a real collaborator: dummy, stub, fake, spy, or mock |
| **Stub** | Returns canned responses; does not verify interactions |
| **Fake** | A working, simplified implementation (for example, an in-memory serial port or a first-order motor model) |
| **Spy** | Records calls and arguments for later inspection |
| **Mock** | Pre-programmed with expectations about calls; fails the test if they are not met |
| **Seam** | A place where behavior can be substituted without editing the code under test |
| **Contract test** | A test suite that both the mock and the real device implementation must pass, to keep the mock honest |
| **Fault injection** | Deliberately causing error conditions through the double |
| **Hardware-in-the-loop (HIL)** | Testing with real controller hardware against simulated or real I/O |

### Where Component Testing With Mocked Hardware Fits

```mermaid
flowchart LR
    A[Unit tests<br/>pure functions] --> B[Component tests<br/>CUT + mocked hardware]
    B --> C[Integration tests<br/>several components, fake or simulated plant]
    C --> D[HIL<br/>real controller, simulated plant]
    D --> E[Bench / rig<br/>real hardware]
    E --> F[Field]
    style B fill:#e8f5e9,stroke:#2e7d32
```

| Aspect | Component Test With Mocked Hardware | HIL / Rig Test |
| --- | --- | --- |
| **Speed** | Milliseconds | Seconds to hours |
| **Determinism** | High (controlled inputs, seeded noise) | Lower (physical variation) |
| **Fault injection** | Trivial and safe | Difficult or hazardous |
| **Fidelity of device behavior** | Only as good as the mock | Real |
| **Timing realism** | Virtual (logic only) | Real |
| **Cost and availability** | Runs on any developer machine or CI runner | Needs rigs, scheduling, maintenance |
| **Finds** | Logic errors, state-machine bugs, error-handling gaps, interface misuse | Timing, electrical, driver, and integration problems; model-assumption errors |

### Designing for Mockability: The Hardware Abstraction Boundary

Mocking is easy when the component depends on an abstraction and hard when it calls hardware APIs directly. Establish the boundary at design time.

```mermaid
flowchart TD
    CUT[Component under test<br/>control logic, state machine, protocol handling] --> PORT[Hardware port<br/>interface / function table]
    PORT --> REAL[Real adapter<br/>talks to device]
    PORT --> FAKE[Fake adapter<br/>software model]
    PORT --> MOCK[Mock adapter<br/>records and verifies calls]
    TEST[Test] --> FAKE
    TEST --> MOCK
    CLK[Clock port] --> CUT
```

**Design guidelines**

1. **Depend on interfaces you own.** Define a port in terms of the component's needs (`set_duty`, `read_position`), not the vendor library's API. Wrap vendor SDKs in an adapter.
2. **Keep the port narrow and semantic.** `set_velocity(channel, rad_s)` is easier to mock and reason about than a generic `write_register(addr, value)`.
3. **Inject dependencies** through constructors or function arguments. Avoid singletons and global handles to hardware.
4. **Inject time.** Pass a clock or scheduler. Never call `sleep` or read the wall clock inside the logic.
5. **Separate logic from I/O.** Pure decision logic (control law, state machine, protocol parser) goes in a layer that never touches hardware. A thin adapter performs the I/O.
6. **Return errors explicitly.** Make the interface report timeouts, NACKs, CRC failures, and out-of-range conditions so the double can produce them.
7. **Avoid leaking hardware types** (register structs, vendor handles) through the port.

### Technique 1: Interface-Based Mocking in C++ (GoogleMock)

C++ components typically depend on an abstract class. GoogleMock generates a mock implementation with call expectations.

```cpp
// motor_port.hpp -- the hardware abstraction owned by the component
#pragma once
#include <cstdint>

enum class MotorStatus { Ok, Timeout, Overcurrent, BusError };

class MotorPort {
public:
  virtual ~MotorPort() = default;
  virtual MotorStatus setDuty(uint8_t channel, int16_t permille) = 0;   // -1000..1000
  virtual MotorStatus readCurrent(uint8_t channel, float& amps) = 0;
  virtual MotorStatus readEncoder(uint8_t channel, int32_t& counts) = 0;
};
```

```cpp
// gripper_controller.hpp -- component under test
#pragma once
#include "motor_port.hpp"

enum class GripperState { Open, Closing, Closed, Fault };

class GripperController {
public:
  GripperController(MotorPort& motor, uint8_t channel, int32_t closed_counts, float max_amps)
      : motor_(motor), ch_(channel), closed_(closed_counts), max_amps_(max_amps) {}

  void commandClose() {
    if (state_ == GripperState::Fault) return;
    if (motor_.setDuty(ch_, 600) != MotorStatus::Ok) { fault(); return; }
    state_ = GripperState::Closing;
  }

  void commandOpen() {
    if (state_ == GripperState::Fault) return;
    if (motor_.setDuty(ch_, -600) != MotorStatus::Ok) { fault(); return; }
    state_ = GripperState::Open;
  }

  // Called periodically by the scheduler.
  void step() {
    if (state_ != GripperState::Closing) return;

    float amps = 0.0f;
    if (motor_.readCurrent(ch_, amps) != MotorStatus::Ok || amps > max_amps_) { fault(); return; }

    int32_t counts = 0;
    if (motor_.readEncoder(ch_, counts) != MotorStatus::Ok) { fault(); return; }

    if (counts >= closed_) {
      motor_.setDuty(ch_, 0);
      state_ = GripperState::Closed;
    }
  }

  GripperState state() const { return state_; }

private:
  void fault() { motor_.setDuty(ch_, 0); state_ = GripperState::Fault; }

  MotorPort& motor_;
  uint8_t ch_;
  int32_t closed_;
  float max_amps_;
  GripperState state_{GripperState::Open};
};
```

```cpp
// gripper_controller_test.cpp
#include <gmock/gmock.h>
#include <gtest/gtest.h>
#include "gripper_controller.hpp"

using ::testing::_;
using ::testing::DoAll;
using ::testing::InSequence;
using ::testing::Return;
using ::testing::SetArgReferee;

class MockMotorPort : public MotorPort {
public:
  MOCK_METHOD(MotorStatus, setDuty, (uint8_t, int16_t), (override));
  MOCK_METHOD(MotorStatus, readCurrent, (uint8_t, float&), (override));
  MOCK_METHOD(MotorStatus, readEncoder, (uint8_t, int32_t&), (override));
};

class GripperTest : public ::testing::Test {
protected:
  ::testing::NiceMock<MockMotorPort> motor;      // NiceMock: ignore uninteresting calls
  GripperController gripper{motor, 0, 1000, 2.0f};
};

TEST_F(GripperTest, CloseCommandDrivesMotorForward) {
  EXPECT_CALL(motor, setDuty(0, 600)).WillOnce(Return(MotorStatus::Ok));
  gripper.commandClose();
  EXPECT_EQ(gripper.state(), GripperState::Closing);
}

TEST_F(GripperTest, StopsMotorWhenEncoderReachesClosedPosition) {
  ON_CALL(motor, setDuty(_, _)).WillByDefault(Return(MotorStatus::Ok));
  ON_CALL(motor, readCurrent(_, _))
      .WillByDefault(DoAll(SetArgReferee<1>(0.5f), Return(MotorStatus::Ok)));
  ON_CALL(motor, readEncoder(_, _))
      .WillByDefault(DoAll(SetArgReferee<1>(1000), Return(MotorStatus::Ok)));

  gripper.commandClose();

  InSequence seq;                                 // order matters here: stop is the last action
  EXPECT_CALL(motor, setDuty(0, 0)).WillOnce(Return(MotorStatus::Ok));
  gripper.step();
  EXPECT_EQ(gripper.state(), GripperState::Closed);
}

TEST_F(GripperTest, OvercurrentCutsPowerAndLatchesFault) {
  ON_CALL(motor, setDuty(_, _)).WillByDefault(Return(MotorStatus::Ok));
  ON_CALL(motor, readCurrent(_, _))
      .WillByDefault(DoAll(SetArgReferee<1>(3.5f), Return(MotorStatus::Ok)));  // above 2.0 A limit
  gripper.commandClose();

  EXPECT_CALL(motor, setDuty(0, 0)).Times(1);
  gripper.step();
  EXPECT_EQ(gripper.state(), GripperState::Fault);

  EXPECT_CALL(motor, setDuty(_, _)).Times(0);     // fault is latched: new commands are refused
  gripper.commandClose();
}

TEST_F(GripperTest, BusErrorOnCommandIsHandledSafely) {
  EXPECT_CALL(motor, setDuty(0, 600)).WillOnce(Return(MotorStatus::BusError));
  EXPECT_CALL(motor, setDuty(0, 0)).WillOnce(Return(MotorStatus::Ok));   // safe-state attempt
  gripper.commandClose();
  EXPECT_EQ(gripper.state(), GripperState::Fault);
}
```

**Notes on GoogleMock use**

- `ON_CALL` sets default behavior without asserting calls. `EXPECT_CALL` asserts that a call happens (and, by default, fails on unexpected calls to that method with different arguments).
- `NiceMock` suppresses warnings for uninteresting calls. `StrictMock` fails on any unexpected call and is useful when the exact interaction matters.
- `InSequence` verifies ordering. Use it only where ordering is part of the requirement, since it makes tests brittle otherwise.
- Matchers, actions, and macro names are stable concepts, but exact spellings and availability can vary by GoogleTest version [Unverified: confirm against the version you pin].

### Technique 2: Mocking in C With Function Pointers and CMock

Firmware components in C have no virtual dispatch. Common seams are a header-level HAL, a table of function pointers, or link-time substitution.

#### Header-Level HAL With Auto-Generated Mocks

Ceedling's CMock generates a mock from a header. The component includes the real HAL header. The test includes `mock_<header>.h`, and the build links the mock instead of the real HAL source.

```c
// hw_adc.h -- HAL interface (no .c file needed for host tests)
#pragma once
#include <stdbool.h>
#include <stdint.h>

bool hw_adc_read(uint8_t channel, uint16_t *raw);   // returns false on conversion timeout
```

```c
// battery_monitor.h
#pragma once
#include <stdbool.h>

typedef enum { BATT_OK, BATT_LOW, BATT_CRITICAL, BATT_SENSOR_FAULT } batt_status_t;

batt_status_t battery_check(void);
```

```c
// battery_monitor.c
#include "battery_monitor.h"
#include "hw_adc.h"

#define ADC_CHANNEL_VBAT  3
#define ADC_FULL_SCALE    4095u
#define VREF_MV           3300u
#define DIVIDER_RATIO     4u            /* external 4:1 divider */
#define LOW_MV            21000u
#define CRITICAL_MV       19500u

batt_status_t battery_check(void) {
  uint16_t raw = 0;
  if (!hw_adc_read(ADC_CHANNEL_VBAT, &raw)) {
    return BATT_SENSOR_FAULT;
  }
  const uint32_t mv = ((uint32_t)raw * VREF_MV * DIVIDER_RATIO) / ADC_FULL_SCALE;
  if (mv < CRITICAL_MV) return BATT_CRITICAL;
  if (mv < LOW_MV)      return BATT_LOW;
  return BATT_OK;
}
```

```c
// test/test_battery_monitor.c
#include "unity.h"
#include "battery_monitor.h"
#include "mock_hw_adc.h"                // generated by CMock from hw_adc.h

void setUp(void) {}
void tearDown(void) {}

void test_full_battery_reports_ok(void) {
  // raw 3100 -> 3100 * 3300 * 4 / 4095 ~= 9992 mV per the divider... see note below
  hw_adc_read_ExpectAndReturn(3, NULL, true);
  hw_adc_read_IgnoreArg_raw();
  hw_adc_read_ReturnThruPtr_raw(&(uint16_t){3500});     // ~11.2 V*4 ... choose value from spec table
  /* Value chosen from the requirement table: raw 3500 -> 11261 mV at pin * ... */
  TEST_PASS();                           // placeholder; see the table-driven version below
}
```

The example above shows a common authoring mistake: deriving expected values loosely inside the test. Write expected results from the **specification** (hand-computed conversions) and make the arithmetic explicit, as in the table-driven version:

```c
// test/test_battery_monitor.c  (corrected, table-driven)
#include "unity.h"
#include "battery_monitor.h"
#include "mock_hw_adc.h"

void setUp(void) {}
void tearDown(void) {}

typedef struct { uint16_t raw; batt_status_t expected; } case_t;

/* mv = raw * 3300 * 4 / 4095 (integer arithmetic).
   raw 4095 -> 13200 mV ... use a pack whose divider/threshold values match the spec.
   The thresholds in the component are 21000 mV (low) and 19500 mV (critical),
   so the representative raw values below are derived from the same formula by hand
   and recorded in the requirement document, not recomputed with the code under test. */

static void run_case(uint16_t raw, batt_status_t expected) {
  hw_adc_read_ExpectAndReturn(3, NULL, true);
  hw_adc_read_IgnoreArg_raw();
  hw_adc_read_ReturnThruPtr_raw(&raw);
  TEST_ASSERT_EQUAL_INT(expected, battery_check());
}

void test_adc_conversion_timeout_reports_sensor_fault(void) {
  hw_adc_read_ExpectAndReturn(3, NULL, false);
  hw_adc_read_IgnoreArg_raw();
  TEST_ASSERT_EQUAL_INT(BATT_SENSOR_FAULT, battery_check());
}
```

**Important caveat on the numbers.** With the constants shown (3300 mV reference, 4:1 divider, 12-bit ADC), the maximum measurable voltage is $3300 \times 4 = 13200$ mV, which is below the 19500 mV and 21000 mV thresholds. Every reading would therefore classify as critical. This illustrates why the **expected values must be derived from the requirement and cross-checked**, not copied from the implementation. In a real project, correct the divider ratio (for example, a 8:1 or larger divider for a 6-cell pack) or the thresholds, then derive the test table by hand from the corrected formula:

$$V_{bat} = \frac{\text{raw}}{4095} \times V_{ref} \times R_{div}$$

The takeaway is process, not the specific constants: **a mock lets the test inject the raw ADC value, so the conversion and threshold logic can be checked at and around each boundary without a battery or a power supply.**

#### CMock-Generated Function Reference

| Generated function | Purpose |
| --- | --- |
| `fn_Expect(args)` | Expect one call with these arguments (void function) |
| `fn_ExpectAndReturn(args, retval)` | Expect one call and return a value |
| `fn_IgnoreArg_<name>()` | Do not compare this argument |
| `fn_ReturnThruPtr_<name>(ptr)` | Copy a value through an output pointer argument |
| `fn_IgnoreAndReturn(retval)` | Accept any number of calls (requires the `:ignore` plugin) |
| `fn_StubWithCallback(cb)` | Route calls to a custom function (requires the `:callback` plugin) |

Unmet or unexpected calls fail the test. Plugin names and generated-function sets depend on the CMock and Ceedling versions [Unverified].

#### Function-Pointer Table (Runtime Substitution)

When you cannot rely on link-time substitution, a table of function pointers provides a runtime seam and a natural place for a fake.

```c
// can_port.h
#pragma once
#include <stdbool.h>
#include <stdint.h>

typedef struct { uint32_t id; uint8_t len; uint8_t data[8]; } can_frame_t;

typedef struct {
  bool (*send)(void *ctx, const can_frame_t *f);
  bool (*recv)(void *ctx, can_frame_t *f, uint32_t timeout_ms);
  void *ctx;
} can_port_t;
```

```c
// test double: a fake CAN bus with a scripted receive queue and a capture log
#include <string.h>

typedef struct {
  can_frame_t rx_queue[16]; int rx_head, rx_count;
  can_frame_t tx_log[16];   int tx_count;
  bool fail_next_send;
} fake_can_t;

static bool fake_send(void *ctx, const can_frame_t *f) {
  fake_can_t *c = ctx;
  if (c->fail_next_send) { c->fail_next_send = false; return false; }
  if (c->tx_count < 16) c->tx_log[c->tx_count++] = *f;
  return true;
}

static bool fake_recv(void *ctx, can_frame_t *f, uint32_t timeout_ms) {
  (void)timeout_ms;
  fake_can_t *c = ctx;
  if (c->rx_count == 0) return false;               // models a receive timeout
  *f = c->rx_queue[c->rx_head++ % 16];
  c->rx_count--;
  return true;
}
```

The test constructs a `can_port_t` pointing at these functions, scripts the receive queue with the frames a device would send, runs the component, and inspects the transmitted frames in `tx_log`.

### Technique 3: Fakes With a Physical Model

A mock that only returns canned values cannot test **closed-loop behavior**. A **fake plant** implements a simple model of the device so that the controller's commands influence the next sensor reading.

A first-order DC motor speed model, discretized with time step $\Delta t$:

$$\omega_{k+1} = \omega_k + \frac{\Delta t}{\tau}\left(K\,u_k - \omega_k\right)$$

where $\omega$ is shaft speed, $u$ is the command (for example, duty), $K$ is the steady-state gain, and $\tau$ is the time constant. This is a simplified forward-Euler update, valid when $\Delta t \ll \tau$.

```python
# fake_motor.py
import random

class FakeMotor:
    """First-order motor model with optional encoder noise, quantization, and saturation."""
    def __init__(self, gain=100.0, tau=0.15, dt=0.001, counts_per_rev=2048,
                 noise_sigma=0.0, seed=0, max_duty=1.0):
        self.gain, self.tau, self.dt = gain, tau, dt
        self.cpr, self.noise_sigma = counts_per_rev, noise_sigma
        self.max_duty = max_duty
        self._rng = random.Random(seed)            # seeded: failures are reproducible
        self.omega = 0.0                            # rad/s
        self.angle = 0.0                            # rad
        self._duty = 0.0
        self.faults = set()                         # {"stuck_encoder", "dropout"}
        self._last_counts = 0

    # --- actuator side -----------------------------------------------------
    def set_duty(self, duty: float) -> None:
        self._duty = max(-self.max_duty, min(self.max_duty, duty))   # saturation

    # --- advance the physics -----------------------------------------------
    def step(self, n: int = 1) -> None:
        for _ in range(n):
            self.omega += (self.dt / self.tau) * (self.gain * self._duty - self.omega)
            self.angle += self.omega * self.dt

    # --- sensor side -------------------------------------------------------
    def read_encoder(self):
        if "dropout" in self.faults:
            return None                              # models a bus or sensor timeout
        if "stuck_encoder" in self.faults:
            return self._last_counts
        noisy = self.angle + self._rng.gauss(0.0, self.noise_sigma)
        counts = int(round(noisy / (2 * 3.141592653589793) * self.cpr))   # quantization
        self._last_counts = counts
        return counts
```

```python
# velocity_controller.py -- component under test (PI controller with anti-windup)
class VelocityController:
    def __init__(self, motor_port, kp, ki, dt, out_limit=1.0):
        self.motor, self.kp, self.ki, self.dt, self.out_limit = motor_port, kp, ki, dt, out_limit
        self.integral = 0.0
        self.prev_counts = None
        self.measured_omega = 0.0

    def update(self, setpoint_rad_s: float):
        counts = self.motor.read_encoder()
        if counts is None:
            self.motor.set_duty(0.0)                 # safe action on sensor loss
            return "SENSOR_FAULT"
        if self.prev_counts is not None:
            self.measured_omega = (counts - self.prev_counts) / 2048 * 2 * 3.141592653589793 / self.dt
        self.prev_counts = counts

        error = setpoint_rad_s - self.measured_omega
        candidate = self.kp * error + self.ki * (self.integral + error * self.dt)
        if abs(candidate) < self.out_limit:           # simple conditional-integration anti-windup
            self.integral += error * self.dt
        out = max(-self.out_limit, min(self.out_limit, self.kp * error + self.ki * self.integral))
        self.motor.set_duty(out)
        return "OK"
```

```python
# test_velocity_controller.py
import pytest
from fake_motor import FakeMotor
from velocity_controller import VelocityController

class MotorAdapter:
    """Port adapter: exposes exactly what the controller needs from the fake."""
    def __init__(self, fake): self.fake = fake
    def read_encoder(self): return self.fake.read_encoder()
    def set_duty(self, d): self.fake.set_duty(d)

def run_closed_loop(controller, fake, setpoint, seconds, dt=0.001, control_period=0.010):
    """Deterministic co-simulation: advance physics every dt, control every control_period."""
    trace = []
    steps_per_ctrl = int(round(control_period / dt))
    for k in range(int(seconds / dt)):
        if k % steps_per_ctrl == 0:
            controller.update(setpoint)
        fake.step()
        trace.append((k * dt, fake.omega))
    return trace

def test_step_response_reaches_setpoint_without_large_overshoot():
    fake = FakeMotor(gain=100.0, tau=0.15, dt=0.001)
    ctrl = VelocityController(MotorAdapter(fake), kp=0.004, ki=0.05, dt=0.010)
    trace = run_closed_loop(ctrl, fake, setpoint=50.0, seconds=3.0)

    final = trace[-1][1]
    peak = max(w for _, w in trace)
    assert final == pytest.approx(50.0, rel=0.03)            # settles near setpoint
    assert (peak - 50.0) / 50.0 <= 0.15                       # overshoot requirement (illustrative)

def test_output_never_exceeds_actuator_limit():
    fake = FakeMotor()
    ctrl = VelocityController(MotorAdapter(fake), kp=10.0, ki=1.0, dt=0.010)   # aggressive gains
    for _ in range(300):
        ctrl.update(1000.0)
        fake.step(10)
        assert abs(fake._duty) <= 1.0                         # invariant

def test_encoder_dropout_triggers_safe_stop():
    fake = FakeMotor()
    ctrl = VelocityController(MotorAdapter(fake), kp=0.004, ki=0.05, dt=0.010)
    for _ in range(50):
        ctrl.update(50.0); fake.step(10)
    fake.faults.add("dropout")
    assert ctrl.update(50.0) == "SENSOR_FAULT"
    assert fake._duty == 0.0                                  # commanded to zero on sensor loss
```

**What this tests.** The controller's logic over time: convergence, limit handling, anti-windup behavior, and fault reaction. **What it does not test.** Whether the real motor matches the model. The gains and time constant must be identified from the real device, and the model's error must be quantified (see "Keeping Mocks Honest").

### Technique 4: Python Mocks, Fakes, and Monkeypatching

Python offers `unittest.mock` (`Mock`, `MagicMock`, `patch`, `create_autospec`) and pytest's `monkeypatch`.

```python
from unittest.mock import Mock, create_autospec, call
import pytest

class SerialPort:
    """The port the component depends on (real adapter wraps pyserial)."""
    def write(self, data: bytes) -> int: ...
    def read(self, size: int, timeout_s: float) -> bytes: ...

class LidarDriver:
    def __init__(self, port: SerialPort):
        self.port = port

    def start_scan(self):
        self.port.write(b"\xA5\x20")

    def read_packet(self):
        header = self.port.read(2, 0.1)
        if len(header) < 2:
            raise TimeoutError("no response header")
        if header != b"\xA5\x5A":
            raise ValueError("bad sync bytes")
        payload = self.port.read(5, 0.1)
        if len(payload) < 5:
            raise TimeoutError("short payload")
        return payload

def test_start_scan_sends_expected_command():
    port = create_autospec(SerialPort, instance=True)       # autospec: signature mismatches fail
    LidarDriver(port).start_scan()
    port.write.assert_called_once_with(b"\xA5\x20")

def test_read_packet_returns_payload():
    port = create_autospec(SerialPort, instance=True)
    port.read.side_effect = [b"\xA5\x5A", b"\x01\x02\x03\x04\x05"]
    assert LidarDriver(port).read_packet() == b"\x01\x02\x03\x04\x05"
    assert port.read.call_args_list == [call(2, 0.1), call(5, 0.1)]

@pytest.mark.parametrize("responses, exc", [
    ([b""],                          TimeoutError),   # no header
    ([b"\xA5\x5A", b"\x01"],         TimeoutError),   # truncated payload
    ([b"\x00\x00"],                  ValueError),     # wrong sync bytes
])
def test_read_packet_error_handling(responses, exc):
    port = create_autospec(SerialPort, instance=True)
    port.read.side_effect = responses
    with pytest.raises(exc):
        LidarDriver(port).read_packet()
```

**Guidelines**

- Prefer **`create_autospec`** (or `Mock(spec=...)`) over bare `Mock()`, so calling a non-existent method or passing wrong arguments fails the test instead of silently succeeding.
- Use **`side_effect` lists** to script a sequence of responses, including exceptions (`side_effect=[b"\x01", TimeoutError()]`).
- **Patch where the name is used**, not where it is defined, when you must patch module-level imports.
- Prefer constructor injection over patching; patching is a fallback for code you cannot restructure.

#### An In-Memory Fake Serial Port

For protocol-level components, a fake that behaves like a real port (a byte buffer with timing-free semantics) is often more useful than a mock, because the test scripts **device behavior** instead of asserting individual calls.

```python
class FakeSerialPort:
    """In-memory loopback-style port. The test scripts what the 'device' replies."""
    def __init__(self):
        self.written = bytearray()
        self._rx = bytearray()
        self.fail_writes = False

    # --- port interface ---
    def write(self, data: bytes) -> int:
        if self.fail_writes:
            raise OSError("port closed")
        self.written += data
        return len(data)

    def read(self, size: int, timeout_s: float) -> bytes:
        out = bytes(self._rx[:size])                 # returns fewer bytes when the device is silent
        del self._rx[:size]
        return out

    # --- test controls ---
    def device_sends(self, data: bytes):
        self._rx += data

def test_driver_against_scripted_device():
    port = FakeSerialPort()
    drv = LidarDriver(port)
    port.device_sends(b"\xA5\x5A" + b"\x01\x02\x03\x04\x05")
    drv.start_scan()
    assert bytes(port.written) == b"\xA5\x20"
    assert drv.read_packet() == b"\x01\x02\x03\x04\x05"
```

### Technique 5: Mocking Time

Hardware interaction is full of time: sampling periods, command timeouts, settling waits, retry backoff, watchdogs. Inject a clock and scheduler so the test controls time.

```python
class FakeClock:
    def __init__(self): self.t = 0.0
    def now(self): return self.t
    def sleep(self, dt): self.t += dt              # "sleeping" just advances virtual time
    def advance(self, dt): self.t += dt

class HomingRoutine:
    """Moves an axis toward a limit switch; fails if not reached within a timeout."""
    def __init__(self, axis, clock, timeout_s=10.0, poll_s=0.01):
        self.axis, self.clock, self.timeout_s, self.poll_s = axis, clock, timeout_s, poll_s

    def run(self):
        self.axis.move_slow_toward_limit()
        start = self.clock.now()
        while self.clock.now() - start < self.timeout_s:
            if self.axis.limit_switch_active():
                self.axis.stop()
                self.axis.set_zero()
                return "HOMED"
            self.clock.sleep(self.poll_s)
        self.axis.stop()
        return "TIMEOUT"

def test_homing_times_out_when_switch_never_triggers():
    clock = FakeClock()
    axis = Mock()
    axis.limit_switch_active.return_value = False
    assert HomingRoutine(axis, clock, timeout_s=10.0).run() == "TIMEOUT"
    axis.stop.assert_called()                       # safe stop on failure
    assert clock.now() == pytest.approx(10.0, abs=0.02)   # verified without waiting 10 real seconds
```

The 10-second timeout test runs in microseconds and checks the boundary behavior exactly.

**Limit.** A fake clock verifies timing **logic**. Real latency, jitter, and deadline behavior must be measured on the target.

### Technique 6: Fault Injection Through the Double

Fault injection is the strongest advantage of mocked hardware: dangerous or rare conditions become routine test cases.

| Fault Class | Injection via Double | Behavior to Verify |
| --- | --- | --- |
| **Sensor dropout** | Return `None`, error status, or timeout | Safe action, fault flag, recovery when the sensor returns |
| **Stuck-at value** | Return the same reading indefinitely | Stale-data or plausibility detection |
| **Out-of-range reading** | Return a value beyond physical limits | Rejection, clamping, or fault per specification |
| **Noise burst / spike** | Add a large transient to a few samples | Filter and outlier rejection; no spurious trip |
| **Slow response** | Delay the reply (virtual time) | Timeout and retry logic |
| **NACK / error code** | Return a device error status | Error propagation, retry limits |
| **Corrupted frame** | Flip bits; wrong CRC; truncated message | Frame rejection, resynchronization |
| **Actuator stall / overcurrent** | Report high current, no motion | Cutoff and latch behavior |
| **Command ignored** | Fake does not move despite commands | Detection of "commanded but no response" |
| **Device disappears mid-operation** | Raise a disconnect error | Safe state, reconnect handling |
| **Power brownout / reset** | Reset the fake to its power-on state | Re-initialization and state recovery |
| **Out-of-order or duplicate responses** | Script responses in odd order | Protocol robustness |

```python
import random

class FaultySensor:
    """Wraps any read function with seeded, scriptable faults."""
    def __init__(self, read_fn, seed=0):
        self._read, self._rng = read_fn, random.Random(seed)
        self.dropout_p = 0.0
        self.spike_p, self.spike_mag = 0.0, 0.0
        self.stuck = False
        self._last = None

    def read(self):
        if self.stuck and self._last is not None:
            return self._last
        if self._rng.random() < self.dropout_p:
            return None
        v = self._read()
        if self._rng.random() < self.spike_p:
            v += self.spike_mag * self._rng.choice([-1, 1])
        self._last = v
        return v

@pytest.mark.parametrize("seed", range(25))
def test_pose_estimator_tolerates_dropouts_and_spikes(seed):
    imu = FaultySensor(lambda: 0.01, seed=seed)
    imu.dropout_p, imu.spike_p, imu.spike_mag = 0.15, 0.05, 5.0
    est = PoseEstimator(imu)
    for _ in range(500):
        est.update()
    assert est.output_is_finite()                      # invariant: never NaN or infinity
    assert abs(est.heading_rate) < 1.0                 # spikes did not corrupt the estimate
```

Because the injector is **seeded**, any failing case can be replayed exactly by its seed.

**Safety-relevant verification.** Fault-reaction tests with mocks show that the *software* responds correctly to a *modeled* fault. For safety functions, the real fault-reaction time and the real device's failure behavior must also be verified on hardware, and the applicable safety standard may require independent verification [Inference].

### Technique 7: Spies and Recorders for Command Verification

A **spy** records every interaction so the test can assert on the full command sequence, not just the final state. This is valuable for actuator command streams.

```python
class RecordingMotorPort:
    """Implements the motor port and records every command with its virtual timestamp."""
    def __init__(self, clock):
        self.clock, self.commands = clock, []
    def set_duty(self, duty):
        self.commands.append((self.clock.now(), float(duty)))
    def read_encoder(self):
        return 0

def test_trapezoidal_profile_command_sequence():
    clock = FakeClock()
    port = RecordingMotorPort(clock)
    profile = TrapezoidProfile(port, clock, accel=2.0, v_max=1.0, distance=1.5)
    profile.run()                                       # advances the fake clock internally

    duties = [d for _, d in port.commands]
    assert duties[0] == pytest.approx(0.0, abs=0.05)               # starts near zero
    assert max(duties) <= 1.0 + 1e-9                               # never exceeds limit
    assert all(b - a <= 0.05 + 1e-9 for a, b in zip(duties, duties[1:]))   # bounded rate of change
    assert duties[-1] == pytest.approx(0.0, abs=1e-9)             # ends stopped
```

Asserting properties of the **sequence** (bounded rate of change, ends at zero, never exceeds limits) is more robust than asserting every individual value.

### Technique 8: Mocked Hardware in Middleware-Based Components

For nodes in a message-driven stack, the hardware boundary is often a **driver node** that publishes sensor topics and subscribes to command topics. To test a downstream component:

- **Replace the driver node** with a scripted publisher (a test node or a recorded data player) and a recorder that captures commands.
- Use a **hardware-interface abstraction** where the framework supports it (some robot-control frameworks define a hardware interface plugin layer, which allows a mock or simulated hardware implementation to be loaded by configuration instead of the real driver). Check whether your framework provides a mock hardware component and how to enable it for your version [Unverified].
- Wait on **conditions, not sleeps**, and use a readiness handshake before publishing.

```python
def test_planner_node_commands_stop_when_scan_shows_obstacle(isolated_domain, running_planner):
    scan_pub = Publisher(isolated_domain, "scan")                 # stands in for the lidar driver
    cmd_rec = MessageRecorder()
    Subscriber(isolated_domain, "cmd_vel", cmd_rec)               # stands in for the motor driver

    wait_for_subscribers(scan_pub, 1, timeout=5.0)
    scan_pub.publish(make_scan(min_range=0.25))                   # obstacle at 0.25 m
    msg = cmd_rec.wait_for(lambda m: True, timeout=3.0)
    assert msg["linear"] == pytest.approx(0.0, abs=1e-6)          # commanded to stop
```

When the logic can be extracted from the middleware callbacks, prefer testing it directly as a pure component, and keep middleware-level tests for the wiring.

### Technique 9: Register-Level and Peripheral Fakes for Embedded Drivers

Low-level drivers manipulate memory-mapped registers. On a host build, you can replace the register block with a plain memory structure and drive "hardware behavior" from the test.

```c
// uart_driver.c (excerpt) -- registers accessed through a pointer that tests can redirect
#include <stdint.h>
#include <stdbool.h>

typedef struct {
  volatile uint32_t STATUS;   // bit0: TX_READY, bit1: RX_AVAILABLE, bit2: OVERRUN
  volatile uint32_t TXDATA;
  volatile uint32_t RXDATA;
} uart_regs_t;

#ifdef UNIT_TEST
extern uart_regs_t fake_uart_regs;
#define UART ((uart_regs_t *)&fake_uart_regs)
#else
#define UART ((uart_regs_t *)0x40001000u)
#endif

#define ST_TX_READY    (1u << 0)
#define ST_RX_AVAIL    (1u << 1)
#define ST_OVERRUN     (1u << 2)

bool uart_try_send(uint8_t b) {
  if (!(UART->STATUS & ST_TX_READY)) return false;
  UART->TXDATA = b;
  return true;
}

int uart_try_recv(void) {
  if (UART->STATUS & ST_OVERRUN) { UART->STATUS &= ~ST_OVERRUN; return -2; }   // overrun flagged and cleared
  if (!(UART->STATUS & ST_RX_AVAIL)) return -1;
  return (int)(UART->RXDATA & 0xFFu);
}
```

```c
// test_uart_driver.c
#include "unity.h"
#include <stdint.h>
#include <stdbool.h>

typedef struct { volatile uint32_t STATUS, TXDATA, RXDATA; } uart_regs_t;
uart_regs_t fake_uart_regs;

bool uart_try_send(uint8_t b);
int  uart_try_recv(void);

void setUp(void)    { fake_uart_regs = (uart_regs_t){0}; }
void tearDown(void) {}

void test_send_refused_when_tx_not_ready(void) {
  fake_uart_regs.STATUS = 0;
  TEST_ASSERT_FALSE(uart_try_send(0x55));
}

void test_send_writes_data_register_when_ready(void) {
  fake_uart_regs.STATUS = 1u << 0;
  TEST_ASSERT_TRUE(uart_try_send(0x55));
  TEST_ASSERT_EQUAL_HEX32(0x55, fake_uart_regs.TXDATA);
}

void test_recv_returns_byte_when_available(void) {
  fake_uart_regs.STATUS = 1u << 1;
  fake_uart_regs.RXDATA = 0xA7;
  TEST_ASSERT_EQUAL_INT(0xA7, uart_try_recv());
}

void test_overrun_is_reported_and_flag_cleared(void) {
  fake_uart_regs.STATUS = 1u << 2;
  TEST_ASSERT_EQUAL_INT(-2, uart_try_recv());
  TEST_ASSERT_EQUAL_HEX32(0, fake_uart_regs.STATUS & (1u << 2));
}
```

**Limitations of register fakes**

- A plain memory block does not model **side effects** of register access (read-to-clear flags, write-one-to-clear bits, FIFO pops on read, self-clearing bits). Where these matter, wrap register access in functions that the fake can implement with the correct semantics, or use an emulator or simulator that models the peripheral.
- Register-level tests verify your reading of the **datasheet**, and a misreading is encoded identically in both the code and the fake. Validate against the real peripheral (see below).

### Keeping Mocks Honest: Fidelity and Contract Testing

A mock is a hypothesis about how the device behaves. When it is wrong, the component passes its tests and fails on the robot.

```mermaid
flowchart TD
    C[Contract test suite<br/>defines expected port behavior] --> M[Run against mock/fake]
    C --> R[Run against real device<br/>on bench or HIL rig]
    M --> D{Both pass?}
    R --> D
    D -->|Yes| OK[Mock is consistent with the device for the tested behaviors]
    D -->|Mock passes, real fails| FIX[Mock is wrong: correct the mock, add a regression contract case]
    D -->|Real passes, mock fails| FIX2[Mock is incomplete: extend the mock]
```

**Practices**

1. **Contract tests.** Write a suite that checks the port's behavior (for example, "reading before start returns an error", "setting a duty above the limit is rejected", "encoder counts increase when forward duty is applied") and run it against both the fake and the real adapter. A discrepancy shows where the mock diverges.
2. **Record-derived mocks.** Capture real device traffic (serial bytes, CAN frames, sensor streams) and build or validate the fake from it. Replay recorded device responses into the component to test against realistic data.
3. **Identify and quantify the model.** For fakes with physics (motor, thermal, mechanical), fit parameters from measurements and record the **model error** against real step responses. State where the model is trusted and where it is not.
4. **Model the interface imperfections**, not only the ideal behavior: latency, quantization, saturation, deadband, noise, dropouts, reset behavior.
5. **Version the mock with the device.** When firmware or hardware revisions change behavior, update the mock and contract tests together.
6. **Cross-check with HIL.** A smaller set of tests on real hardware confirms that conclusions drawn from mocked tests hold.
7. **Derive expected values from specifications**, not from the code under test, and from the datasheet where a peripheral is involved.

### Choosing the Right Kind of Double

| Need | Use | Why |
| --- | --- | --- |
| Provide a fixed sensor value | **Stub** | Simplest; no verification needed |
| Verify the component sent a specific command | **Mock / spy** | Interaction is the requirement |
| Closed-loop behavior over time | **Fake with plant model** | Commands must influence later readings |
| Protocol conversation with a device | **Scripted fake** (in-memory port) | Test scripts device behavior instead of asserting calls |
| Record a command stream for property checks | **Spy / recorder** | Assert on the sequence |
| Peripheral registers on host | **Register fake** | Exercise driver logic without hardware |
| Realistic data without hardware | **Recorded-data player** | Real artifacts and timing, replayed deterministically |
| Verify the whole stack against physics | **Simulator (SIL/HIL)** | Beyond component scope |

**Rule of thumb.** Use the simplest double that lets the test express the requirement. Interaction-verifying mocks are for cases where the call itself is the contract (for example, "must send stop on fault"). For everything else, assert on **observable outcomes and state**, which keeps tests resilient to refactoring.

### Mock Fidelity Spectrum

| Level | Description | Typical Use | Risk |
| --- | --- | --- | --- |
| **L0: Stub** | Fixed return values | Unit-level logic, error branches | Misses dynamic behavior |
| **L1: Scripted fake** | Pre-recorded or scripted responses | Protocol and driver tests | Script may not match real timing or ordering |
| **L2: Behavioral fake** | Stateful model (registers, modes, simple physics) | Component and controller tests | Model errors; needs validation |
| **L3: Simulated plant** | Physics simulator with sensor and actuator models | Integration and system tests | Sim-to-real gap |
| **L4: Real hardware** | The device | HIL, rig, field | Cost, availability, risk |

### Worked Example: Testing a Conveyor Controller With a Mocked Drive and Photo-Eye

**Specification.** A conveyor controller drives a belt through a variable-frequency drive (VFD) and monitors a photo-eye at the end of the belt.

- When an item breaks the photo-eye beam, the controller must stop the belt within one control cycle.
- If the VFD reports a fault, the belt command goes to zero and an alarm is raised.
- If the VFD does not acknowledge a speed command within 200 ms, the controller retries once, then raises a communication alarm.
- The belt does not restart until the photo-eye is clear and an operator reset is received.

**Ports**

```python
class DrivePort:            # VFD interface
    def set_speed(self, mm_s: int) -> bool: ...        # True = acknowledged
    def read_fault(self) -> int: ...                    # 0 = no fault, else fault code

class PhotoEyePort:
    def beam_blocked(self) -> bool: ...
```

**Component under test**

```python
class ConveyorController:
    ACK_TIMEOUT = 0.200

    def __init__(self, drive, eye, clock, speed_mm_s=300):
        self.drive, self.eye, self.clock, self.speed = drive, eye, clock, speed_mm_s
        self.state = "STOPPED"
        self.alarms = set()
        self._reset_requested = False

    def start(self):
        if self.state in ("STOPPED",) and not self.eye.beam_blocked() and not self.alarms:
            if self._send_speed(self.speed):
                self.state = "RUNNING"

    def reset(self):
        self._reset_requested = True

    def step(self):
        if self.drive.read_fault() != 0:
            self.drive.set_speed(0)
            self.alarms.add("DRIVE_FAULT")
            self.state = "FAULT"
            return
        if self.state == "RUNNING" and self.eye.beam_blocked():
            self.drive.set_speed(0)
            self.state = "BLOCKED_STOP"
            return
        if self.state == "BLOCKED_STOP" and not self.eye.beam_blocked() and self._reset_requested:
            self._reset_requested = False
            self.state = "STOPPED"

    def _send_speed(self, v):
        for attempt in range(2):                         # initial try + one retry
            t0 = self.clock.now()
            ok = self.drive.set_speed(v)
            if ok and self.clock.now() - t0 <= self.ACK_TIMEOUT:
                return True
            self.clock.advance(self.ACK_TIMEOUT)         # model waiting for the timeout window
        self.alarms.add("COMM_TIMEOUT")
        self.state = "FAULT"
        return False
```

**Tests with doubles**

```python
import pytest
from unittest.mock import Mock

class FakeClock:
    def __init__(self): self.t = 0.0
    def now(self): return self.t
    def advance(self, dt): self.t += dt

@pytest.fixture
def rig():
    clock = FakeClock()
    drive = Mock()
    drive.set_speed.return_value = True
    drive.read_fault.return_value = 0
    eye = Mock()
    eye.beam_blocked.return_value = False
    return ConveyorController(drive, eye, clock), drive, eye, clock

def test_start_commands_speed_and_runs(rig):
    ctrl, drive, eye, _ = rig
    ctrl.start()
    drive.set_speed.assert_called_once_with(300)
    assert ctrl.state == "RUNNING"

def test_start_refused_while_beam_blocked(rig):
    ctrl, drive, eye, _ = rig
    eye.beam_blocked.return_value = True
    ctrl.start()
    drive.set_speed.assert_not_called()
    assert ctrl.state == "STOPPED"

def test_beam_break_stops_belt_in_one_cycle(rig):
    ctrl, drive, eye, _ = rig
    ctrl.start()
    drive.set_speed.reset_mock()
    eye.beam_blocked.return_value = True
    ctrl.step()
    drive.set_speed.assert_called_once_with(0)
    assert ctrl.state == "BLOCKED_STOP"

def test_no_restart_without_operator_reset(rig):
    ctrl, drive, eye, _ = rig
    ctrl.start()
    eye.beam_blocked.return_value = True;  ctrl.step()
    eye.beam_blocked.return_value = False; ctrl.step()
    assert ctrl.state == "BLOCKED_STOP"                    # beam clear, but no reset yet
    ctrl.reset(); ctrl.step()
    assert ctrl.state == "STOPPED"

def test_drive_fault_stops_belt_and_raises_alarm(rig):
    ctrl, drive, eye, _ = rig
    ctrl.start()
    drive.read_fault.return_value = 0x23
    drive.set_speed.reset_mock()
    ctrl.step()
    drive.set_speed.assert_called_once_with(0)
    assert "DRIVE_FAULT" in ctrl.alarms and ctrl.state == "FAULT"

def test_missing_ack_retries_once_then_raises_comm_alarm(rig):
    ctrl, drive, eye, clock = rig
    drive.set_speed.return_value = False                   # drive never acknowledges
    ctrl.start()
    assert drive.set_speed.call_count == 2                 # initial attempt + one retry
    assert "COMM_TIMEOUT" in ctrl.alarms and ctrl.state == "FAULT"
    assert clock.now() == pytest.approx(0.4)               # two 200 ms windows, no real waiting
```

**What is verified.** All stop-on-beam-break, fault reaction, interlock, retry, and alarm logic runs in milliseconds, including the drive-fault and communication-failure paths that would be inconvenient or hazardous to create on a real line.

**What is not verified, and needs other levels.**

- **Real stopping time and distance** of the belt (mechanics, VFD ramp settings): bench or rig.
- **Real end-to-end latency** from photo-eye signal to drive stop command: on-target timing measurement.
- **Actual VFD behavior** (acknowledgement semantics, fault codes, timing): contract tests against the real drive, and HIL.
- **Safety function integrity.** If the photo-eye stop is a safety function, the applicable machinery-safety standards and independent verification apply, and software-only mocked tests are insufficient evidence on their own [Inference].

### Test Organization and CI

| Practice | Detail |
| --- | --- |
| **Layout** | Keep the ports, real adapters, fakes, and mocks in clearly separated modules (for example, `ports/`, `adapters/`, `fakes/`). Share fakes across tests as fixtures. |
| **Reusable fixtures** | Provide `fake_motor`, `fake_serial`, `fake_clock`, and `faulty_sensor` fixtures so tests do not rebuild doubles ad hoc. |
| **Blocking gate** | Component tests with mocked hardware run on every commit, on any machine, with no hardware. |
| **Hardware-marked tests** | Tag tests that need real devices (`@pytest.mark.hil`) and run them on dedicated runners with scheduling and precondition checks. |
| **Contract suite in CI** | Run contract tests against fakes on every commit, and against real devices on a scheduled or on-demand job. |
| **Coverage** | Measure branch coverage of the component, and also **fault coverage** (which injected faults are handled) and **state/mode coverage** from the state machine. |
| **Seeds** | Seed and log all randomness in fakes and fault injectors. |
| **Timeouts** | Apply per-test timeouts to catch loops that never terminate under a faulty fake. |
| **Sanitizers** | Build C and C++ component tests with address and undefined-behavior sanitizers in a separate job. |
| **Mutation testing** | Use it to check that tests actually detect changes in fault-handling logic, since mocks make weak assertions easy to write. |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| **Over-mocking internal collaborators** | Tests coupled to implementation; refactors break them | Mock only at the hardware and external boundary |
| **Asserting every call** | Brittle tests | Assert required interactions only; check outcomes and state otherwise |
| **Mock behavior copied from the implementation** | Circular test; passes even when wrong | Derive expectations from the specification or datasheet |
| **Unvalidated mock** | Passes in CI, fails on the robot | Contract tests against the real device; record-derived fakes |
| **Idealized sensor and actuator models** | Component fails with real noise, lag, and saturation | Add latency, quantization, noise, deadband, and saturation to fakes |
| **Using bare `Mock()` without a spec** | Typos and wrong signatures pass silently | `create_autospec` or typed mocks |
| **Mock that never fails** | Fault paths untested | Provide controllable error returns and fault injection |
| **Real `sleep` or wall clock in tests** | Slow, flaky tests | Injected fake clock and scheduler |
| **Global hardware handles or singletons** | Cannot substitute doubles | Constructor injection; HAL ports |
| **Register fakes ignoring side effects** | Misses read-to-clear and FIFO behavior | Access via functions that model semantics; peripheral simulators |
| **Same misreading in code and fake** | Datasheet errors survive | Review against the datasheet; validate on hardware |
| **Shared mutable fake across tests** | Order-dependent failures | Fresh fake per test via fixtures |
| **Treating mocked tests as proof of safety** | Unsafe confidence | Combine with HIL, rig tests, and required safety verification |
| **Ignoring time behavior** | Timeouts and retries untested | Virtual time; boundary tests at exact thresholds |
| **Unbounded loops against a fake** | Hung CI | Step limits and per-test timeouts |
| **Testing the mock instead of the component** | Assertions only on mock setup | Verify component outputs and state |

**Note:** Thresholds, gains, tolerances, timeouts, and tool options in this reference are illustrative starting points. Appropriate values depend on the actual device, specification, and risk level, and tool behavior (GoogleMock, CMock/Ceedling, `unittest.mock`, middleware hardware-interface layers) may vary by version and platform. For safety-relevant functions, confirm required evidence with qualified safety engineers.

**Conclusion**

Component testing with mocked hardware gives fast, deterministic, safe, and repeatable verification of a component's logic by replacing devices with software doubles at a deliberately designed abstraction boundary. The technique works best when the component depends on narrow, semantic ports with injected clocks, and when the double is chosen to match the question: stubs for fixed inputs, scripted fakes for protocol conversations, spies for command sequences, mocks where the call is the contract, and physics-based fakes for closed-loop behavior. Fault injection through the double turns hazardous and rare conditions (dropouts, stuck sensors, NACKs, overcurrent, disconnects) into routine regression tests. The central risk is fidelity: a mock encodes assumptions that may be wrong. Keep it honest with contract tests run against both the double and the real device, record-derived data, quantified model error, and a thinner layer of HIL and rig tests that confirms the conclusions. Mocked-hardware tests establish that the software behaves correctly given a modeled device, and the remaining ladder establishes that the model is right.

**Related Topics**

- Hardware abstraction layer design and ports-and-adapters architecture
- Test doubles: stubs, fakes, mocks, and spies in depth
- Contract testing and consumer-driven contracts for device interfaces
- Hardware-in-the-loop test architecture and rig management
- Software-in-the-loop simulation and plant modeling
- System identification for building validated fake plants
- Fault injection and robustness testing
- Record-and-replay of sensor and bus data
- Testing embedded C with Unity, CMock, and Ceedling
- Testing timing dependent and nondeterministic behavior
- Testing asynchronous and message driven code
- Mutation testing for fault-handling logic
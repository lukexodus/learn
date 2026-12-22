## Test Frameworks (GoogleTest, Catch2, pytest, Unity, Ceedling, Robot Framework)


### Overview

A **test framework** supplies the scaffolding for automated tests: test discovery and registration, assertion macros or functions, setup/teardown lifecycles, a runner, and machine-readable reports. Most frameworks descend from the **xUnit** architecture. A *test case* is run inside a *fixture* (shared setup/teardown) and grouped into a *suite*. The *runner* executes the tests and reports pass/fail results.

In robotics and automation, the code under test ranges from control algorithms and kinematics, through firmware drivers, to full machine behavior. No single framework covers this whole range. The six frameworks in this topic divide the work as follows:

| Framework | Language | Primary Level | Typical Robotics/Automation Target | Mocking Story |
| --- | --- | --- | --- | --- |
| GoogleTest (+ GoogleMock) | C++ | Unit / integration | Controllers, planners, ROS 2 C++ nodes | GoogleMock (built in) |
| Catch2 (v3) | C++ | Unit / integration / micro-benchmark | Libraries, math/geometry code | Third-party (e.g., Trompeloeil, FakeIt) |
| pytest | Python | Unit / integration / system | Python nodes, tooling, HIL drivers, data pipelines | `monkeypatch`, `pytest-mock`, `unittest.mock` |
| Unity | C | Unit | Microcontroller firmware, drivers | CMock (companion) |
| Ceedling | Ruby build/test orchestrator for C | Unit / integration | Embedded C projects (wraps Unity, CMock, CException) | CMock (auto-generated) |
| Robot Framework | Python (keyword-driven) | System / acceptance | End-to-end machine behavior, HIL rigs, operator workflows | Libraries and keyword abstraction |

**Key Points**

- Unit-level frameworks (GoogleTest, Catch2, pytest, Unity) verify small units quickly and deterministically, usually on a development host or in CI.
- Ceedling is not an assertion library. It is a build-and-test orchestrator that generates test runners, generates mocks, and invokes a compiler.
- Robot Framework is keyword-driven and aimed at acceptance-level tests, where readability by non-programmers matters.
- Embedded targets add a split between **host-based testing** (compiling firmware logic for the development machine) and **on-target testing** (running on the MCU).

### Core Concepts Shared Across Frameworks

#### xUnit Lifecycle



```
suite setup  →  [ test setup → test body (Arrange / Act / Assert) → test teardown ] × N  →  suite teardown
```

- **Arrange-Act-Assert (AAA):** prepare inputs and collaborators, invoke the unit, then verify results.
- **Fatal vs. non-fatal assertions:** a fatal assertion aborts the current test (GoogleTest `ASSERT_*`, Catch2 `REQUIRE`, Unity `TEST_ASSERT_*`, Python `assert`). A non-fatal assertion records the failure and continues (GoogleTest `EXPECT_*`, Catch2 `CHECK`).

#### Test Doubles

A **test double** replaces a real collaborator (a motor driver, a sensor bus, a clock) so the unit can be tested in isolation.

- **Stub:** returns canned values.
- **Fake:** a lightweight working implementation (for example, an in-memory serial port).
- **Mock:** a double that also verifies how it was called (arguments, count, order).
- **Spy:** records calls for later inspection.

#### Hardware-in-the-Loop (HIL) and Software-in-the-Loop (SIL)

**SIL** runs the real control software against a simulated plant. **HIL** runs the real controller hardware against simulated or physical I/O, typically through a test rig. Frameworks such as pytest and Robot Framework commonly orchestrate these rigs.

#### Floating-Point Comparison

Robotics code is dominated by floating-point math, so exact equality is almost always wrong. Frameworks implement a tolerance check of roughly this form (the exact formula differs per framework and per version):

$$|a - b| \le \max\left(\epsilon_{rel}\cdot|b|,\ \epsilon_{abs}\right)$$

- pytest `approx`: defaults are $\epsilon_{rel}=10^{-6}$ and $\epsilon_{abs}=10^{-12}$, and the larger tolerance wins.
- GoogleTest: `EXPECT_NEAR(a, b, abs_err)` for absolute tolerance, and `EXPECT_FLOAT_EQ`/`EXPECT_DOUBLE_EQ` for a ULP-based comparison (documented as 4 ULPs).
- Catch2: `WithinAbs`, `WithinRel`, `WithinULP` matchers, plus the legacy `Approx`.
- Unity: `TEST_ASSERT_FLOAT_WITHIN(delta, expected, actual)` (absolute delta).

### Test Pyramid Mapping

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" role="img" aria-label="Test pyramid mapped to frameworks">
<title>Test Pyramid Framework Mapping (svg_diagram)</title>
<text x="450" y="18" text-anchor="middle" font-size="16" font-family="sans-serif" font-weight="bold" fill="currentColor">Test Pyramid Framework Mapping (svg_diagram)</text>
<polygon points="300,34 380,130 220,130" fill="#f6c8c8" stroke="#8a3b3b" stroke-width="2" />
<polygon points="220,130 380,130 430,220 170,220" fill="#f6e3b4" stroke="#8a6d1f" stroke-width="2" />
<polygon points="170,220 430,220 490,310 110,310" fill="#c9e7c4" stroke="#3b7a33" stroke-width="2" />
<text x="300" y="112" text-anchor="middle" font-size="13" font-family="sans-serif" fill="#222">System</text>
<text x="300" y="180" text-anchor="middle" font-size="14" font-family="sans-serif" fill="#222">Integration</text>
<text x="300" y="270" text-anchor="middle" font-size="16" font-family="sans-serif" fill="#222">Unit</text>
<line x1="340" y1="85" x2="520" y2="85" stroke="currentColor" stroke-dasharray="4 4" />
<line x1="400" y1="175" x2="520" y2="175" stroke="currentColor" stroke-dasharray="4 4" />
<line x1="460" y1="265" x2="520" y2="265" stroke="currentColor" stroke-dasharray="4 4" />
<text x="530" y="80" font-size="14" font-family="sans-serif" fill="currentColor">Robot Framework</text>
<text x="530" y="98" font-size="14" font-family="sans-serif" fill="currentColor">pytest + HIL rigs</text>
<text x="530" y="170" font-size="14" font-family="sans-serif" fill="currentColor">pytest, GoogleTest/Catch2 with fakes</text>
<text x="530" y="188" font-size="14" font-family="sans-serif" fill="currentColor">Ceedling multi-module tests</text>
<text x="530" y="260" font-size="14" font-family="sans-serif" fill="currentColor">GoogleTest, Catch2, pytest</text>
<text x="530" y="278" font-size="14" font-family="sans-serif" fill="currentColor">Unity + CMock via Ceedling</text>
</svg>

### Framework Selection Flow

```mermaid
flowchart TD
    A[What is under test?] --> B{Language of the code}
    B -->|C firmware| C{Need generated mocks and build orchestration?}
    C -->|Yes| D[Ceedling with Unity and CMock]
    C -->|No, minimal footprint| E[Unity standalone]
    B -->|C++| F{Need built-in mocking and ROS 2 ament integration?}
    F -->|Yes| G[GoogleTest with GoogleMock]
    F -->|No, prefer sections and BDD syntax| H[Catch2 v3]
    B -->|Python| I[pytest]
    A --> J{Whole-system acceptance or HIL behavior?}
    J -->|Yes, readable keyword scenarios| K[Robot Framework]
    J -->|Yes, code-centric orchestration| I
```

### GoogleTest (with GoogleMock)

**GoogleTest** is Google's C++ testing framework. It uses macro-based test registration (`TEST`, `TEST_F`, `TEST_P`), a rich assertion set, death tests, typed tests, and XML output. **GoogleMock** (gmock) ships in the same repository and provides mock classes for abstract interfaces.

**Note:** minimum language standard and some APIs vary by release. Recent releases raised the minimum C++ standard [Unverified: confirm against the release you pin].

#### Key Features

- **Assertions:** `EXPECT_*` (non-fatal) and `ASSERT_*` (fatal): `EQ`, `NE`, `LT`, `LE`, `GT`, `GE`, `TRUE`, `FALSE`, `NEAR`, `FLOAT_EQ`, `DOUBLE_EQ`, `STREQ`, `THROW`, `NO_THROW`, `DEATH`.
- **Fixtures:** subclass `::testing::Test`, override `SetUp()`/`TearDown()`, and use `TEST_F`.
- **Parameterized tests:** `TEST_P` with `INSTANTIATE_TEST_SUITE_P`.
- **Typed tests:** run one test body over multiple types (for example `float` and `double` versions of a filter).
- **Filtering:** `--gtest_filter=Suite.Name*`, `--gtest_repeat`, `--gtest_shuffle`, `--gtest_output=xml:path`.

#### Example: Unit Under Test

```cpp
// pid_controller.hpp
#pragma once

class PidController {
public:
  PidController(double kp, double ki, double kd, double out_min, double out_max);
  double update(double setpoint, double measurement, double dt);
  void reset();

private:
  double kp_, ki_, kd_, out_min_, out_max_;
  double integral_{0.0};
  double prev_error_{0.0};
  bool first_{true};
};
```

```cpp
// pid_controller.cpp
#include "pid_controller.hpp"

#include <algorithm>
#include <stdexcept>

PidController::PidController(double kp, double ki, double kd,
                             double out_min, double out_max)
    : kp_(kp), ki_(ki), kd_(kd), out_min_(out_min), out_max_(out_max) {
  if (out_min > out_max) {
    throw std::invalid_argument("out_min must not exceed out_max");
  }
}

double PidController::update(double setpoint, double measurement, double dt) {
  if (dt <= 0.0) {
    throw std::invalid_argument("dt must be positive");
  }
  const double error = setpoint - measurement;
  integral_ += error * dt;
  const double derivative = first_ ? 0.0 : (error - prev_error_) / dt;
  first_ = false;
  prev_error_ = error;
  return std::clamp(kp_ * error + ki_ * integral_ + kd_ * derivative,
                    out_min_, out_max_);
}

void PidController::reset() {
  integral_ = 0.0;
  prev_error_ = 0.0;
  first_ = true;
}
```

#### Example: Tests (Fixture, Parameterized, Mock)

```cpp
// pid_controller_test.cpp
#include <gmock/gmock.h>
#include <gtest/gtest.h>

#include "pid_controller.hpp"

// ---------- Fixture ----------
class PidControllerTest : public ::testing::Test {
protected:
  PidController pid_{2.0, 0.0, 0.0, -100.0, 100.0};  // P-only, +/-100 limits
};

TEST_F(PidControllerTest, ProportionalOnlyOutput) {
  // error = 10 - 4 = 6, output = kp * error = 12
  EXPECT_NEAR(pid_.update(10.0, 4.0, 0.01), 12.0, 1e-9);
}

TEST_F(PidControllerTest, SaturatesAtUpperLimit) {
  PidController aggressive(100.0, 0.0, 0.0, -100.0, 100.0);
  EXPECT_DOUBLE_EQ(aggressive.update(10.0, 4.0, 0.01), 100.0);
}

TEST_F(PidControllerTest, RejectsNonPositiveDt) {
  EXPECT_THROW(pid_.update(1.0, 0.0, 0.0), std::invalid_argument);
}

// ---------- Parameterized ----------
struct PCase { double setpoint, measurement, expected; };

class PidProportionalTest : public ::testing::TestWithParam<PCase> {};

TEST_P(PidProportionalTest, OutputEqualsKpTimesError) {
  const auto p = GetParam();
  PidController pid(2.0, 0.0, 0.0, -1000.0, 1000.0);
  EXPECT_NEAR(pid.update(p.setpoint, p.measurement, 0.01), p.expected, 1e-9);
}

INSTANTIATE_TEST_SUITE_P(
    ErrorCases, PidProportionalTest,
    ::testing::Values(PCase{10.0, 4.0, 12.0},
                      PCase{0.0, 5.0, -10.0},
                      PCase{3.0, 3.0, 0.0}));

// ---------- GoogleMock ----------
class MotorDriver {
public:
  virtual ~MotorDriver() = default;
  virtual void setDuty(int channel, int permille) = 0;
};

class MockMotorDriver : public MotorDriver {
public:
  MOCK_METHOD(void, setDuty, (int channel, int permille), (override));
};

class SpeedLoop {
public:
  SpeedLoop(MotorDriver& drv, PidController pid) : drv_(drv), pid_(pid) {}
  void step(double setpoint, double measurement, double dt) {
    drv_.setDuty(0, static_cast<int>(pid_.update(setpoint, measurement, dt)));
  }

private:
  MotorDriver& drv_;
  PidController pid_;
};

TEST(SpeedLoopTest, CommandsDriverWithPidOutput) {
  MockMotorDriver drv;
  SpeedLoop loop(drv, PidController(2.0, 0.0, 0.0, -1000.0, 1000.0));

  EXPECT_CALL(drv, setDuty(0, 120)).Times(1);  // error 60 * kp 2 = 120
  loop.step(100.0, 40.0, 0.01);
}
```

#### Example: CMake Integration

```cmake
cmake_minimum_required(VERSION 3.16)
project(robot_ctrl LANGUAGES CXX)
set(CMAKE_CXX_STANDARD 17)

include(FetchContent)
FetchContent_Declare(
  googletest
  URL https://github.com/google/googletest/archive/refs/tags/v1.14.0.tar.gz
)
# Windows: use the same CRT as the project
set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(googletest)

enable_testing()

add_executable(pid_tests pid_controller.cpp pid_controller_test.cpp)
target_link_libraries(pid_tests PRIVATE gtest_main gmock)

include(GoogleTest)
gtest_discover_tests(pid_tests)
```

**Output** (illustrative; formatting may vary by version)



```
$ ctest --output-on-failure
$ ./pid_tests
[==========] Running 7 tests from 3 test suites.
[----------] 3 tests from PidControllerTest
[ RUN      ] PidControllerTest.ProportionalOnlyOutput
[       OK ] PidControllerTest.ProportionalOnlyOutput (0 ms)
...
[----------] 3 tests from ErrorCases/PidProportionalTest
[ RUN      ] ErrorCases/PidProportionalTest.OutputEqualsKpTimesError/0
[       OK ] ErrorCases/PidProportionalTest.OutputEqualsKpTimesError/0 (0 ms)
...
[----------] 1 test from SpeedLoopTest
[  PASSED  ] 7 tests.
```

#### ROS 2 Context

ROS 2 C++ packages commonly use `ament_cmake_gtest` (`ament_add_gtest(...)`) and run via `colcon test`. Integration tests that launch nodes typically use the `launch_testing` package.

### Catch2 (v3)

**Catch2** is a C++ test framework with a lightweight, natural-language style. Its distinguishing feature is **SECTIONs**: each leaf section runs in a fresh execution of the enclosing test case, which gives you isolated setup without fixture classes. Catch2 v3 is a compiled library (v2 was header-only), and it requires linking `Catch2::Catch2WithMain` (or supplying your own `main`).

#### Key Features

- **Assertions:** `REQUIRE` (fatal), `CHECK` (non-fatal), `REQUIRE_THAT` with matchers, `REQUIRE_THROWS_AS`, `REQUIRE_NOTHROW`.
- **Test structure:** `TEST_CASE`, `SECTION`, `TEMPLATE_TEST_CASE`, and BDD aliases `SCENARIO`/`GIVEN`/`WHEN`/`THEN`.
- **Generators:** `GENERATE(...)` for data-driven tests.
- **Tags and filtering:** `[tag]` expressions on the command line.
- **Reporters:** console, `junit`, `xml`, `compact`, `tap`, and others, via `-r` and `-o`.
- **Benchmarking:** the `BENCHMARK` macro.

#### Example

```cpp
// pid_controller_catch_test.cpp
#include <catch2/benchmark/catch_benchmark.hpp>
#include <catch2/generators/catch_generators.hpp>
#include <catch2/matchers/catch_matchers_floating_point.hpp>
#include <catch2/catch_test_macros.hpp>

#include "pid_controller.hpp"

using Catch::Matchers::WithinAbs;
using Catch::Matchers::WithinRel;

TEST_CASE("PID output is clamped to its limits", "[pid][limits]") {
  PidController pid(100.0, 0.0, 0.0, -100.0, 100.0);

  SECTION("positive saturation") {
    REQUIRE(pid.update(10.0, 4.0, 0.01) == 100.0);
  }
  SECTION("negative saturation") {
    REQUIRE(pid.update(4.0, 10.0, 0.01) == -100.0);
  }
}

TEST_CASE("Proportional gain scales output linearly", "[pid]") {
  const double kp = GENERATE(0.5, 1.0, 2.0, 10.0);   // runs once per value
  PidController pid(kp, 0.0, 0.0, -1000.0, 1000.0);

  const double out = pid.update(10.0, 4.0, 0.01);
  REQUIRE_THAT(out, WithinRel(kp * 6.0, 1e-9));
}

TEST_CASE("Invalid construction and timing are rejected", "[pid][errors]") {
  REQUIRE_THROWS_AS(PidController(1, 0, 0, 10.0, -10.0), std::invalid_argument);

  PidController pid(1, 0, 0, -10, 10);
  REQUIRE_THROWS_AS(pid.update(1.0, 0.0, -0.01), std::invalid_argument);
}

SCENARIO("A PID controller recovers from a reset", "[pid][bdd]") {
  GIVEN("a controller with accumulated integral state") {
    PidController pid(0.0, 1.0, 0.0, -100.0, 100.0);
    pid.update(10.0, 0.0, 1.0);  // integral = 10

    WHEN("the controller is reset") {
      pid.reset();

      THEN("a zero-error update outputs zero") {
        REQUIRE_THAT(pid.update(5.0, 5.0, 1.0), WithinAbs(0.0, 1e-12));
      }
    }
  }
}

TEST_CASE("PID update micro-benchmark", "[.benchmark]") {  // leading '.' hides by default
  PidController pid(2.0, 0.1, 0.01, -100.0, 100.0);
  BENCHMARK("update") { return pid.update(10.0, 4.0, 0.001); };
}
```

#### Example: CMake Integration

```cmake
include(FetchContent)
FetchContent_Declare(
  Catch2
  GIT_REPOSITORY https://github.com/catchorg/Catch2.git
  GIT_TAG        v3.5.2
)
FetchContent_MakeAvailable(Catch2)
list(APPEND CMAKE_MODULE_PATH ${catch2_SOURCE_DIR}/extras)

add_executable(pid_catch_tests pid_controller.cpp pid_controller_catch_test.cpp)
target_link_libraries(pid_catch_tests PRIVATE Catch2::Catch2WithMain)

include(CTest)
include(Catch)
catch_discover_tests(pid_catch_tests)
```

**Output** (illustrative)



```
$ ./pid_catch_tests "[pid]"
Randomness seeded to: 1234567890
===============================================================================
All tests passed (12 assertions in 4 test cases)
```



```
$ ./pid_catch_tests -r junit -o report.xml     # CI-friendly output
$ ./pid_catch_tests "[.benchmark]"             # run the hidden benchmark
```

#### GoogleTest vs. Catch2

- Choose **GoogleTest** when you need built-in mocking, ROS 2 ament conventions, death tests, or an ecosystem that already standardizes on it.
- Choose **Catch2** when you prefer SECTION-based isolation, expressive matchers, BDD style, and inline benchmarks. Pair it with a separate mocking library if you need interface mocks.

### pytest

**pytest** is the de facto Python testing framework. Tests are plain functions, assertions are plain `assert` statements (with introspected failure messages), and **fixtures** provide dependency-injected setup/teardown. In robotics, pytest covers Python nodes and libraries, data-processing code, hardware drivers, and orchestration of HIL rigs.

#### Key Features

- **Fixtures:** scoped (`function`, `class`, `module`, `package`, `session`), composable, and shareable through `conftest.py`. A `yield` fixture performs teardown after the `yield`.
- **Parametrization:** `@pytest.mark.parametrize`.
- **Markers:** custom categories such as `hil`, `slow`, and `sim`.
- **Built-in fixtures:** `tmp_path`, `monkeypatch`, `capsys`, `caplog`, `request`.
- **Plugins:** `pytest-cov` (coverage), `pytest-mock` (mock wrapper), `pytest-timeout`, `pytest-xdist` (parallelism, `-n auto`), `pytest-asyncio`, `hypothesis` (property-based testing).
- **Reports:** `--junitxml=report.xml`.

#### Example: Unit Under Test

```python
# robot_kinematics.py
def wheel_speeds(v: float, omega: float, wheel_base: float, wheel_radius: float):
    """Differential-drive inverse kinematics.

    v: linear velocity (m/s); omega: angular velocity (rad/s).
    Returns (left, right) wheel angular speeds in rad/s.
    """
    if wheel_base <= 0 or wheel_radius <= 0:
        raise ValueError("wheel_base and wheel_radius must be positive")
    v_left = v - omega * wheel_base / 2.0
    v_right = v + omega * wheel_base / 2.0
    return v_left / wheel_radius, v_right / wheel_radius


def send_velocity(port, mm_per_s: int) -> None:
    """Encode a velocity command as ASCII and write it to a serial-like port."""
    port.write(f"V{mm_per_s}\n".encode("ascii"))
```

#### Example: Tests

```python
# test_robot_kinematics.py
import pytest
from robot_kinematics import send_velocity, wheel_speeds


class FakeSerial:
    """A fake (working in-memory) serial port."""
    def __init__(self):
        self.written = []

    def write(self, data: bytes) -> int:
        self.written.append(bytes(data))
        return len(data)


@pytest.fixture
def port():
    p = FakeSerial()
    yield p            # teardown code, if any, goes after the yield


@pytest.mark.parametrize(
    "v, omega, expected",
    [
        (1.0, 0.0, (10.0, 10.0)),     # straight line, radius 0.1
        (0.0, 2.0, (-2.0, 2.0)),      # spin in place, base 0.2
        (0.5, 1.0, (4.0, 6.0)),       # arc
    ],
    ids=["straight", "spin", "arc"],
)
def test_wheel_speeds(v, omega, expected):
    left, right = wheel_speeds(v, omega, wheel_base=0.2, wheel_radius=0.1)
    assert (left, right) == pytest.approx(expected)   # rel=1e-6, abs=1e-12 by default


def test_wheel_speeds_rejects_bad_geometry():
    with pytest.raises(ValueError, match="must be positive"):
        wheel_speeds(1.0, 0.0, wheel_base=0.0, wheel_radius=0.1)


def test_send_velocity_encodes_ascii(port):
    send_velocity(port, 250)
    assert port.written == [b"V250\n"]


def test_robot_id_from_environment(monkeypatch):
    monkeypatch.setenv("ROBOT_ID", "r7")
    import os
    assert os.environ["ROBOT_ID"] == "r7"        # restored automatically after the test


@pytest.mark.hil
def test_real_controller_responds():
    ...  # requires attached hardware; gated by conftest.py below
```

#### Example: Gating Hardware Tests with conftest.py

```python
# conftest.py
import pytest


def pytest_addoption(parser):
    parser.addoption("--hil", action="store_true", default=False,
                     help="run hardware-in-the-loop tests")


def pytest_configure(config):
    config.addinivalue_line("markers", "hil: requires attached hardware")


def pytest_collection_modifyitems(config, items):
    if config.getoption("--hil"):
        return
    skip_hil = pytest.mark.skip(reason="need --hil to run")
    for item in items:
        if "hil" in item.keywords:
            item.add_marker(skip_hil)
```

```toml
# pyproject.toml
[tool.pytest.ini_options]
addopts = "-ra --strict-markers"
testpaths = ["tests"]
```

**Output** (illustrative)



```
$ pytest -v
test_robot_kinematics.py::test_wheel_speeds[straight] PASSED
test_robot_kinematics.py::test_wheel_speeds[spin] PASSED
test_robot_kinematics.py::test_wheel_speeds[arc] PASSED
test_robot_kinematics.py::test_wheel_speeds_rejects_bad_geometry PASSED
test_robot_kinematics.py::test_send_velocity_encodes_ascii PASSED
test_robot_kinematics.py::test_robot_id_from_environment PASSED
test_robot_kinematics.py::test_real_controller_responds SKIPPED (need --hil to run)
=========== 6 passed, 1 skipped in 0.04s ===========
```

**Useful commands**



```
pytest -k "spin"             # select by name expression
pytest -m "not hil"          # select by marker
pytest -x --lf               # stop at first failure / rerun last failures
pytest -n auto               # parallel (requires pytest-xdist)
pytest --cov=. --cov-report=term-missing   # requires pytest-cov
pytest --durations=5         # slowest tests
```

### Unity

**Unity** (ThrowTheSwitch) is a small, pure-C unit-test framework designed for embedded systems. It has a very small footprint, no dynamic allocation requirement, no C++ dependency, and a configurable output channel, so results can be sent over a UART on a target. Tests are plain C functions registered in a runner, either hand-written or generated by script.

#### Key Features

- **Assertions:** `TEST_ASSERT_TRUE`, `TEST_ASSERT_EQUAL_INT`, `TEST_ASSERT_EQUAL_UINT8`, `TEST_ASSERT_EQUAL_HEX32`, `TEST_ASSERT_EQUAL_MEMORY`, `TEST_ASSERT_EQUAL_STRING`, `TEST_ASSERT_FLOAT_WITHIN`, `TEST_ASSERT_EQUAL_INT_ARRAY`, `TEST_ASSERT_BITS`, and `_MESSAGE` variants.
- **Lifecycle:** `setUp()` and `tearDown()` run around each test.
- **Configuration:** compile-time macros control data widths and optional features (for example `UNITY_INCLUDE_DOUBLE`, `UNITY_EXCLUDE_FLOAT`, `UNITY_INCLUDE_CONFIG_H` with a `unity_config.h`).
- **Output redirection:** `UNITY_OUTPUT_CHAR(c)` can route characters to a UART or semihosting channel on the target.
- **Runner generation:** the `generate_test_runner.rb` script (Ruby) scans test files and emits a runner with `main()`. Ceedling automates this step.

#### Example: Standalone Unity Test (Manual Runner)

```c
// test_scaling.c
#include "unity.h"
#include <stdint.h>

// Unit under test: convert a raw 12-bit ADC reading to millivolts for a 3300 mV reference.
static uint16_t adc_to_mv(uint16_t raw) {
  return (uint16_t)(((uint32_t)raw * 3300u) / 4095u);
}

void setUp(void) {}
void tearDown(void) {}

void test_adc_zero_maps_to_zero_mv(void) {
  TEST_ASSERT_EQUAL_UINT16(0, adc_to_mv(0));
}

void test_adc_full_scale_maps_to_reference(void) {
  TEST_ASSERT_EQUAL_UINT16(3300, adc_to_mv(4095));
}

void test_float_filter_converges(void) {
  float y = 0.0f;
  for (int i = 0; i < 200; ++i) { y += 0.1f * (1.0f - y); }   // first-order low-pass
  TEST_ASSERT_FLOAT_WITHIN(0.001f, 1.0f, y);
}

int main(void) {
  UNITY_BEGIN();
  RUN_TEST(test_adc_zero_maps_to_zero_mv);
  RUN_TEST(test_adc_full_scale_maps_to_reference);
  RUN_TEST(test_float_filter_converges);
  return UNITY_END();
}
```



```
$ gcc -I unity/src test_scaling.c unity/src/unity.c -o test_scaling && ./test_scaling
test_scaling.c:25:test_adc_zero_maps_to_zero_mv:PASS
test_scaling.c:26:test_adc_full_scale_maps_to_reference:PASS
test_scaling.c:27:test_float_filter_converges:PASS

-----------------------
3 Tests 0 Failures 0 Ignored
OK
```

#### Example: Routing Output on Target

```c
// unity_config.h  (enabled by compiling with -DUNITY_INCLUDE_CONFIG_H)
#include "uart.h"
#define UNITY_OUTPUT_CHAR(c)   uart_putc((char)(c))
#define UNITY_OUTPUT_FLUSH()   uart_flush()
#define UNITY_OUTPUT_START()   uart_init(115200)
#define UNITY_OUTPUT_COMPLETE() uart_flush()
```

**Note:** which output hooks are available, and their exact names, depend on the Unity version. Verify against the `unity_config` documentation of the version you vendor.

### Ceedling

**Ceedling** is a build-and-test orchestrator for C projects. It wraps **Unity** (assertions), **CMock** (automatic mock generation from C header files), and optionally **CException**, and drives your compiler and linker. It is a Ruby application, usually installed as a gem (`gem install ceedling`), configured by a `project.yml` file.

#### What Ceedling Automates

1. **Test discovery:** files matching the test prefix (`test_` by default) are treated as tests.
2. **Dependency inference:** `#include "foo.h"` in a test file tells Ceedling to compile and link `foo.c`. `#include "mock_bar.h"` tells it to generate a mock of `bar.h` with CMock and link that instead of the real `bar.c`.
3. **Runner generation:** a `main()` runner is generated for each test file.
4. **Build and execution:** each test file becomes its own executable, so one failure cannot crash the rest.
5. **Reporting and coverage:** report plugins (console, JUnit/XML/JSON variants) and a `gcov` plugin.

#### Project Layout and Commands



```
my_project/
├── project.yml
├── src/
│   ├── motor_driver.c
│   ├── motor_driver.h
│   └── hw_pwm.h            # hardware abstraction header (no .c needed for tests)
└── test/
    └── test_motor_driver.c
```



```
ceedling new my_project             # scaffold a project
ceedling test:all                   # run every test
ceedling test:motor_driver          # run one test file by name
ceedling module:create[motor_driver]  # generate source/header/test skeletons
ceedling gcov:all                   # coverage run (gcov plugin enabled)
```

**Note:** Ceedling 1.0 reorganized some configuration keys, plugins, and command-line behavior relative to 0.31.x. Validate the keys and plugin names below against the version you install [Unverified].

#### Example: project.yml

```yaml
:project:
  :build_root: build
  :use_test_preprocessor: TRUE     # newer versions use a mode symbol; check your version
  :use_auxiliary_dependencies: TRUE

:paths:
  :test:
    - +:test/**
  :source:
    - src/**
  :include:
    - src/**

:defines:
  :test:
    - TEST

:cmock:
  :mock_prefix: mock_
  :enforce_strict_ordering: TRUE
  :plugins:
    - :ignore
    - :callback

:plugins:
  :enabled:
    - stdout_pretty_tests_report
    - module_generator
    - gcov
```

#### Example: Code and Test with an Auto-Generated Mock

```c
// hw_pwm.h  -- hardware abstraction layer interface (mocked in tests)
#pragma once
#include <stdbool.h>
#include <stdint.h>

void hw_pwm_write(uint8_t channel, uint16_t value);
void hw_pwm_set_direction(uint8_t channel, bool reverse);
```

```c
// motor_driver.h
#pragma once
#include <stdint.h>

typedef enum { MOTOR_OK = 0, MOTOR_ERR_RANGE } motor_status_t;

motor_status_t motor_set_duty(uint8_t channel, int16_t duty_permille);
```

```c
// motor_driver.c
#include "motor_driver.h"
#include "hw_pwm.h"

motor_status_t motor_set_duty(uint8_t channel, int16_t duty_permille) {
  if (duty_permille < -1000 || duty_permille > 1000) {
    return MOTOR_ERR_RANGE;
  }
  const uint16_t magnitude =
      (uint16_t)(duty_permille < 0 ? -duty_permille : duty_permille);
  hw_pwm_set_direction(channel, duty_permille < 0);
  hw_pwm_write(channel, magnitude);
  return MOTOR_OK;
}
```

```c
// test/test_motor_driver.c
#include "unity.h"
#include "motor_driver.h"
#include "mock_hw_pwm.h"        // CMock generates this from hw_pwm.h

void setUp(void) {}
void tearDown(void) {}

void test_motor_set_duty_forward_writes_pwm(void) {
  hw_pwm_set_direction_Expect(0, false);
  hw_pwm_write_Expect(0, 500);
  TEST_ASSERT_EQUAL_INT(MOTOR_OK, motor_set_duty(0, 500));
}

void test_motor_set_duty_reverse_sets_direction(void) {
  hw_pwm_set_direction_Expect(1, true);
  hw_pwm_write_Expect(1, 300);
  TEST_ASSERT_EQUAL_INT(MOTOR_OK, motor_set_duty(1, -300));
}

void test_motor_set_duty_rejects_out_of_range(void) {
  // No Expect calls: any hardware access would fail the test.
  TEST_ASSERT_EQUAL_INT(MOTOR_ERR_RANGE, motor_set_duty(0, 1001));
}
```

**Output** (illustrative)



```
$ ceedling test:motor_driver
Test 'test_motor_driver.c'
---------------------------
Generating runner for test_motor_driver.c...
Compiling test_motor_driver.c...
Linking test_motor_driver.out...
Running test_motor_driver.out...

--------------------
OVERALL TEST SUMMARY
--------------------
TESTED:  3
PASSED:  3
FAILED:  0
IGNORED: 0
```

#### CMock Naming Conventions (generated per mocked function)

| Generated function | Purpose |
| --- | --- |
| `fn_Expect(args...)` | Expect one call with these arguments (void function) |
| `fn_ExpectAndReturn(args..., retval)` | Expect a call and return a value |
| `fn_IgnoreAndReturn(retval)` | Allow any number of calls (needs the `:ignore` plugin) |
| `fn_StubWithCallback(cb)` | Route calls to a custom function (needs the `:callback` plugin) |

Unmet or unexpected calls cause test failure when the test completes.

### Robot Framework

**Robot Framework** is a generic, keyword-driven automation framework for acceptance testing and robotic process automation. Test cases are written in a tabular, human-readable syntax (`.robot` files) as sequences of **keywords**. Keywords are provided by libraries written in Python (or Java), or composed from other keywords in the same file. It is well suited to system-level and HIL scenarios where tests should read like requirements.

**Terminology note:** "Robot Framework" is a test automation tool, not a framework for building robots.

#### File Structure

A `.robot` file is divided into sections:

- `*** Settings ***`: documentation, imported libraries/resources, setup/teardown, tags.
- `*** Variables ***`: scalar `${x}`, list `@{x}`, and dictionary `&{x}` variables.
- `*** Test Cases ***`: each test is a sequence of keyword calls.
- `*** Keywords ***`: user-defined keywords.

#### Example: A Custom Python Library

```python
# ConveyorLibrary.py
from robot.api.deco import keyword, library


class _SimulatedConveyor:
    """Stand-in for a real controller connection (SIL / development use)."""
    def __init__(self):
        self.speed = 0
        self.estopped = False

    def set_speed(self, mm_s):
        if self.estopped:
            raise RuntimeError("Emergency stop active")
        self.speed = mm_s

    def estop(self):
        self.estopped = True
        self.speed = 0

    def reset(self):
        self.estopped = False
        self.speed = 0


@library(scope="SUITE", auto_keywords=False)
class ConveyorLibrary:
    def __init__(self, port: str = "SIM"):
        self.port = port
        self._ctrl = None

    @keyword
    def connect_to_controller(self):
        # A real implementation would open `self.port` here (for example, with pyserial).
        self._ctrl = _SimulatedConveyor()

    @keyword
    def disconnect_from_controller(self):
        self._ctrl = None

    @keyword
    def reset_controller_state(self):
        self._ctrl.reset()

    @keyword
    def start_conveyor(self, speed_mm_s: int):
        self._ctrl.set_speed(speed_mm_s)

    @keyword
    def trigger_emergency_stop(self):
        self._ctrl.estop()

    @keyword
    def conveyor_speed_should_be(self, expected: int, tolerance: int = 0):
        actual = self._ctrl.speed
        if abs(actual - expected) > tolerance:
            raise AssertionError(
                f"Speed {actual} mm/s not within {tolerance} of {expected} mm/s")
```

#### Example: The Test Suite

```robot
*** Settings ***
Documentation     Acceptance tests for the conveyor controller.
Library           ConveyorLibrary.py    port=${PORT}
Suite Setup       Connect To Controller
Suite Teardown    Disconnect From Controller
Test Setup        Reset Controller State
Force Tags        acceptance

*** Variables ***
${PORT}           SIM

*** Test Cases ***
Conveyor Starts At Requested Speed
    [Documentation]    The controller reaches the commanded speed.
    [Tags]    smoke
    Start Conveyor    speed_mm_s=250
    Wait Until Keyword Succeeds    5s    200ms
    ...    Conveyor Speed Should Be    250    tolerance=5

Emergency Stop Halts Motion
    [Tags]    safety
    Start Conveyor    speed_mm_s=250
    Trigger Emergency Stop
    Conveyor Speed Should Be    0

Start Is Refused While Emergency Stop Is Active
    [Tags]    safety
    Trigger Emergency Stop
    Run Keyword And Expect Error    *Emergency stop active*
    ...    Start Conveyor    speed_mm_s=100

Speed Commands Are Applied
    [Template]    Start And Verify Speed
    100
    250
    500

*** Keywords ***
Start And Verify Speed
    [Arguments]    ${speed}
    Start Conveyor    speed_mm_s=${speed}
    Conveyor Speed Should Be    ${speed}
```

#### Running and Reporting



```
robot --outputdir results tests/
robot --outputdir results --include smoke tests/
robot --outputdir results --variable PORT:/dev/ttyUSB0 --exclude hil tests/
robot --outputdir results --xunit xunit.xml tests/    # JUnit-style XML for CI
```

**Output** (illustrative)



```
==============================================================================
Conveyor :: Acceptance tests for the conveyor controller.
==============================================================================
Conveyor Starts At Requested Speed                                    | PASS |
Emergency Stop Halts Motion                                           | PASS |
Start Is Refused While Emergency Stop Is Active                       | PASS |
Speed Commands Are Applied                                            | PASS |
------------------------------------------------------------------------------
Conveyor :: Acceptance tests for the conveyor controller.             | PASS |
4 tests, 4 passed, 0 failed
==============================================================================
Output:  results/output.xml
Log:     results/log.html
Report:  results/report.html
```

- `output.xml` is the machine-readable result. `log.html` is the detailed execution log. `report.html` is the high-level summary.
- The `rebot` tool merges or post-processes `output.xml` files, for example to combine results from several rigs.

#### Common Libraries (verify availability and maintenance status for your version)

- **Standard:** `BuiltIn`, `Collections`, `String`, `OperatingSystem`, `Process`, `DateTime`.
- **External:** `SeleniumLibrary`/`Browser` (web UIs), `RequestsLibrary` (HTTP APIs), `SSHLibrary`, serial-port libraries, and custom Python libraries such as the one above for lab equipment and robot controllers.

### Cross-Cutting Practices

#### Continuous Integration Outputs

| Framework | Machine-readable report | Command or mechanism |
| --- | --- | --- |
| GoogleTest | XML (JUnit-like) | `./tests --gtest_output=xml:report.xml` |
| Catch2 | JUnit/XML | `./tests -r junit -o report.xml` |
| pytest | JUnit XML | `pytest --junitxml=report.xml` |
| Unity | Text, parsed by tooling | Ceedling report plugins produce structured formats |
| Ceedling | XML/JSON/JUnit via plugins | Plugin names vary by version [Unverified] |
| Robot Framework | `output.xml` + xUnit | `robot --xunit xunit.xml` |

CMake projects can wrap GoogleTest and Catch2 executables with `ctest` (`gtest_discover_tests`, `catch_discover_tests`) so that one command runs everything: `ctest --output-on-failure`.

#### Coverage and Sanitizers

- **C/C++:** compile with `--coverage` and process with `gcov`/`lcov`/`gcovr`. Add `-fsanitize=address,undefined` in a separate CI job to catch memory errors and undefined behavior in unit tests.
- **Python:** `pytest-cov` or `coverage run -m pytest`.
- Coverage numbers show what code ran, not whether the assertions are meaningful.

#### Designing Testable Robotics and Embedded Code

- **Introduce seams:** hide hardware, time, and I/O behind interfaces (C++ abstract classes), function-pointer tables, or header-level abstractions (C, as in `hw_pwm.h`), so test doubles can be substituted.
- **Inject the clock:** pass `dt` or a clock object rather than reading wall time, as the `PidController` examples do. This removes sleeps and flakiness.
- **Separate logic from I/O:** pure control and state-machine logic can be tested on a host at high speed. Thin hardware wrappers can then be tested on target or in HIL.
- **Fix random seeds:** seed any simulation noise so failures are reproducible.

#### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Exact floating-point equality | Spurious failures across compilers/platforms | Use tolerance-based assertions |
| `sleep()`-based synchronization | Slow, flaky tests | Poll with timeouts (`Wait Until Keyword Succeeds`, `pytest-timeout`), inject clocks |
| Tests depending on execution order | Failures under shuffle/parallel runs | Isolate state in fixtures; use `--gtest_shuffle`, `pytest-xdist` |
| Over-mocking | Tests pass while real integration is broken | Keep a layer of integration/HIL tests |
| Fatal assertions leaving resources uncleaned | Leaks affecting later tests | Use fixtures/RAII/`yield` teardown |
| Mixing host-only and target-only code | Tests that cannot run in CI | Isolate target-specific code behind interfaces |

**Note:** specific flag names, default tolerances, minimum language standards, and plugin names are version-dependent. Behavior may vary by release and platform, so pin framework versions and consult the matching documentation.

**Conclusion**

Each framework occupies a distinct niche. GoogleTest and Catch2 cover C++ logic, with GoogleTest bringing integrated mocking and Catch2 bringing section-based isolation and expressive matchers. pytest covers Python code and also orchestrates larger system and HIL scenarios. Unity and Ceedling (with CMock) bring the same unit-testing discipline to resource-constrained C firmware. Robot Framework sits at the top of the pyramid and expresses acceptance behavior as readable keyword scenarios. A mature robotics or automation project typically combines several of them: fast host-based unit tests at the base, fakes-based integration tests in the middle, and a small number of acceptance and HIL tests at the top, all reporting to a common CI pipeline.

**References** (consult for current, version-specific behavior)

- GoogleTest: https://google.github.io/googletest/
- Catch2: https://github.com/catchorg/Catch2 (docs in the repository's `docs/` directory)
- pytest: https://docs.pytest.org/
- Unity: https://github.com/ThrowTheSwitch/Unity
- CMock: https://github.com/ThrowTheSwitch/CMock
- Ceedling: https://github.com/ThrowTheSwitch/Ceedling
- Robot Framework: https://robotframework.org/ and https://docs.robotframework.org/

**Related Topics**

- Test doubles in depth: stubs, fakes, mocks, spies, and dependency injection patterns for C and C++
- Test-driven development (TDD) workflows for embedded firmware
- Property-based testing (Hypothesis, RapidCheck)
- Hardware-in-the-loop and software-in-the-loop test architectures
- Simulation-based testing (Gazebo, Renode, QEMU) in CI
- ROS 2 testing (`ament_cmake_gtest`, `launch_testing`, `colcon test`)
- Code coverage tooling and mutation testing
- CI/CD pipelines for embedded and robotics projects
- Static analysis and sanitizers alongside automated tests
- Fuzz testing for protocol parsers and drivers
## Unit Testing Practices


**Unit testing** is the practice of verifying small, well-defined pieces of software (functions, classes, or modules) automatically, in isolation, and in a way that gives fast and precise feedback. It forms the base layer of most automated testing strategies. In robotics and automation, unit tests are the main tool for validating the deterministic logic that sits between sensors and actuators: coordinate transforms, controllers, state machines, parsers, and safety rules. This works because that logic can be separated from hardware, middleware, and wall-clock time.

---

### Terminology Refresher

- **Unit under test (UUT)**: the code a test exercises. It is also called the system under test (SUT).
- **Test Pyramid**: a heuristic model in which many fast, isolated unit tests form the base, fewer integration tests form the middle, and a small number of end-to-end tests form the top.
- **Test double**: a stand-in for a real dependency. The kinds are dummy, stub, fake, spy, and mock (defined below).
- **Seam**: a place in the code where behavior can be substituted without editing the code itself (for example, a constructor parameter).
- **Dependency injection (DI)**: supplying a component's collaborators from the outside rather than constructing them internally.
- **Fixture**: reusable setup (and teardown) that prepares a known state for tests.
- **Flaky test**: a test that passes and fails non-deterministically with no code change.
- **Regression**: previously working behavior that breaks after a change.
- **Hardware abstraction layer (HAL)**: an interface that hides device specifics so that real or simulated hardware can be swapped in.

---

### Goals of Unit Testing

1. **Fast feedback**: failures appear within seconds of a change, close to where the defect was introduced.
2. **Defect localization**: a failing unit test points at a small region of code.
3. **Executable specification**: test names and assertions document intended behavior, including edge cases.
4. **Refactoring safety net**: tests that assert observable behavior allow internal restructuring with confidence.
5. **Design pressure**: code that is hard to unit test (hidden dependencies, global state, mixed concerns) usually has design problems.
6. **Safe exploration of dangerous cases**: conditions that are risky on real hardware (sensor dropout, saturation, NaN input) can be exercised safely in software.

**Key Points**

- Unit tests verify logic, not wiring. Wiring bugs are the domain of integration tests.
- A passing unit test suite shows the tested behaviors work as specified. It does not prove the absence of defects.
- The value of a test comes from the behavior it protects, not from its existence or from a coverage number.

---

### What Counts as a "Unit"

There is no universal definition. Two schools of thought are common:

| Approach | Meaning of "unit" | Collaborators | Typical Verification |
| --- | --- | --- | --- |
| Solitary (London / mockist style) | One class or function | Replaced with test doubles | Often interaction (behavior) verification |
| Sociable (Chicago / classical style) | A cohesive group of closely related objects | Real objects used where cheap and deterministic | Mostly state verification |

A pragmatic rule is to use the real collaborator when it is fast, deterministic, and free of external side effects (a math helper, a data class). Replace it when it involves I/O, time, randomness, hardware, the network, or heavy computation.

---

### Properties of a Good Unit Test (FIRST)

| Property | Meaning | Robotics Illustration |
| --- | --- | --- |
| **F**ast | Runs in milliseconds, so it can run constantly | No `sleep`, no simulator startup |
| **I**solated / Independent | Does not depend on other tests or on shared mutable state | Each test builds its own controller instance |
| **R**epeatable | Same result in any environment, any order, any time | Injected clock, seeded random numbers, no live sensors |
| **S**elf-validating | Pass/fail is decided by assertions, not by reading logs | No "look at the printed pose" |
| **T**imely | Written close to the code, ideally just before or alongside it | Test added in the same commit as the new safety rule |

[Inference] A commonly cited target is that a single unit test should finish in a few milliseconds and the whole unit suite in seconds to low minutes. No standard threshold exists, and the right number depends on team tolerance.

---

### Anatomy of a Unit Test

#### Arrange-Act-Assert (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 270" width="640" height="270" role="img">
<title>Unit Test Anatomy (svg_diagram)</title>
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#888888">Unit Test Anatomy (svg_diagram)</text>
<rect x="20" y="50" width="170" height="140" rx="10" fill="#b5dcb5" stroke="#555555" stroke-width="1.5" />
<text x="105" y="78" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">1. Arrange</text>
<text x="105" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Build the unit under test</text>
<text x="105" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Inject fakes and stubs</text>
<text x="105" y="148" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Prepare inputs and state</text>
<rect x="235" y="50" width="170" height="140" rx="10" fill="#f9dc9b" stroke="#555555" stroke-width="1.5" />
<text x="320" y="78" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">2. Act</text>
<text x="320" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Invoke ONE behavior</text>
<text x="320" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Capture return value</text>
<text x="320" y="148" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">or observable effect</text>
<rect x="450" y="50" width="170" height="140" rx="10" fill="#9fc9f0" stroke="#555555" stroke-width="1.5" />
<text x="535" y="78" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">3. Assert</text>
<text x="535" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Check the outcome</text>
<text x="535" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">(value, state, exception)</text>
<text x="535" y="148" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Verify key interactions</text>
<line x1="192" y1="120" x2="232" y2="120" stroke="#888888" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="407" y1="120" x2="447" y2="120" stroke="#888888" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="320" y="228" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#888888">Teardown (optional): release resources; fixtures usually handle this automatically</text>
<text x="320" y="250" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#888888">One reason to fail per test</text>
</svg>

The same structure appears under other names: **Given-When-Then** (behavior-driven development vocabulary) and the **four-phase test** (setup, exercise, verify, teardown).

#### Core Rules of Test Structure

- **One behavior per test.** A test may contain several assertions if they describe the same behavior, but it should fail for one logical reason.
- **No conditional logic in tests.** `if`, `for`, and `try` blocks inside a test make the test itself something that needs testing. Use parametrization instead of loops.
- **Assert on observable behavior** (return values, resulting state, emitted outputs) rather than private implementation details.
- **Make the expected value an independent literal** rather than recomputing it with the same formula as the production code. A test that mirrors the implementation is tautological and passes even when the formula is wrong.
- **Keep tests short and readable** without requiring the reader to open helper files to understand the scenario.

---

### Naming and Organization

#### Naming

Good names describe the scenario and the expected outcome so that a failure report is self-explanatory.

| Style | Example |
| --- | --- |
| `test_<unit>_<scenario>_<expected>` | `test_limiter_request_above_max_is_clamped` |
| Behavior sentence | `test_expires_after_timeout_without_feed` |
| GoogleTest `TEST(Suite, Behavior)` | `TEST(JointLimits, RejectsNaNPosition)` |

#### Layout

```plaintext
project/
├── src/
│   ├── geometry.py
│   └── watchdog.py
├── tests/
│   ├── unit/
│   │   ├── test_geometry.py
│   │   └── test_watchdog.py
│   ├── integration/
│   └── conftest.py          # shared fixtures
└── pyproject.toml
```

Mirroring the source tree in the test tree makes tests easy to find. Separating `unit/` from slower categories lets CI run the cheap tests first.

---

### Test Doubles and Isolation

#### Types of Test Doubles

| Double | Purpose | Example |
| --- | --- | --- |
| **Dummy** | Fills a parameter that is never actually used | `None` or an empty logger passed to satisfy a signature |
| **Stub** | Returns canned answers to control inputs | A range sensor stub that always returns `0.30` |
| **Fake** | Working but simplified implementation, usually with state | An in-memory motor model with first-order dynamics |
| **Spy** | A real or fake object that records how it was called | Records every velocity command sent |
| **Mock** | Pre-programmed with expectations about calls, and fails if they are not met | Expects `set_velocity(1.5)` exactly once |

#### Choosing a Double

```mermaid
flowchart TD
    A["Dependency of the unit under test"] --> B{"Pure, fast and deterministic?"}
    B -- Yes --> C["Use the real object"]
    B -- No --> D{"Does the test only need to control what it returns?"}
    D -- Yes --> E["Stub"]
    D -- No --> F{"Does the test need realistic stateful behavior?"}
    F -- Yes --> G["Fake"]
    F -- No --> H{"Is the call itself the requirement?"}
    H -- Yes --> I["Mock or spy"]
    H -- No --> J["Dummy"]
```

#### State Verification vs Behavior Verification

- **State verification**: act, then inspect the result or the resulting state. It is more robust to refactoring because it is indifferent to how the result was reached.
- **Behavior verification**: act, then check that specific calls were made. It is appropriate when the interaction is the requirement (for example, "a clamped command must reach the driver" or "an emergency stop must call `disable()`"). Overuse couples tests to implementation and makes them fragile.

#### Seams and Dependency Injection

| Technique | Description | Typical Use |
| --- | --- | --- |
| Constructor injection | Collaborators passed to `__init__` or the constructor | Drivers, clients, clocks |
| Parameter injection | Dependency passed to the function | Small functions needing a clock or random source |
| Function/callable injection | Pass a callable (for example `time.monotonic`) | Time sources, factories |
| Interface / abstract base | Production and test implementations of one contract | Hardware abstraction layers |
| Monkeypatching | Replace attributes at runtime in the test | Legacy code without seams (use sparingly) |

Constructor and callable injection are generally preferred because they make dependencies explicit in the code rather than hidden in the test setup.

---

### Practical Examples

#### Pure Function with Parametrization

**Example**

```python
# geometry.py
import math


def wrap_angle(theta: float) -> float:
    """Wrap an angle in radians into the range [-pi, pi].

    The upper boundary +pi maps to -pi. NaN input yields NaN.
    """
    return (theta + math.pi) % (2.0 * math.pi) - math.pi
```

```python
# tests/unit/test_geometry.py
import math

import pytest

from geometry import wrap_angle


@pytest.mark.parametrize(
    ("theta", "expected"),
    [
        pytest.param(0.0, 0.0, id="zero"),
        pytest.param(math.pi / 2, math.pi / 2, id="already-in-range"),
        pytest.param(3 * math.pi / 2, -math.pi / 2, id="wraps-down"),
        pytest.param(-3 * math.pi / 2, math.pi / 2, id="wraps-up"),
        pytest.param(2 * math.pi, 0.0, id="full-turn"),
        pytest.param(math.pi, -math.pi, id="upper-boundary-maps-to-lower"),
        pytest.param(100 * math.pi + 0.1, 0.1, id="many-turns"),
    ],
)
def test_wrap_angle_returns_equivalent_angle_in_range(theta, expected):
    assert wrap_angle(theta) == pytest.approx(expected, abs=1e-9)


def test_wrap_angle_propagates_nan():
    assert math.isnan(wrap_angle(float("nan")))
```

**Output** (illustrative)



```
tests/unit/test_geometry.py ........                           [100%]
8 passed in 0.03s
```

Each parameter set receives its own test ID, so a failure reads `test_wrap_angle_returns_equivalent_angle_in_range[wraps-down]`. The expected values are written as independent literals (not recomputed with the same modulo formula).

#### Fixtures and an Injected Clock

Time is one of the most common sources of non-determinism. Injecting a clock makes timing logic testable without sleeping.

**Example**

```python
# watchdog.py
from typing import Callable


class CommandWatchdog:
    """Reports expiry when no command has been fed within timeout_s."""

    def __init__(self, timeout_s: float, clock: Callable[[], float]):
        if timeout_s <= 0:
            raise ValueError("timeout_s must be positive")
        self._timeout_s = timeout_s
        self._clock = clock
        self._last_feed = clock()

    def feed(self) -> None:
        self._last_feed = self._clock()

    @property
    def expired(self) -> bool:
        return (self._clock() - self._last_feed) > self._timeout_s
```

```python
# tests/unit/test_watchdog.py
import pytest

from watchdog import CommandWatchdog


class FakeClock:
    def __init__(self, start: float = 0.0):
        self.now = start

    def __call__(self) -> float:
        return self.now

    def advance(self, dt: float) -> None:
        self.now += dt


@pytest.fixture
def clock():
    return FakeClock()


@pytest.fixture
def watchdog(clock):
    return CommandWatchdog(timeout_s=0.5, clock=clock)


def test_not_expired_immediately_after_creation(watchdog):
    assert not watchdog.expired


def test_not_expired_exactly_at_timeout(watchdog, clock):
    clock.advance(0.5)
    assert not watchdog.expired


def test_expired_just_after_timeout(watchdog, clock):
    clock.advance(0.5)
    clock.advance(0.001)
    assert watchdog.expired


def test_feed_restarts_the_timeout_window(watchdog, clock):
    clock.advance(0.4)
    watchdog.feed()
    clock.advance(0.4)
    assert not watchdog.expired


@pytest.mark.parametrize("bad_timeout", [0.0, -1.0])
def test_rejects_non_positive_timeout(bad_timeout, clock):
    with pytest.raises(ValueError, match="positive"):
        CommandWatchdog(timeout_s=bad_timeout, clock=clock)
```

In production, the same class is constructed with `CommandWatchdog(0.5, time.monotonic)`. The tests run instantly, cover the exact boundary, and never depend on real elapsed time. The value `0.5` is exactly representable in binary floating point, which keeps the boundary test deterministic.

#### Spies, Mocks, and Autospec

**Example**

```python
# motor_driver.py
class MotorDriver:
    """Interface to a motor controller (real and simulated drivers implement it)."""

    def set_velocity(self, value: float) -> None:
        raise NotImplementedError
```

```python
# velocity_limiter.py
class VelocityLimiter:
    def __init__(self, driver, max_speed: float):
        if max_speed <= 0:
            raise ValueError("max_speed must be positive")
        self._driver = driver
        self._max_speed = max_speed

    def command(self, speed: float) -> float:
        limited = max(-self._max_speed, min(self._max_speed, speed))
        self._driver.set_velocity(limited)
        return limited
```

```python
# tests/unit/test_velocity_limiter.py
from unittest.mock import create_autospec

import pytest

from motor_driver import MotorDriver
from velocity_limiter import VelocityLimiter


@pytest.fixture
def driver():
    # autospec restricts the mock to the real interface:
    # a typo such as driver.set_veloctiy(...) raises AttributeError.
    return create_autospec(MotorDriver, instance=True)


@pytest.mark.parametrize(
    ("requested", "expected_sent"),
    [(0.5, 0.5), (1.5, 1.5), (4.0, 1.5), (-4.0, -1.5)],
)
def test_driver_receives_clamped_velocity(driver, requested, expected_sent):
    limiter = VelocityLimiter(driver, max_speed=1.5)

    limiter.command(requested)

    driver.set_velocity.assert_called_once_with(expected_sent)
```

Behavior verification is justified here because "the clamped value must reach the driver" is the requirement. Compare it with a spy-style fake that records commands in a list: when the assertion is about what was sent rather than how it was called, either works, and the fake is often easier to reuse across many tests.

#### Property-Based Testing

Example-based tests check chosen inputs. **Property-based tests** state an invariant and let a library generate many inputs, including awkward ones. The sketch below uses the third-party Hypothesis library (`pip install hypothesis`).

**Example**

```python
# tests/unit/test_geometry_properties.py
import math

import pytest
from hypothesis import given, strategies as st

from geometry import wrap_angle


@given(st.floats(min_value=-1e6, max_value=1e6, allow_nan=False, allow_infinity=False))
def test_wrapped_angle_is_in_range_and_preserves_direction(theta):
    wrapped = wrap_angle(theta)
    assert -math.pi <= wrapped <= math.pi
    assert math.cos(wrapped) == pytest.approx(math.cos(theta), abs=1e-6)
    assert math.sin(wrapped) == pytest.approx(math.sin(theta), abs=1e-6)
```

The invariant is that wrapping changes the representation, not the direction the angle points. When Hypothesis finds a failing input, it shrinks it to a minimal counterexample and can replay it later.

#### C++ with GoogleTest

**Example**

```cpp
// include/joint_limits.hpp
#pragma once

struct JointLimits {
  double min_position;
  double max_position;
  double max_velocity;
};

// Returns true only when both position and velocity are within limits.
// NaN inputs compare false and are therefore rejected (fail-safe).
inline bool within_limits(const JointLimits& l, double position, double velocity) {
  return position >= l.min_position && position <= l.max_position &&
         velocity >= -l.max_velocity && velocity <= l.max_velocity;
}
```

```cpp
// test/joint_limits_test.cpp
#include <gtest/gtest.h>

#include <limits>

#include "joint_limits.hpp"

class JointLimitsTest : public ::testing::Test {
 protected:
  JointLimits limits{-1.0, 1.0, 2.0};
};

TEST_F(JointLimitsTest, AcceptsStateInsideLimits) {
  EXPECT_TRUE(within_limits(limits, 0.0, 0.0));
}

TEST_F(JointLimitsTest, AcceptsPositionExactlyOnBoundaries) {
  EXPECT_TRUE(within_limits(limits, 1.0, 0.0));
  EXPECT_TRUE(within_limits(limits, -1.0, 0.0));
}

TEST_F(JointLimitsTest, RejectsPositionJustBeyondUpperLimit) {
  EXPECT_FALSE(within_limits(limits, 1.0001, 0.0));
}

TEST_F(JointLimitsTest, RejectsExcessVelocityInEitherDirection) {
  EXPECT_FALSE(within_limits(limits, 0.0, 2.5));
  EXPECT_FALSE(within_limits(limits, 0.0, -2.5));
}

TEST_F(JointLimitsTest, RejectsNaNInputs) {
  const double nan = std::numeric_limits<double>::quiet_NaN();
  EXPECT_FALSE(within_limits(limits, nan, 0.0));
  EXPECT_FALSE(within_limits(limits, 0.0, nan));
}

TEST(FloatingPoint, UsesToleranceForComputedValues) {
  EXPECT_NEAR(0.1 + 0.2, 0.3, 1e-12);  // never EXPECT_EQ on computed doubles
}
```

```cmake
# CMakeLists.txt (excerpt)
find_package(GTest REQUIRED)
enable_testing()

add_executable(joint_limits_test test/joint_limits_test.cpp)
target_include_directories(joint_limits_test PRIVATE include)
target_link_libraries(joint_limits_test GTest::gtest_main)

include(GoogleTest)
gtest_discover_tests(joint_limits_test)
```

In ROS 2 packages, the equivalent registration is typically `ament_add_gtest` from `ament_cmake_gtest`, run through `colcon test`. Exact package names and macros may vary by distribution.

---

### Numerical and Floating-Point Assertions

Floating-point arithmetic is approximate, so exact equality on computed values is unreliable.

**Tolerance model.** `pytest.approx` accepts a value when:

$$|a - e| \le \max\left(\text{rel} \cdot |e|,\ \text{abs}\right)$$

where $e$ is the expected value. The defaults are $\text{rel} = 10^{-6}$ and $\text{abs} = 10^{-12}$. When only `abs` is specified, the relative tolerance is disabled (per the pytest documentation, which may vary by version). A relative tolerance alone can never pass a comparison against an expected value of exactly zero, so zero-valued expectations need an explicit `abs`.

Guidelines:

- Choose tolerances from the physical or numerical meaning of the quantity (for example, "1 mm" or "0.01 degrees"), not by trial until the test passes.
- Compare rotations in a representation-independent way. Unit quaternions $q$ and $-q$ describe the same rotation (the double cover), so compare using $|\langle q_1, q_2 \rangle| \ge 1 - \varepsilon$ rather than component-wise equality.
- Use round-trip checks for transforms and kinematics, for example $\lVert \mathrm{FK}(\mathrm{IK}(\mathbf{x})) - \mathbf{x} \rVert \le \varepsilon$. These validate consistency but not correctness against ground truth, so pair them with a few hand-computed golden cases.
- Test NaN and infinity handling explicitly for any safety-relevant computation.
- Make units explicit in names (`speed_mps`, `angle_rad`) or in types, and add a test for each unit conversion.

---

### Designing Test Cases

| Technique | Idea | Example |
| --- | --- | --- |
| **Equivalence partitioning** | Divide inputs into classes expected to behave alike and test one or two per class | Valid speed, speed above max, speed below min |
| **Boundary value analysis** | Test at and next to each boundary, where off-by-one and comparison errors cluster | Position at $-1.0$, just inside, just outside |
| **Error and exceptional paths** | Verify rejection of invalid input and failure modes | Negative timeout, malformed message, NaN |
| **State-transition testing** | Cover each legal transition and attempted illegal transitions | `IDLE → RUNNING → FAULT`, plus `FAULT → RUNNING` rejected |
| **Golden/known-answer vectors** | Compare against externally verified results | CRC of a reference frame, a published kinematics table |
| **Property/invariant testing** | Assert rules that hold for all inputs | Wrapped angle preserves direction |
| **Regression tests** | Reproduce every fixed bug as a failing test first | Field-reported dropout handling |

For a closed range $[a, b]$, a standard boundary set is $\{a-\delta,\ a,\ a+\delta,\ b-\delta,\ b,\ b+\delta\}$ for a small step $\delta$ suited to the data type.

---

### Test-Driven Development (TDD)

**TDD** is a workflow in which a failing test is written before the production code that satisfies it.

```mermaid
flowchart LR
    R["Red: write a failing test"] --> G["Green: write the minimal code to pass"]
    G --> F["Refactor: improve design with tests still green"]
    F --> R
```

- **Red**: the failing test proves the test can fail and defines the next small behavior.
- **Green**: write only enough code to pass. Resist designing ahead.
- **Refactor**: clean up production and test code while the suite stays green.

TDD is not mandatory for effective unit testing. Many teams write tests immediately after code. It is especially useful for well-specified logic (parsers, state machines, safety rules) and for bug fixes, where the failing reproduction test becomes a permanent regression guard.

---

### Coverage and Mutation Testing

**Coverage** measures how much code the tests execute, not how well they check it.

$$\text{line coverage} = \frac{\text{executed lines}}{\text{executable lines}} \times 100\%$$



$$\text{branch coverage} = \frac{\text{executed branches}}{\text{total branches}} \times 100\%$$

A test that calls a function and asserts nothing yields full coverage and zero protection.

**Mutation testing** deliberately injects small faults (flip `<` to `<=`, change `+` to `-`) and checks whether the tests fail. A mutant that makes a test fail is "killed".

$$\text{mutation score} = \frac{\text{killed mutants}}{\text{total mutants} - \text{equivalent mutants}} \times 100\%$$

where equivalent mutants are changes that do not alter behavior. Mutation testing is more expensive to run, so it is typically applied to critical modules (safety logic, controllers) rather than to the whole codebase. Python tools such as mutmut exist for this purpose, and C++ equivalents exist as well. Tool availability and quality may vary.

**Key Points**

- Use coverage reports to find untested code, not to certify quality.
- Prefer branch coverage over line coverage where the tooling supports it.
- [Inference] Teams often set a coverage floor (for example 70-90% on new code) as a guard rail. The best number depends on risk and codebase and has no universal justification.
- Never write tests only to raise a metric.

---

### Test Smells and Anti-Patterns

| Smell | Description | Remedy |
| --- | --- | --- |
| **Assertion roulette** | Many unexplained assertions, so a failure is hard to interpret | Split tests; add assertion messages or descriptive names |
| **Tautological test** | Expected value computed with the same logic as the code | Use independent literals or golden values |
| **Over-mocking** | Everything is mocked, so the test verifies the mocks | Use real collaborators or fakes where cheap |
| **Over-specified interactions** | Tests assert exact call sequences that are not requirements | Verify state or only the essential calls |
| **Mystery guest** | Test depends on an external file or environment not visible in the test | Create data inline or via explicit fixtures (`tmp_path`) |
| **Order dependence** | Tests pass only when run in a certain order | Reset state per test; randomize order in CI |
| **Sleeping test** | Uses fixed `sleep` for synchronization | Inject a clock or poll with a deadline |
| **Conditional logic** | Loops or branches inside the test | Parametrize; split cases |
| **Giant test** | Many behaviors in one function | Split into focused tests |
| **Testing private internals** | Tests break on every refactor | Test through the public interface |
| **Skipped/commented-out tests** | Silent loss of protection | Fix, delete with reason, or track with an issue |
| **Excessive setup** | Dozens of lines to build the UUT | Indicates a design problem; simplify dependencies or add builders |

---

### Robotics-Specific Considerations

#### What to Unit Test

| Area | Typical Tests |
| --- | --- |
| Coordinate transforms | Identity, known rotations, inverse composition ($T \cdot T^{-1} \approx I$), frame chaining |
| Kinematics | Known poses, FK/IK round trip, joint-limit rejection, singular configurations |
| Controllers (PID etc.) | Proportional/integral/derivative terms individually, output saturation, anti-windup, invalid `dt` |
| Filters and estimators | Known input sequences with expected outputs, convergence on constant input, covariance stays symmetric |
| State machines | Every legal transition, rejected illegal transitions, behavior on fault |
| Safety predicates | Limit checks, fail-safe on NaN or missing data, timeout/watchdog logic |
| Message parsing and encoding | Valid frames, truncated frames, bad checksums, byte-order, golden vectors |
| Unit conversions | Degrees/radians, ticks/meters, with explicit round trips |
| Planning utilities | Path smoothing, collision predicates on tiny known maps |

#### Making Robot Code Testable

- **Separate pure logic from I/O.** Put algorithms in plain functions or classes with no dependency on ROS nodes, sockets, or device handles. The thin node or driver wrapper then needs only a few integration tests.
- **Call callbacks directly.** In a unit test, a message callback is just a function. Construct the message, call the handler, and assert on the result without starting middleware.
- **Inject time.** Pass a clock into anything with timeouts, rates, or dwell times. A fake clock removes both real delays and timing flakiness.
- **Seed randomness.** Pass a random generator (or seed) so that sampling-based algorithms and noise models are reproducible.
- **Hide hardware behind interfaces.** Real, simulated, and fake drivers implement one contract, and unit tests use the fake.
- **Avoid threads in unit tests.** Where concurrency is part of the design, extract the logic into a synchronous core that is tested directly, and test the threading wrapper separately at a higher level.
- **Prefer fail-safe defaults.** Write a test showing that missing, stale, or NaN data results in a stop or rejection, not in a last-known-good command.

#### Where Unit Tests Stop

Unit tests cannot reveal middleware quality-of-service mismatches, driver timing, real sensor noise, contact physics, or multi-node race conditions. These require integration, simulation, and hardware-level tests. A strong unit suite narrows the search space so those slower tests only need to find what unit tests cannot.

---

### Tooling and Automation

#### pytest Configuration

```toml
# pyproject.toml (excerpt)
[tool.pytest.ini_options]
testpaths = ["tests"]
addopts = "-ra --strict-markers"
markers = [
    "slow: tests that take noticeably longer than typical unit tests",
]
```

Useful commands (the plugins `pytest-cov`, `pytest-xdist`, and `pytest-randomly` are separate installs):

```bash
pytest tests/unit -q                                   # quick run
pytest -k "watchdog and not expired"                   # select by name expression
pytest --cov=src --cov-branch --cov-report=term-missing  # coverage with missing lines
pytest -n auto                                         # parallel execution (xdist)
pytest -p randomly                                     # randomized order exposes order dependence
```

#### CI Workflow Sketch

```yaml
name: unit-tests
on: [push, pull_request]

jobs:
  unit:
    runs-on: ubuntu-22.04
    strategy:
      matrix:
        python-version: ["3.10", "3.12"]
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: ${{ matrix.python-version }}
      - run: pip install pytest pytest-cov hypothesis
      - run: pytest tests/unit --cov=src --cov-branch --cov-report=term-missing --cov-fail-under=80
```

For C++ code, run unit tests under AddressSanitizer and UndefinedBehaviorSanitizer in at least one CI job (compiler flags such as `-fsanitize=address,undefined`). Memory errors and undefined behavior often pass silently in ordinary runs. Adjust versions, thresholds, and runners to your environment.

---

### Best Practices Checklist

- Write tests that fail for one reason and say why in their names.
- Test behavior through the public interface, not private implementation.
- Keep unit tests free of I/O, wall-clock time, randomness, network, and hardware.
- Inject dependencies (clock, drivers, random sources) so seams exist by design.
- Use fakes for stateful devices and mocks only where the interaction is the requirement.
- Use `create_autospec` (or equivalent) so mocks cannot drift from real interfaces.
- Cover boundaries, error paths, and NaN/empty/missing inputs for safety-relevant code.
- Use tolerances grounded in physical meaning when comparing floating-point values.
- Reproduce every fixed bug with a test that fails before the fix.
- Run the unit suite on every commit, fail fast, and keep it fast enough that developers run it locally.
- Randomize or parallelize test execution periodically to expose hidden dependencies.
- Treat flaky tests as defects: quarantine, track, and fix them rather than adding blanket retries.
- Keep test code to production-quality standards: refactor duplication with fixtures, builders, and helpers, but keep each test's scenario visible.

### Common Pitfalls

- Chasing a coverage percentage instead of meaningful assertions.
- Mocking so heavily that tests only restate the implementation.
- Asserting exact floating-point equality on computed values.
- Using `sleep` or wall-clock time for synchronization.
- Sharing mutable state between tests through module-level globals or class attributes.
- Testing framework or library behavior rather than your own logic.
- Writing tests that re-implement the algorithm to compute expected values.
- Leaving failing or flaky tests disabled indefinitely.
- Treating unit test success as evidence that the integrated robot will behave correctly.

**Conclusion**

Effective unit testing combines clear structure (Arrange-Act-Assert, one behavior per test), strong isolation (dependency injection, fakes, and carefully chosen mocks), and deliberate case design (boundaries, error paths, invariants). In robotics and automation, the discipline pays off most when deterministic logic such as transforms, controllers, state machines, and safety rules is separated from hardware and middleware, with time and randomness injected. Combined with TDD where it fits, mutation-aware review of critical modules, and fast CI feedback, a well-maintained unit suite becomes both a safety net and an executable specification, while higher-level tests handle what unit tests cannot observe.

**Related Topics**

- Test Pyramid and Testing Trophy
- Test doubles in depth: stubs, fakes, mocks, and spies
- Dependency injection and hardware abstraction layers
- Parameterized and data-driven testing
- Property-based testing and fuzzing
- Test-driven development and behavior-driven development
- Mutation testing tools and workflows
- Code coverage analysis and its limits
- Integration testing with ROS 2 `launch_testing`
- Simulation-based and hardware-in-the-loop testing
- Flaky test detection and quarantine
- Static analysis, sanitizers, and testing C++ for memory safety
## Test Doubles (Mocks, Stubs, Fakes, Spies)


A **test double** is an object that stands in for a real dependency during a test. The name comes from the film "stunt double", and was popularized by Gerard Meszaros in *xUnit Test Patterns* (2007). Martin Fowler's essay "Mocks Aren't Stubs" (2007) spread the vocabulary further. Test doubles let a test control what a component receives from its collaborators and observe what the component sends to them, without needing real hardware, middleware, networks, clocks, or other slow and non-deterministic dependencies. In robotics and automation, doubles are the main way to exercise control and safety logic without moving a real actuator.

---

### Terminology Refresher

- **Unit under test (UUT)**: the code a test exercises, also called the system under test (SUT).
- **Collaborator / dependency**: an object the UUT calls or relies on, such as a motor driver, a sensor, a publisher, or a clock.
- **Seam**: a place where behavior can be substituted without editing the UUT, such as a constructor parameter or an interface.
- **Dependency injection (DI)**: supplying a component's collaborators from outside (constructor, parameter, or callable) instead of constructing them internally.
- **Indirect input**: data the UUT obtains from a collaborator rather than from its own arguments (for example, a range reading returned by a sensor).
- **Indirect output**: an effect the UUT has on a collaborator that is not visible in its return value (for example, a velocity command sent to a driver).
- **State verification**: act, then inspect return values or resulting state.
- **Behavior verification**: act, then check that specific interactions with collaborators occurred.
- **Hardware abstraction layer (HAL)**: an interface that hides device specifics so that real, simulated, or fake hardware can be swapped in.
- **Contract test**: a test suite written against an interface that every implementation of that interface (real and fake) must pass.

---

### Why Test Doubles Exist

| Problem with real dependencies | How a double helps |
| --- | --- |
| Hardware is scarce, slow to reset, or shared | Tests run on any developer machine or CI runner |
| Actuators are dangerous | Commands go to a recording object, not to a motor |
| Sensors are noisy and non-repeatable | Inputs are scripted and exactly repeatable |
| Fault conditions are hard to trigger on demand (timeouts, NaN readings, dropouts) | A double can produce them deterministically |
| Time, randomness, and network latency make tests flaky | Injected clocks, seeded generators, and in-memory transports remove variance |
| Outputs are only visible inside a collaborator | A recording double exposes them to assertions |
| Dependencies are slow (simulators, databases) | Tests finish in milliseconds |

**Key Points**

- Doubles control **indirect inputs** and observe **indirect outputs**. These are the two ways a unit interacts with the world besides its own arguments and return value.
- Doubles trade fidelity for speed, determinism, and safety. A test using doubles can only be as trustworthy as the double is faithful to the real dependency.

---

### Taxonomy of Test Doubles

The widely used classification has five kinds. Frameworks do not always follow it exactly (see the tooling section).

| Double | Primary Role | Controls Indirect Inputs | Observes Indirect Outputs | Contains Working Logic | Typical Verification |
| --- | --- | --- | --- | --- | --- |
| **Dummy** | Fills a parameter that is never used | No | No | No | None |
| **Stub** | Returns canned answers | Yes | No | Minimal (fixed or scripted values) | State |
| **Spy** | Records how it was used, for later inspection | Optional | Yes (recorded) | Minimal | State or behavior, after the act |
| **Mock** | Pre-programmed with expectations that it checks itself | Optional | Yes (verified) | Minimal | Behavior |
| **Fake** | Lightweight working implementation | Yes (via simulated state) | Indirectly (via state) | Yes | State |

#### Roles in a Test (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 350" width="700" height="350" role="img">
<title>Test Double Roles (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#888888">Test Double Roles (svg_diagram)</text>
<rect x="265" y="44" width="170" height="34" rx="8" fill="#d6c4ea" stroke="#555555" stroke-width="1.5" />
<text x="350" y="66" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Test (Arrange, Act, Assert)</text>
<line x1="350" y1="80" x2="350" y2="108" stroke="#888888" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="265" y="110" width="170" height="100" rx="10" fill="#9fc9f0" stroke="#555555" stroke-width="1.5" />
<text x="350" y="155" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Unit Under Test</text>
<text x="350" y="175" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">(controller logic)</text>
<rect x="30" y="115" width="170" height="90" rx="10" fill="#f9dc9b" stroke="#555555" stroke-width="1.5" />
<text x="115" y="148" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Stub / Fake</text>
<text x="115" y="168" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">supply indirect inputs</text>
<text x="115" y="186" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">(sensor readings)</text>
<line x1="200" y1="160" x2="263" y2="160" stroke="#888888" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="500" y="115" width="170" height="90" rx="10" fill="#b5dcb5" stroke="#555555" stroke-width="1.5" />
<text x="585" y="148" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Spy / Mock</text>
<text x="585" y="168" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">capture indirect outputs</text>
<text x="585" y="186" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">(motor commands)</text>
<line x1="435" y1="160" x2="498" y2="160" stroke="#888888" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="265" y="250" width="170" height="40" rx="8" fill="#f4b6b6" stroke="#555555" stroke-width="1.5" />
<text x="350" y="275" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Dummy (never used)</text>
<line x1="350" y1="212" x2="350" y2="248" stroke="#888888" stroke-width="2" stroke-dasharray="5,4" />
<text x="350" y="326" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#888888">Left: data flowing in. Right: effects flowing out. Dashed: passed but ignored.</text>
</svg>

---

### Shared Scenario

The examples below use one small robotics scenario: an `ObstacleGuard` that drives forward at cruise speed and stops when a range sensor reports an obstacle closer than a threshold. It fails safe: a sensor timeout or a NaN reading also stops the robot.

**Example**

```python
# interfaces.py
from abc import ABC, abstractmethod


class RangeSensor(ABC):
    @abstractmethod
    def read_distance_m(self) -> float:
        """Distance to the nearest obstacle in meters. May raise TimeoutError."""


class MotorDriver(ABC):
    @abstractmethod
    def set_velocity(self, mps: float) -> None: ...

    @abstractmethod
    def stop(self) -> None: ...


class EventSink(ABC):
    @abstractmethod
    def emit(self, name: str) -> None: ...
```

```python
# obstacle_guard.py
import math

from interfaces import EventSink, MotorDriver, RangeSensor


class ObstacleGuard:
    def __init__(
        self,
        sensor: RangeSensor,
        motor: MotorDriver,
        events: EventSink,
        stop_distance_m: float = 0.5,
        cruise_mps: float = 1.0,
    ):
        if stop_distance_m <= 0:
            raise ValueError("stop_distance_m must be positive")
        if cruise_mps <= 0:
            raise ValueError("cruise_mps must be positive")
        self._sensor = sensor
        self._motor = motor
        self._events = events
        self._stop_distance_m = stop_distance_m
        self._cruise_mps = cruise_mps

    def step(self) -> None:
        try:
            distance = self._sensor.read_distance_m()
        except TimeoutError:
            self._motor.stop()
            self._events.emit("sensor_timeout")
            return
        if math.isnan(distance) or distance < self._stop_distance_m:
            self._motor.stop()
            self._events.emit("obstacle_stop")
        else:
            self._motor.set_velocity(self._cruise_mps)
```

All three collaborators arrive through the constructor, which is the seam every double below plugs into.

---

### Test Double Types in Detail

#### Dummy

A **dummy** exists only to satisfy a signature. If the code under test touches it, that is a bug in the test or the code, so a good dummy fails loudly on use.

**Example**

```python
# tests/unit/test_guard_dummies.py
import pytest

from obstacle_guard import ObstacleGuard

DUMMY = object()  # any attribute access or call raises AttributeError / TypeError


def test_rejects_non_positive_stop_distance():
    with pytest.raises(ValueError, match="stop_distance_m"):
        ObstacleGuard(sensor=DUMMY, motor=DUMMY, events=DUMMY, stop_distance_m=0.0)


def test_rejects_non_positive_cruise_speed():
    with pytest.raises(ValueError, match="cruise_mps"):
        ObstacleGuard(sensor=DUMMY, motor=DUMMY, events=DUMMY, cruise_mps=-1.0)
```

Validation runs before any collaborator is touched, so the dummies are never used. Plain `None` is also a common dummy.

#### Stub

A **stub** returns predetermined answers to control the UUT's indirect inputs. It does not care how it is called and does not verify anything.

**Example**

```python
# tests/doubles.py
from interfaces import EventSink, MotorDriver, RangeSensor


class StubRangeSensor(RangeSensor):
    """Always returns the same distance."""

    def __init__(self, distance_m: float):
        self._distance_m = distance_m

    def read_distance_m(self) -> float:
        return self._distance_m


class FailingRangeSensor(RangeSensor):
    """Always raises, to simulate a dead sensor."""

    def __init__(self, error: Exception):
        self._error = error

    def read_distance_m(self) -> float:
        raise self._error


class ScriptedSensor(RangeSensor):
    """Plays back a script. Exception instances in the script are raised."""

    def __init__(self, script):
        self._script = list(script)
        self._index = 0

    def read_distance_m(self) -> float:
        item = self._script[self._index]  # IndexError if the UUT reads more than scripted
        self._index += 1
        if isinstance(item, Exception):
            raise item
        return item
```

Stubs make hard-to-trigger conditions routine: a timeout, a NaN, a reading exactly at the threshold, or a sequence such as "good, timeout, good".

#### Spy

A **spy** behaves like a simple real collaborator but records how it was used, so the test can inspect the recording afterward. A single ordered call log also preserves the order of calls across different methods.

**Example**

```python
# tests/doubles.py (continued)
class SpyMotorDriver(MotorDriver):
    def __init__(self):
        self.calls: list[tuple] = []

    def set_velocity(self, mps: float) -> None:
        self.calls.append(("set_velocity", mps))

    def stop(self) -> None:
        self.calls.append(("stop",))


class SpyEventSink(EventSink):
    def __init__(self):
        self.names: list[str] = []

    def emit(self, name: str) -> None:
        self.names.append(name)
```

```python
# tests/unit/test_guard_stub_spy.py
import pytest

from doubles import (
    FailingRangeSensor,
    ScriptedSensor,
    SpyEventSink,
    SpyMotorDriver,
    StubRangeSensor,
)
from obstacle_guard import ObstacleGuard


@pytest.mark.parametrize(
    ("distance_m", "expected_calls"),
    [
        pytest.param(2.0, [("set_velocity", 1.0)], id="clear-path-cruises"),
        pytest.param(0.5, [("set_velocity", 1.0)], id="exactly-at-threshold-cruises"),
        pytest.param(0.4999, [("stop",)], id="just-inside-threshold-stops"),
        pytest.param(float("nan"), [("stop",)], id="nan-fails-safe"),
    ],
)
def test_motor_command_depends_on_distance(distance_m, expected_calls):
    motor = SpyMotorDriver()
    guard = ObstacleGuard(StubRangeSensor(distance_m), motor, SpyEventSink())

    guard.step()

    assert motor.calls == expected_calls


def test_sensor_timeout_stops_and_reports():
    motor, events = SpyMotorDriver(), SpyEventSink()
    guard = ObstacleGuard(FailingRangeSensor(TimeoutError("no echo")), motor, events)

    guard.step()

    assert motor.calls == [("stop",)]
    assert events.names == ["sensor_timeout"]


def test_resumes_cruising_after_a_transient_timeout():
    sensor = ScriptedSensor([2.0, TimeoutError("no echo"), 2.0])
    motor = SpyMotorDriver()
    guard = ObstacleGuard(sensor, motor, SpyEventSink())

    for _ in range(3):
        guard.step()

    assert motor.calls == [("set_velocity", 1.0), ("stop",), ("set_velocity", 1.0)]
```

**Output** (illustrative)



```
tests/unit/test_guard_stub_spy.py ......                       [100%]
6 passed in 0.03s
```

Here the stub is the input side and the spy is the output side. The assertions compare recorded results (state of the spy), not pre-declared expectations.

#### Mock

A **mock** is pre-programmed with expectations about the calls it should receive, and it fails the test itself if those expectations are not met. In the classic definition (as implemented by GoogleMock and similar frameworks), expectations are declared before the act, and verification happens when the mock is destroyed or explicitly checked. The common Python style is slightly different: `unittest.mock` objects record every call, and the test asserts afterward. By Meszaros's taxonomy that is spy-like behavior with assertion helpers, even though the library calls them mocks.

Mocks are appropriate when the interaction itself is the requirement, for example "an obstacle must result in exactly one `stop()` and no velocity command".

**Example**

```python
# tests/unit/test_guard_mocks.py
import pytest
from unittest.mock import call, create_autospec

from interfaces import EventSink, MotorDriver, RangeSensor
from obstacle_guard import ObstacleGuard


@pytest.fixture
def sensor():
    return create_autospec(RangeSensor, instance=True)


@pytest.fixture
def motor():
    return create_autospec(MotorDriver, instance=True)


@pytest.fixture
def events():
    return create_autospec(EventSink, instance=True)


def test_close_obstacle_stops_exactly_once_and_never_drives(sensor, motor, events):
    sensor.read_distance_m.return_value = 0.3          # stub behavior
    guard = ObstacleGuard(sensor, motor, events)

    guard.step()

    motor.stop.assert_called_once_with()               # behavior verification
    motor.set_velocity.assert_not_called()
    events.emit.assert_called_once_with("obstacle_stop")


def test_cruise_commands_follow_each_clear_reading(sensor, motor, events):
    sensor.read_distance_m.side_effect = [2.0, 1.5, 0.4]   # one value per call
    guard = ObstacleGuard(sensor, motor, events)

    for _ in range(3):
        guard.step()

    assert motor.set_velocity.call_args_list == [call(1.0), call(1.0)]
    motor.stop.assert_called_once_with()


def test_timeout_is_reported(sensor, motor, events):
    sensor.read_distance_m.side_effect = TimeoutError("no echo")
    guard = ObstacleGuard(sensor, motor, events)

    guard.step()

    events.emit.assert_called_once_with("sensor_timeout")
```

`create_autospec(..., instance=True)` builds a mock whose attributes and call signatures follow the real interface. A misspelled method name or a wrong argument count raises an error instead of silently passing. Cross-method call ordering is not checked here. When order matters, a hand-written spy with one shared log (shown earlier) is the simplest tool.

#### Fake

A **fake** is a working but simplified implementation that is unsuitable for production, such as an in-memory motor model or a one-dimensional world. Fakes carry state and logic, so tests can run realistic multi-step scenarios without hardware.

**Example**

```python
# tests/fakes.py
from interfaces import MotorDriver, RangeSensor


class FakeCorridor:
    """1-D world. The robot starts at x = 0 and a wall stands at wall_x."""

    def __init__(self, wall_x: float):
        self.wall_x = wall_x
        self.position = 0.0
        self.velocity = 0.0

    def advance(self, dt: float) -> None:
        # Clamp at the wall so the model never lets the robot pass through it.
        self.position = min(self.position + self.velocity * dt, self.wall_x)


class FakeMotor(MotorDriver):
    def __init__(self, world: FakeCorridor):
        self._world = world

    def set_velocity(self, mps: float) -> None:
        self._world.velocity = mps

    def stop(self) -> None:
        self._world.velocity = 0.0


class FakeRangeSensor(RangeSensor):
    def __init__(self, world: FakeCorridor):
        self._world = world

    def read_distance_m(self) -> float:
        return self._world.wall_x - self._world.position
```

```python
# tests/unit/test_guard_fakes.py
from doubles import SpyEventSink
from fakes import FakeCorridor, FakeMotor, FakeRangeSensor
from obstacle_guard import ObstacleGuard


def test_robot_halts_before_wall_in_closed_loop():
    world = FakeCorridor(wall_x=5.0)
    guard = ObstacleGuard(
        FakeRangeSensor(world),
        FakeMotor(world),
        SpyEventSink(),
        stop_distance_m=0.5,
        cruise_mps=1.0,
    )
    dt = 0.05

    for _ in range(300):
        guard.step()
        world.advance(dt)

    remaining = world.wall_x - world.position
    assert world.velocity == 0.0
    assert remaining > 0.0                              # never reached the wall
    # The robot can overshoot the threshold by at most one step of travel.
    assert remaining >= 0.5 - 1.0 * dt - 1e-9
```

The test verifies a **property of the closed loop** (stops short of the wall) without asserting any particular call. It continues to pass if the guard is refactored to issue its commands differently.

##### A Fake with Dynamics

For a more realistic actuator, a fake can model a first-order velocity response with time constant $\tau$ and a command $u_k$:

$$v_{k+1} = v_k + \alpha\,(u_k - v_k), \qquad \alpha = \min\!\left(\frac{\Delta t}{\tau},\ 1\right)$$

This is an explicit-Euler discretization of $\dot{v} = (u - v)/\tau$. Clamping $\alpha$ to at most 1 keeps the update stable for any step size, because plain explicit Euler is only stable for $0 < \Delta t < 2\tau$. For a constant command, $v$ converges to $u$.

A fake sensor can add reproducible noise to the true distance $d_k$:

$$z_k = \max\!\left(0,\ d_k + n_k\right), \qquad n_k \sim \mathcal{N}(0, \sigma^2)$$

**Example**

```python
# tests/fakes.py (continued)
import random


class NoisyRangeSensor(RangeSensor):
    def __init__(self, world: FakeCorridor, sigma_m: float, seed: int):
        self._world = world
        self._sigma_m = sigma_m
        self._rng = random.Random(seed)   # injected, seeded generator

    def read_distance_m(self) -> float:
        true_distance = self._world.wall_x - self._world.position
        return max(0.0, true_distance + self._rng.gauss(0.0, self._sigma_m))
```

Clamping at zero slightly biases the noise distribution near contact. That is acceptable for a fake, but it is a fidelity limit to keep in mind. Python's documentation guarantees that `random()` output for a given seed stays stable across versions, but not that every distribution method (such as `gauss`) does. Assert on **properties** (for example, "never collides across many seeds") rather than on exact sampled values.

**Key Points**

- Dummy: never used. Stub: feeds inputs. Spy: records outputs. Mock: verifies expected outputs. Fake: simulates behavior.
- One object can play several roles (a spy that also returns canned values). Classification matters less than being clear about what each double is for.
- Fakes need their own correctness checks, since a wrong fake gives false confidence.

---

### Sequence of a Test with Doubles

```mermaid
sequenceDiagram
    participant T as Test
    participant G as ObstacleGuard
    participant S as Sensor stub
    participant M as Motor spy
    T->>S: configure canned reading 0.3
    T->>G: step()
    G->>S: read_distance_m()
    S-->>G: 0.3
    G->>M: stop()
    M-->>M: record call
    T->>M: inspect recorded calls
    T->>T: assert calls == stop only
```

---

### Choosing the Right Double

```mermaid
flowchart TD
    A["Collaborator of the unit under test"] --> B{"Pure, fast, deterministic, no side effects?"}
    B -- Yes --> C["Use the real object"]
    B -- No --> D{"Is it used on the code path being tested?"}
    D -- No --> E["Dummy"]
    D -- Yes --> F{"Do I need realistic multi-step stateful behavior?"}
    F -- Yes --> G["Fake"]
    F -- No --> H{"Do I need to control what it returns or raises?"}
    H -- Yes --> I["Stub"]
    H -- No --> J{"Is the call itself the requirement?"}
    J -- Yes --> K["Mock, or spy with assertions"]
    J -- No --> E
```

| Situation | Preferred Double |
| --- | --- |
| Parameter required by signature but irrelevant to the scenario | Dummy |
| Need a specific reading, error, or timeout from a dependency | Stub |
| Need to know exactly what commands were sent, and in what order | Spy (single ordered log) |
| An interaction is itself the contract ("emergency stop must call `disable()`") | Mock |
| Closed-loop scenarios, simulation-like unit or integration tests, multi-step state | Fake |
| Dependency is a cheap value object or pure function | Real object |

---

### State Verification vs Behavior Verification

| Aspect | State Verification | Behavior Verification |
| --- | --- | --- |
| Question asked | "Is the result or final state correct?" | "Were the right calls made?" |
| Tools | Stubs, fakes, real objects | Mocks, spies |
| Refactoring robustness | High (indifferent to how the result was reached) | Lower (coupled to call patterns) |
| Best for | Computations, transformations, closed-loop outcomes | Outputs with no observable state (commands to hardware, notifications, safety interlocks) |
| Failure message | Often shows a wrong value | Shows a missing or unexpected call |

Two broad styles exist, commonly called the *classical* (Chicago/Detroit) and *mockist* (London) schools:

- **Classical**: use real collaborators where cheap and deterministic, and use doubles only for awkward dependencies. Verify mostly state.
- **Mockist**: isolate each class by replacing its collaborators with mocks, and verify interactions. This tends to drive interface design ("tell, don't ask") but couples tests to implementation.

Neither is universally correct. A pragmatic default is state verification with real objects or fakes, and behavior verification where the interaction is the requirement.

---

### Python `unittest.mock` Essentials

| Feature | Purpose | Notes |
| --- | --- | --- |
| `Mock`, `MagicMock` | Flexible objects that accept any attribute or call | `MagicMock` also supports magic methods (`__len__`, `__iter__`, ...) |
| `return_value` | Fixed return value (stub behavior) |  |
| `side_effect` | Exception, callable, or iterable of per-call results | An exhausted iterable raises `StopIteration` |
| `spec` / `spec_set` | Restrict attributes to those of a real class | `spec_set` also forbids setting unknown attributes |
| `create_autospec` | Mock with signatures copied from the real object | Catches wrong argument counts and misspelled methods |
| `assert_called_once_with`, `assert_not_called`, `assert_has_calls` | Behavior assertions | `call_args`, `call_args_list`, `call_count` allow custom checks |
| `wraps=` | Delegate to a real object while recording calls | Partial mock or spy; avoid on the unit under test itself |
| `patch`, `patch.object` | Temporarily replace a name | Patch where the name is **looked up**, not where it is defined |
| `AsyncMock` | Awaitable mock for `async` code | Python 3.8 and later |

Auto-created attributes are the main hazard: a plain `Mock()` accepts `mock.set_velcity(1.0)` (typo) without complaint. Use `create_autospec` or `spec_set` so typos fail. Recent Python versions also raise `AttributeError` for mistyped assertion-style attribute names such as `assert_called_once_wiht`, but this does not protect call names that are not assertions.

#### Patching Where a Name Is Used

**Example**

```python
# heartbeat.py
from time import monotonic


def is_stale(last_seen_s: float, timeout_s: float) -> bool:
    return (monotonic() - last_seen_s) > timeout_s
```

```python
# tests/unit/test_heartbeat.py
from unittest.mock import patch

import heartbeat


def test_stale_after_timeout():
    with patch("heartbeat.monotonic", return_value=10.6):
        assert heartbeat.is_stale(last_seen_s=10.0, timeout_s=0.5)


def test_not_stale_within_timeout():
    with patch("heartbeat.monotonic", return_value=10.4):
        assert not heartbeat.is_stale(last_seen_s=10.0, timeout_s=0.5)
```

Because `heartbeat` did `from time import monotonic`, the name to replace is `heartbeat.monotonic`, not `time.monotonic`. Patching is a workaround for code without seams. Where possible, prefer injecting the clock as a constructor argument so no patching is needed.

---

### C++ with GoogleMock

GoogleMock (part of GoogleTest) generates mock classes from pure virtual interfaces and uses an expectation-first model.

**Example**

```cpp
// include/interfaces.hpp
#pragma once

class RangeSensor {
 public:
  virtual ~RangeSensor() = default;
  virtual double read_distance_m() = 0;
};

class MotorDriver {
 public:
  virtual ~MotorDriver() = default;
  virtual void set_velocity(double mps) = 0;
  virtual void stop() = 0;
};
```

```cpp
// include/obstacle_guard.hpp
#pragma once

#include <cmath>

#include "interfaces.hpp"

class ObstacleGuard {
 public:
  ObstacleGuard(RangeSensor& sensor, MotorDriver& motor,
                double stop_distance_m, double cruise_mps)
      : sensor_(sensor), motor_(motor),
        stop_distance_m_(stop_distance_m), cruise_mps_(cruise_mps) {}

  void step() {
    const double d = sensor_.read_distance_m();
    if (std::isnan(d) || d < stop_distance_m_) {
      motor_.stop();
    } else {
      motor_.set_velocity(cruise_mps_);
    }
  }

 private:
  RangeSensor& sensor_;
  MotorDriver& motor_;
  double stop_distance_m_;
  double cruise_mps_;
};
```

```cpp
// test/obstacle_guard_test.cpp
#include <gmock/gmock.h>
#include <gtest/gtest.h>

#include <limits>

#include "obstacle_guard.hpp"

using ::testing::DoubleNear;
using ::testing::InSequence;
using ::testing::NiceMock;
using ::testing::Return;
using ::testing::StrictMock;

class MockRangeSensor : public RangeSensor {
 public:
  MOCK_METHOD(double, read_distance_m, (), (override));
};

class MockMotorDriver : public MotorDriver {
 public:
  MOCK_METHOD(void, set_velocity, (double mps), (override));
  MOCK_METHOD(void, stop, (), (override));
};

TEST(ObstacleGuardMockTest, StopsWhenObstacleIsClose) {
  MockRangeSensor sensor;
  StrictMock<MockMotorDriver> motor;  // any unexpected call fails the test
  EXPECT_CALL(sensor, read_distance_m()).WillOnce(Return(0.3));
  EXPECT_CALL(motor, stop()).Times(1);

  ObstacleGuard guard(sensor, motor, 0.5, 1.0);
  guard.step();
}

TEST(ObstacleGuardMockTest, CruisesThenStopsInOrder) {
  MockRangeSensor sensor;
  StrictMock<MockMotorDriver> motor;
  InSequence seq;  // calls must occur in exactly this order
  EXPECT_CALL(sensor, read_distance_m()).WillOnce(Return(2.0));
  EXPECT_CALL(motor, set_velocity(DoubleNear(1.0, 1e-9)));
  EXPECT_CALL(sensor, read_distance_m()).WillOnce(Return(0.4));
  EXPECT_CALL(motor, stop());

  ObstacleGuard guard(sensor, motor, 0.5, 1.0);
  guard.step();
  guard.step();
}

TEST(ObstacleGuardMockTest, TreatsNaNAsObstacle) {
  MockRangeSensor sensor;
  StrictMock<MockMotorDriver> motor;
  EXPECT_CALL(sensor, read_distance_m())
      .WillOnce(Return(std::numeric_limits<double>::quiet_NaN()));
  EXPECT_CALL(motor, stop());

  ObstacleGuard guard(sensor, motor, 0.5, 1.0);
  guard.step();
}

TEST(ObstacleGuardStubTest, SensorUsedAsPlainStub) {
  NiceMock<MockRangeSensor> sensor;  // suppresses warnings for uninteresting calls
  ON_CALL(sensor, read_distance_m()).WillByDefault(Return(2.0));  // stub behavior
  StrictMock<MockMotorDriver> motor;
  EXPECT_CALL(motor, set_velocity(DoubleNear(1.0, 1e-9)));

  ObstacleGuard guard(sensor, motor, 0.5, 1.0);
  guard.step();
}
```

```cmake
# CMakeLists.txt (excerpt)
find_package(GTest REQUIRED)
enable_testing()

add_executable(obstacle_guard_test test/obstacle_guard_test.cpp)
target_include_directories(obstacle_guard_test PRIVATE include)
target_link_libraries(obstacle_guard_test GTest::gmock_main)

include(GoogleTest)
gtest_discover_tests(obstacle_guard_test)
```

| GoogleMock Feature | Meaning |
| --- | --- |
| `EXPECT_CALL(mock, method(matchers))` | Declares an expectation (mock behavior) |
| `ON_CALL(...).WillByDefault(...)` | Sets default behavior without requiring the call (stub behavior) |
| `WillOnce`, `WillRepeatedly`, `Times` | Return values and cardinality |
| `InSequence` | Enforces call order |
| `NiceMock` / `NaggyMock` / `StrictMock` | Policy for calls with no expectation: ignore, warn (the default), or fail |

The imported CMake target names for GoogleMock depend on the CMake and GoogleTest versions in use, and a `FetchContent` setup may expose different names. In ROS 2 packages, the usual registration is `ament_add_gmock` from `ament_cmake_gmock`, run through `colcon test`. Details may vary by ROS distribution.

---

### Doubles in ROS 2 Code

Message types are plain value objects and should be used as real objects, not mocked. The middleware objects (publishers, subscriptions, timers, clocks) are the collaborators worth replacing. The reliable approach is to put the decision logic in a class that receives a publisher-like object and has plain callback methods, then keep the actual `rclpy` node as a thin wrapper.

**Example**

```python
# speed_clamp.py
from geometry_msgs.msg import Twist


class SpeedClamp:
    """Pure logic. The ROS node passes in a real publisher; tests pass in a spy."""

    def __init__(self, publisher, max_linear_mps: float):
        self._publisher = publisher
        self._max_linear_mps = max_linear_mps

    def on_cmd_vel(self, msg: Twist) -> None:
        out = Twist()
        out.linear.x = max(-self._max_linear_mps, min(self._max_linear_mps, msg.linear.x))
        out.angular.z = msg.angular.z
        self._publisher.publish(out)
```

```python
# tests/unit/test_speed_clamp.py
import pytest
from geometry_msgs.msg import Twist

from speed_clamp import SpeedClamp


class SpyPublisher:
    def __init__(self):
        self.published = []

    def publish(self, msg) -> None:
        self.published.append(msg)


def make_cmd(linear_x: float, angular_z: float) -> Twist:
    cmd = Twist()
    cmd.linear.x = linear_x
    cmd.angular.z = angular_z
    return cmd


@pytest.mark.parametrize(
    ("requested", "expected"),
    [(0.5, 0.5), (2.0, 0.8), (-2.0, -0.8)],
)
def test_linear_speed_is_clamped_and_turn_rate_is_passed_through(requested, expected):
    pub = SpyPublisher()
    clamp = SpeedClamp(pub, max_linear_mps=0.8)

    clamp.on_cmd_vel(make_cmd(requested, 0.3))

    assert len(pub.published) == 1
    assert pub.published[0].linear.x == pytest.approx(expected)
    assert pub.published[0].angular.z == pytest.approx(0.3)
```

This runs in a ROS 2 environment (it imports `geometry_msgs`), but needs no running node, executor, or DDS discovery. Mocking `rclpy.node.Node` itself is generally a poor trade: the mock must reproduce much of the framework's behavior and tests end up verifying the mock. Testing the real node wiring belongs to integration tests that launch actual nodes.

---

### Keeping Fakes Honest: Contract Tests

A fake that disagrees with the real device invalidates every test that relies on it. A **contract test** runs the same assertions against both the fake and the real implementation (the real one typically on a hardware-equipped runner).

**Example**

```python
# tests/contract/test_range_sensor_contract.py
import math

import pytest

from fakes import FakeCorridor, FakeRangeSensor


def make_fake_sensor():
    return FakeRangeSensor(FakeCorridor(wall_x=2.0))


def make_real_sensor():
    from drivers.ultrasonic import UltrasonicSensor  # hypothetical vendor driver

    return UltrasonicSensor(port="/dev/ttyUSB0")


@pytest.fixture(
    params=[
        pytest.param(make_fake_sensor, id="fake"),
        pytest.param(make_real_sensor, id="real-hardware", marks=pytest.mark.hardware),
    ]
)
def sensor(request):
    return request.param()


def test_reading_is_finite_and_non_negative(sensor):
    distance = sensor.read_distance_m()
    assert math.isfinite(distance)
    assert distance >= 0.0


def test_consecutive_readings_are_consistent_for_a_static_scene(sensor):
    first = sensor.read_distance_m()
    second = sensor.read_distance_m()
    assert second == pytest.approx(first, abs=0.05)
```

Register the `hardware` marker in the pytest configuration (and deselect it by default with `-m "not hardware"`), so ordinary CI runs only the fake. Run the hardware variant on a bench runner on a schedule or before releases. When the real device surprises you (for example, it returns a sentinel value for "no echo"), add that behavior to the contract and then to the fake.

---

### Doubles for Non-Determinism and Faults

| Source of Non-Determinism | Double or Technique | Notes |
| --- | --- | --- |
| Wall-clock time, timeouts, rates | Injected clock (a callable or interface) with a fake that is advanced manually | Removes `sleep` and timing flakiness |
| Randomness (noise, sampling planners) | Injected, seeded random generator | Log the seed; assert properties, not exact samples |
| Sensor faults (dropout, NaN, stuck value, spike) | Scripted stub or fault-injecting fake | Test the fail-safe path explicitly |
| Actuator faults (no response, saturation) | Fake motor that ignores or limits commands | Verifies the controller's fault handling |
| Middleware (publishers, subscriptions) | Spy publisher, in-memory message queue | Keep message objects real |
| Network or serial links | In-memory transport fake | Test framing and error handling separately from real I/O |
| File system | Real temporary directory (for example pytest `tmp_path`) | Often simpler and more faithful than faking |

---

### Design for Testability

#### Mock Only What You Own

Third-party APIs (`rclpy`, a serial library, a vendor SDK) are poor mocking targets because their behavior is complex and changes between versions, so a mock encodes your guess about it. The usual approach is to wrap them in a thin **adapter** that you own, with a small interface shaped by what your code needs. Unit tests double the adapter. The adapter itself is tested separately against the real library or hardware.

```mermaid
flowchart LR
    L["Application logic (unit tested)"] --> I["Owned interface: MotorDriver"]
    I --> R["Real adapter: wraps vendor SDK"]
    I --> F["Fake adapter: in-memory model"]
    R --> V["Vendor SDK and hardware"]
    T1["Unit tests"] -.-> F
    T2["Contract and integration tests"] -.-> R
```

#### Guidelines

- **Keep interfaces narrow.** A two-method `MotorDriver` is far easier to double than a 40-method vendor class.
- **Prefer constructor injection** so dependencies are explicit and tests need no patching.
- **Do not double value objects or pure functions.** Use real messages, vectors, poses, and math helpers.
- **Do not mock the unit under test.** Partial mocks (`wraps=` or `spy` on the UUT) usually signal that the class does too much.
- **Limit the number of doubles per test.** Many doubles in one test usually means the unit has too many responsibilities.
- **Use autospec or typed mocks** so that doubles cannot drift from the real interface's signature.
- **Design interfaces around intent** ("stop the robot") rather than device mechanics ("write 0x00 to register 0x2A"), so doubles stay simple and meaningful.

---

### Anti-Patterns and Pitfalls

| Anti-Pattern | Symptom | Remedy |
| --- | --- | --- |
| **Over-mocking** | Test restates the implementation call by call | Use real collaborators or fakes; verify outcomes |
| **Over-specified interactions** | Refactoring breaks tests though behavior is unchanged | Assert only essential calls; prefer state verification |
| **Mock returning mocks** | Chains such as `m.a().b().c()` in test setup | Introduce a narrower interface; avoid Law-of-Demeter violations |
| **Drifting doubles** | Test passes with the double but fails against the real device | Autospec, contract tests, periodic real-hardware runs |
| **Fake that needs debugging** | Fake logic grows complex and has its own bugs | Keep fakes minimal; give non-trivial fakes their own tests |
| **Stubbing too optimistically** | Stubs only return happy-path data | Add stubs for errors, timeouts, NaN, empty and stale data |
| **Tautological stub and assert** | Expected value equals the stubbed value passed straight through | Ensure the test exercises real logic between input and output |
| **Mocking value objects** | Mock messages or poses with auto-created attributes | Construct real instances |
| **Global patching everywhere** | Tests depend on `patch` of module internals | Introduce seams via dependency injection |
| **Shared mutable doubles** | State leaks between tests | Create doubles per test via fixtures |
| **Order-sensitive assertions without need** | Brittle failures from irrelevant ordering | Use unordered assertions unless order is the requirement |
| **Trusting doubles for system behavior** | Green unit suite, failing robot | Back with integration, simulation, and hardware-level tests |

---

### Tooling Overview

| Language | Frameworks and Libraries |
| --- | --- |
| Python | `unittest.mock` (standard library), `pytest-mock` (a `mocker` fixture wrapping `unittest.mock`), `freezegun` or `time-machine` for time control |
| C++ | GoogleMock, Trompeloeil, FakeIt |
| Java | Mockito, EasyMock |
| JavaScript / TypeScript | Jest mock functions (`jest.fn`, `jest.spyOn`), Sinon |
| Rust | `mockall` |
| Go | `gomock` |

Terminology differs between frameworks. In Mockito, for instance, `mock()` creates a recording object with default return values and `spy()` wraps a real object. In Jest, `jest.fn()` creates a recording function. Always check how a given library's "mock" relates to the taxonomy before reasoning about what a test proves. Availability, maintenance status, and APIs may vary by version.

---

### Best Practices Checklist

- Replace only the dependencies that are slow, non-deterministic, unsafe, or unavailable. Use real objects for everything else.
- Define small interfaces you own at hardware and middleware boundaries, and inject them.
- Choose the simplest double that serves the test: dummy, then stub, then spy, then fake, then mock.
- Prefer state verification. Use behavior verification where the interaction is itself the requirement, such as safety interlocks and actuator commands.
- Make failure modes (timeouts, NaN, stale data, saturation) first-class scenarios by building doubles that can produce them.
- Use autospec or typed mocks so doubles cannot silently diverge from real signatures.
- Create fresh doubles per test and keep them out of shared mutable state.
- Keep fakes minimal, test non-trivial fakes, and verify them against the real implementation with contract tests.
- Inject clocks and seeded random generators rather than patching globals.
- Pair unit tests that use doubles with integration, simulation, and hardware-in-the-loop tests that exercise the real wiring.

**Conclusion**

Test doubles let robotics and automation software be tested quickly, safely, and repeatably by replacing hardware, middleware, time, and randomness with controllable stand-ins. Dummies fill unused parameters, stubs feed scripted inputs, spies and mocks capture and verify outputs, and fakes provide lightweight working simulations for multi-step scenarios. Their value depends on discipline: narrow owned interfaces, constructor injection, autospecced mocks, a preference for state verification, and contract tests that keep fakes faithful to real devices. Used this way, doubles give fast and precise feedback on control and safety logic, while higher-level tests confirm that the real components fit together.

**Related Topics**

- Dependency injection and hardware abstraction layers
- Test Pyramid and Testing Trophy
- Unit testing practices and the Arrange-Act-Assert pattern
- Contract testing and consumer-driven contracts
- Fault injection and chaos testing for robot software
- Time and clock abstraction for deterministic tests
- Property-based testing with generated sensor data
- Software-in-the-loop and hardware-in-the-loop testing
- Simulation-based testing (physics simulators as high-fidelity fakes)
- ROS 2 integration testing with `launch_testing`
- Mutation testing to evaluate the strength of assertions against doubles
- Hexagonal (ports and adapters) architecture
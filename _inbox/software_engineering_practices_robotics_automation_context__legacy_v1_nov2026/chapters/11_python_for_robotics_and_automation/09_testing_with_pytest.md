## Testing with pytest


### Overview

`pytest` is a mature, plugin-driven testing framework for Python. In robotics and automation, it is used to verify kinematics math, sensor-parsing logic, state machines, motion planners, and hardware-abstraction layers, both in isolation (unit tests) and against simulated or mocked hardware (integration tests). Its plain `assert` statements, fixtures, and parametrization keep test code short and readable, and its ecosystem covers coverage, timeouts, async, and ROS 2 integration.

**Key Points**

- Tests are plain functions (or methods on classes prefixed `Test`) discovered by naming convention.
- Plain `assert` statements are rewritten by pytest to produce detailed failure introspection.
- Fixtures provide dependency injection for setup and teardown.
- Parametrization runs one test body against many inputs.
- Markers categorize tests (for example `slow`, `hardware`, `sim`) so you can select subsets.
- Plugins extend behavior (`pytest-cov`, `pytest-mock`, `pytest-timeout`, `pytest-asyncio`, `pytest-xdist`).

### Installation and Project Layout

```bash
python -m venv .venv
source .venv/bin/activate          # Windows: .venv\Scripts\activate
pip install pytest pytest-cov pytest-mock pytest-timeout
```

A common layout separates library code from tests:

```plaintext
robot_control/
├── pyproject.toml
├── src/
│   └── robot_control/
│       ├── __init__.py
│       ├── kinematics.py
│       ├── pid.py
│       ├── sensors.py
│       └── driver.py
└── tests/
    ├── conftest.py
    ├── unit/
    │   ├── test_kinematics.py
    │   └── test_pid.py
    └── integration/
        └── test_driver_sim.py
```

Install the package in editable mode so tests import it as an installed package:

```bash
pip install -e .
```

### Test Discovery Rules

By default, pytest collects:

- Files named `test_*.py` or `*_test.py`
- Functions prefixed `test_`
- Classes prefixed `Test` (without an `__init__` method), with methods prefixed `test_`

These patterns are configurable through `python_files`, `python_functions`, and `python_classes` in the configuration file.

### Writing Basic Tests

Consider a small module under test:

```python
# src/robot_control/kinematics.py
import math

def forward_kinematics_2link(theta1: float, theta2: float,
                             l1: float = 1.0, l2: float = 1.0) -> tuple[float, float]:
    """Return end-effector (x, y) of a planar 2-link arm. Angles in radians."""
    x = l1 * math.cos(theta1) + l2 * math.cos(theta1 + theta2)
    y = l1 * math.sin(theta1) + l2 * math.sin(theta1 + theta2)
    return x, y
```

```python
# tests/unit/test_kinematics.py
import math
import pytest
from robot_control.kinematics import forward_kinematics_2link

def test_arm_fully_extended_along_x():
    x, y = forward_kinematics_2link(0.0, 0.0)
    assert x == pytest.approx(2.0)
    assert y == pytest.approx(0.0, abs=1e-9)

def test_arm_folded_back_returns_to_base():
    x, y = forward_kinematics_2link(0.0, math.pi)
    assert x == pytest.approx(0.0, abs=1e-9)
    assert y == pytest.approx(0.0, abs=1e-9)
```

Floating-point results should be compared with `pytest.approx`, never with `==`. `approx` supports relative tolerance (`rel`), absolute tolerance (`abs`), and works on lists, tuples, dicts, and NumPy arrays.

```python
assert (0.1 + 0.2) == pytest.approx(0.3)
assert [1.0, 2.0] == pytest.approx([1.0000001, 2.0000001])
```

### Running Tests

```bash
pytest                          # run everything
pytest tests/unit               # run a directory
pytest tests/unit/test_pid.py::test_output_saturates   # a single test
pytest -k "kinematics and not folded"                  # keyword expression
pytest -m "not hardware"                               # marker expression
pytest -x                       # stop at first failure
pytest --maxfail=3              # stop after 3 failures
pytest --lf                     # rerun only last failures
pytest --ff                     # failures first, then the rest
pytest -v                       # verbose names
pytest -s                       # do not capture stdout (see prints)
pytest --durations=10           # show 10 slowest tests
pytest --pdb                    # drop into debugger on failure
```

### Assertions and Exceptions

Use `pytest.raises` to verify that invalid input is rejected, which is critical for safety-related code paths such as joint-limit checks.

```python
# src/robot_control/driver.py
class JointLimitError(ValueError):
    pass

def command_joint(angle_deg: float, min_deg: float = -90.0, max_deg: float = 90.0) -> float:
    if not (min_deg <= angle_deg <= max_deg):
        raise JointLimitError(f"angle {angle_deg} outside [{min_deg}, {max_deg}]")
    return angle_deg
```

```python
import pytest
from robot_control.driver import command_joint, JointLimitError

def test_command_within_limits():
    assert command_joint(45.0) == 45.0

def test_command_outside_limits_raises():
    with pytest.raises(JointLimitError, match="outside"):
        command_joint(120.0)
```

Related helpers:

- `pytest.warns(DeprecationWarning)` asserts a warning is emitted.
- `pytest.fail("message")` fails explicitly.
- `pytest.skip("reason")` and `pytest.xfail("reason")` mark conditional outcomes at runtime.

### Fixtures

A fixture is a function decorated with `@pytest.fixture` whose return value is injected into any test that names it as a parameter. Fixtures replace `setUp`/`tearDown` boilerplate and compose with one another.

```python
# tests/conftest.py
import pytest
from robot_control.pid import PID

@pytest.fixture
def pid():
    return PID(kp=1.0, ki=0.1, kd=0.05, output_limits=(-10.0, 10.0))
```

```python
# tests/unit/test_pid.py
def test_zero_error_gives_zero_output(pid):
    assert pid.update(setpoint=5.0, measurement=5.0, dt=0.01) == 0.0
```

#### Setup and Teardown with `yield`

Code after `yield` runs as teardown, even when the test fails.

```python
import pytest

class FakeSerialPort:
    def __init__(self):
        self.open = True
        self.written = []
    def write(self, data: bytes):
        self.written.append(data)
    def close(self):
        self.open = False

@pytest.fixture
def serial_port():
    port = FakeSerialPort()
    yield port            # test runs here
    port.close()          # teardown
```

#### Fixture Scopes

| Scope | Lifetime | Typical robotics use |
| --- | --- | --- |
| `function` (default) | Per test | Fresh controller state |
| `class` | Per test class | Shared sim state within a class |
| `module` | Per file | Loaded URDF or calibration file |
| `package` | Per package | Shared simulator process |
| `session` | Whole run | Expensive simulator startup |

```python
@pytest.fixture(scope="session")
def simulator():
    sim = start_simulator(headless=True)   # hypothetical helper
    yield sim
    sim.shutdown()
```

Wide scopes speed up suites but risk state leakage between tests, so reset mutable state in a function-scoped fixture layered on top.

#### Built-in Fixtures

- `tmp_path`: unique temporary directory (`pathlib.Path`) per test.
- `monkeypatch`: temporarily modify attributes, environment variables, or `sys.path`.
- `capsys` / `caplog`: capture stdout/stderr and log records.
- `request`: introspect the requesting test context.

```python
def test_config_loaded_from_env(monkeypatch, tmp_path):
    cfg = tmp_path / "robot.yaml"
    cfg.write_text("max_speed: 0.5\n")
    monkeypatch.setenv("ROBOT_CONFIG", str(cfg))
    from robot_control.config import load_config   # hypothetical module
    assert load_config()["max_speed"] == 0.5
```

#### `conftest.py`

Fixtures defined in `conftest.py` are shared with every test in that directory and its subdirectories without imports. Nested `conftest.py` files allow layered fixtures, such as hardware fixtures only under `tests/integration/`.

### Parametrization

`@pytest.mark.parametrize` runs one test with multiple argument sets, each reported as a separate test case.

```python
import pytest
from robot_control.driver import command_joint, JointLimitError

@pytest.mark.parametrize("angle", [-90.0, 0.0, 90.0])
def test_valid_angles(angle):
    assert command_joint(angle) == angle

@pytest.mark.parametrize(
    "angle",
    [-90.1, 90.1, float("inf"), float("-inf")],
    ids=["below-min", "above-max", "pos-inf", "neg-inf"],
)
def test_invalid_angles(angle):
    with pytest.raises(JointLimitError):
        command_joint(angle)
```

Multiple parameters and `pytest.param` for per-case marks:

```python
import math

@pytest.mark.parametrize(
    "t1, t2, expected",
    [
        (0.0, 0.0, (2.0, 0.0)),
        (math.pi / 2, 0.0, (0.0, 2.0)),
        pytest.param(math.pi, 0.0, (-2.0, 0.0), id="pointing-left"),
        pytest.param(0.0, math.pi, (0.0, 0.0), marks=pytest.mark.xfail(reason="singularity demo")),
    ],
)
def test_fk_cases(t1, t2, expected):
    x, y = forward_kinematics_2link(t1, t2)
    assert (x, y) == pytest.approx(expected, abs=1e-9)
```

Stacking multiple `parametrize` decorators produces the Cartesian product of the parameter sets.

#### Parametrized Fixtures

```python
@pytest.fixture(params=["sim", "mock"])
def backend(request):
    return make_backend(request.param)   # hypothetical factory
```

Every test using `backend` runs once per parameter, which is useful for verifying that multiple hardware backends satisfy the same interface contract.

### Markers

Markers tag tests for selection and behavior control.

```python
import pytest

@pytest.mark.slow
def test_full_trajectory_replay():
    ...

@pytest.mark.hardware
def test_real_gripper_closes():
    ...

@pytest.mark.skipif(sys.platform == "win32", reason="POSIX serial only")
def test_posix_serial():
    ...

@pytest.mark.xfail(reason="known planner bug", strict=True)
def test_narrow_passage_planning():
    ...
```

Register custom markers to avoid warnings (and to fail on typos when `--strict-markers` is enabled):

```toml
# pyproject.toml
[tool.pytest.ini_options]
minversion = "7.0"
testpaths = ["tests"]
addopts = "-ra --strict-markers --strict-config"
markers = [
    "slow: long-running tests",
    "hardware: requires physical robot hardware",
    "sim: requires the simulator",
]
```

Run only a subset: `pytest -m "not hardware and not slow"`.

### Mocking and Isolating Hardware

Robotics code touches serial ports, GPIO, cameras, and network sockets. Unit tests should replace these with test doubles so they run anywhere, deterministically and quickly.

Design for testability: inject the hardware interface rather than importing it inside functions.

```python
# src/robot_control/sensors.py
from typing import Protocol

class RangeSensor(Protocol):
    def read_mm(self) -> int: ...

class ObstacleMonitor:
    def __init__(self, sensor: RangeSensor, stop_threshold_mm: int = 200):
        self._sensor = sensor
        self._threshold = stop_threshold_mm

    def should_stop(self) -> bool:
        return self._sensor.read_mm() < self._threshold
```

```python
# tests/unit/test_sensors.py
from unittest.mock import Mock
from robot_control.sensors import ObstacleMonitor

def test_stops_when_obstacle_close():
    sensor = Mock()
    sensor.read_mm.return_value = 150
    assert ObstacleMonitor(sensor).should_stop() is True

def test_continues_when_path_clear():
    sensor = Mock()
    sensor.read_mm.return_value = 1000
    assert ObstacleMonitor(sensor).should_stop() is False

def test_sequence_of_readings():
    sensor = Mock()
    sensor.read_mm.side_effect = [1000, 500, 100]
    monitor = ObstacleMonitor(sensor)
    assert [monitor.should_stop() for _ in range(3)] == [False, False, True]
    assert sensor.read_mm.call_count == 3
```

With the `pytest-mock` plugin, the `mocker` fixture auto-undoes patches after each test:

```python
def test_driver_uses_serial(mocker):
    fake_serial = mocker.patch("robot_control.driver.serial.Serial")
    fake_serial.return_value.readline.return_value = b"OK\n"
    from robot_control.driver import send_command   # hypothetical
    assert send_command("HOME") == "OK"
    fake_serial.return_value.write.assert_called_once_with(b"HOME\n")
```

Patch names where they are looked up (the consuming module), not where they are defined. Use `Mock(spec=RealClass)` or `create_autospec` so calls that do not match the real signature fail.

### Testing Time-Dependent and Control Logic

Control loops depend on `dt`. Pass time as a parameter or inject a clock instead of calling `time.time()` inside logic.

```python
# src/robot_control/pid.py
class PID:
    def __init__(self, kp, ki, kd, output_limits=(None, None)):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.lo, self.hi = output_limits
        self._integral = 0.0
        self._prev_error = None

    def update(self, setpoint: float, measurement: float, dt: float) -> float:
        error = setpoint - measurement
        self._integral += error * dt
        derivative = 0.0 if self._prev_error is None else (error - self._prev_error) / dt
        self._prev_error = error
        out = self.kp * error + self.ki * self._integral + self.kd * derivative
        if self.lo is not None:
            out = max(self.lo, out)
        if self.hi is not None:
            out = min(self.hi, out)
        return out
```

The discrete PID computed above is:

$$u_k = K_p e_k + K_i \sum_{j=0}^{k} e_j \, \Delta t + K_d \frac{e_k - e_{k-1}}{\Delta t}$$

```python
def test_output_saturates_at_upper_limit():
    pid = PID(kp=100.0, ki=0.0, kd=0.0, output_limits=(-10.0, 10.0))
    assert pid.update(setpoint=1.0, measurement=0.0, dt=0.01) == 10.0

def test_closed_loop_converges_on_simple_plant():
    pid = PID(kp=2.0, ki=0.5, kd=0.0)
    position, dt = 0.0, 0.01
    for _ in range(2000):
        command = pid.update(setpoint=1.0, measurement=position, dt=dt)
        position += command * dt          # first-order integrator plant
    assert position == pytest.approx(1.0, abs=0.02)
```

Testing a closed-loop simulation like this validates behavior (convergence) rather than implementation details; tolerances should be chosen from the expected dynamics, and results may vary with plant model and step size.

For scheduled behavior, a fake clock is more reliable than sleeping:

```python
class FakeClock:
    def __init__(self): self.t = 0.0
    def now(self): return self.t
    def advance(self, s): self.t += s
```

### Property-Based Testing (Optional Extension)

Libraries such as `hypothesis` integrate with pytest and generate many inputs automatically, which suits invariants like "forward kinematics output magnitude never exceeds $l_1 + l_2$".

```python
from hypothesis import given, strategies as st
import math

@given(t1=st.floats(-math.pi, math.pi), t2=st.floats(-math.pi, math.pi))
def test_reach_never_exceeds_link_sum(t1, t2):
    x, y = forward_kinematics_2link(t1, t2)
    assert math.hypot(x, y) <= 2.0 + 1e-9
```

### Async Code

For `asyncio`-based drivers (for example, telemetry streams), use the `pytest-asyncio` plugin.

```python
import pytest

@pytest.mark.asyncio
async def test_telemetry_stream_yields_frames(fake_stream):
    frames = [f async for f in fake_stream.frames(limit=3)]
    assert len(frames) == 3
```

Depending on the plugin version, you may need `asyncio_mode = "auto"` in the configuration to avoid decorating every test; check the plugin documentation for your installed version.

### Integration Testing with Simulators

Integration tests exercise several components together against a simulator or a hardware-in-the-loop rig. Keep them separate and gated by markers.

```python
# tests/integration/conftest.py
import pytest

def pytest_addoption(parser):
    parser.addoption("--run-hardware", action="store_true", default=False,
                     help="run tests that need physical hardware")

def pytest_collection_modifyitems(config, items):
    if config.getoption("--run-hardware"):
        return
    skip_hw = pytest.mark.skip(reason="need --run-hardware to run")
    for item in items:
        if "hardware" in item.keywords:
            item.add_marker(skip_hw)
```

This custom hook pattern ensures hardware tests never run by accident in CI. For safety, hardware fixtures should always tear down into a safe state (motors disabled, brakes engaged), even on failure.

```python
@pytest.fixture
def arm(request):
    arm = connect_real_arm()          # hypothetical
    arm.enable()
    yield arm
    arm.stop()
    arm.disable()
```

### Coverage, Timeouts, and Parallelism

```bash
pytest --cov=robot_control --cov-report=term-missing --cov-report=xml
pytest --timeout=30                 # requires pytest-timeout; fail hung tests
pytest -n auto                      # requires pytest-xdist; parallel workers
```

- Coverage shows executed lines, not correctness; treat it as a gap finder rather than a quality score.
- Timeouts protect CI from deadlocked control loops or blocked I/O.
- Parallel execution requires tests to be independent (no shared ports, files, or simulator instances).

### Configuration Reference

```toml
# pyproject.toml
[tool.pytest.ini_options]
minversion = "7.0"
testpaths = ["tests"]
pythonpath = ["src"]
addopts = "-ra --strict-markers --cov=robot_control --cov-report=term-missing"
timeout = 60
log_cli = true
log_cli_level = "INFO"
filterwarnings = [
    "error",
    "ignore::DeprecationWarning:third_party_lib.*",
]
markers = [
    "slow: long-running tests",
    "hardware: requires physical robot hardware",
    "sim: requires the simulator",
]
```

Equivalent settings can live in `pytest.ini`, `tox.ini`, or `setup.cfg`. Available options vary by pytest version.

### Test Lifecycle Diagram

```mermaid
flowchart TD
    A[pytest invoked] --> B[Read config: pyproject.toml / pytest.ini]
    B --> C[Load conftest.py files and plugins]
    C --> D[Collect tests by naming rules]
    D --> E[Apply -k / -m selection and markers]
    E --> F[For each test: resolve fixtures]
    F --> G[Setup fixtures by scope]
    G --> H[Run test body]
    H --> I{Assertion or exception?}
    I -->|pass| J[Record PASSED]
    I -->|fail| K[Record FAILED with introspection]
    J --> L[Teardown fixtures after yield]
    K --> L
    L --> M{More tests?}
    M -->|yes| F
    M -->|no| N[Session summary and exit code]
```

### Continuous Integration Example

```yaml
# .github/workflows/tests.yml
name: tests
on: [push, pull_request]
jobs:
  pytest:
    runs-on: ubuntu-latest
    strategy:
      matrix:
        python-version: ["3.10", "3.11", "3.12"]
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: ${{ matrix.python-version }}
      - run: pip install -e ".[test]"
      - run: pytest -m "not hardware" --cov=robot_control --cov-report=xml
```

### Best Practices

**Key Points**

- Name tests after behavior: `test_stops_when_obstacle_close`, not `test_1`.
- Keep each test focused on one behavior; use Arrange-Act-Assert structure.
- Make tests deterministic: seed random generators, inject clocks, avoid real sleeps.
- Separate fast unit tests from slow simulator and hardware tests using markers and directories.
- Prefer fakes and dependency injection over deep patching of internals.
- Use `pytest.approx` for all floating-point comparisons, with tolerances justified by the physics or sensor resolution.
- Test failure and safety paths (limits, timeouts, invalid sensor data), not only the happy path.
- Ensure hardware fixtures always leave devices in a safe state during teardown.
- Avoid inter-test dependencies; any test should pass when run alone or in any order.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Comparing floats with `==` | Flaky failures | `pytest.approx` |
| Patching where a name is defined | Patch has no effect | Patch where the name is looked up |
| Wide-scope fixtures with mutable state | Order-dependent failures | Reset state per test |
| Real `time.sleep` in tests | Slow, flaky suites | Fake clock or injected `dt` |
| Missing marker registration | Silent typos in markers | `--strict-markers` |
| Unmarked hardware tests in CI | CI failures or unsafe motion | Gate with option and marker |
| Testing implementation details | Brittle tests on refactor | Assert observable behavior |

### Conclusion

`pytest` gives robotics and automation projects a low-friction way to encode expectations about math, control logic, protocol handling, and safety behavior. Combining fixtures for setup, parametrization for coverage of edge cases, markers for test tiers, and mocks or simulators for hardware isolation yields a suite that runs quickly on a laptop and scales to hardware-in-the-loop verification. Exact behavior of plugins and configuration options can vary between versions, so verify against the documentation of your installed releases.

**Related Topics**

- Test doubles: mocks, stubs, fakes, and spies
- Property-based testing with Hypothesis
- Hardware-in-the-loop (HIL) and software-in-the-loop (SIL) testing
- ROS 2 testing with `launch_testing` and `pytest`
- Mutation testing with `mutmut`
- Continuous integration pipelines for robotics projects
- Test-driven development (TDD) for control software
- Fuzzing sensor and protocol parsers
- Snapshot and golden-file testing for trajectories
- Performance and real-time latency benchmarking (`pytest-benchmark`)
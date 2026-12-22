## Regression and Smoke Testing

Smoke testing and regression testing are two complementary verification practices. **Smoke testing** is a fast, shallow check that a build is stable enough to be worth testing further. **Regression testing** re-verifies previously working behavior after a change, so that new code does not silently break existing functionality. In robotics and automation, where a defect can damage hardware or endanger people, both practices act as automated safety nets around every code change.

### Definitions and Terminology

- **Smoke test** (also *build verification test*, *confidence test*, or *intake test*): a small suite exercising the most critical functionality of a build. The name comes from hardware engineering: power on the device and see whether smoke comes out. A failing smoke test means the build is rejected and deeper testing does not begin.
- **Regression test**: any test re-executed after a change to confirm that previously correct behavior is still correct. A *regression* is a defect where something that worked before no longer works.
- **Regression suite**: the accumulated collection of tests that guard existing behavior. It grows with every feature and every fixed defect.
- **Sanity test**: a narrow, targeted check (often after a bug fix) that one specific change behaves as intended. Definitions of "sanity" and "smoke" vary between organizations, so teams should document their own meanings.
- **Continuous Integration (CI)**: an automated process that builds and tests every proposed change, typically on each commit or pull request. Both test types are normally orchestrated by CI.

### Comparison

| Attribute | Smoke Testing | Regression Testing |
| --- | --- | --- |
| Primary question | "Is this build stable enough to test further?" | "Did this change break anything that used to work?" |
| Scope | Critical paths only: broad but shallow | Existing functionality: broad and deep (full or selected) |
| Trigger | Every build, deploy, or firmware flash | Every merge, nightly run, and pre-release |
| Typical duration | Seconds to a few minutes | Minutes to hours |
| Meaning of failure | Build is rejected outright | A specific behavior has regressed |
| Growth over time | Small, curated, kept stable | Grows with every feature and fixed defect |
| Automation level | Almost always fully automated | Automated, supplemented by exploratory testing |

**Key Points**

- Smoke tests act as a gate; regression tests act as a safety net.
- Smoke tests should be fast enough to run on every change without developers avoiding them.
- Regression tests should be deterministic, because a flaky regression suite loses the team's trust.
- Every fixed defect should leave behind a regression test that would have caught it.

### Why These Practices Matter in Robotics and Automation

Robotics software differs from typical application software in ways that raise the value of both practices:

- **Physical consequences**: A sign error in a velocity command can drive a robot into a wall rather than throw an exception.
- **Expensive and scarce hardware**: Test benches, robots, and sensors are shared and slow to reset, so catching defects in simulation first is economical.
- **Many interacting components**: Perception, planning, control, and drivers communicate through middleware, so a change in one component can alter the behavior of another.
- **Numerical and timing sensitivity**: Floating-point tolerances, sensor noise, and scheduling jitter can make behavior drift without any code change being obviously responsible.
- **Simulation versus reality gap**: Simulated tests are repeatable but incomplete; hardware tests are realistic but slow. A layered strategy uses both.

### Smoke Testing in Depth

#### Goals and Characteristics

A good smoke suite is:

1. **Fast**: [Inference] a common rule of thumb is a budget of roughly 5 minutes or less so it can run on every change.
2. **Broad**: it touches every major subsystem at least once.
3. **Shallow**: it checks that things start and respond, not that every edge case is correct.
4. **Stable**: it fails only for real problems, because a gate that fails spuriously blocks everyone.
5. **Actionable**: a failure message should immediately indicate which subsystem is broken.

#### Smoke Checklist for Robot Software

| Layer | Example Smoke Check |
| --- | --- |
| Build | Workspace compiles with no errors; packages install cleanly |
| Static | Linters and type checkers pass; message and interface definitions generate |
| Startup | The bringup launch file starts all nodes with no crashes within N seconds |
| Configuration | Parameter files load and validate against their schemas |
| Interfaces | Expected topics, services, and actions exist with the correct types |
| Data flow | Sensor topics (simulated) publish at roughly the expected rate |
| Actuation | A single small command produces the expected response in simulation |
| Safety | The emergency-stop path and command watchdog respond |
| Shutdown | Nodes exit cleanly with zero exit codes |

For physical hardware, a smoke test is usually a power-on self-test: sensors enumerate, the communication bus reports a heartbeat, and actuators respond at minimal torque. **Run hardware smoke tests with the robot in a safe state** (wheels lifted or on a stand, speed and torque limits reduced, emergency stop within reach).

#### Example: Smoke and Regression Markers with pytest

The following module is a small differential-drive kinematics library. It converts a desired linear and angular velocity into wheel speeds and scales both wheels proportionally when a limit is exceeded.

```python
# robot_core/drive.py
from dataclasses import dataclass


@dataclass(frozen=True)
class DriveConfig:
    wheel_radius_m: float = 0.05
    track_width_m: float = 0.30
    max_wheel_speed_rad_s: float = 20.0


class DifferentialDrive:
    def __init__(self, config: DriveConfig):
        if config.wheel_radius_m <= 0 or config.track_width_m <= 0:
            raise ValueError("Geometry parameters must be positive")
        self.config = config

    def wheel_speeds(self, linear_mps: float, angular_rad_s: float):
        r = self.config.wheel_radius_m
        b = self.config.track_width_m
        left = (linear_mps - angular_rad_s * b / 2.0) / r
        right = (linear_mps + angular_rad_s * b / 2.0) / r
        return self._saturate(left, right)

    def _saturate(self, left: float, right: float):
        limit = self.config.max_wheel_speed_rad_s
        peak = max(abs(left), abs(right))
        if peak <= limit:
            return left, right
        # Scale BOTH wheels by the same factor to preserve turn curvature.
        scale = limit / peak
        return left * scale, right * scale
```

Suppose an earlier version of `_saturate` clipped each wheel independently. That distorts the ratio between wheel speeds and therefore changes the robot's turning radius while at the speed limit. After the defect is fixed, a regression test locks in the correct behavior.

Markers are registered in `pytest.ini` so that `--strict-markers` can catch typos:

```ini
[pytest]
addopts = --strict-markers
markers =
    smoke: fast build-verification tests
    regression: tests guarding previously fixed defects
```

```python
# tests/test_drive.py
import pytest

from robot_core.drive import DifferentialDrive, DriveConfig


@pytest.fixture
def drive():
    return DifferentialDrive(DriveConfig())


# ---------- Smoke tests: broad, shallow, fast ----------
@pytest.mark.smoke
def test_drive_instantiates_with_default_config(drive):
    assert drive.config.wheel_radius_m > 0


@pytest.mark.smoke
def test_zero_command_yields_zero_speed(drive):
    assert drive.wheel_speeds(0.0, 0.0) == (0.0, 0.0)


@pytest.mark.smoke
def test_forward_command_moves_both_wheels_equally(drive):
    left, right = drive.wheel_speeds(0.5, 0.0)
    assert left == pytest.approx(right)
    assert left > 0


# ---------- Regression tests: each guards a past defect ----------
@pytest.mark.regression
def test_saturation_preserves_turn_ratio_issue_142(drive):
    # Unsaturated wheel speeds for (1.0 m/s, 2.0 rad/s) are 14 and 26 rad/s.
    left, right = drive.wheel_speeds(1.0, 2.0)
    assert max(abs(left), abs(right)) <= 20.0 + 1e-9
    assert left / right == pytest.approx(14.0 / 26.0)


@pytest.mark.regression
def test_nonpositive_wheel_radius_is_rejected_issue_157():
    with pytest.raises(ValueError):
        DifferentialDrive(DriveConfig(wheel_radius_m=0.0))
```

Selecting suites by marker:

```bash
pytest -m smoke --maxfail=1 -v
pytest -m regression -v
pytest -m "smoke or regression"
```

**Output**

The following is illustrative output for the smoke selection; exact formatting and timing vary by pytest version and machine.

```text
collected 5 items / 2 deselected / 3 selected

tests/test_drive.py::test_drive_instantiates_with_default_config PASSED  [ 33%]
tests/test_drive.py::test_zero_command_yields_zero_speed PASSED          [ 66%]
tests/test_drive.py::test_forward_command_moves_both_wheels_equally PASSED [100%]

======================= 3 passed, 2 deselected in 0.02s =======================
```

#### Example: ROS 2 Launch-Based Smoke Test

A startup smoke test launches a node and verifies that it reports readiness and exits cleanly. This pattern uses `launch_testing` with pytest. The package name, executable, and log message are placeholders, and API details can vary between ROS 2 distributions, so verify against the documentation for the distribution in use.

```python
import unittest

import launch
import launch_ros.actions
import launch_testing
import launch_testing.actions
import launch_testing.asserts
import pytest


@pytest.mark.launch_test
def generate_test_description():
    base_controller = launch_ros.actions.Node(
        package="my_robot_bringup",
        executable="base_controller",
        name="base_controller",
        output="screen",
    )
    return launch.LaunchDescription(
        [base_controller, launch_testing.actions.ReadyToTest()]
    )


class TestBaseControllerStartup(unittest.TestCase):
    def test_controller_reports_ready(self, proc_output):
        # ROS 2 loggers write to stderr by default.
        proc_output.assertWaitFor("controller ready", timeout=15, stream="stderr")


@launch_testing.post_shutdown_test()
class TestBaseControllerShutdown(unittest.TestCase):
    def test_exit_code_is_clean(self, proc_info):
        launch_testing.asserts.assertExitCodes(proc_info)
```

### Regression Testing in Depth

#### Types of Regression Testing

| Type | Description | When Used |
| --- | --- | --- |
| Corrective | Re-runs existing tests unchanged because the code change did not alter specifications | Refactoring, dependency bumps |
| Progressive | Adds or updates tests because requirements or specifications changed | New features, changed behavior |
| Retest-all | Re-executes the entire suite | Major releases, risky changes |
| Selective | Runs only tests affected by the change | Per-commit CI on large suites |
| Partial | Verifies the changed unit plus its dependents | Localized changes |
| Complete | Full suite after many accumulated changes | Pre-release, nightly |

#### Test Selection, Prioritization, and Minimization

As a suite grows, running everything on every commit becomes impractical. Three techniques manage this:

1. **Selection**: run only tests that exercise changed code, using dependency graphs, coverage maps, or *test impact analysis* (mapping source files to the tests that cover them).
2. **Prioritization**: order tests so the most likely or most important failures surface first (by failure history, risk, recent code churn, or coverage).
3. **Minimization**: remove redundant tests that add no coverage or fault-detection value.

A standard metric for prioritization quality is **APFD** (Average Percentage of Faults Detected). For a suite of $n$ tests and $m$ faults, where $TF_i$ is the position in the ordered suite of the first test that reveals fault $i$:

$$APFD = 1 - \frac{TF_1 + TF_2 + \dots + TF_m}{n \cdot m} + \frac{1}{2n}$$

Worked example: with $n = 5$ tests, $m = 3$ faults, and first-detection positions $TF = (1, 2, 4)$:

$$APFD = 1 - \frac{7}{15} + \frac{1}{10} \approx 0.633$$

A higher APFD means faults are detected earlier in the run.

#### What Belongs in a Robotics Regression Suite

- **Bug-reproduction tests**: one per fixed defect, named after the issue identifier.
- **Unit tests**: kinematics, filters, state machines, parsers, and coordinate transforms.
- **Integration tests**: multi-node interactions, message contracts, and parameter loading.
- **Golden (baseline) tests**: compare outputs, such as planned trajectories, against stored reference data within tolerances.
- **Recorded-data replay**: replay recorded sensor logs (for example, ROS 2 bag files) through perception or localization and compare outputs to expected results.
- **Simulation scenario tests**: scripted scenarios such as navigating a corridor, avoiding an obstacle, or docking, with pass/fail criteria such as goal reached, no collision, and time within bounds.
- **Hardware-in-the-Loop (HIL) tests**: real controller hardware connected to a simulated environment, usually run nightly or pre-release because of cost.

#### Example: Golden-Baseline Test with Numeric Tolerance

Floating-point outputs should never be compared with exact equality. NumPy's `allclose` criterion treats two values as equal when:

$$|a - b| \le atol + rtol \cdot |b|$$

```python
# robot_core/planner.py
import math


def plan_straight_line(start, goal, step_m):
    sx, sy = start
    gx, gy = goal
    dist = math.hypot(gx - sx, gy - sy)
    n = max(1, math.ceil(dist / step_m))
    return [
        (sx + (gx - sx) * i / n, sy + (gy - sy) * i / n)
        for i in range(n + 1)
    ]
```

```json
{
  "waypoints": [[0.0, 0.0], [0.5, 0.0], [1.0, 0.0], [1.5, 0.0], [2.0, 0.0]]
}
```

```python
# tests/test_planner_regression.py
import json
from pathlib import Path

import numpy as np
import pytest

from robot_core.planner import plan_straight_line

BASELINE = Path(__file__).parent / "baselines" / "straight_line_v1.json"


@pytest.mark.regression
def test_straight_line_plan_matches_baseline():
    plan = plan_straight_line(start=(0.0, 0.0), goal=(2.0, 0.0), step_m=0.5)
    expected = json.loads(BASELINE.read_text())["waypoints"]
    np.testing.assert_allclose(plan, expected, rtol=1e-6, atol=1e-9)
```

**Key Points**

- Baselines are versioned in source control, and changes to them are reviewed like code changes.
- Updating a baseline is a deliberate act: confirm that the new output is *correct*, not merely different.
- Choose tolerances from the physical or numerical meaning of the quantity, not by loosening until the test passes.

#### Replaying Recorded Data

```bash
# Play a recorded dataset and publish simulated time on /clock
ros2 bag play ./bags/corridor_nav_01 --clock
```

A node under test is started with `use_sim_time` set to `true` so it follows the replayed clock rather than the wall clock. A test harness subscribes to the node's outputs and compares them with expected values within tolerances. [Inference] Replay results may still vary slightly with message-delivery timing and scheduling, so assertions on replayed pipelines should tolerate small timing jitter.

### Determinism: The Foundation of Reliable Regression Suites

A regression test is only useful if a failure points to a real change in behavior. Practices that reduce nondeterminism:

- Seed every random number generator and record the seed in test output.
- Use a fixed simulation time step and simulated time instead of wall-clock `sleep` calls.
- Wait on conditions (a message received, a state reached) with timeouts instead of fixed delays.
- Isolate tests from each other: no shared global state, unique topic namespaces or domain identifiers per test run.
- Pin dependency and simulator versions in CI.
- Track and quarantine flaky tests rather than tolerating or silently retrying them.

### Placement in the CI/CD Pipeline

```mermaid
flowchart LR
    A["Commit / Pull Request"] --> B["Build + Static Checks"]
    B --> C{"Smoke Suite"}
    C -->|fail| X["Reject Build + Notify Author"]
    C -->|pass| D["Regression: Unit + Integration"]
    D --> E{"All Pass?"}
    E -->|no| X
    E -->|yes| F["Simulation Scenario Regression"]
    F --> G["Nightly: Hardware-in-the-Loop"]
    G --> H["Release Candidate"]
```

The ordering is deliberate: cheap, high-signal checks run first, so expensive stages only execute for builds that have already passed the gate.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-label="Smoke versus regression coverage">
<rect width="640" height="380" fill="#ffffff" />
<text x="320" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Smoke vs Regression Coverage (svg_diagram)</text>
<line x1="70" y1="330" x2="600" y2="330" stroke="#444444" stroke-width="2" />
<line x1="70" y1="50" x2="70" y2="330" stroke="#444444" stroke-width="2" />
<rect x="70" y="70" width="500" height="260" fill="#cfe8ff" fill-opacity="0.7" stroke="#1f6feb" stroke-width="2" stroke-dasharray="6 4" />
<rect x="70" y="70" width="110" height="260" fill="#ffd9a8" fill-opacity="0.9" stroke="#d9730d" stroke-width="2" />
<text x="125" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">Smoke</text>
<text x="125" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">shallow</text>
<text x="125" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">minutes</text>
<text x="375" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">Regression</text>
<text x="375" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">deep</text>
<text x="375" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">minutes to hours</text>
<text x="335" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Depth of verification →</text>
<text x="24" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222" transform="rotate(-90 24 190)">Breadth of features →</text>
</svg>

#### Example: GitHub Actions Workflow

CI configuration syntax and action versions change over time, so confirm them against current documentation.

```yaml
name: ci

on:
  pull_request:
  push:
    branches: [main]
  schedule:
    - cron: "0 2 * * *"   # nightly full regression

jobs:
  smoke:
    runs-on: ubuntu-latest
    timeout-minutes: 5
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.11"
      - run: pip install -e ".[test]"
      - run: pytest -m smoke --maxfail=1 -q

  regression:
    needs: smoke            # runs only if the smoke gate passes
    runs-on: ubuntu-latest
    timeout-minutes: 30
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.11"
      - run: pip install -e ".[test]"
      - run: pytest -m regression -q --junitxml=reports/regression.xml
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: regression-report
          path: reports/
```

### Workflow for Fixing a Defect with a Regression Test

1. **Reproduce**: write a test that fails because of the defect.
2. **Confirm the failure** is for the right reason (the assertion, not a setup error).
3. **Fix** the code with the smallest correct change.
4. **Confirm the test passes**, then run the surrounding suite.
5. **Label** the test with the issue identifier so its purpose remains discoverable.
6. **Decide placement**: keep it in the regression suite, and promote it to smoke only if it guards a critical-path failure that blocks all further testing.

### Metrics for Test Suite Health

| Metric | Definition | Use |
| --- | --- | --- |
| Suite duration | Wall-clock time per stage | Keep smoke within budget; trend regression time |
| Flake rate | Fraction of runs failing then passing with no code change | Trust in the suite |
| Defect escape rate | Fraction of defects found in production rather than before release | Effectiveness |
| Change failure rate | Fraction of deployments causing a failure | Overall quality signal |
| APFD | Prioritization quality (see formula above) | Ordering effectiveness |

Defect escape rate can be expressed as:

$$DER = \frac{D_{prod}}{D_{prod} + D_{pre}}$$

where $D_{prod}$ is the number of defects found after release and $D_{pre}$ is the number found before release.

### Common Pitfalls

- **Smoke suite bloat**: tests accumulate until the gate takes 30 minutes and developers bypass it. Enforce a time budget and demote slow tests.
- **Flaky tests tolerated**: automatic retries hide real intermittent defects such as race conditions. Quarantine and fix instead.
- **Over-mocking**: tests that mock every dependency pass even when real integrations are broken. Keep some tests that use real middleware or simulators.
- **Baseline rot**: golden files are regenerated without review, so the tests assert whatever the code currently does.
- **Testing implementation details**: tests break on harmless refactors, creating noise rather than signal.
- **Simulation-only confidence**: simulation does not model every real-world effect (friction, latency, sensor noise), so hardware-level checks remain necessary.
- **No test for fixed bugs**: the same defect reappears after a later change.
- **Unsafe hardware tests**: automated tests that command real actuators without speed limits, stands, or emergency-stop access.

### Best Practices Summary

- Gate every change with a fast, stable smoke suite before running anything expensive.
- Add a regression test with every defect fix.
- Make tests deterministic: seeded randomness, simulated time, condition-based waits.
- Use tolerance-based comparisons for numerical results.
- Order and select tests using impact analysis and failure history as the suite grows.
- Layer the strategy: unit, integration, simulation, then hardware-in-the-loop.
- Monitor suite duration and flake rate as first-class health indicators.
- Keep hardware tests safe by default, with reduced limits and physical safeguards.

**Conclusion**

Smoke testing answers "is this build worth testing?" within minutes, while regression testing answers "did this change break anything that used to work?" over a broader and deeper set of checks. Used together in a staged CI pipeline, they let robotics teams move quickly without repeatedly rediscovering old failures. The reliability of both depends on determinism, disciplined suite curation, and a habit of turning every defect into a permanent test.

**Related Topics**

- Test impact analysis and coverage-guided test selection
- Flaky test detection, quarantine, and root-cause analysis
- Property-based testing and fuzzing for control and parsing code
- Simulation-based scenario testing and scenario description languages
- Hardware-in-the-Loop (HIL) and Software-in-the-Loop (SIL) test architectures
- Continuous Integration pipeline design and test parallelization
- Golden-master and snapshot testing strategies
- Mutation testing for evaluating test suite quality
- Canary releases and staged rollouts for robot fleets
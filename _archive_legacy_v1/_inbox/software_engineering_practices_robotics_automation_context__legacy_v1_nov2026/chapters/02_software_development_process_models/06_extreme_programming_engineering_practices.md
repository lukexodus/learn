## Extreme Programming Engineering Practices


### Overview

**Extreme Programming (XP)** is an Agile software development methodology created by Kent Beck during his work on the Chrysler Comprehensive Compensation (C3) payroll project in the late 1990s and formalized in *Extreme Programming Explained: Embrace Change* (first edition 1999; second edition 2004). XP takes practices that are widely regarded as beneficial (code review, testing, integration, short feedback loops) and pushes them to "extreme" levels: if code review is good, review continuously through pair programming; if testing is good, test first and test everything automatically; if integration is good, integrate many times per day.

XP is distinguished from other Agile frameworks by its prescriptive focus on **engineering practices**. Where Scrum specifies roles and events and Kanban specifies flow controls, XP specifies how code is written, tested, integrated, and evolved. For this reason XP is frequently combined with Scrum or Kanban: the management framework governs planning and flow, while XP practices govern technical execution.

In robotics and automation, XP's engineering disciplines address recurring problems: brittle control code, integration failures between firmware and higher-level software, regressions after hardware changes, and knowledge concentrated in a single engineer. Adaptation is required where hardware access is limited, timing is real-time, or safety evidence is mandatory.

**Key Points**

- XP defines values, principles, and practices; the practices are the concrete, observable behaviors.
- The engineering practices (TDD, pair programming, continuous integration, refactoring, simple design, collective ownership, coding standards) reinforce one another, and dropping one weakens the others.
- Automated tests are the foundation that makes refactoring, collective ownership, and frequent integration safe.
- In hardware-coupled domains, practices are extended with simulation, hardware abstraction, hardware-in-the-loop testing, and safety-aware review.
- XP practices are compatible with regulated development when combined with traceability and formal verification gates, though acceptance varies by standard and certifying body.

---

### Values, Principles, and Practices

#### The Five Values

| Value | Meaning | Engineering Expression |
| --- | --- | --- |
| Communication | Information flows openly among team members and stakeholders | Pair programming, shared workspace, on-site customer |
| Simplicity | Do the simplest thing that could possibly work | Simple design, YAGNI (You Aren't Gonna Need It) |
| Feedback | Learn quickly from the system, the customer, and the team | Tests, continuous integration, short releases |
| Courage | Make hard decisions, such as deleting code or refactoring, without fear | Safety net of tests enables bold change |
| Respect | Team members care about one another and the project | Sustainable pace, collective ownership |

#### Practice Categories (Second Edition)

The second edition of *Extreme Programming Explained* groups practices into primary practices (a starting point) and corollary practices (adopted after primary practices are stable). The commonly cited catalog follows.

| Category | Practices |
| --- | --- |
| Primary: Programming and technical | Pair Programming, Test-First Programming, Incremental Design, Continuous Integration, Ten-Minute Build, Slack |
| Primary: Team and workspace | Sit Together, Whole Team, Informative Workspace, Energized Work |
| Primary: Planning | Stories, Weekly Cycle, Quarterly Cycle |
| Corollary | Real Customer Involvement, Incremental Deployment, Team Continuity, Shrinking Teams, Root-Cause Analysis, Shared Code, Code and Tests, Single Code Base, Daily Deployment, Negotiated Scope Contract, Pay-Per-Use |

The first-edition catalog of twelve practices remains widely taught and is used as the structure for this reference.

#### The Twelve Original Practices

| # | Practice | Category |
| --- | --- | --- |
| 1 | Planning Game | Planning |
| 2 | Small Releases | Planning |
| 3 | Metaphor | Design |
| 4 | Simple Design | Design |
| 5 | Testing (Test-Driven Development) | Coding |
| 6 | Refactoring | Coding |
| 7 | Pair Programming | Coding |
| 8 | Collective Ownership | Team |
| 9 | Continuous Integration | Integration |
| 10 | Sustainable Pace (40-Hour Week) | Team |
| 11 | On-Site Customer | Team |
| 12 | Coding Standards | Coding |

This reference concentrates on the engineering practices (5, 6, 7, 8, 9, 12, and 4) and addresses the planning and team practices where they interact with engineering.

#### Practice Interdependence

```mermaid
flowchart TD
    T[Test-Driven Development] --> R[Refactoring]
    T --> CI[Continuous Integration]
    T --> CO[Collective Ownership]
    R --> SD[Simple Design]
    SD --> R
    P[Pair Programming] --> CS[Coding Standards]
    P --> CO
    CI --> SR[Small Releases]
    CS --> CO
    CO --> R
    SR --> FB[Customer Feedback]
    FB --> PG[Planning Game]
    PG --> SR
```

Tests enable safe refactoring and safe collective ownership. Pair programming spreads standards and knowledge. Continuous integration and small releases produce fast feedback that feeds the planning game.

---

### Test-Driven Development (TDD)

#### Definition

**Test-Driven Development** is a discipline in which automated tests are written before the production code they verify. The cycle is commonly described as Red, Green, Refactor:

1. **Red**: write a small failing test that specifies the next increment of behavior.
2. **Green**: write the minimum production code that makes the test pass.
3. **Refactor**: improve the structure of the code and tests while all tests remain green.

```mermaid
flowchart LR
    R[Red: write a failing test] --> G[Green: make it pass with minimal code]
    G --> F[Refactor: clean up, tests stay green]
    F --> R
```

#### Test Types in XP

| Test Type | Written By | Purpose | Speed |
| --- | --- | --- | --- |
| Unit tests | Programmers | Verify individual units of behavior in isolation | Milliseconds |
| Integration tests | Programmers | Verify collaboration between components | Seconds |
| Acceptance (customer) tests | Customer with programmers | Verify stories meet stakeholder expectations | Seconds to minutes |
| System and simulation tests | Team | Verify end-to-end behavior in simulation or on rigs | Minutes to hours |

#### Worked Example: TDD for a Velocity Ramp Limiter

**Goal**: implement a limiter that restricts the change in commanded velocity per control tick (an acceleration limit), a common requirement in robot motion control.

**Step 1 (Red)**: write the first test.

```python
# test_ramp_limiter.py
from ramp_limiter import RampLimiter

def test_output_starts_at_zero_and_steps_toward_target():
    limiter = RampLimiter(max_delta_per_tick=0.1)
    assert limiter.update(target=1.0) == 0.1
```

Running the test fails because `ramp_limiter` does not exist.

**Step 2 (Green)**: write the minimum code.

```python
# ramp_limiter.py
class RampLimiter:
    def __init__(self, max_delta_per_tick: float):
        self.max_delta = max_delta_per_tick
        self.current = 0.0

    def update(self, target: float) -> float:
        self.current += self.max_delta
        return self.current
```

The test passes, although the implementation is deliberately naive.

**Step 3 (Red again)**: add tests that force generalization.

```python
def test_output_does_not_overshoot_target():
    limiter = RampLimiter(max_delta_per_tick=0.4)
    limiter.update(target=0.5)
    assert limiter.update(target=0.5) == 0.5

def test_ramps_downward_toward_negative_target():
    limiter = RampLimiter(max_delta_per_tick=0.1)
    assert limiter.update(target=-1.0) == -0.1

def test_rejects_non_positive_step():
    import pytest
    with pytest.raises(ValueError):
        RampLimiter(max_delta_per_tick=0.0)
```

**Step 4 (Green)**: generalize the implementation.

```python
class RampLimiter:
    def __init__(self, max_delta_per_tick: float):
        if max_delta_per_tick <= 0:
            raise ValueError("max_delta_per_tick must be positive")
        self.max_delta = max_delta_per_tick
        self.current = 0.0

    def update(self, target: float) -> float:
        error = target - self.current
        step = max(-self.max_delta, min(error, self.max_delta))
        self.current += step
        return self.current
```

**Step 5 (Refactor)**: extract the clamp into a named helper, keeping all tests green.

```python
def _clamp(value: float, low: float, high: float) -> float:
    return max(low, min(value, high))

class RampLimiter:
    def __init__(self, max_delta_per_tick: float):
        if max_delta_per_tick <= 0:
            raise ValueError("max_delta_per_tick must be positive")
        self.max_delta = max_delta_per_tick
        self.current = 0.0

    def update(self, target: float) -> float:
        step = _clamp(target - self.current, -self.max_delta, self.max_delta)
        self.current += step
        return self.current
```

**Output**

```plaintext
============================= test session starts ==============================
collected 4 items

test_ramp_limiter.py ....                                                [100%]

============================== 4 passed in 0.02s ===============================
```

#### Test Doubles for Hardware Isolation

Tests must run quickly and without physical hardware, so hardware interactions are replaced with **test doubles**.

| Double | Behavior | Robotics Use |
| --- | --- | --- |
| Dummy | Fills a parameter, never used | Placeholder logger |
| Stub | Returns canned answers | Encoder that always returns a fixed position |
| Fake | Simplified working implementation | Simulated drive with basic kinematics |
| Mock | Verifies expected interactions | Verify the safety stop command was sent exactly once |
| Spy | Records calls for later inspection | Record commands issued to a gripper |

**Example**: Using a mock to verify safety behavior.

```python
from unittest.mock import Mock

class Supervisor:
    def __init__(self, drive):
        self.drive = drive

    def on_light_curtain(self, interrupted: bool):
        if interrupted:
            self.drive.stop()

def test_light_curtain_triggers_drive_stop():
    drive = Mock()
    supervisor = Supervisor(drive)
    supervisor.on_light_curtain(True)
    drive.stop.assert_called_once()

def test_no_stop_when_curtain_clear():
    drive = Mock()
    supervisor = Supervisor(drive)
    supervisor.on_light_curtain(False)
    drive.stop.assert_not_called()
```

#### Testing in Robotics: Practical Notes

| Concern | Guidance |
| --- | --- |
| Real-time timing | Unit tests verify logic; timing budgets are verified with dedicated timing tests on target hardware or processor-in-the-loop setups |
| Floating-point comparisons | Use tolerances (for example, `pytest.approx`) rather than exact equality |
| Non-determinism | Seed random generators, inject clocks, and avoid wall-clock time in unit tests |
| Sensor noise | Test the algorithm with deterministic synthetic noise sequences |
| Hardware-dependent behavior | Cover with hardware-in-the-loop or bench tests in addition to unit tests |

**Example**: Injecting a clock to make time-dependent logic testable.

```python
class WatchdogTimer:
    def __init__(self, timeout_s: float, clock):
        self.timeout_s = timeout_s
        self.clock = clock
        self.last_kick = clock()

    def kick(self):
        self.last_kick = self.clock()

    def expired(self) -> bool:
        return (self.clock() - self.last_kick) > self.timeout_s

def test_watchdog_expires_after_timeout():
    now = [0.0]
    wd = WatchdogTimer(timeout_s=0.5, clock=lambda: now[0])
    now[0] = 0.4
    assert not wd.expired()
    now[0] = 0.6
    assert wd.expired()
```

#### Test Pyramid

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" font-family="sans-serif" font-size="13">
<title>Test Pyramid for Robotics Software (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Test Pyramid for Robotics Software (svg_diagram)</text>
<polygon points="350,50 470,110 230,110" fill="#fee2e2" stroke="#991b1b" />
<text x="350" y="95" text-anchor="middle">HIL and Field</text>
<polygon points="230,110 470,110 540,170 160,170" fill="#fef9c3" stroke="#854d0e" />
<text x="350" y="146" text-anchor="middle">System and Simulation Tests</text>
<polygon points="160,170 540,170 610,230 90,230" fill="#dbeafe" stroke="#1e40af" />
<text x="350" y="206" text-anchor="middle">Integration Tests</text>
<polygon points="90,230 610,230 680,300 20,300" fill="#dcfce7" stroke="#166534" />
<text x="350" y="270" text-anchor="middle">Unit Tests (many, fast, cheap)</text>
<text x="350" y="326" text-anchor="middle" font-size="11">Fewer, slower, costlier tests toward the top</text>
</svg>

---

### Refactoring

#### Definition

**Refactoring** is the disciplined restructuring of existing code to improve its internal design without changing its observable behavior. Martin Fowler's *Refactoring: Improving the Design of Existing Code* (first edition 1999, second edition 2018) catalogs named refactorings, each performed as a sequence of small, behavior-preserving steps verified by tests.

#### Preconditions

- A trustworthy automated test suite that detects behavior changes.
- Small steps, with tests run after each step.
- Version control, so failed steps are easy to revert.
- Refactoring is separated from feature work: do not change behavior and structure in the same step.

#### Code Smells and Corresponding Refactorings

| Code Smell | Description | Common Refactoring |
| --- | --- | --- |
| Long Function | Function does too much | Extract Function |
| Duplicated Code | Same logic in multiple places | Extract Function, Pull Up Method |
| Large Class | Class has too many responsibilities | Extract Class |
| Long Parameter List | Many parameters passed together | Introduce Parameter Object |
| Primitive Obsession | Raw primitives instead of domain types | Replace Primitive with Object |
| Magic Numbers | Unexplained literals | Replace Magic Literal with Named Constant |
| Feature Envy | Method uses another class's data more than its own | Move Function |
| Shotgun Surgery | One change requires edits in many places | Move Function, Inline Class |
| Switch Statements on type | Repeated conditionals on type codes | Replace Conditional with Polymorphism |

#### Worked Example: Extract Function and Named Constants

**Before**: a controller function with magic numbers and mixed responsibilities.

```python
def control_step(pos, target, vel):
    err = target - pos
    cmd = 2.5 * err - 0.8 * vel
    if cmd > 1.5:
        cmd = 1.5
    if cmd < -1.5:
        cmd = -1.5
    return cmd
```

**After**: named constants, extracted helpers, and clear intent (behavior unchanged).

```python
KP = 2.5
KD = 0.8
MAX_CMD = 1.5

def _saturate(value: float, limit: float) -> float:
    return max(-limit, min(value, limit))

def _pd_command(error: float, velocity: float) -> float:
    return KP * error - KD * velocity

def control_step(position: float, target: float, velocity: float) -> float:
    error = target - position
    return _saturate(_pd_command(error, velocity), MAX_CMD)
```

A characterization test written before refactoring pins the existing behavior.

```python
import pytest

@pytest.mark.parametrize("pos,target,vel,expected", [
    (0.0, 0.2, 0.0, 0.5),
    (0.0, 5.0, 0.0, 1.5),
    (0.0, -5.0, 0.0, -1.5),
    (1.0, 1.0, 0.5, -0.4),
])
def test_control_step_matches_previous_behavior(pos, target, vel, expected):
    assert control_step(pos, target, vel) == pytest.approx(expected)
```

#### Refactoring in Safety-Relevant Code

Behavior-preserving changes still alter the code that certification evidence refers to. Teams working under safety standards usually route refactors of safety-related modules through change control, re-run the full verification suite, and update traceability records. Requirements for re-verification after refactoring vary by standard and project safety plan.

---

### Pair Programming

#### Definition

In **pair programming**, two programmers work together at one workstation (or shared remote session) on the same task. Roles alternate:

| Role | Responsibility |
| --- | --- |
| Driver | Types code and focuses on the tactical details of the current line or function |
| Navigator | Reviews continuously, thinks about direction, edge cases, design, and the next steps |

#### Pairing Styles

| Style | Description | Typical Use |
| --- | --- | --- |
| Driver and Navigator | Classic role split with periodic swaps | General development |
| Ping-Pong | One writes a failing test, the other makes it pass, then roles swap | TDD-focused sessions |
| Strong-Style | The navigator's ideas must pass through the driver's hands | Knowledge transfer to less experienced developers |
| Mob Programming | Whole team works on one task at one computer | Complex problems, onboarding, cross-discipline alignment |
| Remote Pairing | Shared editor or screen with voice or video | Distributed teams |

#### Benefits and Costs

| Reported Benefits | Reported Costs |
| --- | --- |
| Continuous code review reduces defects | Two people on one task, apparent reduction in raw output |
| Knowledge spreads across the team | Fatigue if pairing is continuous all day |
| Fewer knowledge silos and lower bus factor | Personality mismatches can reduce effectiveness |
| Better design through discussion | Requires supportive workspace and tooling |
| Faster onboarding | Overhead for trivial or highly individual tasks |

Empirical studies on pair programming report mixed results on productivity and quality, and outcomes depend on task complexity, pair experience, and context [Unverified as a universal claim; consult current empirical literature].

#### Hardware and Robotics Considerations

- Pair when working on hardware bring-up: one person operates the robot or rig, the other reads logs and watches for anomalies. This also acts as a safety practice, since a second observer is present during motion tests.
- Cross-discipline pairing (firmware with mechanical or electrical) surfaces interface assumptions early.
- Remote pairing is limited when physical access to the rig is required; use camera streams, shared terminals, and recorded logs.

---

### Continuous Integration (CI)

#### Definition

**Continuous Integration** is the practice of merging every developer's work into a shared mainline frequently (at least daily, ideally many times per day), with each integration verified by an automated build and test run. The goal is to detect integration problems while they are small and their causes obvious.

#### Core Rules

| Rule | Rationale |
| --- | --- |
| Maintain a single source repository | One authoritative mainline |
| Automate the build | Anyone can build with one command |
| Make the build self-testing | Every build runs the automated tests |
| Commit to mainline every day | Limit divergence and merge pain |
| Every commit triggers a build | Fast feedback on every change |
| Keep the build fast (the "ten-minute build") | Slow builds discourage integration |
| Fix broken builds immediately | A red mainline blocks the whole team |
| Test in a clone of production (or a faithful simulation) | Reduce environment surprises |

#### Robotics Pipeline

Robotics CI pipelines often layer stages of increasing cost and fidelity, so fast feedback arrives early and scarce hardware is reserved for later stages.

```mermaid
flowchart LR
    A[Commit] --> B[Build and Static Analysis]
    B --> C[Unit Tests]
    C --> D[SIL Simulation Tests]
    D --> E[Package Artifacts]
    E --> F[HIL or Bench Tests, gated or nightly]
    F --> G[Mainline Green]
    B -.->|Fail| X[Fix Immediately]
    C -.->|Fail| X
    D -.->|Fail| X
```

**Example**: A CI workflow with fast and slow stages (GitHub Actions syntax).

```yaml
name: ci
on:
  push:
    branches: [main]
  pull_request:
  schedule:
    - cron: "0 3 * * *"

jobs:
  build_and_unit:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug
      - run: cmake --build build --parallel
      - run: ctest --test-dir build --output-on-failure
      - run: clang-tidy -p build src/*.cpp

  sil_simulation:
    needs: build_and_unit
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: make sil-tests

  hil_bench:
    if: github.event_name == 'schedule' || github.ref == 'refs/heads/main'
    needs: sil_simulation
    runs-on: [self-hosted, hil-rig-1]
    concurrency:
      group: hil-rig-1
      cancel-in-progress: false
    steps:
      - uses: actions/checkout@v4
      - run: make hil-tests
```

#### Practices That Support CI

| Practice | Contribution |
| --- | --- |
| Trunk-based development | Short-lived branches, frequent merges |
| Feature flags | Merge incomplete features safely |
| Automated quality gates | Static analysis, formatting, coverage thresholds |
| Build caching | Keeps builds within the ten-minute goal |
| Reproducible environments | Containers or pinned toolchains eliminate "works on my machine" |
| Flaky test policy | Quarantine and fix nondeterministic tests promptly |

**Example**: Reproducible build environment as a container definition.

```dockerfile
FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    build-essential cmake ninja-build clang-tidy python3 python3-pip \
    && rm -rf /var/lib/apt/lists/*

RUN pip3 install pytest numpy

WORKDIR /workspace
```

#### Ten-Minute Build Budget

| Stage | Target Duration |
| --- | --- |
| Compile | Under 3 minutes |
| Unit tests | Under 2 minutes |
| Static analysis | Under 2 minutes |
| SIL smoke tests | Under 3 minutes |

Longer-running suites (full simulation regression, HIL, long-duration soak tests) run on a schedule or on merge to mainline rather than blocking every commit. Targets are guidelines rather than fixed requirements.

---

### Simple Design and Incremental Design

#### The Four Rules of Simple Design

Attributed to Kent Beck, in priority order, code has simple design when it:

1. Passes all the tests.
2. Reveals intent (is easy to read and understand).
3. Contains no duplication.
4. Has the fewest elements (classes, methods, lines) needed to satisfy the first three.

#### YAGNI and Incremental Design

**YAGNI** ("You Aren't Gonna Need It") warns against building features or generality before they are needed. **Incremental design** means design is done continuously in small steps, guided by tests and refactoring, instead of being fixed up front.

| Approach | Description | Risk |
| --- | --- | --- |
| Big design up front | Full architecture defined before coding | Design becomes obsolete as knowledge grows |
| Incremental design | Design emerges and is refined with each story | Architecture drift without deliberate attention |
| Hybrid | Minimal architectural runway plus incremental detail | Requires judgment about which decisions are costly to reverse |

XP does not forbid architectural thinking. Decisions that are expensive to reverse, such as real-time model, communication middleware, safety architecture, and hardware interfaces, warrant deliberate early attention even when detailed design remains incremental.

#### Metaphor

The original **System Metaphor** practice provides a shared story or naming vocabulary describing how the system works, helping the team communicate about architecture. In later formulations the practice is often replaced by an emphasis on shared vocabulary and lightweight architecture description.

**Example**: A shared vocabulary in code and documentation for a pick-and-place system, such as *Planner*, *Executor*, *Supervisor*, and *Cell*, used consistently in names, tests, and conversations.

---

### Collective Ownership and Coding Standards

#### Collective Code Ownership

Any team member may change any part of the code base when needed, and everyone shares responsibility for its quality. This avoids bottlenecks on individual owners and knowledge silos. It is safe only when supported by tests, continuous integration, pair programming, and shared coding standards.

| Practice Supporting Collective Ownership | Purpose |
| --- | --- |
| Automated tests | Catch unintended side effects of changes anywhere |
| Continuous integration | Detect integration breakage quickly |
| Pair rotation | Spread knowledge of all modules |
| Coding standards | Make any code readable to any team member |
| Code review (through pairing or pull requests) | Maintain quality across owners |

In regulated or safety-critical projects, formal ownership for specific safety-related components may still be required (for example, designated reviewers or approval roles), which coexists with a shared-ownership culture through review and approval gates.

#### Coding Standards

A coding standard is a team-agreed set of conventions covering naming, formatting, structure, and language usage. The team adopts and evolves it collectively, and automation enforces it wherever possible.

| Area | Example Convention |
| --- | --- |
| Naming | Units in names: `timeout_ms`, `angle_rad` |
| Formatting | Automated formatter (for example, `clang-format`, `black`) |
| Language subset | Restrictions for embedded or safety-related code (for example, MISRA C or MISRA C++, CERT C) |
| Error handling | Explicit return codes or a consistent exception policy |
| Comments | Explain intent and constraints, not the obvious |
| Units and frames | Explicit coordinate frame and unit conventions for robotics math |

**Example**: Automated enforcement configuration.

```yaml
# .pre-commit-config.yaml
repos:
  - repo: https://github.com/psf/black
    rev: 24.4.2
    hooks:
      - id: black
  - repo: https://github.com/pre-commit/mirrors-clang-format
    rev: v18.1.5
    hooks:
      - id: clang-format
        types_or: [c, c++]
```

Versions shown are illustrative and should be pinned to currently supported releases.

**Example**: Naming that encodes units and frames prevents a common class of robotics defects.

```cpp
// Ambiguous
double speed;
double angle;

// Clear
double linear_speed_m_per_s;
double joint_angle_rad;
Pose  tool_pose_in_base_frame;
```

---

### Planning and Team Practices That Support Engineering

#### Planning Game and Stories

Customers write **user stories** describing desired behavior; programmers estimate effort; the team plans releases and iterations by negotiating scope. Stories are small, independently testable, and valuable to a stakeholder.

**Example**: Story with acceptance criteria that convert directly into automated tests.

```plaintext
Story: As a cell operator, I want the robot to stop when the light curtain is interrupted,
so that I can safely enter the workspace.

Acceptance criteria:
  1. When the light curtain input opens during motion, commanded velocity reaches zero
     within the timing budget defined in the safety requirements.
  2. The controller remains stopped until an explicit reset is performed.
  3. An event is logged with a timestamp and the input source.
```

#### Small Releases

The system is released in the smallest useful increments, frequently. In robotics, releases may target simulation first, then bench rigs, then restricted cells, then production.

#### Sustainable Pace

Teams avoid chronic overtime because tired developers produce more defects. This is especially important for work that touches physical machinery, where fatigue increases the risk of unsafe operation.

#### On-Site Customer (Real Customer Involvement)

A representative of the users (operator, process engineer, safety officer) is available to the team for daily clarification. Where a fully on-site customer is impractical, teams schedule frequent structured touchpoints such as demos on the rig.

#### Whole Team and Sit Together

The team includes the skills needed to deliver. In mechatronic products this often means embedding or closely coordinating with mechanical and electrical engineers, and colocating around the test rig where possible.

---

### XP Engineering Practices in Robotics and Automation

#### Adaptation Table

| XP Practice | Domain Challenge | Adaptation |
| --- | --- | --- |
| TDD | Hardware unavailable during development | Hardware abstraction layer, fakes, simulators, hardware-in-the-loop tests |
| Refactoring | Regression risk in control loops | Characterization tests, simulation regression suites, staged rollout |
| Pair programming | Physical rig time is scarce and risky | Pair at the rig (operator plus observer), remote pair for simulation work |
| Continuous integration | Hardware tests are slow and scarce | Layered pipeline, rig scheduling, nightly HIL runs |
| Simple design | Real-time and safety constraints require early architecture | Minimal architectural runway for costly-to-reverse decisions |
| Collective ownership | Safety-related modules need formal accountability | Shared code plus designated reviewers and approval gates |
| Coding standards | Embedded subsets and safety guidelines | Standards enforced by static analysis and CI |
| Small releases | Physical deployment risk | Staged environments and incremental rollout |

#### Hardware Abstraction as an Enabler of XP Practices

A hardware abstraction layer allows TDD, CI, and refactoring to proceed without physical devices.

**Example**: Interface with real and simulated implementations, verified by the same tests.

```cpp
class IRangeSensor {
public:
    virtual ~IRangeSensor() = default;
    virtual bool read_distance_m(double& out) = 0;
};

class FakeRangeSensor : public IRangeSensor {
public:
    explicit FakeRangeSensor(double value) : value_(value) {}
    bool read_distance_m(double& out) override { out = value_; return true; }
private:
    double value_;
};

bool obstacle_too_close(IRangeSensor& sensor, double threshold_m) {
    double d = 0.0;
    if (!sensor.read_distance_m(d)) return true;   // fail safe on read failure
    return d < threshold_m;
}
```

```cpp
#include <catch2/catch_test_macros.hpp>

TEST_CASE("Obstacle inside threshold is flagged") {
    FakeRangeSensor sensor(0.2);
    REQUIRE(obstacle_too_close(sensor, 0.5));
}

TEST_CASE("Obstacle outside threshold is not flagged") {
    FakeRangeSensor sensor(1.2);
    REQUIRE_FALSE(obstacle_too_close(sensor, 0.5));
}
```

#### Compatibility with Regulated Development

XP practices generate artifacts valuable for certification: automated tests are executable verification evidence, version control provides configuration history, CI logs document repeatable builds, and pair or pull-request review documents peer review. Gaps typically involve formal requirements traceability, independent verification and validation, and documented safety analysis, which teams add as explicit backlog items and process steps. Acceptance of Agile and XP within a given standard (for example IEC 61508, ISO 26262, IEC 62304, DO-178C) varies by standard, edition, and certifying body [Unverified for any specific project without checking the current requirements].

---

### Measuring XP Engineering Health

| Indicator | What It Shows | Caution |
| --- | --- | --- |
| Build duration | Fitness of the ten-minute build | Track trend, not absolutes |
| Time to fix a broken build | Discipline around mainline health | Aim for minutes |
| Test count and runtime | Growth and speed of the safety net | Count alone is not quality |
| Code coverage | Portion of code exercised by tests | High coverage does not guarantee meaningful tests |
| Mutation score | Ability of tests to detect injected faults | Costly to compute; use selectively |
| Defect escape rate | Defects found after release versus before | Lagging indicator |
| Integration frequency | How often work reaches mainline | Daily or more is typical target |
| Pairing or review coverage | Share of changes with a second pair of eyes | Quality of review matters more than the ratio |
| Refactoring debt indicators | Static analysis trends such as complexity and duplication | Use as signals, not targets |

Metrics used as individual performance targets tend to distort behavior [Inference, based on widely reported industry experience rather than controlled studies].

---

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Adopting some XP practices without their supporting practices | Refactoring without tests causes regressions; collective ownership without standards causes chaos | Adopt the reinforcing set together, starting with tests and CI |
| Tests that are slow or flaky | Developers stop running them | Keep unit tests fast, quarantine and fix flaky tests |
| Testing implementation details | Tests break on every refactoring | Test behavior through public interfaces |
| Over-mocking | Tests pass while real integrations fail | Combine mocks with integration and HIL tests |
| Skipping the refactor step in TDD | Design decays despite passing tests | Treat refactoring as a mandatory step of the cycle |
| Mandatory, unbroken pairing all day | Fatigue and resentment | Pair by task type, allow solo time for exploration and rest |
| Broken mainline left unattended | Team velocity collapses | Fix-first policy; automated notifications |
| Simple design misread as no design | Costly rework on hard-to-reverse decisions | Identify and decide costly-to-reverse architecture early |
| Simulation drift from real hardware | Passing tests, failing on the rig | Calibrate simulators against bench data, track escaped defects |
| Ignoring safety evidence | Certification gaps discovered late | Include traceability and safety review in the Definition of Done |

---

### Adopting XP Engineering Practices Incrementally

A staged adoption path reduces disruption and builds the supporting practices in a sensible order.

| Stage | Focus | Practices |
| --- | --- | --- |
| 1 | Establish the safety net | Version control, automated build, unit tests for new code, coding standard with formatter |
| 2 | Shorten feedback | Continuous integration on every commit, ten-minute build target, broken-build policy |
| 3 | Improve design safely | Refactoring with characterization tests, TDD for new features, simple design rules |
| 4 | Spread knowledge | Pairing on complex or risky work, pair rotation, collective ownership |
| 5 | Extend to hardware | HAL and simulators, SIL and HIL stages, rig scheduling |
| 6 | Integrate with compliance | Traceability links, safety review gates, evidence generation from CI |

**Example**: Characterization tests around legacy code before refactoring.

```python
def test_legacy_scaling_function_characterization():
    # Captured from current behavior of legacy code; not necessarily "correct",
    # but pinning it allows safe refactoring.
    assert legacy_scale(0) == 0
    assert legacy_scale(100) == 1023
    assert legacy_scale(50) == 511
```

**Conclusion**

Extreme Programming's engineering practices form a mutually reinforcing system: automated tests and test-driven development create the safety net; continuous integration and small releases shorten feedback; refactoring and simple design keep the code adaptable; pair programming, collective ownership, and coding standards spread knowledge and maintain consistency. In robotics and automation, these practices are extended through hardware abstraction, simulation, layered CI pipelines with hardware-in-the-loop stages, and safety-aware review and traceability. Effectiveness depends on adopting the supporting practices together, keeping feedback fast, and adapting the disciplines to the constraints of real-time behavior, scarce hardware, and regulatory evidence; outcomes vary with team maturity and organizational context.

**Related Topics**

- Test-Driven Development and Behavior-Driven Development
- Refactoring Catalogs and Legacy Code Characterization
- Continuous Integration and Continuous Delivery for Robotics
- Trunk-Based Development and Feature Flags
- Hardware Abstraction Layers, Simulation, and Digital Twins
- Software-in-the-Loop and Hardware-in-the-Loop Testing
- Mob Programming and Remote Pairing
- Static Analysis and Coding Standards for Embedded Systems (MISRA, CERT)
- Scrum and Kanban Combined with XP Practices
- Agile Practices in Safety-Critical and Regulated Development
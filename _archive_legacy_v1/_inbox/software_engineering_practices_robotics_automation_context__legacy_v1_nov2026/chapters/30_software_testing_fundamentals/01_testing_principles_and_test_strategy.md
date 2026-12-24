## Testing Principles and Test Strategy


### Scope and Motivation

**Software testing** is the process of executing, inspecting, or analyzing a software artifact to evaluate whether it meets its requirements, to detect defects, and to build justified confidence in its quality. A **test strategy** is the high-level, organization- or product-wide approach that defines *what* will be tested, *at which levels*, *with which techniques*, *using which environments and tools*, and *how results will drive decisions*. A **test plan** instantiates the strategy for a specific project or release, and **test cases** are the concrete executable artifacts beneath it.

In robotics and automation, testing carries unusual weight because software controls physical actuators, interacts with humans, depends on noisy sensors, and runs on timing-sensitive, resource-constrained hardware. A defect may manifest not as a wrong value on a screen but as a collision, a dropped payload, or a safety stop at the wrong moment.

| Concern | Why testing is harder in robotics and automation |
| --- | --- |
| Physical consequences | Failures can damage equipment or injure people, so some tests cannot be run on real hardware until risk is reduced |
| Nondeterminism | Sensor noise, scheduling jitter, and asynchronous middleware cause run-to-run variation |
| Environment dependence | Behavior depends on lighting, friction, payloads, floor conditions, and other uncontrolled factors |
| Hardware availability | Robots are scarce and slow to reset; tests compete for lab time |
| Timing and concurrency | Race conditions and deadline misses appear only under specific load and timing |
| Long and rare failure modes | Rare events (sensor dropout, network partition, battery sag) must be provoked deliberately |
| Integration breadth | Perception, planning, control, middleware, drivers, and firmware interact |
| Regulatory and safety evidence | Functional-safety and machinery standards demand traceable verification evidence |

### Core Terminology

| Term | Definition |
| --- | --- |
| **Error** | A human mistake (misreading a requirement, a coding slip) |
| **Defect / fault / bug** | A flaw in an artifact that may cause a failure |
| **Failure** | Observable deviation of actual behavior from expected behavior |
| **Verification** | Checking that the product is built correctly against its specification ("are we building the product right?") |
| **Validation** | Checking that the product meets real user needs in its intended environment ("are we building the right product?") |
| **Test oracle** | The mechanism that determines whether an observed result is correct (expected values, a reference model, invariants, a human) |
| **Test condition** | An aspect of the system that could be tested (a feature, a quality attribute, a structural element) |
| **Test case** | Preconditions, inputs, actions, and expected results for a specific condition |
| **Test suite** | A collection of test cases run together |
| **Test harness** | Infrastructure (drivers, stubs, mocks, fixtures, data) that executes tests and records outcomes |
| **Coverage** | The degree to which a defined set of items (requirements, code, scenarios) has been exercised |
| **Flaky test** | A test that passes and fails on the same code without a relevant change |
| **Regression** | A previously working behavior that stops working after a change |

The causal chain is: **error → defect → failure**. Not every defect produces a failure, since a defect in code that is never executed, or whose effects are masked, stays latent.

### Seven Fundamental Testing Principles

These principles are widely cited in testing literature and in certification syllabi such as those of the ISTQB (International Software Testing Qualifications Board). Wording differs between sources.

#### 1. Testing Shows the Presence of Defects, Not Their Absence

Testing can demonstrate that defects exist, but no finite test set can prove that none remain. Dijkstra's remark that testing can show the presence of bugs but never their absence summarizes this. Passing tests reduce residual risk without eliminating it.

**Implication.** Report results as evidence and residual risk, never as a guarantee. Where absence of certain defect classes must be established (for example, absence of runtime errors in safety-critical code), complement testing with formal methods or static analysis.

#### 2. Exhaustive Testing Is Impossible

The input space of nontrivial software is astronomically large. For a function with $n$ independent input fields, each with $k$ possible values, the number of combinations is

$$N = k^{n}$$

Ten fields with 100 values each yield $10^{20}$ combinations. Add timing, state history, and environment, and the space becomes effectively unbounded.

**Implication.** Testing must be **risk-based and prioritized**: choose techniques (equivalence partitioning, boundary analysis, combinatorial selection, property-based generation) that sample the space intelligently.

#### 3. Early Testing Saves Time and Money ("Shift Left")

Defects found earlier are cheaper to fix, because less work builds on top of them and less context has been lost. Empirical cost-escalation studies exist, though the size of the multiplier varies by project and is often overstated in folklore [Unverified for any specific project].

**Implication.** Begin testing activities with requirements (review, testability analysis), continue through design reviews, static analysis, unit tests, and continuous integration. In robotics, simulation enables "shift-left" testing of behavior before hardware exists.

#### 4. Defects Cluster Together

A small number of modules typically contain a disproportionate share of defects, resembling the Pareto principle. Clustering often correlates with complexity, churn, unclear requirements, or developer inexperience with a component.

**Implication.** Use defect history, code churn, and complexity metrics to focus testing and review effort on hot spots.

#### 5. Tests Wear Out (the Pesticide Paradox)

Repeating the same tests eventually stops finding new defects, since the code has been fixed against those exact scenarios.

**Implication.** Review and refresh test suites regularly, add new scenarios, vary data and seeds, and use exploratory, randomized, and property-based testing to explore beyond fixed scripts.

#### 6. Testing Is Context Dependent

How much and what kind of testing is appropriate depends on the context: a medical or industrial safety controller needs far more rigor than an internal analytics dashboard. A research prototype robot and a certified collaborative robot require different strategies.

**Implication.** Tailor strategy to risk, domain regulation, lifecycle model, and organizational maturity.

#### 7. Absence-of-Errors Fallacy

A system with no known defects can still be useless if it does not meet user needs. Verification alone is insufficient, and validation with real users, real tasks, and real environments is required.

**Implication.** Combine requirements-based verification with scenario validation, operational trials, and stakeholder feedback.

#### Additional Widely Used Principles

| Principle | Meaning |
| --- | --- |
| Independence of testing | Testers with a different perspective from developers find different defects, so some independent review is valuable |
| Test early and continuously | Testing is an ongoing activity across the lifecycle, not a final phase |
| Testability is a design property | Systems should be designed with observability, controllability, and seams for substitution |
| Test results must be reproducible | A failing test must be diagnosable, requiring recorded inputs, seeds, versions, and environments |
| Tests are code | Test code needs the same review, version control, and maintenance discipline as production code |

### The Testing Mindset: Risk and Evidence

**Risk** combines likelihood and impact:

$$\text{Risk} = P(\text{failure}) \times \text{Impact}$$

For safety analyses this is refined into severity, exposure, and controllability categories, depending on the applicable standard. Test effort is allocated in proportion to risk, so high-impact, high-likelihood areas receive deeper and more varied testing.

A simple prioritization matrix:

|  | Low impact | Medium impact | High impact |
| --- | --- | --- | --- |
| **High likelihood** | Medium effort | High effort | Highest effort |
| **Medium likelihood** | Low effort | Medium effort | High effort |
| **Low likelihood** | Minimal | Low effort | Medium to high effort (rare but severe) |

The bottom-right cell is important: rare but catastrophic failures (loss of safe-stop capability) deserve substantial effort despite low probability.

### Testing Levels

#### The Test Pyramid and Its Variants

```mermaid
flowchart TB
    A[Field and operational trials: few, slow, expensive, high realism]
    B[System tests: full robot or cell, simulation or hardware]
    C[Integration tests: components, middleware, drivers]
    D[Unit tests: many, fast, cheap, isolated]
    A --- B --- C --- D
```

The **test pyramid** recommends many fast, isolated tests at the base and progressively fewer, slower, broader tests toward the top. The motivation is feedback speed and diagnosability: a failing unit test points to a small region of code, while a failing end-to-end test could implicate many components. Alternative shapes (the "testing trophy," the "honeycomb" for service-heavy systems) shift emphasis toward integration tests, and the right balance depends on architecture [Inference: no single shape is universally best].

| Level | Scope | Typical goals | Typical robotics examples |
| --- | --- | --- | --- |
| **Unit** | Single function, class, or node logic in isolation | Logic correctness, edge cases, fast feedback | Kinematics function, PID controller update, message parser, state machine transitions |
| **Component** | One deployable component with dependencies stubbed | Behavior through the component's public interface | A planner node fed recorded maps; a driver node against a simulated device |
| **Integration** | Interactions between components | Interface contracts, message formats, timing, error propagation | Perception to planner to controller pipeline; middleware QoS compatibility |
| **System** | Complete system in a representative environment | End-to-end functional and nonfunctional behavior | Full robot in simulation executing pick-and-place scenarios; hardware-in-the-loop (HIL) tests |
| **Acceptance** | Fitness for stakeholders' needs | Validation against user and contractual requirements | Factory acceptance test (FAT), site acceptance test (SAT) |
| **Operational / field** | Real deployment conditions | Real-world robustness, long-duration reliability | Pilot deployment, soak tests, A/B rollouts of fleet software |

#### The V-Model

The V-model pairs each development phase with a verification phase, which is common in safety-regulated domains:

```mermaid
flowchart LR
    R[Requirements] --> S[System design] --> D[Detailed design] --> I[Implementation]
    I --> UT[Unit testing]
    UT --> IT[Integration testing]
    IT --> ST[System testing]
    ST --> AT[Acceptance testing]
    D -. verified by .-> UT
    S -. verified by .-> IT
    R -. validated by .-> AT
```

Each left-hand artifact defines the test basis for its right-hand counterpart, which supports **traceability** from requirement to test result.

#### Simulation-Centered Levels for Robotics

| Level | Description | Realism | Cost and speed |
| --- | --- | --- | --- |
| **Model-in-the-loop (MIL)** | Controller model tested against a plant model | Low | Very fast |
| **Software-in-the-loop (SIL)** | Production control code tested against simulated plant | Low to medium | Fast |
| **Processor-in-the-loop (PIL)** | Code runs on target processor, plant simulated | Medium | Moderate |
| **Hardware-in-the-loop (HIL)** | Real controller hardware, simulated plant and sensors | Medium to high | Slower, specialized rig |
| **Robot-in-the-loop / lab test** | Real robot in controlled environment | High | Slow, limited availability |
| **Field test** | Real robot in real operating environment | Highest | Slowest, riskiest, most informative |

Strategy aims to catch as many defects as possible at the cheapest level that can reveal them, reserving expensive levels for what only they can reveal (real friction, real sensor behavior, electromagnetic interference).

### Testing Types

Levels describe *where* in the system a test operates. Types describe *what quality characteristic* is being evaluated.

| Type | Question answered | Examples |
| --- | --- | --- |
| **Functional** | Does it do what is specified? | Reach waypoint within tolerance; reject invalid commands |
| **Performance / timing** | Is it fast enough, with bounded latency? | Control loop jitter, planning time percentiles, throughput |
| **Load and stress** | How does it behave at and beyond expected load? | Many simultaneous tasks; saturated network; sensor floods |
| **Soak / endurance** | Does it remain correct over long durations? | 72-hour run for memory leaks, drift, thermal effects |
| **Robustness / fault injection** | Does it handle bad inputs and faults gracefully? | Sensor dropout, corrupted messages, node crashes, packet loss |
| **Safety** | Are hazards controlled? | Emergency-stop response, speed-and-separation limits, safe-state transitions |
| **Security** | Is it resistant to misuse and attack? | Authentication on command channels, input fuzzing, update integrity |
| **Compatibility / configuration** | Does it work across variants? | Hardware revisions, OS and library versions, robot models |
| **Usability / human factors** | Can operators use it safely and effectively? | Teach-pendant workflows, alarm comprehension |
| **Regression** | Did a change break existing behavior? | Automated suite re-run on every commit |
| **Maintenance / upgrade** | Do upgrades and migrations work? | Firmware updates, parameter migration, rollback |
| **Recovery** | Does it recover from failure? | Restart after power loss, reconnect after network loss |
| **Reproducibility / determinism** | Are results stable under identical inputs? | Replay tests, seed-controlled simulation |
| **Accessibility / localization** | Where relevant to user interfaces | Operator UI languages and units |

### Test Design Techniques

Techniques fall into three families, and strong strategies combine them.

#### Black-Box (Specification-Based) Techniques

Derive tests from requirements and interfaces without using internal structure.

**Equivalence partitioning (EP).** Divide the input domain into classes where the system should behave the same, and test one representative per class.

**Boundary value analysis (BVA).** Defects concentrate at partition edges, so test at and adjacent to boundaries (minimum, minimum plus one step, nominal, maximum minus one step, maximum, and just outside).

**Example**: Boundary tests for a velocity command limiter

```python
import pytest

MAX_SPEED = 1.5   # m/s, specified limit

def limit_speed(v: float) -> float:
    """Clamp commanded speed to [-MAX_SPEED, MAX_SPEED]."""
    return max(-MAX_SPEED, min(MAX_SPEED, v))

@pytest.mark.parametrize("cmd, expected", [
    (0.0, 0.0),                        # nominal
    (1.4999, 1.4999),                  # just inside upper boundary
    (1.5, 1.5),                        # at upper boundary
    (1.5001, 1.5),                     # just outside: clamped
    (-1.5, -1.5),                      # at lower boundary
    (-1.5001, -1.5),                   # just outside: clamped
    (1e9, 1.5),                        # extreme value
])
def test_limit_speed_boundaries(cmd, expected):
    assert limit_speed(cmd) == pytest.approx(expected)

def test_limit_speed_rejects_nan():
    # Specified behavior for invalid input must be defined and tested.
    result = limit_speed(float("nan"))
    assert result == result, "NaN must not propagate to actuators"
```

The last test exposes a classic defect: `max`/`min` with NaN may return NaN depending on argument order, so the function as written could pass NaN to an actuator. Testing invalid and special floating-point values is essential in control software, and the specification must say what the correct behavior is (for example, clamp to zero and raise a fault).

**Decision tables and cause-effect.** Enumerate combinations of conditions and the required actions.

| Condition: E-stop pressed | Condition: Safety door open | Condition: Mode = Auto | Action |
| --- | --- | --- | --- |
| Yes | any | any | Safe stop |
| No | Yes | Yes | Safe stop |
| No | Yes | No (manual) | Reduced-speed manual allowed |
| No | No | Yes | Normal automatic operation |
| No | No | No | Manual operation |

**State transition testing.** Model behavior as a finite state machine and cover states, transitions, and invalid transitions.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Homing: start_homing
    Homing --> Ready: homing_done
    Ready --> Running: start_cycle
    Running --> Ready: cycle_done
    Running --> Fault: fault_detected
    Ready --> Fault: fault_detected
    Homing --> Fault: fault_detected
    Fault --> Idle: reset_acknowledged
    Running --> SafeStop: estop
    Ready --> SafeStop: estop
    SafeStop --> Idle: estop_released_and_reset
```

Coverage levels: all states, all transitions (0-switch coverage), and sequences of transitions (N-switch). Also test **invalid events** in each state (for example, `start_cycle` while in `Fault` must be rejected).

**Example**: Table-driven state machine test

```python
import pytest

class Machine:
    TRANSITIONS = {
        ("Idle", "start_homing"): "Homing",
        ("Homing", "homing_done"): "Ready",
        ("Ready", "start_cycle"): "Running",
        ("Running", "cycle_done"): "Ready",
        ("Running", "fault_detected"): "Fault",
        ("Ready", "fault_detected"): "Fault",
        ("Homing", "fault_detected"): "Fault",
        ("Fault", "reset_acknowledged"): "Idle",
        ("Running", "estop"): "SafeStop",
        ("Ready", "estop"): "SafeStop",
        ("SafeStop", "estop_released_and_reset"): "Idle",
    }
    def __init__(self):
        self.state = "Idle"
    def handle(self, event):
        nxt = self.TRANSITIONS.get((self.state, event))
        if nxt is None:
            return False                # event rejected in this state
        self.state = nxt
        return True

VALID = [
    ("Idle", "start_homing", "Homing"),
    ("Ready", "start_cycle", "Running"),
    ("Running", "estop", "SafeStop"),
    ("Fault", "reset_acknowledged", "Idle"),
]
INVALID = [
    ("Fault", "start_cycle"),
    ("Idle", "start_cycle"),
    ("SafeStop", "start_cycle"),
    ("Homing", "start_cycle"),
]

@pytest.mark.parametrize("state, event, expected", VALID)
def test_valid_transitions(state, event, expected):
    m = Machine(); m.state = state
    assert m.handle(event) is True
    assert m.state == expected

@pytest.mark.parametrize("state, event", INVALID)
def test_invalid_events_rejected(state, event):
    m = Machine(); m.state = state
    assert m.handle(event) is False
    assert m.state == state             # state unchanged
```

**Combinatorial (pairwise / t-way) testing.** Many failures are triggered by interactions of at most two or three parameters. Pairwise testing covers every pair of parameter values at least once with far fewer tests than the full Cartesian product. For parameters $P_1,\dots,P_n$ with $k$ values each, the full product is $k^{n}$ tests, while pairwise suites typically grow roughly logarithmically in $n$ for fixed $k$.

```python
# Parameter model (use a combinatorial tool such as a pairwise generator to produce the suite)
parameters = {
    "gripper": ["parallel", "vacuum", "soft"],
    "payload_kg": [0.1, 1.0, 5.0],
    "surface": ["dry", "oily", "dusty"],
    "speed": ["slow", "nominal", "fast"],
}
full = 1
for vals in parameters.values():
    full *= len(vals)
print(full)   # 81 full combinations; a pairwise suite typically needs roughly 9 to 12
```

**Output**

```text
81
```

The pairwise size shown in the comment is typical for this parameter shape, and the exact number depends on the generation algorithm.

**Use-case, scenario, and requirement-based testing.** Derive tests from operational scenarios and trace each requirement to at least one test.

#### White-Box (Structure-Based) Techniques

Derive tests from internal structure and measure coverage.

| Criterion | Definition | Strength |
| --- | --- | --- |
| **Statement coverage** | Every statement executed at least once | Weakest common criterion |
| **Branch (decision) coverage** | Every branch outcome (true/false) taken at least once | Subsumes statement coverage |
| **Condition coverage** | Every atomic condition evaluated both true and false | Does not guarantee branch coverage by itself |
| **Condition/decision coverage** | Both condition and decision criteria | Combines both |
| **MC/DC (Modified Condition/Decision Coverage)** | Each condition independently shown to affect the decision outcome | Required at the highest levels in some avionics standards; common for safety-critical code |
| **Path coverage** | Every execution path | Usually infeasible (loops cause unbounded paths) |
| **Data-flow coverage** | Definition-use pairs of variables exercised | Finds variable misuse |

For a decision with $n$ conditions, MC/DC can generally be achieved with a minimum of $n+1$ test cases, compared with $2^n$ for exhaustive condition combinations.

**Example**: Why branch coverage can hide a defect

```python
def can_move(estop: bool, door_closed: bool, drives_enabled: bool) -> bool:
    return (not estop) and door_closed and drives_enabled
```

Two tests (all inputs permissive; any single blocker) can reach 100% statement and branch coverage of this one-line function, yet fail to demonstrate that each individual condition independently controls the outcome. MC/DC requires tests where toggling only `estop` flips the result, toggling only `door_closed` flips the result, and toggling only `drives_enabled` flips the result:

| Test | estop | door_closed | drives_enabled | Result | Shows independent effect of |
| --- | --- | --- | --- | --- | --- |
| T1 | False | True | True | True | baseline |
| T2 | True | True | True | False | `estop` (vs. T1) |
| T3 | False | False | True | False | `door_closed` (vs. T1) |
| T4 | False | True | False | False | `drives_enabled` (vs. T1) |

Four tests ($n + 1$ with $n = 3$) satisfy MC/DC here.

**Coverage is a measure of what was exercised, not of test quality.** A test with no assertions can achieve full coverage. Coverage metrics reveal *untested* code but cannot prove tested code is correct. Thresholds (for example, 80%) are heuristics, and chasing a number can produce low-value tests [Inference: reasonable thresholds vary by risk and domain].

#### Experience-Based Techniques

| Technique | Description |
| --- | --- |
| **Exploratory testing** | Simultaneous learning, test design, and execution, guided by a charter and time box; effective at finding unexpected problems |
| **Error guessing** | Tests derived from knowledge of typical mistakes (off-by-one, null, unit confusion, frame mix-ups, timeouts) |
| **Checklist-based testing** | Reusable lists capturing organizational knowledge |
| **Fault-attack / quick tests** | Heuristic tours such as boundary tours, interruption tours, and configuration tours |

A **session charter** keeps exploratory testing disciplined:

```text
Charter:   Explore the pick-and-place cell's recovery behavior
           with misaligned parts
Time box:  90 minutes
Notes:     Record anomalies, questions, risks, and new test ideas
Data:      Log bags, timestamps, configuration, photos/video
```

#### Property-Based and Randomized Testing

Instead of hand-picking examples, specify **properties** (invariants) that must hold for all valid inputs, and let a tool generate many inputs and shrink failures to minimal counterexamples.

**Example**: Property-based tests for a coordinate transform (using Hypothesis)

```python
import math
from hypothesis import given, strategies as st

def rotate(x, y, theta):
    c, s = math.cos(theta), math.sin(theta)
    return (c * x - s * y, s * x + c * y)

finite = st.floats(min_value=-1e6, max_value=1e6, allow_nan=False, allow_infinity=False)
angle = st.floats(min_value=-10.0, max_value=10.0, allow_nan=False, allow_infinity=False)

@given(finite, finite, angle)
def test_rotation_preserves_norm(x, y, theta):
    rx, ry = rotate(x, y, theta)
    assert math.isclose(math.hypot(rx, ry), math.hypot(x, y), rel_tol=1e-9, abs_tol=1e-9)

@given(finite, finite, angle)
def test_rotation_is_invertible(x, y, theta):
    rx, ry = rotate(x, y, theta)
    bx, by = rotate(rx, ry, -theta)
    assert math.isclose(bx, x, rel_tol=1e-9, abs_tol=1e-6)
    assert math.isclose(by, y, rel_tol=1e-9, abs_tol=1e-6)
```

Useful properties in robotics include norm preservation under rotations, round-trip consistency (encode then decode), monotonicity (more payload never decreases required torque in a model), idempotence (applying a normalization twice equals once), and safety invariants (commanded speed never exceeds the zone limit regardless of input).

**Metamorphic testing** addresses the **oracle problem** when the correct output is unknown: define relations between outputs of related inputs. For example, if a planner finds a path for a map, adding an unrelated obstacle far from the path should not make the planner report a path through that obstacle, and translating the whole map and goal together should translate the result.

**Fuzzing** feeds malformed or random inputs to parsers, protocol handlers, and message decoders to find crashes and security flaws. It is particularly valuable for network-facing and file-parsing code.

**Mutation testing** evaluates test suite quality: the tool injects small defects (mutants) into the code, such as changing `<` to `<=`, and checks whether tests fail. The **mutation score** is

$$\text{Mutation score} = \frac{\text{killed mutants}}{\text{total mutants} - \text{equivalent mutants}}$$

Surviving mutants indicate missing or weak assertions. It is expensive to run, so it is typically applied to critical modules.

### Test Doubles and Testability Design

Isolating the unit under test requires replacing dependencies with **test doubles**:

| Double | Purpose |
| --- | --- |
| **Dummy** | Fills a parameter that is never used |
| **Stub** | Returns canned responses |
| **Fake** | Working but simplified implementation (in-memory database, simplified physics) |
| **Mock** | Records interactions and verifies expectations about calls |
| **Spy** | Wraps a real object and records calls |

**Design for testability** practices:

- **Dependency injection:** pass clocks, hardware interfaces, and transports into components instead of constructing them internally.
- **Hardware abstraction layers (HAL):** define interfaces for sensors and actuators so simulators and fakes can substitute.
- **Injectable clock:** never call the system clock directly in logic under test, so time can be controlled.
- **Separate pure logic from I/O:** the core algorithm becomes a deterministic function that is trivially testable.
- **Observability:** structured logging, metrics, and trace points that tests can assert on.
- **Controllability:** configuration hooks to force states and inject faults.

**Example**: Injectable clock and hardware interface

```python
from typing import Protocol

class Clock(Protocol):
    def now(self) -> float: ...

class MotorDriver(Protocol):
    def set_velocity(self, v: float) -> None: ...

class Watchdog:
    """Commands the motor to stop if no heartbeat arrives within timeout_s."""
    def __init__(self, clock: Clock, motor: MotorDriver, timeout_s: float):
        self.clock, self.motor, self.timeout_s = clock, motor, timeout_s
        self.last_beat = clock.now()
        self.tripped = False

    def heartbeat(self):
        self.last_beat = self.clock.now()

    def tick(self):
        if self.clock.now() - self.last_beat > self.timeout_s and not self.tripped:
            self.motor.set_velocity(0.0)
            self.tripped = True

# --- Test doubles ---
class FakeClock:
    def __init__(self): self.t = 0.0
    def now(self): return self.t
    def advance(self, dt): self.t += dt

class SpyMotor:
    def __init__(self): self.commands = []
    def set_velocity(self, v): self.commands.append(v)

def test_watchdog_stops_motor_after_timeout():
    clock, motor = FakeClock(), SpyMotor()
    wd = Watchdog(clock, motor, timeout_s=0.5)
    clock.advance(0.4); wd.tick()
    assert motor.commands == []                 # not yet expired
    clock.advance(0.2); wd.tick()
    assert motor.commands == [0.0]              # stopped exactly once
    clock.advance(1.0); wd.tick()
    assert motor.commands == [0.0]              # no repeated commands

def test_heartbeat_resets_timer():
    clock, motor = FakeClock(), SpyMotor()
    wd = Watchdog(clock, motor, timeout_s=0.5)
    clock.advance(0.4); wd.heartbeat()
    clock.advance(0.4); wd.tick()
    assert motor.commands == []
```

The test runs in microseconds, requires no real time to pass, and is fully deterministic, which would be impossible if the watchdog read the system clock directly.

### Test Strategy: Components and Structure

A test strategy answers a consistent set of questions. A practical outline:

| Section | Content |
| --- | --- |
| **Objectives and scope** | Quality goals, in-scope and out-of-scope items, product risks addressed |
| **Risk analysis** | Hazards, failure modes, and prioritization, linked to test intensity |
| **Test levels and types** | Which levels apply, entry/exit criteria, who owns each |
| **Techniques** | Black-box, white-box, experience-based, property-based, fault injection per level |
| **Test environments** | Unit/CI, simulation, HIL, lab, field; configuration management of each |
| **Test data and assets** | Scenario libraries, recorded logs, maps, seeds, golden datasets |
| **Automation approach** | What to automate, frameworks, CI integration, maintenance policy |
| **Entry and exit criteria** | Conditions to start and finish each phase |
| **Metrics and reporting** | Coverage, defect trends, flakiness, escape rate, trace matrices |
| **Roles and responsibilities** | Developers, QA, safety engineers, operators, independent assessors |
| **Defect management** | Triage, severity and priority definitions, workflow, regression policy |
| **Traceability** | Links from requirements and hazards to tests and results |
| **Configuration and version control** | What is versioned and how results tie to builds |
| **Compliance and standards** | Applicable standards and evidence requirements |
| **Constraints and assumptions** | Lab time, hardware count, schedule |
| **Maintenance of tests** | How suites are reviewed, refactored, and retired |

#### Strategy Types

Test strategies can be classified by their dominant approach, and real strategies blend several:

| Strategy type | Description | Fit |
| --- | --- | --- |
| **Analytical (risk-based, requirements-based)** | Analyze risks or requirements to decide what to test | Most common and defensible approach |
| **Model-based** | Generate tests from behavioral models (state machines, scenario models) | Well-defined behavior, regulated settings |
| **Methodical** | Follow checklists or standard quality models (for example, quality characteristics from ISO/IEC 25010) | Consistent coverage across projects |
| **Process- or standards-compliant** | Follow a mandated process (for example, a functional-safety lifecycle) | Regulated industries |
| **Reactive / heuristic** | Exploratory, responding to what is found | Early stages, complements scripted testing |
| **Consultative** | Stakeholders direct what to test | Where users define quality |
| **Regression-averse** | Heavy automation to protect existing behavior | Mature, long-lived products |

#### Risk-Based Test Strategy in Practice

1. **Identify risks** from hazard analyses (HAZOP, FMEA, STPA), incident history, complexity, and change frequency.
2. **Assess** likelihood and impact on a defined scale.
3. **Allocate** test levels, techniques, and depth to each risk, with the highest risks receiving multiple independent test approaches.
4. **Order execution** so high-risk tests run first and early.
5. **Review** as risk changes (new features, incidents, field data).

**Example**: A risk-to-test allocation table for a mobile manipulation robot

| Risk | Likelihood | Impact | Test response |
| --- | --- | --- | --- |
| Collision with a person | Medium | Severe | Safety-rated stop verification on HIL and hardware; speed-and-separation scenarios in simulation with sensor faults; independent safety review |
| Dropped payload | Medium | Moderate | Grasp robustness sweeps in simulation across payload and friction; lab trials with instrumented parts |
| Localization failure in changed environment | High | Moderate | Replay of recorded sensor logs from varied sites; fault injection (feature-poor corridors); field trials |
| Planner timeouts under clutter | Medium | Moderate | Performance tests with percentile latency budgets on target hardware; stress scenarios |
| Firmware update bricks controller | Low | High | Upgrade and rollback tests on HIL; staged rollout with canaries |
| Network loss during task | High | Low to moderate | Network partition tests; recovery behavior verification |

### Test Strategy for Robotics and Automation Systems

#### Layered Verification Architecture

```mermaid
flowchart TD
    A[Static analysis and code review] --> B[Unit tests: logic, math, state machines]
    B --> C[Component tests with fakes: planners, estimators, drivers]
    C --> D[Integration tests: middleware, message contracts, timing]
    D --> E[Simulation scenarios: closed loop, headless, parallel]
    E --> F[HIL and bench tests: real controllers, timing, I/O]
    F --> G[Lab robot tests: real mechanics and sensors]
    G --> H[Field trials and monitored deployment]
    H -. incident and telemetry feedback .-> A
```

The feedback loop at the end is essential: field data and incidents feed new test cases, scenario libraries, and risk updates.

#### Scenario-Based Simulation Testing

A scenario defines the environment, robot configuration, initial conditions, injected events, and pass/fail criteria. Treat scenarios as versioned, parameterized test assets.

**Example**: Parameterized scenario definition

```yaml
scenario:
  id: aisle_crossing_person_v3
  world: warehouse_small.sdf
  robot: amr_model_b
  seed: 20261005
  parameters:
    person_speed_mps: [0.5, 1.0, 1.6]
    person_start_offset_m: [2.0, 3.5, 5.0]
    lidar_dropout_prob: [0.0, 0.05]
  injected_faults:
    - at_sim_time_s: 4.0
      fault: lidar_frame_drop
      duration_s: 0.3
  pass_criteria:
    - no_collision: true
    - min_separation_m: ">= 0.5"
    - mission_completed_within_s: 60
  timeout_sim_s: 90
```

Executed headless, containerized, and in parallel, this expands to a grid of runs. Results are judged against explicit criteria, and pass rates with confidence intervals (not single runs) inform decisions when behavior is stochastic.

#### Handling Nondeterminism and Flakiness

| Source | Mitigation |
| --- | --- |
| Wall-clock dependence | Simulated time, injectable clocks |
| Unseeded randomness | Master seed per run, recorded in the run manifest |
| Asynchronous message ordering | Lockstep co-simulation, or assertions tolerant of bounded reordering |
| Resource contention on CI | Resource limits, dedicated runners for timing tests |
| Shared state between tests | Isolated fixtures, fresh environment per test |
| External services | Fakes, recorded responses |
| Physics sensitivity | Aggregate metrics over many seeds rather than exact trajectories |

**Flakiness management policy.**

1. Detect: track per-test pass/fail history and flag tests whose outcome changes without code change.
2. Quarantine: move flaky tests to a non-blocking suite with an owner and deadline.
3. Diagnose: reproduce with recorded seeds and logs.
4. Fix or delete: a flaky test that cannot be fixed erodes trust and should be rewritten or removed.

A common detection approach is to rerun a failing test a limited number of times and flag inconsistent outcomes, though automatic retries can mask real nondeterministic defects, so retries should be logged and reviewed rather than silently accepted.

**Statistical pass criteria.** For stochastic behavior, if $s$ of $n$ independent runs pass, the observed rate is $\hat{p}=s/n$. The Wilson score lower bound provides a conservative estimate:

$$\hat{p}_{L} = \frac{\hat{p} + \frac{z^{2}}{2n} - z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^{2}}{4n^{2}}}}{1 + \frac{z^{2}}{n}}$$

with $z = 1.96$ for 95% confidence. A gate such as "lower bound of the success rate must exceed 0.95" needs enough runs to be satisfiable: with zero failures, the "rule of three" gives an approximate 95% upper bound on the failure probability of $3/n$, so demonstrating a failure rate below $10^{-3}$ requires about 3,000 independent failure-free runs.

#### Record and Replay

Recording real sensor and system data (for example, with rosbag2) and replaying it into the software under test creates a **regression corpus from reality**. Replay is open-loop, so it validates perception, estimation, and logging well, but it cannot verify closed-loop behavior because recorded data does not react to new commands.

#### Fault Injection

Deliberately introduce faults to verify detection and handling:

| Layer | Faults |
| --- | --- |
| Sensor | Dropout, stuck values, bias, noise bursts, latency, wrong frame |
| Actuator | Saturation, delay, partial loss of torque, stuck joint |
| Communication | Packet loss, duplication, reordering, partition, latency spikes |
| Compute | Process crash, CPU starvation, memory pressure, clock skew |
| Power | Brownout, battery sag, sudden loss |
| Environment | Unexpected obstacle, slippery floor, lighting change |

Each injected fault needs a **specified expected response** (degrade, stop safely, alert, recover), which becomes the pass criterion.

#### Safety-Related Testing

Where functional safety applies, strategy follows the governing standards (for example, IEC 61508 as a generic framework, ISO 13849 and IEC 62061 for machinery safety, ISO 10218 and ISO/TS 15066 for industrial and collaborative robots, ISO 26262 for road vehicles, and DO-178C for airborne software). Details, safety integrity levels, and required coverage criteria differ by standard and edition, so confirm against the current published text.

Common strategy elements in such contexts:

- **Traceability** from hazards to safety requirements to tests and results.
- **Structural coverage** targets at defined levels (for example, MC/DC for the most critical categories under some standards).
- **Independence** of verification from development at higher criticality.
- **Verification of the safe-state behavior** under each credible fault.
- **Tool qualification** where tools automate verification or generate code.
- **Configuration control** so evidence ties to the exact build tested.

Testing alone does not establish safety. It supplies evidence alongside design analysis, reviews, and formal arguments (a safety case).

### Test Automation Strategy

#### What to Automate

| Strong candidates | Weak candidates |
| --- | --- |
| Regression suites run on every change | One-off exploratory checks |
| Deterministic, repetitive checks | Tests of rapidly changing, unstable UI |
| Data-driven and combinatorial tests | Tests whose oracle is human judgment (aesthetics) |
| Performance and soak tests needing precise measurement | Tests that cost more to automate than to run manually, with few executions |
| Simulation scenario sweeps |  |

**Automation economics.** Automating pays off when the cumulative cost of manual execution exceeds the cost to build and maintain the automated test. If manual execution costs $c_m$ per run, automated execution costs $c_a$ per run, build cost is $B$, and the test runs $n$ times, break-even occurs at

$$n^{*} = \frac{B}{c_m - c_a}$$

Maintenance cost is part of $B$ and should not be underestimated, since brittle tests accumulate ongoing cost.

#### Continuous Integration Pipeline

```mermaid
flowchart LR
    A[Commit / pull request] --> B[Build and static analysis]
    B --> C[Unit tests: seconds to minutes]
    C --> D[Component and integration tests]
    D --> E[Headless simulation smoke scenarios]
    E --> F{Gate passed?}
    F -- No --> X[Block merge, report]
    F -- Yes --> G[Merge]
    G --> H[Nightly: full scenario sweeps, soak, performance]
    H --> I[Pre-release: HIL, lab robot, regression on hardware]
    I --> J[Staged rollout and monitoring]
```

**Tiered execution** keeps feedback fast: cheap checks on every commit, broader suites nightly, and expensive hardware tests before release.

**Example**: CI workflow with tiered test jobs

```yaml
name: tests
on:
  pull_request:
  schedule:
    - cron: "0 2 * * *"      # nightly

jobs:
  fast:
    runs-on: ubuntu-24.04
    timeout-minutes: 15
    steps:
      - uses: actions/checkout@v4
      - name: Static analysis
        run: |
          python -m ruff check .
          python -m mypy src/
      - name: Unit tests with coverage
        run: |
          python -m pytest tests/unit -q --cov=src --cov-branch --cov-report=xml
      - uses: actions/upload-artifact@v4
        if: always()
        with: { name: coverage, path: coverage.xml }

  integration:
    needs: fast
    runs-on: ubuntu-24.04
    timeout-minutes: 30
    container: ghcr.io/example-org/robot-test-env@sha256:<digest>
    steps:
      - uses: actions/checkout@v4
      - name: Component and integration tests
        shell: bash
        run: |
          source /opt/ros/jazzy/setup.bash
          colcon build --merge-install
          colcon test --merge-install && colcon test-result --verbose

  nightly-sim-sweep:
    if: github.event_name == 'schedule'
    runs-on: [self-hosted, gpu]
    timeout-minutes: 240
    steps:
      - uses: actions/checkout@v4
      - name: Scenario sweep
        run: python tools/run_scenarios.py --suite nightly --seeds 200 --out results/
      - name: Evaluate pass criteria
        run: python tools/evaluate.py results/ --gate ci/gates.yaml
      - uses: actions/upload-artifact@v4
        if: always()
        with: { name: sim-results, path: results/ }
```

Image digests, runner labels, and tool commands are illustrative, and they should match the project's actual toolchain.

#### Test Code Quality

- Keep tests **independent**, **repeatable**, **self-checking**, and **timely** (the F.I.R.S.T. heuristics: Fast, Isolated, Repeatable, Self-validating, Timely).
- Prefer one logical behavior per test, with descriptive names that state the scenario and expectation.
- Use the **Arrange–Act–Assert** (or Given–When–Then) structure.
- Avoid logic in tests (loops and conditionals make tests themselves error-prone).
- Avoid testing implementation details, which makes tests brittle against refactoring. Test observable behavior through public interfaces.
- Remove duplication through fixtures and helpers, without hiding what the test verifies.

```python
def test_planner_returns_collision_free_path_in_open_map():
    # Arrange
    grid = make_open_grid(width=20, height=20)
    start, goal = (1, 1), (18, 18)

    # Act
    path = plan(grid, start, goal)

    # Assert
    assert path[0] == start and path[-1] == goal
    assert all(not grid.is_occupied(p) for p in path)
```

### Metrics and Reporting

| Metric | Definition | Caution |
| --- | --- | --- |
| **Requirement coverage** | Fraction of requirements with at least one linked, passing test | Linkage does not mean adequacy |
| **Statement/branch/MC-DC coverage** | Structural coverage achieved | Shows what is unexercised, not correctness |
| **Mutation score** | Share of injected faults detected | Costly; best for critical modules |
| **Defect detection percentage (DDP)** | $\frac{\text{defects found before release}}{\text{defects found before} + \text{after release}}$ | Post-release counts lag |
| **Defect escape rate** | Defects found in the field per release or per time | Depends on usage volume |
| **Defect density** | Defects per size unit (for example per thousand lines) | Size measures are crude |
| **Test pass rate and trend** | Pass fraction over time | Can be gamed by deleting tests |
| **Flakiness rate** | Share of runs with inconsistent outcomes | A direct signal of suite health |
| **Mean time to detect / repair** | Time from introduction to detection, and to fix | Needs consistent tracking |
| **Suite duration** | Time to feedback | Drives developer behavior |
| **Scenario coverage** | Share of the defined operational design domain exercised | Requires an explicit domain model |
| **Test-to-code change ratio** | Test code evolving with production code | Rough heuristic |

**Guidelines.** Metrics inform judgment and do not replace it. A metric used as a target tends to be optimized at the expense of its purpose (Goodhart's law). Present trends and context, pair metrics that balance each other (coverage with mutation score, pass rate with flakiness), and report risks and gaps, not only green dashboards.

**Exit criteria examples.**

- All high-severity defects resolved or formally accepted with mitigation.
- All safety requirements traced to passing tests on the release candidate build.
- Branch coverage meets the agreed target on safety-relevant modules, with unexercised code justified.
- Nightly scenario sweep success rate lower confidence bound above the agreed threshold across the latest set of independent runs.
- No open flaky tests in the gating suite.
- Soak test of the specified duration completed without leaks or drift beyond limits.

### Defect Management

| Attribute | Purpose |
| --- | --- |
| **Severity** | Technical impact (for example, safety hazard, data loss, degraded function, cosmetic) |
| **Priority** | Urgency of fixing, driven by business and risk context |
| **Reproducibility information** | Version, configuration, seed, logs, bag file, steps |
| **Root cause category** | Requirements, design, coding, integration, environment, test defect |
| **Phase introduced / detected** | Supports process improvement |

**Good defect report contents:** concise title; version and environment; preconditions; steps to reproduce; expected vs. actual result; evidence attachments (logs, recordings, state dumps); severity and suspected component; reproduction rate if intermittent.

**Root cause analysis (RCA)** should ask not only "what code was wrong" but "why did our testing not catch it?" Each escaped defect is a test gap, and the answer produces a new test, a new scenario, or a strategy change.

```mermaid
flowchart TD
    A[Defect found] --> B[Reproduce with recorded seed, logs, build]
    B --> C[Write a failing regression test]
    C --> D[Fix the defect]
    D --> E[Test passes; run broader regression]
    E --> F[Root cause analysis: why did tests miss it?]
    F --> G[Update strategy: scenarios, techniques, risk table]
```

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 470" width="800" height="470" role="img" aria-label="Test strategy overview for robotics software">
<title>Test Strategy Overview for Robotics Software (svg_diagram)</title>
<rect x="0" y="0" width="800" height="470" fill="#fafafa" stroke="#cccccc" />
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Test Strategy Overview for Robotics Software (svg_diagram)</text>
<rect x="30" y="50" width="740" height="62" rx="6" fill="#ffe4e4" stroke="#aa4444" />
<text x="400" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Risk Analysis and Requirements (hazards, failure modes, quality goals)</text>
<text x="400" y="95" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">drives what to test, how deeply, and in which environment</text>
<rect x="30" y="140" width="740" height="150" rx="6" fill="#eef7ee" stroke="#4a8a4a" />
<text x="400" y="160" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Verification Levels (cheap and fast at the bottom, realistic and costly at the top)</text>
<rect x="50" y="172" width="130" height="100" rx="4" fill="#ffffff" stroke="#4a8a4a" />
<text x="115" y="198" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Static analysis</text>
<text x="115" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">+ Unit tests</text>
<text x="115" y="244" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#222222">seconds</text>
<rect x="195" y="172" width="130" height="100" rx="4" fill="#ffffff" stroke="#4a8a4a" />
<text x="260" y="198" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Component +</text>
<text x="260" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Integration</text>
<text x="260" y="244" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#222222">minutes</text>
<rect x="340" y="172" width="130" height="100" rx="4" fill="#ffffff" stroke="#4a8a4a" />
<text x="405" y="198" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Simulation</text>
<text x="405" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">scenarios (SIL)</text>
<text x="405" y="244" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#222222">minutes to hours</text>
<rect x="485" y="172" width="130" height="100" rx="4" fill="#ffffff" stroke="#4a8a4a" />
<text x="550" y="198" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">HIL + bench</text>
<text x="550" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">tests</text>
<text x="550" y="244" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#222222">hours</text>
<rect x="630" y="172" width="125" height="100" rx="4" fill="#ffffff" stroke="#4a8a4a" />
<text x="692" y="198" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Lab robot +</text>
<text x="692" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">field trials</text>
<text x="692" y="244" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#222222">days to weeks</text>
<rect x="30" y="318" width="360" height="100" rx="6" fill="#dbe9ff" stroke="#3366aa" />
<text x="210" y="342" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Techniques</text>
<text x="210" y="364" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Black-box, white-box, experience-based</text>
<text x="210" y="382" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Property-based, fuzzing, fault injection</text>
<text x="210" y="400" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Mutation testing, record and replay</text>
<rect x="410" y="318" width="360" height="100" rx="6" fill="#fff2d9" stroke="#b07a1a" />
<text x="590" y="342" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Governance and Feedback</text>
<text x="590" y="364" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">CI gates, traceability, metrics, exit criteria</text>
<text x="590" y="382" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Defect triage and root cause analysis</text>
<text x="590" y="400" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Field telemetry back into scenarios</text>
<line x1="400" y1="112" x2="400" y2="140" stroke="#444444" stroke-width="1.5" marker-end="url(#ts1)" />
<line x1="210" y1="290" x2="210" y2="318" stroke="#444444" stroke-width="1.5" marker-end="url(#ts1)" />
<line x1="590" y1="290" x2="590" y2="318" stroke="#444444" stroke-width="1.5" marker-end="url(#ts1)" />
<line x1="410" y1="368" x2="390" y2="368" stroke="#444444" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#ts1)" />
<text x="400" y="445" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">feedback from defects, incidents, and telemetry updates risk analysis and scenario libraries</text>
</svg>

### Worked Example: Test Strategy for a Warehouse AMR Navigation Stack

**Context.** A fleet of autonomous mobile robots (AMRs) navigates a shared warehouse with people and forklifts. The software stack includes localization, mapping, a global planner, a local planner (obstacle avoidance), a safety-rated speed-and-separation monitor on a dedicated safety controller, and a fleet manager.

**Step 1: Quality goals and risks.**

| Goal | Risk driver |
| --- | --- |
| Never collide with a person | Perception miss, late stop, safety controller fault |
| Complete missions reliably | Localization loss, planner deadlock, congestion |
| Remain available | Memory leaks, crashes, network loss |
| Update safely | Bad firmware, config drift |

**Step 2: Partition responsibilities.** The safety controller (certified) is verified under the applicable safety process with independent assessment. The navigation stack (non-safety-rated) is verified by the project strategy below, and its failure must be contained by the safety layer, which is itself tested with the navigation stack deliberately misbehaving.

**Step 3: Level and technique allocation.**

| Component | Unit | Component / integration | Simulation | HIL / bench | Field |
| --- | --- | --- | --- | --- | --- |
| Kinematics, transforms | Property-based (norm, inverse), boundary values |  |  |  |  |
| Local planner | Table-driven cases, boundary distances | Recorded map and scan replays | Crowd scenarios, sensor faults, seed sweeps | Timing on target compute | Pilot aisles |
| Localization | Estimator math, gating logic | Replay of recorded logs from multiple sites | Feature-poor environments, kidnapping |  | Site trials |
| Fleet manager | State machine transition tests, scheduling properties | Message contract tests, duplicate/out-of-order delivery | Many-robot congestion, deadlock detection |  | Staged rollout |
| Safety interface | Boundary and MC/DC on decision logic | Contract tests with the safety controller | Fault injection into navigation outputs | Stop-distance verification on the real controller | Commissioning tests on site |
| Firmware update |  | Upgrade/rollback scripts |  | HIL upgrade/rollback, power-loss during update | Canary robots |

**Step 4: Define the operational design domain (ODD).** Enumerate aisle widths, floor surfaces, lighting ranges, payload classes, speeds, person behaviors, and network conditions. Scenario coverage is then measured against the ODD, not an informal sense of "enough."

**Step 5: Environments.**

- *Developer machine:* unit and component tests, small simulation smoke tests.
- *CI containers:* pinned images, headless simulation, deterministic seeds.
- *Nightly GPU cluster:* parallel scenario sweeps with hundreds of seeds, soak tests in simulation.
- *HIL rig:* real compute and safety controller with simulated sensors and plant.
- *Test aisle:* instrumented lab space with controlled people and obstacles, motion capture or surveyed references.
- *Pilot site:* monitored operation with telemetry and incident review.

**Step 6: Gates.**

| Stage | Gate |
| --- | --- |
| Pull request | Static analysis clean; unit and component tests pass; branch coverage on changed lines meets target; smoke scenarios pass |
| Nightly | Scenario success-rate lower confidence bound at or above target; zero safety-invariant violations; no new flaky tests; performance percentiles within budget |
| Release candidate | All safety requirements traced to passing evidence on the candidate build; HIL and lab suites pass; 72-hour soak passes; upgrade and rollback verified |
| Rollout | Canary fleet metrics within thresholds before widening; automatic rollback criteria defined |

**Step 7: Feedback.** Every field incident produces a replayable log, a new regression scenario, and a root-cause note on why existing tests missed it. Scenario libraries and the risk table are updated, and the pesticide paradox is addressed by rotating seeds, adding randomized and property-based tests, and periodically reviewing scenario relevance.

**Step 8: Evidence and traceability.** A trace matrix links hazards to safety requirements to test cases to results, with build identifiers, container digests, seeds, and environment manifests attached to each result, so that evidence is reproducible and auditable.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Treating passing tests as proof of correctness | Overconfidence, surprise field failures | Report residual risk; complement with analysis and field monitoring |
| Testing only the happy path | Failures on faults, edge cases, recovery | Include invalid inputs, fault injection, recovery tests |
| Inverted pyramid (mostly slow end-to-end tests) | Slow feedback, hard diagnosis, flakiness | Push logic into fast unit and component tests |
| Chasing coverage numbers | High coverage with no assertions | Pair coverage with mutation testing and review of assertions |
| Unreliable (flaky) tests tolerated | Developers ignore red builds | Detect, quarantine, and fix or delete |
| Real-time dependence in tests | Failures depend on machine load | Injectable clocks, simulated time |
| Unseeded randomness | Failures cannot be reproduced | Master seed recorded in the run manifest |
| Testing implementation details | Tests break on harmless refactors | Assert on observable behavior through public interfaces |
| Over-mocking | Tests pass while integration fails | Add integration and contract tests; prefer fakes for complex dependencies |
| Tests share state | Order-dependent failures | Isolated fixtures and fresh environments |
| Ignoring nonfunctional qualities | Timing, memory, and security defects at release | Include performance, soak, and security testing in the strategy |
| No explicit oracle | Cannot decide pass or fail | Define expected results, invariants, metamorphic relations, or reference models |
| Simulation treated as reality | Sim-to-real surprises | Calibrate simulators, validate on hardware, track the sim-to-real gap |
| Pass/fail from a single stochastic run | Intermittent escapes | Multiple seeds with confidence-bounded criteria |
| Stale test suites | Pesticide paradox, declining defect yield | Review, refresh, and add scenarios from incidents |
| Weak traceability | Cannot show what was verified | Link requirements and hazards to tests and results |
| Testing late | Expensive, schedule-threatening rework | Shift left: reviews, static analysis, simulation-based early tests |
| No independence in high-risk areas | Shared blind spots between developer and tester | Independent review or test design for critical functions |
| Test environments drift from production | Environment-specific escapes | Containerize, pin versions, and configuration-manage environments |
| Metrics as targets | Gaming and distorted behavior | Use balanced metrics with context and judgment |

### Practical Checklist

1. Define quality goals and perform a risk analysis (hazards, failure modes, usage context) before choosing test effort.
2. Choose levels and types deliberately, targeting each defect class at the cheapest level that can reveal it.
3. Apply a mix of techniques: boundary and equivalence analysis, state-transition and decision-table tests, property-based and randomized testing, exploratory sessions, and fault injection.
4. Specify oracles explicitly: expected values, invariants, metamorphic relations, or reference models.
5. Design for testability: dependency injection, hardware abstraction, injectable clocks, observability, and fault-injection hooks.
6. Make tests deterministic: simulated time, recorded seeds, isolated state, and pinned environments.
7. Define the operational design domain and measure scenario coverage against it.
8. Use statistical pass criteria for stochastic behavior, with confidence bounds across independent seeds.
9. Automate regression in tiered CI (fast on commit, broad nightly, hardware before release).
10. Manage flakiness actively: detect, quarantine, diagnose, and fix or remove.
11. Track balanced metrics (coverage, mutation score, flakiness, escape rate) and treat them as signals, not targets.
12. Maintain traceability from requirements and hazards to tests and results, tied to exact builds.
13. Keep safety functions verified under the applicable standards and independent of the learned or complex components they supervise.
14. Close the loop: convert every defect and field incident into a regression test and a strategy update.
15. Review and refresh the strategy at each release and after significant incidents.

**Key Points**

- Testing provides evidence and reduces risk, but cannot prove the absence of defects, and exhaustive testing is impossible, so strategy must be risk-based and prioritized.
- The seven classic principles are: testing shows presence of defects; exhaustive testing is impossible; early testing saves effort; defects cluster; tests wear out (pesticide paradox); testing is context dependent; and absence of errors is a fallacy.
- Levels (unit, component, integration, system, acceptance, field) describe scope, while types (functional, performance, robustness, safety, security, and others) describe the quality characteristic evaluated.
- Robotics adds simulation-centered levels (MIL, SIL, PIL, HIL, lab, field), trading realism against cost and speed.
- Test design combines black-box, white-box, experience-based, property-based, metamorphic, fuzz, and mutation techniques, with coverage used to reveal gaps rather than to certify quality.
- Testability is a design property: dependency injection, hardware abstraction, injectable clocks, and observability make fast, deterministic tests possible.
- A test strategy documents scope, risks, levels, techniques, environments, automation, entry and exit criteria, metrics, roles, defect handling, and traceability.
- Nondeterminism and flakiness are managed through simulated time, seeded randomness, isolation, and statistical pass criteria across many runs.
- Safety-critical contexts require standards-driven rigor, independence, and traceability, and testing is one part of a broader safety argument.
- Defects and field incidents should feed back into regression tests, scenario libraries, and the risk analysis.
- Standards, tool capabilities, and thresholds vary by domain and edition, so verify against current documentation.

**Conclusion**

Testing principles give a realistic frame for what testing can and cannot achieve: it generates evidence about risk, it is necessarily selective, and its value depends on where and how effort is allocated. A test strategy turns those principles into a deliberate plan, assigning each risk to the levels, techniques, and environments best able to expose it, while keeping feedback fast through automation and tiered pipelines. In robotics and automation, the strategy must also handle physical hazards, nondeterminism, and the cost of hardware by leaning on simulation, record and replay, fault injection, and carefully staged field validation. Designing for testability, defining oracles and operational domains, measuring with balanced metrics, and feeding every defect back into the suite produce a strategy that improves over time and yields credible, traceable evidence for stakeholders and regulators.

**Related Topics**

- Unit testing frameworks and patterns (pytest, GoogleTest, JUnit, and ROS 2 `launch_testing`)
- Test-driven development (TDD) and behavior-driven development (BDD)
- Test doubles, mocking libraries, and contract testing
- Static analysis, linting, and formal verification complements to testing
- Code coverage tools, MC/DC measurement, and mutation testing frameworks
- Property-based testing and fuzzing tools
- Simulation-based verification and scenario-based testing for autonomy
- Hardware-in-the-loop test bench design
- Continuous integration and continuous delivery pipelines for robotics software
- Functional safety standards and safety case construction
- Flaky test detection and test suite maintenance
- Performance, load, and soak testing methodologies
- Chaos engineering and fault-injection frameworks
- Test management, traceability tools, and defect lifecycle management
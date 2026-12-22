## Behavior Driven Development


**Behavior Driven Development (BDD)** is a collaborative software development approach that extends Test Driven Development by expressing the desired behavior of a system as concrete, human-readable examples written in a shared domain language. Those examples serve three purposes at once: they are a communication tool between technical and non-technical stakeholders, living documentation of what the system does, and automated acceptance tests that verify it. BDD was introduced by Dan North in the mid-2000s as a response to confusion about what to test and how to name tests, and it is commonly described as "TDD done right, with a focus on behavior and shared understanding." In robotics and automation, BDD is particularly useful because operators, safety engineers, domain experts, and developers must agree on what a robot should do (and must never do) in specific situations, long before hardware is involved.

### Definitions and Terminology

- **Behavior**: an observable outcome of the system in response to a context and an event, described from the perspective of a user, operator, or neighboring system.
- **Feature**: a distinct capability of the system, described in a single feature file (for example, "Obstacle stop").
- **Scenario**: one concrete example of a feature's behavior, written as a sequence of steps.
- **Scenario Outline**: a scenario template run once per row of an `Examples` table, used for data-driven variations.
- **Step**: a single line beginning with a keyword (`Given`, `When`, `Then`, `And`, `But`) that is bound to executable code.
- **Given / When / Then**: the canonical structure. *Given* establishes context, *When* performs the action or event, *Then* asserts the observable outcome.
- **Gherkin**: the plain-text, line-oriented language used to write features and scenarios. It is the format used by Cucumber, Behave, SpecFlow, and pytest-bdd.
- **Step definition**: the code that implements a Gherkin step.
- **Background**: steps shared by every scenario in a feature, run before each scenario.
- **Ubiquitous language**: a vocabulary shared by all stakeholders, taken from Domain-Driven Design, used consistently in conversation, specifications, and code.
- **Living documentation**: specifications that stay accurate because they are executed on every build.
- **Three Amigos**: a short meeting of (at minimum) a business or domain perspective, a development perspective, and a testing perspective to explore a story and agree on examples.
- **Example Mapping**: a structured conversation technique using four card types (story, rules, examples, questions) to break a story into rules and examples.
- **Discovery, Formulation, Automation**: the three BDD practices (explore with conversation, document examples in Gherkin, then automate them).
- **Specification by Example**: a closely related practice in which requirements are captured as concrete examples.

### The BDD Process

BDD is as much a conversation practice as a testing technique. The tooling follows the conversation, not the other way around.

```mermaid
flowchart TD
    A["Discovery: Three Amigos workshop + Example Mapping"] --> B["Formulation: write scenarios in Gherkin"]
    B --> C["Automation: bind steps to code (RED)"]
    C --> D["Implement behavior (GREEN)"]
    D --> E["Refactor code and steps"]
    E --> F["Scenarios become living documentation"]
    F --> G["New insight or change request"]
    G --> A
```

| Phase | Activity | Output |
| --- | --- | --- |
| Discovery | Stakeholders explore a story with concrete examples; surface rules, edge cases, and open questions | Rules, examples, and a list of questions |
| Formulation | Examples are written in Gherkin using domain vocabulary | Feature files reviewed by all roles |
| Automation | Steps are bound to code that drives the system | Executable, initially failing specifications |
| Implementation | Developers make the scenarios pass, using TDD at the unit level | Working software and a unit-test safety net |
| Maintenance | Scenarios are refined as understanding changes | Accurate living documentation |

**Key Points**

- The primary value of BDD is shared understanding; automation is a secondary benefit.
- BDD scenarios and TDD unit tests are complementary: scenarios describe behavior at the feature level (the "outer loop"), unit tests drive the design of components (the "inner loop").
- A team that writes Gherkin without the conversation is using Cucumber as a test tool, not practicing BDD.

### Example Mapping

Example Mapping is a lightweight (typically around 25 minutes) technique to structure a Three Amigos session using colored cards.

```mermaid
flowchart TD
    S["Story (yellow): Robot stops for obstacles"]
    S --> R1["Rule (blue): Stop if obstacle within stop distance"]
    S --> R2["Rule (blue): Resume only after path is clear"]
    S --> Q1["Question (red): What if the sensor reading is invalid?"]
    R1 --> E1["Example (green): Obstacle at 0.3 m, stop distance 0.5 m, robot stops"]
    R1 --> E2["Example (green): Obstacle at 0.5 m exactly, robot stops"]
    R1 --> E3["Example (green): Obstacle at 2.0 m, robot continues"]
    R2 --> E4["Example (green): Obstacle removed, robot resumes"]
```

| Card | Colour (conventional) | Meaning |
| --- | --- | --- |
| Story | Yellow | The user story or capability being discussed |
| Rule | Blue | A business or safety rule that governs the story |
| Example | Green | A concrete case illustrating a rule |
| Question | Red | An unresolved question needing an answer before development |

A story with many red cards is not ready for development; a story with too many rules should be split.

### Gherkin Syntax in Depth

#### Core Keywords

| Keyword | Purpose |
| --- | --- |
| `Feature` | Names the capability and gives a free-text description |
| `Rule` | Groups scenarios that illustrate one business rule (Gherkin 6+) |
| `Background` | Steps run before every scenario in the feature |
| `Scenario` / `Example` | One concrete example |
| `Scenario Outline` / `Scenario Template` | Parameterized scenario |
| `Examples` | Data table for an outline |
| `Given`, `When`, `Then` | Context, action, outcome |
| `And`, `But` | Continue the previous step type |
| `*` | Generic bullet-style step keyword |
| `#` | Comment line |
| `@tag` | Tag for filtering and hooks |
| `"""` | Doc string for multi-line text arguments |
| `|` | Data table cell delimiter |

#### Anatomy of a Feature File

```gherkin
@safety
Feature: Obstacle stop
  As a warehouse operator
  I want the robot to stop when an obstacle is close
  So that people and goods are not harmed

  Background:
    Given a mobile robot with a stop distance of 0.5 metres
    And the robot is in the "idle" state

  Rule: The robot stops when an obstacle is at or inside the stop distance

    Scenario: Robot stops for a close obstacle
      Given the robot is moving forward at 0.5 m/s
      When an obstacle is detected at 0.3 metres
      Then the robot commands zero velocity
      And the robot is in the "stopped" state

    Scenario: Robot stops when the obstacle is exactly at the threshold
      Given the robot is moving forward at 0.5 m/s
      When an obstacle is detected at 0.5 metres
      Then the robot is in the "stopped" state

    Scenario: Robot continues when the path is clear
      Given the robot is moving forward at 0.5 m/s
      When an obstacle is detected at 2.0 metres
      Then the robot is in the "moving" state
```

#### Scenario Outline with Examples

```gherkin
Feature: Velocity limiting

  Scenario Outline: Requested speed is clamped to the safe maximum
    Given a velocity limiter with a maximum of <max> m/s
    When a speed of <requested> m/s is requested
    Then the commanded speed is <commanded> m/s

    Examples: Forward and reverse
| max | requested | commanded |
| 1.0 | 0.5       | 0.5       |
| 1.0 | 2.0       | 1.0       |
| 1.0 | -2.0      | -1.0      |
```

#### Data Tables and Doc Strings

```gherkin
Scenario: Waypoints are followed in order
  Given the following waypoints:
| name  | x   | y   |
| dock  | 0.0 | 0.0 |
| aisle | 5.0 | 0.0 |
| shelf | 5.0 | 3.0 |
  When the robot executes the route
  Then it visits the waypoints in this order: "dock, aisle, shelf"
```

```gherkin
Scenario: Fault is logged with a message
  When the lidar driver reports a failure
  Then the event log contains:
    """
    FAULT: lidar timeout after 500 ms
    """
```

#### Tags and Hooks

Tags classify scenarios so that subsets can be selected in CI, for example `@smoke`, `@safety`, `@simulation`, `@hardware`, `@wip`, or `@slow`.

```bash
# behave: run only safety scenarios, skip work-in-progress
behave --tags=@safety --tags=-@wip

# pytest-bdd (tags become pytest markers)
pytest -m safety
```

### Writing Good Scenarios

#### Declarative vs. Imperative Style

Prefer scenarios that describe *what* behavior is expected in domain terms, not *how* the interface is manipulated.

| Imperative (avoid) | Declarative (prefer) |
| --- | --- |
| Given I send `{"type":"cmd_vel","linear":0.5}` to topic `/cmd_vel` | Given the robot is moving forward at 0.5 m/s |
| When I publish `0.3` on `/scan/min_range` | When an obstacle is detected at 0.3 metres |
| Then I read `/state` and check it equals `2` | Then the robot is in the "stopped" state |

Imperative scenarios are brittle, hard for stakeholders to read, and couple the specification to implementation details such as topic names. Declarative scenarios keep the technical mapping inside step definitions.

#### Guidelines

- **One behavior per scenario.** Multiple `When` steps usually indicate more than one behavior.
- **Use business language.** Avoid technical terms the domain experts would not use.
- **Keep scenarios short.** [Inference] A commonly cited guideline is roughly 3 to 7 steps per scenario.
- **Make scenarios independent.** Each should set up its own context and not depend on another scenario's side effects.
- **Use Background sparingly.** Long backgrounds hide context; keep it to what is truly shared.
- **Write in the present tense** and in the third person or from the actor's perspective.
- **Name scenarios by the behavior**, not by the test mechanics.
- **Include negative and boundary examples**, especially for safety rules.
- **Avoid incidental details** (exact usernames, ids, coordinates) that do not affect the outcome.

**Key Points**

- A scenario is a specification, not a script. If a stakeholder cannot read and validate it, it has failed its main purpose.
- Boundary examples (a threshold exactly at the limit) uncover off-by-one ambiguity in rules early.

### Automating Scenarios: Python with Behave

**Behave** is a popular BDD framework for Python. Features live in `features/`, step definitions in `features/steps/`, and shared setup in `features/environment.py`.

```text
project/
├── features/
│   ├── environment.py
│   ├── obstacle_stop.feature
│   └── steps/
│       └── obstacle_steps.py
└── robot_core/
    ├── fsm.py
    └── avoider.py
```

The system under test is a small controller that combines an obstacle check with a state machine. For brevity it is implemented here directly:

```python
# robot_core/robot.py
from enum import Enum


class State(Enum):
    IDLE = "idle"
    MOVING = "moving"
    STOPPED = "stopped"


class Robot:
    def __init__(self, stop_distance_m):
        self.stop_distance_m = stop_distance_m
        self.state = State.IDLE
        self.commanded_velocity = 0.0

    def move_forward(self, speed_mps):
        self.commanded_velocity = speed_mps
        self.state = State.MOVING

    def on_obstacle(self, distance_m):
        if distance_m <= self.stop_distance_m:
            self.commanded_velocity = 0.0
            self.state = State.STOPPED
```

The feature file (using the scenarios shown earlier) is bound to code by step definitions:

```python
# features/steps/obstacle_steps.py
from behave import given, when, then
from robot_core.robot import Robot


@given("a mobile robot with a stop distance of {distance:g} metres")
def step_create_robot(context, distance):
    context.robot = Robot(stop_distance_m=distance)


@given('the robot is in the "{state}" state')
def step_robot_in_state(context, state):
    assert context.robot.state.value == state


@given("the robot is moving forward at {speed:g} m/s")
def step_robot_moving(context, speed):
    context.robot.move_forward(speed)


@when("an obstacle is detected at {distance:g} metres")
def step_obstacle_detected(context, distance):
    context.robot.on_obstacle(distance)


@then("the robot commands zero velocity")
def step_zero_velocity(context):
    assert context.robot.commanded_velocity == 0.0


@then('the robot is in the "{state}" state')
def step_robot_state(context, state):
    actual = context.robot.state.value
    assert actual == state, f"expected {state!r}, got {actual!r}"
```

Environment hooks handle setup and teardown:

```python
# features/environment.py
def before_scenario(context, scenario):
    context.robot = None


def after_scenario(context, scenario):
    # Release simulators, ports, or temp files here.
    pass
```

Running the suite:

```bash
behave features/ --tags=@safety
```

**Output**

Illustrative output only; formatting and counts vary by Behave version and feature content.

```text
Feature: Obstacle stop # features/obstacle_stop.feature:2

  Scenario: Robot stops for a close obstacle
    Given a mobile robot with a stop distance of 0.5 metres ... passed
    And the robot is in the "idle" state ... passed
    Given the robot is moving forward at 0.5 m/s ... passed
    When an obstacle is detected at 0.3 metres ... passed
    Then the robot commands zero velocity ... passed
    And the robot is in the "stopped" state ... passed

1 feature passed, 0 failed, 0 skipped
3 scenarios passed, 0 failed, 0 skipped
```

A typed step parser such as `{distance:g}` converts the matched text to a float. Behave also supports regular-expression matching, but its step-matcher modes and parse-type behavior can vary between versions, so check the documentation for the version in use.

### Automating Scenarios: pytest-bdd

**pytest-bdd** integrates Gherkin features into the pytest ecosystem, so fixtures, markers, and plugins all work as usual.

```python
# tests/test_obstacle_stop.py
import pytest
from pytest_bdd import scenarios, given, when, then, parsers

from robot_core.robot import Robot

scenarios("../features/obstacle_stop.feature")


@pytest.fixture
def robot_context():
    return {}


@given(
    parsers.parse("a mobile robot with a stop distance of {distance:g} metres"),
    target_fixture="robot",
)
def _robot(distance):
    return Robot(stop_distance_m=distance)


@given(parsers.parse("the robot is moving forward at {speed:g} m/s"))
def _moving(robot, speed):
    robot.move_forward(speed)


@when(parsers.parse("an obstacle is detected at {distance:g} metres"))
def _obstacle(robot, distance):
    robot.on_obstacle(distance)


@then(parsers.parse('the robot is in the "{state}" state'))
def _state(robot, state):
    assert robot.state.value == state
```

The `target_fixture` argument exposes a step's return value as a pytest fixture for later steps. Exact decorator signatures and feature-path resolution differ between pytest-bdd versions, so verify against the installed release. Note that the `Background` step `the robot is in the "idle" state` in the earlier feature also needs a matching step definition for this module to run that feature end to end.

### Automating Scenarios: Cucumber (JVM and JavaScript)

Cucumber is the reference implementation of Gherkin, available for Java, JavaScript, Ruby, and other languages. An equivalent step definition in JavaScript with `@cucumber/cucumber`:

```javascript
// features/step_definitions/obstacle_steps.js
const { Given, When, Then } = require("@cucumber/cucumber");
const assert = require("assert");
const { Robot } = require("../../src/robot");

Given("a mobile robot with a stop distance of {float} metres", function (distance) {
  this.robot = new Robot({ stopDistance: distance });
});

Given("the robot is moving forward at {float} m/s", function (speed) {
  this.robot.moveForward(speed);
});

When("an obstacle is detected at {float} metres", function (distance) {
  this.robot.onObstacle(distance);
});

Then("the robot is in the {string} state", function (state) {
  assert.strictEqual(this.robot.state, state);
});
```

Cucumber Expressions (`{float}`, `{int}`, `{string}`, `{word}`) provide typed parameters without hand-written regular expressions.

### Architecture of a BDD Test Suite

Layering keeps scenarios readable and keeps technical detail replaceable.

```mermaid
flowchart TD
    A["Feature files (Gherkin, domain language)"] --> B["Step definitions (thin glue)"]
    B --> C["Domain driver / test DSL layer"]
    C --> D1["In-process adapter: calls domain code directly"]
    C --> D2["Simulation adapter: drives simulator via API"]
    C --> D3["Hardware adapter: drives real robot (restricted)"]
```

| Layer | Responsibility | Changes when |
| --- | --- | --- |
| Feature files | State behavior in business terms | Requirements change |
| Step definitions | Translate sentences into driver calls; no business logic | Wording changes |
| Driver / DSL layer | Offers operations such as `robot.move_forward(speed)` | Interfaces change |
| Adapters | Connect the driver to a specific execution target | Infrastructure changes |

The same feature file can run against several adapters, giving a fast in-process run on every commit and slower simulation or hardware runs on a schedule. Selection is typically by environment variable or command-line option:

```python
# features/environment.py
import os


def before_all(context):
    target = os.environ.get("BDD_TARGET", "inprocess")
    if target == "inprocess":
        from drivers.inprocess import InProcessDriver as Driver
    elif target == "simulation":
        from drivers.simulation import SimulationDriver as Driver
    else:
        raise ValueError(f"Unknown BDD_TARGET: {target}")
    context.driver_class = Driver


def before_scenario(context, scenario):
    context.driver = context.driver_class()


def after_scenario(context, scenario):
    context.driver.shutdown()
```

### BDD for Robotics and Automation

#### Where BDD Fits

| Use | Example |
| --- | --- |
| Operational behavior | Docking, picking, path following, task scheduling |
| Safety requirements | Protective stops, speed limits in zones, watchdog behavior |
| Fault handling | Sensor dropout, communication loss, low battery |
| Human-robot interaction | Handover, speed reduction near people, voice or UI commands |
| Fleet and orchestration | Task allocation, traffic management, deadlock resolution |

BDD is less suitable for low-level numerical algorithms (filters, control laws) where unit tests with tolerances are the better tool, and for continuous real-time behavior where timing at the millisecond level is the point of the test.

#### Example: Safety Feature with Boundary and Fault Cases

```gherkin
@safety @simulation
Feature: Protective stop in human zones
  As a safety officer
  I want the robot to slow and stop near people
  So that contact is avoided

  Background:
    Given a mobile robot with a warning zone of 2.0 metres and a protective zone of 0.8 metres

  Rule: Speed is reduced in the warning zone

    Scenario: Robot slows when a person enters the warning zone
      Given the robot is travelling at 1.5 m/s
      When a person is detected 1.5 metres ahead
      Then the robot's speed limit is 0.5 m/s

  Rule: Robot stops in the protective zone

    Scenario: Robot stops when a person enters the protective zone
      Given the robot is travelling at 1.5 m/s
      When a person is detected 0.6 metres ahead
      Then the robot is stopped
      And a protective stop event is logged

  Rule: Loss of perception is treated as unsafe

    Scenario: Robot stops when the safety scanner stops reporting
      Given the robot is travelling at 1.0 m/s
      When the safety scanner has not reported for 200 milliseconds
      Then the robot is stopped
      And a "scanner timeout" fault is logged
```

The numbers in this example (zone distances, speeds, timeouts) are illustrative. Real values for safety functions come from a documented risk assessment and applicable standards, and BDD scenarios do not replace formal safety validation.

#### Example: Task Behavior with Scenario Outline

```gherkin
Feature: Battery-aware task acceptance

  Scenario Outline: Robot accepts or declines tasks based on battery level
    Given the robot's battery is at <battery>%
    When it is offered a task requiring <required>% of battery
    Then the task is <outcome>

    Examples:
| battery | required | outcome  |
| 80      | 30       | accepted |
| 35      | 30       | declined |
| 100     | 100      | declined |
```

The third row encodes a business assumption (a reserve must remain after a task). This is a rule that Discovery should make explicit, which is exactly the type of ambiguity BDD is designed to surface.

#### Driving a Simulator or ROS 2 System

Step definitions can call a driver that publishes to topics and waits on conditions. A key practice is to wait on observable conditions with a timeout rather than fixed sleeps.

```python
# drivers/ros_driver.py  (sketch; adapt to your ROS 2 distribution and node design)
import time


class RosDriver:
    def __init__(self, node):
        self._node = node          # an rclpy node created by the test harness
        self.last_state = None

    def wait_until(self, predicate, timeout_s=5.0, poll_s=0.05):
        deadline = time.monotonic() + timeout_s
        while time.monotonic() < deadline:
            if predicate():
                return True
            time.sleep(poll_s)
        return False
```

```python
@then('the robot is in the "{state}" state')
def step_state(context, state):
    ok = context.driver.wait_until(lambda: context.driver.last_state == state)
    assert ok, f"timed out waiting for state {state!r}; last was {context.driver.last_state!r}"
```

Scenarios that run against simulators are slower and can be non-deterministic, so they are best tagged and run in a dedicated CI stage. Use simulated time and seeded randomness where the simulator supports them.

### BDD and TDD Together (Double Loop)

```mermaid
flowchart TD
    A["Write failing scenario (outer loop RED)"] --> B["Write failing unit test (inner loop RED)"]
    B --> C["Make unit test pass (inner GREEN)"]
    C --> D["Refactor"]
    D --> E{"Scenario passes?"}
    E -->|no| B
    E -->|yes| F["Scenario GREEN: refactor and commit"]
    F --> G["Next scenario"]
    G --> A
```

| Aspect | BDD (outer loop) | TDD (inner loop) |
| --- | --- | --- |
| Granularity | Feature behavior | Unit or class |
| Audience | Whole team and stakeholders | Developers |
| Language | Domain language (Gherkin) | Programming language |
| Speed | Seconds to minutes | Milliseconds |
| Question answered | "Does the system do what was agreed?" | "Does this unit work as designed?" |
| Typical count | Dozens to hundreds | Hundreds to thousands |

### BDD, ATDD, and Specification by Example

| Term | Emphasis | Typical artifact |
| --- | --- | --- |
| BDD | Shared understanding through conversation and examples; behavior-focused language | Gherkin features, ubiquitous language |
| ATDD | Acceptance criteria defined first and automated | Acceptance tests in any notation |
| Specification by Example | Requirements captured as concrete examples that act as living documentation | Examples tables, executable specs |

These practices overlap heavily, and the terms are used inconsistently in industry. In practice, the differences matter less than the shared principle of collaborating on concrete examples before building.

### Integrating BDD into CI/CD

```yaml
name: bdd

on:
  pull_request:
  push:
    branches: [main]
  schedule:
    - cron: "0 3 * * *"

jobs:
  bdd-fast:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.11"
      - run: pip install behave
      - run: BDD_TARGET=inprocess behave features/ --tags=-@simulation --tags=-@hardware --junit --junit-directory reports/
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: bdd-reports
          path: reports/

  bdd-simulation:
    if: github.event_name == 'schedule'
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: echo "Start simulator service, then run behave with BDD_TARGET=simulation"
```

Action versions and CLI flags change over time, so confirm syntax in current documentation. Publishing generated reports (for example, HTML or JUnit XML) makes the living documentation visible to non-developers.

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Problem | Remedy |
| --- | --- | --- |
| Gherkin without conversation | Developers write scenarios alone; stakeholders never validate them | Hold Three Amigos sessions; review features with domain experts |
| Imperative, UI-driven scenarios | Brittle and unreadable | Write declarative scenarios; push technical detail into step code |
| Scenarios as unit tests | Slow suites with excessive detail | Reserve BDD for behavior; use unit tests for algorithms and edge math |
| Too many steps per scenario | Obscures the point of the example | Split into focused scenarios; extract Background carefully |
| Conjunctive steps (`Given A and B and C` crammed into one line) | Low reuse and unclear intent | One fact per step, reusable wording |
| Step definitions with business logic | Logic duplicated in tests and production | Keep steps thin; delegate to drivers and domain code |
| Shared mutable state between scenarios | Order-dependent failures | Reset in `before_scenario`; make scenarios independent |
| Step explosion and near-duplicate steps | Maintenance burden | Use parameters; maintain a step vocabulary |
| Fixed `sleep` waits | Slow and flaky | Poll for conditions with timeouts |
| Testing everything end to end | Slow, flaky feedback | Place most checks at lower levels of the test pyramid |
| Ignoring failing scenarios | Documentation becomes untrustworthy | Treat red scenarios as build failures; quarantine deliberately |
| Vague outcomes (`Then it works`) | Cannot be verified | Assert specific, observable results |

### Benefits and Limitations

#### Benefits

- Builds a shared vocabulary and reduces misunderstanding between roles.
- Surfaces ambiguous or missing requirements before implementation.
- Produces executable, always-current documentation.
- Makes safety rules and failure behaviors explicit and reviewable.
- Provides high-level regression protection for key behaviors.
- Supports traceability from requirements to automated checks.

#### Limitations

- Needs ongoing collaboration; without it, value drops sharply.
- Adds a maintenance layer (feature files plus step definitions).
- Not efficient for fine-grained, numeric, or timing-critical verification.
- Scenario suites can become slow if overused at the system level.
- Domain experts must be willing and available to take part.
- Does not replace formal verification, hazard analysis, or hardware validation for safety-critical functions.

### Best Practices Summary

- Start with the conversation: run Three Amigos and Example Mapping before writing Gherkin.
- Write declarative, domain-language scenarios with one behavior each.
- Include boundary, negative, and fault examples, especially for safety rules.
- Keep step definitions thin and put technical detail in a driver layer with swappable adapters.
- Combine BDD (outer loop) with TDD (inner loop) for development.
- Tag scenarios by speed and target, and run the fast subset on every change.
- Wait on observable conditions with timeouts; seed randomness; use simulated time.
- Treat feature files as shared, reviewed artifacts and keep them in version control.
- Publish scenario reports as living documentation.
- Do not treat BDD scenarios as a substitute for formal safety validation.

**Conclusion**

Behavior Driven Development unites requirements, specification, and automated verification through concrete examples written in a shared language. By pairing collaborative discovery (Three Amigos, Example Mapping) with executable Gherkin scenarios, teams in robotics and automation can agree on how a system should behave in normal, boundary, and failure situations before building it. When layered on top of fast TDD-driven unit tests and executed against in-process, simulated, and hardware targets, BDD provides both clear communication and dependable high-level regression coverage.

**Related Topics**

- Example Mapping and Three Amigos facilitation techniques
- Domain-Driven Design and ubiquitous language
- Acceptance Test Driven Development (ATDD) and Specification by Example
- Gherkin best practices and style guides
- Cucumber, Behave, pytest-bdd, and SpecFlow tooling comparison
- Test pyramid and test automation strategy
- Simulation-based scenario testing and scenario description languages
- Hardware-in-the-Loop (HIL) test architectures
- Living documentation and report publishing
- Safety requirements engineering and hazard analysis
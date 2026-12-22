## Naming, Readability, and Clean Code Principles


### Overview

Clean code is code that a competent engineer can read, understand, and safely change without excessive effort. In robotics and automation, this matters more than in many domains: code drives physical actuators, runs unattended, mixes units and coordinate frames, and is maintained by teams that span mechanical, electrical, and software disciplines. A misleading variable name such as `speed` (is it m/s, rad/s, or RPM?) can translate directly into hardware damage or unsafe behavior.

Readability is a property of the code as a communication medium: source code is read far more often than it is written, so optimizing for the reader is the highest-leverage habit a team can adopt.

**Key Points**

- Names are the primary documentation of intent; good names remove the need for many comments.
- Readable code has small, focused units, consistent style, low nesting, and explicit handling of units, frames, and states.
- Clean code principles (SRP, DRY, KISS, YAGNI, Law of Demeter) are heuristics, not laws; apply them with judgment and context.
- Automated tooling (formatters, linters, type checkers) enforces mechanical consistency so reviews can focus on design.

---

### The Pillars of Readable Code

```mermaid
flowchart TD
    A[Readable Code] --> B[Naming]
    A --> C[Structure]
    A --> D[Consistency]
    A --> E[Expressiveness]
    A --> F[Documentation]
    B --> B1[Intent-revealing names]
    B --> B2[Units and frames in names]
    C --> C1[Small functions]
    C --> C2[Low nesting]
    C --> C3[Single responsibility]
    D --> D1[Formatter and linter]
    D --> D2[Shared conventions]
    E --> E1[Types and enums]
    E --> E2[Named constants]
    F --> F1[Docstrings]
    F --> F2[Comments explaining why]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 170" width="700" height="170" font-family="sans-serif" font-size="13">
<text x="350" y="20" text-anchor="middle" font-weight="bold">Cost of Ambiguity vs. Clarity (svg_diagram)</text>
<rect x="20" y="50" width="150" height="70" rx="8" fill="#fdecea" stroke="#c0392b" />
<text x="95" y="80" text-anchor="middle">Vague name</text>
<text x="95" y="100" text-anchor="middle">speed = 5</text>
<rect x="270" y="50" width="150" height="70" rx="8" fill="#fff4e0" stroke="#c98a1b" />
<text x="345" y="80" text-anchor="middle">Reader guesses</text>
<text x="345" y="100" text-anchor="middle">m/s? RPM? rad/s?</text>
<rect x="520" y="50" width="160" height="70" rx="8" fill="#fdecea" stroke="#c0392b" />
<text x="600" y="80" text-anchor="middle">Wrong assumption</text>
<text x="600" y="100" text-anchor="middle">Unit bug on hardware</text>
<line x1="170" y1="85" x2="268" y2="85" stroke="#444" stroke-width="2" marker-end="url(#a2)" />
<line x1="420" y1="85" x2="518" y2="85" stroke="#444" stroke-width="2" marker-end="url(#a2)" />
<text x="350" y="150" text-anchor="middle">Fix: wheel_speed_mps = 5.0</text>
</svg>

---

### Naming Principles

### 1. Reveal Intent

A name should answer why it exists, what it does, and how it is used. If a name needs a comment to explain it, the name is usually wrong.

**Example**

```python
# Poor
d = 0.35
t = 12
def calc(a, b):
    return a * b

# Better
wheel_diameter_m = 0.35
watchdog_timeout_s = 12
def compute_distance_m(speed_mps: float, duration_s: float) -> float:
    return speed_mps * duration_s
```

### 2. Encode Units, Frames, and Reference Points

Physical systems are full of quantities whose meaning depends on units and coordinate frames. Put the unit or frame in the name (or in the type) when the language cannot enforce it.

| Ambiguous | Clear |
| --- | --- |
| `angle` | `joint_angle_rad` or `joint_angle_deg` |
| `timeout` | `command_timeout_ms` |
| `pose` | `pose_in_map_frame` or `base_link_pose_odom` |
| `velocity` | `linear_velocity_mps` |
| `current` | `motor_current_a` |
| `temp` | `coolant_temperature_c` |

Where practical, prefer types over naming conventions, since a type is checked by tools and a name is not:

```python
from typing import NewType

Radians = NewType("Radians", float)
Meters = NewType("Meters", float)

def set_joint_target(angle: Radians) -> None:
    ...

set_joint_target(Radians(1.57))
```

`NewType` is erased at runtime; it provides value only when a static type checker such as `mypy` or `pyright` is run.

### 3. Use Pronounceable, Searchable Names

Avoid cryptic abbreviations and single-letter names outside tiny scopes. Names should be easy to discuss aloud in code review and easy to find with search.

```python
# Hard to search and discuss
mtr_cur_lim = 10.5
gpc = 3

# Easy to search and discuss
motor_current_limit_a = 10.5
gripper_close_attempt_count = 3
```

Single-letter names are acceptable in narrow, conventional contexts, such as loop indices (`i`, `j`), mathematical notation that mirrors a documented formula (`dt`, `x`, `y`, `theta`), or short comprehension variables.

### 4. Avoid Disinformation and Noise Words

- Do not call something `list` if it is not a list (`robot_list` that is actually a `dict`).
- Avoid meaningless distinctions like `data`, `info`, `manager`, `handler`, `util` when a specific noun exists.
- Avoid names that differ only slightly (`controller_config` vs `controller_configs`).
- Avoid negated booleans that create double negatives.

```python
# Confusing double negative
if not is_not_calibrated:
    ...

# Clear
if is_calibrated:
    ...
```

### 5. Follow Language Conventions

For Python, PEP 8 conventions are the widely adopted baseline:

| Element | Convention | Example |
| --- | --- | --- |
| Variables, functions, methods | `snake_case` | `read_encoder_ticks` |
| Classes, exceptions | `PascalCase` | `MotorController`, `CalibrationError` |
| Constants | `UPPER_SNAKE_CASE` | `MAX_JOINT_TORQUE_NM` |
| Modules, packages | short `lowercase` | `kinematics`, `serial_link` |
| Private/internal | leading underscore | `_parse_frame` |

Other ecosystems differ (for example, C++ often uses `PascalCase` for types and either `snake_case` or `camelCase` for functions depending on the style guide, and ROS 2 has its own naming conventions for topics, packages, and nodes). Follow the convention of the language and project you are working in, and do not mix styles within a codebase.

### 6. Name by Role: Functions, Booleans, and Classes

| Kind | Guideline | Examples |
| --- | --- | --- |
| Functions | Verb or verb phrase describing the action | `home_axis`, `parse_telemetry_frame` |
| Predicates / booleans | Read as a yes/no question | `is_connected`, `has_fault`, `should_retry` |
| Classes | Noun describing a thing or responsibility | `TrajectoryPlanner`, `SerialLink` |
| Conversions | Make the direction explicit | `deg_to_rad`, `ticks_to_meters` |
| Getters with cost | Signal expense when non-trivial | `load_calibration()` rather than `calibration` |

### 7. Use One Word per Concept

Pick one term for one concept across the project. If some modules say `fetch`, others `retrieve`, and others `get` for the same operation, readers are forced to wonder whether they differ.

---

### Functions and Structure

### Small, Focused Functions (Single Responsibility)

A function should do one thing at one level of abstraction. A useful test: can you describe it in one sentence without using "and"?

**Example**

```python
# Before: parses, validates, converts, logs, and commands in one function
def handle(raw):
    parts = raw.split(",")
    if len(parts) != 4:
        print("bad")
        return
    v = float(parts[1]) * 0.001
    if v > 2.0:
        v = 2.0
    send(v)

# After: each function has a single job
MAX_LINEAR_SPEED_MPS = 2.0

def parse_speed_command(raw_frame: str) -> float:
    fields = raw_frame.split(",")
    if len(fields) != 4:
        raise ValueError(f"Expected 4 fields, got {len(fields)}: {raw_frame!r}")
    speed_mm_per_s = float(fields[1])
    return speed_mm_per_s * 0.001

def clamp_speed(speed_mps: float) -> float:
    return min(speed_mps, MAX_LINEAR_SPEED_MPS)

def handle_speed_frame(raw_frame: str) -> None:
    speed_mps = clamp_speed(parse_speed_command(raw_frame))
    send_speed_command(speed_mps)
```

### Reduce Nesting with Guard Clauses

Deep nesting forces the reader to hold many conditions in mind. Handle invalid or trivial cases early and return.

```python
# Deeply nested
def start_motion(robot):
    if robot.is_connected:
        if not robot.has_fault:
            if robot.is_homed:
                robot.move()
            else:
                raise RuntimeError("Not homed")
        else:
            raise RuntimeError("Fault active")
    else:
        raise RuntimeError("Not connected")

# Guard clauses
def start_motion(robot):
    if not robot.is_connected:
        raise RuntimeError("Not connected")
    if robot.has_fault:
        raise RuntimeError("Fault active")
    if not robot.is_homed:
        raise RuntimeError("Not homed")
    robot.move()
```

### Limit Parameters and Avoid Boolean Flags

Long parameter lists and boolean "mode" flags obscure intent at the call site.

```python
# Unclear at the call site
move(target, True, False, 5)

# Keyword-only parameters and a parameter object
from dataclasses import dataclass

@dataclass(frozen=True)
class MoveOptions:
    blocking: bool = True
    check_collisions: bool = True
    timeout_s: float = 5.0

def move(target: "Pose", *, options: MoveOptions = MoveOptions()) -> None:
    ...

move(target_pose, options=MoveOptions(blocking=False, timeout_s=5.0))
```

### Replace Magic Numbers with Named Constants

```python
# Magic numbers
if encoder_ticks > 4096 * 0.9:
    slow_down()

# Named and explained
ENCODER_TICKS_PER_REV = 4096
SLOWDOWN_THRESHOLD_FRACTION = 0.9

if encoder_ticks > ENCODER_TICKS_PER_REV * SLOWDOWN_THRESHOLD_FRACTION:
    slow_down()
```

### Prefer Enums over Strings and Integers for States

```python
from enum import Enum, auto

class RobotState(Enum):
    IDLE = auto()
    HOMING = auto()
    RUNNING = auto()
    FAULT = auto()

def can_accept_command(state: RobotState) -> bool:
    return state in (RobotState.IDLE, RobotState.RUNNING)
```

Enums make invalid states harder to represent, enable exhaustive checks by type checkers, and are searchable.

---

### Clean Code Principles

| Principle | Meaning | Robotics illustration |
| --- | --- | --- |
| **SRP** (Single Responsibility) | A unit has one reason to change | Separate motor I/O, kinematics, and logging into distinct modules |
| **DRY** (Don't Repeat Yourself) | Each piece of knowledge has one authoritative representation | One place defines the encoder-to-radian conversion |
| **KISS** (Keep It Simple) | Prefer the simplest design that works | A state machine with three states beats a generic framework you do not need |
| **YAGNI** (You Aren't Gonna Need It) | Do not build for hypothetical futures | Do not add multi-robot fleet abstractions to a single-arm script |
| **Law of Demeter** | Talk to immediate collaborators, not their internals | `arm.home()` instead of `arm.controller.driver.serial.write(...)` |
| **Separation of Concerns** | Isolate different aspects of the system | Keep safety limits separate from motion planning logic |
| **Principle of Least Surprise** | Behavior should match what the name suggests | A function named `get_position` should not move the robot |
| **Command–Query Separation** | A method either changes state or returns information, not both (as a guideline) | `read_position()` queries; `move_to()` commands |

**Key Points**

- DRY concerns duplicated *knowledge*, not merely similar-looking code. Merging two blocks that look alike but change for different reasons can create harmful coupling. [Inference] A common heuristic is to tolerate duplication until a pattern has appeared roughly three times (the "rule of three"), but this threshold is a rule of thumb, not a standard.
- Principles can conflict (DRY versus KISS, for example); the goal is the design that is easiest to understand and change.

### Example: Applying SRP and Law of Demeter

```python
# Violates SRP and Demeter: the caller reaches deep into internals
class Robot:
    def __init__(self, driver):
        self.driver = driver

robot.driver.port.write(b"HOME\n")

# Improved: a clear interface hides the transport details
class MotorDriver:
    def __init__(self, port):
        self._port = port

    def home(self) -> None:
        self._port.write(b"HOME\n")

class Robot:
    def __init__(self, driver: MotorDriver):
        self._driver = driver

    def home(self) -> None:
        self._driver.home()

robot.home()
```

---

### Comments and Docstrings

Good comments explain **why**, not **what**. When a comment restates the code, delete it or improve the name.

```python
# Noise: restates the code
# Increment the counter by one
retry_count += 1

# Valuable: explains a non-obvious constraint
# The gripper firmware drops commands sent within 20 ms of a previous one,
# so we enforce a minimum spacing.
MIN_GRIPPER_COMMAND_SPACING_S = 0.020
```

Use docstrings for public interfaces, documenting purpose, parameters (with units), return values, exceptions, and side effects.

```python
def move_to_joint_angles(angles_rad: list[float], max_velocity_rad_s: float) -> None:
    """Move the arm to the given joint configuration.

    Blocks until the motion completes or a fault is detected.

    Args:
        angles_rad: Target angle for each joint, in radians. Length must
            equal the number of joints.
        max_velocity_rad_s: Velocity cap applied to every joint, in rad/s.

    Raises:
        ValueError: If ``angles_rad`` has the wrong length.
        JointLimitError: If any target lies outside the configured limits.
        MotionFault: If the controller reports a fault during motion.
    """
```

**Key Points**

- Comments rot: when code changes and a comment does not, the comment becomes misinformation. Keep them close to the code they describe and review them as part of changes.
- Commented-out code should be deleted; version control preserves history.
- `TODO` comments should reference an owner or issue identifier so they can be tracked.
- Choose one docstring style (Google, NumPy, or reStructuredText) and use it consistently.

---

### Formatting and Consistency

Consistency reduces cognitive load and eliminates style debates in code review. Delegate it to tools.

```plaintext
# pyproject.toml (illustrative tool configuration)
[tool.ruff]
line-length = 100
target-version = "py310"

[tool.ruff.lint]
select = ["E", "F", "W", "I", "N", "B", "UP", "SIM"]

[tool.mypy]
strict = true
```

| Tool type | Examples | Purpose |
| --- | --- | --- |
| Formatter | `black`, `ruff format` | Uniform layout |
| Linter | `ruff`, `flake8`, `pylint` | Style and bug-prone patterns |
| Import sorter | `isort` or ruff's `I` rules | Deterministic import order |
| Type checker | `mypy`, `pyright` | Verifies annotations and catches unit/type confusion |
| Pre-commit hooks | `pre-commit` | Run checks before each commit |

Rule identifiers and available options vary by tool version; consult the documentation for the version in use.

---

### Error Handling as Readability

Clear error handling communicates what can go wrong and what the code does about it.

```python
# Swallows information and hides problems
try:
    reading = sensor.read()
except:
    reading = 0

# Specific, informative, and explicit about recovery
class SensorTimeoutError(Exception):
    """Raised when a sensor does not respond within its deadline."""

def read_distance_m(sensor, timeout_s: float = 0.5) -> float:
    try:
        return sensor.read(timeout=timeout_s)
    except TimeoutError as exc:
        raise SensorTimeoutError(
            f"Distance sensor did not respond within {timeout_s:.2f}s"
        ) from exc
```

**Key Points**

- Never use a bare `except:`; it also catches `KeyboardInterrupt` and `SystemExit`.
- Do not return sentinel values like `0` or `-1` that can be confused with legitimate readings for a safety-relevant quantity.
- Error messages should include the offending value, the expected range, and the context.

---

### Code Smells and Refactoring

| Smell | Symptom | Typical refactoring |
| --- | --- | --- |
| Long function | Scrolls past one screen, many responsibilities | Extract Function |
| Large class | Many unrelated methods and fields | Extract Class |
| Primitive obsession | Raw floats and strings for domain concepts | Introduce value objects or `NewType` |
| Feature envy | A method uses another object's data more than its own | Move Method |
| Shotgun surgery | One change requires edits in many places | Consolidate the responsibility |
| Duplicated logic | Same conversion in many files | Extract shared function |
| Dead code | Unused functions and branches | Delete it |
| Deep nesting | Arrow-shaped code | Guard clauses, early returns |
| Boolean flag arguments | `run(True, False)` | Split functions or use keyword-only options |

Refactor in small, verified steps: keep tests passing after every change, and separate refactoring commits from behavior-changing commits so reviewers can follow the intent.

```mermaid
flowchart LR
    A[Identify smell] --> B[Ensure tests cover behavior]
    B --> C[Apply small refactoring]
    C --> D[Run tests and linters]
    D -->|pass| E[Commit]
    D -->|fail| F[Revert or fix]
    F --> C
    E --> A
```

---

### Worked Example: Refactoring a Robot Script

**Before**

```python
def go(r, x, y, z, f):
    if f == 1:
        s = 0.5
    elif f == 2:
        s = 1.0
    else:
        s = 0.1
    if x < -0.8 or x > 0.8 or y < -0.8 or y > 0.8 or z < 0 or z > 0.6:
        print("err")
        return -1
    r.send("MOVE %f %f %f %f" % (x, y, z, s))
    return 0
```

Problems: cryptic names, magic numbers, integer mode codes, duplicated limit logic, `print` for errors, and a sentinel return value.

**After**

```python
from dataclasses import dataclass
from enum import Enum


class SpeedMode(Enum):
    SLOW = 0.1
    NORMAL = 0.5
    FAST = 1.0


@dataclass(frozen=True)
class Position:
    x_m: float
    y_m: float
    z_m: float


@dataclass(frozen=True)
class Workspace:
    x_range_m: tuple[float, float] = (-0.8, 0.8)
    y_range_m: tuple[float, float] = (-0.8, 0.8)
    z_range_m: tuple[float, float] = (0.0, 0.6)

    def contains(self, p: Position) -> bool:
        return (
            self.x_range_m[0] <= p.x_m <= self.x_range_m[1]
            and self.y_range_m[0] <= p.y_m <= self.y_range_m[1]
            and self.z_range_m[0] <= p.z_m <= self.z_range_m[1]
        )


class WorkspaceViolationError(ValueError):
    """Raised when a target lies outside the allowed workspace."""


def move_to_position(
    robot,
    target: Position,
    speed_mode: SpeedMode = SpeedMode.SLOW,
    workspace: Workspace = Workspace(),
) -> None:
    """Move the tool center point to ``target`` at the chosen speed mode."""
    if not workspace.contains(target):
        raise WorkspaceViolationError(f"Target outside workspace: {target}")
    robot.send(
        f"MOVE {target.x_m:.4f} {target.y_m:.4f} {target.z_m:.4f} {speed_mode.value:.2f}"
    )
```

**Conclusion of the example**: The new version documents units in names, centralizes limits in one type, makes invalid modes unrepresentable, and signals errors through exceptions rather than a return code that a caller might ignore. Behavior of the original mode fallback (defaulting to the slowest speed for unknown codes) is intentionally replaced by an explicit type; if legacy callers pass raw integers, add an explicit conversion at the boundary.

---

### Readability in Code Review

A short checklist reviewers can apply:

- Can I understand each function's purpose from its name and signature alone?
- Are all physical quantities labeled with units or typed?
- Are coordinate frames explicit where they matter?
- Are safety limits and thresholds named and defined in one place?
- Is anything surprising (side effects, hidden state, mutation of arguments)?
- Are failure modes handled explicitly and tested?
- Would a new team member find this understandable without the author present?
- Did automated formatting and linting pass, so the discussion can focus on design?

**Key Points**

- Review the code as the reader will experience it, not as the author intended it.
- Prefer asking questions ("What unit is this?") over prescriptive statements, and record the answer in the code so the next reader does not need to ask.

---

### Measuring Readability (Proxies)

No single metric captures readability, but some proxies help identify hotspots. Cyclomatic complexity, for a control-flow graph with $E$ edges, $N$ nodes, and $P$ connected components, is:

$$M = E - N + 2P$$

Higher values indicate more independent paths and typically more testing effort. Tools such as `radon` or `ruff` complexity rules can report it. Suggested thresholds vary between teams and are conventions rather than proven limits. [Unverified] Commonly cited guidance treats values above roughly 10 as a signal to consider simplification, but the appropriate cutoff depends on context.

Other proxies include function length, nesting depth, parameter count, and duplication percentage. Use them to prompt investigation, not as targets to game.

---

### Best Practices Checklist

- Name for intent; include units and frames in names or types.
- Follow the language and project naming conventions consistently.
- Keep functions small, focused, and at one level of abstraction.
- Use guard clauses; avoid deep nesting.
- Replace magic numbers, strings, and integer codes with constants, enums, and types.
- Comment on why, not what; document public interfaces with units, errors, and side effects.
- Automate formatting, linting, and type checking in pre-commit hooks and CI.
- Handle errors explicitly with specific exceptions and informative messages.
- Refactor continuously in small steps backed by tests.
- Treat readability as a review criterion, not an afterthought.

---

**Conclusion**

Clean code is fundamentally about respect for the next reader, who is often your future self debugging a robot at an inconvenient hour. Thoughtful naming that captures intent, units, and frames; small, single-purpose functions; explicit types and enums; meaningful comments; and automated consistency together reduce defects and speed up change. In robotics and automation, where mistakes can manifest physically, these habits are a practical safety and reliability measure as much as a stylistic preference.

**Related Topics**

- PEP 8 and PEP 257 in depth (style and docstring conventions)
- Static typing and gradual typing with `mypy` and `pyright`
- Units-of-measure libraries (for example `pint`) for dimensional safety
- Refactoring catalogs and test-driven refactoring
- SOLID design principles in depth
- Code review practices and pull request hygiene
- Linters, formatters, and pre-commit configuration
- Software complexity metrics (cyclomatic and cognitive complexity)
- API design and interface documentation generation (Sphinx, MkDocs)
- ROS 2 naming and style guidelines
- Architecture decision records (ADRs) for documenting design intent
- Technical debt management in long-lived robotics codebases
## Code Metrics


### Overview

A **code metric** is a quantitative measurement of some property of source code or of the process that produces it. Metrics do not measure "quality" directly; they act as *proxies* that highlight places where code is likely to be hard to understand, test, change, or trust. Three of the most widely taught structural metrics are:

- **Cyclomatic complexity**: the number of linearly independent execution paths through a unit of code.
- **Coupling**: the degree to which one module depends on other modules.
- **Cohesion**: the degree to which the elements inside a module belong together.

In robotics and automation, these metrics matter because control loops, state machines, sensor fusion pipelines, and hardware drivers tend to accumulate branching logic and tangled dependencies. A high-complexity function in a safety limit check, or a planner tightly coupled to a specific serial driver, is expensive to test without hardware and risky to modify.

**Key Points**

- Metrics are indicators that direct human attention, not verdicts. A high value prompts investigation; it does not prove a defect.
- The classic design heuristic is **low coupling and high cohesion**: modules should be internally focused and minimally dependent on each other.
- Thresholds are team conventions, not universal laws. Treat any numeric limit as a starting point to calibrate against your own codebase.
- Metrics are most valuable as *trends over time* and as *hotspot filters* (complex code that also changes often), rather than as absolute pass/fail gates.

---

### Where Metrics Fit

```mermaid
flowchart TD
    A[Source code] --> B[Static analysis tools]
    B --> C[Cyclomatic complexity per function]
    B --> D[Coupling per module or package]
    B --> E[Cohesion per class or module]
    C --> F[Hotspot analysis with change history]
    D --> F
    E --> F
    F --> G[Prioritized refactoring candidates]
    G --> H[Refactor with tests as safety net]
    H --> I[Re-measure and track trend]
    I --> B
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 190" width="720" height="190" font-family="sans-serif" font-size="13">
<text x="360" y="20" text-anchor="middle" font-weight="bold">Ideal Design Target: Low Coupling, High Cohesion (svg_diagram)</text>
<rect x="40" y="45" width="180" height="120" rx="10" fill="#e6f4ea" stroke="#3b8a4e" />
<text x="130" y="65" text-anchor="middle" font-weight="bold">Module A</text>
<circle cx="90" cy="105" r="14" fill="#c8e6c9" stroke="#3b8a4e" />
<circle cx="130" cy="125" r="14" fill="#c8e6c9" stroke="#3b8a4e" />
<circle cx="170" cy="105" r="14" fill="#c8e6c9" stroke="#3b8a4e" />
<line x1="90" y1="105" x2="130" y2="125" stroke="#3b8a4e" stroke-width="2" />
<line x1="130" y1="125" x2="170" y2="105" stroke="#3b8a4e" stroke-width="2" />
<line x1="90" y1="105" x2="170" y2="105" stroke="#3b8a4e" stroke-width="2" />
<rect x="500" y="45" width="180" height="120" rx="10" fill="#e6f4ea" stroke="#3b8a4e" />
<text x="590" y="65" text-anchor="middle" font-weight="bold">Module B</text>
<circle cx="550" cy="105" r="14" fill="#c8e6c9" stroke="#3b8a4e" />
<circle cx="590" cy="125" r="14" fill="#c8e6c9" stroke="#3b8a4e" />
<circle cx="630" cy="105" r="14" fill="#c8e6c9" stroke="#3b8a4e" />
<line x1="550" y1="105" x2="590" y2="125" stroke="#3b8a4e" stroke-width="2" />
<line x1="590" y1="125" x2="630" y2="105" stroke="#3b8a4e" stroke-width="2" />
<line x1="550" y1="105" x2="630" y2="105" stroke="#3b8a4e" stroke-width="2" />
<line x1="220" y1="105" x2="498" y2="105" stroke="#444" stroke-width="2" stroke-dasharray="6,4" />
<text x="360" y="95" text-anchor="middle">one narrow interface</text>
<text x="130" y="185" text-anchor="middle">high cohesion inside</text>
<text x="590" y="185" text-anchor="middle">high cohesion inside</text>
</svg>

---

## Part 1: Cyclomatic Complexity

### Definition

Introduced by Thomas McCabe in 1976, **cyclomatic complexity** counts the linearly independent paths through a program's control-flow graph. For a graph with $E$ edges, $N$ nodes, and $P$ connected components (one per function or program measured):

$$M = E - N + 2P$$

For a single function ($P = 1$) this simplifies to $M = E - N + 2$.

A practical shortcut for structured code: start at 1 and add 1 for each decision point.

$$M = D + 1$$

where $D$ is the number of decision points (`if`, `elif`, `for`, `while`, `case`/`match` arm, `except` clause, each boolean operator `and`/`or` in a condition, conditional expressions, and comprehension conditions, depending on the tool's counting rules).

**Refresher on the control-flow graph (CFG)**: a CFG is a directed graph in which nodes are basic blocks (straight-line code with no branches) and edges represent possible transfers of control between blocks.

### Worked Calculation

```python
def select_speed(distance_m: float, is_person: bool, mode: str) -> float:
    if distance_m < 0.5:                      # decision 1
        return 0.0
    if is_person and distance_m < 2.0:        # decisions 2 and 3 (if + and)
        return 0.2
    if mode == "fast":                        # decision 4
        return 1.5
    return 0.8
```

Decision points: four `if` statements plus one `and` operator, giving $D = 5$ and $M = D + 1 = 6$.

Tools differ in whether they count boolean operators; some report 4 + 1 = 5 for this function. Always check how your tool counts before comparing numbers across tools.

### CFG Illustration

```mermaid
flowchart TD
    S([start]) --> A{distance < 0.5?}
    A -->|yes| R1[return 0.0]
    A -->|no| B{is_person and distance < 2.0?}
    B -->|yes| R2[return 0.2]
    B -->|no| C{mode == fast?}
    C -->|yes| R3[return 1.5]
    C -->|no| R4[return 0.8]
    R1 --> X([end])
    R2 --> X
    R3 --> X
    R4 --> X
```

### Interpretation

| Aspect | What $M$ tells you |
| --- | --- |
| **Testing effort** | $M$ is the number of independent paths, and therefore a lower bound on the test cases needed for full branch coverage of that function |
| **Comprehension** | Higher values generally mean more conditions a reader must hold in mind |
| **Defect risk** | Studies have found correlations between complexity and defects, but results vary and complexity is often confounded with function length. [Unverified] treat it as a risk indicator rather than a reliable predictor |

**Commonly cited thresholds** (conventions vary between organizations and tools):

| Value of $M$ | Typical reading |
| --- | --- |
| 1 to 10 | Simple, low risk |
| 11 to 20 | Moderate; consider simplification |
| 21 to 50 | High; hard to test thoroughly |
| Above 50 | Very high; strong refactoring candidate |

These bands are a widely repeated rule of thumb, not a standard. Safety-critical standards and coding guidelines may set their own limits.

### Cognitive Complexity: A Complementary Metric

Cyclomatic complexity treats all decisions equally and does not penalize nesting. **Cognitive complexity** (popularized by SonarSource) attempts to approximate human understanding effort by adding penalties for nesting depth and breaks in linear flow, and by not penalizing constructs that shorten code without adding reading difficulty.

| Construct | Cyclomatic | Cognitive |
| --- | --- | --- |
| Flat sequence of 4 `if` statements | Adds 4 | Adds roughly 4 |
| 4 `if` statements nested inside each other | Adds 4 | Grows much larger due to nesting penalty |
| `switch` with many cases | Adds one per case | Typically counted once |

Exact scoring rules are defined in the tool's specification and differ across implementations.

### Measuring with Tools

```bash
pip install radon
radon cc src/ -s -a           # cyclomatic complexity, show score, average
radon cc src/ -nc             # show only rank C and worse
radon mi src/                 # maintainability index
```

Illustrative output (format and ranks depend on the tool version):

```plaintext
src/limits.py
    F 1:0 select_speed - B (6)
src/planner.py
    M 42:4 Planner.replan - D (23)
Average complexity: B (8.5)
```

`ruff` can enforce a per-function ceiling through the McCabe rule:

```toml
[tool.ruff.lint]
select = ["C90"]

[tool.ruff.lint.mccabe]
max-complexity = 10
```

For C and C++, tools such as `lizard`, `clang-tidy` (`readability-function-cognitive-complexity`), and `cppcheck` addons report complexity. Several ROS 2 style checkers and commercial analyzers offer similar features; availability varies by distribution and version.

```bash
pip install lizard
lizard src/ -C 10             # warn when a function exceeds complexity 10
```

### Reducing Cyclomatic Complexity

| Technique | Effect | Robotics example |
| --- | --- | --- |
| **Guard clauses / early return** | Flattens nesting | Reject invalid state before motion logic |
| **Extract Function** | Splits decisions across named units | `is_path_clear()`, `is_within_workspace()` |
| **Replace conditional with polymorphism or dispatch table** | Removes type-code branching | One class per sensor type |
| **Decompose conditional** | Names compound predicates | `can_start = is_ready and not has_fault` |
| **State pattern / enum-driven table** | Replaces nested state checks | Explicit state machine |
| **Data-driven configuration** | Moves branches into data | Limits table instead of `if` per joint |

**Example: Dispatch table replacing an `if/elif` chain**

```python
# Before: M grows with every new command
def handle(cmd: str, robot) -> None:
    if cmd == "home":
        robot.home()
    elif cmd == "stop":
        robot.stop()
    elif cmd == "grip":
        robot.grip()
    elif cmd == "release":
        robot.release()
    else:
        raise ValueError(cmd)

# After: M stays constant as commands are added
def build_handlers(robot) -> dict:
    return {
        "home": robot.home,
        "stop": robot.stop,
        "grip": robot.grip,
        "release": robot.release,
    }

def handle(cmd: str, handlers: dict) -> None:
    try:
        handlers[cmd]()
    except KeyError:
        raise ValueError(cmd) from None
```

The complexity has not vanished; it has moved into data. That is often the right trade because data is easier to inspect and test than nested logic, but the number of behaviors to verify is unchanged.

### Limitations of Cyclomatic Complexity

- **Ignores nesting depth and data complexity**: a flat 15-branch function and a deeply nested one score the same.
- **Correlates with size**: longer functions almost always have higher $M$; separating the two effects requires care.
- **Blind to concurrency, timing, and hardware behavior**: race conditions and deadline misses are invisible to it.
- **Gameable**: splitting a function into many tiny ones lowers per-function $M$ without reducing overall logic.
- **Language-specific counting**: `match` statements, comprehensions, and short-circuit operators are treated differently by different tools.

---

## Part 2: Coupling

### Definition

**Coupling** measures how strongly one module (function, class, package, service) depends on others. Higher coupling means a change in one module is more likely to force changes in others, and that modules cannot be understood, tested, or reused in isolation.

### Types of Coupling (Tightest to Loosest)

The following ordering originates from structured design literature (Yourdon and Constantine, and later authors); exact category names vary by source.

| Type | Description | Example |
| --- | --- | --- |
| **Content coupling** | One module modifies another's internals | Reaching into a private attribute of another class |
| **Common coupling** | Modules share global mutable state | Global `robot_state` dict written by many modules |
| **External coupling** | Modules depend on the same external format, device, or protocol | Several modules parse the same raw serial frame layout |
| **Control coupling** | One module passes a flag that dictates another's control flow | `move(target, True, False)` |
| **Stamp (data-structure) coupling** | Modules share a composite structure but use only parts of it | Passing an entire `Config` object when only one field is needed |
| **Data coupling** | Modules exchange only the primitive data they need | `compute_speed(distance_m, mode)` |
| **Message coupling** | Modules communicate only via messages or events | ROS topics, message queues |

Loose forms sit at the bottom of the table and are generally preferred.

### Afferent and Efferent Coupling

At the package or module level, two directional measures are common (popularized by Robert C. Martin):

- **Afferent coupling ($C_a$)**: the number of other modules that depend on this module (incoming dependencies; a measure of *responsibility*).
- **Efferent coupling ($C_e$)**: the number of modules this module depends on (outgoing dependencies; a measure of *vulnerability to change elsewhere*).

**Instability** combines them:

$$I = \frac{C_e}{C_a + C_e}, \quad 0 \le I \le 1$$

- $I = 0$: maximally stable (many depend on it, it depends on nothing); hard to change without affecting others.
- $I = 1$: maximally unstable (depends on others, nothing depends on it); easy to change.

**Abstractness** is the ratio of abstract elements (interfaces, abstract classes) to total elements in a package:

$$A = \frac{N_a}{N_c}$$

where $N_a$ is the number of abstract types and $N_c$ is the total number of types in the package.

The **distance from the main sequence** measures balance between abstractness and stability:

$$D = \left| A + I - 1 \right|$$

Packages with $D$ near 0 balance abstraction and stability; a stable but concrete package (low $I$, low $A$) is in the "zone of pain" because it is hard to change and has no abstractions to extend, while an abstract but unused package (high $A$, high $I$) is in the "zone of uselessness". These are design heuristics, and the interpretation depends on package size and role.

**Worked example**

| Package | $C_a$ | $C_e$ | $I$ | Interpretation |
| --- | --- | --- | --- | --- |
| `geometry` | 8 | 0 | 0.00 | Stable foundation; changes are expensive |
| `planner` | 2 | 4 | 0.67 | Depends on more than depends on it |
| `cli` | 0 | 5 | 1.00 | Leaf; free to change |

A healthy dependency direction points toward stable packages (the **Stable Dependencies Principle**): `cli` depends on `planner`, which depends on `geometry`, and not the reverse.

### Dependency Structure Illustration

```mermaid
flowchart TD
    CLI[cli  I=1.00] --> PLAN[planner  I=0.67]
    CLI --> DRV[drivers  I=0.50]
    PLAN --> GEO[geometry  I=0.00]
    DRV --> GEO
    PLAN --> IFACE[MotorPort interface  I=0.20]
    DRV -. implements .-> IFACE
```

The dashed edge shows the driver implementing an abstraction owned by the planner side, an application of the **Dependency Inversion Principle** (high-level policy does not depend on low-level detail).

### Object-Oriented Coupling Metrics

| Metric | Definition | Source |
| --- | --- | --- |
| **CBO** (Coupling Between Objects) | Number of other classes a class is coupled to (uses or is used by) | Chidamber and Kemerer metric suite |
| **RFC** (Response For a Class) | Number of methods that can be executed in response to a message to the class | Chidamber and Kemerer |
| **DIT** (Depth of Inheritance Tree) | Length of the inheritance chain to the root | Chidamber and Kemerer |
| **Fan-in / Fan-out** | Number of callers of a function / number of functions it calls | Structured design |

Fan-out is a simple and practical signal: a function that calls 15 other functions across many modules tends to be fragile.

### Measuring Coupling in Python

Import dependencies form a graph that can be extracted with the standard library.

```python
import ast
from collections import defaultdict
from pathlib import Path


def collect_imports(root: Path, package: str) -> dict[str, set[str]]:
    """Map each module in `package` to the internal modules it imports."""
    graph: dict[str, set[str]] = defaultdict(set)
    for path in root.rglob("*.py"):
        module = ".".join(path.relative_to(root).with_suffix("").parts)
        tree = ast.parse(path.read_text(encoding="utf-8"))
        for node in ast.walk(tree):
            if isinstance(node, ast.Import):
                targets = [alias.name for alias in node.names]
            elif isinstance(node, ast.ImportFrom) and node.module:
                targets = [node.module]
            else:
                continue
            for target in targets:
                if target.startswith(package):
                    graph[module].add(target)
    return graph


def coupling_report(graph: dict[str, set[str]]) -> list[tuple[str, int, int, float]]:
    efferent = {m: len(deps) for m, deps in graph.items()}
    afferent: dict[str, int] = defaultdict(int)
    for deps in graph.values():
        for dep in deps:
            afferent[dep] += 1
    rows = []
    for module in set(efferent) | set(afferent):
        ce, ca = efferent.get(module, 0), afferent.get(module, 0)
        instability = ce / (ca + ce) if (ca + ce) else 0.0
        rows.append((module, ca, ce, round(instability, 2)))
    return sorted(rows, key=lambda r: r[3])
```

This is a simplified static analysis: it ignores dynamic imports, relative import resolution, and submodule prefix subtleties, so treat its output as approximate.

**Existing tools**

```bash
pip install import-linter pydeps
lint-imports                        # enforce declared dependency contracts
pydeps src/robot_tools --max-bacon 2   # visualize import graph (requires Graphviz)
```

Import-linter contracts can encode architectural rules:

```plaintext
[importlinter]
root_package = robot_tools

[importlinter:contract:layers]
name = Layered architecture
type = layers
layers =
    robot_tools.cli
    robot_tools.planning
    robot_tools.drivers
    robot_tools.core
```

With a `layers` contract, higher layers may import lower ones but not the reverse; violations fail the check.

For C and C++, include-graph tools (`include-what-you-use`, `cinclude2dot`), build-system dependency graphs (`cmake --graphviz`), and ROS tooling such as `rqt_graph` (runtime topic connectivity) and `colcon graph` (package dependency graph) provide equivalent views.

### Reducing Coupling

| Technique | Description |
| --- | --- |
| **Depend on abstractions** | Program to a `Protocol` or abstract base class rather than a concrete driver |
| **Dependency injection** | Pass collaborators in rather than constructing or importing them inside |
| **Hide delegates** | Expose `robot.home()` rather than `robot.arm.controller.driver.home()` |
| **Anti-corruption layer / adapter** | Isolate a vendor SDK's types behind your own interface |
| **Event or message-based communication** | Publishers do not know their subscribers (ROS topics, queues) |
| **Pass only what is needed** | Pass `wheel_radius_m` instead of the whole `RobotConfig` |
| **Eliminate global state** | Replace shared mutable globals with explicit parameters |
| **Break dependency cycles** | Extract shared code to a lower layer or invert one dependency |

**Example: Hardware coupling removed through an interface**

```python
from typing import Protocol


class Encoder(Protocol):
    def read_ticks(self) -> int: ...


class OdometryEstimator:
    """Depends only on the Encoder abstraction, not on any driver."""

    def __init__(self, left: Encoder, right: Encoder, ticks_per_m: float):
        self._left = left
        self._right = right
        self._ticks_per_m = ticks_per_m

    def distance_m(self) -> float:
        mean_ticks = (self._left.read_ticks() + self._right.read_ticks()) / 2
        return mean_ticks / self._ticks_per_m


class FakeEncoder:
    def __init__(self, ticks: int):
        self._ticks = ticks

    def read_ticks(self) -> int:
        return self._ticks


def test_distance():
    est = OdometryEstimator(FakeEncoder(1000), FakeEncoder(1000), ticks_per_m=500.0)
    assert est.distance_m() == 2.0
```

### Coupling Pitfalls

- **Some coupling is necessary**: a system with zero coupling does nothing. The goal is *appropriate* coupling along stable interfaces.
- **Too many abstractions**: introducing an interface for every class increases indirection and can add complexity with little benefit (Speculative Generality).
- **Cyclic dependencies** between modules are a particularly costly form of coupling; they block independent testing and complicate build order.
- **Hidden coupling** through shared files, environment variables, timing assumptions, or hardware state is invisible to import-based tools.

---

## Part 3: Cohesion

### Definition

**Cohesion** measures how strongly the responsibilities inside a single module (function, class, package) relate to one another. A highly cohesive module has one clear purpose, and its parts work together toward it. Low cohesion produces "grab-bag" modules (`utils.py`, `helpers.py`, `Manager` classes) that change for many unrelated reasons.

### Types of Cohesion (Weakest to Strongest)

Categories from structured design literature; names vary slightly by source.

| Type | Description | Example |
| --- | --- | --- |
| **Coincidental** | Elements grouped arbitrarily | `utils.py` containing serial helpers, date parsing, and matrix math |
| **Logical** | Elements are similar in kind but do different things, selected by a flag | `do_io(kind, ...)` handling file, serial, and network I/O |
| **Temporal** | Elements run at the same time | `startup()` initializing logging, motors, and UI together |
| **Procedural** | Elements follow a sequence of steps | A function that follows a fixed checklist but touches unrelated data |
| **Communicational** | Elements operate on the same data | Functions that all work on one telemetry record |
| **Sequential** | Output of one element feeds the next | Parse, then validate, then convert |
| **Functional** | Every element contributes to one well-defined task | `compute_inverse_kinematics()` |

Functional cohesion is the target; coincidental and logical cohesion are the ones to eliminate.

### LCOM: Lack of Cohesion of Methods

For classes, the **LCOM** family of metrics estimates cohesion from how methods share instance attributes. Several variants exist (LCOM1 through LCOM4, and Henderson-Sellers' LCOM*), so always confirm which one a tool implements.

**Chidamber and Kemerer LCOM (LCOM1)**. Let $P$ be the number of method pairs that share no instance attributes, and $Q$ the number of method pairs that share at least one:

$$\text{LCOM1} = \max(P - Q,\, 0)$$

**Henderson-Sellers LCOM***, for a class with $m$ methods and $a$ attributes, where $\mu(A_j)$ is the number of methods that access attribute $A_j$:

$$\text{LCOM}^{*} = \frac{\frac{1}{a}\sum_{j=1}^{a}\mu(A_j) - m}{1 - m}$$

Values near 0 indicate high cohesion; values near 1 indicate low cohesion (undefined when $m = 1$).

**LCOM4** counts the connected components in a graph whose nodes are methods and whose edges link methods that share an attribute or call each other. A value of 1 indicates a cohesive class; a value of 2 or more suggests the class could be split into that many classes.

### LCOM4 Illustration

```python
class RobotManager:
    def __init__(self):
        self.serial_port = None
        self.baud = 115200
        self.waypoints = []
        self.smoothing = 0.3

    # Component 1: connection handling
    def connect(self):
        self.serial_port = open_port(self.baud)

    def disconnect(self):
        self.serial_port.close()

    # Component 2: path handling
    def add_waypoint(self, wp):
        self.waypoints.append(wp)

    def smooth_path(self):
        return smooth(self.waypoints, self.smoothing)
```

The method-attribute graph has two disconnected groups: `{connect, disconnect}` using `serial_port` and `baud`, and `{add_waypoint, smooth_path}` using `waypoints` and `smoothing`. LCOM4 = 2, indicating two responsibilities.

```mermaid
flowchart LR
    subgraph Component_1[Connection component]
        connect --- serial_port
        disconnect --- serial_port
        connect --- baud
    end
    subgraph Component_2[Path component]
        add_waypoint --- waypoints
        smooth_path --- waypoints
        smooth_path --- smoothing
    end
```

**Refactoring result** (Extract Class):

```python
class SerialConnection:
    def __init__(self, baud: int = 115200):
        self._baud = baud
        self._port = None

    def connect(self) -> None:
        self._port = open_port(self._baud)

    def disconnect(self) -> None:
        self._port.close()


class PathBuilder:
    def __init__(self, smoothing: float = 0.3):
        self._smoothing = smoothing
        self._waypoints: list = []

    def add_waypoint(self, wp) -> None:
        self._waypoints.append(wp)

    def smooth_path(self):
        return smooth(self._waypoints, self._smoothing)
```

Each class now has LCOM4 = 1.

### Measuring Cohesion in Python

A small AST-based LCOM4 estimator (simplified; it only tracks `self.attr` accesses and direct `self.method()` calls):

```python
import ast
from itertools import combinations


def lcom4(class_node: ast.ClassDef) -> int:
    methods = [n for n in class_node.body if isinstance(n, ast.FunctionDef)]
    names = {m.name for m in methods}
    uses: dict[str, set[str]] = {}
    for method in methods:
        touched: set[str] = set()
        for node in ast.walk(method):
            if (isinstance(node, ast.Attribute)
                    and isinstance(node.value, ast.Name)
                    and node.value.id == "self"):
                touched.add(node.attr)
        uses[method.name] = touched

    parent = {m: m for m in names}

    def find(x: str) -> str:
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    for a, b in combinations(names, 2):
        shared = (uses[a] & uses[b]) - names            # shared attributes
        calls = (b in uses[a]) or (a in uses[b])         # direct method calls
        if shared or calls:
            parent[find(a)] = find(b)

    return len({find(m) for m in names}) if names else 0
```

Limitations: it ignores inheritance, `__init__` handling conventions, property access, and dynamic attribute use, and several tools exclude constructors from the calculation. Established tools include `cohesion` (Python), SonarQube and similar platforms for multi-language analysis, and IDE-integrated analyzers for Java and C#.

### Improving Cohesion

| Technique | Use when |
| --- | --- |
| **Extract Class** | Method groups use disjoint sets of attributes |
| **Move Method** | A method uses another class's data more than its own |
| **Split module by responsibility** | A `utils.py` accumulates unrelated helpers |
| **Rename and regroup by domain concept** | Group by *what the code is about*, not by *technical kind* |
| **Separate query from command logic** | A function both computes and acts |
| **Split Phase** | One routine mixes parsing and acting |

### Cohesion Pitfalls

- **Utility dumping grounds**: `utils`, `common`, `helpers`, and `Manager`/`Handler` names often signal coincidental or logical cohesion.
- **Over-splitting**: dozens of one-method classes can raise coupling and reduce discoverability. Cohesion is judged against a *responsibility*, not a method count.
- **Data classes and stateless helpers**: LCOM is not meaningful for classes that are intentionally data holders or pure function namespaces.
- **Cohesion is a design property, and LCOM is only an approximation of it**: two methods that share no attributes may still serve one purpose.

---

## Part 4: Related Metrics

| Metric | What it measures | Notes |
| --- | --- | --- |
| **Lines of code (LOC/SLOC)** | Size | Simple but strongly correlated with other metrics |
| **Halstead metrics** | Volume, difficulty, and effort from operator and operand counts | Theoretical basis is debated; use with caution |
| **Maintainability Index (MI)** | Composite of Halstead volume, cyclomatic complexity, and LOC | Formula and scaling vary by implementation |
| **Nesting depth** | Maximum block nesting | Direct readability indicator |
| **Parameter count** | Arguments per function | Signals Data Clumps and missing abstractions |
| **Code duplication percentage** | Repeated code blocks | Signals missing abstraction |
| **Test coverage** | Fraction of lines or branches executed by tests | Measures execution, not correctness |
| **Code churn** | Frequency and volume of changes | Combine with complexity for hotspots |
| **Change coupling (logical coupling)** | Files that repeatedly change together in history | Reveals hidden dependencies static analysis cannot see |

**Maintainability Index (one classic formulation)**, where $V$ is Halstead volume, $G$ is cyclomatic complexity, and $L$ is lines of code:

$$MI = \max\left(0,\; \frac{171 - 5.2\ln V - 0.23\,G - 16.2\ln L}{171}\times 100\right)$$

Variants differ (for example, versions that include a comment-density term), so numbers are only comparable within one tool and version.

### Hotspot Analysis

The highest-value use of metrics combines structural measures with history:

```bash
# Churn per file over the last year
git log --since="1 year ago" --name-only --pretty=format: -- '*.py' \
| grep -v '^$' | sort | uniq -c | sort -rn | head -20

# Complexity per file, worst first
radon cc src/ -s -j > complexity.json
```

Cross-reference the two lists. Files that are both **complex** and **frequently changed** are the best candidates for investment; complex but untouched code often can be left alone.

```python
import json
import subprocess
from collections import Counter


def churn(since: str = "1 year ago") -> Counter:
    out = subprocess.run(
        ["git", "log", f"--since={since}", "--name-only", "--pretty=format:"],
        capture_output=True, text=True, check=True, timeout=60,
    ).stdout
    return Counter(line for line in out.splitlines() if line.endswith(".py"))


def hotspots(radon_json_path: str, top: int = 10) -> list[tuple[str, int, int, int]]:
    with open(radon_json_path, encoding="utf-8") as fh:
        report = json.load(fh)
    changes = churn()
    rows = []
    for path, blocks in report.items():
        if not isinstance(blocks, list):
            continue
        worst = max((b["complexity"] for b in blocks), default=0)
        rows.append((path, worst, changes.get(path, 0), worst * changes.get(path, 0)))
    return sorted(rows, key=lambda r: r[3], reverse=True)[:top]
```

The product `complexity × churn` is an illustrative ranking heuristic, not a standard formula.

---

## Part 5: Using Metrics in a Workflow

### Adoption Strategy

```mermaid
flowchart TD
    A[Baseline: measure current values] --> B[Agree on a few metrics and initial limits]
    B --> C[Apply limits to new and changed code only]
    C --> D[Report in CI, fail on regression not absolute value]
    D --> E[Review hotspots each iteration]
    E --> F[Refactor with tests]
    F --> G[Track trend; adjust thresholds]
    G --> D
```

### CI Integration Example

```yaml
# .github/workflows/metrics.yml (illustrative)
name: metrics
on: [pull_request]

jobs:
  complexity:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.11"
      - run: pip install radon ruff import-linter
      - name: Complexity gate (fail on rank D or worse)
        run: |
          radon cc src/ -nd --total-average
          test -z "$(radon cc src/ -nd)"
      - name: McCabe limit via ruff
        run: ruff check src/ --select C90
      - name: Architecture contracts
        run: lint-imports
```

Tool flags and output formats differ by version; validate the commands in your environment before relying on them.

### Guidelines for Healthy Use

- **Gate on regressions in changed code**, not on absolute values across a legacy codebase, to avoid blocking all work.
- **Limit the number of tracked metrics**: a handful (complexity, dependency cycles, duplication, coverage) is easier to act on than dozens.
- **Show trends**: a rising average complexity over months is more informative than a single snapshot.
- **Pair metrics with review**: use them to choose what humans look at, then decide with context.
- **Beware Goodhart's law**: when a measure becomes a target, it ceases to be a good measure. Teams that are rewarded for lower numbers may split functions mechanically or add suppression comments without improving design.
- **Do not use metrics to evaluate individuals**: doing so encourages gaming and damages trust.

---

## Part 6: Robotics and Automation Considerations

| Area | Metric-related consideration |
| --- | --- |
| **Control loops** | Keep per-iteration logic low in complexity; branching-heavy loops are harder to verify for worst-case timing |
| **State machines** | High cyclomatic complexity often reflects legitimately many states; prefer explicit table-driven or enum-based structure and measure states and transitions as well |
| **Safety limit checks** | Keep functions small and simple so they can be reviewed and tested exhaustively; independent review is appropriate for anything touching limits or emergency-stop handling |
| **Hardware drivers** | Aim for low outward coupling (interface-based) so logic can run against fakes and simulators |
| **ROS 2 nodes** | Nodes communicate by topics, services, and actions (message coupling, generally loose); however shared parameters, TF frame names, and message schemas still constitute external coupling worth documenting |
| **Sensor fusion and perception** | Numerically complex code may have modest cyclomatic complexity but high algorithmic complexity that metrics do not capture |
| **Safety standards** | Functional-safety and coding standards (for example MISRA-family guidelines and IEC 61508/ISO 26262 process requirements) may prescribe or recommend complexity limits and structural constraints; specific limits vary by standard, integrity level, and version, so consult the applicable document |
| **Generated code** | Message definitions, protobuf, and vendor output distort metrics; exclude them from reports |
| **Timing and concurrency** | Complexity, coupling, and cohesion do not capture race conditions, priority inversion, or deadline misses; use dedicated timing analysis and testing |

**Example: Keeping a safety check simple and isolated**

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class JointLimits:
    min_rad: float
    max_rad: float
    max_velocity_rad_s: float


def within_limits(angle_rad: float, velocity_rad_s: float, limits: JointLimits) -> bool:
    """Single-purpose predicate: M = 3 (two `and`-joined conditions plus the function)."""
    return (limits.min_rad <= angle_rad <= limits.max_rad
            and abs(velocity_rad_s) <= limits.max_velocity_rad_s)
```

Complexity counting for chained comparisons and boolean operators depends on the tool. The point is structural: a small, pure, dependency-free function is straightforward to test exhaustively, including boundary values, and it has minimal coupling and maximal cohesion.

---

### Summary Comparison

| Metric | Scope | Measures | Desirable direction | Typical remedy |
| --- | --- | --- | --- | --- |
| **Cyclomatic complexity** | Function | Independent control-flow paths | Lower | Extract function, guard clauses, dispatch tables |
| **Cognitive complexity** | Function | Human comprehension effort | Lower | Reduce nesting, simplify conditions |
| **Afferent coupling ($C_a$)** | Module/package | Incoming dependencies | Context-dependent (high is fine for stable, abstract modules) | Keep stable modules stable and abstract |
| **Efferent coupling ($C_e$)** | Module/package | Outgoing dependencies | Lower | Depend on abstractions; inject collaborators |
| **Instability ($I$)** | Package | Relative vulnerability to change | Match role (stable core, unstable leaves) | Direct dependencies toward stability |
| **CBO / fan-out** | Class/function | Number of coupled elements | Lower | Hide delegates, narrow interfaces |
| **LCOM (4)** | Class | Disjoint responsibility groups | Lower (1 is ideal) | Extract Class, Move Method |

---

### Best Practices Checklist

- Use metrics to locate candidates for review, not to declare code good or bad.
- Track cyclomatic complexity per function and set a pragmatic ceiling (commonly around 10, adjusted to your context).
- Prefer cognitive complexity alongside cyclomatic complexity where available, since it reflects nesting.
- Keep dependency direction pointing toward stable, abstract modules; eliminate dependency cycles.
- Enforce architectural boundaries with tooling (for example `import-linter` contracts) rather than convention alone.
- Aim for functional cohesion; be suspicious of `utils`, `helpers`, and `Manager` modules.
- Use LCOM4 (or a similar measure) to find classes that should be split, understanding that it is approximate.
- Combine complexity with churn to find true hotspots.
- Gate on regressions in changed code; avoid retroactive blanket failures on legacy code.
- Exclude generated and vendored code from metric reports.
- Keep safety-relevant logic small, isolated, and covered by dedicated tests and independent review.
- Re-measure after refactoring to confirm that the intended improvement occurred.
- Remember that metrics are blind to timing, concurrency, numerical correctness, and hardware behavior.

---

**Conclusion**

Cyclomatic complexity, coupling, and cohesion give engineers a shared vocabulary and a measurable starting point for discussing structural quality. Complexity indicates how many paths a function contains and therefore how hard it is to test and understand; coupling captures how tightly modules are bound to each other and how far a change will ripple; cohesion captures whether a module has a single, focused purpose. Used together with change history, they identify the hotspots where refactoring pays off most. Their limits are equally important: they are approximations, they can be gamed, and they cannot see timing, concurrency, or physical behavior. In robotics and automation, applying them alongside simulation, hardware-in-the-loop testing, code review, and independent safety layers yields codebases that are easier to test without hardware, safer to modify, and cheaper to maintain.

**Related Topics**

- Cognitive complexity specifications and tooling
- Chidamber and Kemerer object-oriented metrics suite (WMC, DIT, NOC, CBO, RFC, LCOM)
- Robert C. Martin's package principles (Stable Dependencies, Stable Abstractions, Acyclic Dependencies)
- Dependency Inversion and ports-and-adapters architecture
- Architecture fitness functions and automated architectural rules
- Change coupling and code-history mining (hotspot and temporal-coupling analysis)
- Test coverage metrics (statement, branch, MC/DC) for safety-critical software
- MISRA C/C++ and functional safety coding standards
- Halstead metrics and Maintainability Index in depth
- Technical debt quantification and tracking
- SonarQube, CodeScene, and similar code-health platforms
- Static analysis for concurrency and timing (WCET analysis, data-race detection)
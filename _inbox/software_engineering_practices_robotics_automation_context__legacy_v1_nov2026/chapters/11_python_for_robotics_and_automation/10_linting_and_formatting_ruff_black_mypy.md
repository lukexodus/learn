## Linting and Formatting


### Overview

Linting, formatting, and static type checking are three complementary automated quality gates for Python code. In robotics and automation projects they matter more than in many domains: a mistyped unit, an `Optional` sensor reading that is silently `None`, or an unused variable in a safety interlock can produce physical consequences rather than just a stack trace.

- **Formatting** rewrites source text into a canonical layout (whitespace, quotes, line wrapping) so diffs contain only meaningful changes. **Black** is the established opinionated formatter; **Ruff** also ships a Black-compatible formatter (`ruff format`).
- **Linting** statically inspects code for likely bugs, style violations, and anti-patterns without running it. **Ruff** is a fast, Rust-implemented linter that reimplements rules from Flake8, isort, pycodestyle, pyupgrade, and many plugins.
- **Static type checking** verifies that values flow through the program consistently with their type annotations. **mypy** is the reference type checker for PEP 484 annotations.

**Key Points**

- Formatters change code layout only; linters report (and sometimes auto-fix) suspicious constructs; type checkers reason about types. They do not replace each other.
- Ruff can replace Flake8, isort, pyupgrade, and (optionally) Black in a single tool. mypy remains a separate tool because Ruff is not a type checker.
- All three run from `pyproject.toml`, in pre-commit hooks, and in CI, so results are identical on every developer machine.
- Exact rule sets, defaults, and flags vary by tool version; verify against the documentation of your installed releases.

### Tool Responsibilities

| Concern | Black | Ruff (lint) | Ruff (format) | mypy |
| --- | --- | --- | --- | --- |
| Line wrapping, quotes, whitespace | Yes | No | Yes | No |
| Import sorting | No | Yes (`I` rules) | No | No |
| Unused imports/variables | No | Yes (`F` rules) | No | No |
| Bug-prone patterns (`B` rules) | No | Yes | No | No |
| Syntax modernization (`UP` rules) | No | Yes | No | No |
| Type correctness | No | No | No | Yes |
| Auto-fix support | Always rewrites | Many rules | Always rewrites | No |

### Installation

```bash
python -m venv .venv
source .venv/bin/activate          # Windows: .venv\Scripts\activate
pip install ruff black mypy
```

Pin versions in a dev dependency group so results are reproducible:

```toml
# pyproject.toml
[project.optional-dependencies]
dev = [
    "ruff==0.6.*",
    "black==24.*",
    "mypy==1.11.*",
]
```

The version numbers above are illustrative; pin to the releases you have actually validated.

### Formatting with Black

Black is deliberately minimal in configuration: it reformats files to a single canonical style (default line length 88).

```python
# before
def move_to(x,y,z, speed = 0.5,
     frame = 'base' ):
    return {'x':x,'y':y,'z':z,
        'speed':speed, 'frame':frame}
```

```python
# after `black`
def move_to(x, y, z, speed=0.5, frame="base"):
    return {"x": x, "y": y, "z": z, "speed": speed, "frame": frame}
```

Common commands:

```bash
black .                     # rewrite files in place
black --check .             # exit non-zero if changes are needed (CI)
black --diff src/           # show what would change
black -l 100 src/           # override line length
```

Configuration:

```toml
[tool.black]
line-length = 88
target-version = ["py310", "py311", "py312"]
extend-exclude = '''
/(
    build
| generated
)/
'''
```

**Magic trailing comma:** Black keeps a collection exploded one item per line when the last item is followed by a comma. This is useful for calibration tables and waypoint lists, where you want one entry per line:

```python
WAYPOINTS = [
    (0.0, 0.0, 0.3),
    (0.4, 0.1, 0.3),
    (0.4, 0.1, 0.05),
]
```

To protect a hand-aligned block (for example, a transformation matrix), use `# fmt: off` / `# fmt: on`:

```python
# fmt: off
IDENTITY_4X4 = [
    1, 0, 0, 0,
    0, 1, 0, 0,
    0, 0, 1, 0,
    0, 0, 0, 1,
]
# fmt: on
```

### Linting and Formatting with Ruff

Ruff exposes two subcommands: `ruff check` (linter) and `ruff format` (formatter, designed as a near drop-in for Black). Both read the same `[tool.ruff]` configuration.

```bash
ruff check .                # lint
ruff check --fix .          # apply safe auto-fixes
ruff check --fix --unsafe-fixes .   # also apply fixes that may change behavior
ruff check --watch .        # re-lint on file change
ruff check --statistics .   # count violations per rule
ruff rule B006              # explain a rule
ruff format .               # format
ruff format --check .       # CI mode
```

#### Rule Selection

Rules are grouped by code prefixes. Common groups for robotics codebases:

| Prefix | Origin | Why it helps |
| --- | --- | --- |
| `E`, `W` | pycodestyle | Basic style errors |
| `F` | Pyflakes | Unused imports, undefined names, redefinitions |
| `I` | isort | Deterministic import ordering |
| `B` | flake8-bugbear | Mutable default arguments, `except` pitfalls |
| `UP` | pyupgrade | Modern syntax for the target Python version |
| `SIM` | flake8-simplify | Simplifiable control flow |
| `C4` | flake8-comprehensions | Cleaner comprehensions |
| `PL` | Pylint subset | Too many arguments, magic values |
| `N` | pep8-naming | Naming conventions |
| `S` | flake8-bandit | Security smells (`subprocess`, `eval`, hardcoded secrets) |
| `RUF` | Ruff-specific | Ruff's own checks |
| `NPY` | NumPy-specific | Deprecated NumPy usage |

#### Configuration

```toml
# pyproject.toml
[tool.ruff]
line-length = 88
target-version = "py310"
src = ["src", "tests"]
extend-exclude = ["build", "generated"]

[tool.ruff.lint]
select = ["E", "F", "W", "I", "B", "UP", "SIM", "C4", "N", "S", "RUF", "NPY"]
ignore = [
    "E501",     # line length is handled by the formatter
]

[tool.ruff.lint.per-file-ignores]
"tests/**" = ["S101", "PLR2004"]   # allow assert and magic values in tests
"scripts/**" = ["S603", "S607"]    # allow subprocess in tooling scripts

[tool.ruff.lint.isort]
known-first-party = ["robot_control"]

[tool.ruff.format]
quote-style = "double"
indent-style = "space"
docstring-code-format = true
```

#### Example Findings

```python
# controller.py
import os, sys                      # E401: multiple imports on one line
import numpy as np

def plan(waypoints=[], limit=1.0):  # B006: mutable default argument
    result = []
    for w in waypoints:
        if w > limit:
            result.append(limit)
        else:
            result.append(w)
    unused = 42                     # F841: local variable assigned but never used
    return result
```

```bash
$ ruff check controller.py
```

Ruff reports the unused `os`/`sys` imports (`F401`), the multi-import line (`E401`), the mutable default (`B006`), and the unused local (`F841`). The mutable default in particular is a classic source of state leaking between planning calls:

```python
def plan(waypoints: list[float] | None = None, limit: float = 1.0) -> list[float]:
    waypoints = [] if waypoints is None else waypoints
    return [min(w, limit) for w in waypoints]
```

#### Suppressing Rules Deliberately

Use narrow, documented suppressions rather than disabling rules globally:

```python
value = risky_call()  # noqa: S301  -- trusted calibration file produced by our own tool
```

Enable `RUF100` to flag `# noqa` comments that no longer suppress anything, which keeps suppressions from accumulating silently.

#### Using Ruff as the Only Formatter

Ruff's formatter targets high compatibility with Black but is not guaranteed to be byte-identical in every edge case. If a team runs both, output can differ on rare constructs; choose one formatter as the source of truth per repository.

**Note on linter and formatter interplay:** When using `ruff format`, avoid enabling lint rules that conflict with the formatter (for example, some quote or trailing-comma rules). Ruff warns about known conflicting rules when they are selected.

### Static Type Checking with mypy

mypy analyzes annotated code and reports inconsistencies without executing it.

```python
# sensors.py
from dataclasses import dataclass

@dataclass
class LidarScan:
    ranges_m: list[float]
    timestamp_s: float

def nearest_obstacle(scan: LidarScan | None) -> float:
    return min(scan.ranges_m)          # error: Item "None" of "LidarScan | None" has no attribute "ranges_m"
```

```bash
$ mypy sensors.py
sensors.py:9: error: Item "None" of "LidarScan | None" has no attribute "ranges_m"  [union-attr]
```

The fix makes the missing-data case explicit:

```python
def nearest_obstacle(scan: LidarScan | None) -> float:
    if scan is None or not scan.ranges_m:
        raise ValueError("no lidar data available")
    return min(scan.ranges_m)
```

This is the value of type checking in robotics: a sensor callback that has not yet fired is represented as `None`, and the checker forces every consumer to handle it.

#### Encoding Units and Domains with `NewType`

```python
from typing import NewType

Meters = NewType("Meters", float)
Radians = NewType("Radians", float)

def set_joint_angle(angle: Radians) -> None: ...

set_joint_angle(Meters(1.2))   # mypy error: Argument 1 has incompatible type "Meters"; expected "Radians"
```

`NewType` has no runtime overhead beyond a function call and lets the checker catch mixed-unit bugs statically.

#### Protocols, Generics, and `Literal`

```python
from typing import Literal, Protocol

class Gripper(Protocol):
    def close(self, force_n: float) -> None: ...
    def open(self) -> None: ...

ControlMode = Literal["position", "velocity", "torque"]

def set_mode(mode: ControlMode) -> None: ...

set_mode("postion")   # mypy error: Argument 1 has incompatible type "Literal['postion']"
```

Structural typing with `Protocol` fits hardware abstraction layers: any class with matching methods satisfies `Gripper`, including test fakes, with no inheritance required.

#### Strictness Levels

```toml
[tool.mypy]
python_version = "3.10"
files = ["src", "tests"]
warn_unused_configs = true
warn_redundant_casts = true
warn_unused_ignores = true
warn_return_any = true
no_implicit_optional = true
disallow_untyped_defs = true
disallow_incomplete_defs = true
check_untyped_defs = true
strict_equality = true
show_error_codes = true

# Shortcut for the full strict flag family:
# strict = true

[[tool.mypy.overrides]]
module = ["serial.*", "cv2.*"]
ignore_missing_imports = true

[[tool.mypy.overrides]]
module = "robot_control.legacy.*"
disallow_untyped_defs = false      # gradual adoption for older modules
```

Adopt strictness gradually: start with `check_untyped_defs`, then enable `disallow_untyped_defs` per package through `overrides`, and eventually turn on `strict = true` globally.

#### Third-Party Types and NumPy

Libraries without inline types need stub packages (for example `types-PyYAML`, `types-requests`) or an `ignore_missing_imports` override. NumPy ships its own type information, including `numpy.typing.NDArray`:

```python
import numpy as np
import numpy.typing as npt

def transform_points(points: npt.NDArray[np.float64], T: npt.NDArray[np.float64]) -> npt.NDArray[np.float64]:
    homogeneous = np.hstack([points, np.ones((points.shape[0], 1))])
    return (homogeneous @ T.T)[:, :3]
```

mypy checks the dtype parameter but does not verify array shapes; shape validation remains a runtime (or specialized-library) concern.

#### Incremental and Daemon Modes

```bash
mypy src/                   # uses .mypy_cache for incremental checks
mypy --install-types        # prompt to install missing stub packages
dmypy run -- src/           # long-running daemon, much faster re-checks
```

#### Handling Unavoidable Ignores

```python
raw = driver.read()  # type: ignore[no-untyped-call]  # vendor SDK has no type hints
```

Always include the error code, and enable `warn_unused_ignores` so stale ignores are reported.

### Combined Workflow

```mermaid
flowchart LR
    A[Edit code] --> B[ruff format]
    B --> C[ruff check --fix]
    C --> D[mypy]
    D --> E{All pass?}
    E -->|no| A
    E -->|yes| F[git commit]
    F --> G[Push / Pull Request]
    G --> H[CI: format --check, lint, mypy, pytest]
    H --> I{Green?}
    I -->|no| A
    I -->|yes| J[Merge]
```

A typical order is: format first (layout only), lint with auto-fix second (may edit imports and syntax), type check last (read-only). Running `ruff check --fix` before `ruff format` can leave formatting to be re-applied, so many teams run the linter first and the formatter last; either order works if CI enforces both with `--check` flags.

### Pre-commit Integration

```yaml
# .pre-commit-config.yaml
repos:
  - repo: https://github.com/astral-sh/ruff-pre-commit
    rev: v0.6.9            # illustrative; pin to your validated version
    hooks:
      - id: ruff
        args: [--fix]
      - id: ruff-format

  - repo: https://github.com/pre-commit/mirrors-mypy
    rev: v1.11.2           # illustrative; pin to your validated version
    hooks:
      - id: mypy
        additional_dependencies: ["types-PyYAML", "numpy"]
```

```bash
pip install pre-commit
pre-commit install          # run hooks on every git commit
pre-commit run --all-files  # run against the whole repository
```

The pre-commit mypy hook runs in an isolated environment, so third-party dependencies and stubs must be listed under `additional_dependencies`. If import resolution proves difficult, running mypy in CI (or as a `local` hook inside your project environment) is a common alternative.

### Continuous Integration

```yaml
# .github/workflows/quality.yml
name: quality
on: [push, pull_request]
jobs:
  checks:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
      - run: pip install -e ".[dev]"
      - run: ruff format --check .
      - run: ruff check .
      - run: mypy
```

Because these commands are read-only checks, they fail the build instead of modifying files, which keeps the repository state authoritative.

### Editor Integration

- **VS Code:** the Ruff extension (`charliermarsh.ruff`) provides diagnostics, quick fixes, and format-on-save; the Mypy Type Checker extension or Pylance provides type feedback.
- **PyCharm / JetBrains:** supports Black and Ruff through plugins or external tools; mypy via the mypy plugin.
- **Neovim / other LSP clients:** `ruff` ships a language server (`ruff server`), and mypy can run through `dmypy` or `null-ls`-style integrations.

Configure format-on-save to run the same formatter that CI enforces, or developers will see conflicting output.

### Migration Guide: Black + Flake8 + isort to Ruff

1. Run `ruff check --select ALL --statistics .` to see what is available, then select a curated rule set instead of `ALL`.
2. Port Flake8 `select`/`ignore` codes and `max-line-length` into `[tool.ruff.lint]`.
3. Replace isort settings with the `I` rules and `[tool.ruff.lint.isort]`.
4. Replace `black` with `ruff format` (or keep Black and use Ruff for linting only).
5. Remove the old tools from dev dependencies and pre-commit configuration.
6. Reformat once in a dedicated commit and add that commit hash to `.git-blame-ignore-revs` so `git blame` stays useful.

### Robotics-Specific Recommendations

**Key Points**

- Enable `B` (bugbear) and `F` rules at minimum; shared mutable defaults and unused variables often hide state bugs in control loops.
- Enable `NPY` rules to catch deprecated NumPy idioms in numerical code.
- Use `NewType` or dataclasses to separate units and coordinate frames; mypy then catches mixed-unit calls before deployment.
- Annotate all callbacks and message handlers; callbacks that receive `None` before first sensor data are a frequent failure point.
- Add per-file ignores for generated code such as protobuf or ROS message bindings instead of relaxing rules globally.
- Keep hardware SDK wrappers strictly typed even if the vendor library is not; the wrapper becomes the typed boundary for the rest of the codebase.
- Run mypy and Ruff on test code too; typed fakes that satisfy a `Protocol` confirm that your test doubles match the real interface.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Two formatters (Black and `ruff format`) both active | Format churn between commits | Pick one per repository |
| `select = ["ALL"]` without review | Hundreds of noisy or conflicting rules | Select curated groups |
| Blanket `# type: ignore` without codes | Real errors hidden | Use specific error codes and `warn_unused_ignores` |
| Different tool versions locally and in CI | "Passes locally, fails in CI" | Pin versions in dev dependencies and pre-commit |
| Treating `ruff --fix --unsafe-fixes` as safe | Possible behavior changes | Review diffs; run tests afterwards |
| mypy pre-commit hook lacking dependencies | False "missing import" errors | Add `additional_dependencies` or run mypy in the project environment |
| Enabling `strict = true` on a legacy codebase at once | Overwhelming error count | Adopt gradually with per-module overrides |
| Assuming type hints are enforced at runtime | Invalid values still reach hardware | Combine static checks with runtime validation at system boundaries |

### Conclusion

Formatting, linting, and type checking form a fast, automated feedback loop that catches formatting noise, latent bugs, and interface mismatches before code reaches a robot. A practical modern baseline is Ruff for linting, import sorting, and formatting (or Black for formatting if preferred), mypy for static types, pre-commit for local enforcement, and read-only checks in CI. Rule names, defaults, and fix behavior differ between releases, so pin tool versions and consult the current documentation when upgrading.

**Related Topics**

- Pre-commit hooks and Git workflow automation
- `pyright` and `pyrefly` as alternative type checkers
- Runtime type validation with `pydantic` and `beartype`
- Type-annotating NumPy code and array shapes (`jaxtyping`, `nptyping`)
- Security linting with Bandit and `pip-audit`
- Docstring conventions and linting (`pydocstyle`, Google/NumPy styles)
- Dead code detection with `vulture`
- Complexity metrics with `radon` and Ruff's `C90` rules
- Dependency and packaging tooling (`uv`, `pip-tools`, `pyproject.toml`)
- Continuous integration for robotics projects
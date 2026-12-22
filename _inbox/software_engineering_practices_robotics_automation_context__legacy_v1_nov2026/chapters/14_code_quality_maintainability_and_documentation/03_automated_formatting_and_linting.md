## Automated Formatting and Linting


### Overview

Automated formatting and linting are the two mechanical layers of code quality enforcement. A **formatter** rewrites source code into a single canonical layout (indentation, line wrapping, quote style, import order) with no change in behavior. A **linter** statically analyzes code without executing it and reports likely bugs, style violations, and suspicious constructs, and in many cases can auto-fix them.

In robotics and automation, where teams mix software, controls, and electrical engineers, and code may be reviewed under time pressure before running on physical hardware, delegating mechanical consistency to tools frees human reviewers to focus on design, safety limits, units, and coordinate frames.

**Key Points**

- Formatters answer "how should this look?"; linters answer "is this likely wrong or risky?"; type checkers answer "are these types consistent?". They are complementary.
- Automation must run in three places: the editor (fast feedback), pre-commit hooks (local gate), and CI (authoritative gate).
- Configuration lives in version control, so every developer and every CI runner applies identical rules.
- Tool versions must be pinned; rule sets and formatting output can change between releases.

---

### The Three-Layer Enforcement Model

```mermaid
flowchart LR
    A[Developer edits code] --> B[Editor: format on save + inline lint]
    B --> C[git commit]
    C --> D[pre-commit hooks: format, lint, type check]
    D -->|fail| A
    D -->|pass| E[git push]
    E --> F[CI: lint, format check, type check, tests]
    F -->|fail| A
    F -->|pass| G[Code review focuses on design]
    G --> H[Merge]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 170" width="720" height="170" font-family="sans-serif" font-size="13">
<text x="360" y="20" text-anchor="middle" font-weight="bold">Static Analysis Toolchain (svg_diagram)</text>
<rect x="15" y="55" width="110" height="60" rx="8" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="70" y="90" text-anchor="middle">Source code</text>
<rect x="175" y="35" width="120" height="40" rx="8" fill="#fff4e0" stroke="#c98a1b" />
<text x="235" y="60" text-anchor="middle">Formatter</text>
<rect x="175" y="95" width="120" height="40" rx="8" fill="#fff4e0" stroke="#c98a1b" />
<text x="235" y="120" text-anchor="middle">Linter</text>
<rect x="345" y="55" width="130" height="60" rx="8" fill="#fff4e0" stroke="#c98a1b" />
<text x="410" y="90" text-anchor="middle">Type checker</text>
<rect x="525" y="55" width="80" height="60" rx="8" fill="#e6f4ea" stroke="#3b8a4e" />
<text x="565" y="90" text-anchor="middle">Tests</text>
<rect x="640" y="55" width="70" height="60" rx="8" fill="#e6f4ea" stroke="#3b8a4e" />
<text x="675" y="90" text-anchor="middle">Merge</text>
<line x1="125" y1="75" x2="173" y2="58" stroke="#444" stroke-width="2" marker-end="url(#a3)" />
<line x1="125" y1="95" x2="173" y2="112" stroke="#444" stroke-width="2" marker-end="url(#a3)" />
<line x1="295" y1="58" x2="343" y2="80" stroke="#444" stroke-width="2" marker-end="url(#a3)" />
<line x1="295" y1="112" x2="343" y2="92" stroke="#444" stroke-width="2" marker-end="url(#a3)" />
<line x1="475" y1="85" x2="523" y2="85" stroke="#444" stroke-width="2" marker-end="url(#a3)" />
<line x1="605" y1="85" x2="638" y2="85" stroke="#444" stroke-width="2" marker-end="url(#a3)" />
</svg>

---

### Formatting vs. Linting vs. Type Checking

| Aspect | Formatter | Linter | Type checker |
| --- | --- | --- | --- |
| Goal | Canonical layout | Detect bugs, smells, style violations | Verify type consistency |
| Changes code? | Always (deterministic rewrite) | Optionally (safe or unsafe auto-fixes) | Never |
| Python examples | `black`, `ruff format`, `yapf` | `ruff`, `flake8`, `pylint` | `mypy`, `pyright` |
| C/C++ examples | `clang-format` | `clang-tidy`, `cppcheck` | Compiler warnings (`-Wall -Wextra`) |
| Shell examples | `shfmt` | `shellcheck` | n/a |
| YAML/JSON/Markdown | `prettier`, `yamlfmt` | `yamllint`, `markdownlint` | Schema validators |
| Typical exit behavior | `--check` mode exits non-zero if changes needed | Exits non-zero on violations | Exits non-zero on errors |

---

### How Formatters Work

Formatters parse source into a syntax tree and re-emit it using fixed rules, so the output does not depend on the input's original layout. This is why formatting debates disappear: there is one output.

**Example: Before and after `black`-style formatting**

```python
# Before
def compute_wheel_speeds(linear_mps,angular_rad_s,wheel_base_m = 0.4,wheel_radius_m=0.05):
    left = (linear_mps - angular_rad_s * wheel_base_m / 2) / wheel_radius_m
    right = (linear_mps + angular_rad_s*wheel_base_m/2)/wheel_radius_m
    return {'left':left,'right':right}
```

```python
# After
def compute_wheel_speeds(
    linear_mps, angular_rad_s, wheel_base_m=0.4, wheel_radius_m=0.05
):
    left = (linear_mps - angular_rad_s * wheel_base_m / 2) / wheel_radius_m
    right = (linear_mps + angular_rad_s * wheel_base_m / 2) / wheel_radius_m
    return {"left": left, "right": right}
```

Exact wrapping decisions depend on the configured line length and tool version.

**Key Points**

- A correct formatter is *idempotent*: formatting already-formatted code produces identical output.
- Formatting should never change the abstract syntax tree; some tools offer a safety check that verifies this.
- Keep formatting-only commits separate from behavior changes so `git blame` stays useful (see "Adopting Tools in an Existing Codebase").

---

### Python Toolchain

### Ruff

`ruff` is a fast linter and formatter for Python, implemented in Rust, that reimplements rules from many established tools (`flake8` and its plugins, `isort`, `pyupgrade`, and others) behind a single configuration.

```bash
pip install ruff

ruff check .              # lint
ruff check . --fix        # apply safe auto-fixes
ruff format .             # format
ruff format . --check     # verify formatting without modifying (for CI)
```

### Configuration in `pyproject.toml`

```toml
[tool.ruff]
line-length = 100
target-version = "py310"
extend-exclude = ["build", "generated"]

[tool.ruff.lint]
select = [
    "E", "W",   # pycodestyle errors and warnings
    "F",        # pyflakes (undefined names, unused imports)
    "I",        # import sorting
    "N",        # pep8-naming
    "B",        # flake8-bugbear (likely bugs)
    "UP",       # pyupgrade (modernize syntax)
    "SIM",      # flake8-simplify
    "C4",       # comprehension improvements
    "S",        # flake8-bandit (security)
    "PL",       # pylint-derived rules
]
ignore = ["PLR0913"]  # example: allow many function arguments

[tool.ruff.lint.per-file-ignores]
"tests/*" = ["S101"]  # allow assert in tests

[tool.ruff.lint.isort]
known-first-party = ["robot_tools"]

[tool.ruff.format]
quote-style = "double"
indent-style = "space"
```

Rule codes, categories, and defaults vary by `ruff` version; consult the documentation for the pinned version.

### Black and isort (Alternative Combination)

```bash
pip install black isort
black .
isort --profile black .
```

The `--profile black` option keeps `isort` output compatible with `black` so the two tools do not fight over layout.

### Flake8 and Pylint

- `flake8` combines `pycodestyle`, `pyflakes`, and a McCabe complexity check, and is extended through plugins.
- `pylint` performs deeper analysis (including some inference) and produces a numeric score; it is more configurable and typically slower.

```ini
# .flake8 (flake8 does not read pyproject.toml natively without a plugin)
[flake8]
max-line-length = 100
extend-ignore = E203
max-complexity = 10
```

### Type Checking with mypy

```toml
[tool.mypy]
python_version = "3.10"
strict = true
warn_unused_ignores = true

[[tool.mypy.overrides]]
module = ["serial.*", "rclpy.*"]
ignore_missing_imports = true
```

`strict = true` enables a bundle of strict flags; adopt it incrementally on legacy code by enabling it per module.

---

### Example: What a Linter Catches

```python
import os                      # F401: imported but unused
import serial

def read_all(port, timeout=[]):     # B006: mutable default argument
    ser = serial.Serial(port)
    try:
        data = ser.read(64)
    except:                          # E722: bare except
        data = None
    if data == None:                 # E711: comparison to None
        return
    l = len(data)                    # E741: ambiguous variable name 'l'
    return l
```

**Output** (illustrative; formatting of messages and rule codes depends on tool and version)

```plaintext
example.py:1:8:  F401 `os` imported but unused
example.py:4:27: B006 Do not use mutable data structures for argument defaults
example.py:7:5:  E722 Do not use bare `except`
example.py:9:17: E711 Comparison to `None` should be `cond is None`
example.py:11:5: E741 Ambiguous variable name: `l`
```

Several of these (mutable defaults, bare `except`, silent `None` returns) are genuine reliability hazards in unattended automation code, not merely style issues.

**Key Points**

- Prioritize rules that catch real defects (`F`, `B`, `E7`, security rules) over purely stylistic ones when starting out.
- Auto-fixes are labeled safe or unsafe in some tools; review unsafe fixes manually because they may alter behavior.

---

### C and C++ Toolchain

Robotics stacks (firmware, ROS 2 nodes, drivers) frequently include C/C++.

### clang-format

Configured by a `.clang-format` file at the repository root:

```yaml
BasedOnStyle: Google
IndentWidth: 2
ColumnLimit: 100
SortIncludes: true
```

```bash
clang-format -i src/*.cpp include/*.hpp   # format in place
clang-format --dry-run --Werror src/*.cpp # check mode for CI
```

### clang-tidy

```yaml
# .clang-tidy
Checks: >
  bugprone-*,
  performance-*,
  readability-*,
  modernize-*,
  cppcoreguidelines-*,
  -modernize-use-trailing-return-type
WarningsAsErrors: 'bugprone-*'
```

`clang-tidy` typically needs a compilation database (`compile_commands.json`) so it knows include paths and flags; CMake can generate one with `-DCMAKE_EXPORT_COMPILE_COMMANDS=ON`.

### Other Analyzers

- `cppcheck` performs additional static analysis without requiring a full build.
- Compiler warnings (`-Wall -Wextra -Wpedantic`, optionally `-Werror`) form the first line of defense.
- Safety-critical projects may adopt standards such as MISRA C/C++ or AUTOSAR C++ rules via specialized analyzers; those are commercial or specialized tools and requirements vary by certification domain.

### ROS 2 Note

ROS 2 provides `ament_lint` packages (for example `ament_cpplint`, `ament_flake8`, `ament_pep257`, `ament_uncrustify`) that integrate with `colcon test`. Available linters and default styles vary by ROS 2 distribution, so check the documentation for the distribution in use.

---

### Other File Types in Automation Repositories

| File type | Tools | Purpose |
| --- | --- | --- |
| Shell scripts | `shellcheck`, `shfmt` | Catch quoting bugs, unsafe expansions |
| YAML (configs, CI, launch) | `yamllint`, `prettier` | Syntax, indentation, duplicate keys |
| JSON/TOML | `prettier`, `taplo` | Consistent structure |
| Markdown docs | `markdownlint`, `prettier` | Consistent documentation |
| Dockerfiles | `hadolint` | Best practices, layer hygiene |
| CMake | `cmake-format`, `cmake-lint` | Consistent build files |
| GitHub Actions | `actionlint` | Workflow validation |
| Secrets | `gitleaks`, `detect-secrets` | Prevent committing credentials |

```bash
shellcheck scripts/*.sh
yamllint configs/ .github/
hadolint Dockerfile
```

---

### Editor Integration

Real-time feedback shortens the edit-fix loop dramatically.

```plaintext
// .vscode/settings.json (illustrative)
{
  "editor.formatOnSave": true,
  "[python]": {
    "editor.defaultFormatter": "charliermarsh.ruff",
    "editor.codeActionsOnSave": {
      "source.fixAll": "explicit",
      "source.organizeImports": "explicit"
    }
  },
  "[cpp]": {
    "editor.defaultFormatter": "ms-vscode.cpptools"
  }
}
```

Extension identifiers and setting names change over time; verify against current editor documentation. Commit shared editor settings (or an `.editorconfig` file) so the team shares one environment.

```ini
# .editorconfig
root = true

[*]
charset = utf-8
end_of_line = lf
insert_final_newline = true
trim_trailing_whitespace = true

[*.py]
indent_style = space
indent_size = 4

[*.{yml,yaml,json}]
indent_style = space
indent_size = 2
```

---

### Pre-commit Hooks

The `pre-commit` framework runs checks on staged files before each commit and pins tool versions per repository.

```yaml
# .pre-commit-config.yaml
repos:
  - repo: https://github.com/pre-commit/pre-commit-hooks
    rev: v4.6.0
    hooks:
      - id: trailing-whitespace
      - id: end-of-file-fixer
      - id: check-yaml
      - id: check-added-large-files
      - id: check-merge-conflict

  - repo: https://github.com/astral-sh/ruff-pre-commit
    rev: v0.6.9
    hooks:
      - id: ruff
        args: [--fix]
      - id: ruff-format

  - repo: https://github.com/pre-commit/mirrors-mypy
    rev: v1.11.2
    hooks:
      - id: mypy
        additional_dependencies: [types-PyYAML]

  - repo: https://github.com/shellcheck-py/shellcheck-py
    rev: v0.10.0.1
    hooks:
      - id: shellcheck
```

The `rev` values above are illustrative; pin to current releases and update them periodically (`pre-commit autoupdate`).

```bash
pip install pre-commit
pre-commit install            # register the git hook
pre-commit run --all-files    # run on the whole repository
```

**Key Points**

- Hooks can be bypassed locally (`git commit --no-verify`), so CI must repeat the same checks as the authoritative gate.
- Keep hooks fast (seconds, not minutes). Slow checks such as full test suites belong in CI.

---

### Continuous Integration

```yaml
# .github/workflows/quality.yml (illustrative)
name: quality
on:
  pull_request:
  push:
    branches: [main]

jobs:
  lint:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.11"
      - name: Install tools
        run: pip install -r requirements-dev.txt
      - name: Ruff lint
        run: ruff check .
      - name: Ruff format check
        run: ruff format --check .
      - name: Type check
        run: mypy src
      - name: Tests
        run: pytest -q
```

**Key Points**

- Use *check* modes (`--check`, `--diff`) in CI; CI should fail on violations rather than silently rewrite code.
- Install tools from a pinned dev-requirements file or lockfile so local and CI results match.
- Cache dependencies to keep pipelines fast.
- Surface results as annotations on the pull request where the CI platform supports it.

---

### Adopting Tools in an Existing Codebase

Introducing a formatter into a large repository produces a huge diff. Manage it deliberately:

1. Agree on the rule set and configuration as a team.
2. Format the entire repository in **one dedicated commit** with no behavior changes.
3. Record that commit in `.git-blame-ignore-revs` so blame skips it.
4. Configure the hosting platform or local git to use the ignore file.
5. Enable linting incrementally: start with a small, high-value rule set, fix violations, then expand.
6. Use a baseline or per-file ignores for legacy code rather than disabling rules globally.

```bash
# After the formatting commit
echo "<full-commit-sha>  # apply ruff format to entire repo" >> .git-blame-ignore-revs
git config blame.ignoreRevsFile .git-blame-ignore-revs
```

```mermaid
flowchart TD
    A[Agree on config] --> B[Single formatting-only commit]
    B --> C[Add to .git-blame-ignore-revs]
    C --> D[Enable core lint rules: F, E7, B]
    D --> E[Fix or baseline existing violations]
    E --> F[Turn on CI enforcement]
    F --> G[Gradually widen rule set]
    G --> G
```

---

### Handling Rule Violations Responsibly

Sometimes a rule is wrong for a specific line. Suppress narrowly and explain why.

```python
# Suppress one rule on one line, with a reason
value = int(raw)  # noqa: PLW2901  -- loop variable intentionally reassigned

# Type-checker suppression with the specific error code
result = legacy_driver.read()  # type: ignore[attr-defined]  # driver lacks stubs
```

**Guidelines**

- Prefer a specific rule code over a blanket `# noqa` or `# type: ignore`.
- Add a justification comment so reviewers can judge the suppression.
- Enable "unused suppression" warnings (`warn_unused_ignores` in `mypy`; `RUF100` in `ruff`) so stale suppressions get removed.
- If a rule is suppressed frequently, reconsider the rule in configuration rather than scattering ignores.

---

### Selecting and Tuning Rules

| Category | Value | Recommendation |
| --- | --- | --- |
| Correctness (`F`, `B`, `PL` error-class rules) | High | Enable early; treat as errors |
| Security (`S`) | High for networked/hardware-facing code | Enable; review false positives |
| Import order (`I`) | Medium | Enable; fully auto-fixable |
| Naming (`N`) | Medium | Enable; aligns with team conventions |
| Complexity (`C90`, `PLR`) | Medium | Set thresholds pragmatically |
| Docstring rules (`D`) | Situational | Enable selectively for public APIs |
| Purely stylistic preferences | Low | Let the formatter decide; avoid bikeshedding |

Complexity thresholds (for example, McCabe complexity limits) are team conventions rather than universal standards. Cyclomatic complexity for a control-flow graph with $E$ edges, $N$ nodes, and $P$ connected components is:

$$M = E - N + 2P$$

**Key Points**

- Avoid enabling every available rule at once; noise causes developers to ignore output.
- Treat each rule as a hypothesis about code quality and remove rules that do not earn their keep.

---

### Robotics-Specific Considerations

- **Units and frames**: Naming rules (`N`) cannot verify units, so combine linting with type hints (`NewType`, `pint`) and code review.
- **Generated code**: Exclude message definitions, protobuf output, and vendor SDKs from linting and formatting (`extend-exclude`, `.clang-format` ignore patterns) so tools do not fight generators.
- **Firmware and embedded targets**: Enforce the compiler's warning flags and, where required, coding-standard analyzers; tool availability depends on the toolchain.
- **Mixed-language repositories**: Configure each language's tools separately, and run them through one entry point (a `Makefile`, `tox`, `nox`, or `pre-commit`) to give developers one command.
- **Hardware-in-the-loop code**: Linting cannot prove runtime safety; it complements, and does not replace, testing, simulation, and hardware-level safety layers.

```makefile
.PHONY: lint format check
lint:
	ruff check .
	mypy src
format:
	ruff check . --fix
	ruff format .
check:
	ruff check .
	ruff format --check .
	mypy src
	pytest -q
```

---

### Limitations and Pitfalls

- **False positives and negatives**: Static analysis is approximate; a clean lint run does not prove correctness.
- **Version drift**: Unpinned tools can start failing CI without any code change. Pin versions and update deliberately.
- **Conflicting tools**: Running `black` and another formatter with different settings causes churn. Use one formatter per language and align import sorters with it.
- **Auto-fix risk**: Unsafe fixes can change semantics; review diffs and rely on tests.
- **Slow feedback**: Whole-repository lint on every keystroke or commit frustrates developers; scope hooks to changed files where possible.
- **Metric gaming**: Optimizing for zero warnings can encourage blanket suppressions that hide real problems.

---

### Best Practices Checklist

- Choose one formatter and one primary linter per language; configure them in version control.
- Pin tool versions in `requirements-dev.txt`, lockfiles, or `pre-commit` `rev` fields.
- Run tools in three places: editor, pre-commit, and CI (with CI as the authoritative gate).
- Use check-only modes in CI (`--check`, `--diff`, `--dry-run --Werror`).
- Add an `.editorconfig` and shared editor settings.
- Adopt in existing projects with a single formatting commit and a blame-ignore file.
- Start with high-value rules (correctness and security) and widen gradually.
- Suppress narrowly, with specific codes and justifications.
- Exclude generated and vendored code.
- Combine linting with type checking, testing, and review; none of them replaces the others.

---

**Conclusion**

Automated formatting and linting convert code-quality conventions from social agreements into enforced, repeatable checks. Formatters remove layout decisions entirely, linters catch defect-prone patterns before they reach hardware, and type checkers verify interfaces, all running identically on developer machines and in CI. When configured in version control, pinned to specific versions, and adopted incrementally, these tools reduce review friction, lower defect rates, and make robotics and automation codebases easier to maintain, while human reviewers concentrate on the aspects tools cannot judge: design, safety margins, units, and intent.

**Related Topics**

- Static typing with `mypy` and `pyright` in depth
- Pre-commit framework internals and custom hooks
- Writing custom lint rules and `ruff`/`pylint` plugins
- `clang-tidy` check authoring and compilation databases
- ROS 2 `ament_lint` integration with `colcon test`
- Code review practices and automated review bots
- CI/CD pipeline design for robotics repositories
- Security scanning (SAST, dependency auditing, secret detection)
- MISRA and AUTOSAR coding standards for safety-critical code
- Code complexity and maintainability metrics
- Dependency management and lockfiles (`pip-tools`, `uv`, `poetry`)
- Test automation with `pytest`, `nox`, and `tox`
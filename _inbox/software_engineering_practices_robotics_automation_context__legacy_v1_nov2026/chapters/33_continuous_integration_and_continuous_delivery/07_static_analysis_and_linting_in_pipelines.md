## Static Analysis and Linting in Pipelines


### Overview

**Static analysis** is the automated examination of source code, configuration, or compiled artifacts **without executing them**, to find defects, security weaknesses, style violations, and maintainability problems. **Linting** is the lighter-weight subset of static analysis that focuses on style, idiom, and common-mistake detection. In a CI/CD pipeline, these tools act as automated reviewers that run on every change, give fast feedback, and block merges that violate agreed quality rules.

In robotics and automation, static analysis carries extra weight because defects often have physical consequences and are expensive to reproduce:

- **Memory and undefined-behavior errors** in C/C++ control code can cause intermittent crashes on a robot that never appear in simulation.
- **Concurrency defects** (data races, lock-order inversions) in multi-threaded ROS 2 executors and real-time loops are timing-dependent and hard to catch by testing alone.
- **Unit and frame mix-ups** (meters vs. millimeters, radians vs. degrees) cause kinematic and navigation errors that type systems can sometimes catch.
- **Safety standards** (MISRA C/C++, AUTOSAR C++14, CERT C/C++, ISO 26262, IEC 61508, ISO 13849) expect coding-rule conformance evidence, which static analysis can automate.
- **Configuration and infrastructure files** (Dockerfiles, launch files, URDF/XACRO, YAML parameters, CI workflows) can be wrong or insecure without ever being "compiled."

**Note:** Tool flags, rule names, check IDs, and defaults vary by tool version. Verify against current documentation before production use. Items tagged [Inference], [Speculation], or [Unverified] are less certain.

---

### Core Concepts Refresher

- **Static vs. dynamic analysis:** static analysis inspects code without running it, while dynamic analysis (sanitizers, Valgrind, fuzzers, profilers) observes execution. The two are complementary because each finds defects the other misses.
- **AST (Abstract Syntax Tree):** a tree representation of source structure that many linters traverse to match patterns.
- **Control-flow graph (CFG) and data-flow analysis:** models of execution paths and value propagation used to detect null dereferences, uninitialized reads, and resource leaks.
- **Symbolic execution:** exploring program paths with symbolic rather than concrete inputs. Clang Static Analyzer uses a path-sensitive form of it.
- **Abstract interpretation:** a sound over-approximation technique used by commercial tools (e.g., Polyspace, Astrée) to prove the absence of certain runtime errors.
- **False positive / false negative:** a reported issue that is not a real defect, and a real defect that is not reported. Every practical tool has both.
- **Soundness vs. completeness:** a *sound* analysis never misses a defect of the class it targets (but may over-report). A *complete* one never reports a non-defect. Practical tools trade these off.
- **Quality gate:** a pass/fail policy evaluated in CI, such as "no new high-severity findings."
- **Baseline:** a recorded snapshot of existing findings so that only *new* issues fail the build.
- **SARIF (Static Analysis Results Interchange Format):** a JSON standard (OASIS) for exchanging analysis results between tools and platforms.
- **Compilation database (`compile_commands.json`):** a JSON file listing the exact compiler command for each translation unit, which clang-based tools use to parse code correctly.

---

### Taxonomy of Static Checks

| Category | What it finds | Example tools |
| --- | --- | --- |
| Formatting | Whitespace, indentation, ordering | clang-format, black, ruff format, prettier |
| Style / lint | Naming, idioms, unused variables, simple bugs | clang-tidy, cpplint, flake8, ruff, pylint, ESLint |
| Type checking | Type mismatches, missing annotations | mypy, pyright, TypeScript compiler |
| Bug finding (data-flow) | Null dereference, leaks, use-after-free, dead stores | Clang Static Analyzer, cppcheck, GCC `-fanalyzer`, Infer |
| Coding standards | MISRA, CERT, AUTOSAR, Core Guidelines | Cppcheck Premium, clang-tidy (`cert-*`, `cppcoreguidelines-*`), Parasoft, Polyspace, Helix QAC, Coverity |
| Security (SAST) | Injection, hardcoded secrets, unsafe APIs | CodeQL, Semgrep, Bandit, Flawfinder |
| Secret scanning | Leaked tokens and keys | gitleaks, trufflehog, detect-secrets |
| Dependency analysis (SCA) | Known vulnerable or license-problematic libraries | OSV-Scanner, Dependabot, Trivy, Grype |
| Infrastructure / config | Dockerfile, shell, YAML, workflow, Terraform issues | hadolint, shellcheck, yamllint, actionlint, checkov |
| Documentation / spelling | Broken links, typos, doc coverage | markdownlint, codespell, Doxygen warnings |
| Architecture / complexity | Cyclomatic complexity, dependency cycles, duplication | lizard, SonarQube, include-what-you-use |
| Robotics-specific | ROS package metadata, launch/URDF validity | ament linters, `check_urdf`, xacro validation, `colcon` linting |

---

### Pipeline Architecture

Static analysis is most effective when layered by cost and latency, with the cheapest, fastest checks closest to the developer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img" aria-labelledby="t1">
<title id="t1">Layered Static Analysis Pipeline (svg_diagram)</title>
<rect width="900" height="420" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Layered Static Analysis Pipeline (svg_diagram)</text>
<rect x="20" y="70" width="190" height="260" rx="8" fill="#e0f2fe" stroke="#0284c7" stroke-width="2" />
<text x="115" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0c4a6e">Layer 1: Local</text>
<text x="115" y="125" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Editor / LSP diagnostics</text>
<text x="115" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">pre-commit hooks</text>
<text x="115" y="175" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Formatters, fast linters</text>
<text x="115" y="215" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Seconds</text>
<rect x="250" y="70" width="190" height="260" rx="8" fill="#ecfdf5" stroke="#059669" stroke-width="2" />
<text x="345" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#064e3b">Layer 2: PR Gate</text>
<text x="345" y="125" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Lint + format check</text>
<text x="345" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">clang-tidy on changed files</text>
<text x="345" y="175" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Type check, secret scan</text>
<text x="345" y="215" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Minutes</text>
<rect x="480" y="70" width="190" height="260" rx="8" fill="#fef3c7" stroke="#d97706" stroke-width="2" />
<text x="575" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#78350f">Layer 3: Main Branch</text>
<text x="575" y="125" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Full-project analysis</text>
<text x="575" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">CodeQL, Clang SA</text>
<text x="575" y="175" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Dependency scan (SCA)</text>
<text x="575" y="215" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">10 to 30 minutes</text>
<rect x="710" y="70" width="170" height="260" rx="8" fill="#ede9fe" stroke="#7c3aed" stroke-width="2" />
<text x="795" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#4c1d95">Layer 4: Release</text>
<text x="795" y="125" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#4c1d95">Safety-standard checkers</text>
<text x="795" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#4c1d95">Deep abstract interp.</text>
<text x="795" y="175" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#4c1d95">Compliance reports</text>
<text x="795" y="215" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#4c1d95">Hours</text>
<line x1="210" y1="200" x2="250" y2="200" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="440" y1="200" x2="480" y2="200" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="670" y1="200" x2="710" y2="200" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="450" y="365" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">Cheap and fast checks run earliest and most often; expensive deep analysis runs less frequently.</text>
<text x="450" y="385" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">Findings are reported as SARIF, annotations, or quality gates.</text>
</svg>

```mermaid
flowchart TD
    A[Developer commit] --> B[pre-commit: format and fast lint]
    B --> C[Push or open PR]
    C --> D[CI: format check and lint]
    D --> E[CI: build and compile_commands.json]
    E --> F[clang-tidy and cppcheck on changed files]
    F --> G[Type check and secret scan]
    G --> H{Findings above threshold?}
    H -- Yes --> I[Fail check, annotate PR]
    H -- No --> J[Merge]
    J --> K[Main branch: CodeQL, Clang SA, SCA]
    K --> L[Upload SARIF to code scanning]
    L --> M[Nightly or release: deep and standards analysis]
    M --> N[Quality gate and compliance report]
```

**Design principles:**

1. **Fail fast on cheap checks.** Run formatters and linters before expensive builds.
2. **Gate on new findings, not legacy ones.** Use baselines or diff-based analysis so that adopting a tool does not block all work.
3. **Keep PR feedback under about 10 minutes** [Inference: a common team target, not a universal rule], so developers do not bypass checks.
4. **Make results actionable:** inline annotations on the diff, with a rule ID and a fix suggestion.
5. **One source of truth for configuration:** commit tool configs (`.clang-tidy`, `pyproject.toml`) to the repository and pin tool versions.

---

### Local Enforcement with pre-commit

`pre-commit` runs hooks before each commit and can run the *same* hooks in CI so local and CI results match.

`.pre-commit-config.yaml`:

```yaml
repos:
  - repo: https://github.com/pre-commit/pre-commit-hooks
    rev: v5.0.0
    hooks:
      - id: check-yaml
      - id: check-xml            # useful for package.xml / URDF
      - id: end-of-file-fixer
      - id: trailing-whitespace
      - id: check-merge-conflict
      - id: check-added-large-files

  - repo: https://github.com/pre-commit/mirrors-clang-format
    rev: v18.1.8
    hooks:
      - id: clang-format
        types_or: [c, c++]

  - repo: https://github.com/astral-sh/ruff-pre-commit
    rev: v0.8.0
    hooks:
      - id: ruff
        args: [--fix]
      - id: ruff-format

  - repo: https://github.com/shellcheck-py/shellcheck-py
    rev: v0.10.0.1
    hooks:
      - id: shellcheck

  - repo: https://github.com/hadolint/hadolint
    rev: v2.12.0
    hooks:
      - id: hadolint

  - repo: https://github.com/gitleaks/gitleaks
    rev: v8.21.2
    hooks:
      - id: gitleaks
```

The `rev` values above are illustrative. Pin to current releases and update them with `pre-commit autoupdate`.

Run the identical set in CI so a skipped local hook cannot bypass policy:

```bash
pre-commit run --all-files --show-diff-on-failure
```

**Practices:**

- Keep local hooks fast (formatters and cheap linters). Heavy analyzers like Clang Static Analyzer belong in CI.
- Developers can bypass hooks with `--no-verify`, so CI must be the authoritative enforcement point.
- Cache the pre-commit environment in CI (`~/.cache/pre-commit`) to keep runs fast.

---

### C and C++ Static Analysis

#### Compilation database

Most C/C++ analyzers need accurate compiler flags. Generate `compile_commands.json` from the build:

```bash
cmake -S . -B build -G Ninja \
  -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
```

For ROS 2 with colcon:

```bash
colcon build --cmake-args -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
```

For non-CMake builds, tools like `bear` (`bear -- make`) can capture compile commands. [Unverified] Capture behavior differs across `bear` versions and build systems.

#### Compiler warnings as the first analyzer

The compiler is the cheapest static analyzer. Enable a strong warning set and treat warnings as errors on CI:

```cmake
target_compile_options(my_node PRIVATE
  -Wall -Wextra -Wpedantic
  -Wshadow -Wconversion -Wsign-conversion
  -Wold-style-cast -Wnon-virtual-dtor -Woverloaded-virtual
  -Wnull-dereference -Wdouble-promotion -Wformat=2
  $<$<BOOL:${CI}>:-Werror>
)
```

`-Werror` only on CI avoids breaking developer builds when a newer compiler introduces new warnings. GCC provides `-fanalyzer` (a path-sensitive analyzer, with stronger support for C than C++ [Unverified: varies by GCC version]).

#### clang-tidy

`clang-tidy` is a clang-based linter with hundreds of checks, including auto-fixes for many.

`.clang-tidy`:

```yaml
---
Checks: >
  -*,
  bugprone-*,
  cert-*,
  clang-analyzer-*,
  concurrency-*,
  cppcoreguidelines-*,
  misc-*,
  modernize-*,
  performance-*,
  portability-*,
  readability-*,
  -modernize-use-trailing-return-type,
  -readability-magic-numbers,
  -cppcoreguidelines-avoid-magic-numbers
WarningsAsErrors: 'bugprone-*,clang-analyzer-*,cert-*,concurrency-*'
HeaderFilterRegex: '^(include|src)/.*'
FormatStyle: file
CheckOptions:
  - key: readability-identifier-naming.NamespaceCase
    value: lower_case
  - key: readability-identifier-naming.ClassCase
    value: CamelCase
  - key: readability-identifier-naming.FunctionCase
    value: lower_case
  - key: readability-identifier-naming.PrivateMemberSuffix
    value: _
  - key: readability-function-cognitive-complexity.Threshold
    value: '25'
```

Run it across a project:

```bash
run-clang-tidy -p build -j"$(nproc)" -quiet 'src/.*\.cpp$'
```

Run it only on changed files (fast PR feedback):

```bash
git diff --name-only --diff-filter=ACMR origin/main...HEAD -- '*.cpp' '*.cc' '*.hpp' \
| xargs -r clang-tidy -p build --quiet
```

Header files are analyzed through the translation units that include them, so selecting only changed headers may produce no diagnostics. Use `HeaderFilterRegex` and include the `.cpp` files that include the changed headers. Some checks produce different results depending on the compiler flags, so the compilation database must match the real build.

Useful check groups for robotics:

| Check group | Why it matters |
| --- | --- |
| `bugprone-*` | Use-after-move, suspicious memory ops, dangling handles, integer overflow patterns |
| `concurrency-*` | Thread-safety patterns (e.g., `concurrency-mt-unsafe` flags non-thread-safe libc calls) |
| `cert-*` | CERT C/C++ secure coding rules |
| `cppcoreguidelines-*` | C++ Core Guidelines (ownership, bounds, pro-type rules) |
| `performance-*` | Unnecessary copies, inefficient algorithms in hot loops |
| `clang-analyzer-*` | Path-sensitive checks (null deref, leaks, uninitialized values) |
| `portability-*` | SIMD and platform-specific constructs |

Inline suppression keeps exceptions visible and reviewable:

```cpp
// NOLINTNEXTLINE(cppcoreguidelines-pro-type-reinterpret-cast): wire-format decode, bounds checked above
auto* hdr = reinterpret_cast<const WireHeader*>(buf.data());
```

Require a reason and rule name in every suppression, and consider a CI check that rejects bare `NOLINT` without a rule name.

#### Clang Static Analyzer

Path-sensitive analysis that finds null dereferences, use-after-free, memory leaks, dead stores, and API misuse. Run it with the build wrapper:

```bash
scan-build -o analysis-report --status-bugs cmake --build build
```

`--status-bugs` makes the command return a non-zero status when bugs are found, which suits CI gating. Alternatively use CodeChecker, which can run clang-tidy and the Clang Static Analyzer together, store results, and diff them against a baseline:

```bash
CodeChecker analyze build/compile_commands.json -o reports --analyzers clangsa clang-tidy
CodeChecker parse reports --export sarif -o results.sarif
CodeChecker cmd diff --new -b baseline_reports -n reports   # report only new findings (syntax varies by version)
```

#### cppcheck

Lightweight analyzer that does not require a full compile and complements clang tools:

```bash
cppcheck --project=build/compile_commands.json \
  --enable=warning,performance,portability \
  --inline-suppr --error-exitcode=1 \
  --suppress=missingIncludeSystem \
  --xml --xml-version=2 2> cppcheck.xml
```

The open-source edition's MISRA support is limited to an addon that requires a separately supplied rule-text file [Unverified: details vary by version], while Cppcheck Premium provides commercial coverage of MISRA and CERT. Check the vendor's current claims against your standard's requirements.

#### Include hygiene and complexity

- **include-what-you-use (IWYU)** reduces header coupling, which speeds builds and clarifies dependencies.
- **lizard** reports cyclomatic complexity and function length: `lizard -C 15 -L 100 -w src/` (warning thresholds are team policy, not a standard).

#### Coding standards: MISRA, CERT, AUTOSAR

| Standard | Scope | Notes |
| --- | --- | --- |
| MISRA C:2012 / C:2023 | Safety-critical C | Commercial tools provide the broadest checker coverage; rules are classed mandatory, required, or advisory |
| MISRA C++:2023 | Safety-critical C++ | Supersedes MISRA C++:2008 and AUTOSAR C++14 guidelines for new work [verify against current publisher guidance] |
| CERT C / C++ | Secure coding | Partially covered by clang-tidy `cert-*` checks |
| C++ Core Guidelines | General modern C++ | Partially enforced by `cppcoreguidelines-*` checks and the GSL |

Compliance claims require a documented **deviation process**: each rule violation is either fixed or recorded as a justified, reviewed deviation. Tools report; they do not by themselves confer compliance. Tool qualification (e.g., under ISO 26262 or IEC 61508) is a separate activity, so consult the safety assessor.

#### Unit and frame safety

Type-based checking can move physical-unit errors from runtime to compile time:

```cpp
#include <units.h>                       // e.g., nholthaus/units, mp-units, or Boost.Units
using namespace units::literals;

units::length::meter_t     distance = 1500_mm;   // converted automatically
units::angle::radian_t     heading  = 90_deg;
// units::length::meter_t bad = 5_deg;           // compile error: incompatible dimensions
```

The library choice is a team decision. The point for static analysis is that a **strong type** gives the compiler something to verify.

---

### Python Static Analysis

Python is common for robot tooling, ROS 2 nodes, test harnesses, and ML pipelines.

`pyproject.toml`:

```toml
[tool.ruff]
line-length = 100
target-version = "py310"

[tool.ruff.lint]
select = [
  "E", "F", "W",     # pycodestyle, pyflakes
  "I",               # import sorting
  "B",               # flake8-bugbear
  "UP",              # pyupgrade
  "S",               # flake8-bandit (security)
  "C4", "SIM",       # comprehensions, simplifications
  "N",               # pep8-naming
  "PL",              # pylint rules
]
ignore = ["S101"]    # allow assert in tests; refine per-directory below

[tool.ruff.lint.per-file-ignores]
"tests/**" = ["S101", "PLR2004"]

[tool.mypy]
python_version = "3.10"
strict = true
warn_unused_ignores = true
exclude = ["build/", "install/"]

[[tool.mypy.overrides]]
module = ["rclpy.*"]          # if stubs are unavailable for a dependency
ignore_missing_imports = true
```

CI commands:

```bash
ruff check .
ruff format --check .
mypy src/
bandit -r src/ -ll          # medium severity and above
```

Notes:

- `ruff` bundles many flake8 plugin rule sets and is fast, which suits PR gates.
- Type annotations catch `None` handling and wrong-argument errors in message handlers and service callbacks.
- Be careful with `ignore_missing_imports = true`, because it hides real import errors. Scope it to specific modules, as above.
- ROS 2's Python and C++ packages include `ament_lint` tools (`ament_flake8`, `ament_cpplint`, `ament_uncrustify`, `ament_cppcheck`, `ament_xmllint`, `ament_copyright`, `ament_pep257`) that integrate with `colcon test`. Which linters a package enables is declared in `package.xml` test dependencies and `CMakeLists.txt` (`ament_lint_auto`).

---

### ROS 2 and Robotics-Specific Linting

#### ament linters through colcon

`CMakeLists.txt` snippet:

```cmake
if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  # Optionally skip linters you handle elsewhere
  # set(ament_cmake_copyright_FOUND TRUE)
  ament_lint_auto_find_test_dependencies()
endif()
```

`package.xml`:

```xml
<test_depend>ament_lint_auto</test_depend>
<test_depend>ament_lint_common</test_depend>
```

Run:

```bash
colcon test --packages-select my_robot_pkg --event-handlers console_cohesion+
colcon test-result --verbose
```

`ament_lint_common` typically bundles copyright, cppcheck, cpplint, flake8, lint_cmake, pep257, uncrustify, and xmllint checks [verify the exact set for your distribution].

#### Validate robot description and launch files

Many robot failures originate in configuration, not code. Validate in CI:

```bash
# Expand XACRO and check the resulting URDF
xacro robot.urdf.xacro > /tmp/robot.urdf
check_urdf /tmp/robot.urdf                     # from urdfdom tools (kinematic tree, parse errors)

# Validate XML well-formedness
xmllint --noout package.xml

# Validate YAML
yamllint -c .yamllint config/
```

Write tests that parse launch files and parameter YAMLs, and assert required keys exist and values lie within safe ranges (e.g., maximum velocity and acceleration limits). A schema (JSON Schema for parameter YAML) can enforce this statically:

```yaml
# params.schema.json validated with a tool such as check-jsonschema
```

```bash
check-jsonschema --schemafile schemas/controller_params.schema.json config/controller.yaml
```

#### Interface and message compatibility

For ROS 2 `.msg`, `.srv`, and `.action` files, CI can build the interface packages and run a compatibility check against the previous release (for example, comparing field lists) to catch breaking changes before fleet deployment. [Inference] There is no single universal tool for this, so teams often script a diff over generated type descriptions.

---

### Security-Focused Static Analysis (SAST)

#### CodeQL on GitHub

```yaml
name: codeql
on:
  push:
    branches: [main]
  pull_request:
    branches: [main]
  schedule:
    - cron: "0 3 * * 1"

permissions:
  contents: read
  security-events: write
  actions: read

jobs:
  analyze:
    runs-on: ubuntu-24.04
    strategy:
      fail-fast: false
      matrix:
        language: [c-cpp, python]
    steps:
      - uses: actions/checkout@v4
      - uses: github/codeql-action/init@v3
        with:
          languages: ${{ matrix.language }}
          queries: security-extended
      - name: Build (C/C++ requires a traced build)
        if: matrix.language == 'c-cpp'
        run: |
          cmake -S . -B build -G Ninja
          cmake --build build
      - uses: github/codeql-action/analyze@v3
        with:
          category: "/language:${{ matrix.language }}"
```

For compiled languages, CodeQL observes the build, so the build step must compile the code you want analyzed. Availability of code scanning for private repositories depends on the plan [verify current terms].

#### Semgrep

Pattern-based rules that are easy to write for project-specific policies:

```yaml
# .semgrep/robotics.yml
rules:
  - id: no-raw-system-call
    languages: [cpp, c]
    severity: ERROR
    message: "Avoid system(); use an explicit exec API with validated arguments."
    pattern: system(...)
  - id: no-unbounded-strcpy
    languages: [c, cpp]
    severity: ERROR
    message: "strcpy is unbounded; use a size-checked alternative."
    pattern: strcpy($DST, $SRC)
```

```bash
semgrep --config .semgrep/ --error --sarif --output semgrep.sarif src/
```

Custom rules are a practical way to encode **domain invariants** such as "never publish velocity commands outside the safety-limited wrapper" or "all actuator writes must go through `SafeActuator`."

#### Secret scanning

```bash
gitleaks detect --source . --redact --exit-code 1
```

Scan full history on first adoption and diffs thereafter. A leaked key remains compromised even after removal from the latest commit, so rotate it.

#### Dependency scanning (SCA)

```bash
osv-scanner --lockfile=requirements.txt --lockfile=package-lock.json
trivy fs --severity HIGH,CRITICAL --exit-code 1 .
trivy image --severity HIGH,CRITICAL ghcr.io/example/robot-stack:latest
```

Pair with generated SBOMs (SPDX or CycloneDX) so each release records its component inventory.

---

### Infrastructure and Configuration Linting

| Target | Tool | Example |
| --- | --- | --- |
| Shell scripts | shellcheck | `shellcheck ci/*.sh` |
| Dockerfiles | hadolint | `hadolint Dockerfile` |
| GitHub Actions workflows | actionlint, zizmor | `actionlint` |
| YAML | yamllint | `yamllint -s .` |
| Markdown | markdownlint | `markdownlint '**/*.md'` |
| Terraform / IaC | tflint, checkov | `checkov -d infra/` |
| CMake | cmake-lint (cmakelang) | `cmake-lint CMakeLists.txt` |
| Spelling | codespell | `codespell src docs` |

Linting the CI definitions themselves matters: `actionlint` catches expression and syntax errors, and security-oriented workflow linters can flag risky patterns such as script injection through untrusted `${{ github.event.* }}` values interpolated into `run:` steps.

---

### Reference Workflow: PR Quality Gate

```yaml
name: static-analysis
on:
  pull_request:
  push:
    branches: [main]

permissions:
  contents: read

concurrency:
  group: static-analysis-${{ github.ref }}
  cancel-in-progress: true

jobs:
  lint:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@v4       # pin to a full commit SHA in production
        with:
          persist-credentials: false
      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
      - uses: actions/cache@v4
        with:
          path: ~/.cache/pre-commit
          key: pre-commit-${{ hashFiles('.pre-commit-config.yaml') }}
      - run: pip install pre-commit
      - run: pre-commit run --all-files --show-diff-on-failure

  cpp-analysis:
    runs-on: ubuntu-24.04
    needs: lint
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
          persist-credentials: false
      - name: Install tools
        run: |
          sudo apt-get update
          sudo apt-get install -y clang-tidy cppcheck cmake ninja-build
      - name: Configure (compilation database)
        run: cmake -S . -B build -G Ninja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
      - name: Build generated sources (needed by some checks)
        run: cmake --build build
      - name: clang-tidy on changed translation units
        run: |
          FILES=$(git diff --name-only --diff-filter=ACMR origin/${{ github.base_ref || 'main' }}...HEAD -- '*.cpp' '*.cc')
          if [ -n "$FILES" ]; then
            echo "$FILES" | xargs clang-tidy -p build --quiet --warnings-as-errors='bugprone-*,clang-analyzer-*'
          fi
      - name: cppcheck
        run: |
          cppcheck --project=build/compile_commands.json \
            --enable=warning,performance --inline-suppr \
            --error-exitcode=1 --quiet

  python-analysis:
    runs-on: ubuntu-24.04
    needs: lint
    steps:
      - uses: actions/checkout@v4
        with:
          persist-credentials: false
      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
      - run: pip install ruff mypy bandit
      - run: ruff check .
      - run: mypy src/
      - run: bandit -r src/ -ll

  secrets-and-deps:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
          persist-credentials: false
      - uses: gitleaks/gitleaks-action@v2      # verify license requirements for your organization
      - name: Dependency scan
        uses: aquasecurity/trivy-action@master  # pin to a release tag or SHA, not a branch
        with:
          scan-type: fs
          severity: HIGH,CRITICAL
          exit-code: "1"

  gate:
    if: always()
    needs: [lint, cpp-analysis, python-analysis, secrets-and-deps]
    runs-on: ubuntu-24.04
    steps:
      - name: Require all analysis jobs to succeed
        run: |
          echo '${{ toJSON(needs) }}' | jq -e 'all(.[]; .result == "success")'
```

Key choices:

- A single **`gate`** job gives branch protection one stable required check even as jobs change.
- `concurrency` with `cancel-in-progress` frees capacity for superseded PR pushes, which is acceptable for analysis jobs but not for release pipelines.
- `fetch-depth: 0` supplies history for diff-based selection of changed files.
- Pin third-party actions to full commit SHAs in production. A branch reference such as `@master` is shown only to indicate where pinning belongs.

---

### Reporting: SARIF and Annotations

SARIF is the common interchange format. Uploading it lets a platform display findings inline on pull requests and track them over time.

```yaml
- name: Run Semgrep
  run: semgrep --config .semgrep/ --sarif --output semgrep.sarif src/ || true

- name: Upload SARIF
  uses: github/codeql-action/upload-sarif@v3
  with:
    sarif_file: semgrep.sarif
    category: semgrep
  if: always()
```

Minimal SARIF structure (abbreviated):

```json
{
  "version": "2.1.0",
  "runs": [{
    "tool": { "driver": { "name": "my-checker", "rules": [{ "id": "RB001", "name": "UnboundedCopy" }] } },
    "results": [{
      "ruleId": "RB001",
      "level": "error",
      "message": { "text": "Unbounded copy into fixed buffer." },
      "locations": [{
        "physicalLocation": {
          "artifactLocation": { "uri": "src/driver.cpp" },
          "region": { "startLine": 42 }
        }
      }]
    }]
  }]
}
```

Other reporting paths include GitHub workflow commands (`::error file=src/a.cpp,line=10::message`), reviewdog (posts linter output as PR review comments), SonarQube/SonarCloud, and Codacy/CodeClimate-style dashboards. Platform-specific upload limits and retention policies vary, so verify them.

---

### Managing Findings at Scale

#### Baselines and "new findings only" gating

Adopting a strict tool on a large legacy codebase usually yields thousands of findings. Strategies:

1. **Baseline and ratchet:** record current findings, fail only on new ones, and tighten over time.
2. **Diff-aware analysis:** analyze only changed files or lines (clang-tidy on changed files, `reviewdog -filter-mode=added`, SonarQube "new code" definition).
3. **Rule rollout in tiers:** enable a rule as a warning, fix or suppress existing hits, then promote to error.
4. **Ownership routing:** route findings to code owners via `CODEOWNERS`.

```bash
# Simple ratchet: fail if finding count increases versus the stored baseline
BASE=$(cat .quality/baseline_count)
NOW=$(clang-tidy -p build --quiet $(git ls-files '*.cpp') 2>/dev/null | grep -c 'warning:' || true)
[ "$NOW" -le "$BASE" ] || { echo "Findings increased: $BASE -> $NOW"; exit 1; }
```

#### Suppression policy

- Require **rule ID and justification** on every inline suppression.
- Review suppressions in code review and audit them periodically (`grep -R "NOLINT\|nosec\|noqa" src/`).
- Prefer fixing the root cause. Prefer narrow suppression (line, not file).
- For safety standards, record **formal deviations** with rationale, risk assessment, and approver.

#### False-positive handling

Triage each finding as *true positive*, *false positive*, or *accepted risk*. Persist the decision (in a baseline file, tool database, or suppression with reason), so it is not re-triaged on every run. Measure the false-positive rate per rule and disable rules that mostly produce noise, since developers learn to ignore noisy tools.

#### Metrics

Track trends rather than absolute numbers:

- New findings per PR and time-to-fix by severity.
- Suppression count and age.
- Rule-level false-positive rate.
- Analysis duration (to enforce the feedback-time budget).

A simple ratio for gate effectiveness over a period:

$$\text{escape rate} = \frac{D_{\text{found after merge}}}{D_{\text{found by gate}} + D_{\text{found after merge}}}$$

where $D$ counts defects of a class the tools target. A falling escape rate suggests the gates are catching more of the issues they are designed to catch, though it also depends on how consistently defects are classified.

---

### Performance and Cost

Total analysis time depends on how work is partitioned. With $N$ translation units, mean per-unit analysis time $\bar{t}$, and $p$ parallel workers:

$$T_{\text{analysis}} \approx \frac{N \cdot \bar{t}}{p}$$

Practical accelerations:

- **Changed-files-only** analysis on PRs, with full analysis nightly.
- **Parallelism:** `run-clang-tidy -j`, sharding files across matrix jobs.
- **Caching:** compiler caches (ccache) speed the build step that feeds the compilation database, and tools like CodeChecker support incremental analysis [Unverified: behavior differs by version].
- **Precompiled headers and unity builds** can speed analysis but may change diagnostics. Validate before adopting.
- **Right-size rules:** path-sensitive checks (`clang-analyzer-*`) cost more than syntactic ones, so run them in the heavier tier.
- **Sharding example:**

```yaml
strategy:
  matrix:
    shard: [0, 1, 2, 3]
steps:
  - run: |
      git ls-files '*.cpp' | awk -v s=${{ matrix.shard }} 'NR % 4 == s' \
| xargs clang-tidy -p build --quiet
```

---

### Static vs. Dynamic: Complementary Analysis

Static analysis does not replace dynamic verification. A balanced pipeline combines both:

| Technique | Detects | Limitation |
| --- | --- | --- |
| Static analysis | Defects on paths it can reason about, rule violations, insecure patterns | False positives and negatives; cannot see runtime configuration or hardware behavior |
| Sanitizers (ASan, UBSan, TSan, MSan) | Memory errors, undefined behavior, data races at runtime | Only on executed paths; runtime overhead; ASan and TSan cannot be combined |
| Fuzzing (libFuzzer, AFL++) | Parser and decoder crashes, edge-case inputs | Needs harnesses and corpus; coverage-driven |
| Unit and integration tests | Functional correctness | Only what is tested |
| HIL and field tests | Timing, sensor, actuator, and real-world behavior | Slow and costly |

For robotics, prioritize fuzzing for **untrusted input boundaries** such as network message decoders, file parsers (map files, bag files, URDF), and fieldbus frames (CAN, EtherCAT, Modbus).

---

### Anti-Patterns

| Anti-pattern | Consequence | Better approach |
| --- | --- | --- |
| Enabling every rule at once | Thousands of findings, tool abandoned | Tiered rollout with baselines |
| Gating on all legacy findings | Merges blocked, developers disable CI | Gate on new findings only |
| Blanket `NOLINT` / `# noqa` | Real defects hidden | Rule-specific suppression with reason |
| Unpinned tool versions | New release suddenly fails old code | Pin versions, upgrade deliberately |
| Linter config only on developer machines | Inconsistent results | Commit configs, run identical checks in CI |
| Analysis with wrong flags (no compilation database) | Spurious errors, missed code | Generate `compile_commands.json` from the real build |
| Ignoring generated code | Noise in results | Exclude via `HeaderFilterRegex` or tool exclude paths |
| Treating tool output as proof of correctness | False assurance | Combine with tests, review, and dynamic analysis |
| Slow PR analysis | Developers bypass the gate | Changed-files analysis and a time budget |
| Auto-fix pushed without review | Semantic changes slip in | Run auto-fix locally, review the diff |

---

### Troubleshooting

| Symptom | Likely cause | Check / fix |
| --- | --- | --- |
| `clang-tidy` reports `'file.h' file not found` | Compilation database missing include paths or stale | Regenerate `compile_commands.json`, verify with `-p build` |
| clang-tidy errors on GCC-only flags | Database built with GCC, analyzed with clang | Pass `--extra-arg=-Wno-unknown-warning-option` or build the database with clang |
| No diagnostics for a changed header | Headers analyzed only through including `.cpp` files | Analyze the including translation units, set `HeaderFilterRegex` |
| Different results locally and in CI | Different tool versions or flags | Pin versions, share config, use containers |
| CodeQL finds no C++ results | Build did not compile the sources | Ensure the traced build step runs a clean compile |
| mypy errors from third-party packages | Missing stubs | Install `types-*` packages or scope `ignore_missing_imports` per module |
| pre-commit very slow in CI | No cache | Cache `~/.cache/pre-commit` |
| Analysis exceeds time budget | Whole-project analysis on every PR | Changed-files analysis, sharding, nightly full runs |
| SARIF upload rejected | Invalid schema or size limit exceeded | Validate the file, split runs by category, check platform limits |
| Same false positive reappears | Triage not persisted | Add a justified suppression or baseline entry |
| `-Werror` breaks after compiler upgrade | New warnings from newer compiler | Apply `-Werror` only in CI with a pinned compiler |
| ROS 2 `ament_cpplint` and clang-format disagree | Conflicting style tools | Choose one authority and disable the other in `ament_lint_auto` |

---

**Key Points**

- Static analysis inspects code and configuration without executing it. It finds defect classes cheaply and early, and it complements, rather than replaces, tests, sanitizers, fuzzing, and hardware validation.
- Layer checks by cost: formatters and fast linters locally, lint plus changed-files analysis on PRs, full-project and security analysis on main, and deep standards analysis at release.
- Enforce authoritatively in CI. Local `pre-commit` hooks give fast feedback but can be bypassed.
- C/C++ pipelines should combine strong compiler warnings, clang-tidy, Clang Static Analyzer or CodeChecker, and cppcheck. All depend on an accurate `compile_commands.json`.
- Python pipelines typically combine ruff, mypy, and bandit. ROS 2 adds `ament_lint` tools, and robot descriptions, launch files, and parameter YAML should be validated with schemas and tests.
- Add SAST (CodeQL, Semgrep), secret scanning, and dependency scanning, and write custom rules for domain invariants such as safety-limited command paths.
- Gate on **new** findings using baselines and diff-aware analysis, require justified, rule-specific suppressions, and track false-positive rates per rule.
- Report with SARIF and inline annotations, and use a single aggregate gate job for stable branch protection.
- Safety-standard compliance (MISRA, CERT, ISO 26262) requires a documented deviation process and, where applicable, tool qualification, and tool output alone does not establish compliance.
- Pin tool and action versions so analysis results are reproducible.

**Conclusion**

Static analysis and linting in pipelines act as an always-on, automated reviewer that catches memory, concurrency, security, and configuration defects before they reach a robot. The most effective implementations are layered by cost, gate on new findings rather than legacy debt, keep PR feedback fast, and treat suppressions and false positives as managed data. In robotics, where failures can be physical and hard to reproduce, combining static analysis with sanitizers, fuzzing, simulation, and hardware-in-the-loop testing provides defense in depth across the software lifecycle.

**Related Topics**

- Sanitizers in CI (ASan, UBSan, TSan, MSan) and fuzzing with libFuzzer or AFL++
- MISRA, CERT, and AUTOSAR compliance workflows and tool qualification
- CodeQL custom queries and Semgrep rule authoring
- CodeChecker and SonarQube quality gates and baselines
- SARIF tooling and code-scanning dashboards
- Supply-chain security: SBOM, SLSA provenance, dependency pinning, and action pinning
- ROS 2 `ament_lint` configuration and `launch_testing`
- Formal verification and abstract interpretation (Polyspace, Astrée, Frama-C)
- Strong typing and physical-units libraries for robotics (mp-units, Boost.Units)
- Test coverage and mutation testing as complements to static checks
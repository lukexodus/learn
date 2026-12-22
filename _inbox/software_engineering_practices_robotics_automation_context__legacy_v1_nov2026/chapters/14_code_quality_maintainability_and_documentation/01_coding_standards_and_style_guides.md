## Coding Standards and Style Guides


A **coding standard** is a documented set of rules governing how code is written within a project or organization: naming, formatting, structure, language-feature usage, error handling, documentation, and safety constraints. A **style guide** is the subset (or companion document) focused on readability and consistency, such as indentation, naming conventions, and comment format. Standards go further, prescribing which language constructs are permitted or forbidden to reduce defects.

In robotics and automation, coding standards matter for reasons beyond aesthetics. Control software is long-lived, maintained by rotating teams, mixes languages (C++, Python, Rust, IEC 61131-3 PLC languages, MATLAB/Simulink-generated code), and often runs in safety- or mission-critical contexts where undefined behavior, dynamic allocation in real-time loops, or ambiguous unit handling can cause physical damage. Standards make code reviewable, tooling-enforceable, and auditable for certification (for example ISO 13849, IEC 61508, ISO 26262, or IEC 62304 in adjacent domains). Which standards are mandatory depends on the product, jurisdiction, and certification path, so verify current requirements for your domain.

Tool versions, rule names, and guideline numbering change over time. Verify specifics against the current edition of each document.

### Purpose and Principles

**Key Points**

- **Consistency**: uniform code reduces cognitive load during review and maintenance.
- **Defect prevention**: restricting risky constructs (unchecked casts, implicit conversions, unbounded recursion) lowers the rate of latent bugs.
- **Automation**: any rule that can be checked by a tool should be, freeing reviewers to focus on design and correctness.
- **Onboarding**: a documented standard shortens ramp-up for new contributors.
- **Traceability and compliance**: certification bodies often expect evidence that a recognized standard was applied and checked.
- **Rationale over decree**: rules with documented reasons are followed more willingly and can be revisited when the reason no longer holds.

#### Categories of Rules

| Category | Examples | Enforcement |
| --- | --- | --- |
| Formatting | Indentation, line length, brace placement, include ordering | Auto-formatters |
| Naming | `snake_case` functions, `PascalCase` types, `kConstantName`, member suffix `_` | Linters, review |
| Structure | File layout, header guards, module boundaries, dependency direction | Linters, architecture checks |
| Language-feature usage | Ban `goto`, restrict exceptions/RTTI, limit templates, no `eval` | Static analysis |
| Safety and robustness | No dynamic allocation after init, bounded loops, checked return values | Static analysis, MISRA/AUTOSAR/CERT checkers |
| Documentation | Docstring format, required API comments, license headers | Doc linters, CI |
| Process | Review requirements, commit message format, branching | Repository settings, CI |

Formatting rules should be delegated entirely to tools so that no human review time is spent on them.

### Industry Style Guides and Standards

#### C++

| Document | Focus | Notes |
| --- | --- | --- |
| **C++ Core Guidelines** (Stroustrup, Sutter) | Modern C++ correctness and design | Checked in part by `clang-tidy` (`cppcoreguidelines-*`) and the GSL |
| **Google C++ Style Guide** | Large-codebase consistency | Restricts exceptions and some features; check the current edition |
| **ROS 2 C++ Style Guide** (Developer Guide) | ROS 2 codebase conventions | Based on Google style with modifications; enforced with `ament_cpplint`, `ament_uncrustify`, `ament_clang_format` |
| **MISRA C++:2008 / MISRA C++:2023** | Safety-critical subsets | Commercial; MISRA C++:2023 targets C++17 and merges with AUTOSAR C++14 guidelines |
| **AUTOSAR C++14 Guidelines** | Automotive safety and modern C++ | Largely superseded by MISRA C++:2023 [verify current status] |
| **CERT C++ / SEI CERT C** | Secure coding | Rule and recommendation tiers with risk assessment |
| **JSF AV C++** | Aerospace (F-35) | Historical reference for embedded and real-time code |
| **High Integrity C++ (HIC++)** | Programming Research | Older, reference value |

#### C

| Document | Focus |
| --- | --- |
| **MISRA C:2012** (with amendments and MISRA C:2023 consolidation) | Safety-critical embedded C |
| **SEI CERT C Coding Standard** | Security and reliability |
| **Barr Group Embedded C Coding Standard** | Bug-reduction in firmware |
| **Linux kernel coding style** | Kernel and driver code conventions |

#### Python

| Document | Focus |
| --- | --- |
| **PEP 8** | Baseline style |
| **PEP 257** | Docstring conventions |
| **PEP 484 and successors** | Type hints |
| **Google Python Style Guide** | Docstrings, imports, typing conventions |
| **ROS 2 Python Style** | PEP 8 with ROS conventions, checked by `ament_flake8`, `ament_pep257` |
| **Black / Ruff format** | Opinionated auto-formatting |

#### Other Languages Common in Automation

| Language | Standards or guides |
| --- | --- |
| **Rust** | Rust API Guidelines, `rustfmt` defaults, `clippy` lints; Ferrocene and the Safety-Critical Rust Consortium work on safety guidance [verify current status] |
| **IEC 61131-3 (PLC)** | PLCopen coding guidelines; vendor-specific standards for Structured Text and Ladder |
| **MATLAB/Simulink** | MathWorks Advisor checks, MAB (MathWorks Automotive Advisory Board) modeling guidelines |
| **Shell** | Google Shell Style Guide; `shellcheck` |
| **CMake** | Modern CMake practices (target-based, no global flags) |
| **YAML/JSON configs, launch files** | Project schema and linters (`yamllint`, JSON Schema) |
| **Java / Kotlin** | Google Java Style, Kotlin coding conventions (Android-based operator apps) |

#### Safety Standards Context

MISRA and CERT are **coding standards**; functional safety standards such as IEC 61508 and ISO 13849 are **process and product standards** that reference or recommend coding standards and language subsets (typically in tables of recommended techniques by safety integrity level). Compliance with a coding standard does not by itself demonstrate compliance with a safety standard.

### Anatomy of a Good Project Style Guide

```mermaid
flowchart TD
    A[Adopt an upstream base<br/>Core Guidelines / Google / PEP 8] --> B[Document deviations<br/>with rationale]
    B --> C[Encode rules in tools<br/>formatter, linter, static analyzer]
    C --> D[Enforce in CI<br/>pre-commit and pull request checks]
    D --> E[Track violations and exceptions<br/>suppression with justification]
    E --> F[Review and revise<br/>periodic guideline updates]
    F --> B
```

A practical guide typically contains:

1. **Scope**: languages, repositories, and code categories covered (production, tests, generated code, third-party code).
2. **Base standard**: the upstream guide adopted, with version.
3. **Deviations**: project-specific overrides, each with a rationale.
4. **Rule table**: rule ID, description, severity (mandatory, required, advisory), enforcement tool, rationale.
5. **Deviation process**: how a developer requests and records an exception.
6. **Tooling setup**: exact commands and configuration files.
7. **Examples**: compliant and non-compliant snippets.
8. **Ownership and revision history**: who maintains it and how changes are proposed.

#### Severity Classification (MISRA-Style)

| Category | Meaning |
| --- | --- |
| **Mandatory** | Must always be followed; no deviations permitted |
| **Required** | Must be followed; formal, documented deviation allowed |
| **Advisory** | Recommended; deviation needs no formal process |

Adopting a similar three-tier model helps teams prioritize which violations block a merge.

### Naming Conventions

Names encode meaning; consistent conventions let readers infer kind and scope at a glance.

| Element | C++ (Google/ROS 2 style) | Python (PEP 8) |
| --- | --- | --- |
| Namespaces / modules | `snake_case` | `snake_case` |
| Classes / types | `PascalCase` | `PascalCase` |
| Functions / methods | `snake_case` (ROS 2) or `PascalCase` (Google) | `snake_case` |
| Variables | `snake_case` | `snake_case` |
| Private members | trailing underscore `member_` | leading underscore `_member` |
| Constants | `kPascalCase` (Google) or `UPPER_SNAKE` | `UPPER_SNAKE` |
| Macros | `UPPER_SNAKE` (avoid macros when possible) | Not applicable |
| Files | `snake_case.cpp` / `.hpp` | `snake_case.py` |
| ROS topics, nodes, parameters | `snake_case` with `/` namespaces | Same |

Conventions differ even between guides for the same language, so pick one base guide per language and stay consistent within a repository.

#### Domain-Specific Naming: Units and Frames

Robotics bugs frequently come from ambiguous quantities. Encode units and reference frames in names or types.

```cpp
// Ambiguous
double speed;
Pose target;

// Explicit
double linear_speed_mps;                 // meters per second
double joint_angle_rad;                  // radians
Pose target_in_base_link;                // frame named in identifier
std::chrono::milliseconds control_period;
```

Prefer strong types (for example `std::chrono` for durations, a units library such as `mp-units` or Boost.Units for physical quantities, Eigen types with frame-tagged wrappers) so the compiler rejects mismatched units. ROS conventions (REP 103) standardize SI units and right-handed coordinate frames; REP 105 defines common frame names (`base_link`, `odom`, `map`).

### Formatting and Automation

Automatic formatters remove style debates. Configure once, commit the configuration, run in CI.

#### clang-format

```yaml
# .clang-format
BasedOnStyle: Google
IndentWidth: 2
ColumnLimit: 100
DerivePointerAlignment: false
PointerAlignment: Left
SortIncludes: CaseSensitive
IncludeBlocks: Regroup
```

```bash
clang-format -i src/*.cpp include/*.hpp
clang-format --dry-run --Werror src/*.cpp     # CI check mode
```

#### Python: Ruff and Black

```toml
# pyproject.toml
[tool.ruff]
line-length = 100
target-version = "py310"

[tool.ruff.lint]
select = ["E", "F", "W", "I", "B", "UP", "N", "D", "ANN", "S"]
ignore = ["D203", "D213"]

[tool.ruff.lint.pydocstyle]
convention = "google"

[tool.ruff.format]
quote-style = "double"
```

```bash
ruff format .
ruff check .
```

Rule-code sets differ between Ruff versions; confirm with `ruff rule <CODE>` and current documentation.

#### EditorConfig

```ini
# .editorconfig
root = true

[*]
charset = utf-8
end_of_line = lf
insert_final_newline = true
trim_trailing_whitespace = true

[*.{cpp,hpp,h,c,py,yaml,yml,xml}]
indent_style = space
indent_size = 2

[*.py]
indent_size = 4

[Makefile]
indent_style = tab
```

EditorConfig gives editors and IDEs a shared baseline before language-specific formatters run.

### Static Analysis and Linting

| Tool | Languages | Purpose |
| --- | --- | --- |
| `clang-tidy` | C++ | Modernization, Core Guidelines, bug-prone patterns, CERT checks |
| `cppcheck` | C/C++ | General static analysis; MISRA add-on (commercial rule texts required for full coverage) |
| `cpplint` | C++ | Google style checks |
| `uncrustify` | C/C++ | Configurable formatter (used by ROS 2 tooling) |
| Commercial analyzers (Polyspace, Coverity, Klocwork, PC-lint Plus, LDRA, Parasoft, QA-C) | C/C++ | Certified MISRA/AUTOSAR/CERT checking, qualified for safety use |
| `flake8`, `pylint`, `ruff` | Python | Style and lint |
| `mypy`, `pyright` | Python | Static type checking |
| `bandit` | Python | Security-oriented checks |
| `clippy`, `cargo fmt`, `cargo deny` | Rust | Lint, format, dependency policy |
| `shellcheck` | Shell | Script correctness |
| `yamllint`, `xmllint`, `check-jsonschema` | Config files | Syntax and schema validation |
| `codespell`, `markdownlint`, `vale` | Docs | Spelling and prose |
| Compiler warnings (`-Wall -Wextra -Wpedantic -Wconversion -Werror`) | C/C++ | First line of defense |

```cmake
# CMake: strict warnings as a reusable interface target
add_library(project_warnings INTERFACE)
target_compile_options(project_warnings INTERFACE
  $<$<CXX_COMPILER_ID:GNU,Clang>:-Wall -Wextra -Wpedantic -Wshadow -Wconversion -Wold-style-cast>
  $<$<CXX_COMPILER_ID:MSVC>:/W4 /permissive->)
target_link_libraries(my_node PRIVATE project_warnings)
```

```yaml
# .clang-tidy
Checks: >
  -*,
  bugprone-*,
  cppcoreguidelines-*,
  -cppcoreguidelines-avoid-magic-numbers,
  modernize-*,
  performance-*,
  readability-*,
  cert-*
WarningsAsErrors: 'bugprone-*,cert-*'
HeaderFilterRegex: '^(include|src)/'
```

Check names and defaults change across `clang-tidy` releases, so verify with `clang-tidy --list-checks`.

### Robotics and Real-Time Coding Rules

Typical project rules for control and real-time code, expressed as enforceable statements:

| Rule | Rationale |
| --- | --- |
| No dynamic memory allocation, blocking I/O, or unbounded locking in the real-time control loop | Prevents latency spikes and priority inversion |
| Preallocate buffers and messages during initialization | Deterministic execution time |
| All loops in safety-relevant code have a static upper bound | Analyzability and worst-case execution time bounds |
| Check and handle every return code and `std::optional`/`Result` value | Silent failures become physical faults |
| No `goto`, no recursion in safety-critical modules (MISRA-style) | Analyzability and stack-bound guarantees |
| Avoid exceptions and RTTI in real-time paths (or contain them) | Unpredictable unwind cost |
| Use fixed-width integer types (`std::int32_t`) and explicit conversions | Portability and overflow clarity |
| No magic numbers; name and unit-tag all constants and gains | Reviewability and safe retuning |
| Use `const`/`constexpr` and immutability wherever possible | Fewer hidden state changes |
| Single owner and RAII for resources (`unique_ptr`, scoped locks) | Leak and lifetime safety |
| Validate all external input (sensor data, network messages, parameters) at trust boundaries | Robustness against faulty devices and attacks |
| Watchdog and fault-reaction code paths are tested and documented | Safe-state behavior |
| Monotonic clocks for control timing, never wall-clock time | Immunity to time adjustments |

**Example: real-time-safe control callback (C++)**

```cpp
class JointController {
 public:
  explicit JointController(std::size_t joint_count)
      : commands_(joint_count, 0.0), errors_(joint_count, 0.0) {}   // allocate once

  // Real-time safe: no allocation, no locks, no I/O, bounded loop.
  [[nodiscard]] ControlStatus Update(const JointState& state,
                                     const Setpoint& setpoint,
                                     std::chrono::nanoseconds dt) noexcept {
    if (dt <= std::chrono::nanoseconds::zero()) {
      return ControlStatus::kInvalidTimestep;
    }
    const double dt_s = std::chrono::duration<double>(dt).count();
    for (std::size_t i = 0; i < commands_.size(); ++i) {   // bounded by construction
      errors_[i] = setpoint.position_rad[i] - state.position_rad[i];
      commands_[i] = kp_ * errors_[i] + kd_ * (errors_[i] - prev_errors_[i]) / dt_s;
      prev_errors_[i] = errors_[i];
    }
    return ControlStatus::kOk;
  }

 private:
  static constexpr double kp_ = 5.0;   // proportional gain [N*m/rad]
  static constexpr double kd_ = 0.2;   // derivative gain [N*m*s/rad]
  std::vector<double> commands_;
  std::vector<double> errors_;
  std::vector<double> prev_errors_ = std::vector<double>(commands_.size(), 0.0);
};
```

The listing is illustrative: `prev_errors_` initialization order relies on `commands_` being declared first, which is itself the kind of subtle dependency a standard's member-ordering rule should flag.

**Example: non-compliant versus compliant error handling (C)**

```c
/* Non-compliant: ignored return value, implicit narrowing, magic number */
int16_t v = read_sensor(fd);
set_motor(v * 3);

/* Compliant */
int32_t raw = 0;
if (read_sensor(fd, &raw) != SENSOR_OK) {
  enter_safe_state(FAULT_SENSOR_READ);
  return STATUS_FAULT;
}
const int32_t command_counts = raw * MOTOR_GAIN_COUNTS_PER_UNIT;  /* named, unit-tagged */
if (command_counts > MOTOR_MAX_COUNTS || command_counts < -MOTOR_MAX_COUNTS) {
  enter_safe_state(FAULT_COMMAND_RANGE);
  return STATUS_FAULT;
}
set_motor(command_counts);
```

### Documentation and Comment Standards

| Practice | Guidance |
| --- | --- |
| **API documentation** | Document every public function, class, message, and parameter, stating preconditions, postconditions, units, thread-safety, and real-time safety |
| **Comment the why** | Code shows what; comments explain intent, constraints, and non-obvious decisions |
| **Docstring format** | Choose one (Doxygen for C++, Google or NumPy style for Python, rustdoc for Rust) and enforce it |
| **TODO discipline** | `TODO(owner, ticket): description`; unowned TODOs accumulate |
| **License headers** | Consistent SPDX identifier in every file (`SPDX-License-Identifier: Apache-2.0`), checkable with the REUSE tool |
| **Stale comments** | Treat comment-code mismatch as a defect during review |

```cpp
/**
 * @brief Computes joint torque commands for one control cycle.
 *
 * @param state     Current measured joint state (positions in rad, velocities in rad/s).
 * @param setpoint  Desired joint positions in rad.
 * @param dt        Elapsed time since previous call; must be > 0.
 * @return ControlStatus::kOk on success, or a specific error code.
 *
 * @note Real-time safe: does not allocate, lock, or perform I/O.
 * @pre  state and setpoint sizes equal the joint count given at construction.
 */
```

```python
def compute_ik(target_pose: Pose, seed: list[float]) -> list[float]:
    """Solve inverse kinematics for a 6-DOF arm.

    Args:
        target_pose: End-effector pose expressed in the ``base_link`` frame,
            position in meters, orientation as a unit quaternion.
        seed: Initial joint angles in radians, length 6.

    Returns:
        Joint angles in radians that reach ``target_pose``.

    Raises:
        IKError: If no solution is found within the iteration limit.
    """
```

### Version Control and Review Standards

Coding standards extend into repository workflow.

- **Commit messages**: adopt a convention such as Conventional Commits (`feat(nav): add costmap inflation parameter`) so changelogs and release tooling can be automated.
- **Small, focused changes**: one logical change per pull request.
- **Review checklist**: correctness, tests, real-time safety, units and frames, error handling, documentation, backward compatibility.
- **Branch protection**: require passing CI and at least one reviewer before merge.
- **CODEOWNERS**: route safety-critical directories to designated reviewers.

```text
# CODEOWNERS
/src/safety/        @org/safety-reviewers
/src/control/       @org/controls-team
/docs/              @org/tech-writers
```

### Enforcing Standards in CI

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
  - repo: https://github.com/pre-commit/mirrors-clang-format
    rev: v18.1.8
    hooks:
      - id: clang-format
        types_or: [c, c++]
  - repo: https://github.com/astral-sh/ruff-pre-commit
    rev: v0.6.9
    hooks:
      - id: ruff
        args: [--fix]
      - id: ruff-format
  - repo: https://github.com/codespell-project/codespell
    rev: v2.3.0
    hooks:
      - id: codespell
```

Hook revisions above are placeholders; pin to current releases with `pre-commit autoupdate`.

```yaml
# .github/workflows/quality.yml
name: quality
on: [pull_request]
jobs:
  lint:
    runs-on: ubuntu-22.04
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with: { python-version: '3.11' }
      - run: pip install pre-commit
      - run: pre-commit run --all-files --show-diff-on-failure
  static-analysis:
    runs-on: ubuntu-22.04
    steps:
      - uses: actions/checkout@v4
      - run: sudo apt-get update && sudo apt-get install -y clang-tidy cmake ninja-build
      - run: cmake -S . -B build -GNinja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
      - run: run-clang-tidy -p build -quiet
```

Action versions and runner images change; verify against current documentation.

#### ROS 2 Built-In Linters

```bash
# In a ROS 2 package: ament_lint_auto discovers and runs configured linters
colcon test --packages-select my_pkg
colcon test-result --verbose
```

```cmake
# CMakeLists.txt
if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  ament_lint_auto_find_test_dependencies()
endif()
```

```xml
<!-- package.xml -->
<test_depend>ament_lint_auto</test_depend>
<test_depend>ament_lint_common</test_depend>
```

`ament_lint_common` bundles checks such as `ament_cppcheck`, `ament_cpplint`, `ament_uncrustify`, `ament_flake8`, `ament_pep257`, `ament_copyright`, `ament_xmllint`, and `ament_lint_cmake`.

### Handling Deviations, Suppressions, and Legacy Code

Real codebases contain justified exceptions and inherited code.

```cpp
// Justified deviation: hardware register access requires reinterpret_cast.
// Deviation record DR-014 (approved by safety lead, see docs/deviations.md).
// NOLINTNEXTLINE(cppcoreguidelines-pro-type-reinterpret-cast)
auto* regs = reinterpret_cast<volatile MotorRegisters*>(kMotorBaseAddress);
```

**Key Points**

- Require every suppression to carry a rule ID, a justification, and a reference to an approval record.
- Periodically audit suppression counts; a rising trend signals a rule that is impractical or discipline that is eroding.
- For legacy code, adopt a **ratchet**: allow existing violations but fail CI on *new* violations (for example `clang-tidy` with a baseline diff, or `git diff`-scoped linting) and fix old code opportunistically when touched.
- Exclude third-party and generated code from style enforcement but keep them under warnings and security scanning.
- Avoid reformatting entire files in unrelated commits; do bulk reformatting as a single, separate commit and record it in `.git-blame-ignore-revs`.

```bash
# .git-blame-ignore-revs usage
git config blame.ignoreRevsFile .git-blame-ignore-revs
```

### Measuring Adherence and Quality

| Metric | Use | Caution |
| --- | --- | --- |
| Static analysis violation count by severity | Trend tracking | Raw counts reward suppression; track suppressions too |
| Compiler warning count (target zero) | Baseline hygiene | Requires consistent toolchain versions |
| Cyclomatic complexity per function | Flag hard-to-test code (common thresholds are 10 to 15, safety standards may set lower) | Thresholds are heuristics |
| Test coverage (line, branch, MC/DC for safety) | Verification evidence | Coverage measures execution, not correctness |
| Review turnaround and defect escape rate | Process health | Depends on consistent defect classification |
| Documentation coverage of public APIs | Maintainability | Presence is not quality |

MC/DC (Modified Condition/Decision Coverage) is required at the highest levels in some avionics and automotive safety standards; the exact requirement depends on the standard and integrity level.

### Adoption Strategy

```mermaid
flowchart LR
    A[Select base guide per language] --> B[Configure formatters and linters]
    B --> C[Baseline existing code<br/>record current violations]
    C --> D[Enable CI in report-only mode]
    D --> E[Fix or suppress with justification]
    E --> F[Switch CI to blocking for new violations]
    F --> G[Ratchet thresholds down over time]
    G --> H[Review guide each release cycle]
```

Practical advice:

1. **Prefer an established guide** over inventing one; document only deviations.
2. **Get team buy-in**: involve maintainers when choosing rules, and record rationale.
3. **Automate first, debate second**: the formatter's output wins by default.
4. **Roll out incrementally** to avoid a flood of failures that leads to disabling the checks.
5. **Treat the guide as versioned software**: changes go through review and are announced.

### Common Pitfalls

- **Style debates in review**: unresolved without an auto-formatter, they consume time and breed friction.
- **Rules without rationale**: cargo-cult compliance and eventual abandonment.
- **Checking style but not safety**: a perfectly formatted control loop can still allocate memory in the hot path.
- **Blanket suppressions** (`// NOLINT` without rule IDs, file-wide disables) hide real defects.
- **Tool version drift**: developers' local `clang-format` differs from CI, producing spurious diffs; pin versions or run tools in containers.
- **Mixing multiple base guides** in one language, giving contradictory naming and formatting rules.
- **Standards that ignore the domain**: generic guides do not cover units, frames, timing, or fault handling; add robotics-specific rules.
- **Treating MISRA compliance as a checkbox**: partial or unqualified tooling can produce false confidence; understand which rules are decidable and which need manual review.
- **Over-restrictive rules** that make idiomatic code impossible, driving developers to work around the standard.
- **No owner**: unmaintained guides diverge from actual practice.
- **Enforcement only at merge time**: without editor integration and pre-commit hooks, developers discover violations late.
- **Reformatting churn**: large formatting-only diffs bury real changes and damage blame history.

### Conclusion

Coding standards and style guides convert team knowledge about readability, safety, and maintainability into rules that tools can enforce and reviewers can rely on. For robotics and automation, effective standards combine a well-known base guide (Core Guidelines, Google, PEP 8, MISRA, or CERT as appropriate), domain rules for units, frames, and real-time behavior, and a documented deviation process. Automation through formatters, linters, static analyzers, pre-commit hooks, and CI keeps enforcement cheap, while incremental adoption and periodic review keep the standard aligned with real practice and certification obligations.

**Next Steps**

- Choose a base guide per language for one repository, then commit `.clang-format`, `.clang-tidy`, `pyproject.toml` lint settings, and `.editorconfig`.
- Add a `pre-commit` configuration and a CI job that blocks merges on new violations while baselining legacy code.
- Draft a one-page real-time rules addendum (allocation, locking, loop bounds, units) and encode as many rules as possible in `clang-tidy` checks or custom lint scripts.
- Establish a deviation register and a review process for suppressions.
- Evaluate a MISRA or CERT-capable analyzer against a sample safety-relevant module and compare its findings with `clang-tidy` and `cppcheck`.

**Related Topics**

- Code review practices and checklists
- Static analysis and formal verification tools
- MISRA C/C++, AUTOSAR, and SEI CERT rule sets in depth
- C++ Core Guidelines and the Guidelines Support Library
- Real-time programming patterns and lock-free design
- Units-of-measure libraries and strongly typed interfaces
- API design and backward compatibility policies
- Documentation generation (Doxygen, Sphinx, rustdoc, MkDocs)
- Technical debt management and refactoring strategies
- Functional safety standards (IEC 61508, ISO 13849, ISO 26262)
- Conventional Commits and automated release tooling
- Testing strategies and coverage criteria (unit, integration, MC/DC)
## Static Analysis and Code Coverage

### Overview

Static analysis and code coverage tooling in ROS 2 packages provide automated quality checks that run without executing the full test suite's behavioral assertions — static analysis inspects source code for style violations, potential bugs, and unsafe patterns without running it, while code coverage measures which lines/branches of code are actually exercised by the existing test suite. Both integrate into the `ament` build/test tooling alongside functional tests.

### Key Points

- ROS 2's `ament_lint` family of packages provides standardized static analysis: `ament_flake8` and `ament_pep257` for Python, `ament_cpplint`/`ament_cppcheck`/`ament_uncrustify` for C++, and `ament_copyright` for license header verification.
- Static analysis tests are auto-generated into new packages via `ros2 pkg create` and run as ordinary tests under `colcon test`, meaning a style violation registers as a test failure alongside functional bugs.
- Code coverage for Python uses `pytest-cov` (wrapping `coverage.py`); C++ coverage typically uses `gcov`/`lcov` with `--coverage` compiler flags, aggregated via `ament_cmake_coverage` tooling or manual `lcov` invocation.
- Coverage percentage alone is a limited quality signal — it indicates which code *ran* during tests, not whether the assertions made while it ran were meaningful or complete.

### Static Analysis Tooling Landscape

```mermaid
flowchart TD
    A[ament_lint Family] --> B[Python]
    A --> C["C++"]
    A --> D[Cross-Language]

    B --> B1[ament_flake8: PEP8 style + basic bug patterns]
    B --> B2[ament_pep257: Docstring convention checks]

    C --> C1[ament_cpplint: Google C++ style checks]
    C --> C2[ament_cppcheck: Static analysis for bugs/undefined behavior]
    C --> C3[ament_uncrustify: Code formatting verification]

    D --> D1[ament_copyright: License header presence/format]
    D --> D2[ament_xmllint: XML file validation - package.xml, launch files]
```

### Running Linters Directly

```bash
# Python
ament_flake8 my_robot_pkg/
ament_pep257 my_robot_pkg/

# C++
ament_cpplint src/
ament_cppcheck src/
ament_uncrustify --reformat src/  # auto-fix formatting

# Copyright headers
ament_copyright src/
```

### Linting as Part of colcon test

Auto-generated test files invoke these linters as standard pytest tests, so `colcon test` runs them alongside functional tests without separate invocation:

```python
# test/test_flake8.py (auto-generated pattern)
from ament_flake8.main import main_with_errors
import pytest

def test_flake8():
    rc, errors = main_with_errors(argv=[])
    assert rc == 0, f'Found {len(errors)} code style errors / warnings:\n' + \
        '\n'.join(errors)
```

```bash
colcon test --packages-select my_robot_pkg
colcon test-result --verbose
# Failures here can be either style violations OR functional test failures -
# check the specific test name to distinguish
```

### CMakeLists.txt Linter Registration (C++ packages)

```cmake
if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  ament_lint_auto_find_test_dependencies()
endif()
```

`ament_lint_auto` automatically discovers and registers the standard set of applicable linters based on the package's `package.xml` test dependencies, avoiding the need to manually list each linter's CMake registration.

### Static Analysis for Bug Detection (cppcheck)

Beyond style, `ament_cppcheck` performs genuine static bug analysis — detecting patterns like potential null pointer dereferences, memory leaks, uninitialized variables, and unreachable code without executing the program:

```cpp
// Example issue cppcheck would flag
void process(int* ptr) {
    if (ptr == nullptr) {
        return;
    }
    delete ptr;
    *ptr = 5;  // cppcheck: use after free / dangling pointer
}
```

```bash
ament_cppcheck --include_dirs=include src/
```

### Configuring Linter Exceptions

Occasionally a specific, deliberate deviation from a linting rule is justified; `ament` linters support scoped suppression rather than disabling checks entirely:

```python
import subprocess  # noqa: F401 -- intentionally imported for side effect, not direct use
```

```cpp
// NOLINT(build/include_order) - intentional grouping for readability
#include "vendor_header.h"
```

[Inference] Suppressions should generally be scoped as narrowly as possible (a single line or specific rule) rather than disabling a linter entirely for a file or package, since broad suppression risks silently masking genuine future violations introduced by later changes to the same code.

### Python Code Coverage (pytest-cov)

```bash
python3 -m pytest test/ --cov=my_robot_pkg --cov-report=term-missing --cov-report=html
```

```ini
# setup.cfg or .coveragerc
[coverage:run]
source = my_robot_pkg
omit =
    */test/*
    */__init__.py

[coverage:report]
exclude_lines =
    pragma: no cover
    raise NotImplementedError
```

Output includes per-file percentage covered and, with `term-missing`, the specific line numbers not exercised by any test — directly actionable for identifying untested branches.

### C++ Code Coverage (gcov/lcov)

```cmake
if(BUILD_TESTING)
  find_package(ament_cmake_gtest REQUIRED)
  ament_add_gtest(test_controller test/test_controller.cpp)

  if(CMAKE_BUILD_TYPE STREQUAL "Debug")
    target_compile_options(test_controller PRIVATE --coverage)
    target_link_options(test_controller PRIVATE --coverage)
  endif()
endif()
```

```bash
colcon build --cmake-args -DCMAKE_BUILD_TYPE=Debug
colcon test --packages-select my_robot_pkg

lcov --capture --directory build/my_robot_pkg --output-file coverage.info
lcov --remove coverage.info '/usr/*' '*/test/*' --output-file coverage_filtered.info
genhtml coverage_filtered.info --output-directory coverage_html
```

### Coverage Report Interpretation

```mermaid
flowchart TD
    A[Coverage Report] --> B[Line Coverage %]
    A --> C[Branch Coverage %]
    A --> D[Uncovered Line/Branch List]

    B --> B1[Did this line execute at all during tests?]
    C --> C1[Were BOTH branches of a conditional exercised?]
    D --> D1[Specific actionable gaps to address]
```

| Metric | What It Tells You | What It Doesn't Tell You |
| --- | --- | --- |
| Line coverage | Which lines executed during test runs | Whether the test actually asserted meaningful behavior at that line |
| Branch coverage | Whether both true/false paths of conditionals were exercised | Whether edge-case *values* within a branch were tested (e.g. boundary conditions) |
| Overall percentage | Rough breadth-of-testing signal | Depth or quality of assertions; a high-coverage, low-assertion-quality suite gives false confidence |

[Inference] Coverage percentage is best used as a signal for finding untested code regions to investigate, rather than as a standalone quality target — a codebase can have high line coverage with weak or trivial assertions, or conversely have lower raw coverage percentage while thoroughly testing the code paths that matter most for correctness and safety.

### Coverage in CI Pipelines

```yaml
- name: Run tests with coverage
  run: |
    colcon test --packages-select my_robot_pkg
    python3 -m pytest test/ --cov=my_robot_pkg --cov-report=xml

- name: Upload coverage report
  uses: codecov/codecov-action@v4
  with:
    files: ./coverage.xml
```

Coverage trend tracking over time (via services like Codecov or a self-hosted equivalent) allows teams to catch gradual coverage regressions on new code, often enforced via a minimum coverage threshold or a "coverage must not decrease" policy on pull requests.

### Static Analysis and Coverage Together in Quality Gates

```mermaid
flowchart TD
    A[Pull Request] --> B[Static Analysis: flake8, cppcheck, style]
    A --> C[Functional Tests: pytest, gtest, launch_testing]
    A --> D[Coverage Report Generated]
    B --> E{All Checks Pass + Coverage Threshold Met?}
    C --> E
    D --> E
    E -->|Yes| F[Merge Allowed]
    E -->|No| G[Blocked - Specific Failures Reported]
```

### Common Issues

- **Style-check test failures conflated with functional bugs in CI summaries**: since linting runs as ordinary `colcon test` tests, a failing `test_flake8` looks identical in summary output to a failing functional test; inspect the specific test name before assuming a functional regression.
- **cppcheck false positives on valid code patterns**: occasionally flags legitimate patterns as suspicious; use targeted `// cppcheck-suppress <check-id>` comments rather than disabling the check package-wide.
- **Coverage percentage inflated by trivial or assertion-free tests**: a test that exercises code without meaningfully asserting its behavior increases coverage numbers without providing genuine verification; treat coverage as a gap-finding tool, not a sufficiency proof.
- **C++ coverage instrumentation forgotten in Release builds**: `--coverage` compiler/linker flags only take effect when actually applied to the build; verify the build type and flag application, since Release-optimized builds typically don't include coverage instrumentation by default.
- **Coverage threshold enforcement blocking legitimate PRs on already-low-coverage legacy code**: consider a "new code coverage" policy (only enforcing thresholds on lines changed in the PR) rather than an absolute whole-file/whole-package threshold when retrofitting coverage requirements onto an existing codebase.

**Related Topics**

- Unit Testing with ament and pytest as the functional testing layer these tools complement
- Continuous Testing Strategies and quality gate integration into CI pipelines
- `ament_lint_auto` configuration for C++ package linter registration
- Code review practices complementing automated static analysis
- Coverage-guided test development for identifying under-tested code paths
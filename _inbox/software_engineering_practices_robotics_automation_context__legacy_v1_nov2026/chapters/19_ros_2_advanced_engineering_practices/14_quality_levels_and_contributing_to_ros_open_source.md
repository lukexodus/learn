## Quality Levels and Contributing to ROS Open Source


### Overview

ROS 2 is an open-source ecosystem, and its packages vary in maturity. Two practices keep it dependable:

1. **Package Quality Levels** are a standardized rating scheme, defined in **REP-2004** ("Package Quality Categories"), that tells users how rigorously a package is versioned, reviewed, tested, documented, and supported.
2. **Contributing** is the process of improving ROS packages upstream (fixes, features, docs, reviews, releases) in ways that respect the project's legal, technical, and social conventions.

The two are linked. Quality Level requirements, such as peer-reviewed pull requests, CI, linters, and API/ABI stability, are the same expectations a contributor meets when sending a patch to a high-quality package.

> **Disambiguation:** "Quality Level" is unrelated to **QoS** (Quality of Service), which means DDS/RMW communication policies such as reliability and durability. Quality Levels rate engineering practices of a *package*, not message delivery behavior.

**Key Points**

- Quality Levels run from **1 (highest assurance)** to **5 (lowest)**.
- REP-2004 groups requirements into **seven categories**: Version Policy, Change Control Process, Documentation, Testing, Dependencies, Platform Support, and Security.
- A package documents its claim in a **`QUALITY_DECLARATION.md`** file at the package root, structured by the REP-2004 template.
- A package's level is bounded by the quality of its runtime dependencies.
- Upstream contribution relies on forks, pull requests, **DCO sign-off**, CI, peer review, and **backports** to stable distributions.
- The exact wording of each per-level requirement is normative in REP-2004. Treat the summaries below as study aids and verify thresholds against the current REP text.

---

### Part 1: Package Quality Levels

#### Background Concepts

- **REP (ROS Enhancement Proposal):** a design/standards document hosted in the `ros-infrastructure/rep` repository. REP-2004 defines quality categories. **REP-2000** defines ROS 2 releases and **target platforms**, grouped into Tier 1/2/3, and is used by the Platform Support category.
- **colcon:** the command-line build/test tool for ROS 2 workspaces.
- **ament:** the ROS 2 build system layer. `ament_cmake` packages use `ament_lint_*` packages for linters and static analysis.
- **API vs. ABI:** the API is the source-level interface (headers, Python modules, message definitions). The ABI is the binary-level interface (symbols, struct layouts), which matters for compiled C/C++ libraries.

#### The Five Levels

(svg_diagram) Overview of the ladder:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" role="img" aria-label="Quality Level Ladder (svg_diagram)">
<title>Quality Level Ladder (svg_diagram)</title>
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#222222">Quality Level Ladder (svg_diagram)</text>
<line x1="50" y1="335" x2="50" y2="48" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<text x="26" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555" transform="rotate(-90 26 190)">stricter requirements</text>
<rect x="100" y="46" width="580" height="54" rx="6" fill="#2e7d32" />
<text x="120" y="68" font-family="sans-serif" font-size="15" font-weight="bold" fill="#ffffff">Level 1: Highest assurance</text>
<text x="120" y="88" font-family="sans-serif" font-size="12" fill="#ffffff">Strongest API/ABI, testing, review, platform and security commitments</text>
<rect x="100" y="106" width="580" height="54" rx="6" fill="#689f38" />
<text x="120" y="128" font-family="sans-serif" font-size="15" font-weight="bold" fill="#ffffff">Level 2: High assurance</text>
<text x="120" y="148" font-family="sans-serif" font-size="12" fill="#ffffff">Close to Level 1 with somewhat relaxed testing/stability expectations</text>
<rect x="100" y="166" width="580" height="54" rx="6" fill="#fbc02d" />
<text x="120" y="188" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222222">Level 3: Solid engineering practice</text>
<text x="120" y="208" font-family="sans-serif" font-size="12" fill="#222222">Reviewed changes, CI, linters, documented policies</text>
<rect x="100" y="226" width="580" height="54" rx="6" fill="#f57c00" />
<text x="120" y="248" font-family="sans-serif" font-size="15" font-weight="bold" fill="#ffffff">Level 4: Basic hygiene</text>
<text x="120" y="268" font-family="sans-serif" font-size="12" fill="#ffffff">Builds, licensed, basic tests and documentation; fewer guarantees</text>
<rect x="100" y="286" width="580" height="54" rx="6" fill="#c62828" />
<text x="120" y="308" font-family="sans-serif" font-size="15" font-weight="bold" fill="#ffffff">Level 5: Experimental / minimal</text>
<text x="120" y="328" font-family="sans-serif" font-size="12" fill="#ffffff">Early-stage or unstable packages with few commitments</text>
</svg>

The per-level descriptions above are a simplification. REP-2004 states, requirement by requirement, whether each item is a "must" or a "should" at each level. Check the REP text before making formal claims.

#### The Seven Quality Categories

| # | Category | What the declaration must evidence |
| --- | --- | --- |
| 1 | **Version Policy** | Versioning scheme (semantic versioning), stability threshold (for example ≥ 1.0.0 at higher levels), declared public API, API/ABI stability guarantees within a released distribution |
| 2 | **Change Control Process** | Changes go through pull requests, contributor origin (such as DCO), peer-review rules, CI on every change, documentation policy for changes |
| 3 | **Documentation** | Feature documentation, public API documentation, license, copyright statements in source files |
| 4 | **Testing** | Feature tests, public API tests, code coverage, performance tests, linters and static analysis |
| 5 | **Dependencies** | Quality of direct runtime ROS dependencies, handling of optional dependencies, justification of non-ROS dependencies |
| 6 | **Platform Support** | Which REP-2000 target platforms are supported and tested |
| 7 | **Security** | A vulnerability disclosure policy |

#### Dependency Rule (Simplified)

Let $\ell(p) \in \{1,2,3,4,5\}$ be the numeric Quality Level of package $p$, where a smaller number is better. As a rule of thumb, a package cannot claim a better level than its weakest direct runtime ROS dependency:

$$\ell(p) \ge \max_{d \in D_{rt}(p)} \ell(d)$$

Here $D_{rt}(p)$ is the set of direct runtime ROS dependencies of $p$. [Inference: this is a simplification. REP-2004 states dependency requirements per level in prose, including how optional dependencies and non-ROS dependencies are treated.]

Practical consequence: if your Level 2 driver depends on a Level 4 utility library, you must either raise the library, replace it, or lower the driver's claim.

#### The Quality Declaration

A package claims its level in `QUALITY_DECLARATION.md`. The template mirrors the categories and numbers each requirement (for example `[1.ii]`). The numbering below follows the REP-2004 template; confirm against the current template before publishing.

**Example** (a hypothetical automation driver targeting Level 3):

```markdown
This document is a declaration of software quality for the `agv_driver` package,
based on the guidelines in REP-2004.

# `agv_driver` Quality Declaration

The package `agv_driver` claims to be in the **Quality Level 3** category.

Below are the rationales, notes, and caveats for this claim, organized by each
requirement listed in the Package Quality Categories in REP-2004.

## Version Policy [1]

### Version Scheme [1.i]
`agv_driver` uses Semantic Versioning 2.0.0 (https://semver.org).

### Version Stability [1.ii]
The package is at version 1.2.0, which is >= 1.0.0.

### Public API Declaration [1.iii]
Public API: headers under `include/agv_driver/` and the ROS interfaces
(topics, services, parameters) documented in `docs/interfaces.md`.

### API Stability Policy [1.iv]
No breaking public API changes within a released distribution.

### ABI Stability Policy [1.v]
ABI is kept stable within a released distribution; breaks happen only
across distributions.

## Change Control Process [2]

### Change Requests [2.i]
All changes occur through GitHub pull requests.

### Contributor Origin [2.ii]
Contributors sign off commits (Developer Certificate of Origin, `git commit -s`).

### Peer Review Policy [2.iii]
Each pull request needs at least one approving review from a maintainer.

### Continuous Integration [2.iv]
GitHub Actions builds and tests on every PR for Humble and Jazzy.

### Documentation Policy [2.v]
PRs that change behavior must update the relevant documentation.

## Documentation [3]
Feature docs: `README.md`, `docs/`. API docs generated with rosdoc2.
License: Apache-2.0 (`LICENSE`). Every source file has a copyright header.

## Testing [4]
Unit and integration tests (gtest, launch_testing); linters via ament_lint_auto;
line coverage tracked in CI with a minimum of 80%.

## Dependencies [5]
Direct runtime ROS dependencies: `rclcpp` (QL1), `geometry_msgs` (QL1).
Direct runtime non-ROS dependencies: none.

## Platform Support [6]
Ubuntu (REP-2000 Tier 1 platform for each supported distribution).

## Security [7]
Vulnerability disclosure policy: see `SECURITY.md`.
```

#### Evidence for the Testing Category

Testing is the category most often responsible for a package missing a target level. It involves several layers.

##### Package Setup

`package.xml`:

```xml
<?xml version="1.0"?>
<package format="3">
  <name>agv_driver</name>
  <version>1.2.0</version>
  <description>Driver for an automated guided vehicle.</description>
  <maintainer email="maintainer@example.com">Jane Maintainer</maintainer>
  <license>Apache-2.0</license>

  <buildtool_depend>ament_cmake</buildtool_depend>
  <depend>rclcpp</depend>

  <test_depend>ament_lint_auto</test_depend>
  <test_depend>ament_lint_common</test_depend>
  <test_depend>ament_cmake_gtest</test_depend>
  <test_depend>launch_testing_ament_cmake</test_depend>

  <export>
    <build_type>ament_cmake</build_type>
  </export>
</package>
```

`CMakeLists.txt`:

```cmake
cmake_minimum_required(VERSION 3.16)
project(agv_driver)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)

add_library(agv_driver src/velocity_limiter.cpp)
target_include_directories(agv_driver PUBLIC
  "$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>"
  "$<INSTALL_INTERFACE:include/${PROJECT_NAME}>")
target_link_libraries(agv_driver PUBLIC rclcpp::rclcpp)

install(DIRECTORY include/ DESTINATION include/${PROJECT_NAME})
install(TARGETS agv_driver EXPORT export_agv_driver
  ARCHIVE DESTINATION lib LIBRARY DESTINATION lib RUNTIME DESTINATION bin)

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  ament_lint_auto_find_test_dependencies()   # copyright, cppcheck, cpplint, uncrustify, xmllint, ...

  find_package(ament_cmake_gtest REQUIRED)
  ament_add_gtest(test_velocity_limiter test/test_velocity_limiter.cpp)
  target_link_libraries(test_velocity_limiter agv_driver)

  find_package(launch_testing_ament_cmake REQUIRED)
  add_launch_test(test/test_driver_launch.py)
endif()

ament_export_targets(export_agv_driver HAS_LIBRARY_TARGET)
ament_export_dependencies(rclcpp)
ament_package()
```

The `ament_lint_auto` / `ament_lint_common` pair runs the standard linter set (copyright headers, cppcheck, cpplint, uncrustify for C++, flake8 and pep257 for Python, xmllint, and CMake lint). The set may vary by distribution. Source files typically carry a license header, otherwise `ament_copyright` fails.

##### Public API Test (gtest)

`include/agv_driver/velocity_limiter.hpp`:

```cpp
#pragma once

namespace agv_driver
{
/// Clamp a commanded velocity to the range [-max_abs, +max_abs].
/// \throws std::invalid_argument if max_abs is negative.
double limit_velocity(double command, double max_abs);
}  // namespace agv_driver
```

`src/velocity_limiter.cpp`:

```cpp
#include "agv_driver/velocity_limiter.hpp"

#include <algorithm>
#include <stdexcept>

namespace agv_driver
{
double limit_velocity(double command, double max_abs)
{
  if (max_abs < 0.0) {
    throw std::invalid_argument("max_abs must be non-negative");
  }
  return std::clamp(command, -max_abs, max_abs);
}
}  // namespace agv_driver
```

`test/test_velocity_limiter.cpp`:

```cpp
#include <gtest/gtest.h>

#include <stdexcept>

#include "agv_driver/velocity_limiter.hpp"

TEST(VelocityLimiter, clamps_above_and_below) {
  EXPECT_DOUBLE_EQ(agv_driver::limit_velocity(2.5, 1.0), 1.0);
  EXPECT_DOUBLE_EQ(agv_driver::limit_velocity(-2.5, 1.0), -1.0);
}

TEST(VelocityLimiter, passes_through_in_range) {
  EXPECT_DOUBLE_EQ(agv_driver::limit_velocity(0.4, 1.0), 0.4);
}

TEST(VelocityLimiter, rejects_negative_limit) {
  EXPECT_THROW(agv_driver::limit_velocity(0.1, -1.0), std::invalid_argument);
}
```

Each documented public function should be exercised across normal, boundary, and error paths. That is what "public API testing" evidence amounts to.

##### Feature / Integration Test (launch_testing)

`test/test_driver_launch.py` starts real nodes and asserts on observable behavior (here with the stock `demo_nodes_cpp` talker as a stand-in for your own node):

```python
import unittest

import launch
import launch_ros.actions
import launch_testing
import launch_testing.actions
import pytest


@pytest.mark.launch_test
def generate_test_description():
    talker = launch_ros.actions.Node(package='demo_nodes_cpp', executable='talker')
    return (
        launch.LaunchDescription([talker, launch_testing.actions.ReadyToTest()]),
        {'talker': talker},
    )


class TestTalkerOutput(unittest.TestCase):
    def test_publishes_messages(self, proc_output, talker):
        proc_output.assertWaitFor('Publishing:', process=talker, timeout=10)
```

For robotics, prefer mock or simulated hardware (for example mock hardware components or recorded data) so CI stays hermetic. Hardware-in-the-loop tests belong in a separate, optional pipeline.

##### Coverage

Line coverage is:

$$\text{line coverage} = \frac{N_{\text{executed lines}}}{N_{\text{executable lines}}} \times 100\,\%$$

Higher Quality Levels demand higher coverage and tracking. Level 1 is the strictest, with a threshold in the mid-90s percent for line coverage [Unverified: confirm the exact per-level numbers in REP-2004].

```bash
# Build with coverage instrumentation (GCC/gcov)
colcon build --packages-select agv_driver \
  --cmake-args -DCMAKE_BUILD_TYPE=Debug \
               -DCMAKE_CXX_FLAGS="--coverage" -DCMAKE_C_FLAGS="--coverage"

# Baseline capture, run tests, then produce the report (colcon-lcov-result plugin)
colcon lcov-result --initial
colcon test --packages-select agv_driver --event-handlers console_direct+
colcon test-result --verbose
colcon lcov-result --packages-select agv_driver --verbose

# Alternative: gcovr summary
gcovr -r src/agv_driver --object-directory build/agv_driver --print-summary
```

Plugin names, flags, and report locations may vary by colcon/lcov version.

##### Performance Tests

Higher levels expect performance tests with regression tracking. Core ROS 2 packages use Google Benchmark through helper packages such as `ament_cmake_google_benchmark` and `performance_test_fixture` [version-dependent; check the package docs for the distribution you target]:

```cmake
if(BUILD_TESTING)
  find_package(ament_cmake_google_benchmark REQUIRED)
  ament_add_google_benchmark(benchmark_limiter test/benchmark/benchmark_limiter.cpp)
  target_link_libraries(benchmark_limiter agv_driver)
endif()
```

##### Dynamic Analysis (Sanitizers)

Beyond the minimum, the ROS 2 Quality Guide encourages AddressSanitizer (ASan) and ThreadSanitizer (TSan) runs to find memory errors and data races:

```bash
colcon build --mixin asan-gcc --packages-select agv_driver   # requires colcon-mixin-repository
colcon test --packages-select agv_driver
```

Mixin names depend on your colcon-mixin configuration. Sanitizer runs are slower and can produce false positives, so they usually run nightly rather than on every PR.

#### Evidence for Change Control: CI

An example GitHub Actions workflow running a build-and-test matrix. Action versions are illustrative, so pin to current releases.

```yaml
name: ci
on:
  pull_request:
  push:
    branches: [main]

jobs:
  build-and-test:
    strategy:
      fail-fast: false
      matrix:
        include:
          - distro: humble
            os: ubuntu-22.04
          - distro: jazzy
            os: ubuntu-24.04
    runs-on: ${{ matrix.os }}
    steps:
      - uses: actions/checkout@v4
      - uses: ros-tooling/setup-ros@v0.7
        with:
          required-ros-distributions: ${{ matrix.distro }}
      - uses: ros-tooling/action-ros-ci@v0.4
        with:
          package-name: agv_driver
          target-ros2-distro: ${{ matrix.distro }}
```

Pair CI with repository settings: require status checks, require at least one approving review, and disallow direct pushes to protected branches. This is the real-world evidence behind requirements `[2.i]`–`[2.iv]`.

#### Self-Assessment Script

A rough readiness checker that looks for artifacts the declaration will reference. It does not replace reading REP-2004.

```python
#!/usr/bin/env python3
"""Rudimentary quality-readiness checker for a ROS 2 package directory."""
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

REQUIRED_FILES = {
    "QUALITY_DECLARATION.md": "Quality declaration (REP-2004)",
    "LICENSE": "License text",
    "CONTRIBUTING.md": "Change-control / contribution policy",
    "SECURITY.md": "Vulnerability disclosure policy",
    "CHANGELOG.rst": "Release changelog",
    "README.md": "Feature documentation entry point",
}
LINT_DEPS = ("ament_lint_auto", "ament_lint_common")


def check(pkg_dir: Path) -> int:
    failures = 0
    for name, why in REQUIRED_FILES.items():
        ok = (pkg_dir / name).is_file()
        print(f"[{'PASS' if ok else 'FAIL'}] {name:<24} {why}")
        failures += 0 if ok else 1

    pkg_xml = pkg_dir / "package.xml"
    if not pkg_xml.is_file():
        print("[FAIL] package.xml missing")
        return failures + 1

    root = ET.parse(pkg_xml).getroot()
    test_deps = {e.text.strip() for e in root.findall("test_depend") if e.text}
    for dep in LINT_DEPS:
        ok = dep in test_deps
        print(f"[{'PASS' if ok else 'FAIL'}] test_depend {dep}")
        failures += 0 if ok else 1

    license_text = (root.findtext("license") or "").strip()
    ok = bool(license_text)
    print(f"[{'PASS' if ok else 'FAIL'}] <license> declared: {license_text or '-'}")
    failures += 0 if ok else 1

    version = (root.findtext("version") or "0.0.0").strip()
    stable = int(version.split(".")[0]) >= 1
    print(f"[{'PASS' if stable else 'WARN'}] version {version} "
          f"({'>= 1.0.0' if stable else 'pre-1.0: higher levels expect a stable version'})")

    has_tests = any((pkg_dir / d).is_dir() for d in ("test", "tests"))
    print(f"[{'PASS' if has_tests else 'FAIL'}] test directory present")
    failures += 0 if has_tests else 1

    has_ci = (pkg_dir / ".github" / "workflows").is_dir()
    print(f"[{'PASS' if has_ci else 'WARN'}] CI workflow directory present")
    return failures


if __name__ == "__main__":
    target = Path(sys.argv[1] if len(sys.argv) > 1 else ".").resolve()
    sys.exit(1 if check(target) else 0)
```

**Output** (illustrative):

```text
[PASS] QUALITY_DECLARATION.md   Quality declaration (REP-2004)
[PASS] LICENSE                  License text
[PASS] CONTRIBUTING.md          Change-control / contribution policy
[FAIL] SECURITY.md              Vulnerability disclosure policy
[PASS] CHANGELOG.rst            Release changelog
[PASS] README.md                Feature documentation entry point
[PASS] test_depend ament_lint_auto
[PASS] test_depend ament_lint_common
[PASS] <license> declared: Apache-2.0
[PASS] version 1.2.0 (>= 1.0.0)
[PASS] test directory present
[PASS] CI workflow directory present
```

The missing `SECURITY.md` would block the Security category until a disclosure policy is added.

#### Roadmap to Raise a Package's Level

```mermaid
flowchart TD
    A["Inventory package: API, tests, CI, docs, dependencies"] --> B["Pick target Quality Level"]
    B --> C["Gap analysis per REP-2004 category"]
    C --> D["Close gaps: tests, linters, CI, docs, policies"]
    D --> E["Write QUALITY_DECLARATION.md"]
    E --> F["Add Quality Level badge to README"]
    F --> G["Maintain: re-evaluate on each release"]
    G -->|"Requirements regress or dependencies change"| C
```

**Common Gaps That Block a Target Level**

| Gap | Typical remediation |
| --- | --- |
| Version below 1.0.0 | Stabilize the API, declare it, and bump to 1.0.0 |
| Undocumented public API | Add Doxygen/Sphinx docs and generate them with `rosdoc2` |
| Low coverage | Add unit tests for boundary and error paths; track coverage in CI |
| No peer review | Enable branch protection and required reviewers |
| Low-level dependencies | Replace, upstream improvements to, or vendor-and-justify them |
| No disclosure policy | Add `SECURITY.md` and enable private vulnerability reporting |
| Single-platform CI | Add a CI matrix covering the REP-2000 Tier 1 platforms you claim |

---

### Part 2: Contributing to ROS Open Source

#### Ecosystem Map

| Area | Where to look |
| --- | --- |
| Core ROS 2 (client libraries, middleware interfaces, tools) | The `ros2` GitHub organization (for example `ros2/rclcpp`, `ros2/rclpy`, `ros2/rcl`) |
| Large community projects | For example Navigation2 and MoveIt 2 (each has its own contribution guide) |
| Control and drivers | For example the `ros-controls` and `ros-drivers` organizations |
| Documentation | The `ros2/ros2_documentation` repository (Sphinx), published at docs.ros.org |
| Package index and release metadata | The `ros/rosdistro` repository (distribution files that drive the build farm) |
| Standards | The `ros-infrastructure/rep` repository (REPs) |
| Discussion | ROS Discourse (announcements, design discussion, working groups); Robotics Stack Exchange (Q&A, which replaced ROS Answers) |

Repository organization names and governance structures evolve, so check the project's contributing documentation for the current layout.

#### Legal and Licensing Basics

- **License:** most ROS 2 core code is under **Apache-2.0**. New packages should declare a license in `package.xml` and carry license headers in source files (enforced by `ament_copyright`).
- **Developer Certificate of Origin (DCO):** ROS 2 repositories generally require every commit to be signed off, which certifies you have the right to submit the change under the project's license. Use `git commit -s`, which appends a trailer such as `Signed-off-by: Your Name <you@example.com>`. The name and email come from your git config.
- **Third-party code:** only include code whose license is compatible with the target repository. When unsure, ask the maintainers before submitting.
- **Code of Conduct:** follow the project's code of conduct in issues, reviews, and chat.

#### Contribution Workflow

```mermaid
flowchart LR
    I["Find or open an issue"] --> D["Discuss approach"]
    D --> F["Fork and branch from the default branch"]
    F --> C["Implement with tests and docs"]
    C --> L["Run colcon test and linters locally"]
    L --> S["Commit with DCO sign-off"]
    S --> P["Open pull request"]
    P --> CI["CI runs"]
    CI --> R["Review and revise"]
    R -->|"Changes requested"| C
    R -->|"Approved"| M["Maintainer merges"]
    M --> B["Backport to stable distributions if appropriate"]
```

##### Step 1: Find Work and Discuss First

- Browse issues labeled `good first issue` or `help wanted`, or reproduce a bug you hit yourself.
- Write a **minimal reproducible example** (distribution, OS, RMW implementation, exact commands, expected vs. actual behavior).
- For large features or API changes, open an issue or a Discourse thread **before** coding. Maintainers may redirect the design, and this avoids wasted effort.

##### Step 2: Fork and Branch

Most active ROS 2 repositories use `rolling` as the default development branch, with named branches per released distribution. Target the default branch first. Maintainers then decide on backports.

```bash
# GitHub CLI shown; plain `git clone` plus a manual `upstream` remote works too
gh repo fork ros2/rclcpp --clone --remote
cd rclcpp
git fetch upstream
git switch -c fix/timer-cancel-race upstream/rolling
```

##### Step 3: Build and Test Against the Right Underlay

Develop against a workspace matching the target branch, for example a source build of Rolling following the official from-source instructions (`vcs import` of `ros2.repos`, `rosdep install`, `colcon build`). Exact `rosdep --skip-keys` values vary by distribution.

```bash
colcon build --symlink-install --packages-up-to rclcpp
colcon test --packages-select rclcpp --event-handlers console_direct+
colcon test-result --verbose
```

##### Step 4: Implement With Tests, Docs, and Style

- **Add or update tests**, ideally a regression test that fails before your fix and passes after.
- **Follow the style guides:** C++ is checked by `ament_uncrustify` and `ament_cpplint` (a Google-style derivative with ROS-specific adjustments), and Python by `ament_flake8` and `ament_pep257`. Run linters locally with `colcon test` or `ament_<linter>` directly.
- **Update documentation** and API docs when behavior changes.
- **Keep the change focused.** Avoid drive-by reformatting, which makes review harder.
- **Respect API/ABI policy.** Packages with stability commitments (see the Version Policy category) do not accept source- or ABI-breaking changes on released-distribution branches.

##### Step 5: Commit, Push, Open the PR

```bash
git add -A
git commit -s -m "Fix race when cancelling a timer during its callback"
git push -u origin fix/timer-cancel-race
gh pr create --repo ros2/rclcpp --base rolling --fill
```

**Example** (PR description):

```markdown
### Description
Fixes a data race when `Timer::cancel()` is called from inside the timer's own callback.

Fixes #1234

### Motivation
Observed intermittent crashes (TSan report attached) under the multi-threaded executor.

### Changes
- Guard the cancel state with an atomic flag
- Add regression test `test_timer.cancel_from_callback`

### Testing
- `colcon test --packages-select rclcpp` passes locally on Rolling (Ubuntu 24.04)
- TSan run clean for the new test

### Compatibility
- No public API or ABI change
- Candidate for backport to stable distributions: yes
```

##### Step 6: CI, Review, and Merge

- **Automated checks:** many repositories run GitHub Actions (often built on `ros-tooling/setup-ros` and `ros-tooling/action-ros-ci`). Core ROS 2 repositories additionally use the project's Jenkins-based CI (ci.ros2.org), usually triggered by a maintainer or through a documented comment/launcher job. Procedures vary per repository, so read the repository's `CONTRIBUTING.md`.
- **Review etiquette:** respond to every comment, push follow-up commits (or amend if asked), and keep the discussion technical and courteous. Reviews can take days or weeks, because maintainers are often volunteers or have limited bandwidth.
- **Merge and backport:** maintainers merge. Backports to stable distributions are commonly automated with tooling such as Mergify (via commands or labels), and are limited to bug fixes that do not break API/ABI [workflow varies per repository].

#### Ways to Contribute Beyond Code

| Contribution | How |
| --- | --- |
| **Documentation** | Fix tutorials, clarify concepts, translate. The docs repo builds with Sphinx (for example `make html`) |
| **Triage** | Reproduce bugs, add minimal examples, label and de-duplicate issues |
| **Review** | Review open PRs. Another set of eyes on tests and edge cases is valuable |
| **Testing** | Test release candidates and prerelease packages before each distribution release and report regressions |
| **Support** | Answer questions on Discourse and Robotics Stack Exchange |
| **Design** | Propose or comment on REPs through pull requests to the REP repository |
| **Ecosystem packages** | Publish your own package and release it through the build farm |

#### Releasing Your Own Package

Contributing also covers sharing packages through the ROS build farm so they are installable via `apt` and `rosdep`.

```bash
# In your repository, as a maintainer
catkin_generate_changelog        # create/update CHANGELOG.rst from git history
catkin_prepare_release           # bump version, tag, commit

# First release: create a release track and open a PR to ros/rosdistro
bloom-release --new-track --rosdistro jazzy --track jazzy agv_driver

# Subsequent releases
bloom-release --rosdistro jazzy --track jazzy agv_driver
```

`bloom-release` pushes to a separate `*-release` repository and opens a pull request that adds or updates an entry in the distribution file in `ros/rosdistro`:

```yaml
  agv_driver:
    doc:
      type: git
      url: https://github.com/example/agv_driver.git
      version: main
    release:
      tags:
        release: release/jazzy/{package}/{version}
      url: https://github.com/example-release/agv_driver-release.git
      version: 1.2.0-1
    source:
      type: git
      url: https://github.com/example/agv_driver.git
      version: main
    status: developed
```

Tooling, track configuration, and review requirements for `rosdistro` PRs may change between distributions. Follow the current release documentation. Releases then flow through the build farm to the testing and main package repositories, and a good Quality Declaration helps users judge whether to depend on the result.

#### Common Pitfalls

| Pitfall | Better practice |
| --- | --- |
| Missing DCO sign-off | Use `git commit -s`. Fix older commits with `git rebase --signoff` |
| PR targets a stable branch first | Target the default (`rolling`) branch unless maintainers say otherwise |
| Large PR mixing refactor and fix | Split into small, single-purpose PRs |
| No regression test | Add a test that fails before and passes after |
| Breaking API/ABI on a released branch | Make the change on the default branch only, or provide a compatible alternative |
| Ignoring linter failures | Run `colcon test` locally. Linters are part of CI |
| Silent PRs | Respond to review feedback promptly, and ping politely after a reasonable time |

---

**Conclusion**

Quality Levels give ROS users and maintainers a shared vocabulary for software assurance. The seven REP-2004 categories turn "is this package production-ready?" into concrete, checkable evidence: version policy, controlled changes, documentation, tests, dependencies, platform support, and security. Contributing upstream applies the same standards from the other side. Proposals are discussed, changes are small and tested, commits are signed off, CI and peer review gate merges, and fixes flow to stable distributions through backports. For robotics and automation teams, adopting the quality-declaration workflow internally and contributing fixes upstream both reduce long-term maintenance cost and improve safety margins.

**Related Topics**

- REP-2000 (releases and target platforms) and REP-2004 (quality categories): read the normative text
- REP-2005 and the structure of ROS 2 variants and common packages
- `ament_lint` family, `ament_cmake_gtest`, `launch_testing`, and `ament_cmake_google_benchmark`
- Code coverage tooling: `lcov`, `gcovr`, `colcon-lcov-result`, and `pytest-cov` for Python packages
- Sanitizers (ASan, TSan, UBSan) and static analysis (clang-tidy, cppcheck) in CI
- API/ABI compatibility checking and semantic versioning strategy
- `rosdoc2` and Sphinx documentation pipelines
- `bloom`, `ros/rosdistro`, and the ROS build farm (release engineering)
- ROS 2 security: vulnerability disclosure and SROS2
- Contribution guides for Navigation2, MoveIt 2, and ros2_control
- ROS working groups, Discourse participation, and ROSCon talks

**Next Steps**

1. Choose one of your packages and run the self-assessment script, then draft a `QUALITY_DECLARATION.md` for an honest target level.
2. Add `ament_lint_auto`, a coverage report, and a CI matrix to that package, then re-check the declaration.
3. Pick a `good first issue` in a `ros2` repository, build the matching workspace from source, and submit a small, tested, DCO-signed pull request.
4. Review the declared Quality Level of your direct dependencies and plan upgrades or replacements for any that cap your own level.
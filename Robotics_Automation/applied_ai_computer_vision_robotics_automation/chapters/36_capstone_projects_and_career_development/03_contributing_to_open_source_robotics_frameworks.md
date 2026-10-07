## Contributing to Open Source Robotics Frameworks


Open source robotics frameworks are community-maintained software stacks that provide the middleware, libraries, simulators, and tooling on which most modern robots are built. Contributing to them is one of the strongest career signals in Applied AI and Computer Vision for Robotics and Automation: it demonstrates that you can read a large unfamiliar codebase, communicate with maintainers, write code that passes review and continuous integration, and take responsibility for changes that other people depend on.

Process details in this document (branch names, sign-off requirements, review tooling, release cadence) are drawn from widely used community conventions. Individual projects change their rules over time, so always confirm against the project's current `CONTRIBUTING.md`, governance documents, and documentation site before submitting work.

### Why Contribute

| Benefit | What it demonstrates |
| --- | --- |
| Real-world code review | You can incorporate feedback and defend design decisions |
| Large-codebase navigation | You can trace behavior across packages, message definitions, and build systems |
| Test and CI literacy | You write changes that are verifiable, not just plausible |
| Communication | You can write clear issues, reproducible bug reports, and PR descriptions |
| Domain depth | You learn the internal design of tools you would otherwise treat as black boxes |
| Visible track record | Merged PRs are public, timestamped, third-party-validated evidence |

**Key Points**

- A small number of merged, well-scoped contributions to a respected project is more valuable than many drive-by patches.
- Maintainers are volunteers or time-constrained employees; contributions that reduce their workload get merged, and contributions that increase it stall.
- Documentation, tests, reproducible bug reports, and triage are first-class contributions, not lesser ones.

### The Robotics Open Source Landscape

Frameworks fall into layers. Understanding the layers helps you choose where your skills fit.

```mermaid
flowchart TD
    A[Applications: pick-and-place, AMR navigation, inspection] --> B[Robot Capabilities: Nav2, MoveIt 2, SLAM Toolbox, perception pipelines]
    B --> C[Middleware: ROS 2, DDS implementations, micro-ROS]
    C --> D[Libraries: OpenCV, PCL, Open3D, Eigen, Ceres, GTSAM, PyTorch, ONNX Runtime]
    C --> E[Simulation: Gazebo, Isaac Sim, MuJoCo, Webots, PyBullet]
    D --> F[OS / Hardware Drivers: Linux, RT kernels, GPU, camera and lidar drivers]
    E --> F
```

| Layer | Representative projects | Typical contribution types |
| --- | --- | --- |
| Middleware | ROS 2 core (rclcpp, rclpy, rcl), micro-ROS, RMW implementations | Bug fixes, API docs, QoS behavior tests, tooling |
| Navigation and manipulation | Nav2, MoveIt 2, ros2_control | Plugins, parameter validation, tutorials, planner fixes |
| Perception and vision | OpenCV, Open3D, PCL, image_pipeline, vision_opencv, perception packages | Algorithm fixes, performance work, Python bindings, examples |
| State estimation and SLAM | robot_localization, SLAM Toolbox, RTAB-Map, ORB-SLAM-derived projects, GTSAM | Reproducible failure reports, dataset benchmarks, config docs |
| Simulation | Gazebo, MuJoCo, PyBullet, Webots, Isaac-related open components | Models, worlds, sensor plugins, sim-to-real docs |
| Robot learning | LeRobot-style projects, Gymnasium-compatible environments, robomimic-style frameworks | Dataset loaders, environments, baselines, evaluation scripts |
| Drivers and hardware interfaces | Camera, lidar, IMU, and motor controller drivers | Support for new hardware revisions, bug fixes, launch files |

Project names and maintainership evolve; verify current status, activity level, and licensing on each project's repository before investing time.

### Choosing a Project and an Entry Point

#### Selection Criteria

| Criterion | What to check |
| --- | --- |
| Activity | Recent commits, recent releases, issue response times |
| Maintainer responsiveness | Median time to first review comment on recent PRs |
| Contribution guide | Presence of `CONTRIBUTING.md`, code style docs, PR templates |
| Newcomer friendliness | Labels such as `good first issue`, `help wanted`, `documentation` |
| Alignment with your skills | Language (C++, Python, Rust), domain (vision, planning, control) |
| Hardware access | Whether you can actually test changes (sim-only vs. real sensor required) |
| License | Compatibility with your employer, school, or research constraints |

#### Skill-to-Contribution Mapping

| Your strength | Good entry points |
| --- | --- |
| Computer vision | Camera model bugs, calibration tooling, image transport, detection message conversions, visualization |
| Python | `rclpy` utilities, launch files, tutorials, test coverage, tooling scripts |
| C++ | Performance fixes, memory safety, plugin implementations, template cleanups |
| Math / estimation | Filter correctness, coordinate-frame conventions, numerical stability issues |
| Documentation | Tutorials, migration guides, parameter reference pages |
| DevOps | CI failures, Docker images, packaging, dependency pinning |
| Testing | Flaky test diagnosis, adding regression tests, sanitizer runs |

### Contribution Types Beyond Code

Many high-value contributions require no deep framework expertise.

1. **Reproducible bug reports:** A minimal example, exact versions, expected vs. actual behavior, and logs.
2. **Issue triage:** Reproducing reported bugs, labeling, asking clarifying questions, closing stale duplicates (where permitted).
3. **Documentation:** Fixing outdated instructions, adding troubleshooting sections, translating tutorials.
4. **Tests:** Adding regression tests for previously fixed bugs, improving coverage of edge cases.
5. **Examples and tutorials:** End-to-end demos that run in a container.
6. **Benchmarks:** Reproducible performance comparisons with stated hardware and configuration.
7. **Code review:** Reviewing others' PRs where the project welcomes it, even if you are not a maintainer.
8. **Community support:** Answering questions on forums, discussion boards, and chat channels.

### The Standard Contribution Workflow

```mermaid
flowchart LR
    A[Find issue or identify problem] --> B[Read CONTRIBUTING and code of conduct]
    B --> C[Comment to claim / discuss approach]
    C --> D[Fork and clone]
    D --> E[Create topic branch]
    E --> F[Build and run existing tests]
    F --> G[Implement change plus tests plus docs]
    G --> H[Run linters and full test suite locally]
    H --> I[Open pull request]
    I --> J{CI passes?}
    J -- No --> K[Fix and push]
    K --> J
    J -- Yes --> L[Maintainer review]
    L --> M{Changes requested?}
    M -- Yes --> N[Address feedback]
    N --> L
    M -- No --> O[Merge]
    O --> P[Follow up: release notes, backports]
```

#### Step 1: Read the Rules First

Before writing code, read:

- `CONTRIBUTING.md` and any linked developer guide
- `CODE_OF_CONDUCT.md`
- The pull request and issue templates
- The project's coding style guide and linter configuration
- Governance documents describing who reviews and merges

#### Step 2: Communicate Before Large Work

For anything beyond a small fix, open or comment on an issue describing your proposed approach before investing days of work. This avoids rejected PRs caused by design disagreements and prevents duplicated effort.

A good pre-work comment:

```markdown
Hi, I'd like to work on this. I can reproduce the issue on Ubuntu 22.04 with
ROS 2 Humble (built from source at commit abc1234).

My proposed approach:
1. Validate the input frame_id before lookup in `TransformListener`.
2. Return a descriptive error instead of throwing.
3. Add a regression test covering an empty frame_id.

Does this direction fit the project's conventions? Happy to adjust.
```

#### Step 3: Fork, Clone, and Branch

```bash
# Fork on the hosting platform's web UI, then:
git clone https://github.com/<your-username>/<project>.git
cd <project>
git remote add upstream https://github.com/<upstream-org>/<project>.git
git fetch upstream

# Branch from the branch the project asks contributors to target
# (often the default branch; some projects use release-specific branches)
git checkout -b fix/empty-frame-id-lookup upstream/main
```

Keep your fork synchronized:

```bash
git fetch upstream
git rebase upstream/main   # or merge, per project preference
```

#### Step 4: Build and Test Baseline

Confirm the project builds and its tests pass **before** your change so you can distinguish pre-existing failures from ones you introduce.

Example for a ROS 2 workspace:

```bash
mkdir -p ~/ros2_ws/src && cd ~/ros2_ws/src
git clone https://github.com/<your-username>/<package>.git
cd ~/ros2_ws
rosdep install --from-paths src --ignore-src -y
colcon build --packages-up-to <package> --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo
source install/setup.bash
colcon test --packages-select <package>
colcon test-result --verbose
```

Exact commands vary by ROS 2 distribution, install method, and project.

#### Step 5: Implement With Tests

Every behavior change should ship with a test that fails before the change and passes after.

Example regression test structure in Python with `pytest`:

```python
import numpy as np
import pytest

from my_vision_pkg.calibration import undistort_points


def test_undistort_points_identity_when_no_distortion():
    K = np.array([[600.0, 0.0, 320.0],
                  [0.0, 600.0, 240.0],
                  [0.0, 0.0, 1.0]])
    dist = np.zeros(5)
    pts = np.array([[100.0, 120.0], [400.0, 300.0]])

    out = undistort_points(pts, K, dist)

    assert out.shape == pts.shape
    np.testing.assert_allclose(out, pts, atol=1e-6)


def test_undistort_points_rejects_bad_shape():
    K = np.eye(3)
    dist = np.zeros(5)
    with pytest.raises(ValueError):
        undistort_points(np.zeros((4, 3)), K, dist)
```

Example C++ test in the GoogleTest style commonly used in ROS 2 packages:

```cpp
#include <gtest/gtest.h>
#include <Eigen/Geometry>

#include "my_pkg/pose_utils.hpp"

TEST(PoseUtils, NormalizesQuaternion)
{
  Eigen::Quaterniond q(2.0, 0.0, 0.0, 0.0);  // unnormalized
  auto normalized = my_pkg::normalize(q);
  EXPECT_NEAR(normalized.norm(), 1.0, 1e-12);
}

TEST(PoseUtils, ThrowsOnZeroQuaternion)
{
  Eigen::Quaterniond q(0.0, 0.0, 0.0, 0.0);
  EXPECT_THROW(my_pkg::normalize(q), std::invalid_argument);
}
```

#### Step 6: Match Project Style

Run the project's formatters and linters exactly as configured. Common tools:

| Language | Typical tools |
| --- | --- |
| C++ | `clang-format`, `clang-tidy`, `cppcheck`, `ament_lint_auto` in ROS 2 |
| Python | `ruff` or `flake8`, `black`, `isort`, `mypy`, `pydocstyle` |
| CMake / XML / YAML | `ament_cmake_lint`, `xmllint`, `yamllint` |
| Commit messages | Conventional or project-specific format; some require signed commits |

```bash
# Typical local pre-submission checks (project-dependent)
pre-commit install
pre-commit run --all-files
colcon test --packages-select <package>
```

#### Step 7: Write a Good Commit and PR

Commit message guidelines:

- Short imperative summary line (typically under about 50-72 characters).
- Blank line, then a body explaining *why*, not only *what*.
- Reference the issue: `Fixes #1234`.
- Sign off if the project requires a Developer Certificate of Origin: `git commit -s`.

```text
Fix crash on empty frame_id in transform lookup

lookupTransform dereferenced an empty string when frame_id was unset,
causing a segfault in downstream nodes. Validate the argument and
return a descriptive error instead.

Add a regression test covering the empty-string and whitespace cases.

Fixes #1234
Signed-off-by: Your Name <you@example.com>
```

A strong PR description:

```markdown
## Summary
Validates `frame_id` in `lookupTransform` before use.

## Motivation
Fixes #1234. Users hit a segfault when a driver published messages
with an empty header.frame_id.

## Changes
- Added input validation with a descriptive exception message.
- Added unit tests for empty and whitespace-only frame IDs.
- Updated API docs to describe the new failure mode.

## Testing
- `colcon test --packages-select tf2` passes locally (Ubuntu 22.04, ROS 2 Humble).
- Verified with the reproducer from the issue: no crash, clear error message.

## Compatibility
No API signature change. Behavior change: previously undefined, now throws
`InvalidArgumentException`.

## Checklist
- [x] Tests added
- [x] Docs updated
- [x] Linters pass
- [x] Commits signed off
```

#### Step 8: Handle Review Professionally

- Treat review comments as collaboration, not criticism of your ability.
- Respond to every comment, either by making the change or explaining respectfully why you disagree.
- Push follow-up commits (or fixups) as the project prefers; do not force-push in ways that destroy review context unless the maintainers request squashing.
- Be patient: response times vary from hours to weeks. A polite ping after a reasonable interval (commonly a week or more for volunteer-run projects) is generally acceptable.
- If a maintainer decides not to accept the change, ask what would make it acceptable or what alternative direction they prefer, then move on gracefully.

### Working With Robotics-Specific Constraints

#### Multi-Distribution and Backport Awareness

Many robotics frameworks support several release lines simultaneously. A fix may need to be applied to the development branch first and then backported to stable branches by maintainers. Check whether the project uses a "fix on main, then backport" policy and note in the PR which releases are affected.

#### API and ABI Stability

Changing public interfaces in middleware can break downstream packages. Before altering signatures, message definitions, parameter names, or QoS defaults, look for the project's stability and deprecation policy. Typical expectations:

- Add deprecation warnings before removal.
- Avoid ABI-breaking changes on stable release branches.
- Document behavior changes in changelogs or release notes.

#### Hardware and Simulation Testing

Changes involving drivers, sensors, or real-time behavior are hard for reviewers to verify without hardware. Help them by:

- Stating exactly which hardware model and firmware version you tested.
- Providing a rosbag or recorded sensor data (respecting size limits and privacy) or a simulated reproduction.
- Including before/after logs or timing measurements.

#### Real-Time and Performance Sensitivity

Perception and control code has latency budgets. For performance-affecting changes, include measurements:

```python
import time
import numpy as np


def bench(fn, *args, warmup=20, iters=200):
    for _ in range(warmup):
        fn(*args)
    times = []
    for _ in range(iters):
        t0 = time.perf_counter()
        fn(*args)
        times.append((time.perf_counter() - t0) * 1e3)
    t = np.asarray(times)
    return {"mean_ms": t.mean(), "p95_ms": np.percentile(t, 95)}
```

Report results with hardware, compiler flags or library versions, and input sizes. Performance numbers will vary across machines, so relative comparisons on the same machine are more defensible than absolute values.

#### Coordinate Frame and Unit Conventions

Robotics projects typically document conventions such as right-handed frames, quaternion ordering, and units in SI. The ROS community, for example, publishes conventions (such as REP documents) that many packages follow. Read the relevant conventions before changing geometry-related code, since silent frame or unit changes are a frequent source of serious bugs.

Quaternion ordering differs between libraries: Eigen's constructor takes `(w, x, y, z)`, while ROS message types store `(x, y, z, w)`. A contribution touching pose conversions should include explicit tests for ordering.

$$q = w + xi + yj + zk, \qquad \|q\| = \sqrt{w^2 + x^2 + y^2 + z^2} = 1$$

### Example: Anatomy of a Vision-Focused Contribution

Scenario: a camera calibration helper silently accepts a mismatched image size and produces wrong intrinsics.

**Investigation**

```python
import numpy as np
import cv2

# Minimal reproducer (goes into the issue)
K = np.array([[600, 0, 320], [0, 600, 240], [0, 0, 1]], dtype=np.float64)
dist = np.zeros(5)
size_wrong = (640, 480)   # (width, height)
size_right = (1280, 720)

newK_a, _ = cv2.getOptimalNewCameraMatrix(K, dist, size_wrong, alpha=0)
newK_b, _ = cv2.getOptimalNewCameraMatrix(K, dist, size_right, alpha=0)
print(newK_a)
print(newK_b)
```

**Proposed fix (illustrative)**

```python
def validate_camera_info(K: np.ndarray, width: int, height: int) -> None:
    """Raise ValueError if intrinsics are inconsistent with the image size."""
    if K.shape != (3, 3):
        raise ValueError(f"K must be 3x3, got {K.shape}")
    cx, cy = K[0, 2], K[1, 2]
    if not (0 <= cx <= width and 0 <= cy <= height):
        raise ValueError(
            f"Principal point ({cx:.1f}, {cy:.1f}) lies outside image "
            f"{width}x{height}; intrinsics may belong to a different resolution."
        )
```

**Why this is a good contribution**

- Small, focused scope.
- Adds a guardrail rather than changing algorithm behavior.
- Testable without hardware.
- Comes with a reproducer and clear motivation.

### Governance, Licensing, and Legal Basics

| Topic | What to know |
| --- | --- |
| License | Determines how your contribution may be used. Common licenses in robotics include Apache-2.0, BSD-3-Clause, MIT, and LGPL/GPL for some libraries. Read the repository's LICENSE file. |
| Contributor agreements | Some projects require a Developer Certificate of Origin sign-off (`git commit -s`) or a Contributor License Agreement. Requirements differ by project and foundation. |
| Employer or university IP | If you are employed or in a funded research program, your agreement may claim rights to work you produce. Check policies and obtain permission when needed before contributing. |
| Third-party code | Never paste code from incompatible licenses or from sources you cannot verify. Do not copy proprietary code. |
| Datasets and model weights | Do not upload data or weights without confirming redistribution rights. Note that training data licenses can restrict derived works. |
| AI-assisted code | Some projects have explicit policies about AI-generated contributions. Check the current contribution guidelines and disclose tool use where required; you remain responsible for correctness and licensing of everything you submit. |
| Code of Conduct | Violations can result in bans; follow it in issues, PRs, and chat. |

This is general educational information, not legal advice.

### Communication and Community Etiquette

**Do**

- Search existing issues, discussions, and closed PRs before posting.
- Provide versions, OS, install method, and full error output.
- Be concise, specific, and respectful; assume good faith.
- Say thank you and acknowledge maintainers' time.
- Close the loop: report back if a suggested workaround worked.

**Avoid**

- "Any update?" pings within days on a volunteer project.
- Large unsolicited refactors or stylistic rewrites.
- Bundling unrelated changes into one PR.
- Arguing tone or making demands about timelines.
- Opening duplicates across multiple channels for the same question.

A template for a strong bug report:

```markdown
### Environment
- OS: Ubuntu 22.04
- ROS 2 distribution: Humble (binary install)
- Package version / commit: 3.2.1
- Hardware: Intel RealSense D435, firmware 5.15.x

### Steps to Reproduce
1. `ros2 launch my_pkg camera.launch.py`
2. `ros2 topic echo /camera/depth/image_rect_raw`
3. Move an object within 0.2 m of the sensor

### Expected Behavior
Depth values in millimeters, invalid pixels set to 0.

### Actual Behavior
Invalid pixels appear as NaN in a 16UC1 image (see attached log).

### Additional Context
- Minimal rosbag: <link>
- Related issue: #482
```

### Building a Sustained Contribution Track Record

```mermaid
flowchart TD
    A[Use the framework in your own projects] --> B[Notice friction: docs gaps, bugs, missing features]
    B --> C[Report reproducible issues]
    C --> D[Fix docs and small bugs]
    D --> E[Add tests and examples]
    E --> F[Implement small features with maintainer buy-in]
    F --> G[Review others' PRs and answer questions]
    G --> H[Become a recognized regular contributor]
    H --> I[Possible maintainer or reviewer role]
```

**Practical pacing**

1. Weeks 1-2: Read docs, build from source, run tests, browse issues, and join the community channels.
2. Weeks 3-4: Submit a documentation fix or a reproducible bug report.
3. Weeks 5-8: Land a small bug fix with a regression test.
4. Weeks 9-16: Take on a moderately sized feature or performance improvement after discussing the design.
5. Ongoing: Review, triage, and support others; write about what you learned.

### Presenting Contributions in a Portfolio and Resume

- List projects with a one-line description of each merged contribution and a link to the PR.
- Quantify impact where honest: "Fixed a segfault affecting all users of empty frame IDs," "Reduced point cloud filter runtime by X% on a stated benchmark," "Added N tests covering Y."
- Distinguish authored PRs from reviews and triage.
- Write a short blog post or case study about a non-trivial contribution: problem, investigation, design alternatives, review feedback, and outcome.
- Never overstate your role; interviewers often open the PR and read the discussion.

Example resume bullets:

- "Contributed a fix and regression tests to a ROS 2 navigation package resolving a costmap inflation edge case; merged after two review cycles."
- "Authored a calibration tutorial and reproducible Docker environment adopted into the project's official documentation."
- "Triaged and reproduced 15+ vision-related issues, reducing the backlog of unconfirmed bug reports."

### Starting Your Own Open Source Robotics Project

Contributing to existing projects is usually the best first step, but publishing your own can also be valuable if you maintain it responsibly.

| Requirement | Guidance |
| --- | --- |
| License | Choose one deliberately; include a LICENSE file |
| README | Problem, install, quick start, example, and status |
| Contribution guide | Explain how to build, test, and submit changes |
| Code of Conduct | Adopt a standard one |
| CI | Automated build and tests on every PR |
| Versioning and releases | Semantic versioning and changelogs |
| Issue templates | Reduce low-quality reports |
| Scope | Keep it focused; state what is out of scope |
| Maintenance plan | Be honest if the project is experimental or unmaintained |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Skipping the contribution guide | Immediate rejection for style or process violations | Read it first; use templates |
| Giant PRs | Slow or no review | Split into small, single-purpose PRs |
| No tests | Maintainers cannot trust the change | Add regression tests |
| Ignoring CI failures | PR stalls | Reproduce CI locally; fix promptly |
| Building only against one distribution or OS | Breaks other supported targets | Check the support matrix and CI |
| Silent behavior changes | Downstream breakage | Document and deprecate |
| Overclaiming performance | Loss of credibility | Provide reproducible benchmarks |
| Abandoning a PR mid-review | Wasted maintainer effort | Tell reviewers if you can no longer continue |
| Treating the project like a support desk | Friction with maintainers | Use discussion forums and documentation first |

### Contribution Readiness Checklist

**Before starting**

- [ ] Read CONTRIBUTING, Code of Conduct, and style guide
- [ ] Confirmed the project is active and the issue is unclaimed or discussed
- [ ] Verified license and any employer/institution constraints
- [ ] Reproduced the problem on a clean build

**Before submitting**

- [ ] Change is minimal, focused, and follows the project's style
- [ ] Tests added or updated and passing locally
- [ ] Linters and formatters pass
- [ ] Documentation and changelog updated where the project expects it
- [ ] Commit messages and sign-off meet project rules
- [ ] PR description explains motivation, changes, testing, and compatibility

**After submitting**

- [ ] Monitor CI and respond to review comments promptly
- [ ] Update the PR based on feedback or explain disagreements respectfully
- [ ] Note the merged PR in your portfolio with a short summary

**Conclusion**

Contributing to open source robotics frameworks converts private practice into public, verifiable evidence of engineering ability. The most effective path is incremental: learn the project, communicate early, submit small well-tested changes, respond gracefully to review, and build a reputation over time. Because contribution rules, supported releases, and tooling change frequently, treat each project's current documentation as the authoritative source and adapt your workflow to it.

**Related Topics**

- Building a robotics and vision portfolio
- ROS 2 package structure, build systems (`ament`, `colcon`), and testing conventions
- Git workflows: forking, rebasing, and signed commits
- Writing effective bug reports and technical documentation
- Continuous integration for robotics (Docker, GitHub Actions, simulation in CI)
- Static analysis and sanitizers for C++ robotics code
- Performance profiling of perception pipelines
- Open source licensing and contributor agreements
- Maintainer skills: triage, release management, and governance
- Writing technical blog posts and giving conference talks about contributions
## CI/CD Pipelines for Robotics Software


### Overview

Continuous Integration/Continuous Deployment (CI/CD) pipelines for ROS 2 robotics software automate building, testing, and deploying code changes, adapting general software CI/CD practices to robotics-specific concerns: hardware-dependent testing, simulation-based validation, multi-architecture builds, and the challenge of safely deploying to physical robots. A well-designed pipeline catches integration failures, regressions, and build breakages before they reach a physical robot or a shared development branch.

### Why CI/CD Matters for Robotics

- **Compilation cost**: ROS 2 C++ workspaces, especially with heavy dependencies (Navigation2, MoveIt2, perception stacks), have long build times; CI catches build breakages before they block an entire team.
- **Hardware risk**: Deploying untested code directly to physical robots risks damage to hardware or the environment; CI/simulation testing provides a safety gate before field deployment.
- **Multi-target complexity**: Robotics code often must build for multiple architectures (x86_64 development, ARM64 deployment) and sometimes multiple ROS 2 distributions simultaneously, which manual testing does not scale to reliably.
- **Regression detection**: Automated test suites (unit tests, integration tests, simulation-based behavioral tests) catch regressions introduced by seemingly unrelated changes across a large, interconnected node graph.

### Pipeline Stages

```mermaid
flowchart LR
    A[Code Push/PR] --> B[Lint & Static Analysis]
    B --> C[Build]
    C --> D[Unit Tests]
    D --> E[Integration Tests]
    E --> F[Simulation Tests]
    F --> G{All Passed?}
    G -->|Yes| H[Build Deployment Artifact]
    G -->|No| I[Fail Pipeline, Notify]
    H --> J[Deploy to Staging Robot/Fleet]
    J --> K[Manual/Automated Approval]
    K --> L[Deploy to Production Fleet]
```

- **Lint and static analysis**: `ament_lint` tools (`ament_cpplint`, `ament_flake8`, `ament_xmllint`) enforce style and catch common errors early, before the more expensive build stage runs.
- **Build**: `colcon build` across the workspace, typically within a containerized environment matching the target ROS 2 distribution to ensure consistency with production.
- **Unit tests**: `colcon test`, running `ament_cmake_gtest`/`ament_cmake_pytest`-registered tests for individual nodes/libraries in isolation.
- **Integration tests**: `launch_testing`-based tests that bring up multiple real nodes and verify their interaction (message flow, service responses) without requiring physical hardware or full simulation.
- **Simulation-based tests**: Running scenarios in Gazebo or another simulator to validate higher-level behavior (navigation, manipulation) that unit/integration tests cannot exercise realistically.
- **Deployment**: Packaging validated artifacts (Docker images, `.deb` packages, or flashable images) and rolling them out to staging, then production robot fleets.

### colcon-Based Build and Test in CI

```yaml
# Example: GitHub Actions workflow
name: ROS2 CI
on: [push, pull_request]

jobs:
  build_and_test:
    runs-on: ubuntu-latest
    container: ros:jazzy-ros-base
    steps:
      - uses: actions/checkout@v4
      - name: Install dependencies
        run: |
          apt-get update
          rosdep update
          rosdep install --from-paths . --ignore-src -r -y
      - name: Build
        run: |
          . /opt/ros/jazzy/setup.sh
          colcon build --event-handlers console_direct+
      - name: Test
        run: |
          . /opt/ros/jazzy/setup.sh
          . install/setup.sh
          colcon test --event-handlers console_direct+
          colcon test-result --verbose
```

Running the CI job inside a container matching the target ROS 2 distribution (`ros:jazzy-ros-base`) ensures the build environment mirrors production rather than depending on whatever ROS 2 version happens to be installed on the CI runner.

### `industrial_ci` and ROS-Specific CI Tooling

The ROS community provides `industrial_ci`, a reusable CI configuration specifically designed for ROS/ROS 2 packages, handling common boilerplate (dependency installation via `rosdep`, multi-distribution matrix testing, `colcon` invocation) so individual projects do not need to hand-roll this logic:

```yaml
jobs:
  industrial_ci:
    strategy:
      matrix:
        ROS_DISTRO: [humble, jazzy]
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: ros-industrial/industrial_ci@master
        env:
          ROS_DISTRO: ${{ matrix.ROS_DISTRO }}
```

This pattern is common for open-source ROS 2 packages that need to validate compatibility across multiple actively-supported distributions simultaneously.

### Matrix Builds for Multi-Architecture and Multi-Distribution

Since deployment targets often span both multiple ROS 2 distributions (during migration periods) and multiple CPU architectures (x86_64 development, ARM64 deployment), CI matrices commonly cover both dimensions:

```yaml
strategy:
  matrix:
    ros_distro: [humble, jazzy]
    arch: [amd64, arm64]
```

Combined with `docker buildx` for the architecture dimension, this produces validated, deployable artifacts for every supported target combination from a single pipeline definition.

### Simulation-in-the-Loop Testing

For behavioral validation beyond unit/integration test scope, CI pipelines can launch a headless simulation (Gazebo without GUI rendering) and drive it through predefined scenarios, asserting on outcomes (did the robot reach its goal, did it avoid a collision) rather than just checking that nodes started successfully:

```mermaid
flowchart TD
    A[CI Pipeline Triggers Simulation] --> B[Launch Gazebo Headless]
    B --> C[Spawn Robot + Scenario World]
    C --> D[Run Test Scenario Script]
    D --> E{Assertions: Goal Reached?<br/>No Collision? Timing OK?}
    E -->|Pass| F[Continue Pipeline]
    E -->|Fail| G[Fail Build, Report Scenario Details]
```

This kind of test is typically slower and more resource-intensive than unit tests, so pipelines commonly run it on a subset of triggers (merge to main, nightly builds) rather than on every commit, to keep fast feedback loops for routine development.

### Deployment Stage: From Artifact to Robot

Once tests pass, the pipeline produces a deployable artifact and progresses it toward physical robots:

- **Artifact packaging**: Building and pushing a versioned Docker image to a registry, or producing a `.deb` package/flashable image, tagged with the commit SHA or release version for traceability.
- **Staging deployment**: Deploying to a designated test robot or a subset of a fleet before wider rollout, catching hardware-specific issues that simulation/CI cannot surface.
- **Approval gates**: Many robotics pipelines include a manual approval step before production fleet deployment, given the physical consequences of a bad rollout, rather than fully automated continuous deployment as seen in some pure-software contexts.
- **Rollback readiness**: The deployment stage should preserve the ability to revert to the previous validated artifact quickly if field issues emerge post-deployment.

### Test Result Reporting and Coverage

- `colcon test-result` aggregates test outcomes across all tested packages into a single pass/fail summary and JUnit-compatible XML output consumable by most CI dashboards.
- Code coverage tooling (`gcov`/`lcov` for C++, `coverage.py` for Python) can be integrated into the build step to track test coverage trends over time, though coverage percentage alone is a limited proxy for robotics-relevant correctness given the importance of runtime/hardware behavior that unit tests cannot fully capture.

### Common Pitfalls

- Running CI on the host's ambient ROS 2 installation rather than a pinned container image, allowing environment drift between CI and actual deployment targets to go undetected.
- Treating a passing CI/simulation pipeline as sufficient validation for field deployment without any staged rollout or physical robot smoke test, given the well-known gap between simulated and real-world sensor/actuator behavior.
- Slow, resource-heavy simulation tests running on every commit, creating long feedback loops that discourage frequent small commits; better mitigated by reserving expensive simulation stages for merge/nightly triggers.
- Missing multi-architecture testing, discovering ARM-specific build or runtime failures only after attempting deployment to actual robot hardware.
- No automated rollback mechanism, leaving a bad production deployment to be fixed only via manual intervention on each affected device.

**Related Topics**

- Docker Containerization for ROS2
- Cross Compilation for Embedded Targets
- `launch_testing` and Integration Testing Patterns
- Simulation-Based Validation with Gazebo
- Deploying on Edge Hardware
- `rosdep` and Dependency Management
- Fleet Management and Over-the-Air Updates
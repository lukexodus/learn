## Continuous Testing Strategies


### Overview

Continuous testing strategies for ROS 2 projects organize unit, integration, and system-level tests into automated pipelines that run consistently on every code change, providing fast, reliable feedback before issues reach production robots. This combines standard CI/CD practices with robotics-specific concerns: simulation infrastructure, hardware-dependent test tiers, and the need to balance test thoroughness against pipeline execution time.

### Key Points

- A continuous testing pipeline typically layers tests into **tiers** by speed and fidelity — fast unit tests on every commit, slower integration/simulation tests on merge or nightly, and hardware-in-the-loop tests on a reduced cadence.
- `colcon test` provides the standard aggregation point for running all test types (`ament_cmake_pytest`, `launch_testing`, C++ gtest) uniformly across a workspace, producing consistent JUnit XML output for CI consumption.
- CI systems for ROS 2 commonly rely on **Docker-based build environments** to ensure consistent ROS distribution versions and dependencies across developer machines and CI runners.
- Test result trends (coverage, flakiness rate, execution time) are typically tracked over time, not just pass/fail per run, to catch gradual quality regressions.

### Test Tiering Strategy

```mermaid
flowchart TD
    A[Every Commit / PR] --> B[Unit Tests: pytest, gtest]
    A --> C[Linting: flake8, pep257, cpplint]
    D[Merge to Main] --> E[Integration Tests: launch_testing]
    D --> F[Simulation-Based System Tests]
    G[Nightly / Scheduled] --> H[Extended Simulation Test Suites]
    G --> I[Performance/Regression Benchmarks]
    J[Pre-Release / Periodic] --> K[Hardware-in-the-Loop Testing]
```

| Tier | Trigger | Typical Duration | Purpose |
| --- | --- | --- | --- |
| Unit tests + linting | Every commit/PR | Seconds to low minutes | Fast feedback on logic correctness and style |
| Integration tests | Merge to main branch | Minutes | Multi-node interaction correctness |
| Simulation system tests | Merge to main, or scheduled | Minutes to tens of minutes | End-to-end behavior validation |
| Hardware-in-the-loop | Pre-release, periodic (nightly/weekly) | Hours, limited parallelism | Real-world validation before deployment |

### CI Pipeline Structure

```mermaid
flowchart TD
    A[Code Push / PR] --> B[Build Docker Image with ROS Distro]
    B --> C[colcon build]
    C --> D[colcon test]
    D --> E[colcon test-result --verbose]
    E --> F{All Tests Pass?}
    F -->|Yes| G[Merge Allowed / Artifact Published]
    F -->|No| H[Block Merge / Report Failure]
```

### Example CI Configuration (GitHub Actions)

```yaml
name: ROS 2 CI

on: [push, pull_request]

jobs:
  build_and_test:
    runs-on: ubuntu-latest
    container: ros:humble
    steps:
      - uses: actions/checkout@v4

      - name: Install dependencies
        run: |
          apt-get update
          rosdep install --from-paths . --ignore-src -r -y

      - name: Build
        run: |
          . /opt/ros/humble/setup.sh
          colcon build --symlink-install

      - name: Run tests
        run: |
          . /opt/ros/humble/setup.sh
          . install/setup.sh
          colcon test --event-handlers console_direct+
          colcon test-result --verbose
```

### Docker-Based Consistency

Pinning CI runs to an official ROS distribution Docker image (e.g. `ros:humble`) ensures the same dependency versions and system libraries are used across all contributors' machines and the CI environment, avoiding "works on my machine" discrepancies stemming from ROS distribution or system package version drift.

```dockerfile
FROM ros:humble

RUN apt-get update && apt-get install -y \
    python3-colcon-common-extensions \
    python3-rosdep \
    ros-humble-launch-testing-ament-cmake

WORKDIR /workspace
COPY . src/my_robot_pkg
RUN rosdep install --from-paths src --ignore-src -r -y

CMD ["colcon", "test"]
```

### Test Result Aggregation

```bash
colcon test --packages-select my_robot_pkg my_other_pkg
colcon test-result --all --verbose
```

`colcon test-result` aggregates JUnit XML output across all tested packages regardless of underlying framework (pytest, gtest, launch_testing), providing a single pass/fail summary consumable both by developers locally and by CI reporting integrations.

### Parallelization Considerations

```bash
colcon test --parallel-workers 4 --packages-select pkg_a pkg_b pkg_c
```

| Consideration | Detail |
| --- | --- |
| Unit tests | Generally parallelize well — independent, fast, low resource contention |
| Simulation-based tests | Often resource-constrained (CPU/GPU for rendering/physics); excessive parallelism can cause timing-sensitive test flakiness from resource contention |
| Hardware-in-the-loop | Typically limited by physical hardware availability — parallelism bounded by the number of available test rigs |

[Inference] Simulation-heavy CI pipelines commonly need to tune parallelism empirically, since too many concurrent simulation instances competing for CPU/GPU resources can introduce timing-related test flakiness distinct from genuine application bugs, making the appropriate parallelism level workload- and infrastructure-dependent rather than a fixed universal setting.

### Flakiness Management

Timing-sensitive integration and simulation tests are inherently more prone to intermittent failures than pure unit tests. Common mitigation strategies:

- **Explicit, generous timeouts with readiness polling** rather than fixed sleep delays (see Integration and System Level Testing).
- **Simulated time (`use_sim_time`)** to decouple test timing assertions from wall-clock/real-time variability, particularly important when CI runner performance varies.
- **Flaky test tracking**: recording and flagging tests that fail intermittently without corresponding code changes, distinguishing genuine regressions from environmental flakiness in CI reporting.
- **Retry-with-limit policies** for known-flaky test tiers, applied cautiously since masking genuine intermittent bugs behind automatic retries can hide real issues.

### Coverage and Quality Trend Tracking

```bash
python3 -m pytest --cov=my_robot_pkg --cov-report=xml
```

Coverage reports (and other trend metrics — test execution time, flakiness rate) are commonly published to a dashboard or tracked via CI artifact history, allowing gradual quality regressions (declining coverage, growing execution time, rising flakiness) to be caught even when no single test run fails outright.

### Simulation Infrastructure for CI

Running Gazebo-based system tests in CI typically requires either:

| Approach | Consideration |
| --- | --- |
| **Headless simulation** | Running Gazebo without a GUI/rendering output, reducing resource requirements for CI runners |
| **GPU-enabled CI runners** | Required for simulations depending on GPU-accelerated sensor rendering (e.g. simulated cameras/LiDAR with realistic rendering) |
| **Self-hosted runners** | Often necessary when simulation resource requirements exceed what standard hosted CI runner tiers provide |

```bash
# Headless Gazebo launch commonly used in CI
gz sim -s -r my_world.sdf  # -s: server only, -r: run immediately
```

### Hardware-in-the-Loop Testing Cadence

Given cost, availability, and parallelization constraints, HIL testing is typically reserved for a reduced cadence relative to simulation/unit tests:

```mermaid
flowchart LR
    A[Every Commit] --> B[Unit + Lint]
    C[Merge to Main] --> D[Integration + Simulation]
    E[Nightly] --> F[Extended Simulation Suite]
    G[Pre-Release] --> H[HIL Validation on Physical Test Rig]
```

[Inference] The specific cadence for HIL testing generally reflects a deliberate trade-off between catching hardware-specific issues early and the practical cost/availability constraints of physical test rigs, rather than an attempt to run every commit through hardware validation — most teams reserve HIL for higher-confidence checkpoints (pre-release, periodic scheduled runs) rather than continuous per-commit execution.

### Common Issues

- **CI pipeline execution time grows unmanageable over time**: reassess test tiering — ensure slow simulation/integration tests aren't running on every commit when a merge-triggered or nightly cadence would suffice.
- **Tests pass in CI but fail on physical hardware**: indicates a genuine gap between simulation/mock fidelity and real-world behavior; treated as a signal to either improve simulation fidelity for that scenario or accept it as a category HIL testing must specifically cover.
- **Intermittent CI failures eroding trust in the pipeline**: unaddressed flaky tests lead developers to ignore CI failures generally, including genuine ones; prioritize flaky test triage rather than allowing accumulation.
- **Docker image drift causing "worked yesterday" failures**: pin specific image tags/digests rather than tracking a mutable `latest` tag, and update deliberately rather than incidentally.
- **Resource contention causing simulation test flakiness at high parallelism**: reduce `--parallel-workers` for simulation-heavy test tiers specifically, even if unit test tiers can safely run at higher parallelism.

**Related Topics**

- Unit Testing with ament and pytest as the foundational fast-feedback tier
- Integration and System Level Testing for the launch_testing-based middle tier
- Mocking Hardware Interfaces for Tests as a technique reducing reliance on hardware-dependent CI stages
- Docker-based ROS 2 development environment standardization
- Flaky test detection and management practices in CI/CD pipelines
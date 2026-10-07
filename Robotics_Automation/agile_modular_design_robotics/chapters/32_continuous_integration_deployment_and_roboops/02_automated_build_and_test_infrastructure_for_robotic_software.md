## Automated Build and Test Infrastructure for Robotic Software


### Overview

Automated build and test infrastructure is the underlying platform layer that makes CI/CD for robotics operationally possible: it comprises the build system(s) that compile heterogeneous, multi-language, multi-target codebases; the test runners and fixtures that execute unit, integration, and simulation-based tests; and the orchestration/scheduling layer that ties these together with the compute resources (CI runners, simulation farms, hardware test rigs) needed to run them at scale. Where CI/CD pipeline design (covered separately) addresses the *stages and gating logic* of the delivery process, this topic addresses the *infrastructure* those stages actually execute on — build systems, test frameworks, artifact caching, and resource scheduling.

### Build System Selection and Structure

Robotics codebases typically combine C++ (performance/real-time-critical nodes), Python (orchestration, ML inference, tooling), and sometimes Rust (increasingly for memory-safe real-time components). This heterogeneity drives build system choice:

- **CMake** remains the dominant build system for C++ robotics code, often wrapped by middleware-specific build tooling (e.g., `colcon` for ROS 2, which orchestrates per-package CMake/Python builds across a workspace).
- **Bazel** is used in larger organizations needing hermetic, reproducible, incrementally-cacheable builds across mixed C++/Python/Java codebases, at the cost of higher initial tooling investment.
- **Language-native tooling** (e.g., `cargo` for Rust components, `pip`/`poetry` for pure-Python packages) is typically integrated into the top-level build orchestration rather than replaced by it.

```mermaid
flowchart TD
    A[Top-Level Build Orchestrator] --> B[colcon / Bazel]
    B --> C[CMake - C++ Nodes]
    B --> D[Python Package Build]
    B --> E[Cargo - Rust Components]
    C --> F[Compiled Binaries]
    D --> G[Installed Python Packages]
    E --> H[Compiled Rust Artifacts]
    F --> I[Workspace Install Tree]
    G --> I
    H --> I
```

### Incremental and Cached Builds

Given that robotics monorepos can contain dozens to hundreds of interdependent packages, rebuild time is a first-order concern for CI feedback latency. Key mechanisms:

- **Dependency-graph-aware incremental builds**: build systems like `colcon` and Bazel track package/target dependency graphs so only affected packages and their downstream dependents rebuild on a given change, rather than the full workspace.
- **Distributed build caching**: tools such as `ccache` (for C++ compilation) or Bazel's remote cache allow identical compilation units to be fetched from a shared cache rather than recompiled, which matters heavily in monorepos where many CI runs share large amounts of unchanged code.
- **Container layer caching**: base images containing pinned toolchains and heavy dependencies (middleware, simulation engines) are built once and reused, so per-commit CI runs only need to layer the workspace-specific build on top.

$$T_{ci} \approx T_{base} + \sum_{p \in \Delta} T_{build}(p)$$

Here $T_{ci}$ is total CI build time, $T_{base}$ is the (cached, near-zero marginal cost) base environment setup, and the sum runs only over the set $\Delta$ of packages actually affected by the change — the entire incremental-build discipline exists to keep $\Delta$ as small as possible relative to the full workspace.

### Test Runner Architecture

Robotics test infrastructure typically spans several distinct runner types, each suited to a different fidelity/cost tradeoff:

| Test Tier | Typical Framework | Execution Environment | Feedback Latency |
| --- | --- | --- | --- |
| Unit tests | GoogleTest/Catch2 (C++), pytest (Python) | Host CI runner, no hardware | Seconds |
| Integration tests | `launch_testing` (ROS 2), custom harnesses | Containerized middleware stack | Minutes |
| Simulation tests | Custom scenario runners atop Gazebo/Isaac Sim | Simulation compute pool | Minutes–tens of minutes |
| Hardware-in-the-loop | Vendor/custom HIL frameworks | Physical test rig | Tens of minutes–hours |

### Test Fixture Design for Middleware-Based Systems

For middleware frameworks such as ROS 2, integration tests commonly need to bring up a subset of the real node graph in isolation. A typical fixture pattern:

```python
# Example: launch_testing-style fixture for a ROS 2 node integration test
import launch
import launch_testing
import pytest

@pytest.fixture
def perception_node_context():
    node = launch.actions.Node(
        package='perception',
        executable='object_detector',
        parameters=[{'confidence_threshold': 0.6}]
    )
    return launch.LaunchDescription([
        node,
        launch_testing.actions.ReadyToTest()
    ])

def test_object_detector_publishes_detections(perception_node_context, proc_output):
    # Publish a synthetic sensor message, assert a Detection message is received
    # within a bounded timeout, verifying node wiring and message contracts.
    ...
```

This pattern validates *node wiring and interface contracts* (topics, services, parameters) rather than algorithmic correctness, which is instead covered by the pure unit-test tier via the hardware-abstraction pattern described in CI/CD pipeline design.

### Simulation Farm Infrastructure

Because simulation-based testing is comparatively expensive (real-time or faster-than-real-time physics stepping, potentially GPU-bound for sensor rendering), scaled robotics test infrastructure typically runs a dedicated simulation compute pool separate from lightweight unit-test runners:

- **Parallelized scenario execution**: independent simulation scenarios are distributed across a worker pool (often containerized, sometimes GPU-scheduled for camera/LiDAR rendering) to keep wall-clock test time bounded as the regression scenario suite grows.
- **Headless/accelerated simulation modes**: CI-oriented simulation runs typically disable rendering or run at higher-than-real-time factors where physics fidelity allows, to reduce per-scenario wall-clock cost.
- **Result aggregation**: per-scenario pass/fail and metric data (trajectory deviation, timing, collision counts) are aggregated into a single CI-stage verdict, with individual scenario logs retained for failure triage.

```mermaid
flowchart TD
    A[Scenario Suite Definition] --> B[Scheduler]
    B --> C[Sim Worker 1]
    B --> D[Sim Worker 2]
    B --> E[Sim Worker N]
    C --> F[Result Aggregator]
    D --> F
    E --> F
    F --> G{All Scenarios Pass?}
    G -- Yes --> H[Stage Gate: Pass]
    G -- No --> I[Stage Gate: Fail + Per-Scenario Logs]
```

### Hardware Test Rig Infrastructure

Physical HIL and hardware-fleet test infrastructure introduces constraints absent from pure software CI:

- **Rig scheduling and mutual exclusion**: since physical rigs are a scarce, non-parallelizable resource (unlike cloud CI runners), test infrastructure needs a queuing/locking layer to prevent concurrent conflicting access.
- **Device provisioning/flashing automation**: automated firmware flashing and known-state reset between test runs, to ensure each test starts from a reproducible hardware state rather than accumulated state from a prior run.
- **Telemetry capture and correlation**: HIL test infrastructure typically captures synchronized logs across software (application logs), middleware (message bus traces), and hardware (bus-level telemetry such as CAN traces) to allow post-hoc correlation when a HIL test fails for a non-obvious reason. [Inference: exact telemetry stack varies by organization; synchronized multi-layer logging is a common but not universal pattern.]

### Artifact Management

Build and test infrastructure must track versioned artifacts across the multi-target build matrix described above:

- Compiled binaries/firmware images are stored in an artifact repository (e.g., a generic package registry or object store) tagged with commit hash, target architecture, and build configuration.
- Container images used as build/test environments are similarly versioned and retained, enabling exact reproduction of a historical CI run's environment for debugging regressions.
- Simulation and HIL test result artifacts (logs, recorded sensor data, metric summaries) are retained with sufficient granularity to support post-incident analysis, often for a longer retention period than routine build artifacts given their diagnostic value after field incidents.

### Common Pitfalls

- **Monolithic non-incremental builds**: failing to structure the workspace so build systems can compute accurate dependency graphs, forcing full rebuilds on every change and degrading CI feedback latency as the codebase grows.
- **Shared mutable hardware rigs without locking**: concurrent, unsynchronized access to physical HIL rigs produces flaky, non-reproducible test results that are difficult to distinguish from genuine regressions.
- **Simulation test suites that grow without pruning**: an ever-expanding scenario suite without periodic review can push simulation-stage wall-clock time past acceptable CI feedback thresholds, creating pressure to skip or defer the gate under schedule pressure.
- **Insufficient environment pinning**: allowing build/test environment images to float on `latest`-style tags reintroduces exactly the reproducibility problems the infrastructure is meant to eliminate.

**Related Topics:**

- Bazel and remote build caching for large monorepos
- `colcon`/ROS 2 workspace build orchestration
- Distributed simulation farm scheduling and GPU-aware test scheduling
- Hardware-in-the-loop rig provisioning and device state reset automation
- Artifact versioning and reproducible build environment management
- Telemetry correlation across software, middleware, and hardware logging layers